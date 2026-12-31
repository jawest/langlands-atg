"""Finite controls for BIQUADRATIC-FULL-SPECTRUM.md. Run with Python 3.9+."""
from collections import Counter
from itertools import product
from math import isqrt


def prime(n):
    return n > 1 and all(n % a for a in range(2, isqrt(n) + 1))


def conductor_tests():
    assert prime(11) and prime(241)
    assert (11-1) % 5 == (241-1) % 5 == 0
    assert pow(241, 2, 11) == pow(11, 48, 241) == 1
    print("degree-five subfields, conductors 11 and 241: cross-split")


def repeated(p):
    # Nonidentity translations give all p intermediate descents.
    # A local correction can permute the entire line even if entries coincide.
    F = range(p)
    for e, f in product(range(1, p), repeat=2):
        good = set()
        for j in F:
            line = [(i*(e-j*f)) % p for i in F]
            if len(set(line)) == p:
                good.add(j)
                for modulus in (1, p):
                    original = Counter(a % modulus for a in F)
                    for t in F:
                        assert Counter((a+t) % modulus for a in line) == original
        assert good == set(F) - {e*pow(f, -1, p) % p}

    # Model two different irreducible quotient-twist orbits. Restriction
    # forgets the second coordinate. It is injective on invariant multisets.
    universe = list(product(range(2), F))
    assert universe[0] != universe[1] and universe[0][0] == universe[1][0]
    seen = {}
    for a, b in product(range(4), repeat=2):
        original = Counter({(k, i): (a, b)[k] for k, i in universe if (a, b)[k]})
        restriction = tuple(sum(original[k, i] for i in F) for k in range(2))
        assert restriction not in seen
        seen[restriction] = original
        induced = Counter({(k, i): restriction[k] for k, i in universe if restriction[k]})
        assert induced == Counter({k: p*v for k, v in original.items()})

    # Signs of regular permutations and determinant exponents modulo
    # a formal independent scalar character (use integer exponents).
    for r in (1, 2, 3, 6):
        k = p*r
        assert ((p-1)*k) % 2 == 0
        assert p*(-r)+k == 0
        for j in F:
            assert -(p*k)*j == -(p*p*r)*j


def cochains(p):
    # Central term in (6). Verify conjugation and both transfer cases.
    def mul(g, h):
        d, e, y = g
        a, b, z = h
        return (d+a) % p, (e+b) % p, (y+z+d*b) % p

    def inv(g):
        d, e, y = g
        return -d % p, -e % p, (d*e-y) % p

    for g in product(range(p), repeat=3):
        power = (0, 0, 0)
        for _ in range(p):
            power = mul(power, g)
        assert power == (0, 0, 0)
        if g[0] == 0:
            conjugates = []
            for i in range(p):
                t = (i, 0, 0)
                u = mul(mul(t, g), inv(t))
                assert u == (0, g[1], (g[2]+i*g[1]) % p)
                conjugates.append(u[2])
            assert sum(conjugates) % p == 0
    for a, b in product(range(p), repeat=2):
        c = lambda n: n*(n-1)//2 % p
        assert c((a+b) % p) == (c(a)+c(b)+a*b) % p


def columns(p, H, factors=((0, 0),)):
    # Characters are triples (inertia mod <h>, h exponent, x exponent).
    # The first coordinate marks disjoint inertia cosets for larger rank.
    def shifted(b):
        return Counter((tag, h, (u+i*j-i*b+t) % p)
                       for j, (h, u) in enumerate(H) for i in range(p)
                       for tag, t in factors)

    base = shifted(0)
    translations = [Counter({(tag, h, (u+a) % p): n
                             for (tag, h, u), n in base.items()})
                    for a in range(p)]
    return {b for b in range(p) if shifted(b) in translations}


def subsets(p, ranks):
    F = range(p)
    found = set()
    for tail in product((False, True), repeat=p-1):
        target = {0} | {j for j, flag in enumerate(tail, 1) if flag}
        H = [(int(j not in target), (j*j+3*j) % p) for j in F]
        for r in ranks:
            # Paired opposite inertia classes with one zero when r is odd.
            factors = [(2*i-r+1, (i*i+1) % p) for i in range(r)]
            assert columns(p, H, factors) == target
        found.add(len(target))
    assert found == set(range(1, p+1))
    if p == 3:
        for H in product(list(product(F, repeat=2)), repeat=p):
            assert columns(p, H) == {b for b in F if H[b][0] == H[0][0]}
    print(f"p={p}: all {2**(p-1)} subsets containing 0 at rank multipliers {ranks}")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    conductor_tests()
    for p in (2, 3, 5, 7, 11):
        repeated(p)
        if p > 2:
            cochains(p)
            subsets(p, [1, 2, 3, 5] if p <= 7 else [1, 2])
    for size in (2, 3):
        H = [(int(j >= size), 0) for j in range(5)]
        assert columns(5, H) == set(range(size))
        print("rank 25, passing shifts", sorted(columns(5, H)))
