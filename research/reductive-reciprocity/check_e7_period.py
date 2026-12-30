"""Exact E7 root, transfer and weight checks. Run with Python 3.9+."""
from itertools import combinations, product
from math import prod

# Twice the eight Euclidean coordinates, last two opposite.
def dot(x, y):
    a = sum(i*j for i, j in zip(x, y))
    assert a % 4 == 0
    return a // 4

def reflect(x, a):
    k = dot(x, a)
    return tuple(i-k*j for i, j in zip(x, a))

def sub(x, y):
    return tuple(i-j for i, j in zip(x, y))

def in_R(x):
    return all(i % 2 == 0 for i in x) and sum(x[:6]) % 4 == 0

beta = (0,)*6 + (2, -2)
alpha = (-1,)*5 + (1, 1, -1)
def in_Q(x):
    return in_R(x) or in_R(sub(x, alpha))

D = [tuple(2*(int(i == j)+sign*int(i == k)) for i in range(8))
     for j, k in combinations(range(6), 2) for sign in (1, -1)]
half = [x+(1,-1) for x in product((-1,1), repeat=6) if prod(x) == -1]
pos = D + [beta] + half
roots = pos + [tuple(-i for i in a) for a in pos]
assert len(set(roots)) == 126
assert all(dot(a,a) == 2 and in_Q(a) for a in roots)
assert all(reflect(x,a) in roots for x in roots for a in pos)
assert all(sum(dot(a,b) % 2 == 0 for b in roots) == 62 for a in pos)
assert len({tuple(dot(a,b)%2 for b in pos) for a in pos}) == 63

def rho(R):
    totals = [sum(col) for col in zip(*R)]
    assert all(i%2 == 0 for i in totals)
    return tuple(i//2 for i in totals)

G = rho(pos)
H = rho(D+[beta])
assert G == (10,8,6,4,2,0,17,-17)
assert dot(G,alpha) == 1 and in_R(sub(G,H)) and not in_Q(G)
assert sum(dot(G,a)%2 == 0 for a in roots) == 56
assert sum(dot(sub(G,alpha),a)%2 == 0 for a in roots) == 56
keep = [a for a in pos if dot(a,alpha)%2]
assert len(keep) == 32 and beta in keep

def carry(x, a):
    # Carry the line of a to beta, by a path of at most two reflections.
    if a == beta:
        return x
    if dot(a,beta) == 0:
        b = next(b for b in half if abs(dot(a,b)) == 1)
        if dot(a,b) < 0:
            a = tuple(-i for i in a)
        x = reflect(x, sub(a,b))
        a = b
    assert dot(a,beta) == 1
    return reflect(x, sub(a,beta))

pairs = [(28,22), (40,30), (54,36)]
t = sorted([v for A,B in pairs for v in (A+B-2,A-B)],reverse=True)
L = tuple(t)+(161,-161)
assert in_R(sub(L,H)) and in_Q(sub(L,G))
assert min(dot(L,a) for a in pos) >= 2
assert dot(L,alpha) > 0
rows = []
for a in keep:
    assert abs(dot(carry(a,a),beta)) == 2
    v = carry(L,a)
    assert in_Q(sub(v,H))
    assert in_R(sub(v,H)) == (dot(L,a)%2 == 1)
    if in_R(sub(v,H)):
        y = sorted([abs(i)//2 for i in v[:6]],reverse=True)
        assert y[-1] > 0 and min(i-j for i,j in zip(y,y[1:])) >= 2
        if prod(v[:6]) < 0:
            y[-1] *= -1
        rows.append(tuple(y)+(abs(v[6]),))
assert len(rows) == len(set(rows))
print("survive, compatible, incompatible",len(keep),len(rows),len(keep)-len(rows))
print("oriented D6 last coordinates", [r[5] for r in rows])
assert tuple(ti//2 for ti in L[:6])+(L[6],) in rows
print("source", tuple(ti//2 for ti in L[:6])+(L[6],))
