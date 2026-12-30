#!/usr/bin/env python3
"""Exact finite checks for Alternating commutator forms and cuspidal multiplicities.

Run with Python 3.9+. No packages, numerical roots of unity, files or network.
The rank enumeration counts all extensions of odd-dimensional blocks. The
separate degree-nine replay constructs monomial matrices over cube roots of
unity, represented by a permutation and a vector of phase exponents modulo 3.
"""

from collections import Counter
from itertools import combinations, product
from math import comb, prod


def check(ok, context):
    if not ok:
        raise AssertionError(context)


def alternating(size, coeffs):
    """Read the strict upper triangle in lexicographic order."""
    matrix = [[0] * size for _ in range(size)]
    for (i, j), a in zip(combinations(range(size), 2), coeffs):
        matrix[i][j], matrix[j][i] = a, -a
    return matrix


def rank(rows, p):
    """Row reduction over F_p, without modifying the input."""
    basis = {}
    for row in rows:
        x = [a % p for a in row]
        for i in range(len(x)):
            if x[i] == 0:
                continue
            if i not in basis:
                inv = pow(x[i], -1, p)
                basis[i] = [(a * inv) % p for a in x]
                break
            scale = x[i]
            x = [(a - scale * b) % p for a, b in zip(x, basis[i])]
    return len(basis)


def check_counts(p, r, expected):
    d = 2 * r - 1
    ranks = Counter(rank(alternating(d, c), p)
                    for c in product(range(p), repeat=comb(d, 2)))
    check(all(k % 2 == 0 for k in ranks), ("odd rank", p, r, ranks))
    total = sum(ranks.values()) * p**d
    check(total == p**comb(d + 1, 2), ("all forms", p, r))
    # A covector on F_p^d must be nonzero on the one-dimensional radical.
    count = ranks[d - 1] * (p**d - p**(d - 1))
    recurrence = 1
    for j in range(1, r + 1):
        recurrence *= p**(2*j - 2) * (p**(2*j - 1) - 1)
    gl = prod(p**(2*r) - p**i for i in range(2*r))
    sp = p**(r*r) * prod(p**(2*i) - 1 for i in range(1, r + 1))
    check(count == recurrence == expected and count * sp == gl,
          ("count", p, r, count, recurrence))
    check(count % (p - 1) == 0, ("scalar action", p, r))
    if (p, r) == (3, 3):
        check(ranks == {0: 1, 2: 2420, 4: 56628}, ranks)
    print(p, r, p**r, total, count, count // (p - 1), dict(sorted(ranks.items())))


P = 3
V = tuple(product(range(P), repeat=4))
J = tuple(product(range(P), repeat=2))
UNIT = tuple(tuple(int(i == j) for i in range(4)) for j in range(4))
ZERO = (0,) * 4
PAIRS = tuple(combinations(range(4), 2))
ID = tuple((j, 0) for j in range(9))
NEG = tuple((J.index(((-a) % P, (-b) % P)), 0) for a, b in J)


def plus(x, y):
    return tuple((a + b) % P for a, b in zip(x, y))


def compose(left, right):
    """Column j of a monomial matrix is zeta^phase times e_image."""
    return tuple((left[i][0], (z + left[i][1]) % P) for i, z in right)


def phase_ratio(a, b):
    """Return h if A = zeta^h B, checking every column."""
    h = (a[0][1] - b[0][1]) % P
    for (i, z), (j, w) in zip(a, b):
        check(i == j and (z - w) % P == h, ("not proportional", a, b))
    return h


def trace_integer(a):
    """1 + zeta + zeta^2 = 0 gives the exact real and zeta coefficients."""
    h = Counter(z for j, (i, z) in enumerate(a) if i == j)
    check(h[1] == h[2], ("nonintegral trace", a))
    return h[0] - h[2]


def matrices(coeff):
    """Construct a symplectic frame or detect degeneracy by orthogonal splitting."""
    def B(x, y):
        return sum(c * (x[i]*y[j] - x[j]*y[i])
                   for c, (i, j) in zip(coeff, PAIRS)) % P

    e = UNIT[0]
    f = next((x for x in V if B(e, x) == 1), None)
    if f is None:
        return None
    plane = [x for x in V if B(e, x) == B(f, x) == 0]
    check(len(plane) == 9, "orthogonal complement")
    g = next(x for x in plane if x != ZERO)
    h = next((x for x in plane if B(g, x) == 1), None)
    if h is None:
        return None

    def translation(x):
        u, v = B(x, f), B(x, h)
        a, b = B(e, x), B(g, x)
        # -1/2 is 1 modulo 3.
        return tuple((3*((u+i) % P) + (v+j) % P, (u*a+v*b-a*i-b*j) % P)
                     for i, j in J)

    return B, {x: translation(x) for x in V}


def degree_nine():
    recovered = set()
    comm = traces = laws = 0
    for coeff in product(range(P), repeat=6):
        result = matrices(coeff)
        if result is None:
            continue
        B, T = result
        check(T[ZERO] == ID, "identity")
        code = []
        for i, j in PAIRS:
            x, y = T[UNIT[i]], T[UNIT[j]]
            code.append(phase_ratio(compose(x, y), compose(y, x)))
            comm += 9
        check(tuple(code) == coeff, ("commutator", coeff, code))
        recovered.add(tuple(code))
        for x in V:
            tx = T[x]
            refl = compose(tx, NEG)
            check(compose(tx, compose(tx, tx)) == ID, ("translation order", x))
            check(trace_integer(tx) == (9 if x == ZERO else 0), ("translation trace", x))
            check(compose(refl, refl) == ID, ("reflection order", x))
            check(trace_integer(refl) == 1, ("reflection trace", x))
            traces += 2
        # All x,y on eight forms, in addition to the generator checks on every form.
        if len(recovered) <= 8:
            for x, y in product(V, repeat=2):
                phase = phase_ratio(compose(T[x], T[y]), T[plus(x, y)])
                check((2 * phase - B(x, y)) % P == 0, ("product law", x, y))
                laws += 9

    result = len(recovered), rank(recovered, P), comm, traces, laws
    check(result == (468, 6, 25272, 75816, 472392), result)
    print("degree nine: forms, span, commutator columns, trace/order cases, law columns")
    print(*result)


if __name__ == "__main__":
    print("p r degree all nondegenerate modulo-scalars odd-block-ranks")
    for case in [(3, 1, 2), (5, 1, 4), (3, 2, 468), (5, 2, 12400),
                 (7, 2, 100548), (3, 3, 9173736)]:
        check_counts(*case)
    degree_nine()
