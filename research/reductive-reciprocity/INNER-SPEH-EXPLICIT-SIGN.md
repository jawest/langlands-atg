# Which sign at 17? A residual calculation for the Jacquet–Langlands seed

**Working addendum for review, 2 January 2027.** This checks the sign and derivative in [§9 of the monodromy draft](jl-monodromy/jl-monodromy.pdf). It uses the deformation argument there, not the subsequent cup-product calculation. In particular it does not assume a vanishing conjecture for adjoint twists.

With the ordinary quotient reducing to $1$ at three, take the unramified **quotient** eigenvalue at seventeen to be **$-1$** (arithmetic Frobenius). Either sign at five works. There are two useful consequences of keeping the relative normalizations in the Kummer calculation:

* the first-order upper class of the modular lift at three is nonzero, whereas the first-order tame class at seventeen is zero;
* for this seed, writing $W=\mathrm{Ad}^0 R_0$ and $G=G_{\mathbf Q,S}$ with $S=\{2,3,5,17,\infty\}$, the proposed sharper vanishing is
$$
    H^2(G,W(m))=0
    \quad (m\ge3,\quad m\not\equiv5\pmod 6).
$$
The **remaining** congruence class is not asserted to be nonzero. The cup-product argument in the draft is still needed there.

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

Choose $u\equiv5\bmod9$ and $b\equiv1$ in the residue field. The nonidentity element in the local dihedral image is $rs$: it sends $b$ to $-u/b$, also reducing to $1$. In the ordinary ordering $H_3=-rs$, since the subcharacter is the nontrivial one. Upper nilpotents span $s-r$.

The eighth powers of the two ratios in row one are both $1+3i$ modulo nine. Those in row three are $1+6t,1+3t$. Since $t/i=-u\equiv1\bmod3$, their off-diagonal coordinates, in one common local unit direction, are
$$
                      (x+y)s+(-z+v)r .
$$
Indeed the eighth-power test on units of the unramified quadratic extension reads their classes modulo cubes by the logarithm; the subsequent ramified quadratic extension still detects them by restriction and corestriction. The upper condition is therefore
$$
                       x+y-z+v=0. \tag{1}
$$

On row two the two ratios are $4+2w,4+5w$ modulo nine. Their product is $4+w$, which is **$\zeta^{-1}$**, not $\zeta$, for our choice of $u$. Principal units congruent to one modulo nine are cubes here. Thus on $l=l'$ the diagonal class is $-l\lambda rs$, where $\lambda=(\varepsilon/\widetilde\omega-1)/3\bmod3$. This follows by taking a primitive ninth root of unity cubing to $\zeta$ and restricting to the kernel of $\omega$. The two row-two classes are independent: their product and quotient and the two individual ratios all differ from $\pm1$ modulo nine, whereas a unit cube in $\mathbf Q_3(w)$ reduces to $\pm1$ by expanding $(a+b'w)^3$.

### Seventeen

Choose $u=7$ and $i=-4$ in the residue field, so $t=11$. Since $(1+\sqrt3)^9=7\bmod17$, arithmetic Frobenius sends $b$ to $u/b$ and hence acts as $r^3s=-rs$. On rows one and three the second ratios have valuations $+1,-1$ respectively: $4+i$ and $5-2t$ vanish, and their norms have valuation one. The first ratios are units. Thus the tame matrix is proportional to $ys-vr$ with the same proportionality for both entries.

The diagonal vanishes exactly when $l=l'$: the sixth powers of the two middle ratios are $8+6w,8-6w$ in the residue field, inverse nontrivial cube roots. This tests cubeness in the norm-one subgroup of order eighteen, of index sixteen. The common upper line for the ordering with subcharacter $+1$ and quotient $-1$ is $s-r$, imposing
$$
                          v=y. \tag{2}
$$
In contrast, the opposite ordering gives $v=-y$.

### Five

Choose $i=-2$ modulo five and write $\sigma=w\bmod5\in\{1,-1\}$. Write $H_5=j r$ with $j^2=-1$ in the **coefficient** field. Either choice is allowed. When $l=l'$, the tame matrix is proportional to $xs-\sigma l\,rs$ by valuations. The upper condition $H_5 N=N$ reads
$$
                           x=j\sigma l. \tag{3}
$$
For the diagonal evaluate at arithmetic Frobenius squared, which fixes the quadratic fields. In the residue field $1/u=t$, so $\zeta=2+3\sigma t$. The Kummer value for the first ratio on row three is its eighth power, $2+2t=\zeta^{-\sigma}$; for the second it is $1$. The exponent eight is $(25-1)/3$. Since $\lambda(\Phi_5)=1$, equating the diagonal with $d_5\lambda H_5/2$ yields
$$
                           z=-j\sigma d_5 . \tag{4}
$$

## The derivative and the extra vanishing

On the subspace $P$ in §9, the diagonal at three is $d_3\lambda H_3/2$, hence $l=l'=d_3/2$. Combining (1)–(4) gives
$$
      x=j\sigma d_3/2,\qquad z=-j\sigma d_5,\qquad
      y=v=(z-x)/2,\qquad x+y=(x+z)/2 .
$$
In particular zero diagonals force zero, also for the tangent condition allowing an unramified diagonal at three, because the row-two line is ramified there. The other ordering at seventeen leaves $y=-v$ free when $x=z=0$. This identifies the good ordering for the lifting argument of §9, not a nonexistence theorem for forms of the other sign.

For the derivative $\beta$ of the lift against the twisted dihedral reference, $(d_3,d_5)=(1,1)$ by the local shapes in §9. Thus $x=z=-j\sigma\ne0$ and $y=v=0$. This proves both first-order assertions. In particular the upper class at three is nonzero, not merely an upper entry in some basis. At five the tame class is nonzero by (3). At seventeen the tame coefficient is divisible by nine in the indicated integral lattice, but is not zero in characteristic zero by purity.

Here is why the new information at three matters. For odd $m\ge3$ put $n=1-m$. By the local invariant calculation and Poitou–Tate in §9 it suffices to exclude a nonzero locally trivial class in $H^1(G,W(n))$. Take a primitive integral representative as in that section. Its reduction is nonzero by global residual invariant vanishing and lies in $P$: the diagonal at three is a multiple of $\lambda$, which forces $l=l'$ and therefore zero diagonal at seventeen. The upper conditions follow from triangularity after removing integral local coboundaries.

At both $q=3,5$ a local primitive has denominator at most three. Indeed the only residual invariant line is $H_q$. If a primitive had denominator $3^a$ with $a\ge2$, clearing denominators would give an invariant modulo nine lifting a nonzero multiple of $H_q$. But the defect of lifting $H_q/2$ divided by three is
$$
                 n\lambda H_q/2+[\beta_q,H_q/2],
$$
whose upper class is nonzero by the calculation above. This defect formula uses that the reference is diagonal in the chosen local eigenbasis and $n$ is even. Changing the lift adds a coboundary.

For $3\mid n$, both reduced diagonal coordinates are now zero: each local restriction comes from a multiple of that defect, whose diagonal is zero. This contradicts injectivity of $(d_3,d_5)$ on $P$. For $n\equiv1\bmod3$ the same calculation gives $d_5=-d_3$ from the upper line at five. At three $x+z=0$ would then force the upper class to vanish, although the defect has nonzero upper class. Thus $d_3=0$ and again the reduction is zero. For $n\equiv-1$ the first-order test is consistent with $(d_3,d_5)$ proportional to $(1,1)$, so it gives no such conclusion. Together with §3 for even twists this gives the claimed range.

**Checks and limits.** The local powers and valuations above are finite calculations. The modular lifting and duality steps use the hypotheses and sources in §§2, 3 and 9 of the draft, in particular [Tung, Theorem 4.7](https://arxiv.org/pdf/1803.07451#page=15). A separate review should check the common orientation of the three local Kummer identifications before using the sharper statement. The main monodromy construction does not depend on it.
