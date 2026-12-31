#!/usr/bin/env python3
"""Referee checks for RANK-NINE-SIGN-AT-THIRTEEN.md and INTERMEDIATE-ORBIT-SHEAR-OR-SIGN.md.

Standard library only; run with `python3 -I check_rank_nine_sign_referee.py`.

Conventions.  L = Q(alpha), alpha = zeta_7 + zeta_7^{-1}, minimal polynomial
f(X) = X^3 + X^2 - 2X - 1 and generator theta(alpha) = alpha^2 - 2.  M is the cyclic
cubic field of conductor 181 and K = LM, A = Gal(K/Q) = C_3^2, U = Gal(K/L).
A prime p has D_p = U iff p splits in L and is inert in M.

Local model used in test (7).  At a place of type U all relevant characters of
Q_q^x are (quadratic part) x (cubic part).  The quadratic part lives in the Klein
group {1, u, r, ur}: u is the unramified quadratic character and r is the one ramified
quadratic character that occurs.  It is encoded as a vector in F_2^2 with u=(1,0) and
r=(0,1).  The cubic part is a power of eta in Z/3.  Pi_q is unramified with Satake
multiset {x, 1, 1/x}, where x/1 is the ratio of the Frobenius roots of Delta at q.

Passing at character level implies isomorphism of the full local parameters.  Failing at
character level is exact whenever x_q is not a root of unity.  Since tau(q)^2/q^11 is
rational this happens iff tau(q) != 0; that is checked below for q < 1200, and the decisive
failure at 13 is re-checked with full parameters.
"""
import cmath
import math
from fractions import Fraction
from itertools import product

OK = []


def check(cond, msg):
    assert cond, msg
    OK.append(msg)


def f(x):
    return x ** 3 + x ** 2 - 2 * x - 1


def roots_mod(p):
    return [r for r in range(p) if f(r) % p == 0]


def legendre(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def is_prime(n):
    if n < 2:
        return False
    i = 2
    while i * i <= n:
        if n % i == 0:
            return False
        i += 1
    return True


# ---------------------------------------------------------------- 1. fields and decomposition groups
def cubic181_poly():
    """Gaussian period polynomial of the cubic subfield of Q(zeta_181)."""
    p = 181
    g = next(h for h in range(2, p) if all(pow(h, (p - 1) // q, p) != 1 for q in (2, 3, 5)))
    cubes = {pow(g, 3 * k, p) for k in range(60)}
    periods = []
    for k in range(3):
        coset = {(c * pow(g, k, p)) % p for c in cubes}
        periods.append(sum(cmath.exp(2j * math.pi * x / p) for x in coset))
    e1 = sum(periods)
    e2 = periods[0] * periods[1] + periods[0] * periods[2] + periods[1] * periods[2]
    e3 = periods[0] * periods[1] * periods[2]
    coeffs = [1, -e1, e2, -e3]
    out = [round(c.real) for c in coeffs]
    assert all(abs(c - o) < 1e-6 for c, o in zip(coeffs, out))
    return out


G181 = cubic181_poly()          # X^3 + X^2 - 60 X + c


def g181(x):
    return G181[0] * x ** 3 + G181[1] * x ** 2 + G181[2] * x + G181[3]


def splits_in_M(p):
    return sum(1 for r in range(p) if g181(r) % p == 0) == 3


def splits_in_L(p):
    return len(roots_mod(p)) == 3


def dtype(p):
    """Decomposition type of an unramified-or-181 prime: '1', 'U', or 'other'."""
    if p == 181:
        return 'U' if splits_in_L(p) else 'other'     # inertia at 181 is U
    if p == 7:
        return 'other'                                # inertia projects onto Gal(L/Q)
    sL = splits_in_L(p)
    sM = (pow(p, 60, 181) == 1)                       # cubic residue test (valid for all p != 181)
    if sL and sM:
        return '1'
    if sL and not sM:
        return 'U'
    return 'other'


check(G181 == [1, 1, -60, -67], "cubic of conductor 181: X^3+X^2-60X-67 (4*181 = 7^2 + 27*5^2)")
_b, _c, _d = G181[1], G181[2], G181[3]
DISC181 = _b * _b * _c * _c - 4 * _c ** 3 - 4 * _b ** 3 * _d - 27 * _d * _d + 18 * _b * _c * _d
check(DISC181 == 181 ** 2 * 5 ** 2, "its discriminant is 181^2 * 5^2, so root counting is valid away from 5 and 181")
for p in [q for q in range(3, 400) if is_prime(q) and q not in (5, 7, 181)]:
    assert splits_in_M(p) == (pow(p, 60, 181) == 1), p
    assert splits_in_L(p) == (p % 7 in (1, 6)), p
check(True, "splitting in M  <=>  p^60 = 1 mod 181; splitting in L  <=>  p = +-1 mod 7 (p < 400)")
check(181 % 7 == 6 and pow(7, 60, 181) == 1, "181 splits in L and 7 splits in M: all D_v cyclic")
check(pow(2, 3, 7) == 1 and 2 % 7 not in (1, 6), "2 is inert in L, so D_2 is not U")

# ---------------------------------------------------------------- 2. norms of a - alpha
check(f(3) == 29 and f(-3) == -13, "N(3-alpha) = f(3) = 29 and N(-3-alpha) = f(-3) = -13")
check(splits_in_L(29) and splits_in_L(13), "29 and 13 split in L")
check(pow(29, 60, 181) == 1 and dtype(29) == '1', "29^60 = 1 mod 181: 29 splits completely in K, no test there")
check(pow(13, 60, 181) == 132 and dtype(13) == 'U', "13^60 = 132 mod 181: D_13 = U, a genuine test place")
check(dtype(181) == 'U', "181 is also of type U (eta ramified there)")

# alpha is totally real; signs of a - alpha at the real places
alphas = [2 * math.cos(2 * math.pi * k / 7) for k in (1, 2, 3)]
check(all(3 - a > 0 for a in alphas) and all(-3 - a < 0 for a in alphas),
      "3-alpha totally positive; -3-alpha totally negative (ramified at infinity, but D_inf = 1)")


# ---------------------------------------------------------------- 3. Ramanujan tau
def tau_list(N):
    # prod (1-q^n)^3 = sum_k (-1)^k (2k+1) q^{k(k+1)/2}   (Jacobi)
    e3 = [0] * (N + 1)
    k = 0
    while k * (k + 1) // 2 <= N:
        e3[k * (k + 1) // 2] += (-1) ** k * (2 * k + 1)
        k += 1

    def mul(a, b):
        c = [0] * (N + 1)
        for i, ai in enumerate(a):
            if ai:
                for j in range(N + 1 - i):
                    c[i + j] += ai * b[j]
        return c
    e6 = mul(e3, e3)
    e12 = mul(e6, e6)
    e24 = mul(e12, e12)
    return [0] + e24[:N]          # tau(n) = coefficient of q^n in q * prod^24


TAU = tau_list(1200)
check(TAU[1] == 1 and TAU[2] == -24 and TAU[13] == -577738, "tau(2) = -24, tau(13) = -577738")


def adjoint_data(q):
    """Return (x, t) with x the Frobenius root ratio and t = tau(q)^2/q^11 - 1 (exact)."""
    t = Fraction(TAU[q] ** 2, q ** 11) - 1
    disc = TAU[q] ** 2 - 4 * q ** 11
    al = (TAU[q] + cmath.sqrt(disc)) / 2
    be = (TAU[q] - cmath.sqrt(disc)) / 2
    return al / be, t


for q in [p for p in range(2, 1200) if is_prime(p)]:
    x, t = adjoint_data(q)
    assert t != 0 and abs(x + 1 + 1 / x - float(t)) < 1e-6, q
check(True, "adjoint Satake trace tau(q)^2/q^11 - 1 is nonzero for all primes q < 1200")


# ---------------------------------------------------------------- 4. local labels at a type-U place
def chi_type(a, q, r):
    """Quadratic character of L(sqrt(a-alpha)) at the place alpha = r mod q (q odd, q != 2)."""
    s = legendre(a - r, q)
    return (0, 0) if s == 1 else ((1, 0) if s == -1 else (0, 1))


def theta_cycle(q):
    rs = roots_mod(q)
    r0 = min(rs)
    cyc = [r0]
    for _ in range(2):
        cyc.append((cyc[-1] ** 2 - 2) % q)
    assert sorted(cyc) == sorted(rs)
    return cyc


def add2(x, y):
    return ((x[0] + y[0]) % 2, (x[1] + y[1]) % 2)


def deltas(a, q, orient):
    cyc = theta_cycle(q)
    if orient < 0:
        cyc = [cyc[0], cyc[2], cyc[1]]
    ch = [chi_type(a, q, r) for r in cyc]
    return [add2(ch[(i + 1) % 3], ch[i]) for i in range(3)]


def passes(dl, d, b):
    """Test (7) at character level: is {(delta_i, (d-b)i)} = {(delta_i, di + j)} for some j?"""
    lhs = sorted((dl[i], ((d - b) * i) % 3) for i in range(3))
    return [j for j in range(3) if sorted((dl[i], (d * i + j) % 3) for i in range(3)) == lhs]


cyc13 = theta_cycle(13)
check(sorted(cyc13) == [7, 8, 10] and cyc13 == [7, 8, 10], "roots of f mod 13 are 7, 8, 10, cycled by theta: 7->8->10->7")
res13 = [(-3 - r) % 13 for r in cyc13]
check(res13 == [3, 2, 0] and legendre(3, 13) == 1 and legendre(2, 13) == -1,
      "-3-alpha = 3 (square), 2 (nonsquare), 0 mod 13: chi trivial, unramified, ramified")
for orient in (1, -1):
    dl = deltas(-3, 13, orient)
    check(sorted(dl) == sorted([(1, 0), (0, 1), (1, 1)]),
          f"orientation {orient:+d}: the three delta_i at 13 are u, r, ur (pairwise distinct)")

# ---------------------------------------------------------------- 5. scan of all type-U places
BOUND = 6000
typeU = [p for p in range(3, BOUND) if is_prime(p) and p not in (7,) and dtype(p) == 'U']
check(181 in typeU and 13 in typeU and 29 not in typeU, f"{len(typeU)} type-U primes below {BOUND}, including 13 and 181")
for a in (3, -3):
    for orient in (1, -1):
        for d in (1, 2):
            # In this model the place order (orient) and the cubic progression d are independent
            # inputs; reversing theta is the pair (orient -> -orient, d -> -d), so all cases occur.
            bgood, bother = d, (2 * d) % 3
            fails_good = [q for q in typeU if not passes(deltas(a, q, orient), d, bgood)]
            fails_other = [q for q in typeU if not passes(deltas(a, q, orient), d, bother)]
            check(fails_good == typeU, f"a={a:+d}, orient {orient:+d}, d={d}: sector {bgood} fails at every type-U prime")
            expect = [13] if a == -3 else []
            check(fails_other == expect,
                  f"a={a:+d}, orient {orient:+d}, d={d}: sector {bother} fails exactly at {expect} among type-U primes < {BOUND}")


# ---------------------------------------------------------------- 6. full local parameters (traces), not just labels
def param(q, chars):
    """Eigen-data of (+)_k Pi_q (x) chi_k at a Frobenius lift: list of (inertia sign, eigenvalue).

    chars: list of ((u_bit, r_bit), cubic_exponent, zeta).  On a fixed lift Phi take u(Phi) = -1
    and r(Phi) = +1, so ur(Phi) = -1.  Inertia acts through r: -1 iff r_bit.
    """
    x, _ = adjoint_data(q)
    out = []
    for (ub, rb), e, z in chars:
        val = (-1) ** ub * z ** e
        for s in (x, 1, 1 / x):
            out.append(((-1) ** rb, val * s))
    return out


def same_multiset(A, B, tol=1e-9):
    B = list(B)
    for a in A:
        for k, b in enumerate(B):
            if a[0] == b[0] and abs(a[1] - b[1]) < tol:
                del B[k]
                break
        else:
            return False
    return not B


z3 = cmath.exp(2j * math.pi / 3)
for orient in (1, -1):
    for d in (1, 2):
        dl = deltas(-3, 13, orient)
        bother = (2 * d) % 3
        lhs = param(13, [(dl[i], ((d - bother) * i) % 3, z3) for i in range(3)])
        for j in range(3):
            rhs = param(13, [(dl[i], (d * i + j) % 3, z3) for i in range(3)])
            assert not same_multiset(lhs, rhs)
check(True, "at 13 the full unramified-x-tame parameters of the second sector differ for every j (both orientations, both d)")

x13, t13 = adjoint_data(13)
for d in (1, 2):
    zeta = z3 ** d
    diff = 2 * (zeta - 1 / zeta) * float(t13)
    assert abs(diff) > 1e-6
check(True, f"trace difference 2(zeta-zeta^-1)(tau(13)^2/13^11-1) is nonzero; t_13 = {float(t13):.6f}")


# ---------------------------------------------------------------- 7. explicit good primes killing the first sector
def all_trivial(a, q):
    return all(legendre(a - r, q) == 1 for r in roots_mod(q))


for a in (3, -3):
    qs = [q for q in typeU if q not in (13, 29, 181) and all_trivial(a, q)][:3]
    check(len(qs) == 3, f"a={a:+d}: type-U primes with all three chi_w trivial: {qs}")
    for q in qs:
        _, t = adjoint_data(q)
        # LHS trace 3 t nu(Phi); RHS trace t nu(Phi) zeta^j (1+zeta^d+zeta^{2d}) = 0
        assert t != 0
check(True, "at those primes the first sector has trace 3t != 0 against 0: excluded at good places")

# ---------------------------------------------------------------- 8. 7 generates the knot (rank-nine Fourier note, reproduced)
r181 = roots_mod(181)
check(sorted(r181) == [37, 43, 100], "alpha mod 181 = 37, 43, 100")
vals = sorted(pow((2 - r) % 181, 60, 181) for r in r181)
check(vals == [1, 48, 132] and pow(48, 3, 181) == 1 and pow(48, 2, 181) == 132 and f(2) == 7,
      "N(2-alpha) = 7 and (2-alpha)^60 = 1, 48, 132 mod 181: symbols u,u,u+1 force 7 not a norm")


# ---------------------------------------------------------------- 9. classification: section 6 controls and the identities
def cmp_lists(x, y, b, z):
    orig = sorted([0, x % 6, (x + y) % 6])
    new = sorted([0, (x - b * z) % 6, (x + y - 2 * b * z) % 6])
    return any(sorted((o + j * z) % 6 for o in orig) == new for j in range(3))


def all_inputs_pass(family, b):
    return all(cmp_lists(x, y, b, z) for (x, y, z) in family)


Z = (0, 2, 4)
for a in (1, 2):
    shear = [(x, (x + a * z) % 6, z) for x in (0, 2, 4) for z in Z]
    check(all_inputs_pass(shear, 1) and all_inputs_pass(shear, 2), f"shear family a={a}: both nonzero sectors pass")
    sign = [((a * z + s) % 6, (a * z + t) % 6, z) for s in (0, 3) for t in (0, 3) for z in Z]
    good = [b for b in (1, 2) if all_inputs_pass(sign, b)]
    check(good == [(2 * a) % 3], f"sign family a={a}: exactly sector {(2 * a) % 3} passes")
indep = [(x, y, z) for x in (0, 2, 4) for y in (0, 2, 4) for z in Z]
check(not all_inputs_pass(indep, 1) and not all_inputs_pass(indep, 2), "independent even x, y: no nonzero sector passes")

# shear reindexing identity lambda_i - i b eta = lambda_{i+t} - lambda_t, with lambda_i = i u + C(i,2) c eta, 3u = 0
for b, c in product((1, 2), (1, 2)):
    t = (-b * pow(c, -1, 3)) % 3
    for i in range(3):
        lam = lambda k: (k % 3, (k * (k - 1) // 2 * c) % 3)
        lhs = (lam(i)[0], (lam(i)[1] - i * b) % 3)
        rhs = ((lam(i + t)[0] - lam(t)[0]) % 3, (lam(i + t)[1] - lam(t)[1]) % 3)
        assert lhs == rhs, (b, c, i)
check(True, "shear identity lambda_i - i b eta = lambda_{i+t} - lambda_t for t = -b/c (all b, c, i)")


# one-dimensional summands of End: {+-(u_i - b eta)} = {+-u_i} holds for sign (sector b) and shear (both)
def chars_sum(x, y):
    return ((x[0] + y[0]) % 3, (x[1] + y[1]) % 2, (x[2] + y[2]) % 2)


def neg(x):
    return ((-x[0]) % 3, x[1], x[2])


def end_lists(us, b):
    eta = (b, 0, 0)
    shifted = [chars_sum(ui, neg(eta)) for ui in us]
    return (sorted(shifted + [neg(s) for s in shifted]), sorted(list(us) + [neg(s) for s in us]))


# sign example as in the rank-nine note: u_i = d eta + eps_i, eps conjugates (1,0),(1,1),(0,1) summing to 0
for d in (1, 2):
    eps = [(1, 0), (1, 1), (0, 1)]
    us = [(d, e[0], e[1]) for e in eps]
    b = (2 * d) % 3
    A_, B_ = end_lists(us, b)
    check(A_ == B_, f"sign: End 1-dim summands agree for sector b=2d={b}")
    A2, B2 = end_lists(us, (b * 2) % 3)
    check(A2 != B2, f"sign: they disagree for the other nonzero sector {(b * 2) % 3}")

print("\n".join("ok  " + m for m in OK))
print(f"\nall {len(OK)} checks passed")
