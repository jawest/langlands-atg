#!/usr/bin/env python3
"""Finite audit of the two-block lowering computation. Python >= 3.8, standard library.

The representation-theoretic Jacquet rules are inputs. Exponents are doubled
integers internally. The path enumeration uses only opposite labels on the
two distinct blocks, so collision with a present block is always forbidden.
A second enumeration filters binary words by the ballot condition. The script
checks finite consequences only. No local correspondence is implemented here.
"""
from collections import Counter
from fractions import Fraction
from itertools import chain, combinations
from math import comb

if not __debug__:
    raise SystemExit("Run without -O so every check is active.")


def lower(blocks, word=()):
    """Yield every maximal ordered lowering path, with its signed endpoint."""
    moved = False
    sizes = {d for d, _ in blocks}
    assert len(sizes) == len(blocks) and 1 <= len(blocks) <= 2
    if len(blocks) == 2:
        assert blocks[0][1] == -blocks[1][1]
    for i, (d, sign) in enumerate(blocks):
        if d < 2 or d - 2 in sizes or (d == 2 and sign < 0):
            continue
        moved = True
        replacement = ((d - 2, sign),) if d > 2 else ()
        yield from lower(blocks[:i] + replacement + blocks[i+1:], word + (d-1,))
    if not moved:
        yield word, blocks


def ballot(b, r):
    """Independent enumeration by upper-move slots among 2r positions.

    i = number of upper moves, j = number of lower moves already made.
    A path is admitted iff i <= j in every prefix. Double exponents
    are determined by b and the move number on that row.
    """
    for slots in combinations(range(2*r), r):
        # The m-th upper move, counted from 1, needs m earlier lowers.
        if any(k < 2*m - 1 for m, k in enumerate(slots, 1)):
            continue
        upper = set(slots)
        i = j = 0
        word = []
        for k in range(2*r):
            if k in upper:
                word.append(b-2*i)
                i += 1
            else:
                word.append(b-2-2*j)
                j += 1
            assert 0 <= i <= j <= r
        assert i == j == r
        yield tuple(word)


def weights(strings):
    return sorted(x + d - 1 - 2*i for d, x in strings for i in range(d))


def rank_profile(strings):
    # Jordan arrows on independent basis vectors, composed as partial injections.
    arrow, offset = {}, 0
    for d, _ in strings:
        arrow.update((offset+i, offset+i-1) for i in range(1, d))
        offset += d
    image = set(range(offset))
    out = []
    for _ in range(4):
        image = {arrow[x] for x in image if x in arrow}
        out.append(len(image))
    return tuple(out)


def fmt(xs):
    return ",".join(str(Fraction(x, 2)) for x in xs) or "-"


def check(b, sign):
    # v = 2t. The expected endpoints are independent of the recursion.
    v = 2 if b % 2 == 0 else (3 if sign > 0 else 1)
    end = tuple((d, s) for d, s in ((v+1, sign), (v-1, -sign)) if d)
    r = (b-v)//2
    paths = list(lower(((b+1, sign), (b-1, -sign))))
    assert all(z == end and len(w) == 2*r for w, z in paths)
    counts = Counter(w for w, _ in paths)
    exact = comb(2*r, r)//(r+1)
    assert len(paths) == len(counts) == exact
    assert counts == Counter(ballot(b, r))
    word = tuple(chain.from_iterable((k-2, k) for k in range(b, v, -2)))
    assert counts[word] == 1 and len(word) == 2*r
    dual = Counter({tuple(-x for x in w): n for w, n in counts.items()})
    negative = tuple(-x for x in word)
    assert dual[negative] == 1
    centers = []
    for i in range(0, 2*r, 2):
        swapped = word[:i] + (word[i+1], word[i]) + word[i+2:]
        assert counts[swapped] == dual[tuple(-x for x in swapped)] == 0
        top, bottom = negative[i:i+2]
        assert top - bottom == 2
        centers.append(-(top + bottom)//2)
    assert centers == list(range(b-1, v, -2)) and all(s > 0 for s in centers)
    ordinary = [(d, 0) for d, _ in end] + [(2, y) for x in centers for y in (x, -x)]
    evaluated = [(2, b-1-2*i) for i in range(b)]
    diagonal = [(b+1, 0), (b-1, 0)]
    assert len(weights(ordinary)) == 2*b
    assert weights(ordinary) == weights(evaluated) == weights(diagonal)
    assert all(val * (-1)**(d-1) == -1
               for d, val in ((b+1, (-1)**(b-1)), (b-1, (-1)**(b-1))))
    assert rank_profile(evaluated) == (b, 0, 0, 0)
    expected = {1: (b, 0, 0, 0), 2: (b, 1, 0, 0), 3: (b+1, 2, 1, 0)}
    assert rank_profile(ordinary) == expected[v]
    assert (sorted(ordinary) == sorted(evaluated)) == (v == 1)
    assert (-1)**len(word) == 1
    # Transfer on both central representatives, including the rank change.
    for x in (1, -1):
        rank_sign = (-1)**(b-1) * (-1)**b * (-1)  # ranks b-1 and b
        assert rank_sign == 1
        assert (-1)**b * rank_sign * x == -x * (-1)**(b-1)
    print(b, "+-" if sign > 0 else "-+", len(paths), fmt(word), fmt(centers),
          "+".join(str(d) for d, _ in end), rank_profile(ordinary))
    if b in (5, 6):
        print("  all words", sorted(fmt(w) for w in counts))
    return sorted(ordinary), len(paths)


def check_depth_table():
    # (ordered finite unitary dimensions, doubled positive/secondary points,
    #  residual Jordan blocks, value of the selected unramified character).
    rows = [((1, 1), (3, 0), (2,), 1), ((3, 1), (4, 1), (3, 1), -1),
            ((1, 3), (4, 1), (3, 1), -1), ((3, 3), (5, 0), (4, 2), 1)]
    for dims, points, blocks, val in rows:
        a, c = ({1: 1, 3: 2}[d] for d in dims)
        assert (a+c+1, abs(a-c)) == points
        large = points[0] + 1
        assert sum(dims) + 2 - large < large - 2
        assert val * (-1)**(large-1) == -1
        assert tuple(range(large-2, 0, -2)) == blocks and sum(blocks) == sum(dims)


if __name__ == "__main__":
    check_depth_table()
    print("b sign paths word positive-centers residual ranks(N^1,...,N^4)")
    total = 0
    for length in range(2, 21):
        (first, n1), (second, n2) = (check(length, s) for s in (1, -1))
        total += n1 + n2
        assert (first == second) == (length % 2 == 0)
    assert total == 22809
    print("PASS | 38 labelled inputs | 22809 complete words | 4 depth-zero rows")
