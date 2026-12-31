# Rank nine with the joint Sato–Tate input: an exact dichotomy

**Conditional research draft.** There are two different questions here. In the [analytic problem](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md) one deliberately tries to avoid a general Langlands group or an arithmetic avatar. For the project's first-stage goal we may instead assume the **joint compact law** supplied by the classical reading of the pinned gln statement. Under that input the aligned adjoint problem has a short solution, even for Maass forms, with an exact finite-image alternative.

The key point is not to assume independence. A pair of icosahedral projections could be related by an outer automorphism. It is the **third conjugate** that rules this out.

## Result

Use the rank-nine setting of [Unrelated cubic blocks, §§1–2 and 4](https://github.com/jawest/langlands-atg/blob/9c5ed85a4685f1601d8192925cc297e73f6c93c3/research/reductive-reciprocity/UNRELATED-CUBIC-BLOCKS.md). Thus $K/F$ is locally cyclic with group $C_3^2$, $L=K^U$ for a line $U$, $\theta$ generates $\mathrm{Gal}(L/F)$, and $\eta$ cuts out $K/L$. Take a unitary $\mathrm{GL}_2/L$ cusp $\pi$, and put
$$
 \pi_i=\pi^{\theta^i},\qquad A_i=\mathrm{Ad}\,\pi_i,\qquad
 B_i=\mathrm{Sym}^4\pi_i\otimes\omega_i^{-2}\qquad(i=0,1,2).
$$
Suppose the $A_i$ are **distinct cusps** and the $B_i$ are cuspidal. Do **not** assume that the $B_i$ are distinct. Assume the compact law below.

For either specified nonidentity $g\in U$, the relative natural density of primes of $L$ of Frobenius $g$ at which the three adjoint traces are pairwise distinct is

| Adjoint image | Relative density | Absolute density of the corresponding primes of $F$, for this $g$ |
|---|---:|---:|
| $\mathrm{SO}(3)$ | $1$ | $1/9$ |
| Icosahedral $A_5$ | $1127/3000$ | $1127/27000$ |

The alternatives are exhaustive under the assumptions. The normalized fourths are necessarily pairwise distinct. These are proportions of **ordinary primes**, also valid in every fixed window $(x,\rho x]$ with $\rho>1$.

For the packet application keep all the hypotheses of the linked local criterion. For $\sigma_i=\lambda^{\theta^i}A_i$ and $b=1$ or $2$, alignment $\lambda^\theta/\lambda=\eta^{-b}$ makes separation precisely failure of that sector's good-prime test. The adjoint polynomial is $t^3-Xt^2+Xt-1$; the alternative with two cubic-fixed blocks also gives repeated traces, both zero. Thus even the aligned sector fails. If using the preceding necessity of alignment from §4 of the linked note, this excludes **both** nonidentity sectors for those adjoint blocks. We do not infer a total multiplicity without the separate packet bookkeeping.

## Exactly what is imported

Assume a compact group $H$ with three continuous unitary degree-three representations $r_i$, a character $e$ of order three, and prime classes equidistributed for normalized Haar measure against continuous conjugacy-invariant functions. At almost all primes the spectra of $r_i$ and the value of $e$ are those of $A_i$ and $\eta$ simultaneously. One can replace $H$ by its image in $\mathrm U(3)^3\times\mu_3$. The usual Rankin–Selberg pole and nonvanishing statements for the cusps $A_i,B_i$ are used below.

Here is the source map, **not a Lean replay of this deduction**. In [Results/Main.lean, final conjunct of the joint result](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L178-L184) use the middle assertion Gb.SatoTate. At the chosen number field, with local data, field model and Langlands datum as in the statement:

1. [Twists and Parameters](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/SatoTate/Statement.lean#L28-L50): the three adjoints and the cubic character have finite determinant. Thus they are normalized, and the unitary isobaric families have parameters for the same datum. Use the adjoints, **not** the original possibly norm-twisted two-dimensional forms.
2. [Sums.frobenius, satake and joint](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/SatoTate/Statement.lean#L100-L106) give simultaneous Frobenius matching, Chebotarev and the untwisted condition for the finite family.
3. [Distribution.compact and natural](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/SatoTate/Statement.lean#L59-L68) supply the compact law. [The assembled statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/SatoTate/Statement.lean#L137-L138) lists these clauses. No use is made of the more restricted rank-two product criterion with a nonscalar infinitesimal character.

## Why the images are rotation groups

Write $X_i=\mathrm{tr}\,r_i$. They are real, and $\det r_i=1$: both identities hold on the good prime classes and extend by Haar full support. The same argument identifies the good fourth trace with $Y_i=X_i^2-X_i-1$ at the matching places. We have
$$
 \int_H X_i^2=1,\qquad \int_H X_iX_j=0\quad(i\ne j),\qquad
 \int_H Y_i^2=1 .
$$
Indeed use the diagonal and cross Rankin products for $A_i$ and the diagonals for $B_i$. Their powered traces are bounded by their ranks at good places by the compact model and the normalized fourth formula. Higher powers therefore contribute a bounded amount to logarithms at one; the ordinary prime means from the compact law give the same logarithmic means by partial summation. Compare the [pole dictionary in §§2 and 9](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md#2-the-measure-and-the-pole-dictionary).

Thus each $r_i$ is irreducible and the three are inequivalent. Its real character gives self-duality and the invariant form must be symmetric in odd dimension. Equivalently the invariant antilinear isometry has square $+1$, since the quaternionic case requires even dimension. Choose a real orthonormal basis. The image $G_i$ lies in $\mathrm{SO}(3)$, and $Y_i$ is the character of its action on traceless symmetric tensors of degree two. That five-dimensional module is irreducible by its norm.

An infinite closed proper subgroup of $\mathrm{SO}(3)$ preserves a line: its Lie algebra must have dimension one, since a plane in the cross-product algebra is not closed under brackets. The full subgroup normalizes this one-dimensional Lie algebra. For [finite rotation groups](https://math.mit.edu/~etingof/groups.pdf#page=22), the cyclic and dihedral cases preserve a line. Neither $A_4$ nor $S_4$ can have an irreducible of dimension five by the sum of squares of dimensions. Only $A_5$ remains. The three images are of the same type because cycling primes preserves norms and permutes the marginal laws; one alternative has atoms, the other does not.

## How the third label forces independence

Both possible image groups are centerless, nonabelian and simple for closed normal subgroups. A pair projection which is not full is a graph of a continuous isomorphism, by Goursat. In particular the two kernels in $H$ coincide.

* In $\mathrm{SO}(3)$ every continuous automorphism is inner (differentiate and preserve the cross product). A graph makes the standard representations equivalent, impossible.
* In the $A_5$ case, kernel equality for one pair means that trace 3 occurs for the two labels simultaneously. The converse holds too: in a unitary degree-three representation trace 3 means identity. The prime law of the **triple** is cyclically invariant, by changing $w$ to $\theta w$ outside a common finite bad set. Hence this synchronization holds for all three pairs. Finite support makes the resulting equalities of kernels exact. All three representations would then be inequivalent three-dimensional representations of a *single* $A_5$. There are only two: a faithful rotation character has traces $3,-1,0$ on orders $1,2,3$ and the two values $(1\pm\sqrt5)/2$ on the two order-five classes, interchanged by squaring. This is a contradiction.

Full pair projections imply the full triple product **here**, not for arbitrary probability laws. Otherwise Goursat gives a surjection $G_0\times G_1\to G_2$ whose graph is the joint image. The two commuting normal images force the surjection through a single factor, violating pair fullness. Finally the product has no nontrivial order-three quotient, so adjoining $e$ gives the full product with $\mu_3$. Haar measure is therefore the product even after conditioning on a value of $e$. In particular $Y_i,Y_j$ cannot agree almost everywhere, by independence and their nonconstant laws.

## Counting

The rotation trace under Haar measure on $\mathrm{SO}(3)$ is non-atomic (each angle has a Haar-null conjugacy class), so the equality events are null. For $A_5$ the five trace multiplicities are $m=(1,15,20,12,12)$. Among $60^3$ ordered triples the distinct count is
$$
 60^3-3\cdot60\sum m_i^2+2\sum m_i^3=81144.
$$
This gives $1127/3000$. The finite case uses clopen events; the connected case follows by continuous approximation since the equality locus has measure zero. For the descent in the table, primes of $L$ of relative degree greater than one are negligible. Each relevant prime of $F$ gives three degree-one primes of $L$ with the same symmetric event and the same Frobenius. The factor is therefore $1/(3\cdot3)$, not $1/3$.

**Boundary.** This settles the stated adjoint separation problem **conditional on the joint law**. It does not give an independent proof of that law, remove the analytic difficulty without it, or cover arbitrary unrelated degree-three cusps. The latter can have solvable primitive or imprimitive images not treated here. No end-to-end Lean or full-group status changes.
