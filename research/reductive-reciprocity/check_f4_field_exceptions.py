#!/usr/bin/env python3
"""Reproducible checks for F4-FIELD-EXCEPTIONS.md (stdlib only).

Run:  python3 -I check_f4_field_exceptions.py
Every check raises on failure; the last line prints the number of checks.
"""
from fractions import Fraction as Fr
from itertools import product, permutations, combinations_with_replacement
import math

N_CHECKS = 0
def check(cond, msg):
    global N_CHECKS
    if not cond:
        raise AssertionError(msg)
    N_CHECKS += 1

def dot(a, b):
    return sum(x * y for x, y in zip(a, b))

# ---------------------------------------------------------------------------
# [A] F4 in the coordinates of XXVI.A Sec. 123 and F4-ONE-PLACE-TEST.md Sec. 2
# ---------------------------------------------------------------------------
H = Fr(1, 2)
SIMPLE = [(0, 1, -1, 0), (0, 0, 1, -1), (0, 0, 0, 1), (H, -H, -H, -H)]
SHORT = [tuple(s if i == k else 0 for i in range(4)) for k in range(4) for s in (1, -1)]
SHORT += [tuple(H * (1 if (m >> i) & 1 else -1) for i in range(4)) for m in range(16)]
LONG = []
for i in range(4):
    for j in range(i + 1, 4):
        for s, t in product((1, -1), repeat=2):
            v = [0] * 4; v[i] = s; v[j] = t; LONG.append(tuple(v))
ROOTS = SHORT + LONG
check(len(SHORT) == 24 and len(LONG) == 24, "F4 root count")

def refl(x, b):
    c = 2 * dot(x, b) / dot(b, b)
    return tuple(xi - c * bi for xi, bi in zip(x, b))

def dominant(x):
    x = tuple(Fr(v) for v in x)
    while True:
        for b in SIMPLE:
            if dot(x, b) < 0:
                x = refl(x, b); break
        else:
            return x

def gaps(x):
    return tuple(dot(x, b) for b in SIMPLE)

def from_gaps(a, b, c, d):  # vector with simple-root values a,b,c,d
    return (a + 2 * b + 3 * c + 2 * d, a + b + c, b + c, c)

def regular(x):
    return all(dot(r, x) != 0 for r in ROOTS)

def arch_test(x):  # 24 short labels pairwise distinct
    return len({dot(s, x) for s in SHORT}) == 24

def off_walls(a, b, c, d):  # the eight wall conditions of the one-place note
    return a != c and a != c + d and d not in (a, a + b, a + b + c, b + c, b, c)

# Weyl orbit of length-sqrt(3) differences, as in the one-place note
orbit, stack = {}, [(1, 1, 1, -3)]
while stack:
    x = stack.pop()
    if x in orbit:
        continue
    orbit[x] = x
    for b in SIMPLE:
        stack.append(tuple(Fr(2) * v for v in refl(tuple(Fr(u, 2) for u in x), b)))
check(len(orbit) == 96, "96 length-sqrt3 differences form one Weyl orbit")

for u in product(range(1, 9), range(1, 7), range(1, 6), range(1, 7)):
    x = from_gaps(*u)
    check(gaps(x) == u, "gap coordinates")
    check(off_walls(*u) == arch_test(x), "eight walls = archimedean test %s" % (u,))

RHO = (8, 3, 2, 1)
check(gaps(RHO) == (1, 1, 1, 1), "rho-check has all simple values 1")
for n in range(1, 30):
    x = tuple(n * v for v in RHO)
    check(regular(x) and not arch_test(x), "principal exponent n*rho regular, on a wall")
heights = sorted(dot(s, RHO) for s in SHORT)
check(len(set(heights)) < 24, "distinct short roots share a height (principal torus)")

# ---------------------------------------------------------------------------
# [B] Product closures by branching (XXVI.A eq. four-product, Lemma 123.1)
#     P = (5,1)+(3,7),  d = (3,1)+(1,14)+(5,7)
# ---------------------------------------------------------------------------
def sl2(dim, n):  # weights of the dim-dimensional irreducible, primitive label n
    return [n * (dim - 1 - 2 * i) // 2 for i in range(dim)] if dim % 2 else None

def g2_seven(p, q):  # G2 short/long simple labels p,q
    w = [p, p + q, 2 * p + q]
    return [0] + w + [-v for v in w]

def g2_roots(p, q):
    s = [p, p + q, 2 * p + q]; l = [q, 3 * p + q, 3 * p + 2 * q]
    return s + l + [-v for v in s + l]

def prod_weights(n, seven, fourteen):
    """Weights of P=(5,1)+(3,7) and d=(3,1)+(1,14)+(5,7) on the product torus."""
    P = list(sl2(5, n)) + [a + b for a in sl2(3, n) for b in seven]
    D = list(sl2(3, n)) + list(fourteen) + [a + b for a in sl2(5, n) for b in seven]
    check(len(P) == 26 and len(D) == 52, "branching dimensions")
    return P, D

for n in range(1, 25):
    for m in range(1, 25):
        seven = sl2(7, m)                          # 7 of G2 on principal Y
        fourteen = sl2(3, m) + sl2(11, m)          # 14 of G2 on principal Y
        P, D = prod_weights(n, seven, fourteen)
        zeros = sum(1 for v in D if v == 0)
        # torus of X x Y has rank 2; F4-regular iff only the 4 forced zeros
        # (one in (3,1), two in (1,14), one in (5,7)) occur, i.e. no root vanishes
        f4reg = (zeros == 4)
        crit = n not in (m, 2 * m, 3 * m) and 2 * n not in (m, 2 * m, 3 * m)
        check(f4reg == crit, "X x Y regularity criterion n=%d m=%d" % (n, m))
        lift_reg = n not in (m, 2 * m, 3 * m)  # untwisted A(a)+B in D5
        if f4reg:
            check(lift_reg, "F4-regular X x Y => untwisted 3+7 lift D5-regular")
        sl = sorted(P); sl.remove(0); sl.remove(0)
        check(len(set(sl)) < 24, "X x Y fails archimedean test")

for n in range(1, 16):
    for p in range(1, 10):
        for q in range(1, 10):
            seven = g2_seven(p, q)
            P, D = prod_weights(n, seven, g2_roots(p, q) + [0, 0])  # 12 roots + Cartan
            zeros = sum(1 for v in D if v == 0)
            w = (p, p + q, 2 * p + q)
            crit = n not in w and 2 * n not in w
            check((zeros == 4) == crit, "X x G2 regularity criterion")
            if zeros == 4:
                check(n not in w, "F4-regular X x G2 => untwisted 3+7 lift D5-regular")
            sl = sorted(P); sl.remove(0); sl.remove(0)
            check(len(set(sl)) < 24, "X x G2 fails archimedean test")

# Residual weight bookkeeping of Props. 123.5 and 123.6: on the diagonal
# cocharacter of SL2, a j-fold Frobenius twist multiplies weights by 2^j.
vec = sorted([v for e in range(4) for v in (2 * RHO[e], -2 * RHO[e])] + [0, 0])
three_tw = [8 * w for w in (2, 0, -2)]          # A_3 twisted three times
seven = [6, 4, 2, 0, -2, -4, -6]                # A_7
check(sorted(three_tw + seven) == vec, "Prop 123.5: [V] = [A3^(3)] + [A7] on the principal torus")
h2 = (4, 0, 0, 0)                               # cover cocharacter 2h, h = 2e_1
vecX = sorted([h2[e] * s for e in range(4) for s in (1, -1)] + [0, 0])
check(sorted([2 * w for w in (2, 0, -2)] + [0] * 7) == vecX, "Prop 123.6: once-twisted three, seven trivial on X")

# ---------------------------------------------------------------------------
# [C] D5 regularity of lifts of t = U3 + V7
# ---------------------------------------------------------------------------
def d5_regular(coords):  # coords = absolute vector labels x1..x5 (one may be 0)
    xs = [abs(v) for v in coords]
    nz = [v for v in xs if v != 0]
    return len(nz) >= 4 and len(set(xs)) == 5

def case_i_lift(nprime, n):   # A3 label nprime, A7 labels n,2n,3n, zeros
    return d5_regular([nprime, n, 2 * n, 3 * n, 0])

def case_ii_lift(nprime, w):  # A label nprime, seven labels w1<w2<w3
    return d5_regular([nprime, w[0], w[1], w[2], 0])

for n in range(1, 40):
    check(not case_i_lift(n, n), "case (i): untwisted labels give a singular lift")
    for k in range(1, 5):
        check(case_i_lift(n + 4 * k, n) == (4 * k not in (n, 2 * n)), "weight shift criterion")
    if n % 2 == 1:
        check(case_i_lift(n + 4, n), "odd n: weight+4 congruence lift is regular")
check(d5_regular([5, 1, 2, 3, 0]) and d5_regular([1, 5, 10, 15, 0]), "Q(sqrt5) labels (1,5)")

# ---------------------------------------------------------------------------
# [D] Dyadic Frobenius on embeddings of abelian fields F = Q(zeta_N)^H, 2 !| N
#     Hom(F,C) = G/H, Frobenius at 2 acts by multiplication by 2,
#     complex conjugation by -1.  A companion twisted by g with residue action
#     phi^j reads labels at g^{-1}: the relevant map is multiplication by 2^{-j}.
# ---------------------------------------------------------------------------
def units(N):
    return [a for a in range(1, N) if math.gcd(a, N) == 1]

def cosets(N, Hs):
    seen, out = set(), []
    for g in units(N):
        c = frozenset(g * h % N for h in Hs)
        if c not in seen:
            seen.add(c); out.append(c)
    return out

def coset_of(N, Hs, g):
    return frozenset(g * h % N for h in Hs)

def field_data(N, Hs, j):
    C = cosets(N, Hs)
    idx = {c: i for i, c in enumerate(C)}
    rep = [min(c) for c in C]
    inv = pow(2, -j, N)
    perm = [idx[coset_of(N, Hs, r * inv)] for r in rep]
    conj = [idx[coset_of(N, Hs, -r % N)] for r in rep]
    # residue degree of 2 = order of 2 in G/H
    f, x = 1, 2 % N
    while coset_of(N, Hs, x) != coset_of(N, Hs, 1):
        x = x * 2 % N; f += 1
    real = all(conj[i] == i for i in range(len(C)))
    return C, perm, conj, f, real

def label_search(N, Hs, j, kind, bound=12, parity=None):
    C, perm, conj, f, real = field_data(N, Hs, j)
    # places = orbits of conj; labels constant on them
    places = sorted({min(i, conj[i]) for i in range(len(C))})
    pl = {i: min(i, conj[i]) for i in range(len(C))}
    found = None
    for labs in product(range(1, bound + 1), repeat=len(places)):
        if parity is not None and any(v % 2 != parity for v in labs):
            continue
        L = dict(zip(places, labs))
        n = [L[pl[i]] for i in range(len(C))]
        if kind == 'i':
            ok = all(case_i_lift(n[perm[i]], n[i]) for i in range(len(C)))
        else:
            ok = True
        if ok:
            found = labs; break
    return found, f, real, perm, conj

FIELDS = [
    ("Q(sqrt5)",       5, [1, 4]),          # 2 inert, real quadratic
    ("Q(sqrt17)",     17, [x * x % 17 for x in range(1, 17)]),  # 2 split
    ("Q(sqrt-3)",      3, [1]),             # CM, 2 inert
    ("Q(sqrt-7)",      7, [1, 2, 4]),       # CM, 2 split
    ("Q(zeta7)+",      7, [1, 6]),          # cubic, 2 inert
    ("Q(zeta11)+",    11, [1, 10]),         # quintic, 2 inert
    ("Q(zeta5)",       5, [1]),             # CM quartic, F+ = Q(sqrt5)
    ("Q(sqrt5,sqrt-3)", 15, [1, 4]),        # CM quartic, F+ = Q(sqrt5)
    ("Q(zeta9)+",      9, [1, 8]),          # cubic, 2 inert
    ("Q(zeta13)+",    13, [1, 12]),         # sextic, 2 inert? (order of 2 mod +-1)
]
EXPECT_I = {"Q(sqrt5)": True, "Q(sqrt17)": False, "Q(sqrt-3)": False, "Q(sqrt-7)": False,
            "Q(zeta7)+": False, "Q(zeta11)+": True, "Q(zeta5)": True,
            "Q(sqrt5,sqrt-3)": True, "Q(zeta9)+": False, "Q(zeta13)+": True}
FIELD_REPORT = []
for name, N, Hs in FIELDS:
    Hs = sorted(set(Hs))
    found, f, real, perm, conj = label_search(N, Hs, 3, 'i')
    C = cosets(N, Hs)
    fixed_mod_conj = any(perm[i] in (i, conj[i]) for i in range(len(C)))
    check((found is not None) == EXPECT_I[name], "case (i) field table: " + name)
    odd = label_search(N, Hs, 3, 'i', bound=15, parity=1)[0]   # paritious: k_tau = n_tau + 1 even
    check((odd is not None) == EXPECT_I[name], "paritious labels exist iff any labels do: " + name)
    if fixed_mod_conj:
        check(found is None, "fixed point mod conjugation forces singularity: " + name)
    FIELD_REPORT.append((name, len(C), f, "real" if real else "CM/complex", found, odd))

# explicit: Q(sqrt5), labels (1,5) regular, (1,2),(1,3),(2,2) singular
C, perm, conj, f, real = field_data(5, [1, 4], 3)
check(f == 2 and real and perm == [1, 0], "Q(sqrt5): 2 inert, Frob^-3 swaps embeddings")
for (a, b), ok in [((1, 5), True), ((1, 2), False), ((1, 3), False), ((2, 2), False), ((3, 4), True)]:
    n = [a, b]
    check(all(case_i_lift(n[perm[i]], n[i]) for i in range(2)) == ok, "Q(sqrt5) labels %s" % ((a, b),))
# Q(sqrt5,sqrt-3): Frobenius moves between the two real places of F+
C, perm, conj, f, real = field_data(15, [1, 4], 3)
check(len(C) == 4 and not real and f == 2, "Q(sqrt5,sqrt-3): CM quartic, f=2")
check(all(perm[i] not in (i, conj[i]) for i in range(4)), "Frobenius^-3 not conj, no fixed points")

# case (ii), j=1: Q(sqrt5) swap, labels can fail when non-parallel
C, perm, conj, f, real = field_data(5, [1, 4], 1)
nX, mY = [5, 1], [1, 7]
ws = [(m, 2 * m, 3 * m) for m in mY]
f4reg = all(nX[i] not in ws[i] and 2 * nX[i] not in ws[i] for i in range(2))
check(f4reg, "X x Y labels nX=(5,1), mY=(1,7) are F4-regular at both embeddings")
check(not all(case_ii_lift(nX[perm[i]], ws[i]) for i in range(2)), "but the twisted natural lift is singular")
check(all(case_ii_lift(nX[i], ws[i]) for i in range(2)), "untwisted (2 split) lift would be regular")

# ---------------------------------------------------------------------------
# [E] Level-one q-expansions and the finite one-place test
# ---------------------------------------------------------------------------
NMAX = 60
def sigma(n, k):
    return sum(d ** k for d in range(1, n + 1) if n % d == 0)
def mul(a, b):
    c = [0] * NMAX
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b[:NMAX - i]):
                c[i + j] += x * y
    return c
E4 = [1] + [240 * sigma(n, 3) for n in range(1, NMAX)]
E6 = [1] + [-504 * sigma(n, 5) for n in range(1, NMAX)]
DELTA = [(x - y) // 1728 for x, y in zip(mul(mul(E4, E4), E4), mul(E6, E6))]
check(DELTA[:6] == [0, 1, -24, 252, -1472, 4830], "Delta q-expansion")
FORMS = {12: DELTA, 16: mul(DELTA, E4), 18: mul(DELTA, E6), 20: mul(mul(DELTA, E4), E4),
         22: mul(mul(DELTA, E4), E6), 26: mul(mul(mul(DELTA, E4), E4), E6)}
for k, fk in FORMS.items():
    check(fk[1] == 1, "normalized")
    for m in range(2, 20):  # multiplicativity a_{mn}=a_m a_n for coprime small m,n
        for n2 in range(2, 20):
            if m * n2 < NMAX and math.gcd(m, n2) == 1:
                check(fk[m * n2] == fk[m] * fk[n2], "Hecke multiplicativity k=%d" % k)
    for p in (2, 3, 5, 7):  # Hecke relation at p^2
        if p * p < NMAX:
            check(fk[p * p] == fk[p] ** 2 - p ** (k - 1), "Hecke relation k=%d p=%d" % (k, p))
# E4 = 1 mod 16 gives the weight-shift congruence used in Sec. 5 of the note
check(all(v % 16 == 0 for v in E4[1:]), "E4 = 1 mod 16")
check(all(FORMS[16][n] % 16 == FORMS[12][n] % 16 for n in range(NMAX)), "Delta*E4 = Delta mod 16")
for p in (3, 5, 7, 11, 13, 17, 19, 23):
    check(all(FORMS[k][p] % 2 == 0 for k in FORMS), "Hatada: a_p even at level one, p odd")

def is_prime(n):
    if n < 2:
        return False
    i = 2
    while i * i <= n:
        if n % i == 0:
            return False
        i += 1
    return True

def sqrt_mod(a, l):
    a %= l
    if a == 0:
        return 0
    if pow(a, (l - 1) // 2, l) != 1:
        return None
    q, s = l - 1, 0
    while q % 2 == 0:
        q //= 2; s += 1
    z = 2
    while pow(z, (l - 1) // 2, l) != l - 1:
        z += 1
    m, c, t, r = s, pow(z, q, l), pow(a, q, l), pow(a, (q + 1) // 2, l)
    while t != 1:
        i, t2 = 0, t
        while t2 != 1:
            t2 = t2 * t2 % l; i += 1
        b = pow(c, 1 << (m - i - 1), l)
        m, c, t, r = i, b * b % l, t * b * b % l, r * b % l
    return r

COROOTS = [(1, 1, 0, 0), (1, -1, 0, 0), (0, 0, 1, 1), (0, 0, 1, -1)]
def short_values_mod(ks, p, l):
    AB = []
    for k in ks:
        ap = FORMS[k][p]; disc = ap * ap - 4 * p ** (k - 1)
        r = sqrt_mod(disc, l)
        if r is None:
            return None
        i2 = pow(2, -1, l)
        AB.append(((ap + r) * i2 % l, (ap - r) * i2 % l, k))
    vals = []
    for s in SHORT:
        v, e2 = 1, 0
        for (A, B, k), c in zip(AB, COROOTS):
            m = dot(s, c)
            if m == 1:
                v = v * A % l; e2 += k - 1
            elif m == -1:
                v = v * B % l; e2 += k - 1
        check(e2 % 2 == 0, "integral p-power normalization")
        vals.append(v * pow(p, -(e2 // 2), l) % l)
    return vals

BIG = [l for l in range(10 ** 9 + 7, 10 ** 9 + 4000, 2) if is_prime(l)]
WALL = (12, 16, 18, 20)
x = dominant((Fr(WALL[0] - 1 + WALL[1] - 1, 2), Fr(WALL[0] - WALL[1], 2),
              Fr(WALL[2] - 1 + WALL[3] - 1, 2), Fr(WALL[2] - WALL[3], 2)))
check(x == (18, 13, 2, 1) and gaps(x) == (11, 1, 1, 1), "wall four-form exponent")
check(regular(x) and not arch_test(x) and not off_walls(*gaps(x)), "on the wall d=b, still regular")
FINITE_REPORT = []
for p in (2, 3, 5, 7, 11, 13):
    for l in BIG:
        vals = short_values_mod(WALL, p, l)
        if vals is not None:
            ok = [f for f in range(1, 13) if len({pow(v, f, l) for v in vals}) == 24]
            check(ok == list(range(1, 13)), "finite test passes at p=%d for residue degrees 1..12" % p)
            FINITE_REPORT.append((p, l))
            break
    else:
        raise AssertionError("no splitting prime found")

# principal family: finite test fails structurally (equal heights)
for p in (2, 3, 5, 7):
    for l in BIG:
        ap = DELTA[p]; r = sqrt_mod(ap * ap - 4 * p ** 11, l)
        if r is None:
            continue
        A = (ap + r) * pow(2, -1, l) % l; B = (ap - r) * pow(2, -1, l) % l
        alpha = A * pow(B, -1, l) % l   # unitary ratio alpha/beta for PGL2
        # principal torus: short root beta acts by (alpha/beta)^{<beta,rho>}
        vals = [pow(alpha, int(dot(s, RHO)) % (l - 1), l) for s in SHORT]
        check(len(set(vals)) < 24, "principal Satake class has repeated short eigenvalues")
        break

# ---------------------------------------------------------------------------
# [F] Congruence descent: integral sums of m p-th roots of unity
# ---------------------------------------------------------------------------
for p in (2, 3, 5, 7):
    for m in range(1, 10):
        vals = set()
        for combo in combinations_with_replacement(range(p), m):
            c = [combo.count(i) for i in range(p)]
            if p == 2 or all(c[i] == c[p - 1] for i in range(1, p - 1)):
                s = c[0] - c[p - 1]          # exact integer value of the sum
                z = sum(complex(math.cos(2 * math.pi * i / p), math.sin(2 * math.pi * i / p)) for i in combo)
                check(abs(z - s) < 1e-9, "sum evaluation")
                vals.add(s)
        nonneg = sorted(v for v in vals if v >= 0)
        check(all((v - m) % p == 0 and v <= m for v in nonneg), "n_L = n_K mod p, n_L <= n_K")
        check((0 in nonneg) == (m % p == 0), "zero downstairs only if p | n_K (p=%d,m=%d)" % (p, m))
        check(nonneg == list(range(m % p, m + 1, p)), "every such value occurs")

# ---------------------------------------------------------------------------
# [G] Local-degree thresholds f_v > g^2 of Sec. 69 for the groups used
# ---------------------------------------------------------------------------
DIMS = {"D5": 45, "E6": 78, "D10": 190, "D15": 435}
check(max(DIMS.values()) ** 2 == 189225 and max(DIMS["D5"], DIMS["E6"]) ** 2 == 6084, "thresholds")

print("field table for case (i) natural lift (name, degree, f(2), infinity, first labels, first odd labels):")
for row in FIELD_REPORT:
    print("  ", row)
print("finite test on wall tuple", WALL, "passes at (p, l):", FINITE_REPORT)
print("checks passed:", N_CHECKS)
