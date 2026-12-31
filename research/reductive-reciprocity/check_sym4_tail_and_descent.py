"""Run python3 -I check_sym4_tail_and_descent.py with SymPy. Exact arithmetic only."""
from itertools import combinations
from sympy import (Matrix, Poly, Rational as Q, Symbol, diff, expand, eye,
                   factor, rem, simplify, sqrt)

x, a, z = map(Symbol, "xaz")
B = x*x-x-1
e = x**3-2*x*x+1
H = B*e-B-e
h = (x+1)*x*x
f = h*(x-2)**2
slack = (x+1)*(x*x-6*x-1)**2
low = 8*x**4-22*x**3-42*x*x-13*x-2
M = [Q(i, 5) for i in (2, -1, 1, 0, 6)]


def zero(expr):
    assert simplify(expr) == 0, expr


def mean(poly, moments=M):
    return sum(c*moments[j] for (j,), c in Poly(poly, x).terms())


def at(poly, v):
    return poly.subs(x, v)


def positive(poly):
    assert all(c >= 0 for c in Poly(expand(poly), x).all_coeffs())


# Independent spectrum calculation by Laurent polynomials.
u = Symbol("u")
spectrum = [u**i for i in range(-2, 3)]
xx = 1+u+1/u
zero(sum(spectrum)-at(B, xx))
zero(sum(i*j for i, j in combinations(spectrum, 2))-at(e, xx))
zero(at(H, xx)-sum(u**m for j in range(1, 6) for m in range(-j, j+1)))
zero(1+H-f)
zero(H-slack-low)
zero(mean(low)-3)
zero(rem(H, B, x))
old = [(-1, Q(11, 32)), (-Q(1, 2), Q(16, 45)), (0, Q(2, 7)),
       (1, Q(1, 72)), (7, Q(11, 10080))]
zero(Q(2, 5)*sum(w*at(f, v) for v, w in old)+Q(3, 5)-5)
print("spectrum, fifth norm, degree-35 remainder, old-law correction OK")

p = (x+1)*(x-3)*(x+a)**2
zero(mean(p)-(3+2*a-3*a*a)/5)
p0 = p.subs(a, Q(1, 3))
positive(x**4-p0-4*h/3)
positive(B**2-p0+2*h/3)
cubic = a*x**3-(3*a+2)*x*x-(4*a+3)*x+2*a-3
zero(diff(p/B**2, x)+2*(x+a)*cubic/B**3)
az = (z-3)/(3*z+1)
quartic = z**4-12*z**3-6*z*z+2*z-9
zero(cubic.subs({x:z, a:az})*(3*z+1)-quartic)
positive(diff(quartic, z).subs(z, x+12))
lo, hi = Q(12472828027, 10**9), Q(12472828028, 10**9)
assert quartic.subs(z, lo) < 0 < quartic.subs(z, hi)
al, ah = [az.subs(z, t) for t in (lo, hi)]
assert 0 < al < ah < Q(1, 3) and lo*al > 1
# Rational interval via monotonicity of the positive factors separately.
def bound(t, v, r, s):
    return (3+2*v-3*v*v)*at(B, t)**2/(5*at(p, r).subs(a, s))


assert Q(64753682, 10**8) < bound(lo, al, hi, ah)
assert bound(hi, ah, lo, al) < Q(64753684, 10**8)
nodes = [-az, 3, z]
weights = []
for i, t in enumerate(nodes):
    v, w = nodes[i-2], nodes[i-1]
    weights.append(factor((1+v*w)/((t-v)*(t-w))))
for k, target in enumerate([1, 0, 1, 6]):
    zero(sum(w*t**k for t, w in zip(nodes, weights))-target)
print("two scales, extremal GL5 node and 0.64753682 < bound < 0.64753684 OK")

for exterior, result in [
    ((x*x+2*x+5)/4, (x+3)*(3*x+1)**2/4),
    (-x-1, 4*(1-x)*(x+3)),
    (3*x-5, 32*(x-1)**2)
]:
    zero(9*x*exterior+7-4*x+5*x*x-5*exterior-result)
zero(Q(3, 3)-Q(2, 3)*Q(4, 3)-Q(1, 9))
print("inert certificate and split/inert combination OK")

# Joint finite model. At equality on D the odd rows all have a
# common sqrt(X+1), whose square suffices for their Gram matrix.
pairs = list(combinations(range(3), 2))
even = Matrix([1, x, x, x, B, x+1, x+1, x+1])
odd = Matrix([1, 1, 1, x-1, x, x, x])
gd = (even*even.T).applyfunc(mean)
ge = ((x+1)*odd*odd.T).applyfunc(mean)
roots = [(1+i*sqrt(5))/2 for i in [-1, 1]]
pole = [mean((x+1)*x**2*(x-2))]*3
for r in roots:
    wt = (6-2*r)/50
    for j in range(3):
        t = [r, r, r]
        t[j] = 1-r
        ev = Matrix([1]+t+[0]+[t[k]*t[l] for k, l in pairs])
        od = Matrix(t+[1]+[t[k]*t[l] for k, l in pairs])
        gd += wt*ev*ev.T
        ge += wt*od*od.T
        for m, (k, l) in enumerate(pairs):
            pole[m] += wt*t[0]**2*(t[0]-2)*t[k]*t[l]
for gram in [gd, ge]:
    assert gram.applyfunc(simplify) == eye(len(gram.col(0)))
for val in pole:
    zero(val-1)
mass = []
for v in [3-sqrt(10), 3+sqrt(10)]:
    mass.append((v, 1/(5*(1+v)*(1+v*v))))
mass.append((-1, Q(1, 6)))
for k, target in enumerate(M):
    zero(sum(w*v**k for v, w in mass)-target)
zero(sum(w*at(H, v) for v, w in mass)-3)
inert = [(3, 1), (-1, 15), (0, 20)] + [(r, 12) for r in roots]
for poly, target in [(B, 0), (e, 0), (B**2, 1), (H, 0)]:
    zero(sum(w*at(poly, v) for v, w in inert)-60*target)
print("two Gram blocks, mixed fifth tests, split H=3, inert H=0 OK")
