"""Python 3, no dependencies. All roots are in simple-root coordinates."""
from collections import Counter

edges = {(1,3),(3,4),(2,4),(4,5),(5,6),(6,7),(7,8)}
A = [[2 if i == j else -int((min(i,j),max(i,j)) in edges)
      for i in range(1,9)] for j in range(1,9)]

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def pair(x,y):
    return dot(x,[dot(r,y) for r in A])

def plus(x,y,k=1):
    return tuple(a+k*b for a,b in zip(x,y))

def det(a):
    if not a:
        return 1
    return sum((-1)**j*v*det([r[:j]+r[j+1:] for r in a[1:]])
               for j,v in enumerate(a[0]) if v)

assert det(A)==1
basis = [tuple(int(i==j) for j in range(8)) for i in range(8)]
roots = set(basis)
work = list(roots)
while work:
    x = work.pop()
    for e in basis:
        y = plus(x,e,-pair(x,e))
        if y not in roots:
            roots.add(y)
            work.append(y)
assert len(roots)==240
theta = max(roots,key=sum)
assert theta==(2,3,4,6,5,4,3,2)
assert all(all(a<=b for a,b in zip(x,theta)) for x in roots)
zero = (0,)*8
weights = roots | {zero}
for a in roots:
    adjacent = [b for b in roots if pair(a,b)==1]
    assert len(adjacent)==56
    for b in adjacent:
        assert plus(b,a,-1) in roots and plus(b,a,-2) not in weights
print("det=1, roots=240, highest=",theta,"adjacent pairs=13440")
def spectrum(x,n):
    counts = Counter(dot(x,b)%n for b in roots)
    counts[0]+=8
    return tuple(counts[i] for i in range(n))

def alcove(n,i=0):
    if i==8:
        yield ()
        return
    for a in range(n//theta[i]+1):
        for rest in alcove(n-theta[i]*a,i+1):
            yield (a,)+rest

for n in range(2,6):
    seen={}
    for x in alcove(n):
        f=spectrum(x,n)
        if f in seen:
            print("collision",n,seen[f],x,f)
            assert n==5
        seen[f]=x
u,v=basis[2],plus(basis[1],basis[7])
assert u!=v and all(min(t)>=0 and dot(theta,t)<=5 for t in (u,v))
assert spectrum(u,5)==spectrum(v,5)==(52,49,49,49,49)
# Fold 2u/5 back to the closed affine alcove via simple and affine reflections.
p=plus(u,u)
for step in range(1000):
    if min(p)<0:
        i=p.index(min(p))
        p=plus(p,A[i],-p[i])
    elif dot(theta,p)>5:
        p=plus(p,[dot(theta,r) for r in A],5-dot(theta,p))
    else:
        break
assert p==v
print("alcove representative of 2u/5 is v/5")

