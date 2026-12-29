from collections import Counter
from fractions import Fraction
from itertools import product, combinations

def spectrum_scan(n, target):
    hits = Counter()
    total = 0
    for a in product(range(n), repeat=4):
        for h in (0, n):
            if (sum(a) + h) % 2:
                continue
            total += 1

            weights = [0, 0]
            weights += [s*x for x in a for s in (-1, 1)]
            weights += [
                (h + sum(s*x for s, x in zip(signs, a))) // 2
                for signs in product((-1, 1), repeat=4)
            ]
            m = Counter(x % n for x in weights)
            if tuple(m[i] for i in range(n)) != target:
                continue

            m[0] += 2
            for i, j in combinations(range(4), 2):
                for s, t in product((-1, 1), repeat=2):
                    m[(s*a[i] + t*a[j]) % n] += 1

            adj = tuple(m[i] for i in range(n))
            assert sum(adj) == 52
            hits[adj] += 1

    assert total == n**4
    return hits

minimal = {
    5: (6, 5, 5, 5, 5),
    12: (2, 2, 3, 2, 2, 2, 2, 2, 2, 2, 3, 2),
    13: (2,) * 13,
}

expected = {
    5: ((12, 10, 10, 10, 10), 144),
    12: ((6, 4, 3, 6, 4, 4, 4, 4, 4, 6, 3, 4), 576),
    13: ((4,) * 13, 1152),
}

for n, target in minimal.items():
    result = spectrum_scan(n, target)
    adj, count = expected[n]
    assert result == Counter({adj: count})
    print(n, result)

# Exact trace for eigenvalues among twelfth roots.
# Reduce modulo Phi_12(X) = X^4 - X^2 + 1.
def trace12(mult, k):
    poly = [0] * 12
    for j, coefficient in enumerate(mult):
        poly[j*k % 12] += coefficient
    for j in range(11, 3, -1):
        poly[j-2] += poly[j]
        poly[j-4] -= poly[j]
        poly[j] = 0
    assert not any(poly[1:])
    return poly[0]

def trace_prime(mult):
    assert len(set(mult[1:])) == 1
    return mult[0] - mult[1]

sizes = {
    1: 1, 2: 325, 3: 650, 4: 650,
    5: 624, 6: 650, 12: 1300, 13: 3600,
}
assert sum(sizes.values()) == 7800

chi = {
    1: 26, 2: 2, 3: -1, 4: -2,
    5: 1, 6: -1, 12: 1, 13: 0,
}

from math import gcd

def power_trace(order, k):
    return chi[order // gcd(order, k)]

def average(f):
    return sum(Fraction(size * f(order), 7800)
               for order, size in sizes.items())

assert average(lambda n: chi[n]**2) == 1
assert average(lambda n: power_trace(n, 2)) == 1
assert average(lambda n: Fraction(
    chi[n]**3 + 3*chi[n]*power_trace(n, 2)
    + 2*power_trace(n, 3), 6)) == 2

psi = {1: 52}
for n in (2, 3, 4, 6, 12):
    psi[n] = trace12(expected[12][0], 12 // n)
for n in (5, 13):
    psi[n] = trace_prime(expected[n][0])

assert psi == {
    1: 52, 2: -4, 3: 7, 4: 4,
    5: 2, 6: -1, 12: 1, 13: 0,
}
assert average(lambda n: psi[n]) == 1
print("Verified. Forced adjoint invariant dimension = 1.")
