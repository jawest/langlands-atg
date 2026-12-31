#!/usr/bin/env python3
"""Referee checks for WHITTAKER-SECTOR-FOURIER.md (at 7bb8901).

Standard library only; deterministic.  Run:  python3 -I check_whittaker_fourier_referee.py

Part A  norm-obstruction invariant Omega (see the referee note, Sec. 5) for
        x = 25, 13 over Q(sqrt13, sqrt17) through all three quadratic towers;
        x = 7, 49 over the rank-nine field through BOTH cubic towers
        (181-adic through Q(zeta7)^+, 7-adic through the cubic of conductor 181);
        invariance under z -> z t/theta(t) for random t (fractional ideals).
Part B  the reading matrix (l(a)^{-1}): which row subsets detect every copy,
        d(S) for every sector subset S of small groups, Chebotarev for primes,
        failures for composite |D|, invariance under arbitrary row/column
        normalization, and the cross-ratio invariant.
Part C  a knot of order four (rank 16): parameters, a generator of D, and the
        readings for the repeated-block sector set S = 1 - (Z/4)^x = {0, 2}.
"""
import itertools
import random
from fractions import Fraction

random.seed(20261231)
FAIL = []


def check(cond, msg):
    print(("ok   " if cond else "FAIL ") + msg)
    if not cond:
        FAIL.append(msg)


# ---------------------------------------------------------------- utilities
def is_prime(n):
    if n < 2:
        return False
    i = 2
    while i * i <= n:
        if n % i == 0:
            return False
        i += 1
    return True


def factor(n):
    n = abs(n)
    out = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            out[d] = out.get(d, 0) + 1
            n //= d
        d += 1
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def legendre(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def vp(n, p):
    if n == 0:
        return 10 ** 9
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k


def poly_eval(coeffs, x, mod):
    """coeffs[i] is the coefficient of X^i."""
    r = 0
    for c in reversed(coeffs):
        r = (r * x + c) % mod
    return r


def hensel_roots(f, p, k):
    """Simple roots of integer polynomial f (coeff list) in Z/p^k."""
    df = [i * f[i] for i in range(1, len(f))]
    roots = [r for r in range(p) if poly_eval(f, r, p) == 0]
    out = []
    for r in roots:
        assert poly_eval(df, r, p) != 0, "root not simple"
        mod = p
        for _ in range(k - 1):
            mod *= p
            r = (r - poly_eval(f, r, mod) * pow(poly_eval(df, r, mod), -1, mod)) % mod
        out.append(r)
    return out


def element_of_order(m, p):
    """Some element of exact order m in F_p^x (m | p-1)."""
    for g in range(2, p):
        if pow(g, (p - 1) // m, p) != 1 or m == p - 1:
            h = pow(g, (p - 1) // m, p)
            if all(pow(h, m // r, p) != 1 for r in factor(m)):
                return h
    raise ValueError


def dlog_mu(c, h, m, p):
    """c in mu_m(F_p), h a generator of mu_m: return e with h^e = c."""
    x = 1
    for e in range(m):
        if x == c % p:
            return e
        x = x * h % p
    raise ValueError("not in mu_m")


def primitive_root(p):
    for g in range(2, p):
        if all(pow(g, (p - 1) // r, p) != 1 for r in factor(p - 1)):
            return g


# ------------------------------------------------------------- Part A
print("== Part A: Hasse norm obstruction, recomputed through several towers")
print("Omega(x) = sum over split places v of the tower field L,")
print("  sum_j j * s_{theta^j w}(z0),  N_{L/Q} z0 = x,  s = local K/L symbol;")
print("  with all decomposition groups cyclic, x in N K^x  iff  Omega = 0.")


# --- A1. biquadratic Q(sqrt13, sqrt17)
def hilbert_odd(a, b, p):
    """(a,b)_p for odd p, a,b nonzero integers."""
    al, be = vp(a, p), vp(b, p)
    u, v = a // p ** al, b // p ** be
    eps = (-1) ** (al * be * ((p - 1) // 2))
    return eps * legendre(u, p) ** be * legendre(v, p) ** al


def quad_symbols_split(y, d, c, ell, k=None):
    """y = (y0 + y1 sqrt d)/den in Q(sqrt d); ell odd, split in Q(sqrt d), ell != c.
    Return the pair of additive symbols (y, c)_w for the two places w | ell,
    ordered (w0, theta w0).  Hilbert symbol over L_w = Q_ell."""
    y0, y1, den = y
    k = k or 4 + vp(y0 * y0 - d * y1 * y1, ell)  # v_w(y0 + y1 sqrt d) <= v_ell(norm)
    mod = ell ** k
    r = hensel_roots([-d, 0, 1], ell, k)
    assert len(r) == 2
    out = []
    for root in r:  # theta swaps the two roots, so this is (w0, theta w0)
        num = (y0 + y1 * root) % mod
        # valuation and unit part of num/den in Q_ell
        vnum = vp(num, ell) if num != 0 else None
        assert vnum is not None and vnum < k - 2, "precision"
        vden = vp(den, ell)
        unit = (num // ell ** vnum) * pow(den // ell ** vden, -1, ell) % ell
        val = vnum - vden
        # Hilbert symbol (ell^val * unit, c)_ell with c a unit at ell
        s = legendre(c, ell) ** (val % 2)
        out.append(0 if s == 1 else 1)
    return out


def quad_symbol_at_c(y, d, c, k=None):
    """Places over c (c prime, split in Q(sqrt d)): symbol (y, c)_w in Q_c."""
    y0, y1, den = y
    k = k or 4 + vp(y0 * y0 - d * y1 * y1, c)
    mod = c ** k
    r = hensel_roots([-d, 0, 1], c, k)
    out = []
    for root in r:
        num = (y0 + y1 * root) % mod
        vnum = vp(num, c)
        assert vnum < k - 2
        vden = vp(den, c)
        unitn = num // c ** vnum
        unit = unitn * pow(den // c ** vden, -1, c) % c
        val = vnum - vden
        # (c^val u, c)_c = (-1)^{val*(c-1)/2} (u/c) * (c,c)^... ; (c,c)=(-1,c)
        s = legendre(unit, c) * ((-1) ** (val * ((c - 1) // 2)))
        out.append(0 if s == 1 else 1)
    return out


def quad_norm(y, d):
    y0, y1, den = y
    return Fraction(y0 * y0 - d * y1 * y1, den * den)


def omega_biquadratic(y, d, c):
    """Omega for K = Q(sqrt d, sqrt c) through L = Q(sqrt d); K = L(sqrt c).
    Symbols s_w(y) = (y, c)_w.  Only split places with nonzero symbol matter;
    such places divide 2*c*N(y) (c odd prime here, 2 handled by assert)."""
    # every prime at which y is not a unit divides den or the integral norm of
    # its numerator (a split prime of t cancels in N(t/theta t), so do not use N(y))
    primes = set(factor(y[0] * y[0] - d * y[1] * y[1])) | set(factor(y[2])) | {c}
    total = 0
    for ell in sorted(primes):
        if ell == 2:
            # 2 is inert in all three tower fields used here; one place, j=0.
            continue
        if d % ell == 0 or legendre(d, ell) != 1:
            continue  # inert or ramified in L: one place, contributes j=0 only
        s = quad_symbol_at_c(y, d, c) if ell == c else quad_symbols_split(y, d, c, ell)
        assert (s[0] + s[1]) % 2 == 0, (y, ell, s)  # local norm condition at ell
        total += 1 * s[1]
    return total % 2


d1, c1 = 13, 17
check(legendre(17, 13) == 1 and legendre(13, 17) == 1, "13 and 17 split in each other's quadratic field")
check(13 % 8 == 5 and 17 % 8 == 1, "2 inert in Q(sqrt13), split in Q(sqrt17), unramified in K")
# Local norm test for 25 is automatic (squares, cyclic D_v of order <= 2).
# 13 as a local norm: at 13 from Q_13(sqrt13): (13,13)_13 = (-1/13) = 1; at 17: (13/17)=1.
check(hilbert_odd(13, 13, 13) == 1 and legendre(13, 17) == 1, "13 is a local norm at 13 and 17 (hence everywhere)")

towers = [(13, 17), (17, 13), (221, 13)]
for (d, c) in towers:
    om = omega_biquadratic((5, 0, 1), d, c)
    check(om == 1, f"x=25 via L=Q(sqrt{d}), K=L(sqrt{c}), z0=5: Omega={om} (nonzero => 25 not a global norm)")

# x = 13 through L = Q(sqrt13): z0 = sqrt13*(3+sqrt13)/2 has norm +13.
z13 = (13, 3, 2)  # (13 + 3 sqrt13)/2
check(quad_norm(z13, 13) == 13, "N((13+3sqrt13)/2) = 13")
om13 = omega_biquadratic(z13, 13, 17)
check(om13 == 1, f"x=13 via Q(sqrt13): Omega={om13}, so [13] = [25] generates D")
# x = 13*25 = 325 should then be a global norm: z0 = 5*(13+3sqrt13)/2
om325 = omega_biquadratic((65, 15, 2), 13, 17)
check(om325 == 0, f"x=325 via Q(sqrt13): Omega={om325} (325 lies in N K^x, consistent with |D|=2)")


def quad_mul(a, b, d):
    a0, a1, ad = a
    b0, b1, bd = b
    return (a0 * b0 + d * a1 * b1, a0 * b1 + a1 * b0, ad * bd)


def quad_conj(a):
    return (a[0], -a[1], a[2])


def quad_div(a, b, d):
    # a/b = a * conj(b) / N(b)
    nb = b[0] * b[0] - d * b[1] * b[1]
    num = quad_mul(a, quad_conj(b), d)
    return (num[0] * b[2] * b[2], num[1] * b[2] * b[2], num[2] * nb) if nb > 0 else \
        (-num[0] * b[2] * b[2], -num[1] * b[2] * b[2], -num[2] * nb)


# The note's fractional-ideal example t = 6 + sqrt13 (norm 23, 23 split).
t = (6, 1, 1)
check(quad_norm(t, 13) == 23 and legendre(13, 23) == 1, "t = 6+sqrt13 has norm 23 and 23 splits in Q(sqrt13)")
z = quad_div(quad_mul((5, 0, 1), t, 13), quad_conj(t), 13)
check(quad_norm(z, 13) == 25, "z = 5 t/theta(t) has norm 25 but (z) = (5) p/p' != (5)")
check(omega_biquadratic(z, 13, 17) == 1, "Omega(5 t/theta t) = Omega(5) = 1: fractional ideals do not help")
bad = 0
for _ in range(60):
    t = (random.randint(-30, 30), random.randint(1, 30), random.randint(1, 5))
    if quad_norm(t, 13) == 0:
        continue
    z = quad_div(quad_mul((5, 0, 1), t, 13), quad_conj(t), 13)
    if omega_biquadratic(z, 13, 17) != 1:
        bad += 1
check(bad == 0, "Omega(5 t/theta t) = 1 for 60 random t (non-integral t allowed)")

# --- A2. rank nine: L = Q(zeta7)^+, M = cubic subfield of Q(zeta181)
print("-- rank nine")
F7 = [-1, -2, 1, 1]  # X^3 + X^2 - 2X - 1, min poly of alpha = zeta7 + zeta7^{-1}
check(poly_eval(F7, 2, 10 ** 9) == 7, "N(2 - alpha) = f(2) = 7")
check(181 % 7 == 6 and pow(7, 60, 181) == 1, "181 = -1 mod 7 (splits in L) and 7^60 = 1 mod 181 (7 splits in M)")
roots181 = sorted(hensel_roots(F7, 181, 1))
r0 = 37
cyc = [r0, (r0 * r0 - 2) % 181, ((r0 * r0 - 2) ** 2 - 2) % 181]
check(sorted(cyc) == roots181 and cyc == [37, 100, 43], "roots of f mod 181 in theta-order: 37 -> 100 -> 43")
vals = [pow((2 - r) % 181, 60, 181) for r in cyc]
check(vals == [1, 48, 132], f"(2-alpha)^60 mod 181 at the three places = {vals}")
check(pow(48, 2, 181) == 132 and pow(48, 3, 181) == 1, "48 has order 3 mod 181, 48^2 = 132")


def phi181(c):
    """(Z/181)^x -> Z/3, c -> log_48 (c^60).  Gal(M/Q) = (Z/181)^x / cubes."""
    return dlog_mu(pow(c % 181, 60, 181), 48, 3, 181)


def cubicL_symbols(poly_t, ell, k=8):
    """Symbols s_{w_j}(t) for K/L at the three places over a prime ell split in L,
    in theta-order w_{j+1} = w_j o theta.  t given as integer coeffs in alpha.
    For ell != 181: s = v_w(t) * Frob_ell (unramified).  For ell = 181: the tame
    symbol of the unit part, u -> -phi(u) (u acts as zeta -> zeta^{u^{-1}})."""
    mod = ell ** k
    rts = hensel_roots(F7, ell, k)
    r = rts[0]
    order = [r]
    for _ in range(2):
        order.append((order[-1] ** 2 - 2) % mod)
    assert sorted(order) == sorted(rts)
    out = []
    for rr in order:
        val = poly_eval(poly_t, rr, mod)
        v = vp(val, ell) if val else None
        assert v is not None and v < k - 1, "precision"
        if ell == 181:
            u = (val // ell ** v) % ell
            out.append((-phi181(u)) % 3)  # symbol of 181 itself is 0 at 181
        else:
            out.append(v * phi181(ell) % 3)
    return out


def normL(poly_t):
    """Exact N_{L/Q} via the multiplication matrix on 1, alpha, alpha^2."""
    def mulx(p):  # multiply by alpha modulo f
        p = [0] + p
        while len(p) > 3:
            top = p.pop()
            # alpha^3 = -alpha^2 + 2 alpha + 1
            p[2] += -top
            p[1] += 2 * top
            p[0] += top
        return p
    cols = []
    cur = (poly_t + [0, 0, 0])[:3]
    for _ in range(3):
        cols.append(cur)
        cur = mulx(cur[:])
    m = [[cols[j][i] for j in range(3)] for i in range(3)]
    return (m[0][0] * (m[1][1] * m[2][2] - m[1][2] * m[2][1])
            - m[0][1] * (m[1][0] * m[2][2] - m[1][2] * m[2][0])
            + m[0][2] * (m[1][0] * m[2][1] - m[1][1] * m[2][0]))


def omega_rank9_L(z_num, z_den=None):
    """Omega for z = z_num / z_den (elements of Z[alpha]) through the L-tower."""
    primes = {181}
    for q in [z_num] + ([z_den] if z_den else []):
        primes |= set(factor(normL(q)))
    total = 0
    for ell in sorted(primes):
        if ell == 7 or ell % 7 not in (1, 6):
            continue  # ramified or inert: one place
        s = cubicL_symbols(z_num, ell)
        if z_den:
            sd = cubicL_symbols(z_den, ell)
            s = [(a - b) % 3 for a, b in zip(s, sd)]
        check(sum(s) % 3 == 0, f"   local norm condition at {ell}: symbols {s} sum to 0")
        total += sum(j * s[j] for j in range(3))
    return total % 3


z0 = [2, -1, 0]  # 2 - alpha
check(normL(z0) == 7, "normL(2-alpha) = 7 (exact)")
om7 = omega_rank9_L(z0)
check(om7 != 0, f"x=7 via L-tower (181-adic), z0=2-alpha: Omega={om7} != 0")
om49 = omega_rank9_L([4, -4, 1])  # (2-alpha)^2 = 4 - 4alpha + alpha^2
check(om49 == (2 * om7) % 3, f"x=49 via L-tower: Omega={om49} = 2*Omega(7), so [49] = -[7] != 0")


def theta_poly(p):
    """Apply theta: alpha -> alpha^2 - 2 to a polynomial in alpha, reduce mod f."""
    res = [0]
    power = [1]
    for c in p:
        res = [a + c * b for a, b in itertools.zip_longest(res, power, fillvalue=0)]
        # power *= (alpha^2 - 2)
        nxt = [0] * (len(power) + 2)
        for i, a in enumerate(power):
            nxt[i + 2] += a
            nxt[i] += -2 * a
        power = nxt
    # reduce mod f
    while len(res) > 3:  # alpha^e = alpha^(e-3) (-alpha^2 + 2 alpha + 1)
        e = len(res) - 1
        top = res.pop()
        res[e - 1] += -top
        res[e - 2] += 2 * top
        res[e - 3] += top
    return (res + [0, 0, 0])[:3]


check(theta_poly([0, 1]) == [-2, 0, 1] and theta_poly(theta_poly(theta_poly([0, 1]))) == [0, 1, 0],
      "theta(alpha) = alpha^2 - 2 has order 3")
bad = 0
tested = 0
for _ in range(25):
    t = [random.randint(-6, 6) for _ in range(3)]
    nt = normL(t)
    if nt == 0 or nt % 7 == 0 or nt % 181 == 0 or max(factor(nt) or [1]) > 5000:
        continue
    th = theta_poly(t)
    # z = (2 - alpha) * t / theta(t)
    num = [0] * 5
    for i, a in enumerate(z0):
        for j, b in enumerate(t):
            num[i + j] += a * b
    while len(num) > 3:
        top = num.pop()
        num[2] += -top
        num[1] += 2 * top
        num[0] += top
    tested += 1
    if omega_rank9_L(num, th) != om7:
        bad += 1
check(bad == 0 and tested > 5, f"Omega((2-alpha) t/theta t) = Omega(2-alpha) for {tested} random t")

# Independent tower: M = Q(eta), eta a Gaussian period of conductor 181, 7-adic.
import cmath
H3 = sorted({pow(x, 3, 181) for x in range(1, 181)})
g181 = primitive_root(181)
cosets = [sorted({g181 ** j * h % 181 for h in H3}) for j in range(3)]
etas = [sum(cmath.exp(2j * cmath.pi * h / 181) for h in cs).real for cs in cosets]
e1 = sum(etas)
e2 = etas[0] * etas[1] + etas[0] * etas[2] + etas[1] * etas[2]
e3 = etas[0] * etas[1] * etas[2]
FM = [round(-e3), round(e2), round(-e1), 1]
check(FM == [-67, -60, 1, 1], f"min poly of the period: X^3 + X^2 - 60X - 67 (got {FM[::-1]})")


def normM(a, b, c):
    v = 1.0
    for e in etas:
        v *= a + b * e + c * e * e
    return round(v)


found = None
for a, b, c in itertools.product(range(-8, 9), repeat=3):
    if normM(a, b, c) == 7:
        found = (a, b, c)
        break
check(found is not None, f"element of M of norm 7 found: {found}")
r7 = hensel_roots(FM, 7, 6)
check(len(r7) == 3, "7 splits completely in M (three 7-adic roots)")


def phi7(u):
    """Gal(L/Q) = (Z/7)^x/{+-1}; unit u at 7 acts as zeta7 -> zeta7^{u^{-1}}; -> Z/3 via log_2(u^2)."""
    return dlog_mu(pow(u % 7, 2, 7), 2, 3, 7)


a, b, c = found
s = []
for rr in r7:  # any cyclic order of three places is theta' or theta'^{-1}
    val = (a + b * rr + c * rr * rr) % 7 ** 6
    v = vp(val, 7)
    u = (val // 7 ** v) % 7
    s.append((-phi7(u)) % 3)  # symbol of 7 itself for L_7/Q_7 is 0 (7 = N(2-alpha))
check(sum(s) % 3 == 0, f"7-adic symbols of z0' at the three places of M over 7: {s} (sum 0)")
omM = sum(j * s[j] for j in range(3)) % 3
check(omM != 0, f"x=7 via M-tower (7-adic), z0'={found}: Omega={omM} != 0  [independent of the 181-adic table]")

# splitting facts used in the full-knot note Sec. 5 and the 29-check
check([p for p in range(2, 29) if is_prime(p) and p != 7 and p % 7 in (1, 6)] == [13],
      "below 29 only 13 splits in L (besides ramified 7)")
check(pow(13, 60, 181) == 132 and pow(29, 60, 181) == 1 and 29 % 7 == 1,
      "13^60 = 132 mod 181 (13 inert in M); 29 splits completely in K")

# ------------------------------------------------------------- Part B
print("== Part B: which readings detect every copy")


def rank_mod(mat, P):
    m = [row[:] for row in mat]
    rk = 0
    cols = len(m[0]) if m else 0
    for col in range(cols):
        piv = None
        for r in range(rk, len(m)):
            if m[r][col] % P:
                piv = r
                break
        if piv is None:
            continue
        m[rk], m[piv] = m[piv], m[rk]
        inv = pow(m[rk][col], -1, P)
        for r in range(len(m)):
            if r != rk and m[r][col] % P:
                f = m[r][col] * inv % P
                m[r] = [(x - f * y) % P for x, y in zip(m[r], m[rk])]
        rk += 1
    return rk


def primes_1_mod(N, count=3, start=10 ** 6):
    out = []
    p = start - start % N + 1
    while len(out) < count:
        if is_prime(p):
            out.append(p)
        p += N
    return out


def group(shape):
    return list(itertools.product(*[range(n) for n in shape]))


def char_value(l, a, shape, zetas):
    """l(a) = prod zeta_{n_i}^{l_i a_i} realized in F_P via exponents of a common root."""
    e = 0
    N = zetas[1]
    for li, ai, ni in zip(l, a, shape):
        e += (N // ni) * li * ai
    return pow(zetas[0], e % N, zetas[2])


def lcm(a, b):
    from math import gcd
    return a * b // gcd(a, b)


def reading_matrix(S, shape, P, N, zN):
    D = group(shape)
    zinfo = (zN, N, P)
    return [[pow(char_value(l, a, shape, zinfo), -1, P) for l in S] for a in D]


def cyclotomic_poly(N):
    """Phi_N as integer coefficient list (low degree first)."""
    num = [-1] + [0] * (N - 1) + [1]  # X^N - 1
    for d in range(1, N):
        if N % d == 0:
            den = cyclotomic_poly(d)
            # exact division
            q = [0] * (len(num) - len(den) + 1)
            r = num[:]
            for i in range(len(q) - 1, -1, -1):
                q[i] = r[i + len(den) - 1] // den[-1]
                for j, c in enumerate(den):
                    r[i + j] -= q[i] * c
            assert all(x == 0 for x in r)
            num = q
    return num


def exact_rank(exps, N):
    """Rank over Q(zeta_N) of the matrix (zeta_N^exps[i][j]): realify each entry as the
    phi(N) x phi(N) matrix of multiplication by zeta^e on the power basis, take the
    rank over Q with Fractions, divide by phi(N)."""
    phi = cyclotomic_poly(N)
    f = len(phi) - 1
    def mult_matrix(e):
        cols = []
        for i in range(f):
            v = [0] * (i + e % N) + [1]
            # reduce X^(i+e) modulo Phi_N
            while len(v) > f:
                top = v.pop()
                sh = len(v) - f
                for k in range(f):
                    v[sh + k] -= top * phi[k]
            cols.append(v + [0] * (f - len(v)))
        return [[cols[c][r] for c in range(f)] for r in range(f)]
    rows = []
    for er in exps:
        blocks = [mult_matrix(e) for e in er]
        for r in range(f):
            rows.append([Fraction(x) for b in blocks for x in b[r]])
    rk, m = 0, [r[:] for r in rows]
    ncol = len(m[0])
    for col in range(ncol):
        piv = next((i for i in range(rk, len(m)) if m[i][col] != 0), None)
        if piv is None:
            continue
        m[rk], m[piv] = m[piv], m[rk]
        for i in range(len(m)):
            if i != rk and m[i][col] != 0:
                fac = m[i][col] / m[rk][col]
                m[i] = [x - fac * y for x, y in zip(m[i], m[rk])]
        rk += 1
    assert rk % f == 0
    return rk // f


def losable(S, shape):
    """Largest k such that EVERY set of |D|-k readings detects all copies.
    Rank over Q(zeta) >= rank mod P; a full rank mod some P is a proof.
    Deficiency is certified separately by an explicit codeword."""
    N = 1
    for n in shape:
        N = lcm(N, n)
    D = group(shape)
    mats = []
    for P in primes_1_mod(N):
        g = primitive_root(P)
        zN = pow(g, (P - 1) // N, P)
        mats.append((P, reading_matrix(S, shape, P, N, zN)))
    m = len(S)
    best = None
    for k in range(len(D) - m + 1):
        ok = True
        for R in itertools.combinations(range(len(D)), len(D) - k):
            if not any(rank_mod([mat[i] for i in R], P) == m for P, mat in mats):
                ok = False
                break
        if ok:
            best = k
        else:
            # certify the deficiency of R in characteristic zero
            Nl = lcm_all(shape)
            exps = [[(-sum((Nl // n) * li * ai for li, ai, n in zip(l, D[i], shape))) % Nl for l in S]
                    for i in R]
            assert exact_rank(exps, Nl) < m, ("mod-P deficiency not real", S, R)
            break
    return best


def min_weight_upper(S, shape):
    """Explicit codeword count: for a coset S = l0 + E^perp the indicator of an
    E-coset (times l0^{-1}) lies in span(S); returns its weight if S is such a coset."""
    D = group(shape)
    l0 = S[0]
    diffs = {tuple((x - y) % n for x, y, n in zip(l, l0, shape)) for l in S}
    # is diffs a subgroup?
    closed = all(tuple((x + y) % n for x, y, n in zip(u, w, shape)) in diffs for u in diffs for w in diffs)
    if not closed:
        return None
    # E = annihilator of diffs
    E = [a for a in D if all(sum((lcm_all(shape) // n) * li * ai for li, ai, n in zip(l, a, shape)) % lcm_all(shape) == 0
                             for l in diffs)]
    return len(E)


def lcm_all(shape):
    N = 1
    for n in shape:
        N = lcm(N, n)
    return N


def all_subsets(shape):
    Dv = group(shape)
    for m in range(1, len(Dv) + 1):
        for S in itertools.combinations(Dv, m):
            yield list(S)


# rank nine and rank four: every subset of sectors, every choice of readings
for shape in [(2,), (3,), (5,), (7,)]:
    allmds = True
    for S in all_subsets(shape):
        k = losable(S, shape)
        if k != shape[0] - len(S):
            allmds = False
    check(allmds, f"|D| = {shape[0]} prime: for EVERY sector set S, any |S| readings suffice (Chebotarev)")

# rank nine repeated block: S = two of the three characters
for S in [[(0,), (1,)], [(0,), (2,)], [(1,), (2,)]]:
    check(losable(S, (3,)) == 1, f"C3, S={S}: any two of the three readings suffice")

# normalization invariance and the cross ratio, rank nine
P = primes_1_mod(3)[0]
gP = primitive_root(P)
z3 = pow(gP, (P - 1) // 3, P)
M0 = [[pow(pow(z3, (l * a) % 3, P), -1, P) for l in (0, 1)] for a in range(3)]
for trial in range(20):
    r = [random.randint(1, P - 1) for _ in range(3)]
    cvec = [random.randint(1, P - 1) for _ in range(2)]
    Mn = [[r[a] * M0[a][l] * cvec[l] % P for l in range(2)] for a in range(3)]
    for R in itertools.combinations(range(3), 2):
        assert rank_mod([Mn[i] for i in R], P) == 2
    cr = Mn[1][1] * Mn[0][0] * pow(Mn[1][0] * Mn[0][1], -1, P) % P
    assert cr in (z3, z3 * z3 % P)
check(True, "rank nine: any two rows independent after 20 random row/column normalizations; "
            "cross-ratio y(7,l1)y(1,l0)/(y(7,l0)y(1,l1)) is always a primitive cube root")

# composite |D|
print("-- composite |D|: d(S) - 1 readings can be lost, and 'any m' can fail")
summary = {}
for shape in [(4,), (2, 2), (6,), (8,), (9,)]:
    nD = len(group(shape))
    fails = []
    worst = {}
    for S in all_subsets(shape):
        m = len(S)
        if m == nD:
            continue
        k = losable(S, shape)
        worst[m] = min(worst.get(m, nD), k)
        if k < nD - m:
            fails.append((tuple(S), k))
            w = min_weight_upper(S, shape)
            if w is not None:
                assert k == w - 1, (S, k, w)
        # Donoho-Stark lower bound: d(S) >= |D|/m  => k >= ceil(|D|/m) - 1
        assert k >= -(-nD // m) - 1, (S, k)
        if m in (1, nD - 1):
            assert k == nD - m, (S, k)
    summary[shape] = (len(fails), worst)
    print(f"   D = C{shape}: {len(fails)} sector sets S fail 'any |S| readings';"
          f" minimum losable by m: {worst}")
check(summary[(4,)][0] == 2, "C4: exactly the two cosets of the order-two subgroup ({0,2},{1,3}) fail")
check(summary[(2, 2)][0] == 6, "C2xC2: all six 2-element sector sets fail")
check(losable([(0,), (2,)], (4,)) == 1, "C4, S={0,2}: lose any one reading, but not every pair")

# repeated-block family over C_b^2: S = 1 - (Z/b)^x inside D = Z/b
from math import gcd
for b in range(2, 13):
    S = sorted({(1 - u) % b for u in range(b) if gcd(u, b) == 1})
    k = losable([(s,) for s in S], (b,))
    tag = "any m suffice" if k == b - len(S) else "FAILS any m"
    print(f"   b={b:2d}: S = 1 - units = {S}, m={len(S)}, losable={k}, Singleton={b - len(S)}: {tag}")
    if is_prime(b):
        assert k == b - len(S) == 1
    if b in (4, 6):
        assert k < b - len(S)

# ------------------------------------------------------------- Part C
print("== Part C: a knot of order four (A = C4^2, rank 16)")


def pmod(a, g, q):
    """Reduce polynomial a (coeff list, low degree first) modulo monic g over F_q."""
    a = [x % q for x in a]
    dg = len(g) - 1
    while len(a) - 1 >= dg:
        top = a.pop()
        if top:
            sh = len(a) - dg
            for i in range(dg):
                a[sh + i] = (a[sh + i] - top * g[i]) % q
    while a and a[-1] == 0:
        a.pop()
    return a


def pmul(a, b, g, q):
    if not a or not b:
        return []
    r = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                r[i + j] += x * y
    return pmod(r, g, q)


def ppow(a, e, g, q):
    r = [1]
    while e:
        if e & 1:
            r = pmul(r, a, g, q)
        a = pmul(a, a, g, q)
        e >>= 1
    return r


def pgcd(a, b, q):
    a = [x % q for x in a]
    b = [x % q for x in b]
    while b and b[-1] == 0:
        b.pop()
    while b:
        inv = pow(b[-1], -1, q)
        bm = [x * inv % q for x in b]
        a = pmod(a, bm, q)
        a, b = b, a
    return a


def irreducible(g, q):
    f = len(g) - 1
    x = [0, 1]
    if ppow(x, q ** f, g, q) != pmod(x, g, q):
        return False
    for r in factor(f):
        h = ppow(x, q ** (f // r), g, q)
        h = (h + [0, 0])[:max(len(h), 2)]
        h[1] = (h[1] - 1) % q
        gg = pgcd(g, h, q)
        if len(gg) > 1:
            return False
    return True


def finite_field_root_of_unity(p, q):
    """F_{q^f} = F_q[x]/g with f = ord_p(q), and an element zeta of exact order p."""
    f = 1
    while pow(q, f, p) != 1:
        f += 1
    rng = random.Random(p * 100003 + q)
    while True:
        g = [rng.randrange(q) for _ in range(f)] + [1]
        if irreducible(g, q):
            break
    while True:
        y = [rng.randrange(q) for _ in range(f)]
        z = ppow(y, (q ** f - 1) // p, g, q)
        if z != [1] and z:
            return g, z


def omega_cyclotomic(p, q, b):
    """K = K_p K_q, K_r the degree-b subfield of Q(zeta_r); q splits completely in K_p.
    Tower L = K_p, z0 = pi_p = N_{Q(zeta_p)/L}(1 - zeta_p), so N_{L/Q} z0 = p.
    Only the b places of L over q contribute.  Embeddings L -> Q_q are computed
    through F_q(zeta_p) = F_{q^f}; the images of pi_p lie in F_q.  Returns Omega in Z/b."""
    gp = primitive_root(p)
    Hb = [pow(gp, b * i, p) for i in range((p - 1) // b)]  # b-th powers mod p
    g, zeta = finite_field_root_of_unity(p, q)
    hq = element_of_order(b, q)
    s = []
    for j in range(b):  # iota_j = iota_0 o theta^j, theta: zeta -> zeta^gp
        val = [1]
        for h in Hb:
            zz = ppow(zeta, pow(gp, j, p) * h % p, g, q)
            one_minus = pmod([(1 - (zz[0] if zz else 0)) % q] + [(-c) % q for c in zz[1:]], g, q)
            val = pmul(val, one_minus, g, q)
        assert len(val) == 1, "image of pi_p not in F_q: q does not split in K_p"
        u = pow(val[0], (q - 1) // b, q)
        s.append((-dlog_mu(u, hq, b, q)) % b)  # tame symbol: u acts by u^{-1}
    assert sum(s) % b == 0, s
    return sum(j * s[j] for j in range(b)) % b, s


# reproduce the two published examples with this independent cyclotomic code
om, s = omega_cyclotomic(13, 17, 2)
check(om == 1, f"cyclotomic code, b=2 (13,17): Omega(13) = {om}, symbols {s}")
om, s = omega_cyclotomic(7, 181, 3)
check(om != 0, f"cyclotomic code, b=3 (7,181): Omega(7) = {om}, symbols {s} (the 1,48,132 table read in the opposite orientation)")

import cmath
p4, q4 = 5, 101
check(q4 % (4 * p4) == 1 and pow(p4, (q4 - 1) // 4, q4) == 1,
      "(p,q) = (5,101): q = 1 mod 20 (q splits in Q(zeta5)) and 5^25 = 1 mod 101 (5 splits in K_101)")
print("   K = Q(zeta5) K_101 (K_101 the quartic subfield of Q(zeta101)), A = C4^2, n = 16; every")
print("   decomposition group is cyclic, so |D| = |wedge^2 C4^2| = 4 and D is cyclic (Tate).")
om, s = omega_cyclotomic(p4, q4, 4)
check(om == 0, f"Omega(5) = {om}: 5 IS a global norm here (p = 5 mod 8 forces Omega(p) even)")

z5 = [cmath.exp(2j * cmath.pi * k / 5) for k in range(5)]


def norm_zeta5(c):
    v = 1
    for k in range(1, 5):
        v *= sum(ci * z5[k] ** i for i, ci in enumerate(c))
    return round(v.real)


def omega_L5(c):
    """K_p-tower, L = Q(zeta5): z0 = c0 + c1 zeta + c2 zeta^2 + c3 zeta^3 of norm x, x prime
    split completely in K.  Only the four places over 101 contribute."""
    zq = element_of_order(5, 101)
    hq = element_of_order(4, 101)
    sL = []
    for j in range(4):  # theta: zeta -> zeta^2
        zz = pow(zq, pow(2, j, 5), 101)
        val = sum(ci * pow(zz, i, 101) for i, ci in enumerate(c)) % 101
        sL.append((-dlog_mu(pow(val, 25, 101), hq, 4, 101)) % 4)
    assert sum(sL) % 4 == 0
    return sum(j * sL[j] for j in range(4)) % 4


# second tower M = K_101 = Q(eta), normal basis of Gaussian periods, 5-adic places
g101 = primitive_root(101)
H4 = sorted({pow(x, 4, 101) for x in range(1, 101)})
cos4 = [sorted({pow(g101, j, 101) * h % 101 for h in H4}) for j in range(4)]
eta4 = [sum(cmath.exp(2j * cmath.pi * h / 101) for h in cs) for cs in cos4]
Gf, zeta101 = finite_field_root_of_unity(101, 5)  # zeta of order 101 in F_{5^25}
eta4_mod5 = []
for cs in cos4:
    acc = []
    for h in cs:
        zz = ppow(zeta101, h, Gf, 5)
        n_ = max(len(acc), len(zz))
        acc = [((acc[i] if i < len(acc) else 0) + (zz[i] if i < len(zz) else 0)) % 5 for i in range(n_)]
    acc = pmod(acc, Gf, 5)
    assert len(acc) <= 1, "period not in F_5: 5 does not split in K_101"
    eta4_mod5.append(acc[0] if acc else 0)


def norm_K101(c):
    v = 1
    for k in range(4):
        v *= sum(c[j] * eta4[(j + k) % 4] for j in range(4))
    assert abs(v.imag) < 1e-6
    return round(v.real)


def omega_M101(c):
    """K_q-tower: z0 = sum c_j eta_j; only the four places over 5 contribute
    (tame symbol of Q_5(zeta5)/Q_5: u acts by u^{-1}, valued in (Z/5)^x = Z/4)."""
    h5 = element_of_order(4, 5)
    sM = []
    for k in range(4):  # theta': eta_j -> eta_{j+1}
        u = sum(c[j] * eta4_mod5[(j + k) % 4] for j in range(4)) % 5
        sM.append((-dlog_mu(u, h5, 4, 5)) % 4)
    assert sum(sM) % 4 == 0
    return sum(j * sM[j] for j in range(4)) % 4


def splits_completely_K(ell):
    return ell % 5 == 1 and pow(ell, 25, 101) == 1


check(splits_completely_K(31), "31 = 1 mod 5 and 31^25 = 1 mod 101: 31 splits completely in K, so 31 lies in N J_K")
z31 = next(c for c in itertools.product(range(-3, 4), repeat=4) if norm_zeta5(c) == 31)
om31 = omega_L5(z31)
check(om31 % 2 == 1, f"Omega_L(31) = {om31} with z0 = {z31} in Z[zeta5]: a unit, so [31] generates D = C4")
check(2 * om31 % 4 == 2, "[961] = 2[31] is the element of order two: 961 is a local norm everywhere, not a global norm")
# cross-tower consistency: Omega_M = c * Omega_L with one fixed sign c, for every x tested
pairs = {}
for c in itertools.product(range(-2, 3), repeat=4):
    n_ = norm_K101(c)
    if n_ > 1 and is_prime(n_) and splits_completely_K(n_) and n_ not in pairs:
        pairs[n_] = [c, None]
for c in itertools.product(range(-13, 14), repeat=4):
    n_ = norm_zeta5(c)
    if n_ in pairs and pairs[n_][1] is None:
        pairs[n_][1] = c
        if all(v[1] for v in pairs.values()):
            break
ratios = set()
for ell, (cM, cL) in sorted(pairs.items()):
    oM, oL = omega_M101(cM), omega_L5(cL)
    print(f"   x = {ell}: Omega_M (5-adic, K_101 tower) = {oM}, Omega_L (101-adic, Q(zeta5) tower) = {oL}")
    ratios.add((oM * pow(oL, -1, 4)) % 4 if oL % 2 else None)
check(len(pairs) >= 2 and len(ratios) == 1 and None not in ratios,
      "the two towers agree up to one orientation sign on every tested generator")

# readings for S = {0,2} at the data 1, p, p^2, p^3
Pq = primes_1_mod(4)[0]
iP = pow(primitive_root(Pq), (Pq - 1) // 4, Pq)
rows = [[pow(pow(iP, (l * a) % 4, Pq), -1, Pq) for l in (0, 2)] for a in range(4)]
signs = [["+" if v == 1 else "-" for v in row] for row in rows]
print(f"   readings u {signs[0][1]} v, u {signs[1][1]} v, u {signs[2][1]} v, u {signs[3][1]} v"
      f" at first simple-root coefficients 1, 31, 961, 29791")
check(rows[0] == rows[2] and rows[1] == rows[3] and rows[0] != rows[1],
      "data 1 and 961 (and likewise 31 and 29791) give the same functional: the copy (1,-1) is invisible to 1 and 961")

print()
print("ALL CHECKS PASSED" if not FAIL else f"{len(FAIL)} FAILURES: {FAIL}")
