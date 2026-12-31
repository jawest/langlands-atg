"""Exact local tests for CUBIC-RATIO-REFEREE.md.

Run: python3 -I check_cubic_ratio_referee.py   (standard library only)

1. Good-place multiset identities (generic ratio, every power) and the order-five
   swap case, where the two forms have different ratios.
2. Pole bookkeeping for L^S(D_i x A_j) and L^S(D_i x A_i).
3. The icosahedral pair: A5 character table over Q(sqrt5).
4. Real places: the representation ring of W_R; the virtual parameter at a discrete
   series place; and the pole the method forces for every genuine archimedean choice.
5. A numerical (labelled) check of gamma(s,sgn)/gamma(s,1) = i cot(pi s/2).
"""
from fractions import Fraction as Fr
from collections import Counter
import cmath
import math

N = 0


def ok(c, m):
    global N
    assert c, m
    N += 1


# ---------------------------------------------------------------- 1. good places
def span(m, k=1):
    """[m]_d raised to the k-th power: exponents of d."""
    return Counter(k * r for r in range(-m, m + 1))


def tensor(X, Y):
    out = Counter()
    for a, x in X.items():
        for b, y in Y.items():
            out[a + b] += x * y
    return out


def wedge2(X):
    lst = sorted(X.elements())
    return Counter(lst[i] + lst[j] for i in range(len(lst)) for j in range(i + 1, len(lst)))


def plus(*Xs):
    out = Counter()
    for X in Xs:
        out.update(X)
    return out


for k in range(1, 13):                       # every power
    A, B = span(1, k), span(2, k)
    D = Counter({3 * k: 1, -3 * k: 1})
    E = wedge2(B)
    ok(E == plus(A, B, D), "E = A+B+D")
    ok(tensor(A, B) == plus(A, B, B, D), "A x B = A+2B+D")
    ok(tensor(E, A) == plus(B, tensor(B, B)), "E x A = B + BxB (same ratio)")
print("generic-ratio identities at powers 1..12 OK")

# Swap case: d of order 5, the other ratio e = d^2.  Exponents mod 5.


def mod5c(X):
    out = Counter()
    for a, v in X.items():
        out[a % 5] += v
    return out


for k in range(1, 11):
    Ai, B = mod5c(span(1, k)), mod5c(span(2, k))
    Aj = mod5c(span(1, 2 * k))
    ok(B == mod5c(span(2, 2 * k)), "swap: same Sym^4 spectrum")
    ok(Ai != Aj or k % 5 == 0, "swap: different adjoint spectra (unless trivial power)")
    D = mod5c(Counter({3 * k: 1, -3 * k: 1}))
    lhs = mod5c(tensor(D, Aj))
    rhs = plus(B, mod5c(tensor(B, B)))
    rhs.subtract(mod5c(tensor(Ai, Aj)))
    rhs.subtract(mod5c(tensor(B, Aj)))
    rhs = +rhs
    ok(lhs == rhs, "swap: D_i x A_j = B + BxB - A_i x A_j - B x A_j")
print("order-five swap identities at powers 1..10 OK")

# ---------------------------------------------------------------- 2. pole orders
# Order of pole at s=1 of a Rankin-Selberg product of cusps: 1 iff equal self-dual cusps.
# L^S(D_i x A_j) = L(B) L(BxB) / (L(BxA_j) L(A_i x A_j))
for same in (False, True):
    order = 0 + 1 - 0 - (1 if same else 0)
    ok(order == (0 if same else 1), "pole bookkeeping")
print("pole: simple for the other adjoint, cancelled for the same one OK")


# ---------------------------------------------------------------- 3. icosahedral pair
class Q5:
    def __init__(s, a, b=0):
        s.a, s.b = Fr(a), Fr(b)

    def __add__(s, o):
        o = o if isinstance(o, Q5) else Q5(o)
        return Q5(s.a + o.a, s.b + o.b)
    __radd__ = __add__

    def __sub__(s, o):
        o = o if isinstance(o, Q5) else Q5(o)
        return Q5(s.a - o.a, s.b - o.b)

    def __mul__(s, o):
        o = o if isinstance(o, Q5) else Q5(o)
        return Q5(s.a * o.a + 5 * s.b * o.b, s.a * o.b + s.b * o.a)
    __rmul__ = __mul__

    def __eq__(s, o):
        o = o if isinstance(o, Q5) else Q5(o)
        return s.a == o.a and s.b == o.b

    def __repr__(s):
        return "%s+%s*r5" % (s.a, s.b)


phi = Q5(Fr(1, 2), Fr(1, 2))
psi = Q5(Fr(1, 2), Fr(-1, 2))          # 1 - phi
# classes of A5: (size, c(k) = d^k + d^-k as a function of k), d = ratio of rho
def c_id(k): return Q5(2)
def c_inv(k): return Q5(2 if k % 2 == 0 else -2)                      # d = -1
def c_3(k): return Q5(2 if k % 3 == 0 else -1)                        # d = omega


def c_5(j):  # d = zeta^j; c(k) = 2cos(2 pi j k/5)
    def f(k):
        r = (j * k) % 5
        return {0: Q5(2), 1: phi - 1, 4: phi - 1, 2: Q5(0) - phi, 3: Q5(0) - phi}[r]
    return f


classes = [(1, c_id), (15, c_inv), (20, c_3), (12, c_5(1)), (12, c_5(2))]
char = {"1": [1, 1, 1, 1, 1], "3": [3, -1, 0, phi, psi], "3'": [3, -1, 0, psi, phi],
        "4": [4, 0, 1, -1, -1], "5": [5, 1, -1, 0, 0]}
char = {k: [v if isinstance(v, Q5) else Q5(v) for v in vals] for k, vals in char.items()}


def ev(fn, cls):
    return [fn(c) for _, c in cls]


def inner(f, g):
    tot = Q5(0)
    for (sz, _), x, y in zip(classes, f, g):
        tot = tot + sz * x * y           # all values real
    return Q5(tot.a / 60, tot.b / 60)


Avals = ev(lambda c: 1 + c(1), classes)
Bvals = ev(lambda c: 1 + c(1) + c(2), classes)
Dvals = ev(lambda c: c(3), classes)
# the Galois conjugate rho' (swap sqrt5) has the same ratio on classes of order 1,2,3
# and the squared ratio on the two classes of order five.
prime_classes = classes[:3] + [(12, c_5(2)), (12, c_5(4))]
Apvals = ev(lambda c: 1 + c(1), prime_classes)
Bpvals = ev(lambda c: 1 + c(1) + c(2), prime_classes)
ok(Avals == char["3"] and Apvals == char["3'"], "Ad rho = 3, Ad rho' = 3'")
ok(Bvals == char["5"] == Bpvals, "same normalized fourth: 5")
Evals = [x + y + z for x, y, z in zip(char["3"], char["3'"], char["4"])]
# wedge^2 of 5 as class function: (chi(g)^2 - chi(g^2))/2, with chi(g^2) from c(2k)
def B_at_power(c, k): return 1 + c(k) + c(2 * k)


E_vals = []
for _, c in classes:
    b1 = B_at_power(c, 1)
    b2 = B_at_power(c, 2)
    E_vals.append(Q5((b1 * b1 - b2).a / 2, (b1 * b1 - b2).b / 2))
ok(E_vals == Evals, "wedge^2 5 = 3 + 3' + 4")
virt = [x + y - z for x, y, z in zip(char["3'"], char["4"], char["5"])]
ok(Dvals == virt, "D_i = 3' + 4 - 5 (virtual, not a representation)")
ok(inner([d * a for d, a in zip(Dvals, Apvals)], char["1"]) == 1, "<D_i x A_j, 1> = 1: pole")
ok(inner([d * a for d, a in zip(Dvals, Avals)], char["1"]) == 0, "<D_i x A_i, 1> = 0: no pole")
ok(all(inner(Dvals, char[r]) in (Q5(1), Q5(0), Q5(-1)) for r in char) and
   inner(Dvals, char["5"]) == -1, "D_i has a negative multiplicity: no 2-dim representation")
print("icosahedral pair (A5 table over Q(sqrt5)) OK")

# real place of an odd icosahedral rho: complex conjugation diag(1,-1), d = sgn
# A = {sgn,1,sgn}, B = {1,sgn,1,sgn,1}, D = sgn + sgn: genuine principal series.
dpow = lambda k: k % 2                      # d^k = sgn^k
ok(Counter(dpow(r) for r in (-1, 0, 1)) == Counter({1: 2, 0: 1}), "A at real place")
ok(Counter(dpow(r) for r in (3, -3)) == Counter({1: 2}), "D = sgn + sgn at the real place")
print("odd icosahedral real place: d = sgn, D = sgn (+) sgn genuine OK")


# ---------------------------------------------------------------- 4. W_R ring
# Basis: ('1',), ('sgn',), ('J', n) n>=1 with J_n = Ind_{C^x}^{W_R} (z/|z|)^{2n(k-1)};
# a weight-k discrete series has parameter Ind (z/|z|)^{k-1}, adjoint sgn + J_1.
def wr_mul(x, y):
    if x == ("1",):
        return Counter({y: 1})
    if y == ("1",):
        return Counter({x: 1})
    if x == ("sgn",) and y == ("sgn",):
        return Counter({("1",): 1})
    if x == ("sgn",):
        return Counter({y: 1})            # sgn (x) J_n = J_n
    if y == ("sgn",):
        return Counter({x: 1})
    a, b = x[1], y[1]
    out = Counter({("J", a + b): 1})
    if a == b:
        out.update({("1",): 1, ("sgn",): 1})
    else:
        out[("J", abs(a - b))] += 1
    return out


def wr_tensor(X, Y):
    out = Counter()
    for x, m in X.items():
        for y, n in Y.items():
            for z, c in wr_mul(x, y).items():
                out[z] += m * n * c
    return out


def dimension(X):
    return sum(m * (2 if z[0] == "J" else 1) for z, m in X.items())


A_ds = Counter({("sgn",): 1, ("J", 1): 1})
B_ds = Counter({("1",): 1, ("J", 1): 1, ("J", 2): 1})
lhs = wr_tensor(A_ds, B_ds)
virtual = Counter(lhs)
virtual.subtract(A_ds)
virtual.subtract(B_ds)
virtual.subtract(B_ds)
virtual = {z: m for z, m in virtual.items() if m != 0}
ok(virtual == {("J", 3): 1, ("sgn",): 1, ("1",): -1}, "D at real discrete series = J_3 + sgn - 1")
ok(dimension(Counter(virtual)) == 2, "virtual dimension 2")
# determinants: det J_n = sgn (n>=1), det sgn = sgn: det(J_3 + sgn - 1) = 1 = det(A x B)/det(A)det(B)^2,
# whereas every genuine 2-dim parameter J_m has determinant sgn.
def det_sign(X):
    return sum(m * (1 if z[0] in ("J", "sgn") else 0) for z, m in X.items()) % 2
ok(det_sign(Counter(virtual)) == 0 and det_sign(Counter({("J", 3): 1})) == 1, "determinant: virtual 1, J_3 sgn")
print("real discrete series: virtual parameter J_3 (+) sgn (-) 1 OK")

# Pole forced for every genuine T_inf.  With nu_inf = sgn^delta (t=0):
# J_n = Ind (z/|z|)^(2n(k-1)) has L-factor Gamma_C(s+n(k-1)); so
# r(s) = L(T x nu) Gamma_R(s+delta) / (Gamma_C(s+3(k-1)) Gamma_R(s+1-delta)).
# Poles of Gamma_R(s+a): s = -a-2m.  Poles of Gamma_C(s+a): s = -a-m.  L(T x nu) has no zeros.
def is_pole_R(s, a):
    x = -(s + a)
    return x >= 0 and x.denominator == 1 and x.numerator % 2 == 0


def is_pole_C(s, a):
    x = -(s + a)
    return x >= 0 and x.denominator == 1


for k in range(2, 60):
    for delta in (0, 1):
        s0 = Fr(-delta)
        num_pole = is_pole_R(s0, delta)                  # Gamma_R(s+delta) in the numerator
        den_pole = is_pole_C(s0, Fr(3 * k - 3)) or is_pole_R(s0, 1 - delta)
        ok(num_pole and not den_pole, "r has a pole at s=-delta for weight %d" % k)
# weight 1 (limit of discrete series) is the principal series sgn x 1: D genuine.
ok(is_pole_C(Fr(0), Fr(0)), "weight one: the denominator pole cancels (k=1 excluded above)")
print("every genuine T_inf leaves a pole at s=-delta at a weight>=2 real place OK")

# ---------------------------------------------------------------- 5. numerical check
def gamma_R(s):
    return math.pi ** (-s / 2) * math.gamma(s / 2)


def gam(s, sign):
    """Tate gamma for x -> sgn(x)^sign with psi(x)=exp(2 pi i x): eps = i^sign."""
    eps = 1j ** sign
    return eps * gamma_R(1 - s + sign) / gamma_R(s + sign)


for s in (0.3, 0.71, 1.37, 2.9):
    r = gam(s, 1) / gam(s, 0)
    ok(abs(r - 1j / math.tan(math.pi * s / 2)) < 1e-10, "gamma(sgn)/gamma(1) = i cot(pi s/2)")
print("numerical: gamma(s,sgn)/gamma(s,1) = i cot(pi s/2) (not constant) OK")
print("ALL %d CHECKS PASSED" % N)
