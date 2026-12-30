# Reverse type A: an exact cycle criterion for weak, local and global ambiguity

**Status: proposal, not independently reviewed (30 December).**
- Branch `review/claude-reverse-imprimitive`, on top of [`a4f7579`](https://github.com/jawest/langlands-atg/blob/a4f75792d57e8bcb836785e08892cf1d369a8b84/research/reductive-reciprocity/REVERSE-IMPRIMITIVE-EXISTENCE.md). It is read against `main` at `90d1b8c`, in particular:
  - [`REVERSE-ARBITRARY-SIGNATURE.md`](https://github.com/jawest/langlands-atg/blob/90d1b8c/research/reductive-reciprocity/REVERSE-ARBITRARY-SIGNATURE.md);
  - [`REVERSE-IMPRIMITIVE-AMBIGUITY.md`](https://github.com/jawest/langlands-atg/blob/90d1b8c/research/reductive-reciprocity/REVERSE-IMPRIMITIVE-AMBIGUITY.md);
  - [`SLN-COMPONENT-AMBIGUITY.md`](https://github.com/jawest/langlands-atg/blob/90d1b8c/research/reductive-reciprocity/SLN-COMPONENT-AMBIGUITY.md).
- Paper proofs are marked **proved**. Reductions to stated inputs are marked **conditional**. Questions left open are marked **open**.
- [Exact finite controls](checks/reverse_cycle_criterion.py) test the algebra. They are not Lean verification.
- Existence is not revisited. It is the arbitrary-signature theorem on main.
- Enhanced packets and automorphic multiplicities are separate. They are not claimed except where cited.

**Revision (same branch, after review comments).**
- The rank-54 example M₂₇ × C₂ is withdrawn as an arithmetic realization. At complex conjugation det r(c) = −1, so there is no SL₅₄/μ₃ normalization. It is replaced by M₂₇ × C₂² (n = 108).
- The CM powering now uses an even exponent.
- E_v is now defined by commutator cocycles of the simultaneous projective WD centralizer with the actual local section and the actual given lift (Theorem 4.1).
- The global closure, covering all ambient orbits and multiplicities, is in [`REVERSE-TYPE-A-CLOSURE.md`](REVERSE-TYPE-A-CLOSURE.md).

## 0. Summary

1. **The equality A_w = Ш¹_ω(G,C) + δ(S_β) is false.** It fails in both directions of the counting.
   - **Overcount, Ш¹_ω ∩ δ(S_β) ≠ 0.** This is the real Q₈ form over the biquadratic norm-one torus ([a4f7579 §6.2](https://github.com/jawest/langlands-atg/blob/a4f75792d57e8bcb836785e08892cf1d369a8b84/research/reductive-reciprocity/REVERSE-IMPRIMITIVE-EXISTENCE.md#62-a-counterexample-to-the-old-ambiguity-formula-q-over-a-biquadratic-norm-one-torus); main's ambiguity note §3). There A_w = Ш¹_ω + δ(S_β) does hold, but |Ш¹_ω| = 2 while there is one class.
   - **Undercount, A_w ⊋ Ш¹_ω + δ(S_β).** This is the locally cyclic CM Q₈ example on H = SL₈/μ₄ ([main SLN-COMPONENT §§1–3](https://github.com/jawest/langlands-atg/blob/90d1b8c/research/reductive-reciprocity/SLN-COMPONENT-AMBIGUITY.md)). There G = 1, so Ш¹_ω = 0. Every self-twist of P = AI(ψ) is quadratic, so δ = 0. Yet A_w = A_s = C₂², from four-cycle spectra and cyclic decomposition groups.
2. **Exact finite cycle criterion** (Theorem 2.3, proved).
   - Notation: S = Ĥ_sc = ∏ SL_n, j: Z(S) → C = Z(Ĥ), and Γ_* is the joint projective component group.
   - The weak twists are exactly the classes c with

       c(g) ∈ (1−g)C · j(Z_g),  Z_g = {ζ ∈ Z(S) : ∏_{i∈D} ζ_i ∈ μ_{m_D(g)} for every g-cycle D}.

   - Here m_D(g) is the gcd of the generically nonvanishing characteristic-coefficient indices of the D-cycle product.
   - This is the candidate condition, now with proof. The simultaneous conjugators around each cycle are eliminated exactly (Lemma 2.1).
3. **Three levels of conjugacy** (Theorems 3.1 and 4.1, proved, with the GL input stated).
   - Global simultaneous conjugacy is exactly j_*E(β), where E(β) is the group of Z(S)-classes satisfying the same cycle condition. By Shapiro, E(β) ≅ ∏_k X(Π_k) ≅ S_β.
   - Local simultaneous conjugacy at v is j_*E_v, built from local WD self-twists.
   - The obstruction group is Ob(β) = A_w/(Ш¹_ω + j_*E). It is "elementwise but not simultaneous" in the cycle language.
4. **Rank-uniform results** (§5, proved).
   - **Adjoint H:** a single weak class and a single strong class, for every restriction of scalars and every monodromy.
   - **Lie-irreducible locus:** the old formula is recovered from the criterion in two lines.
   - **Semisimple H:** Ob_p = 0 for every prime p ∤ |ker j|.
   - **Regular CM-induced monodromy, for every n:** Ob_p = 0 whenever the Sylow p-subgroup of Γ₀ is cyclic. In general Ob is the cyclic-to-global defect of the b-th power map. If all decomposition groups are cyclic, the strong ambiguity equals the weak one.
5. **New examples.**
   - A **3-primary** example: Γ₀ = M₂₇ × C₂² on SL₁₀₈/μ₃₆, with exactly 3 weak classes. The earlier rank-54 version M₂₇ × C₂ is arithmetically **obstructed**: complex conjugation has det r(c) = −1, so no SL₅₄/μ₃-valued normalization exists (§6, control [7]). Its finite character count is still correct.
   - A **mixed 2- and 3-primary** example: Γ₀ = Q₈ × M₂₇ on SL₂₁₆/μ₃₆, with exactly 12 = 4·3 weak classes, whereas Ш¹_ω + δ(S_β) = 0. Its 2- and 3-parts never interact.
   - A **linked** example: two regular Q₈ coordinates with C = (μ₈×μ₈)/⟨(−1,−1)⟩ have Ob of order 4, although neither coordinate alone has any obstruction.
   - The arithmetic realizations need no gln input. They need the existence of a totally real M₂₇-field (Shafarevich) and classical solvable automorphic induction.

## 1. Two opposite failures

On the fixed projective locus, the weak-matching parameters form a torsor under A_w(β)/δ(S_β) (main's ambiguity note §2; a4f7579 Thm 5.1). Always Ш¹_ω(G,C) + δ(S_β) ⊆ A_w(β). The count |Ш¹_ω| is right exactly when Ш¹_ω ∩ δ(S_β) = 0 and A_w = Ш¹_ω + δ(S_β).

| example | H | Ш¹_ω | δ(S_β) | A_w | weak classes | which failure |
|---|---|---|---|---|---|---|
| real Q₈, norm-one torus of ℚ(√2,√3) | dual (SL₂ × T̂)/μ₂ | C₂ | C₂ (equal to Ш¹_ω) | C₂ | 1 | overcount: Ш¹_ω ⊆ δ |
| locally cyclic CM Q₈ (main, L₂) | SL₈/μ₄ | 0 | 0 | C₂² | 4 (also 4 strong) | undercount: Ob = C₂² |
| CM Q₈ with full decomposition group at 3 (main, L₁) | SL₈/μ₄ | 0 | 0 | C₂² | 4 weak, 1 strong | undercount, weak only |

In the language below the two rows have different sources.
- The first comes from j: μ₂ ↪ T̂, which is injective. There K = ker j = 1 and Ob = 0. The coincidence δ(S_β) = Ш¹_ω arises because the commutator character ε_y, pushed into the non-split torus, becomes cyclically trivial.
- The second comes from K = μ₂ ≠ 1 together with the noncyclic Sylow subgroup Q₈ (§5.3–5.4).

## 2. The cycle criterion

### Setting

- Keep the reverse setting with arbitrary centers: H_ad = ∏_k Res_{D_k/F} PGL_{n_k}.
- Let Σ_k = Γ_F/Γ_{D_k} and Σ = ⊔ Σ_k.
- S = Ĥ_sc = ∏_k ∏_{i∈Σ_k} SL_{n_k}, with Γ_F permuting coordinates; the pinned action is a pure permutation.
- Z(S) = ∏_k ∏_i μ_{n_k}.
- C = Z(Ĥ), j: Z(S) → C, K = ker j.

Then

  Ĥ = (S × C)/{(z, j(z)⁻¹) : z ∈ Z(S)},  C ∩ (image of S) = j(Z(S)).

This holds because Ĥ = Ĥ_der·C, S → Ĥ_der is a central isogeny, and the preimage of the center is Z(S).

Fix the actual ambient cusp, the common adjoint parameter β, and a weak-matching section φ₀. These are as in the arbitrary-signature theorem.

Let 𝒢 be the Zariski closure of γ ↦ (β(γ), γ|F′) in Ĥ_ad ⋊ Gal(F′/F). Here F′ is the Galois closure of F_H and the D_k.
- The **joint projective component field** F_* is the fixed field of Γ_F → π₀(𝒢).
- Put Γ_* = Gal(F_*/F) = π₀(𝒢). It surjects onto Gal(F′/F) and acts on Σ and on C.

**Cycle products.** Let g ∈ Γ_*, and let D ⊂ Σ_k be a cycle of g of length f, with base coordinate i ∈ D. For γ in the component g, the D-cycle product is the return element

  Y_D(γ) = β_k(t_i⁻¹ γ^f t_i) ∈ PGL_{n_k}.

Here t_i is the coset representative. Its conjugacy class is independent of i ∈ D. The map γ ↦ Y_D(γ) extends algebraically to the component.

On the inverse image in GL_{n_k}, let e_ℓ be the characteristic coefficients. Their vanishing is projectively meaningful. Put

  m_D(g) = gcd{ ℓ : e_ℓ is not identically zero on Y_D(component g) },

so m_D(g) divides n_k, since e_{n_k} ≠ 0. For a semisimple Y, the scalar symmetry group {z : zY ∼ Y} is μ_{m(Y)}, with m(Y) defined by the same gcd at the point Y (main SLN-COMPONENT §1). Specialization only shrinks the set of nonvanishing indices, so m(Y_D(γ)) is a multiple of m_D(g) for every γ in the component.

### Lemma 2.1 (cycle elimination; proved; control [1])

Let L be a group and γ a permutation of a finite set Σ acting on L^Σ by (γs)_i = s_{γ⁻¹i}. For s, s′ ∈ L^Σ, put

  Y_D(s) = s_i s_{γ⁻¹i} ⋯ s_{γ^{−(f−1)}i}.

Then s′γ and sγ are L^Σ-conjugate if and only if Y_D(s′) ∼_L Y_D(s) for every cycle D. In particular, for central ζ ∈ Z(L)^Σ, ζsγ ∼ sγ iff (∏_{i∈D} ζ_i)·Y_D(s) ∼_L Y_D(s) for all D.

*Proof.*
- **Necessity.** Conjugation by a replaces s_i by a_i s_i a_{γ⁻¹i}⁻¹. The product telescopes around each cycle to a_i Y_D(s) a_i⁻¹.
- **Sufficiency.** Given b_D with b_D Y_D(s′) b_D⁻¹ = Y_D(s), set a_i = b_D at the base point. Then propagate backwards by a_{γ⁻¹x} = s_x⁻¹ a_x s′_x. Closing the cycle is exactly the relation b_D Y_D(s′) = Y_D(s) b_D. The cycles are independent, which is the elimination of simultaneous conjugators.
- No semisimplicity is used. ∎

### Theorem 2.2 (central symmetry of a twisted element; proved; control [2])

Let x = hγ ∈ Ĥ ⋊ γ with h the image of (s, c₀), and let c ∈ C. Then

  c·x ∼_Ĥ x  ⟺  c ∈ (1−γ)C · j( Z_γ(s) ),  Z_γ(s) = {ζ ∈ Z(S) : (∏_{i∈D} ζ_i) Y_D(s) ∼ Y_D(s) for all γ-cycles D},

where (1−γ)C = {u·γ(u)⁻¹}.

*Proof.*
1. **Split the conjugator.** Write a conjugator as y = s′c′. Then y x y⁻¹ = (s′sγ(s′)⁻¹)·(c′γ(c′)⁻¹)·c₀γ.
2. **Lift to S.** Equality with c x forces s′sγ(s′)⁻¹ = c″s in Ĥ, where c″ = c·γ(c′)c′⁻¹. Hence c″ ∈ C ∩ image(S) = j(Z(S)).
3. **Apply Lemma 2.1.** Lifting to S, s′sγ(s′)⁻¹ = ζs with j(ζ) = c″. By Lemma 2.1 this is solvable in s′ iff ζ ∈ Z_γ(s). Every step reverses. ∎

For semisimple x the condition on ζ reads ∏_D ζ_i ∈ μ_{m(Y_D)}. This uses zY ∼_{SL} Y ⟺ zY ∼_{GL} Y (scalars are central) together with equality of characteristic polynomials. Jordan decomposition commutes with taking cycle products. Using Lemma 4.4.0 of the reverse note, one may replace (1−γ)C by (1−γ)Q̂₁ ∩ C.

### Theorem 2.3 (exact weak criterion; proved, given φ₀)

  A_w(β) = { [c] ∈ H¹(Γ_*, C) : c(g) ∈ (1−g)C · j(Z_g) for every g ∈ Γ_* },
  Z_g = { ζ ∈ Z(S) : ∏_{i∈D} ζ_i ∈ μ_{m_D(g)} for every g-cycle D }.

Moreover each such twist matches at **every** good prime where φ₀ matches, not only at a density-one set.

*Proof.*
- **The twist factors through Γ_*.** Weak-matching twists factor through Γ_* by split-prime cancellation (main's ambiguity note §2). On the identity component all cycles are fixed points and m = 1.
- **The condition is a class condition.** A coboundary changes c(g) by (1−g)C.
- **Matching is a per-γ condition.** By a4f7579 Thm 5.1, weak matching is the closed condition c(γ)φ₀(γ)^{ss} ∼ φ₀(γ)^{ss} for all γ. By Theorem 2.2 this is c(g) ∈ (1−g)C·j(Z(γ)), where Z(γ) uses m(Y_D(γ)).
- **Necessity uses generic points.** The γ at which every m(Y_D(γ)) equals m_D(g) form the preimage of a nonempty Zariski-open subset of the component. Such Frobenius elements have positive density, which forces the generic condition.
- **Sufficiency at every point.** Z(γ) ⊇ Z_g at every point of the component. ∎

**Comparison with the candidate.** The candidate is correct as stated, with three precisions.
1. The m_D(g) must be computed on components of the **joint** closure over G_*. The joint component carries the linking between coordinates; coordinatewise component groups lose the fibre-product structure.
2. Only j(Z_g) enters. Different lifts through K = ker j do not matter for A_w, but they do matter for the simultaneous groups below.
3. The criterion is generic and elementwise. It is not a local or global simultaneous-conjugacy statement.

## 3. Global simultaneous conjugacy

Define

  E(β) = { [ζ] ∈ H¹(Γ_*, Z(S)) : ζ(g) ∈ Z_g for every g }.

It is a class condition, since cycle products of (1−g)ξ are trivial. It is a subgroup, since Z_g is a group.

**Theorem 3.1.**
- **(i) Proved.** Shapiro identifies E(β) with ∏_k E_k, where E_k is the set of η ∈ Hom(Γ_{D_k}, μ_{n_k}) with η(h) ∈ μ_{m(h)} for all h. Here m(h) is the scalar symmetry of β_k(h).
- **(ii) Conditional on W1** (pinned cofinite matching; under the arbitrary-signature package, see §7). E_k = X(Π_k) ≅ S_{β_k}.
- **(iii) Proved.** For y ∈ S_β with lift ŷ ∈ S, the commutator ζ_y(γ) = ŷ s(γ) γ(ŷ)⁻¹ s(γ)⁻¹ is a Z(S)-valued cocycle, and δ(y) = j_*[ζ_y]. Hence

  δ(S_β) = j_*E(β),  Φ_w(β) is a torsor under A_w/j_*E,  Ob(β) := A_w / (Ш¹_ω(G,C) + j_*E).

*Proof.*
- **(i)** Z(S) = ∏_k Ind_{Γ_{D_k}}^{Γ_F} μ_{n_k}. Under Shapiro, the D-cycle product of the induced cocycle of η equals η of the return element. Every h ∈ Γ_{D_k} is the return element of its own fixed base coordinate.
- **(ii)** One inclusion is clear. Conversely, over an admissible E = D_kA with W1 partner r, Brauer–Nesbitt gives Y with Y r Y⁻¹ = η r.
  - The fixed-extension identities make qY centralize β_k. This is the argument of a4f7579 Prop. 3.1(c).
  - So η and η_{qY} agree on Γ_E, and η_{qY}⁻¹η ∈ {1, η_A}.
  - Suppose η_A occurred. It would lie in the group E_k. Taking A disjoint from the component field, η_A is nontrivial on Γ_{F_{0,k}}, and the generic elements there have m = 1. That is a contradiction.
- **(iii)** Write φ(γ) = s(γ)c₀(γ)γ. Then s(γγ′) = s(γ)γ(s(γ′))w(γ,γ′) with w central. Expanding ŷ s(γγ′) γγ′(ŷ)⁻¹ gives ζ(γγ′) = ζ(γ)γ(ζ(γ′)). Projecting gives δ(y). At the base coordinate of the stabilizer, ζ_y is the commutator character η_y.
- **Torsor statement.** It is a4f7579 Thm 5.1 with δ(S_β) rewritten. ∎

So the comparison is elementwise versus simultaneous within one cycle language. A_w asks, for each g separately, for some ζ_g ∈ Z_g mapping to c(g) modulo (1−g)C. Global simultaneous conjugacy asks for these choices to form a single Z(S)-cocycle in E. Ob(β) measures exactly this synchronization defect, modulo Ш¹_ω.

## 4. Local simultaneous conjugacy: the strong criterion

**Theorem 4.1 (conditional on S1 for the existence of a strongly matching φ₀; the criterion itself is proved).** Fix a finite place v. Write the given local parameter as (φ₀|W_v, N). Choose a decomposition φ₀(w) = s(w)c₀(w)·w with s(w) ∈ S. The S-part s is only a cochain: we do **not** assume a homomorphic lift of φ₀|W_v into S ⋊ W_v, which need not exist.
- Let S_{β,v} ⊆ Ĥ_ad be the **simultaneous** projective WD centralizer: the y that centralize ad φ₀(W_v) and fix ad N.
- For y ∈ S_{β,v} with lift ŷ ∈ S, put ζ_y(w) = ŷ s(w) w(ŷ)⁻¹ s(w)⁻¹. This lies in Z(S), because ad ŷ centralizes the projective image. By the computation of Theorem 3.1(iii), which uses only that φ₀ is a homomorphism, ζ_y is a cocycle.
- Define E_v := {[ζ_y] : y ∈ S_{β,v}} ⊆ H¹(W_{F_v}, Z(S)). Changing the decomposition or the lift changes ζ_y by a coboundary.
- Each projective coordinate β_{k,w} on W_{D_{k,w}} has a linear WD lift ρ_{k,w} (Tate's local lifting). Fix the **actual given** such lift, with its Deligne operator. Local Shapiro over the places w | v of each D_k then identifies E_v with ∏_{k, w|v} X(ρ_{k,w}, N_{k,w}). These are the scalar characters χ with ρ_{k,w} ⊗ χ ≅ ρ_{k,w} as WD representations; the commutator character of y with that lift gives the identification. The group is independent of the chosen lift, since lifts differ by a character twist.
- The strong twists are

    A_s(β) = { c ∈ A_w(β) : res_v c ∈ j_*E_v for every finite v },

  and the strong ambiguity is A_s/j_*E.

*Proof.*
- Suppose x φ₀|W_v x⁻¹ = c·φ₀|W_v with x N x⁻¹ = N. Then y = ad x ∈ S_{β,v}. Write x = ŷ·c′ with ŷ ∈ S and c′ ∈ C. The S-part gives c = j(ζ_y) modulo the coboundary contributed by c′.
- Conversely, every j(ζ_y) is realized by conjugation by ŷ.
- This is Theorem 2.2 with one conjugator for all of W_v and the Deligne factor preserved.
- Lemma 4.4.1 of the reverse note identifies the Ĵ- and Ĥ-conjugacy of the restriction-defined targets. ∎

The three levels are strictly different.
- **Elementwise generic** is A_w.
- **Local simultaneous** is A_s. In main's L₁ the class is in A_w but fails at 3, where the decomposition group is all of Q₈ and the local self-twists square to 1 (control [5]).
- **Global simultaneous** is j_*E. In main's L₂ the class passes locally everywhere, because the decomposition groups are cyclic and a diagonal intertwiner exists (control [5]), yet it is not global.

## 5. Rank-uniform consequences (proved)

### 5.1 Adjoint H

Suppose H = ∏ Res PGL_{n_k}. Then C = Z(S), j is the identity, and (1−g)Z(S) ⊆ Z_g, so A_w = E = δ(S_β).
- There is **one weak class**, and one strong class when S1 holds.
- This holds for every restriction-of-scalars structure and every monodromy, imprimitive and finite included.
- Ш¹_ω(G, Z(S)) = 0, since Z(S) is induced.

### 5.2 Lie-irreducible locus

The disconnected cycle-trace theorem gives return traces that are nonzero on every component. So e₁ ≢ 0 and m_D(g) = 1. Then Z_g = {ζ : ∏_D ζ = 1} = (1−g)Z(S), since product-one tuples on a cycle are coboundaries. Hence:
- A_w = {c(g) ∈ (1−g)C} = Ш¹_ω(Γ_*, C) ≅ Ш¹_ω(G, C);
- S_β = 1.

This recovers the reviewed formula, now as a two-line corollary.

### 5.3 Semisimple H: only primes dividing |K| contribute

Suppose C = Z(S)/K is finite. Then (1−g)C ⊆ π(Z_g), and A_w = {c : c(g) ∈ π(Z_g)}. Let p ∤ |K|.
- π is an isomorphism on p-primary parts, so a p-primary c lifts uniquely to a p-primary cocycle ζ.
- One has π(ζ(g)) ∈ π(Z_g), so ζ(g) ∈ Z_g·K. Taking p-parts gives ζ(g) ∈ Z_g.
- Hence ζ ∈ E and c ∈ j_*E.

So **Ob_p = 0 for p ∤ |K|.** Here K = π₁(Ĥ_der), and for semisimple H one has |K| = |Z(H)|. Examples: K = μ_n for SL_n, K = μ₂ for SL₈/μ₄, and K = 1 for adjoint H. Ob = ⊕_p Ob_p always, since A_w, E and Ш¹_ω are torsion groups closed under taking prime-power parts. So mixed 2- and 3-primary data never interact.

### 5.4 Regular induced monodromy, every rank: the Sylow theorem

**Setting.** H = SL_n/μ_d is split with b = n/d, so K = μ_b. The component group Γ₀ acts simply transitively on the n weight lines, as for β = Ind_L^F ψ, and m_g = o(g) for all g.

§6 proves m_g = o(g) for CM-induced ψ with generic weights. In general o(g) | m_g, since every cycle has length o(g).

Every character of Γ₀ is a self-twist, so E = Hom(Γ₀, μ_n). Then

  A_w = {α ∈ Hom(Γ₀, μ_d) : α(g) ∈ μ_{o(g)}^b},  δ = Hom(Γ₀, μ_n)^b,

  Ob ≅ { α : α|_Z ∈ Hom(Z, μ_n)^b for every cyclic Z ⊆ Γ₀ } / Hom(Γ₀, μ_n)^b.

So Ob is the cyclic-to-global defect of the b-th power map.

**Theorem 5.4.**
- **(a)** Ob_p = 0 if p ∤ gcd(b, d), or if a Sylow p-subgroup P of Γ₀ is cyclic.
- **(b)** In particular Ob = 0 whenever all Sylow subgroups of Γ₀ are cyclic.
- **(c)** For the strong tier, A_s ⊇ {α ∈ A_w : α|_{D_v} ∈ Hom(D_v, μ_n)^b for all v}. If every decomposition group D_v is cyclic, then A_s = A_w.

*Proof of (a).*
1. **Primes not dividing b or d.** If p ∤ b, then b is invertible on p-parts. If p ∤ d, the p-part of α is trivial.
2. **Set up the root on P.** Let P = ⟨x⟩ be cyclic and α p-primary. Write α(x) = s^b with s ∈ μ_{o(x)}. The b-th roots of α|_P in Hom(P, μ_{o(x)}) form a torsor under a finite abelian p-group.
3. **Make the root stable.** N_{Γ₀}(P) acts on that torsor through N(P)/C(P), which is a p′-group because P is abelian. Coprime action gives a fixed root λ.
4. **Extend to Γ₀.** For abelian Sylow P, restriction identifies p-power characters of Γ₀ with N(P)-stable characters of P. This is Burnside's transfer theorem, via the focal subgroup [P, N(P)]. So λ extends to χ.
5. **Conclude.** χ^b and α are p-primary and agree on P, so they are equal. Moreover χ(g) ∈ μ_{o(g)} ⊆ μ_n.

*Proof of (c).* On a cyclic D_v the restriction is a b-th power η^b, by (a) for D_v. Scaling the line indexed by d·x₀ by η(d) on each D_v-orbit gives Y r Y⁻¹ = η r simultaneously, as in main's L₂ argument (control [5]). ∎

Control [3] computes the following exactly, with m_g = o(g) verified for each model:

| Γ₀ (c central) | n | b | d | Sylow cyclic? | \|A_w/δ\| |
|---|---|---|---|---|---|
| Q₈ | 8 | 2 | 4 | 2: no | 4 |
| Q₁₆ | 16 | 2 | 8 | 2: no | 4 |
| SL₂(𝔽₃) | 24 | 2 | 12 | 2: no, 3: yes | 1 (Q₈ inside, but no quadratic character) |
| Dic₃ | 12 | 2 | 6 | yes | 1 |
| C₄×C₂ | 8 | 2 | 4 | 2: no | 1 (abelian) |
| M₂₇×C₂ (finite count only; not realizable, §6) | 54 | 3 | 18 | 3: no | 3 |
| M₂₇×C₂² | 108 | 3 | 36 | no, no | 3 |
| Q₈×C₉ | 72 | 6 | 12 | 2: no, 3: yes | 4 (the 3-part dies) |
| Q₈×M₂₇ | 216 | 6 | 36 | no, no | 12 = 4·3 |

A noncyclic Sylow subgroup is necessary but not sufficient. SL₂(𝔽₃) and C₄ × C₂ show this.

### 5.5 Linked coordinates

Take two regular Q₈ coordinates, with H_ad = PGL₈², the same Q₈ field, two generic CM characters, and joint component group Q₈. Compare (control [4]):
- C = μ₈ × μ₈, so K = 1: Ob = 0.
- C = (μ₈ × μ₈)/⟨(−1,−1)⟩, linked through K: |A_w| = 16 and |j_*E| = 4, so **Ob has order 4**.
  - The elementwise choices (±i, ±i) on the two coordinates give the order-two classes π(i, i).
  - These cannot be synchronized into characters, because every character of Q₈ is ±1-valued.
- C = μ₈/μ₂ × μ₈ (main's SL₈/μ₄ on the first factor): Ob of order 4.

The earlier GSO₄ searches could not see this. With PGL₂ coordinates, Z_g ⊆ μ₂ coordinatewise, and the supports of trace-zero components are too rigid.

## 6. New arithmetic examples (no gln input)

**Proposition 6.1.** Let L/ℚ be a CM Galois extension with solvable group Γ₀, n = |Γ₀|, and complex conjugation c, which is automatically central.
0. **Sign hypothesis.** Assume every element of Γ₀ acts on Γ₀ by an even permutation, i.e. every regular permutation sign is +1. Otherwise there may be no normalization of r with values in SL_n/μ_b. For example, if c is a product of n/2 transpositions with n/2 odd, then det r(c) = −1. A lift z r(c) into SL_n with square in μ_b needs z^n = −1 and z^{2b} = 1, which is impossible when 2b | n. This kills Γ₀ = M₂₇ × C₂, where n = 54 and b = 3 (control [7]).
1. **The character and its parameter.** Let ψ be an algebraic Hecke character of L with a generic CM weight w (w_{cx} = −w_x). Power ψ as in main SLN-COMPONENT §2 so that ψψ^c = 1 and the diagonal closure is connected, using an **even** common exponent. Put r = Ind ψ_ℓ and P = AI_{L/ℚ}(ψ), using successive cyclic prime-degree automorphic induction.
   - Under the sign hypothesis, det r = ψ ∘ transfer, so a further power gives det r = 1.
   - r is conjugate-self-dual, so a c-stable cycle product is ψ of the square of a lift of c, which is a priori ±1. The even exponent makes it exactly 1.
2. **The identity component.** It is the torus {t_{cx} t_x = 1}, because the Γ₀-translates of w span the c-anti-invariant space (control [6]).
3. **Cycle products.** In the regular representation every g-cycle has length o(g).
   - A cycle is c-stable iff c ∈ ⟨g⟩. Its product equals 1 by step 1.
   - Other cycles pair as C, cC with products π, π⁻¹. These are distinct nontrivial characters of the torus.
   - So the coefficient −Σ_C π_C of T^{n−o(g)} is a nonzero Laurent polynomial, and **m_g = o(g)**.
4. **The cusp.** For d | n, the restriction construction of SLN-COMPONENT §3, with (j, p) = (z^d, q^b), gives an L-algebraic cusp σ on SL_n/μ_d.
5. **Conclusion.** On its fixed projective locus, the weak-matching parameters form exactly |A_w/δ| classes as in §5.4. No gln input is needed: φ₀ comes from r, matching comes from the local compatibility of automorphic induction, A_w comes from Theorem 2.3, and S_β ≅ Hom(Γ₀, ·) is computed directly.

**Examples.**
- **3-primary.** Let L₀ be a totally real M₂₇ = C₉ ⋊ C₃ field. Odd-order Galois groups force total reality, and existence follows from Shafarevich's theorem for solvable groups. Let K be a biquadratic CM field, e.g. ℚ(i, √2). Put L = L₀K, so Γ₀ = M₂₇ × C₂², with c one of the C₂ factors.
  - Every regular permutation sign is +1: involutions act as 54 transpositions, and elements of order 6 and 18 act as even numbers of even-length cycles (control [7]).
  - On SL₁₀₈/μ₃₆ there are **exactly 3 weak classes**. Here |A_w| = 12 and |δ(S_β)| = 4, the quadratic characters being cubes of themselves. The prediction Ш¹_ω + δ(S_β) = δ gives 1.
  - Only the cubic characters killing Ω = ⟨a³, b⟩ pass. Ω is the set of elements of M₂₇ of order dividing 3.
  - The rank-54 version with K = ℚ(i) is obstructed by the sign at c, as in step 0.
- **Mixed.** Put L = L₂·L₀, with L₂ the CM Q₈ field of main. The degrees are coprime, so Γ₀ = Q₈ × M₂₇. Complex conjugation is −1 ∈ Q₈, acting as 108 transpositions, and every regular sign is +1.
  - On SL₂₁₆/μ₃₆ there are **exactly 12 = 4·3 weak classes**, while Ш¹_ω + δ(S_β) = 0.
- **Strong tier.** If, in addition, every decomposition group of L₀ in M₂₇ is cyclic, Theorem 5.4(c) gives the same strong counts. A product of cyclic groups of coprime orders is cyclic, so the joint decomposition groups are then cyclic too. I have not exhibited such an L₀.
- **Automorphic multiplicity.** Main's positive-real-center orthogonality argument (SLN-COMPONENT §3) would then give automorphic multiplicity at least the class count. That is not rechecked here.

## 7. Reconciliation with the arbitrary-signature theorem

**Immediate on that theorem's locus** (arbitrary F and D_k, arbitrary signature, fixed actual ambient cusp):
- Lemma 2.1 and Theorem 2.2 are pure algebra.
- Theorem 2.3 needs only φ₀ and split-prime cancellation, both available there.
- Theorem 3.1(i) and (iii), and the algebraic parts of §5.1–5.4.
- Every statement is for the fixed actual cusp. Different ambient choices are not compared.

**Needs the same extra arithmetic as that theorem:**
- **Theorem 3.1(ii), E_k = X(Π_k) ≅ S_{β_k}.**
  - It uses the fixed-extension identities with the normalization lemma's Hecke twist λ_E. The twist need not be algebraic, but its γ-conjugation ratios are: both BC(P)⊗λ_E and its γ-conjugate are L-algebraic.
  - It also uses W1 partners over auxiliary fields, so it needs the algebraic-lift and descent clauses already used for existence.
  - In §6 a global linear lift exists, so this step is unconditional there.

**Needs additional inputs:**
- **Theorem 4.1 (strong):** S1 at all finite places, including v | ℓ, for the actual GL partners. The local criterion itself is unconditional algebra.
- **Inner forms:** the weak criterion holds on the density-one set of split places. The strong criterion at nonsplit places would also need the local self-twist groups to correspond under local Jacquet–Langlands. Twists commute with JL (Badulescu–Renard Prop. 18.2), but this step has not been checked here.

## 8. Status

| statement | status |
|---|---|
| Lemma 2.1, Theorem 2.2 (any coupled j, any permutation action) | proved; brute-force controls [1], [2] |
| Theorem 2.3 (exact weak cycle criterion) | proved given φ₀ |
| Theorem 3.1 (i), (iii): δ(S_β) = j_*E | proved |
| Theorem 3.1 (ii): E ≅ ∏X(Π_k) ≅ S_β | conditional on W1 (unconditional with a global linear lift) |
| Theorem 4.1 (local simultaneous / strong) | criterion proved; existence of strong φ₀ needs S1 |
| §5.1 adjoint, §5.2 Lie-irreducible, §5.3 prime-to-K | proved |
| §5.4 Sylow theorem and cyclic-decomposition strong equality | proved; exact tables, control [3] |
| §5.5 linked example | exact, control [4] |
| §6 3-primary (M₂₇×C₂², n = 108) and mixed (Q₈×M₂₇, n = 216) examples | weak counts proved, given a totally real M₂₇ field (Shafarevich); strong counts need locally cyclic L₀ (not exhibited) |
| rank-54 M₂₇×C₂ realization | **withdrawn**: obstructed by det r(c) = −1 (control [7]) |
| A_w = Ш¹_ω + δ(S_β) in general | **false** (main; §5.4, §5.5) |
| Ob_p = 0 for p ∤ \|K\| beyond semisimple H | **open**: the Ш¹ of C/j(Z(S)) can interfere; no counterexample known |
| explicit A_w when m_D is not power-compatible (cyclic Γ_* with m_{g²} ∤ ...) | **open**: Theorem 2.3 still computes it, but §5.4(a) uses m_g = o(g) |

## 9. Checks

`python3 checks/reverse_cycle_criterion.py` takes about 25 seconds. Sections can be run separately with arguments 1–7:

1. **[1]** Exhaustive cycle elimination for SL₂(𝔽₃) and SL₂(𝔽₅), including non-transitive permutations.
2. **[2]** Brute-force central symmetry in Ĥ = (SL₂(𝔽₃)² × C)/{(z, j(z)⁻¹)}, for five coupled, injective and non-injective j, with nontrivial Galois action on C.
3. **[3]** Regular CM-induced models: m_g = o(g), A_w, δ, and the Sylow theorem (the table in §5.4).
4. **[4]** Linked Q₈ coordinates, and main's SL₈/μ₄ recovered as K = μ₂ × 1.
5. **[5]** Diagonal intertwiners on cyclic decomposition groups, and the obstruction at D = Q₈.
6. **[6]** Rank of the translates of a generic CM weight (n/2 for Q₈, M₂₇×C₂, M₂₇×C₂², Q₈×C₉, Q₈×M₂₇).
7. **[7]** Regular permutation signs and the SL_n/μ_b lift test at complex conjugation: obstructed for M₂₇×C₂ (n = 54), fine for n = 108, 216, 72, 8.
