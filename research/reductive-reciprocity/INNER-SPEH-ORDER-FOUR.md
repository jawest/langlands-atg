# A test for the order-four resonance

**Conditional paper argument, 2 January 2027.** The calculation below has been independently reconstructed with the same hypotheses. This argument depends on the new [third correction](INNER-SPEH-THIRD-CORRECTION.md) and its arithmetic hypotheses. It concerns only the signed seed, and does not assume any later periodic obstruction. In particular it is not a Lean-verified exclusion.

## What to test

For $t=1$ in [the recurrence](INNER-SPEH-MAXIMAL-TOWERS.md), the first untunable list is $(0,1,0,-1,0)$. A failure forces the dimensions in lengths $3,4,5,6,\ldots$ to be $3,3,2,1,\ldots$ for the tower with this fourth window. We show that the test fails, under the stated inputs. The important distinction is between two changes of twist: one contributes a multiple of three after division by three; the other contributes a unit.

Use the notation and hypotheses of the third-correction note, in particular $U=9u$, $W=3w$, $Q=3K$, $R=9F_3^0$ and $B=B^0+sI$ for the entry on $(0,1,0,-1)$. A prime means evaluation on the second group element, with the appropriate action by the first. Write $\langle A,B\rangle=\mathrm{tr}(AB)/2$.

The reversed, negated window $(1,0,-1,0)$ has entry $-B^*$, by uniqueness of the representative zero at three and the alternating adjoint. In the [two-variable equation](INNER-SPEH-THREE-BOUND.md) pair the left and right shifts $(a,b)$ with $(b,a)$. The unequal pairs with $a>b$ give twice their trace-free projections. The shifts $(1,0),(2,0),(3,0),(2,1),(3,1)$ give respectively the first five terms below. The equal pair $(1,1)$ acts on the central entry $2w$ and supplies the last term after division by two. The other equal pair has zero input, as do both pure fourth shifts. The trace-free obstruction is therefore represented up to sign by $2\Psi$ in relative twist nine, where
$$
 \Psi=\left(pB'-2F_2u'-F_3z'-F_2z'p-F_3c'p-pw'p\right)^0 .
$$
It is enough to disprove the existence of a rational primitive zero on $G_3$. No fourth correction can change this expression.

## The scalar coefficient

The scalar part of the equation for $B$, using $\mathrm{tr}(F_3)=\mathrm{tr}(pF_2)$ from determinant one, gives
$$
 D=3d_7s=\mathrm{tr}\left(W'p+Qz'+Qpc'\right).
$$
Thus $D$ is integral, and it vanishes at three. We verify the two local hypotheses of the [scalar pole lemma](INNER-SPEH-SCALAR-POLE.md).

At two, wild inertia is pro-two with no residual trace-free invariants. Averaging and inflation-restriction therefore give integral degree-one vanishing for the even adjoint twists. Kill $p$ by an integral first gauge, then kill the transformed $Q$ (now a cocycle) by a second gauge with integral triple. In this gauge $D=0$. The change of $3s$ is integral by (8) of the third-correction note: $2Au$ is trace-free, $3w,3C$ are integral and the determinant fixes the trace of the cubic gauge by $\mathrm{tr}(AC)$. Thus $D$ was an integral coboundary.

At five, work in the [corrected local table](INNER-SPEH-THREE-BOUND.md). Normalizing $c$ at Frobenius adds $(-F_3^*-F_2p)\varepsilon e$ to $B$; three times its scalar part is integral by the same determinant identity. This change and the lower gauges do not change the residual class of $D$. Write $T=E_{12}, L=E_{21}, M=L-T$. In the tame functional the $(\Phi,\tau)$ term vanishes: the diagonal inertia coefficients for $z,W$ are $1,-1$ and $p_\Phi=Q_\Phi=H$. The second term is proportional to
$$
 \langle M,M\rangle+\langle L,M\rangle=-1-1/2=0\bmod3 .
$$
The inertia sum vanishes by off-diagonality. Here $\bar c$ is zero after local normalization. The scalar tame functional detects the residual class: on inertia the extension splits by cohomological dimension one of the pro-three tame part, and the remaining relation $\Phi\tau=\tau^5\Phi$ measures the class in unramified degree one with values in inertia degree one. Equivalently choose lifts in the extension by the residual scalar module; the displayed functional measures the defect of that relation, unchanged by altering either lift because the Frobenius action is multiplication by five. The prime-to-three inertia kernel has no higher cohomology.

One can also check the residual scalar class directly at seventeen, independently of the Brauer reciprocity step in the scalar pole lemma. In the normalized basis write $P=E_{21}$ and $J=E_{12}$. The Frobenius terms vanish by $p_\Phi=Q_\Phi=0$ and $P^2=J^2=0$. The trace at $(\tau^i,\tau)$ is
$
 \mathrm{tr}\left((-J/2)iP+(-iJ)(P/2)+(-iJ)(iP)\right)=-i-i^2
$
by the [corrected table](INNER-SPEH-THREE-BOUND.md). The sum from zero to sixteen is $-1632$, zero modulo three.

It follows that $27s=\sigma c\bmod9$ as normalized integral cochains for some $\sigma\in\mathcal O$. **We do not assert $9s$ integral.**

## The surviving difference of twists

Assume the [third correction](INNER-SPEH-THIRD-CORRECTION.md), in particular $\bar R=\bar p$ and $\overline{9B^0}=0$. Use the global gauge realizing these identities and the local lower model at five. These are compatible: first impose the lower model at five by constant changes globally, then choose the third gauge for the cochain identities. Consider
$$
 \Theta=9\Psi-\tfrac13d_9W+\tfrac{\sigma}3d_9z.
$$
The last summand cancels $p_g\varepsilon(g)^7\,9s(h)$ modulo three by the scalar pole lemma. The other possible pole cancels using $2\bar U=\bar c$ and $d_5 W=-Q\smile c-\tfrac32[p\smile z]$. Indeed the combined scalar factor of $-Q_g$ is $(2\varepsilon(g)^5U(h)-\varepsilon(g)c(h))/3$. The trace-free part of $-p_gz'$ cancels $[p_g,z']/2$. The product $\bar R_g\bar p_g$ is scalar, $9\,\mathrm{tr}(F_3)$ is divisible by three, and both terms with $9F_2z'p$ and $9pw'p$ vanish on reduction. Consequently $\Theta$ is integral and
$$
 \bar\Theta(g,h)=
 -\bar Q_g\,\overline{\frac{2\varepsilon(g)^5U(h)-\varepsilon(g)c(h)}3}
 -\overline{\frac{\varepsilon(g)^4-1}{3}}\,
              \overline{\rho_5(g)W(h)} .
$$
Here $\rho_5$ is the twist-five action, not a local representation indexed by a prime. Its term comes from $d_9W-d_5W$.

Keep the global Kummer representative in this last formula. At five the first term has zero tame diagonal. Only $(\Phi,\tau)$ could contribute; there $U(\tau)/3=1$ and $c(\tau)/3=-1$ modulo three, so $2\cdot1-(-1)=0$ modulo three and the Frobenius factors agree modulo three. These inertia readings are unchanged by normalizing $c$ at Frobenius. So is the diagonal of $\bar W(\tau)$, since the change is proportional to $\bar Q(\tau)=L$. In the second term only $(\Phi,\tau)$ contributes, and the half-difference of diagonal entries gives
$$
 \delta\mathscr E_5(\bar\Theta)
 =-\frac{5^4-1}3\,5^5\,\delta\bar W(\tau)
 \equiv -1\cdot(-1)\cdot(-1)=2\bmod3 .
$$

If $\Psi$ admitted a rational primitive zero at three then so would $\Theta$, as $W,z$ vanish there. The normalized odd-twist injection forces that primitive to be integral: otherwise clearing its denominator minimally would give a nonzero residual cocycle zero at three. But residual coboundaries have zero tame diagonal by telescoping ($5^9-5=0\bmod3$). This contradiction excludes the order-four parameter under the stated inputs.

**Scope.** In particular the argument depends on the integral global and local gauges in the third correction and not just its table of residues. No conclusion on the other seven parameters follows here.
