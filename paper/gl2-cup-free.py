"""Signed cup/free-leg test. Run with python3, assertions enabled."""
from itertools import product
from math import prod,comb
def rank(A):
    B=[[x%3 for x in r] for r in A]; i=0
    for j in range(len(B[0])):
        k=next((k for k in range(i,len(B)) if B[k][j]),None)
        if k is None:continue
        B[k],B[i]=B[i],B[k]
        for k in range(i+1,len(B)):
            t=B[k][j]*B[i][j]; B[k]=[(a-t*b)%3 for a,b in zip(B[k],B[i])]
        i+=1
    return i
def mm(A,B):
    return [[sum(a*b for a,b in zip(r,c)) for c in zip(*B)] for r in A]
def basis(i,j):
    x=prod(4**i-4**a for a in range(j)); w=[1,3,9,81][j]
    assert x%w==0
    return x//w
U=[[basis(i,j) for j in range(4)] for i in range(4)]
assert rank(U)==4

def test(c,sets,bad=False):
    t=6-c; n=2*c+t
    A=[set(s) for s in sets]; m=[2*i-len(a) for i,a in enumerate(A)]
    assert all(0<=x<=t for x in m)
    cols=[]; W=list(product((0,1),repeat=n))
    # 0=e, 1=v. Free legs already lowered always output e.
    for i in range(4):
        col=[]
        for u in product((0,1),repeat=t-m[i]):
            col.append([int(w[2*c:]==(0,)*m[i]+u)*prod(
                int(a==b==0) if j in A[i] else a-b
                for j,(a,b) in enumerate(zip(w[:2*c:2],w[1:2*c:2])))
                for w in W])
        # Verify all signed translation coefficients on the factored map.
        for j,r in enumerate(col):
            totals={}
            for w,b in zip(W,r):
                if not b:continue
                assert n-sum(w)==c+t-m[i]-j.bit_count()+2*i
                for v in product(*(range(x+1) for x in w)):
                    key=(v,sum(w)-sum(v))
                    totals[key]=totals.get(key,0)+b
            want={(w,j.bit_count()-l.bit_count()):b
                  for l,s in enumerate(col) if l&j==l for w,b in zip(W,s) if b}
            assert {k:x for k,x in totals.items() if x}==want
        cols.append(col)
    kernel=[r for col in cols[:3] for r in col[:-1]]
    top=[col[-1] for col in cols]
    if bad:
        assert top[-1]==cols[2][0] and rank(kernel+top)==len(kernel)+3
        print(n,'original collision confirmed');return
    assert rank(kernel+top)==len(kernel)+4
    u=mm(list(zip(*U)),top)
    assert rank(kernel+u[:3])==len(kernel)+3
    assert rank(kernel+u)==len(kernel)+4
    kerE=len(kernel)+3*2**t
    assert kerE==3*(2**t-1)+rank(kernel+u[:3])
    print(n,'legs, lowered free',m,'kernel ranks',list(map(lambda z:len(z)-1,cols)),
          'terminal ranks',rank(kernel+u[:3]),rank(kernel+u),'E kernel',kerE)
if not __debug__:raise RuntimeError('enable assertions')
test(4,[(),(0,1),(0,1,2,3),range(4)],True)
test(4,[(),(0,1),(0,1,2),range(4)])
test(2,[(),(0,),(1,),(0,1)])
# Universal leading coefficient over units mod 27.
def t(q):
    return next(j for j in range(9) if pow(4,j,27)==q*q%27)
def M(q):
    return [[(comb(t(q),i-j) if i>=j else 0)%3 for j in range(4)] for i in range(4)]
for q in range(1,27):
    if q%3:
        assert len({M(q+9*a)[3][0] for a in range(3)})==3
assert (M(256)[3][0]-M(4)[3][0])%3==2
print("U",U,"F4",M(4),"F256",M(256),"OK")

# General cup/free layout, with a chosen complete chain.
for g in (2,4,6,10):
    for r in range(1,65):
        c=r.bit_length()
        t=g*r-c
        chain={(1<<j)-1 for j in range(c+1)}
        chosen=set(chain)
        for mask in range(1<<c):
            if len(chosen)==r+1:break
            chosen.add(mask)
        ordered=sorted(chosen,key=lambda w:(w.bit_count(),w))
        assert len(ordered)==r+1 and ordered[-1]==(1<<c)-1
        for i,A in enumerate(ordered):
            a=A.bit_count()
            assert a<=i and c-a<=r-i
            assert 0<=g*i-a<=t
        assert g*r-ordered[-1].bit_count()==t
print("Logarithmic cup counts and valid free-leg selections: OK.")
