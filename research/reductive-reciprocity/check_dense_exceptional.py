"""Exact root-data checks for dense-exceptional-descent.md. Python 3, no packages."""
from collections import Counter, deque
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, product
from math import prod


def cartan(t):
    r = int(t[1])
    a = [[2 * (i == j) for j in range(r)] for i in range(r)]
    for i in range(r - 1):
        a[i][i + 1] = a[i + 1][i] = -1
    # a[i][j] = <simple root j, simple coroot i>.
    if t == "G2":
        a[0][1] = -3
    elif t == "F4":
        a[2][1] = -2
    else:
        a[0][1] = a[1][0] = 0
        a[0][3] = a[3][0] = -1
    return a


def add(u, v, k=1):
    return tuple(x + k * y for x, y in zip(u, v))


def basis(n, i):
    return tuple(int(i == j) for j in range(n))


def labels(a, v):
    return tuple(sum(x*y for x, y in zip(row, v)) for row in a)


def roots(a):
    n = len(a)
    s = {basis(n, i) for i in range(n)}
    q = deque(s)
    while q:
        x = q.popleft()
        for i, c in enumerate(labels(a, x)):
            y = add(x, basis(n, i), -c)
            if y not in s:
                s.add(y)
                q.append(y)
    return s


def check(t, dims):
    a = cartan(t)
    r = len(a)
    rt = roots(a)
    cr = [v for v in roots(list(zip(*a))) if min(v) >= 0]

    def dim(x):
        d = prod(Fraction(sum(c*(1+b) for c, b in zip(v, x)), sum(v)) for v in cr)
        assert d.denominator == 1
        return int(d)

    f = [dim(basis(r, i)) for i in range(r)]
    theta = max(rt, key=sum)
    i, = [i for i, b in enumerate(labels(a, theta)) if b]
    beta = add(theta, basis(r, i), -1)
    assert beta in rt
    lam = labels(a, add(theta, beta))
    n = len(rt) + r
    assert min(lam) >= 0 and dim(labels(a, theta)) == n
    assert dim(lam) == n*(n-3)//2
    assert (min(f), n, dim(lam)) == dims
    print(t, "fundamentals", f, "wedge complement", lam, dim(lam))
    if t != "F4":
        return

    # Weyl character extraction, in fundamental coordinates.
    cols = list(zip(*a))
    rho = (1,)*r
    signs = {rho: 1}
    q = deque([rho])
    while q:
        x = q.popleft()
        for i in range(r):
            y = add(x, cols[i], -x[i])
            if y not in signs:
                signs[y] = -signs[x]
                q.append(y)
            assert signs[y] == -signs[x]
    assert len(signs) == 1152
    z = (0,)*r
    # Short roots are the orbit of simple root 4.
    short = {cols[3]}
    q = deque(short)
    while q:
        x = q.popleft()
        for i in range(r):
            y = add(x, cols[i], -x[i])
            if y not in short:
                short.add(y)
                q.append(y)
    assert len(short) == 24
    v = list(short) + [z, z]
    adj = [labels(a, x) for x in rt] + [z]*4

    def decompose(name, tuples, expected):
        weights = Counter(tuple(map(sum, zip(*u))) for u in tuples)
        found = {}
        for x in weights:
            if min(x) >= 0:
                m = sum(s * weights[add(add(x, rho), y, -1)] for y, s in signs.items())
                if m:
                    found[x] = m
        assert sorted((dim(x), m) for x, m in found.items()) == [(d, 1) for d in expected]
        assert sum(expected) == sum(weights.values())
        print(name, [(x, dim(x)) for x in sorted(found)])

    decompose("Sym2 V", combinations_with_replacement(v, 2), [1, 26, 324])
    decompose("Sym3 V", combinations_with_replacement(v, 3), [1, 26, 273, 324, 2652])
    decompose("Alt2 V", combinations(v, 2), [52, 273])
    decompose("Alt2 A", combinations(adj, 2), [52, 1274])
    decompose("V x A", product(v, adj), [26, 273, 1053])


if __name__ == "__main__":
    for group, values in {"G2": (7, 14, 77), "F4": (26, 52, 1274),
                          "E6": (27, 78, 2925), "E7": (56, 133, 8645),
                          "E8": (248, 248, 30380)}.items():
        check(group, values)
