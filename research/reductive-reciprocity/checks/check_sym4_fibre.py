#!/usr/bin/env python3
"""Replay for SYM4-FIBRE-THREE-ADJOINTS.md (standard library only; run with python3 -I).

Exact arithmetic in Q(sqrt5).  Notation: for a unitary GL2 cusp with Satake ratio u at a
good place, t = u^{1/2} + u^{-1/2} (real), X = t^2 - 1 = 1 + u + 1/u (adjoint trace),
q2(X) = X^2 - X - 1 (normalized Sym^4 trace), h = t^3 - 2t (normalized Sym^3 trace).
"""
import cmath
import math
from fractions import Fraction as Fr
from itertools import product

OK = []


def check(cond, msg):
    assert cond, msg
    OK.append(msg)


class Q5:
    __slots__ = ("a", "b")

    def __init__(self, a, b=0):
        self.a, self.b = Fr(a), Fr(b)

    def __add__(s, o): o = q5(o); return Q5(s.a + o.a, s.b + o.b)
    __radd__ = __add__
    def __neg__(s): return Q5(-s.a, -s.b)
    def __sub__(s, o): return s + (-q5(o))
    def __rsub__(s, o): return q5(o) - s
    def __mul__(s, o): o = q5(o); return Q5(s.a * o.a + 5 * s.b * o.b, s.a * o.b + s.b * o.a)
    __rmul__ = __mul__

    def inv(s):
        n = s.a * s.a - 5 * s.b * s.b
        return Q5(s.a / n, -s.b / n)

    def __eq__(s, o): o = q5(o); return s.a == o.a and s.b == o.b
    def __hash__(s): return hash((s.a, s.b))
    def __float__(s): return float(s.a) + float(s.b) * 5 ** 0.5
    def sign(s):
        return (float(s) > 0) - (float(s) < 0)     # adequate: values below are far from 0
    def __repr__(s): return f"{s.a}{'+' if s.b >= 0 else '-'}{abs(s.b)}*sqrt5"


def q5(x): return x if isinstance(x, Q5) else Q5(x)


PHI = Q5(Fr(1, 2), Fr(1, 2))
IPHI = PHI - 1                    # 1/phi
PHIB = 1 - PHI                    # phi' = -1/phi
R5 = Q5(0, 1)

# ---------------------------------------------------------------- 1. local dichotomies
def sym4_spectrum(e, m):
    return sorted(((j * e) % m) for j in range(-2, 3))


for m in range(1, 121):
    for e in range(m):
        for f in range(m):
            if sym4_spectrum(e, m) == sym4_spectrum(f, m) and (f - e) % m and (f + e) % m:
                assert m // math.gcd(e, m) == 5 and m // math.gcd(f, m) == 5, (m, e, f)
                assert (f - 2 * e) % m == 0 or (f + 2 * e) % m == 0
check(True, "equal Sym^4 spectra with v != u^{+-1} occur only for u, v of order 5 with v = u^{+-2} (orders <= 120)")
check(PHI * PHI - PHI - 1 == 0 and PHIB * PHIB - PHIB - 1 == 0 and PHI * PHIB == -1 and (PHI - PHIB) * (PHI - PHIB) == 5,
      "order-five adjoint traces phi, phi' are the roots of q2; phi*phi' = -1; (phi - phi')^2 = 5")

SWAP = {PHI: PHIB, PHIB: PHI, -PHI: IPHI, IPHI: -PHI}
for a, b in SWAP.items():
    Xa, Xb = a * a - 1, b * b - 1
    assert a * b == -1 and a * a * a - 2 * a == b * b * b - 2 * b and a * Xb == b * Xa
    assert Xa * Xa - Xa - 1 == 0
# t^4 - 3 t^2 + 1 = 0 has exactly the roots +-phi, +-1/phi
for a in SWAP:
    assert a * a * a * a - 3 * a * a + 1 == 0
check(True, "with equal Sym^3 and pi_i x Ad(pi_j) = pi_j x Ad(pi_i): t_i = t_j or {t_i,t_j} in {{phi,-1/phi},{-phi,1/phi}}")


# ---------------------------------------------------------------- 2. finite model: 2.A5 / A5
# A5 classes: 1, (12)(34), (123), (12345), (13524); sizes 1, 15, 20, 12, 12
SIZES = [1, 15, 20, 12, 12]
SQ = [0, 0, 2, 4, 3]               # class of g^2
CHI = {
    '1': [1, 1, 1, 1, 1],
    '3': [3, -1, 0, PHI, PHIB],
    "3'": [3, -1, 0, PHIB, PHI],
    '4': [4, 0, 1, -1, -1],
    '5': [5, 1, -1, 0, 0],
}


def inner(c1, c2):
    return sum((q5(c1[k]) * q5(c2[k]) * SIZES[k] for k in range(5)), Q5(0)) * Q5(Fr(1, 60))


for x, y in product(CHI, CHI):
    assert inner(CHI[x], CHI[y]) == (1 if x == y else 0)
check(True, "A5 character table orthonormal")


def sym2(c):
    return [(q5(c[k]) * q5(c[k]) + q5(c[SQ[k]])) * Q5(Fr(1, 2)) for k in range(5)]


fibre = [x for x in CHI if CHI[x][0] == 3 and all(s - 1 == q5(f) for s, f in zip(sym2(CHI[x]), CHI['5']))]
check(fibre == ['3', "3'"], "finite model: the 3-dim characters with Sym^2 - 1 = 5 are exactly 3 and 3' (fibre size two)")
# any class function equal to 3 or 3' on each class is 3 or 3', or has nonzero mean
for choice in product([0, 1], repeat=2):
    f = [3, -1, 0, [PHI, PHIB][choice[0]], [PHIB, PHI][choice[1]]]
    if choice in [(0, 0), (1, 1)]:
        continue
    assert not (inner(f, CHI['1']) == 0)
check(True, "finite model: a third 'mixed' adjoint class function has nonzero mean, so it is not an irreducible character")


# ---------------------------------------------------------------- 3. polynomial helpers
def padd(p, q):
    n = max(len(p), len(q))
    return [(p[i] if i < len(p) else Q5(0)) + (q[i] if i < len(q) else Q5(0)) for i in range(n)]


def pmul(p, q):
    r = [Q5(0)] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i + j] = r[i + j] + a * b
    return r


def pc(c): return [q5(c)]


PX = [Q5(0), Q5(1)]
PQ2 = padd(pmul(PX, PX), padd([Q5(0), Q5(-1)], pc(-1)))


def rref(A, b):
    A = [row[:] + [bb] for row, bb in zip(A, b)]
    m, n = len(A), len(A[0]) - 1
    piv, r = [], 0
    for c in range(n):
        p = next((i for i in range(r, m) if not (A[i][c] == 0)), None)
        if p is None:
            continue
        A[r], A[p] = A[p], A[r]
        inv = A[r][c].inv()
        A[r] = [x * inv for x in A[r]]
        for i in range(m):
            if i != r and not (A[i][c] == 0):
                fct = A[i][c]
                A[i] = [x - fct * y for x, y in zip(A[i], A[r])]
        piv.append(c)
        r += 1
    return A[:r], piv, [i for i in range(r, m) if not (A[i][n] == 0)]


def solve_system(rows, confs, nM=5):
    U = [('r', c) for c in confs] + [('M', d) for d in range(nM)]
    A = [[cr[u[1]] if u[0] == 'r' else (pr[u[1]] if u[1] < len(pr) else Q5(0)) for u in U] for cr, pr, _ in rows]
    R, piv, inc = rref(A, [r[2] for r in rows])
    return U, R, piv, inc


# ---------------------------------------------------------------- 4. X-only model (no Sym^3 input)
XCONF = [(k, x) for k in range(3) for x in (PHI, PHIB)]


def xvec(c):
    k, x = c
    other = PHIB if x == PHI else PHI
    return [other if i == k else x for i in range(3)]


xf = {'1': (lambda X: Q5(1), pc(1)), 'q2': (lambda X: X[0] * X[0] - X[0] - 1, PQ2)}
for i in range(3):
    xf[f'X{i}'] = ((lambda i: lambda X: X[i])(i), PX)
gram = []
nm = list(xf)
for a in range(len(nm)):
    for b in range(a, len(nm)):
        f, pf = xf[nm[a]]
        g, pg = xf[nm[b]]
        gram.append(({c: f(xvec(c)) * g(xvec(c)) for c in XCONF}, pmul(pf, pg), Q5(1 if a == b else 0)))
triple = [({c: xvec(c)[0] * xvec(c)[1] * xvec(c)[2] for c in XCONF}, [Q5(0)] * 3 + [Q5(1)], Q5(0))]

U, R, piv, inc = solve_system(gram, XCONF)
check(not inc and len(piv) == 10, "X-only: Gram(1, Ad pi_0, Ad pi_1, Ad pi_2, Sym^4) is consistent with one free parameter")
U, R, piv, inc = solve_system(gram + triple, XCONF)
sol = {U[c]: row[-1] for row, c in zip(R, piv)}
check(not inc and len(piv) == 11, "X-only: adding E[X0 X1 X2] = 0 determines everything")
MS = [sol[('M', d)] for d in range(5)]
check(MS == [Fr(2, 5), Fr(-1, 5), Fr(1, 5), 0, Fr(6, 5)],
      "forced moments of X on the all-equal locus: c*E[X^d] = 2/5, -1/5, 1/5, 0, 6/5")
check(all(sol[('r', c)] == (Q5(Fr(1, 10), Fr(-1, 50)) if c[1] == PHI else Q5(Fr(1, 10), Fr(1, 50))) for c in XCONF),
      "forced swap masses: (5 -+ sqrt5)/50 per odd index (total 3/5)")


def fam(lam):
    rows = gram + [({c: Q5(0) for c in XCONF}, [Q5(0)] * 3 + [Q5(1)], q5(lam))]
    U2, R2, piv2, inc2 = solve_system(rows, XCONF)
    assert not inc2
    return {U2[c]: row[-1] for row, c in zip(R2, piv2)}


s0, s1 = fam(0), fam(1)
lin = {u: (s0[u], s1[u] - s0[u]) for u in s0}
check(lin[('r', (0, PHI))][1] == Q5(0, Fr(-1, 10)) and lin[('M', 4)] == (Q5(Fr(6, 5)), Q5(Fr(3, 2))),
      "Gram-only family: r_big = (5-sqrt5)/50 - (sqrt5/10) lam, M4 = 6/5 + 3 lam/2, with lam = M3")
lam_max = (R5 - 1) * Q5(Fr(1, 5))                                     # r_big >= 0  <=>  lam <= (sqrt5-1)/5
assert lin[('r', (0, PHI))][0] + lin[('r', (0, PHI))][1] * lam_max == 0


def cert(sl):
    """lim E[(X+1)(X-3)X^2 ; all-equal locus] = M4 - 2 M3 - 3 M2."""
    return sl[('M', 4)] - 2 * sl[('M', 3)] - 3 * sl[('M', 2)]


c_lin = (cert(s0), cert(s1) - cert(s0))
check(c_lin == (Q5(Fr(3, 5)), Q5(-2)), "certificate value 3/5 - 2 lam on the family")
bound_gram = c_lin[0] + c_lin[1] * lam_max
check(bound_gram == Q5(1, Fr(-2, 5)) and float(bound_gram) > 0.105,
      "Gram only: lim inf E[X^4 1(X>3)] >= (5 - 2 sqrt5)/5 = 0.1056 > 0 (no tempered realization)")
check(cert(sol) == Fr(3, 5), "with the triple moment: lim inf E[X^4 1(X>3)] >= 3/5")
# pointwise: (X+1)(X-3)X^2 <= X^4 1(X>3) on [-1, oo)
for k in range(-100, 2001):
    x = Fr(k, 100)
    assert (x + 1) * (x - 3) * x * x <= (x ** 4 if x > 3 else 0)
check(True, "pointwise (X+1)(X-3)X^2 <= X^4 1(X>3) on [-1, 20] (and for X > 3 since -2X^3 - 3X^2 < 0)")

# explicit X-only fake law with lam = 0
C_ATOMS = [(Fr(-1), Fr(11, 32)), (Fr(-1, 2), Fr(16, 45)), (Fr(0), Fr(2, 7)), (Fr(1), Fr(1, 72)), (Fr(7), Fr(11, 10080))]
assert sum(w for _, w in C_ATOMS) == 1 and all(w > 0 for _, w in C_ATOMS)
CM = [Fr(2, 5) * sum(w * x ** d for x, w in C_ATOMS) for d in range(5)]
check(CM == [Fr(2, 5), Fr(-1, 5), Fr(1, 5), 0, Fr(6, 5)], "explicit all-equal law: atoms X = -1,-1/2,0,1,7 reproduce the forced moments")
for cr, pr, rhs in gram + triple:
    val = sum((cr[c] * sol[('r', c)] for c in XCONF), Q5(0)) + sum((pr[d] * CM[d] for d in range(len(pr))), Q5(0))
    assert val == rhs
check(True, "X-only fake law satisfies all Gram identities and the triple moment exactly")

# ---------------------------------------------------------------- 5. t-level model (after Step 1: common Sym^3, common omega)
VALS = [PHI, PHIB, -PHI, IPHI]
TCONF = [(k, a) for k in range(3) for a in VALS]


def tvec(c):
    k, a = c
    return [SWAP[a] if i == k else a for i in range(3)]


def Xt(t): return t * t - 1


d0 = {'1': (lambda T: Q5(1), pc(1)), 'q2': (lambda T: Xt(T[0]) * Xt(T[0]) - Xt(T[0]) - 1, PQ2)}
for i in range(3):
    d0[f'X{i}'] = ((lambda i: lambda T: Xt(T[i]))(i), PX)
for i, j in [(0, 1), (0, 2), (1, 2)]:
    d0[f'P{i}{j}'] = ((lambda i, j: lambda T: T[i] * T[j])(i, j), padd(PX, pc(1)))
d1 = {}
for i in range(3):
    d1[f'pi{i}'] = ((lambda i: lambda T: T[i])(i), pc(1))                 # t * 1
for i, j in [(0, 1), (0, 2), (1, 2)]:
    d1[f'Pi{i}{j}'] = ((lambda i, j: lambda T: T[i] * Xt(T[j]))(i, j), PX)  # t * X
d1['S'] = (lambda T: T[0] * T[0] * T[0] - 2 * T[0], padd(PX, pc(-1)))      # t * (X - 1)
trows = []
for fs, odd in [(d0, False), (d1, True)]:
    nm = list(fs)
    for a in range(len(nm)):
        for b in range(a, len(nm)):
            f, pf = fs[nm[a]]
            g, pg = fs[nm[b]]
            pr = pmul(pf, pg)
            if odd:
                pr = pmul(pr, padd(PX, pc(1)))
            trows.append(({c: f(tvec(c)) * g(tvec(c)) for c in TCONF}, pr, Q5(1 if a == b else 0)))
check(len(trows) == 64, "t-level: 36 + 28 Rankin-Selberg identities (degree-0 and degree-1 blocks)")
U, R, piv, inc = solve_system(trows, TCONF)
tsol = {U[c]: row[-1] for row, c in zip(R, piv)}
check(not inc and [tsol[('M', d)] for d in range(5)] == MS,
      "t-level system is consistent and forces the same all-equal moments 2/5,-1/5,1/5,0,6/5")
R_BIG, R_SMALL = Q5(Fr(1, 20), Fr(-1, 100)), Q5(Fr(1, 20), Fr(1, 100))


def fr(c): return R_BIG if c[1] in (PHI, -PHI) else R_SMALL


for cr, pr, rhs in trows:
    val = sum((cr[c] * fr(c) for c in TCONF), Q5(0)) + sum((pr[d] * CM[d] for d in range(len(pr))), Q5(0))
    assert val == rhs
check(True, "explicit t-level fake law satisfies all 64 identities exactly")


def E_fake(fsw, fC):
    return sum((fsw(tvec(c)) * fr(c) for c in TCONF), Q5(0)) + Q5(Fr(2, 5) * sum(w * fC(x) for x, w in C_ATOMS))


def U5(t): return t * t * t * t * t - 4 * t * t * t + 3 * t


for i, j in [(0, 1), (0, 2), (1, 2)]:
    assert E_fake(lambda T: U5(T[0]) * T[i] * Xt(T[j]), lambda x: x * x * (x + 1) * (x - 2)) == 1
check(True, "fake law reproduces Ramakrishnan's case (b) poles: E[Sym^5 trace * Pi_ij trace] = 1 for all three pairs")
mixed = E_fake(lambda T: Xt(T[0]) * Xt(T[1]) * (Xt(T[1]) * Xt(T[1]) - Xt(T[1]) - 1), lambda x: x * x * (x * x - x - 1))
check(mixed == 1, "note section 8 target: the mixed mean E[X_i X_j q2(X_j)] equals 1 for the fake law")
# on the whole Gram-only family the same mean is M4 - M3 - M2 (q2 vanishes on swaps): constant 1
for sl in (s0, s1, fam(Fr(1, 7))):
    assert sl[('M', 4)] - sl[('M', 3)] - sl[('M', 2)] == 1
check(True, "on every coincidence the section 8 mixed mean is exactly 1, so 'strictly below one' cannot follow from these moments")

# ---------------------------------------------------------------- 6. pair sanity check: A5 is a tempered pair model
pairC = [(Fr(3), Fr(1, 60)), (Fr(-1), Fr(15, 60)), (Fr(0), Fr(20, 60))]
swap_mass = Fr(24, 60)
EX = sum(w * x for x, w in pairC) + swap_mass * Fr(1, 2) * float(PHI + PHIB)
check(abs(EX) < 1e-12 and all(-1 <= x <= 3 for x, _ in pairC),
      "pair (icosahedral) model: Haar measure on A5 is tempered and has mean adjoint trace 0")

print("\n".join("ok  " + m for m in OK))
print(f"\nall {len(OK)} checks passed")
