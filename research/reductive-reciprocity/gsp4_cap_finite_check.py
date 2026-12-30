#!/usr/bin/env python3
"""Finite arithmetic checks for the GSp4 CAP note and Q_19 supplement.

Run with python3 -B gsp4_cap_finite_check.py (Python 3.8+, standard library).
No network, file I/O, Sage, or Lean. These checks concern finite arithmetic.
They do not prove global occurrence, local classification, or p-adic comparison.
"""

from fractions import Fraction
from itertools import product
from math import isqrt


def check(condition, description):
    if not condition:
        raise AssertionError(description)


def prime(p):
    return p > 1 and all(p % d for d in range(2, isqrt(p) + 1))


def symbol(x, p):
    check(prime(p) and p % 2 == 1, "odd prime expected")
    value = pow(x, (p - 1) // 2, p)
    return -1 if value == p - 1 else value


def transpose(a):
    return [list(col) for col in zip(*a)]


def matmul(a, b, modulus=None):
    check(len(a[0]) == len(b), "matrix dimensions")
    result = [[sum(x * y for x, y in zip(row, col)) for col in zip(*b)]
              for row in a]
    if modulus is not None:
        result = [[x % modulus for x in row] for row in result]
    return result


def scale(a, s):
    return [[s * x for x in row] for row in a]


def diag(*d):
    return [[x if i == j else 0 for j in range(len(d))]
            for i, x in enumerate(d)]


def verify_wd(p, eigenvalues, arrows):
    """Arrows use one-based E_ij, alternating form J2 + J2."""
    j = [[0, 1, 0, 0], [-1, 0, 0, 0],
         [0, 0, 0, 1], [0, 0, -1, 0]]
    n = diag(0, 0, 0, 0)
    for i, k in arrows:
        n[i - 1][k - 1] = 1
    f = diag(*eigenvalues)
    check(matmul(matmul(transpose(f), j), f) == scale(j, p),
          "Frobenius multiplier")
    check(matmul(transpose(n), j) == scale(matmul(j, n), -1),
          "infinitesimal symplectic condition")
    check(matmul(f, n) == scale(matmul(n, f), Fraction(1, p)),
          "geometric Frobenius WD relation")
    check(matmul(n, n) == diag(0, 0, 0, 0), "N^2")
    check(len({i for i, _ in arrows}) == len({k for _, k in arrows})
          == len(arrows), "independent rows and columns")
    return len(arrows)


def check_curve():
    p = 37
    a1, a2, a3, a4, a6 = 0, 0, 1, -1, 0
    b2 = a1**2 + 4*a2
    b4 = 2*a4 + a1*a3
    b6 = a3**2 + 4*a6
    b8 = a1**2*a6 + 4*a2*a6 - a1*a3*a4 + a2*a3**2 - a4**2
    c4 = b2**2 - 24*b4
    c6 = -b2**3 + 36*b2*b4 - 216*b6
    delta = -b2**2*b8 - 8*b4**3 - 27*b6**2 + 9*b2*b4*b6
    check((c4, c6, delta, c4**3) == (48, -216, p, 110592),
          "Weierstrass invariants")
    solutions = [(x, y) for x, y in product(range(p), repeat=2)
                 if (y*y + y - x**3 + x) % p == 0]
    singular = [(x, y) for x, y in solutions
                if (3*x*x - 1) % p == 0 and (2*y + 1) % p == 0]
    check(singular == [(5, 18)], "node")
    check((-c6) % p == 31 and symbol(-c6, p) == -1
          and symbol(3*singular[0][0], p) == -1, "nonsplit tangents")
    points = len(solutions) + 1
    check(points == 39 and p + 1 - points == -1, "point count")
    ranks = [verify_wd(p, (-1, -37, 1, 37), arrows) for arrows in
             [[(1, 2), (3, 4)], [(1, 2)]]]
    check(ranks == [2, 1], "SK ranks")
    print("37.a1  c4=48 c6=-216 Delta=37  node=(5,18)  #C(F37)=39  ranks=2,1")


def check_hps():
    check([symbol(p, 5) for p in (3, 11, 5, -1)] == [-1, 1, 0, 1],
          "quadratic character of conductor 5")
    for a, b in [(33, 3), (3, 33)]:
        for p, rank in [(3, 2), (11, 1)]:
            chi = symbol(p, 5)
            arrows = [(2*i + 1, 2*i + 2) for i, x in enumerate((a, b))
                      if x % p == 0]
            check(verify_wd(p, (1, p, chi, p*chi), arrows) == rank,
                  "HPS ranks")
    print("chi5  values at 3,11,5,-1 = -1,1,0,1  HPS ranks=2,1 for both choices")


def check_19():
    p = 19
    modulus = p*p
    check(prime(p) and symbol(5, p) == 1, "19 splits")
    roots = [n for n in range(modulus) if (n*n - 5) % modulus == 0]
    check(roots == [85, 276], "sqrt(5) modulo 361")
    units = [(1 + x)*pow(2, -1, modulus) % modulus for x in roots]
    check(units == [43, 319] and all((u*u - u - 1) % modulus == 0
                                     for u in units), "golden unit")
    powers = [pow(x, p - 1, modulus) for x in [33, 3] + units]
    check(powers == [20, 343, 77, 286], "18th powers")
    log_residues = [((y - 1)//p)*pow(p - 1, -1, p) % p for y in powers]
    check(log_residues == [18, 1, 15, 4], "logarithms divided by 19")
    alpha, beta, *gammas = log_residues
    for gamma in gammas:
        ratio = gamma**2 * pow(alpha*beta, -1, p) % p
        check(ratio == 3, "gamma^2/(alpha beta)")
        for t in (1, 20):
            s = 6
            check((1 - t*t*ratio) % p == s*s % p == 17
                  and (2*s) % p != 0, "simple Hensel root")
            lower = t*gamma*pow(alpha, -1, p) % p
            change = [[1, 0], [lower, s]]
            actual = matmul(matmul(change, diag(alpha, beta), p),
                            transpose(change), p)
            check(actual == [[alpha, t*gamma % p], [t*gamma % p, beta]],
                  "reduced symmetric matrix congruence")
            invt = [[1, -lower*pow(s, -1, p) % p], [0, pow(s, -1, p)]]
            check(matmul(transpose(change), invt, p) == diag(1, 1),
                  "reduced symplectic change of basis")
    print("Q19  sqrt5 mod 361 =", roots, " units =", units)
    print("Q19  18th powers =", powers, " log/19 mod 19 =", log_residues)
    print("Q19  ratio=3  Hensel root=6  matrix checks for both roots and t=1,20")


if __name__ == "__main__":
    check_curve()
    check_hps()
    check_19()
    print("PASS: finite arithmetic only.")
