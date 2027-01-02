"""Exact finite arithmetic for the degree-six reciprocity test."""
from sympy import symbols, rem, resultant, factorint

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

x,y,D,z=symbols("x y D z")
p=x**3-75*x+29150
Y=(x*x+5*x-50)/170
f=y**3+15*y-170
assert rem(f.subs(y,Y),p,x)==0
Z=(y**2+3*y+3)/7
assert resultant(f,z-Z,y).as_poly(z).domain.is_ZZ or all(
    c.is_integer for c in resultant(f,z-Z,y).as_poly(z).all_coeffs())
xi=11+y+2*Z+D
N=rem(resultant(f,xi,y),D**2+6,D)
assert N==72+12*D
assert factorint(72**2+6*12**2)=={2:5,3:3,7:1}
print("minimal polynomial of Z",resultant(f,z-Z,y))
print("relative norm",N)

# R=Z/m[sqrt(3)]. At 17 use i=-4,u=7,w=11 sqrt(3),D=u sqrt(3).
def mul(a,b,m):
    return ((a[0]*b[0]+3*a[1]*b[1])%m,(a[0]*b[1]+a[1]*b[0])%m)
def power(a,n,m):
    b=(1,0)
    for _ in range(n):
        b=mul(a,b,m)
    return b
def add(a,b,m):
    return ((a[0]+b[0])%m,(a[1]+b[1])%m)
def scale(a,k,m):
    return tuple(t*k%m for t in a)
def inverse(a,m):
    return scale((a[0],-a[1]),pow(a[0]**2-3*a[1]**2,-1,m),m)

zeta=(8,2)
zeta9=(15,16)
assert power(zeta9,3,17)==zeta
assert power(zeta9,9,17)==(1,0)
# Compute A^3=S=-(17+7w)^2/5 to precision 17^2.
m=17**2
def lift(b,k):
    return next(t for t in range(b,m,17) if (t*t-k)%m==0)
u=lift(7,-2)
i=lift(13,-1)
w=(0,u*pow(i,-1,m)%m)
S=scale(power(add((17,0),scale(w,7,m),m),2,m),-pow(5,-1,m),m)
out=[]
for j in range(3):
    a=scale(power(zeta,j,17),-1,17)
    A=next((x,y) for x in range(a[0],m,17) for y in range(a[1],m,17)
           if power((x,y),3,m)==S)
    X=scale(add(A,inverse(A,m),m),5,m)
    q=add(power(X,2,m),add(scale(X,5,m),(-50,0),m),m)
    assert q[0]%17==0 and q[1]==0
    r=q[0]//17*pow(10,-1,17)%17
    t=(r*r+3*r+3)*pow(7,-1,17)%17
    v=((11+r+2*t)%17,7)
    k=next(l for l in range(9) if power(zeta9,l,17)==power(v,32,17))
    out.append((r,t,k))
assert out==[(0,15,7),(11,3,6),(6,13,8)]
assert sum((1-3*j)*t[2] for j,t in enumerate(out))==-45
print("Y, Z, ninth symbol exponent",out)
print("weighted sum -45, zero modulo nine")
# Arithmetic eigenvalue/root checks.
assert (37**2 - 628*37 - 3)%729==0
assert (523**2 - 523*523 - 3**19)%729==0
assert (523*pow(37,-1,729)-1)%729==486
assert (pow(523*pow(37,-1,729),-2,729)-1)%729==486
print("ordinary roots 37, 523; quotient minus 1 = 486 modulo 729")
