# Inner adjoint type A: reduction to the inner GL closure candidate

**Review draft, 30 December 2026.** Conditional on the [candidate full inner GL theorem at 6246cf6e](https://github.com/jawest/langlands-atg/blob/6246cf6ee14832b95a1e5e17663a78f91615bae9/research/reductive-reciprocity/INNER-GL-FULL-CLOSURE-DRAFT.md) passing its outstanding referee gates. This is a formal descent with a real arithmetic determinant check, not an independent closure of that candidate or an end-to-end Lean result.

## 1. Exact inner adjoint statement

Let \(D/F\) be a central division algebra of degree \(d\), let \(m\ge1\), and set \(n=md\), \(G'=\mathrm{GL}_m(D)\), \(G=G'/\mathbf G_m=\mathrm{PGL}_m(D)\). Then the full inner GL closure formulation restricts to \(G\) as follows:

1. Global arithmetic supports are exactly geometric semisimple \(\mathrm{SL}_n\)-representations whose defining \(\mathrm{GL}_n\)-representation satisfies the nonnegative minimal compatible Speh string test (1) in the inner GL dossier. The determinant-one condition is global, not imposed separately on the minimal strings.
2. Every such support and every one of the algorithmically admissible, almost-everywhere spherical local refinements in that dossier gives an actual algebraic automorphic representation of \(G\); conversely all such automorphic constituents are obtained uniquely from their decorated support. Each refinement is automatically determinant one as a local ordinary Weil–Deligne parameter. All relevance and ordinary-monodromy replacements are exactly those already needed for inner GL; there is no extra central obstruction for this quotient. Full ordinary WD of the global semisimple representation need not equal its intrinsic local refinement.
3. The pinned-style nonsemisimple attachment is the restriction of the exact inner GL admissibility and equivalence rule to determinant-one geometric objects. The prescribed archimedean refinements, local relevance, and global extension-image problem retain the same status; no surjectivity from ordinary geometric extensions onto arbitrary decorated supports is asserted. Conjugation by \(\mathrm{SL}_n\) is the same equivalence as conjugation by \(\mathrm{GL}_n\) here, since the coefficient field is algebraically closed and the conjugating matrix can be rescaled.
4. Discrete and continuous spectral rules and all multiplicities are the central-character-one part of the inner GL spectrum. In the C-algebraic version the determinant condition becomes
\[
 \det R=\varepsilon_\ell^{n(n-1)/2}.
\]
The split center of \(G'\) is not an additional unobserved spectral label of \(G\).

This includes the compact quaternionic cases and singular algebraic central-character-one representations. It does not identify outer unitary adjoint forms or the other central isogeny types of type A.

## 2. Rational and adelic central quotient

The group morphism \(G'\to G\) is surjective on \(F\)- and \(F_v\)-points by \(H^1(K,\mathbf G_m)=0\). At almost every finite place it is the quotient of split integral groups and surjective on the chosen maximal compact by \(\operatorname{Pic}(\mathcal O_v)=0\). Thus it is surjective on adèles. Consequently
\[
 G(F)\backslash G(\mathbf A_F)
   \cong Z_{G'}(\mathbf A_F) G'(F)\backslash G'(\mathbf A_F).
\]
Inflation is an equivalence between the automorphic category of \(G\) and the trivial central character category of \(G'\); it preserves actual occurrence, discrete multiplicities and the normalized spectral decomposition of this central character part. For the non-\(L^2\) category one can equivalently use the constituent theorem with the trivial central character, since the support has that central character on the diagonal scalar subgroup and every local induced constituent retains it. The quotient takes parabolics to parabolics with the same unipotent radicals and the central kernel has trivial action in the adjoint representation. Hence modulus characters and normalized induction intertwine exactly, and cuspidality is unchanged. In particular there is no choice of an adelic lift or extra character extension condition. This is just the split PGL quotient argument for an arbitrary inner general linear group; compare [Buzzard–Gee §5.1, Lemma 5.1.2](https://arxiv.org/pdf/1009.0785) for preservation of each algebraicity convention under a \(\mathbf G_m\)-extension.

## 3. Determinant and central character, including the real nonsplit correction

On the inner GL support let \(\Pi^\mathrm{sp}(R)\) denote the split isobaric support representation obtained by expanding all minimal strings. Its global central character \(\omega(R)\) corresponds to \(\det R\) under classical rank-one reciprocity: take products of the characters on the cuspidal seed starts with their indicated integral norm twists. Every actual inner GL representation with that support has precisely \(\omega(R)\) as its central character. This follows from:
* local discrete and extended Jacquet–Langlands preserve the central character wherever nonzero, since translating the matching regular semisimple elements by a common scalar multiplies the character identity by the respective central characters;
* all constituents of normalized parabolic induction have the product of the inducing characters on the diagonal scalar subgroup, as modulus is trivial on that subgroup.

Alternatively at good primes equality of the Satake determinant gives the same global Hecke character using rank-one strong multiplicity one. Hence \(\omega(R)=1\) if and only if \(\det R=1\).

At each finite place the full inner parameter \(\phi_v\) has the same underlying Weil representation as the arithmetic support (proved in the inner closure candidate). Its determinant is therefore the determinant of the ordinary Frobenius-semisimplified WD of \(R\), regardless of its different monodromy: determinant kills the unipotent part. Thus all allowed refinements satisfy determinant one locally. More intrinsically, ordinary inner LLC identifies determinant with the central character because the discrete JL normalization preserves it and the Langlands classification forms direct sums of inducing parameters; the argument above applies to arbitrary irreducible constituents via their own Langlands classification.

At a real nonsplit place, preservation of infinitesimal character alone would not prove this assertion. Check the genuine replacement in [inner-gl-speh §3.4](https://github.com/jawest/langlands-atg/blob/ff9e6dda006495cdadc92efb28dc3b8e95b4bc79/research/reductive-reciprocity/inner-gl-speh.md#34-real-nonsplit-places). For a real character contribution of length \(2h\) and scalar \(\lambda\), it replaces
\[
 \bigoplus_{x\in X_{2h}}\lambda\nu^x
 \quad\text{by}\quad
 \bigoplus_{y\in X_h}\lambda\nu^{2y}\otimes
             \operatorname{Ind}_{W_{\mathbf C}}^{W_{\mathbf R}}(z/|z|).
\]
Both determinants equal \(\lambda^{2h}\), because the regular arithmetic progressions \(X_a=\{(a-1)/2,\ldots,-(a-1)/2\}\) sum to zero and the induced angular character has determinant one on \(W_{\mathbf R}\): it has inverse eigencharacters on \(W_{\mathbf C}\), and its \(j\)-matrix has determinant one (the off-diagonal entries multiply to \(-1\)). The sign of the original character is killed exactly because \(2h\) is even. For the two-dimensional irreducible input blocks the full parameter is unchanged under the indicated discrete transfer. The ordinary quaternionic Langlands classification has the same central-character determinant formula, by this discrete-series calculation and induction. At real split and complex places local LLC for GL gives the determinant identity directly. Thus arbitrary admissible real and complex refinements are determinant one when the global central character is trivial. This does not falsely identify the full (different) real Weil representations.

Equivalently a relevant local \(\mathrm{SL}_n\)-parameter gives unambiguously the \(\mathrm{GL}_n\)-parameter with determinant one; the relevant local ordinary GL inner representation has trivial center and factors individually through \(G(F_v)\). It is immaterial whether conjugacy is tested by \(\mathrm{SL}_n\) or \(\mathrm{GL}_n\), by the rescaling argument in §1. This describes the ordinary inner adjoint LLC without claiming a local correspondence for arbitrary central quotients.

## 4. Semisimple, decorated and nonsemisimple categories

Apply the bijections of the inner GL candidate to the determinant-one locus and then the central quotient equivalence of §2. No further admissibility condition on the choice of local constituents is introduced by the central condition, by §3. All arithmetic objects and all actual automorphic constituents of the intended inner adjoint family are accounted for in this formulation, including the non-isobaric decorations. The adjoint case has no separate lift ambiguity from global scalar twists: we have not projectivized a linear arithmetic parameter, but restricted its determinant. For a nonsemisimple representation \(V\), \(\det V=\det V^{ss}\). Therefore the exact geometric attachment domain and finite local WD comparisons in the inner GL candidate restrict literally; the separate problem of which refinements have global extension realizations has exactly the same admissibility limitation. The corresponding equivalence relation is neither conjugacy of all extensions nor a naive bijection of semisimple parameters with every automorphic constituent. It is equality of the decorated data as in the candidate.

A useful small consistency test is \(m=1\), \(D\) quaternionic. The trivial representation of \(D^\times/\mathbf G_m\) is C-algebraic even at ramified places. Its inflated C→L twist has central character \(\nu^1\) on scalar elements and global support \(1\oplus\varepsilon_\ell\), determinant \(\varepsilon_\ell\); at a finite division place the intrinsic parameter is the nonzero-monodromy block \(\nu^{1/2}\boxtimes S_2\) after twist, not the semisimple ordinary WD of that support. Subtracting the C-normalization is done via the C-group, not by asserting a geometric half-Tate twist exists. This checks simultaneously the determinant exponent and the non-naive local refinement rule.

## 5. C-group and spectral restriction

For \(G\) the connected dual is \(\mathrm{SL}_n\) with trivial pinned action (inner form). Its C-group extension is
\[
 (\mathrm{SL}_n\times\mathbf G_m)/
    \langle((-1)^{n-1}I,-1)\rangle
 \;\simeq\;\{(M,t)\in\mathrm{GL}_n\times\mathbf G_m:
      \det M=t^{n(n-1)/2}\}
\]
via \([g,\mu]\mapsto(\mu^{n-1}g,\mu^2)\), as in the split PGL proof. The central norm twist of the inflated C-algebraic representation is \(\nu^{(n-1)/2}\) on reduced norm. On its scalar \(z\) it contributes \(|z|^{n(n-1)/2}\) since \(\operatorname{Nrd}(z)=z^n\). By rank-one reciprocity this gives exactly the displayed determinant exponent on the geometric first component when \(t=\varepsilon_\ell\), with no half-integral geometric Tate character required. Conversely the determinant exponent gives precisely this scalar central character, removed by the inverse automorphic twist. The actual spectral condition is tested **after** undoing that twist, with trivial central character for \(G\); the algebraic C→L twist can be nonunitary. Discrete occurrence, central-character multiplicity and unitary continuous-fibre parametrization descend through the literal quotient of §2.

## 6. Assembly consequence, pending the stated input

Every inner form of an absolutely simple adjoint group of type A over a number field is \(\mathrm{PGL}_1(A)\) for a central simple algebra \(A\), and Wedderburn writes \(A=M_m(D)\). Combining this descent with [the restriction/product proof](RESTRICTION-PRODUCT-CLOSURE.md) handles products of arbitrary restriction-of-scalars **inner adjoint type A** factors, once the inner GL candidate and these formal reductions have been reviewed. The Shapiro argument of that proof transports the ordinary local decorations, not equality of the raw semisimple WD where it is false. [The torus dossier](TORUS-FULL-CLOSURE.md) also permits independent torus factors. Thus the genuinely new type-A challenges remaining in general assembly would be nontrivial central coupling and outer forms, plus the already identified arithmetic enhancement problems, rather than a further transfer for this adjoint inner quotient.

Do not read this conditional-on-candidate deduction as closing inner GL before its referee report. No changes to completion meters and no Lean integration are justified by this draft alone.
