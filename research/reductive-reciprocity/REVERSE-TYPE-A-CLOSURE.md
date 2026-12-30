# Exact automorphic cusp multiplicities for arbitrary centers over split type A

**Reviewed paper-level result (30 December 2026).** This note proves the automorphic layer of [the branch draft at c5c2546](https://github.com/jawest/langlands-atg/blob/c5c254659ff8cd48757fb8c16dd2b1827e5530e2/research/reductive-reciprocity/REVERSE-TYPE-A-CLOSURE.md), with the central-character and sign conventions made explicit. It uses the embedded orthogonal restriction argument in [SLN-COMPONENT-AMBIGUITY §§3–4](SLN-COMPONENT-AMBIGUITY.md) and [Labesse–Schwermer §§4–5](https://arxiv.org/pdf/1812.03033#page=8). In particular, their Lemma 4.1.2 gives unramified self-twists at unramified places, Proposition 4.1.3 gives the local restriction decomposition, Theorem 5.2.2 gives exhaustion by actual ambient cusps, and Remark 5.3.5 distinguishes automorphic from arbitrary adelic twists. Here the refinement counts embeddings **without fixing the full ambient central character**. These statements do not depend on gln. The suffix [U] indicates that fact, not a claim of Lean verification.

For connected reductive H with split-adjoint factors of type A, all cusp forms are generic for some rational Whittaker datum. An abstract restricted-product local packet member occurs in the image of a fixed actual ambient cusp exactly when its local self-twist character is trivial on all global self-twists. Each such orbit contributes once. In particular for an already cuspidal σ, every actual ambient cusp orbit with that local restriction contributes once. Over one tuple of GL twist classes there is an explicit quotient of character groups; different tuples with the same local twist data have an exact global character extension test (the ghost obstruction). This is an automorphic theorem on the cuspidal locus, not full Langlands reciprocity or a claim of novelty over all known multiplicity formulas.

## 1. Setting

- F is any number field. H is connected reductive with H_ad = ∏_k Res_{D_k/F} PGL_{n_k}, D_k arbitrary.
- M = ∏_k Res_{D_k/F} GL_{n_k}, J = H ×_{H_ad} M, Q₁ = J/J_der, R = Z(M) = ∏ Res 𝔾_m.
- **Exact sequences** (reverse note §1):
  - 1 → R → J → H → 1, through k_q(z) = (z, j₂(z));
  - 1 → J → M × Q₁ → R → 1, through ν(m, q) = det(m)·p_M(q)⁻¹.

  Since ν∘k_q = 1, one has **p_M∘j₂ = det**: R → R, z ↦ (z_k^{n_k}).
- Put G = M × Q₁. Then:
  - J ↪ G is injective, so LS Theorem 5.2.2 applies with its rational subgroup equal to J(F);
  - ν is surjective on F- and 𝔸-points, since det: T_M → R is;
  - H(𝔸) = J(𝔸)/R(𝔸) and H(F)\H(𝔸) = J(F)R(𝔸)\J(𝔸), by Hilbert 90 for the induced torus R.
- Consequently cusp forms on H are exactly the R(𝔸)-invariant cusp forms on J, and m_H(σ) = m_J(σ∘q).

Two ambient cusps Π, Π′ of G(𝔸) are **automorphic-twist equivalent** if Π′ ≅ Π ⊗ (λ∘ν) for a Hecke character λ of R(𝔸)/R(F). For an ambient cusp Π trivial on k_q(R(𝔸)), let V_Π ⊆ L²_cusp(H) be the closure of restrictions of its smooth vectors. V_Π depends only on the class [Π].

Local facts, all from LS §4:
- Π_v|_{J(F_v)} is a finite sum of G(F_v)-conjugate irreducibles (LS Prop. 4.1.3).
- It is **multiplicity free**, since Π_v is generic (LS remark after 4.1.3, by Whittaker uniqueness).
- For every generic character θ_v of N(F_v), exactly one constituent is θ_v-generic.
- G(F_v) permutes the constituents through G(F_v)/J(F_v)Z_G(F_v) ≅ R(F_v)/ν(Z_G(F_v)). Write X(Π_v) for the group of characters λ_v of R(F_v) with Π_v ⊗ (λ_v∘ν) ≅ Π_v. The stabilizer of a constituent is the annihilator X(Π_v)^⊥. In the multiplicity-one case of LS Prop. 2.3.1 the number of constituents is |X(Π_v)|.

## 2. Global genericity of every cusp on J

**Lemma 2.1 [U].** Every cuspidal automorphic representation of J(𝔸), hence of H(𝔸), is θ-generic for some **rational** generic character θ of N(F)\N(𝔸).

*Proof.*
1. **Reduction to one factor.** Let φ be a nonzero cusp form. Both the maximal unipotent N and the parabolics of J are products over the factors Res_{D_k} SL_{n_k}, and the constant terms of φ along all proper parabolics vanish. So it suffices to run the Piatetski-Shapiro–Shalika mirabolic induction on one factor over D = D_k.
2. **Intermediate steps.** Expand along the abelian unipotent radical U ≅ D^{n−1} of the mirabolic. The trivial-character term is a constant term, so it vanishes. On the nontrivial characters, SL_{n−1}(D) ⊆ J(F) acts transitively when n − 1 ≥ 2. This is the only property of GL_{n−1}(D) used in PSS at this step, so the expansion has the PSS form with the sum over P′(D)\SL_{n−1}(D).
3. **Last step.** The root group is D. All nontrivial characters a ∈ D^× occur, with no orbit reduction needed.
4. **Conclusion.** Iterating, φ(g) = Σ_γ Σ_θ W_θ(γ g), with θ ranging over **rational** generic characters. Degenerate terms vanish by cuspidality, since the unipotent radicals of J and G coincide. As φ ≠ 0, some W_θ(φ) ≠ 0. ∎

## 3. Theorem A: automorphic multiplicities and packet membership [U]

**Orthogonality and exhaustion.**
- L²_cusp(H) is the orthogonal Hilbert sum of the spaces V_{[Π]}, over automorphic-twist classes of ambient cusps trivial on k_q(R(𝔸)). Distinct classes give orthogonal spaces.
- The proof is main SLN-COMPONENT §3 (orthogonality) and §4 (exhaustion) verbatim:
  - take Z^+ the positive real split center, G^+ = G(F)Z^+J(𝔸), and the compact abelian base G(𝔸)/G^+ ≅ R(𝔸)/R(F)ν(Z^+);
  - use Fourier analysis on the base, and multiplicity one and strong multiplicity one for the GL × torus group G.
- Only the following were used there, and all hold here: the surjectivity of ν on F- and 𝔸-points, Hilbert 90 for R, and the agreement of the unipotent radicals. More explicitly, use the canonical positive norm splittings at infinity of the idele class groups of the D_k, with trivial finite components. Their intersection with R(F) is trivial and the quotient base is compact. For smooth cusp vectors f₁,f₂ integrate f₁(jg) conjugate(f₂(jg)) over J(F)Z_J^+\\J(𝔸). This is a continuous function of the compact base; each Fourier coefficient is the ambient inner product after a unitary twist λ∘ν. Cuspidal decay makes the fiber integrals continuous, as in the cited embedded orthogonality proof. Inequivalent twist orbits give zero Fourier coefficients and hence zero inner product at the identity fiber.
- Exhaustion follows by disintegration of the ambient cusp spectrum as induction from G(F)Z^+J(𝔸) acting on the fiber. The R-invariant subspace of the fiber is stable under that action because R is central. A nonzero closed complement to all restriction images would induce a nonzero ambient cuspidal subspace; any irreducible summand of it would have restrictions in that complement by continuity of smooth cusp vectors on compact sets of fiber representatives, and simultaneously in its own restriction image. All its right translates would vanish on the identity fiber, a contradiction. This is exactly the argument of the cited §4 with the compact norm-one idele class base replaced by the product over the D_k.
- For square-integrability, work modulo the positive norm subgroup of the split center. For a fixed central character on the positive split center of H, extend its unitary character from the positive center of J/R to the ambient positive center modulo the image of R (real vector groups under logarithm), and twist by the corresponding norm character to reduce to the trivial character there. The linear extension can be chosen trivial on R and two such extensions differ on the remaining positive norm factors, adjustable through ν. Thus no *finite/full ambient* central character is fixed. LS Theorem 5.4.1 fixes one ω on Z_G(𝔸); it therefore counts only the copies in one Z₁-character piece when Z₁ ⊋ Z₀J(F) (LS §5.5). Main's L₂ example has four copies with four different Q₁-characters.

**Whittaker class of a packet member.**
- Fix a rational generic θ₀. For each v, the constituents of Π_v|J form a torsor under X(Π_v)^∨, with base point the θ_{0,v}-generic one.
- Write σ_v = (base point)^g with b_v = ν(g) ∈ R(F_v). Put ⟨λ_v, σ_v⟩ := λ_v(b_v) for λ_v ∈ X(Π_v). This is well defined because the stabilizer is X(Π_v)^⊥.
- At almost all places the base point and the chosen constituent are the unique spherical constituent, so b_v lies in the local annihilator.
- For a global character λ, put ⟨λ, σ⟩ = ∏_v ⟨λ_v, σ_v⟩.

**Theorem A.**
- **(A1) Membership.** Let σ = ⊗σ_v with σ_v ⊂ Π_v|J for all v. Then σ ⊂ V_{[Π]} iff ⟨λ, σ⟩ = 1 for all λ ∈ X_glob(Π). In that case it occurs exactly once. Here

    X_glob(Π) = {λ automorphic : Π ⊗ (λ∘ν) ≅ Π} = {λ ∈ X(Π_GL) : λ∘p_M = 1 on Q₁(𝔸)}.

- **(A2) Arbitrary σ.** m(σ) = Σ_{[Π] : σ_v ⊂ Π_v|J ∀v} |X_glob(Π)|⁻¹ Σ_{λ∈X_glob(Π)} ⟨λ, σ⟩.
- **(A3) Cuspidal σ.** If σ is cuspidal, every term in (A2) equals 1. So m(σ) = #{[Π] : σ_v ⊂ Π_v|J for every v}.

*Proof.*
1. **At most once.** Multiplicity freeness of each local restriction gives at most one copy of σ in V_{[Π]}.
2. **Rational genericity gives a copy.** If σ is θ-generic for a rational θ, it is the θ-generic constituent of each local restriction. The rational GL Whittaker integral on N restricts to a nonzero θ-functional on V_{[Π]}, supported on that constituent. So σ ⊂ V_{[Π]}.
3. **Every constituent is rationally generic.** Conversely, every constituent of V_{[Π]} is rationally generic by Lemma 2.1.
4. **The rational-genericity condition.** Changing θ₀ by a rational torus element moves b by R(F), since det: T_M(F) → R(F) is onto; central elements act trivially. So σ is rationally generic iff b ∈ R(F)·U, where U = ∏_v ker(R(F_v) → X(Π_v)^∨).
5. **Duality.** U is open, and R(𝔸)/R(F)U is finite. By Pontryagin duality, b ∈ R(F)U iff λ(b) = 1 for every automorphic λ trivial on U, i.e. every automorphic λ with λ_v ∈ X(Π_v) for all v.
6. **Strong multiplicity one.** By strong multiplicity one for G these λ are exactly X_glob(Π). This proves (A1).
7. **(A2) and (A3).** (A2) follows from the orthogonal decomposition. For (A3), a cuspidal σ is θ-generic for one rational θ (Lemma 2.1), and this condition is independent of [Π]. ∎

(A3) refines LS Theorem 5.4.1, removing the fixed central character and the genericity hypothesis. Lemma 2.1 supplies the genericity.

## 4. Theorem B: fibres over GL twist classes and the ghost obstruction [U]

Let 𝒪(σ) be the set of classes counted in (A3).
- To [Π] attach b([Π]), the tuple of GL twist classes ([Π_k]). It is well defined, since twisting by λ∘ν twists Π_k by λ_k∘det.
- Put 𝔅(σ) = b(𝒪(σ)), and fix b₀ = b([Π]) with Π = (⊠Π_k) ⊠ ω.

**Theorem B.**
- **(B1) Fibres.** The classes in 𝒪(σ) over b₀ are in bijection with A^aut(b₀)/X^aut(b₀), via α ↦ [(⊠Π_k) ⊠ ωα]. Here

    A^aut(b₀) = {α Hecke character of Q₁(𝔸)/Q₁(F) : α_v ∈ p_M^*X(Π_{GL,v}) for every v},
    X^aut(b₀) = p_M^*X(Π_GL),

  where p_M^*λ := (λ∘p_M)⁻¹. Every such α satisfies α∘j₂ = 1, because local self-twists have λ_v^{n} = 1. Both groups are finite.
- **(B2) Other tuples.** Let b′ be locally twist-equivalent to b₀ at every place, with Π′_{k,v} ≅ Π_{k,v} ⊗ μ_{k,v}. Then b′ ∈ 𝔅(σ) iff the **ghost obstruction** vanishes. That is, some adelic character Ξ′ = ⊗_v Ξ′_v of Q₁(𝔸) with

    Ξ′_v ∈ (μ_v∘p_M)·p_M^*X(Π_v) for all v

  is trivial on Q₁(F).
- **(B3) No ghost for simply connected H.** If j₂ is an isomorphism (μ_H = 1 and H^ab = 1, i.e. H = ∏ Res SL_{n_k}), the obstruction vanishes. Then 𝔅(σ) is the whole set of locally-equivalent tuples.
- **(B4) Adjoint H.** If H is adjoint, then 𝔅(σ) = {b₀} and the fibre is trivial, so m(σ) = 1.

*Proof.*
- **(B1).** Twist inside the class to make the GL part exactly ⊠Π_k. The remaining freedom changes ω by λ∘p_M with λ ∈ X(Π_GL) automorphic.
  - Local Clifford theory (LS Prop. 2.2.2, 2.3.3): two local ambient representations whose J-restrictions share σ_v differ by η_v∘ν. Hence Π_v ⊗ (η_v∘det) ≅ Π_v and ω′_v = ω_v (η_v∘p_M)⁻¹.
  - Conversely, such twists do not change the J-restriction.
  - The relation α∘j₂ = η^{n} = 1 holds because p_M∘j₂ = det and η_v^{n_k} = 1 for self-twists.
- **(B2).** The exact equation is ω′_v/ω_v = (μ_v ∘ p_M)^{-1}(ξ_v ∘ p_M)^{-1}, with ξ_v in X(Π_{GL,v}); consequently the displayed coset for Ξ′ is for the inverse ratio (ω′/ω)^{-1}. Inversion permutes the local self-twist groups, so its stated existence test is unchanged. Global triviality on Q₁(F) is the automorphic character condition, and all local twists are taken including the archimedean places.
- **(B3).** Here p_M = det∘j₂⁻¹, so Ξ = ⊗μ_v^{n}∘j₂⁻¹. Since ω_{Π′}/ω_Π = ⊗μ_v^{n} is a global central-character ratio, Ξ is automorphic. Its inverse gives ω′/ω in the corrected convention.
- **(B4).** For adjoint H one has J = M, Q₁ = R and p_M = id. Then Ξ′ automorphic means μ ∈ (automorphic)·∏X_v. By strong multiplicity one this forces Π′ to be twist-equivalent to Π, so b′ = b₀. Likewise A^aut ⊆ X_glob, by strong multiplicity one. ∎

For H = SL_n (μ_H = 1, H^ab = 1), (B3) says every locally twist-equivalent GL class contributes. These are exactly the sources of SL_n multiplicities greater than 1 (LS Remark 5.3.5(2); Blasius). The ghost condition is the precise ambiguity between "same local data" and "same multiplicity contribution" for other centers.

## 5. Theorem C: Galois parametrization [C]

**Inputs.**
- The arbitrary-signature package of main: W1 and the pinned algebraic-lift and descent clauses. It supplies the canonical β(b) by the fixed-extension inverse.
- LLC for GL_n over local fields, which is a theorem.
- Langlands' abelian reciprocity for tori, which is a theorem.
- S1, for identifying local LLC images with the local restrictions of global parameters.

**Theorem C.**
- **(C1) Injectivity of b ↦ β(b).** If β(b) = β(b′), the partners over an auxiliary field E agree projectively, so r′ ≅ r ⊗ ξ. Then BC_E(Π′) is a Hecke twist of BC_E(Π). Cyclic descent (split-SL §4.3) gives global twist equivalence.
- **(C2) Fibres are strong ambiguities.** Under torus reciprocity, Hecke characters α of Q₁ with α∘j₂ = 1 correspond to H¹(W_F, C), via C = ker(Q̂₁ → R̂) and Lemma 4.4.0 of the reverse note.
  - The local condition α_v ∈ p_M^*X(Π_v) becomes res_v c ∈ j_*E_v, by LLC and the commutator description of E_v in the cycle note, Theorem 4.1.
  - p_M^*X(Π_GL) becomes δ(S_β), by the cycle note, Theorem 3.1.
  - Hence

      A^aut(b)/X^aut(b) ≅ A_s(β)/δ(S_β).

  - With S1, the strongly matching φ with ad φ = β form a torsor under the same group. So 𝒪_b(σ) ↔ Φ_s(β; σ) is an equivariant bijection of torsors.
  - It is canonical when the ambient GL coordinates are L-algebraic over F: then φ_{[Π]} = ι̂₁(ρ_Π, χ_ω) is the ambient parameter. In general it is fixed only by a choice of base point **[O]**.
- **(C3) The S-group.** X_glob(Π) ≅ ker(δ) = image of Z_Ĥ(φ) in Ĥ_ad, so X_glob(Π) ≅ S_φ := Z_Ĥ(φ)/C^Γ. Indeed λ∘p_M = 1 means p̂_*(t_λ) = 0, which is equivalent to δ = 0 by injectivity. Under LLC the local pairing λ_v(b_v) becomes the Whittaker-normalized pairing ⟨s_v, σ_v⟩. Theorem A becomes

    m(σ) = Σ_{β∈B(σ)} Σ_{φ∈Φ_s(β;σ)} |S_φ|⁻¹ Σ_{s∈S_φ} ⟨s, σ⟩.

- **(C4) Same local data, different β.**
  - Let B^loc(σ) be the set of fixed-extension projective parameters β′ that are locally WD-conjugate to some β ∈ B(σ) at every finite place. Under LLC this is local twist equivalence of the GL coordinates, so B(σ) ⊆ B^loc(σ).
  - Assuming also the Galois-to-automorphic half of gln (needed for the forward split-SL map), B^loc(σ) \ B(σ) is exactly the set of ghosts of Theorem B(B2). It is empty for simply connected H, by B3.
  - So distinct β with identical local data occur, and are counted precisely. β is not determined by Satake data.
- **(C5) Weak layer.** For β ∈ B(σ), the group A_w(β)/δ(S_β) (cycle criterion) parametrizes the classes over b(β) whose V_{[Π]} contains a cusp σ′ with σ′_v ≅ σ_v for almost all v.
  - Proof: at a good place v, A_w-membership is the unramified local self-twist condition. The θ-generic constituent of V_{[Π]} is spherical at almost all v when θ is unramified there.
  - Thus |A_w/A_s| measures near-equivalent cusps differing from σ only at bad places.

## 6. Inner cuspidal JL locus

Let M = ∏ Res GL_{m_k}(B_k), with the actual inner ambient cusps and compatible cuspidal JL transfers, as in main's inner reverse theorem.

What extends:
- **Orthogonality and exhaustion.** These extend: Badulescu's multiplicity one and strong multiplicity one hold for inner forms of GL_n, and the Fourier argument is unchanged. **[U]**
- **Clifford description.** LS Prop. 4.1.3 does not require quasi-splitness, so the description of local packets extends. **[U]**
- **Theorem B.** It extends verbatim, with X(Π_v) the local self-twists of the inner local representation. **[U]**
- **Translation to Galois.** Local JL commutes with character twists (Badulescu–Renard Prop. 18.2), so X(Π_v) ⊆ X(JL(Π_v)). Equality holds when JL is injective on the twist orbit of Π_v, for example when Π_v is essentially square-integrable. On that locus Theorem C(C2) extends with E_v computed from JL(Π_v). **[C]**

What does not extend:
- Lemma 2.1 and Whittaker uniqueness. Local restrictions from GL_m(B) to its norm-one subgroup can have multiplicity. So Theorem A(A1)–(A3) is replaced by the bound m_{[Π]}(σ) ≤ ∏_v m_v(σ_v, Π_v). The exact within-orbit multiplicity is Hiraga–Saito's formula, which is not re-derived here. **[O]**

## 7. Completion contract

| layer | split-adjoint type A, arbitrary center and signature | inner, cuspidal JL locus |
|---|---|---|
| decomposition of L²_cusp(H) into twist-class spaces V_{[Π]} | **[U]** (§3) | **[U]** |
| cuspidal σ: m(σ) = #classes containing σ locally | **[U]** A3 | bound only; exact **[O]** (Hiraga–Saito) |
| arbitrary σ in a restriction packet: membership and multiplicity | **[U]** A1–A2 | **[O]** |
| fibre over a GL twist tuple b | **[U]** B1 | **[U]** |
| which tuples b occur (same local data) | **[U]** B2; no ghost for simply connected H (B3); unique b for adjoint H (B4); ghosts otherwise **[O]** | **[U]** B2; ghost **[O]** |
| β(b), injectivity, and fibre ≅ A_s(β)/δ(S_β) | **[C]** arbitrary-signature package + S1 (C1–C2) | **[C]** on the JL-injective locus |
| S_φ pairing form of the multiplicity formula | **[C]** C3 | **[O]** |
| weak layer: A_w/δ ↔ near-equivalent classes | **[C]** C5 | **[C]** at split places |
| canonical orbit ↔ φ when GL coordinates are not L-algebraic | **[O]** (torsor bijection only) | **[O]** |
| existence of some matching φ | main's arbitrary-signature theorem (not revisited) | main's inner theorem |
| enhanced local packets, archimedean strong matching | not claimed | not claimed |

**Consistency checks against known cases.**
- **Main's L₂ (SL₈/μ₄).** 𝔅 = {b₀}, |A^aut/X^aut| = 4 = |A_s/δ|, and m = 4.
- **Main's L₁.** The local condition at 3 kills the nontrivial α, so each of the four cusps has m = 1.
- **The Q₈ torus overcount.** Here A_s/δ is trivial, so m = 1 although |Ш¹_ω| = 2.
- **Adjoint H.** m = 1, matching cycle note §5.1.
- **H = SL_n.** Multiplicity is the number of locally twist-equivalent GL classes passing (A1), as in Blasius and Hiraga–Saito.

**Arbitrary signature.** Theorems A and B, and B1–B4, do not use L-algebraicity of σ or of the ambient. Only Theorem C uses the arbitrary-signature package, to attach β and φ.

## 8. Controls

No new finite control covers the global statements. They rest on the cited theorems and the proofs above. The finite ingredients are in [`checks/reverse_cycle_criterion.py`](checks/reverse_cycle_criterion.py):
- [1]–[2]: the cycle criterion;
- [3]–[5], [7]: the local and global self-twist groups;
- [6]: the identity components.

## 5. Arithmetic and inner-form boundaries

The matching reverse and forward theorems ([reverse](REVERSE-ARBITRARY-SIGNATURE.md), [forward](FORWARD-WEIL-MENU.md)) supply geometric parameters on their specified L-algebraic, projectively irreducible cuspidal locus. The [cycle criterion](REVERSE-AMBIGUITY-CYCLE-CRITERION.md) computes the corresponding fixed-projective ambiguity. The proposed identification with a canonical enhanced Galois-side packet and its component group is **not proved by Theorems A and B**: one must prove compatibility of the adelic character quotient with the arithmetic avatars and the chosen local restrictions, include archimedean matching (finite WD equivalence alone has not been shown to suffice), and justify the pairing with the enhanced local component group rather than merely the GL self-twist pairing. A choice of a base point in a torsor is not a canonical parametrization. The ghost criterion is exact as an automorphic test; [actual Heisenberg-induced cusps on diagonal μ₃ quotients](COUPLED-HEISENBERG-GHOSTS.md) now prove nonvanishing, cancellation, and exact total multiplicities on that family. For inner type A the genericity and multiplicity-one step does not extend, and the reduced norm need not be surjective at real quaternionic places. Use actual inner restriction and the Hiraga–Saito formula with its own hypotheses, not the split argument verbatim.

This advances the cuspidal split type-A row only. Residual and induced automorphic spectra, outer and inner forms, all-place enhanced arithmetic packet comparison and end-to-end Lean remain separate gates. No meter changes.
