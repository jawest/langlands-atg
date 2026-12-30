#!/usr/bin/env python3
"""Finite checks for the paired GSp4 example. Run with Python 3.8+.

Uses integers and finite fields only. The last table evaluates the two
multiplicity formulas in the manuscript. It cannot verify the automorphic
theorems, local Langlands correspondence, modularity or p-adic comparison.
"""
from itertools import combinations, permutations

if not __debug__:
    raise SystemExit("Run without -O so that all assertions execute.")


def points(p):
    """Projective point count, including the point at infinity."""
    return 1 + sum((y*y + y - x**3 + x*x) % p == 0
                   for x in range(p) for y in range(p))


def cubic(x):
    return x**3 - x - 1


def roots(p):
    return [x for x in range(p) if cubic(x) % p == 0]


def squares(p):
    return {x*x % p for x in range(p)}


def multiply(a, b):
    return tuple(tuple(sum(x*y for x, y in zip(row, col)) for col in zip(*b))
                 for row in a)


def scale(c, a):
    return tuple(tuple(c*x for x in row) for row in a)


def transpose(a):
    return tuple(zip(*a))


def compose(s, t):
    return tuple(s[i] for i in t)


def sign(s):
    return (-1)**sum(s[i] > s[j] for i, j in combinations(range(3), 2))


def trace_std(s):
    return sum(i == j for i, j in enumerate(s)) - 1


# y^2 + y = x^3 - x^2
a1, a2, a3, a4, a6 = 0, -1, 1, 0, 0
b2 = a1*a1 + 4*a2
b4 = a1*a3 + 2*a4
b6 = a3*a3 + 4*a6
b8 = a1*a1*a6 + 4*a2*a6 - a1*a3*a4 + a2*a3*a3 - a4*a4
c4, c6 = b2*b2 - 24*b4, -b2**3 + 36*b2*b4 - 216*b6
delta = -b2*b2*b8 - 8*b4**3 - 27*b6*b6 + 9*b2*b4*b6
assert (b2, b4, b6, b8, c4, c6, delta) == (-4, 0, 1, -1, 16, -152, -11)
assert c4 % 11 and (-c6) % 11 == 9 and 9 in squares(11)
counts = {p: points(p) for p in (2, 3, 11, 23)}
assert counts == {2: 5, 3: 5, 11: 11, 23: 25}
# The count at 11 includes the singular point of the reduced cubic.
traces = {p: p + 1 - count for p, count in counts.items()}
assert traces == {2: -2, 3: -1, 11: 1, 23: -1}
assert (traces[2]**2 - 8) % 3 not in squares(3)
print("Curve c4, c6, Delta:", c4, c6, delta)
print("Reduced projective point counts:", counts)
print("p + 1 minus count:", traces)

# Cubic and the finite S3 identities.
assert -4*(-1)**3 - 27*(-1)**2 == -23
assert roots(2) == roots(3) == []
assert roots(11) == [6] and (6*6 - 8) % 11 not in squares(11)
assert all((cubic(x) - (x-6)*(x*x+6*x+2)) % 11 == 0 for x in range(11))
assert roots(23) == [3, 10]
assert all((cubic(x) - (x-3)*(x-10)**2) % 23 == 0 for x in range(23))
group = list(permutations(range(3)))
t, c = (1, 0, 2), (1, 2, 0)
assert {s for s in group if compose(s, t) == compose(t, s)} == {(0, 1, 2), t}
for s in group:
    a, b = trace_std(s), trace_std(compose(s, s))
    assert a == a*sign(s)                       # sigma tensor eta
    assert a*a + b == 2*(1+a)                   # Sym^2 sigma
    assert a*a - b == 2*sign(s)                 # exterior square
assert trace_std(t) == 0 and sign(t) == -1
frobenius_2 = traces[2]*trace_std(c), traces[2]*(1+sign(c))
assert frobenius_2 == (2, -4)
print("Cubic roots:", {p: roots(p) for p in counts})
print("Two geometric Frobenius traces at 2:", frobenius_2)

# Geometric Frobenius, monodromy and the alternating form at 11.
R = ((1, 0, 0, 0), (0, 11, 0, 0), (0, 0, -1, 0), (0, 0, 0, -11))
N = ((0, 1, 0, 0), (0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 0))
J = ((0, 1, 0, 0), (-1, 0, 0, 0), (0, 0, 0, 1), (0, 0, -1, 0))
assert scale(11, multiply(R, N)) == multiply(N, R)
assert multiply(transpose(N), J) == scale(-1, multiply(J, N))
assert multiply(multiply(transpose(R), J), R) == scale(11, J)
assert transpose(J) == scale(-1, J)
assert multiply(multiply(transpose(J), J), R) == R
assert multiply(N, N) == scale(0, N)
assert {j for j, col in enumerate(transpose(N)) if any(col)} == {1, 3}
assert N[0][1]*N[2][3] - N[0][3]*N[2][1] == 1
print("At 11: rank N = 2, N^2 = 0, partition (2,2), multiplier 11")

# Evaluate the classification formulas conditional on the local packet test.
places = ("11", "infinity")
table = [(T, 1, (1 + (-1)**len(T))//2)
         for k in range(3) for T in combinations(places, k)]
assert [row[1:] for row in table] == [(1, 1), (1, 0), (1, 0), (1, 1)]
print("Negative choices | general type | Yoshida")
for T, stable, yoshida in table:
    print(", ".join(T) or "empty", stable, yoshida, sep=" | ")
print("All finite checks passed.")
