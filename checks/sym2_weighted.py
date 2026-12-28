"""Sym^2 weighted-error score. Python 3.9+, assertions on.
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
def sqrt(x):
    a=iv(x)
    D=10**24
    return I(Q(isqrt(a.a*D**2//1),D),Q(isqrt(a.b*D**2//1)+1,D))
def A(t,p):
    M=K
    for i in range(1,p):M=M*K
    r=t/(1-t);y=(r-1)+sqrt((r-1)*(r-1)+M*r)
    Z=M+4*y+y*y
    return L(Z)-2*t*L(y),y,(M/Z,y*y/Z,y/Z)
def HH(*p):return sum(-x*L(x) for x in p)
old=4*L(3)-w*L(4)
gt(old,'0.47341658');gt(I('0.47341659')-old)
print('full lower benchmark',old)
for p,t0,lo,hi in [
    (3,'0.2372964334118','0.39452249281','0.39452249282'),
    (23,'0.25904921729138','0.47291763303','0.47291763305'),
    (24,'0.25956929762665','0.47593339924','0.47593339926')]:
    t=Q(t0)
    P,y,law=A(t,p+1)
    U,z,_=A(t,1)
    G=h(t)+(1-t)*l2-L(3)+(P-U)/p
    slope=L((1-t)/(2*t))+2*L(z/y)/p
    gt(w*G,lo)
    gt(I(hi)-w*G-w*max(abs(slope.a),abs(slope.b)))
    print('pressure',p,'value',w*G,'slope',slope,'law',law)
    if p==23:gt(old-I(hi))
    if p==24:gt(w*G-old)
# A rational target, independent of maximizer rounding
t=Q('0.23729643341')
v=Q('0.04878743098')
u=1-2*t+v;q=(t-v)/2
E=HH(u,v,q,q,q,q)
theta=(E-h(t))/2
pair=HH(u+q,v+q,q,q)
b=(A(t,1)[0]-E-u*g)/3
gt(b);gt(theta-(E+3*b-pair),'0.030')
gain=w*(h(t)+(1-t)*l2-L(3)+g*u-b)
gt(gain,'0.39452249281')
print('rational target',t,u,v,q,'theta',theta,'b',b,'slack',theta-(E+3*b-pair),'gain',gain)
gt(I('0.366940')-w*(L(2*K+I(1)/K)-L(3)))
print('all checks passed')

