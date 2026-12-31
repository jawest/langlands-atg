# The exact trade-off between the fifth trace and exceptional primes

**Review draft.** The [fourth-moment obstruction](SYMMETRIC-FOURTH-PRIME-TAIL.md) alone cannot force a positive density: a few very large values can carry the whole tail. Here is the exact cost of doing that. A finite **upper bound of any size** on the mean square of the normalized fifth trace forces a positive lower density. The same law minimizes both the number of exceptional primes and the fourth moment they carry.

This is a consequence of the five known diagonal moments and the swap dichotomy. It does not supply the required analytic upper bound. No fifth lift, cube descent or assumption about a fifth-moment limit is used.

## Statement

Use the setup of the prime-tail note, conditional on a common normalized symmetric fourth. Fix either nonidentity Frobenius class there. Let $E_x$ denote ordinary averaging on those primes through norm $x$. Write $X$ for any of the three adjoint traces and $D$ for the event all agree. We use

$$
E_x[\mathbf 1_D(1,X,X^2,X^3,X^4)]\longrightarrow(2,-1,1,0,6)/5.
$$

Off $D$, $X$ satisfies $X^2=X+1$. Thus $V^2=(X+1)X^2(X-2)^2$, the squared absolute normalized fifth trace, is 1 off $D$. Set $Z_x=E_x[V^2]$. This is a prime average of a polynomial, not a Rankin–Selberg assertion for an unknown lift. We have $\liminf Z_x\ge4$ by the [fifth-trace certificate](UNBOUNDED-FORMAL-FIBRES.md).

Fix $a=3+\sqrt{10}$, $3\le b<a$, and $\kappa=1+6b-b^2$. For $Y\ge a$ define

$$
z_b(Y)=4+\frac{\kappa(Y^2-6Y-1)}{5(bY+1)},\qquad
m_b(Y)=\frac{\kappa}{5(Y-b)(Y+1)(bY^2+2Y+b-6)}.
$$

The first function increases continuously from 4 to infinity: the numerator controlling the derivative is $bY^2+2Y+b-6>0$. If $\limsup Z_x\le z_b(Y)$, then **for every real $0\le p\le4$**

$$
\liminf E_x[X^p\mathbf 1_{X>b}]\ \ge\ Y^p m_b(Y).
$$

Here the integrand is defined as zero below or at the threshold, so no nonintegral power of a negative number is taken. The assertion also holds along any subsequence on which the upper bound holds. The bounds are simultaneously sharp for the finite moment system, including the [two Gram blocks](UNBOUNDED-FORMAL-FIBRES.md).

**Example.** For $b=3$ and $Y=7$, a fifth-trace bound of $50/11$ forces at least $1/2528$ relative lower density of primes with $X>3$ and at least $2401/2528$ fourth-moment mass on those primes. The old bound without fifth-trace control was $2/3$. The density is relative to the specified Frobenius class, not all primes.

## Proof

### The candidate extremizer

On $D$ use the four-node law in the [referee addendum](RANK-NINE-REFEREE-ADDENDUM.md), with **total mass $2/5$**, nodes
$$
-1,\quad s=\frac{6-b-Y}{bY+1},\quad b,\quad Y.
$$
For $Y=a$ use its limit, with zero weight at $b$. In particular $-1/b<s<0$, and the unconditional weight at $Y$ is $m_b(Y)$. Use the usual swaps outside $D$.

Write $M_j$ for the unnormalized diagonal moments. Since $V^2=X^5-3X^4+4X^2$ and the swaps contribute $3/5$, the fifth-trace average for this law is $M_5-11/5$. With $g(X)=(X+1)(X-b)$, the first three diagonal integrals of $g,Xg,X^2g$ are $-b/5,1/5,(6-b)/5$. Integrate $Xg(X)(X-s)(X-Y)$, which vanishes at every node. This gives
$$
5M_5=(6-b)(s+Y)-sY-6+6b,
\qquad M_5-11/5=z_b(Y).
$$
Only $Y$ exceeds $b$. The candidate therefore attains the asserted bounds. All lower diagonal moments are unchanged, which is exactly the condition for the two-block argument in the addendum.

### A polynomial below the tail

Put $Q(t)=(t+1)(t-b)(t-s)^2$. For $t>b$, let $R(t)=t^p/Q(t)$. This function is strictly decreasing and strictly convex. Indeed the four positive numbers $t+1,t-b,t-s,t-s$ have average strictly below $t$, since $1-b-2s<0$. By convexity, the sums of their reciprocals and of their inverse squares are strictly larger than $4/t$ and $4/t^2$, respectively. These inequalities say $(\log R)'<0$ and $(\log R)''>0$ for $p\le4$.

Let $\ell(t)=R(Y)+R'(Y)(t-Y)$ be the tangent at the upper node. Then $P(t)=Q(t)\ell(t)$ is a degree-five polynomial with **negative leading coefficient** $R'(Y)$. It is nonpositive on $[-1,b]$ since $\ell$ is positive there. On $t>b$ it is at most $t^p$ by convexity. It agrees with the tail integrand at all four nodes, including $b$ because the cutoff is strict.

All exceptional values occur on $D$. Integrate the minorant only on $D$, and compare with the candidate law. The moments through degree four differ by $o(1)$, and the difference of fifth diagonal moments is $Z_x-z_b(Y)+o(1)$. For each fixed $b,Y,p$ we obtain the supporting inequality

$$
E_x[X^p\mathbf 1_{X>b}]
\ \ge\ Y^p m_b(Y)+R'(Y)(Z_x-z_b(Y))+o(1).
$$

The sign of the slope proves the result. In particular, if the exceptional density tends to zero along a sequence, $Z_x$ must tend to infinity there. Conversely, bounded fifth-trace averages along even one subsequence force positive **upper** density.

### Limits of the method

As $Y$ tends to infinity, $Y^4m_b(Y)$ tends to $\kappa/(5b)=(6-b+1/b)/5$, while $m_b(Y)$ tends to zero. Thus the same construction gives the old sharp bound, now as the unbounded end of a whole family. The argument is about positive measures satisfying specified moments, not the existence of a family of cusp forms. It makes no inference from bounded logarithmic averages to bounded ordinary prime averages.

## Arithmetic check

The following dependency-free JavaScript verifies the node weights' signs, the upper weight and both higher moment formulas by clearing denominators. The proof of optimality is the tangent argument, not this grid.

```js
// Rational tests by clearing denominators. Use a JS engine with BigInt.
let count=0
for(let b=3n;b<=6n;b++) for(let Y=7n;Y<=100n;Y++){
  const d=1n+b*Y, s=6n-b-Y, k=1n+6n*b-b*b
  const N=[-d,s,b*d,Y*d]  // nodes scaled by d
  const my=[2n,-1n,1n,0n,6n] // diagonal moments multiplied by 5
  const prod=(p,r)=>[...p,0n].map((c,i)=>(p[i-1]||0n)-r*c)
  const E=p=>p.reduce((v,c,i)=>v+c*my[i]*d**BigInt(i),0n)
  for(const r of N){
    let p=[1n], den=1n
    for(const t of N)if(t!==r){p=prod(p,t);den*=r-t}
    const num=E(p)
    if(num*den<=0n) throw Error("weight")
    if(r===Y*d && num*(Y-b)*(Y+1n)*(b*Y*Y+2n*Y+b-6n)!==den*k)
      throw Error("top weight")
  }
  const P=N.reduce(prod,[1n])
  if(E(P)!==0n) throw Error("fourth")
  const xP=[0n,...P.slice(0,-1)]
  if(-E(xP)!==(31n*d+k*(Y*Y-6n*Y-1n))*d**4n) throw Error("fifth")
  count++
}
console.log(count+" exact quadrature tests passed")
```
