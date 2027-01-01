# A fixed-cut test for vanishing of a vertex period

**Scope.** A proposed simplification of [the support argument, §3](E8-SUPPORT-WITHOUT-GRAM.md). It does not prove the arithmetic identity or the nonvanishing of any local response. It isolates which implication needs positivity. No Gram formula for the two *different* vertices is assumed.

## The precise implication

Take split E₈, a Galois polygon L/F with involutions i and j, and $K_i=L^{\langle i\rangle}$. The cross comparison has ground F and the repeated comparison has ground $K_i$. The edge field is L in both. Fix a cut in F containing infinity and all bad places for both calculations, and use all places above it. Give the repeated comparison the **same i-sector on both sides**, including the chart. Use hyperspecial projections outside the cut.

Write $I_{ii}$ and $I_{ij}$ for the respective selected spectral distributions. Suppose:

1. Every edge isotype contributing to the cross calculation is included in the repeated selection, with the same exterior and infinity prescription in L-coordinates. Its i-period there is the same functional up to nonzero scalar under the common identification. It suffices that this hold on smooth vectors spherical outside the cut.
2. For the repeated selection the lists of local irreducibles at the cut are finite **uniformly in the test levels**. Regular tests can prescribe all matrices on the two local period spaces independently for each inequivalent local representation. Products of these tests are allowed. The selected distribution uses the entire isotypes, with positive measure weights, and the second period is the Hermitian adjoint of the first.
3. The repeated distribution is zero for every such test at this one cut.

Then the i-period vanishes on every selected copy with the prescribed outside vectors. In particular $I_{ij}$ vanishes on all cross tests at this cut. Only the repeated side needs regular access for this implication.

## Proof: keep indistinguishable copies together

Fix any contributing smooth elementary vector, writing its cut factors as $u_v$ for places v of $K_i$. Here a local edge group can itself be a product. On the local equivalence class of each chosen factor prescribe the form
$$
 (\lambda,\mu)\longmapsto\lambda(u_v)\overline{\mu(u_v)}.
$$
Prescribe zero on the other classes. If the same local representation occurs more than once, identify equivalent models unitarily and use **one** prescription for the class. No attempt is made to select a copy by an operator acting on its multiplicity space.

With the outside vectors fixed, a smooth global period is a finite sum of products of local invariant forms: expand successively in bases at each cut place by evaluating on a dual list of smooth vectors. Thus the product of the prescribed matrices contracts a whole period against its adjoint. In orthonormal multiplicity bases the repeated spectral side is
$$
 \sum_{\Pi\ {\rm matching\ at\ the\ cut}} c_\Pi
       \sum_{a=1}^{m_\Pi}
       |\ell_{i,\Pi,a}(u_\Sigma\otimes u^\circ)|^2 ,
 \qquad c_\Pi>0 .
$$
Only the matrices on invariant forms have been prescribed. The realizing test need not be a positive operator on the full representation. Equivalent local identifications differ by scalar phases which disappear in this expression.

Every summand is zero by hypothesis 3. Vary the elementary vector and use density and smooth continuity. No strong multiplicity one or enlargement to separate different outside tuples is needed. If some other global representation has exactly the same cut factors it adds another nonnegative term. Now any cross contraction with this i-period is zero, regardless of which regular tests or j-sector would have produced it.

## Source audit for the six-edge example

* [XXII, polygon conventions](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123509-L123548) explicitly identifies the repeated-reflection periods by restriction of scalars. Use the **same** global vertex and edge trivializations, with the [chart translations and trace measure conversion](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123555-L123605) included before testing. For the cubic with one real and one complex place, the comparison over the real place downstairs must be regrouped over both places of the cubic, not projected to just one real slot.
* [XXII, elliptic selection](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130488-L130509) and [the selected equality](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130848-L130878) specify an edge exterior and archimedean orbit. Check inclusion in hypothesis 1 on those data; selectors on different grounds need not be the same operator. In particular, do not silently replace an orbit by one local member.
* [The proof of XXII, Proposition 246.7](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130949-L130968) supplies uniform finiteness; [Lemma 245.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130095-L130115) supplies local matrices. Finiteness at each single level alone would be circular because the test realizing the matrices might increase the level. The paper's **stated** tuplewise vanishing criterion assumes empty auxiliary lists. We are not asserting emptiness: hypothesis 3 has to follow from the value of the entire weighted expression, as proposed in [§2](E8-SUPPORT-WITHOUT-GRAM.md#2-a-single-ground-term-with-no-quantitative-normalization-needed).
* The remaining obstruction is real: failure of factorization of the response, a missing admissibility constraint on the test family, or a nonzero contribution from another marking could prevent applying this implication. A zero pairing with just the pinned Whittaker vector is not hypothesis 3. For example the vector $(0,1)$ pairs to zero with $(1,0)$ but has nonzero self-pairing.