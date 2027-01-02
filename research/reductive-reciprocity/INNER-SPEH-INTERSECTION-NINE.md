# An intersection nine times larger than the common-coordinate field

**Conditional arithmetic calculation for review.** Use the signed seed and a maximal tower with $t=-1$ over $\mathbf Q_3(i)$. We take lists of length four ($d=3$) in the notation of [the kernel-field count](INNER-SPEH-KERNEL-FIELDS.md). This applies to the sum-zero family at $m=4$ and the unrestricted family at $m=5$, separately over the corresponding fixed field $K_T$ of the split representation.

The two exceptional fields $K_A,K_S$ have ranks nine and eight over $K_T$, and their compositum has rank twelve. The coordinates retained by both define a field $K_0$ of rank five. Rank alone would allow $K_A\cap K_S=K_0$. Instead the calculation below gives
$$
             \mathrm{Gal}((K_A\cap K_S)/K_0)
                     \simeq (\mathbf Z/3)^2 .
$$
Thus the rank-five intersection contains an extra finite layer. This does not contradict [the equality for lists of length three](INNER-SPEH-SAME-FIELD.md).

We use the rational lattice and [integral bound](INNER-SPEH-INTERSECTION-BOUND.md), the [signed rank witnesses](INNER-SPEH-RELATIVE-RANK.md), [corrected mixed calculation](INNER-SPEH-THREE-BOUND.md), and the [third correction for the order-four comparison](INNER-SPEH-THIRD-CORRECTION.md). This is a proof under those inputs, not a Lean verification of the Galois image. Put $N=\ker T$ and $M$ equal to the subgroup of the simultaneous image with all common coordinates zero. The quotient of $M$ by the sum of its two pure omission subgroups is the defect group above. The integral bound kills each of the three trace-free axis defects by three and bounds its order by three.

## Coordinates and the comparison
The relevant lists have length four. The two fields retain the following coordinates:
$$
 \begin{array}{c|c|c}
 &\text{Coordinates}&\text{Rank}\\ \hline
 P_A&c,Z_1,Z_2,u_2,u_3&9\\
 P_S&c,Z_1,u_2,Z_3&8\\
 \text{Common}&c,Z_1,u_2&5.
 \end{array}
$$
Here $P_S$ is the alternating direction. The generic field has rank twelve.

The only possible mixed defect is between $Z_2$ and $Z_3$. The scalar $u_3$ is separated by the dihedral average.

Use the scaled notation of [the THREE-BOUND note](INNER-SPEH-THREE-BOUND.md) and [the THIRD-CORRECTION note](INNER-SPEH-THIRD-CORRECTION.md):
$$
 p=F_1,\quad Q=3K,\quad
 z=Z_1,\quad W=3Z_2,\quad U=9u_2,\quad D=9Z_3.
$$
Multiplication by these nonzero scalars has no effect on any coordinate kernel. Use the rational dihedral axes
$$
                  S=iS_0,\qquad H=RS_0,\qquad J=iR.
$$
Below their reductions are denoted by the same letters. The letter $J$ here is the global rotation axis, not the local upper matrix at seventeen.

### The change from the order-four test to the alternating test

The third-correction note computes the tower with $t=1$, using the list $(0,1,0,-1)$. Its signed result is
$$
            \overline{9F_3^0}=\bar p,\qquad
            \overline{9B^0}=0.
$$
For $t=-1$, normalize the alternating list as
$$
                       (1,-1,1,-1)/2.
$$
Both lists have endpoint difference one. Their middle differences are respectively $1$ and $-1$.

Write $\Xi$ for the mixed term of the corrected calculation. Put
$$
 A=9(F_{3,-}^0-F_{3,+}^0),\qquad E_*=D-9B^0 .
$$
Here $+$ denotes the comparison $t=1$ and $-$ the tower $t=-1$. The trace-free reading on $(1,-1,1,-1)/2$ is $Z_3$, since its endpoint difference is one. The scalar part is irrelevant. The normalization of $z,W,D$ is in the parity variable $X$ of the mixed calculation; we do not make the further substitution $X=3x$ of the periodic series argument.

## 1. Third correction and sign

Use the convention of [the THREE-BOUND note](INNER-SPEH-THREE-BOUND.md). Write the trace-free inhomogeneous degree-three polynomial as
$$
(X^3-Y^3)P+(X^2Y-XY^2)\Xi.
$$
Its evaluation on a list is
$$
(s_0-s_3)P+(s_1-s_2)\Xi.
$$
Only $P$ changes when the third correction is changed, and its change is the cup of the new third coefficient with $c$.

The two lists have readings $(1,1)$ and $(1,-1)$. Since the inhomogeneous polynomial gives **minus** the differential, subtraction gives exactly
$$
d_7E_*=-A\smile c+18\Xi,
$$
with the preceding definitions. In particular the sign before $18\Xi$ is positive.

### A simpler local transport proof

Keep $3\Xi$ in the original global gauge. Its residual tame diagonal reading is invariant under all the lower changes needed to compute it locally.

Indeed, under the matrix gauge
$$
G=1+LX+CX^2+\cdots,\qquad L,\ 3C\text{ integral},
$$
the newly generated mixed $X^2Y$ coefficient of $G(X)^{-1}\mathcal H G(Y)$, starting with zero degree-three entries, is
$$
3Lu+wL-C^*z-LzL+C^*cL.
$$
Multiplication by three makes every term integral, including $9Lu$. The discrepancy of the corresponding scaled mixed obstructions is therefore an integral coboundary. Its residual tame diagonal reading is zero by telescoping. The Kummer change has the same property, since its mixed increment is $-F_2p\,\varepsilon(g)e$, as at `THREE-BOUND` line 143.

This proves that the local calculations of $3\Xi$ apply to its unchanged global representative.

Since the lower data are identical, $A$ is an adjoint cocycle in twist six. Up to a pure third-degree global gauge write $A=x b_{5,3}+y b_{17,3}$ using the basis of [the rank calculation](INNER-SPEH-RELATIVE-RANK.md). Here $x,y$ are initially rational; put $x_5=x$ and $x_{17}=y$. Locally replace $A$ by $A+d_6L$, and replace $c$ by $c'=c+d_1e$. Make the exact primitive adjustment
$$
E'(g)=E_*(g)+A(g)\varepsilon(g)e-Lc'(g).
$$
The product differential gives
$$
d_7E'=-(A+d_6L)\smile c'+18\Xi.
$$
In particular the inhomogeneous term remains unchanged.

Taking the desired local representative $A+d_6L=d_6(x_qH_q/3)$ leaves the exact equation
$$
\boxed{d_7V=18\Xi,\qquad V=E'+(x_qH_q/3)c'.}
$$

This is sufficient for the entire divided calculation. It avoids needing to compare separately the two compensating scalar terms of [the THIRD-CORRECTION note](INNER-SPEH-THIRD-CORRECTION.md). Those terms are important for the individual third-correction computation, but cancel from this difference calculation.

### The divided readings

At five, the pinned calculation at `THREE-BOUND` lines 174–196 gives
$$
\delta_5\mathscr E_5(3\Xi)=5/2=1\pmod3.
$$

At seventeen the signed table at lines 157–164 gives, using $P=E_{21},J_{17}=E_{12}$,
$$
p_i=iP,\quad Q_i=-iJ_{17},\quad
z_{\tau,\mathrm{off}}=P/2,\quad W_{\tau,\mathrm{off}}=-J_{17}/2.
$$
The two Frobenius contributions to the diagonal vanish by the two nilpotent-square identities. The inertia terms before the overall sign have diagonal part
$$
-(i^2+i)\delta(J_{17}P).
$$
Their sum is zero modulo three since $136+1496=1632$. Hence the seventeen reading is zero.

The right side after division by $3q$ is $2/q$ times the reading of $3\Xi$. The homogeneous left sides at twist seven are $y,-x$, by `THIRD-CORRECTION` lines 414–462 and 485–491. Therefore
$$
\bar y=2/5=1,\qquad \bar x=0.
$$

The denominator argument works especially cleanly in this formulation. After minimally clearing $3^r$ with $r>0$, the divided right side is a multiple of $3^r$, because $3\Xi$ is integral. The normalized odd-twist injection makes the scaled primitive integral. The homogeneous tests then contradict minimality.

Thus the proposed residual equation
$$
d_7\bar D=-\bar b_{17,3}\smile\bar c
$$
has the stated sign.

## 2. Wild normalization and residual table

The correction and extension gauges should be normalized **together**. This is a small but substantive point.

On wild inertia at two, the correction can be trivialized successively with gauge coefficients $L,C,G_3$ satisfying
$$
L,\quad 3C,\quad 9G_3\ \text{integral}.
$$
At each stage the relevant scaled coefficient is an integral cocycle on a pro-two group, so averaging gives an integral primitive in that scaled lattice. The lower cross terms obey the same bounds. The determinant-one scalar adjustments preserve them.

In this paragraph only let $R_+=9F_{3,+}^0$; the symbol $R$ in the dihedral axes denotes the rotation. Write $G_0=(9G_3)^0$. The third-correction transport formulas, lines 276–322, give
$$
\bar R_+^{\rm new}=\bar R_++d\bar G_0,\qquad
\bar p^{\rm new}=\bar p+d\bar L.
$$
Starting with $\bar R_+=\bar p$, both new cochains vanish on wild inertia. Thus $\bar G_0-\bar L$ is invariant on the residual trace-free dihedral plane and hence zero. The residual primitive change for the order-four list is consequently
$$
(\bar L-\bar G_0)\bar c=0.
$$
For the alternating list the change in the coefficient of $Lu$ differs by six, so the same conclusion holds modulo three after scaling. Equivalently one may use the difference equation of §1 and then normalize its integral $b_{q,3}$ and primitive together.

This justifies carrying the residual identities into the actual wild-normalized gauge used by the character idempotents.

Here is the residual table. In the rational axes, `THREE-BOUND` lines 71–78, 107 and 164, together with `RELATIVE-RANK` lines 35–44, give
$$
\begin{array}{c|ccc}
 &p&Q_0+b_{5,2}-b_{17,2}&b_{17,3}\\ \hline
S&(1,1)&(-1,1)&(0,-1)\\
H&(0,0)&(1/2,1/2)&(0,0)\\
J&(-1,1)&(-1,-1)&(0,1).
\end{array}
$$
In particular $b_S=p_S+Q_S$, $b_J=Q_J-p_J$.

The residual axis projectors commute with the full residual action because the latter is dihedral and the twists under comparison agree modulo three. A difference coboundary of the even inputs, zero on wild inertia, has zero primitive by the trace-free invariant test. Now $d\bar z=-\bar p\smile\bar c$, $d\bar W=-\bar Q\smile\bar c$ and $d\bar D=-\bar b_{17,3}\smile\bar c$; the bracket term in $dW$ disappears on reduction. Here $Q_0$ denotes the scaled base in the [corrected mixed calculation](INNER-SPEH-THREE-BOUND.md), so $\bar Q=\bar Q_0+\bar b_{5,2}-\bar b_{17,2}$. The normalized odd-twist injection then gives the following cochain relations
$$
\bar D_S=\bar z_S+\bar W_S,\quad
\bar D_J=\bar W_J-\bar z_J,\quad
\bar D_H=\bar z_H=0.
$$

No passage from residual cohomology to a chosen integral representative is being assumed here.

## 3. Actual lattice and the two nonzero defects

The following details establish that the lower bounds are attained integrally.

The signed descent for $t=-1$ puts every trace-free axis coefficient in $\mathbf Q_3$. The scaled coordinates $z,W,D$ are integral, and the three displayed axes are an integral basis of the descended trace-free lattice. Their projected values therefore lie in $\mathbf Z_3$.

The simultaneous compact image is a closed additive subgroup, hence a $\mathbf Z_3$-module. The dihedral idempotents preserve it because their denominators divide eight. Thus these operations produce **actual image elements**. This also applies to integral linear combinations taken by limits.

Choose the scalar projection of an image element with $c=1$. Such a coordinate is available by the Kummer averaging argument and the normalization of $c$. The scalar $U$ need not be zero.

Conjugating and projecting gives
$$
(\bar z_i,\bar W_i)
=\bar\varepsilon(g)(\bar p_i(g),\bar Q_i(g)).
$$
Indeed the trace-free degree-two term of $F(X)F(Y)^{-1}$ is $(X^2-Y^2)K$, and an initial scalar degree-two term has no trace-free output in that degree. This proves the formula directly.

For $S,J$ the two column pairs in the table have nonzero determinants modulo three. If the evaluated vectors failed to span $\mathbf F_3^2$, a nonzero linear combination of the corresponding cocycles would vanish identically, contradicting the table. Thus the projected actual lattice maps onto $\mathbf Z_3^2$, by Nakayama.

One may therefore choose, on either axis separately, an actual element with
$$
z_i=0,\qquad W_i=1.
$$
All scalar and other trace-free coordinates vanish by projection. It belongs to $M$, and $D_i\equiv1\bmod3$. A pure $W_i$ or pure $D_i$ element must have that coordinate divisible by three. Hence each axis contributes a nonzero defect.

The upper bound at $d=3$ makes both defects exactly cyclic of order three.

## 4. The $H$ axis

We need an integral subtraction on this axis; a statement about rational spans is insufficient.

Write $\gamma$ for the normalized special tame inertia element at five. Its seed image is $\exp(3T_5)$, and
$$
\bar T_5=S-H,\qquad [S,J]=2H.
$$
Consequently the coefficient $\alpha$ of $H$ in $\mathrm{Ad}R(\gamma)J$ has
$$
\alpha/3\equiv2\pmod3,\qquad v_3(\alpha)=1.
$$

First choose a projected $H$-axis element with $W_H$ a unit, using the nonzero $Q_H$ class. Its $z_H$ belongs to $3\mathbf Z_3$.

Choose a $J$-axis element with $z_J=1$. Conjugate by $\gamma$ and project to $H$. Its $z_H$ is exactly $\alpha$. Its $W_H$ is divisible by three: the transported original $W_J$ contributes $\alpha W_J$, while the lower-to-higher correction has the explicit factor three in $W=3Z_2$, and $p_\gamma$ is integral.

An integral multiple of the second element cancels the first element's $z_H$ exactly without changing its unit $W_H$ modulo three. Thus there exists
$$
v=(W_H,D_H)=(a,b)\in M_H,\qquad
a\in\mathbf Z_3^\times,\quad b\in3\mathbf Z_3.
$$

Next use the $J$-axis element of $M$ already constructed with $W_J,D_J$ units. The only potentially dangerous degree-two to degree-three trace-free transport is a multiple of
$$
(X+Y)(X^2-Y^2)=D_{\rm poly}S_{\rm poly}^2.
$$
This vanishes exactly in the $t=-1$ window quotient. The remaining contribution from that transport is scalar and dies under the character projector. There are no lower inputs in $M_J$.

Thus the transported $H$-axis element is exactly
$$
w=(\alpha W_J,\alpha D_J).
$$
Subtract
$$
w-\frac{\alpha W_J}{a}v
=\left(0,\ \alpha D_J-\frac{\alpha W_J}{a}b\right).
$$
The multiplier is integral of valuation one. The second term of the last coordinate has valuation at least two, whereas the first has valuation one.

This establishes a **pure** $D_H$-element of valuation one. Since the whole $D_H$ projection is contained in $3\mathbf Z_3$, its pure sublattice is the entire projection. The $H$-axis defect is zero.

This proof needs neither an abstract integral splitting nor saturation of an uncomputed lattice.


## 5. Conclusion

The two outer defects are independent because the two integral character idempotents are orthogonal. They contribute one copy of $\mathbf F_3$ each. The middle defect is zero; the scalar summands were already separated by averaging. This proves the claimed degree nine. The Galois group of the compositum is therefore the fibre product of the two Galois groups over the **actual intersection**, not over $K_0$.
