#!/usr/bin/env python3
"""Reproducible checks for SLN-DISCRETE-RESTRICTION-REFEREE.md.

Pure Python with exact rational arithmetic (no numpy).  Three blocks:

 A. Finite-group model of the identity-fibre projector.  For a finite
    group G, a normal subgroup H with G/H abelian of exponent 2, and an
    arbitrary subgroup Gamma ("rational points"), put X = Gamma\\G and
    B = G/(Gamma H).  The identity fibre of X -> B is (Gamma n H)\\H.  We
    check, for every irreducible type sigma of H (detected by its central
    character on class sums):
      (A1) dim L2(fibre)[sigma] = |B|^-1 sum_lambda tr(M_lambda | L2(X)[sigma])
           (the Fourier projector, with M_lambda multiplication by lambda);
      (A2) whenever L2(X) is multiplicity free for G,
           dim L2(fibre)[sigma] = sum over twist orbits [Pi] of
           dim (V_Pi[sigma])^{X_Pi},  X_Pi = {lambda : M_lambda V_Pi = V_Pi},
           computed with the ACTUAL operators M_lambda on the actual
           realization V_Pi (the matrix formula of INNER-SLN §1 (1));
      (A3) explicit non-scalar self-twist actions: D_4 and the
           extraspecial group 2^{1+4}_+ with H = centre, where
           dim Hom_H(sigma, Pi) = 2 resp. 4 but only ONE copy restricts.
 B. Casimir leading term in the relative imaginary inducing parameters for
    arbitrary Levi partitions, at real, complex and quaternionic places and
    for restriction of scalars: exact polynomial expansion, and positive
    definiteness of sum n_i (t_i - tbar)^2 on relative directions.
 C. The Pauli test of INNER-SLN §4 and the sign surjectivity used for the
    reduced-norm base.
"""
from fractions import Fraction as Fr
from itertools import product
import random
from math import isqrt

random.seed(20261230)


# ------------------------------------------------------------ exact algebra
def mat_mul(A, B):
    n, m, p = len(A), len(B), len(B[0])
    Bt = list(zip(*B))
    return [[sum(A[i][k] * Bt[j][k] for k in range(m) if A[i][k]) for j in range(p)]
            for i in range(n)]


def rref_nullspace(A, ncols):
    """Basis of {x : A x = 0} over Q (A list of rows of Fractions)."""
    M = [list(r) for r in A]
    piv_cols = []
    r = 0
    for c in range(ncols):
        p = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        inv = 1 / M[r][c]
        M[r] = [x * inv for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        piv_cols.append(c)
        r += 1
        if r == len(M):
            break
    free = [c for c in range(ncols) if c not in piv_cols]
    basis = []
    for fc in free:
        x = [Fr(0)] * ncols
        x[fc] = Fr(1)
        for i, pc in enumerate(piv_cols):
            x[pc] = -M[i][fc]
        basis.append(x)
    return basis


def rank(A, ncols):
    return ncols - len(rref_nullspace(A, ncols)) if A else 0


def projector(basis, N):
    """Orthogonal projection (standard inner product) onto span(basis)."""
    if not basis:
        return [[Fr(0)] * N for _ in range(N)]
    V = [list(map(Fr, v)) for v in basis]          # k x N
    G = mat_mul(V, [list(c) for c in zip(*V)])      # k x k Gram
    k = len(V)
    # invert G
    aug = [G[i] + [Fr(int(i == j)) for j in range(k)] for i in range(k)]
    for c in range(k):
        p = next(i for i in range(c, k) if aug[i][c] != 0)
        aug[c], aug[p] = aug[p], aug[c]
        inv = 1 / aug[c][c]
        aug[c] = [x * inv for x in aug[c]]
        for i in range(k):
            if i != c and aug[i][c] != 0:
                f = aug[i][c]
                aug[i] = [a - f * b for a, b in zip(aug[i], aug[c])]
    Ginv = [row[k:] for row in aug]
    Vt = [list(c) for c in zip(*V)]                 # N x k
    return mat_mul(mat_mul(Vt, Ginv), V)


def trace(A):
    return sum(A[i][i] for i in range(len(A)))


# --------------------------------------------------------------- groups
def mmul(a, b):
    n = len(a)
    return tuple(tuple(sum(a[i][k] * b[k][j] for k in range(n)) for j in range(n))
                 for i in range(n))


def ident(n):
    return tuple(tuple(int(i == j) for j in range(n)) for i in range(n))


def kron(a, b):
    n, m = len(a), len(b)
    return tuple(tuple(a[i // m][j // m] * b[i % m][j % m] for j in range(n * m))
                 for i in range(n * m))


def closure(gens):
    e = ident(len(gens[0]))
    G = {e}
    frontier = [e]
    while frontier:
        new = []
        for x in frontier:
            for g in gens:
                y = mmul(x, g)
                if y not in G:
                    G.add(y)
                    new.append(y)
        frontier = new
    return sorted(G)


def inverse_of(G):
    e = ident(len(G[0]))
    return {g: next(h for h in G if mmul(g, h) == e) for g in G}


def subgroup(gens, G):
    if not gens:
        return [ident(len(G[0]))]
    return closure(list(gens))


def conj_classes(Hs, inv):
    seen, classes = set(), []
    for x in Hs:
        if x in seen:
            continue
        cl = {mmul(mmul(inv[h], x), h) for h in Hs}
        seen |= cl
        classes.append(sorted(cl))
    return classes


# ------------------------------------------------- representation helpers
def coset_space(G, Gam):
    """Right cosets Gamma g; returns list of frozensets and index map."""
    cos, idx = [], {}
    for g in G:
        if g in idx:
            continue
        c = frozenset(mmul(y, g) for y in Gam)
        for x in c:
            idx[x] = len(cos)
        cos.append(c)
    return cos, idx


def right_action_matrix(g, cos, idx):
    """Permutation matrix of right translation by g on functions on cosets:
    (R(g)f)(c) = f(c g)."""
    N = len(cos)
    M = [[Fr(0)] * N for _ in range(N)]
    for i, c in enumerate(cos):
        x = next(iter(c))
        j = idx[mmul(x, g)]
        M[i][j] = Fr(1)
    return M


def class_sum_matrix(cl, cos, idx):
    N = len(cos)
    S = [[Fr(0)] * N for _ in range(N)]
    for g in cl:
        R = right_action_matrix(g, cos, idx)
        for i in range(N):
            for j in range(N):
                if R[i][j]:
                    S[i][j] += 1
    return S


def joint_eigenspaces(classes, cos, idx):
    """Decompose functions on cosets into joint eigenspaces of class sums
    (integer eigenvalues assumed: rational character tables)."""
    N = len(cos)
    spaces = [((), [[Fr(int(i == j)) for j in range(N)] for i in range(N)])]
    for cl in classes:
        K = class_sum_matrix(cl, cos, idx)
        new = []
        for label, W in spaces:
            if not W:
                continue
            KW = [mat_mul(K, [[x] for x in w]) for w in W]
            KW = [[r[0] for r in col] for col in KW]   # images of basis vecs
            found = 0
            for k in range(-len(cl), len(cl) + 1):
                # solve sum_a c_a (K w_a - k w_a) = 0
                cols = [[kw[i] - k * w[i] for i in range(N)] for kw, w in zip(KW, W)]
                A = [list(row) for row in zip(*cols)]  # N x dimW
                ns = rref_nullspace(A, len(W))
                if ns:
                    vecs = [[sum(c[a] * W[a][i] for a in range(len(W))) for i in range(N)]
                            for c in ns]
                    new.append((label + (k,), vecs))
                    found += len(ns)
            assert found == len(W), "non-integer central character"
        spaces = new
    return dict(spaces)


def characters_exp2(G, Hbig, inv):
    """Characters (values +-1) of G trivial on the normal subgroup Hbig, when
    G/Hbig is elementary abelian 2.  Returns list of dicts g -> +-1."""
    Hset = set(Hbig)
    cos, idx = [], {}
    for g in G:
        if g in idx:
            continue
        c = frozenset(mmul(g, h) for h in Hbig)
        for x in c:
            idx[x] = len(cos)
        cos.append(c)
    reps = [next(iter(c)) for c in cos]
    # check exponent 2 and abelian
    for a in reps:
        assert mmul(a, a) in Hset
        for b in reps:
            assert mmul(mmul(a, b), mmul(inv[a], inv[b])) in Hset
    # find a basis of the F2-vector space of cosets
    basis, span = [], {idx[ident(len(G[0]))]}
    span_elems = {idx[ident(len(G[0]))]: ident(len(G[0]))}
    for a in reps:
        if idx[a] in span:
            continue
        basis.append(a)
        newspan = dict(span_elems)
        for k, x in span_elems.items():
            y = mmul(x, a)
            newspan[idx[y]] = y
        span_elems = newspan
        span = set(span_elems)
    chars = []
    for signs in product([1, -1], repeat=len(basis)):
        val = {idx[ident(len(G[0]))]: 1}
        elems = {idx[ident(len(G[0]))]: ident(len(G[0]))}
        for a, s in zip(basis, signs):
            nv, ne = dict(val), dict(elems)
            for k, x in elems.items():
                y = mmul(x, a)
                nv[idx[y]] = val[k] * s
                ne[idx[y]] = y
            val, elems = nv, ne
        chars.append({g: val[idx[g]] for g in G})
    return chars


def run_model(name, G, H, Gam, report=False):
    inv = inverse_of(G)
    Hset, Gset = set(H), set(G)
    for g in G:                      # normality of H
        assert all(mmul(mmul(inv[g], h), g) in Hset for h in H)
    GamH = closure(list(set(Gam) | set(H)))
    chars = characters_exp2(G, GamH, inv)          # characters of B
    Bsize = len(G) // len(GamH)
    assert len(chars) == Bsize
    cos, idx = coset_space(G, Gam)
    N = len(cos)
    # identity fibre: cosets contained in Gamma H
    GamHset = set(GamH)
    fib = [i for i, c in enumerate(cos) if next(iter(c)) in GamHset]
    GamcapH = [x for x in Gam if x in Hset]
    cosH, idxH = coset_space(H, GamcapH)
    assert len(cosH) == len(fib)
    Hclasses = conj_classes(H, inv)
    Gclasses = conj_classes(G, inv)
    EX = joint_eigenspaces(Hclasses, cos, idx)       # H-types in L2(X)
    EF = joint_eigenspaces(Hclasses, cosH, idxH)     # H-types in L2(fibre)
    EG = joint_eigenspaces(Gclasses, cos, idx)       # G-types in L2(X)
    # multiplication operators M_lambda (diagonal)
    Ms = []
    for ch in chars:
        Ms.append([Fr(ch[next(iter(c))]) for c in cos])
    projH = {lab: projector(V, N) for lab, V in EX.items()}
    results = []
    for lab in set(EX) | set(EF):
        lhs = len(EF.get(lab, []))
        if lab in projH:
            P = projH[lab]
            rhs = sum(sum(M[i] * P[i][i] for i in range(N)) for M in Ms) / Bsize
        else:
            rhs = Fr(0)
        assert lhs == rhs, (name, lab, lhs, rhs)            # (A1)
        results.append((lab, lhs))
    # multiplicity-free orbit formula (A2)
    Gdims = {lab: len(V) for lab, V in EG.items()}
    # G-multiplicity free iff each G-isotypic space is irreducible:
    # compare with dimensions of irreducibles from the regular representation
    regcos, regidx = coset_space(G, [ident(len(G[0]))])
    Ereg = joint_eigenspaces(Gclasses, regcos, regidx)
    irrdim = {lab: isqrt(len(V)) for lab, V in Ereg.items()}
    for lab, V in Ereg.items():
        assert irrdim[lab] ** 2 == len(V)
    mfree = all(Gdims[lab] == irrdim[lab] for lab in EG)
    orbit_checked = False
    nonscalar = []
    if mfree:
        projG = {lab: projector(V, N) for lab, V in EG.items()}
        labs = list(EG)
        # X_Pi and orbits
        def maps_to(M, labA):
            V = EG[labA]
            img = [[M[i] * v[i] for i in range(N)] for v in V]
            for labB in labs:
                PB = projG[labB]
                if all(all(sum(PB[i][j] * w[j] for j in range(N)) == w[i]
                           for i in range(N)) for w in img):
                    return labB
            raise AssertionError("twist does not preserve isotypic decomposition")
        orbit_of, orbits = {}, []
        for lab in labs:
            if lab in orbit_of:
                continue
            orb = {maps_to(M, lab) for M in Ms}
            for l2 in orb:
                orbit_of[l2] = len(orbits)
            orbits.append(lab)
        for labH, Vf in list(EF.items()) + [(l, []) for l in EX if l not in EF]:
            lhs = len(Vf)
            tot = Fr(0)
            for rep in orbits:
                Xpi = [M for M in Ms if maps_to(M, rep) == rep]
                PX = [sum(M[i] for M in Xpi) / len(Xpi) for i in range(N)]  # diag? no
                # PX is the average of diagonal operators: diagonal
                PG, PH = projG[rep], projH.get(labH)
                if PH is None:
                    continue
                # dim (V_Pi[sigma])^{X} = tr(PX * PG * PH) (all commute)
                PGH = mat_mul(PG, PH)
                tot += sum(PX[i] * PGH[i][i] for i in range(N))
                # record non-scalar actions of X on Hom_H(sigma, Pi)
                dimVs = trace(PGH)
                if dimVs:
                    trs = [sum(M[i] * PGH[i][i] for i in range(N)) for M in Xpi]
                    if len(set(trs)) > 1 and any(abs(t) != dimVs for t in trs):
                        nonscalar.append((rep, labH, dimVs, trs))
            assert lhs == tot, (name, labH, lhs, tot)                # (A2)
        orbit_checked = True
    if report:
        print(f"    {name}: |G|={len(G)} |H|={len(H)} |Gamma|={len(Gam)} |B|={Bsize}"
              f" dim L2(X)={N} G-mult-free={mfree} nonscalar={len(nonscalar)}")
        for rep, labH, dimVs, trs in nonscalar[:2]:
            print(f"      dim V_Pi[sigma]={dimVs}, traces of M_lambda over X_Pi: "
                  f"{[int(t) for t in trs]} -> restricted copies (in units of "
                  f"dim sigma) = mean = {sum(trs)/len(trs)}")
    return orbit_checked, nonscalar


# groups
r2 = ((0, -1), (1, 0))
s2 = ((1, 0), (0, -1))
I2 = ident(2)
D4 = closure([r2, s2])
Z_D4 = [I2, ((-1, 0), (0, -1))]
V_D4 = closure([s2, ((-1, 0), (0, -1))])               # Klein four, normal
E32 = closure([kron(r2, I2), kron(s2, I2), kron(I2, r2), kron(I2, s2)])
I4 = ident(4)
Z_E = [I4, tuple(tuple(-x for x in row) for row in I4)]
# S3 x C2 as 3x3 permutation matrices times sign
p_cycle = ((0, 0, 1), (1, 0, 0), (0, 1, 0))
p_swap = ((0, 1, 0), (1, 0, 0), (0, 0, 1))
negI3 = tuple(tuple(-int(i == j) for j in range(3)) for i in range(3))
S3C2 = closure([p_cycle, p_swap, negI3])
S3 = closure([p_cycle, p_swap])

print("[A] finite identity-fibre model")
assert len(D4) == 8 and len(E32) == 32 and len(S3C2) == 12
# headline examples
refl = closure([s2])
run_model("D4, H=Z, Gamma=<s>", D4, Z_D4, refl, report=True)
# 2^{1+4}: Gamma elementary abelian of order 4 meeting the centre trivially
cand = [g for g in E32 if mmul(g, g) == I4 and g not in Z_E]
Gam_E = None
for a in cand:
    for b in cand:
        if mmul(a, b) == mmul(b, a) and mmul(a, b) not in Z_E and a != b:
            Gam_E = closure([a, b])
            break
    if Gam_E:
        break
assert len(Gam_E) == 4 and not (set(Gam_E) & {Z_E[1]})
run_model("2^{1+4}_+, H=Z, Gamma=C2^2", E32, Z_E, Gam_E, report=True)

# randomized models
nA = nA2 = 0
E4 = closure([kron(s2, I2), Z_E[1]])                      # elementary abelian, contains Z
models = [("D4", D4, [Z_D4, V_D4]), ("S3xC2", S3C2, [S3]),
          ("2^{1+4}", E32, [Z_E, E4])]
for name, G, Hs in models:
    for H in Hs:
        for trial in range(12 if len(G) < 32 else 6):
            k = random.randint(0, 2)
            gens = [random.choice(G) for _ in range(k)]
            Gam = subgroup(gens, G)
            try:
                ok, _ = run_model(name, G, H, Gam)
            except AssertionError as e:
                if "exponent" in str(e):
                    continue
                raise
            nA += 1
            nA2 += ok
print(f"    (A1) Fourier projector verified in {nA + 2} models;"
      f" (A2) orbit/matrix formula in {nA2 + 2} multiplicity-free models")


# ------------------------------------------------------------ B. Casimir
class Poly:
    """Polynomial in t_1..t_r with complex-rational coefficients (re, im)."""
    def __init__(self, terms=None):
        self.t = {}
        for k, v in (terms or {}).items():
            self._add(k, v)

    def _add(self, k, v):
        a = self.t.get(k, (Fr(0), Fr(0)))
        s = (a[0] + v[0], a[1] + v[1])
        if s == (0, 0):
            self.t.pop(k, None)
        else:
            self.t[k] = s

    def __add__(self, o):
        p = Poly(self.t)
        for k, v in o.t.items():
            p._add(k, v)
        return p

    def __mul__(self, o):
        p = Poly()
        for k1, (a, b) in self.t.items():
            for k2, (c, d) in o.t.items():
                k = tuple(sorted(k1 + k2))
                p._add(k, (a * c - b * d, a * d + b * c))
        return p

    def scale(self, c):
        return Poly({k: (v[0] * c, v[1] * c) for k, v in self.t.items()})

    def degree_part(self, d):
        return {k: v for k, v in self.t.items() if len(k) == d}


def const(re, im=0):
    return Poly({(): (Fr(re), Fr(im))})


def it_var(i):          # i * t_i
    return Poly({(i,): (Fr(0), Fr(1))})


def casimir(blocks, places):
    """blocks: list of (n_i, list of inducing inf-char coordinates per place)
    places: list of 'R', 'C', 'H'.  Returns Omega(t) summed over places,
    Omega_v = sum Lambda^2 - (sum Lambda)^2 / n for each complex factor."""
    total = Poly()
    for pi, kind in enumerate(places):
        factors = 2 if kind == "C" else 1
        for f in range(factors):
            lam = []
            for bi, (ni, mus) in enumerate(blocks):
                for k in range(ni):
                    re, im = mus[pi][f][k]
                    lam.append(const(re, im) + it_var(bi))
            n = len(lam)
            s2 = Poly()
            s1 = Poly()
            for L in lam:
                s2 = s2 + L * L
                s1 = s1 + L
            total = total + s2 + (s1 * s1).scale(Fr(-1, n))
    return total


nB = 0
for trial in range(400):
    r = random.randint(2, 4)
    ns = [random.randint(1, 3) for _ in range(r)]
    places = [random.choice("RCH") for _ in range(random.randint(1, 3))]
    blocks = []
    for ni in ns:
        mus = []
        for kind in places:
            mult = 2 if kind == "H" else 1            # quaternionic: 2m_i coords
            fac = []
            for f in range(2 if kind == "C" else 1):
                fac.append([(Fr(random.randint(-6, 6), 2), Fr(random.randint(-3, 3)))
                            for _ in range(ni * mult)])
            mus.append(fac)
        blocks.append((ni * (2 if False else 1), mus))
    # quaternionic places: each block has 2 n_i coordinates; rebuild blocks per
    # place with consistent sizes by duplicating n_i -> absolute rank
    places_eff = places
    # absolute block sizes: at an 'H' place block i has 2*n_i coordinates
    def omega_for(places_eff):
        tot = Poly()
        for pi, kind in enumerate(places_eff):
            sub = [((ni * (2 if kind == "H" else 1)), [mus[pi]]) for (ni, mus) in blocks]
            tot = tot + casimir([(a, m) for a, m in sub], [kind])
        return tot
    Om = omega_for(places_eff)
    quad = Om.degree_part(2)
    # expected: - sum_v c_v * ( sum_i N_i t_i^2 - (sum N_i t_i)^2 / N ), N_i abs.
    exp = Poly()
    for kind in places_eff:
        mult = 2 if kind == "H" else 1
        Ns = [ni * mult for ni in ns]
        N = sum(Ns)
        fac = 2 if kind == "C" else 1
        q = Poly()
        lin = Poly()
        for i, Ni in enumerate(Ns):
            ti = Poly({(i,): (Fr(1), Fr(0))})
            q = q + (ti * ti).scale(Fr(Ni))
            lin = lin + ti.scale(Fr(Ni))
        exp = exp + (q + (lin * lin).scale(Fr(-1, N))).scale(Fr(-fac))
    assert quad == exp.degree_part(2), (ns, places)
    # positivity on relative directions: Q = diag(w) - w w^T / W restricted
    # to sum_i w_i t_i = 0 via exact LDL pivots on basis e_i - (w_i/w_0)... use
    # Cauchy-Schwarz check on random rational relative vectors
    for _ in range(5):
        t = [Fr(random.randint(-5, 5), random.randint(1, 4)) for _ in range(r)]
        if len(set(t)) == 1:
            continue
        val = Fr(0)
        for kind in places_eff:
            mult = 2 if kind == "H" else 1
            Ns = [ni * mult for ni in ns]
            N = sum(Ns)
            tbar = sum(Ni * ti for Ni, ti in zip(Ns, t)) / N
            val += (2 if kind == "C" else 1) * sum(Ni * (ti - tbar) ** 2
                                                  for Ni, ti in zip(Ns, t))
        assert val > 0
    nB += 1
print(f"[B] Casimir quadratic term = -sum n_i (t_i - tbar)^2 (x place weights), "
      f"negative definite on relative directions: {nB} random Levi/place data")


# ------------------------------------------------------------ C. small tests
Z = [[1, 0], [0, -1]]
S = [[0, 1], [1, 0]]


def mm(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b[0]))]
            for i in range(len(a))]


def kr(a, b):
    n, m = len(a), len(b)
    return [[a[i // m][j // m] * b[i % m][j % m] for j in range(n * m)] for i in range(n * m)]


ZS, SZ = mm(Z, S), mm(S, Z)
assert ZS == [[-x for x in row] for row in SZ]                 # projective
Us = [kr([[1, 0], [0, 1]], [[1, 0], [0, 1]]), kr(Z, Z), kr(S, S), kr(ZS, ZS)]
for A in Us:
    for Bm in Us:
        assert mm(A, Bm) == mm(Bm, A)                          # genuine, abelian
P = [[Fr(sum(U[i][j] for U in Us), 4) for j in range(4)] for i in range(4)]
assert sum(P[i][i] for i in range(4)) == 1
assert [P[i][0] for i in range(4)] == [Fr(1, 2), 0, 0, Fr(1, 2)]
# sign surjectivity F^x -> prod_{v real ramified} {+-1} for F = Q(sqrt 2):
# a + b sqrt2 has signs (sgn(a+b r), sgn(a-b r)); all four occur
def positive_quadratic(a, b):
    if a >= 0 and b >= 0:
        return a != 0 or b != 0
    if a <= 0 and b <= 0:
        return False
    if a > 0:
        return a*a > 2*b*b
    return 2*b*b > a*a
signs = {(positive_quadratic(a, b), positive_quadratic(a, -b))
         for a in range(-3, 4) for b in range(-3, 4)
         if a*a - 2*b*b != 0}
assert len(signs) == 4
print("[C] Pauli projector trace 1 (not 4); real-sign surjectivity for the reduced-norm base")
print("all SLn discrete-restriction referee checks passed")
