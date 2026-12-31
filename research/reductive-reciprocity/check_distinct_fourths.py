"""Exact replay for DISTINCT-FOURTHS.md. Python 3 with SymPy, no optimizer."""
from itertools import permutations, combinations, combinations_with_replacement
from sympy import Matrix, symbols, expand, simplify, Rational as F, Poly, prod
from math import gcd

x,y,z,u = symbols("x y z u")
xyz = [x,y,z]
edges = [(x,y),(y,z),(z,x)]


def zero(poly):
    assert expand(poly) == 0, poly


def q(t, n):
    out = [1,t]
    for j in range(2,n+1):
        out.append(expand((t-1)*out[-1]-out[-2]))
    return out[n]


def B(v):
    return q(v,2)


def W(v,w):
    return v*B(w)-w*B(v)


def M(i,j,k):
    return sum(q(v,i)*q(w,j)*q(t,k) for v,w,t in permutations(xyz))/6


D = sum(W(v,w) for v,w in edges)
G = sum(W(v,w)*W(w,t) for v,w,t in [(x,y,z),(y,z,x),(z,x,y)])
flip = sum(v*w*B(v)*B(w) for v,w in edges)
sq = sum((v*B(w))**2 for v,w in permutations(xyz,2))
zero(D-(y-x)*(z-x)*(z-y))
zero(2*G-D**2+sum(W(v,w)**2 for v,w in edges))
zero(G-3*(2*M(3,2,1)+M(2,2,1)+M(2,1,1)-M(4,1,1)-M(3,1,1)
          -M(2,2,2)-M(1,1,1)-M(2,2,0)-M(1,1,0)))
zero(2*(flip-G)-sq+D**2)
zero(x*B(x)-sum(q(x,i) for i in [1,2,3]))
zero(x**3-q(x,3)-2*B(x)-3*x-1)
assert 1+2**2+3**2+1==15
p = x**6
for i in range(6,0,-1):
    c = p.coeff(x,i)
    if i in (5,6):
        assert c == {5:5,6:1}[i]
    p = expand(p-c*q(x,i))
assert p==15
zero((q(x,6)+5*q(x,5)-6*q(x,4)).subs(x,1+u+1/u)-u**6-u**-6-6*(u**5+u**-5))
assert Poly((x-y)**2*((x+1)**2*(y+1)**2-(x*y+1)**2),x,y).total_degree()==5
assert 2*64**2*16 == 2**17 and 16*12<=16**2 and 16*6-45==51
assert 9*11**6<16*10**6
print("determinant, triple and marginal expansions, constants OK")

def power(t,n):
    b,c = 2,t-1
    for j in range(1,n):
        b,c = c, expand((t-1)*c-b)
    return 1+c


zero(power(x,2)-x**2+2*x)
zero(power(x,3)-x**3+3*x**2-3)
zero(power(x,5)-3-(x-3)*B(x)**2)
zero(power(x,3)-3-(x-3)*x*x)
zero(x**3*W(power(x,2),power(-1/x,2))
     +2*(x*x+1)*(x*x-2*x-1)*B(x))
assert simplify((q(x,3)-q(-1/x,3))/(x+1/x)-(x-1/x)*(x-1/x-2))==0
# Up to a Laurent monomial, the full gamma string telescopes to the
# bottom numerator and top denominator. Compare the finite root multisets.
for n in range(1,16):
    zeros = {i for i in range(n)}
    poles = {i-1 for i in range(n)}
    assert zeros-poles=={n-1} and poles-zeros=={-1}
# Every signed exponent on the chosen inertia family is small and nonzero.
slots = [1,2,4]
signed = [j+s*i for i,j in combinations(slots,2) for s in (-1,1)]
assert len(signed)==6 and min(signed)>0 and max(signed)<=6
for m in range(43,256):
    assert sum(gcd(d,m) for d in signed)<m
    assert len({tuple(sorted((i*j)%m for j in range(-2,3))) for i in slots})==3
# Six formal Satake roots in P_ij, and the 21 roots of its square.
r = [(i,j) for i in [-1,1] for j in [-1,0,1]]
actual = [(i+k,j+l) for (i,j),(k,l) in combinations_with_replacement(r,2)]
want = [(i,j) for i in [-2,0,2] for j in range(-2,3)]
want += [(i,0) for i in [-2,0,2]]+[(0,j) for j in [-1,0,1]]
assert sorted(actual)==sorted(want)
print("power collisions, gamma strings, tame tags, symmetric square of GL6 OK")

# Exact support from COMPACT-ADJOINT-CUTOFF.md at 5462891.
pts=[[11,0],[25,0],[34,0],[39,0],[5,1],[17,1],[15,2],[43,2],[0,5],[1,11],[4,21],[8,21],[2,25],[11,29],[13,31],[5,32],[1,34],[7,36],[3,38],[19,41],[2,43],[20,43],[16,45],[1,47],[32,47],[37,47],[9,48]]
def col(i,j):
    v,w = F(i-12,12),F(j-12,12)
    r,s = [q(v,n) for n in range(11)],[q(w,n) for n in range(11)]
    return [2*d+e for d,e in zip(r,s)]+[
        r[k]*r[l]+r[k]*s[l]+s[k]*r[l]
        for k,l in combinations_with_replacement(range(1,6),2)]+[3*v*v*w]


A = Matrix.hstack(*(Matrix(col(i,j)) for i,j in pts))
target = Matrix([3]+[0]*26)
weights = A.inv()*target
assert A*weights==target and min(weights)>0 and sum(weights)==1
gbar = fbar = sixth = 0
for (i,j), mass in zip(pts,weights):
    v,w = F(i-12,12),F(j-12,12)
    vals = {x:v,y:v,z:w}
    assert D.subs(vals)==0
    gbar += mass*G.subs(vals)
    fbar += mass*flip.subs(vals)
    sixth += mass*(2*v**6+w**6)
assert (gbar,fbar,sixth)==(-3,0,45)
assert 2**18*(fbar-gbar)+sixth-45==786432
print("compact law, EG =",gbar,"and EH* = 786432 OK")
