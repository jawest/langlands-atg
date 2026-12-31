# Two small Euler products and a genuine local four-dimensional remainder

**For review, conditional on the same proposed coincidence.** Start with [the cubic descent and degree-35 test](https://github.com/jawest/langlands-atg/blob/48c3992f1074e3661231a8853488d550afbdf5e5/research/reductive-reciprocity/SYM4-TAIL-AND-DESCENT.md). There is a way to put the analytic question on just **eight Euler roots over the ground field** or **two over the cubic field**. In either case a pole of order at most two at 1 would be sufficient for exclusion, provided we have meromorphy from the right along the stated real interval with no pole strictly above 1.

These are Weyl-orbit Euler factors, **not** new functorial transfers. Reducing the degree does not itself give analytic continuation. The two fields and the two sets of roots must not be interchanged.

## 1. Over the base field F: eight roots

For the determinant-one cubic descent $C$ of the common normalized fourth $B$, write the good spectrum as $W=\{1,u,u^{-1},v,v^{-1}\}$. Put $y=\mathrm{tr}\,W$, $e=\mathrm{tr}\,\wedge^2 W$ and $H=ye-y-e$. Use the multiset
$$
O=\{u^{\pm2}v^{\pm1},\ v^{\pm2}u^{\pm1}\}
$$
with all signs independent and multiplicities retained. It is well-defined even when eigenvalues coincide: remove a single 1, then group the remainder into reciprocal pairs. Permutations and inversions leave the multiset unchanged.

For $a=u+u^{-1}$ and $b=v+v^{-1}$ we have $y=1+a+b$ and $e=1+y+ab$. Directly,
$$
\mathrm{tr}\,O=(a^2-2)b+(b^2-2)a=(y-1)(e-y-3)=H-y^2-y+3 .
$$
This holds at **every power**. Thus on the initial half-plane the good products satisfy
$$
L_F^S(s,O)=\frac{L_F^S(s,C,H)\,\zeta_F^S(s)^3}
{L_F^S(s,C\times C^\vee)L_F^S(s,C)}.
$$
The diagonal Rankin factor has a simple pole at 1, the standard factor is regular and nonzero there, and both are regular and nonzero on the real ray strictly above one. The consequence is a shift of **two** in signed pole order. In particular, if $L_F^S(s,O)$ continues meromorphically along $[1,39/32]$ from its initial right half-plane with no pole above one, coincidence forces pole order **at least three** at one. This is equivalent to the original positive-order obstruction, not a stronger continuation theorem.

One can see the obstruction directly. The unrestricted ordinary prime lower mean of $\mathrm{tr}\,O$ is at least $2+5/39$ by the [inert estimate](CUBIC-INERT-SPECTRUM.md) and the limits of $y^2,y$. The next certificate below gives $2+33/250$. On the compact torus $\mathrm{tr}\,O\ge-8$; on a positive real pair it is positive. On the latter branch $v=u^2$ up to choices, giving exponents $-5,-4,-3,0,0,3,4,5$ in $u$. Hence the same positive-logarithm argument applies, now using just eight copies of zeta. Absolute convergence to the right of $39/32$ follows as before by bounding the fifth power by the fourth times the ratio bound. For the [window argument](DEGREE-35-WINDOW-TEST.md) remember that on the split locus one must add back the lower terms $y^2+y-3$ to recover $H$.

## 2. Over L: a reciprocal pair

At a good prime let $d$ be the Satake ratio of any of the original three conjugate forms. The multiset $D_5=\{d^5,d^{-5}\}$ is independent of the choice: at a swap both entries equal 1. With $q_j=\sum_{k=-j}^j d^k$,
$$
\mathrm{tr}\,D_5=q_5-q_4,\qquad
L_L^S(s,D_5)=\frac{L_L^S(s,\mathrm{Sym}^{10}\pi\otimes\omega^{-5})}
{L_L^S(s,q_4)} .
$$
The numerator here starts as a formal good product, not an assumed automorphic lift. The denominator is regular and nonzero along the ray including 1: use $A_i\times B$ for $q_3$ and the diagonal $B\times B$ with the zeta pole cancelled for $q_4$, as in §6 of the linked argument. The same continuation and no-higher-pole hypothesis on $D_5$ therefore forces pole order at least **three** at 1. Equivalently, at ordinary primes the lower mean of $\mathrm{tr}\,D_5$ is at least 3, since $H=q_1+\cdots+q_5$ on this torus and the lower polynomials have zero limiting means. This is possible for two reciprocal roots because they are not assumed to have modulus one. In a direct logarithmic proof $\mathrm{tr}\,D_5\ge-2$ suffices.

## 3. A rank-four local comparison and three simple poles

At good places over $L$ write $E=\wedge^2B$ for the ten local roots, not an automorphic representation. Clebsch–Gordan gives $E=A_i\otimes B-B$ and $A_i^{\otimes2}=1+A_i+B$ in the character ring. Consequently
$$
E\otimes A_i=B\oplus(B\otimes B),\qquad
L_L^S(s,E\times A_i)=L_L^S(s,B)L_L^S(s,B\times B).
$$
The **same known product** supplies a simple pole for each of the three distinct adjoints. No triple-product theorem is needed.

For any two distinct indices $i,j$ one can actually subtract $A_i\oplus A_j$ from $E$ at every good place, as a multiset of roots. On the agreement locus the exponents of $E$ are $-3,-2,-1,-1,0,0,1,1,2,3$, so the remainder $R_{ij}$ is $d^{\pm2},d^{\pm3}$. At a swap $E$ consists of two copies of all five fifth roots. Removing the two three-element multisets always leaves a nonnegative four-element multiset. These statements persist on taking powers.

For the third index $k$, dividing the known product by the two distinct-adjoint Rankin products gives a simple pole of $L_L^S(s,R_{ij}\times A_k)$ at one. **No weak isobaric degree-four realization of $R_{ij}$ can exist under coincidence.** Indeed a pole would require a degree-three constituent matching $A_k$. To check possible exponent shifts, all four good roots have modulus between $q^{-21/32}$ and $q^{21/32}$ by the [ratio bound](https://arxiv.org/pdf/1003.0559#page=2) for $q$ the prime norm. Any real exponent of an isobaric summand has absolute value at most $21/32$ by its determinant. Hence the pole at zero of a completed diagonal product cannot move to one; a pole there requires the actual unshifted match. The rank-one remainder has trivial determinant character, since both $R_{ij}$ and $A_k$ have determinant one. But at every non-tempered agreement place $R_{ij}$ has **no** eigenvalue 1. Infinitely many such places are required by the [prime tail](SYMMETRIC-FOURTH-PRIME-TAIL.md). In fact $A_k$ alone already needs a 1.

For the pole test use the Rankin–Selberg pole and nonvanishing inputs in [the prime argument](SYMMETRIC-FOURTH-PRIME-TAIL.md); removing finitely many Euler factors does not introduce poles. The same pole test precludes a weak isobaric lift of all of $E$: it would contain all three adjoints, but at non-tempered agreement places $E$ contains just two copies of 1. The rank-four comparison is an honest local polynomial, not a proposed global transfer. Calling it automorphic would assume away the obstruction.

## 4. A small quantitative refinement

On the two curves of the [inert-spectrum proof](CUBIC-INERT-SPECTRUM.md), replace its certificate by
$$
1000ye+812-534y+490y^2-616e\ge0 .
$$
On $b=a^2-2$ the polynomial factors as $(a+2)(1000a^4+490a^3-1616a^2-408a+918)$. On the rotated branches the resultant has no roots in $[-2,2]$ and the value at the meeting point $(0,1)$ is 5856. The exact checks below implement the same sign argument. Thus the lower inert mean of $H$ is at least $-1302/1000$ and the ground-field lower mean is at least $1-(2/3)(1302/1000)=33/250$. This changes no integer pole order.

## Reproduction

Python 3 with SymPy. These are local and polynomial checks only.

```python
from sympy import symbols, expand, factor, resultant, Poly, oo
a,b,u,v=symbols("a b u v")
y=1+a+b
e=1+y+a*b
P=1000*y*e+812-534*y+490*y*y-616*e
T=a*a-2
q=b*b+T*b+T*T-3
p=Poly(1000*a**4+490*a**3-1616*a**2-408*a+918,a)
assert expand(P.subs(b,T)-(a+2)*p.as_expr())==0
assert p.count_roots(-oo,oo)==0 and p.eval(0)>0
R=Poly(resultant(q,P,b),a)
assert R.degree()==10 and R.count_roots(-2,2)==0
assert P.subs({a:0,b:1})==5856
W=[1,u,1/u,v,1/v]
def alt(x): return [z*w for i,z in enumerate(x) for w in x[i+1:]]
A=alt(W)
assert expand(sum(alt(A))-sum(A)-(sum(W)*sum(A)-sum(W)-sum(A)))==0
print("ordinary quartic, rotated resultant, exterior-square identity: OK")
from collections import Counter
from itertools import combinations, product
def tensor(X,Y): return sorted(a+b for a,b in product(X,Y))
def wedge(X): return sorted(a+b for a,b in combinations(X,2))
A=[-1,0,1]; B=list(range(-2,3)); E=wedge(B)
assert tensor(E,A)==sorted(B+tensor(B,B))
assert sorted(E)==sorted(A+A+[-3,-2,2,3])
assert sorted(range(-5,6))==sorted(list(range(-4,5))+[-5,5])
for i,j in product([1,2],repeat=2):
    D=Counter(x%5 for x in E)
    D.subtract((x*h)%5 for h in (i,j) for x in A)
    assert min(D.values())>=0 and sum(D.values())==4
hi=[u**r*v**s for r,s in product([-2,2],[-1,1])]
hi+=[v**r*u**s for r,s in product([-2,2],[-1,1])]
y=sum(W);e=sum(alt(W))
assert expand(sum(hi)-(y*e-y-e-y*y-y+3))==0
assert sorted([2*x+y for x,y in product([-1,1],[-2,2])]+[4*x+y for x,y in product([-1,1],[-1,1])])==[-5,-4,-3,0,0,3,4,5]
print("two orbit reductions, GL10 pairing, diagonal and fifth-order quotients: OK")
```
