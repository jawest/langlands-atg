"""Exact replay for DEGREE35-DESCENT-REFEREE.md.

Run: python3 -I check_degree35_referee.py   (standard library only; no SymPy)

All arithmetic is exact: Fractions, Laurent polynomials, the fields Q(sqrt5),
Q(sqrt10), Q(omega), the quartic field of section 3 of the note, and Sturm
sequences for nonnegativity on real intervals.
"""
from fractions import Fraction as Fr
from itertools import combinations
import math

CHECKS = 0


def ok(cond, msg):
    global CHECKS
    assert cond, msg
    CHECKS += 1


# ---------------------------------------------------------------- polynomials
def norm(p):
    p = [Fr(c) for c in p]
    while p and p[-1] == 0:
        p.pop()
    return p


def add(*ps):
    n = max(len(p) for p in ps)
    return norm([sum((p[i] if i < len(p) else 0) for p in ps) for i in range(n)])


def scal(c, p):
    return norm([c * x for x in p])


def sub(p, q):
    return add(p, scal(-1, q))


def mul(p, q):
    if not p or not q:
        return []
    r = [Fr(0)] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            r[i + j] += x * y
    return norm(r)


def pw(p, k):
    r = [Fr(1)]
    for _ in range(k):
        r = mul(r, p)
    return r


def ev(p, x):
    r = 0
    for c in reversed(p):
        r = r * x + c
    return r


def comp(p, q):  # p(q(x))
    r = []
    for c in reversed(p):
        r = add(mul(r, q), [c])
    return r


def deriv(p):
    return norm([i * p[i] for i in range(1, len(p))])


def pdivmod(p, q):
    p, q = norm(p), norm(q)
    out = [Fr(0)] * max(1, len(p) - len(q) + 1)
    while p and len(p) >= len(q):
        c = p[-1] / q[-1]
        d = len(p) - len(q)
        out[d] = c
        p = sub(p, [Fr(0)] * d + scal(c, q))
    return norm(out), p


def pgcd(p, q):
    p, q = norm(p), norm(q)
    while q:
        p, q = q, pdivmod(p, q)[1]
    return scal(1 / p[-1], p)


def sturm(p):
    s = [norm(p), deriv(p)]
    while s[-1]:
        r = pdivmod(s[-2], s[-1])[1]
        if not r:
            break
        s.append(scal(-1, r))
    return s


def var(seq, x):
    v = [ev(q, x) for q in seq]
    v = [t for t in v if t != 0]
    return sum(1 for i in range(len(v) - 1) if (v[i] > 0) != (v[i + 1] > 0))


def nonneg(p, lo, hi=None):
    """Rigorous p >= 0 on [lo, hi] (hi=None: [lo, oo), using the Cauchy root bound).
    Sturm bisection partitions (lo, hi] into leaves with no root (tested at the
    midpoint) or one distinct root of the squarefree part (tested at both ends).
    Exact rational roots met as leaf ends get extra tests at r -/+ eps with eps
    certified root-free by Sturm.  Every root-free gap thus contains a test point;
    p is continuous, so p >= 0 at all tests implies p >= 0 on [lo, hi]."""
    p = norm(p)
    lo = Fr(lo)
    if not p:
        return True
    if hi is None:
        if p[-1] < 0:
            return False
        hi = max(lo + 1, 1 + max([abs(c / p[-1]) for c in p[:-1]] + [Fr(0)]))
    hi = Fr(hi)
    sf = pdivmod(p, pgcd(p, deriv(p)))[0] if len(p) > 1 else p
    s = sturm(sf)
    tests, exact = {lo, hi}, set()
    stack = [(lo, hi)]
    while stack:
        l, h = stack.pop()
        n = var(s, l) - var(s, h)
        if n == 0:
            tests.add((l + h) / 2)
            continue
        if n == 1 and h - l < Fr(1, 10**6):
            tests |= {l, h}
            exact |= {t for t in (l, h) if ev(sf, t) == 0}
            continue
        m = (l + h) / 2
        stack += [(l, m), (m, h)]
    for r in exact:
        eps = Fr(1, 10**7)
        while var(s, max(lo, r - eps)) - var(s, min(hi, r + eps)) > 1 or \
                (r - eps > lo and ev(sf, r - eps) == 0) or (r + eps < hi and ev(sf, r + eps) == 0):
            eps /= 3
        tests |= {max(lo, r - eps), min(hi, r + eps)}
    return all(ev(p, t) >= 0 for t in tests)


X = [Fr(0), Fr(1)]          # the variable
ONE = [Fr(1)]


def P(*c):
    return norm(list(c))


# ---------------------------------------------------------------- Laurent polys
def lmul(a, b):
    r = {}
    for i, x in a.items():
        for j, y in b.items():
            r[i + j] = r.get(i + j, 0) + x * y
    return {k: v for k, v in r.items() if v != 0}


def ladd(*ls):
    r = {}
    for l in ls:
        for k, v in l.items():
            r[k] = r.get(k, 0) + v
    return {k: v for k, v in r.items() if v != 0}


def lsc(c, a):
    return {k: c * v for k, v in a.items() if c * v != 0}


def lpoly(p, xl):  # p(x) at Laurent xl
    r = {}
    for c in reversed(p):
        r = ladd(lmul(r, xl), {0: c})
    return r


U = {1: Fr(1)}
UI = {-1: Fr(1)}
XL = {-1: Fr(1), 0: Fr(1), 1: Fr(1)}          # X = 1+u+1/u
spec = [{k: Fr(1)} for k in range(-2, 3)]     # symmetric-fourth spectrum
yL = ladd(*spec)
eL = ladd(*[lmul(a, b) for a, b in combinations(spec, 2)])
q2 = P(-1, -1, 1)                              # X^2-X-1
epol = P(1, 0, -2, 1)                          # X^3-2X^2+1
Hpol = sub(sub(mul(q2, epol), q2), epol)
fifth = mul(mul(P(1, 1), pw(X, 2)), pw(P(-2, 1), 2))   # (X+1)X^2(X-2)^2
ok(yL == lpoly(q2, XL), "y = q2(X)")
ok(eL == lpoly(epol, XL), "e = X^3-2X^2+1")
ok(lpoly(Hpol, XL) == ladd(*[{m: Fr(1)} for j in range(1, 6) for m in range(-j, j + 1)]),
   "H = q1+...+q5 on the Sym^4 torus")
ok(add(ONE, Hpol) == fifth, "1+H = (X+1)X^2(X-2)^2")
slack4 = mul(P(1, 1), pw(P(-1, -6, 1), 2))
low4 = P(-2, -13, -42, -22, 8)
ok(Hpol == add(slack4, low4), "identity (4)")
# |tr Sym^5|^2 with t^2 = X+1: Sym^5 trace t^5-4t^3+3t = t*X*(X-2)
ok(mul(P(1, 1), pw(mul(X, P(-2, 1)), 2)) == fifth, "fifth norm = (X+1)X^2(X-2)^2")
print("section 4 character identities OK")


# ---------------------------------------------------------------- Q(sqrt d)
class Qd:
    d = 5

    def __init__(s, a, b=0):
        s.a, s.b = Fr(a), Fr(b)

    def __add__(s, o):
        o = o if isinstance(o, Qd) else Qd(o)
        return Qd(s.a + o.a, s.b + o.b)
    __radd__ = __add__

    def __neg__(s):
        return Qd(-s.a, -s.b)

    def __sub__(s, o):
        return s + (-(o if isinstance(o, Qd) else Qd(o)))

    def __rsub__(s, o):
        return Qd(o) - s

    def __mul__(s, o):
        o = o if isinstance(o, Qd) else Qd(o)
        return Qd(s.a * o.a + Qd.d * s.b * o.b, s.a * o.b + s.b * o.a)
    __rmul__ = __mul__

    def inv(s):
        n = s.a * s.a - Qd.d * s.b * s.b
        return Qd(s.a / n, -s.b / n)

    def __truediv__(s, o):
        o = o if isinstance(o, Qd) else Qd(o)
        return s * o.inv()

    def __rtruediv__(s, o):
        return Qd(o) * s.inv()

    def __pow__(s, k):
        r = Qd(1)
        for _ in range(k):
            r = r * s
        return r

    def __eq__(s, o):
        o = o if isinstance(o, Qd) else Qd(o)
        return s.a == o.a and s.b == o.b

    def real(s):
        return float(s.a) + float(s.b) * math.sqrt(Qd.d)


def evq(p, x):
    r = Qd(0)
    for c in reversed(p):
        r = r * x + Qd(c)
    return r


# ---------------------------------------------------------------- (1) from section 2
# Marginal moments of X through degree 4 are (1,0,1,1,3).  Off D the triple is a
# rotation of (r,r,1-r), r^2=r+1, with Y=0.  Masses m_r of majority r are fixed by
# E[sum (Xi-Xj)^2]=6 (=10*P(D^c)) and E[sum (Xi-Xj)^2 X_l]=0 (=10*E[r 1_{D^c}]).
Qd.d = 5
phi, phib = Qd(Fr(1, 2), Fr(1, 2)), Qd(Fr(1, 2), Fr(-1, 2))
ok(phi * phi == phi + 1 and phib * phib == phib + 1, "golden roots")
ok((phi - phib) ** 2 == 5, "(r-r')^2=5")
mD = Fr(3, 5)
m_phi = (mD * (Qd(0) - phib)) / (phi - phib)
m_phib = Qd(mD) - m_phi
ok(m_phi * phi + m_phib * phib == 0, "E[r 1_{D^c}] = 0")
marg = [1, 0, 1, 1, 3]
D1 = []
for k in range(5):
    off = Qd(0)
    for m, r in [(m_phi, phi), (m_phib, phib)]:
        off = off + m * (Fr(2, 3) * r ** k + Fr(1, 3) * (1 - r) ** k)
    D1.append(Qd(marg[k]) - off)
M1 = [Fr(2, 5), Fr(-1, 5), Fr(1, 5), Fr(0), Fr(6, 5)]
ok(all(D1[k] == M1[k] for k in range(5)), "formula (1)")
ok(m_phi == Qd(Fr(3, 10), Fr(-3, 50)) and m_phib == Qd(Fr(3, 10), Fr(3, 50)),
   "swap masses (6-2r)/50 per odd index, summed")


def meanD(p):
    return sum(c * M1[i] for i, c in enumerate(p))


ok(meanD(low4) == 3, "split mean of degree-4 part of (4) is 3")
print("formula (1) and split mean 3 OK")

# ---------------------------------------------------------------- section 3 spot check
h3 = mul(P(1, 1), pw(X, 2))


def pa(a):
    return mul(mul(P(1, 1), P(-3, 1)), pw(P(a, 1), 2))


a3 = Fr(1, 3)
ok(meanD(pa(a3)) == (3 + 2 * a3 - 3 * a3 * a3) / 5 == Fr(2, 3), "mean of p_{1/3} on D")
ok(nonneg(sub(sub(pw(X, 4), pa(a3)), scal(Fr(4, 3), h3)), 3), "t^4-p >= 4h/3 on t>3")
ok(nonneg(add(sub(pw(q2, 2), pa(a3)), scal(Fr(2, 3), h3)), 3), "q2^2-p >= -2h/3 on t>3")
ok(nonneg(scal(-1, pa(a3)), -1, 3), "p_a <= 0 on [-1,3]")
# Rigorous rational version of (3): for rational a in (0,1/3) and rational m with
# m*q2^2 - p_a >= 0 on [3,oo) we get liminf V >= (3+2a-3a^2)/(5m).
quart = P(-9, 2, -6, -12, 1)
lo, hi = Fr(12472828027, 10**9), Fr(12472828028, 10**9)
ok(ev(quart, lo) < 0 < ev(quart, hi), "root z of the quartic bracketed")
ar = (lo - 3) / (3 * lo + 1)
mr = ev(pa(ar), hi) / ev(q2, lo) ** 2 * (1 + Fr(1, 10**8))
ok(nonneg(sub(scal(mr, pw(q2, 2)), pa(ar)), 3), "p_a <= m q2^2 on t>=3")
Vlow = (3 + 2 * ar - 3 * ar * ar) / (5 * mr)
ok(Fr(64753, 10**5) < Vlow < Fr(647537, 10**6), "liminf V >= 0.64753..")
# sharpness nodes, in the quartic field Q[z]/(quart)


class Kz:
    def __init__(s, p):
        s.p = pdivmod(norm(p), quart)[1]

    def __add__(s, o):
        return Kz(add(s.p, o.p if isinstance(o, Kz) else [Fr(o)]))
    __radd__ = __add__

    def __sub__(s, o):
        return Kz(sub(s.p, o.p if isinstance(o, Kz) else [Fr(o)]))

    def __rsub__(s, o):
        return Kz(sub([Fr(o)], s.p))

    def __mul__(s, o):
        return Kz(mul(s.p, o.p if isinstance(o, Kz) else [Fr(o)]))
    __rmul__ = __mul__

    def inv(s):  # extended Euclid in Q[z]
        r0, r1, s0, s1 = quart, s.p, [], [Fr(1)]
        while len(r1) > 1:
            q, r = pdivmod(r0, r1)
            r0, r1, s0, s1 = r1, r, s1, sub(s0, mul(q, s1))
        return Kz(scal(1 / r1[0], s1))

    def __truediv__(s, o):
        return s * (o if isinstance(o, Kz) else Kz([Fr(o)])).inv()

    def iszero(s):
        return not s.p


ok(len(pgcd(quart, deriv(quart))) == 1, "quartic squarefree")
z = Kz(X)
az = (z - 3) / (z * 3 + 1)
nodes = [Kz([Fr(0)]) - az, Kz([Fr(3)]), z]
wts = []
for i, t in enumerate(nodes):
    v, w = nodes[i - 2], nodes[i - 1]
    wts.append((v * w + 1) / ((t - v) * (t - w)))
for k, tgt in enumerate([1, 0, 1, 6]):
    tot = Kz([])
    for t, w in zip(nodes, wts):
        tk = Kz([Fr(1)])
        for _ in range(k):
            tk = tk * t
        tot = tot + w * tk
    ok((tot - tgt).iszero(), "sharp GL5 node moment %d" % k)
ok((az * 3 * z + 3 + az - z).iszero(), "node polynomial has zero mean")
print("section 3 spot checks OK (rigorous 0.64753 < liminf-bound)")

# ---------------------------------------------------------------- inequality (5)
# bivariate in the reciprocal-pair traces (a,b): y=1+a+b, e=1+y+ab
def bmul(A, B):
    R = {}
    for (i, j), c in A.items():
        for (k, l), d in B.items():
            R[(i + k, j + l)] = R.get((i + k, j + l), 0) + c * d
    return {k: v for k, v in R.items() if v != 0}


def badd(*As):
    R = {}
    for A in As:
        for k, v in A.items():
            R[k] = R.get(k, 0) + v
    return {k: v for k, v in R.items() if v != 0}


def bsc(c, A):
    return {k: c * v for k, v in A.items() if c * v != 0}


b1 = {(0, 0): Fr(1)}
ba = {(1, 0): Fr(1)}
bb = {(0, 1): Fr(1)}
by = badd(b1, ba, bb)
be = badd(b1, by, bmul(ba, bb))
bH = badd(bmul(by, be), bsc(-1, by), bsc(-1, be))


def cert(cye, c0, cy, cyy, ce):
    return badd(bsc(cye, bmul(by, be)), bsc(c0, b1), bsc(cy, by), bsc(cyy, bmul(by, by)), bsc(ce, be))


def ysub(B):  # bivariate expressed through y and e is not unique; work in (a,b)
    return B


for ext, res in [(P(5, 2, 1), mul(P(3, 1), pw(P(1, 3), 2))),
                 (P(-1, -1), mul(P(4, -4), P(3, 1))),
                 (P(-5, 3), scal(32, pw(P(-1, 1), 2)))]:
    # 9ye+7-4y+5y^2-5e with e replaced by the bound ext (ext/4 in the first case)
    e_ = scal(Fr(1, 4), ext) if ext == P(5, 2, 1) else ext
    lhs = add(scal(9, mul(X, e_)), P(7, -4, 5), scal(-5, e_))
    ok(lhs == (scal(Fr(1, 4), res) if ext == P(5, 2, 1) else res), "case of (5)")
ok(nonneg(mul(P(3, 1), pw(P(1, 3), 2)), -3), "(y+3)(3y+1)^2 >= 0 for y >= -3")
# Sharpness of (5): a feasible inert law with E H = -4/3 exactly.
law5 = [((Fr(-2, 3), Fr(-2, 3)), Fr(9, 16)), ((Fr(2), Fr(-2)), Fr(3, 8)), ((Fr(-2), Fr(-2)), Fr(1, 16))]


def ye_H(a, b):
    y = 1 + a + b
    e = 1 + y + a * b
    return y, e, y * e - y - e


mom = [sum(m * f for (a, b), m in law5 for f in [g(*ye_H(a, b))]) for g in
       (lambda y, e, H: 1, lambda y, e, H: y, lambda y, e, H: y * y, lambda y, e, H: e, lambda y, e, H: H)]
ok(mom == [1, 0, 1, 0, Fr(-4, 3)], "inert law: (1,y,y^2,e)=(1,0,1,0), E H = -4/3")
ok(Fr(1, 3) * 3 + Fr(2, 3) * Fr(-4, 3) == Fr(1, 9), "1/9 is exactly the note's method value")
print("inequality (5) and its exact sharpness OK")

# ---------------------------------------------------------------- the cube constraint
# Q(omega) arithmetic, omega^2 = -1-omega; Laurent polynomials in z over Q(omega).
class W:
    def __init__(s, a, b=0):
        s.a, s.b = Fr(a), Fr(b)

    def __add__(s, o):
        return W(s.a + o.a, s.b + o.b)

    def __mul__(s, o):  # (a+b w)(c+d w) = ac + (ad+bc) w + bd w^2
        return W(s.a * o.a - s.b * o.b, s.a * o.b + s.b * o.a - s.b * o.b)

    def z(s):
        return s.a == 0 and s.b == 0


def wl_mul(A, B):
    R = {}
    for i, x in A.items():
        for j, y in B.items():
            R[i + j] = R.get(i + j, W(0)) + x * y
    return {k: v for k, v in R.items() if not v.z()}


def wl_add(*As):
    R = {}
    for A in As:
        for k, v in A.items():
            R[k] = R.get(k, W(0)) + v
    return {k: v for k, v in R.items() if not v.z()}


def wl_sc(c, A):
    return {k: W(c) * v for k, v in A.items()}


om, omb = W(0, 1), W(-1, -1)
aL = {1: W(1), -1: W(1)}
cL = wl_add(wl_mul(aL, aL), {0: W(-2)})               # a^2-2
for zeta, zetab in [(W(1), W(1)), (om, omb), (omb, om)]:
    bL = {2: zeta, -2: zetab}                          # b = zeta z^2 + zetabar z^-2
    if zeta.a == 1 and zeta.b == 0:
        ok(not wl_add(bL, wl_sc(-1, cL)), "zeta=1: b = a^2-2")
    else:
        q = wl_add(wl_mul(bL, bL), wl_mul(cL, bL), wl_mul(cL, cL), {0: W(-3)})
        ok(not q, "zeta=omega: b^2+(a^2-2)b+(a^2-2)^2-3 = 0")
# Degeneracies: exhaustive over roots of unity of order N<=120.  z1=t^i, z2=t^j.
for N in range(1, 121):
    targets = {tuple(sorted([k % N, -k % N, 2 * k % N, -2 * k % N])) for k in range(N)}
    for i in range(N):
        for j in range(i, N):
            if tuple(sorted([3 * i % N, -3 * i % N, 3 * j % N, -3 * j % N])) not in targets:
                continue
            good = False
            for (p, q) in [(i, j), (j, i)]:
                for s in (1, -1):
                    if (q - s * 2 * p) % N == 0:
                        good = True                                   # Gamma_1
                    if N % 3 == 0 and ((q - s * 2 * p - N // 3) % N == 0 or (q - s * 2 * p + N // 3) % N == 0):
                        good = True                                   # Gamma_2
            ok(good, "degenerate cube shape off both curves: N=%d i=%d j=%d" % (N, i, j))
print("cube constraint and all root-of-unity degeneracies (N<=120) OK")


def curve_checks(B):
    """B >= 0 on Gamma1 (b=a^2-2, a in [-2,oo)) and on Gamma2 (both roots, a in [-2,2])."""
    g1 = []
    for (i, j), c in B.items():
        g1 = add(g1, scal(c, mul(pw(X, i), pw(P(-2, 0, 1), j))))
    c1 = P(-2, 0, 1)
    c0 = sub(mul(c1, c1), [Fr(3)])
    pb = [[], [], []]
    for (i, j), c in B.items():
        assert j <= 2
        pb[j] = add(pb[j], scal(c, pw(X, i)))
    alpha = sub(pb[1], mul(pb[2], c1))
    beta = sub(pb[0], mul(pb[2], c0))
    S = sub(scal(2, beta), mul(alpha, c1))
    Np = add(sub(mul(mul(alpha, alpha), c0), mul(mul(alpha, beta), c1)), mul(beta, beta))
    return nonneg(g1, -2), nonneg(S, -2, 2), nonneg(Np, -2, 2)


user = cert(26, 21, -14, 13, -16)
ok(all(curve_checks(user)), "26ye+21-14y+13y^2-16e >= 0 on both curves and the positive branch")
ok(all(curve_checks(cert(9, 7, -4, 5, -5))), "(5) on the curves (sanity)")
lam = [Fr(-21, 26), Fr(-12, 26), Fr(-13, 26), Fr(-10, 26)]
ok(badd(bsc(Fr(1, 26), user), bsc(-1, bH), bsc(lam[0], b1), bsc(lam[1], by),
        bsc(lam[2], bmul(by, by)), bsc(lam[3], be)) == {}, "user certificate = 26(H - Lambda)")
ok(1 + Fr(2, 3) * (lam[0] + lam[2]) == Fr(5, 39), "user F bound 5/39")
print("user's certificate verified exactly: F mean >= 5/39")

# Near-optimal rational certificate under the cube constraint.
lamR = [Fr(-81095, 100000), Fr(-466718, 10**6), Fr(-489997, 10**6), Fr(-383826, 10**6)]
BR = badd(bH, bsc(-lamR[0], b1), bsc(-lamR[1], by), bsc(-lamR[2], bmul(by, by)), bsc(-lamR[3], be))
ok(all(curve_checks(BR)), "H >= Lambda_R on both curves and the positive branch")
FR = 1 + Fr(2, 3) * (lamR[0] + lamR[2])
ok(FR == Fr(66351, 500000) and FR > Fr(5, 39), "improved F bound 66351/500000 > 5/39")
print("improved certificate: liminf E_F H >= 66351/500000 = %.6f" % float(FR))

# Section 7 model spot checks (moment model only).
Qd.d = 5
inert = [(Qd(3), 1), (Qd(-1), 15), (Qd(0), 20), (phi, 12), (phib, 12)]
for poly, tgt in [(q2, 0), (epol, 0), (pw(q2, 2), 1), (Hpol, 0)]:
    ok(sum((evq(poly, v) * w for v, w in inert), Qd(0)) == Qd(60 * tgt), "section 7 inert law")
Qd.d = 10
Dlaw = [(Qd(-1), Qd(Fr(1, 6)))]
for s in (1, -1):
    t = Qd(3, s)
    Dlaw.append((t, Qd(1) / (Qd(5) * (1 + t) * (1 + t * t))))
for k in range(5):
    ok(sum((m * v ** k for v, m in Dlaw), Qd(0)) == Qd(M1[k]), "section 7 D-part reproduces (1)")
ok(sum((m * evq(Hpol, v) for v, m in Dlaw), Qd(0)) == Qd(3), "section 7 split H mean 3")
print("section 7 model spot checks OK")
print("ALL %d CHECKS PASSED" % CHECKS)
