# The signed third correction at the order-four window

**Draft for independent review, 2 January 2027.** This is the third-correction input to the first periodic test of [the maximal tower calculation](INNER-SPEH-MAXIMAL-TOWERS.md). It is not a Lean certificate.

## Statement and scope

Work over the unramified coefficient ring $\mathcal O$ of the signed seed, with fraction field $E$, residue field $k$, and trace-free adjoint lattice $\mathcal T$. Write $G=G_{\mathbf Q,\{2,3,5,17,\infty\}}$. Identify the underlying lattices of the various twists, keeping their differentials $d_j$ distinct.

Assume the signed local model, the residual restriction and integral globalization results of the monodromy paper, the cubic readings of [INNER-SPEH-RELATIVE-RANK.md](INNER-SPEH-RELATIVE-RANK.md), and the corrected first two exceptional choices in [INNER-SPEH-THREE-BOUND.md](INNER-SPEH-THREE-BOUND.md).

Consider the compatible parity deformation for which the fourth-window list space is
$$
C_4=\{s:s_0-s_3=s_1-s_2\}.
$$
In particular the list $(0,1,0,-1)$ lifts. Denote its normalized top entry by $B$, so that $B|_{G_3}=0$. Write $B=B^0+SI$ with $B^0$ trace-free.

Write
$$
F=1+pX+F_2X^2+F_3X^3+\cdots,
\qquad F_2=K+p^2/2,
$$
and use the normalized lower extension coefficients $z,w,u$ of the degree-three calculation. Set
$$
Q=3K,\qquad W=3w,\qquad U=9u,\qquad
R=9F_3^0,\qquad D_B=9B^0.
$$

**Proposed lemma.** There is a global third-degree gauge, preserving the fixed lower coefficients and the normalization of the extension at three, in which
$$
\boxed{R,D_B\text{ are integral},\qquad
\bar R=\bar p,\qquad \bar D_B=0.}\tag{12}
$$

All equalities between differently twisted residual cochains use their canonical common residual action. The scalar denominator of $B$ is treated separately in [INNER-SPEH-SCALAR-POLE.md](INNER-SPEH-SCALAR-POLE.md).

## 1. The equation to be tested

Use the convention
$$
\mathcal H_{gh}(X,Y)=
\mathcal H_g(X,Y)+F_g(X)\,g\mathcal H_h(X,Y)\,F_g(Y)^{-1}.
$$
Through degree two the extension reads
$$
cI+(X-Y)z+(X^2-Y^2)w+(X-Y)^2uI.
$$
A prime below means the acted-on second factor.

For the degree-three window $(0,1,0,-1)$, the full equation is
$$
-dB=-2pu'-2w'p-F_2z'+z'F_2^*
-pz'p-F_2c'p-F_3^*c'.
$$
Here the star denotes the alternating adjoint, so $F^{-1}=F^*$.

The two terms involving $Kz$ have zero trace-free sum, since $Kz'+z'K$ is scalar. The remaining terms involving $p^2z'$, $pz'p$, and $p^3c'$ are integral. Therefore
$$
d_7D_B=
-R\smile c+2p\smile U+
3(2W'p+Qpc')^0
\pmod9. \tag{1}
$$
More precisely, the difference of the two sides is an integral multiple of nine as soon as $p,Q,W,z$ are integral. This assertion does not require integrality of $R,D_B$.

The corrected lower calculation gives integrality of $p,Q,W,z,U$ and
$$
a\equiv1,\qquad b\equiv-1\pmod3,
$$
where $a,b$ are the two degree-two exceptional coefficients.

We will use the following consequences for the scalar input:
$$
\boxed{2\bar U=\bar c\text{ globally},\qquad
U(\tau_5)/3\equiv1\pmod3.}\tag{2}
$$

To see the first assertion, $\bar U$ is a residual scalar cocycle zero at three. At two and five the local scalar obstruction group for twist five is killed by three. Thus $9u$ has zero residual class at both places, by subtracting integral primitives of $3du$ and using absence of residual scalar invariants. At seventeen the corrected table gives
$$
\mathscr E_{17}(du)=17/2\bmod3.
$$
Indeed $p_\tau=P,\ z_{\Phi,\mathrm{off}}=J$, and the other residual contributions vanish. Since $(17^4-1)/9=9280\equiv1$, we get $\bar U(\tau_{17})=1/2$. The scalar Kummer injection and normalization at three give equality of cochains in (2).

At five normalize $c(\Phi_5)=0$ locally. The corrected lower table gives
$$
\mathscr E_5(du)=1-5\bmod3.
$$
The first term is $-\langle H_5,-H_5\rangle=1$. The second is $5$, since $\langle L-T,L-T\rangle=-1$. The inertia sum vanishes. Consequently
$$
\frac{U(\tau_5)}3
=3u(\tau_5)
\equiv\frac{1-5}{5(5^4-1)/3}=1\bmod3.
$$
A local change of Kummer representative adds an integral term to $u$, leaving this reading unchanged.

## 2. Exact local exponential calculation

At either special prime use the ordered basis with
$$
H=\mathrm{diag}(1,-1),\qquad
T=E_{12},\qquad L=E_{21},\qquad N=3T.
$$
These refer to the actual integral special basis. In particular
$$
TL+LT=I,\qquad [T,H]=-2T.
$$

The free model on tame inertia is
$$
F_s^{\rm free}(X)=
\exp(s(N+XL))\exp(-sN).
$$
The normalized local model through degree two is obtained from this one by the diagonal exponential gauge with logarithm
$$
f(X)H,\qquad
f(X)=VX+DX^2+EX^3,
$$
where
$$
V=v/3,\qquad D=d/9.
$$
Choose the following parameters:
$$
\begin{array}{c|ccc}
q&v&d&E\\\hline
5&-1&a&2VD-\frac23V^3+\frac1{54}\\
17&0&b&0 .
\end{array}\tag{3}
$$
Here $a,b$ are the actual integral coefficients, rather than just their residues.

The first two entries of (3) realize precisely the first two gauges of the corrected calculation. The third entry is a freely chosen local base for the next equation.

Because $g$ acts on the constant gauge by conjugation and twist substitution, the gauged inertia model is
$$
F_s(X)=
\exp(-fH)\exp(s(N+XL))\exp(fH)\exp(-sN).
$$
Put
$$
C_s=\sum_{r\ge0}\frac{s^{2r}(3X)^r}{(2r)!},
\qquad
S_s=\sum_{r\ge0}\frac{s^{2r+1}(3X)^r}{(2r+1)!}.
$$
Direct matrix multiplication gives
$$
F_s=
\begin{pmatrix}
 C_s&3S_s e^{-2f}-3sC_s\\
 XS_s e^{2f}&C_s-3sXS_s e^{2f}
\end{pmatrix}.\tag{4}
$$

This formula fixes the signs without recourse to logarithmic conventions.

The first coefficients are
$$
\begin{aligned}
C_s&=1+\tfrac32s^2X+\tfrac38s^4X^2+
\tfrac3{80}s^6X^3+\cdots,\\
S_s&=s+\tfrac12s^3X+\tfrac3{40}s^5X^2+
\tfrac3{560}s^7X^3+\cdots.
\end{aligned}
$$

For the lower entry of $R_0=9(F_3^{\rm base})^0$, formula (4) gives
$$
9\left(\frac{3s^5}{40}+s^3V+s(2D+2V^2)\right)
\equiv 2s(d+v^2)\pmod3.
$$
Its diagonal trace-free coefficient is $3s/2$ times the lower entry, hence zero modulo three.

For the upper entry the only potentially nonintegral part after scaling by nine is
$$
27s(-2E+4VD-\tfrac43V^3).
$$
The other terms are integral multiples of three. At five our choice of $E$ gives $-s$ exactly for the displayed term. At seventeen it gives zero.

Since $a=1,\ b=-1\bmod3$, the resulting tame reductions are
$$
\begin{array}{c|cc}
q&\bar R_0(\tau_q)&\bar p(\tau_q)\\\hline
5&L-T&L-T\\
17&L&L .
\end{array}
$$

At Frobenius the free model is the identity. The gauged value is
$$
\exp\left(
\big((q^2-1)V X+(q^4-1)D X^2+
(q^6-1)E X^3\big)H
\right).
$$
In particular
$$
R_0(\Phi)=
9\left((q^6-1)E+
\frac{((q^2-1)V)^3}{6}\right)H.
$$
The term with the cube is divisible by three. The remaining term reduces to $H$ at five and zero at seventeen. This agrees with $p(\Phi)$ modulo three.

Thus the constructed local bases satisfy
$$
\boxed{R_0\text{ integral},\qquad
\bar R_0=\bar p\text{ on both special groups}.}\tag{5}
$$

The equality is at the residual cochain level in these local gauges. Indeed the reductions are cocycles and agree on the indicated generators.

### Exact arithmetic check

For the sample lifts $a=1,b=-1$, the five gauge has
$$
V=-1/3,\qquad D=1/9,\qquad E=-5/162.
$$
We expanded (4) using exact rational arithmetic through degree three for every integer $s=1,\ldots,q$ at both primes.

The following numbers are reductions modulo nine, in coordinate order $(H,T,L)$.

| $q$ | $s$ | $p_s$ | $Q_s$ | $R_{0,s}$ |
|---|---:|---|---|---|
| 5 | 1 | $(6,8,1)$ | $(6,3,4)$ | $(6,8,1)$ |
| 5 | 5 | $(6,4,5)$ | $(6,6,2)$ | $(6,4,5)$ |
| 17 | 1 | $(6,6,1)$ | $(0,2,6)$ | $(6,3,7)$ |
| 17 | 17 | $(6,3,8)$ | $(0,7,3)$ | $(6,6,2)$ |

At five the Frobenius coefficients of $p,R_0$ are respectively $1,4\bmod9$, while both are zero at seventeen.

In particular the assertion $R_0=p\bmod9$ would be false. Only (5) is used below.

## 3. Globalizing the scaled third correction

The degree-three equation for the trace-free part of the determinant-one deformation is
$$
d_6R_0=
-9\left(p\smile F_2+F_2\smile p\right)^0.\tag{6}
$$
Its right side is integral and divisible by three, since $3F_2$ is integral. It is a cocycle by the two lower equations.

The local solutions of §2, transported to the actual lower representatives, give integral local solutions at the special places. The transport is justified in §4 below.

For completeness the globalization argument needs the following established inputs.

1. The residual localization at three for $\overline{\mathcal T}(-5)$ is injective in degree one and its local invariants vanish.
2. There are no relevant dual invariants at two or three.
3. Integral restriction
   $$
   H^1(G,\mathcal T(6))\longrightarrow
   \bigoplus_{q=5,17}H^1(\mathbf Q_q,\mathcal T(6))
   $$
   is surjective.

The first two imply injectivity in degree one for the discrete dual $W(-5)/\mathcal T(-5)$ by finite-level induction. Poitou–Tate therefore gives injectivity of integral degree-two localization to the two special groups. Thus (6) has an integral global solution, and the third input lets us impose the chosen local solution classes up to integral coboundaries.

For the third input, both special local integral groups are torsion of length one. Their reductions have combined dimension two, as does the global integral reduction. The residual special restriction map is injective by the six-coordinate table. Surjectivity follows by Nakayama. These are the rank-note arguments with $n=3$.

The reductions of the transported $R_0$ and $p$ have the same local cohomology classes. Residual special restriction is injective, hence
$$
[\bar R_0]=[\bar p].
$$
Changing the global base by an integral third-degree coboundary in the scaled variable gives
$$
\bar R_0=\bar p
$$
as global cochains.

Choose normalized integral cochains $b_{5,3},b_{17,3}$ whose respective local classes are represented by $d_6(H_q/3)$ at the indicated prime and zero at the other. Their rational classes form a basis of $H^1(G,W(6))$.

For the actual rational third correction, a third-degree global gauge now gives
$$
R=R_0+x b_{5,3}+y b_{17,3},\qquad x,y\in E.\tag{7}
$$

The denominator argument below does not assume that either coefficient is integral.

## 4. Local transport and the exact gauge correction

Here one must compare the primitive for the obstruction equation as well as the deformation.

Consider an arbitrary constant change of basis
$$
G(X)=1+AX+CX^2+DX^3+\cdots,\qquad\det G=1.
$$
Assume initially that $A,3C,9D$ are integral. Write $D_0=(9D)^0$.

The deformation transforms by
$$
F^{\rm new}=G^{-1}F\,gG.
$$
Through degree three, coefficient extraction gives
$$
p^{\rm new}=p+d_2A,\qquad
\bar R^{\rm new}=\bar R+d_6\bar D_0.
$$
In the second identity all cross terms contain a factor nine multiplying quantities whose denominators divide three. These include products of $A$ with $F_2$, $C$ with $p$, and $A$ with $C$.

The determinant condition is harmless for this transport. Given the prescribed first and second changes, a third coefficient completing the determinant to order three has scalar part $\mathrm{tr}(AC)/2$, whose denominator divides three. Its trace-free part is freely adjustable.

Consequently the local models of §2 can be transported to the actual lower representatives while keeping $R_0$ integral.

The extension transforms by
$$
\mathcal H^{\rm new}=G(X)^{-1}\mathcal H G(Y).
$$
For the list $(0,1,0,-1)$, the exact top-entry change is
$$
\Delta B=
2Au+2wA-C^*z+zC-AzA-cD+C^*cA.\tag{8}
$$
In particular
$$
\Delta\bar D_B=2\bar A\bar U-\bar D_0\bar c
=(\bar A-\bar D_0)\bar c.\tag{9}
$$

The first term on the right of (8) comes from the window $(0,1,0)$, whose top entry is $-2uI$. Omitting it would spoil the compatibility with the change in $p$.

Equations (8)–(9) prove that the residual comparison
$$
d_7\bar D_B=-(\bar R-\bar p)\smile\bar c
$$
transforms exactly as a primitive equation should.

### What happens to the base comparison at seventeen

Suppose we begin globally with $\bar R_0=\bar p$. Transport the lower representatives to the exact seventeen model. Use a further integral scaled third coboundary to realize the chosen $R_0$ model of §2.

After these operations $\bar R_0^{\rm loc}=\bar p^{\rm loc}$ again by (5). Thus, for the composite transport,
$$
d(\bar D_0-\bar A)=0.
$$
The term $\bar D_0-\bar A$ is an invariant of the local residual even adjoint representation. At seventeen this invariant space is precisely the diagonal line: inertia is residual-trivial, and Frobenius acts by minus one on both off-diagonal axes.

It follows from (9) that the possible remaining change to the base primitive is a diagonal multiple of $\bar c$. At normalized Frobenius it vanishes. On tame inertia it is diagonal. Hence it has zero effect on the lower Frobenius and off-diagonal tame readings in the divided test. The potentially remaining diagonal tame value at seventeen is multiplied by $(17^6-1)/3$, which vanishes modulo three even with one additional diagonal denominator.

At five the same invariant argument applies. In addition $\bar c(\tau_5)=0$, so even the residual diagonal tame reading is unchanged there.

For the two homogeneous directions one can independently change the representatives $b_q$ to their exact local models. If $b\mapsto b+d_6L$, the corresponding primitive changes by $-Lc$. This is precisely the representative change already used in the relative rank note. In the denominator stage apply this argument to the scaled homogeneous coefficients, so the relevant $L$'s are integral.

This proves that no uncontrolled lower Frobenius term can be introduced by the change to the seventeen gauge. It also explains why a single simultaneous global normalization at both special primes is unnecessary.

## 5. Normalization of the scalar input after changing $c$

At five let $c'=c+d_1e$ with $c'(\Phi_5)=0$. The scalar $e$ is integral because $5-1$ is a unit. At seventeen use the same normalization with $17-1$ in place of $5-1$.

The exact local change of the full extension is
$$
\varepsilon(g)eF_g(X)F_g(Y)^{-1}-eI.
$$
Consequently
$$
\Delta z=p_g\varepsilon(g)e,\qquad
\Delta W=Q_g\varepsilon(g)e,\qquad
\Delta U=\frac92p_g^2\varepsilon(g)e.
$$
On the degree-three window it gives
$$
\Delta B=(-F_3^*-F_2p)\varepsilon(g)e.
$$
Thus
$$
\Delta D_B=(R-3(Qp)^0)\varepsilon(g)e\pmod9.
$$

There is a subtlety. The new scalar $2U^{\rm new}$ still reduces to the old $\bar c$. Its reduction need not equal $\bar c'$.

To normalize the comparison equation define
$$
D_B^{\rm cmp}(g)=D_B^{\rm new}(g)-p_g\varepsilon(g)^5e,
\qquad
V_U=2U^{\rm new}+d_5e.
$$
Since $p$ is a cocycle in twist two,
$$
d_7\big(p_g\varepsilon(g)^5e\big)
=-p\smile d_5e.
$$
It follows that (1) becomes
$$
d_7D_B^{\rm cmp}
=-R\smile c'+p\smile V_U+
3(2(W^{\rm new})'p+Qpc'{}')^0
\pmod9.\tag{10}
$$
In particular
$$
\boxed{\bar V_U=\bar c',\qquad
V_U(\tau_5)/3\equiv2\equiv c'(\tau_5)/3.}\tag{11}
$$

For the first identity use $d_5e\equiv d_1e\bmod3$. For the second, $d_5e$ vanishes on inertia and $2\Delta U$ is divisible by nine.

The residual change to the primitive is now
$$
(\bar R-\bar p)\varepsilon(g)\bar e,
$$
as appropriate for the normalized primitive of the residual difference.

For clarity, apply the **matrix change first**, then normalize the Kummer representative and subtract the compensating term using the final $p$. If one interchanges the two full changes and still subtracts using the final $p$, their residual difference (matrix-first minus scalar-first) is
$$
 (d\bar D_0)(g)\varepsilon(g)e+\bar D_0(d_1e)(g)=d_7(\bar D_0e)(g).
$$
Indeed in the scalar-first order the $2\bar A\bar U$ term of (8) still uses the original $\bar c$, whereas $-\bar D_0\bar c$ uses the new $\bar c'$. The discrepancy is a coboundary and has no effect on the readings below.

## 6. The divided tame calculation

For a local differential put
$$
\mathscr E_q(D)=D(\Phi,\tau)-D(\tau^q,\Phi)
-\sum_{i=0}^{q-1}D(\tau^i,\tau).
$$
Let $\delta$ be the half-difference of diagonal entries in the ordered special basis.

Telescoping gives
$$
\mathscr E_q(dV)=
\left(\rho_7(\Phi)-\sum_{i=0}^{q-1}\rho_7(\tau)^i\right)V(\tau)
-(\rho_7(\tau)^q-1)V(\Phi).
$$
Since the diagonal projection of the double tame commutator is zero,
$$
\frac{\delta\mathscr E_q(dV)}{3q}
=
\frac{q^6-1}{3}\delta V(\tau)
-\frac{q-1}{2}\delta[T,V(\tau)]
-\delta[T,V(\Phi)].\tag{12a}
$$
The equality holds prior to reduction. A diagonal denominator three in $V(\tau)$ is allowed when evaluating the right side.

Assume for the moment that $x,y$ are integral. Use the local models and put
$$
V=D_B^{\rm cmp}+\frac{x_qH}3c',
\qquad x_5=x,\quad x_{17}=y.
$$
Then
$$
d_7V=-R_0\smile c'+p\smile V_U+
3(2W'p+Qpc'{}')^0\pmod9,\tag{13}
$$
where $W$ now denotes the normalized local primitive.

The residual equation for $D_B^{\rm cmp}$ is the cubic primitive equation for the combination $x b_{5,3}+y b_{17,3}$. The reading table of the rank note with $n=3$ gives the following (at Frobenius we specify only the lower component)
$$
\begin{array}{c|cc}
 &\tau &\Phi\\\hline
5 & yH\text{ on the diagonal}&-y(L-T)\text{, lower part}\\
17 & yJ/2\text{ off diagonal}&xjS_0/2\text{, lower part}.
\end{array}\tag{14}
$$
The five off-diagonal tame reading is zero since the reduced cochain is locally a cocycle and the corresponding off-diagonal twist-seven characters are unramified trivial. At seventeen only the lower component at Frobenius is needed, and
$$
jS_0/2=P+J/2.
$$
The extra diagonal ambiguity discussed in §4 does not affect these readings.

### At five

The left side of (12a), evaluated from (14), gives
$$
0-0-(-y)=y.
$$
Indeed $(5^6-1)/3$ is divisible by three and $c'(\tau_5)/3$ is integral.

For the first two terms on the right of (13), evaluate modulo nine.

* At $(\Phi,\tau)$, the diagonal projection is
  $$
  -\delta R_0(\Phi)\,5c'(\tau)
  +\delta p(\Phi)\,5^5 V_U(\tau).
  $$
  Both scalar arguments are divisible by three and agree after division by three modulo three. The matrix coefficients agree modulo three by (5). The result is zero modulo nine.
* At $(\tau^5,\Phi)$, the $c'$-term is zero. The $V_U$-term vanishes modulo nine after diagonal projection because $V_U(\Phi)\equiv0\bmod3$ and the diagonal of $p(\tau^5)$ is divisible by three.
* At each $(\tau^i,\tau)$, both scalar input values are divisible by three and both matrix diagonal coefficients are divisible by three.

For the last term of (13), it suffices to work modulo three before multiplication by three. The $Qpc'$ term vanishes. At $(\Phi,\tau)$ the $W'p$ product is scalar, since the two factors are diagonal. At $(\tau^5,\Phi)$ its diagonal projection vanishes because the off-diagonal factors are proportional to $L-T$. At the inertia pairs one factor is diagonal and the other off-diagonal.

Thus
$$
\delta\mathscr E_5(d_7V)\equiv0\pmod9,
\qquad\boxed{\bar y=0.}\tag{15}
$$

Notice that this calculation uses the normalized input $V_U$. Replacing it by $2U^{\rm new}$ without the compensating correction is not justified.

### At seventeen

The left side of (12a) is
$$
0-0-x=-x.
$$
Here $v_3(17^6-1)=3$, so even the diagonal denominator from $yHc'/3$ contributes zero modulo three. The off-diagonal tame part is upper, and the lower Frobenius part is $xP$.

For the first two terms of (13), both base Frobenius values $R_0(\Phi),p(\Phi)$ vanish exactly by (3). At $(\tau^{17},\Phi)$ the $c'$-term vanishes and the other scalar argument is divisible by three. The diagonal of $p(\tau^{17})$ is divisible by three.

At inertia pairs the scalar arguments agree modulo three by (11). We need one additional piece of precision here because $c'(\tau_{17})=1$. In formula (4) the diagonal of the scaled third coefficient is precisely $3s/2$ times its lower entry. The diagonal of $p_s$ is likewise $3s/2$ times its lower entry. Consequently
$$
\delta R_0(\tau^i)-\delta p(\tau^i)
=\frac{3i}{2}\big((R_0(\tau^i))_{21}-(p(\tau^i))_{21}\big)
\equiv0\pmod9
$$
by (5). Thus
$$
-\delta R_0(\tau^i)c'(\tau)
+\delta p(\tau^i)V_U(\tau)
\equiv0\pmod9.
$$

This additional diagonal congruence is needed at seventeen. Agreement of $R_0$ and $p$ modulo three alone would not suffice for the inertia sum.

For the remaining term in (13), use
$$
\bar p_\tau=P,\quad \bar Q_\tau=-J,\quad
\bar W_{\tau,\rm off}=-J/2,\quad
\bar W_{\Phi,\rm off}=P.
$$
The two Frobenius terms have zero diagonal projection. For the inertia sum one gets
$$
\delta\left(2 W'(\tau)p(\tau^i)
+Q(\tau^i)p(\tau^i)c'(\tau)\right)
=
-(i+i^2)\delta(JP).
$$
Since
$$
\sum_{i=0}^{16}(i+i^2)=136+1496=1632\equiv0\pmod3,
$$
the sum contributes zero to (13) modulo nine after multiplication by three.

Therefore
$$
\delta\mathscr E_{17}(d_7V)\equiv0\pmod9,
\qquad\boxed{\bar x=0.}\tag{16}
$$

## 7. Removing the provisional integrality assumption

Suppose $x,y$ require a common denominator $3^r$, with $r>0$ minimal. Write
$$
\tilde x=3^r x,\qquad\tilde y=3^r y,\qquad
\widetilde D_B=3^rD_B.
$$
The differential of $\widetilde D_B$ is integral and $\widetilde D_B$ vanishes at three. The odd-twist normalized injection therefore makes $\widetilde D_B$ integral. Otherwise a first nonzero scaled reduction would be a residual cocycle zero at three, hence a coboundary with invariant primitive there, which is impossible.

After scaling, the residual difference equation is exactly the cubic primitive equation for
$$
\tilde x b_{5,3}+\tilde y b_{17,3}.
$$
The base comparison in (13) is multiplied by $3^r$. Each of its first two terms **in combination** is already zero modulo three, using (5) and (11). Its last term contains an explicit factor three. Thus the scaled divided calculation has zero right side modulo three also when $r=1$.

The same tame readings give
$$
\overline{\tilde y}=0,\qquad \overline{\tilde x}=0,
$$
contradicting minimality.

Hence $x,y$ are integral. The same normalized odd-twist argument now makes $D_B$ integral. Applying the unscaled computations (15)–(16) gives $x,y\in3\mathcal O$.

## 8. Conclusion

The globally normalized base was chosen with $\bar R_0=\bar p$. Equation (7) and the divisibility of $x,y$ therefore give
$$
\bar R=\bar p
$$
as cochains.

Equation (1) now reduces to
$$
d_7\bar D_B=-(\bar R-\bar p)\smile\bar c=0.
$$
Since the primitive is zero at three, the normalized odd-twist injection gives $\bar D_B=0$.

This proves the proposed lemma under the cited lower arithmetic inputs:
$$
\boxed{
9F_3^0\text{ and }9B^0\text{ are integral},\qquad
9F_3^0\equiv p,\qquad9B^0\equiv0\pmod3.
}
$$

## Checks and dependencies

The main additional precision required beyond the earlier proposal is the seventeen inertia congruence
$$
\delta(R_0(\tau^i)-p(\tau^i))\equiv0\pmod9.
$$
It follows directly from the exact gauged model and its common diagonal-to-lower ratio $3i/2$.

The two other important corrections are the $2Au$ contribution in the degree-three extension gauge and the compensating change $V_U=2U^{\rm new}+d_5e$ when locally normalizing the Kummer cocycle. These account for the potential change between the representatives $\bar R_0$ and $\bar p$.

The following check uses only rational arithmetic for the sample lifts. It does not test the cohomological arguments.

~~~python
from fractions import Fraction as F
def red(x):
    x=F(x)
    return x.numerator*pow(x.denominator,-1,9)%9
for q,v,d in [(5,-1,1),(17,0,-1)]:
 V,D=F(v,3),F(d,9)
 E=2*V*D-F(2,3)*V**3+F(1,54) if q==5 else 0
 def row(s):
    C=[1,F(3*s**2,2),F(3*s**4,8),F(3*s**6,80)]
    S=[s,F(s**3,2),F(3*s**5,40),F(3*s**7,560)]
    def e(a):return [1,2*a*V,2*a*D+2*V**2,2*a*E+4*V*D+a*F(4,3)*V**3]
    def p(n,a):return sum(S[n-i]*e(a)[i] for i in range(n+1))
    def read(n):
        L=p(n-1,1)
        return tuple(red(3**(n-1)*a) for a in (F(3*s,2)*L,3*p(n,-1)-3*s*C[n],L))
    return [read(n) for n in (1,2,3)]
 for s in range(q+1):
    x,y,z=row(s)
    assert all((a-b)%3==0 for a,b in zip(x,z)) and (x[0]-z[0])%9==0
    if s in (1,q):print(q,s,x,y,z)
 h=(q*q-1)*V
 print('phi',red(h),red(9*((q**6-1)*E+h**3/6)))
~~~
