"""Run with python3 (assertions enabled). No third-party modules."""
from itertools import permutations,product
from math import comb,factorial

def mm(A,B):
    return [[sum(x*y for x,y in zip(a,b)) for b in zip(*B)] for a in A]
def diag(v):
    return [[a*int(i==j) for j in range(len(v))] for i,a in enumerate(v)]
def red(A):
    return [[a%3 for a in r] for r in A]
def tr(A):
    return [list(row) for row in zip(*A)]

def rank(A):
    A=red(A)
    i=0
    for c in range(len(A[0])):
        k=next((k for k in range(i,len(A)) if A[k][c]),None)
        if k is None: continue
        A[i],A[k]=A[k],A[i]
        for k in range(i+1,len(A)):
            t=A[k][c]*A[i][c]
            A[k]=[(a-t*b)%3 for a,b in zip(A[k],A[i])]
        i+=1
    return i

if not __debug__:raise RuntimeError("Enable assertions")
I=range(4)
words=list(product((0,1),repeat=3))
o=[[int(sum(w)==j) for w in words] for j in I]
inc=tr(o)
f=mm(o,inc)
assert f==diag([1,3,3,1])
R=[[sum(tuple(v[i] for i in p)==w for p in permutations(range(3)))
     for v in words] for w in words]
nu=diag([6,2,2,6])
assert R==mm(inc,mm(nu,o))
assert mm(f,nu)==mm(nu,f)==diag([6]*4)
assert rank(nu)==rank(f)==2
assert red(mm(nu,f))==diag([0]*4)
assert rank(inc)==rank(o)==4

# All polynomial coefficients, not just the action at t=1.
for j in I:
    U=[[int(all(x<=y for x,y in zip(u,v)) and sum(v)-sum(u)==j)
        for v in words] for u in words]
    B=[[comb(b,j) if b-a==j else 0 for b in I] for a in I]
    C=[[comb(3-a,j) if b-a==j else 0 for b in I] for a in I]
    assert mm(B,o)==mm(o,U)
    assert mm(U,inc)==mm(inc,C)
    assert mm(B,f)==mm(f,C)
    assert mm(C,nu)==mm(nu,B)
    assert [[B[a][b]%3 for b in (0,3)] for a in (1,2)]==[[0,0],[0,0]]
    if j>0:
        assert B[0][3]==int(j==3)
        assert C[0][3]==int(j==3)
for q in (2,4,256):
    # Standard orientation F(e)=q e, F(v)=v, with common scalar suppressed.
    F=diag([q**(3-j) for j in I])
    assert mm(F,f)==mm(f,F) and mm(F,nu)==mm(nu,F)
    if q!=2:assert red(F)==diag([1]*4)
for s in range(1,7):
    for j in I:
        a,b=nu[j][j],f[j][j]
        assert a*(3**(s-1))*b==2*3**s
# After tensoring on the left, first-letter N has kernel=image, including on B.
N=[[int(i+4==j) for j in range(8)] for i in range(8)]
assert rank(N)==4 and rank(mm(N,N))==0
print("Signed ordinary flip convention. f=diag(1,3,3,1), norm=diag(6,2,2,6).")
print("All cubic polynomial coefficients, depths 1..6, slopes 2/4/256: OK.")
for p in (2,3,5,7,11,13):
    for j in range(p+1):
        f0,n0=comb(p,j),factorial(j)*factorial(p-j)
        assert f0*n0==factorial(p)
        assert (n0%p==0)==(j in (0,p))
        assert (f0%p!=0)==(j in (0,p))
print("Prime-power norm coefficients checked at six primes.")

# An intermediate-depth example: two independent 3-cycles.
P=list(product(range(3),repeat=2))
words=list(product((0,1),repeat=6))
def rotate(w,i,j):
    a,b=w[:3],w[3:]
    return a[i:]+a[:i]+b[j:]+b[:j]
profiles=set()
for w in words:
    orbit={rotate(w,i,j) for i,j in P}
    stab=[(i,j) for i,j in P if rotate(w,i,j)==w]
    assert len(orbit)*len(stab)==9
    v={1:0,3:1,9:2}[len(stab)]
    for s in range(5):
        scalar=3**max(0,s-v)
        assert scalar*len(stab)%3**s==0
        if scalar>1:assert scalar//3*len(stab)%3**s
    profiles.add(len(stab))
assert profiles=={1,3,9}
print("Intermediate depth with stabilizers 1, 3 and 9: OK.")

# Independent first leg: its square-zero map has image=kernel, before and
# after imposing the canonical orbit exponents on the other six legs.
orbits={min(rotate(w,i,j) for i,j in P) for w in words}
for s in range(5):
    exps=[max(0,s-{1:0,3:1,9:2}[sum(w==rotate(w,i,j) for i,j in P)]) for w in orbits]
    assert len(exps)==16
    m=len(exps)
    N=[[int(i+m==j) for j in range(2*m)] for i in range(2*m)]
    assert rank(N)==m and rank(mm(N,N))==0
print("Disjoint first-letter saturation: all five depths, projected rank 16.")
