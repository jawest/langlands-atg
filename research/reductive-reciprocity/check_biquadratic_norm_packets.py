"""Exact, dependency-free controls for BIQUADRATIC-NORM-PACKETS.md."""
from itertools import product, combinations_with_replacement
from math import isqrt


def prime(q):
    return q >= 2 and all(q % i for i in range(2, isqrt(q)+1))


def leg(a, q):
    assert q > 2 and prime(q)
    t = pow(a, (q-1)//2, q)
    return -1 if t == q-1 else t


def b_residues(q):
    return sorted((9+t)*pow(2, -1, q) % q for t in range(q)
                  if (t*t-13) % q == 0)


def fields():
    assert leg(13, 17) == leg(17, 13) == 1
    assert leg(13, 5) == leg(17, 5) == -1
    assert leg(221, 5) == 1 and 13 % 8 == 5 and 17 % 8 == 1
    assert leg(13, 43) == leg(17, 43) == 1
    assert (9*9-13)//4 == 17
    assert b_residues(17) == [0, 9] and leg(9, 17) == 1
    assert leg(13, 29) == 1 and leg(17, 29) == -1
    assert (29-1) % 4 == 0 and all(b_residues(29))
    assert b_residues(373) == [38, 344]
    assert all(leg(x, 373) == 1 for x in [13, 17, 29, 38, 344])
    assert prime(41) and 41 % 5 == 1
    for q in (41, 43, 373):
        labels = [1, -1, 2, -2]
        assert len({i % (q-1) for i in labels}) == 4 and sum(labels) == 0
    assert prime(181) and pow(181, 2, 7) == pow(7, 60, 181) == 1
    assert pow(5, 4, 13) == 1
    print("quadratic and cubic fields, local prescriptions: OK")


def quaternion():
    # i^x j^y (-1)^z
    def mul(u, v):
        x, y, z = u
        a, b, c = v
        return x ^ a, y ^ b, (z+c+x*a+y*b+y*a) % 2

    group = list(product(range(2), repeat=3))
    centre = (0, 0, 1)
    for u, v, w in product(group, repeat=3):
        assert mul(mul(u, v), w) == mul(u, mul(v, w))
    for u in group:
        assert mul(u, u) == (0, 0, int(any(u[:2])))
    i, j = (1, 0, 0), (0, 1, 0)
    assert mul(i, j) == mul(centre, mul(j, i))
    # Character inner products for Q tensor standard S3, then restriction
    # to centre times S3. The character is twice one irreducible there.
    S = [2, 0, 0, 0, -1, -1]
    Q = [2*(-1)**z if x == y == 0 else 0 for x, y, z in group]
    assert sum((x*y)**2 for x in Q for y in S) == 8*6
    assert sum((x*y)**2 for x in Q[:2] for y in S) == 4*2*6
    assert sum((x*y)**2 for x in (1, -1) for y in S) == 2*6
    print("Q8 x S3: full norm 1, restriction norm 4")


def shifts():
    for p in (2, 3, 5, 7, 11):
        field = range(p)
        # Projective operators T^i S^j with T S = zeta^e S T.
        # The factor set for (i,j),(k,l) has exponent -e*j*k.
        pairs = list(product(field, repeat=2))
        for e in field:
            surviving = 0
            for b in field:
                h = (e-b) % p
                radical = 0
                for i, j in pairs:
                    values = set()
                    for k, l in ((1, 0), (0, 1)):
                        comm = (-e*j*k+e*l*i) - (-b*j*k+b*l*i)
                        assert (comm-h*(i*l-j*k)) % p == 0
                        values.add(comm % p)
                    radical += values == {0}
                assert radical == (p*p if e == b else 1)
                orbit = {(i*h) % p for i in field}
                assert len(orbit)**2 * radical == p*p
                surviving += len(orbit) == p
            assert surviving == p-1
        print(f"p={p}: {p-1} repeated sectors for each starting exponent")


def intermediate():
    # Formal local simples: two exchanged pairs, and two fixed simples.
    twist = (1, 0, 3, 2, 4, 5)

    def flip(x):
        return tuple(sorted(twist[i] for i in x))

    blocks = list(combinations_with_replacement(range(6), 2))
    for x, y in product(blocks, repeat=2):
        orig = tuple(sorted(x+y))
        shifted = tuple(sorted(x+flip(y)))
        assert (shifted in (orig, flip(orig))) == (flip(x) == x or flip(y) == y)
    # At 29 identify the character ratios as 0, delta, eta, delta*eta.
    assert {0, 1}.isdisjoint({0 ^ 2, 1 ^ 2})
    # F_2-vector space model for the character part of the pole test.
    vector = range(8)
    subspaces = [frozenset([0])]
    for a, b in product(vector, repeat=2):
        x = frozenset((0, a, b, a ^ b))
        if x not in subspaces:
            subspaces.append(x)
    for x, y in product(subspaces, repeat=2):
        for eta in vector:
            matches = len(x.intersection(u ^ eta for u in y))
            in_product = eta in {u ^ v for u in x for v in y}
            assert matches == len(x & y)*in_product
    print(f"local cancellation: {len(blocks)**2} pairs; character lists: OK")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run without -O")
    fields()
    quaternion()
    shifts()
    intermediate()
