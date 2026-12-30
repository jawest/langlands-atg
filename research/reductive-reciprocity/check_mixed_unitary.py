#!/usr/bin/env python3
"""Finite checks for the mixed unitary manuscript. Python 3.10+ standard library.

No files or network required. These tests do not verify packet or transfer theorems.
"""
from fractions import Fraction as Q
from itertools import product


def check(predicate):
    if not predicate:
        raise AssertionError("finite consistency check failed")


def components():
    count = 0
    for r in range(1, 5):
        for data in product(product(range(2), range(1, 4)), repeat=r):
            # Pairs give (rank parity, Arthur length). Add an invisible fourth
            # local component. The columns are images of the global generators.
            cols = [odd << (d - 1) for odd, d in data]
            center = 0
            for col in cols:
                center ^= col

            def pull(label):
                return sum(((label & col).bit_count() % 2) << i
                           for i, col in enumerate(cols))

            image = {pull(label) for label in range(16)
                     if (label & center).bit_count() % 2 == 0}
            groups = [[i for i, (odd, length) in enumerate(data)
                       if odd and length == d] for d in range(1, 4)]
            even = [i for i, (odd, _) in enumerate(data) if not odd]
            whole = {x for x in range(1 << r) if x.bit_count() % 2 == 0}
            predicted = {x for x in whole if all(not (x >> i & 1) for i in even)
                         and all(len({x >> i & 1 for i in g}) <= 1 for g in groups)}
            check(image == predicted)
            dim = sum(bool(g) for g in groups) - any(len(g) % 2 for g in groups)
            check(len(image) == 2 ** dim)
            complete = (r == 1 or (not even and
                        (all(len(g) <= 1 for g in groups) or r == 2)))
            check((image == whole) == complete)
            # Evaluation erases even lengths and merges all odd ones.
            projected = sum((odd * (d % 2)) << i
                            for i, (odd, d) in enumerate(data))
            check(({0, projected} & whole) <= image)
            count += 1
    print("Component tests passed for", count, "ordered patterns")


def eta_and_sturm(limit=1000):
    # f = q prod (1-q^m)^4 (1-q^(5m))^4.
    a = [0, 1] + [0] * (limit - 1)
    for m in range(1, limit):
        for _ in range(8 if m % 5 == 0 else 4):
            for j in range(limit, m, -1):
                a[j] -= a[j - m]
    sigma3 = [0] * (limit + 1)
    for d in range(1, limit + 1):
        for j in range(d, limit + 1, d):
            sigma3[j] += d ** 3
    e4 = [1] + [240 * s for s in sigma3[1:]]
    check(4 * (5 + 1) // 12 == 2)
    for j in range(limit + 1):
        rhs = e4[j] + (25 * e4[j // 5] if j % 5 == 0 else 0)
        check((240 * a[j] - rhs) % 13 == 0)
    check(a[1:6] == [1, -4, 2, 8, -5])
    check((a[7], a[13]) == (6, -38))
    roots = [i for i in range(13) if (i ** 3 + 1) % 13 == 0]
    check(roots == [4, 10, 12])
    check(set(roots) <= {i * i % 13 for i in range(13)})
    print(f"Eta product and E4 congruence through q^{limit} passed")
    print("a5, a7, a13 =", a[5], a[7], a[13], "and cubic roots =", roots)


def legendre(x, p):
    v = pow(x, (p - 1) // 2, p)
    return -1 if v == p - 1 else v


def fields():
    check((-91) * (-7) * 13 == 91 ** 2)
    check((-91 % 8, -7 % 8) == (5, 1))
    check((legendre(-91, 5), legendre(-7, 5)) == (1, -1))
    check((legendre(13, 7), legendre(-7, 13)) == (-1, -1))
    # At 7, F_49 = F_7[t]/(t^2-13). Residue norm of a+bt.
    signs = [legendre(a*a - 13*b*b, 7)
             for a, b in product(range(7), repeat=2) if a or b]
    check(signs.count(1) == signs.count(-1) == 24)
    check(legendre(-13, 7) == 1)  # norm of sqrt(13) at 13
    check(legendre(5, 7) == -1)
    print("Discriminant, splitting, and residue character checks passed")


def mul(a, b):
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*b)]
            for row in a]


def rank(m):
    rows = [list(map(Q, row)) for row in m]
    k = 0
    for j in range(len(rows[0])):
        piv = next((i for i in range(k, len(rows)) if rows[i][j]), None)
        if piv is None:
            continue
        rows[piv], rows[k] = rows[k], rows[piv]
        for i in range(k + 1, len(rows)):
            t = rows[i][j] / rows[k][j]
            rows[i] = [x - t*y for x, y in zip(rows[i], rows[k])]
        k += 1
    return k


def monodromy():
    phi = [Q(-1, 5), Q(-5), Q(-5), Q(-125)]
    for support, expected in [({(1, 2), (3, 4)}, [2, 0, 0]),
                              ({(1, 2), (2, 4)}, [2, 1, 0])]:
        m = [[int((i + 1, j + 1) in support) for j in range(4)]
             for i in range(4)]
        for i, j in product(range(4), repeat=2):
            check(phi[i] * m[i][j] / phi[j] == Q(m[i][j], 25))
        sq = mul(m, m)
        check([rank(m), rank(sq), rank(mul(sq, m))] == expected)
        check(sq[0][3] == expected[1])
    for a in range(2, 21):
        def ranks(lengths, j):
            return sum(max(0, length - j) for length in lengths)
        check(ranks([a, a], 1) == ranks([a+1, a-1], 1) == 2*(a-1))
        check((ranks([a, a], a), ranks([a+1, a-1], a)) == (0, 1))
    labels = [(x, y) for x, y in product([-1, 1], repeat=2) if x*y == -1]
    pairs = list(product(labels, repeat=2))
    check(len(pairs) == 4 and all(x*y*u*v == 1 for (x, y), (u, v) in pairs))
    print("WD covariance, power ranks, and four sign combinations passed")


if __name__ == "__main__":
    components()
    eta_and_sturm()
    fields()
    monodromy()
