# Can all cyclic traces together force the E₈ multiplicity to be one?

**No, not as a formal implication.** There is a bounded system of honest finite-dimensional representations on the entire lattice of number fields with the prescribed traces, dimension one at every totally real field, and dimension three at the [mixed-signature test field](E8-MIXED-SIGNATURE-TEST.md). This is a countermodel to a proof strategy, **not** an automorphic counterexample. It makes the next required input quite specific.

## 1. What the trace argument imports

Freeze the arithmetic tensor curve manuscripts at [the 31 December release](https://github.com/openai/math/commit/a2bbc6fd79ca59f967fa6599169d1e688ca75185). The links below are to the LaTeX sources; use the indicated labels in a checkout for large files.

* [XXII, Lemma 27.5](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L16765-L16810), `finite:induction`, identifies a position for the restriction of scalars by its return on one sheet. Localizations are read on separate place orbits. For the finite Deligne factor the change is inner. This is an assertion about positions and local tuples, not a dimension formula.
* [XXVI.A, Lemma 33.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38844-L38872), `exceptional:full-deck`, is the uniqueness input. At a full bounded E₈ position the Arthur argument is trivial, the ordinary exterior has one class and its centralizer is trivial. Restriction preserves density in the connected dual. Dropping density would require checking these points again.
* [XXII, Proposition 215.5](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119193-L119245), `weights:component`, is a **twisted** trace formula. At the induced position the tuple is invariant. Use coefficients transported from the original map on each sheet. The pure cycle then commutes with it. Two insertions would differ by an element of the upper centralizer, so only one occurs. Its connected fixed group is the diagonal E₈ with the downstairs map. The centre and the centralizer contribute no divisors. Thus the trace is the ordinary downstairs weight, which here equals its pinned multiplicity. This is the application made in [XXVI.A, cyclic return](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10941-L10982). It is not obtained by replacing the untwisted upper dimension by a trace without an insertion.

**Order check.** For a cyclic extension of degree $d$, use the trace additive character and the pinned datum. On a fixed local orbit the implementing intertwiner, iterated around the orbit and through a total of $d$ steps, is a scalar by irreducibility. [Whittaker normalization](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L14835-L14849) makes that scalar one: the composed map fixes a nonzero functional. On moved factors use the tensor product of the transported functionals. This calculation is local and does not presume a globally nonvanishing Fourier coefficient on every copy. With the normalized restricted tensor action of the trace formula, and the literal deck action on forms, the induced action on the multiplicity space also has $d$th power one. The input here is the product-compatible normalization of XXII. This audit does not independently prove its trace formula.

## 2. One countermodel for every field at once

Fix a number field $E_0$ that is not totally real. For each number field $L$ put
$$
 V(L)=\mathbf C\ \oplus\ \mathbf C[\mathrm{Hom}_{\mathbf Q}(E_0,L)],
 \qquad m(L)=\dim V(L).
$$
Here the bracket denotes the vector space on the finite set, **not** the permutation invariants. Field embeddings act on the basis by postcomposition, and act trivially on the first summand. This gives genuine compatible maps on towers, and unitary actions by every group of field automorphisms. In particular:

1. $1\le m(L)\le 1+[E_0:\mathbf Q]$ uniformly. Every totally real $L$ has $m(L)=1$, since every subfield of a totally real field is totally real.
2. For every finite Galois extension $L/K$ and every element $\sigma$ of its Galois group,
   $$
   \mathrm{tr}(\sigma\mid V(L))=1+\#\mathrm{Hom}_{\mathbf Q}(E_0,L^{\langle\sigma\rangle})=m(L^{\langle\sigma\rangle}).
   $$
   Indeed a basis vector is fixed precisely when its image is contained in the fixed field. This includes all the cyclic return identities, at intermediate fields as well. In a prime-degree step the nonfixed embeddings occur in free orbits and give exactly the extra regular modules.
3. The model even has a compatible nonzero invariant functional: projection to the first summand. Existence of a distinguished functional by itself does not force its injectivity. Taking invariants under a subgroup, on the other hand, generally gives orbit sums as well as fixed basis vectors. Confusing these two operations would change the descent law.

Take now $K=\mathbf Q(\alpha)$ for the [specified S₅ quintic](E8-MIXED-SIGNATURE-TEST.md) and $E_0=K(\sqrt\alpha)$. Every automorphism of $E_0$ fixes $\alpha$: if a second root belonged to $E_0$, the two roots together would generate a field of degree $5\cdot4=20$ by double transitivity, impossible inside degree ten. Hence $E_0$ has exactly two automorphisms, exchanged by the nontrivial deck element of $E_0/K$. We obtain
$$
 V(E_0)|_{\mathrm{Gal}(E_0/K)}
    =\mathbf1\oplus\mathbf C[C_2],\qquad m(E_0)=3,\qquad m(K)=1 .
$$
The same example works with any number of copies of the second summand, giving any specified odd dimension upstairs. It obeys positivity, cyclic monotonicity, descent of multiplicity one from a line, and uniform boundedness for each chosen model.

## 3. What would rule it out?

For an actual quadratic step with downstairs dimension one, write $d_+$ and $d_-$ for the dimensions of the two eigenspaces upstairs. The trace fixes $d_+-d_-=1$. Consequently it suffices to show that the **invariant** multiplicity space has dimension at most one. This is strictly more than exhibiting one invariant vector.

A concrete target is a period or descent map whose restriction to the invariant multiplicity space is injective and whose range is a line. Test its kernel first: the model has a second invariant vector, the sum of the two embeddings, killed by the distinguished projection. A calculation of that one functional without a kernel bound will not do. An alternative is an independently certified field above the mixed field with multiplicity one and cyclic descent to it. No totally real field can play that role.

This rules out a route, not the possibility that additional identities of the arithmetic tensor curve force multiplicity one. In particular it does not impose the integral Hecke hypotheses or the signed period identities of XXVI.A on the countermodel.