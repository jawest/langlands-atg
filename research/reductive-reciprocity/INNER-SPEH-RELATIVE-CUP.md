# A nonzero direction for the relative cup at length six

**Research draft for independent review, 2 January 2027.** We prove a generic, not universal, uniqueness statement for the [locally split extension](INNER-SPEH-LOCAL-SPLITTING.md). We use the hypotheses and cohomological computations of [the monodromy paper, §§2–5](jl-monodromy/jl-monodromy.pdf) and the explicit [cubic arithmetic worksheet](INNER-SPEH-CUBIC-WITNESSES.md). The argument treats both possible tame depths at 17. It does not require an evaluation of the derivative of a particular modular lift.

## Statement

Work over a finite unramified extension $E/\mathbf Q_3$ with integers $\mathcal O$ and residue field $F$. Use a seed with stable lattice as in the paper, with the given dihedral reduction, wild type at two, crystalline type at three and special local types at 5 and 17. Write $G=G_{\mathbf Q,S}$ for $S=\{2,3,5,17,\infty\}$, $T$ for the lattice of trace-zero endomorphisms, $W=T[1/3]$, $\rho_j$ for the action on $T(j)$, and $\omega$ for the mod-three cyclotomic character.

The first parity correction $y$ ranges over an affine plane in $H^1(G,W(2))$ prescribed by its two rational local classes at 5 and 17. Fix the local pair $(1,1)$ in the coordinates of the parity construction. Its translation space is
$$
 B=\ker\left(H^1(G,W(2))\longrightarrow
 H^1(\mathbf Q_5,W(2))\oplus H^1(\mathbf Q_{17},W(2))\right).
$$
Let $c=\kappa_{17}-(\log_3(17)/\log_3(5))\kappa_5$. This is a nonzero rescaling of the locally vanishing Kummer class in the length-six test. It is integral, reduces to the class of 17, and can be chosen identically zero at three. Indeed the two units have logarithms of valuations two and one, and the integral local Kummer class is zero by the unit logarithm (no three-power roots of unity in $\mathbf Q_3$). Subtract a global coboundary to make the local cocycle zero.

**Proposition.** There is $b\in B$ such that no rational cochain $z$ satisfies
$$
 dz=-b\smile c,\qquad [z|_{G_{\mathbf Q_3}}]=0. \tag{1}
$$
In particular, along every line $y_0+a b$ of admissible first corrections, at most one value of $a\in E$ passes (1) with $y_0+a b$ in place of $b$.

Indeed the solvable locus is linear by addition of cochains. It is independent of the representative of $b$: changing $b$ by $dA$ changes $z$ by $-A c$, zero at three. The [consecutive-pair argument](INNER-SPEH-LOCAL-SPLITTING.md#the-first-test-is-a-relative-cup) therefore gives, for every tower above a nonexceptional point and every $m\ge2$,
$$
            \dim_E D(U_m(1),U_m)=1,\qquad D(U_m,U_m(1))=0 .
$$
Here $D(X,Y)$ counts everywhere locally split extension classes of $X$ by $Y$. The blocks are fixed **within** the chosen tower. This gives uniqueness up to scalar in the first direction. It does not give a unique tower or say that an exceptional point exists. No ordinary global cup-vanishing assertion is needed.

## 1. An integral class with rationally trivial local images

At a special prime $q$, choose tame inertia $\tau_q$ of uniformizer Kummer coordinate one, and an arithmetic Frobenius lift $\Phi_q$. At 17 choose the lift with $c(\Phi_{17})=0$, possible by multiplying by inertia. Diagonalize Frobenius integrally, possible because the residual eigenvalues are distinct. In the special ordering the seed matrices are $\vartheta_q\,\mathrm{diag}(q,1)$ and $1+t_q E_{12}$, with $v_3(t_q)\ge1$. Put $H=\mathrm{diag}(1,-1)$ in that basis.

Write $\bar W=T/3T$ and use $\bar W(2)=\bar W$. The restriction
$$
 H^1(G,\bar W)\longrightarrow H^1(\mathbf Q_5,\bar W)\oplus H^1(\mathbf Q_{17},\bar W)
 \tag{2}
$$
is an isomorphism. Use the untwisted residual table of §9.1, with $[a]=a/\bar a$ in the corresponding quadratic field. Both coordinates on axis one are detected by the two valuations. On axis two the valuation at five detects the second coordinate, then the sixth power $8+6\sqrt6$ detects the first at seventeen. On axis three the valuation at seventeen detects the second, then the square $2+2\sqrt2$ detects the first at five. This proves injectivity and both dimensions are six.

Now $H^1(G,T(2))$ is free of rank four by the residual invariant test, §3 and global Euler characteristic. Each local integral group is rank one with one nonzero cyclic torsion summand. Indeed that summand is given by the invariants of $W(2)/T(2)$ since $W(2)$ has no local invariants. The two off-diagonal Frobenius differences $q^{2\pm1}-1$ are units. For a diagonal primitive the only divisibility conditions come from $q^2-1$ and $2t_q$. The local rational rank follows from duality and the invariant line of $W(-1)$. Reduction modulo three of integral cohomology injects into residual cohomology by the coefficient sequence. Since the residual twist by two is trivial, (2) gives an injection on the two four-dimensional reductions, hence a surjection. Nakayama now gives integral surjectivity.

Choose an integral class $b$ with restriction zero at five and, at seventeen, the torsion class
$$
              (\rho_2-1)H/3^{\min(e,2)},\qquad e=v_3(t_{17}).
              \tag{3}
$$
It maps into $B$. At three every rational class for $W(2)$ is finite by the weights and dual invariants; at two the local cohomology vanishes. This is an admissible variation.

## 2. Why the lower Frobenius entry matters

Assume (1), with $b$ represented integrally. Subtract a global coboundary to make $z$ identically zero at three. Then $z$ is integral everywhere: otherwise the smallest positive power of three clearing its denominators yields on reduction a cocycle in $\bar W(1)$ identically zero at three. By §3 it is a global coboundary, whose primitive must be invariant at three, hence zero. This contradicts minimality.

If $e\ge2$, (3) has nonzero residual unramified diagonal component since $v_3(17^2-1)=2$. Its cup with the class of a uniformizer is nonzero by local Tate duality, contradicting (1) modulo three on that axis.

Let $e=1$. Then $\bar b$ is upper tame at 17 with zero diagonal class. Its only possible coordinates by (2) are the two supported at seventeen:
$$
                 [4+i]\ \text{on axis one},\qquad
                 [5+2\sqrt2]\ \text{on axis three}.
$$
Indeed the first valuation on axis one vanishes, axis two vanishes at both primes, and the second ratio on axis three has trivial unit test at five. We will show
$$
                     \bar z(\Phi_{17})_{21}=0 . \tag{4}
$$

This suffices. Replace the local representative of $b$ by (3), changing $z$ by an integral multiple of $c$ which vanishes on $\Phi_{17}$. The cochain $z+(H/3)c$ is then a local cocycle for $W(3)$, hence $(\rho_3-1)v$ by local duality and Euler characteristic (neither $W(3)$ nor $W(-2)$ has invariants). On $\tau_{17}$ the top diagonal entry gives $t_{17}v_{21}\in1/3+\mathcal O$. Thus $v_3(v_{21})=-2$. On $\Phi_{17}$ the lower entry of $z$ is $(17^2-1)v_{21}$, a unit, contradicting (4).

## 3. A cochain on the whole absolute group

Use one row at a time of the [worksheet](INNER-SPEH-CUBIC-WITNESSES.md). Let $\eta$ be the quadratic character of $K=\mathbf Q(\sqrt d)$, and $L$ the splitting field. The three conjugates $x_0,x_1,x_2$ there are permuted by
$$
                       j\mapsto r(g)+\eta(g)j\quad(j\in\mathbf F_3).
$$
Here $r$ is a cocycle on the absolute group of $\mathbf Q$ of character $\eta$. Its class spans the required residual coordinate. To see this, pass to $K(\mu_3)$, of degree prime to three over $\mathbf Q$. The two Cardano radicands have product $17^3$, so their ratio and either one span the same Kummer line. The ratios are precisely those just listed. The splitting extension after this base change is obtained by taking a cube root of one radicand: the other root can be taken to be 17 divided by the first, and the three sums give the roots of the cubic. Conversely Fourier inversion recovers the cube roots. Restriction to this field detects the original classes.

Choose cube roots $X_j$ of $x_j$, and write $gX_j=\zeta^{u_{gj}(g)}X_{gj}$ for a fixed primitive cube root $\zeta$. Then $u$ is a cocycle in the permutation representation twisted by $\omega$. The sum of its entries represents the Kummer class of 17, since the norm differs from 17 by a rational cube. Changing the chosen roots realizes the specified representative $\bar c$ exactly. For $\ell(v)=-\sum_j jv_j$ one has
$$
 \ell(gv)=\eta(g)\omega(g)\ell(v)-r(g)\omega(g)\sum_j v_j,
 \qquad d\ell(u)=r\smile\bar c .
$$
The order of the two factors here is essential. On $G_L$, $\ell(u)$ is the Kummer cocycle of $x_2/x_1$.

In the second row add the Kummer correction for $U=[1+2\sqrt{-6}]/[5+4\sqrt{-6}]$ from the worksheet, in its indicated orientation. This is a global cocycle with coefficients of character $\eta\omega$: over $K$ the class changes sign under conjugation, so it descends with the quadratic twist by restriction and corestriction. The first row requires no correction. On inertia outside $S$ the corrected cochain is zero. Indeed the splitting fields are unramified there, the ratios are units except possibly at eleven, and the corrected valuation at eleven is divisible by three. Changing representative by a coboundary has no effect on such inertia. Both input cocycles vanish there as well, so the differential identity implies the corrected cochain factors through $G$.

At three the corrected cochain is a cocycle since $\bar c$ is identically zero there. On restriction to the local splitting field it is zero in cohomology by the explicit cube witnesses. The local restriction is injective by the degree-two step and the cyclic cubic argument in the worksheet. Thus the class at three is zero.

At 17 the corrected ratio is a cube over the local splitting field. As $\Phi_{17}$ acts by a reflection, $\Phi_{17}^2$ lies in this field's absolute group. It fixes $\mu_3$, so the value there of the corrected cochain is zero, even if its restriction is only known to be a coboundary. Both output axes have $\eta\omega(\Phi_{17})=1$; the differential identity and $\bar c(\Phi_{17})=0$ say this value is twice the value on $\Phi_{17}$. This proves the required vanishing on these two axes.

Finally multiply the corrected cochains by the negatives of the two coordinate scalars of $\bar b$ and add. A change of $\bar b$ by $dA$ requires the extra term $-A\bar c$, zero both at three and on $\Phi_{17}$. The difference from the reduction of $z$ is now a global cocycle trivial in cohomology at three, hence a coboundary by §3. Such a coboundary cannot change the off-diagonal Frobenius entries at 17. This proves (4) and the proposition.

**What remains.** Determine the rank on the entire translation plane $B$ and whether any admissible basepoint has zero relative obstruction. A nonzero direction suffices for generic uniqueness, not for uniqueness at every basepoint.
