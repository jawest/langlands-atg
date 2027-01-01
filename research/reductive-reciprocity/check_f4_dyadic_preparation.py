#!/usr/bin/env python3
"""Reproducible checks for F4-DYADIC-PREPARATION.md (standard library only).

Run:  python3 -I check_f4_dyadic_preparation.py     (about 20 s)
Every check raises on failure; the last line prints the number of checks.
"""
from fractions import Fraction as Fr
from itertools import product, combinations
from math import gcd, isqrt
import cmath

N_CHECKS = 0
def check(cond, msg):
    global N_CHECKS
    if not cond:
        raise AssertionError(msg)
    N_CHECKS += 1

# ---------------------------------------------------------------------------
# Weight-2 modular symbols for Gamma_0(N), N prime (plus quotient, exact over Q)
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


def f2_order(a, h):
    if a == 0:
        return 0
    x, k = a, 1
    while x != 1:
        x = f2_mod(f2_mul(x, a), h); k += 1
    return k
def odd_part(n):
    while n and n % 2 == 0:
        n //= 2
    return n

# validation at small levels (known Hecke polynomials)
for N, op, expect in ((11, 2, [1, 2]), (23, 2, [1, 1, -1]), (37, 3, [1, 2, -3]), (41, 2, [1, 1, -5, -1])):
    M = ModSym(N); K = kernel([M.boundary()])
    check(charpoly(restrict(M.hecke(op), K)) == [Fr(x) for x in expect], "known Hecke polynomial N=%d" % N)

# ---------------------------------------------------------------------------
# [A] Dyadic data at prime levels: residue degree, global type, a_2 and the forced odd degree
# ---------------------------------------------------------------------------
LEVELS = (17, 67, 73, 89, 97, 113)
ROWS = []
for N in LEVELS:
    M, H, orbits = newform_orbits(N, 60)
    B = (N + 1) // 6 + 1                        # Sturm bound for the Hecke algebra of M_2(Gamma_0(N))
    for Q, a in orbits:
        Q2 = 0
        for cf in Q: Q2 = (Q2 << 1) | (int(cf) & 1)
        fac2 = f2_factor(Q2)
        if len(set(fac2)) != len(fac2):
            continue                            # 2 ramified or index even: not used below
        for h in fac2:
            fdeg = h.bit_length() - 1
            red = {l: reduce_mod(c, h) for l, c in a.items()}
            a2 = red[2]
            # Eisenstein test through the Sturm bound: a_n = sigma_1(n) mod lambda for n <= B (n < N)
            def a_n(n):
                out = 1; m = n
                for p in primes_upto(n):
                    e = 0
                    while m % p == 0: m //= p; e += 1
                    if e:
                        prev2, prev1 = 1, red[p]
                        for _ in range(e - 1):
                            nxt = f2_mul(prev1, red[p]) ^ (0 if p == 2 else prev2)
                            prev2, prev1 = prev1, f2_mod(nxt, h)
                        out = f2_mod(f2_mul(out, prev1), h)
                return out
            eis = all(a_n(n) == (sum(d for d in range(1, n + 1) if n % d == 0) % 2) for n in range(1, B + 1))
            if eis:
                check(all(red[l] == 0 for l in red if l != 2) and a2 == 1, "Eisenstein prime: a_l = 0 (l odd), a_2 = 1")
            ordinary = a2 != 0
            forced = odd_part(f2_order(a2, h)) if ordinary else None
            ROWS.append((N, tuple(int(x) for x in Q), fdeg, eis, a2, forced))
def rows_for(N):
    return [r for r in ROWS if r[0] == N]
# level 97, 4-dimensional orbit: lambda_1 Eisenstein with nothing forced, lambda_3 forces 7
r97 = [r for r in rows_for(97) if r[1] == (1, 0, -5, -1, 4)]
check(sorted((r[2], r[3], r[5]) for r in r97) == [(1, True, 1), (3, False, 7)], "97: (f=1, Eisenstein, odd part 1) and (f=3, 7)")
r97b = [r for r in rows_for(97) if r[1] == (1, 4, 3, -1)]
check([(r[2], r[5]) for r in r97b] == [(3, 7)], "97, 3-dimensional orbit: inert, forced 7")
r67 = [r for r in rows_for(67) if len(r[1]) == 3]
check(len(r67) == 2 and all(r[2] == 2 and r[5] == 3 for r in r67), "67: both quadratic orbits inert, a_2 of order 3")
for N in (17, 73, 89, 113):
    check(any(r[2] == 1 and r[3] and r[5] == 1 for r in rows_for(N)), "Eisenstein dyadic prime of degree one at N=%d" % N)
check(all(N % 8 == 1 for N in (17, 73, 89, 97, 113)), "Mazur: N = 1 mod 8 at every Eisenstein level used")

# ---------------------------------------------------------------------------
# [B] The local forcing: a tower of prime cyclic steps reaches residue degree divisible by q
#     only through a step of degree q (local degree of a prime cyclic step is 1 or p)
# ---------------------------------------------------------------------------
def reachable_local_degrees(step_primes, depth):
    degs = {1}
    for _ in range(depth):
        degs |= {d * p for d in degs for p in step_primes}
    return degs
for q in (3, 7):
    for S in ({2}, {2, 5}, {2, 3, 5}, {2, 7}, {2, 3}):
        ok = any(d % q == 0 for d in reachable_local_degrees(S, 6))
        check(ok == (q in S), "residue degree divisible by %d needs a step of degree %d" % (q, q))

# ---------------------------------------------------------------------------
# [C] Perfectness of SL_2(F_4) = A_5 and SL_2(F_8): no cyclic quotient of order 3 or 7
# ---------------------------------------------------------------------------
def sl2_elements(h):
    q = 1 << (h.bit_length() - 1)
    els = []
    for a, b, c, d in product(range(q), repeat=4):
        if f2_mod(f2_mul(a, d) ^ f2_mul(b, c), h) == 1:
            els.append((a, b, c, d))
    return els
def mulm(x, y, h):
    a, b, c, d = x; e, f, g, k = y
    return (f2_mod(f2_mul(a, e) ^ f2_mul(b, g), h), f2_mod(f2_mul(a, f) ^ f2_mul(b, k), h),
            f2_mod(f2_mul(c, e) ^ f2_mul(d, g), h), f2_mod(f2_mul(c, f) ^ f2_mul(d, k), h))
def inv(x):
    a, b, c, d = x
    return (d, b, c, a)          # char 2, det 1
def derived_order(h):
    G = sl2_elements(h)
    comms = {mulm(mulm(x, y, h), mulm(inv(x), inv(y), h), h) for x in G[:40] for y in G}
    span = set(comms); frontier = list(span)
    while frontier:
        new = []
        for x in frontier:
            for y in list(comms)[:60]:
                z = mulm(x, y, h)
                if z not in span:
                    span.add(z); new.append(z)
        frontier = new
    return len(G), len(span)
for h, order in ((0b111, 60), (0b1011, 504)):
    n, dn = derived_order(h)
    check(n == order and dn == order, "SL_2(F_%d) has order %d and is perfect" % (1 << (h.bit_length() - 1), order))

# ---------------------------------------------------------------------------
# [D] Fields: Q(mu_48) is 2-primary; cubic and septic starting fields with 2 inert
# ---------------------------------------------------------------------------
U48 = [a for a in range(1, 48) if gcd(a, 48) == 1]
check(len(U48) == 16 and all(pow(a, 4, 48) == 1 for a in U48), "(Z/48)^x has order 16 and exponent dividing 4")
def residue_degree(p, N, Hsub):
    Hs = set(Hsub); x, f = p % N, 1
    while x not in Hs:
        x = x * p % N; f += 1
    return f
check(residue_degree(2, 7, [1, 6]) == 3, "2 inert in Q(zeta_7)^+")
H29 = sorted({pow(a, 7, 29) for a in range(1, 29)})
check(len(H29) == 4 and residue_degree(2, 29, H29) == 7, "2 inert in the septic subfield of Q(zeta_29)")
check(all(pow(a, 2, 7) != 1 or a in (1, 6) for a in range(1, 7)), "Q(zeta_7)^+ = fixed field of {+-1}")
check(residue_degree(67, 7, [1, 6]) == 3, "67 inert in Q(zeta_7)^+ (Steinberg stays Steinberg)")

# ---------------------------------------------------------------------------
# [E] Trace-loss monoids (F4-TOWER-LOSS): protected upper counts
# ---------------------------------------------------------------------------
def protected(step_primes, bound=60):
    reach = {0}
    for _ in range(bound):
        reach |= {x + p for x in reach for p in step_primes if x + p <= bound}
    return [m for m in range(1, bound + 1) if m not in reach]
check(protected({2}) == [m for m in range(1, 61) if m % 2], "all-quadratic: every odd count protected")
check(protected({2, 7}) == [1, 3, 5], "degrees 2 and 7: protected counts 1, 3, 5")
check(protected({2, 3}) == [1], "degrees 2 and 3: only 1 protected")
check(protected({2, 5, 7}) == [1, 3], "adding 5 leaves 1, 3")

# ---------------------------------------------------------------------------
# [F] Connected Weil powers at a Steinberg prime: auxiliary Delta has non-root-of-unity ratio
# ---------------------------------------------------------------------------
NMAX = 120
def sig(n, k):
    return sum(d ** k for d in range(1, n + 1) if n % d == 0)
def mulq(a, b):
    c = [0] * NMAX
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b[:NMAX - i]):
                c[i + j] += x * y
    return c
E4 = [1] + [240 * sig(n, 3) for n in range(1, NMAX)]
E6 = [1] + [-504 * sig(n, 5) for n in range(1, NMAX)]
TAU = [(x - y) // 1728 for x, y in zip(mulq(mulq(E4, E4), E4), mulq(E6, E6))]
check(TAU[2] == -24 and TAU[3] == 252, "Ramanujan tau")
for N in (67, 97):
    t = TAU[N]
    # alpha/beta is a root of unity iff tau(N)^2 / N^11 lies in {0,1,2,3}
    check(t != 0 and all(t * t != c * N ** 11 for c in (1, 2, 3)), "Delta: Satake ratio at %d is not a root of unity" % N)
# In general a relation N^a (alpha/beta)^b = 1 forces a = 0 (absolute values), so the component
# group of the joint Weil closure has order dividing that of alpha/beta. For an unramified weight-k
# auxiliary, alpha/beta has order m in {3,4,6} iff a_N^2 = c N^(k-1) with c = 1, 2, 3; for k-1 odd and
# N prime > 3 this is impossible, so the component group has order 1 or 2 (a_N = 0).
for k in range(2, 40, 2):
    for c in (1, 2, 3):
        check(all(c * N ** (k - 1) != isqrt(c * N ** (k - 1)) ** 2 for N in (67, 97)), "c N^(k-1) is not a square")

# ---------------------------------------------------------------------------
# [G] Centres of the simply connected groups used: all 2-groups (central lifts, component groups)
# ---------------------------------------------------------------------------
def det_int(M):
    M = [list(map(Fr, r)) for r in M]; n = len(M); d = Fr(1)
    for c in range(n):
        p = next(i for i in range(c, n) if M[i][c] != 0)
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for i in range(c + 1, n):
            f = M[i][c] / M[c][c]; M[i] = [a - f * b for a, b in zip(M[i], M[c])]
    return d
def cartan_D(n):
    C = [[2 if i == j else (-1 if abs(i - j) == 1 and max(i, j) < n - 1 else 0) for j in range(n)] for i in range(n)]
    C[n - 3][n - 1] = C[n - 1][n - 3] = -1
    return C
def cartan_E6():
    C = [[2 if i == j else (-1 if abs(i - j) == 1 else 0) for j in range(5)] for i in range(5)]
    C = [r + [0] for r in C] + [[0] * 6]
    C[5][5] = 2; C[2][5] = C[5][2] = -1
    return C
for n in (5, 10, 15):
    check(det_int(cartan_D(n)) == 4, "|Z(Spin_%d)| = 4: central lifts and component groups are 2-groups" % (2 * n))
check(det_int(cartan_E6()) == 3, "|Z(E6^sc)| = 3 (not used: the fold lands in E6^sc, beta = 1)")

print("dyadic rows (N, orbit, residue degree, Eisenstein, a_2, forced odd part):")
for r in ROWS:
    print("  ", r)
print("checks passed:", N_CHECKS)
