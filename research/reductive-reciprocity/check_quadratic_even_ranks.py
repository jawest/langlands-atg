#!/usr/bin/env python3
"""Exact small checks for the 10+2, 14+2 and auxiliary quadratic planes. Python >= 3.8, standard library.
Run python3 check_quadratic_even_ranks.py. Do not run with assertions disabled.
The replay verifies arithmetic data, not automorphy or a local correspondence.
"""
from fractions import Fraction
from itertools import product
from math import comb, isqrt, prod

if not __debug__:
    raise RuntimeError("Run without -O, with assertions enabled.")


def trial_prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def verify_prime(q, factors, witness):
    # The witness has order q-1 in (Z/qZ)^* by the given full factorization.
    assert prod(factors) == q - 1
    assert all(trial_prime(p) for p in set(factors))
    assert pow(witness, q - 1, q) == 1
    assert all(pow(witness, (q - 1) // p, q) != 1 for p in set(factors))


def period_polynomial(m, p, g):
    """Product of X+theta_j using integer group-ring coefficients in Z[C_p]."""
    assert trial_prime(p) and (p - 1) % (2 * m) == 0
    assert len({pow(g, k, p) for k in range(p - 1)}) == p - 1
    cosets = [[pow(g, j, p) for j in range(i, p - 1, m)] for i in range(m)]
    assert p - 1 in cosets[0]
    rows = [[1] + [0] * (p - 1)]
    for H in cosets:
        fresh = [[0] * p for _ in range(len(rows) + 1)]
        for k, row in enumerate(rows):
            for j, r in enumerate(row):
                fresh[k + 1][j] += r
                for h in H:
                    fresh[k][(j + h) % p] += r
        rows = fresh
    assert all(len(set(v[1:])) == 1 for v in rows)
    # sum of the p-1 nontrivial powers of a primitive p-th root is -1
    return [v[0] - v[1] for v in rows], cosets


def absolute_norm(t, d, c, P):
    # Relative norm in Z[x], x^2 = x+5, followed by the norm from E to Q.
    A, B = 0, 0
    for j, u in enumerate(P[::-1]):
        A, B = A * t + 5 * B * d + c**j * u, A * d + B * (t + d)
    return A, B, A * A + A * B - 5 * B * B


def check_ray():
    moduli = (3, 7, 5, 5)
    roots = (2, 4, 0, 1)
    assert all((x*x - x - 5) % p == 0 for x, p in zip(roots, moduli))
    g = tuple(p - 1 for p in moduli)
    u = tuple((x + 2) % p for x, p in zip(roots, moduli))
    assert u == (1, 6, 2, 3)
    units = {tuple(pow(a, i, p) * pow(b, j, p) % p
                   for a, b, p in zip(g, u, moduli))
             for i, j in product(range(2), range(12))}
    assert len(units) == 8

    def phase(z):
        x, y, r, s = z
        q3 = 0 if x == 1 else 2
        q7 = 0 if pow(y, 3, 7) == 1 else 2
        return (q3 + q7 + (1, 2, 4, 3).index(r) - (1, 2, 4, 3).index(s)) % 4

    assert all(phase(z) == 0 for z in units)
    group = list(product(*(range(1, p) for p in moduli)))
    assert len(group) == 192 and len(group) // len(units) == 24
    assert {phase(z) for z in group} == set(range(4))
    assert all(phase((1, 1, a, a)) == 0 for a in range(1, 5))
    assert all(pow(-1, (p - 1) // 2, p) == p - 1 for p in (3, 7))
    print("Ray unit group 192, global unit image 8, ray order 24, character order 4")


def check_case(m, p, g, t, d, c, threshold, expected_norm, factors, witness, signs):
    P, cosets = period_polynomial(m, p, g)
    assert trial_prime(m) and pow(21, (p - 1) // 2, p) == 1
    # P(X + threshold) has positive coefficients, so theta_j > -threshold.
    shifted = [sum(P[j] * comb(j, k) * threshold**(j-k)
                   for j in range(k, m + 1)) for k in range(m + 1)]
    assert all(z > 0 for z in shifted)
    assert d > 0 and c > 0 and t - 2 * d > c * threshold  # x > -2
    A, B, q = absolute_norm(t, d, c, P)
    assert (A, B, q) == expected_norm
    verify_prime(q, factors, witness)
    assert q % p == 1 and q > p
    assert c % 8 == 0
    # At each of 3,7 either the period term disappears modulo the prime,
    # or the decomposition group is the full prime-degree cyclic group.
    assert all(c % v == 0 or pow(v, (p - 1) // m, p) != 1 for v in (3, 7))

    x = -A * pow(B, -1, q) % q
    assert (x * x - x - 5) % q == 0 and x != (1 - x) % q
    root = pow(2, (q - 1) // p, q)
    assert root != 1 and pow(root, p, q) == 1
    theta = [sum(pow(root, h, q) for h in H) % q for H in cosets]
    assert len(set(theta)) == m
    rows = [[(t + d * u + c * y) % q for y in theta] for u in (x, 1 - x)]
    assert all(prod(row) % q == (A + B * u) % q
               for row, u in zip(rows, (x, 1 - x)))

    def legendre(a):
        return {0: "0", 1: "+", q - 1: "-"}[pow(a, (q - 1) // 2, q)]

    bits = ["".join(map(legendre, row)) for row in rows]
    assert bits == signs and bits[0].count("0") == 1 and "0" not in bits[1]
    j = bits[0].index("0")
    assert bits[0][j - 1] == bits[0][(j + 1) % m]
    # The sign changes between adjacent nonzero entries give the nontrivial
    # unramified quadratic slots of a/sigma(a). Both examples have none.
    for row in bits:
        assert all("0" in (a, b) or a == b for a, b in zip(row, row[1:] + row[:1]))
    edges = {frozenset(((a, i), (a, (i + 1) % m))) for a in (0, 1) for i in range(m)}
    assert len(edges) == 2 * m
    print(f"GSpin_{2*m+2}  p={p}  P ascending={P}")
    print(f"  relative norm={A}+{B}x  prime q={q}")
    print(f"  x={x}  root of order {p}={root}  signs={bits}")
    print(f"  orbit size={len(edges)}, 2 equal ramified and {2*m-2} trivial slots at q")


def extra_planes():
    # Two planes replacing the original degree-two block when m is even.
    r, s = 337, 173
    assert trial_prime(r) and trial_prime(s)
    assert r % 84 == 1 and pow(21, (r - 1) // 2, r) == 1
    assert 59**2 % s == 21 and 67**2 % s == r % s
    assert pow(2, 86, s) == s - 1 and pow(2, 4, s) != 1  # 172 = 4*43
    A, B = 1015827336, 55335641
    assert A*A - r*B*B == -1

    def residue_phases(a, b):
        # Legendre at the selected 3 and 7 places. Fourth power residue
        # symbol on the quotient of the two residues at 173.
        assert all((y*y - r) % p == 0 for y, p in ((1, 3), (-1, 7), (67, s)))
        w = (a + 67*b) * pow(a - 67*b, -1, s) % s
        values = ((a+b) % 3, pow(a-b, 3, 7), pow(w, 43, s))
        return tuple(1 if z == 1 else -1 if z == p-1 else 0
                     for z, p in zip(values, (3, 7, s)))

    assert (A + 67*B) * pow(A - 67*B, -1, s) % s == 31
    assert residue_phases(A, B) == (-1, 1, -1)
    assert residue_phases(0, 1) == (1, -1, -1)
    assert residue_phases(-1, 0) == (-1, -1, 1)
    D = r * 21
    assert D == 7077 and 673**2 - D*8**2 == 1
    assert 337**2 - D*4**2 == r
    assert all(isqrt(D*y*y+4)**2 != D*y*y+4 for y in range(1, 16))
    assert (2*673)**2 - D*16**2 == 4 and (-4) % 3 == 2
    assert all(z % p == 1 for z in (673, 337) for p in (3, 7))
    print("Auxiliary planes: norm -1 unit, quartic phases, least positive Pell unit, "
          "and both uniformizer tests at 337 passed.")


if __name__ == "__main__":
    check_ray()
    extra_planes()
    check_case(5, 41, 6, 123, 4, 24, Fraction(19, 4),
               (6476053651, 2408961332, 28524360224490781813),
               [2, 2, 3, 7, 37, 41, 1487797, 150455257], 2,
               ["0----", "+++++"])
    check_case(7, 43, 3, 202, 13, 56, Fraction(3),
               (4843542273049314, 2478211076626285, 4755571160428126418494664982961),
               [2, 2, 2, 2, 3, 3, 3, 5, 11, 43, 554531, 230128429, 36474696803], 17,
               ["++++++0", "+++++++"])
    print("All arithmetic checks passed.")
