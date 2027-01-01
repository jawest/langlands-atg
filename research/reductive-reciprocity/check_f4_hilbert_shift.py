#!/usr/bin/env python3
"""Reproducible checks for F4-HILBERT-SHIFT.md (standard library only).

Run:  python3 -I check_f4_hilbert_shift.py        (about 15 s)
Every check raises on failure; the last line prints the number of checks.
"""
from fractions import Fraction as Fr
from math import comb, gcd, pi, log, isqrt, prod
from itertools import product, permutations

N_CHECKS = 0
def check(cond, msg):
    global N_CHECKS
    if not cond:
        raise AssertionError(msg)
    N_CHECKS += 1

def v2(x):
    x = Fr(x)
    if x == 0:
        return 10 ** 9
    n, d, v = x.numerator, x.denominator, 0
    while n % 2 == 0:
        n //= 2; v += 1
    while d % 2 == 0:
        d //= 2; v -= 1
    return v

# ---------------------------------------------------------------------------
# Bernoulli numbers and zeta values of abelian totally real fields
# ---------------------------------------------------------------------------
def bernoulli(n):
    B = [Fr(1)]
    for m in range(1, n + 1):
        B.append(-sum(comb(m + 1, k) * B[k] for k in range(m)) / Fr(m + 1))
    return B
WMAX = 64
B = bernoulli(WMAX)
def Bpoly_table(w, f):
    # B_w(a/f) for a = 1..f, exact
    cs = [comb(w, k) * B[k] for k in range(w + 1)]
    out = []
    for a in range(1, f + 1):
        x = Fr(a, f)
        out.append(sum(c * x ** (w - k) for k, c in enumerate(cs) if c))
    return out

def kronecker(D, n):
    """Kronecker symbol (D/n) for D a fundamental discriminant > 0, n >= 1."""
    def leg(a, p):
        a %= p
        return 0 if a == 0 else (1 if pow(a, (p - 1) // 2, p) == 1 else -1)
    res, m, p = 1, n, 2
    while m > 1:
        if p * p > m:
            p = m
        if m % p == 0:
            e = 0
            while m % p == 0:
                m //= p; e += 1
            if p == 2:
                s = 0 if D % 2 == 0 else (1 if D % 8 in (1, 7) else -1)
            else:
                s = leg(D, p)
            res *= s ** e
        p = 3 if p == 2 else p + 2
    return res

def fundamental(D):
    if D % 4 == 1:
        m = D
    elif D % 4 == 0 and (D // 4) % 4 in (2, 3):
        m = D // 4
    else:
        return False
    return all(m % (q * q) for q in range(2, isqrt(m) + 1))

def zeta_quadratic(w, D):
    tab = Bpoly_table(w, D)
    Bchi = Fr(D) ** (w - 1) * sum(kronecker(D, a) * tab[a - 1] for a in range(1, D + 1))
    return (-B[w] / w) * (-Bchi / w)

# [A] Eisenstein normalization cross-check: Siegel-Zagier formula for real quadratic fields
def sigma1(n):
    return sum(d for d in range(1, n + 1) if n % d == 0)
QUAD = [D for D in range(5, 1000) if fundamental(D)]
check(len(QUAD) == 302, "302 real quadratic fields with D < 1000")
for D in QUAD:
    z = zeta_quadratic(2, D)
    S = sum(sigma1((D - b * b) // 4) for b in range(-isqrt(D - 1), isqrt(D - 1) + 1)
            if (D - b * b) % 4 == 0 and b * b < D)
    check(z == Fr(S, 60), "Siegel-Zagier zeta_F(-1) = S/60 matches Bernoulli, D=%d" % D)
check(zeta_quadratic(2, 5) == Fr(1, 30) and zeta_quadratic(2, 8) == Fr(1, 12), "zeta(-1) for Q(sqrt5), Q(sqrt2)")
check(4 / zeta_quadratic(2, 5) == 120 and 4 / zeta_quadratic(2, 8) == 48, "E2 = 1 + 120 sum, resp. 1 + 48 sum")

# [B] condition (E_F): v2(zeta_F(1-w)) <= d-1 for some even w >= 2
EF_QUAD = {}
for D in QUAD:
    for w in (2, 4, 8, 16, 32, 64):
        if v2(zeta_quadratic(w, D)) <= 1:
            EF_QUAD[D] = w
            break
    else:
        raise AssertionError("(E_F) not found up to w=64 for D=%d" % D)
hist = {}
for w in EF_QUAD.values():
    hist[w] = hist.get(w, 0) + 1
check(hist == {2: 252, 4: 27, 8: 13, 16: 7, 32: 1, 64: 2}, "distribution of minimal shift weights")
# 2-adic pole: the L-part stabilizes while v2(zeta_Q(1-w)) = -1 - v2(w)
for D in (508, 645):
    vals = []
    for w in (8, 16, 32, 64):
        tab = Bpoly_table(w, D)
        Bchi = Fr(D) ** (w - 1) * sum(kronecker(D, a) * tab[a - 1] for a in range(1, D + 1))
        vals.append(v2(Bchi / w))
        check(v2(B[w] / w) == -1 - v2(w), "von Staudt: v2(B_w/w) = -1 - v2(w)")
    check(vals[-2:] == [8, 8], "v2 of L(1-w, chi_D) stabilizes at 8 for w = 32, 64, D=%d" % D)

# cyclotomic arithmetic for characters of cyclic (Z/N)^x
def cyclotomic_poly(m):
    def div(a, b):
        a = a[:]; q = [0] * (len(a) - len(b) + 1)
        while len(a) >= len(b):
            c = a[-1] // b[-1]; d = len(a) - len(b); q[d] = c
            for i, x in enumerate(b):
                a[i + d] -= c * x
            while a and a[-1] == 0:
                a.pop()
        return q
    P = [-1] + [0] * (m - 1) + [1]
    for d in range(1, m):
        if m % d == 0:
            P = div(P, cyclotomic_poly(d))
    return P
class Cyc:
    def __init__(s, m, c):
        s.m, s.P = m, cyclotomic_poly(m)
        s.n = len(s.P) - 1
        c = [Fr(x) for x in c]
        while len(c) > s.n:
            top = c.pop(); k = len(c) - s.n
            for i in range(s.n):
                c[k + i] -= top * s.P[i]
        s.c = c + [Fr(0)] * (s.n - len(c))
    def __mul__(s, o):
        r = [Fr(0)] * (2 * s.n)
        for i, a in enumerate(s.c):
            if a:
                for j, b in enumerate(o.c):
                    r[i + j] += a * b
        return Cyc(s.m, r)
    def __add__(s, o):
        return Cyc(s.m, [a + b for a, b in zip(s.c, o.c)])
    def scale(s, x):
        return Cyc(s.m, [a * x for a in s.c])
def zpow(m, k):
    c = [0] * m; c[k % m] = 1
    return Cyc(m, c)
def primroot(N):
    U = [a for a in range(1, N) if gcd(a, N) == 1]
    for g in U:
        if len({pow(g, i, N) for i in range(len(U))}) == len(U):
            return g
def zeta_abelian(w, N, d):
    """zeta_F(1-w) for the degree-d subfield F of Q(zeta_N), (Z/N)^x cyclic,
    all nontrivial characters of (Z/N)^x/H primitive of conductor N."""
    U = [a for a in range(1, N) if gcd(a, N) == 1]; g = primroot(N)
    ind = {pow(g, i, N): i for i in range(len(U))}
    tab = Bpoly_table(w, N); P = None
    for a in range(1, d):
        s = Cyc(d, [0])
        for x in U:
            s = s + zpow(d, a * ind[x]).scale(tab[x - 1])
        L = s.scale(-Fr(N) ** (w - 1) / w)
        P = L if P is None else P * L
    check(all(c == 0 for c in P.c[1:]), "product of L-values is rational")
    return (-B[w] / w) * P.c[0]
ABELIAN = [("Q(zeta7)+", 7, 3, Fr(-1, 21)), ("Q(zeta9)+", 9, 3, Fr(-1, 9)), ("cubic, conductor 13", 13, 3, Fr(-1, 3)),
           ("cubic, conductor 19", 19, 3, Fr(-1)), ("Q(zeta11)+", 11, 5, Fr(-20, 33)), ("quintic, conductor 31", 31, 5, Fr(-1100, 3)),
           ("Q(zeta13)+", 13, 6, Fr(152, 39))]
EF_REPORT = []
for name, N, d, expect in ABELIAN:
    z = zeta_abelian(2, N, d)
    check(z == expect, "zeta_F(-1) for " + name)
    check(v2(z) <= d - 1, "(E_F) at w = 2 for " + name)
    EF_REPORT.append((name, d, str(z), v2(Fr(2) ** d / z)))
check(zeta_abelian(2, 5, 2) == Fr(1, 30), "abelian routine reproduces Q(sqrt5)")

# the non-Galois totally real cubic x^3 - 6x - 2 (disc 756), exact by Siegel's formula
# zeta_F(-1) = -(1/63) * sum_{nu in d^-1, nu >> 0, tr nu = 1} sigma_1(nu d)   (M_6(SL2(Z)) = C E_6)
def real_roots(c):   # monic cubic x^3 + c2 x^2 + c1 x + c0, three real roots
    z = [complex(0.4, 0.9) ** k for k in range(3)]
    fx = lambda x: x ** 3 + c[2] * x * x + c[1] * x + c[0]
    for _ in range(300):
        z = [zi - fx(zi) / prod(zi - zj for j, zj in enumerate(z) if j != i) for i, zi in enumerate(z)]
    return sorted(x.real for x in z)
def siegel_cubic(c, ram):
    """c = [c0,c1,c2] of a monic cubic with O_F = Z[a]; ram: p -> splitting data at ramified p."""
    R = real_roots(c)
    fp = lambda x: 3 * x * x + 2 * c[2] * x + c[1]
    ev = lambda b, x: b[0] + b[1] * x + b[2] * x * x
    def mul(u, v):
        r = [0] * 5
        for i in range(3):
            for j in range(3):
                r[i + j] += u[i] * v[j]
        for k in (4, 3):
            t = r[k]; r[k] = 0
            for i in range(3):
                r[k - 3 + i] -= t * c[i]
        return r[:3]
    def norm(u):
        cols = [mul(u, e) for e in ((1, 0, 0), (0, 1, 0), (0, 0, 1))]
        M = [[cols[j][i] for j in range(3)] for i in range(3)]
        return (M[0][0] * (M[1][1] * M[2][2] - M[1][2] * M[2][1]) - M[0][1] * (M[1][0] * M[2][2] - M[1][2] * M[2][0])
                + M[0][2] * (M[1][0] * M[2][1] - M[1][1] * M[2][0]))
    fint = lambda x: x ** 3 + c[2] * x * x + c[1] * x + c[0]
    dfint = lambda x: 3 * x * x + 2 * c[2] * x + c[1]
    def lifts(p, M):
        rs = [r for r in range(p) if fint(r) % p == 0]
        out = []
        for r in rs:
            if dfint(r) % p == 0:
                continue
            x, mod = r, p
            for _ in range(M):
                mod *= p
                x = (x - fint(x) * pow(dfint(x), -1, mod)) % mod
            out.append(x)
        return rs, out
    def vp(n, p):
        if n == 0:
            return 10 ** 6
        v = 0
        while n % p == 0:
            n //= p; v += 1
        return v
    def factor(n):
        n = abs(n); out = {}; p = 2
        while p * p <= n:
            while n % p == 0:
                out[p] = out.get(p, 0) + 1; n //= p
            p += 1
        if n > 1:
            out[n] = out.get(n, 0) + 1
        return out
    S = 0; count = 0
    bound = int(max(abs(fp(x)) for x in R) + max(abs(x) for x in R) ** 2) + 2
    for b0 in range(-bound * 4, bound * 4 + 1):
        for b1 in range(-bound, bound + 1):
            beta = (b0, b1, 1)             # tr(beta/f'(a)) = 1 by Euler's formula
            nus = [ev(beta, x) / fp(x) for x in R]
            if not all(v > 0 for v in nus):
                continue
            check(abs(sum(nus) - 1) < 1e-9, "Euler trace formula")
            count += 1
            s = 1
            for p, a in factor(norm(beta)).items():
                if p in ram and ram[p] == "total":
                    parts = [(p, a)]
                elif p in ram:                    # p = P Q^2
                    rs, ls = lifts(p, a + 5)
                    check(len(ls) == 1, "one simple root at the partially ramified prime")
                    vP = min(vp(ev(beta, ls[0]), p), a)
                    parts = [(p, vP), (p, a - vP)]
                else:
                    rs, ls = lifts(p, a + 5)
                    if len(rs) == 3:
                        vs = [min(vp(ev(beta, r), p), a) for r in ls]
                        check(sum(vs) == a, "valuations add up")
                        parts = [(p, v) for v in vs]
                    elif len(rs) == 1:
                        v1 = min(vp(ev(beta, ls[0]), p), a)
                        check((a - v1) % 2 == 0, "degree-two prime")
                        parts = [(p, v1), (p * p, (a - v1) // 2)]
                    else:
                        check(a % 3 == 0, "inert prime")
                        parts = [(p ** 3, a // 3)]
                for q, e in parts:
                    s *= (q ** (e + 1) - 1) // (q - 1)
            S += s
    return Fr(-S, 63), count
z7, n7 = siegel_cubic([-1, -2, 1], {7: "total"})
check(z7 == Fr(-1, 21), "Siegel routine reproduces Q(zeta7)+")
# x^3 - 6x - 2: Eisenstein at 2; Dedekind at 3 and 7 (index prime to 42), disc 756
fc = lambda x: x ** 3 - 6 * x - 2
check(-4 * (-6) ** 3 - 27 * (-2) ** 2 == 756 == 2 ** 2 * 3 ** 3 * 7, "disc = 756")
check(all(cf % 2 == 0 for cf in (-6, -2)) and (-2) % 4 != 0, "Eisenstein at 2: 2 totally ramified")
# Dedekind: f = (x+1)^3 mod 3 and (f - (x+1)^3)/3 = -x^2 - 3x - 1 nonzero at x = -1 mod 3
check(all((fc(x) - (x + 1) ** 3) % 3 == 0 for x in range(9)) and (-1 + 3 - 1) % 3 != 0, "3 does not divide the index")
# f = (x-1)(x-3)^2 mod 7 and (f - (x-1)(x-3)^2)/7 = x^2 - 3x + 1, nonzero at x = 3 mod 7
check(all((fc(x) - (x - 1) * (x - 3) ** 2) % 7 == 0 for x in range(21)) and (9 - 9 + 1) % 7 != 0, "7 does not divide the index; 7 = P Q^2")
z756, n756 = siegel_cubic([-2, -6, 0], {2: "total", 3: "total", 7: "PQ2"})
check(z756 == Fr(-13, 3) and n756 == 14, "zeta_F(-1) = -13/3 for x^3-6x-2 (14 trace-one elements)")
check(v2(z756) == 0 and v2(Fr(8) / z756) == 3, "(E_F) at w = 2: E_2 normalized is 1 mod 8")
EF_REPORT.append(("x^3-6x-2 (disc 756)", 3, str(z756), v2(Fr(8) / z756)))

# numerical cross-check by the Euler product and the functional equation (d = 3)
def primes_upto(n):
    s = bytearray([1]) * (n + 1); s[0] = s[1] = 0
    for i in range(2, isqrt(n) + 1):
        if s[i]:
            s[i * i::i] = bytearray(len(s[i * i::i]))
    return [i for i in range(n + 1) if s[i]]
def nroots_mod(c, p):
    return sum(1 for x in range(p) if (x ** 3 + c[2] * x * x + c[1] * x + c[0]) % p == 0) if p < 50 else None
def xpow_mod(c, p):
    def mm(a, b):
        r = [0] * 5
        for i in range(3):
            if a[i]:
                for j in range(3):
                    r[i + j] += a[i] * b[j]
        for k in (4, 3):
            t = r[k] % p
            if t:
                for i in range(3):
                    r[k - 3 + i] -= t * c[i]
            r[k] = 0
        return [r[0] % p, r[1] % p, r[2] % p]
    res, base, e = [1, 0, 0], [0, 1, 0], p
    while e:
        if e & 1:
            res = mm(res, base)
        base = mm(base, base); e >>= 1
    return res
def gcd_deg(c, g, p):
    a = [x % p for x in c] + [1]
    b = [x % p for x in g]
    trim = lambda x: (lambda y: y)(x[:len(x) - next((i for i, v in enumerate(reversed(x)) if v), len(x))])
    a, b = trim(a), trim(b)
    while b:
        while len(a) >= len(b) and a:
            q = a[-1] * pow(b[-1], -1, p) % p; d = len(a) - len(b)
            for i, x in enumerate(b):
                a[i + d] = (a[i + d] - q * x) % p
            a = trim(a)
        a, b = b, a
    return len(a) - 1
def zeta_m1_numeric(c, disc, bad, X):
    z = 1.0
    for p in primes_upto(X):
        if p in bad:
            for fd in bad[p]:
                z /= 1 - p ** (-2 * fd)
            continue
        xp = xpow_mod(c, p)
        g = [xp[0], (xp[1] - 1) % p, xp[2]]
        r = 3 if not any(g) else gcd_deg(c, g, p)
        z /= (1 - p ** -2) ** 3 if r == 3 else ((1 - p ** -2) * (1 - p ** -4) if r == 1 else (1 - p ** -6))
    z *= 1 + 1 / (X * log(X))
    return disc ** 1.5 * z / ((-2) ** 3 * pi ** 6)
num = zeta_m1_numeric([-2, -6, 0], 756, {2: [1], 3: [1], 7: [1, 1]}, 200000)
check(abs(num - (-13 / 3)) < 1e-5, "Euler product agrees with -13/3")
num7 = zeta_m1_numeric([-1, -2, 1], 49, {7: [1]}, 100000)
check(abs(num7 + 1 / 21) < 1e-6, "Euler product agrees with -1/21 for Q(zeta7)+")

# ---------------------------------------------------------------------------
# [C] dyadic permutations of embeddings at ramified places
# ---------------------------------------------------------------------------
LAB = lambda n: {n, 2 * n, 3 * n}
def natural_ok(perm, labels):   # type (i): labels at g^{-1} tau avoid {n,2n,3n}(tau)
    return all(labels[perm[i]] not in LAB(labels[i]) for i in range(len(labels)))
def search(perms, m, bound=15, parity=None):
    for labs in product(range(1, bound + 1), repeat=m):
        if parity is not None and any(v % 2 != parity for v in labs):
            continue
        if any(natural_ok(P, labs) for P in perms):
            return labs
    return None
# Q(sqrt2): x^2 - 2 Eisenstein at 2, Q_2(sqrt2) totally ramified, Gal = inertia = Z/2;
# Q_2(sqrt2) and Q_2^ur are disjoint, so every residue exponent nu occurs with both elements.
S2 = [(0, 1), (1, 0)]
perms_sqrt2_nu3 = S2                      # realized by elements with nu = 3
check(search(perms_sqrt2_nu3, 2, parity=1) == (1, 5), "Q(sqrt2): labels (1,5) give a regular natural lift")
check(natural_ok((1, 0), (1, 5)) and not natural_ok((0, 1), (1, 5)), "the swap is needed (identity fails)")
# x^3 - 6x - 2 over Q_2: Eisenstein (e = 3), disc = 4*189, 189 = 5 mod 8 is a nonsquare unit,
# Q_2(sqrt 189) = Q_2(sqrt 5) is the unramified quadratic extension.  Hence Gal = S_3,
# inertia = A_3 (order 3, normal), and elements with nu odd are exactly the transpositions.
check(189 % 8 == 5 and 189 % 4 == 1, "189 is a nonsquare 2-adic unit with unramified square root")
S3 = list(permutations(range(3)))
def sign(P):
    return (-1) ** sum(1 for i in range(3) for j in range(i + 1, 3) if P[i] > P[j])
A3 = [P for P in S3 if sign(P) == 1]
odd = [P for P in S3 if sign(P) == -1]
check(len(A3) == 3 and len(odd) == 3 and all(sum(1 for i in range(3) if P[i] == i) == 1 for P in odd),
      "nu odd acts by transpositions, each fixing one embedding")
check(search(odd, 3) is None, "x^3-6x-2: no label pattern gives a regular natural lift (nu = 3)")
EVEN_NU_LABELS = search(A3, 3, parity=1)
check(EVEN_NU_LABELS is not None and not natural_ok((0, 1, 2), EVEN_NU_LABELS), "only a 3-cycle (nu even) could give labels")

# [D] label direction: sigma(xi^k) = xi^{k^sigma} with k^sigma(sigma o tau) = k(tau), in Q(zeta_7)
def cyc7(coeffs):
    return Cyc(7, coeffs)
def tau(a, xi):       # xi given as polynomial in zeta_7 (coefficients), tau_a: zeta -> zeta^a
    out = [0] * 7
    for i, c in enumerate(xi):
        out[(a * i) % 7] += c
    return out
xi = [2, 1, 0, 0, 0, 0, 1]          # 2 + zeta + zeta^{-1}, in the real cubic subfield
kk = {1: 3, 2: 5, 3: 2}             # a weight on the three real embeddings tau_1, tau_2, tau_3 (= tau_{-a})
def xi_k(k):
    r = cyc7([1])
    for a, e in k.items():
        for _ in range(e):
            r = r * cyc7(tau(a, xi))
    return r
def apply_sigma(x, s):              # zeta -> zeta^s on a reduced element
    full = [Fr(0)] * 7
    for i, c in enumerate(x.c):
        full[(s * i) % 7] += c
    return cyc7(full)
def norm_rep(a):
    a %= 7
    return a if a in (1, 2, 3) else 7 - a
ksig = {norm_rep(2 * a): e for a, e in kk.items()}   # k^sigma(tau_{2a}) = k(tau_a)
check(apply_sigma(xi_k(kk), 2).c == xi_k(ksig).c, "sigma(xi^k) = xi^{k^sigma}, k^sigma(tau) = k(sigma^{-1} tau)")
wrong = {norm_rep(4 * a): e for a, e in kk.items()}
check(apply_sigma(xi_k(kk), 2).c != xi_k(wrong).c, "the opposite direction fails")

# ---------------------------------------------------------------------------
# [E] regular ends for parallel weight: n = k-1, n' = k + u*w - 1
# ---------------------------------------------------------------------------
def d5_regular(xs):
    xs = [abs(v) for v in xs]
    return len([v for v in xs if v]) >= 4 and len(set(xs)) == 5
for k in range(2, 80):
    n = k - 1
    for w in (2, 4, 8, 16, 32, 64):
        check(d5_regular([n + k * w, 3 * n, 2 * n, n, 0]), "u = k always works")
        u = next(u for u in range(1, 10) if d5_regular([n + u * w, 3 * n, 2 * n, n, 0]))
        check(u <= 2 if k % 2 == 0 else u <= 3, "small u suffices (even k: u <= 2)")
    check(not d5_regular([n, 3 * n, 2 * n, n, 0]), "unshifted parallel labels are singular")

# [F] the mod-2 Hecke compatibility: N(q)^{k'-1} = N(q)^{k-1} mod 2 for k, k' >= 2
for Nq in range(2, 200):
    for k in range(2, 12):
        for s in (2, 4, 64):
            check((Nq ** (k - 1) - Nq ** (k + s - 1)) % 2 == 0, "second Hecke term agrees mod 2")
# d = 1 model of the argument: Delta * E4 is the weight-16 eigenform and is = Delta mod 16
NMAX = 40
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
D_ = [(x - y) // 1728 for x, y in zip(mulq(mulq(E4, E4), E4), mulq(E6, E6))]
F16 = mulq(D_, E4)
check(all((x - y) % 16 == 0 for x, y in zip(F16, D_)), "Delta E4 = Delta mod 16")
check(all(F16[m * n] == F16[m] * F16[n] for m in range(2, 7) for n in range(2, 7) if gcd(m, n) == 1), "weight-16 eigenform")

# [G] one-position conditions for the end (3,1)+(1,7) in SO(10)
def sl2w(dim, n):
    return [n * (dim - 1 - 2 * i) // 2 for i in range(dim)]
for a, c in product(range(1, 12), repeat=2):
    V = [x for x in sl2w(3, a)] + [y for y in sl2w(7, c)]          # vector weights on the J-torus
    so10 = [V[i] + V[j] for i in range(10) for j in range(i + 1, 10)]
    zeros = sum(1 for v in so10 if v == 0)
    # a cocharacter is regular in so(10) iff its zero weights are exactly the 5 Cartan directions
    check((zeros == 5) == d5_regular([a, 3 * c, 2 * c, c, 0]), "regularity = only Cartan zero weights")
# zero Lie centralizer: so(10) restricted to sl2 x sl2 is (3,1)+(1,3)+(1,7)+(1,11)+(3,7), no (1,1)
def char_sl2xsl2(dims):  # formal character as multiset of weight pairs
    out = []
    for d1, d2 in dims:
        out += [(x, y) for x in sl2w(d1, 1) for y in sl2w(d2, 1)]
    return sorted(out)
Vch = [(x, 0) for x in sl2w(3, 1)] + [(0, y) for y in sl2w(7, 1)]
L2 = sorted((Vch[i][0] + Vch[j][0], Vch[i][1] + Vch[j][1]) for i in range(10) for j in range(i + 1, 10))
check(L2 == char_sl2xsl2([(3, 1), (1, 3), (1, 7), (1, 11), (3, 7)]), "Lambda^2(3+7) = (3,1)+(1,3)+(1,7)+(1,11)+(3,7)")
check(len(L2) == 45, "dim so(10)")

print("(E_F) for real quadratic D < 1000, minimal w histogram:", hist)
print("(E_F) for other fields (name, degree, zeta_F(-1), v2(2^d/zeta_F(-1))):")
for row in EF_REPORT:
    print("  ", row)
print("numerical zeta_F(-1) for x^3-6x-2:", num)
print("x^3-6x-2, labels for a 3-cycle (only if nu even were allowed):", EVEN_NU_LABELS)
print("checks passed:", N_CHECKS)
