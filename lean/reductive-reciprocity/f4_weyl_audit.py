"""Finite Weyl dimension audit. Python 3.10+, standard library only."""
from itertools import product
from math import prod


def cartan(kind, rank):
    # A[i][j] = <simple root i, simple coroot j>. F4 has long roots first.
    a = [[2 * (i == j) for j in range(rank)] for i in range(rank)]
    for i in range(rank - 1):
        a[i][i + 1] = a[i + 1][i] = -1
    if kind == "B":
        a[-2][-1] = -2
    elif kind == "C":
        a[-1][-2] = -2
    elif kind == "D":
        a[2][3] = a[3][2] = 0
        a[1][3] = a[3][1] = -1
    elif kind == "F":
        a[1][2] = -2
    elif kind == "G":
        a[1][0] = -3
    return a


def coroots(a, expected):
    n = len(a)
    todo = [tuple(int(i == j) for i in range(n)) for j in range(n)]
    seen = set(todo)
    while todo:
        v = todo.pop()
        for i, row in enumerate(a):
            w = list(v)
            w[i] -= sum(x * y for x, y in zip(row, v))
            w = tuple(w)
            if w not in seen:
                seen.add(w)
                todo.append(w)
                assert len(seen) <= 2 * expected
    pos = sorted(v for v in seen if min(v) >= 0)
    assert len(pos) == expected and len(seen) == 2 * expected
    assert all(tuple(-x for x in v) in seen for v in pos)
    return pos


def audit():
    counts = {"A1": 1, "A2": 3, "A3": 6, "A4": 10, "B2": 4, "B3": 9,
              "B4": 16, "C2": 4, "C3": 9, "C4": 16, "D4": 12, "F4": 24, "G2": 6}
    hits = []
    for name, count in counts.items():
        rank = int(name[1])
        roots = coroots(cartan(name[0], rank), count)
        denominator = prod(sum(v) for v in roots)
        checked = 0
        for shifted in product(range(1, 27), repeat=rank):
            # Simple coroot factors contribute this product. All others are >= 1.
            if prod(shifted) > 26:
                continue
            numerator = prod(sum(x * y for x, y in zip(v, shifted)) for v in roots)
            dim, remainder = divmod(numerator, denominator)
            assert remainder == 0
            checked += 1
            if dim in (2, 13, 26):
                hits.append((name, tuple(x - 1 for x in shifted), dim))
        print(name, count, "positive coroots,", checked, "exact dimensions")
    assert hits == [("A1", (1,), 2), ("A1", (12,), 13), ("A1", (25,), 26),
                    ("F4", (0, 0, 0, 1), 26)]
    print(hits)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to retain the checks.")
    audit()
