#!/usr/bin/env python3
"""Finite controls for the quadratic GSpin(8) six-plus-two family.

Python 3.9+ and the standard library only. No inputs, file writes, or network.
Run with python3 -I -B check_quadratic_gspin8.py. Checks also run under -O.
These finite calculations do not prove automorphic or local factor theorems.
"""

from itertools import combinations, product
from math import isqrt, prod


def check(condition, explanation):
    if not condition:
        raise AssertionError(explanation)


# Pairs represent x + y*m, with m^2 = m + 5.
def mul(left, right):
    x, y = left
    a, b = right
    return (x*a + 5*y*b, x*b + y*a + y*b)


def norm_data():
    x = (10, 1)
    x2 = mul(x, x)
    x3 = mul(x2, x)
    # Norm of x + 4*theta for theta^3 + theta^2 - 2*theta - 1 = 0.
    A, B = (a - 4*b - 32*c + d for a, b, c, d in zip(x3, x2, x, (64, 0)))
    check((A, B) == (479, 220), "relative norm")
    q, rest = mul((A, B), (A+B, -B))
    check((rest, q, isqrt(q)) == (0, 92821, 304), "absolute norm")
    check(all(q % d for d in range(2, isqrt(q)+1)), "primality")
    M = [m for m in range(q) if (m*m - m - 5) % q == 0]
    check(M == [33329, 59493], "quadratic roots")
    T = [(-(10 + M[0]) * pow(4, -1, q)) % q]
    for _ in range(2):
        T.append((T[-1]**2 - 2) % q)
    check(T == [61281, 8941, 22598], "cubic conjugation")
    check((T[-1]**2 - 2) % q == T[0], "cubic period")
    check(all((t**3+t*t-2*t-1) % q == 0 for t in T), "cubic roots")
    rows = [[(10 + m + 4*t) % q for t in T] for m in M]
    check(rows == [[0, 69103, 30910], [26164, 2446, 57074]], "residue rows")
    roots = {69103: 44508, 30910: 29118, 2446: 1181, 57074: 11349}
    for a, y in roots.items():
        check(y*y % q == a, f"residue square root for {a}")
    check(pow(26164, (q-1)//2, q) == q-1, "nonsquare at other E-place")
    # Squareclasses = (valuation parity, unit nonsquare bit).
    # The unknown unit bit at the first prime can have either value.
    for key in [(1, 0), (1, 1), (0, 1)]:
        entries = [key, (0, 0), (0, 0)]
        ratios = [(v ^ w, b ^ c) for (v, b), (w, c)
                  in zip(entries, entries[1:] + entries[:1])]
        check(sorted(ratios) == sorted([(0, 0), key, key]), "local triple")
    triangle = [(1, 1, 0), (0, 1, 1), (1, 0, 1)]
    zero = (0, 0, 0)
    orbit = {x + zero for x in triangle} | {zero + x for x in triangle}
    check(len(orbit) == 6, "six ramification signatures")
    check(all(sum(col) % 2 == 0 for col in zip(*triangle)), "cubic norm parity")
    for p in (2, 3):
        check(all((x**3+x*x-2*x-1) % p for x in range(p)), f"cubic inert at {p}")
    print(f"Norm = {A} + {B}m, absolute norm {q} prime (trial division through {isqrt(q)})")
    print("m roots", M, "theta cycle", T)
    print("a rows", rows)
    print("Nonzero square roots", roots, "nonsquare 26164")
    print("Six ramification signatures and both local triples verified")


def legendre(x, p):
    t = pow(x, (p-1)//2, p)
    check(t in (1, p-1), f"nonzero residue at {p}")
    return 1 if t == 1 else -1


def hilbert_odd(a, b, p):
    def factor(x):
        j = 0
        while x % p == 0:
            j += 1
            x //= p
        return j, x
    j, u = factor(a)
    k, v = factor(b)
    return (-1)**(j*k*((p-1)//2)) * legendre(u, p)**k * legendre(v, p)**j


def ray_data():
    P = (3, 7, 5, 5)
    M = (2, 4, 0, 1)
    check(all((x*x-x-5) % p == 0 for x, p in zip(M, P)), "ray prime roots")
    check(21 < 4*3**2 and all((x*x-x-5) % 2 for x in range(2)), "Minkowski check")
    check(all((x*x+4) % 3 for x in range(3)), "negative Pell obstruction")
    check(5**2 - 21 == 4, "positive Pell solution")
    g = tuple(p-1 for p in P)
    u = tuple((m + 2) % p for m, p in zip(M, P))
    check(g == (2, 6, 4, 4) and u == (1, 6, 2, 3), "global unit residues")
    residues = set(product(*(range(1, p) for p in P)))

    def multiply(z, w):
        return tuple(a*b % p for a, b, p in zip(z, w, P))

    def power(z, n):
        return tuple(pow(a, n, p) for a, p in zip(z, P))

    units = {multiply(power(g, i), power(u, j))
             for i, j in product(range(2), range(12))}
    check(len(units) == 8 and len(residues) == 192, "unit subgroup size")
    cosets = {frozenset(multiply(x, y) for y in units) for x in residues}
    check(len(cosets) == 24, "ordinary ray class number")

    def ray(z):  # exponent of i
        a, b, c, d = z
        exp5 = (1, 2, 4, 3).index
        return (2 - legendre(a, 3) - legendre(b, 7) + exp5(c) - exp5(d)) % 4

    check(all(ray(z) == 0 for z in units), "ray character kills units")
    check(all(len({ray(z) for z in coset}) == 1 for coset in cosets), "quotient")
    check(all((ray(x) + ray(y) - ray(multiply(x, y))) % 4 == 0
              for x in residues for y in residues), "ray homomorphism")
    check({ray(z) for z in residues} == set(range(4)), "order four")
    check(all(any(ray(z) and all(t == 1 for j, t in enumerate(z) if j != i)
                  for z in residues) for i in range(4)), "exact finite conductor")
    for a, b, c in product(range(1, 3), range(1, 7), range(1, 5)):
        expected = legendre(a, 3) * legendre(b, 7)
        check(ray((a, b, c, c)) == (1-expected), "restriction to rational units")
    for p in (3, 7):
        check(hilbert_odd(-1, 21, p) == hilbert_odd(21, 21, p) == -1,
              f"local delta values at {p}")
    print("Global unit residues", g, u)
    print(f"Residue group {len(residues)}, unit image {len(units)}, ray group {len(cosets)}")
    print("Quartic ray character, restriction, conductor and signs at 3 and 7 verified")


def orientation_data():
    # Exponents of i in J on 3 + 3 + 1 + 1. The last two lines pair.
    J = (0, 0, 0, 2, 2, 2, 1, 3)
    exchange = (3, 4, 5, 0, 1, 2, 7, 6)
    check(sum(J) % 4 == 2, "J has negative determinant")
    check(all((J[i]+J[j]) % 4 == 0 for i, j in
              [(i, i) for i in range(6)] + [(6, 7), (7, 6)]), "J preserves form")
    check(all((J[i] - J[j]) % 4 == 2 for i, j in enumerate(exchange)),
          "J changes sign on off-diagonal maps")
    check([p for p in product(range(2), repeat=2) if (-1)**sum(p) == 1]
          == [(0, 0), (1, 1)], "synchronized reflection choices")
    # Ambient signs, indexed from 1. Remove the -1 line spanned by d.
    signs = [None] + [-1]*8 + [1] + [-1]*8
    pairs = [(1, 2), (2, 3), (3, 4), (4, 8), (4, 10), (5, 6), (6, 7), (7, 10)]
    check(all(signs[i] == signs[j] for i, j in pairs), "descent characters")
    check(prod(signs[5:14]) == 1 and prod(signs[5:14]) // signs[8] == -1,
          "negative orientation on the eight-space")
    print("J is an isometry of determinant -1 and interchanges the oriented extensions")
    print("Middle-space reflection and rational sign choices (0,0), (1,1) verified")


def pgl_control():
    # Even exterior powers. The spin form pairs complementary subsets.
    universe = frozenset(range(4))
    labels = [frozenset(x) for d in (0, 2, 4) for x in combinations(range(4), d)]
    r = {J: (-1)**(len(J)//2) for J in labels}
    rp = {J: (-1)**(0 in J) * r[J] for J in labels}
    rr = {J: r[J]*rp[J] for J in labels}
    ops = [r, rp, rr]
    traces = tuple(sum(D.values()) for D in ops)
    dets = tuple(prod(D.values()) for D in ops)
    check(traces == (-4, 0, 0) and dets == (1, 1, 1), "half-spin traces/determinants")
    for D, mu in zip(ops, (1, -1, -1)):
        check(all(D[J]*D[universe-J] == mu for J in labels), "spin multiplier")
        check(all(D[J]*D[J] == 1 for J in labels), "dot-product multiplier")
    print("PGL control: traces", traces, "determinants", dets)
    print("Spin-form multipliers (1,-1,-1), dot-product multipliers (1,1,1)")


def small_modules():
    """Apply the Weyl dimension formula to the simple types of dimension <= 28.

    Rows of the Cartan matrix give pairings of a simple root with the
    simple coroots. Reflect the simple coroots to generate the dual system.
    """
    expected = {
        "A1": [(1,), (3,), (7,)],
        "A2": [(1, 1)],
        "A3": [(0, 0, 1), (1, 0, 0)],
        "A4": [],
        "B3": [(0, 0, 1)],
        "C2": [(1, 0)],
        "C3": [],
        "D4": [(0, 0, 0, 1), (0, 0, 1, 0), (1, 0, 0, 0)],
        "G2": [],
    }
    root_counts = dict(A1=1, A2=3, A3=6, A4=10, B3=9, C2=4, C3=9, D4=12, G2=6)
    for name, target in expected.items():
        n = int(name[1])
        cartan = [[2 * (i == j) for j in range(n)] for i in range(n)]
        edges = [(i, i+1) for i in range(n-1)]
        if name == "D4":
            edges = [(0, 1), (1, 2), (1, 3)]
        for i, j in edges:
            cartan[i][j] = cartan[j][i] = -1
        if name.startswith("B"):
            cartan[-2][-1] = -2
        if name.startswith("C"):
            cartan[-1][-2] = -2
        if name == "G2":
            cartan[1][0] = -3
        roots = {tuple(int(i == j) for j in range(n)) for i in range(n)}
        frontier = list(roots)
        while frontier:
            v = frontier.pop()
            for i, row in enumerate(cartan):
                w = list(v)
                w[i] -= sum(a*b for a, b in zip(row, v))
                w = tuple(w)
                if w not in roots:
                    roots.add(w)
                    frontier.append(w)
                    check(len(roots) <= 2*root_counts[name], name + " root bound")
        positive = [r for r in roots if min(r) >= 0]
        check(len(positive) == root_counts[name], name + " coroot count")
        denominator = prod(sum(r) for r in positive)
        found = []
        for weight in product(range(8), repeat=n):
            if not any(weight):
                continue
            numerator = prod(sum((x+1)*y for x, y in zip(weight, r)) for r in positive)
            dim, rem = divmod(numerator, denominator)
            check(rem == 0, name + " integral dimension")
            if dim in (2, 4, 8):
                found.append((weight, dim))
        check([w for w, _ in found] == target, name + " module list")
        print(name, "weight and dimension pairs", found)


if __name__ == "__main__":
    norm_data()
    ray_data()
    orientation_data()
    pgl_control()
    small_modules()
    print("All finite controls passed.")
