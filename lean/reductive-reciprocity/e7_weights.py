"""Exact rank-seven, dimension-56 audit. Standard library only."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import prod

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def unit(n, i):
    return tuple(int(j == i) for j in range(n))


def dot(x, y):
    return sum(a*b for a, b in zip(x, y, strict=True))


def neg(x):
    return tuple(-a for a in x)


def coroots(kind, n):
    # Matrix entry i,j is alpha_i evaluated on simple coroot j.
    matrix = [[2 if i == j else -int(abs(i-j) == 1) for j in range(n)]
              for i in range(n)]
    if kind in "DE":
        matrix[-1][-2] = matrix[-2][-1] = 0
        k = n-3 if kind == "D" else 2
        matrix[-1][k] = matrix[k][-1] = -1
    if kind == "B":
        matrix[-2][-1] = -2
    if kind == "C":
        matrix[-1][-2] = -2
    if kind == "F":
        matrix[1][2] = -2
    if kind == "G":
        matrix[1][0] = -3
    queue = [unit(n, i) for i in range(n)]
    seen = set(queue)
    for v in queue:
        for i, row in enumerate(matrix):
            w = list(v)
            w[i] -= dot(row, v)
            if tuple(w) not in seen:
                queue.append(tuple(w))
                seen.add(tuple(w))
    positive = [v for v in queue if min(v) >= 0]
    counts = dict(A=n*(n+1)//2, B=n*n, C=n*n, D=n*(n-1),
                  E=36 if n == 6 else 63, F=24, G=6)
    assert len(positive) == counts[kind] and len(seen) == 2*len(positive)
    return positive


def factors(kind, n):
    roots = coroots(kind, n)
    denominator = prod(map(sum, roots))

    def visit(v, first):
        numerator = prod(sum(r) + dot(r, v) for r in roots)
        d, rem = divmod(numerator, denominator)
        assert rem == 0
        if d > 56:
            return  # Every factor is nondecreasing in every Dynkin label.
        if d > 1 and 56 % d == 0:
            yield (n, d, kind + str(n) + "." + "".join(map(str, v)))
        for i in range(first, n):
            w = list(v)
            w[i] += 1
            yield from visit(w, i)
    yield from visit([0]*n, 0)


def candidates():
    types = [(k, n) for k, low in zip("ABCD", (1, 3, 2, 4)) for n in range(low, 8)]
    types += [("E", 6), ("E", 7), ("F", 4), ("G", 2)]
    choices = sorted(f for k, n in types for f in factors(k, n))

    def visit(rank, dim, first, names):
        if rank == 0 and dim == 1:
            yield names
        for i in range(first, len(choices)):
            n, d, name = choices[i]
            if n <= rank and dim % d == 0:
                yield from visit(rank-n, dim//d, i, names + (name,))
    return set(visit(7, 56, 0, ()))


found = candidates()

def rank(rows):
    basis = {}
    for w in rows:
        row = list(map(Fraction, w))
        for j in range(len(row)):
            if not row[j]:
                continue
            if j not in basis:
                basis[j] = [x / row[j] for x in row]
                break
            row = [x - row[j]*y for x, y in zip(row, basis[j])]
    return len(basis)


def audit(rows):
    pool = set(rows)
    assert len(pool) == len(rows) == 56 and rank(rows) == 7
    assert all(sum(col) == 0 for col in zip(*rows))
    paired = all(neg(w) in pool for w in rows)
    doubles = {tuple(2*x for x in w) for w in rows}
    midpoints = sum(tuple(a+b for a, b in zip(u, v)) in doubles
                    for u, v in combinations(rows, 2))
    return paired, midpoints


def subset(n, k, scale=1):
    return [tuple(scale*(n*int(i in s)-k) for i in range(n))
            for s in combinations(range(n), k)]


def signed(rows):
    return rows + list(map(neg, rows))


def axes(n):
    return signed([unit(n, i) for i in range(n)])


def orbit():
    # Twice the E8 roots, then restrict to the sum-zero hyperplane.
    roots = [tuple(2*a*x+2*b*y for x, y in zip(unit(8, i), unit(8, j)))
             for i, j in combinations(range(8), 2) for a, b in product((-1, 1), repeat=2)]
    roots += [r for r in product((-1, 1), repeat=8) if prod(r) == 1]
    assert len(set(roots)) == 240
    roots = [r for r in roots if sum(r) == 0]
    assert len(roots) == 126 and rank(roots) == 7
    queue = [(3, 3, -1, -1, -1, -1, -1, -1)]
    seen = set(queue)
    for w in queue:
        for r in roots:
            assert dot(r, r) == 8 and dot(w, r) in (-8, 0, 8)
            image = tuple(x - dot(w, r)//4*y for x, y in zip(w, r))
            if image not in seen:
                queue.append(image)
                seen.add(image)
    return queue


weights = orbit()
assert all(x % 2 == 0 for w in subset(8, 2) for x in w)
assert set(weights) == set(signed([tuple(x//2 for x in w) for w in subset(8, 2)]))
assert audit(weights) == (True, 0)
for u in weights:
    assert Counter(dot(u, v) for v in weights) == {24: 1, 8: 27, -8: 27, -24: 1}
# A shear changes Euclidean lengths. The additive obstructions must still agree.
shear = [(w[0]+2*w[1],) + w[1:] for w in reversed(weights)]
assert audit(shear) == (True, 0) and len({dot(w, w) for w in shear}) > 1
# A7 restriction to exterior square plus its dual reproduces the same character.
assert set(signed(subset(8, 2))) == {tuple(2*x for x in w) for w in weights}

a6 = subset(7, 1)
sym = [tuple(x+y for x, y in zip(u, v)) for i, u in enumerate(a6) for v in a6[i:]]
half = list(product((-1, 1), repeat=4))
models = {
    "A1.1": axes(1), "A1.7": [(x,) for x in range(-7, 8, 2)],
    "A3.100": subset(4, 1), "A3.001": subset(4, 3),
    "A6.100000": a6, "A6.000001": subset(7, 6),
    "A6.200000": sym, "A6.000002": list(map(neg, sym)),
    "A7.0010000": subset(8, 3), "A7.0000100": subset(8, 5),
    "B3.100": axes(3) + [(0, 0, 0)], "C4.1000": axes(4), "D4.1000": axes(4),
    "D4.0001": [v for v in half if prod(v) == 1],
    "D4.0010": [v for v in half if prod(v) == -1], "E7.0000010": weights,
}
assert len(found) == 13
for row in sorted(found):
    rows = [sum(t, ()) for t in product(*(models[key] for key in row))]
    paired, mids = audit(rows)
    expected = (True, 0) if row[0].startswith("E7") else (
        (False, 0) if row[0].startswith("A7") else
        (False, 84) if row[0] == "A1.7" else
        (False, 42) if row[1].startswith("A6") else
        (False, 24) if len(row) == 3 else (True, 24))
    print(" x ".join(row), paired, mids)
    assert (paired, mids) == expected
