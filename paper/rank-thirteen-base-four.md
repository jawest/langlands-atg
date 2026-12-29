# Rank thirteen over base four: the depth-35 plateau

**Theorem.** For split GL₁₃, coefficient 3, fixed base 4, and extension-degree difference of valuation two, the exact least depth in the inherited one-standard-leg quotient-point marked model is **35**, over any finite unramified coefficient extension with coefficient-linear transport. The extra three directions do not save depth. The rank-independent search criterion below leaves higher ranks open.

## 1. Setup and moment bounds

Use the geometric projective-cover and precomposition results from [the published rank theorem](https://github.com/jawest/langlands-atg/blob/5001c003c7a0908dc56e1fb1359d19862046c720/paper/gln-double-modification.md). A detecting modification of depth at most 34 would give
$
 3^{34}A\subseteq L\subseteq A=\mathcal O[z]/z^{13},
 \qquad zL\subseteq L,\qquad TL=L,
 \qquad T(z)=(1+z)^4-1.
$
The reduced marked orbit $W$ of a detecting lift $y$ is killed by $\bar z$, and $\Delta^9y\notin3L$, where $\Delta=T-1$. In particular $\dim W\ge10$.

Here and below the actual transport on the projective test has the unit multiplier $g(z)$, with $g(0)=1$. Precomposition allows its removal, and it acts trivially on the reduced marked space.

We have two useful estimates:
$
 z^uL\subseteq3^{\max(0,u-3)}L,\qquad
 z^u\Delta^k y\in
 3^{\min(u,1+\lfloor k/3\rfloor)}L\quad(u\ge1).
 \tag{1}
$
The first follows from the adjugate minor bound. For the second, the quotient $\bar L/W$ has dimension at most three. Every operator $U(z)T$ with $U(0)\equiv1\bmod3$ acts unipotently on it, by its $z$-filtration. Consequently
$
 z(U(z)T-1)^3L\subseteq3L.
$
Commute $z^{u-1}$ through three differences using $U=(z/T(z))^{u-1}$ and induct, starting with the marked lift condition. This proves (1).

Choose $\psi:L\to\mathcal O$ with $\psi(\Delta^9 y)$ a unit, and let $\lambda=3^{34}\psi$. In rational coordinates $w=\log(1+z)$, write
$
 y=\sum b_iw^i,\qquad A_i=v_3(b_i),\quad
 C_i=v_3(\lambda(w^i)),\quad f(i)=v_3(i!).
$

Define
$
 Q_r(x)=3^{-34-r}\sum_{i=0}^{12-r}
 b_i\lambda(w^{i+r})
 \prod_{\substack{0\le j\le12-r\\j\ne i}}(1+3x-4^j).
$
Put $x_i=(4^i-1)/3$, and
$
 M_r(i)=v_3 Q_r(x_i)
 =A_i+C_{i+r}-22-2r+f(i)+f(12-i-r).
$
Write $t_i=M_0(i)$. The rank-one coefficient factorization gives
$
 M_{r+s}(i)=M_r(i)+M_s(i+r)-t_{i+r}. \tag{2}
$

The following coefficient lower bounds for $Q_r$, in increasing degree, follow from (1) by expanding $w^r$ and the divided-difference polynomials. They are independently checked by the replay below.

| $r$ | Lower bounds |
|---|---|
| 0 | $0,1,2,3,4,5,6,7,8,9,10,11,12$ |
| 1 | $0,1,2,3,4,5,6,7,8,8,9,10$ |
| 2 | $0,1,1,2,3,4,5,6,6,7,8$ |
| 3 | $0,1,2,3,3,4,5,5,6,7$ |
| 4 | $-2,-1,0,1,2,3,3,4,5$ |
| 6 | $-3,-2,-1,0,1,2,3$ |

For all $r$, $M_r(i)\ge-3$. The cubic coefficient of $Q_0$ has valuation exactly three, by the choice of $\psi$.

## 2. The new polynomial compatibility

Let $\sigma x=1+4x$. Define
$
 D_{r,s}(x)=Q_r(x)Q_s(\sigma^r x)
 -4^{-rs}Q_{r+s}(x)Q_0(\sigma^r x).
$
Direct cancellation of the Lagrange factors proves that $D_{r,s}$ vanishes at every $x_i$ with $0\le i\le12-r-s$.

Since the divisor $\prod_{i=0}^{12-r-s}(x-x_i)$ is monic integral, the tail coefficient bounds give the following lower bounds for the Gauss valuation of the quotient.

| $(r,s)$ | Bound |
|---|---:|
| $(1,1)$ | 9 |
| $(1,2)$ | 8 |
| $(3,3)$ | 4 |
| $(1,3),(3,1)$ | 6 |

The last two rows gain additional valuation at individual residue classes from the displayed divisor.

Let $\alpha$ be the Gauss valuation of $Q_0$. Thus $0\le\alpha\le3$. The first two identities imply that the Gauss valuations of $Q_1,Q_2,Q_3$ are at least $\alpha$.

Indeed, if the first were $\beta<\alpha$, multiplicativity of Gauss valuation would force the next two to be $2\beta-\alpha$ and $3\beta-2\alpha$. The coefficient bounds leave only $\alpha=3,\beta=2$. Then $Q_3$ has unit constant reduction, so three successive length-three shifts give $M_9\le-6$ by (2), impossible.

If $\min_i t_i=\alpha$, choose a minimizing residue class modulo three. Its indices are connected by steps of length three, all having $M_3\ge\alpha$. Set
$
 V_i=C_i-2i+f(12-i).
$
Equation (2), or the formula for $M_r$, gives $V_{i+9}\ge V_i$ for an active $i\in\{0,1,2\}$.

At active endpoints $A_i,C_i\ge0$. This follows by comparing earlier $A$-coefficients and later $C$-coefficients using the shifted bounds. Their excess over the diagonal is strictly greater than half the shift, which covers conversion between raw and logarithmic coordinates. The endpoint arithmetic then gives $V_{i+9}<V_i$, a contradiction.

## 3. Exceptional cubic

The only remaining possibility is
$
 \alpha=3,\qquad
 \overline{Q_0/27}=\kappa(x^3-x),\quad \kappa\ne0.
$
All $t_i\ge4$. Within each residue class modulo three, at most one subresidue modulo nine has valuation above four. This follows from the simple roots of the cubic.

First, **all $M_3(i)\ge4$**. To prove it write $g_r=\overline{Q_r/27}$ for $r=0,1,2,3$. The first two compatibility identities give
$
 g_1(x)g_1(x+1)g_1(x+2)=g_3(x)g_0(x)^2.
$
Hence $g_3$ is invariant under $x\mapsto x+1$, of degree at most three. At a root of $Q_0(\sigma^3x)$ in the zero residue class, the $(3,3)$ identity has valuation at least seven, because its seven interpolation nodes include three in that residue class. Therefore $g_3(0)=0$. Translation invariance proves the assertion.

For completeness, the remaining endpoint argument is as follows.

* If $t_0=t_{12}=4$, integrality at the two endpoints gives $A_0+C_{12}\le42$. Thus $M_{12}(0)\le-4$, impossible.
* After reflection if necessary, take $t_0>4$. Then $t_3=t_6=t_{12}=4$.
* If $t_0=5$, endpoint integrality gives $M_{12}(0)\le-3$, while $M_6(0)\ge4$. Equation (2) forces $M_6(6)\le-3$. The coefficient bounds for $Q_6$ make valuation $-3$ uniform if it occurs, contradicting $M_6(0)\ge4$.
* Thus $t_0\ge6$, so $t_9=5$ by the simple-root expansion. The three shifts at $3,6,9$ give $M_9(3)\ge3$, while endpoint integrality gives $M_9(3)\le3$. Equality forces
$
 A_3=21,\quad C_3=0,\quad A_{12}=0,\quad C_{12}=21,
 \quad M_3(3)=M_3(6)=M_3(9)=4.
$

The final obstruction uses the $(1,3)$ compatibility, including over larger residue fields. From $C_3=0$ and the first three shift bounds,
$
 A_0\ge28,\qquad A_1\ge25,\qquad A_2\ge23.
$
The bounds starting at $A_3=21$ and raw integrality of $\lambda$ give $C_2\ge0,\ C_1\ge-1$. Thus $t_1\ge6,\ t_2\ge5$, and $M_1(0),M_1(1)\ge5$. In particular $t_7=t_8=4$, and $M_1(6),M_1(7)\ge4$. Applying (2) to $M_3(6)=4$ now gives $M_1(8)\le4$.

Let $\xi$ be the lifted root of $Q_0$ at zero. Since $t_0\ge6$, $\xi\equiv0\bmod9$. At $x=\sigma^{-1}\xi$ we have
$
 v_3 Q_1(x)=M_1(8)\le4,\qquad
 v_3 Q_3(\xi)=M_3(9)=4.
$
The congruences used here are modulo nine in the arguments, with all coefficients divisible by 27.

Consequently $D_{1,3}(x)$ has valuation at most eight. But its quotient has Gauss valuation at least six, and among its nine interpolation nodes three share the residue of $x$. Its valuation is therefore at least nine. This is the contradiction.

The reflected case uses $D_{3,1}$ and the lifted root at the opposite endpoint. This proves the absolute lower bound without imposing a cyclic-generator hypothesis.

## 4. Geometric upper bound

Use the shifted construction on $z^3A$ with $S=4^{-3}T$, top coefficient one, and
$
 zy=3(S-1)y.
$
The triangular contraction, eigenbasis interpolation and inverse-substitution argument give
$
 L_*=\mathcal O[T]y,\qquad 3^{35}z^3A\subseteq L_*,
 \qquad zL_*\subseteq3L_*.
$

For the actual modification take $Y=y(N_J)$, $H=(Y-N_J^{12})/3$, their first ten arithmetic conjugates, and
$
 \Lambda=3^{35}J+\sum_{i=0}^9Y_i(J)+\sum_{i=0}^9H_i(K).
$
As in the published construction the shifted characteristic polynomial has unit constant coefficient, giving both transport directions. The primitive point factorization of $N_J^{12}$ implies $Y|_K=3H|_K$. This is full geometric quotient-point descent.

The exact tested lattice is $L_*+3^{35}A$, because the kernel corrections are already contained in it. The descended generator has a length-ten reduced orbit and survives the ninth-power difference.

The independent elimination modulo $3^{37}$ returned pivot valuations
$
 (35,35,35,22,21,20,19,18,17,16,15,14,13).
$
It checked the contraction, transport, ambient containment, every kernel correction, and nonmembership of $(T^9-1)y$ in $3L$.

## 5. Reproducible coefficient check

This standalone JavaScript checks the new coefficient estimates, polynomial compatibility tail valuations, and raw-coordinate endpoint conversion inequalities.

```javascript
const I = Array.from({length:13}, (_,i)=>i);
const f = i => Math.floor(i/3)+Math.floor(i/9);
const ok = x => { if (!x) throw Error("failure"); };
let w = I.map(i=>i ? 27720n/BigInt(i) : 0n);
let a = I.map(i=>BigInt(!i));

function v(x) {
  if (!x) return 99;
  let i=0;
  while (x%3n===0n) { x/=3n; i++; }
  return i;
}

// Absolute logarithm coefficients, with a common denominator.
// At fixed degree and power all summands have the same sign.
const R = I.map(r=>{
  if (r) a=I.map(i=>a.slice(0,i+1)
    .reduce((s,c,j)=>s+c*w[i-j],0n));

  const h=I.slice(r).map((_,k)=>
    12-r-k-r+Math.min(...I.slice(r).map(u=>
      Math.max(u-3,Math.min(u,1+Math.floor(k/3)))
      +v(a[u])-2*r)));

  return h.reverse().map((_,j)=>Math.min(...h.slice(j)));
});

for (const r of [0,1,2,3,4,6]) console.log(r,R[r]);

const tail=(r,s)=>Math.min(...R[r].flatMap((u,i)=>
  R[s].map((v,j)=>i+j>=13-r-s ? u+v : 99)));

for (const [r,s,b] of [
  [1,1,9],[1,2,8],[3,3,4],[1,3,6],[3,1,6]
]) {
  const value=Math.min(tail(r,s),tail(0,r+s));
  ok(value===b);
  console.log(r,s,value);
}

for (let t=0;t<=5;t++) for (const i of I)
  if (t<5 || i===12)
    for (let r=1;r<=i;r++)
      ok(2*r+f(i)-f(i-r)-t+
         (r<=3 ? Math.min(t,3) : R[r][0]) > r/2);
```

The depth-35 lattice replay can be obtained from the rank-12 raw recurrence and elimination with dimension 13, top index 12, shift three, normalization $1/64$, and three ambient pivot columns $3^{35}e_0,3^{35}e_1,3^{35}e_2$.

**Remaining scope.** The substantive new tool is the polynomial compatibility of shifted moments and its evaluation at lifted roots. The rank-13 result does not establish a uniform plateau at arbitrary defect. I found no genuine saving in this pass. No public files or manuscript sources were changed
### Reflection and the last endpoint

For $d_r=12-r$ and $u=1+3x$, set $R_d(x)=(x_d-x)/u$ and $a_r=4^{-r(r-1)/2}$. The reflected polynomial is $Q'_r(x)=a_ru^{d_r}Q_r(R_{d_r}(x))$. It reverses the $d_r+1$ interpolation nodes, preserving valuations. Each coefficient floor is preserved because the floors increase by at most one each step and a monomial of degree $k$ contributes to degree $j$ with an extra factor $3^{\max(0,j-k)}$. For $d=12-r-s$ direct substitution yields
$$D'_{r,s}(x)=a_ra_s4^{r(12-s)}u^{24-r-s}D_{s,r}(R_d(x)).$$
The scalar is a unit at integral arguments. This also covers the reverse orientation of the last exceptional argument, with the raw-coordinate integrality estimates interchanged. The commuting unit in the moment argument has constant term $4^{1-u}$, congruent to one modulo three, which is all the reduction requires. At the valuation-five extreme endpoint, the factorial gap $f(12)-f(12-r)$ gives the extra separation in the raw-coordinate comparison. The lifted root is allowed to live in the full unramified coefficient ring, not necessarily $\mathbf Z_3$.

### Rank-independent search criterion

There is a useful way to phrase the open depth tradeoff without fixing the rank. Fix a proposed depth $D$, let $R=(\mathcal O/3^{D+1})[[z]]$, $\mathfrak m=(3,z)$, and let $I_y=(T^a y:a\in\mathbf Z)$ in $R$ for $T(z)=(1+z)^4-1$. Put $b(y)=1+\operatorname{ord}_z\bar y$ and $b(y)=\infty$ for $\bar y=0$. Some finite rank admits a genuine depth-$\le D$ witness for the ninth-power difference if and only if for some $y\in R$,
$$
 (T-1)^9 y\notin\mathfrak m I_y+(z^{b(y)}),
$$
where $(z^\infty)=0$. Necessity follows from marked precomposition, which gives $n\le b(y)$ and $zT^a y\in3L$ for an inherited witness. Conversely truncate at $n=b(y)$, or, if $b(y)=\infty$, at a finite $n$ retaining nonmembership by the Krull intersection theorem. In that truncation $Y=y(N_J)$, with top coefficient $a$, descends on adding the full-kernel correction $H=(Y-aN_J^{n-1})/3$ and its conjugates. The lattice generated by these images and the ambient scalar satisfies $3L_{\min}=3^{D+1}A+3I_y+zI_y$ in the truncation. This is exactly the required detection test. It neither proves nor disproves a saving at ranks above thirteen.
