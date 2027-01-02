# From global corrections to the local periodic tests

**Proof supplement, 2 January 2027.** We use the notation of [the periodic tests](INNER-SPEH-PERIODIC-TESTS.md), especially equations (1), (3), (B) and (13). The global correction fixes two integral cohomology **classes**, not two simultaneous representatives. Separate local gauges turn those classes into the two required representatives. We track the precision of this operation since an error divisible by three alone may survive a divided test.

## Lemma. Integral base corrections and transport of the divided test

Let the parity tower be defined over $E=\mathbf Q_3(i)$, with integers $\mathcal O$. Let $\mathcal O'$ be the integers after adjoining the geometric ratio $r$, and set $A=\mathcal O'/3\mathcal O'$. The case $A=k[\delta]/(\delta^2)$ is allowed.

Write $d_jX(g)=\rho_j(g)X-X$ for the differential of a constant matrix in twist $j$. Assume the residual localization injections and the integral special restriction result of [RELATIVE-RANK, §1](INNER-SPEH-RELATIVE-RANK.md).

Suppose the scaled parity deformation $F=I+3P$ and the normalized geometric comparison $J=CI+3Z$ satisfy the induction hypotheses through degree $d-1$. Suppose also that the two local deformations have been identified through that degree with their integral special models by comparison gauges congruent to the identity modulo three.

Then:

1. An integral global base $P_d^0$ can be chosen such that, after extending the preceding local comparison gauges through degree $d$, the resulting local cochains are exactly the models obtained by arbitrarily chosen integral extensions of the two local series.
2. The actual rational correction differs from this base, modulo a global degree-$d$ gauge over $E$, by $x_db_{5,d}+y_db_{17,d}$, with $x_d,y_d\in E$.
3. If $3^e$, $e>0$, is a minimal common denominator of the two coefficients, the scaled primitive has the stated residual cubic readings and the divided tame equations (13) of the periodic tests, independently of the order of local normalization and the remaining comparison gauges.
4. After these equations force integrality, the exact local models for the actual correction can be realized by integral scaled comparison gauges.

### Proof

#### A. Extending the lower comparison gauges

Work modulo $x^{d+1}$. A lower comparison gauge
$$
G_{<d}\in\mathrm{SL}_2(\mathcal O[x]/x^d),\qquad
G_{<d}\equiv I\bmod3,
$$
has a determinant-one extension through degree $d$ still congruent to $I\bmod3$.

Indeed take the polynomial representative with zero new coefficient. The degree-$d$ determinant defect is divisible by nine, since every positive matrix coefficient is divisible by three and the matrix has size two. Adding a scalar matrix in degree $d$ with half the negative defect corrects the determinant. The trace-free part of the new coefficient remains free.

In particular extending the old local gauges requires no information about the actual new correction.

At a special prime choose any integral new coefficient of the corresponding series $a_q$. The local model
$$
A_q=a_qT+\frac{x}{a_q}L,\qquad
F_{\tau_q^s}=\exp(3sA_q)\exp(-3sT)
$$
and the Frobenius correction (3) have determinant one and are congruent to $I\bmod3$. This holds because the exponential arguments are divisible by three and $a_q(q^2x)\equiv a_q(x)\bmod3$.

Transport this local model back by the extended lower comparison gauge. The resulting integral scaled cochain has the actual prescribed lower global coefficients locally. Its degree-$d$ coefficient is therefore a local solution of the same inhomogeneous equation as the desired global coefficient.

This construction distinguishes the diagonal gauge defining the model from the comparison gauge transporting it. The diagonal gauge itself need not be $I\bmod3$.

#### B. Globalization and determinant

Multiplicativity gives the scaled equation
$$
d_{2d}P_d
=-3\sum_{\substack{i+j=d\\ i,j>0}}P_i\smile P_j.
\tag{A1}
$$
Its right side is a cocycle by the lower equations and is divisible by three.

The scalar part of $P_d$ is already specified by
$$
\mathrm{tr}P=-3\det P.
$$
In degree $d$ the right side depends only on the preceding coefficients. Equivalently, first choose this scalar coefficient and use an arbitrary trace-free coefficient to obtain a determinant-one lift through degree $d$. Its degree-$d$ multiplicativity defect is trace-free, since both matrices being compared have determinant one and agree in every lower degree.

Thus the only obstruction is in $H^2(G,\mathcal T(2d))$, with $\mathcal T$ the trace-free lattice. It vanishes locally at the special places by part A. The dual twist is $1-2d$. The residual odd-twist injection at three, absence of dual invariants there and the wild invariant condition at two give the integral degree-two localization injection as in [THIRD-CORRECTION](INNER-SPEH-THIRD-CORRECTION.md).

Choose an integral global solution. Its differences from the two target local solutions are integral trace-free cocycles. Integral surjectivity
$$
H^1(G,\mathcal T(2d))\longrightarrow
\bigoplus_{q=5,17}H^1(\mathbf Q_q,\mathcal T(2d))
$$
allows the global solution to be adjusted by an integral cocycle to kill both difference **classes**.

The remaining local differences are therefore $d_{2d}L_q$ for integral trace-free $L_q$. They are removed exactly by separate degree-$d$ local gauges $I\pm3L_qx^d$, choosing the sign according to the direction of transport.

These gauges preserve the preceding lower comparisons and the determinant through the new degree. This proves the asserted exact matching.

The surjectivity used here includes the local torsion. Indeed, for $d>1$ the local integral groups each have length one and are generated by $d_{2d}(H_q/3)$. Both global and combined local reductions have dimension two. The injection of residual special restriction, together with the injection of the reductions of integral cohomology into residual cohomology, gives an isomorphism on these reductions. Nakayama then gives surjectivity on the integral groups.

#### C. The actual rational correction and the first degree

For $d>1$, the local rational cohomology groups at both special primes vanish. The two global integral directions $b_{5,d},b_{17,d}$ have independent reductions and form a rational basis of global degree one by the rank input.

Hence a pure degree-$d$ global gauge over $E$ realizes
$$
P_d=P_d^0+x_db_{5,d}+y_db_{17,d}.
\tag{A2}
$$
Neither scalar coordinate is assumed integral at this point.

The initial degree $d=1$ must be treated separately. Global rational degree one then has dimension four. The two special local rational groups each have dimension one. The free model prescribes their two rational classes, so the remaining ambiguity lies in their two-dimensional common restriction kernel, with basis $b_{5,1},b_{17,1}$.

The integral restriction assertion in degree one uses dimension four on both sides after reduction, with one free and one torsion direction at each special prime. It does not require a local free model to be primitive as an integral class.

The signed first exceptional calculation in [THREE-BOUND](INNER-SPEH-THREE-BOUND.md) supplies integrality of the correction and normalized first trace-free primitive. In the current scaling these are $P_1=p$ and $Z_1=(1-r)z$. The scalar first coefficient is zero in this initial gauge.

For all degrees the local series absorbs an integral torsion coefficient by the exact rule
$$
a_q\longmapsto a_q+t x^d
\quad\Longrightarrow\quad
P_d^{\rm model}\longmapsto P_d^{\rm model}
-\frac{t}{2}d_{2d}(H_q/3).
\tag{A3}
$$
Indeed the ratio of the defining diagonal gauges has new coefficient $-tH_q/2$. No derivative of $x^d$ is used.

In particular a coefficient $x_q$ of the local torsion representative is absorbed by taking $t=-2x_q$. Once $x_q$ is integral, this changes the series integrally. Its residual increment equals $\bar x_q$. Any remaining difference is an integral coboundary, removable by an integral scaled comparison gauge as in part B.

#### D. The normalized geometric cochain

The passage from a geometric list to the single series equation can be made directly in the positive coefficient module.

Let $M$ be the order of $r$ and $n=M+1$. Choose the positive cocycle representing the lifted list and subtract a global coboundary to make its restriction to three identically zero. Such a subtraction exists because the class is locally trivial there. The positive module has no invariants at three, since its graded constituents are odd twists of the scalar and trace-free adjoint coefficients. This normalized representative is unique in its cohomology class.

The list-coordinate map is injective by [LOCAL-SPLITTING](INNER-SPEH-LOCAL-SPLITTING.md). Restrictions to a tail or quotient preserve the zero normalization. Therefore every window beginning in position $j$ has normalized representative $r^j$ times the one beginning in position zero of the same length.

In matrix indices $0\le j\le i\le M$, the representative consequently has entries
$$
\mathcal H_g(i,j)=r^jH_{g,i-j}.
$$
If $L$ is the forward shift and $D_r=\mathrm{diag}(1,r,\ldots,r^M)$, this matrix is $H_g(L)D_r$. The identity
$$
D_rF_g(L)^{-1}=F_g(rL)^{-1}D_r
$$
gives precisely the geometric equation (1) of the periodic tests.

The scalar normalization $K=\mathrm{tr}H_{\tau_{17}}/2$ has constant term one after fixing the generator $c$. Vanishing at three is preserved by division by $K$.

A pure new global gauge $I+3Lx^d$, with $L$ possibly rational, changes the new coefficient of $H$ by
$$
-3(1-r^d)Lc.
$$
It is trace-free and hence leaves $K$ unchanged through degree $d$. It also preserves the vanishing of $H$ at three.

This proves that the choice of the global representative in (A2) is legitimate even before the denominator argument.

#### E. The scaled primitive under a new local matrix gauge

Write
$$
u=1-r^d,\quad
\lambda=3^e,\quad
Y=\lambda P_d^{\rm tf},\quad
W=\lambda Z_d,
$$
where $e>0$ is minimally chosen to clear the two deformation coordinates in (A2). In this subsection $Y,W$ are temporary names for the scaled cochains.

The scaled version of equation (B) in the periodic tests is
$$
d_{2d+1}W=-uY\smile c+\lambda M_d,\qquad
M_d\in3C^2.
\tag{A4}
$$
The lower normalized adjoint injection proves that $W$ is integral.

The important point is that no integrality assumption on the new scalar coefficient $C_d$ or multiplier $\chi_d$ occurs in (A4). Either of those multiplies a scalar constant matrix before trace-free projection.

Extend the preceding integral comparison gauge first. Its effects on these scaled new coefficients, beyond the pure new gauge, are integral multiples of $\lambda$. The transported lower data still satisfy their induction hypotheses.

Now a possibly fractional pure new local gauge can be written
$$
G=I+3\lambda^{-1}Lx^d
$$
with $L$ integral and trace-free. The exact transformation through degree $d$ is
$$
\boxed{
Y\longmapsto Y+d_{2d}L,\qquad
W\longmapsto W-uLc.
}
\tag{A5}
$$

Such an integral $L$ exists for the comparison needed here. The representatives $b_{5,d},b_{17,d}$ differ from their chosen local direction cocycles by integral coboundaries, and their coefficients after scaling are integral. The base solution has already been matched by the integral gauges of part B. Thus there is no presumption that the unscaled actual correction already admits an integral comparison gauge.

#### F. Kummer normalization in either order

Let $c'=c+d_1f$ locally, where $f$ is integral. At five it is determined by $c'(\Phi_5)=0$, using the unit $5-1$. At seventeen the Frobenius lift may be chosen at the outset with $c(\Phi_{17})=0$.

The full Kummer change on $J$ is
$$
J_g\longmapsto
J_g+\varepsilon(g)f\chi_g F_g(x)F_g(rx)^{-1}-fI.
$$
On the scaled degree-$d$ primitive it induces
$$
\boxed{
W(g)\longmapsto W(g)+uY(g)\varepsilon(g)f
\pmod{3\lambda}.
}
\tag{A6}
$$
Indeed the degree-$d$ trace-free part of $F_g(x)F_g(rx)^{-1}$, divided by three, is $uP_d^{\rm tf}$ plus integral multiples of three involving only lower coefficients. The degree-$d$ multiplier multiplies the identity and has zero trace-free part.

Thus both operations can be written explicitly. Performing the matrix change first and then normalizing $c$ gives
$$
W_1(g)=
W(g)-uLc(g)+u(Y(g)+d_{2d}L(g))\varepsilon(g)f
\pmod{3\lambda}.
$$
Normalizing $c$ first and performing the matrix change afterwards gives
$$
W_2(g)=
W(g)+uY(g)\varepsilon(g)f-uLc'(g)
\pmod{3\lambda}.
$$
Their difference is
$$
\begin{aligned}
W_1(g)-W_2(g)
&=u\big((d_{2d}L)(g)\varepsilon(g)f+L(d_1f)(g)\big)\\
&=d_{2d+1}(uLf)(g)\pmod{3\lambda}.
\end{aligned}
\tag{A7}
$$

In particular the change of order adds an integral coboundary modulo the indicated error. Its differential vanishes modulo $3\lambda$. Even when $e=1$, division of the resulting error by three leaves a multiple of three. This is the precision needed for the divided test.

After normalization, equation (A4) becomes
$$
dW^{\rm loc}
=-uY^{\rm loc}\smile c'+\lambda M_d^{\rm loc},
\qquad M_d^{\rm loc}\in3C^2.
\tag{A8}
$$
This is also seen directly from the exact locally transformed geometric equation. Its lower positive scalar and multiplier coefficients remain divisible by three. The potentially unknown new scalar and multiplier again disappear under trace-free projection.

#### G. Remaining gauge ambiguities and the divided tame readings

The residual input of the scaled primitive is the sum of the two scaled homogeneous direction classes, multiplied by $\bar u$. The representative rules (A5)–(A7) therefore give precisely the cubic comparison in the rank note.

For completeness the relevant invariances are as follows.

* An integral residual coboundary in twist $2d+1$ has zero off-diagonal value on $\Phi_q$, since the residual odd-twist Frobenius acts trivially on the off-diagonal space. It has zero value on residual tame inertia.
* For the Kummer adjustment of the primitive, the off-diagonal change from $Y(g)\varepsilon(g)f$ vanishes on $\Phi_q^2$, since the even input action on the off-diagonal space is $-1$. The other term is zero on the square because $c'(\Phi_q)=0$. After normalization the differential on $(\Phi_q,\Phi_q)$ vanishes, so the off-diagonal reading on $\Phi_q$ is half the square reading.
* At five $c'(\tau_5)=0\bmod3$, and the residual homogeneous input is off diagonal on inertia. Thus neither adjustment changes the diagonal tame reading.
* At seventeen a remaining difference between two gauges realizing the same normalized residual input is invariant under the residual even local action. Such a matrix is diagonal. Multiplication by $c'$ may change the diagonal tame reading, but has no lower Frobenius or off-diagonal tame contribution. Its integral diagonal tame change is multiplied by $(17^{2d}-1)/3$, which is zero modulo three. This statement concerns the remaining integral ambiguity. The prescribed fractional diagonal term is retained separately in the divided calculation.

In particular, writing $X_5=3^ex_d$, $X_{17}=3^ey_d$, the scaled input at a special prime takes the form
$$
Y^{\rm loc}
=\lambda P_d^{0,\rm loc,tf}+X_qd_{2d}(H_q/3).
$$
Define
$$
V=W^{\rm loc}+uX_q(H_q/3)c'.
$$
Then
$$
dV=\lambda\left(-uP_d^{0,\rm loc,tf}\smile c'
+M_d^{\rm loc}\right).
\tag{A9}
$$

At five the residual base term vanishes because $\bar c'=0$. At seventeen the base Frobenius value of $\bar P_d^{0,\rm loc,tf}$ is zero, its residual inertia is off diagonal, and $c'(\Phi_{17})=0$. Each term of the projected tame functional on the base cup therefore vanishes modulo three.

It follows that
$$
\delta_q\mathscr E_q(dV)\in3\lambda\mathcal O'
$$
at both primes. Since $e\ge1$, its division by $3q$ is zero modulo three.

In the exact tame identity
$$
\frac{\delta_q\mathscr E_q(dV)}{3q}
=
\frac{q^{2d}-1}{3}\delta_qV_\tau
-\frac{q-1}{2}\delta_q[T_q,V_\tau]
-\delta_q[T_q,V_\Phi],
$$
the only possible diagonal denominator is the explicitly displayed $uX_qH_qc'/3$. The commutators do not see it. The first term is integral by $3\mid c'(\tau_5)$ and $9\mid17^{2d}-1$.

This establishes the claimed homogeneous test with all representative errors accounted for at the necessary divided precision.

#### H. Unramified and dual-number reductions

All the preceding gauge formulas and divisibility claims are identities over the actual coefficient lattices before reduction. In particular the error in (A7) is in $3\lambda\mathcal O'$, not merely in the maximal ideal.

In the unramified cases the homogeneous equations contradict minimality because $\bar u$ and the determinant $1+d^2$ are units for $d<M$.

In the ramified sixth-root case use the free coefficient decomposition
$$
\mathcal O'/3\mathcal O'=k\oplus\delta k,\qquad\delta^2=0.
$$
The odd-twist injection and the cubic reading maps extend componentwise. A first nonzero normalized primitive reduction may lie entirely in $\delta k$ and is still detected.

The scaled deformation coordinates $X_5,X_{17}$ lie in $\mathcal O$, since the tower, the integral base, and the homogeneous direction basis were chosen over the original field. At degrees two and four the multiplier $\bar u$ is a nonzero multiple of $\delta$. Its multiplication on the embedded $k$ is injective. Taking the $\delta$-component of the homogeneous equations therefore gives the same nonsingular matrix over $k$.

At the resonant degree the factor $u$ is exactly zero. One replaces the newest correction by an arbitrary integral base extending the preceding models. This does not alter the geometric equation in that degree: the two new pure matrix terms multiply the same scalar constant and cancel. The determinant fixes their scalar part consistently.
