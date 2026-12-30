# Arithmetic identification of cusp-orbit fibres for split-adjoint type A

**Status: proposal, not independently reviewed (30 December).**
- Branch `review/claude-reverse-imprimitive`, continuing [`c5c2546`](https://github.com/jawest/langlands-atg/blob/c5c254659ff8cd48757fb8c16dd2b1827e5530e2/research/reductive-reciprocity/REVERSE-TYPE-A-CLOSURE.md).
- It is read against the reviewed automorphic theorem on `main` at [`1d5b35f`](https://github.com/jawest/langlands-atg/blob/1d5b35f/research/reductive-reciprocity/REVERSE-TYPE-A-CLOSURE.md) (Theorems A, B; called **[A]** and **[B]** below).
- It addresses the gates listed in that note's last section:
  - the arithmetic avatars and localization kernels;
  - a base-point-free enhancement;
  - the Whittaker pairing at every place;
  - the archimedean condition in the ghost test;
  - whether the ghost obstruction can be nonzero.
- Tags:
  - **[P]** proved here from the cited theorems;
  - **[C]** conditional on the named inputs;
  - **[O]** open.
- Exact finite controls are in [`checks/reverse_fibre_controls.py`](checks/reverse_fibre_controls.py). They test local and algebraic mechanisms only.
- This note does not mark the split type-A row complete. See §8.

## 0. Results

1. **Local pairing [P]** (§2). At every place, including the archimedean ones, the constituents of the actual local restriction form a torsor under X(Π_v)^∨.
   - X(Π_v) is the group of local ambient self-twists. The torsor has a base point: the θ_v-generic constituent.
   - Ordinary LLC for GL and local LLC for tori identify X(Π_v) with the component group 𝒮_{φ_v} = π₀(Z_Ĥ(φ_v)/C^{W_v}) of the restriction-defined parameter.
   - The resulting Whittaker-normalized pairing is canonical once θ is fixed. It is **not** asserted to agree with an endoscopically normalized enhanced LLC.
2. **Fibre compatibility [C]** (§4). The torus correspondence, with its finite global localization kernel, gives a canonical isomorphism

     A_s^∞(β) / (δ(S_β) + Ш¹(F, C)) ≅ A^aut(b)/X^aut(b).

   - A_s^∞ imposes the local simultaneous condition at **every** place, archimedean included.
   - Ш¹(F, C) is the group of everywhere locally trivial central classes.
   - Finite-order fibre twists have honest finite Galois avatars. The auxiliary algebraic corrections, the Buzzard–Gee avatar choices and the landing coboundaries all cancel.
3. **Intrinsic enhancement [C]** (§5). To each actual cusp orbit O attach the set Φ(O) of global parameters whose restriction to every auxiliary CM field agrees with the upstairs parameter of O, up to localization kernels.
   - Φ(O) is a single Ш¹(F, C)-orbit.
   - O ↦ Φ(O) is a **canonical** equivariant bijection 𝒪_b(σ) ≅ Φ_s^∞(β; σ)/Ш¹(F, C), with no base point.
   - It cannot be refined to single Ĥ-classes: Ш¹(F, C)-twists are invisible to every local and auxiliary datum.
4. **Archimedean condition [P]** (§6). The ghost and contribution tests need archimedean twist equivalence of the ambient GL coordinates.
   - This condition is not implied by agreement over any CM auxiliary field: W_C-equivalence does not give W_R-twist equivalence (control [2]).
   - The finite-place condition in main's C4 must be supplemented by this real-place condition.
   - On the fibre, A_s^fin/A_s^∞ measures archimedean packet changes invisible to all finite places.
5. **Ghost obstruction** (§7).
   - **Exact Kummer–linking criterion [P]** for semisimple H.
   - **Vanishing [P]** when H is simply connected, or when the linking order is prime to the exponent of μ_H, and coordinatewise for product-type kernels.
   - **Genuine nonvanishing [C, using Blasius]** for the coupled center H = (SL_n × SL_n)/Δμ_n, with actual cusps. The tuple (π′, π^∨) is twist-equivalent to (π, π^∨) at every place but does not contribute, while (π′, π′^∨) does. On the uncoupled SL_n × SL_n all four tuples contribute.
6. **Scope** (§8). This closes the Galois identification of the cuspidal fibres on the split-adjoint locus, conditional on the named GL inputs and up to the canonical Ш¹-quotient. The residual, induced, outer and inner gates are listed explicitly. The row is **not** relabelled complete.

## 1. Setting and inputs

**Groups** (as in **[A]** §1).
- H_ad = ∏_k Res_{D_k/F} PGL_{n_k}.
- M = ∏ Res GL_{n_k}, J = H ×_{H_ad} M, Q₁ = J/J_der, R = Z(M).
- k_q(z) = (z, j₂(z)).
- ν(m, q) = det(m)·p_M(q)⁻¹, with p_M∘j₂ = det.
- G = M × Q₁ ⊃ J.

**Dual side.** Write
- Ĵ = (M̂ × Q̂₁)/ν̂(R̂), with ν̂(t) = (t, p̂_M(t)⁻¹);
- Ĥ = ker(Ĵ → R̂);
- C = Z(Ĥ) = ker(ĵ₂: Q̂₁ → R̂);
- S = ∏ SL_{n_k}^{Σ_k} and j: Z(S) → C, as in the cycle note.

**The local parameter.** At a place v, the *restriction-defined local parameter* of an ambient local representation Π_v ⊠ ω_v is obtained as follows:
- form ι̂₁(rec Π_{GL,v}, rec ω_v), where rec Π_{GL,v} is Shapiro-induced from the places of D_k above v;
- conjugate it into Ĥ by an element of Q̂₁. This is possible because the R-central character is trivial and the local induced-torus coboundary lifts;
- call the result φ_v. Lemma 4.4.1 of the reverse note shows φ_v is well defined up to Ĥ-conjugacy.

**Inputs.**

| | input | status |
|---|---|---|
| I1 | LLC for GL_n over all local fields, archimedean included, compatible with character twists and the WD monodromy | theorem (Harris–Taylor, Henniart, Scholze; Langlands for ℝ, ℂ) |
| I2 | Langlands' correspondence for tori. Locally H¹(W_{F_v}, T̂) ≅ Hom(T(F_v), ℂ^×). Globally H¹(W_F, T̂) → Hom(T(𝔸)/T(F), ℂ^×) is **surjective with finite kernel** ker¹(W_F, T̂). It is functorial in T and compatible with localization. | theorem (Langlands, *Representations of abelian algebraic groups*) |
| I3 | LS §§2–5 local Clifford theory and restriction; Whittaker uniqueness, archimedean included | theorems |
| I4 | the arbitrary-signature reverse package (W1 with the pinned algebraic-lift and descent clauses), for β, the upstairs φ_E, and E(β) ≅ ∏ X(Π_k) | conjectural input of the reverse theorem |
| I5 | S1, only to identify the rec-based groups below with the local restrictions of a global φ | conjectural input |
| I6 | Blasius's GL_n cusps (n ≥ 3), with π′ ≅ π ⊗ μ for an adelic, non-automorphic μ (LS Remark 5.3.5(2)), only for §7.3 | published theorem; cited |

**Recalled from [A], [B].**
- For cuspidal σ, m(σ) is the number of automorphic-twist classes O = [Π] whose local restrictions contain σ_v at every place v.
- Over the GL tuple b = b(O), these classes form a torsor under A^aut(b)/X^aut(b), where
  - A^aut(b) = {α Hecke character of Q₁ : α_v ∈ p_M^*X(Π_{GL,v}) for all v};
  - X^aut(b) = p_M^*X(Π_GL);
  - p_M^*λ = (λ∘p_M)⁻¹.
- A tuple b′ that is locally twist-equivalent to b contributes iff the character problem (B2) is solvable at all places.

## 2. The Whittaker-normalized local pairing

Fix a rational generic character θ₀ of N(F)\N(𝔸), with local components θ_v. Let X(Π_v) be the group of characters λ of R(F_v) with (Π_v ⊠ ω_v) ⊗ (λ∘ν) ≅ Π_v ⊠ ω_v. Equivalently, λ is a self-twist of Π_{GL,v} with λ∘p_M = 1.

**Proposition 2.1 [P] (automorphic side, every place v).**
- Π_v ⊠ ω_v restricted to J(F_v) is the multiplicity-free sum ⊕_{x ∈ X(Π_v)^∨} σ_{v,x}.
- σ_{v,1} is the unique θ_v-generic constituent.
- σ_{v,x} = σ_{v,1}^g whenever ν(g) = b ∈ R(F_v) satisfies λ(b) = x(λ) for all λ ∈ X(Π_v).
- Replacing θ_v by its conjugate under t ∈ T_ad(F_v), with lift t̃ ∈ T_M(F_v), moves the base point to σ_{v,x_t} with x_t(λ) = λ(det t̃).

*Proof.*
1. **Clifford structure.** By LS Prop. 4.1.3 the restriction is a finite sum of G(F_v)-conjugates. G(F_v) acts through G(F_v)/J(F_v)Z_G(F_v) ≅ R(F_v)/ν(Z_G(F_v)).
2. **Multiplicity one and the stabilizer.** The restriction is multiplicity free (LS remark after 4.1.3, which applies also at archimedean places, by uniqueness of Whittaker functionals for generic Π_v). Clifford theory (LS Prop. 2.3.1 with m = 1) shows that the stabilizer of a constituent is the annihilator of X(Π_v).
3. **The base point.** The Whittaker functional of Π_v for θ_v is unique and does not vanish, so it is nonzero on exactly one constituent.
4. **Change of Whittaker datum.** Conjugating θ_v by t corresponds to conjugating constituents by t̃, and ν(t̃) = det t̃. ∎

Control [1] verifies this mechanism exactly in the finite-field analogue GL₂(𝔽_q) ⊃ SL₂(𝔽_q), for q = 5, 7, with and without a quadratic self-twist. There:
- the commutant dimension equals |X(π)|;
- every ψ_a-Whittaker line is one-dimensional;
- the ψ_a-line lies in the constituent of the ψ₁-line iff η(a) = 1 for all η ∈ X(π).

**Proposition 2.2 [P, using I1–I3] (component group of the restriction-defined parameter).** Let 𝒮_{φ_v} := Z_Ĥ(φ_v)/(Z_Ĥ(φ_v)°·C^{W_v}). For s ∈ Z_Ĥ(φ_v), choose a lift ŝ ∈ S. Then

  ŝ·(rec Π_{GL,v}, rec ω_v)·ŝ⁻¹ = (η_s·rec Π_{GL,v}, rec ω_v) mod ν̂(R̂),

where η_s is a cocycle in R̂ with p̂_*η_s = 0. Under Shapiro and I1, η_s is a tuple of local self-twists of the WD representations rec Π_{k,w}, including N. These correspond to characters λ_s ∈ X(Π_v). The map s ↦ λ_s induces an isomorphism 𝒮_{φ_v} ≅ X(Π_v).

*Proof.*
1. **The commutator lies in the kernel.** Since s centralizes φ_v in Ĥ ⊂ Ĵ, the commutator of ŝ with the M̂ × Q̂₁ lift lies in ν̂(R̂), up to Q̂₁-coboundaries.
2. **First coordinate.** The first coordinate gives η_s.
3. **Second coordinate.** The second coordinate gives p̂(η_s) as a coboundary. By the local torus LLC (I2, which is bijective locally), this is λ_s∘p_M = 1. I1 converts WD self-twists into automorphic self-twists.
4. **Surjectivity.** Given λ ∈ X(Π_v), I1 supplies intertwiners Y_{k,w} with Y ρ Y⁻¹ = η ρ. Their Shapiro product y lies in the projective centralizer. Since λ∘p_M = 1, the connecting class of y vanishes, so y lifts to Z_Ĥ(φ_v).
5. **Kernel.**
   - If η_s is trivial, ŝ centralizes each rec Π_{k,w}. A GL-centralizer of a WD representation is the unit group of an algebra, hence connected. Its SL-part is connected modulo scalars of Z(S): the kernel of det on a product of GL_{m_i} is connected up to μ_{gcd}.
   - So the kernel is Z_Ĥ(φ_v)°·(image of Z(S))·C^{W_v} = Z_Ĥ(φ_v)°·C^{W_v}, using C ∩ Z_Ĥ(φ_v) = C^{W_v}. ∎

**Definition (pairing).** For s ∈ 𝒮_{φ_v} put ⟨s, σ_{v,x}⟩_θ := x(λ_s).
- For a global s ∈ S_φ with local images s_v, and σ = ⊗σ_v, put ⟨s, σ⟩_θ = ∏_v ⟨s_v, σ_v⟩_θ. This is well defined: at almost all v both sides are trivial (LS Lemma 4.1.2).
- For a rational θ the global product does not depend on the choice of θ. Changing θ by t ∈ T_ad(F) multiplies it by λ_s(det t̃), and λ_s is automorphic while det t̃ is rational.

This is the pairing used in **[A]**(A1). It comes from actual restrictions and ordinary LLC with twists. Its comparison with endoscopic character identities, i.e. enhanced LLC in the sense of Kaletha or Arthur, is **not** claimed **[O]**.

## 3. Torus dictionary and localization kernels

**Lemma 3.1 [P, I2].** For every subgroup W′ ⊆ W_{F_v} and every finite D ⊆ Γ_*, the maps H¹(W′, C) → H¹(W′, Q̂₁) and H¹(D, C) → H¹(D, Q̂₁) are injective.

*Proof.* The action factors through a finite group D. The invariants R̂^D form a connected product of 𝔾_m's, since R̂ is induced. Q̂₁^D → R̂^D is surjective on Lie algebras (Maschke) and has connected target, hence it is surjective. Apply the long exact sequence of 1 → C → Q̂₁ → R̂ → 1. This is Lemma 4.4.0 of the reverse note, applied verbatim to W′. ∎

**Lemma 3.2 [P, I2].** Let 𝒞 be the set of finite-order Hecke characters α of Q₁(𝔸)/Q₁(F) with α∘j₂ = 1. Then c ↦ α_c gives a surjection

  {finite-order c ∈ H¹(W_F, C)} → 𝒞

with kernel Ш¹(F, C), the classes that are locally trivial at every place. The image of c is locally determined: (α_c)_v ↔ res_v c under the local bijection I2.

*Proof.*
1. **Lifting α.** Given α, I2 gives c′ ∈ H¹(W_F, Q̂₁) with α_{c′} = α. Since α^N = 1, the class N c′ lies in the finite kernel, so c′ has finite order.
2. **Landing in C.** α∘j₂ = 1 means ĵ₂ c′ ∈ ker¹(W_F, R̂). That group is 0, since R̂ is induced and, by Shapiro, a character that is locally trivial everywhere is trivial. So c′ comes from C.
3. **The kernel.** α_c = 1 iff c ∈ ker¹(W_F, Q̂₁). By Lemma 3.1 at every place, this holds iff c is locally trivial in C.
4. **Inflation.** Finite-order classes factor through a finite quotient, and inflation from a decomposition quotient is injective. ∎

**Finite avatars.** A finite-order c is its own ℓ-adic avatar via ι. No algebraic correction is involved. Local triviality at all finite places implies local triviality at real places: each ⟨c_v⟩ is also a Frobenius image, by Chebotarev.

## 4. Fibre compatibility

Fix b ∈ 𝔅(σ) with base ambient Π = (⊠Π_k) ⊠ ω, β = β(b) (by I4), and Γ_* as in the cycle note.

- For each place v let E_v^rec ⊆ H¹(W_{F_v}, C) be the image of 𝒮_{φ_v}-type commutators. Precisely, it is the set of classes j_*[ζ_y] for y in the simultaneous projective centralizer of (ad φ_v, ad N_v), with ζ_y computed against the actual local section of φ_v. This is the cycle note's E_v, built from rec rather than from a global φ.
- Put

  A_s^∞(β) = { c ∈ H¹(Γ_*, C) : res_v c ∈ j_*E_v^rec for **every** place v },
  A_s^fin(β) = the same with v finite only.

- Under I5, E_v^rec is the E_v of the cycle note at finite v, so A_s^fin = A_s.

**Theorem 4.1 [C: I1–I4].**
- Every c ∈ A_s^fin lies in A_w(β).
- The map c ↦ α_c of Lemma 3.2, composed with inversion so as to match the convention p_M^*, induces an isomorphism

  Ψ : A_s^∞(β) / ( j_*E(β) + Ш¹(F, C) ) → A^aut(b)/X^aut(b).

- Moreover α_c is the ratio ω′/ω of the Q₁-coordinates of the two orbits. It does **not** depend on:
  - the auxiliary algebraic corrections α_{k,E} or the arbitrary-signature twists λ_E;
  - the Buzzard–Gee avatar choices;
  - the landing coboundaries.

*Proof.*
1. **A_s ⊆ A_w.** At an unramified place, a local simultaneous condition gives the elementwise condition at Frobenius. Split-prime cancellation puts c in H¹(Γ_*, C). Chebotarev then gives A_w (cycle note, Theorem 2.3).
2. **Local translation.**
   - By Prop. 2.2, res_v c ∈ j_*E_v^rec iff res_v c = p̂_*(η) with η the Galois cocycle of some λ ∈ X(Π_{GL,v}).
   - By functoriality of I2 along p̂ (dual to p_M), the local torus character attached to p̂_*(η) is λ∘p_M.
   - With Lemma 3.1 at v, this says (α_c)_v ∈ (p_M^*X(Π_v))^{±1}.
   - So c ∈ A_s^∞ iff α_c ∈ A^aut. Surjectivity onto A^aut follows from Lemma 3.2: the lift lands in H¹(Γ_*, C) by the unramified conditions and Chebotarev.
3. **Global translation.** δ(S_β) = j_*E(β) (cycle note, Theorem 3.1). Under I4, E(β) ≅ ∏ X(Π_k): an element y corresponds to a global self-twist λ_y with finite Galois avatar η_y, and δ(y) = j_*Sh(η_y) = p̂_*η_y. Functoriality of I2 sends this to λ_y∘p_M, so j_*E maps onto X^aut.
4. **Kernel.** If Ψ(c) is trivial, then α_c = α_{δ(y)} for some y. Lemma 3.2 gives c − δ(y) ∈ Ш¹(F, C).
5. **Independence of choices.** In the reverse construction the corrections enter as paired twists (α, p̂(α)⁻¹) = ν̂(α), which die in Ĵ. Buzzard–Gee avatars are unique up to ker¹. The landing changes the parameter by a (1−g)Q̂₁ coboundary, which is zero in H¹(C) by Lemma 3.1. Finally, twisting the orbit by a finite-order α multiplies every corrected Q₁-character by α∘N, whose avatar is c|_{Γ_E}. ∎

**Corollary 4.2.** |𝒪_b(σ)| = |A_s^∞| / |j_*E + Ш¹(F, C)|.

The parameter-side count |A_s^∞/δ(S_β)| exceeds |𝒪_b(σ)| exactly by |Ш¹(F, C)/(Ш¹ ∩ δ(S_β))|. The count |A_s^fin/δ| exceeds it further, by the archimedean condition (§6).

## 5. A canonical enhancement without base point

Let 𝔈 be the admissible auxiliary CM quadratic fields that are disjoint from F_* (a cofinite family with arbitrary prescribed splitting). For O ∈ 𝒪_b(σ) and E ∈ 𝔈, let φ_E(O) be the upstairs Ĥ-parameter of the reverse construction, normalized so that ad φ_E(O) = β|Γ_E. Its Ĥ-class modulo ker¹(Γ_E, C)-twists is independent of all choices, by Theorem 4.1, step 5.

**Definition.** Φ(O) is the set of Ĥ-classes of geometric φ: Γ_F → ^L H with ad φ ∼ β and, for every E ∈ 𝔈,

  φ|Γ_E ∼_Ĥ κ·φ_E(O)  for some κ ∈ ker¹(Γ_E, C).

**Theorem 5.1 [C: I1–I4].**
- **(i)** Φ(O) ≠ ∅.
- **(ii)** Φ(O) is a single Ш¹(F, C)-orbit.
- **(iii)** Φ(O ⊗ α) = c_α·Φ(O), with c_α as in Theorem 4.1.
- **(iv)** O ↦ Φ(O) is a bijection from 𝒪_b(σ) onto Φ_s^∞(β; σ)/Ш¹(F, C), where Φ_s^∞(β; σ) := ⋃_O Φ(O). Here Φ_s^∞(β; σ) is a torsor under A_s^∞/δ(S_β), and the bijection is equivariant for Ψ.
- **(v)** Under I5, every φ ∈ Φ(O) strongly matches σ at all finite places.
- **(vi)** If the ambient GL coordinates are L-algebraic over F, the ambient parameter ι̂₁(ρ_Π, ρ_ω), landed in Ĥ, lies in Φ(O).

*Proof.*
- **(ii) Uniqueness.**
  1. Suppose φ and cφ both lie in Φ(O). For E ∈ 𝔈, β(Γ_E) is Zariski dense in G_β, so the centralizer of β|Γ_E is S_β. Hence c|_E ∈ δ(S_β)|_E + ker¹(Γ_E, C).
  2. For a place v let Y_v = {y ∈ S_β : res_v(c − δ(y)) = 0}.
  3. For any finite set S of places, choose E ∈ 𝔈 split at S. The element y_E from step 1 lies in ⋂_{v∈S} Y_v, because E_w = F_v at split w.
  4. S_β is finite, so the finite intersection property gives y ∈ ⋂_v Y_v. Then c − δ(y) ∈ Ш¹(F, C), and δ(y)-twists are conjugations.
- **(i) Existence.**
  1. **Central differences.** Let φ₀ be the glued parameter of the reverse theorem (THREE-CM §§3, 6). For E ∈ 𝔈, φ₀|_E and φ_E(O) lift the same β|_E. By split-prime cancellation over E their ratio is a class c_E ∈ H¹(G_*, C); restriction is an isomorphism because E ∩ F_* = F.
  2. **The sets N_E.** Put K_E = {x : x|_E ∈ ker¹(Γ_E, C)} and N_E = c_E + δ(S_β) + K_E. It is enough to find c ∈ ⋂_E N_E, since then c⁻¹φ₀ ∈ Φ(O).
  3. **Comparison over composita.** For E, E′ ∈ 𝔈 jointly independent over F_*:
     - Over EE′, φ_E(O) and φ_{E′}(O) are Ĥ-conjugate modulo ker¹(EE′, C).
     - Their GL parts differ by the exact algebraic ratio ξ of the corrections: cofinite W1 plus Brauer–Nesbitt (THREE-CM §7.1).
     - Their torus parts differ by the avatar of the paired ratio, modulo ker¹.
     - The pair dies in Ĵ.
     - Hence c_E − c_{E′} ∈ δ + K_{EE′}.
  4. **Finite intersection property.** Given E₁, …, E_m, choose E′ ∈ 𝔈 independent of all of them and split at the finitely many places below primes that ramify in F_*E_i/E_i.
     - Chebotarev in F_*E_iE′/E_i shows that every decomposition subgroup of G_* occurring for a place of E_i also occurs for a place of E_iE′. The unramified ones are cyclic, generated by Frobenius, and occur at places split in E_iE′. The ramified ones occur by the splitting choice.
     - So K_{E_iE′} ⊆ K_{E_i}, and c_{E′} ∈ ⋂_i N_{E_i}.
     - H¹(G_*, C) is finite, so ⋂_E N_E ≠ ∅.
- **(iii)** This is step 5 of Theorem 4.1.
- **(iv)** Combine (ii), (iii) and Theorem 4.1.
- **(v)** Local data of φ at a finite v are those of φ_E(O) at a place of E split above v, and ker¹ twists are locally trivial. Apply I5.
- **(vi)** Its restrictions are upstairs parameters by construction. ∎

**Proposition 5.2 [P] (no finer canonical choice).**
- Every invariant of O built from local components at all places, or from base changes to fields in 𝔈, is constant on Ш¹(F, C)-orbits: such classes are locally trivial and restrict into ker¹(Γ_E, C).
- Consequently, whenever Ш¹(F, C) ⊄ δ(S_β), no rule built from these data selects a single Ĥ-class.
- On the Lie-irreducible locus δ(S_β) = 0, so this happens exactly when Ш¹(F, C) ≠ 0.
  - Ш¹(F, C) ≠ 0 occurs, for instance, for C the dual of the norm-one torus of a biquadratic K/F all of whose decomposition groups are cyclic. An example is K = ℚ(√13, √17) over ℚ, used in main's SLN-COMPONENT §2. There Ш¹ = Ш¹_ω = ℤ/2.
  - The reverse note's (SL₃ × T₀)/μ₃ is a further instance.
- The right enhanced object is therefore the Ш¹-coset Φ(O), not a single parameter.

## 6. The archimedean condition

**Proposition 6.1 [P].**
- **(a) Contribution needs it.** A tuple b′ contributes to m(σ) only if the ambient GL coordinates are twist-equivalent at **every** place, archimedean included. Main's C4, stated with finite WD data, must add this real-place condition. At complex places it is the condition on W_ℂ-parameters.
- **(b) Auxiliary fields cannot see it.**
  - The condition at a real place v is not implied by twist equivalence of the base changes to any CM field E ∈ 𝔈. Those base changes see only W_ℂ at the places above v.
  - Control [2] gives the local mechanism: sgn ⊕ 1 and 1 ⊕ 1 agree on W_ℂ but are not twist-equivalent over W_ℝ.
  - Hence the upstairs Galois data of §5 cannot replace the archimedean automorphic test.
- **(c) β(c_v) is automatic.** If β and β′ are global projective parameters that are locally conjugate at all finite places, then β(c_v) and β′(c_v) are projectively conjugate. By Chebotarev, element-conjugacy on Frobenius extends to all of Γ_F.
  - So the extra condition is information **beyond** β(c_v). For L-algebraic coordinates it is the archimedean L-parameter, constrained by the pinned archimedean clauses (weights and signs).
  - In arbitrary signature the GL coordinates need not be L-algebraic over F. There it is genuinely automorphic data.
- **(d) Fibre form.**
  - A_s^fin/A_s^∞ is the set of central twists that are strongly matching at all finite places but change the archimedean ambient packet.
  - Equivalently, the orbits O·α_c with c ∈ A_s^fin \ A_s^∞ contain cusps σ′ with σ′_v ≅ σ_v for all finite v but σ′_∞ in a different archimedean restriction packet.
  - At complex places the condition is empty: the decomposition group in Γ_* is trivial, so res_v c = 0.

*Proof.*
- **(a)** This is the local Clifford equation of [B] at v | ∞: Π_v ⊗ (η_v∘det) ≅ Π′_v, with ω-ratio η_v∘p_M.
- **(b)** Restriction to W_ℂ forgets the sign characters, as computed in control [2].
- **(c)** Semisimple conjugacy is a closed condition, Frobenius elements are dense, and complex conjugations lie in Γ_F.
- **(d)** Apply Theorem 4.1 at archimedean places. For a real v, res_v c = c(c_v), and E_v^rec depends on the full W_ℝ-parameter, Hodge type included. It is not determined by the element c_v alone, unlike the elementwise A_w condition. ∎

## 7. The ghost obstruction

### 7.1 Kummer–linking form (semisimple H)

Let H = S′/K with S′ = ∏ Res SL_{n_k} and K ⊆ Z(S′) = ∏ Res μ_{n_k}.
- Then μ_H = K and H^ab = 1.
- Q₁ = R/K, j₂ is the quotient map, and p_M[z] = det z.
- The Kummer sequence (H¹(F, R) = 0) gives

  p_M(Q₁(F)) = det R(F) · Kum_K,  Kum_K = { det z : z ∈ R(F̄), z⁻¹·σ(z) ∈ K for all σ }.

Let b′ be locally twist-equivalent to b at every place, archimedean included, with local twists μ_v. Let μ̃ be an adelic character of R(𝔸) whose local components lie in μ_v·X(Π_v). Put

  U = ∏_v ⋂_{λ ∈ X(Π_v)} ker λ ⊆ R(𝔸),
  ℓ_{b′} : R(F) ∩ U → ℚ/ℤ,  ℓ_{b′}(x) = μ̃(x).

ℓ_{b′} is independent of the choice of μ̃, because local self-twists are trivial on U. It is trivial on det R(F), because μ̃^{n} = ω_{Π′}/ω_Π is automorphic.

**Theorem 7.1 [P].**
- **(i)** b′ = b in 𝔅 iff ℓ_{b′} ≡ 1.
- **(ii)** b′ ∈ 𝔅(σ) iff ℓ_{b′} is trivial on Kum_K ∩ U.
- **(iii)** Hence b′ is a ghost iff ℓ_{b′} is nontrivial on Kum_K ∩ U.

*Proof.*
1. **Reformulating (ii).** b′ ∈ 𝔅(σ) iff some μ̃ in the coset makes μ̃∘p_M trivial on Q₁(F) ([B], B2, with all places). That is, iff μ̃ is trivial on p_M(Q₁(F)) = det R(F)·Kum_K.
2. **Duality.** The adelic products of local self-twists, restricted to R(F), form exactly the annihilator of R(F) ∩ U.
   - R(𝔸)/U = ⊕′_v R(F_v)/U_v is discrete, with dual ∏_v X(Π_v).
   - R(F)/(R(F) ∩ U) injects into it.
   - Dualizing this injection of discrete groups gives a surjection ∏_v X(Π_v) → Hom(R(F)/(R(F) ∩ U), ℚ/ℤ).
   - Restricting further to Kum_K, characters of Kum_K/(Kum_K ∩ U) extend, because ℚ/ℤ is divisible.
3. **Conclusion.** So a suitable μ̃ exists iff ℓ_{b′} vanishes on Kum_K ∩ U. For (i), take K = Z(S′), i.e. p_M(Q₁(F)) = R(F), and use strong multiplicity one. ∎

### 7.2 Vanishing [P]

The ghost obstruction for b′ vanishes in each of the following cases.
- **(V1)** K = 1, i.e. H simply connected. Then Kum_K ⊆ det R(F). This is [B], B3.
- **(V2)** The order of ℓ_{b′} is prime to exp(K).
  - Proof: if z⁻¹σ(z) ∈ K, then z^e is rational for e = exp K, so (det z)^e ∈ det R(F).
  - Hence ℓ_{b′} restricted to Kum_K has order dividing gcd(ord ℓ_{b′}, e) = 1.
- **(V3) Product-type kernel.** If K = ∏_k K_k with K_k ⊆ Res μ_{n_k}, then Kum_K = ∏ Kum_{K_k}, and the test splits coordinatewise.
  - So a tuple differing from b only in coordinates with K_k = 1 always contributes.
  - Coupling of coordinates through a non-product K is therefore necessary for a ghost that is invisible coordinatewise.

For non-semisimple H the exact test is [B], B2 with all places. A general vanishing theorem there is **[O]**. For GL_n and every adjoint H, every b′ ≠ b is a ghost, by strong multiplicity one ([B], B4).

### 7.3 A genuine coupled-center ghost [C: I6]

Let n ≥ 3 be such that Blasius's construction (I6) provides GL_n(𝔸_F) cusps π, π′ with:
- π′_v ≅ π_v ⊗ μ_v at **every** place v, archimedean included, for an adelic character μ;
- π′ not isomorphic to π ⊗ χ for any automorphic χ.

Let H = (SL_n × SL_n)/Δμ_n. Then:
- K = Δμ_n, R = 𝔾_m², Q₁ = 𝔾_m²/Δμ_n, p_M[z₁, z₂] = (z₁^n, z₂^n);
- by Kummer, p_M(Q₁(F)) = {(x, x u^n) : x, u ∈ F^×}. Control [3] checks this shape over finite fields.

**Theorem 7.2.** Take the ambient Π = π ⊠ π^∨ ⊠ ω.
- **(1) An actual ambient cusp exists.** A Hecke character ω of Q₁ with ω∘j₂ = (ω_π⁻¹, ω_π) exists. Hence a cuspidal σ ⊂ V_{[Π]} exists (LS Theorem 5.2.1).
- **(2) Twist-equivalent at every place.** The tuples b′ = (π′, π^∨), b‴ = (π, π′^∨) and b″ = (π′, π′^∨) are all twist-equivalent to b = (π, π^∨) at every place.
- **(3) Two ghosts.** b′ and b‴ are **ghosts**: they do not contribute to m_H(σ).
- **(4) One contributor.** b″ **contributes**. Hence m_H(σ) ≥ 2.
- **(5) Comparison.** On the uncoupled group SL_n × SL_n all four tuples contribute to the multiplicity of the corresponding pullback (B3).

*Proof.*
- **(1)** The ratio map Q₁ → 𝔾_m, [z₁, z₂] ↦ z₂/z₁, is a homomorphism of F-tori, since the Δμ_n ambiguity cancels. If j₂(r) = [r₁, r₂] is rational, its ratio r₂/r₁ therefore lies in F^×. So the character (r₁, r₂) ↦ ω_π(r₂/r₁) of R(𝔸), which is (ω_π⁻¹, ω_π) = ω_Π⁻¹, is trivial on j₂⁻¹(Q₁(F)). Extend it from the closed subgroup j₂(R(𝔸))Q₁(F)/Q₁(F) of the compact-modulo-center quotient. This needs no Grunwald–Wang hypothesis.
- **(2)** By hypothesis, with twists (μ, 1), (1, μ⁻¹) and (μ, μ⁻¹). Note X(π_v^∨) = X(π_v).
- **(3) For b′.**
  1. Write the local twists as η = (η₁, η₂), with η₁ ∈ μ·∏X(π_v) and η₂ ∈ ∏X(π_v).
  2. On Q₁(F) ∋ [z, zu] (z^n = x): Ξ([z, zu]) = η₁(x)η₂(x u^n) = (η₁η₂)(x)·η₂(u)^n = (η₁η₂)(x), since local self-twists have η_{2,v}^n = 1.
  3. On j₂(R(F)) the character is η₁^n(r₁)η₂^n(r₂) = (ω_{π′}/ω_π)(r₁) = 1.
  4. So b′ contributes iff η₁η₂ is automorphic for some such choice. Then π′_v ≅ π_v ⊗ (η₁η₂)_v ⊗ η₂,v⁻¹ ≅ π_v ⊗ (η₁η₂)_v for every v. Strong multiplicity one gives π′ ≅ π ⊗ η₁η₂ globally, a contradiction.
  5. The argument for b‴ is symmetric.
- **(4) For b″.** Take η = (μ, μ⁻¹). Then Ξ([z, zu]) = μ(x)μ⁻¹(x u^n) = μ^{−n}(u) = (ω_π/ω_{π′})(u) = 1, and Ξ(j₂ r) = μ^n(r₁)μ^{−n}(r₂) = 1 on R(F). So Ξ is automorphic and (B2) is solvable.
- **(5)** For simply connected H, the Kummer part of p_M(Q₁(F)) is trivial. ∎

This is a number-field example with genuine cusps. It is conditional only on the cited Blasius theorem, which supplies the pair (π, π′) with local twist equivalence at all places. In it, local data and local twist equivalence at every place do not determine the contributing tuples; the coupled center decides. The finite controls only check the Kummer image shape; the global statements rest on the proof above.

## 8. Scope and the remaining list

**What this closes, conditionally.** On the cuspidal spectrum of split-adjoint type A, with arbitrary coupled center, arbitrary restriction of scalars, arbitrary F and signature, and arbitrary projective monodromy, together with [A] and [B]:
- the exact multiplicity, [A];
- the fibre structure, [B] and Theorem 4.1;
- its canonical Galois identification modulo Ш¹(F, C), Theorem 5.1;
- the explicit local pairing at every place, §2;
- the real-place condition, §6;
- the exact ghost test with vanishing results and a nonvanishing example, §7.

The Galois side depends on I4 and I5 (the GL inputs) and on I1–I3 (theorems).

**Still open on this cuspidal row.**
1. Comparison of the Whittaker-normalized pairing with an endoscopically normalized enhanced LLC (Kaletha, Arthur) **[O]**. It is not needed for the multiplicity formula.
2. A general vanishing or classification of ghosts for non-semisimple H **[O]**.
3. Independent review of Theorems 4.1, 5.1, 7.1 and 7.2. The Blasius input is cited rather than re-verified here.
4. Lean formalization **[O]**.

**Residual and induced data (not covered).**
- **R1. Residual discrete spectrum.**
  - Ambient Moeglin–Waldspurger residual representations restricted to J.
  - Lemma 2.1 (rational genericity) fails, so a degenerate-Whittaker or derivative normalization is needed.
  - Local restriction multiplicity one is needed for unitary nongeneric GL components, including archimedean ones.
  - On the Galois side, Arthur-type parameters φ ⊠ Sym^{m−1}, with the corresponding W1/S1 inputs for non-cuspidal isobaric sums and monodromy.
- **R2. Continuous spectrum.**
  - Parabolic induction from Levis. Every Levi of H is again of split-adjoint type A, so §§2–7 apply to Levi cuspidal data.
  - Still missing: R-groups and reducibility of unitary induction (Keys–Goldberg type for these centers); Langlands quotients; arithmetic normalization of Eisenstein data; and the non-finite centralizers S_φ (connected parts) in the pairing.
- **R3. Algebraicity conventions.** C-algebraic versus L-algebraic normalization for non-cuspidal and twisted data.

**Outer and inner forms (not covered).**
- **O1. Quasi-split outer type A** (unitary groups, Res U, similitudes with coupled centers).
  - Needed: an ambient construction with conjugate-self-dual GL coordinates; the cycle criterion with the outer pinned automorphism inside cycle products (θ-twisted spectral symmetry); and orientation and sign invariants (main's PGU notes).
  - Ghost analogues involve norm-one tori.
- **O2. Non-quasi-split unitary groups.** Arthur/KMSW multiplicity formulas with ε-characters.
- **I. Inner forms of split type A.**
  - The within-orbit multiplicity needs Hiraga–Saito's formula; Lemma 2.1 and Whittaker uniqueness fail.
  - The JL self-twist identity X(Π_v) = X(JL Π_v) is known only where JL is injective on twist orbits.
  - Reduced norms are not surjective at real quaternionic places.

**Completion contract** ([criteria](https://github.com/jawest/langlands-atg/blob/1d5b35f/research/reductive-reciprocity/COMPLETION-CRITERIA.md)). This note advances the "packets and multiplicity" and "local-global" tests for the **cuspidal** split-adjoint part only. The domain-and-coverage test fails until R1–R3 are done. The dependencies test needs independent review of the new bridges. The Lean test is untouched. The row stays scoped (`s`); no meter changes.

## 9. Controls

`python3 checks/reverse_fibre_controls.py` takes about 70 seconds.

1. **[1]** The local Clifford and Whittaker pairing in GL₂(𝔽_q) ⊃ SL₂(𝔽_q), q = 5, 7: five principal series, with |X(π)| ∈ {1, 2}.
2. **[2]** The real-place example: W_ℂ-equivalent but not W_ℝ-twist-equivalent.
3. **[3]** The Kummer image p_M(Q₁(F)) = det R(F)·{(x, x)} = {(x, x u^p)} for the coupled center, over 𝔽_q with p | q − 1, strictly larger than det R(F).

The cycle-criterion controls (`checks/reverse_cycle_criterion.py`) are unchanged.
