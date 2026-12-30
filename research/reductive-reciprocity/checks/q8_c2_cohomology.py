#!/usr/bin/env python3
"""H^2(Q8 x C2, C) for C = (k^x)^{Q8}/diagonal, C2 acting trivially (k = C or Qbar_l).

Conventions.  X := X_*(C) = Z[Q8]/Z.N (N = sum of group elements), G = Q8 x C2 acting
through Q8 by left multiplication.  For a finite group the exponential sequence
0 -> X -> X (x) k -> C -> 1 (X (x) k uniquely divisible) gives H^i(G, C) = H^{i+1}(G, X)
for i >= 1.  We compute H^n(G, X) from an explicit small free resolution:
the 4-periodic Fox-calculus resolution of Q8 = <x,y | xyx = y, yxy = x> (ranks 1,2,2,1,1,2,...,
d4 = norm) tensored with the 2-periodic resolution of C2, Hom'd into X.  Exactness of the
Q8 resolution is verified numerically.  Cyclic controls replace Q8 by C_m.
Expected: |H^3(Q8 x C2, X)| = 32 (= Z/8 + (Z/2)^2), H^1(Q8, C) = 0, C^{Q8} = V4.
"""
from itertools import product

# ---------- integer Smith normal form (returns invariant factors and a kernel basis) ----------
def smith(A):
    """Return (D, U, V) with U*A*V = diag, U,V unimodular. A is list of rows."""
    m = len(A); n = len(A[0]) if m else 0
    A = [row[:] for row in A]
    U = [[int(i == j) for j in range(m)] for i in range(m)]
    V = [[int(i == j) for j in range(n)] for i in range(n)]
    def swap_rows(M, i, j): M[i], M[j] = M[j], M[i]
    def swap_cols(M, i, j):
        for r in M: r[i], r[j] = r[j], r[i]
    def add_row(M, src, dst, c):   # row dst += c*row src
        M[dst] = [a + c * b for a, b in zip(M[dst], M[src])]
    def add_col(M, src, dst, c):
        for r in M: r[dst] += c * r[src]
    t = 0
    while t < min(m, n):
        # find nonzero pivot of minimal abs value in submatrix
        piv = None
        for i in range(t, m):
            for j in range(t, n):
                if A[i][j] != 0 and (piv is None or abs(A[i][j]) < abs(A[piv[0]][piv[1]])):
                    piv = (i, j)
        if piv is None:
            break
        i, j = piv
        swap_rows(A, t, i); swap_rows(U, t, i)
        swap_cols(A, t, j); swap_cols(V, t, j)
        done = False
        while not done:
            done = True
            for i in range(t + 1, m):
                q = A[i][t] // A[t][t]
                if q:
                    add_row(A, t, i, -q); add_row(U, t, i, -q)
                if A[i][t] != 0:
                    swap_rows(A, t, i); swap_rows(U, t, i); done = False
            for j in range(t + 1, n):
                q = A[t][j] // A[t][t]
                if q:
                    add_col(A, t, j, -q); add_col(V, t, j, -q)
                if A[t][j] != 0:
                    swap_cols(A, t, j); swap_cols(V, t, j); done = False
            if done:
                # divisibility condition
                bad = next(((i, j) for i in range(t + 1, m) for j in range(t + 1, n)
                            if A[i][j] % A[t][t] != 0), None)
                if bad:
                    add_row(A, bad[0], t, 1); add_row(U, bad[0], t, 1); done = False
        t += 1
    return A, U, V

def matmul(A, B):
    return [[sum(a * b for a, b in zip(row, col)) for col in zip(*B)] for row in A]

def cohomology(dprev, dnext, dim):
    """Cochain maps as integer matrices acting on column vectors:
    dprev: Z^a -> Z^dim, dnext: Z^dim -> Z^b.  Return (free rank, torsion invariants) of ker dnext / im dprev."""
    # kernel of dnext
    if dnext is None or len(dnext) == 0:
        K = [[int(i == j) for j in range(dim)] for i in range(dim)]  # columns basis = identity
        kcols = list(range(dim)); Vk = K
    else:
        D, U, V = smith(dnext)
        r = sum(1 for i in range(min(len(D), dim)) if D[i][i] != 0)
        Vk = V; kcols = list(range(r, dim))
    # basis of kernel: columns kcols of Vk ; express im dprev in these coordinates via Vk^{-1}
    if dprev is None or len(dprev[0]) == 0:
        return len(kcols), []
    # coordinates: Vk^{-1} * dprev ; compute Vk^{-1} by solving (Vk unimodular): use smith-free inverse
    Vinv = inverse_unimodular(Vk)
    Y = matmul(Vinv, dprev)
    # image must lie in kernel coords: rows not in kcols must vanish
    for i in range(dim):
        if i not in kcols:
            assert all(v == 0 for v in Y[i]), "d o d != 0"
    Yk = [Y[i] for i in kcols]
    if not Yk or not Yk[0]:
        return len(kcols), []
    D, _, _ = smith(Yk)
    diag = [abs(D[i][i]) for i in range(min(len(D), len(D[0])))]
    rank_im = sum(1 for d in diag if d)
    tors = sorted(d for d in diag if d > 1)
    return len(kcols) - rank_im, tors

def inverse_unimodular(V):
    n = len(V)
    from fractions import Fraction as Fr
    M = [[Fr(x) for x in row] + [Fr(int(i == j)) for j in range(n)] for i, row in enumerate(V)]
    for c in range(n):
        p = next(r for r in range(c, n) if M[r][c] != 0)
        M[c], M[p] = M[p], M[c]
        pv = M[c][c]; M[c] = [x / pv for x in M[c]]
        for r in range(n):
            if r != c and M[r][c] != 0:
                f = M[r][c]; M[r] = [a - f * b for a, b in zip(M[r], M[c])]
    inv = [[int(x) for x in row[n:]] for row in M]
    assert all(x.denominator == 1 for row in M for x in row[n:])
    return inv

# ---------- groups ----------
# Q8 as quaternion units: encode as (sign, idx) idx in {1,i,j,k}
QT = {('1','1'):(1,'1'),('1','i'):(1,'i'),('1','j'):(1,'j'),('1','k'):(1,'k'),
      ('i','1'):(1,'i'),('i','i'):(-1,'1'),('i','j'):(1,'k'),('i','k'):(-1,'j'),
      ('j','1'):(1,'j'),('j','i'):(-1,'k'),('j','j'):(-1,'1'),('j','k'):(1,'i'),
      ('k','1'):(1,'k'),('k','i'):(1,'j'),('k','j'):(-1,'i'),('k','k'):(-1,'1')}
Q8 = [(s, u) for s in (1, -1) for u in '1ijk']
def qmul(a, b):
    s, u = QT[(a[1], b[1])]
    return (a[0] * b[0] * s, u)
def qinv(a):
    return a if a[1] == '1' else (-a[0], a[1])

def cyclic(m):
    G = list(range(m))
    return G, (lambda a, b: (a + b) % m), (lambda a: (-a) % m)

# group ring elements: dict elem -> int
def gr(*terms):
    d = {}
    for c, g in terms:
        d[g] = d.get(g, 0) + c
    return d
def gmul(a, b, mul):
    d = {}
    for g, x in a.items():
        for h, y in b.items():
            k = mul(g, h); d[k] = d.get(k, 0) + x * y
    return {k: v for k, v in d.items() if v}

def q8_resolution(top):
    one = (1, '1'); x = (1, 'i'); y = (1, 'j')
    xy = qmul(x, y); yx = qmul(y, x)
    d1 = [[gr((1, x), (-1, one))], [gr((1, y), (-1, one))]]                 # rows: generators of P1
    d2 = [[gr((1, one), (1, xy)), gr((1, x), (-1, one))],
          [gr((1, y), (-1, one)), gr((1, one), (1, yx))]]
    # d3: generator of ker d2, found and verified below
    d3 = find_d3(d2)
    N = gr(*[(1, g) for g in Q8])
    d4 = [[N]]
    seq = [None, d1, d2, d3, d4]
    while len(seq) <= top:
        seq.append(seq[len(seq) - 4])
    return seq

def right_mult_matrix(lam, G, mul):
    """Integer matrix of a -> a*lam on Z[G] (basis G), acting on row coefficient vectors."""
    idx = {g: i for i, g in enumerate(G)}
    M = [[0] * len(G) for _ in G]
    for g in G:
        for h, c in lam.items():
            M[idx[g]][idx[mul(g, h)]] += c
    return M

def free_map_matrix(D, G, mul):
    """D: rows (generators of source) x cols (generators of target) of ring elements.
    Return integer matrix of the Z-linear map on row vectors Z[G]^a -> Z[G]^b."""
    a = len(D); b = len(D[0]); n = len(G)
    M = [[0] * (b * n) for _ in range(a * n)]
    for i in range(a):
        for j in range(b):
            R = right_mult_matrix(D[i][j], G, mul)
            for r in range(n):
                for c in range(n):
                    M[i * n + r][j * n + c] += R[r][c]
    return M

def find_d3(d2):
    # solve for (a, b) in Z[Q8]^2 with (a, b) * d2 = 0 ; take an integral generator of the kernel
    M = free_map_matrix(d2, Q8, qmul)        # 16 x 16, row vectors
    T = [list(col) for col in zip(*M)]       # transpose: column-vector convention
    D, U, V = smith(T)
    r = sum(1 for i in range(min(len(D), len(D[0]))) if D[i][i] != 0)
    kern = [[V[i][c] for i in range(len(V))] for c in range(r, len(V))]
    assert len(kern) == 7                    # Z-rank of ker d2 = 16 - rank(im d2) = 7
    # find v in kernel generating it as a Z[Q8]-module: try kernel vectors
    for v in kern + [list(map(sum, zip(*kern)))]:
        a = {Q8[i]: v[i] for i in range(8) if v[i]}
        b = {Q8[i]: v[8 + i] for i in range(8) if v[8 + i]}
        cand = [[a, b]]
        img = free_map_matrix(cand, Q8, qmul)   # 8 x 16
        Dk, _, _ = smith([list(col) for col in zip(*img)])
        diag = [abs(Dk[i][i]) for i in range(min(len(Dk), len(Dk[0])))]
        if sum(1 for d in diag if d) == 7 and all(d in (0, 1) for d in diag):
            return cand          # Z[Q8].v has rank 7 and is saturated, hence = ker d2
    raise RuntimeError("no generator found")

def check_exact_q8(seq):
    # augmented complex Z <- Z[Q8] <- Z[Q8]^2 <- Z[Q8]^2 <- Z[Q8] <- Z[Q8]: homology must vanish at P0..P3
    aug = [[1] for _ in Q8]                        # Z[Q8] -> Z, row vectors
    mats = [aug] + [free_map_matrix(seq[k], Q8, qmul) for k in range(1, 5)]
    # composition zero
    for k in range(len(mats) - 1):
        P = matmul(mats[k + 1], mats[k])
        assert all(v == 0 for row in P for v in row), ("d o d", k)
    # exactness at P_k (k=0..3): ker(mats[k]) = im(mats[k+1]) as row-vector maps
    for k in range(4):
        A = [list(c) for c in zip(*mats[k])]       # column convention
        B = [list(c) for c in zip(*mats[k + 1])]
        fr, tors = cohomology(B, A, len(A[0]))
        assert fr == 0 and tors == [], ("not exact at", k, fr, tors)

# ---------- G = A x C2, total complex, Hom into X ----------
def total_complex(seqA, A, mulA, top):
    """Resolution of A x C2: generators (i, a) of P_i (x) Q_j with i + j = n."""
    t = 1
    G = [(g, c) for g in A for c in (0, 1)]
    mulG = lambda p, q: (mulA(p[0], q[0]), (p[1] + q[1]) % 2)
    rankA = lambda i: 1 if i == 0 else len(seqA[i])
    oneA = A[0] if A[0] in A else None
    def liftA(lam):  return {(g, 0): c for g, c in lam.items()}
    eA = A[0]
    def c2(lam):  # element of Z[C2] -> Z[G]
        return {(eA, c): v for c, v in lam.items()}
    tm1 = {1: 1, 0: -1}; tp1 = {1: 1, 0: 1}
    gens = {n: [(i, a) for i in range(n + 1) for a in range(rankA(i))] for n in range(top + 1)}
    Ds = {}
    for n in range(1, top + 1):
        src = gens[n]; tgt = gens[n - 1]; tidx = {g: k for k, g in enumerate(tgt)}
        D = [[{} for _ in tgt] for _ in src]
        for s, (i, a) in enumerate(src):
            j = n - i
            if i >= 1:
                for b in range(rankA(i - 1)):
                    lam = seqA[i][a][b]
                    if lam:
                        D[s][tidx[(i - 1, b)]] = {**D[s][tidx[(i - 1, b)]]}
                        for g, c in liftA(lam).items():
                            D[s][tidx[(i - 1, b)]][g] = D[s][tidx[(i - 1, b)]].get(g, 0) + c
            if j >= 1:
                mu = tm1 if j % 2 == 1 else tp1
                sign = (-1) ** i
                for g, c in c2(mu).items():
                    D[s][tidx[(i, a)]][g] = D[s][tidx[(i, a)]].get(g, 0) + sign * c
        Ds[n] = D
    return G, mulG, gens, Ds

def X_action_matrices(A, mulA, G):
    """X = Z[A]/Z.N with basis e_g (g != 1); G = A x C2 acts through A."""
    basis = [g for g in A if g != A[0]]
    bidx = {g: k for k, g in enumerate(basis)}
    def vec(g):
        v = [0] * len(basis)
        if g == A[0]:
            v = [-1] * len(basis)
        else:
            v[bidx[g]] = 1
        return v
    mats = {}
    for h in G:
        M = [[0] * len(basis) for _ in basis]      # column k = image of basis k
        for k, g in enumerate(basis):
            w = vec(mulA(h[0], g))
            for r in range(len(basis)):
                M[r][k] = w[r]
        mats[h] = M
    return mats, len(basis)

def trivial_action(G):
    return {h: [[1]] for h in G}, 1

def cochain_matrix(D, act, r):
    """delta: X^{#tgt} -> X^{#src}: (f_t) -> (sum_t D[s][t] . f_t)_s, column vectors."""
    S = len(D); T = len(D[0])
    M = [[0] * (T * r) for _ in range(S * r)]
    for s in range(S):
        for t in range(T):
            for g, c in D[s][t].items():
                A = act[g]
                for a in range(r):
                    for b in range(r):
                        M[s * r + a][t * r + b] += c * A[a][b]
    return M

def H(n, Ds, gens, act, r):
    dim = len(gens[n]) * r
    dprev = cochain_matrix(Ds[n], act, r) if n >= 1 else None   # X^{gens[n-1]} -> X^{gens[n]}
    dnext = cochain_matrix(Ds[n + 1], act, r)
    if n == 0:
        return cohomology(None, dnext, dim)
    return cohomology(dprev, dnext, dim)

def run(name, seqA, A, mulA, expect_H3X, top=5):
    G, mulG, gens, Ds = total_complex(seqA, A, mulA, top)
    actX, rX = X_action_matrices(A, mulA, G)
    actZ, rZ = trivial_action(G)
    h3X = H(3, Ds, gens, actX, rX)
    h4Z = H(4, Ds, gens, actZ, rZ)
    order = 1
    for d in h3X[1]: order *= d
    print(f"{name}: H^3(G,X) = H^2(G,C): free rank {h3X[0]}, invariants {h3X[1]} (order {order});"
          f"  H^4(G,Z) invariants {h4Z[1]}")
    assert h3X[0] == 0 and sorted(h3X[1]) == sorted(expect_H3X), (h3X, expect_H3X)
    return h3X

if __name__ == "__main__":
    seq = q8_resolution(6)
    check_exact_q8(seq)
    # Q8 alone: H^1(Q8, C) = H^2(Q8, X) = 0 and C^{Q8} = H^1(Q8, X) = V4
    actX8, r8 = X_action_matrices(Q8, qmul, [(g, 0) for g in Q8])
    actX8 = {g[0]: m for g, m in actX8.items()}
    def Hq(n):
        dim = (1 if n == 0 else len(seq[n])) * r8
        dnext = cochain_matrix(seq[n + 1], actX8, r8)
        dprev = cochain_matrix(seq[n], actX8, r8) if n >= 1 else None
        return cohomology(dprev, dnext, dim)
    assert Hq(1) == (0, [2, 2]) and Hq(2) == (0, [])
    print("Q8: H^1(Q8,X) = C^{Q8} = (Z/2)^2,  H^2(Q8,X) = H^1(Q8,C) = 0  -> inflation of V4 is injective")
    run("Q8 x C2", seq, Q8, qmul, [2, 2, 8])
    # cyclic controls C_m x C2 : predicted H^2(G,C) = Z/m + Z/gcd(m,2)
    from math import gcd
    for m in (2, 3, 4, 6):
        Cm, mulC, _ = cyclic(m)
        Nm = {g: 1 for g in Cm}
        tm = {1 % m: 1, 0: -1} if m > 1 else {0: 0}
        seqC = [None] + [[[tm]] if k % 2 == 1 else [[Nm]] for k in range(1, 8)]
        exp = [d for d in (m, gcd(m, 2)) if d > 1]
        run(f"C{m} x C2", seqC, Cm, mulC, exp)
    print("Q8xC2 CHECKS PASSED")
