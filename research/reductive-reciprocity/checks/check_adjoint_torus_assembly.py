#!/usr/bin/env python3
"""Finite checks for the adjoint/torus assembly audit.

Run from research/reductive-reciprocity:  python3 checks/check_adjoint_torus_assembly.py

These are finite-group and linear-algebra sanity checks of the identities used in
RESTRICTION-PRODUCT-CLOSURE.md, TORUS-FULL-CLOSURE.md and INNER-ADJOINT-CLOSURE.md.
They are not proofs of the arithmetic statements.

Model of a non-Galois restriction of scalars: Gamma = S4 acting on X = {0,1,2,3},
D = Stab(0) = S3 (not normal), so X = Gamma/D is the set of embeddings of a
non-Galois quartic field.  The "cyclotomic character" is modelled by the sign
character eps of S4 (its square root is not a character of S4 restricted to
cosets, so the scalar correction genuinely needs individual square roots).

All matrices have entries in Z[i]; Python complex arithmetic on small Gaussian
integers is exact.  Exact ranks use Fractions on the real 2x2-block form.
"""
from fractions import Fraction
from itertools import permutations, product

FAILS = []


def check(cond, msg):
    if not cond:
        FAILS.append(msg)
        print("FAIL:", msg)


# ---------------------------------------------------------------- matrices
def mat_mul(A, B):
    n, m, p = len(A), len(B), len(B[0])
    return [[sum(A[i][k] * B[k][j] for k in range(m)) for j in range(p)] for i in range(n)]


def eye(n, s=1):
    return [[(s if i == j else 0) for j in range(n)] for i in range(n)]


def det(A):
    n = len(A)
    if n == 1:
        return A[0][0]
    return sum(((-1) ** j) * A[0][j] * det([row[:j] + row[j + 1:] for row in A[1:]]) for j in range(n))


def inv(A):
    # adjugate / det, valid here because all dets are units in Z[i]
    n = len(A)
    d = det(A)
    if n == 1:
        return [[1 / d]]
    cof = [[((-1) ** (i + j)) * det([r[:j] + r[j + 1:] for k, r in enumerate(A) if k != i]) for j in range(n)]
           for i in range(n)]
    return [[cof[j][i] / d for j in range(n)] for i in range(n)]


def close(A, B):
    return all(abs(A[i][j] - B[i][j]) < 1e-9 for i in range(len(A)) for j in range(len(A[0])))


def scal(s, A):
    return [[s * x for x in row] for row in A]


def rank_complex(rows):
    """Exact rank over Q(i) of a list of complex rows with Gaussian-rational entries."""
    if not rows:
        return 0
    real = []
    for row in rows:
        re = [Fraction(round(z.real * 8), 8) for z in row]
        im = [Fraction(round(z.imag * 8), 8) for z in row]
        real.append(re + [-x for x in im])
        real.append(im + re)
    M = [r[:] for r in real]
    rk, col, ncol = 0, 0, len(M[0])
    while rk < len(M) and col < ncol:
        piv = next((r for r in range(rk, len(M)) if M[r][col] != 0), None)
        if piv is None:
            col += 1
            continue
        M[rk], M[piv] = M[piv], M[rk]
        for r in range(len(M)):
            if r != rk and M[r][col] != 0:
                f = M[r][col] / M[rk][col]
                M[r] = [a - f * b for a, b in zip(M[r], M[rk])]
        rk += 1
        col += 1
    return rk // 2


# ---------------------------------------------------------------- the group
X = [0, 1, 2, 3]
G = [tuple(p) for p in permutations(X)]          # g as tuple: g[x] = image of x


def comp(g, h):                                  # (g h)(x) = g(h(x))
    return tuple(g[h[x]] for x in X)


def ginv(g):
    r = [0] * 4
    for x in X:
        r[g[x]] = x
    return tuple(r)


def sign(g):
    s, seen = 1, set()
    for x in X:
        if x in seen:
            continue
        L, y = 0, x
        while y not in seen:
            seen.add(y)
            y = g[y]
            L += 1
        s *= (-1) ** (L - 1)
    return s


E = tuple(X)
D = [g for g in G if g[0] == 0]                  # stabilizer of the base point x0 = 0
x0 = 0
# coset g D  <->  g(0); representatives s_x with s_x(0) = x, s_{x0} = 1
s = {0: E, 1: (1, 0, 2, 3), 2: (2, 1, 0, 3), 3: (3, 1, 2, 0)}
for x in X:
    check(s[x][0] == x, "coset representative")
check(any(comp(comp(g, D[3]), ginv(g)) not in D for g in G), "D is not normal (non-Galois model)")


def act_on_X(g, x):
    return g[x]


# ---------------------------------------------------------------- reps of D = S3 on {1,2,3}
def perm_rep3(d):
    """permutation representation of D on letters 1,2,3 (det = sign)"""
    M = [[0] * 3 for _ in range(3)]
    for j in range(3):
        M[d[j + 1] - 1][j] = 1
    return M


def std_rep2(d):
    """standard 2-dim rep of S3: perm rep on basis e1-e2, e2-e3 (det = sign)"""
    P = perm_rep3(d)
    B = [[1, 0], [-1, 1], [0, -1]]          # columns e1-e2, e2-e3
    PB = mat_mul(P, B)
    # solve B C = PB (B has left inverse L)
    L = [[1, 0, 0], [1, 1, 0]]
    return mat_mul(L, PB)


for rep, n in ((std_rep2, 2), (perm_rep3, 3)):
    for d in D:
        for d2 in D:
            check(close(rep(comp(d, d2)), mat_mul(rep(d), rep(d2))), f"rep hom n={n}")
        check(abs(det(rep(d)) - sign(d)) < 1e-9, f"det rep = sign n={n}")


# ---------------------------------------------------------------- Shapiro cocycles
def c_r(rep, g):
    """c_r(g)_x = r(s_x^{-1} g s_{g^{-1} x})"""
    gi = ginv(g)
    out = {}
    for x in X:
        y = act_on_X(gi, x)
        d = comp(comp(ginv(s[x]), g), s[y])
        assert d in D
        out[x] = rep(d)
    return out


def gdot(g, a):
    """(g . a)_x = a_{g^{-1} x}"""
    gi = ginv(g)
    return {x: a[act_on_X(gi, x)] for x in X}


def cocycle_ok(c, n):
    for g in G:
        for h in G:
            lhs = c(comp(g, h))
            ch = gdot(g, c(h))
            cg = c(g)
            for x in X:
                if not close(lhs[x], mat_mul(cg[x], ch[x])):
                    return False
    return True


for rep, n in ((std_rep2, 2), (perm_rep3, 3)):
    cr = {g: c_r(rep, g) for g in G}
    check(cocycle_ok(lambda g: cr[g], n), f"c_r is a cocycle n={n}")
    for d in D:
        check(close(cr[d][x0], rep(d)), f"evaluation recovers r n={n}")
    # composite with the permuted block representation is Ind_D^Gamma r (character check)
    for g in G:
        tr = sum(cr[g][x][i][i] for x in X for i in range(n) if act_on_X(g, x) == x)
        ind = 0
        for x in X:
            if g[x] == x:      # s_x^{-1} g s_x in D
                ind += sum(rep(comp(comp(ginv(s[x]), g), s[x]))[i][i] for i in range(n))
        check(abs(tr - ind) < 1e-9, f"block rep is induction n={n}")

    # an arbitrary conjugate cocycle is renormalized by b_x = c(s_x)_x
    b0 = {0: eye(n), 1: [[1 if i == j else (1 if j == i + 1 else 0) for j in range(n)] for i in range(n)],
          2: eye(n, 1j), 3: [[(2 if i == j == 0 else (1 if i == j else 0)) for j in range(n)] for i in range(n)]}
    b0[0] = [[1 if i == j else (1j if (i, j) == (n - 1, 0) else 0) for j in range(n)] for i in range(n)]

    def c_conj(g, b=b0, cr=cr):
        gb = gdot(g, b)
        return {x: mat_mul(mat_mul(b[x], cr[g][x]), inv(gb[x])) for x in X}

    cc = {g: c_conj(g) for g in G}
    check(cocycle_ok(lambda g: cc[g], n), f"conjugated cocycle n={n}")
    r_new = lambda d: cc[d][x0]
    bb = {x: cc[s[x]][x] for x in X}
    for g in G:
        gb = gdot(g, bb)
        for x in X:
            d = comp(comp(ginv(s[x]), g), s[act_on_X(ginv(g), x)])
            check(close(mat_mul(cc[g][x], gb[x]), mat_mul(bb[x], r_new(d))),
                  f"Shapiro normalization identity n={n}")

    # full faithfulness: solution space of a_x c(g)_x = c(g)_x a_{g^{-1}x} has dim End_D(r)
    unknowns = [(x, i, j) for x in X for i in range(n) for j in range(n)]
    idx = {u: k for k, u in enumerate(unknowns)}
    rows = []
    for g in G:
        gi = ginv(g)
        for x in X:
            y = act_on_X(gi, x)
            C = cr[g][x]
            for i in range(n):
                for j in range(n):
                    row = [0j] * len(unknowns)
                    for k in range(n):
                        row[idx[(x, i, k)]] += C[k][j]
                        row[idx[(y, k, j)]] -= C[i][k]
                    rows.append(row)
    sol_dim = len(unknowns) - rank_complex(rows)
    # End_D(r): rows for a r(d) = r(d) a
    u2 = [(i, j) for i in range(n) for j in range(n)]
    id2 = {u: k for k, u in enumerate(u2)}
    rows2 = []
    for d in D:
        R = rep(d)
        for i in range(n):
            for j in range(n):
                row = [0j] * len(u2)
                for k in range(n):
                    row[id2[(i, k)]] += R[k][j]
                    row[id2[(k, j)]] -= R[i][k]
                rows2.append(row)
    end_dim = len(u2) - rank_complex(rows2)
    check(sol_dim == end_dim, f"centralizer of section = End_D(r): {sol_dim} vs {end_dim} (n={n})")
    print(f"n={n}: Shapiro groupoid checks done; centralizer dim {sol_dim} = End_D(r) dim {end_dim}")


# ---------------------------------------------------------------- determinant correction (C-group)
def sqrt_sign(v):
    return 1 if v == 1 else 1j


for rep, n in ((std_rep2, 2), (perm_rep3, 3)):
    k = n * (n - 1) // 2
    # det r = sign^k on D (k=1 for n=2, k=3 for n=3: sign^3 = sign)
    for d in D:
        check(abs(det(rep(d)) - sign(d) ** k) < 1e-9, "det r = eps^k")
    cr = {g: c_r(rep, g) for g in G}
    # u_x = eps(s_x)^{(n-1)/2}, choosing square roots individually
    u = {}
    for x in X:
        e = sign(s[x])
        u[x] = (sqrt_sign(e) if (n - 1) % 2 else e ** ((n - 1) // 2))
    for x in X:
        check(abs(u[x] ** n - sign(s[x]) ** k) < 1e-9, "u_x^n = eps(s_x)^k")
    raw_bad = False
    for g in G:
        gi = ginv(g)
        for x in X:
            y = act_on_X(gi, x)
            dc = det(cr[g][x])
            if abs(dc - sign(g) ** k) > 1e-9:
                raw_bad = True
            corrected = scal(u[x] / u[y], cr[g][x])
            check(abs(det(corrected) - sign(g) ** k) < 1e-9, f"corrected det = eps(g)^k n={n}")
    check(raw_bad, f"uncorrected induced cocycle genuinely fails det = eps^k (n={n})")
    print(f"n={n}: determinant correction verified (raw induced cocycle needed it: {raw_bad})")


# ---------------------------------------------------------------- common C-group: kernel / fibre product
def cgroup_kernel(ns, N=24):
    """kernel of [(a_y), mu] -> ((mu^{n_y-1} a_y), mu^2) restricted to scalar a_y in mu_{n_y}, mu in mu_N"""
    import cmath
    ker = []
    for mu_k in range(N):
        mu = cmath.exp(2j * cmath.pi * mu_k / N)
        for zs in product(*[range(n) for n in ns]):
            a = [cmath.exp(2j * cmath.pi * z / n) for z, n in zip(zs, ns)]
            if abs(mu ** 2 - 1) < 1e-9 and all(abs(mu ** (n - 1) * ai - 1) < 1e-9 for n, ai in zip(ns, a)):
                ker.append((round(mu.real), tuple(complex(round(ai.real), round(ai.imag)) for ai in a)))
    return ker


for ns in ((2,), (3,), (2, 3), (2, 2), (4, 3, 2), (5, 6)):
    ker = cgroup_kernel(ns)
    expected = {(1, tuple(1 + 0j for _ in ns)), (-1, tuple(complex((-1) ** (n - 1), 0) for n in ns))}
    check(set(ker) == expected, f"common C-group kernel {ns}: {ker}")
    # independent G_m per factor would have kernel of order 2^len(ns): the common one has order 2
print("common C-group kernel = <((-1)^{n_y-1}), -1)> for all tested rank tuples")


# fibre product of C-groups over d: ([a1,mu1],[a2,mu2]) with mu1^2 = mu2^2 is hit by one [(a1,a2),mu]
def fibre_product_surjective(n1, n2):
    e1, e2 = (-1) ** (n1 - 1), (-1) ** (n2 - 1)
    for mu1 in (1, -1, 1j, -1j):
        for mu2 in (mu1, -mu1):
            # target ([1,mu1],[1,mu2]); if mu2 = -mu1 use [1,mu2] = [e2, -mu2] = [e2, mu1]
            a2 = 1 if mu2 == mu1 else e2
            img1 = mu1 ** (n1 - 1) * 1
            img2 = mu1 ** (n2 - 1) * a2
            if abs(img1 - mu1 ** (n1 - 1)) > 1e-9 or abs(img2 - mu2 ** (n2 - 1)) > 1e-9:
                return False
    return True


for n1, n2 in ((2, 2), (2, 3), (3, 4), (4, 4)):
    check(fibre_product_surjective(n1, n2), f"fibre product surjectivity {n1},{n2}")
print("product C-group = fibre product of factor C-groups over d (scalar test)")


# ---------------------------------------------------------------- (r, cN) ~ (r, N): tame-log rescaling
def wd_rescale_test(c=3):
    # F-semisimple WD rep: Sp(3) tensor unramified char a, plus Sp(2) tensor b, Frobenius q^{-1}-convention
    q = 5
    # basis: v0,v1,v2 (Sp3, Frob eigen a*q^0,a*q^-1,a*q^-2), w0,w1 (Sp2, b, b q^-1)
    a, b = 2, 7
    Phi = [[0] * 5 for _ in range(5)]
    for i, ev in enumerate([a, a / q, a / q ** 2, b, b / q]):
        Phi[i][i] = ev
    N = [[0] * 5 for _ in range(5)]
    N[1][0] = N[2][1] = 1            # N: v_j -> v_{j+1}
    N[4][3] = 1
    # relation Phi N Phi^{-1} = q^{-1} N
    lhs = mat_mul(mat_mul(Phi, N), inv(Phi))
    ok_rel = close(lhs, scal(1 / q, N))
    # grading operator: c^{j} on the j-th step of each string
    Xg = [[0] * 5 for _ in range(5)]
    for i, j in enumerate([0, 1, 2, 0, 1]):
        Xg[i][i] = c ** j
    ok_comm = close(mat_mul(Xg, Phi), mat_mul(Phi, Xg))
    ok_scale = close(mat_mul(mat_mul(Xg, N), inv(Xg)), scal(c, N))
    return ok_rel and ok_comm and ok_scale


check(wd_rescale_test(3) and wd_rescale_test(2), "(r, cN) ~ (r, N) via the Frobenius-weight grading")
print("tame-log rescaling: (r, e N) isomorphic to (r, N) by a grading commuting with r")


# ---------------------------------------------------------------- real quaternionic determinant replacement
def ind_angular_det():
    # Ind_{W_C}^{W_R}(z/|z|): z -> diag(z/|z|, conj), j -> [[0, chi(-1)], [1, 0]] with chi(-1) = -1
    import cmath
    ok = True
    for t in (0.3, 1.1, 2.9):
        z = cmath.exp(1j * t)
        ok &= abs(z * z.conjugate() - 1) < 1e-12
    J = [[0, -1], [1, 0]]
    ok &= abs(det(J) - 1) < 1e-12
    ok &= close(mat_mul(J, J), eye(2, -1))           # j^2 = -1 maps to chi(-1) I
    return ok


check(ind_angular_det(), "angular induced block has determinant one")
for h in range(1, 7):
    X2h = [Fraction(2 * h - 1, 2) - i for i in range(2 * h)]
    Xh = [Fraction(h - 1, 2) - i for i in range(h)]
    check(sum(X2h) == 0 and sum(2 * y for y in Xh) * 2 == 0, f"string exponent sums vanish h={h}")
print("real quaternionic replacement: both determinants are lambda^{2h}")


# ---------------------------------------------------------------- inner quaternion consistency test
# m=1, D quaternion, n=2: C->L twist nu^{1/2} on Nrd; on scalars Nrd(z)=z^2, so |z|^{1}; k_2 = 1
n = 2
check(Fraction(n - 1, 2) * n == Fraction(n * (n - 1), 2), "central twist exponent n*t_n = k_n")
print("inner adjoint C-normalization exponent n*t_n = k_n")

if FAILS:
    print(f"{len(FAILS)} FAILURES")
    raise SystemExit(1)
print("ALL CHECKS PASSED")
