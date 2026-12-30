"""Replay with python3, from this directory. No external packages."""
from pathlib import Path
src=Path(__file__).with_name('check_f4_principal_level.py').read_text()
exec(src.split('def det(A):')[0])
Lam=(17,8,3,2)
assert [dot(x,Lam)//2 for x in axes]==[5,1,2,2]
assert ref(Lam,axes[3])==(15,10,5,4)
assert ref(ref(Lam,axes[2]),axes[3])==(13,12,7,2)
X=(11,5,3,3)
assert sum(dot(eu(y),X)%(4 if y in short else 8)==0 for y in roots)==20
assert dot(axes[1],X)%8==0
assert [(-1)**x[-1] for x in V]==[1,-1,-1]

def positives(t):
    return sorted(dot(eu(x),t)//2 for x in short if dot(eu(x),t)>0)
weights=positives(Lam)
assert len(weights)==12
candidates={tuple(sorted(xs,reverse=True)) for xs in combinations(weights,4)}
assert [v for v in candidates if v[0]>=sum(v[1:]) and sum(v)%2==0 and positives(v)==weights]==[Lam]
assert not any({x+y,x,y,abs(x-y)}=={15,10,5,4} for x,y in combinations((15,10,5,4),2))
print('Hodge reconstruction',weights,Lam)
# torus specified by simple root values
def transverse(values):
    t={x:prod(pow(a,i,97) for a,i in zip(values,x))%97 for x in roots}
    a=t[sim[3]]
    return 1 not in t.values() and all(pow(a,j,97)!=1 for j in range(1,27)) and list(t.values()).count(a)==1
print("transverse test",next(t for t in product(range(2,20),repeat=4) if transverse(t)))
# Two variables, simple slopes and u=[a](1+2 ell)
p,q=97,6
colors=[0,0,1,1,1]
slopes=[(-2,0),(1,0),(0,2),(0,1),(0,-5)]
limits=lambda S:tuple(sum(colors[i]==c for i in S) for c in range(2))
def box(t):
    return list(product(*(range(i+1) for i in t)))
def coeff(n,k):
    return prod(n-i for i in range(k))*pow(prod(range(1,k+1)),-1,p)%p
def diag(x):
    h=[dot(x,y) for y in zip(*slopes[1:])]
    A={j:pow(q,sum(x),p)*prod(coeff(a,b) for a,b in zip(h,j))%p for j in box((3,4))}
    A[0,0]-=1
    d={}
    for j in A:
        d[j]=((q-1)*(A[j]+(j==(0,0)))-sum(A[t]*d[add(j,t,-1)] for t in box(j) if any(t)))*pow(A[0,0],-1,p)%p
    return d
D=list(map(diag,roots))
def negpat(w):
    return frozenset(i for i,x in enumerate(ext) if sign(w,x))
pat={w:negpat(w) for w in W}
edges=[]
for w in W:
    for i,g in enumerate(gen[1:]):
        v=tuple(g[j] for j in w)
        x=w.index(i)
        d=D[x]
        b={j:(q*(j==(0,0))-z)%p for j,z in d.items()}
        plus=pat[v]-pat[w]
        minus=pat[w]-pat[v]
        shift=tuple(l-r for l,r in zip(limits(plus),limits(minus)))
        edges.append((w,v,i,d,b,shift))
assert all(dot(hi,b)==-slopes[0][i] for i,b in enumerate(zip(*slopes[1:])))
assert [(1-2*sum(x))*pow(slopes[i][colors[i]],-1,p)%p for i,x in enumerate(ext)]==[37,96,48,96,39]
# Simultaneous q and -1 eigenspaces, computed without using the tree.
def hom(scalar):
    var={}
    for w in W:
        for j in box(limits(pat[w])):
            var[w,j]=len(var)
    piv={}
    def reduce_row(u):
        while u:
            i=max(u)
            if i not in piv:
                b=pow(u[i],-1,p)
                piv[i]={j:(z*b)%p for j,z in u.items()}
                return
            a=u[i]
            for j,z in piv[i].items():
                y=(u.get(j,0)-a*z)%p
                if y: u[j]=y
                else: u.pop(j,None)
    for w,v,i,d,b,shift in edges:
        for j in box(limits(pat[w])):
            u={var[w,j]:scalar}
            for t in box(j):
                col=var[w,add(j,t,-1)]
                u[col]=(u.get(col,0)-d[t])%p
            for t in box(add(j,shift)):
                col=var[v,add(add(j,shift),t,-1)]
                u[col]=(-b[t])%p
            reduce_row({x:y for x,y in u.items() if y})
    return len(var),len(var)-len(piv)
dims=hom(q),hom(-1)
print('dimension and reduced spherical/sign dimensions',dims)
assert dims[0][0]==dims[1][0] and (dims[0][1],dims[1][1])==(1,14)
