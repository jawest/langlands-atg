"""Exact finite controls for UNRELATED-CUBIC-BLOCKS.md. Python 3.9+."""
from itertools import combinations_with_replacement, permutations, product
from collections import Counter
from fractions import Fraction as Q

F = range(3)


def pass_direct(tw, ps, b):
    def total(offsets):
        return sorted(e for p, c in zip(ps, offsets) for e in tw(p, c))
    a = total([-i*b for i in F])
    return {j for j in F if a == total([j]*3)}


def edges(tw, ps, b):
    good = set()
    for i in F:
        p, q = ps[i], ps[(i+1) % 3]
        if tw(p, -b) == q or (tw(p, 1) == p and tw(q, 1) == q):
            good.add((-(i+2)*b) % 3)
    return good


def local():
    # A moving orbit in each rank, two in rank one, two fixed rank-three atoms.
    rank = (1,)*6 + (2,)*3 + (3,)*3 + (3,)*2
    atoms = range(len(rank))
    ps = [p for n in (1, 2, 3) for p in combinations_with_replacement(atoms, n)
          if sum(rank[j] for j in p) == 3]

    def tw(p, b):
        return tuple(sorted(a if a >= 12 else a-a%3+(a+b)%3 for a in p))
    # For each possible pair and translating exponent, the third block
    # cancels identically. Check every pair, including repeated atoms.
    checks = 0
    for p, q, b, i in product(ps, ps, (1, 2), F):
        triple = [p]*3
        triple[(i+1) % 3] = q
        j = (-(i+2)*b) % 3
        assert (j in pass_direct(tw, triple, b)) == (j in edges(tw, triple, b))
        checks += 1
    print("WD translated edge tests:", checks)


def spectrum(perm):
    # Eigenvalues as exponents mod 12. Remove the trivial factor and twist by sign.
    unseen = set(range(4))
    a = []
    while unseen:
        i = min(unseen)
        n = 0
        while i in unseen:
            unseen.remove(i)
            n += 1
            i = perm[i]
        a.extend(range(0, 12, 12//n))
    a.remove(0)
    shift = sum(a) % 12
    r = tuple(sorted((j+shift) % 12 for j in a))
    assert sum(r) % 12 == 0
    return r


def octahedral():
    def tw(p, b):
        return tuple(sorted((j+4*b) % 12 for j in p))

    count = Counter()
    fibres = Counter()
    for tail in permutations((1, 2, 3)):
        s = (0,)+tail  # all six linear permutations of F_2^2
        vals = [spectrum(tuple(j ^ v for j in s)) for v in range(4)]
        fibres[len(set(vals))] += 1
        for rs, b, e, c in product(product(vals, repeat=3), (1, 2), (1, 2), F):
            ps = [tw(rs[i], -b*(c+i*e)) for i in F]
            good = pass_direct(tw, ps, b*e)
            assert good and good == edges(tw, ps, b*e)
            count[b, len(good)] += 1
            if rs == ((0, 0, 0),)*3:
                assert not pass_direct(tw, ps, -b*e)
    assert fibres == {2: 4, 1: 2}
    assert all(count[b, 1] for b in (1, 2))
    print("Affine fibres by number of spectra:", dict(fibres))
    print("Passing (sector, number of translations):", dict(count))


def moments():
    f = lambda t: t*t-t
    for t in (Q(i, 8) for i in range(-8, 161)):
        for x, y in ((t, t), (t, 0), (0, t)):
            assert abs(f(x)-f(y)) >= f(x)+f(y)-2*x*y-2*(abs(t) if x == y else 0)
    # Masses in units of 1/108 before symmetrizing.
    rows = [(-1,-1,8), (0,-1,54), (2,-1,6), (-1,2,12), (0,2,27), (2,2,1)]
    law = Counter()
    for x, y, n in rows:
        for p in permutations((x, x, y)):
            law[p] += Q(n, 648)
    assert sum(law.values()) == 1 and all(len(set(t)) < 3 for t in law)

    def moment(i, j, k):
        return sum(w*x**i*y**j*z**k for (x, y, z), w in law.items())
    assert [moment(i, 0, 0) for i in range(5)] == [1, 0, 1, 1, 3]
    assert [moment(i, j, 0) for i, j in [(1, 1), (2, 1), (2, 2)]] == [0, 0, 1]
    assert moment(1, 1, 1) == 0
    print("Exact repeated-pair law:", len(law), "atoms")


def phases():
    # A forbidden difference on each edge, or none if scalar orbits differ.
    for bad in product((None, 0, 1, 2), repeat=3):
        assert any(all((a[(i+1)%3]-a[i]) % 3 != bad[i] for i in F)
                   for a in product(F, repeat=3))
    print("Central phase tests: 64")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    local()
    octahedral()
    moments()
    phases()
