from itertools import combinations, permutations, product
from collections import Counter
from math import isqrt
P=(13,17,53,433)
for p,row in zip(P,((2,1,2),(8,6,5),(15,21,3),(130,59,160))):
    assert p%4 == 1 and not any(p%d==0 for d in range(2,isqrt(p)+1))
    for q,x in zip((q for q in P if q!=p),row):
        assert (x*x-q)%p==0 and 2*x%p
print("4 primes, 12 simple roots")
I=((1,0),(0,1))
X=((0,1),(1,0))
Z=((1,0),(0,-1))
def kron(a,b):
    return tuple(tuple(x*y for x in r for y in s) for r in a for s in b)
def mul(a,b):
    return tuple(tuple(sum(x*y for x,y in zip(r,s)) for s in zip(*b)) for r in a)
def neg(a):
    return tuple(tuple(-z for z in r) for r in a)
def tr(a):
    return sum(a[i][i] for i in range(4))
eye=kron(I,I)
G=(kron(X,I),kron(Z,I),kron(I,X),kron(I,Z))
V=range(16)
W=[]
for x in V:
    m=eye
    for i,g in enumerate(G):
        if x>>i&1: m=mul(m,g)
    assert mul(m,m) in [eye,neg(eye)] and tr(m)==4*(x==0)
    W.append(m)
assert len(set(W+list(map(neg,W))))==32
B={}
for x,y in product(V,repeat=2):
    m=mul(W[x],W[y])
    assert m in [W[x^y],neg(W[x^y])] and (tr(m)!=0)==(x==y)
    B[x,y]=int(m!=mul(W[y],W[x]))
pairs=list(combinations(range(4),2))
assert [B[1<<i,1<<j] for i,j in pairs] == [1,0,0,0,0,1]
print("16 words, 256 projective products, diagonal trace Gram")
forms=Counter()
for L in permutations(range(1,16),4):
    span={0}
    for t in L:
        span|={x^t for x in span}
    if len(span)==16:
        forms[sum(B[L[i],L[j]]<<k for k,(i,j) in enumerate(pairs))]+=1
assert len(forms)==28 and set(forms.values())=={720}
D=Counter(x^y for x,y in product(forms,repeat=2))
assert D == Counter({z:12 if z else 28 for z in range(64)})
print("markings",sum(forms.values()),"forms",len(forms),"orbit fibres",set(forms.values()))
print("XOR differences",len(D),"ordered multiplicities",Counter(D.values()))
