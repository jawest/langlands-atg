"""Exact finite replay for SO4-NONSPLIT-MULTIPLICITY.md. Python 3.8 or later."""
from collections import Counter
from itertools import product
from math import isqrt

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def arithmetic(p, i, h, x, y, n, roots, generator, value):
    assert all(p % j for j in range(2, isqrt(p) + 1))
    assert i*i % p == p-1 and h*h % p == 17
    assert x*x % p == (1 + 4*i) % p and y*y % p == (1 - 4*i) % p
    assert x*y % p == h
    targets = (-1, 4+h, (5+h)//2, (5-h)//2, h)
    assert tuple(pow(t, n, p) for t in roots) == tuple(a % p for a in targets)
    assert (p-1) % n == 0 and pow(generator, (p-1)//n, p) == value
    assert pow(value, n, p) == 1 and all(pow(value, k, p) != 1 for k in range(1, n))
    print(f"q={p} passes the splitting and order-{n} residue tests.")


arithmetic(16673, 1954, 1033, 2174, 4487, 4, (3938, 4562, 340, 2905, 6071), 3, 1954)
assert 145**2 - 17*16**2 == 16673 and 145 + 16*1033 == 16673
assert (145 - 16*1033) % 16673 == 290 and pow(290, 4168, 16673) == 1
arithmetic(23473, 2915, 9767, 8531, 8019, 3, (2771, 2360, 2389, 980, 6291), 5, 2770)

# Matrices are stored by rows. Each pair (a,b) means J^a P^b.
I, J, P = (1, 0, 0, 1), (0, -1, 1, 0), (0, 1, 1, 0)
one = (0, 0, 0, 0)


def mm(x, y):
    a, b, c, d = x
    e, f, g, k = y
    return (a*e+b*g, a*f+b*k, c*e+d*g, c*f+d*k)


def det(x):
    a, b, c, d = x
    return a*d - b*c


def block(a, b):
    x = P if b else I
    for _ in range(a):
        x = mm(J, x)
    return x


def mul(x, y):
    a, b, c, d = x
    e, f, g, k = y
    return ((a+(-1)**b*e) % 4, b^f, (c+(-1)**d*g) % 4, d^k)


D = set(product(range(4), range(2), range(4), range(2)))
G = frozenset(x for x in D if x[3] == x[0] % 2)
L = frozenset(x for x in G if x[1] == x[2] % 2)
R = {x: (block(*x[:2]), block(*x[2:])) for x in D}
assert len(set(R.values())) == 64 and len(G) == 32 and len(L) == 16
assert all(R[mul(x,y)] == tuple(map(mm, R[x], R[y])) for x in D for y in D)
assert det(P)*det(J) == -1
for a, b, c, d in {M for pair in R.values() for M in pair}:
    assert mm((a,c,b,d), (a,b,c,d)) == I
for x in G:
    a, b, c, d = x
    assert tuple(map(det, R[x])) == ((-1)**b, (-1)**d)
    for T, A in zip((P,J), R[x]):
        assert mm(T, A) == tuple((-1)**a * z for z in mm(A, T))


def generate(gens):
    found, pending = {one}, [one]
    while pending:
        x = pending.pop()
        for y in gens:
            z = mul(x, y)
            if z not in found:
                found.add(z)
                pending.append(z)
    return frozenset(found)


def subgroups(group):
    trivial = frozenset([one])
    found, pending = {trivial}, [trivial]
    while pending:
        H = pending.pop()
        for x in group - H:
            K = generate(H | {x})
            if K not in found:
                found.add(K)
                pending.append(K)
    return found


def pf(A, B):
    u, v = (x[1]-x[2]+y[1]-y[2] for x, y in zip(A, B))
    return u*v


def twist(x):
    return tuple(tuple((-1)**x[0]*v for v in B) for B in R[x])


def check(group, y):
    x = (1, 0, 0, 1)
    assert x in group and y in group
    assert len({u[:2] for u in group}) == len({u[2:] for u in group}) == 8
    assert (pf(R[x], R[y]), pf(twist(x), twist(y))) == (4, -4)
    subs = subgroups(group)
    assert group in subs and all(H <= group for H in subs)
    bad = Counter()
    for H in subs:
        left = [u for u in H if u[0] % 2 and not u[1]]
        right = [u for u in H if u[2] % 2 and not u[3]]
        if left and right:
            u, v = left[0], right[0]
            assert abs(pf(R[u], R[v])) == 4
            assert pf(twist(u), twist(v)) == -pf(R[u], R[v])
            bad[len(H)] += 1
        else:
            assert any(t[1] != t[3] and all(mul(t,u) == mul(u,t) for u in H)
                       for t in D)
    kernels = {H for H in subs if H == group or 2*len(H) == len(group)}

    def selftwists(j):
        support = {u for u in group if R[u][j][0]+R[u][j][3]}
        return {H for H in kernels if support <= H}

    A, B = selftwists(0), selftwists(1)
    counts = dict(sorted(Counter(map(len, subs)).items()))
    print(f"Order {len(group)}, subgroups by order {counts}, failures {dict(bad)}.")
    assert all(pf(R[u], R[one]) == 0 for u in group)
    if group == G:
        assert counts == {1:1, 2:15, 4:27, 8:23, 16:7, 32:1}
    return len(subs), dict(bad), len(kernels), len(A), len(B), len(A & B)


g, h32, h16 = (1,0,0,1), (0,0,1,0), (0,1,1,0)
assert generate([g, h32, (0,1,0,0)]) == G
assert len(generate([g, h32])) == 16 and generate([g, h16]) == L
assert check(G, h32) == (74, {16:3, 32:1}, 8, 4, 4, 2)
assert check(L, h16) == (23, {16:1}, 4, 4, 4, 4)
print("Finite checks passed.")
