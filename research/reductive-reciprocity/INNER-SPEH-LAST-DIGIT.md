# Last-digit freedom for the signed eight-dimensional image

**Conditional theorem and proof for review.** Fix the seed, parity lattice and parameters of [the residual example](INNER-SPEH-RESIDUAL-24.md). At each precision require the same kernel, the same literal matrix image, and isomorphic restrictions over that coefficient ring to every decomposition group. We count global linear conjugacy classes.

The count is
$$
 \boxed{\#\mathcal C_r=81\cdot6\cdot9^{r-1}
                      \quad(r\ge2).}
$$
Here $O_r=\mathbf Z_3[j]/3^r$, $j^2=-1$, and $\mathcal C_r$ denotes the specified literal-image, literal-kernel, locally ambient-conjugate representations up to global linear conjugacy over $O_r$.

The image of reduction from level $r+1$ to level $r$ ($r\ge1$) consists of exactly
$$
                        \boxed{6\cdot9^{r-1}}
$$
classes. Every such class has $9\cdot81=729$ lifts up to global conjugacy. Every other class has none.

| Precision | All classes | Classes lifting one step |
|---|---:|---:|
| $3$ | 24 | 6 |
| $9$ | 4,374 | 54 |
| $27$ | 39,366 | 486 |
| $81$ | 354,294 | 4,374 |

For compatible towers of global conjugacy classes, the correction-digit freedom disappears completely. The persistent parameters are exactly the integral Kummer parameters reducing outside $\mathbf F_3$.

The first lift from three to nine is [exceptional](INNER-SPEH-LIFT-TO-NINE.md). From nine onwards, all extra diagonal changes are confined to the last digit. They are visible in the count at that level, but **none of their nontrivial classes lift one step**. The proof has two parts: a pair of obstructions detects the preceding digit, and a calculation of additive maps bounds the new digit. The arithmetic inputs are those of [the full calculation modulo nine](INNER-SPEH-FULL-MOD-NINE.md).

## 1. Notation and finite-level inputs

Write $O_r=\mathbf Z_3[j]/3^r$, $k=\mathbf F_9$, $c=1-j$, and keep the signed $A=1+j,\ B=-1-A$ example. Write $L_r$ for its diagonal radical, excluding the independently available shear.

The first-order joint image on this radical is
$$
 \begin{aligned}
 X&=-xS+cyH-czR,\\
 D&=juS-yH+jvR,\\
 R_0&=I+3(D+\lambda I/2)\pmod9,\qquad
 \varepsilon=1+3\lambda\pmod9.
 \end{aligned}
$$
The six prime-field coordinates are independent. We use the [proved modulo-nine saturation](INNER-SPEH-FULL-MOD-NINE.md)
$$
 \ker(L_2\longrightarrow (X,D,\lambda))
     =3\mathfrak{sl}_2(k)=L_2^3[L_2,L_2].
 \tag{1}
$$

All these inputs are the ones used in the previous modulo-nine audit, from the signed first-order table in [the one-square test](INNER-SPEH-LIFT-TO-NINE.md) and the cube–commutator calculation.

Write the parity correction as $p$, so
$$
 p(gh)=p(g)+\varepsilon(g)^2\mathrm{Ad}R_0(g)p(h).
 \tag{2}
$$
The corrections are trace-free.

A marking is an automorphism of the given image, by the image and kernel conditions. By Chebotarev it preserves ambient conjugacy of every element, hence each reduction kernel. Normalize its reduction by inner conjugacy as in the [mod-nine classification](INNER-SPEH-FULL-MOD-NINE.md). Lift the inner conjugation and normalize the full complement $Q=\Delta\times\langle d\rangle$ pointwise. Trace recovery fixes the entire seed and cyclotomic characters, including at higher precision. Here is the minor extension needed for that assertion.

Put $F(t)=1+t+t^2+t^3$. Equality of traces against the four wild basis elements gives
$$
                 F(\varepsilon')R'_0=F(\varepsilon)R_0.
$$
Taking determinants on the radical gives
$$
                 \varepsilon'F(\varepsilon')^2
                           =\varepsilon F(\varepsilon)^2.
$$
The derivative of $tF(t)^2$ at $1$ is $64$, a 3-adic unit. Thus this function is injective on $1+3\mathbf Z_3$ at every precision. Consequently $\varepsilon'=\varepsilon$ and $R'_0=R_0$.

The fixed central sign separates the shear and diagonal radical exactly as at precision two. We can therefore work exclusively with the diagonal marking, setting the shear to zero in the obstruction tests.

## 2. A source of actual pure translations at every precision

The following observation is useful for avoiding any conjectural higher saturation.

**Lemma.** For each $r\ge2$ there exists $s\in L_r$ with $R_0(s)$ scalar, $p(s)=0$, and $\varepsilon(s)=1+3\lambda_s$ with $\lambda_s$ a unit. Furthermore the actual diagonal group contains all pure translations in
$$
                         9\mathfrak{sl}_2(O_r).
 \tag{3}
$$

**Proof.** The six-coordinate quotient has a dihedrally fixed element with $D=X=0,\lambda=1$. Lift it to a dihedrally fixed element of $L_r$ by coprime action. Explicitly, for a normal invariant subgroup of a finite 3-group, fixed points of the acting 2-group surject onto fixed points of the quotient. This is the complement-conjugacy form of Schur–Zassenhaus.

The resulting $R_0(s)$ commutes with the wild dihedral matrices and is scalar. Its correction is a dihedrally invariant trace-free matrix and vanishes. The normalized marking fixes $s$: the seed and cyclotomic value stay fixed and the same centralizer argument forces the new correction to be zero.

Put
$$
                          b=\varepsilon(s)^2-1.
$$
Then $v_3(b)=1$, and the exact commutator calculation gives
$$
              R_0([s,g])=I,\qquad\varepsilon([s,g])=1,
              \qquad p([s,g])=b\,p(g).
 \tag{4}
$$

By (1), the available readings of $p(g)$ include every $3Y$ modulo nine. Thus the pure translations in (4) include lifts of a basis of
$$
              9\mathfrak{sl}_2(O_r)/27\mathfrak{sl}_2(O_r).
$$
The pure translation subgroup is additive. Successive multiplication by three and subtraction generate the entire module (3). Equivalently apply Nakayama over $\mathbf Z/3^r$ to its prime-field basis. $\square$

An immediate further consequence is that every desired trace-free lift of any available residual correction $X$ is an actual correction reading, if its higher seed coordinates are left unrestricted. Indeed (1) supplies the second digit and (3) supplies all later digits.

Moreover pure translations of the form $bY$ are available whenever $\bar Y$ is in the residual correction space. This is enough for both obstruction arguments. It does **not** assert that the pure translation subgroup contains every $3Y$ at all precisions.

## 3. The singular obstruction forces $a_H=a_R$

First work modulo 27. Suppose a normalized marking lifts a modulo-nine correction type $a$. Thus
$$
                  p' =p+3f_a(X)\pmod9,
 \qquad
                  f_a(X)=a_S X_S+a_H X_H+a_R X_R.
 \tag{5}
$$

Choose the residual singular correction
$$
                             X=c(H-R).
$$
In the fixed dihedral basis $H-R=2E_{12}$, so choose an exact lift $Y=c(H-R)$ with $Y^2=0$.

By the preceding lemma choose $g$ with $p(g)=Y\bmod9$. Formula (4) supplies an actual pure translation $h=[s,g]$ with correction $bY\bmod27$.

Since the normalized marking fixes $s$, its marked correction is
$$
                        p'(h)=bY+3b f_a(X)\pmod{27}.
$$
The unknown third digit of $p'(g)$ has disappeared.

For a pure translation divisible by three, integral conjugacy of the full eight-dimensional matrices implies conjugacy modulo nine of their differences from the identity divided by three. The latter have two copies of the scaled correction as their only arrows.

The unmarked arrow is a unit multiple of $Y$, which has one unit elementary divisor and one zero elementary divisor over $O_2$. The marked arrow is a unit multiple of $Y+3f_a(X)$. Preservation of the elementary divisors forces its determinant to vanish modulo nine.

For trace-free two-by-two matrices,
$$
       \det(Y+3f_a(X))
          \equiv-3\mathrm{tr}(Xf_a(X))\pmod9.
$$
Here
$$
                \mathrm{tr}(Xf_a(X))
                         =2c^2(a_H-a_R).
$$
Therefore
$$
                             \boxed{a_H=a_R.}            \tag{6}
$$

Equivalently the unmarked pair of arrows factors through two free coordinates. Any similar matrix also does, so all its three-by-three minors vanish. Select the two rows and columns of one marked arrow and a unit entry of the other. The minor is the determinant times a unit. This [Lean calculation](../../lean/reductive-reciprocity/ReductiveReciprocity/JLSingularArrow.lean) does not require the conjugator to preserve parity.

This obstruction explains why the singular case changes at the next precision. At modulo nine a singular residual correction is accompanied by a seed derivative which can supply the missing conjugator. The commutator with $s$ produces a **pure** singular translation one digit deeper. Its divided elementary divisors detect the discrepancy.

## 4. The mixed one-square witness forces the remaining equality

Use the same residual element as in [the one-square test, §4](INNER-SPEH-LIFT-TO-NINE.md#4-one-test-element):
$$
                     X=-S+cH-cR,\qquad
                     D=-jS-H+jR.
$$
Then
$$
                              \mathrm{tr}(DX)=0.
$$

Choose an actual lift $g$ with these first-order coordinates, zero shear and $\varepsilon(g)=1$ exactly. The last requirement is achieved by multiplying by a suitable power of the scalar element $s$. Since the initial $\lambda$ is zero, that power can be divisible by three and does not disturb the prescribed first-order readings.

Write $M=R_0(g)$. We arrange the stronger condition
$$
                               \mathrm{tr}(p(g)M)=0
                                     \pmod{27}.         \tag{7}
$$
Initially it already holds modulo nine, because $p$ is trace-free and $\mathrm{tr}(DX)=0$.

To change the final digit, multiply on the left by a pure translation $bY$ from (4). The trace changes modulo 27 by
$$
                         3b\,\mathrm{tr}(\bar Y D).
$$
The available residual directions $S,cH$ give pairings proportional to $j,c$, which are independent over $\mathbf F_3$. Thus we can achieve (7) without changing $M,\varepsilon,X,D$.

### The exact polynomial test

On a parity block the matrix of this element is
$$
                   B_p=
                   \begin{pmatrix}M&0\\pM&M\end{pmatrix}.
$$
For trace-free $p$, the two-by-two Cayley–Hamilton identity gives
$$
 B_p^2-\mathrm{tr}(M)B_p+\det(M)I
  =
  \begin{pmatrix}
       0&0\\
       \mathrm{tr}(pM)M&0
  \end{pmatrix}.                                      \tag{8}
$$
For example multiply the lower-left block on the right by $M^{-1}$ and use
$$
             pM+Mp-\mathrm{tr}(M)p
                       =\mathrm{tr}(pM)I.
$$

The polynomial in (8) annihilates the whole unmarked representation at $g$ by (7). Since $M$ is unchanged under the marking, conjugacy forces it to annihilate the marked representation as well.

But (5) gives
$$
 \mathrm{tr}(p'M)-\mathrm{tr}(pM)
                   =9\mathrm{tr}(f_a(X)D)\pmod{27}.
$$
The unspecified $9$-digit of $p'-p$ contributes zero, using trace-freeness and $M\equiv I\bmod3$.

The signed calculation is
$$
             \tfrac12\mathrm{tr}(f_a(X)D)
                      =j a_S-c a_H+jc a_R.
$$
Consequently
$$
                       j a_S-c a_H+jc a_R=0.
 \tag{9}
$$
Since $j-c+jc=0$ and (6) holds, we obtain
$$
                             \boxed{a_S=a_H=a_R.}
$$

This is a polynomial conjugacy obstruction independent of the block shape of the conjugator. The [Lean verification](../../lean/reductive-reciprocity/ReductiveReciprocity/JLBlockTrace.lean) checks the polynomial test, including unrestricted similarity on the pair of blocks, the trace-difference identity, and the common-digit conclusion from (6) and (9). It does not construct the test elements in the Galois image.

## 5. Exact consequence at precision three

The two independent conditions on $k^3$ have common kernel the common-scalar line. Thus among
$$
                              k^3/k(1,1,1)
$$
exactly the zero class lifts.

Each of its 54 shear markings modulo nine lifts by the integral Kummer construction already established in [the common-image note](INNER-SPEH-COMMON-IMAGE.md).

Hence the exact downstairs answer is

| Modulo-nine diagonal type | Classes | Classes admitting a modulo-27 lift |
|---|---:|---:|
| Common digit, modulo global scaling | 54 | 54 |
| Other 80 digit types | 4,320 | 0 |
| **Total** | **4,374** | **54** |

The obstruction already uses individual ambient conjugacy at elements of the finite image. Finite Chebotarev therefore detects the failure at good Frobenius elements. It is stronger than a failure of simultaneous local conjugacy at a bad place.

## 6. Carrying the common scalar through reduction

The induction concerns the **actual** marking after fixing $Q$ pointwise, not a chosen conjugate that might fail to preserve the higher image. At precision $n\ge2$ our assertion is
$$
 p_\alpha(g)=u\,p(g)+3^{n-1}f_a(X(g))\pmod{3^n},\qquad
 u\in O_n^\times,\quad u\equiv1\pmod3,\qquad
 f_a(X)=a_S X_S+a_H X_H+a_R X_R . \tag{10}
$$
Here $g\in L_n$ and $X_i$ denotes the component on the indicated axis. The marking on the shear subgroup is treated separately. At $n=2$ this is [the full mod-nine result](INNER-SPEH-FULL-MOD-NINE.md) with $u=1$.

Fix the complement at level $n+1$ and reduce. That reduction fixes the same complement and satisfies (10) by induction. Take any lift $\widetilde u$ of $u$. The new correction above it is
$$
 p_\alpha(g)=\widetilde u p(g)+3^{n-1}f_a(X(g))+3^n Z_g\pmod{3^{n+1}},
$$
where the lifts of $f_a$ can be taken trace-free and $Z_g$ is trace-free modulo three. We need not know $Z_g$.

**Singular test.** Choose $p(g)=Y=c(H-R)$ to precision $n$ by §2. For $[s,g]$ divide the two translation arrows by $b=\varepsilon(s)^2-1$, losing one digit. The resulting arrows are $Y$ and $\widetilde uY+3^{n-1}f_a(X)$ modulo $3^n$. Indeed $b$ is three times a unit, and the commutator multiplies the unknown digit by $b$. Conjugacy still forces vanishing of the second determinant by §3. That determinant is
$$
 -3^{n-1}\widetilde u\,\mathrm{tr}(Xf_a(X))\pmod{3^n}.
$$
The quadratic term vanishes even for $n=2$. Hence $a_H=a_R$.

**Mixed test.** At the element of §4 we can arrange $\mathrm{tr}(pM)=0\bmod 3^{n+1}$ successively. The translations $bS$ and $bcH$ give independent pairings in the first adjustable digit; their powers by successive factors of three adjust every later digit. As $M\equiv I+3D\bmod9$,
$$
 \mathrm{tr}(p_\alpha M)=
 \widetilde u\,\mathrm{tr}(pM)+3^n\mathrm{tr}(f_a(X)D)\pmod{3^{n+1}}.
$$
The unknown digit drops out by trace-freeness. The first term is zero by construction. The polynomial test (8) gives (9), so $a_S=a_H=a_R$. Thus the common digit can be absorbed into the lower unit, and the reduced correction is $u_0p$ for some $u_0\equiv1\bmod3$.

## 7. Exhaustion at the new level

Put $r=n+1$ and lift $u_0$ to a unit $u_1$ at precision $r$. Define
$$
 f(g)=(p_\alpha(g)-u_1p(g))/3^{r-1}\pmod3 \quad (g\in L_r).
$$
No marking has been rescaled. The correction law (2) makes $f$ additive on this radical, since its action on the last digit is trivial. The map is equivariant under the wild dihedral action.

### A pure seed test

Suppose $p(g)=0$ and $\varepsilon(g)=1$. For each wild axis matrix $\delta$, compare the matrices at $g\delta$. With $M=R_0(g)\equiv I\bmod3$, the unmarked matrix is four copies of $M\delta$. Its quadratic characteristic polynomial annihilates the representation. The marked correction is $3^{r-1}f(g)$ since $\delta$ is fixed. Applying (8) gives
$$
                3^{r-1}\mathrm{tr}(f(g)M\delta)=0\pmod{3^r}.
$$
The three residual axes span the trace-free subspace and its trace pairing is nondegenerate. Thus $f(g)=0$. This works even for a seed arbitrarily close to a scalar.

### Removing higher digits

For $g\in\ker(L_r\to L_2)$ its correction is divisible by nine. Remove it by a pure translation in the commutator subgroup, using §2. This does not change $f$. Now remove the cyclotomic coordinate by a power $s^{3a}$, since $\varepsilon(s)$ generates the principal units and the initial coordinate is one modulo nine. This also leaves $f$ unchanged and the correction zero. The pure seed test applies. Therefore $f$ factors through $L_2$.

By (1), $f$ factors further through the six prime-field coordinates. Dihedral equivariance leaves
$$
 f_S=a_SX_S+b_SD_S,\qquad f_H=a_HX_H,\qquad f_R=a_RX_R+b_RD_R.
$$
For $D=jS,jR$ separately, take the corresponding pure derivative at precision two with $p=0,\varepsilon=1$. Lift arbitrarily, remove the correction divisible by nine, and adjust the cyclotomic coordinate by $s^{3a}$ as before. The derivative is unchanged since $R_0(s)^3\equiv I\bmod9$. The pure seed test forces $b_S=b_R=0$. This proves (10) at the new precision.

### Attainment of each final-digit change

For $r\ge3$, all $3^{r-1}f_a(X)$ are actual pure translations by (3). They define automorphisms, with inverse obtained by replacing $a$ by $-a$. At $r=2$ this is the original saturation proof.

The local conjugator calculations from the modulo-nine audit lift unchanged by taking
$$
 P_e=\begin{pmatrix}
 I+3^{r-1}U&0\\3^{r-2}C_e&I
 \end{pmatrix},\qquad
 P_o=\begin{pmatrix}
 I&0\\3^{r-2}C_o&I+3^{r-1}V
 \end{pmatrix}.
$$
After division by $3^{r-1}$ their equations are exactly
$$
 f_a=-XU+[C_e,D]-2\lambda C_e,\qquad
 f_a=VX+[C_o,D]-2\lambda C_o
$$
over $k$. Terms involving every higher seed or correction digit disappear. They preserve the genuine shear as before. When a local complement must be centralized choose lifts in its exact centralizer, by prime-to-three averaging. Merely commuting after reduction would not suffice. Thus the simultaneous local solutions in [the precision-two proof](INNER-SPEH-FULL-MOD-NINE.md) apply at every step.

## 8. Counting and reduction

The normalized top-digit changes are parametrized by $k^3/k(1,1,1)$, with $k=\mathbf F_9$. The independent shear changes are $\mathrm{GL}_2(\mathbf Z/3^r)$ modulo postcomposition by $O_r^\times$, represented uniquely by $x+t y$ with $t$ reducing outside $\mathbf F_3$. The same two-element argument as in [the integral companion](jl-integral-companions/jl-integral-companions.pdf) gives $6\cdot9^{r-1}$ such choices. Multiplicity-slot and relative parity scaling implement the two scalar equivalences independently. There are no further identifications, since a conjugator of normalized markings must centralize the same marked complement. In detail, a global conjugator preserving $Q$ is scalar on the seed factor in each parity block. The top-left intertwining equation makes its multiplicity matrix lower triangular because some correction entry is a unit. Taking the trace of the lower-left equation removes the scalar coboundary term as before, leaving $p'=vp$ for one unit $v$ when comparing the corrections of two globally conjugate markings. Between representatives with lower unit one, $v\equiv1\bmod3^{r-1}$, so the three final digits differ by a common scalar. Conversely, the $u$ of (10) can be removed when comparing to the already constructed representative with unit one: $u^{-1}3^{r-1}=3^{r-1}$ in $O_r$. This uses only a comparison of existing representations and makes no assumption that a prescribed lower normalizer lifts. This proves the count.

Reduction forgets the top-digit change completely. Each admissible lower parameter has nine scalar lifts, and each has 81 top-digit choices. Conversely the scalar family gives compatible lifts to every precision. Exactly nine of those 729 children survive a further step. Thus one-step liftability already implies indefinite liftability for classes. This describes the inverse limit of the sets of conjugacy classes for this particular image, not lifts of arbitrary chosen representatives. For a strictly compatible tower of actual matrices, the conjugators to the coherent scalar-shear model can also be chosen integrally at infinite depth: in $\mathrm{GL}_8(\mathbf Z_3[j])$ the sets of conjugators modulo $3^r$ are nested, nonempty by lifting invertible matrices, and closed. Compactness gives a common point. It is not an assertion about arbitrary lattices, representations realizing other transfers, or automorphic multiplicities.
