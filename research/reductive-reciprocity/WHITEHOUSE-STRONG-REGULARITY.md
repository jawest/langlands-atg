# Strong regularity is not simple spectrum of the twisted square

**Correction and support supplement to [the shell proof](WHITEHOUSE-QUADRATIC-SHELLS.md).** The [referee report, §§1 and 4](https://github.com/jawest/langlands-atg/blob/68c42ae7246be941a8fcbcecc77a75de1deb1e7a/research/reductive-reciprocity/WHITEHOUSE-SHELLS-REFEREE.md) supplies a useful check of the integral and its reduction. The condition used in its script is sufficient, not necessary. [Whitehouse §2.1, p. 296](https://numdam.org/item/AST_2005__302__291_0.pdf#page=7) asks for an **abelian twisted centralizer**. The extra determinant coordinate in [§2.4, p. 298](https://numdam.org/item/AST_2005__302__291_0.pdf#page=9) matters here.

## The two planes

Keep the quadratic notation of [§7.1](https://numdam.org/item/AST_2005__302__291_0.pdf#page=107): $c,d,e\in F^\times$, $\beta=a+b\sqrt D\in E^\times$, $E/F$ unramified quadratic, residue characteristic odd. The precise test for this family is
$$
 b\ne0,\qquad c\ne d,\qquad (c+d,a)\ne(0,0).
$$
In particular **one** of $c=-d$ and $a=0$ is allowed.

Group the outside and middle coordinates into planes, with matrices $M_1=\mathrm{diag}(c,d)$ and $M_2=A$. On each plane $J$ is the standard alternating matrix $K$ up to sign. In the first coordinate the twisted centralizer equation is preservation of the form matrix $\gamma J$ by $g(\gamma J)g^t$ (writing $\gamma$ for its GL block). In the second it requires **$\det g=1$**. The independent scalar of the centralizing element is free.

The square has spectra $\{c/d,d/c\}$ and $\{\beta/\bar\beta,\bar\beta/\beta\}$. If $b\ne0$ and $c\ne d$, these spectra can intersect only at $-1$: a base-field element of norm one in $E$ is $\pm1$. Intersection occurs precisely at $c=-d,\ a=0$. Away from that intersection the spectra are disjoint **between** planes, which suffices to make the centralizer block diagonal. It is not necessary for the eigenvalues **within** either plane to be distinct.

For a block $H$ on a plane, $HKH^t=(\det H)K$ gives
$$
 (\det H) H M_i H^{-1}= M_i .
$$
At least one $M_i$ has nonzero trace, so its block has determinant one. The total determinant then forces the same on the other block. Both blocks therefore commute with the respective regular semisimple $M_i$. The full centralizer is the connected torus $\mathbf G_m\times E^1\times\mathbf G_m$, with the last coordinate free. The excluded cases really fail: $b=0$ or $c=d$ leaves a copy of $\mathrm{SL}_2$ on the scalar plane; when both traces vanish the combined form is symmetric nondegenerate, leaving a nonabelian special orthogonal group.

This calculation also explains why one must not drop the extra GL₁: on just one trace-zero plane a determinant-minus-one isometry would survive without the product constraint. The centralizer measure is unchanged in the extra cases: use the [matched kernel-four, compact-index-four calculation](WHITEHOUSE-CENTRALIZER-MEASURES.md), not simply a choice of volume for one factor. Neither $m$ nor $t$ becomes infinite on these cases. The shell proof uses only the nonvanishing of $b$, $c-d$ and $c\beta-d\bar\beta$ and the torus calculation, so its integral extends without modifying the sum.

## What the support and sign arguments actually require

Write $j=v_E(\beta)$, $v_E(\pi)=1$. On support one must have $v(c)=v(d)=u$ and $u+v(e)+j=0$. Otherwise the twisted Levi cannot meet the hyperspecial by the character tests $c/d$ and $cde^2N\beta$. On the extension-field side the two eigenvalues have valuations $v(c)+v(e)+j$ and $v(d)+v(e)+j$; they must both vanish. On the mixed side use the adjoint eigenvalue $c/d$ and the descending character $(H,\beta)\mapsto\det H\,N\beta$. Thus both targets vanish too.

On support apply the twisted conjugation in [the report §4, R3](https://github.com/jawest/langlands-atg/blob/68c42ae7246be941a8fcbcecc77a75de1deb1e7a/research/reductive-reciprocity/WHITEHOUSE-SHELLS-REFEREE.md): outside product $\pi^u$, middle $\pi^{\lfloor j/2\rfloor}\mathrm{diag}(\pi^{j\bmod 2},1)$. This yields the integral unit data $c_0=c/\pi^u,d_0=d/\pi^u,\beta_0=\beta/\pi^j,e_0=e\pi^{u+j}$, with the two rational labels exchanged if $j$ is odd. Use the **normalized** depths $h_0=v(b)-j$, $m_0=v(c-d)-u$, $t_0=v_E(c\beta-d\bar\beta)-u-j$.

Assume the matched hyperspecial normalization and the **unweighted** unit lemma for this Levi datum, in its range of validity ([Waldspurger I §6.4](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=137)), and the opposite factors on the two classes from the nontrivial endoscopic character. The unit identity for the torus is then
$$
 1=\Delta_0 q^{-h_0}\sum_{r=0}^{h_0}(-1)^r n_r
 =\Delta_0(-1)^{h_0},\qquad n_0=1,\quad n_r=(q+1)q^{r-1}\ (r>0).
$$
Consequently the required factor is fixed at **each** depth, not by extrapolation from depth one. The label swap restores $(-1)^{v(b)}$ for the original representative. Off support the equality is $0=0$ and this argument does **not** compute a transfer factor there. No off-support sign is needed. A direct computation without the unit lemma would be a different proof; a single depth-one value does not supply it without a propagation argument. The elementary integral evaluation for odd $q$ is distinct from checking the scope of the cited transfer theorem and auxiliary choices.

## Boundary regressions

Take $F=\mathbf Q_p$ for $p=3,5$, $D=2$, $b=d=e=1$. Both $(c,a)=(-1,p)$ and $(p-1,0)$ have a repeated eigenvalue of the square, connected centralizer of dimension three, and $(h,m,t)=(0,0,1)$. The five-dimensional integral check below returned $2(1-p^{-2})$, i.e. $16/9$ or $48/25$. At $(-1,0)$ the centralizer has dimension seven, and no regular formula is asserted.

Run with [the pinned referee script](https://github.com/jawest/langlands-atg/blob/68c42ae7246be941a8fcbcecc77a75de1deb1e7a/research/reductive-reciprocity/checks/check_whitehouse_shells_referee.py) in the current directory. This deliberately bypasses its stricter simple-spectrum filter. The dimension computation tests the Lie algebra, **not** connectedness; the latter follows from the two-plane proof.

~~~python
from runpy import run_path
w=run_path("check_whitehouse_shells_referee.py")
F=w["Fr"]
for q in (3,5):
 w['use'](q,2)
 for c,a in [(-1,q),(q-1,0),(-1,0)]:
  c,a,b,d=map(F,[c,a,1,1])
  dim=w["twisted_centralizer_dim"](w["gl4_part"](c,a,2*b,b,d))
  if a==0 and c==-1:
   print(q,c,a,dim);assert dim==7; continue
  L,boxes=w['lhs'](c,a,b,d,mode=5)
  print(q,c,a,dim,L,boxes)
  assert L==2*(1-F(1,q*q)) and dim==3
~~~
