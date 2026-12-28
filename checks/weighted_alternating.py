"""Weighted errors in the alternating witness. Python 3.9+, assertions on.
Exact rational intervals for real numbers. No numerical optimization dependencies.
"""
from fractions import Fraction as Q
from math import prod
from collections import defaultdict
from functools import lru_cache

class I:
    def __init__(self,x,y=None):
        self.a,self.b=Q(x),Q(x if y is None else y)
        assert self.a<=self.b
    def __repr__(self):
        return '[%.12f,%.12f]'%(float(self.a),float(self.b))
    def __add__(self,z):
        z=iv(z)
        return I(self.a+z.a,self.b+z.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,z):return self+-iv(z)
    def __rsub__(self,z):return iv(z)+-self
    def __mul__(self,z):
        z=iv(z)
        a=self.a*z.a,self.a*z.b,self.b*z.a,self.b*z.b
        return I(min(a),max(a))
    __rmul__=__mul__
    def __truediv__(self,z):
        z=iv(z); assert z.a>0
        return self*I(1/z.b,1/z.a)
def iv(x):return x if isinstance(x,I) else I(x)
def core(x):
    assert 1<=x<=2
    z=(x-1)/(x+1)
    a=2*sum(z**k/k for k in range(1,52,2))
    return I(a,a+2*z**53/(53*(1-z*z)))
l2=core(Q(2))
@lru_cache(None)
def logq(x):
    assert x>0
    m=0
    while x<1:x*=2;m-=1
    while x>=2:x/=2;m+=1
    y=core(x)+m*l2
    d=10**20
    return I(Q(y.a*d//1,d),Q(y.b*d//1+1,d))
def L(x):
    x=iv(x)
    return I(logq(x.a).a,logq(x.b).b)
def h(x):return -x*L(x)-(1-x)*L(1-x)
def gt(x,y='0'):assert iv(x).a>Q(y),(x,y)
s=I('1.4142135623730950488','1.4142135623730950489')
assert s.a*s.a<2<s.b*s.b
w=2*s
g=(s-1)*L(2)
K=I("1.332","1.333")
from math import isqrt
def brack_exp(y,lo,hi):
    # enclose exp(y) between rational endpoints via log
    gt(y-L(lo));gt(L(hi)-y)
    while hi-lo>Q(1,10**16):
        z=(lo+hi)/2
        if L(z).b<iv(y).a:lo=z
        elif L(z).a>iv(y).b:hi=z
        else:
            lo=z-Q(1,10**17);hi=z+Q(1,10**17)
            break
    gt(y-L(lo));gt(L(hi)-y)
    return I(lo,hi)
K=brack_exp(g,Q(1),Q(2))
Z=K*K*K*K
print("binary weight K, K^4",K,Z)
for r in (2,3,4):
    v=Z/(2*r-2+Z)
    t=(L(2*r-2+Z)-4*v*g)/2
    a=(1+v)/2
    p=h(a)+(1-a)*L(r-1)
    e=a*L(r-1+K)-v*g
    b=(L(2*r-2+K)-2*t-v*g)/3
    print("r, v, theta, p-h, e*, b",r,v,t,p,e,b)
    gt(b);gt(p-t);gt(t-(1-v)*L(2))
    gt(2*b+t-e);gt(b+p-e)
    if r==2:
        gt(t-v*L(1+I(1)/K))
        gt(t-(1-v)/2*L(1+K))
        gt(e-t-b) # dependence must be handled here
    else:
        gt(t-L(2));gt(t+b-e)
    if r==4:
        gt(t-e)
        gt(L(2)-(Z-K)/(3+K))
def gain(d):
    return L((d-2+Z)/(d-2+K))/3
for d,eb,ob in [
 (2,'0.81207243','0.36693994'),(4,'0.41096048','0.26458275'),
 (6,'0.27693846','0.20415004'),(8,'0.20910200','0.16557368'),
 (10,'0.16803040','0.13907690'),(12,'0.14046935','0.11982210'),
 (14,'0.12068623','0.10522001'),(16,'0.10579267','0.09377511')]:
    G=gain(d)
    # Algebraic cube root, tight interval via integer arithmetic
    C=(d-2+Z)/(d-2+K)
    def iroot(q):
        u,v=0,2*10**16
        while v-u>1:
            m=(u+v)//2
            if Q(m,10**16)**3<=q:u=m
            else:v=m
        return Q(u,10**16)
    W=I(iroot(C.a),iroot(C.b)+Q(1,10**16))
    gt(C-I(W.a**3));gt(I(W.b**3)-C)
    A=w*G
    B=w*L((d*W+I(1)/W)/(d+1))
    gt(A,eb);gt(B,ob)
    gt(I(eb)+Q(1,10**8)-A);gt(I(ob)+Q(1,10**8)-B)
    if d>2:gt(G-L((d-2+K*K*K)/(d-1))/3)
    print('even/next odd',d,A,B)
s6=I('2.4494897427831780981','2.4494897427831780982')
assert s6.a**2<6<s6.b**2
gt((4-s6-s)*l2,'0.09447366')
gt(I('0.09447367')-(4-s6-s)*l2)
gt(w*(Z-K)/3,'1.716')
print("asymptotic numerator",w*(Z-K)/3)
# Sign and placement test for all two-participant dependent changes.
from itertools import product
S=[z for z in product(range(2),repeat=4) if sum(z[:2])==sum(z[2:])]
for i in range(2):
 for j in range(2,4):
  n=0
  for a,b,c in product(S,repeat=3):
   if {k for k in range(4) if a[k]!=b[k]}!={i,j}:continue
   if {k for k in range(4) if b[k]!=c[k]}!=set(range(4))-{i,j}:continue
   assert a[i]==a[j] and a[1-i]==a[5-j]
   sign=(b[i]-a[i])*(c[1-i]-b[1-i])
   assert (sign==1)==(len(set(a))==1)
   assert (sign==-1)==(len(set(b))==1)
   n+=1
  assert n==4
print("all checks passed")

