# Geometric liftability of Lie-irreducible projective parameters, and the cyclic-liftability hypothesis of the forward theorem

**Note on branch `review/claude-geometric-liftability`, based on `main` at `fb6c915` (30 December 2026).** This is an independent research note; it has not been reviewed. It examines hypothesis (ii) of [`FORWARD-WEIL-MENU.md`](FORWARD-WEIL-MENU.md), "cyclic potential geometric GL-liftability", which is the hypothesis β_k ∈ 𝒫_cyc(D_k) of [`split-sl-cyclic.md`](split-sl-cyclic.md). It asks whether this hypothesis can be removed, and whether the totally real restriction on the adjoint factors D_k can be dropped.

The exact controls are in [`checks/geometric_liftability_controls.py`](checks/geometric_liftability_controls.py) (pure Python, about 1 s).

## 0. Results

The mechanism has five layers:
1. continuous lifting;
2. finite ramification;
3. local p-adic Hodge theory at ℓ;
4. a global Hodge–Tate twist;
5. lifting after an extension.

Only layer 4 carries an obstruction, and it is governed by one invariant: the **central Hodge–Tate class**

  s(β) ∈ ((1/n)ℤ/ℤ)^{Hom(D, ℚ̄_ℓ)},

the image of the Hodge–Tate cocharacters of β in π₁(PGL_n) (§1).

| | statement | status |
|---|---|---|
| **A** | β lifts geometrically over D ⇔ s(β) is the reduction mod ℤ of a rational Weil infinity type of D. | **unconditional** (§4) |
| **B** | D totally real: β lifts after *some* finite extension ⇔ β lifts over DK for *every* imaginary quadratic K ⇔ 2s(β) is constant. For n odd these are equivalent to lifting over D itself. | **unconditional** (§5) |
| **C** | Arbitrary D: potential liftability ⇔ (P1) s + s∘c is constant mod ℤ, and (P2) s factors through Hom(D_♮), where D_♮ is the largest totally real or CM subfield. If D_♮ is CM, the lift exists over D itself. | **unconditional** (§6) |
| **E** | D totally real, β Lie-irreducible: if the central character of the monodromy representation has order ≤ 2, the hypothesis holds automatically, with lifts over every DK. If that order is 1, the lift exists over D itself (any D). | **unconditional new coverage** (§7) |
| **D** | β Lie-irreducible, any D: the pinned `gln` clauses `automorphic` and `compatible` (archimedean part), applied to **one** auxiliary representation W∘β over DK, imply (P1). Hence, for D totally real or CM, the hypothesis is automatic. For other D, (P2) also needs the pinned `AlgebraicFormsAreArithmetic.descent` clause. | **conditional on the forward theorem's own GL input** (§8) |
| sharp | For n ≥ 3 the condition cannot be removed unconditionally. Any geometric β with 2s non-constant (totally real D) has **no** geometric lift over any finite extension. Such a β would violate the pinned Hodge symmetry, so no example can be exhibited without refuting reciprocity. For n = 2 the condition is vacuous (Patrikis Thm 2.7.2 recovered). | §9 |
| forward | The forward theorem holds with hypothesis (ii) **deleted** when D_k is totally real or CM, given its pinned GL input. It extends to **CM** adjoint factors with lifts over D_k itself, and to mixed signature under (P2). The reverse theorem's totally-real infinity argument also extends to CM factors. Mixed signature is a genuine gap in the reverse direction. | §10 |

## 1. Notation; the central Hodge–Tate class

Let D be a number field and β: Γ_D → PGL_n(ℚ̄_ℓ) **geometric**: continuous, unramified almost everywhere, and de Rham at every v | ℓ, via any faithful representation.
- Fix ι: ℚ̄_ℓ ≅ ℂ. This identifies Hom(D, ℚ̄_ℓ) with Hom(D, ℂ), and complex conjugation acts by τ ↦ c∘τ.
- For τ: D → ℚ̄_ℓ, let μ_τ ∈ X_*(T_{PGL_n}) be the τ-labelled Hodge–Tate cocharacter, i.e. the Sen operator (Patrikis, Lemmas 2.2.4, 2.2.6). Choose an integral lift h(τ) ∈ ℤⁿ.

  **s_τ := (Σ_i h_i(τ))/n mod ℤ**

  is independent of the lift, since the lift is unique up to ℤ·(1, …, 1). It is the class of μ_τ in X_*(T_{PGL_n})/X_*(T_{SL_n}) = π₁(PGL_n) = ℤ/n.
- This is Patrikis's θ_{β,ι} (*Variations on a theorem of Tate*, [arXiv:1207.6724](https://arxiv.org/abs/1207.6724), Def. 3.2.3) for G = SL_n.

**Weil types.** A vector q ∈ ℚ^{Hom(D,ℂ)} is a *Weil type* if Nq is the infinity type of an algebraic (type A₀) Hecke character for some N ≥ 1. By Weil's unit criterion and the Weil–Artin descent (Patrikis, Lemmas 2.3.1 and 2.3.4):
- if the maximal CM subfield D_cm exists, q is a Weil type iff q factors through Hom(D_cm) and q + q∘c is constant;
- otherwise, which includes every D with a real place, q is a Weil type iff q is constant.

**The field D_♮.** It is the compositum of all totally real or CM subfields of D. This is the pinned `realOrCMPart`. D_♮ is totally real or CM, since composita of such fields are again such fields. It is totally real whenever D has a real place.

**Monodromy.** Let G be the Zariski closure of β(Γ_D) and G⁰ its identity component. Call β **Lie-irreducible** if the preimage G̃⁰ ⊂ GL_n acts irreducibly. Then:
- G⁰ is adjoint semisimple: the centre of G̃⁰ is scalar by Schur, and a projective centralizer of a connected irreducible group is trivial.
- V = ℚ̄_ℓⁿ is an irreducible representation of the simply connected cover G_sc of G⁰, with highest weight λ.
- Put **C(G⁰) := ⟨λ, P^∨⟩ mod ℤ = (1/e)ℤ/ℤ**, where e = order of λ in P/Q = order of the central character of V on Z(G_sc). Then e | n, because det V = 1 on G_sc.

**Lemma 1.1.** If β is Lie-irreducible, then s_τ ∈ C(G⁰) for every τ.

*Proof.*
- Sen's operator lies in Lie(G) ⊗ ℂ_ℓ = Lie(G⁰) ⊗ ℂ_ℓ.
- It has integral eigenvalues on every representation of PGL_n. Every G⁰-representation is a subquotient of one of these, so μ_τ ∈ X_*(T_{G⁰}) = P^∨.
- Write the weights of V as λ₀ + (integral combinations of roots). Then h_i = ⟨λ_i − λ₀, μ⟩ and Σ_i λ_i = 0, so s_τ = −⟨λ₀, μ_τ⟩ mod ℤ, and λ₀ ≡ λ mod Q. ∎

Control [1] computes |C(G⁰)| from Cartan matrices. Examples: PGL_n: n; PSp_{2m}: 2; SO_{2m+1} ⊂ PGL_{2m+1}: 1; G₂, F₄, E₈: 1; E₇(56): 2; E₆(27): 3; Spin₁₀ half-spin: 4; Sym^k of PGL₂: 2 for k odd, 1 for k even.

## 2. Primary sources: exact scope

All statements below were checked against the cited texts.

| source | exact statement used | scope |
|---|---|---|
| Tate (Serre 1977, Thm 4), reproved as Patrikis Thm 2.1.1 | H²(Γ_F, ℚ/ℤ) = 0 | any number field |
| Conrad, [*Lifting global representations with local properties*](https://math.stanford.edu/~conrad/papers/locchar.pdf), **Prop. 5.3** (= Patrikis Prop. 2.1.4) | central extension 1 → Z → H′ → H → 1 of affine finite-type groups with Z a **torus**, Γ = G_k or W_k: every representation ρ of Γ into H lifts | continuous lifting, no local conditions |
| Conrad **Lemma 5.2** | with F = ℚ_p coefficients: if f∘ρ′ is unramified almost everywhere, so is ρ′ | finite ramification of lifts is automatic |
| Conrad **Thm 1.4** | **finite** multiplicative-type kernel: lifts exist outside the Grunwald–Wang special case; part (3) controls P-properties only for finite Z | not needed for torus kernels |
| Conrad **Prop. 6.5** / **Cor. 6.7**; **Thm 6.2** (Wintenberger) | L/ℚ_p finite, Γ ∈ {I_L, G_L, W_L}, central torus kernel: a lift with P ∈ {HT, dR, st, cris} exists iff σ\|_{I_L} has a Hodge–Tate lift. Cor. 6.7 extends this to multiplicative type, given a lift. Thm 6.2 is for isogenies: HT ⇔ the 1-parameter subgroup lifts. | local |
| Patrikis **Cor. 3.2.12–3.2.13** | for a central torus quotient, every HT local representation has an HT lift; hence a lift with any basic p-adic Hodge property P | **no local obstruction** |
| Patrikis Lemma 2.3.15, Thm 2.3.13, **Cor. 2.3.16**, **Lemma 2.3.17** | n-th roots of ℓ-adic characters up to finite order; de Rham characters ↔ type A₀ (Serre). Characters with prescribed rational HTS weights exist iff the Weil-type conditions hold: Cor. 2.3.16 for totally imaginary F, Lemma 2.3.17 (parallel weights) for totally real F | rank one |
| Patrikis **Hyp. 3.2.4**, **Conj. 3.2.5**, Lemma 3.2.6 | Hodge–Tate symmetry for all irreducible r∘ρ: HT_τ depends only on τ\|F_cm, and HT_{τ∘c} = w − HT_τ. Conjecturally automatic. Lemma 3.2.6 derives it from automorphy plus Prop. 2.4.7, which assumes Hyp. 2.4.5 (Clozel's arithmeticity; known for regular π). | **conjectural** in general |
| Patrikis **Prop. 3.2.7**, **Thm 3.2.10** | totally imaginary F, central torus quotient, **assuming Hyp. 3.2.4**: a geometric lift exists | **conditional** |
| Patrikis **Cor. 3.2.8**, Rem. 3.2.9, Rem. 3.2.11(2) | totally real F: a lift exists iff θ_{ρ,ι} is independent of ι. The parity statement 2k ≡ w uses Hyp. 3.2.4. | the "independent of ι" part is unconditional |
| Patrikis **§3.3**: Cor. 3.3.2; Lemmas 3.3.3–3.3.5; **Cor. 3.3.6**; Props. 3.3.7–3.3.8 | assuming Fontaine–Mazur–Langlands (Conj. 1.2.1, Part 3): every geometric PGL_n-representation over a totally imaginary (3.3.2) or totally real (3.3.6) field is weakly automorphic. Cor. 3.3.6 uses a CM lift (cited internally as "Theorem 3.2.7", i.e. Prop. 3.2.7/Thm 3.2.10) and the purity 2k ≡ w. 3.3.3 is cyclic Hilbert 90 for Hecke characters; 3.3.4 is the CM quadratic type-A descent of ψ̂^{1−σ}; 3.3.5 shows self-twist characters do not cut out L/F. | **conditional on FML** |
| Patrikis **Thm 2.7.2**, Prop. 2.6.7(iii), Lemma 2.6.10 | totally real F: a geometric PGL₂-representation with no geometric lift lifts over **every** CM L/F (unconditional). Mixed-parity Hilbert forms give such representations, and non-CM mixed-parity forms exist over every totally real field. | n = 2 |
| pinned `gln` (`constantterm/gln` @ `9924a35`, `Reciprocity/AllWeights/.../AutomorphicToGalois/Statement.lean`) | `ReciprocityFor` has clauses `automorphic` (irreducible geometric ρ ↦ L-algebraic cusp with a.e. matching) and `compatible` (`IsCompatible`: a cyclotomic twist, a tempered unitary cusp, `MatchesAway`, `MatchesAbove`, `IsAlgebraicAtInfinity`, `MatchesWeights`). `Challenge.lean`'s `Cusp.parameterAtEmbedding` negates the integral part at the conjugate complex embedding. `AlgebraicFormsAreArithmetic` includes `descent` (parameters agree on embeddings agreeing on `realOrCMPart`). | all number fields |

## 3. The five layers

| layer | obstruction? | reference |
|---|---|---|
| 1. continuous lift Γ_D → GL_n(ℚ̄_ℓ) | **none** (central torus kernel) | Conrad 5.3; Tate |
| 2. finite ramification of the lift | **none** | Conrad 5.2 |
| 3. local de Rham lift at each v \| ℓ | **none** | Patrikis 3.2.12–3.2.13; Conrad 6.5 |
| 4. global twist making all local lifts de Rham at once | the class s(β) must be a Weil type mod ℤ (Theorem A) | Weil–Artin; §4 |
| 5. lift after a finite (equivalently cyclic, equivalently imaginary-quadratic) extension | conditions (P1) and (P2) of Theorem C | §§5–6 |

**Global Hodge symmetry** (Patrikis Hyp. 3.2.4) is a statement about *all* Hodge–Tate weights of *all* irreducible r∘β. Liftability needs only its shadow on the centre: the class conditions (P1) and (P2).

## 4. Theorem A (lifting criterion over D)

**Theorem A.** β lifts to a geometric ρ: Γ_D → GL_n(ℚ̄_ℓ) if and only if there is a Weil type q with q ≡ s(β) mod ℤ.

*Proof.*
1. **A lift with rational Sen weights.**
   - By Conrad 5.3 and 5.2, β has a continuous lift r that is unramified almost everywhere.
   - Write det r = χ₁ⁿχ₀ with χ₀ of finite order (Patrikis Lemma 2.3.15), and replace r by r ⊗ χ₁⁻¹. Now det r has finite order (Patrikis Lemma 3.2.2).
   - ad r is de Rham, so the Sen operator Θ_{r,τ} is semisimple with eigenvalues h_i(τ) + c_τ.
   - tr Θ_{r,τ} = (Sen weight of det r) = 0 gives c_τ = −s_τ, so the Sen weights of r at τ are h_i(τ) − s_τ.
2. **Hodge–Tate lifts are de Rham.**
   - Let r′ be any Hodge–Tate lift. By layer 3 there is a de Rham local lift r_v at each v | ℓ. Then r′|_{G_v} = r_v ⊗ ψ_v with ψ_v of integral Sen weight.
   - So ψ_v is Hodge–Tate, hence locally algebraic (Tate), hence potentially crystalline (Conrad, Prop. B.4). Therefore r′ is de Rham.
3. **Sufficiency.**
   - If q ≡ s is a Weil type, Patrikis Cor. 2.3.16 (totally imaginary D_cm case) or Lemma 2.3.17 together with 2.3.15 (constant case) gives a character χ: Γ_D → ℚ̄_ℓ^× with HTS weights q at every τ. (If needed, replace q by −q, which is also a Weil type.)
   - Then r ⊗ χ has integral, semisimple Sen weights, so it is Hodge–Tate, hence de Rham by step 2, and still finitely ramified.
4. **Necessity.**
   - If ρ is a geometric lift, det ρ is a geometric character with integral weights Σ_i h′_i(τ). By Serre (Patrikis Thm 2.3.13) it corresponds to a type A₀ character, so Σh′ is an infinity type.
   - Hence q := Σh′/n is a Weil type, and q ≡ s because h′(τ) lifts μ_τ. ∎

**Remark.** Over a totally real D this is Patrikis Cor. 3.2.8: a lift exists iff s is constant. Theorem A is the uniform version for all D, with no Hodge-symmetry hypothesis. Rational Weil types are characterized unconditionally, without Leopoldt: for rational q, Σ_τ q_τ log τ(u) = 0 says that ∏_τ τ(u)^{Nq_τ} is a root of unity.

## 5. Theorem B (totally real D; uniform auxiliary quadratic CM lifting)

**Theorem B.** Let D be totally real. The following are equivalent:
- (a) β lifts geometrically over some finite extension E/D;
- (b) β lifts geometrically over DK for **every** imaginary quadratic K;
- (c) **2s_τ is independent of τ** in (1/n)ℤ/ℤ.

β lifts over D itself iff s is constant. For **n odd**, (a)–(c) are equivalent to lifting over D.

If β is Lie-irreducible, every lift in (b) is absolutely irreducible. Since K is arbitrary, **any finite set of split places can be prescribed**, with no excluded fields.

*Proof.*
- **(c) ⇒ (b).** DK is CM. Its embeddings come in pairs {τ′, cτ′} over each τ ∈ Hom(D), and s(τ′) = s(cτ′) = s_τ. Choose w ∈ ℚ lifting the common value of 2s_τ, and lifts x_{τ′} ≡ s_τ on a CM type. Set q(cτ′) = w − x_{τ′} ≡ s_τ. Then q is a Weil type, and Theorem A applies.
- **(b) ⇒ (a)** is trivial.
- **(a) ⇒ (c)** is Theorem C(i) below: for D totally real, c∘τ restricts to τ, so (P1) reads 2s ≡ const.
- **Lifting over D.** Theorem A with constant Weil types.
- **Odd n.** 2 is invertible mod n, so 2s constant ⇔ s constant.
- **Irreducibility.** It follows from Lie-irreducibility. ∎

Hence the split-sl-cyclic condition 𝒫_cyc ("a geometric lift over *some* cyclic extension") is exactly **(c)**, and when it holds the lifts exist over *all* quadratic CM DK. Control [2] checks the class combinatorics exhaustively for n ≤ 6 and d ≤ 3. The analytic input is Theorem A.

## 6. Theorem C (arbitrary D: CM and mixed signature)

**Theorem C.** Let D be any number field. Then β lifts geometrically over some finite extension iff:
- **(P1)** s_τ + s_{c∘τ} is independent of τ mod ℤ; and
- **(P2)** s mod ℤ factors through Hom(D_♮).

Moreover:
- (i) the conditions are necessary for lifting over any E ⊇ D;
- (ii) if D_♮ is totally real, the lift exists over DK for every imaginary quadratic K;
- (iii) if D_♮ is CM (so D is totally imaginary and D_cm = D_♮), the lift exists over D itself.

*Proof.*
- **(i).** Suppose a lift exists over E. Pass to the Galois closure Ẽ of E over ℚ; restriction preserves geometric lifts, and Weil types pull back. Identify Hom(Ẽ, ℂ) with Gal(Ẽ/ℚ) by a base embedding.
  - **(P2).** The function g ↦ q(g) mod ℤ is right-invariant under H₁ = Gal(Ẽ/D), since it equals s∘res. By Weil–Artin it is also right-invariant under H₂ = Gal(Ẽ/Ẽ_cm). So it is invariant under ⟨H₁, H₂⟩ = Gal(Ẽ/(D ∩ Ẽ_cm)), and s factors through Hom(D ∩ Ẽ_cm). Finally D ∩ Ẽ_cm ⊆ D_♮, because a subfield of a CM field is totally real or CM.
  - **(P1).** This follows from q + q∘c = w, since (c∘τ_Ẽ)|_D = c∘(τ_Ẽ|_D).
- **(ii) and (iii).** Pull back a Weil type built on D_♮K (case ii) or on D_♮ (case iii), exactly as in §5.
  - In case (ii), D_♮ is totally real, so s(cτ) = s(τ) and (P1) gives 2s_♮ ≡ const.
  - In case (iii), choose the lifts on a CM type and set q∘c = w − q. ∎

**The mixed cubic shows (P2) is genuine** (control [3]). Take D = ℚ(2^{1/3}), so D_♮ = ℚ, with Galois closure of group S₃ and Ẽ_cm = ℚ(ζ₃). Brute force over Weil types on the Galois closure (control [3]; the necessity proof shows larger fields give nothing more) finds exactly the constant classes, for n = 2, 3, 4, 6. The class s = (0 | ½, ½) (real place | complex pair) satisfies (P1) but has no lift over any finite extension.

## 7. Theorem E (unconditional new coverage)

**Theorem E.** Let β be Lie-irreducible.
- (i) If C(G⁰) = 0, i.e. the central character of V is trivial, then β lifts geometrically over D itself, for **any** number field D.
- (ii) If D is totally real and 2·C(G⁰) = 0, i.e. the central character has order ≤ 2, then β lifts over DK for **every** imaginary quadratic K.

*Proof.*
- (i) By Lemma 1.1, s ≡ 0, so q = 0 works in Theorem A.
- (ii) By Lemma 1.1, 2s ≡ 0 is constant, so Theorem B applies. ∎

Covered unconditionally, i.e. with hypothesis (ii) of the forward theorem deleted (control [1]):

| monodromy type (G⁰, V) | \|C(G⁰)\| | conclusion |
|---|---|---|
| SO_{2m+1} ⊂ PGL_{2m+1}, G₂ (7), F₄ (26), E₈ (248), PGL_k via adjoint, Sym^{2j} PGL₂ | 1 | lift over D |
| PGL₂ (n = 2: recovers Patrikis Thm 2.7.2), Sym^{2j+1} PGL₂, PSp_{2m}, PSO_{2m} (standard), Spin_{2m+1} spin, D₄ half-spin, E₇ (56), PGL₄ via ∧² (= SO₆) | 2 | lift over every DK |
| PGL_n (n ≥ 3, standard), E₆ (27), half-spin of Spin_{4j+2} | ≥ 3 | conditional (§8) |

Tensor products of the above have class group generated by the factor classes, so products of order-≤ 2 factors are covered too.

## 8. Theorem D (removal from the forward theorem's own GL input)

Let **W := V^{⟨n⟩} ⊗ det⁻¹**, where V^{⟨n⟩} ⊂ Symⁿ V is the Cartan component of highest weight nλ for G̃⁰.
- W is irreducible for G⁰.
- W is G-stable: V^{⟨n⟩} has multiplicity one, and conjugation by G̃ preserves its type because V^g ≅ V.
- W is trivial on scalars, so ρ_W := W∘β is a linear representation of Γ_D.
- It is geometric, since β is, and absolutely irreducible on every finite-index subgroup, since β is Lie-irreducible.
- Its extreme τ-labelled weights are **n·h_max(τ) − Σh(τ)** and **n·h_min(τ) − Σh(τ)** (control [4]).

**Theorem D.** Let β be Lie-irreducible, D any number field, and E = DK for an imaginary quadratic K. Assume, for the single representation ρ_W|_{Γ_E}:
- the pinned `gln` clause `automorphic`;
- the archimedean part of `compatible`: `IsAlgebraicAtInfinity.exponents` and `MatchesWeights`.

Then (P1) holds. If D is totally real or CM, (P2) is vacuous (D = D_♮), so β lifts over DK for every K (D totally real) or over D (D CM).

For **arbitrary** D, adding the pinned `AlgebraicFormsAreArithmetic.descent` for the cusp attached to ρ_W gives (P2) as well. That clause is Patrikis Hyp. 2.4.5/Prop. 2.4.7, which is known for **regular** cusps (Clozel), but ρ_W is not regular.

*Proof.*
1. **Hodge symmetry from the pinned clauses.**
   - `MatchesWeights` gives parameterAtEmbedding(φ) = {(w − 2a, 0) : a ∈ HT_φ(ρ′_W)} for every φ: E → ℂ, where ρ′_W is the cyclotomic twist.
   - By the definition of `Cusp.parameterAtEmbedding`, the parameter at c∘φ is the parameter at φ with the integral part negated.
   - Hence HT_{c∘φ} = w − HT_φ for ρ′_W, and so (shift by m) for ρ_W. This is Patrikis's Lemma 3.2.6 mechanism, now from the pinned statement itself.
2. **Restriction to D.** HT_{τ_E}(ρ_W|_{Γ_E}) = HT_{τ_E|_D}(ρ_W), and (c∘τ_E)|_D = c∘(τ_E|_D) for any D. (For D totally real, this is τ_E|_D.)
3. **Comparing extremes.** Apply HT_{c∘φ} = w − HT_φ to the largest and smallest weights:

   n·h_max(cτ) − Σh(cτ) = w − n·h_min(τ) + Σh(τ).

   Hence Σh(τ) + Σh(cτ) ≡ −w mod n, i.e. **s_τ + s_{cτ} ≡ −w/n mod ℤ**, which is (P1).
4. **(P2) for arbitrary D.**
   - Let M be the largest totally real or CM subfield of E. Via `MatchesWeights`, `descent` makes HT_{τ_E}(ρ_W), and hence n·h_max − Σh mod n, depend only on τ_E|_M.
   - So s∘res is right-invariant under both Gal(Ẽ/D) and Gal(Ẽ/M).
   - The orbit argument of Theorem C(i) then factors s through Hom(D ∩ M) ⊆ Hom(D_♮). ∎

So the hypothesis is **not an independent arithmetic input** once the classical GL input is taken in its pinned form including the archimedean compatibility clauses. It is needed only for the one representation W∘β_k over the same kind of auxiliary field D_kA the forward theorem already uses. If the GL input is taken in the weaker form of split-sl-cyclic's inputs 1–3 (Satake matching only), Theorem D is unavailable, and the hypothesis must be replaced by condition (c) of Theorem B.

## 9. The sharp obstruction and examples

1. **Mixed parity, n = 2 (explicit, unconditional).**
   - Let D be real quadratic and π a non-CM mixed-parity Hilbert eigenform of weight (k₁, k₂), k₁ ≢ k₂ mod 2. These exist by Patrikis Lemma 2.6.10.
   - Patrikis Prop. 2.6.7(iii) gives a geometric β_π: Γ_D → PGL₂. Alternatively, Ad⁰(π) is regular, self-dual and L-algebraic, so it has a Galois representation.
   - Its class is s_τ = (k_τ − 1)/2 mod ℤ, which is non-constant. So β_π has no geometric lift over D (Theorem A), but lifts over DK for **every** imaginary quadratic K (Theorem B, since 2s ≡ 0).
   - It is Lie-irreducible for non-CM π.
2. **No local obstruction exists.** For any v | ℓ and any classes (s_τ)_{τ|v} ∈ ℤ/n there is a crystalline local projective representation with those classes, e.g. a direct sum of crystalline characters with the corresponding labelled weights. Every local lifting problem is solvable (layer 3). So the obstruction is purely global.
3. **The sharp global obstruction, n ≥ 3.**
   - Let D = ℚ(√5), n = 3, and fix the class pattern s = (0, ⅓). Any geometric β: Γ_D → PGL₃ with this class has **no geometric lift over any finite extension** of D (Theorem C(i)).
   - If such a β were Lie-irreducible with G⁰ = PGL₃, then W∘β|_{Γ_{DK}} would be an irreducible geometric representation violating the pinned Hodge symmetry (Theorem D). So it would contradict the pinned reciprocity statement and Patrikis's Conj. 3.2.5.
   - The same applies to E₆ (27) and Spin₁₀ half-spin monodromy with non-constant 2s.
   - **Hence:** hypothesis (ii) cannot be removed unconditionally for n ≥ 3. The residual condition is exactly the central-class shadow of Hodge symmetry. No explicit counterexample can exist unless Fontaine–Mazur–Langlands fails, and none is known.
4. **Mixed signature.** (P1) without (P2) is not enough (§6, control [3]). In the forward direction, (P2) follows from the pinned `descent` clause applied to ρ_W. Without it, mixed-signature factors with non-constant classes are a genuine boundary.

## 10. Consequences for the forward theorem, CM and mixed-signature factors, and the reverse direction

1. **Revised forward locus.** In [`FORWARD-WEIL-MENU.md`](FORWARD-WEIL-MENU.md) §1, replace "β_k ∈ 𝒫_cyc(D_k)" by condition **(c)** of Theorem B for totally real D_k (or (P1)+(P2) in general). This condition is:
   - automatic when |C(G⁰_k)| ≤ 2 (Theorem E);
   - automatic on the whole Lie-irreducible locus for totally real or CM D_k, under the pinned GL input applied to W∘β_k|_{Γ_{D_kA}} (Theorem D).

   The lifts r_{k,A} then exist for **every** admissible A, not merely all but finitely many. Joint independence and self-twist exclusions are still needed by the patching.
2. **Field-agnostic steps.** The forward argument never uses total reality of D_k beyond the lifting step:
   - split-sl-cyclic §§2–4 work over any number field ("the argument works over arbitrary F", §3.1);
   - Badulescu–Henniart cuspidality and Jacquet–Shalika hold over any number field;
   - the Weil-group gluing and torus reciprocity (Langlands 1997) are general;
   - the finite menu is general: η ∈ {1, ε_{D_kA/D_k}}.

   Hence:
   - **CM D_k: the forward theorem extends.** The lift exists over D_k itself (Theorem C(iii)), and over every D_kA. GL input is still needed over the CM fields D_kA. Hypothesis (ii) is automatic under the pinned GL input (Theorem D).
   - **Mixed-signature D_k: the forward theorem extends under (P2)**, with GL input over the non-CM fields D_kA. The pinned statement covers all number fields, and (P2) follows from the pinned `descent` clause for W∘β_k.
   - A non-totally-real base field F needs only quadratic auxiliary fields A = FK.
3. **Reverse direction** ([`THREE-CM-PATCHING.md`](THREE-CM-PATCHING.md) §8). The "totally-real infinity argument" consists of Badulescu–Renard at real places and the CM twist.
   - **For CM D_k it extends.**
     - Badulescu–Renard Thm 8.2 covers GL(n, ℂ): their G_n = GL(n, A) for A = ℝ, ℂ, ℍ.
     - A complementary pair ν^{±α}δ shifts both labels by ±α, so integral differences again force temperedness.
     - The exponents at a complex place are (k_j/2 + it, −k_j/2 + it), with t constant across j and across places (central character and units). So z^{−p₁}z̄^{−q₁} is a legitimate twist finite on units, and Π_k ⊗ α is L-algebraic over D_k itself.
   - **For mixed D_k it does not extend.** The twist exists iff the exponent class satisfies the automorphic analogue of (P2). (P1) is automatic at both real and complex places (2c ≡ 2it). No available statement supplies (P2) for the non-L-algebraic Π_k: the descent clause applies only to L-algebraic cusps.

## 11. Status

| item | status |
|---|---|
| continuous lift, finite ramification, no local de Rham obstruction | **theorems** (Conrad 5.3, 5.2, 6.5; Patrikis 3.2.12–13) |
| Theorem A (criterion, any D) | **proved** |
| Theorem B: 𝒫_cyc ⇔ 2s constant ⇔ lift over every DK; odd n ⇔ lift over D | **proved** |
| Theorem C (CM / mixed): (P1) + (P2) | **proved**; (P2) genuine (control [3]) |
| Theorem E: central character of order ≤ 2 ⇒ unconditional | **proved**; new unconditional coverage |
| Theorem D: hypothesis (ii) is implied by pinned `automorphic` + archimedean `compatible` for W∘β (D totally real/CM) | **proved**, conditional on that input |
| mixed D: (P2) from pinned `descent` | **proved**, conditional on that clause |
| unconditional removal for n ≥ 3 | **not possible** with current tools; the obstruction is exactly central-class Hodge symmetry |
| forward theorem for CM D_k; for mixed D_k under (P2) | **extends** |
| reverse theorem for CM D_k | **extends**; mixed D_k is a genuine gap |
