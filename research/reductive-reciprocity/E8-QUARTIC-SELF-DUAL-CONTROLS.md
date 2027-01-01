# The 3-adic tests pull in opposite directions at 15 and 21

**Conditional linear algebra, with explicit integral controls.** In the [tetrahedral problem](E8-TETRAHEDRAL-BEYOND-FIFTEEN.md#5-a-different-sufficient-condition-for-positivity), the two Tate conditions are not interchangeable. With a self-dual integral model carrying the actual quadratic columns, their behavior is forced in two boundary cases. This is more restrictive than choosing an arbitrary lattice in the rational character. We do not assert such a model has been constructed for automorphic periods.

## Assumptions and result

Let $B=V_4$ in $A_4$, let $s$ generate the quotient of order three and use $Y=V^B$. Suppose the quartic count is zero. Retain the joint character and column data from the linked note. Assume in addition a rational 3-adic model of $Y$ with invariant **symmetric** bilinear pairing, and a stable self-dual $\mathbf Z_3$-lattice $M$ containing $w,v_1,v_2,v_3$ with their stated Gram entries and retaining their linear relations. This is a requirement about the pairing and its normalization, not just the action. In the two rows below the character gives $\dim Y=6$ and $\dim Y^s=2$. Write $N=1+s+s^2$.

| Upper count $d$, sextic count $x$ | $\dim_{\mathbf F_3} M^s/NM$ | $\dim_{\mathbf F_3}\ker N/(s-1)M$ | Invariant unit pairing? |
|---|---:|---:|---|
| $15,3$ | 0 | 0 | Impossible |
| $21,1$ | 2 | 2 | Forced |

The second row is the **coherent countermodel** at 21, not all possibilities there. In particular $d=21,x=5$ also passes the elementary Gram inequality and has a different character.

## Proof

Set $P=M^s$, and let $P^\#$ be its dual inside the rational fixed plane. The fixed plane is nondegenerate because averaging is an orthogonal projection. Then
$$
                         NM=3P^\# .
$$
Indeed $P$ is saturated in $M$, so each integral functional on $P$ extends integrally to $M$. Self-duality represents the extension by an element of $M$. Projecting by $N/3$ gives precisely the vector representing the original functional on $P$. Conversely projection of any integral element pairs integrally with $P$.

At 15 let $S=v_1+v_2+v_3$. The Gram matrix on $w,S$ is
$$
                       3\begin{pmatrix}5&3\\3&5\end{pmatrix}.
$$
These generate **all** of $P$. For a vector $aw+bS$ the valuation of its squared length is $1+2\min(v_3(a),v_3(b))$ when nonzero: after extracting the common power the remaining form is anisotropic modulo 3. Integrality forces both coefficients integral. Thus $3P^\#=P$. In fact every fixed vector is a norm, so even an invariant functional in the full integral dual must pair with it in $3\mathbf Z_3$.

At $21,1$ the three columns are a common $e$ by their complex Gram matrix, or by retaining that vector equality in the rational model. Equivalently, in the transported data $e=S/3$ is already integral since the columns coincide. The Gram matrix of $w,e$ is
$$
                   \begin{pmatrix}21&1\\1&1\end{pmatrix}.
$$
Its determinant 20 is a unit, so these vectors span $P$ and $P^\#=P$. Hence $NM=3P$. There is an invariant unit pairing already on $e$.

In both rows the two Tate dimensions agree because the trace of $s$ on $Y$ is the zero quartic count. See [the lattice formula](E8-TETRAHEDRAL-BEYOND-FIFTEEN.md#5-a-different-sufficient-condition-for-positivity). This proves the table. For the second row one must retain the actual column relation, not infer that a vector of square zero vanishes over a general 3-adic quadratic space.

## Both patterns are realizable integrally

**Fifteen.** On $Y$ take two regular permutation triples with the ordinary dot product and simultaneous cyclic shift. Put
$$
  w=(2,2,2;1,1,1),\qquad v_1=(1,1,0;-1,0,0),\qquad
  v_2=sv_1,\quad v_3=s^2v_1 .
$$
Then $w^2=15$, $w\cdot v_i=v_i^2=3$, and $v_i\cdot v_j=1$ for distinct indices. The lattice is self-dual, both vectors are primitive and the negative Tate group vanishes. Nevertheless every fixed vector is a norm. Primitivity of the Whittaker vector in the ambient lattice is not primitivity of its restriction as a functional on the fixed lattice.

**Twenty-one.** Give the fixed plane orthogonal basis $e,f$ with squares $1,20$, and take $w=e+f$ and $v_i=e$. Add the rank-four lattice with matrix $A\oplus 2A$ where
$$
                      A=\begin{pmatrix}2&-1\\-1&2\end{pmatrix}.
$$
On each pair use $s(a,b)=(-b,a-b)$. Adjoin $g=(2,1,2,1)/3$. It pairs with the old basis as $(1,0,2,0)$, has square 2 and satisfies $sg-g=(-1,0,-1,0)$. The new lattice is stable and integral; the index-three extension changes determinant 36 to 4, a unit at 3. No fixed direction is added over the rationals. The resulting rank-six lattice is self-dual at 3, and it has an invariant unit vector but nonzero negative Tate group.

In each construction inflate the order-three action through $A_4/B$ and append respectively three or five copies of the sum-zero lattice in the four-letter permutation representation. The latter has determinant 4 and no $B$-fixed vectors. This restores dimensions 15 and 21 and the required deck traces. These checks concern the top space and its columns, not integral lifts on the whole field lattice.

## Research consequence

At fifteen, under these hypotheses, proving negative Tate vanishing again cannot move the bound. Look for an invariant unit pairing or the weaker [normalized norm obstruction](E8-QUARTIC-NORM-PARITY.md). At the coherent 21 control the unit pairing is already present, and vanishing on the complementary part becomes the issue. A single assertion of integral self-duality does not exclude either model.