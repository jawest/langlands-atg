#!/usr/bin/env python3
"""Pure Python replay for unitary-lengths.md. Optional arguments are inert primes.
No downloaded tables. Twisted signs and packet descriptions are inputs.
"""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, permutations
from math import prod, isqrt
from sys import argv


def check(ok, reason):
    if not ok:
        raise ValueError(reason)


def length(w):
    return sum(a > b for a, b in combinations(w, 2))


def le(x, y):
    return all(all(a <= b for a, b in zip(sorted(x[:k]), sorted(y[:k])))
               for k in range(1, len(x)+1))


def right(x, i):
    return x[:i] + (x[i+1], x[i]) + x[i+2:]


def theta(w):
    n = len(w)
    return tuple(n-w.index(n-i) for i in range(n))


def segs(w):
    # Doubled endpoints. The entries of w are one-based.
    return [(2*i-len(w), 2*j-len(w)) for i, j in enumerate(w)]


def add(p, r, shift, factor=1):
    out = list(p)+[0]*max(0, len(r)+shift-len(p))
    for j, v in enumerate(r):
        out[j+shift] += factor*v
    while out and out[-1] == 0:
        out.pop()
    return tuple(out)


@lru_cache(None)
def group(n):
    return tuple(permutations(range(1, n+1)))


@lru_cache(None)
def kl(x, y, last=False):
    """Right-descent recurrence. Coefficients are constant first, () is zero."""
    if not le(x, y):
        return ()
    if x == y:
        return (1,)
    ds = [i for i in range(len(y)-1) if y[i] > y[i+1]]
    i = ds[-1 if last else 0]
    ys, xs = right(y, i), right(x, i)
    c = int(length(xs) < length(x))
    p = add((), kl(xs, ys, last), 1-c)
    p = add(p, kl(x, ys, last), c)
    for z in group(len(y)):
        gap = length(ys)-length(z)
        if (gap <= 0 or gap % 2 == 0 or z[i] < z[i+1]
                or not le(x, z) or not le(z, ys)):
            continue
        a, j = kl(z, ys, last), (gap-1)//2
        if j < len(a) and a[j]:
            p = add(p, kl(x, z, last), (gap+1)//2, -a[j])
    check(p and p[0] == 1 and all(v >= 0 for v in p)
          and 2*(len(p)-1) < length(y)-length(x), (x, y, p))
    return p


def name(w):
    return ''.join(map(str, w))


def gl(n):
    ws = [w for w in group(n) if all(a <= b+2 for a, b in segs(w))]
    fixed = [w for w in ws if w == theta(w)]
    check(all(theta(w) in ws and theta(theta(w)) == w for w in ws), n)
    for x in ws:
        for y in ws:
            check(kl(x, y) == kl(x, y, True) == kl(theta(x), theta(y)), (x, y))
    extra = {(name(x), name(y)): kl(x, y) for x in ws for y in ws
             if len(kl(x, y)) > 1}
    mat = [[sum(kl(x, y)) for y in fixed] for x in fixed]
    if n == 3:
        labels = '123 231 312 321'
        rows = '1111 0101 0011 0001'
        signs, counts = [1, -1, -1, 1], (6, 6)
        edges = [(1, 0), (2, 0), (3, 1), (3, 2)]
        check(not extra, extra)
    else:
        labels = '1234 1324 2143 3412 4123 4312'
        rows = '111211 010211 001111 000101 000011 000001'
        signs, counts = [1, -1, -1, 1, 1, -1], (18, 19)
        edges = [(1, 0), (2, 0), (3, 2), (4, 2), (4, 1)]
        check(extra == {(x, '3412'): (1, 1) for x in ('1234', '1324')}, extra)
        check([name(y) for y in ws if kl(fixed[4], y)] ==
              ['4123', '4132', '4213', '4312'], 'support of E prime')
    check([name(w) for w in fixed] == labels.split(), fixed)
    check(mat == [list(map(int, s)) for s in rows.split()], mat)
    check((len(ws), sum(sum(kl(ws[0], w)) for w in ws)) == counts, n)
    for i, j in edges:
        check(sum(kl(fixed[j], fixed[i])) == 1, (i, j, 'cosocle'))
        check(all(sum(kl(fixed[i], y)) <= sum(kl(fixed[j], y))
                  for y in ws), (i, j, 'support'))
    result = [sum(a*b for a, b in zip(signs, col)) for col in zip(*mat)]
    check(result == [1]+[0]*(len(fixed)-1), result)
    print('b =', n, 'distinct and length =', counts, 'fixed =', labels)
    print('  KL rows at 1:', rows, 'nonconstant polynomials:', extra)
    print('  conditional cancellation:', result)
    for w in fixed:
        blocks = sorted([((b-a)//2+1, (a+b)//2) for a, b in segs(w) if a <= b],
                        key=lambda t: (-t[1], -t[0]))
        print(' ', name(w), '(length, twice center)', blocks)


def mul(a, b):
    return [[sum(x*y for x, y in zip(r, c)) for c in zip(*b)] for r in a]


def rank(a):
    a = [list(map(Q, r)) for r in a]
    i = 0
    for j in range(len(a[0])):
        pivot = next((k for k in range(i, len(a)) if a[k][j]), None)
        if pivot is None:
            continue
        a[i], a[pivot] = a[pivot], a[i]
        a[i] = [x/a[i][j] for x in a[i]]
        for k in range(i+1, len(a)):
            a[k] = [x-a[k][j]*y for x, y in zip(a[k], a[i])]
        i += 1
    return i


def wd(blocks, expected):
    # Blocks are (Deligne length, twice center). Frob weights are in
    # powers of q^(1/2), suppressing the common character.
    n = sum(d for d, t in blocks)
    nn = [[0]*n for _ in range(n)]
    exps = []
    for d, t in blocks:
        start = len(exps)
        for j in range(d):
            exps.append(-t-(d-1)+2*j)
            if j:
                nn[start+j-1][start+j] = 1
    check(all(exps[j]-exps[i] == 2 for i in range(n) for j in range(n)
              if nn[i][j]), 'WD relation')
    power, ranks = nn, []
    for k in range(1, 5):
        ranks.append(rank(power))
        check(ranks[-1] == sum(max(d-k, 0) for d, t in blocks), k)
        power = mul(power, nn)
    check(ranks == expected, (blocks, ranks))
    print('  partition', sorted((d for d, t in blocks), reverse=True),
          'doubled exponents', sorted(exps), 'ranks', ranks)
    return Counter(exps)


def monodromy():
    print('b=3, evaluated/second ordinary, first ordinary')
    e3 = wd([(2, j) for j in (2, 0, -2)], [3, 0, 0, 0])
    check(e3 == wd([(4, 0), (2, 0)], [4, 2, 1, 0]), 3)
    print('b=4, evaluated, common ordinary, diagonal')
    e4 = wd([(2, j) for j in (3, 1, -1, -3)], [4, 0, 0, 0])
    check(e4 == wd([(2, 3), (3, 0), (1, 0), (2, -3)], [4, 1, 0, 0]), 4)
    check(e4 == wd([(5, 0), (3, 0)], [6, 4, 2, 1]), 'diagonal')
    check(e4 == Counter([-4, -2, -2, 0, 0, 2, 2, 4]), e4)


def symbol(a, p):
    t = pow(a, (p-1)//2, p)
    return -1 if t == p-1 else t


def arithmetic(primes):
    m = len(primes)
    check(m >= 2 and m % 2 == 0 and len(set(primes)) == m
          and {3, 5}.issubset(primes), 'use distinct primes including 3 and 5, even count')
    for p in primes:
        check(p > 2 and p != 7 and all(p % i for i in range(2, isqrt(p)+1))
              and symbol(-7, p) == symbol(p, 7) == -1, (p, 'must be odd and inert'))
    M = prod(primes)
    roots = [r for r in range(7) if (r*r-M) % 7 == 0]
    check((-7) % 8 == 1 and len(roots) == 2 and all(2*r % 7 for r in roots), '2,7')
    # Greg Martin, Thm 1, squarefree, weight 6, trivial character.
    e2 = prod(symbol(-4, p)-1 for p in primes)
    e3 = prod(symbol(-3, p)-1 for p in primes)
    dim = Q(5, 12)*prod(p-1 for p in primes)-Q(1, 4)*e2+Q(1, 3)*e3
    check(e2 == 0 and e3 >= 0 and dim.denominator == 1 and dim > 0, dim)
    if M == 15:
        check((e3, dim) == (2, 4), 'level 15')
    lam = sorted([k+j for k in (4, -6) for j in (3, 1, -1, -3)], reverse=True)
    highest = [x-y for x, y in zip(lam, range(7, -8, -2))]
    check(lam == [7, 5, 3, 1, -3, -5, -7, -9] and highest == [0]*4+[-2]*4,
          'compact weight')
    print('M =', M, 'roots mod 7 =', roots, 'new dimension =', dim,
          'conditional fibre size =', 2**m)
    print('2*lambda =', lam, 'highest weight =', [x//2 for x in highest])


if __name__ == '__main__':
    gl(3)
    gl(4)
    monodromy()
    arithmetic([3, 5])
    arithmetic([3, 5, 13, 17])
    if len(argv) > 1:
        arithmetic(list(map(int, argv[1:])))
    print('PASS. Finite checks only, with twisted signs and packet descriptions supplied.')
