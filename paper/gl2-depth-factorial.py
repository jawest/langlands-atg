"""Exact controls for the marked Frobenius depth factorial (Python 3)."""
from fractions import Fraction
from math import prod

def vp(x,p):
    if not x:return float("inf")
    if isinstance(x,Fraction):return vp(x.numerator,p)-vp(x.denominator,p)
    x=abs(x)
    a=0
    while x%p==0:
        x//=p
        a+=1
    return a

def test(p,q,r):
    a=vp(q-1,p)
    b=vp(q+1,p)-1 if p==2 and q%4==3 else 0
    t=[0]
    for j in range(1,r+1):
        t.append(t[-1]+vp(q**j-1,p))
        assert t[j]==j*a+sum(vp(d,p) for d in range(1,j+1))+b*(j//2)
    Q=Fraction(q)
    for i in range(-r-2,2*r+3):
        for j in range(r+1):
            z=prod(Q**i-Q**h for h in range(j))
            assert vp(z,p)>=t[j]
            if i==j:assert vp(z,p)==t[j]
    A=[[prod(q**i-q**h for h in range(j))//p**t[j] for j in range(r+1)] for i in range(r+1)]
    assert all(A[i][j]%p==0 for i in range(r+1) for j in range(i+1,r+1))
    assert all(A[i][i]%p for i in range(r+1))
    assert t[-1]>t[-2]
    print(p,q,r,t[-1])

if not __debug__:raise RuntimeError("Enable assertions")
for args in [(2,3,2),(2,3,4),(2,7,8),(2,5,8),(3,4,3),(3,4,9),(3,19,9),(5,11,5),(7,29,7),(11,23,11)]:
    test(*args)
print("OK")
