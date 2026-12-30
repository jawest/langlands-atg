"""Exact local checks for outer-e6-cuspidal-occurrence.md and split §4."""
from itertools import product, combinations
from fractions import Fraction
from math import prod, gcd, isqrt

from check_split_e6_occurrence import (
    C, I, beta, chars, dot, index, lines, matching, mul, pairings, ref, roots, w
)


def prime(p):
    return p > 1 and all(p % i for i in range(2, isqrt(p) + 1))


def bilinear(x, y):
    return dot(x, [dot(row, y) for row in C])


def flag_count(degrees, p):
    return prod((p**d - 1) // (p - 1) for d in degrees)


# Split. The nonzero cohomology classes have vertices at half roots.
for x in matching:
    assert w(x) == mul(-1, x)
    assert sum(bilinear(x, a) % 2 == 0 for a in roots) == 32
for a, b in combinations(matching + [(0,)*6], 2):
    assert any((bilinear(a, t)-bilinear(b, t)) % 2 for t in I)

p = 101
assert prime(p) and gcd(p, 51840) == 1
assert (p**3+1, p**2-p+1, (p+1)//2) == (1030302, 10101, 51)
assert pow(p, 3, p**3+1) == p**3
volume = Fraction(flag_count([2, 3, 4, 5, 6, 2], p),
                  flag_count([2, 5, 6, 8, 9, 12], p))
assert 0 < volume < 1
for j in range(4):
    corrected = raw = 0
    for chi in chars:
        v = volume if any(chi) else Fraction(1)
        sign = 1 if chi[j] == chi[index] else -1
        corrected += sign * v / (4 * v)
        raw += sign * v / 4
    assert corrected == int(j == index)
    assert raw == (1+3*volume if j == index else 1-volume)/4
print("split common Haar: corrected [one selected], raw [all four survive]")

# Pinned path in 1-based labels.
root = I[5]
theta = (4, 3, 2, 1, 0, 5)
for step in [(3,), (2, 4), (1, 5), (3,), (2, 4), (3,), (6,)]:
    assert sorted(theta[j-1]+1 for j in step) == list(step)
    assert all(C[i-1][j-1] == 0 for i, j in combinations(step, 2))
    for j in step:
        root = ref(root, j-1)
assert root == beta

# Inert projection. Characters are indexed by Q/2Q, primal points by P/2P.
bits = list(product(range(2), repeat=6))
kept = []
for x in bits:
    total = sum((-1)**((dot(b, beta)+dot(b, x)) % 2) for b in bits)
    assert total in (0, 64)
    if total:
        kept.append(x)
assert kept == [tuple(j % 2 for j in beta)]
assert len({tuple(j % 2 for j in x) for x in lines}) == 36
q, p = 131, 97
assert prime(q) and prime(p) and (q % 12, p % 12) == (11, 1)
assert all(a % (q+1) for a in pairings([1, 2, 4, -1, -2, -4], 15))

# Split auxiliary place. Undo the beta reflection in w.
def cycle(x):
    return tuple(i+x[5]*j for i, j in zip(w(x), beta))


fixed = [x for x in lines if cycle(x) in (x, mul(-1, x))]
assert fixed == [mul(-1, beta)]
m = p**3 + 1
entries = [pow(p, j, m) for j in range(6)]
assert len(set(entries)) == 6 and pow(p, 6, m) == 1 and sum(entries) % m == 0
assert all(sum(a) % m for a in combinations(entries, 3))
assert all(2*z % 6 != 3 for z in range(6))  # z^2 = -1 impossible in mu_6
assert {(2*z + sign) % 6 for z in range(6) for sign in (0, 3)} == set(range(6))
print("outer pinning, inert Fourier support, split matching lines:", root, len(kept), len(fixed))

# Unit identities expressed as powers of zeta_12.
assert (q+1) % 12 == 0 and (2*15) % (q+1) != 0
assert {i % 12 for i in range(q+1) if gcd(i, q+1) == 1} == {1, 5, 7, 11}
k = 1  # modulo 12
assert (6*11*k + 2*15) % 12 == 0
assert (-3*11*k + 7*15) % 12 == 0
print("unit relations, sign quotient and 20 triple sums pass")
