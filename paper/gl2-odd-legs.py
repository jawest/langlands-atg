"""Exact finite controls for the odd point-lattice theorem. Python 3."""
from math import comb,factorial

def digit(q,p,k):return (q//p**k)%p
def diff(f,j):return sum((-1)**(j-i)*comb(j,i)*f(i) for i in range(j+1))
def primes(n):
    return [a for a in range(2,n+1) if all(a%i for i in range(2,a))]
def test(p,k):
    d=p**(k-1); h=(p-1)*d; mod=p**(k+1)
    # Actual slopes witnessing both lower bounds.
    b=next(a for a in primes(p-1) if (p+1)%a==0 and pow(a,p-1,p*p)!=1)
    Q=b**(p-1)
    assert (pow(Q,d,mod)-1)%p**k==0 and pow(Q,d,mod)!=1
    assert (digit(Q**(d+1),p,k)-digit(Q,p,k))%p
    assert len({(digit(b**(i+h),p,k)-digit(b**i,p,k))%p for i in (1,2)})==2
    for a in range(p-1):
        exps=list(range(a,h,p-1))
        assert len(exps)==d
        assert len(range(a,h+1,p-1))==d+(a==0)
        # annihilator of F(Q)-1
        f=[1]
        for j in exps:
            r=(pow(Q,j,p)-1)%p
            f=[(s-r*t)%p for s,t in zip([0]+f,f+[0])]
        assert f==[0]*d+[1]
    # Lookup on all units for the proof's residue-class calibration.
    lookup={}
    for q in range(1,mod):
        if q%p==0:continue
        s=(pow(q,p-1,mod)-1)//p
        key=(q%p,s)
        assert key not in lookup
        lookup[key]=digit(q,p,k)
    assert len(lookup)==(p-1)*p*d
    c={}
    for r in range(1,p):
        for s in range(p*d):
            assert (lookup[r,(s+d)%(p*d)]-lookup[r,s])%p==(-r)%p
        c[r]=[diff(lambda i:lookup[r,i],j)%p for j in range(d+1)]
        assert c[r][-1]==(-r)%p
    coeff=[[(-sum(pow(r,-a,p)*c[r][i] for r in range(1,p)))%p
            for i in range(d+1)] for a in range(p-1)]
    assert [row[-1] for row in coeff]==[p-1 if a==1 else 0 for a in range(p-1)]
    for q in range(1,mod):
        if q%p==0:continue
        s=(pow(q,p-1,mod)-1)//p
        # Pair test for neighboring lifts, hence all p lifts.
        t=(pow(q+p**k,p-1,mod)-1)//p
        assert (comb(t,d)-comb(s,d))%p==(-pow(q,-1,p))%p
        val=sum(pow(q,a,p)*sum(row[i]*comb(s,i) for i in range(d+1))
                for a,row in enumerate(coeff))
        assert val%p==digit(q,p,k)
    # Integral signed Newton basis and full transport for small controls.
    if d<=9:
        B=[[diff(lambda x:(1+p*x)**i,j) for j in range(d+1)] for i in range(d+1)]
        for i,row in enumerate(B):
            assert row[i]==p**i*factorial(i) and not any(row[i+1:])
        for q in (b,Q):
            z=q**(p-1); s=(z-1)//p
            A=[[diff(lambda x:comb(s+z*x,i),j) for j in range(d+1)]
               for i in range(d+1)]
            for i,row in enumerate(B):
                assert [sum(x*y for x,y in zip(row,col)) for col in zip(*A)]==[z**i*x for x in row]
    print('p,k,b,units,separator legs,literal legs',p,k,b,len(lookup),2*h,2*h+2)
if not __debug__:raise RuntimeError('Enable assertions')
for p,k in [(3,1),(3,2),(3,3),(3,4),(5,1),(5,2),(5,3),(7,2),(11,2)]:test(p,k)
print('OK')
