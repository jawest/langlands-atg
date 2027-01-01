#!/usr/bin/env python3
"""Reproducible checks for F4-D5-RANK-TRANSPORT.md (standard library only).

Run:  python3 -I check_f4_d5_rank_transport.py      (about 15 s)
Every check raises on failure; the last line prints the number of checks.
"""
from fractions import Fraction as Fr
from itertools import product, permutations, combinations
from math import gcd, isqrt
import cmath

N_CHECKS = 0
def check(cond, msg):
    global N_CHECKS
    if not cond:
        raise AssertionError(msg)
    N_CHECKS += 1

# ---------------------------------------------------------------------------
# [A] The residual class t in characteristic two (Prop. 123.5 bookkeeping)
# ---------------------------------------------------------------------------
def sym_weights(d, scale=1):            # weights of Sym^d of the standard SL2 module
    return [scale * (d - 2 * i) for i in range(d + 1)]
def simple_char2(a):
    """weights of the simple SL2-module L(a) in characteristic 2 (Steinberg tensor product)."""
    ws = [0]; k = 0
    while a:
        if a & 1:
            ws = [w + s * (1 << k) for w in ws for s in (1, -1)]
        a >>= 1; k += 1
    return ws
def composition_factors(ws):
    ws = sorted(ws, reverse=True); out = []
    ws = list(ws)
    while ws:
        top = ws[0]; out.append(top)
        for w in simple_char2(top):
            ws.remove(w)
    return out
three = sym_weights(2)                                  # A_3 = Sym^2 (x) det^-1 on the SL2 torus
seven = sym_weights(6)                                  # A_7 = Sym^6 (x) det^-3
three_tw = [8 * w for w in three]                       # third Frobenius twist
t_class = composition_factors(three_tw) + composition_factors(seven)
check(sorted(t_class) == [0, 0, 4, 6, 16], "t = L(16) + L(6) + L(4) + 2 L(0)")
check(sorted(len(simple_char2(a)) for a in t_class) == [1, 1, 2, 2, 4], "dimensions 2+4+2+1+1")
fold_vector = sorted([s * 2 * r for r in (8, 3, 2, 1) for s in (1, -1)] + [0, 0])
check(sorted(three_tw + seven) == fold_vector, "the shifted end and the fold have the same vector weights")
check(all(sorted(simple_char2(a)) == sorted(-w for w in simple_char2(a)) for a in t_class), "every factor self-dual")
check(0 in t_class, "class t has a trivial constituent")

# ---------------------------------------------------------------------------
# [B] Half-spins are determined by the vector in the presence of eigenvalue 1
# ---------------------------------------------------------------------------
def spin_multisets(x, m):
    h = (m + 1) // 2                                  # 1/2 mod m (m odd)
    plus, minus = [], []
    for eps in product((1, -1), repeat=5):
        e = (h * sum(a * b for a, b in zip(eps, x))) % m
        (plus if eps.count(-1) % 2 == 0 else minus).append(e)
    return tuple(sorted(plus)), tuple(sorted(minus))
def vector_multiset(x, m):
    return tuple(sorted([v % m for v in x] + [(-v) % m for v in x]))
COUNTER = None
for m in (3, 5, 7):
    groups = {}
    for x in product(range(m), repeat=5):
        groups.setdefault(vector_multiset(x, m), set()).add(spin_multisets(x, m))
    for V, spins in groups.items():
        if V.count(0) >= 2:        # some coordinate is 0: eigenvalue 1 on the vector
            check(len(spins) == 1, "vector class with eigenvalue 1 determines both half-spins (m=%d)" % m)
        elif len(spins) > 1 and COUNTER is None:
            COUNTER = (m, V, spins)
check(COUNTER is not None and COUNTER[0] == 3, "without eigenvalue 1 the half-spins can differ (order 3)")
xa, xb = (1, 1, 1, 1, 1), (1, 1, 1, 1, 2)
check(vector_multiset(xa, 3) == vector_multiset(xb, 3), "same vector multiset")
check(spin_multisets(xa, 3)[0] == spin_multisets(xb, 3)[1] != spin_multisets(xb, 3)[0], "half-spins exchanged")

# ---------------------------------------------------------------------------
# [C] The direct-sum frame 3 + 7 is not a nonsingular quadratic space mod 2
# ---------------------------------------------------------------------------
def quad_std(n):     # x0^2 + x1 x2 + x3 x4 + ... on F_2^n, n odd; returns polar matrix and q
    B = [[0] * n for _ in range(n)]
    for i in range(1, n, 2):
        B[i][i + 1] = B[i + 1][i] = 1
    return B
def rank_f2(M):
    M = [r[:] for r in M]; r = 0
    for c in range(len(M[0])):
        p = next((i for i in range(r, len(M)) if M[i][c] % 2), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        for i in range(len(M)):
            if i != r and M[i][c] % 2:
                M[i] = [(a + b) % 2 for a, b in zip(M[i], M[r])]
        r += 1
    return r
B3, B7 = quad_std(3), quad_std(7)
B10 = [[0] * 10 for _ in range(10)]
for i in range(3):
    for j in range(3): B10[i][j] = B3[i][j]
for i in range(7):
    for j in range(7): B10[3 + i][3 + j] = B7[i][j]
check(10 - rank_f2(B10) == 2, "polar form of 3 (+) 7 has a 2-dimensional radical")
# on the radical span(e0, e0') the form is x^2 + y^2 = (x+y)^2, which vanishes on x = y
check(all(((x * x + y * y) - (x + y) ** 2) % 2 == 0 for x in range(2) for y in range(2)), "singular radical vector")
def det(M):
    M = [list(map(Fr, r)) for r in M]; n = len(M); d = Fr(1)
    for c in range(n):
        p = next((i for i in range(c, n) if M[i][c] != 0), None)
        if p is None: return Fr(0)
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for i in range(c + 1, n):
            f = M[i][c] / M[c][c]
            M[i] = [a - f * b for a, b in zip(M[i], M[c])]
    return d
G10 = [[2 if (i == j and i in (0, 3)) else B10[i][j] for j in range(10)] for i in range(10)]
check(abs(det(G10)) == 4, "Gram determinant 4: the integral direct sum lattice is not unimodular")

# ---------------------------------------------------------------------------
# [D] A specialization edge: conjugation by lambda(2) of a full tuple in a parabolic
# ---------------------------------------------------------------------------
def mm(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
lam = [2, 2, 1, 1]                                      # cocharacter weights; P = block upper triangular
L = [[Fr(lam[i]) if i == j else Fr(0) for j in range(4)] for i in range(4)]
Li = [[Fr(1, lam[i]) if i == j else Fr(0) for j in range(4)] for i in range(4)]
g = [[1, 1, 1, 0], [0, 1, 0, 1], [0, 0, 1, 1], [0, 0, 0, 1]]           # in P(Z), mixing the blocks
deep = [[1 + 4 * (i == j) if i == j else 4 * ((i + 2 * j) % 3) for j in range(4)] for i in range(4)]
for M, name in ((g, "parabolic element"), (deep, "deep letter")):
    C = mm(mm(L, [[Fr(v) for v in r] for r in M]), Li)
    check(all(v.denominator == 1 for r in C for v in r), name + " stays integral after conjugation")
Cg = mm(mm(L, [[Fr(v) for v in r] for r in g]), Li)
check(all(Cg[i][j] % 2 == 0 for i in range(2) for j in range(2, 4)), "the block off-diagonal part dies mod 2: limit in the Levi")
Cd = mm(mm(L, [[Fr(v) for v in r] for r in deep]), Li)
check(all((Cd[i][j] - (i == j)) % 2 == 0 for i in range(4) for j in range(4)), "deep letters still reduce to 1")

# ---------------------------------------------------------------------------
# [E] Modular symbols for Gamma_0(N), weight 2, N prime (plus quotient, exact)
# ---------------------------------------------------------------------------
def p1_index(c, d, N):
    c %= N; d %= N
    if c == 0:
        return N if d != 0 else None
    return (d * pow(c, -1, N)) % N          # (1 : d/c)
def p1_rep(i, N):
    return (0, 1) if i == N else (1, i)

def rref(rows, ncols):
    """Fully reduced row echelon form; returns dict pivot_col -> row(dict), rows normalized."""
    piv = {}
    for r in rows:
        r = {k: Fr(v) for k, v in r.items() if v}
        for k in [k for k in r if k in piv]:
            if k in r:
                f = r[k]
                for kk, vv in piv[k].items():
                    nv = r.get(kk, 0) - f * vv
                    if nv: r[kk] = nv
                    else: r.pop(kk, None)
        if not r: continue
        k = min(r); f = r[k]
        r = {kk: vv / f for kk, vv in r.items()}
        for pk, row in piv.items():
            if k in row:
                g = row[k]
                for kk, vv in r.items():
                    nv = row.get(kk, 0) - g * vv
                    if nv: row[kk] = nv
                    else: row.pop(kk, None)
        piv[k] = r
    return piv

class ModSym:
    def __init__(self, N, sign=1):
        self.N = N
        n = N + 1
        rels = []
        for i in range(n):
            c, d = p1_rep(i, N)
            j = p1_index(d, -c, N)              # S
            r = {i: Fr(1)}; r[j] = r.get(j, 0) + 1
            rels.append(r)
            j1 = p1_index(d, -c - d, N); j2 = p1_index(-c - d, c, N)   # T, T^2
            r = {}
            for jj in (i, j1, j2):
                r[jj] = r.get(jj, 0) + 1
            rels.append(r)
            js = p1_index(-c, d, N)             # star
            r = {i: Fr(1)}; r[js] = r.get(js, 0) - sign
            rels.append(r)
        self.piv = rref(rels, n)
        self.free = [i for i in range(n) if i not in self.piv]
        self.pos = {f: k for k, f in enumerate(self.free)}
        self.dim = len(self.free)
    def reduce_sym(self, i):
        v = [Fr(0)] * self.dim
        if i in self.piv:
            for k, val in self.piv[i].items():
                if k != i:
                    v[self.pos[k]] -= val
        else:
            v[self.pos[i]] = Fr(1)
        return v
    def merel(self, n):
        mats = []
        for a in range(1, n + 1):
            for d in range(1, n + 1):
                bc = a * d - n
                if bc < 0: continue
                for b in range(0, a):
                    if b == 0:
                        if bc == 0:
                            for c in range(0, d): mats.append((a, 0, c, d))
                        continue
                    if bc % b: continue
                    c = bc // b
                    if c < d: mats.append((a, b, c, d))
        return mats
    def hecke(self, n):
        mats = self.merel(n); N = self.N
        cols = []
        for f in self.free:
            c, d = p1_rep(f, N)
            v = [Fr(0)] * self.dim
            for (a, b, cc, dd) in mats:
                j = p1_index(c * a + d * cc, c * b + d * dd, N)
                if j is None: continue
                w = self.reduce_sym(j)
                for k in range(self.dim):
                    if w[k]: v[k] += w[k]
            cols.append(v)
        return [[cols[j][i] for j in range(self.dim)] for i in range(self.dim)]  # matrix acting on column vectors
    def boundary(self):
        # delta(c:d) = [cusp(c)] - [cusp(d)], cusps infinity (N|c) and 0; functional: coefficient of infinity
        N = self.N
        def delta(i):
            c, d = p1_rep(i, N)
            return (1 if c % N == 0 else 0) - (1 if d % N == 0 else 0)
        return [Fr(delta(f)) for f in self.free]

def matmul(A, B):
    n, m, p = len(A), len(B), len(B[0])
    return [[sum(A[i][k] * B[k][j] for k in range(m) if A[i][k]) for j in range(p)] for i in range(n)]
def kernel(A):
    # A: rows x cols over Fr; returns basis of kernel (list of column vectors)
    rows = [dict((j, v) for j, v in enumerate(r) if v) for r in A]
    ncols = len(A[0]) if A else 0
    piv = rref(rows, ncols)
    freec = [j for j in range(ncols) if j not in piv]
    basis = []
    for fcol in freec:
        v = [Fr(0)] * ncols; v[fcol] = Fr(1)
        for pc, row in piv.items():
            v[pc] = -row.get(fcol, 0)
        basis.append(v)
    return basis
def restrict(M, B):
    # M acts on column vectors; B list of basis vectors spanning invariant subspace; return matrix in that basis
    import copy
    n = len(B); dim = len(B[0])
    # solve for coordinates: build matrix with columns B
    # use rref on augmented system for each image
    cols = [[sum(M[i][k] * b[k] for k in range(dim) if b[k]) for i in range(dim)] for b in B]
    # coordinates via least: choose n independent rows of B-matrix
    Bm = [[B[j][i] for j in range(n)] for i in range(dim)]
    # pick pivot rows
    rows = []
    sel = []
    piv = {}
    for i in range(dim):
        r = dict((j, v) for j, v in enumerate(Bm[i]) if v)
        test = rref([dict(rr) for rr in rows] + [r], n)
        if len(test) > len(rows):
            rows.append(r); sel.append(i)
        if len(rows) == n: break
    S = [[Bm[i][j] for j in range(n)] for i in sel]
    Sinv = inverse(S)
    out = []
    for c in cols:
        cs = [c[i] for i in sel]
        out.append([sum(Sinv[r][k] * cs[k] for k in range(n)) for r in range(n)])
    return [[out[j][i] for j in range(n)] for i in range(n)]
def inverse(A):
    n = len(A)
    M = [list(r) + [Fr(int(i == j)) for j in range(n)] for i, r in enumerate(A)]
    for c in range(n):
        p = next(r for r in range(c, n) if M[r][c] != 0)
        M[c], M[p] = M[p], M[c]
        f = M[c][c]; M[c] = [x / f for x in M[c]]
        for r in range(n):
            if r != c and M[r][c] != 0:
                g = M[r][c]; M[r] = [x - g * y for x, y in zip(M[r], M[c])]
    return [r[n:] for r in M]
def charpoly(A):
    # Faddeev-LeVerrier (exact)
    n = len(A)
    Mk = [[Fr(0)] * n for _ in range(n)]
    coeffs = [Fr(1)]
    I = [[Fr(int(i == j)) for j in range(n)] for i in range(n)]
    for k in range(1, n + 1):
        Mk = matmul(A, Mk) if k > 1 else [r[:] for r in I]
        if k > 1:
            Mk = [[Mk[i][j] + coeffs[-1] * I[i][j] for j in range(n)] for i in range(n)]
        AM = matmul(A, Mk)
        ck = -sum(AM[i][i] for i in range(n)) / k
        coeffs.append(ck)
    return coeffs   # x^n + c1 x^{n-1} + ... + cn

import itertools
def poly_roots(coeffs):
    n = len(coeffs) - 1
    c = [complex(float(x)) for x in coeffs]
    f = lambda z: sum(ci * z ** (n - i) for i, ci in enumerate(c))
    R = 1 + max(abs(x) for x in c[1:])
    z = [R * cmath.exp(2j * cmath.pi * (k + 0.25) / n) for k in range(n)]
    for _ in range(3000):
        nz = []
        for i in range(n):
            d = 1
            for j in range(n):
                if j != i: d *= (z[i] - z[j])
            nz.append(z[i] - f(z[i]) / d)
        done = max(abs(a - b) for a, b in zip(nz, z)) < 1e-14 * R
        z = nz
        if done: break
    return z
def factor_Q(coeffs):
    rs = poly_roots(coeffs); remaining = list(range(len(rs))); factors = []
    while remaining:
        found = None
        for size in range(1, len(remaining) + 1):
            for sub in combinations(remaining, size):
                if remaining[0] not in sub: continue
                p = [1]
                for i in sub:
                    p = [a - rs[i] * b for a, b in zip(p + [0], [0] + p)]
                if all(abs(x.imag) < 1e-6 and abs(x.real - round(x.real)) < 1e-6 for x in p):
                    found = (sub, [Fr(round(x.real)) for x in p]); break
            if found: break
        factors.append(found[1]); remaining = [i for i in remaining if i not in found[0]]
    prod_ = [Fr(1)]
    for fct in factors:
        prod_ = [sum(prod_[i] * fct[k - i] for i in range(len(prod_)) if 0 <= k - i < len(fct)) for k in range(len(prod_) + len(fct) - 1)]
    check(prod_ == list(coeffs), "exact factorization over Q")
    return factors
def polyval_mat(coeffs, A):
    n = len(A); R = [[Fr(0)] * n for _ in range(n)]
    for c in coeffs:
        R = matmul(R, A)
        for i in range(n): R[i][i] += c
    return R
# F_2[x] with bitmasks
def f2_mod(a, g):
    dg = g.bit_length() - 1
    while a and a.bit_length() - 1 >= dg:
        a ^= g << (a.bit_length() - 1 - dg)
    return a
def f2_mul(a, b):
    r = 0
    while b:
        if b & 1: r ^= a
        a <<= 1; b >>= 1
    return r
def f2_irreducibles(maxdeg):
    irr = []
    for d in range(1, maxdeg + 1):
        for g in range(1 << d, 1 << (d + 1)):
            if all(f2_mod(g, h) for h in irr if (h.bit_length() - 1) <= d // 2):
                irr.append(g)
    return irr
IRR = f2_irreducibles(8)
def f2_factor(f):
    fac = []
    for h in IRR:
        if h.bit_length() > f.bit_length(): break
        while f != 1 and f2_mod(f, h) == 0:
            q = 0; a = f; dh = h.bit_length() - 1
            while a and a.bit_length() - 1 >= dh:
                s = a.bit_length() - 1 - dh; q |= 1 << s; a ^= h << s
            f = q; fac.append(h)
    if f != 1: fac.append(f)
    return fac
def primes_upto(n):
    return [p for p in range(2, n + 1) if all(p % q for q in range(2, isqrt(p) + 1))]

def newform_orbits(N, LMAX, combo=(3,)):
    M = ModSym(N); K = kernel([M.boundary()]); gdim = len(K)
    H = {l: restrict(M.hecke(l), K) for l in primes_upto(LMAX) if l != N}
    T = [[sum(H[p][i][j] for p in combo) for j in range(gdim)] for i in range(gdim)]
    facs = factor_Q(charpoly(T))
    check(len(set(map(tuple, facs))) == len(facs), "squarefree generic operator")
    orbits = []
    for Q in facs:
        d = len(Q) - 1
        V = kernel(polyval_mat(Q, T)); check(len(V) == d, "orbit dimension")
        TV = restrict(T, V)
        powers = [[[Fr(int(i == j)) for j in range(d)] for i in range(d)]]
        for _ in range(d - 1): powers.append(matmul(powers[-1], TV))
        Amat = [[powers[k][i][j] for k in range(d)] for i in range(d) for j in range(d)]
        sel, rows = [], []
        for ri, row in enumerate(Amat):
            test = rref([dict((k, v) for k, v in enumerate(rr) if v) for rr in rows + [row]], d)
            if len(test) > len(rows): rows.append(row); sel.append(ri)
            if len(rows) == d: break
        Si = inverse([Amat[i] for i in sel])
        a = {}
        for l, Hl in H.items():
            HV = restrict(Hl, V)
            rhs = [HV[i][j] for i in range(d) for j in range(d)]
            c = [sum(Si[r][k] * rhs[sel[k]] for k in range(d)) for r in range(d)]
            check(all(sum(Amat[i][k] * c[k] for k in range(d)) == rhs[i] for i in range(len(Amat))), "Hecke operator is a polynomial in T")
            a[l] = c
        orbits.append((Q, a))
    return M, H, orbits

def reduce_mod(c, h):     # c: rational coefficients in the power basis of alpha; h: F_2 modulus
    val = 0
    for k, ck in enumerate(c):
        check(ck.denominator % 2 == 1, "2-integral coefficient")
        if (ck.numerator * pow(ck.denominator, -1, 2)) % 2:
            xk = 1
            for _ in range(k): xk = f2_mod(f2_mul(xk, 2), h)
            val ^= xk
    return f2_mod(val, h)
def legendre(a, p):
    a %= p
    return 0 if a == 0 else (1 if pow(a, (p - 1) // 2, p) == 1 else -1)
def residual_type(N, a, h):
    red = {l: reduce_mod(c, h) for l, c in a.items()}
    odd = sorted(l for l in red if l != 2)
    byclass, nonred = {}, None
    for l in odd:
        if l % N in byclass and byclass[l % N][1] != red[l]:
            nonred = (byclass[l % N][0], l); break
        byclass.setdefault(l % N, (l, red[l]))
    Ns = N if N % 4 == 1 else -N
    nondih = {D: next((l for l in odd if legendre(D, l) == -1 and red[l] != 0), None)
              for D in (-1, 2, -2, Ns, -Ns, 2 * Ns, -2 * Ns)}
    return red, nonred, nondih

# validation at small levels
for N, op, expect in ((11, 2, [1, 2]), (11, 3, [1, 1]), (23, 2, [1, 1, -1]), (23, 3, [1, 0, -5]),
                      (37, 2, [1, 2, 0]), (37, 3, [1, 2, -3]), (41, 2, [1, 1, -5, -1])):
    M = ModSym(N); K = kernel([M.boundary()])
    check(charpoly(restrict(M.hecke(op), K)) == [Fr(x) for x in expect], "known Hecke polynomial N=%d T_%d" % (N, op))

REPORT = {}
for N in (67, 97):
    M, H, orbits = newform_orbits(N, 200)
    K = kernel([M.boundary()])
    T2, T3 = H[2], H[3]
    T6 = restrict(M.hecke(6), K); T4 = restrict(M.hecke(4), K)
    check(matmul(T2, T3) == T6 and matmul(T2, T3) == matmul(T3, T2), "T2 T3 = T6 = T3 T2 (N=%d)" % N)
    check(T4 == [[matmul(T2, T2)[i][j] - 2 * (i == j) for j in range(len(T2))] for i in range(len(T2))], "T4 = T2^2 - 2")
    for Q, a in orbits:
        d = len(Q) - 1
        roots = poly_roots(Q)
        for l in (2, 3, 5, 7, 11, 13):
            for r in roots:
                val = sum(complex(float(ck)) * r ** k for k, ck in enumerate(a[l]))
                check(abs(val.imag) < 1e-6 and abs(val.real) <= 2 * l ** 0.5 + 1e-6, "Ramanujan bound")
        Q2 = 0
        for cf in Q: Q2 = (Q2 << 1) | (int(cf) & 1)
        fac2 = f2_factor(Q2)
        check(len(set(fac2)) == len(fac2), "alpha-polynomial squarefree mod 2: 2 unramified, Z[alpha] 2-maximal")
        REPORT[(N, tuple(int(x) for x in Q))] = []
        for h in fac2:
            red, nonred, nondih = residual_type(N, a, h)
            REPORT[(N, tuple(int(x) for x in Q))].append((h.bit_length() - 1, red, nonred, nondih))

# level 97, the 4-dimensional orbit: alpha^4 - 5 alpha^2 - alpha + 4 = 0 (alpha = T_3 eigenvalue)
key97 = (97, (1, 0, -5, -1, 4))
check(key97 in REPORT, "the 4-dimensional orbit at level 97")
# irreducible over Q: mod-2 pattern (1,3) and no rational root
Qf = lambda x: x ** 4 - 5 * x * x - x + 4
check(all(Qf(x) != 0 for x in (1, -1, 2, -2, 4, -4)), "no rational root")
(deg1, red1, nonred1, nondih1), (deg3, red3, nonred3, nondih3) = sorted(REPORT[key97], key=lambda t: t[0])
check(deg1 == 1 and deg3 == 3, "2 = lambda_1 lambda_3 with residue degrees 1 and 3")
# lambda_3: irreducible and non-dihedral, hence image contains SL_2(F_8): nonsolvable
check(nonred3 == (3, 197) and 197 % 97 == 3, "a_3 and a_197 differ mod lambda_3 although 197 = 3 mod 97")
check(all(v is not None for v in nondih3.values()), "non-dihedral for all seven quadratic fields")
check(any(v not in (0, 1) for v in red3.values()), "traces generate F_8")
# lambda_1: residue field F_2, hence solvable; in fact Eisenstein (Sturm bound (97+1)/6 < 17)
check(all(red1[l] == 0 for l in red1 if l != 2) and red1[2] == 1, "a_l = 1 + l mod lambda_1 for all l <= 200")
def a_n_mod(n, red):      # multiplicative extension mod 2 (weight 2, trivial character, n < 97)
    out = 1; m = n
    for p in primes_upto(n):
        e = 0
        while m % p == 0: m //= p; e += 1
        if e:
            # a_{p^e} = a_p a_{p^{e-1}} - p a_{p^{e-2}}  (mod 2, p odd: - p = +1; p = 2: -2 = 0)
            prev2, prev1 = 1, red[p]
            for _ in range(e - 1):
                prev2, prev1 = prev1, (prev1 * red[p] + (0 if p == 2 else prev2)) % 2
            out = (out * prev1) % 2
    return out
check(all(a_n_mod(n, red1) == sum(dd for dd in range(1, n + 1) if n % dd == 0) % 2 for n in range(1, 18)),
      "a_n = sigma_1(n) mod lambda_1 for n <= 17 (Sturm)")
check((97 - 1) // 24 == 4, "Eisenstein constant (N-1)/24 = 4 is even")
# level 67: 2 inert in both quadratic Hecke fields, image nonsolvable (hard core)
hard = [k for k in REPORT if k[0] == 67 and len(k[1]) == 3]
check(len(hard) == 2, "two quadratic orbits at level 67")
for k in hard:
    (dg, red, nonred, nondih), = REPORT[k]
    check(dg == 2 and nonred is not None and nonred[0] % 67 == nonred[1] % 67, "irreducible at the inert prime")
    check(all(v is not None for v in nondih.values()), "non-dihedral: image contains SL_2(F_4) = A_5")

# ---------------------------------------------------------------------------
# [F] Diagram bookkeeping
# ---------------------------------------------------------------------------
g5, r5 = 45, 5
check(g5 ** 2 == 2025 and 78 ** 2 == 6084, "local-degree thresholds f_v > g^2 for D5 alone and with E6")
check((g5 - r5) // 2 == 20, "u = 20 positive roots in D5")

print("level 97 orbit a^4-5a^2-a+4: lambda_1 Eisenstein, lambda_3 nonsolvable; witnesses", nonred3, nondih3)
print("level 67 quadratic orbits: 2 inert, nonsolvable (hard core)")
print("half-spin counterexample without eigenvalue 1:", COUNTER[0], COUNTER[1])
print("checks passed:", N_CHECKS)
