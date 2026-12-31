#!/usr/bin/env python3
"""Standalone exact checker for PRIME-TAIL-REFEREE.md (standard library; python3 -I).

Referees SYMMETRIC-FOURTH-PRIME-TAIL.md and ALIGNED-ADJOINT-NATURAL-DENSITY.md at fc2377e.
All arithmetic is exact: Fractions, and quadratic fields Q(sqrt d) for d = 5, 10.

Notation: X = 1 + u + 1/u (adjoint trace), q2(X) = X^2 - X - 1 (normalized Sym^4 trace),
t = u^{1/2} + u^{-1/2}, X = t^2 - 1.  "D" = all three adjoint traces equal.
"""
from fractions import Fraction as Fr
from itertools import product, permutations

LOG = []


def check(cond, msg):
    if not cond:
        raise AssertionError(msg)
    LOG.append(msg)


class QF:
    """Elements a + b*sqrt(d) of Q(sqrt d)."""
    __slots__ = ("a", "b", "d")

    def __init__(self, a, b=0, d=5):
        self.a, self.b, self.d = Fr(a), Fr(b), d

    def _c(self, o):
        return o if isinstance(o, QF) else QF(o, 0, self.d)

    def __add__(s, o): o = s._c(o); return QF(s.a + o.a, s.b + o.b, s.d)
    __radd__ = __add__
    def __neg__(s): return QF(-s.a, -s.b, s.d)
    def __sub__(s, o): return s + (-s._c(o))
    def __rsub__(s, o): return s._c(o) - s
    def __mul__(s, o): o = s._c(o); return QF(s.a * o.a + s.d * s.b * o.b, s.a * o.b + s.b * o.a, s.d)
    __rmul__ = __mul__

    def __truediv__(s, o):
        o = s._c(o)
        n = o.a * o.a - s.d * o.b * o.b
        return s * QF(o.a / n, -o.b / n, s.d)

    def __rtruediv__(s, o): return s._c(o) / s
    def __pow__(s, k):
        r = QF(1, 0, s.d)
        for _ in range(k):
            r = r * s
        return r

    def __eq__(s, o): o = s._c(o); return s.a == o.a and s.b == o.b
    def __hash__(s): return hash((s.a, s.b, s.d))

    def sign(s):
        """Exact sign of a + b sqrt d."""
        a, b, d = s.a, s.b, s.d
        if b == 0:
            return (a > 0) - (a < 0)
        if a == 0:
            return (b > 0) - (b < 0)
        if (a > 0) == (b > 0):
            return 1 if a > 0 else -1
        # opposite signs: compare a^2 with d b^2
        diff = a * a - d * b * b
        if diff == 0:
            return 0
        return (1 if a > 0 else -1) if diff > 0 else (1 if b > 0 else -1)

    def __gt__(s, o): return (s - s._c(o)).sign() > 0
    def __lt__(s, o): return (s - s._c(o)).sign() < 0
    def __ge__(s, o): return (s - s._c(o)).sign() >= 0
    def __float__(s): return float(s.a) + float(s.b) * s.d ** 0.5
    def __repr__(s): return f"{s.a}+{s.b}*sqrt{s.d}"


PHI = QF(Fr(1, 2), Fr(1, 2), 5)
PHIB = 1 - PHI
TARGET = [Fr(2, 5), Fr(-1, 5), Fr(1, 5), Fr(0), Fr(6, 5)]          # lim E[1_D X^d], d = 0..4
NORM = [x / Fr(2, 5) for x in TARGET]                                  # conditional moments (1,-1/2,1/2,0,3)

# =====================================================================================
# 1. Pointwise facts used by the prime-tail note
# =====================================================================================
check(PHI * PHI == PHI + 1 and PHIB * PHIB == PHIB + 1 and PHI * PHIB == -1,
      "order-five traces r, 1-r are the roots of r^2 = r + 1 and multiply to -1")
for r in (PHI, PHIB):
    q2 = r * r - r - 1
    assert q2 == 0
    triple = [r, r, 1 - r]
    s2 = sum(((triple[i] - triple[j]) ** 2 for i, j in [(0, 1), (0, 2), (1, 2)]), QF(0))
    s3 = sum(((triple[i] - triple[j]) ** 2 * triple[3 - i - j] for i, j in [(0, 1), (0, 2), (1, 2)]), QF(0))
    assert s2 == 10 and s3 == 10 * r
    assert 3 > r and 3 > 1 - r
check(True, "off D: sum of squared differences = 10, weighted by the third trace = 10r; all traces < 3")

# Sym^4 spectra: equal spectra with v != u^{+-1} only for order 5 (orders up to 120)
def spec(e, m): return sorted((j * e) % m for j in range(-2, 3))
for m in range(1, 121):
    for e in range(m):
        for f in range(m):
            if spec(e, m) == spec(f, m) and (e - f) % m and (e + f) % m:
                assert m // __import__('math').gcd(e, m) == 5
check(True, "equal normalized Sym^4 spectra force X_i = X_j or {X_i,X_j} = {phi, 1-phi} (finite orders <= 120)")
# X = -1 means u = -1 (order two), and the Sym^4 spectrum of -1 forces v = -1
# 1 + u + 1/u = -1  <=>  (u + 1)^2 = 0;  among 60th roots, only u = -1 (e = 30) has the Sym^4 spectrum of -1
check(all((u * u + 2 * u + 1 == 0) == (u == -1) for u in [Fr(k, 7) for k in range(-30, 31)]) and
      [e for e in range(60) if spec(e, 60) == spec(30, 60)] == [30],
      "X = -1 is u = -1 (order two, not three); a common B then forces the other ratio to be -1")

# =====================================================================================
# 2. The all-equal moments (2,-1,1,0,6)/5, derived two independent ways
# =====================================================================================
MARG = [Fr(1), Fr(0), Fr(1), Fr(1), Fr(3)]            # E X^d, d = 0..4 (Gram of 1, X, q2)
# (a) the note's route: P(off D) = 6/10; E[r 1_off] = 0; cyclic symmetry (each index odd w.p. 1/3)
p_off = Fr(6, 10)
# solve p_phi * phi + p_phib * phib = 0, p_phi + p_phib = 3/5
p_phi = (QF(0) - PHIB * p_off) / (PHI - PHIB)
p_phib = p_off - p_phi
check(p_phi == QF(Fr(3, 10), Fr(-3, 50)) and p_phib == QF(Fr(3, 10), Fr(3, 50)),
      "off-D split by majority value: (3/10 -+ 3 sqrt5/50)")
offD = []
for d in range(5):
    # majority value r with prob p_r; index i is odd w.p. 1/3 (value 1-r), majority w.p. 2/3 (value r)
    val = p_phi * (Fr(2, 3) * PHI ** d + Fr(1, 3) * (1 - PHI) ** d) + p_phib * (Fr(2, 3) * PHIB ** d + Fr(1, 3) * (1 - PHIB) ** d)
    offD.append(val)
Dmom = [MARG[d] - offD[d] for d in range(5)]
check(all(Dmom[d] == TARGET[d] for d in range(5)), "route (a): lim E[1_D X^d] = (2,-1,1,0,6)/5")

# (b) Gram system without symmetry: unknowns = 6 off-D masses (odd index k, majority r) + D moments M0..M4
CONF = [(k, r) for k in range(3) for r in (PHI, PHIB)]


def xv(c):
    k, r = c
    return [1 - r if i == k else r for i in range(3)]


def rref(A, b):
    A = [row[:] + [bb] for row, bb in zip(A, b)]
    m, n = len(A), len(A[0]) - 1
    piv, rr = [], 0
    for c in range(n):
        p = next((i for i in range(rr, m) if not (A[i][c] == 0)), None)
        if p is None:
            continue
        A[rr], A[p] = A[p], A[rr]
        inv = 1 / A[rr][c]
        A[rr] = [x * inv for x in A[rr]]
        for i in range(m):
            if i != rr and not (A[i][c] == 0):
                fct = A[i][c]
                A[i] = [x - fct * y for x, y in zip(A[i], A[rr])]
        piv.append(c)
        rr += 1
    return A[:rr], piv, [i for i in range(rr, m) if not (A[i][n] == 0)]


def poly_coeffs_on_D(f):
    """coefficients of f(X,X,X) as polynomial in X up to degree 4 via sampling."""
    pts = [Fr(k) for k in range(5)]
    vals = [f([x, x, x]) for x in pts]
    # Vandermonde solve
    A = [[QF(x ** j) for j in range(5)] for x in pts]
    R, piv, inc = rref(A, [QF(v) for v in vals])
    return [R[i][-1] for i in range(5)]


funcs = {'1': lambda X: 1, 'q2': lambda X: X[0] * X[0] - X[0] - 1}
for i in range(3):
    funcs[f'X{i}'] = (lambda i: lambda X: X[i])(i)
names = list(funcs)
rows = []
for a in range(len(names)):
    for b in range(a, len(names)):
        f, g = funcs[names[a]], funcs[names[b]]
        h = lambda X, f=f, g=g: f(X) * g(X)
        rows.append((h, QF(1 if a == b else 0)))
rows.append((lambda X: X[0] * X[1] * X[2], QF(0)))            # rank-six pairing: E X0 X1 X2 = 0
A, bvec = [], []
for h, rhs in rows:
    rowc = [QF(h(xv(c))) if not isinstance(h(xv(c)), QF) else h(xv(c)) for c in CONF]
    rowc += poly_coeffs_on_D(lambda X, h=h: h(X) if not isinstance(h(X), QF) else h(X))
    A.append(rowc)
    bvec.append(rhs)
R, piv, inc = rref(A, bvec)
U = CONF + [('M', d) for d in range(5)]
sol = {U[c]: row[-1] for row, c in zip(R, piv)}
check(not inc and len(piv) == 11, "route (b): Gram(1,X0,X1,X2,q2) + triple moment determine all 11 unknowns (no symmetry assumed)")
check([sol[('M', d)] for d in range(5)] == [QF(x) for x in TARGET], "route (b) reproduces (2,-1,1,0,6)/5")
check(sum((sol[c] for c in CONF), QF(0)) == Fr(3, 5), "disagreement event D^c has limiting mass 3/5")

# =====================================================================================
# 3. The family p_b(X) = (X+1)(X-b)(X+1/b)^2 and the bound (6-b+1/b)/5
# =====================================================================================
def pmul(p, q):
    r = [0] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            r[i + j] = r[i + j] + x * y
    return r


def p_b(b, a=None):
    if a is None:
        a = 1 / b
    return pmul(pmul([1, 1], [-b, 1]), pmul([a, 1], [a, 1]))      # ascending coefficients


def ev(p, x):
    return sum((c * x ** k for k, c in enumerate(p)), 0 * x)


def mean_D(p):
    return sum((c * TARGET[k] for k, c in enumerate(p)), 0 * p[0])


B_RAT = [Fr(3), Fr(13, 4), Fr(7, 2), Fr(4), Fr(9, 2), Fr(5), Fr(11, 2), Fr(6), Fr(61, 10)]
for b in B_RAT:
    p = p_b(b)
    assert p[4] == 1
    assert mean_D(p) == (6 - b + 1 / b) / 5
    gap = [-c for c in p]
    gap[4] += 1                                      # X^4 - p_b
    assert gap[4] == 0 and all(c > 0 for c in gap[:4])
    # p_b <= 0 on [-1, b]: dense exact sample plus the factor-sign argument
    for k in range(0, 401):
        x = -1 + (b + 1) * Fr(k, 400)
        assert ev(p, x) <= 0
    # optimality of the shift a = 1/b inside (X+1)(X-b)(X+a)^2: numerator 6 - b + 2a - b a^2
    for a in [1 / b - Fr(1, 7), 1 / b, 1 / b + Fr(1, 9), Fr(0), Fr(1)]:
        assert 5 * mean_D(p_b(b, a)) == 6 - b + 2 * a - b * a * a
        assert mean_D(p_b(b, a)) <= mean_D(p)
check(True, "for b in {3,13/4,...,61/10}: p_b <= 0 on [-1,b], X^4 - p_b has positive coefficients, mean = (6-b+1/b)/5, a = 1/b optimal")
check(mean_D(p_b(Fr(3))) == Fr(2, 3), "b = 3 gives 2/3 (of a total fourth moment 3; this is not a density)")
OLD_CERT = pmul(pmul([1, 1], [-3, 1]), [0, 0, 1])                 # (X+1)(X-3)X^2 from the fibre note
check(mean_D(OLD_CERT) == Fr(3, 5) and Fr(3, 5) < Fr(2, 3), "old certificate (X+1)(X-3)X^2 gives 3/5 < 2/3")

# =====================================================================================
# 4. Sharpness for these moments alone: three atoms plus mass escaping to infinity
# =====================================================================================
def three_atoms(b):
    """conditional weights on {-1, -1/b, b} matching conditional moments 0..2 (closed forms)."""
    w1 = (b * b - b - 1) / (2 * (b - 1) * (b + 1))
    wa = b ** 3 / (2 * (b - 1) * (b * b + 1))
    wb = 1 / (2 * (b + 1) * (b * b + 1))
    return [(-1 + 0 * b, w1), (-1 / b, wa), (b, wb)]


for b in B_RAT:
    at = three_atoms(b)
    assert all(w > 0 for _, w in at)
    for d in range(4):
        assert sum(w * x ** d for x, w in at) == NORM[d]          # moments 0..3, including the cubic
    deficit = NORM[4] - sum(w * x ** 4 for x, w in at)
    assert deficit == (6 - b + 1 / b) / 2 and deficit > 0
check(True, "three atoms {-1,-1/b,b} match conditional moments 0..3 exactly; the missing fourth moment is (6-b+1/b)/2")


def extremal_law(b, Y):
    """Exact feasible law on {-1, s, b, Y} (conditional), all five moments; tail = w_Y Y^4."""
    Eg, EXg, EX2g = -b / 2, Fr(1, 2), 3 - b / 2                   # E[g], E[Xg], E[X^2 g], g = (X+1)(X-b)
    s = (Y * EXg - EX2g) / (Y * Eg - EXg)
    nodes = [Fr(-1), s, b, Y]
    A = [[QF(x ** d) for x in nodes] for d in range(4)]
    R, piv, inc = rref(A, [QF(NORM[d]) for d in range(4)])
    w = [R[i][-1].a for i in range(4)]
    assert all(R[i][-1].b == 0 for i in range(4))
    assert sum(wi * x ** 4 for wi, x in zip(w, nodes)) == NORM[4]
    return nodes, w


for b in [Fr(3), Fr(4), Fr(6)]:
    prev = None
    for Y in [Fr(10), Fr(100), Fr(1000), Fr(10 ** 5)]:
        nodes, w = extremal_law(b, Y)
        assert all(x >= -1 for x in nodes) and all(wi > 0 for wi in w)
        tail = Fr(2, 5) * w[3] * Y ** 4                           # absolute E[X^4 1(X>b)]: only Y exceeds b
        bound = (6 - b + 1 / b) / 5
        assert tail > bound
        if prev is not None:
            assert tail < prev
        prev = tail
    assert prev - bound < Fr(1, 10 ** 3)
    assert Fr(2, 5) * w[3] < Fr(1, 10 ** 15)                      # density of primes above b tends to 0
check(True, "exact feasible laws on {-1,s,b,Y} approach the bound from above as Y grows, with vanishing mass above b")

# threshold 3 + sqrt10: the three-atom law matches all five moments, so no tail is forced beyond it
b10 = QF(3, 1, 10)
at = three_atoms(b10)
check(all(w > 0 for _, w in at) and all(sum((w * x ** d for x, w in at), QF(0, 0, 10)) == NORM[d] for d in range(5)),
      "at b = 3+sqrt10 the law on {-1,-1/b,b} matches all five moments: the threshold 3+sqrt10 is sharp")
check(b10 * b10 - 6 * b10 - 1 == 0, "3+sqrt10 is the root of b^2 - 6b - 1, where (6-b+1/b)/5 vanishes")

# =====================================================================================
# 5. Regression: the old finite law of SYM4-FIBRE-THREE-ADJOINTS.md (619497526)
# =====================================================================================
C_ATOMS = [(Fr(-1), Fr(11, 32)), (Fr(-1, 2), Fr(16, 45)), (Fr(0), Fr(2, 7)), (Fr(1), Fr(1, 72)), (Fr(7), Fr(11, 10080))]
check(sum(w for _, w in C_ATOMS) == 1 and [Fr(2, 5) * sum(w * x ** d for x, w in C_ATOMS) for d in range(5)] == TARGET,
      "old finite law reproduces (2,-1,1,0,6)/5 on D")
R_BIG = QF(Fr(1, 20), Fr(-1, 100))       # (5 - sqrt5)/100: majority +-phi
R_SMALL = QF(Fr(1, 20), Fr(1, 100))      # (5 + sqrt5)/100: majority +-1/phi
IPHI = PHI - 1
SW = {PHI: -IPHI, -IPHI: PHI, -PHI: IPHI, IPHI: -PHI}


def U5(t):
    return t ** 5 - 4 * t ** 3 + 3 * t


# On D: U5(t)^2 = t^2 (t^2-1)^2 (t^2-3)^2 = (X+1) X^2 (X-2)^2 with X = t^2 - 1
for x in [Fr(k, 3) for k in range(-3, 25)]:
    T = x + 1
    assert T * (T * T - 4 * T + 3) ** 2 == (x + 1) * x * x * (x - 2) ** 2
diag = Fr(2, 5) * sum(w * (x + 1) * x * x * (x - 2) ** 2 for x, w in C_ATOMS)
swap = QF(0)
for k in range(3):
    for a in SW:
        mass = R_BIG if a in (PHI, -PHI) else R_SMALL
        t = [SW[a] if i == k else a for i in range(3)]
        swap = swap + mass * U5(t[0]) * U5(t[0])
check(diag == Fr(22, 5) and swap == Fr(3, 5) and swap + diag == 5,
      "old finite law: E[Sym^5 trace^2] = 22/5 + 3/5 = 5 (the printed 33/5 is wrong)")
bad = Fr(2, 5) * sum(w * (x + 1) * ((x + 1) ** 2 - 3 * (x + 1) + 1) ** 2 for x, w in C_ATOMS) + Fr(3, 5)
check(bad == Fr(33, 5), "33/5 arises from the wrong factor T^2 - 3T + 1 in place of (T-1)(T-3): bug located")
# cross pairings with the three Pi_ij remain 1 (as printed)
for i, j in [(0, 1), (0, 2), (1, 2)]:
    v = Fr(2, 5) * sum(w * (x + 1) * x * x * (x - 2) for x, w in C_ATOMS)
    for k in range(3):
        for a in SW:
            mass = R_BIG if a in (PHI, -PHI) else R_SMALL
            t = [SW[a] if m == k else a for m in range(3)]
            v = v + mass * U5(t[0]) * t[i] * (t[j] * t[j] - 1)
    assert v == 1
check(True, "old finite law: E[Sym^5 trace * Pi_ij trace] = 1 for all three pairs (unchanged)")
old_tail = Fr(2, 5) * sum(w * x ** 4 for x, w in C_ATOMS if x > 3)
check(old_tail == Fr(3773, 3600) and old_tail >= Fr(2, 3), "old law tail E[X^4 1(X>3)] = 3773/3600 >= 2/3, consistent")
for b in B_RAT:
    assert Fr(2, 5) * sum(w * x ** 4 for x, w in C_ATOMS if x > b) >= (6 - b + 1 / b) / 5
check(max(x for x, _ in C_ATOMS) > float(b10), "old law respects every b-bound; its top atom 7 exceeds 3+sqrt10 as it must")

# =====================================================================================
# 6. Side corrections in the prime-tail note
# =====================================================================================
def q_seq(x, n):
    q = [Fr(1), x]
    while len(q) <= n:
        q.append((x - 1) * q[-1] - q[-2])
    return q


K7_0 = sum(v * v for v in q_seq(Fr(0), 7))
K7_h = sum(v * v for v in q_seq(Fr(-1, 2), 7))
check(K7_0 == 5 and Fr(8, 25) < Fr(1, 3), "AM section 5: at x = 0, K_7 = 5 and 8/25 < 1/3 (AM's inequality fails)")
check(K7_h == Fr(68933, 16384) and Fr(8) / (K7_h * K7_h) > Fr(1, 3), "at x = -1/2, K_7 = 68933/16384 and 8/K_7^2 > 1/3")
# fibre note Theorem 1 arithmetic, in the free abelian group on (chi, w, w') modulo chi^2 w^3 w'^-3:
rel = (2, 3, -3)
mu = (1, 1, -1)                                     # chi * w / w'


def in_rel(v):
    return v[0] % 2 == 0 and tuple(c * (v[0] // 2) for c in rel) == v


check(in_rel(tuple(2 * m - t for m, t in zip(mu, (0, -1, 1)))) and in_rel(tuple(3 * m - t for m, t in zip(mu, (1, 0, 0)))),
      "with chi^2 = (w'/w)^3, mu = chi w/w' has mu^2 = w'/w and mu^3 = chi exactly (no extra adjustment)")
# prime-tail power removal: R^4 <= q^(7/8) gives R^(4k) q^(-k) <= (R^4/q) q^(-(k-1)/8) for k >= 2,
# and the crude bound q^(-k/8) alone would leave a divergent sum over w (exponent -1/4 > -1).
for k in range(2, 40):
    assert Fr(7, 8) * (k - 1) - (k - 1) == -Fr(k - 1, 8)
check(-Fr(2, 8) > -1 and 1 + Fr(1, 8) > 1,
      "power removal needs the diagonal Sym^4 series: the bound (R^4/q) q^(-1/8) sums against (1+X^4) q^(-9/8)")

# =====================================================================================
# 7. Natural-density note: algebraic inputs
# =====================================================================================
# mu-integration of a Laurent polynomial in u = e^{2it}: integral = CT[f * (2 - u - 1/u)/2]
def mu_int(f):
    return Fr(2 * f.get(0, 0) - f.get(1, 0) - f.get(-1, 0), 2)


def qa(a):
    return {j: 1 for j in range(-a, a + 1)}


def lmul(f, g):
    r = {}
    for i, x in f.items():
        for j, y in g.items():
            r[i + j] = r.get(i + j, 0) + x * y
    return r


check(all(mu_int(qa(a)) == (1 if a == 0 else 0) for a in range(25)) and
      all(mu_int(lmul(qa(a), qa(b))) == (1 if a == b else 0) for a in range(12) for b in range(12)),
      "q_a integrate to [a=0] and are orthonormal under mu (a, b < 12)")
# group theory: in C3 x C3 a cyclic subgroup meeting U nontrivially equals U; Frob in K/L is trivial above inert v
G = list(product(range(3), repeat=2))
U = [(0, 0), (1, 0), (2, 0)]
for g in G:
    cyc = {((k * g[0]) % 3, (k * g[1]) % 3) for k in range(3)}
    if any(x in cyc for x in U if x != (0, 0)):
        assert cyc == set(U)
    # residue degree of w over v is 1 if Frob_v in U else 3; Frob_w = Frob_v^f
    f = 1 if g in U else 3
    fw = ((f * g[0]) % 3, (f * g[1]) % 3)
    if fw != (0, 0):
        assert g in U and fw == g
check(True, "C3^2: Frob_w != 1 in K/L forces w of degree one over v with Frob_v = Frob_w in U")
# Cauchy-Schwarz removal of powers: (x^(1/2) log^2 x)^(1/2) (x)^(1/2) has x-exponent 3/4 < 1
check(Fr(1, 2) * Fr(1, 2) + Fr(1, 2) == Fr(3, 4) < 1,
      "power removal in the density note: (sqrt(x) log^2 x)^{1/2} x^{1/2} = O(x^{3/4} log x) = o(x)")

print("\n".join("ok  " + m for m in LOG))
print(f"\nall {len(LOG)} checks passed")
