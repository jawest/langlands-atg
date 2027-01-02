# Two local elements distinguish the integral forms

**Supplement to [One rational representation, many integral forms](INNER-SPEH-INTEGRAL-FORMS.md), under its hypotheses.** Fix a length, coefficient field and the whole finite family in that note. A single element never distinguishes any two members. At each distinguishing place a pair suffices, and in fact **almost every ordered pair** works simultaneously for every two distinct indices. At the other places not even the entire decomposition group distinguishes them.

Here the two elements are independently Haar distributed in **one local decomposition group**. The probability-one assertion is for exact integral comparison, not a fixed residue precision and not a model for independently framed global Frobenius primes. We always keep the original lattices. Over the field the actions are identical.

## 1. The special primes

At $q=5,17$ take an arithmetic Frobenius and a tame generator with nonzero monodromy reading. The latter recovers the logarithm $M$ up to nonzero scalar by finite logarithm. Their common centralizer therefore equals the centralizer of the whole special action. The local distinction proved in §5 of the construction applies.

More generally the local action, up to a common scalar, uses the grading and a translation $\exp(zM)$, with affine law
$$
 (z,e)(z',e')=(z+ez',ee'),\qquad e=\varepsilon(g).
$$
The commutator has translation $(1-e')z-(1-e)z'$. Almost surely $e$ has infinite order, since the cyclotomic image is infinite and its torsion finite. Conditional on the two cyclotomic coordinates the displayed translation is nonzero almost surely: the second translation varies over a coset of an infinite compact additive group by tame inertia. A common centralizer therefore commutes with $M$. Remove the exponential from the first matrix; the remaining grading has distinct eigenvalues for different total degrees. This gives exactly the full local centralizer again, including all possible maps within each repeated degree.

## 2. At three: a fixed pair

Use this section only for the direction with nonzero local Kummer class, for instance $\kappa_{85}$. Write $c$ for the scaled cocycle. Choose $s$ with unramified sign $-1$ and cyclotomic value 4, as in §5 of the construction. Choose $h_3$ in the local cyclotomic kernel with $c(h_3)\ne0$. Otherwise the cocycle descends to the abelian cyclotomic image, where comparing products in both orders with $s$ makes it a coboundary.

Diagonalize the action at $s$ by a filtered change with identity graded maps, keeping the seed bases fixed. The first distance of this change can be taken scalar: conjugate away the scalar shift at $s$ first. The new adjacent reading is
$$
 \widetilde c(u)=c(u)-\frac{1-\varepsilon(u)}{1-\varepsilon(s)}c(s).
$$
Higher-distance changes do not affect this equation. The change can be made before scaling and then transported by $D_\lambda$, so it preserves the finite family of lattices for sufficiently small common $\lambda$.

A simultaneous endomorphism must be slot diagonal by separation at $s$. The slot blocks $Q_i$ commute with $R(h_3)$ by the diagonal equations. The adjacent equations give
$$
 Q_{i+1}\widetilde c(h_3)R(h_3)=\widetilde c(h_3)R(h_3)Q_i.
$$
Thus all blocks coincide. A repeated block carrying one lattice to another must preserve the seed lattice by inspection of an untouched odd slot, and hence preserves each lattice individually. The fixed pair works without any nonsplitting assumption on the ordinary seed.

## 3. At three: why almost every pair works

The change of basis at a **varying** first element $g$ need not preserve the lattices uniformly. Instead compare rational centralizers, and only then return to the original lattices.

Almost every $g$ has the property that each positive power has $2k$ distinct graded eigenvalues. Within a character family avoid torsion cyclotomic values. Across families the ratios have the form $\psi\eta^{-2}\varepsilon^j$ in one direction, with $\eta$ the unramified ordinary quotient. For $j\ne0$ this character has infinite image on inertia. For $j=0$ use that the unit root at 3 of the weight-two seed of level 10880 is not a root of unity: its complex absolute values are $\sqrt 3$ by [weight-two purity, Diamond–Im §12.5](https://wstein.org/edu/Fall2003/252/references/diamond-im/Diamond-Im-Modular_forms_and_modular_curves.pdf#page=43). Thus each ratio has infinite image and the preimage of torsion is null. The residual sign alone would not prove this assertion.

Fix such a $g$. Use an ordinary seed eigenbasis at $g$ in every slot, then the filtered splitting of §2 with $g$ in place of $s$. On each cyclotomic fibre the second element's new reading varies over a coset of the nonzero compact additive image of the local cyclotomic kernel. Its zero set is null. Thus for almost every second element the pair centralizer consists of repeated seed diagonal matrices, by the same adjacent calculation.

Here is the remaining point. Every nonscalar repeated seed diagonal generates, together with identity, the same repeated first-character projector $A$. The subgroup on which $A$ commutes with the action is closed. If null, discard it; the generic pair centralizer is then scalar. Otherwise it is open. Choose an open normal subgroup $H$ inside it. For each local $u$,
$$
 V(u)A V(u)^{-1}-A
$$
commutes with $V(H)$. Its diagonal is zero: all local matrices are block lower triangular with triangular ordinary seed blocks on the diagonal, so conjugating a diagonal projector preserves the diagonal entries. But $H$ contains a positive power of $g$, acting diagonally with distinct eigenvalues. The difference is therefore diagonal, hence zero. This proves that $A$ already commutes with the entire local action. In either case the generic pair has precisely the full local centralizer. This argument handles split and nonsplit ordinary seeds alike. Fubini now gives the asserted product Haar measure, and §5 of the construction excludes integral isomorphism between distinct members.

## 4. Finite precision

The fixed pairs above distinguish the family at some common finite precision. For an explicit bound from supplied local matrices, let $A_x,B_x$ be the chosen pair in a lattice basis at index $x$. Form the integral linear operator
$$
 Q\longmapsto (QA_x-A_yQ,\ QB_x-B_yQ).
$$
Use one more than the largest uniformizer valuation of any nonzero Smith factor, taking the maximum over the chosen places and distinct indices. Indeed, an intertwiner modulo this precision has Smith coordinates divisible by the uniformizer in every direction with nonzero factor. Zeroing those coordinates gives an exact kernel element with the same reduction modulo the uniformizer. An invertible approximate intertwiner would therefore give an invertible exact one. This bound needs the actual matrix data; it is not an absolute number depending only on the length.

At any fixed finite precision, pairs reducing to identity on the entire family have positive measure. The finite-precision probabilities thus cannot equal one. They tend to one by compactness of integral isomorphisms, the exact pair theorem and monotone convergence.
