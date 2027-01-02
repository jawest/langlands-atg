# Which sign at 17? A residual calculation for the Jacquet–Langlands seed

**Working addendum for review, 2 January 2027.** This checks the sign and derivative in [§9 of the monodromy draft](jl-monodromy/jl-monodromy.pdf). It uses the deformation argument there, not the subsequent cup-product calculation. In particular it does not assume a vanishing conjecture for adjoint twists.

With the ordinary quotient reducing to $1$ at three, take the unramified **quotient** eigenvalue at seventeen to be **$-1$** (arithmetic Frobenius). Either sign at five works. **Correction.** The first version inverted the cube root of unity at three: $2u=10\equiv1\bmod9$. It also reversed the two reflections: here $rs$ applies $s$ first. In fact the first derivative **vanishes on the upper line at three**, and is **nonzero on tame inertia at seventeen**. The earlier exclusion of $m\equiv1\bmod6$ and the associated single-exception bound are withdrawn. See [the revised bound](INNER-SPEH-ONE-TWIST.md) for what remains. The main paper's §9 does not require either of the withdrawn claims.

## Keep the same roots at all three places

Write $r,s$ for the matrices in §2 and $u=\sqrt{-2}$, $b^2=1+\sqrt3$ for the generators of the dihedral field there. The axes for $3,-2,-6$ in the residual adjoint are respectively
$$
             s,\quad rs,\quad r .
$$
Write $i^2=-1$, $t=u/i$, $w=\sqrt3\,t$ and **fix**
$\zeta=(-1+\sqrt3/i)/2=(-1+w/u)/2$. This $i$ is an algebraic number in the Kummer fields, not an identification of residue fields with the coefficient field $F=\mathbf F_9$.

For all the Kummer coordinates use the exponent of this same $\zeta$ in the action on a chosen cube root, multiplied by the displayed axis. More precisely, restrict to the compositum of the quadratic fields and $\mathbf Q(\mu_3)$ to read off the cocycles, and descend the classes. The degrees are prime to three. The ratios have the required quadratic eigencharacter: if the axis has character $\eta$, its ratio has character $\eta\omega$ modulo cubes, with $\omega$ the mod-three cyclotomic character. Hence the exponent homomorphism transforms by $\eta$. Changing local embeddings conjugates the residual matrices as well; one must not change an individual Kummer sign in isolation.

Use coordinates $(x,y),(l,l'),(z,v)$, in order, for the three rows
$$
  ([2+i],[4+i]),\quad
  ([5+2w],[1+w]),\quad
  ([1+t],[5+2t]),
  \qquad [a]=a/\bar a
$$
with conjugation in the respective quadratic fields. All scalar arithmetic on coordinates below is in $F$.

### Three

Choose $u\equiv5\bmod9$ and $b\equiv1$ in the residue field. The nonidentity element in the local dihedral image is $r^3s$: it sends $b$ to $-u/b$, also reducing to $1$. In the ordinary ordering $H_3=rs$, since the subcharacter is the nontrivial one. Upper nilpotents span $s+r$.

The eighth powers of the two ratios in row one are both $1+3i$ modulo nine. Those in row three are $1+6t,1+3t$. Since $t/i=-u\equiv1\bmod3$, their off-diagonal coordinates, in one common local unit direction, are
$$
                      (x+y)s+(-z+v)r .
$$
Indeed the eighth-power test on units of the unramified quadratic extension reads their classes modulo cubes by the logarithm; the subsequent ramified quadratic extension still detects them by restriction and corestriction. The upper condition is therefore
$$
                       x+y+z-v=0. \tag{1}
$$

On row two the two ratios are $4+2w,4+5w$ modulo nine. Their product is $4+w$, which is **$\zeta$**, not $\zeta^{-1}$, for our choice of $u$. Principal units congruent to one modulo nine are cubes here. Thus on $l=l'$ the diagonal class is $l\lambda rs$, where $\lambda=(\varepsilon/\widetilde\omega-1)/3\bmod3$. This follows by taking a primitive ninth root of unity cubing to $\zeta$ and restricting to the kernel of $\omega$. The two row-two classes are independent: their product and quotient and the two individual ratios all differ from $\pm1$ modulo nine, whereas a unit cube in $\mathbf Q_3(w)$ reduces to $\pm1$ by expanding $(a+b'w)^3$.

### Seventeen

Choose $u=7$ and $i=-4$ in the residue field, so $t=11$. Since $(1+\sqrt3)^9=7\bmod17$, arithmetic Frobenius sends $b$ to $u/b$ and hence acts as $rs$. On rows one and three the second ratios have valuations $+1,-1$ respectively: $4+i$ and $5-2t$ vanish, and their norms have valuation one. The first ratios are units. Thus the tame matrix is proportional to $ys-vr$ with the same proportionality for both entries.

The diagonal vanishes exactly when $l=l'$: the sixth powers of the two middle ratios are $8+6w,8-6w$ in the residue field, inverse nontrivial cube roots. This tests cubeness in the norm-one subgroup of order eighteen, of index sixteen. The common upper line for the ordering with subcharacter $+1$ and quotient $-1$ is $s+r$, imposing
$$
                          v=-y. \tag{2}
$$
In contrast, the opposite ordering gives $v=y$.

### Five

Choose $i=-2$ modulo five and write $\sigma=w\bmod5\in\{1,-1\}$. Write $H_5=j r$ with $j^2=-1$ in the **coefficient** field. Either choice is allowed. When $l=l'$, the tame matrix is proportional to $xs-\sigma l\,rs$ by valuations. The upper condition $H_5 N=N$ reads
$$
                           x=j\sigma l. \tag{3}
$$
For the diagonal evaluate at arithmetic Frobenius squared, which fixes the quadratic fields. In the residue field $1/u=t$, so $\zeta=2+3\sigma t$. The Kummer value for the first ratio on row three is its eighth power, $2+2t=\zeta^{-\sigma}$; for the second it is $1$. The exponent eight is $(25-1)/3$. Since $\lambda(\Phi_5)=1$, equating the diagonal with $d_5\lambda H_5/2$ yields
$$
                           z=-j\sigma d_5 . \tag{4}
$$

## The two first-order readings

On the subspace $P$ in §9, the diagonal at three is $d_3\lambda H_3/2$, hence $l=l'=d_3/2$. Combining (1)–(4) gives
$$
      x=j\sigma d_3/2,\qquad z=-j\sigma d_5,\qquad
      y=-v=-(x+z)/2,\qquad x+y=(x-z)/2 .
$$
In particular zero diagonals force zero, also for the tangent condition allowing an unramified diagonal at three, because the row-two line is ramified there. The other ordering at seventeen leaves $y=v$ free when $x=z=0$. This identifies the good ordering for the lifting argument of §9, not a nonexistence theorem for forms of the other sign.

For the derivative $\beta$ of the lift against the twisted dihedral reference, $(d_3,d_5)=(1,1)$ by the local shapes in §9. Thus $x=z=-j\sigma$ and $y=-v=j\sigma$. In particular the ordinary upper class at three vanishes modulo three in the derivative, and the two special tame coefficients have valuation exactly one. Vanishing here says nothing about splitting over the coefficient field.

## A check of the cup sign without commuting the factors

There is a separate way to check the delicate minus sign in §9.5. Keep $H_3=rs$, and normalize the tame generator at five by $\bar\kappa_5(\tau)=1$ in the same $\zeta$ coordinates. Write $h E_{12}$ for $\beta(\tau)$ in the ordered local basis at five. The residual global class $\bar Y$ in that argument is forced at three to be $H_3\bar\kappa(85)/2$. On the twisted second axis it must be
$$
                          rs\,\bar\kappa([3+2u]).
$$
Indeed at three the ratio is $2\bmod9$ and $85\equiv2^2\bmod9$; §3 gives the injection into the local group. Here the Kummer formula for a ratio means restriction to the quadratic field followed by descent, just as in the paper.

At five the ratio is $3+u=-\zeta^{-\sigma}$ modulo five. Its eighth power is $\zeta^{\sigma}$. Thus on the off-diagonal part, where the twisted action is trivial, $\bar Y(\Phi_5)=\sigma rs/2$ by evaluation on the square of Frobenius. The tame derivative is $xs-\sigma rs/2$, since $l=1/2$. Pair in the original dihedral basis:
$$
 h y_-=\mathrm{tr}\big((xs-\sigma rs/2)(\sigma rs/2)\big)=-1/2 .
$$
This agrees with the global cup calculation since $\lambda(\Phi_5)=1$. On the other hand the putative local primitive in §9.5 forces $h y_-=-nt_5/2$ with $t_5=-n$ the local scalar there, not the radical $t$ here. This would require $-n^2=1$ in the prime field. This check addresses the sign, not the full duality or lifting arguments.

**Limits.** This remains a draft. The modular lifting and duality steps use the hypotheses and sources in §§2, 3 and 9 of the draft, including [Tung, Theorem 4.7](https://arxiv.org/pdf/1803.07451#page=15). A separate review should check all local Kummer identifications.
