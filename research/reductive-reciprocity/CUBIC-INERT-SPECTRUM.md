# Cubic descent: using the actual inert spectrum

**For review.** This tightens the local step in [the degree-35 descent argument, §§4–6](https://github.com/jawest/langlands-atg/blob/48c3992f1074e3661231a8853488d550afbdf5e5/research/reductive-reciprocity/SYM4-TAIL-AND-DESCENT.md). It takes the same analytic inputs and the same hypothesis that the normalized fourth powers coincide. No global symmetric-cube twist is used.

The earlier inequality allowed any compact semisimple class in $\mathrm{SO}_5$ at an inert place. But its **cube** has to be a normalized symmetric fourth. Keeping this information improves the lower bound on the ordinary prime mean of $H$ over $F$ from $1/9$ to **$5/39$**. The pole implication is unchanged. We do not claim optimality.

## Local inequality

Let $c$ be the good parameter of the determinant-one degree-five descent. Write its eigenvalues as $1,u,u^{-1},v,v^{-1}$ and set
$$
a=u+u^{-1},\quad b=v+v^{-1},\quad y=1+a+b,\quad e=1+y+ab.
$$
Here $y$ and $e$ are the traces of the standard representation $W$ and $A=\wedge^2 W$, respectively. We claim
$$
P=26ye+21-14y+13y^2-16e\ \ge\ 0 .
$$

At split places $c$ already has symmetric-fourth shape; at inert ones $c^3$ does. In the noncompact case the five moduli are distinct. Self-duality and unitarity give conjugation invariance and hence real eigenvalues. The cube has positive real eigenvalues, so the roots are forced. We can then take $u>1,v=u^2$.

In the compact case delete one copy of 1 on both sides of the cubed spectral equality. The inverse-pair multiset is determined by the remaining multiset: each non-self-inverse value is paired with its inverse and the multiplicities at $1,-1$ are halved. Thus, swapping the pairs and inverting one if necessary, $v^3=u^6$. Write $v=\zeta u^2$ with $\zeta^3=1$. This covers repeated roots as well. These alternatives are stable under passage to powers.

Put $T=a^2-2$. For $\zeta=1$ including the noncompact branch, $b=T$ and
$$
P=(a+2)(26a^4+13a^3-42a^2-11a+24).
$$
The quartic has no real root and is positive at zero. For $\zeta\ne1$, the two possible values of $b$ have sum $-T$ and product $T^2-3$. The resultant of $b^2+Tb+T^2-3$ and $P$ in $b$ has no root on $[-2,2]$. Both branches are continuous and meet at $(a,b)=(0,1)$ where $P=153$. Thus the sign is positive throughout. Exact root counts are included below.

## From the local inequality to the prime test

The descent argument gives inert ordinary means $E(y,y^2,e)=(0,1,0)$ and split $\liminf E H\ge3$, with $H=ye-y-e$. In particular $P=26H+21+12y+13y^2+10e$. Hence
$$
\liminf E_{\mathrm{inert}} H\ge-\frac{34}{26},\qquad
\liminf E_F H\ge \frac13\cdot3-\frac23\cdot\frac{17}{13}=\frac5{39}.
$$

These are lower bounds, not assertions of convergence. All splitting statements here refer to $L/F$. The transfer of the diagonal moments from $L$ requires removing relative-degree-three primes using the **fourth**-order diagonal series, not a putative convergent fifth moment. The exterior-square line input is [Shahidi, Theorem 1.1 and p. 313](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1997%2C%2012pp%5D---On%20non-vanishing%20of%20twisted%20symmetric%20and%20exterior%20square%20L-functions%20for%20GL%28n%29%2Cpdf.pdf); nonvanishing and odd-degree holomorphy are separate ingredients. For the short real-interval obstruction retain all powers as in §6 of the linked argument.

## An equivalent character, not an analytic continuation

There is a second realization of the same character:
$$
\wedge^2 A\simeq A\oplus H,\qquad A=\wedge^2 W.
$$
Indeed the character of $\wedge^2 A$ equals $ye-y$ on the full maximal torus, as checked by Laurent polynomials below. In particular the **formal good** degree-45 Euler product attached to the double exterior square factors into those of $A$ and $H$. Knowing the degree-ten exterior-square function alone does not control this double square, nor does an identity on the torus itself supply a lift to $\mathrm{GL}_{10}$. Any argument via the double square must address this gap.

## Reproduction

Run with Python 3 and SymPy. The root counts are exact; no numerical sampling is used.

```python
from sympy import symbols, expand, factor, resultant, Poly, oo
a,b,u,v=symbols("a b u v")
y=1+a+b
e=1+y+a*b
P=26*y*e+21-14*y+13*y*y-16*e
T=a*a-2
q=b*b+T*b+T*T-3
p=Poly(26*a**4+13*a**3-42*a**2-11*a+24,a)
assert expand(P.subs(b,T)-(a+2)*p.as_expr())==0
assert p.count_roots(-oo,oo)==0 and p.eval(0)>0
R=Poly(resultant(q,P,b),a)
assert R.degree()==10 and R.count_roots(-2,2)==0
assert P.subs({a:0,b:1})==153
W=[1,u,1/u,v,1/v]
def alt(x): return [z*w for i,z in enumerate(x) for w in x[i+1:]]
A=alt(W)
assert expand(sum(alt(A))-sum(A)-(sum(W)*sum(A)-sum(W)-sum(A)))==0
print("ordinary quartic, rotated resultant, exterior-square identity: OK")
```
