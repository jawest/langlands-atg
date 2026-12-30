# Cycle traces for connected projectively irreducible arithmetic parameters

**Independently reviewed (30 December).** This is a purely algebraic lemma for the (CT) condition of [reverse mixed-parity descent, §4.2](https://github.com/jawest/langlands-atg/blob/3655deafc9e119b5012369c0c86ee45f1047a029/research/reductive-reciprocity/REVERSE-MIXED-PARITY-DESCENT.md). It does not assume `gln` or any automorphic transfer. The conclusion removes the extra cycle-trace assumption on the existing connected, absolutely projectively irreducible locus, including conjugate factors linked by outer automorphisms. It does not remove the separate global cohomology and strong local packet comparisons. [Independent referee report, §12](https://github.com/jawest/langlands-atg/blob/45dfdb0cb057ba05be30a0dda9a9010673c52f5e/research/reductive-reciprocity/CENTRAL-ISOGENY-REFEREE-REPORT.md#12-connected-cycle-tracemd-at-5535221-and-the-strong-tier-local-conjugacy-criterion) verifies each step. [Exact finite controls](checks/cycle_trace_tests.py) were independently replayed; they are not Lean verification.

## Lemma

Let k be algebraically closed of characteristic zero. Let Γ be a group, Γ_i a finite-index subgroup for each i, and β_i: Γ_i → PGL(V_i) a representation with connected algebraic monodromy H_i whose inverse image in GL(V_i) acts irreducibly. Let N be a finite-index normal subgroup of Γ contained in every Γ-conjugate of each Γ_i. For g in Γ, consider all cycles of g on each Γ/Γ_i. If f is the length of the cycle containing a coset with representative t, the projective cycle product of gh, h in N, is β_i(t⁻¹(gh)^f t). There is an algebraic point of the joint monodromy coset at which **all** these cycle products are the identity projectively. Consequently any linear representatives of their values have nonzero trace on a Zariski-dense open subset of that joint coset. In particular the cycle-product traces cannot vanish identically on N.

Neither independence of the conjugate representations nor the absence of outer automorphisms of H_i is needed.

## Proof

1. **Joint connected identity component.** Use the standard induced projective representation with permutation action on each coset set:
   Γ → (∏_{i,t} PGL(V_i)) ⋊ ∏_i Sym(Γ/Γ_i).
   The coefficient taking t to gt in the appropriate block is β_i(t_{gt}⁻¹ g t), where t_{gt} is the chosen coset representative. The cycle product is exactly the stated β_i of the return element. Let L be the algebraic closure of the image of N in the product of the projective groups, and L⁰ its identity component. Each coordinate projection of L⁰ is onto H_i: N has finite index after conjugating into Γ_i, and H_i is connected. (Projection of an algebraic group is closed; the finite-index image contains the identity component.)

2. **Adjoint semisimplicity.** The inverse image of H_i in GL(V_i) is connected and reductive: its unipotent radical has nonzero common fixed vectors by Lie–Kolchin, and normality makes those fixed vectors invariant under the irreducible group. Its center acts by scalars by Schur. The quotient by the scalar center is therefore semisimple adjoint. Moreover, L⁰ is semisimple adjoint: its radical maps to a connected solvable normal subgroup of each H_i, hence to the identity; its center maps into each trivial center. The coordinate maps together are faithful. We do not need to prove L itself connected.

3. **Pin the automorphism of the joint group.** Write γ for the wreath-product image of g. Since N is normal, conjugation by γ restricts to an automorphism of L⁰. Choose a pinning of this semisimple group. By the standard automorphism/pinning theorem, there exists x ∈ L⁰(k) such that conjugation by y = γx on L⁰ is a pinned automorphism (it preserves the pinning setwise, allowing diagram automorphisms and permutation of simple factors). See [Conrad, Reductive group schemes, §7.1](https://math.stanford.edu/~conrad/papers/luminysga3smf.pdf#page=258) and [SGA 3, Exposé XXIV §1](https://grothendiecksga.com/read/sga3/en/XXIV-1.html).

4. **Return to a coordinate.** For each cycle of length f, conjugation by y^f preserves the kernel of the coordinate map p_t: L⁰ → H_i, because the block permutation returns to t. Thus it descends to an automorphism of H_i. Since L⁰ is adjoint semisimple, a connected normal kernel of this quotient is a product of simple factors; in fact all its normal subgroups are such products (no finite center on the complementary factors). The induced quotient pinning is obtained from the surviving factors. Hence the descended automorphism preserves that pinning.

   On the other hand this same descended automorphism is conjugation by the cycle product Y_t of y. The cycle product of γ belongs to H_i, since it is β_i(t⁻¹g^f t). The additional factors in (γx)^f relative to γ^f are conjugates of x in L⁰. Therefore Y_t also belongs to H_i. Its conjugation is both inner and pinned, so it is the identity. As H_i has trivial center, Y_t = 1. This holds for every cycle simultaneously.

5. **Nonvanishing.** The trace-zero condition on a projective matrix is algebraic: its pullback to GL is the homogeneous hypersurface trace=0. At y = γx none of the finitely many cycle products lies in that locus. Their simultaneous nonvanishing is consequently a nonempty open subset of γL⁰. The image of N intersected with L⁰ is Zariski dense in L⁰, so some actual h ∈ N satisfies every nonvanishing condition. For a linear lift of β_i on the stabilizer, the cycle trace differs from that of a projective representative only by a nonzero scalar, so the conclusion applies literally to these traces. In the arithmetic setting the finite-index normal subgroup may be chosen inside the kernel of the relevant finite extensions and all stabilizers; Chebotarev on the resulting coset and the usual zero-measure theorem for a proper analytic locus can then be applied exactly as in the (CT) argument.

   To obtain nonvanishing on **every** connected component rather than only γL⁰, repeat with g replaced by gh₀ for an actual h₀ in the corresponding component of L. Each γh₀ normalizes L⁰ and has the same block permutation, and every return element still belongs to the connected coordinate monodromy H_i. Therefore the same construction produces a good point on that component. No component is contained in the vanishing locus. This is the form needed for a density-zero exception in each finite Frobenius class.

## Boundaries and next use

* The connectedness assumption on the individual projective monodromy is used in step 4: a return element outside H_i may act by an outer automorphism on H_i. Absolute projective irreducibility is essential in step 2; a disconnected dihedral parameter has the familiar vanishing cycle trace.
* The lemma handles outer-linked conjugate factors without identifying a single cycle norm with an ordinary power map. A pinned automorphism may act nontrivially on the full joint group, but its power as seen on a returning coordinate is inner and pinned, which is enough.
* Test the lemma against the strongest nonsplit type-A reverse theorem and the forward mixed-parity cycle-trace hypothesis (M2′). The latter may involve products at larger composita or powers of cycle products; whenever the relevant product is the return element of an induced representation with connected projectively irreducible monodromy, the identity constructed here also makes all positive powers have nonzero trace. Do not infer statements about a different product without checking the match.
* No assertion is made about vanishing of Sha¹_ω(G,C), weak approximation, ramified WD centralizers, or reconstruction of enhanced packets. Those remain separate tasks.


## Strengthening: disconnected monodromy with irreducible identity component

**Independently reviewed, 30 December.** In the preceding setting, instead suppose that the inverse image of $H_i^0$ in GL(V_i) acts absolutely irreducibly. The full $H_i$ need not be connected. For any finite set of positive integers $E$, the simultaneous conditions

$$
\mathrm{tr}(\widetilde Y_t^{\,e})\ne 0 \qquad (\text{all cycles }t,\ e\in E)
$$

hold on a nonempty open subset of **every component** of the joint coset. The notation means trace of the matrix power, not the power of its trace. Here $\widetilde Y_t$ is any linear representative of the projective return product.

**Proof.** Shrink the finite-index normal subgroup inside the inverse images of every conjugate of $H_i^0$; treating the finitely many resulting components separately suffices. The coordinate images of $L^0$ are now $H_i^0$, and the same irreducibility and pinning arguments apply. Choose $y=\gamma x$ with pinned conjugation. Put $\lambda=2\rho^\vee$, the sum of positive coroots of $L^0$. Pinned automorphisms preserve this sum, so $y$ commutes with $\lambda(z)$. For a returning coordinate of length $f$, the return product of $y\lambda(z)$ is

$$
Y_t\lambda_t(z)^f,\qquad \lambda_t=p_t\lambda.
$$

The coordinate projection is a quotient of adjoint semisimple groups by a product of simple factors, so $\lambda_t$ is precisely the sum of positive coroots of $H_i^0$. It lifts to an honest cocharacter of the linear preimage via the corresponding coroots. $Y_t$ commutes projectively with $\lambda_t$; any linear representative commutes with its lift, since the scalar discrepancy would be a character $z^m$ and multiplication by it cannot preserve the finite multiset of weights unless $m=0$.

The top $2\rho^\vee$-weight in the irreducible representation is attained on a unique highest-weight line. Thus the Laurent polynomial $\mathrm{tr}((\widetilde Y_t\widetilde\lambda_t(z)^f)^e)$ has nonzero leading coefficient: the scalar of $\widetilde Y_t^e$ on that line. There are only finitely many conditions, so their product is nonzero. This gives a point of simultaneous nonvanishing, and the component argument from step 5 completes the proof.

The result removes (CT) and (M2′) on the enlarged locus when the traces involved are genuine return-product traces. It does not assert that the return products are projectively the identity, or remove other connectedness hypotheses needed for arithmetic descent. A dihedral parameter whose torus identity component is reducible gives a genuine negative control.

For independent verification, including the outer adjoint SL3, factor-swap and dihedral controls, see [the referee report, §13.1](https://github.com/jawest/langlands-atg/blob/636b69ee41d58794ec550fe8285a3de9c80ea1ad/research/reductive-reciprocity/CENTRAL-ISOGENY-REFEREE-REPORT.md#131-sharper-cycle-trace-theorem-p). An independent exact Laurent-monomial calculation checked the tensor-factor-swap example for each $1\le f,e\le4$. This remains an algebraic paper proof, not a Lean verification.
