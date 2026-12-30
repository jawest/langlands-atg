#!/usr/bin/env python3
"""Exact finite controls for REVERSE-IMPRIMITIVE-EXISTENCE.md.

Pure Python, exact arithmetic only (Fractions in cyclotomic fields, integers mod M).
These checks test the algebra behind the paper argument. They do not verify the
arithmetic inputs (W1, S1) or any automorphic statement.

[1] Projective centralizers and self-twists (§3 of the note). For finite models of
    imprimitive and primitive projective monodromy we compute
      S = Z_PGL(image) and the commutator characters eta_y,
    and check:
      (a) y -> eta_y is an injective homomorphism, so S is abelian;
      (b) Clifford/admissibility: for every quadratic character eta of the image,
          the restriction to ker(eta) is irreducible  <=>  eta is not an eta_y.
    Models: D5, D6 (dihedral), Q8 (projective V4), 2T (A4), 2O (S4),
    monomial mu_7^3 x| C3 and mu_7^3 x| S3 (degree 3), and the wreath
    2T wr C2 (degree 4, induced from index two).
[2] Vanishing of traces on whole components. For the Zariski-closure models
    N(T) in PGL2 and T x| W in PGL3 (W = C3, S3) the trace of a lift is
    identically zero on the component of w if and only if w has no fixed
    point. The identity component never has this property, because it
    contains the scalars. This is why split-prime cancellation works
    but twisted cancellation (and the cycle-trace lemma) fails.
[3] The Q8 / biquadratic norm-one torus example (§6.2). Here
    Ĥ = (SL2 x T^)/<(-1, L(lambda_0))>, with T^ = G_m^{V4}/G_m. We check:
    H^1(V4, T^) has order 2 and equals Sha^1_omega(V4, T^). The centralizer
    element y gives delta(y), the nonzero class. Conjugating phi_0 by y~ gives
    delta(y) . phi_0 literally. So the old formula's two "distinct" classes are
    one parameter.
[4] Coherence of projective extension data (§2.2). In a dihedral model with two
    auxiliary quadratic coordinates there are exactly two extensions of
    beta|E0. Only one of them restricts on E1 to a conjugate of beta|E1.
[5] Search for element-conjugate but non-conjugate central twists in GSO4 (§7).
    Q is a subdirect product in PGL2 x PGL2, and c is a character with
    c(x) = -1 only where some coordinate has trace zero. We check that
    c . phi is element-conjugate to phi but not conjugate (c is not in X1 X2).
"""
from fractions import Fraction as Fr
import itertools

# ---------------------------------------------------------------- cyclotomic fields
def _cyclo(N, memo={}):
    if N in memo:
        return memo[N]
    def pdiv(a, b):
        a = a[:]; q = [0] * (len(a) - len(b) + 1)
        for i in range(len(a) - len(b), -1, -1):
            c = a[i + len(b) - 1]; q[i] = c
            for j, y in enumerate(b):
                a[i + j] -= c * y
        assert all(x == 0 for x in a)
        return q
    p = [-1] + [0] * (N - 1) + [1]
    for d in range(1, N):
        if N % d == 0:
            p = pdiv(p, _cyclo(d))
    memo[N] = p
    return p

class Cyc:
    """Q(zeta_N); elements are tuples of Fractions in the power basis mod Phi_N."""
    def __init__(s, N):
        s.N = N; s.phi = _cyclo(N); s.d = len(s.phi) - 1
        s.zero = tuple([Fr(0)] * s.d); s.one = s.c(1)
    def red(s, c):
        c = [Fr(x) for x in c]
        for i in range(len(c) - 1, s.d - 1, -1):
            t = c[i]
            if t:
                for j, y in enumerate(s.phi):
                    c[i - s.d + j] -= t * y
        c = c[:s.d] + [Fr(0)] * (s.d - len(c))
        return tuple(c)
    def z(s, k):
        c = [0] * s.N; c[k % s.N] = 1
        return s.red(c)
    def c(s, q):
        return s.red([q])
    def add(s, a, b): return tuple(x + y for x, y in zip(a, b))
    def sub(s, a, b): return tuple(x - y for x, y in zip(a, b))
    def neg(s, a): return tuple(-x for x in a)
    def mul(s, a, b):
        r = [Fr(0)] * (2 * s.d)
        for i, x in enumerate(a):
            if x:
                for j, y in enumerate(b):
                    if y:
                        r[i + j] += x * y
        return s.red(r)
    def iszero(s, a): return all(x == 0 for x in a)
    def inv(s, a):
        cols = [s.mul(a, s.z(k)) for k in range(s.d)]
        n = s.d
        M = [[cols[j][i] for j in range(n)] + [Fr(int(i == 0))] for i in range(n)]
        for col in range(n):
            p = next(r for r in range(col, n) if M[r][col] != 0); M[col], M[p] = M[p], M[col]
            pv = M[col][col]; M[col] = [x / pv for x in M[col]]
            for r in range(n):
                if r != col and M[r][col] != 0:
                    f = M[r][col]; M[r] = [x - f * y for x, y in zip(M[r], M[col])]
        return tuple(M[i][n] for i in range(n))
    def conj(s, a):
        r = [Fr(0)] * s.N
        for k, x in enumerate(a):
            r[(-k) % s.N] += x
        return s.red(r)

# ---------------------------------------------------------------- matrices over Cyc
def mmul(K, A, B):
    n = len(A)
    return tuple(tuple(_sum(K, [K.mul(A[i][k], B[k][j]) for k in range(n)]) for j in range(n)) for i in range(n))
def _sum(K, xs):
    r = K.zero
    for x in xs:
        r = K.add(r, x)
    return r
def mat(K, rows):
    return tuple(tuple(x if isinstance(x, tuple) else K.c(x) for x in r) for r in rows)
def ident(K, n):
    return tuple(tuple(K.one if i == j else K.zero for j in range(n)) for i in range(n))
def trace(K, A):
    return _sum(K, [A[i][i] for i in range(len(A))])
def scal(K, c, A):
    return tuple(tuple(K.mul(c, x) for x in r) for r in A)
def minv(K, A):
    n = len(A)
    M = [list(A[i]) + [K.one if i == j else K.zero for j in range(n)] for i in range(n)]
    for col in range(n):
        p = next(r for r in range(col, n) if not K.iszero(M[r][col])); M[col], M[p] = M[p], M[col]
        pv = K.inv(M[col][col]); M[col] = [K.mul(pv, x) for x in M[col]]
        for r in range(n):
            if r != col and not K.iszero(M[r][col]):
                f = M[r][col]; M[r] = [K.sub(x, K.mul(f, y)) for x, y in zip(M[r], M[col])]
    return tuple(tuple(M[i][n:]) for i in range(n))
def is_scalar(K, A):
    n = len(A); c = A[0][0]
    if K.iszero(c):
        return None
    for i in range(n):
        for j in range(n):
            if (i == j and A[i][j] != c) or (i != j and not K.iszero(A[i][j])):
                return None
    return c

def closure(K, gens):
    n = len(gens[0]); e = ident(K, n)
    S = {e}; fr = [e]
    while fr:
        nf = []
        for x in fr:
            for g in gens:
                y = mmul(K, g, x)
                if y not in S:
                    S.add(y); nf.append(y)
        fr = nf
    return S

def nullspace(K, rows, ncols):
    M = [list(r) for r in rows]; piv = []; r = 0
    for c in range(ncols):
        p = next((i for i in range(r, len(M)) if not K.iszero(M[i][c])), None)
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        iv = K.inv(M[r][c]); M[r] = [K.mul(iv, x) for x in M[r]]
        for i in range(len(M)):
            if i != r and not K.iszero(M[i][c]):
                f = M[i][c]; M[i] = [K.sub(x, K.mul(f, y)) for x, y in zip(M[i], M[r])]
        piv.append(c); r += 1
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for f in free:
        v = [K.zero] * ncols; v[f] = K.one
        for i, pc in enumerate(piv):
            v[pc] = K.neg(M[i][f])
        basis.append(v)
    return basis

def proj_centralizer(K, gens, mu_order):
    """All y in PGL_n (as normalized matrices) with y g y^-1 = lambda_g g, lambda_g in mu_n."""
    n = len(gens[0]); found = []
    assert K.N % mu_order == 0
    roots = [K.z(K.N // mu_order * k) for k in range(mu_order)]
    for lams in itertools.product(range(mu_order), repeat=len(gens)):
        rows = []
        for g, l in zip(gens, lams):
            lam = roots[l]
            # Y g - lam g Y = 0, unknown Y entries y_{ab} at index a*n+b
            for i in range(n):
                for j in range(n):
                    row = [K.zero] * (n * n)
                    for k in range(n):
                        row[i * n + k] = K.add(row[i * n + k], g[k][j])
                        row[k * n + j] = K.sub(row[k * n + j], K.mul(lam, g[i][k]))
                    rows.append(row)
        ns = nullspace(K, rows, n * n)
        assert len(ns) <= 1, "image not irreducible"
        if ns:
            v = ns[0]
            Y = tuple(tuple(v[i * n + j] for j in range(n)) for i in range(n))
            # normalize: first nonzero entry 1
            fnz = next(x for x in v if not K.iszero(x)); Y = scal(K, K.inv(fnz), Y)
            found.append(Y)
    return found

def comm_char(K, Y, G):
    Yi = minv(K, Y); out = {}
    for g in G:
        c = is_scalar(K, mmul(K, mmul(K, Y, g), mmul(K, Yi, minv(K, g))))
        assert c is not None
        out[g] = c
    return out

def quadratic_chars(K, gens, G):
    """Homomorphisms G -> {+1,-1}, via BFS on the Cayley graph."""
    e = ident(K, len(gens[0])); res = []
    for signs in itertools.product([1, -1], repeat=len(gens)):
        val = {e: 1}; fr = [e]; ok = True
        while fr and ok:
            nf = []
            for x in fr:
                for g, sg in zip(gens, signs):
                    y = mmul(K, g, x); v = sg * val[x]
                    if y in val:
                        if val[y] != v:
                            ok = False; break
                    else:
                        val[y] = v; nf.append(y)
                if not ok:
                    break
            fr = nf
        if ok and len(val) == len(G):
            res.append(val)
    return res

def irreducible_on(K, U):
    s = K.zero
    for u in U:
        t = trace(K, u); s = K.add(s, K.mul(t, K.conj(t)))
    return s == K.c(len(U))

def section1():
    print("[1] projective centralizers, self-twists and Clifford admissibility")
    models = []
    # dihedral D5, D6 in GL2
    for m in (5, 6):
        K = Cyc(2 * m if m % 2 else m)  # contains zeta_m and -1
        z = K.z(K.N // m); zi = K.z(-(K.N // m))
        gens = [mat(K, [[z, 0], [0, zi]]), mat(K, [[0, 1], [1, 0]])]
        models.append(("D%d (dihedral)" % m, K, gens, 2))
    # Q8, 2T, 2O in SL2
    K4 = Cyc(8)
    i = K4.z(2); mi = K4.neg(i)
    I_ = mat(K4, [[i, 0], [0, mi]]); J_ = mat(K4, [[0, 1], [-1, 0]])
    models.append(("Q8 (projective V4)", K4, [I_, J_], 2))
    h = Fr(1, 2)
    one_p_i = K4.add(K4.one, i); m1_p_i = K4.add(K4.c(-1), i); one_m_i = K4.sub(K4.one, i)
    T_ = scal(K4, K4.c(h), mat(K4, [[one_p_i, one_p_i], [m1_p_i, one_m_i]]))
    models.append(("2T (projective A4)", K4, [I_, J_, T_], 2))
    r2inv = K4.inv(K4.add(K4.z(1), K4.z(7)))  # 1/sqrt2
    O_ = scal(K4, r2inv, mat(K4, [[one_p_i, 0], [0, one_m_i]]))
    models.append(("2O (projective S4)", K4, [I_, J_, T_, O_], 2))
    # monomial degree 3
    K21 = Cyc(21)
    z7 = K21.z(3)
    D = mat(K21, [[z7, 0, 0], [0, 1, 0], [0, 0, 1]])
    P = mat(K21, [[0, 0, 1], [1, 0, 0], [0, 1, 0]])
    Tr = mat(K21, [[0, 1, 0], [1, 0, 0], [0, 0, 1]])
    models.append(("mu7^3 x| C3 (monomial, cyclic cubic)", K21, [D, P], 3))
    models.append(("mu7^3 x| S3 (monomial, non-Galois cubic)", K21, [D, P, Tr], 3))
    # wreath 2T wr C2 in GL4
    def blk(A, B):
        Z = K4.zero
        return tuple(tuple(A[r][c] if (r < 2 and c < 2) else B[r - 2][c - 2] if (r >= 2 and c >= 2) else Z
                           for c in range(4)) for r in range(4))
    E2 = ident(K4, 2)
    W = mat(K4, [[0, 0, 1, 0], [0, 0, 0, 1], [1, 0, 0, 0], [0, 1, 0, 0]])
    models.append(("2T wr C2 (induced from index two, degree 4)", K4, [blk(I_, E2), blk(J_, E2), blk(T_, E2), W], 4))
    allok = True
    for name, K, gens, n in models:
        G = closure(K, gens)
        Ys = proj_centralizer(K, gens, n)
        etas = [comm_char(K, Y, G) for Y in Ys]
        # (a) injective homomorphism y -> eta_y (S abelian)
        keys = list(G)
        sig = [tuple(e[g] for g in keys) for e in etas]
        inj = len(set(sig)) == len(sig)
        hom = True
        for a in range(len(Ys)):
            for b in range(len(Ys)):
                pr = tuple(K.mul(x, y) for x, y in zip(sig[a], sig[b]))
                hom &= pr in set(sig)
        # (b) Clifford: restriction to ker(eta) irreducible iff eta not an eta_y
        qch = quadratic_chars(K, gens, G)
        clif = True; nadm = 0
        for q in qch:
            if all(v == 1 for v in q.values()):
                continue
            U = [g for g in G if q[g] == 1]
            irr = irreducible_on(K, U)
            qs = tuple(K.c(q[g]) for g in keys)
            is_eta = qs in set(sig)
            clif &= (irr != is_eta)
            nadm += is_eta
        ok = inj and hom and clif
        allok &= ok
        print("    %-46s |G|=%5d |S|=%d  quadratic chars=%d  inadmissible=%d  %s"
              % (name, len(G), len(Ys), len(qch) - 1, nadm, "OK" if ok else "FAIL"))
    assert allok
    return allok

# ---------------------------------------------------------------- [2] component traces
def section2():
    print("[2] traces identically zero on whole components (Zariski models T x| W)")
    # Component of w in T x| W (T = diagonal torus): elements P_w diag(t). Its trace is the sum of
    # t_i over fixed points of w. We evaluate exactly at a generic point t_i = zeta_97^(e_i) and on
    # random points of mu_97^n: zero everywhere iff w is fixed-point-free.
    K = Cyc(97); e = [1, 5, 31]
    rows = []
    for name, n, W in [("N(T) in PGL2", 2, [(0, 1), (1, 0)]),
                       ("T x| C3 in PGL3", 3, [(0, 1, 2), (1, 2, 0), (2, 0, 1)]),
                       ("T x| S3 in PGL3", 3, list(itertools.permutations(range(3))))]:
        nzero = 0
        for w in W:
            P = tuple(tuple(K.one if w[j] == i else K.zero for j in range(n)) for i in range(n))
            vals = []
            for pt in [e[:n], [3, 7, 11][:n], [0, 0, 0][:n]]:
                Dg = tuple(tuple(K.z(pt[i]) if i == j else K.zero for j in range(n)) for i in range(n))
                vals.append(K.iszero(trace(K, mmul(K, P, Dg))))
            fpf = all(w[i] != i for i in range(n))
            assert all(vals) == fpf and (any(vals) == fpf)
            nzero += fpf
        rows.append(nzero)
        print("    %-16s components=%d, with identically zero trace=%d; identity component never (it contains I)"
              % (name, len(W), nzero))
    assert rows == [1, 2, 2]
    return True

# ---------------------------------------------------------------- [3] Q8 example
def section3():
    print("[3] Q8 over the biquadratic norm-one torus: Sha^1_omega realized by a centralizer")
    # V4 = F2^2 encoded 0..3 (bits), acting on T^ = (Z/M)^4 / diag by translation of the index.
    V = [0, 1, 2, 3]
    def act(g, t, M):
        return tuple(t[x ^ g] for x in V)
    def norm(t, M):  # canonical representative mod diagonal: make t[0] = 0
        return tuple((x - t[0]) % M for x in t)
    def lam_vec(ch, M):  # L(lambda) for a character ch: V -> {0,1}
        return norm(tuple((M // 2) * ch(x) for x in V), M)
    chars = {name: f for name, f in [("x", lambda v: v & 1), ("y", lambda v: (v >> 1) & 1),
                                     ("x+y", lambda v: (v & 1) ^ ((v >> 1) & 1))]}
    M = 8
    allT = [norm((0,) + t, M) for t in itertools.product(range(M), repeat=3)]
    T16 = [norm((0,) + t, 16) for t in itertools.product(range(16), repeat=3)]
    def up(t, k):  # embed T^[M] -> T^[kM]
        return tuple(x * k for x in t)
    # fixed points of V4 on T^[16]: finite, exponent two
    fixed = [t for t in T16 if all(norm(act(g, t, 16), 16) == t for g in V)]
    assert len(fixed) == 4 and all(norm(tuple(2 * x for x in t), 16) == norm((0,) * 4, 16) for t in fixed)
    # cocycles on V4 with values in T^[8]: determined by c(1), c(2); c(3) = c(1) + 1.c(2)
    def add(a, b, M): return norm(tuple(x + y for x, y in zip(a, b)), M)
    def sub(a, b, M): return norm(tuple(x - y for x, y in zip(a, b)), M)
    Z = []
    for ca in allT:
        if add(ca, act(1, ca, M), M) != norm((0,) * 4, M):
            continue
        for cb in allT:
            if add(cb, act(2, cb, M), M) != norm((0,) * 4, M):
                continue
            # commutation: c(ab) = c(a) + a c(b) = c(b) + b c(a)
            if add(ca, act(1, cb, M), M) != add(cb, act(2, ca, M), M):
                continue
            Z.append({0: norm((0,) * 4, M), 1: ca, 2: cb, 3: add(ca, act(1, cb, M), M)})
    # coboundaries from T^[16] (enough: if c - c' = dt with 8-torsion values, 16 t = 0)
    B = set()
    for t in T16:
        B.add(tuple(sub(act(g, t, 16), t, 16) for g in V))
    classes = {}
    for c in Z:
        key = min(tuple(add(up(c[g], 2), b[g], 16) for g in V) for b in [dict(zip(V, bb)) for bb in B])
        classes.setdefault(key, c)
    nH1 = len(classes)
    # cyclic triviality: c(g) in (1-g)T^ for each g (torsion preimage in T^[16] suffices)
    def cyc_triv(c):
        for g in (1, 2, 3):
            target = up(c[g], 2)
            if not any(sub(act(g, t, 16), t, 16) == target for t in T16):
                return False
        return True
    nSha = sum(cyc_triv(c) for c in classes.values())
    # Q8 in SL2(Z[i]) as exact Gaussian matrices; projection to V4: I -> 1, J -> 2
    K = Cyc(4)
    i = K.z(1)
    I_ = mat(K, [[i, 0], [0, K.neg(i)]]); J_ = mat(K, [[0, 1], [-1, 0]])
    G = {}
    e = ident(K, 2); G[e] = 0; fr = [e]
    while fr:
        nf = []
        for x in fr:
            for g, pv in ((I_, 1), (J_, 2)):
                y = mmul(K, g, x)
                if y not in G:
                    G[y] = G[x] ^ pv; nf.append(y)
        fr = nf
    assert len(G) == 8
    lam0 = chars["x"]  # iota(-1) = L(lambda_0), lambda_0 nontrivial on the image of I
    L0 = lam_vec(lam0, M)
    results = []
    for Y in (I_, J_, mmul(K, I_, J_)):
        Yi = minv(K, Y)
        eps = {}
        for g, pv in G.items():
            c = is_scalar(K, mmul(K, mmul(K, Y, g), mmul(K, Yi, minv(K, g))))
            assert c in (K.c(1), K.c(-1))
            eps[pv] = 0 if c == K.c(1) else 1
        # delta(y) as T^-valued cocycle on V4: g -> eps(g) * L(lambda_0)
        d = {g: tuple(eps[g] * x % M for x in L0) for g in V}
        d = {g: norm(v, M) for g, v in d.items()}
        key = min(tuple(add(up(d[g], 2), b[g], 16) for g in V) for b in [dict(zip(V, bb)) for bb in B])
        zero_key = min(tuple(b[g] for g in V) for b in [dict(zip(V, bb)) for bb in B])
        nonzero = key != zero_key
        # literal conjugation inside Ĥ = (SL2 x T^)/<(-1, L0)>: y~ phi0(g) y~^-1 = delta(y)(g) phi0(g)
        # phi0(g) = [u(g), 0]; conjugation by [Y, 0] gives [Y u Y^-1, 0] = [eps u, 0] = [u, eps L0].
        lit = True
        for g, pv in G.items():
            lhs = mmul(K, mmul(K, Y, g), Yi)
            if eps[pv] == 0:
                lit &= (lhs == g)
            else:
                lit &= (lhs == scal(K, K.c(-1), g)) and d[pv] == L0
        results.append((nonzero, lit, eps[1], eps[2]))
    nonzero_count = sum(r[0] for r in results)
    print("    |H^1(V4, T^)| = %d, cyclically trivial classes = %d  (so Sha^1_omega = H^1 = Z/2)" % (nH1, nSha))
    print("    centralizer S_beta = V4; delta(y) nonzero for %d of the 3 nontrivial y (those with eps_y != lambda_0)"
          % nonzero_count)
    print("    literal conjugation y~ phi0 y~^-1 = delta(y) phi0 checked on all of Q8:", all(r[1] for r in results))
    ok = nH1 == 2 and nSha == 2 and nonzero_count == 2 and all(r[1] for r in results)
    print("    => weak ambiguity on the fixed projective locus is trivial, while |Sha^1_omega(G,C)| = 2:",
          "OK" if ok else "FAIL")
    assert ok
    return ok

# ---------------------------------------------------------------- [4] coherence
def section4():
    print("[4] coherence of extension data across auxiliary fields (dihedral D5 model)")
    K = Cyc(10)
    z = K.z(2); zi = K.z(-2)
    R = mat(K, [[z, 0], [0, zi]]); S = mat(K, [[0, 1], [1, 0]]); w = mat(K, [[1, 0], [0, -1]])
    D5 = closure(K, [R, S])
    # Gamma-quotient D5 x C2(e0) x C2(e1); beta factors through D5.
    elems = [(g, a, b) for g in D5 for a in (0, 1) for b in (0, 1)]
    def proj_eq(A, B):
        return is_scalar(K, mmul(K, A, minv(K, B))) is not None
    def beta(x): return x[0]
    def beta_wrong(x): return mmul(K, w, x[0]) if x[1] else x[0]   # twisted by e0 -> w
    # beta_wrong is a projective homomorphism (w centralizes beta projectively)
    hom = all(proj_eq(mmul(K, beta_wrong(x), beta_wrong(y)),
                      beta_wrong((mmul(K, x[0], y[0]), x[1] ^ y[1], x[2] ^ y[2])))
              for x in elems[:20] for y in elems)
    Ys = proj_centralizer(K, [R, S], 2)   # centralizer of beta on E0 n E1 (image D5): {1, w}
    def conj_to(f1, f2, sub):
        for Y in Ys:
            Yi = minv(K, Y)
            if all(proj_eq(mmul(K, mmul(K, Y, f1(x)), Yi), f2(x)) for x in sub):
                return True
        return False
    E0 = [x for x in elems if x[1] == 0]; E1 = [x for x in elems if x[2] == 0]
    agree_E0 = all(proj_eq(beta(x), beta_wrong(x)) for x in E0)
    whole = conj_to(beta_wrong, beta, elems)
    onE1 = conj_to(beta_wrong, beta, E1)
    print("    |centralizer on E0 n E1| = %d; wrong extension is a homomorphism: %s; agrees on E0: %s"
          % (len(Ys), hom, agree_E0))
    print("    wrong extension conjugate to beta on Gamma: %s; on E1: %s  (expected False, False)" % (whole, onE1))
    ok = len(Ys) == 2 and hom and agree_E0 and not whole and not onE1
    assert ok
    return ok

# ---------------------------------------------------------------- [5] GSO4 element conjugacy
# Abstract finite subgroups of PGL2 (C_n, D_n, A4, S4) as permutation groups. In a finite subgroup of
# PGL2(C) an element has a trace-zero lift iff it has order exactly 2, so the zero sets are abstract.
def _pc(p, q): return tuple(p[i] for i in q)
def _pinv(p):
    r = [0] * len(p)
    for i, j in enumerate(p): r[j] = i
    return tuple(r)
def _pclosure(gens):
    e = tuple(range(len(gens[0]))); S = {e}; fr = [e]
    while fr:
        nf = []
        for x in fr:
            for g in gens:
                y = _pc(g, x)
                if y not in S: S.add(y); nf.append(y)
        fr = nf
    return S
def _porder(p):
    e = tuple(range(len(p))); k, x = 1, p
    while x != e: x = _pc(p, x); k += 1
    return k

FULL5 = ("C2", "C3", "C4", "C5", "C6", "D2", "D3", "D4", "D5", "D6", "A4", "S4", "A5")
def section5(names=("C2", "C3", "C4", "D2", "D3", "D4", "D5", "D6", "A4", "S4")):
    print("[5] GSO4 = (GL2 x GL2)/G_m: search for element-conjugate, non-conjugate central twists")
    gens = {}
    for n in range(2, 7):
        gens["C%d" % n] = [tuple((i + 1) % n for i in range(n))]
        gens["D%d" % n] = [tuple((i + 1) % n for i in range(n)), tuple((-i) % n for i in range(n))]
    gens["A4"] = [(1, 2, 0, 3), (1, 0, 3, 2)]; gens["S4"] = [(1, 2, 3, 0), (1, 0, 2, 3)]
    gens["A5"] = [(1, 2, 3, 4, 0), (1, 2, 0, 3, 4)]
    groups = {k: _pclosure(gens[k]) for k in names}
    def normal_subgroups(G):
        res = set()
        for a in G:
            for b in G:
                H = frozenset(_pclosure([a, b]))
                if all(frozenset(_pc(_pc(g, h), _pinv(g)) for h in H) == H for g in G): res.add(H)
        return res
    def coset_rep(G, N):
        rep = {}
        for g in sorted(G):
            if g in rep: continue
            for n in N: rep[_pc(g, n)] = g
        return rep
    nconfig = 0; found = []
    for i1, n1 in enumerate(names):
        for n2 in names[i1:]:
            G1, G2 = groups[n1], groups[n2]
            for N1 in normal_subgroups(G1):
                for N2 in normal_subgroups(G2):
                    if len(G1) // len(N1) != len(G2) // len(N2): continue
                    c2 = coset_rep(G2, N2); R2 = sorted(set(c2.values()))
                    g1 = gens[n1]; e1 = tuple(range(len(g1[0])))
                    for imgs in itertools.product(R2, repeat=len(g1)):
                        m = {e1: c2[tuple(range(len(R2[0])))]}; fr = [e1]; ok = True
                        while fr and ok:
                            nf = []
                            for x in fr:
                                for g, im in zip(g1, imgs):
                                    y = _pc(g, x); v = c2[_pc(im, m[x])]
                                    if y in m:
                                        if m[y] != v: ok = False; break
                                    else: m[y] = v; nf.append(y)
                                if not ok: break
                            fr = nf
                        if not ok or {x for x in G1 if m[x] == m[e1]} != set(N1): continue
                        Q = [(a, b) for a in G1 for b in G2 if m[a] == c2[b]]
                        nconfig += 1
                        # characters Q -> F2 via the elementary abelian quotient by squares and commutators
                        mul = lambda x, y: (_pc(x[0], y[0]), _pc(x[1], y[1]))
                        e = (e1, tuple(range(len(Q[0][1]))))
                        sq = set(mul(x, x) for x in Q)
                        cm = set(mul(mul(x, y), (_pinv(_pc(y[0], x[0])), _pinv(_pc(y[1], x[1])))) for x in Q for y in Q)
                        Kq = {e}; fr = [e]; kg = list(sq | cm)
                        while fr:
                            nf = []
                            for x in fr:
                                for g in kg:
                                    y = mul(g, x)
                                    if y not in Kq: Kq.add(y); nf.append(y)
                            fr = nf
                        vec = {k: 0 for k in Kq}; d = 0
                        for x in Q:
                            if x in vec: continue
                            vec.update({mul(x, y): v | (1 << d) for y, v in list(vec.items())}); d += 1
                        chars = [{x: bin(vec[x] & mm).count("1") & 1 for x in Q} for mm in range(1 << d)]
                        Z1 = {x for x in Q if _porder(x[0]) == 2}; Z2 = {x for x in Q if _porder(x[1]) == 2}
                        X1 = [c for c in chars if all(x in Z1 for x in Q if c[x])]
                        X2 = [c for c in chars if all(x in Z2 for x in Q if c[x])]
                        prod = {tuple(a[x] ^ b[x] for x in Q) for a in X1 for b in X2}
                        A = [c for c in chars if all(x in Z1 or x in Z2 for x in Q if c[x])]
                        bad = [c for c in A if tuple(c[x] for x in Q) not in prod]
                        if bad: found.append((n1, n2, len(N1), len(N2), len(Q)))
    print("    fibre products tested: %d; twists element-conjugate but not conjugate: %d" % (nconfig, len(found)))
    for f in found[:5]: print("     ", f)
    return True

if __name__ == "__main__":
    import sys
    which = sys.argv[1:] or ["1", "2", "3", "4", "5"]
    table = {"1": section1, "2": section2, "3": section3, "4": section4, "5": section5,
             "5full": lambda: section5(FULL5)}   # 5full adds C5, C6, A5: about 13 minutes, 470 fibre products
    ok = all(table[k]() for k in which)
    print("all checks passed" if ok else "FAILED")
