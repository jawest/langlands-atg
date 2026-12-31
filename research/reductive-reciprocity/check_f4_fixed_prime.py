"""Local and commutative-algebra controls, Python 3.9+, standard library."""
from collections import Counter
from itertools import combinations, product
from math import prod

# Doubled Euclidean coordinates on characters. Cocharacters are undoubled.
def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))

zero=(0,)*4
axes={tuple(2*s*int(i==j) for j in range(4)) for i in range(4) for s in (-1,1)}
half=set(product((-1,1),repeat=4))
long={sub(x,y) for x in axes for y in axes if dot(x,y)==0}
short=axes|half
B=axes|long
roots=B|half
sim=((0,2,-2,0),(0,0,2,-2),(0,0,0,2),(1,-1,-1,-1))
gamma=sim[3]
weights=list(short)+[zero,zero]
mu=(17,8,3,2)
assert len(roots)==48 and len(B)+4==36 and len(half)==16
assert max(dot(mu,x) for x in roots)==50
assert sum(dot(mu,x)>0 for x in roots)==24
assert [sum(dot(mu,x)==i*2 for x in weights) for i in (-2,0,2)]==[2,2,2]
p=97
# Test separation on T(k) by evaluation on a D4 cocharacter basis.
basis=((1,-1,0,0),(0,1,-1,0),(0,0,1,-1),(0,0,1,1))
def char(x):
    return tuple(dot(x,y)//2%(p-1) for y in basis)
for x in B:
    for i in range(1,4):
        assert [y for y in B|{zero} if char(y)==char(tuple(i*t for t in x))]==([x] if i==1 else [])
assert {sub(x,y) for x in half for y in half}&B==B
assert all(dot(x,(2,0,0,0))%4==(2 if x in half else 0) for x in roots)

# Solve for coefficients by an integer box in simple coordinates.
def eu(c):
    return tuple(dot(row,c) for row in zip(*sim))
coeff={eu(x):x for x in product(*(range(-n,n+1) for n in (2,3,4,2)))}
assert roots<=coeff.keys()
def values(t):
    return {x:prod(pow(a,m,p) for a,m in zip(t,coeff[x]))%p for x in roots}
transverse=values((2,2,2,3))
assert 1 not in transverse.values()
assert [x for x,y in transverse.items() if y==3]==[gamma]
assert all(pow(3,i,p)!=1 for i in range(1,27))
regular=values((2,3,5,7))
if 1 in regular.values():
    regular=values((2,2,2,3))
assert 1 not in regular.values()
singular=values((2,2,2,1))
assert {x for x in roots if singular[x]==1}=={gamma,sub(zero,gamma)}
print("TW centralizer dimensions",4,6,"central Lie span",4+len(B))

# The root SL2. Check the coefficient of s^(2v) by actual truncated
# polynomial matrices on each Sym^m string. W conjugates upper to lower.
ht=Counter(dot(x,gamma)//2 for x in weights)
assert ht==Counter({2:1,1:8,0:8,-1:8,-2:1})
blocks={j+1:ht[j]-ht[j+2] for j in range(3)}
assert blocks=={1:7,2:8,3:1}
assert sum((k-1)*v for k,v in blocks.items())==10
def mul(A,B):
    return [[dot(x,y)%p for y in zip(*B)] for x in A]
def trace(A):
    return sum(row[j] for j,row in enumerate(A))%p
def insert(t):
    total=0
    for m in range(3):
        E=[[i*int(j+1==i) for i in range(m+1)] for j in range(m+1)]
        F=[[(m-i)*int(j==i+1) for i in range(m+1)] for j in range(m+1)]
        def exp_minus_one(x,U):
            return [[(x*a+x*x*b*pow(2,-1,p))%p for a,b in zip(row,row2)]
                    for row,row2 in zip(U,mul(U,U))]
        total+=blocks[m+1]*trace(mul(exp_minus_one(t,E),exp_minus_one(-t,F)))
    return total%p
assert all(insert(t)==(-12*t*t+t**4)%p for t in range(p))
print("WD blocks",blocks,"two insertions: -12*s^2 + s^4")

# Shifted cyclotomic products in the integral cyclic group ring.
ell,a=5,3
N=ell**a
def product_cyclic(A,B):
    out=[0]*N
    for i,x in enumerate(A):
        if x:
            for j,y in enumerate(B):
                out[(i+j)%N]+=x*y
    return out
def factor(j):
    A=[0]*N
    for h in range(-(ell//2),ell//2+1):
        A[(h*ell**(j-1))%N]=1
    return A
def vanishes(A,j):
    # Fold by U^(ell^j)=1, then test divisibility by Phi_(ell^j).
    L=ell**(j-1)
    folded=[sum(A[i::ell*L]) for i in range(ell*L)]
    return all(folded[i]==folded[i%L] for i in range(L,ell*L))
for size in range(a+1):
    for orders in combinations(range(1,a+1),size):
        x=[1]+[0]*(N-1)
        for j in orders:
            x=product_cyclic(x,factor(j))
        assert all(x[i]==x[-i] for i in range(N))
        assert sum(x)==ell**size
        assert tuple(j for j in range(1,a+1) if vanishes(x,j))==orders
print("cyclotomic equality cases",2**a)
