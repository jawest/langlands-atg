"""Exact elementary certificates for both short-root manuscripts. Python 3.8+."""
from fractions import Fraction as Q
from math import isqrt
from itertools import product

if not __debug__:
    raise RuntimeError("Run without -O so that all checks execute.")


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def curve(x, y):
    return y*y - 76*x*y - 77*y - x*x*x + 77*x*x


b = 77
p = b*b - 11*b - 1
assert p == 5081 and prime(p)
b2, b4, b6 = (1-b)**2 - 4*b, b*(b-1), b*b
c4 = b2*b2 - 24*b4
c6 = -b2**3 + 36*b2*b4 - 216*b6
delta = b**5*p
assert c4**3 - c6*c6 == 1728*delta
assert (c4, c6, delta) == (29758576, -162337189400, 13753170301717)
M = 7*11*p
assert M == 391237
for t, r, w in [(7, 1, 1), (11, 1, 1), (p, 2358, 4240)]:
    assert c4 % t == w
    assert [x for x in range(t) if (x*x+c6) % t == 0] == [r, t-r]
    assert t % 17 != 1 and t*t % 17 not in (1, 16)
powers = [pow(x, 16, 289) for x in (7, 11, p, M)]
assert powers == [52, 154, 18, 222]
assert [((1-x)//17) % 17 for x in powers] == [14, 8, 16, 4]

# Direct affine point counts at small primes, including 2 and singular cubics.
# A histogram of square residues counts the same affine y values for odd p.
def trace(t):
    if t <= 43:
        return t - sum(curve(x, y) % t == 0 for x in range(t) for y in range(t))
    roots = [0]*t
    for y in range(t):
        roots[y*y % t] += 1
    return t - sum(roots[((76*x+77)**2 + 4*x*x*(x-77)) % t] for x in range(t))


L = 1000
a = [1]*(L+1)
for t in range(2, L+1):
    if not prime(t):
        continue
    at = trace(t)
    assert at*at <= 4*t
    prev, cur, power = 1, at, t
    while power <= L:
        for j in range(1, L//power+1):
            if j % t:
                a[j*power] *= cur
        prev, cur = cur, at*cur - (t*prev if M % t else 0)
        power *= t
assert a[1:11] == [1, -2, -1, 2, -4, 2, 1, 0, -2, 8]
assert a[17] == 3 and delta % 17 == 1
D = 10**9
u, s = D, 0
for i in range(1, L+1):
    u = 99*u//100
    s += a[i]*u//i
assert (s, u) == (289413985, 43123)

# Machin's formula with alternating rational bounds for arctan.
def atan_bound(d, n):
    return sum(Q((-1)**j, (2*j+1)*d**(2*j+1)) for j in range(n))


lo = 16*atan_bound(5, 8) - 4*atan_bound(239, 5)
hi = 16*atan_bound(5, 9) - 4*atan_bound(239, 4)
assert Q("3.14159") < lo < hi < Q("3.14160")
assert Q("625.48")**2 < M < Q("625.50")**2
x, y = 2*lo/Q("625.50"), 2*hi/Q("625.48")
q0, q1 = Q("0.99"), Q("0.990006")
assert q0 < 1-y+y*y/2-y**3/6 < 1-x+x*x/2 < q1
assert Q(L*201, D) < Q("0.00021")
assert 200*q0**1001 < Q("0.00855")
assert 2*(q1-q0)/((1-q1)*(1-q0)) < Q("0.121")
bound = 2*(Q(s, D)-Q("0.00021")-Q("0.00855")-Q("0.121"))
assert bound == Q("0.31930797")

# Special-fibre regularity and the unit cube control.
x, y = 1986, 1832
assert curve(x, y) % p == 0 and curve(x, y)//p % p == 3867
assert (-76*y-3*x*x+154*x) % p == (2*y-76*x-77) % p == 0
assert p % 17 == 15
assert len({pow(i, 3, 17) for i in range(1, 17)}) == 16
assert all(3*i*i % 17 for i in range(1, 17))

# 0 positive quotient, 1 positive alternative, 2 negative quotient.
allowed = {v for v in product(range(3), repeat=4) if v.count(2) % 2 == 0}
first = {v for v in allowed if 2 not in v and 1 in v[:3]}
extra = {v for v in allowed if v[0] in (1, 2) and v[1] in (1, 2)
         and 2 in v[:2] and v[2] != 2}
assert (len(allowed), len(first), len(extra)) == (41, 14, 8)
assert first.isdisjoint(extra) and (0, 0, 0, 0) in allowed
print("PASS | 41 sign-compatible tensors | 14 primary | 8 additional")
print("Mellin sum numerator", s, "| final power numerator", u, "| L(E,1) >", bound)
print("PASS | primes, reduction, Kummer logs, node at 5081, unit cubes mod 17")
