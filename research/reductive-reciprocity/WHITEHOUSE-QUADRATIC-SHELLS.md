# Two coordinates for the quadratic twisted weighted integral

**Review draft.** Here is a direct argument for the integral calculation left as (H) in [the independent comparison, §7](https://github.com/jawest/langlands-atg/blob/cebc4920c3d93495025ac8a0f6085df489973fb7/research/reductive-reciprocity/WHITEHOUSE-REFEREE.md). It uses neither the recurrences in Whitehouse §7.2 nor a general weighted fundamental lemma. It covers the **integral representatives** in [Whitehouse §7.1, pp. 396–397](https://numdam.org/item/AST_2005__302__291_0.pdf#page=107), strongly regular as there, in odd residue characteristic. We take the two rational representatives, hyperspecial measures, discriminant normalization and rank-one real weight as in [the index comparison](WHITEHOUSE-EXTENSION-INDICES.md). No assertion here about other Levi pairs, global stabilization or Lean.

**Review update.** The [independent tail proof and integration tests](https://github.com/jawest/langlands-atg/blob/68c42ae7246be941a8fcbcecc77a75de1deb1e7a/research/reductive-reciprocity/WHITEHOUSE-SHELLS-REFEREE.md#2-proof-of-the-signed-tail-identities-for-all-q-h-and-k) support this calculation. Use [the corrected two-plane criterion and support reduction](WHITEHOUSE-STRONG-REGULARITY.md) instead of the report’s simple-spectrum test. The latter omits two strongly regular families. The matched centralizer volume in §1 is the [kernel-four, compact-index-four computation](WHITEHOUSE-CENTRALIZER-MEASURES.md).

## The identity

Write $v(\pi)=1$, $|x|=q^{-v(x)}$, $\mathcal O$ for the integers, $E=F(\sqrt D)$ with $D$ a nonsquare unit. Take $c,d,e$ units and $\beta=a+b\sqrt D$ a unit of $E$, with
$$
 A=\begin{pmatrix}a&Db\\ b&a\end{pmatrix},\quad
 \gamma=(c,A,d;e),\qquad
 \gamma'=(c,P^{-1}AP,d;e),\quad P=\mathrm{diag}(\pi,1).
$$
Put $h=v(b)$, $m=v(c-d)$ and $t=v_E(c\beta-d\bar\beta)$, with $v_E(\pi)=1$. These are finite on the locus in question. If $h>0$ then $a$ is a unit and $t=\min(h,m)$; if $h=0$ and $m>0$ then $t=0$. **Do not** impose the minimum rule when $h=m=0$: $t$ can be arbitrarily large there.

For $R_Q(n)=n-\sum_{r=1}^n Q^{-r}$ the claim is
$$
 (-1)^h\big(r_M^G(\gamma\alpha)-r_M^G(\gamma'\alpha)\big)
 =R_q(m)+2R_{q^2}(t).
$$
These are exactly the evaluated base-field and extension-field integrals on p. 397, **not** two copies of each actual rank-one integral. The extension-field logarithm to base $q$ counts a shell twice. The point of the proof is that a single quadratic form measures the two outer minors, and changing variables at depth $m$ makes the alternating sum on the tree explicit.

## 1. Fix a vertex

Use Levi–unipotent–compact order in Iwasawa integration. For a Levi element $(u,C,v_0;w)$ the twisted Levi blocks are $c/(uv_0), C^{-1}AC/\det C,d/(uv_0)$ and the last scalar is $euv_0\det C$ (replace $A$ by $P^{-1}AP$ for the second orbit). Thus $uv_0$ and $\det C$ must be units; the two free split coordinates are removed by the centralizer. In the two orbits the lattices $C\mathcal O^2$ and $PC\mathcal O^2$ have determinant valuations zero and one respectively. This picks exactly one lattice per vertex of the corresponding parity. The compact norm-one factor has mass one: integrating an invariant function over the quotient by it gives the same sum as counting these lattices **before** quotienting. This is not a count of orbits of vertices.

At distance $j$ the lattices up to homothety are $\mathcal O v+\pi^j\mathcal O^2$ for primitive $v$. Identify $\mathcal O^2$ with $\mathcal O_E$: multiplication by units is transitive on the primitive vectors and commutes with $A$. Hence one may use
$$
 A_j=\begin{pmatrix}a&Db\pi^j\\ b\pi^{-j}&a\end{pmatrix}.
$$
Indeed the lattice basis can be chosen as a commuting unit times $\mathrm{diag}(1,\pi^j)$ up to scalar; a compact change of basis does not affect the integral. The middle block may acquire an overall unit from the determinant, irrelevant in the calculation below. Integrality is exactly $0\le j\le h$. The sphere sizes are $n_0=1$, $n_j=(q+1)q^{j-1}$ for $j>0$ (count primitive lines modulo $\pi^j$). The Levi square-root discriminant is $q^{-h}$: the ratio of the two middle eigenvalues gives the two moving root directions, the other moving factors are units since 2 is invertible. Thus the signed masses, including $(-1)^h$, are
$$
 p_j=(-1)^{h+j}q^{-h} n_j,\qquad \sum p_j=1.
$$

## 2. The two minors have the same depth distribution

Divide the three GL blocks by the last one for conjugation on the radical. Write $C_0=c/d$, $T$ a unit multiple of $A_j$, $K=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$, and $n$ with upper blocks $(x,y,Z)$ in positions $(12,23,13)$, $x$ a row and $y$ a column. Set
$$
 B=C_0\,\mathrm{adj}(T)-T,\qquad Q(x)=xTKx^t.
$$
Then $v(\det B)=2t$, and
$$
 vQ(x)=h-j+2\min(v(x_2),j+v(x_1)).
$$
Indeed the two squares occur in the ratio $-D\pi^{2j}$, so there is no leading cancellation. Since $B$ commutes with $T$ and $BKB^t=(\det B)K$, we have $Q(xB)=(\det B)Q(x)$.

Let $\theta$ be conjugation by the twisted Levi element. Direct multiplication with [the matrix on p. 297](https://numdam.org/item/AST_2005__302__291_0.pdf#page=8) gives the three blocks of $n^{-1}\theta(n)$:
$$
 r=C_0 y^t K T^{-1}-x,\qquad s=TKx^t-y,\qquad
 H=(C_0-1)Z-C_0xy-xs .
$$
Thus $u=xB=rT+C_0s^tK$ and integrality is equivalent to $u,s,H$ integral. The triangular change of variables has absolute Jacobian $|\det B|\cdot|C_0-1|$, exactly the radical factor of the square-root discriminant (opposite radical contributes the reciprocal eigenvalues, all units). We can therefore take $u,s,H$ independent uniform on their integral boxes. In particular $x=uB^{-1}$.

Let $w(x)=\log_q\max(1,\|x\|_\infty)$; $w(y)=w(x)$ since $T,K$ are integral invertible. The two logarithms averaged in [Lemma 4.5](https://numdam.org/item/AST_2005__302__291_0.pdf#page=22) cut out the depth bounds on $Z$ and $xy-Z$ respectively, together with $w(x)$. But
$$
 Z=\frac{H+C_0Q(x)}{C_0-1}-xs,\qquad
 xy-Z=-\frac{H+Q(x)}{C_0-1}.
$$
The shift $xs$ costs at most $w(x)$, and multiplication by $C_0$ preserves Haar measure. Hence the two logarithms have the same distribution. **No independence between them is needed.** For either logarithm $L$ and integer $\ell\ge0$, its conditional cumulative mass is
$$
 \Pr(L\le\ell\mid x)=
 {\bf1}_{w(x)\le\ell}\begin{cases}
 q^{\ell-m}{\bf1}_{vQ(x)\ge0}, & \ell<m,\\
 {\bf1}_{vQ(x)\ge m-\ell}, & \ell\ge m.
 \end{cases}
$$

## 3. Switch coordinates at the central depth

Let $F_j(k)=\Pr_{y\in\mathcal O^2}(vQ(y)\ge k)$ and $F(k)=\sum p_jF_j(k)$, with $F(k)=1$ for $k\le0$. Write $P(\ell)$ for the signed sum of the cumulative masses above. Then
$$
 P(\ell)=
 \begin{cases}
 q^{\ell-m+2\ell-2t}F(2\ell), & \ell<m,\\
 F(2t+m-\ell), & \ell\ge m.
 \end{cases}
$$

* Below $m$, integrate in $x$. The bounds on $x,Q(x)$ already force $xB$ integral: the scalar part of $B$ is divisible by $\pi^m$, and the nonscalar part of $xB$ has both valuations at least $h-j+\min(v(x_2),j+v(x_1))\ge0$. Scaling $x=\pi^{-\ell}y$ gives the first line including the Jacobian.
* At or above $m$, use $u$. If $h>0$ set $i=h-j$, $d_u=\min(v(u_2),j+v(u_1))$. The quadratic condition says $i+2d_u\ge2t+m-\ell$. The entries of $u\,\mathrm{adj}(B)$ have valuation at least $\min(m,i+d_u)\ge 2t-\ell$, since $m+\ell\ge2t$. So $w(x)\le\ell$ is automatic. If $h=0$ the same conclusion follows directly from $vQ(x)=2\min v(x_i)$.

## 4. Alternating shells

Set $z=q^{-1}$ and $A_r=(1+z)z^{-r}-z$. The only sums needed are
$$
 F(2r-1)=z^{2r},\qquad F(2r)=z^{2r}A_{\min(r,h)}\quad(r\ge1),\qquad F(0)=1.
$$
To check them put $i=h-j$, $s_i=\lceil(k-i)/2\rceil$ and $[a]_+=\max(a,0)$. The $i$th summand of $F(k)$ is
$$
 (-1)^i z^{i+[s_i]_+ +[s_i-h+i]_+}
 \begin{cases}1+z&i<h,\\1&i=h.\end{cases}
$$
For odd $k=2r-1$ pair $i=2a,2a+1$ for $a<r$; for even $k=2r$ retain $i=0$ and pair $2a-1,2a$ for $1\le a\le r$. In each pair the exponents agree. For $r\le h$ and $h\ge2r$ the remaining geometric tails are $z^{2r}$ and $-z^{2r+1}$ respectively, the latter in addition to $(1+z)z^r$. If $r\le h<2r$ the same remainders come from the last endpoint: for even $h$ the final exponents in the odd and even sums are both $2r$, with coefficients $1$ and $-z$ after cancellation; for odd $h$ they are $2r-1,2r+1$ with coefficients $z,-1$. For $r>h$ both positive parts can be evaluated without truncation, giving a factor $z^{2(r-h)}$ relative to $r=h$ (for $h=0$ use $F_j$ directly).

Finally suppose $m>0$, so $t=\min(h,m)$. Write $S_n=\sum_{i=1}^n z^i$. The loss relative to the base-field cumulative masses below $m$ is
$$
 \sum_{\ell<m,\ \ell\ge0}z^{m-\ell}(1-z^{2t}A_{\min(\ell,h)})
 =(1-z^{t+1})S_t
 =\sum_{r=1}^t z^{2r}(A_r-1).
$$
The first equality follows by summing the geometric series at $m=t$; for $m>t=h$ the expression is fixed under $X\mapsto zX+z(1-z^{2t}A_t)$. Thus this loss cancels exactly the excess of the even shells above the switch. Summing $1-P(\ell)$ gives
$$
 m-S_m+2t-2\sum_{r=1}^t z^{2r}.
$$
If $m=0$ and $h>0$ then $t=0$; if $m=h=0$ then $A_0=1$, and the paired tails directly give the same formula at every $t$. This proves the claimed evaluation.

<details><summary>Exact checks of the shell identities (Python, standard library)</summary>

~~~python
from fractions import Fraction as F
for q in (3,5,7,9,11,13,25):
 z=F(1,q)
 def A(l):return (1+z)*q**l-z
 def H(h,u):
  def f(i):
   r=(u-i+1)//2
   return z**(max(0,r)+max(0,r-h+i))
  return sum((-z)**i*(1+z if i<h else 1)*f(i) for i in range(h+1))
 for h in range(25):
  tail=[H(h,u) for u in range(49)]
  for l in range(1,25):
   assert tail[2*l]==z**(2*l)*A(min(l,h))
   assert tail[2*l-1]==z**(2*l)
  for m in range(25):
   t=min(h,m)
   raw=m+2*t-sum(z**(m-l+2*t-2*l)*tail[2*l] for l in range(m))-sum(tail[1:2*t+1])
   assert raw==m-sum(z**i for i in range(1,m+1))+2*(t-sum(z**(2*i) for i in range(1,t+1)))
print("8400 tails and 4375 depth pairs OK")
~~~

The check covers the minimum regime. The exceptional regime $h=m=0$ uses the ordinary two-dimensional ball distribution. For direct integration tests independent of these tail sums see [the eight classes over the 5-adics](https://github.com/jawest/langlands-atg/blob/cebc4920c3d93495025ac8a0f6085df489973fb7/research/reductive-reciprocity/checks/check_whitehouse_referee.py).
</details>
