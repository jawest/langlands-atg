"""Independent integer checks for f4-coxeter-level-raising.md. Python 3.8+."""
from collections import Counter
from itertools import combinations, permutations, product
from math import prod

# Root coordinates in the simple basis. Columns use twice Euclidean vectors.
basis = [(0,2,-2,0),(0,0,2,-2),(0,0,0,2),(1,-1,-1,-1)]
def unit(i):
    return tuple(int(i == j) for j in range(4))
def neg(x):
    return tuple(-v for v in x)
def dot(x,y):
    return sum(i*j for i,j in zip(x,y))
def vec(c):
    return tuple(dot(row,c) for row in zip(*basis))
def reflection(r,x):
    t = 2*dot(vec(x),vec(r))
    a,b = divmod(t,dot(vec(r),vec(r)))
    assert not b
    return tuple(u-a*v for u,v in zip(x,r))
sim = [unit(i) for i in range(4)]
def close(S):
    while True:
        T = S | {reflection(r,x) for r in S for x in S}
        if T == S:
            return S
        S = T
R = close(set(sim))
L = {r for r in R if dot(vec(r),vec(r))==8}
assert len(R)==48 and len(L)==24
hi = max(R,key=sum)
assert hi==(2,3,4,2) and vec(hi)==(2,2,0,0)
ext = set(sim+[neg(hi)])
assert {x for x in R if sum(x)%12==1}==ext
assert all(sum(x)%12 for x in R)
assert all(dot(vec(x),(8,3,2,1))==2*sum(x) for x in R)
assert [dot(vec(hi),r) for r in basis]==[4,0,0,0]

# Coxeter element and centralizer via faithful permutations.
roots = sorted(R)
gens = [tuple(roots.index(reflection(r,x)) for x in roots) for r in sim]
def mul(a,b):
    return tuple(a[j] for j in b)
one = tuple(range(48))
W = {one:0}
todo = [one]
for x in todo:
    for s in gens:
        y = mul(s,x)
        if y not in W:
            W[y]=W[x]+1
            todo.append(y)
P = Counter({0:1})
for h in (2,6,8,12):
    P = Counter(i+j for i,c in P.items() for _ in range(c) for j in range(h))
assert P==Counter(W.values()) and len(W)==1152
w=one
for s in gens:
    w=mul(w,s)
assert sum(mul(g,w)==mul(w,g) for g in W)==12
def power(i):
    z=one
    for _ in range(i):
        z=mul(z,w)
    return z
assert all(power(6)[i]==roots.index(neg(x)) for i,x in enumerate(roots))
assert all(power(4)[i]!=i for i in one)
assert all(tuple(a-b+c for a,b,c in zip(roots[power(4)[i]],roots[power(2)[i]],x))==(0,)*4
           for i,x in enumerate(roots))
def det(m):
    return sum((-1)**sum(p[i]>p[j] for i,j in combinations(range(4),2)) *
               prod(m[i][p[i]] for i in range(4)) for p in permutations(range(4)))
def orbitdet(r):
    return abs(det([roots[power(i)[roots.index(r)]] for i in range(4)]))
assert all(orbitdet(r) and 2**12 % orbitdet(r)==0 for r in R)
print("W, centralizer, root orbit determinants",len(W),12,sorted(set(map(orbitdet,R))))

frames = [set(x) for x in combinations(sorted(r for r in L if sum(r)>0),4)
          if all(dot(vec(y),vec(z))==0 for y,z in combinations(x,2))]
assert len(frames)==3
print("long-frame heights", sorted(sorted(map(sum,x)) for x in frames))
assert max(sum(sum(r)%12 in (1,11) for r in x) for x in frames)==2
for j in (1,2):
    b=hi[j]
    J=ext-{unit(j)}
    H=close(J)
    assert H=={r for r in R if r[j]%b==0}
    assert abs(det(list(J)))==b
    assert len(H)=={3:12,4:14}[b]
    assert {r for r in H if sum(r)-12*r[j]//b==1}==J
    sizes=[len(close(J|x)) for x in frames]
    print("mark, centralizer roots, frame closures",b,len(H),sizes)
    assert sizes==[48 if b==3 else 32]*3

frame=[(2,2,0,0),(2,-2,0,0),(0,0,2,2),(0,0,2,-2)]
A = Counter(tuple(dot(vec(x),r)//4 for r in frame) for x in R)
A[(0,)*4]=4
expected = Counter({(0,)*4:4})
expected.update(tuple(a*t for t in u) for u in sim for a in (-2,2))
expected.update(x for x in product((-1,0,1),repeat=4) if x.count(0) in (0,2))
assert A==expected and sum(v for x,v in A.items() if sum(x)%4==0)==24

# Independently construct the incidence matrix of Dudas-Rouquier Fig. 2.
edges=[(i,i+1) for i in range(5)]+[(8,7),(7,6),(6,5)]+[(i,5) for i in range(9,13)]
for u in range(12):
    n=[int(i in edges[u]) for i in range(13)]
    s=n[4]-n[3]+n[2]-n[1]+n[0]
    b=n[6]-n[7]+n[8]
    assert (s,b)==(u==4,u==7) and n[5]==s+b+sum(n[9:])
v=0
for d,e in zip([1,4,6,4,1],[1,3,3,1,0]):
    v=d-v
    assert v==e
print("adjoint, oddness and all 12 projective columns OK")

# Reflection subsystems containing a full long frame.
indices = {r:i for i,r in enumerate(roots)}
table = [[indices[reflection(r,t)] for t in roots] for r in roots]
def complete(S):
    while True:
        T = S | {table[i][j] for i in S for j in S}
        if T==S: return S
        S=T
for frame in frames:
    first=complete(frozenset(indices[x] for x in frame))
    systems=[first]
    for U in systems:
        for j in range(48):
            if j not in U:
                V=complete(U|{j})
                if V not in systems: systems.append(V)
    longs={indices[x] for x in L}
    maximal=[s for s in systems if len(s)<48 and not any(s<t and len(t)<48 for t in systems)]
    print(Counter((len(s),len(s&longs)) for s in maximal))
    print(Counter((len(s),len(s&longs)) for s in systems if not any(s<=t and len(t&longs)==24 for t in maximal)))
    sizes=Counter((len(s),len(s&longs)) for s in systems)
    assert sizes=={(8,8):1,(12,8):6,(16,8):3,(20,8):4,(24,24):1,
                   (32,24):3,(32,8):1,(48,24):1}
    B4=[s for s in systems if len(s)==32 and longs<=s]
    for s in systems:
        S={roots[i] for i in s}
        if len(s) in (8,12,24) or s in B4:
            assert any(s<=b for b in B4)
            sums={tuple(i+j for i,j in zip(x,y)) for x,y in combinations(S,2)}
            assert (sums & R)<=S
        if len(s) in (16,20) or (len(s)==32 and s not in B4):
            pairs=Counter(frozenset(r for r in frame if dot(vec(r),vec(x))) for x in S-L)
            assert all(len(p)==2 and n==4 for p,n in pairs.items())
            assert len(set().union(*pairs))=={16:4,20:3,32:4}[len(s)]
short=R-L
assert [sum(dot(vec(r),vec(x))==0 for x in short) for r in sim]==[12,12,6,6]
assert sum(all(not dot(vec(x),vec(y)) for x,y in combinations(frame,2))
           for frame in permutations(short,4))==1152
assert len({tuple(v%7 for v in x) for x in short})==24
labels=Counter((x[1]%3,sum(x)-4*x[1]) for x in short)
labels[0,0]+=2
assert [[labels[c,h] for h in range(-2,3)] for c in range(3)]==[[1,2,2,2,1],[1,2,3,2,1],[1,2,3,2,1]]

def partitions(n,k):
    if n==0:
        yield ()
    for i in range(1,min(n,k)+1):
        for t in partitions(n-i,i):
            yield (i,)+t

def sp(n):
    return [p for p in partitions(n,n) if all(i%2==0 or p.count(i)%2==0 for i in p)]

def weights(p):
    return [v for i in p for v in range(i-1,-i,-2)]

def exterior(p):
    a=[x+y for x,y in combinations(weights(p),2)]
    a.remove(0)
    return a

def tensor(p,r):
    return [x+y for x,y in product(weights(p),weights(r))]

target=sorted(weights([5,5,5,3,3,3,1,1]))
c3=[(p,r) for p in sp(6) for r in sp(2) if sorted(exterior(p)+tensor(p,r))==target]
b2=[(p,r) for p in sp(4) for r in sp(4) if p>=r and sorted(exterior(p)+exterior(r)+tensor(p,r))==target]
print("C3 A1 and B2 B2 candidates",c3,b2)
assert c3==[((4,2),(2,))]
assert b2==[((4,),(2,2))]
def unsigned(n):
    return min(n%12,(-n)%12)
def choices(pair):
    return [(r,s) for r,s in combinations([11,5,3,1],2)
            if {unsigned((r+s)//2),unsigned((r-s)//2)}==pair]
assert choices({1,2})==[(3,1)] and choices({1,4})==[(5,3)]
print("B2 B2 required disjoint pairs",choices({1,2}),choices({1,4}),"overlap")

# Evaluate short-root moments on a Coxeter eigenline in Z[X]/Phi_12.
# Sum X^j w^j r evaluated on the simple-coordinate functional x -> x_1.
def reduce_poly(a):
    a=list(a)
    for i in range(len(a)-1,3,-1):
        t=a.pop()
        a[i-2]+=t
        a[i-4]-=t
    return tuple(a)
def multiply(x,y):
    c=[0]*7
    for i,j in product(range(4),repeat=2):
        c[i+j]+=x[i]*y[j]
    return reduce_poly(c)
ev=[reduce_poly(roots[power(j)[indices[x]]][0] for j in range(12)) for x in short]
values=[(1,0,0,0)]*24
for k in range(1,13):
    values=[multiply(x,y) for x,y in zip(values,ev)]
    moment=tuple(map(sum,zip(*values)))
    assert any(moment)==(k==12)
print("12th short-root moment",moment)
assert moment==(-48372940800,-55897620480,0,27948810240)
