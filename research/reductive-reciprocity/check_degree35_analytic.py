"""Exact checks for DEGREE35-ANALYTIC-INPUT.md.

Run: python3 -I check_degree35_analytic.py   (standard library only; no SymPy)

Every assertion is exact (integers, Fractions, or exact arithmetic in Q(sqrt d)).
The only floats are in printed summaries.  The script does not test any
analytic hypothesis; it checks the algebra, the Langlands-Shahidi weight budget,
the inert linear-programming certificate and the moment models.
"""
from collections import Counter
from fractions import Fraction as Fr
from itertools import combinations, combinations_with_replacement, product
from math import isqrt

# ---------------------------------------------------------------------------
# 0. Small exact helpers
# ---------------------------------------------------------------------------


class QF:
    """Element a + b*sqrt(d) of Q(sqrt d), d a positive non-square integer."""

    __slots__ = ("a", "b", "d")

    def __init__(self, a, b=0, d=3):
        self.a, self.b, self.d = Fr(a), Fr(b), d

    def _c(self, o):
        return o if isinstance(o, QF) else QF(o, 0, self.d)

    def __add__(self, o):
        o = self._c(o)
        return QF(self.a + o.a, self.b + o.b, self.d)

    __radd__ = __add__

    def __neg__(self):
        return QF(-self.a, -self.b, self.d)

    def __sub__(self, o):
        return self + (-self._c(o))

    def __rsub__(self, o):
        return self._c(o) - self

    def __mul__(self, o):
        o = self._c(o)
        return QF(self.a * o.a + self.d * self.b * o.b, self.a * o.b + self.b * o.a, self.d)

    __rmul__ = __mul__

    def inv(self):
        n = self.a * self.a - self.d * self.b * self.b
        assert n != 0
        return QF(self.a / n, -self.b / n, self.d)

    def __truediv__(self, o):
        return self * self._c(o).inv()

    def __rtruediv__(self, o):
        return self._c(o) * self.inv()

    def sign(self):
        a, b, d = self.a, self.b, self.d
        if a >= 0 and b >= 0:
            return 0 if a == 0 and b == 0 else 1
        if a <= 0 and b <= 0:
            return -1
        s = 1 if a > 0 else -1          # a, b of opposite signs
        return s if a * a > d * b * b else -s

    def is_zero(self):
        return self.a == 0 and self.b == 0

    def bounds(self, digits=40):
        """Rational interval containing the real value."""
        m = isqrt(self.d * 10 ** (2 * digits))
        lo, hi = Fr(m, 10 ** digits), Fr(m + 1, 10 ** digits)
        if self.b >= 0:
            return self.a + self.b * lo, self.a + self.b * hi
        return self.a + self.b * hi, self.a + self.b * lo

    def __float__(self):
        lo, hi = self.bounds(30)
        return float((lo + hi) / 2)


def qpow(b, j):
    r = QF(1, 0, b.d)
    for _ in range(j):
        r = r * b
    return r


def solve_linear(M, rhs, one):
    """Gauss-Jordan over an exact field; `one` is the field's 1."""
    n = len(rhs)
    A = [list(r) + [v] for r, v in zip(M, rhs)]
    for i in range(n):
        p = next(r for r in range(i, n) if not _is_zero(A[r][i]))
        A[i], A[p] = A[p], A[i]
        piv = A[i][i]
        A[i] = [v / piv for v in A[i]]
        for r in range(n):
            if r != i and not _is_zero(A[r][i]):
                f = A[r][i]
                A[r] = [x - f * y for x, y in zip(A[r], A[i])]
    return [A[i][n] for i in range(n)]


def _is_zero(v):
    return v.is_zero() if isinstance(v, QF) else v == 0


# Polynomials in one variable X: lists of Fractions, index = degree.
def padd(p, q):
    n = max(len(p), len(q))
    return ptrim([(p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0) for i in range(n)])


def pscale(p, c):
    return ptrim([c * v for v in p])


def psub(p, q):
    return padd(p, pscale(q, -1))


def pmul(p, q):
    r = [Fr(0)] * (len(p) + len(q) - 1) if p and q else []
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i + j] += a * b
    return ptrim(r)


def ptrim(p):
    p = [Fr(v) for v in p]
    while p and p[-1] == 0:
        p.pop()
    return p


def peval(p, x):
    r = 0
    for c in reversed(p):
        r = r * x + c
    return r


def pdiv(p, q):
    p = list(p)
    out = [Fr(0)] * max(len(p) - len(q) + 1, 1)
    while len(p) >= len(q) and p:
        c = p[-1] / q[-1]
        k = len(p) - len(q)
        out[k] = c
        for i, v in enumerate(q):
            p[i + k] -= c * v
        p = ptrim(p)
    return ptrim(out), p


def pderiv(p):
    return ptrim([i * p[i] for i in range(1, len(p))])


def sturm_roots(p, lo):
    """Number of distinct real roots of p in (lo, +infinity)."""
    seq = [p, pderiv(p)]
    while len(seq[-1]) > 1:
        _, r = pdiv(seq[-2], seq[-1])
        if not r:
            break
        seq.append(pscale(r, -1))

    def changes(vals):
        vals = [v for v in vals if v != 0]
        return sum(1 for a, b in zip(vals, vals[1:]) if (a > 0) != (b > 0))

    at_lo = changes([peval(s, lo) for s in seq])
    at_inf = changes([s[-1] for s in seq])
    return at_lo - at_inf


X = [Fr(0), Fr(1)]
ONE = [Fr(1)]


def ppow(p, n):
    r = ONE
    for _ in range(n):
        r = pmul(r, p)
    return r


checks = 0


def ok(cond, msg):
    global checks
    assert cond, msg
    checks += 1


# ---------------------------------------------------------------------------
# 1. B2 = C2 weights.  Doubled SO5 coordinates (p,q) = 2*(x1,x2).
#    W = std (5), S = spin (4).  Sp4 label V(a,b) has highest weight (a+2b, a).
# ---------------------------------------------------------------------------

W = Counter({(2, 0): 1, (-2, 0): 1, (0, 2): 1, (0, -2): 1, (0, 0): 1})
SPIN = Counter({(1, 1): 1, (1, -1): 1, (-1, 1): 1, (-1, -1): 1})
TRIV = Counter({(0, 0): 1})


def tensor(A, B):
    C = Counter()
    for a, m in A.items():
        for b, n in B.items():
            C[tuple(x + y for x, y in zip(a, b))] += m * n
    return C


def ext(A, k):
    el = list(A.elements())
    C = Counter()
    for idx in combinations(range(len(el)), k):
        C[tuple(sum(el[i][c] for i in idx) for c in range(len(el[0])))] += 1
    return C


def sym(A, k):
    el = list(A.elements())
    C = Counter()
    for idx in combinations_with_replacement(range(len(el)), k):
        C[tuple(sum(el[i][c] for i in idx) for c in range(len(el[0])))] += 1
    return C


def csub(A, B):
    C = Counter(A)
    C.subtract(B)
    assert all(v >= 0 for v in C.values()), "not a sub-multiset"
    return +C


def cadd(*As):
    C = Counter()
    for A in As:
        C.update(A)
    return C


def height(w):
    return 3 * w[0] + w[1]


def labels(w):
    p, q = w
    return (q, (p - q) // 2)


def weyl_dim(a, b):
    return (a + 1) * (b + 1) * (a + b + 2) * (a + 2 * b + 3) // 6


_irr = {}
# Kostant's multiplicity formula.  Positive roots of B2 in doubled coordinates and rho = (3,1).
POSROOTS = [(2, -2), (0, 2), (2, 0), (2, 2)]
RHO = (3, 1)
WEYL = []
for perm in ((0, 1), (1, 0)):
    for s1 in (1, -1):
        for s2 in (1, -1):
            sgn = (1 if perm == (0, 1) else -1) * s1 * s2
            WEYL.append((perm, (s1, s2), sgn))


def wact(wd, v):
    perm, sg, _ = wd
    return (sg[0] * v[perm[0]], sg[1] * v[perm[1]])


def kostant(nu):
    x_, y_ = nu
    if x_ < 0 or x_ % 2 or y_ % 2:
        return 0
    tot = 0
    for n1 in range(x_ // 2 + 1):
        for n4 in range(x_ // 2 - n1 + 1):
            n2 = (y_ + 2 * n1 - 2 * n4)
            if n2 >= 0 and n2 % 2 == 0:
                tot += 1
    return tot


def irr(a, b):
    """Character of V(a,b) (highest weight (a+2b, a)) by Kostant's formula."""
    if (a, b) in _irr:
        return _irr[(a, b)]
    lam = (a + 2 * b, a)
    lr = (lam[0] + RHO[0], lam[1] + RHO[1])
    C = Counter()
    for p_ in range(-lam[0], lam[0] + 1):
        for q_ in range(-lam[0], lam[0] + 1):
            if (p_ - lam[0]) % 2 or (q_ - lam[1]) % 2:
                continue
            mr = (p_ + RHO[0], q_ + RHO[1])
            m = sum(wd[2] * kostant((wact(wd, lr)[0] - mr[0], wact(wd, lr)[1] - mr[1])) for wd in WEYL)
            if m:
                assert m > 0
                C[(p_, q_)] = m
    assert sum(C.values()) == weyl_dim(a, b)
    _irr[(a, b)] = C
    return C


def decompose(C):
    C = Counter(C)
    out = Counter()
    while +C:
        C = +C
        top = max(C, key=height)
        m = C[top]
        assert top[0] >= top[1] >= 0 and (top[0] - top[1]) % 2 == 0
        lab = labels(top)
        out[lab] += m
        for w, k in irr(*lab).items():
            C[w] -= m * k
        assert all(v >= 0 for v in C.values())
    return out


L2W = ext(W, 2)
H = csub(tensor(W, L2W), cadd(W, L2W))
ok(decompose(W) == Counter({(0, 1): 1}) and decompose(SPIN) == Counter({(1, 0): 1}), "fundamentals")
ok(decompose(L2W) == Counter({(2, 0): 1}) and sym(SPIN, 2) == L2W, "Lambda^2 W = V(2,0) = Sym^2 spin")
ok(decompose(tensor(W, L2W)) == Counter({(2, 1): 1, (2, 0): 1, (0, 1): 1}), "W (x) L2W")
ok(decompose(H) == Counter({(2, 1): 1}) and sum(H.values()) == 35, "H = V(2,1), dim 35")
ok(ext(L2W, 2) == cadd(L2W, H), "Lambda^2(Lambda^2 W) = Lambda^2 W + H (degree 45)")
V40 = irr(4, 0)
ok(V40 == sym(SPIN, 4) and sum(V40.values()) == 35 and V40 != H, "second 35 = V(4,0) = Sym^4 spin")
ok(decompose(sym(L2W, 2)) == Counter({(0, 0): 1, (0, 1): 1, (0, 2): 1, (4, 0): 1}),
   "Sym^2(Lambda^2 W) = 1 + W + V(0,2) + V(4,0)")
ok(decompose(tensor(L2W, L2W)) == Counter({(0, 0): 1, (0, 1): 1, (0, 2): 1, (4, 0): 1, (2, 0): 1, (2, 1): 1}),
   "Lambda^2 W (x) Lambda^2 W = 1+W+V(0,2)+V(4,0)+L2W+H")
ok(decompose(tensor(W, W)) == Counter({(0, 0): 1, (2, 0): 1, (0, 2): 1}), "W (x) W = 1 + L2W + V(0,2)")
ok(decompose(sym(W, 2)) == Counter({(0, 0): 1, (0, 2): 1}), "Sym^2 W = 1 + V(0,2)")
ok(ext(W, 3) == L2W and ext(W, 4) == W, "Lambda^3 W = Lambda^2 W, Lambda^4 W = W")
# GL5 Schur functor S_(2,1) = V (x) Lambda^2 V - Lambda^3 V, restricted to SO5:
ok(csub(tensor(W, L2W), ext(W, 3)) == cadd(H, W), "S_(2,1)(W) = H + W (degree 40)")
ok(decompose(tensor(SPIN, L2W)) == Counter({(3, 0): 1, (1, 1): 1, (1, 0): 1}), "spin (x) L2W (E8 r1 with spin)")
ok(decompose(tensor(SPIN, W)) == Counter({(1, 1): 1, (1, 0): 1}), "spin (x) W")
ok(decompose(tensor(SPIN, SPIN)) == Counter({(0, 0): 1, (0, 1): 1, (2, 0): 1}), "spin (x) spin")
# highest weights in SO5 coordinates (x1,x2) = doubled/2:
ok(max(H, key=height) == (4, 2) and max(V40, key=height) == (4, 4), "hw 2e1+e2 versus 2e1+2e2")
# weight multiplicities: H and V(4,0) are not multiplicity free; the only
# multiplicity-free irreducibles of dimension <= 35 are 1, spin, W.
ok(H[(0, 0)] == 3 and V40[(0, 0)] == 3 and max(H.values()) == 3, "zero weight multiplicity 3")
mf = sorted((a, b) for a in range(5) for b in range(5)
            if weyl_dim(a, b) <= 35 and max(irr(a, b).values()) == 1)
ok(mf == [(0, 0), (0, 1), (1, 0)], "multiplicity-free list")
print("[1] B2 identities: L2(L2 W) = L2 W + V(2,1); W(x)L2W = V(2,1)+V(2,0)+V(0,1);")
print("    S_(2,1)(W) = V(2,1)+W; second 35 = V(4,0) = Sym^4 spin; zero-weight mult 3; OK")

# Principal SL2: doubled weight (p,q) -> SL2 weight 2p+q (W -> Sym^4, spin -> Sym^3).


def principal(C):
    S = Counter()
    for (p, q), m in C.items():
        S[2 * p + q] += m
    out = Counter()
    while +S:
        S = +S
        top = max(S)
        m = S[top]
        out[top] += m
        for w in range(-top, top + 1, 2):
            S[w] -= m
        assert all(v >= 0 for v in S.values())
    return out


def q_list(C):
    return sorted(principal(C).elements())


ok(q_list(W) == [4] and q_list(SPIN) == [3] and q_list(L2W) == [2, 6], "W, spin, L2W on principal SL2")
ok(q_list(H) == [2, 4, 6, 8, 10], "H = q1+...+q5 (Sym^2,...,Sym^10)")
ok(q_list(V40) == [0, 4, 6, 8, 12], "V(4,0) = q0+q2+q3+q4+q6")
ok(q_list(irr(0, 2)) == [4, 8], "V(0,2) = q2+q4")
ok(q_list(irr(3, 0)) == [3, 5, 9] and q_list(irr(1, 1)) == [1, 5, 7], "V(3,0), V(1,1) spinorial")
print("[2] principal SL2: H = Sym^2+...+Sym^10 (top weight 10), V(4,0) contains Sym^0 and Sym^12; OK")

# ---------------------------------------------------------------------------
# 2. GSp4 torus (t1,t2,mu): V eigenvalues t1, t2, mu/t2, mu/t1.  Check the twisted
#    normalisations used for the spin picture.  Monomial (a,b,c) -> SO5 doubled
#    weight (a+b, a-b); the centre (z,z,z^2) acts by z^(a+b+2c).
# ---------------------------------------------------------------------------
V4 = Counter({(1, 0, 0): 1, (0, 1, 0): 1, (0, -1, 1): 1, (-1, 0, 1): 1})


def twist(C, k):
    return Counter({(a, b, c + k): m for (a, b, c), m in C.items()})


def to_so5(C):
    out = Counter()
    for (a, b, c), m in C.items():
        assert a + b + 2 * c == 0, "not trivial on the centre"
        out[(a + b, a - b)] += m
    return out


S2V, L2V = sym(V4, 2), ext(V4, 2)
S31 = ext(S2V, 2)                               # Lambda^2 Sym^2 = S_(3,1)
ok(S31 == csub(tensor(V4, sym(V4, 3)), sym(V4, 4)), "Lambda^2 Sym^2 V = S_(3,1) V (Pieri)")
S211 = csub(tensor(L2V, S2V), S31)
ok(S211 == csub(tensor(ext(V4, 3), V4), ext(V4, 4)), "S_(2,1,1) by two Pieri rules")
ok(to_so5(twist(L2V, -1)) == cadd(W, TRIV), "Lambda^2 V (x) mu^-1 = W + 1")
ok(to_so5(twist(S2V, -1)) == L2W, "Sym^2 V (x) mu^-1 = Lambda^2 W")
ok(to_so5(twist(S31, -2)) == cadd(L2W, H), "S_(3,1) V (x) mu^-2 = Lambda^2 W + H")
ok(to_so5(twist(sym(V4, 4), -2)) == V40, "Sym^4 V (x) mu^-2 = V(4,0)")
ok(to_so5(twist(S211, -2)) == cadd(W, L2W), "S_(2,1,1) V (x) mu^-2 = W + Lambda^2 W")
ok(to_so5(twist(tensor(L2V, S2V), -2)) == cadd(tensor(W, L2W), L2W), "(L2 V (x) S2 V) mu^-2 = W(x)L2W + L2W")
# multiplicity: S_(3,1) of GL4 and S_(2,1,1) = Lambda^2 Lambda^2 of GL5 are not multiplicity free
E5 = Counter({tuple(int(i == j) for j in range(5)): 1 for i in range(5)})
E4 = Counter({tuple(int(i == j) for j in range(4)): 1 for i in range(4)})
ok(ext(ext(E5, 2), 2)[(1, 1, 1, 1, 0)] == 3, "GL5 Lambda^2 Lambda^2 weight multiplicity 3")
ok(ext(sym(E4, 2), 2)[(2, 1, 1, 0)] == 2, "GL4 S_(3,1) weight multiplicity 2")
# degrees of the GL5 functors (centre z acts by z^deg); cubic twist exponent deg mod 3
deg = {"std": 1, "L2": 2, "S21": 3, "std(x)L2": 3, "L2L2": 4}
ok({k: v % 3 for k, v in deg.items()} == {"std": 1, "L2": 2, "S21": 0, "std(x)L2": 0, "L2L2": 1},
   "C (x) xi^k twists: S21 and std(x)L2 invariant, L2L2 by xi^k, L2 by xi^2k")
print("[3] GSp4 normalisations (mu = multiplier): L2V/mu = 1+W, S2V/mu = L2W, S31/mu^2 = L2W+H,")
print("    S4/mu^2 = V(4,0); GL5 degree-40/50 functors are invariant under C -> C(x)xi; OK")

# ---------------------------------------------------------------------------
# 3. Polynomials in X = tr Ad on the symmetric-fourth (principal) locus.
#    q_j = trace of Sym^{2j} (x) omega^{-j}; q_{j+1} = (X-1) q_j - q_{j-1}.
# ---------------------------------------------------------------------------
q = [ONE, X]
for j in range(1, 8):
    q.append(psub(pmul(padd(X, [-1]), q[j]), q[j - 1]))
y = q[2]
e = padd(q[1], q[3])
Hx = psub(psub(pmul(y, e), y), e)
ok(y == ptrim([-1, -1, 1]) and e == ptrim([1, 0, -2, 1]), "y = X^2-X-1, e = X^3-2X^2+1")
ok(Hx == padd(padd(padd(q[1], q[2]), padd(q[3], q[4])), q[5]), "H = q1+...+q5")
ok(padd(Hx, ONE) == pmul(pmul([1, 1], [0, 0, 1]), ppow([-2, 1], 2)), "H+1 = (X+1)X^2(X-2)^2")
ok(Hx == ptrim([-1, 0, 4, 0, -3, 1]), "H = X^5-3X^4+4X^2-1")


def qprod(i, j):
    out = []
    for k in range(abs(i - j), i + j + 1):
        out = padd(out, q[k])
    return out


ok(pmul(q[1], q[3]) == qprod(1, 3) and pmul(q[2], q[3]) == qprod(2, 3), "Clebsch-Gordan for q_j")
e2 = pmul(e, e)
ok(e2 == padd(padd(pscale(q[0], 2), pscale(q[1], 2)),
              padd(padd(pscale(q[2], 4), pscale(q[3], 3)), padd(pscale(q[4], 3), padd(q[5], q[6])))),
   "e^2 = 2+2q1+4q2+3q3+3q4+q5+q6")
mixed = pmul(e, q[1])
ok(mixed == padd(padd(q[0], q[1]), padd(padd(pscale(q[2], 2), q[3]), q[4])),
   "Lambda^2 B (x) A_j = q0+q1+2q2+q3+q4")
M1 = [Fr(c, 5) for c in (2, -1, 1, 0, 6)]       # (1): E[1_D X^k], k = 0..4


def Dmean(p, moms=M1):
    assert len(p) <= len(moms)
    return sum(c * moms[k] for k, c in enumerate(p))


r_ = [Fr(0), Fr(1)]
# off D: (X0,X1,X2) a permutation of (r,r,1-r), r^2 = r+1; reduce modulo y = X^2-X-1
ok(pdiv(e, y)[1] == [] and pdiv(Hx, y)[1] == [], "e = H = 0 on the swap locus")
ok(Dmean(pmul(e, X)) == 1, "E_L[e X_j] = 1 from (1) for each j (mixed pole implied)")
ok(Dmean(e) == 0 and Dmean(pmul(q[3], X)) == Fr(4, 5), "D-means of e and q3*X")
# Sym^6 pole with A_j (j != i): on D q3(X)X, off D q3(X_i) = -X_i, E[1_{D^c} X_i X_j] = -1/5
ok(pdiv(padd(q[3], X), y)[1] == [], "q3 = -X on the swap locus")
ok(Dmean(pmul(q[3], X)) + Fr(1, 5) == 1, "E_L[q3(X_i) X_j] = 1 for j != i")
ok(Dmean(pmul(q[3], X)) - (1 - Fr(1, 5)) == 0, "E_L[q3(X_i) X_i] = 0")
print("[4] mixed test: L(L2B x A_j) = zeta L(A_j) L(B)^2 L(Sym^6) L(Sym^8); means E[eX_j] = 1 forced by (1)")

# Conditional (Sym^6 weakly automorphic => contradiction).  If Sym^6 pi_i (x) omega^-3 were an
# isobaric automorphic Sigma, the poles force Sigma = A_j1 ⊞ A_j2 ⊞ chi|.|^t.  At a swap place,
# a permutation of (r, r, 1-r) with r^2 = r+1 (r = majority value), the leftover character value
# is q3(X_i) - (X_j1 + X_j2) = -r^2, of absolute value phi^{+-2}: impossible for t = 0 and, as
# the norms vary, for any fixed t.  Likewise Lambda^2 B - (A0+A1+A2) and, at split places of F,
# Lambda^2 C - AI(A0) leave e - (X0+X1+X2) = -(r+1) = -r^2.
for sgn in (1, -1):
    r = QF(Fr(1, 2), Fr(sgn, 2), 5)
    ok((r * r - r - 1).is_zero(), "golden root")
    for trip in {(0, 0, 1), (0, 1, 0), (1, 0, 0)}:
        Xs = [r if t_ == 0 else 1 - r for t_ in trip]
        for i in range(3):
            q3 = sum((c * qpow(Xs[i], k) for k, c in enumerate(q[3])), QF(0, 0, 5))
            rest = sum((Xs[j] for j in range(3) if j != i), QF(0, 0, 5))
            ok((q3 - rest + r * r).is_zero(), "Sym^6 leftover = -r^2")
        ev = sum((c * qpow(Xs[0], k) for k, c in enumerate(e)), QF(0, 0, 5))
        ok(ev.is_zero() and (ev - (Xs[0] + Xs[1] + Xs[2]) + r * r).is_zero(), "L2B, L2C leftover = -r^2")
    ok(not (r * r - 1).is_zero() and not (r * r + 1).is_zero() and not (r * r * r * r - 1).is_zero(),
       "-r^2 is not a unit-modulus real")
# F-level: det Ind_{L/F} 1 for a cyclic cubic extension is the sign of a 3-cycle (+1)
perm = (1, 2, 0)
inv = sum(1 for i in range(3) for j in range(i + 1, 3) if perm[i] > perm[j])
ok(inv % 2 == 0, "3-cycle is even: det AI(A0) = omega_A0|F = 1")
print("[5] conditionals: weak Sym^6 (GL7), weak L2B (GL10/L) or weak L2C (GL10/F) each contradict; OK")

# ---------------------------------------------------------------------------
# 4. The two 35s on the principal locus:  V(4,0) contains q0, H does not.
# ---------------------------------------------------------------------------
ok(principal(V40)[0] == 1 and principal(H)[0] == 0, "invariant of principal SO3 in V(4,0) only")

# ---------------------------------------------------------------------------
# 5. Langlands-Shahidi weight budget.  For every maximal Levi of every split
#    exceptional group (and classical groups of small rank), the largest
#    principal-SL2 weight of r_j o phi when each GL-block / classical block of the
#    dual Levi carries a sum of Sym^m (m <= 4) and E6/E7 blocks carry nothing.
# ---------------------------------------------------------------------------


def cartan(typ, n):
    A = [[0] * n for _ in range(n)]
    for i in range(n):
        A[i][i] = 2

    def edge(i, j, aij=-1, aji=-1):
        A[i][j], A[j][i] = aij, aji
    if typ == "A":
        for i in range(n - 1):
            edge(i, i + 1)
    elif typ == "B":
        for i in range(n - 2):
            edge(i, i + 1)
        edge(n - 2, n - 1, -1, -2)       # alpha_n short: <a_{n-1}^v, a_n> = -1, <a_n^v, a_{n-1}> = -2
    elif typ == "C":
        for i in range(n - 2):
            edge(i, i + 1)
        edge(n - 2, n - 1, -2, -1)       # alpha_n long
    elif typ == "D":
        for i in range(n - 2):
            edge(i, i + 1)
        edge(n - 3, n - 1)
    elif typ == "E":
        for i, j in [(0, 2), (2, 3), (3, 4), (1, 3)] + [(k, k + 1) for k in range(4, n - 1)]:
            edge(i, j)
    elif typ == "F":
        edge(0, 1)
        edge(1, 2, -1, -2)
        edge(2, 3)
    elif typ == "G":
        edge(0, 1, -3, -1)               # alpha_1 short
    return A


def positive_roots(A):
    n = len(A)
    simple = [tuple(int(i == j) for j in range(n)) for i in range(n)]
    roots = set(simple)
    layer = list(simple)
    while layer:
        new = []
        for r in layer:
            for i in range(n):
                p = 0
                s = list(r)
                while True:
                    s[i] -= 1
                    if tuple(s) in roots:
                        p += 1
                    else:
                        break
                pair = sum(A[i][j] * r[j] for j in range(n))
                if p - pair > 0:
                    t = list(r)
                    t[i] += 1
                    t = tuple(t)
                    if t not in roots:
                        roots.add(t)
                        new.append(t)
        layer = new
    return roots


def symmetrizer(A):
    n = len(A)
    d = [None] * n
    d[0] = Fr(1)
    changed = True
    while changed:
        changed = False
        for i in range(n):
            for j in range(n):
                if d[i] is not None and d[j] is None and A[i][j] != 0:
                    d[j] = d[i] * A[i][j] / A[j][i]
                    changed = True
    return d                                 # d_i proportional to |alpha_i|^2


def components(A, nodes):
    nodes = set(nodes)
    comps = []
    while nodes:
        st = [nodes.pop()]
        comp = set(st)
        while st:
            i = st.pop()
            for j in list(nodes):
                if A[i][j] != 0:
                    nodes.remove(j)
                    comp.add(j)
                    st.append(j)
        comps.append(sorted(comp))
    return comps


def classify(A, comp, d):
    """Return (type, ordered nodes).  Orders: A chain; B/C chain ending at the special
    node; D chain 1..n-2 then the two fork nodes; E -> ('E', comp)."""
    nb = {i: [j for j in comp if j != i and A[i][j] != 0] for i in comp}
    n = len(comp)
    if n == 1:
        return ("A", comp)
    branch = [i for i in comp if len(nb[i]) == 3]
    if not branch:
        ends = [i for i in comp if len(nb[i]) == 1]
        order = [ends[0]]
        while len(order) < n:
            order.append(next(j for j in nb[order[-1]] if j not in order))
        lengths = [d[i] for i in order]
        if len(set(lengths)) == 1:
            return ("A", order)
        if lengths[0] != lengths[1]:
            order.reverse()
            lengths.reverse()
        # now the odd node (if B/C) is the last one
        if n == 2 and len(set(lengths)) == 2:
            if max(lengths) / min(lengths) == 3:
                return ("G", order)
        if lengths[-1] < lengths[0]:
            return ("B", order)
        return ("C", order)
    b = branch[0]
    legs = []
    for s in nb[b]:
        leg = [s]
        while True:
            nxt = [j for j in nb[leg[-1]] if j != b and j not in leg]
            if not nxt:
                break
            leg.append(nxt[0])
        legs.append(leg)
    legs.sort(key=len)
    if [len(l) for l in legs][:2] == [1, 1]:
        return ("D", legs)                   # legs: two short, one long (D4: all length 1)
    return ("E", comp)


MENU = {m: list(range(m, -m - 1, -2)) for m in range(5)}   # Sym^m weights, m <= 4


def menu_multisets(dim):
    out = []

    def rec(rem, maxm, cur):
        if rem == 0:
            out.append(sorted((w for m in cur for w in MENU[m]), reverse=True))
            return
        for m in range(min(maxm, rem - 1), -1, -1):
            rec(rem - (m + 1), m, cur + [m])
    rec(dim, 4, [])
    return out


def block_assignments(typ, order):
    """Yield dicts node -> <lambda, alpha_node> for one block."""
    if typ == "E" or typ == "G":
        yield {i: Fr(0) for i in (order if typ == "G" else order)}
        return
    if typ == "A":
        for w in menu_multisets(len(order) + 1):
            yield {node: Fr(w[k] - w[k + 1]) for k, node in enumerate(order)}
        return
    if typ in "BC":
        n = len(order)
        dim = 2 * n + 1 if typ == "B" else 2 * n
        for w in menu_multisets(dim):
            v = w[:n]
            vals = {order[k]: Fr(v[k] - v[k + 1]) for k in range(n - 1)}
            vals[order[-1]] = Fr(v[-1]) if typ == "B" else Fr(2 * v[-1])
            yield vals
        return
    if typ == "D":
        legs = order
        choices = [legs] if len(legs[2]) > 1 else [[legs[0], legs[1], legs[2]], [legs[0], legs[2], legs[1]],
                                                  [legs[1], legs[2], legs[0]]]
        for s1, s2, long in choices:
            n = len(long) + 3
            # chain: long leg from the far end, then the branch node, then forks s1, s2
            for w in menu_multisets(2 * n):
                v = w[:n]
                chain = list(reversed(long))      # nodes 1..n-3
                vals = {chain[k]: Fr(v[k] - v[k + 1]) for k in range(len(chain))}
                yield ("branch", vals, s1[0], s2[0], v)
        return


def levi_budget(A, k, roots):
    n = len(A)
    others = [i for i in range(n) if i != k]
    d = symmetrizer(A)
    comps = [classify(A, c, d) for c in components(A, others)]
    grades = {}
    for r in roots:
        if r[k] > 0:
            grades.setdefault(r[k], []).append(r)
    per_block = []
    for typ, order in comps:
        opts = []
        if typ == "D":
            legs = order
            nodes = None
            for item in block_assignments(typ, order):
                _, vals, f1, f2, v = item
                nloc = len(v)
                # branch node = neighbour of all legs: find it from A
                allnodes = set(vals) | {f1, f2}
                br = next(i for i in others if i not in allnodes and A[i][f1] != 0)
                vals = dict(vals)
                vals[br] = Fr(v[nloc - 3] - v[nloc - 2])
                vals[f1] = Fr(v[nloc - 2] - v[nloc - 1])
                vals[f2] = Fr(v[nloc - 2] + v[nloc - 1])
                opts.append(vals)
        else:
            opts = list(block_assignments(typ, order))
        per_block.append((typ, order, opts))
    names = []
    for typ, order, _ in per_block:
        size = len(order) if typ != "D" else sum(len(l) for l in order) + 1
        names.append(f"{typ}{size}")
    best = {j: (0, None) for j in grades}
    # lambda = sum_i c_i alpha_i^v (i != k) with sum_i c_i A[i][j] = vals[j]; then
    # <lambda, alpha_k> = sum_i c_i A[i][k] = u . vals where (A restricted)^T-solve gives u.
    MT = [[Fr(A[i][j]) for j in others] for i in others]       # rows i, columns j
    u = solve_linear(MT, [Fr(A[i][k]) for i in others], Fr(1))
    for combo in product(*[opts for _, _, opts in per_block]):
        vals = {}
        for c in combo:
            vals.update(c)
        vk = sum(uj * vals[j] for uj, j in zip(u, others))
        full = dict(vals)
        full[k] = vk
        for j, rs in grades.items():
            t = max(sum(r[i] * full[i] for i in range(n)) for r in rs)
            if t > best[j][0]:
                best[j] = (t, combo)
    return names, {j: len(rs) for j, rs in grades.items()}, {j: best[j][0] for j in grades}


def highest_labels(A, k, roots, j):
    n = len(A)
    piece = [r for r in roots if r[k] == j]
    S = set(piece)
    for r in piece:
        if all(tuple(r[t] + (t == i) for t in range(n)) not in S for i in range(n) if i != k):
            return {i: sum(A[i][t] * r[t] for t in range(n)) for i in range(n) if i != k}


exceptional = [("G", 2, 6), ("F", 4, 24), ("E", 6, 36), ("E", 7, 63), ("E", 8, 120)]
overall = []
print("[6] Langlands-Shahidi budget (exceptional): group node Levi | grade: dim -> max SL2 weight")
for typ, n, npos in exceptional:
    A = cartan(typ, n)
    R = positive_roots(A)
    ok(len(R) == npos, f"{typ}{n} root count")
    for k in range(n):
        names, dims, top = levi_budget(A, k, R)
        overall.append((max(top.values()), f"{typ}{n}", k + 1, "x".join(sorted(names)), dims, top))
        print(f"    {typ}{n} node {k + 1}: {'x'.join(sorted(names)):10s} | " +
              ", ".join(f"{j}: {dims[j]} -> {top[j]}" for j in sorted(dims)))
best = max(overall, key=lambda t: t[0])
ok(best[0] == 9 and [t for t in overall if t[0] == 9] == [best], "unique maximum 9")
ok(best[1] == "E8" and best[2] == 5 and best[3] == "A3xA4" and best[5][1] == 9, "attained by E8, A4 x A3, r1")
# r1 for E8 node 5 is rho4 (x) Lambda^2 rho5; E7 node 5 gives rho3 (x) Lambda^2 rho5; E6 node 3: rho2 (x) Lambda^2 rho5
for typ, n, node, dims in [("E", 8, 5, {1: 40, 2: 30, 3: 20, 4: 10, 5: 4}), ("E", 7, 5, {1: 30, 2: 15, 3: 5}),
                           ("E", 6, 3, {1: 20, 2: 5})]:
    A = cartan(typ, n)
    R = positive_roots(A)
    _, dd, _ = levi_budget(A, node - 1, R)
    ok(dd == dims, f"{typ}{n} node {node} grade dims")
    lab = highest_labels(A, node - 1, R, 1)
    others = [i for i in range(n) if i != node - 1]
    comps = [classify(A, c_, symmetrizer(A)) for c_ in components(A, others)]
    pos = {}
    for ty, order in comps:
        pos[len(order)] = [k_ + 1 for k_, nd in enumerate(order) if lab[nd] != 0]
        ok(sum(lab[nd] for nd in order) == 1, "one fundamental weight per factor")
    ok(pos[4] in ([2], [3]), "Lambda^2 (or Lambda^3) on the A4 factor")
    small = [m for m in pos if m != 4][0]
    ok(pos[small] in ([1], [small]), "standard (or dual) on the other factor")
    print(f"    {typ}{n} node {node}: r1 = rho_{small + 1} (x) Lambda^2 rho_5, grade dims {dims}")
print(f"    maximum over all exceptional Levis and menus: {best[0]} ({best[1]} node {best[2]}, {best[3]}, r1)")

cls_max = {}
for typ, ns in [("A", range(1, 10)), ("B", range(2, 9)), ("C", range(2, 9)), ("D", range(4, 10))]:
    for n in ns:
        A = cartan(typ, n)
        R = positive_roots(A)
        for k in range(n):
            _, _, top = levi_budget(A, k, R)
            cls_max[typ] = max(cls_max.get(typ, 0), max(top.values()))
ok(all(v <= 8 for v in cls_max.values()) and max(cls_max.values()) == 8, "classical budget = 8")
print(f"    classical maxima (A<=9, B,C<=8, D<=9): {cls_max}; H needs 10, V(4,0) needs 12; OK")

# ---------------------------------------------------------------------------
# 6. Inert places: exact certificate for min E[H] on the cube-root locus.
#    c = {1, alpha^{+-1}, (zeta alpha^2)^{+-1}}, zeta^3 = 1; tempered: alpha = e^{i th};
#    non-tempered: principal with X > 3.  Constraints E[1,y,y^2,e] = (1,0,1,0).
# ---------------------------------------------------------------------------
LAM1, LAM2, LAM3 = Fr(-46671837, 10 ** 8), Fr(-48999745, 10 ** 8), Fr(-38382642, 10 ** 8)
BOUND = Fr(-13010, 10 ** 4)
LAM0 = BOUND - LAM2                       # E[g] = E[H] - (LAM0 + LAM2) >= 0


def Pab():
    """g = H - LAM0 - LAM1 y - LAM2 y^2 - LAM3 e as a dict {(i,j): coeff} in (a,b)."""
    def mul(P, Q):
        R = Counter()
        for (i, j), c in P.items():
            for (k, l), dd in Q.items():
                R[(i + k, j + l)] += c * dd
        return R

    def add(*Ps):
        R = Counter()
        for P in Ps:
            for kk, c in P.items():
                R[kk] += c
        return R

    def sc(P, c):
        return Counter({kk: v * c for kk, v in P.items()})
    yy = Counter({(0, 0): Fr(1), (1, 0): Fr(1), (0, 1): Fr(1)})
    ee = Counter({(0, 0): Fr(2), (1, 0): Fr(1), (0, 1): Fr(1), (1, 1): Fr(1)})
    HH = add(mul(yy, ee), sc(yy, -1), sc(ee, -1))
    g = add(HH, Counter({(0, 0): -LAM0}), sc(yy, -LAM1), sc(mul(yy, yy), -LAM2), sc(ee, -LAM3))
    return {kk: v for kk, v in g.items() if v != 0}


G = Pab()


def evalP(P, a, b):
    out = 0
    for (i, j), c in P.items():
        out = out + c * (a ** i) * (b ** j) if not isinstance(b, QF) else out + c * (a ** i) * qpow(b, j)
    return out


# (i) principal (zeta = 1), tempered X in [-1,3] and non-tempered X > 3: a = X-1, b = a^2-2
gx = []
for (i, j), c in G.items():
    gx = padd(gx, pscale(pmul(ppow(padd(X, [-1]), i), ppow(psub(ppow(padd(X, [-1]), 2), [2]), j)), c))
ok(sturm_roots(gx, Fr(-1)) == 0 and peval(gx, Fr(-1)) > 0 and gx[-1] > 0, "g > 0 on principal X >= -1")


# (ii) zeta != 1: by theta -> -theta only zeta = e^{2 pi i/3}; rational points on the circle
def partials(P):
    def d(P, v):
        R = {}
        for (i, j), c in P.items():
            if v == 0 and i:
                R[(i - 1, j)] = R.get((i - 1, j), 0) + i * c
            if v == 1 and j:
                R[(i, j - 1)] = R.get((i, j - 1), 0) + j * c
        return R

    def sup(P):
        return sum(abs(c) * 2 ** (i + j) for (i, j), c in P.items())
    Pa, Pb = d(P, 0), d(P, 1)
    return sup(d(Pa, 0)), sup(d(Pa, 1)), sup(d(Pb, 1)), sup(Pa), sup(Pb)


Saa, Sab, Sbb, Sa, Sb = partials(G)
M2 = 4 * Saa + 2 * 8 * Sab + 16 * Sbb + 2 * Sa + 8 * Sb   # |g''(theta)| <= M2


COS = {0: QF(1, 0, 3), 1: QF(Fr(-1, 2), 0, 3), 2: QF(Fr(-1, 2), 0, 3)}
SIN = {0: QF(0, 0, 3), 1: QF(0, Fr(1, 2), 3), 2: QF(0, Fr(-1, 2), 3)}


def b_k(c, s, k):
    """2 cos(2 theta + 2 pi k/3) from cos theta = c, sin theta = s (addition formula)."""
    return 2 * ((c * c - s * s) * COS[k] - 2 * c * s * SIN[k])


def g_lower(t, branch):
    c, s = (1 - t * t) / (1 + t * t), 2 * t / (1 + t * t)
    if branch:
        c, s = -c, -s
    a = 2 * c
    b = b_k(c, s, 1)
    val = evalP(G, a, b)
    return val.bounds(30)[0]


evals = 0


def certify(t0, t1, g0, g1, depth=0):
    global evals
    if min(g0, g1) > M2 * (t1 - t0) ** 2 / 2:    # theta-step <= 2 * t-step
        return True
    assert depth < 40, "certificate failed"
    tm = (t0 + t1) / 2
    gm = g_lower(tm, br)
    evals += 1
    return certify(t0, tm, g0, gm, depth + 1) and certify(tm, t1, gm, g1, depth + 1)


for br in (0, 1):
    grid = [Fr(i, 32) - 1 for i in range(65)]
    vals = [g_lower(t, br) for t in grid]
    evals += len(grid)
    ok(all(v > 0 for v in vals), "positive on coarse grid")
    ok(all(certify(grid[i], grid[i + 1], vals[i], vals[i + 1]) for i in range(64)), "branch certified")
# check the reflection: zeta^2 locus at theta equals zeta locus at -theta (exactly, rational point)
for t in (Fr(3, 7), Fr(-5, 2), Fr(1, 9)):
    c, s = (1 - t * t) / (1 + t * t), 2 * t / (1 + t * t)
    ok((b_k(c, -s, 1) - b_k(c, s, 2)).is_zero(), "zeta^2 locus = reflection of zeta locus")
    ok((b_k(c, s, 0) - (4 * c * c - 2)).is_zero(), "zeta = 1 is the principal locus b = a^2 - 2")
print(f"[7] inert certificate: H - ({float(LAM0):.8f} {float(LAM1):+.8f} y {float(LAM2):+.8f} y^2 "
      f"{float(LAM3):+.8f} e) >= 0 on the cube-root locus")
print(f"    (Sturm on X >= -1; {evals} exact Q(sqrt3) evaluations, |g''| <= {float(M2):.1f});")
print(f"    hence E_inert[H] >= LAM0 + LAM2 = {BOUND} = {float(BOUND)}")

# (iii) primal witness: four atoms with exact constraints in Q(sqrt 3)


def atom_t(t):
    c, s = (1 - t * t) / (1 + t * t), 2 * t / (1 + t * t)
    a = QF(2 * c, 0, 3)
    b = b_k(c, s, 1)
    yv = 1 + a + b
    ev = 2 + a + b + a * b
    return yv, ev, yv * ev - yv - ev


atoms = [(QF(1, 0, 3), QF(-2, 0, 3), QF(-1, 0, 3))]          # principal X = -1 (theta = pi)
for t in (Fr(-4919, 1000), Fr(-1503, 1000), Fr(-1499, 1000)):
    atoms.append(atom_t(t))
Mat = [[QF(1, 0, 3) for _ in atoms], [p[0] for p in atoms], [p[0] * p[0] for p in atoms], [p[1] for p in atoms]]
w = solve_linear(Mat, [QF(1, 0, 3), QF(0, 0, 3), QF(1, 0, 3), QF(0, 0, 3)], QF(1, 0, 3))
ok(all(x.sign() > 0 for x in w), "primal weights positive")
EH = sum((wi * p[2] for wi, p in zip(w, atoms)), QF(0, 0, 3))
lo, hi = EH.bounds(30)
ok(hi < Fr(-13009, 10 ** 4), "primal value below -1.3009")
print(f"    primal witness (4 atoms, exact): E_inert[H] = {float(EH):.9f}; so -1.3010 <= m* <= -1.3009")
EF_lo = Fr(1, 3) * 3 + Fr(2, 3) * BOUND
print(f"    E_F[H] >= 1/3*3 + 2/3*m* >= {float(EF_lo):.6f}  (was 1/9 = {1 / 9:.6f}); still < 1")
ok(EF_lo > Fr(1, 9) and EF_lo < 1, "improved but below the simple-pole threshold")

# ---------------------------------------------------------------------------
# 7. Moment models.  (a) the note's section-7 D-law gives E[1_D H] = 3;
#    (b) the escape family keeps (1) and sends E[1_D H] to infinity.
# ---------------------------------------------------------------------------
pts = [(QF(-1, 0, 10), QF(Fr(1, 6), 0, 10))]
for sgn in (1, -1):
    tt = QF(3, sgn, 10)
    pts.append((tt, 1 / (5 * (1 + tt) * (1 + tt * tt))))
for kk in range(5):
    mom = sum((wt * qpow(tt, kk) for tt, wt in pts), QF(0, 0, 10))
    ok((mom - M1[kk]).is_zero(), "section-7 D-law has moments (1)")
EH7 = sum((wt * sum((c * qpow(tt, i) for i, c in enumerate(Hx)), QF(0, 0, 10))
           for tt, wt in pts), QF(0, 0, 10))
ok((EH7 - 3).is_zero(), "E[1_D H] = 3 for the section-7 law")
print("[8] section-7 D-law: moments (1) and E[1_D H] = 3 exactly")
prev = None
for zz in (Fr(7), Fr(20), Fr(100), Fr(1000), Fr(10 ** 4)):
    aa = (zz - 3) / (3 * zz + 1)
    nodes = [-aa, Fr(3), zz]
    nu = []
    for i, tt in enumerate(nodes):
        u_, v_ = [nodes[j] for j in range(3) if j != i]
        nu.append((1 + u_ * v_) / ((tt - u_) * (tt - v_)))
    ok(all(m_ > 0 for m_ in nu), "nu positive")
    ok([sum(m_ * tt ** kk for m_, tt in zip(nu, nodes)) for kk in range(4)] == [1, 0, 1, 6], "nu moments")
    mu = [(tt, m_ / (5 * (1 + tt))) for tt, m_ in zip(nodes, nu)]
    m_neg = Fr(2, 5) - sum(m_ for _, m_ in mu)
    ok(m_neg >= 0, "completion at -1 positive")
    mu.append((Fr(-1), m_neg))
    ok([sum(m_ * tt ** kk for tt, m_ in mu) for kk in range(5)] == M1, "escape law has moments (1)")
    EHz = sum(m_ * peval(Hx, tt) for tt, m_ in mu)
    ok(prev is None or EHz > prev, "E[1_D H] increasing")
    prev = EHz
    print(f"    escape z = {int(zz):6d}: moments (1) exact, E[1_D H] = {float(EHz):.4f}")
ok(prev > 6000, "E[1_D H] unbounded along the family")
print(f"\nAll {checks} exact checks passed.")
