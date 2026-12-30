# Reverse type-A existence without Lie-irreducibility

> **Update (same branch).** The question left open in §§5 and 7, whether A_w = Ш¹_ω + δ(S_β), has a negative answer. The locally cyclic CM Q₈ example on SL₈/μ₄ in main's `SLN-COMPONENT-AMBIGUITY.md` §§1–3 already refutes it. The exact cycle criterion, the three conjugacy levels, the rank-uniform results and new 3-primary and mixed examples are in [`REVERSE-AMBIGUITY-CYCLE-CRITERION.md`](REVERSE-AMBIGUITY-CYCLE-CRITERION.md). The multiplicity and fibre closure over all ambient orbits is in [`REVERSE-TYPE-A-CLOSURE.md`](REVERSE-TYPE-A-CLOSURE.md).

**Status: proposal, not independently reviewed (30 December).** Branch `review/claude-reverse-imprimitive`, based on `main` at [`b6284e3`](https://github.com/jawest/langlands-atg/tree/b6284e364a3c3067959a567b6fa3c52f98d836cb). The note works from [`THREE-CM-PATCHING.md` §§6–9](https://github.com/jawest/langlands-atg/blob/b6284e364a3c3067959a567b6fa3c52f98d836cb/research/reductive-reciprocity/THREE-CM-PATCHING.md#6-stronger-existence-proof-finite-menu-of-central-twists-no-twisted-trace-comparison) and [`split-sl-cyclic.md` §§2.4, 4.4](https://github.com/jawest/langlands-atg/blob/b6284e364a3c3067959a567b6fa3c52f98d836cb/research/reductive-reciprocity/split-sl-cyclic.md#24-the-inverse-construction). It is a paper argument under the stated inputs. [Exact finite controls](checks/reverse_imprimitive.py) test its algebra; they are not Lean verification. The forward direction ([`FORWARD-WEIL-MENU.md`](https://github.com/jawest/langlands-atg/blob/d5ff90e/research/reductive-reciprocity/FORWARD-WEIL-MENU.md) and referee §18) is not touched.

## 0. Answers

1. **Yes, the split-SL cyclic inverse gives the common β directly.** This works for every ambient partner, with no monodromy hypothesis.
   - Apply the fixed-extension inverse of split-sl-cyclic §2.4 over one admissible auxiliary field D_kA. Its output β_k is independent of A (§2.2).
   - The independence proof uses only W1, Brauer–Nesbitt, Clifford and Schur on one compositum. It needs no Galois-to-automorphic reciprocity, no Clozel–Rajan descent, and no trivial centralizer.
   - Absolute projective irreducibility is automatic, because W1 produces irreducible partners.
   - Nonabelian Shapiro assembles a global adjoint parameter β. Every upstairs φ_A is Ĥ-conjugate to one with ad φ_A = β|Γ_A literally (§2.3).
2. **Reverse existence holds on the whole fixed-ambient setting** (Theorem 4.1).
   - This covers density-one matching under W1, and matching at every finite place, including v | ℓ and N, under S1.
   - Hypothesis (L) of THREE-CM is dropped. So are its two-stage ordering and the triangular normalization of §7.
   - The only trace input left is split-prime nonvanishing after killing the component group. That holds for any projective monodromy (Lemma 4.2).
3. **Admissibility is exact** (Proposition 3.1). Let S_{β_k} be the projective centralizer and X(Π_k) the self-twist group. Then:
   - X(Π_k) ≅ S_{β_k} via commutator characters, and these characters factor through the component group.
   - BC_{D_kA/D_k}(Π_k) is cuspidal iff the quadratic character of D_kA/D_k lies outside X(Π_k).
   - So every A disjoint from the component field is admissible.
4. **The old exact ambiguity formula is false off the Lie-irreducible locus.**
   - The correct statement is Theorem 5.1: the weak ambiguity on the fixed projective locus is a torsor under A_w(β)/δ(S_β). Here A_w(β) is an element-conjugacy group and δ is the connecting map from the finite projective centralizer.
   - One always has Ш¹_ω(G,C) + δ(S_β) ⊆ A_w(β), with equality and S_β = 1 on (L).
   - §6.2 gives an even Q₈ example over ℚ with Ш¹_ω(G,C) = ℤ/2 but only **one** parameter: the nonzero Ш¹_ω class is δ of a centralizer element.
5. **Genuine gaps** (§7). These are:
   - computing A_w(β) in general: whether it can exceed Ш¹_ω + δ(S_β) is open;
   - the analogous strong ambiguity;
   - the fact that off the fixed projective locus even β is not determined by Satake data.

   Existence has no new gap beyond W1 and S1. W1 must be used in its pinned cofinite form (§1).

## 1. Setting and inputs

Use the setting of THREE-CM §§6–9 without (L).
- F is totally real.
- H is connected reductive with H_ad ≅ ∏_k Res_{D_k/F} PGL_{n_k}, each D_k totally real.
- C = Z(Ĥ) and G = Gal(F_H/F) are arbitrary.
- π_H is cuspidal and L-algebraic.
- The ambient cusp Π_amb = (⊠_k Π_k) ⊠ ω on M × Q₁ is fixed via Labesse–Schwermer (THREE-CM §8.1).

An auxiliary field is A = FK with K imaginary quadratic. Write B_{k,A} = BC_{D_kA/D_k}(Π_k). The archimedean twist α_{k,A} of THREE-CM §8.3 makes B_{k,A} ⊗ α_{k,A} L-algebraic. This uses W2, now a theorem by §9.2, and no monodromy hypothesis.

A is **admissible** if every B_{k,A} is cuspidal.

- **W1** (pinned [`ReciprocityFor.galois`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Statement.lean#L13-L52)). Each L-algebraic cuspidal B_{k,A} ⊗ α_{k,A} has an absolutely irreducible geometric partner r_{k,A} of Γ_{D_kA}. Frobenius matching holds at all but **finitely many** places. The pinned `Matches` is cofinite.
  - The cofinite form matters for restrictions of scalars. A place v of F split in A can have places of D_kA above it of every residue degree. Matching only at places of density one over D_kA would say nothing about the residue-degree ≥ 2 places. Those lie over a positive density of v when D_k ≠ F.
- **S1.** Full Weil–Deligne compatibility of r_{k,A}, including N, at every finite place. Places above ℓ use the potentially semistable comparison.
- Rank-one reciprocity and torus reciprocity, with full local WD at ℓ by THREE-CM §9.1.

Only the automorphic-to-Galois half of GL reciprocity is used. In particular the Galois-to-automorphic half assumed in split-sl-cyclic §1 is **not** used below.

## 2. The common projective parameter

Fix k and drop it from the notation. So D = D_k, Π = Π_k, n = n_k, and for admissible A write E = DA, r_A = r_{k,A} and α_A = α_{k,A}.

### 2.1 The fixed-field inverse

Let γ ∈ Γ_D. The character α_A^γ/α_A of E is algebraic: B ⊗ α_A and its γ-conjugate B ⊗ α_A^γ are both L-algebraic, since B^γ ≅ B. Let δ_{A,γ} be its Galois avatar. The convention is split-sl-cyclic §1, under which the avatar of μ^σ is the s-conjugate of the avatar of μ.

The representations x ↦ r_A(γxγ⁻¹) and δ_{A,γ} ⊗ r_A of Γ_E have equal characteristic polynomials at almost all places. Both are irreducible, so by Brauer–Nesbitt there is a matrix T_{A,γ}, unique up to scalar by Schur, with

  r_A(γxγ⁻¹) = δ_{A,γ}(x) · T_{A,γ} r_A(x) T_{A,γ}⁻¹  for all x ∈ Γ_E.  (2.1)

- For γ ∈ Γ_E one has δ_{A,γ} = 1, and T = r_A(γ) works.
- The algebraic characters satisfy the cocycle identity δ_{A,γγ'}(x) = δ_{A,γ}(γ'xγ'⁻¹)·δ_{A,γ'}(x), already at the automorphic level, and rank-one reciprocity respects products and conjugation. Hence T_{A,γ}T_{A,γ'} satisfies (2.1) for γγ'.

So β^{(A)}(γ) := [T_{A,γ}] is a homomorphism Γ_D → PGL_n extending q r_A.
- It is continuous, being determined on an open subgroup and one coset.
- It is geometric: de Rham descends through finite extensions, applied to Ad.
- It is absolutely projectively irreducible, because this already holds on Γ_E.

This is split-sl-cyclic §2.4, written for all γ at once.

### 2.2 Coherence across auxiliary fields

**Lemma 2.2.** Let A, A' be admissible, and put L = DAA'. Suppose r_A|Γ_L is irreducible. Then β^{(A)} and β^{(A')} are PGL_n-conjugate.

*Proof.*
1. **A literal ratio on L.** The ratio of the norm pullbacks of α_{A'} and α_A to L is algebraic (THREE-CM §7.1); let ξ be its avatar. Unramified base change gives r_{A'}|Γ_L and (r_A|Γ_L) ⊗ ξ equal characteristic polynomials at almost all places of L. Both are semisimple by Clifford, so Brauer–Nesbitt makes them conjugate. Conjugate β^{(A')} so that r_{A'}|Γ_L = (r_A|Γ_L) ⊗ ξ **literally**. ξ is the character fixed by the automorphic data, not one chosen modulo self-twists of r_A|Γ_L.
2. **Compare the intertwiners.** For γ ∈ Γ_D, restrict (2.1) for A and A' to Γ_L. The restrictions of δ_{A,γ} and δ_{A',γ} are the avatars of α_{A,L}^γ/α_{A,L} and α_{A',L}^γ/α_{A',L}. Substituting r_{A'} = r_A ⊗ ξ, the characters cancel exactly:

     δ_{A,γ} ξ^γ / (δ_{A',γ} ξ) = 1  on Γ_L.

   Hence T_{A,γ}⁻¹T_{A',γ} commutes with r_A(Γ_L). By Schur it is scalar, so β^{(A)}(γ) = β^{(A')}(γ) for every γ. ∎

**Corollary 2.3.**
- β_k := β^{(A)} is independent of A up to conjugacy.
- q r_{k,A} ≅ β_k|Γ_{D_kA} for **every** admissible A.

*Proof.* Given admissible A₀ and A₁, choose an admissible A' so that r_{A₀} and r_{A₁} stay irreducible on Γ_{DA₀A'} and Γ_{DA₁A'}. Restriction to an index-two subgroup is reducible only for the corresponding quadratic self-twist (Clifford), and r has finitely many self-twists. So only finitely many A' are excluded. Apply Lemma 2.2 twice. ∎

If one also assumes the full split-SL bijection, β_k is the inverse image of [Π_k] there. Nothing below needs this.

**Remark (coherence with finite projective centralizers).**
- Let S_E be the centralizer of β(Γ_E). The extensions of β|Γ_E to Γ_D form a torsor under H¹(Gal(E/D), S_E) (split-sl-cyclic §2.5).
- Off (L), S_E is finite but can be nontrivial, so the projective restriction does **not** determine β. The exact characters δ_{A,γ} select one extension for each A, and Lemma 2.2 shows these selections cohere.
- Control [4] gives a dihedral model with two extension data over E₀. The wrong one is a homomorphism that agrees on E₀, but it is not conjugate to β, even after restriction to a second field E₁.
- THREE-CM §7.2 instead asserts that the conjugator on a triple intersection is trivial. That step fails as soon as S_β ≠ 1. The conclusion still follows when the triple-intersection image has the same Zariski closure as the pairwise image. In stage 1 this can fail, because A₁ may meet the not-yet-known component field. The present route avoids §7 entirely.

### 2.3 Assembly over F and literal normalization

Let Σ_k = Γ_F/Γ_{D_k}. Then Ĥ_ad = ∏_k PGL_{n_k}^{Σ_k} with the permutation (pinned) action. So Ĥ_ad is the induced Γ_F-group of PGL_{n_k}, and β denotes the L-parameter Γ_F → ^L H_ad induced from (β_k) with fixed coset representatives.

For an auxiliary A one has A ⊄ D_k, since A has complex places. So Γ_A acts transitively on Σ_k with stabilizer Γ_{D_kA}, and the restriction of the induced group to Γ_A is induced from Γ_{D_kA}.

Nonabelian Shapiro (Serre, *Galois cohomology* I §5.8) identifies H¹(Γ_A, Ind PGL) with Hom(Γ_{D_kA}, PGL)/conjugacy, by evaluating at the base coordinate. Apply it to the upstairs φ_A of THREE-CM §8.4:
- ad φ_A and β|Γ_A have base coordinates q r_{k,A} and β_k|Γ_{D_kA};
- these are conjugate by Corollary 2.3, so ad φ_A and β|Γ_A are Ĥ_ad-conjugate.

Lift the conjugator to Ĥ, using the surjection on ℚ̄_ℓ-points, and conjugate φ_A. This preserves all local conjugacy classes, the torus landing and the geometric properties. Now

  **ad φ_A = β|Γ_A literally, for every admissible A.**

The same Shapiro identification on H⁰ gives the global projective centralizer:

  S_β := Z_{Ĥ_ad}(β) = ∏_k S_{β_k},  S_{β_k} = Z_{PGL_{n_k}}(β_k(Γ_{D_k})).

## 3. Exact admissibility and centralizers

For y ∈ S_{β_k} and γ ∈ Γ_{D_k}, define η_y(γ) as the scalar with ỹ T̃ ỹ⁻¹ = η_y(γ) T̃, where ỹ and T̃ are linear lifts of y and β_k(γ). Let F_{0,k} be the component field of β_k, i.e. the fixed field of β_k⁻¹ of the identity component G_{β_k}°.

**Proposition 3.1.**
- (a) y ↦ η_y is an injective homomorphism S_{β_k} → Hom(Γ_{D_k}, μ_{n_k}). In particular S_{β_k} is finite and abelian.
- (b) Every η_y is trivial on Γ_{F_{0,k}}.
- (c) X(Π_k) := {η : Π_k ⊗ η ≅ Π_k} = {η_y : y ∈ S_{β_k}}, via class field theory.
- (d) B_{k,A} is cuspidal iff the quadratic character η_A of D_kA/D_k is not in X(Π_k).
  - In particular, every A with D_kA ∩ F_{0,k} = D_k is admissible.
  - The inadmissible A are among the CM quadratic subextensions of F_{0,k}/D_k.
- (e) On (L), S_{β_k} = 1 and every A is admissible.

*Proof.*
- **(a)** η_y is well defined and multiplicative in both variables. Let A be admissible. If η_y = 1, then ỹ commutes with r_A(Γ_{D_kA}) after normalization, so it is scalar.
- **(b)** y centralizes the Zariski closure G = G_{β_k}. So x ↦ [ỹ, x̃] is an algebraic character of the connected preimage of G°, with values in μ_n. Such a character is trivial.
- **(c), ⊆.** Suppose Π ⊗ η ≅ Π. Fix admissible A₀ and put E₀ = DA₀. Then B_{A₀} ≅ B_{A₀} ⊗ η_{E₀}, so W1 and Brauer–Nesbitt give Y with Y r_{A₀} Y⁻¹ = η r_{A₀}.
  - Since η is a character of Γ_D, the conjugate Y T_{A₀,γ} Y⁻¹ satisfies (2.1). So it is proportional to T_{A₀,γ}, which gives qY ∈ S_β with η_{qY} ∈ {η, η η_{A₀}}.
  - Repeat with A₁ to get y₁ with η_{y₁} ∈ {η, η η_{A₁}}.
  - If η ∉ image, then η_{A₀} η_{A₁} = η_{qY} η_{y₁}⁻¹ lies in the image. By (b) it is then trivial on Γ_{F_{0,k}}. Choosing A₀, A₁ admissible and jointly disjoint from F_{0,k} (a cofinite condition) makes this impossible.
- **(c), ⊇.** Let y ∈ S_β. Then r_{A₀} ⊗ η_y ≅ r_{A₀}, so B_{A₀} ⊗ η_y ≅ B_{A₀} by cofinite matching and strong multiplicity one.
  - Badulescu–Henniart Theorem E then gives Π ⊗ η_y ∈ {Π, Π ⊗ η_{A₀}}, and likewise for A₁.
  - If Π ⊗ η_y ≇ Π, then Π ≅ Π ⊗ η_{A₀} η_{A₁}. By ⊆ and (b) that contradicts the choice of A₀, A₁.
- **(d)** This is the quadratic cuspidality criterion (Badulescu–Henniart Theorem E(a)), together with (b) and (c).
- **(e)** On (L), S_β centralizes G°. The argument of (b) applied to G° makes every commutator character trivial there, and Schur on the irreducible preimage of G° forces y = 1. ∎

Two consequences are worth recording:
- **(L) is not characterized by "every A admissible".** For monomial Ind_M^F χ with M/F cyclic cubic, S = μ₃ and the self-twists are cubic. So every quadratic A is admissible, although G° is a reducible torus (control [1]).
- **The admissible supply is infinite, and needs no exclusions.** Once F_* (§4) is fixed, any A disjoint from it is admissible.

## 4. Existence on the larger locus

**Theorem 4.1.** Assume the setting of §1 and W1, with no monodromy hypothesis.
1. **Weak existence.** There is a geometric φ: Γ_F → ^L H(ℚ̄_ℓ) with ad φ ∼ β, matching π_H at a set of finite places of natural and Dirichlet density one. For every auxiliary E disjoint from F_* below, φ_E extends to Γ_F up to C-twist and C-conjugacy.
2. **Strong existence.** Under S1 there is such a φ matching π_H at **every finite place**, including v | ℓ, with the monodromy operator. Matching is in the restriction-defined sense of THREE-CM §§4, 6.3, and places above ℓ use §9.1.
3. **Archimedean places.** Nothing is claimed at archimedean places beyond L-algebraicity.

**Lemma 4.2 (split-prime nonvanishing for arbitrary monodromy).** Let r: Γ_L → GL_n be continuous, and suppose the Zariski closure of q r(Γ_L) is connected. Then:
- every component of the Zariski closure Z of r(Γ_L) has the form λ·Z° with λ scalar;
- the trace vanishes identically on no component;
- tr r(Frob_w) ≠ 0 outside a set of density zero.

The same holds simultaneously for finitely many such r.

*Proof.*
1. q(Z°) is closed and of finite index in the connected group q(Z). So q(Z°) = q(Z), and each component is zZ° with z ∈ Z° times a scalar.
2. λ Z° contains λ·I, whose trace nλ is nonzero.
3. For finitely many r, a component of the joint closure projects onto a component of each coordinate closure. A union of proper closed subsets contains no irreducible component.
4. Serre's Chebotarev theorem (IHÉS 54, Thm 10) gives density zero. ∎

The cycle-trace lemma is not used. Its hypothesis fails here: control [2] exhibits components of T⋊W on which the trace vanishes identically, namely those of fixed-point-free w. That is why twisted central cancellation, and hence the old ambiguity proof, breaks.

*Proof of Theorem 4.1.*
1. **Fix F_*.** Let F_* be the Galois closure over F of F_H, the D_k and the component fields F_{0,k}. This is possible **before** any auxiliary field is chosen, because β comes from §2 and not from gluing. So the two-stage ordering of THREE-CM §7.2 is unnecessary.
2. **Choose the auxiliary fields.** Pick E₁, E₂, E₃, … jointly independent over F_*, with the finite splitting conditions required below. They are automatically admissible by Proposition 3.1(d). By §2.3, ad φ_{E_j} = β|Γ_{E_j} literally.
3. **Split-prime cancellation.** On Γ_{F_*E_iE_j}, every coordinate of every φ_{E_j} is a conjugate of some r_{k,E_j} restricted to Γ_{F_*E_iE_j}. Its projective image lies in G°_{β_k} and is Zariski dense there. Lemma 4.2 gives simultaneous trace nonvanishing at density-one degree-one primes. Central cancellation (reverse note Lemma 2.1) and Chebotarev for characters (Lemma 2.2 there) then make d_{ij} = φ_{E_i}φ_{E_j}⁻¹ trivial on Γ_{F_*E_iE_j}. So d_{ij} ∈ Z¹(G_*, C). This is THREE-CM §6.1, now valid as stated for any monodromy.
4. **Glue and run the menu.** THREE-CM §3 and §6.2 apply verbatim: the gluing lemma, the fourth-field comparison and the finite menu H¹(G_*, C). None of them uses irreducibility or centralizers.
5. **Conclude.**
   - The weak tier is the THREE-CM §6.3 pigeonhole. With cofinite W1, each φ_{E_j} matches at all but finitely many v split in E_j, at every residue degree of the D_k-places above v.
   - The strong tier is the THREE-CM §6.3 finite-intersection argument. It uses S1 for the GL coordinates, §9.1 for the torus coordinate, and Lemma 4.4.1 of the reverse note for Ĵ- versus Ĥ-conjugacy.
   - The conjugation of §2.3 does not affect any of these comparisons. ∎

## 5. Ambiguity, without the old formula

Fix β. Let Φ_w(β) be the set of Ĥ-classes of geometric φ with ad φ ∼ β that match π_H at density one, and let φ₀ ∈ Φ_w(β) be the parameter of Theorem 4.1.

Define the connecting homomorphism δ: S_β → H¹(Γ_F, C) by

  ỹ φ₀ ỹ⁻¹ = δ(y)·φ₀.

It is a homomorphism because C is central. Its kernel is the image of Z_Ĥ(φ₀).

**Theorem 5.1 (exact weak ambiguity on the fixed projective locus).** Φ_w(β) is a torsor under A_w(β)/δ(S_β), where

  A_w(β) = { [c] ∈ H¹(G_*, C) : c(γ)·φ₀(γ)^{ss} ∼_Ĥ φ₀(γ)^{ss} for all γ ∈ Γ_F }.

Equivalently, A_w(β) is defined by the same condition on all semisimple x in the Zariski closure of φ₀(Γ_F) in Ĥ ⋊ G_*, with c read through G_*.

- A_w(β) is a subgroup.
- It contains Ш¹_ω(G_*, C) ≅ Ш¹_ω(G, C) and δ(S_β).
- The strong ambiguity is the subgroup A_s(β) ⊆ A_w(β) cut out by local WD conjugacy at all finite places, modulo δ(S_β).

*Proof.*
1. **Every element of Φ_w(β) is a twist of φ₀.** Any such φ is cφ₀ for a cocycle c. Split-prime cancellation (Lemma 4.2) puts c in Z¹(G_*, C).
2. **Matching is element-conjugacy.** cφ₀ matches at density one iff c(Frob)φ₀(Frob)^{ss} ∼ φ₀(Frob)^{ss} on a density-one set. Semisimple Ĥ-classes in each component Ĥθ are separated by invariant regular functions, because their orbits are the closed ones. So the condition is closed in γ, and a density-one set of Frobenius elements is dense.
3. **A_w(β) is a group.** If c′(γ)x = gxg⁻¹, then cc′(γ)x = g(c(γ)x)g⁻¹, because c(γ) is central in Ĥ.
4. **The two subgroups lie in A_w(β).**
   - Let c be cyclically trivial. Then c(θ) = z⁻¹θ(z), so c(θ)x = z⁻¹xz for x in the θ-coset.
   - δ(S_β) consists of conjugates of φ₀.
5. **Fibres of the torsor.** If xcφ₀x⁻¹ = c′φ₀ with x ∈ Ĥ, then ad x ∈ S_β and [c′] = [c] + δ(ad x). Coboundaries come from x ∈ C. ∎

**Relation to the old statement.**
- On (L), S_β = 1 (Proposition 3.1(e)), and twisted cancellation with the cycle-trace theorem gives A_w = Ш¹_ω. This recovers THREE-CM §5.
- Off (L), both ingredients fail.
  - δ(S_β) can be nonzero and can meet Ш¹_ω. Then the old formula **overcounts**; §6.2 gives an example.
  - A class not cyclically trivial can preserve matching, because the trace vanishes on whole components. Such classes are not detected by the old proof.
- In every case computed here, A_w = Ш¹_ω + δ(S_β). The cases are:
  - split single-factor H with any monodromy (below);
  - the Q₈ torus case (§6.2);
  - the GSO₄ search of control [5];
  - the nonsplit torus search: Ĥ = (SL₂ × T̂)/μ₂ as in §6.2, with all 126 configurations Q = C₂³ ↠ V (action) and Q ↠ projective V₄ (monodromy), and every λ₀ ≠ 1. The search is `checks/reverse_imprimitive_torus_search.py`. It found |H¹| = 8, |Ш¹_ω| = 2 and A_w = Ш¹_ω + δ(S_β) every time. In some configurations Ш¹_ω ⊆ δ(S_β), which is the §6.2 overcount.
- Whether this equality holds in general is **open** (§7). It is a finite element-conjugacy problem in the Zariski closure, of Larsen type.

**Split single factor.** Take H = GL_n, SL_n or PGL_n split. Then c(γ)φ₀(γ) ∼ φ₀(γ) for all γ gives equal characteristic polynomials, so φ₀ ⊗ c ≅ φ₀ by Brauer–Nesbitt. Thus A_w = δ(S_β), and Φ_w(β) is a single class. Since Ш¹_ω(1, C) = 0, the old formula is numerically right here, but for a different reason.

## 6. Examples

### 6.1 Dihedral (CM-induced) Π_k

Take Π_k = AI_{M/D_k}(θ) with M/D_k quadratic and θ/θ^c of infinite order. Then:
- G_β = N(T), G° = T is reducible, and F_{0,k} = M.
- S_β = {1, w} with w = diag(1, −1), and η_w = ε_M.
- X(Π_k) = {1, ε_M}, the classical self-twist.
- A is inadmissible **exactly** when D_kA = M. That happens only when M = D_kK for an imaginary quadratic K, and then B = θ ⊞ θ^c.
- Split-prime cancellation works over F_* ⊇ M. Twisted cancellation fails, because the trace vanishes identically on wT.

Existence holds. The mixed-parity example of split-sl-cyclic §7 belongs here: F = ℚ(√5), M = F(i), and β has **no** geometric linear lift over F.
- For a constituent π_H of AI(θ⁻¹)|SL₂, the reverse theorem produces this β. No §7 normalization and no global linear lift is needed.
- For split single-factor H, Φ_w(β) is one class by §5.

### 6.2 A counterexample to the old ambiguity formula: Q₈ over a biquadratic norm-one torus

**Fields and the even representation.**
- F = ℚ, K = ℚ(√2, √3), V = Gal(K/ℚ) ≅ C₂².
- Dedekind's field N = ℚ(√((2+√2)(3+√3))) is totally real, with Gal(N/ℚ) ≅ Q₈ and N^{±1} = K.
- Let u: Γ_ℚ → Q₈ ⊂ SL₂(ℚ̄_ℓ) be the faithful two-dimensional representation. It is even (u(c) = 1), dihedral with respect to each real quadratic subfield of K, and has det u = 1.
- Automorphic induction from ℚ(√2) gives a cuspidal π̄ on PGL₂(𝔸_ℚ) with parameter u. It is a Maass form of eigenvalue 1/4; its archimedean parameter is trivial on ℂ^×, so π̄ is L-algebraic.

**The group H.**
- Let T = R¹_{K/ℚ}𝔾_m. Its dual is T̂ = 𝔾_m^{V}/𝔾_m with V permuting coordinates.
- Then T̂^V = {L(λ) : λ ∈ Hom(V, ±1)}, where L(λ) = (λ(x))_x. Fix λ₀ ≠ 1.
- Let H be the connected reductive ℚ-group with dual Ĥ = (SL₂ × T̂)/⟨(−1, L(λ₀))⟩, Γ_ℚ acting only on T̂, through V.
- Thus Z(Ĥ) = C ≅ T̂ is connected, H_der = SL₂, H_ad = PGL₂ is split, H^ab = T and F_H = K. This is a "GL₂ with twisted centre", inside the THREE-CM setting with r = 1 and D₁ = ℚ.

**The automorphic representation and its parameter.**
- Let π_H be an irreducible constituent of the pullback of π̄ along H → H_ad. Unipotent radicals map isomorphically, so the pullback is cuspidal.
- π_H is L-algebraic. Its Satake parameters are images under SL₂ → Ĥ.
- φ₀ = ([u, 1], ·) is a geometric parameter matching π_H at every unramified place, with ad φ₀ = qu.
- qu is the β of §2 for any choice of ambient cusp. The projectivized Satake parameters of Π_amb agree with those of π̄ almost everywhere, so Ramakrishnan's multiplicity one for SL(2) makes Π_amb a twist of the GL₂ lift of π̄.

**The computation.** Here F_* = K and G_* = G = V.
1. H¹(V, T̂) ≅ H²(V, ℚ̄_ℓ^×) ≅ ℤ/2. Every class is cyclically trivial, since H²(cyclic, ℚ̄_ℓ^×) = 0. So **Ш¹_ω(G, C) = H¹(G, C) = ℤ/2**, and the old formula predicts two non-conjugate parameters.
2. S_β = Z_{PGL₂}(V₄) = V₄.
   - For y ∈ S_β with lift ŷ ∈ Q₈, one has ŷ u(g) ŷ⁻¹ = ε_y(g) u(g), with ε_y the quadratic character of V with kernel ⟨y⟩.
   - Hence δ(y) = ι_*(ε_y), where ι(−1) = L(λ₀).
   - Its image in H²(V, ℚ̄_ℓ^×) is the cup product λ₀ ∪ ε_y. That is nonzero iff ε_y ∉ {1, λ₀}, which happens for two of the three nontrivial y.
3. So δ(S_β) = H¹(G, C) = Ш¹_ω, and A_w = H¹(G, C).

**Conclusion.** Φ_w(β) is a **single** class. The parameter δ(y)φ₀ is literally ỹφ₀ỹ⁻¹. The same holds for the strong ambiguity. The reviewed (L) theorem is not contradicted, because u has finite image and so G° = 1 acts reducibly.

Control [3] verifies the following exactly:
- |H¹(V, T̂)| = 2, and both classes are cyclically trivial;
- T̂^V is finite of exponent two;
- δ(y) is nonzero for exactly two y;
- ỹφ₀ỹ⁻¹ = δ(y)φ₀ holds on all of Q₈.

The mechanism is general: the old formula overcounts whenever some y ∈ S_β has commutator character ε_y factoring through G with ι_*(ε_y) ≠ 0, for example ε_y independent of λ₀ in this family.

### 6.3 Higher imprimitive monodromy

| projective monodromy | G° | S_β | quadratic self-twists | components with tr ≡ 0 |
|---|---|---|---|---|
| T ⋊ C₃ ⊂ PGL₃ (Ind from cyclic cubic) | T, reducible | μ₃ | none, so every quadratic A is admissible | the two 3-cycle cosets |
| T ⋊ S₃ ⊂ PGL₃ (Ind from non-Galois cubic) | T | 1 | none | the two 3-cycle cosets |
| Ind from quadratic of a 2-dimensional ρ ⊂ PGL₄ | blocks, reducible | C₂ = ⟨diag(1,1,−1,−1)⟩ | ε_M | the swap coset |
| finite images A₄, S₄ | 1 | 1 | none | involution classes |
| finite image V₄ (Q₈ lift) | 1 | V₄ | all three | all nonidentity |

Existence holds in every row.
- For split single-factor H, Φ_w(β) is one class.
- The S₃ row shows that S_β = 1 does not imply (L), and that trace-zero components occur even with trivial centralizer. In that case A_w is still δ(S_β) = 0 for H = PGL₃, because Hom(S₃, μ₃) = 1.

Control [1] checks finite models of every row: D₅, D₆, Q₈, 2T, 2O, μ₇³ ⋊ C₃, μ₇³ ⋊ S₃ and 2T ≀ C₂. For each it checks that y ↦ η_y is injective and multiplicative. It also checks the Clifford criterion: for every quadratic character, irreducibility on its kernel holds iff it is not an η_y. Control [2] checks the trace column for the Zariski models.

## 7. Gaps and boundaries

1. **Exact weak ambiguity.**
   - Theorem 5.1 is exact but not explicit.
   - Equality A_w(β) = Ш¹_ω(G,C) + δ(S_β) is **false** in general (see the update at the top). Two searches found no counterexample:
     - control [5], with argument `5full`: all 470 fibre-product configurations of pairs among C_n, D_n (n ≤ 6), A₄, S₄, A₅ in GSO₄;
     - the 126 nonsplit torus configurations of §5.
   - Neither search reaches the mechanism behind the known counterexamples ([the cycle-criterion note](REVERSE-AMBIGUITY-CYCLE-CRITERION.md) §§5.4–5.5). In the GSO₄ search every coordinate is PGL₂, so the cycle symmetries lie in μ₂ and the i-level synchronization of Q₈ cannot occur. In the torus search ker j = 1.
   - Even with equality, the count is |Ш¹_ω + δ(S_β)|/|δ(S_β)|, not |Ш¹_ω|. §6.2 shows the difference is real.
2. **Strong ambiguity.** The strong ambiguity is A_s(β)/δ(S_β). The local criterion of the reverse note (Loc-ST) would have to be redone with S_β-orbits.
3. **Fixed projective locus.** Off (L), β is not determined by Satake data alone. Finite-image parameters can be element-conjugate without being conjugate (Blasius, *On multiplicities for SL(n)*, Israel J. Math. 88 (1994)). All uniqueness statements must be made, as here, for the β determined by the fixed ambient cusp. Dependence on the ambient choice is not studied.
4. **Inputs.**
   - W1 and S1 remain conjectural in the generality used.
   - W1 must be cofinite (§1). That is the pinned form, but THREE-CM and referee §16 state it as "density one", which is not enough for D_k ≠ F.
5. **Not claimed.**
   - No forward direction.
   - No archimedean strong matching.
   - No packet classification beyond restriction-defined packets.
   - No Lean verification.

## 8. Checks

`python3 checks/reverse_imprimitive.py` takes about three minutes. Sections can be run separately with arguments 1–5; argument `5full` gives the 13-minute A₅-inclusive search.

The sections are:

1. **[1]** Centralizers, commutator characters and the Clifford/admissibility criterion for the eight finite models.
2. **[2]** Exact evaluation of component traces in T ⋊ W.
3. **[3]** The Q₈ torus example: H¹, Ш¹_ω, δ(S_β) and literal conjugation.
4. **[4]** Coherence: the wrong extension in the dihedral model.
5. **[5]** The GSO₄ element-conjugacy search: 289 configurations by default, 470 with `5full`, and no counterexample.

`python3 checks/reverse_imprimitive_torus_search.py 3` takes about 2.5 hours. It is the nonsplit torus search recorded in §5.
