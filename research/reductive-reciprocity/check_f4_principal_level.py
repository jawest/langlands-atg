"""Exact replay of f4-principal-level.md, Python 3.8+, no packages."""
from collections import Counter
from itertools import combinations, product, permutations
from fractions import Fraction
from math import prod

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def e(n,i):
    return tuple(int(j==i) for j in range(n))

def add(x,y,a=1):
    return tuple(i+a*j for i,j in zip(x,y))

def root_system(c):
    roots=[e(len(c),i) for i in range(len(c))]
    for x in roots:
        for i,row in enumerate(c):
            y=add(x,e(len(c),i),-dot(row,x))
            if y not in roots: roots.append(y)
    return roots

# Small simple Lie algebra possibilities. Coroot coordinates give dimensions.
small={9:[],17:[],26:[]}
for name in 'A1 A2 B2 G2 A3 B3 C3 A4 B4 C4 D4 F4'.split():
    n=int(name[1])
    c=[[2*(i==j)-int(abs(i-j)==1) for j in range(n)] for i in range(n)]
    if name[0]=='B': c[-1][-2]=-2
    if name[0]=='C': c[-2][-1]=-2
    if name=='G2': c[0][1]=-3
    if name=='D4':
        c[2][3]=c[3][2]=0
        c[1][3]=c[3][1]=-1
    if name=='F4': c[2][1]=-2
    coroots=[r for r in root_system(list(zip(*c))) if min(r)>=0]
    def dimension(v):
        return prod(Fraction(sum(x)+dot(x,v),sum(x)) for x in coroots)
    queue=[(0,)*n]
    for v in queue:
        if dimension(v)>26: continue
        if dimension(v) in small: small[dimension(v)].append((name,v))
        for i in range(n):
            y=add(v,e(n,i))
            if y not in queue: queue.append(y)
assert small[9]==[('A1',(8,)),('B4',(1,0,0,0))]
assert small[17]==[('A1',(16,))]
assert small[26]==[('A1',(25,)),('F4',(0,0,0,1))]
print("simple dimensions",small)
assert max(r*r+sum(s*(s-1) for s in v) for r in range(4)
           for j in [1,2] for v in product([2,4],repeat=j) if r+sum(v)==4)==12

# F4 in simple coordinates, positive root and short-weight heights.
roots=root_system(c)
sim=roots[:4]
axes=[(0,2,-2,0),(0,0,2,-2),(0,0,0,2),(1,-1,-1,-1)]
def eu(x):
    return tuple(dot(x,y) for y in zip(*axes))
short=[x for x in roots if dot(eu(x),eu(x))==4]
heights=Counter(map(sum,short))+Counter({0:2})
assert heights==Counter(range(-8,9))+Counter(range(-4,5))
assert sum(sum(x)%2==0 for x in roots)+4==24
assert 5*4//2+4*3//2+sum(sum(v)%4==0 for v in product((-1,1),repeat=2) for _ in range(4))==24
def ref(v,r):
    a,b=divmod(2*dot(v,r),dot(r,r))
    assert not b
    return add(v,r,-a)
L=(18,6,3,1)
middle=ref(L,axes[3])
assert middle==(14,10,7,5) and ref(ref(L,axes[2]),axes[3])==(13,11,8,4)
assert not any({x+y,x,y,abs(x-y)}==set(middle) for x,y in combinations(middle,2))
V=[(2,0,0,0),(1,1,1,1),(1,1,1,-1)]
assert [(-1)**(dot(x,(11,5,3,1))//2) for x in V]==[-1,1,-1]
assert [sum(dot(eu(y),x)%4==0 for y in roots) for x in V]==[32]*3

def reflect(r):
    return tuple(roots.index(add(x,r,-(2*dot(eu(x),eu(r))//dot(eu(r),eu(r))))) for x in roots)
def group(gens):
    one=tuple(range(48))
    length={one:0}
    queue=[one]
    for w in queue:
        for g in gens:
            h=tuple(w[i] for i in g)
            if h not in length:
                length[h]=length[w]+1
                queue.append(h)
    return length
hi=max(roots,key=sum)
ext=[tuple(-x for x in hi)]+sim
gen=list(map(reflect,ext))
W=group(gen[1:])
def P(A,q):
    return sum(q**x for x in A.values())
def sub(*ids):
    return group([g for j,g in enumerate(gen) if j not in ids])
ell=97
a=next(z for z in range(2,ell) if pow(z,12,ell)==1 and pow(z,6,ell)!=1 and pow(z,4,ell)!=1)
assert P(W,a)%ell==0
vertex=[sub(i) for i in range(5)]
table=[]
for i in range(1,5):
    J=sub(0,i)
    K=vertex[i]
    assert P(K,a)%ell and P(J,a)%ell
    j,k=len(W)//len(J),len(W)//len(K)
    table.append((len(K),len(J),j,k,j-k-1))
assert table==[(96,48,24,12,11),(36,12,96,32,63),(48,12,96,24,71),(384,48,24,3,20)]
print("incidence",table)
def sign(w,x):
    return sum(roots[w[roots.index(x)]])<0
pattern=Counter(tuple(i for i,x in enumerate(ext) if sign(w,x)) for w in W)
assert len(pattern)==30 and () not in pattern and tuple(range(5)) not in pattern
assert {r for r in roots if sum(r)%12==1}==set(ext)
print("singleton chamber sizes",[pattern[i,] for i in range(5)])

def det(A):
    n=len(A)
    return sum((-1)**sum(p[i]>p[j] for i,j in combinations(range(n),2))
               *prod(A[i][p[i]] for i in range(n)) for p in permutations(range(n)))
def exterior(w,j):
    return sum(det([[roots[w[i]][h] for h in u] for i in u])
               for u in combinations(range(4),j))
characters={w:[exterior(w,j) for j in range(5)] for w in W}
assert all(sum(x[i]*x[j] for x in characters.values())==1152*(i==j)
           for i,j in product(range(5),repeat=2))
for i,b in enumerate([1,*hi]):
    assert len(vertex[i])*sum(m for s,m in pattern.items() if set(s)<={i})==1152
    stabilizer={w for w in W if i==0 or all((roots[w[h]][i-1]-sim[h][i-1])%b==0 for h in range(4))}
    assert stabilizer==set(vertex[i])
    assert sum(sum((-1)**j*x for j,x in enumerate(characters[w])) for w in stabilizer)==len(stabilizer)
    for x in roots:
        c0=0 if i==0 else x[i-1]
        if c0%b==0:
            height=sum(x)-12*c0//b
            assert height!=0 and (height==1)==(x in ext and x!=ext[i])
for q in range(6):
    d0,d1=1,q+1
    for b in [1,2,1]:
        d0,d1=d1,(q+1)*d1-q*b*d0
    assert d1==q**4-q*q+1
print("exterior orthogonality, five phase stabilizers, link lists OK")

m=ell**2
z=pow(a,ell,m)
q,u=z*(1+ell)%m,z*(1+2*ell)%m
x=next(t for t in range(pow(a,6,ell),m,ell) if (t*t-q**11*u)%m==0)
y=x*pow(u,-1,m)%m
assert y%ell==pow(a,5,ell) and (x*y-q**11)%m==0
assert (q**4-q*q+1)%ell==0 and (q**4-q*q+1)%m!=0
assert [(pow(u,sum(g),m)-q)*pow(z,-1,m)%m for g in ext]==[(-23*ell)%m]+[ell]*4
print("second digit example (ell,a,Q,u,x,y)",(ell,a,q,u,x,y))

def normal(rows):
    return tuple((-1)**j*det([x[:j]+x[j+1:] for x in rows]) for j in range(4))
normals={normal(u) for u in combinations(short,3)}
normals.discard((0,0,0,0))
assert max(sum(dot(n,x)==0 for x in short) for n in normals)==12
target=sorted(h for h in heights.elements() if h>0)
def positive_values(t):
    return sorted([*map(lambda x:2*x,t)]+[t[0]+dot(t[1:],s) for s in product([-1,1],repeat=3)])
answers=[t for t in product(set(target),repeat=4)
         if t[0]>=sum(t[1:]) and t[1]>=t[2]>=t[3]
         and positive_values(t)==[2*x for x in target]]
assert answers==[(8,3,2,1)]
print("hyperplane maximum 12, principal reconstruction",answers)
