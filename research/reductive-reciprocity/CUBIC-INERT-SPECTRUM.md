# Cubic descent: using the actual inert spectrum

**For review.** This tightens the local step in [the degree-35 descent argument, §§4–6](https://github.com/jawest/langlands-atg/blob/48c3992f1074e3661231a8853488d550afbdf5e5/research/reductive-reciprocity/SYM4-TAIL-AND-DESCENT.md). It takes the same analytic inputs and the same hypothesis that the normalized fourth powers coincide. No global symmetric-cube twist is used.

The earlier inequality allowed any compact semisimple class in $\mathrm{SO}_5$ at an inert place. But its **cube** has to be a normalized symmetric fourth. Keeping this information improves the lower bound on the ordinary prime mean of $H$ over $F$ from $1/9$ to **$5/39$**. The pole implication is unchanged. The last section bounds the best constant obtainable from these constraints to within $8\cdot 10^{-14}$ using two exact rational certificates.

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

## How much can the inert calculation buy?

The [independent referee](https://github.com/jawest/langlands-atg/blob/440b265f32d7bd408e9ffd30813f7c91e660fa4e/research/reductive-reciprocity/DEGREE35-DESCENT-REFEREE.md) improved $5/39$ to $0.132702$ and found a numerical candidate for the optimum. We can rigorously bracket that optimum without assuming a numerical optimizer found the right solution.

Let $\mathcal M$ consist of probability measures on the two allowed curves (ordinary branch $a\ge-2$ and rotated compact branches), with $E(y,y^2,e)=(0,1,0)$. Put
$$
\gamma=1+\tfrac23\inf_{\nu\in\mathcal M} E_\nu H .
$$
The 1 in front accounts for the split lower bound 3 with density $1/3$. Then
$$
0.13271034683702\ \le\ \gamma\ <\ 0.13271034683710 .
$$
Only the **lower** endpoint is a lower bound for the actual prime liminf. The upper endpoint limits this particular method, not the possible arithmetic mean.

* **Lower certificate.** With the four rational coefficients in the replay below, $H\ge\lambda_0+\lambda_1y+\lambda_2y^2+\lambda_3e$. The polynomial on the ordinary branch has no roots on $[-2,\infty)$ and is positive at $-2$. The rotated resultant has no roots on $[-2,2]$ and both branches give positive slack at $(0,1)$. Taking means gives $1+2(\lambda_0+\lambda_2)/3$ exactly. This uses pointwise inequalities, not any assumption of convergence to an extremal probability measure.
* **Upper certificate.** Instead of rounding the masses of three numerical atoms, use **four** rational atoms and solve for the masses exactly. Keep $(-2,2)$, and take three rotated points via $\tan(\theta/2)=\sqrt3\,t$ with $t$ rational, $a=2\cos\theta$, $b=2\cos(2\theta+2\pi/3)$. Two of these points straddle one approximate point of contact. The four moment equations determine positive rational weights; the replay checks exact feasibility and the strict upper bound. The floats printed at the end are for display only.

Further improvements of practical significance must strengthen the information on the split or inert primes, or connect those two sets. In particular none of these numerical improvements changes the integer pole-order test.


```python
from sympy import Matrix, Poly, Rational as Q, resultant, symbols, oo
a,b=symbols("a b")
def row(a,b):
    y=1+a+b
    e=1+y+a*b
    return [1,y,y*y,e,y*e-y-e]
def point(t):
    c=(1-3*t*t)/(1+3*t*t)
    return 2*c,1-2*c*c-12*t*c/(1+3*t*t)
T=a*a-2
rot=b*b+T*b+T*T-3
coef=[Q(n,10**14) for n in (-81093703453946,-46671836544852,-48999744520501,-38382642259644)]
slack=sum(x*y for x,y in zip(row(a,b),[-u for u in coef]+[1]))
g=Poly(slack.subs(b,T),a)
r=Poly(resultant(slack,rot,b),a)
assert g.eval(-2)>0 and g.count_roots(-2,oo)==0
assert r.count_roots(-2,2)==0 and slack.subs({a:0,b:1})>0
lo=1+Q(2,3)*(coef[0]+coef[2])
pts=[point(Q(k,10**8)) for k in (-86672162,-283992565,-86672161)]
for x,y in pts:
    assert -2<=x<=2 and -2<=y<=2 and rot.subs({a:x,b:y})==0
M=Matrix([row(*p) for p in pts+[(-2,2)]]).T
mu=Matrix([1,0,1,0])
weights=M[:4,:].inv()*mu
assert all(w>0 for w in weights) and M[:4,:]*weights==mu
hi=1+Q(2,3)*(M[4,:]*weights)[0]
print(lo,lo.evalf(20),hi.evalf(20),(hi-lo).evalf(4))
print(weights.evalf(5))
assert Q("0.13271034683702")==lo < hi < Q("0.13271034683710")
```
