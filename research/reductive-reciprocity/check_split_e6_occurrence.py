"""Root, elliptic torus and transfer checks, in the simple root basis of Q(E6)."""
from itertools import combinations, permutations, product
from fractions import Fraction as F
from math import prod

n = 6
I = [tuple(int(i == j) for i in range(n)) for j in range(n)]
# A5 chain with the last node attached at the third.
edges = [(i,i+1) for i in range(4)] + [(2,5)]
C = [[2*int(i == j)-int(tuple(sorted((i,j))) in edges)
      for j in range(n)] for i in range(n)]

def det(A):
    return sum((-1)**sum(a>b for i,a in enumerate(p) for b in p[i+1:]) *
               prod(A[i][j] for i,j in enumerate(p)) for p in permutations(range(n)))

def dot(x,y):
    return sum(i*j for i,j in zip(x,y))

def sub(x,y):
    return tuple(i-j for i,j in zip(x,y))

def mul(a,x):
    return tuple(a*i for i in x)

def ref(x,i):
    return sub(x,mul(dot(C[i],x),I[i]))

def w(x):
    for i in reversed(range(5)):
        x = ref(x,i)
    # reflection in beta pairs with the last simple coordinate
    return sub(x,mul(x[5],beta))

beta = (1,2,3,2,1,2)
assert det(C) == 3 and tuple(dot(row,beta) for row in C) == I[5]
roots = set(I)
while True:
    old = len(roots)
    roots.update({ref(x,i) for x in roots for i in range(n)})
    if len(roots) == old:
        break
assert len(roots) == 72 and beta in roots
centralizer = {x for x in roots if x[5]%2 == 0}
assert len(centralizer) == 32
assert abs(det([sub(w(x),x) for x in I])) == 12

# Exponentials x mod Q fixed by w. The inverse of w-1 has denominator dividing 12.
def solve(A,b):
    M = [list(map(F,row))+[F(t)] for row,t in zip(A,b)]
    for i in range(n):
        j = next(j for j in range(i,n) if M[j][i])
        M[i],M[j] = M[j],M[i]
        M[i] = list(mul(1/M[i][i], M[i]))
        for j in range(n):
            if i != j:
                M[j] = list(sub(M[j],mul(M[j][i],M[i])))
    return tuple(row[-1] for row in M)

def mod(x):
    return tuple(t%1 for t in x)

D = list(zip(*(sub(w(x),x) for x in I)))
gens = [solve(D,x) for x in I]
fixed = {(0,)*6}
while True:
    old = len(fixed)
    fixed.update({mod(sub(x,y)) for x in fixed for y in gens})
    if len(fixed) == old:
        break
center = [x for x in fixed if all(dot(row,x)%1 == 0 for row in C)]
s = mod(mul(F(1,2),beta))
assert len(fixed) == 12 and len(center) == 3 and s in fixed and s not in center
# K dual to fixed/center. Generate by all integer functionals trivial on center.
reps = sorted({min(mod(sub(x,z)) for z in center) for x in fixed})
assert len(reps) == 4
chars = {tuple(dot(v,x)%1 for x in reps) for v in product(range(4),repeat=6)
         if all(dot(v,z)%1 == 0 for z in center)}
assert len(chars) == 4
index = reps.index(min(mod(sub(s,z)) for z in center))
for j in range(4):
    values = [(chi[j]-chi[index])%1 for chi in chars]
    if j == index:
        assert values == [0]*4
    else:
        assert values.count(0) == values.count(F(1,2))
        assert values.count(F(1,4)) == values.count(F(3,4))
        assert all((4*v)%1 == 0 for v in values)
# The 36 lines give the W/W_H labels. Count possible split transfers at w.
lines = {min(x,mul(-1,x)) for x in roots}
assert len(lines) == 36
matching = [x for x in lines if w(x) in (x,mul(-1,x))]
assert len(matching) == 3
selected = sum(mod(sub(mul(F(1,2),sub(x,beta)),z)) == (0,)*6
           for x in matching for z in center)
assert selected == 1

def pairings(x,y):
    # Last simple root is (-,-,-,+,+,+ ; +)/2.
    assert sum(x) == 0
    simple = [a-b for a,b in zip(x,x[1:])] + [sum(x[3:])+y]
    values = sorted(dot(t,simple) for t in roots)
    expected = ([x[i]-x[j] for i in range(n) for j in range(n) if i != j] +
                [2*y,-2*y]+[sum(t)+a*y for t in combinations(x,3) for a in (-1,1)])
    assert values == sorted(expected)
    return values

assert min(map(abs,pairings([5,3,1,-1,-3,-5],11))) == 2
for p in (17,101):
    m = p**3+1
    x = [1,p,p**2,-1,-p,-p**2]
    d = p**2-p+1
    assert all(u%m for u in pairings(x,2*d))
    assert any(u%m == 0 for u in pairings(x,d))
    assert all((p*x[i]-x[(i+1)%6])%m == 0 for i in range(n))
    assert (2*d*(p+1))%m == 0
print("roots, centralizer roots, lines, w-stable lines:", len(roots),len(centralizer),len(lines),len(matching))
print("fixed, center, rational embeddings, selected term:",len(fixed),len(center),len(chars),selected)
print("real minimum root gap at k=1 is 1; tame exponent 2 passes and 1 fails")
