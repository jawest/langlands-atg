#!/usr/bin/env python3
"""Exact elementary controls for Soudry and principal packets of split GSp4.

Run with python3 replay_soudry_principal.py. Only the standard library is used.
These checks concern explicit examples and linear algebra. They do not compute
global Selmer groups or verify local Langlands, comparison or trace formulas.
"""

from fractions import Fraction as Q
from itertools import permutations, product
from math import isqrt


def check(condition, message):
    if not condition:
        raise AssertionError(message)


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def roots(p, polynomial):
    check(prime(p), "modulus is prime")
    return [x for x in range(p) if polynomial(x) % p == 0]


def cubic():
    # Discriminant of X^3 + aX + b.
    a, b = -1, -1
    discriminant = -4 * a**3 - 27 * b**2
    check(discriminant == -23, "discriminant")
    for p, expected, order in [(2, [], 3), (5, [2], 2), (59, [4, 13, 42], 1)]:
        check(discriminant % p != 0, "unramified prime")
        r = roots(p, lambda x: x**3 + a*x + b)
        check(r == expected, "cubic roots")
        check({0: 3, 1: 2, 3: 1}[len(r)] == order, "Frobenius order")
        # The integral basis polynomial of Q(sqrt(-23)) also works at 2.
        quadratic_roots = roots(p, lambda t: t*t - t + 6)
        split = len(quadratic_roots) == 2
        check(split == (order != 2), "quadratic resolvent")
        check((order == 1 or order == 2) == (p in (5, 59)), "invariant rows")
        print(f"  p={p:2d} roots={r} order={order} quadratic_split={split}")

    # Compute transfer S3 -> A3 directly using two coset representatives.
    identity, swap = (0, 1, 2), (1, 0, 2)

    def compose(g, h):
        return tuple(g[i] for i in h)

    def odd(g):
        return sum(g[i] > g[j] for i in range(3) for j in range(i+1, 3)) % 2

    for g in permutations(range(3)):
        transfer = identity
        for representative in (identity, swap):
            t = compose(representative, g)
            correction = swap if odd(t) else identity
            term = compose(t, correction)  # both representatives are involutions
            check(not odd(term), "transfer term in A3")
            transfer = compose(transfer, term)
        check(transfer == identity, "restriction of inducing character to Q")
    print("  transfer is trivial on all 6 elements, GL2 determinant is sign")


def cubic_projector():
    # Pairs denote a + b*z over Q, with z^2 + z + 1 = 0.
    def multiply(x, y):
        a, b = x
        c, d = y
        return a*c - b*d, a*d + b*c - b*d

    def add(values):
        values = list(values)
        return tuple(sum(t[i] for t in values) for i in (0, 1))

    def convolution(x, y):
        return [add(multiply(x[i], y[(k-i) % 3]) for i in range(3))
                for k in range(3)]

    one, z = (Q(1), Q(0)), (Q(0), Q(1))
    z2 = multiply(z, z)
    check(multiply(z, z2) == one, "primitive cube root")
    projector = [(a/3, b/3) for a, b in (one, z, z2)]
    check(convolution(projector, projector) == projector, "projector squares to itself")
    v = convolution(projector, [one, (0, 0), (0, 0)])
    other = convolution(projector, [(0, 0)] * 3)
    check(v[0] != (0, 0) and all(t == (0, 0) for t in other), "one supported orbit")
    check(v[-1:] + v[:-1] == [multiply(z2, t) for t in v], "inverse eigencharacter")
    check(add(v) == (0, 0), "no trivial character component")
    print("  exact cubic projector is idempotent and supported on one of two prime orbits")


def cm_example():
    # Gaussian units satisfy (bar u/u)^2 = 1.
    for a, b in [(1, 0), (-1, 0), (0, 1), (0, -1)]:
        check(a*a + b*b == 1 and 2*a*b == 0, "unit with real square")
        check((a*a - b*b)**2 == 1, "character independent of generator")
    for p in (3, 7):
        check(not roots(p, lambda x: x*x - 5), "F is inert")
        check(not roots(p, lambda x: x*x + 1), "K is inert")
        # Exhibit the two roots of -1 already over F_p[sqrt(5)].
        values = [(a, b) for a, b in product(range(p), repeat=2)
                  if (a*a + 5*b*b + 1) % p == 0 and 2*a*b % p == 0]
        check(len(values) == 2 and all(b != 0 for a, b in values), "E/F split")
        check(Q(p, p)**2 == 1, "Gaussian character on rational generator")
        print(f"  p={p} roots of -1 over F_p[sqrt(5)]={values} local values=(1,1)")
    check(tuple(x-y for x, y in [(2, -2), (-2, 2)]) == (4, -4), "CM exponents")


def transpose(a):
    return [list(r) for r in zip(*a)]


def mul(a, b):
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def plus(a, b):
    return [[x+y for x, y in zip(r, s)] for r, s in zip(a, b)]


def scale(c, a):
    return [[c*x for x in r] for r in a]


def rank(a):
    a = [list(map(Q, row)) for row in a]
    r = 0
    for k in range(len(a[0])):
        pivot = next((j for j in range(r, len(a)) if a[j][k]), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        for j in range(r+1, len(a)):
            t = a[j][k]/a[r][k]
            a[j] = [u-t*v for u, v in zip(a[j], a[r])]
        r += 1
        if r == len(a):
            break
    return r


def diagonal(entries):
    return [[v if i == j else 0 for j in range(len(entries))]
            for i, v in enumerate(entries)]


def block(m):
    return [[0, 0] + row for row in m] + [[0] * 4 for _ in range(2)]


def symplectic():
    zero = [[0]*4 for _ in range(4)]
    identity = diagonal([1]*4)
    j = [[0, 0, 1, 0], [0, 0, 0, 1], [-1, 0, 0, 0], [0, -1, 0, 0]]
    check(rank(j) == 4 and transpose(j) == scale(-1, j), "perfect alternating form")
    # At 5 choose a symmetric cross basis for the two inducing lines.
    # On that basis Frobenius interchanges the lines. At 59 it is scalar on each grade.
    for p, w, m, partition in [
        (5, [[0, 1], [1, 0]], [[0, 1], [1, 0]], (2, 2)),
        (59, [[1, 0], [0, 1]], [[1, 0], [0, 0]], (2, 1, 1)),
    ]:
        f = [row + [0, 0] for row in w] + [[0, 0] + row for row in scale(p, w)]
        n = block(m)
        check(mul(mul(transpose(f), j), f) == scale(p, j), "similitude")
        check(mul(n, n) == zero, "N squared")
        check(plus(mul(transpose(n), j), mul(j, n)) == zero, "N skew adjoint")
        check(scale(p, mul(f, n)) == mul(n, f), "geometric Frobenius scaling")
        check((2,)*rank(n) + (1,)*(4-2*rank(n)) == partition, "Jordan partition")
        print(f"  p={p:2d} rank(N)={rank(n)} partition={partition} WD and pairing verified")
    for a, b, c in product(range(-4, 5), repeat=3):
        m = [[a, b], [b, c]]
        n = block(m)
        u = plus(identity, n)
        check(mul(mul(transpose(u), j), u) == j, "symmetric unipotent")
        r = 2 if a*c != b*b else int(any((a, b, c)))
        check(rank(n) == r, "symmetric rank")
        check((a or c) or r != 1, "scalar component cannot have rank one")
    print("  729 integral symmetric matrices checked by exact row reduction")


def residue_control():
    # Test each pair A,C over F_p. When AC is nonsquare, use F_p[sqrt(d)].
    # Finite fields only test the matrix algebra, not a Selmer or avoidance theorem.
    total, extended = 0, 0
    for p in (3, 5, 7, 11, 13, 17):
        square = {b*b % p: b for b in range(p)}
        d = next(i for i in range(1, p) if i not in square)
        for a, c in product(range(p), repeat=2):
            total += 1
            ac = (a*c) % p
            if ac in square:
                x, y = square[ac], 0
            else:
                x, y = 0, square[ac * pow(d, -1, p) % p]
                extended += 1
            check((x*x + d*y*y - ac) % p == 0 and (2*x*y) % p == 0, "B^2=AC")
            check(bool(a or c or x or y) == bool(a or c), "rank one iff pair nonzero")
            excluded = sum((b*b-ac) % p == 0 for b in range(p))
            check(excluded <= 2 and excluded < p, "rank two by scalar avoidance")
    print(f"  {total} residue pairs checked, {extended} require a quadratic square root")


def shifts():
    for w in range(-16, 17):
        h = w-1
        plane = [Q(1-w, 2), Q(-1-w, 2)]
        check(plane == [-Q(h, 2), -Q(h, 2)-1] and sum(plane) == -w, "Soudry shift")
        principal = [Q(i-w, 2) for i in (3, 1, -1, -3)]
        check(principal == [-Q(w-3, 2)-i for i in range(4)], "principal shift")
        check(all(x+y == -w for x, y in zip(principal, reversed(principal))),
              "principal paired multiplier")
    for j in range(1, 33):
        matrix = [[0, (-1)**j], [1, 0]]
        det = matrix[0][0]*matrix[1][1] - matrix[0][1]*matrix[1][0]
        check(det == (-1)**(j+1), "real determinant")
        check(((-1)**j == -1) == (j % 2 == 1), "nonsquare parity")
        check(sum(k-1 < 0 for k in (j, -j)) == 1, "one negative shifted weight")
    print("  33 arithmetic shifts and 32 real angular indices checked")


def main():
    print("S3 and CM controls")
    cubic()
    cubic_projector()
    cm_example()
    print("Symplectic, residue and shift controls")
    symplectic()
    residue_control()
    shifts()
    print("PASS: exact elementary controls only")


if __name__ == "__main__":
    main()
