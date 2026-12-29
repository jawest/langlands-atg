"""Independent exact orbit, rank and slot audit. Run with python3 -I -B."""
from ast import literal_eval
from collections import Counter
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, product
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

nodes = range(6)
edges = {(0, 2), (2, 3), (3, 4), (4, 5), (1, 3)}
cartan = [tuple(2 if i == j else -int((min(i, j), max(i, j)) in edges)
                for j in nodes) for i in nodes]


def orbit(seeds):
    queue = list(seeds)
    seen = set(queue)
    for w in queue:
        for i in nodes:
            image = tuple(x - w[i] * a for x, a in zip(w, cartan[i]))
            if image not in seen:
                seen.add(image)
                queue.append(image)
    return queue


def rank(rows):
    basis = {}
    for w in rows:
        row = list(map(Fraction, w))
        for j in nodes:
            if not row[j]:
                continue
            if j not in basis:
                basis[j] = [x / row[j] for x in row]
                break
            row = [x - row[j] * y for x, y in zip(row, basis[j])]
    return len(basis)


def zero_triples(rows, choose=combinations):
    return [(i, j, k) for i, j, k in choose(range(len(rows)), 3)
            if all(x + y + z == 0 for x, y, z in zip(rows[i], rows[j], rows[k]))]


def audit(name, rows, count, incidence):
    assert len(rows) == len(set(rows)) == 27 and rank(rows) == 6
    assert all(any(w) and len(w) == 6 for w in rows)
    triples = zero_triples(rows)
    assert len(triples) == count == len(zero_triples(rows[::-1]))
    assert triples == zero_triples(rows, combinations_with_replacement)
    assert Counter(i for t in triples for i in t) == dict.fromkeys(range(27), incidence)
    print(name, "rank 6, 27 distinct slots,", count, "triples,", incidence, "per slot")


roots = orbit(cartan)
assert len(roots) == 72 and all(tuple(-x for x in w) in roots for w in roots)
weights = orbit([(1, 0, 0, 0, 0, 0)])
assert all(abs(x) <= 1 for w in weights for x in w)
source = Path(__file__).with_name("ReductiveReciprocity") / "E6Triples.lean"
literal = source.read_text(encoding="utf8").split("def e6 : List Weight :=")[1].split("\n\n")[0]
assert sorted(literal_eval(literal.strip())) == sorted(weights)
audit("E6", weights, 45, 5)
standard = [(1, 0), (-1, 1), (0, -1)]
audit("A2^3", [a + b + c for a, b, c in product(standard, repeat=3)], 36, 4)
assert len(zero_triples([(0,)] * 4)) == 4
assert len(zero_triples([(1,), (1,), (-2,), (-2,)])) == 2
assert not zero_triples([(0,)] * 2)
print("72 roots, Lean E6 list, diagonal and repeated-slot controls passed")
