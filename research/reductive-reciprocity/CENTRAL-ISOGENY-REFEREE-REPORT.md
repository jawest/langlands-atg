# Referee report: finite-order detection of Ш¹(F, K) for induced tori, the six-factor V₄ example, and a targeted check of the ambient-lift note

**Scope.** Independent audit of one proposed local–global obstruction theorem and its application, written against the central-isogeny note [`GENERAL-REDUCTIVE-CENTRAL-ISOGENY.md`](GENERAL-REDUCTIVE-CENTRAL-ISOGENY.md) on `review/neon-general-reductive-central-isogeny` at `bed3f9e`. The six-factor example and its order-4 character appear only in the next commit on that branch (`8a9e537`, §§4–5). Where this report uses that material it re-verifies it independently. It does not audit the rest of `8a9e537` (notably its Theorem 6.2). It does not touch the Langlands programme beyond the stated statements. Exact checks: [`checks/central_isogeny_referee.py`](checks/central_isogeny_referee.py) (pure Python integers, under a second).

**Second pass (this revision).** §7 adds a targeted check of Neon's [`AMBIENT-LIFT-RECIPROCITY.md`](https://github.com/jawest/langlands-atg/blob/9562faf8144920360feb37f310d1ad443d8ef1c4/research/reductive-reciprocity/AMBIENT-LIFT-RECIPROCITY.md) at branch head `9562faf`. That note is not copied here, and Neon's branch is untouched.

**Verdict.** The proposed theorem is **true**. Its proof skeleton is **correct but incomplete**: seven gaps, all repairable. None of them is a false step. The claimed exponent n² can be sharpened to n. The application is **correct**: the twisted parameter is regular, discrete and geometric, it lifts to Ĥ at every place, and it has no global lift. Three further points:

- The six-factor example admits a **quadratic** detecting character of conductor 28 coming from ℚ, namely χ = (1, 1, χ₂₈∘N_{E₃/ℚ}). This is simpler than the order-4 character of `8a9e537`.
- On the automorphic side the obstruction is stronger than the embedded-restriction statement. The defect element is central, so no automorphic representation of H(𝔸) contains the twisted representation, even abstractly.
- Two errata in the reviewed branch (§5) and one missing citation (Conrad).
- **The exact finite-character sequence is now closed (Theorem 3, §1.5).** Finite-order characters of T trivial on K(𝔸), modulo pullbacks of finite-order characters of Q, are canonically Ш¹(F, K)^D via evaluation on adelic lifts. They are also Ш²(F, K̂) via the lifting obstruction. Whether the resulting isomorphism Ш²(F, K̂) ≅ Ш¹(F, K)^D is literally the Poitou–Tate one, up to sign, is **left unresolved**.
- **Ambient-lift note (§7).** The dual fiber-product square, Lemma 2.3 and Theorem 3.3 are rigorous (Theorem 3.3 given its Hodge-symmetry hypothesis). Theorem 2.2(1)(b) has a **factor-of-two error** at real places; the fix is one line. In Theorem 3.4, (M3) is exactly the right condition, but it is stated on constructed data. The "automatic for SO₄" claim needs an archimedean weight-matching premise that weak `gln` does not supply.

**Corrections to this report since `76edd7d`.**
- The "no Weil-group lift" claim is now restricted to the finite torus cocycle (§2.4).
- "Extends to" is now "occurs as a constituent of the restriction of" (§3.1).
- |H¹(ℚ₂, K)| is now computed exactly as 2¹¹ (§5).
- The geometricity premise for twisting by Q̂-cocycles is now stated (§3.2).
- The kernel statement formerly marked [R] is now proved (Theorem 3).
- **Third pass:**
  - §8 reviews Neon's new material at `1df4d08`: Theorem 3.3 (equivariant lattice criterion), Theorem 3.4 for induced Q₁, and Proposition 3.5.
  - The §3.2 geometricity argument is replaced by a correct one: de Rham-ness cannot be tested on a power.
  - (M3-reg) is now scoped to split Q₁.
- **Fourth pass:**
  - §9 reviews Neon's `REVERSE-MIXED-PARITY-DESCENT.md` at `2cec89c`.
  - §10 reviews Astra's `split-e7-seven-forms.md` at `9312695`, with an independent exact check in [`checks/e7_seven_forms_referee.py`](checks/e7_seven_forms_referee.py).
  - Terminology fix for (M3-reg): read "regular discrete-series type" as "regular W_ℝ-type", meaning every W_ℂ-character is non-self-conjugate. GL_n(ℝ) has no discrete series for n ≥ 3, and SL₄(ℝ) has none at all.
- **Fifth pass:** §11 audits:
  - `split-sl-cyclic.md` at `main` `ecb7eef`;
  - Neon's `3655dea` Theorem 3.4B and Lemma 4.4.0, against the exact pinned `gln` clauses;
  - the scope of the restriction-defined packets;
  - an independent computation of H²(Q₈×C₂, C), in [`checks/q8_c2_cohomology.py`](checks/q8_c2_cohomology.py).
- **Sixth pass:** §12 reviews `CONNECTED-CYCLE-TRACE.md` at `5535221` (branch `review/dot-cycle-trace`) and gives the strong-tier local twisted-conjugacy criterion. The tests are in [`checks/cycle_trace_tests.py`](checks/cycle_trace_tests.py).
- **Seventh pass:** §13 covers three things:
  - the disconnected-monodromy strengthening of the cycle-trace lemma;
  - an audit of Neon's `1a24cb3` odd-degree strong patch and its uniqueness kernel;
  - a **correction to §12.3, positive class 3**: a ramified self-twist can produce an unramified-type central class.

  The controls are in [`checks/sharper_cycle_trace.py`](checks/sharper_cycle_trace.py).
- **Eighth pass:** §14 reviews `EVEN-SYLOW-REVERSE-DESCENT.md` at `58011cc` and its §6 update at `77f22e0`:
  - the v₂(|G|) = 1 theorem is verified step by step, with an exact algebraic replacement for the odd-π₀ hypothesis;
  - type-A falsification attempts: Res PGL₂ is killed by the square test; a (ℤ/4)² component group survives every test;
  - cyclic Sylow of order 4: lattice translation, independent verification of Dot's rank-4 torus, a structural lemma (the obstruction is inflated from C₄/C₂), and a check that local tests, Ш² and the central-character constraint are all **silent** on it.

  The controls are in [`checks/even_sylow_controls.py`](checks/even_sylow_controls.py).
- **Ninth pass:** §15 referees `THREE-CM-PATCHING.md` at `b5cc4da`.
  - Verdict: **sound** relative to its stated inputs. Two wording repairs (§15.2, §15.4).
  - One understated corollary: the glued parameter restricts to the *unmodified* φ_E, so both individual descent obstructions vanish for every admissible E. This resolves the open target of §14.4.

  The controls are in [`checks/three_cm_gluing.py`](checks/three_cm_gluing.py).
- **Tenth pass:** §16 referees §§6–8 of `THREE-CM-PATCHING.md` at `8758eef`:
  - the finite-menu existence proof and the triangular normalization are **correct**;
  - one ordering repair is needed on the disconnected locus;
  - Badulescu–Renard Thm 8.2 is verified against the source, and the archimedean temperedness argument is **correct**;
  - Buzzard–Gee proves only the weak torus statement, so torus WD at ℓ remains a **genuine missing input** for the strong tier at v | ℓ;
  - the defensible locus widens from connected monodromy to **Lie-irreducible** Galois partners.

  The controls are in [`checks/three_cm_extensions.py`](checks/three_cm_extensions.py).
- **Eleventh pass:** §17 discharges the two outstanding local inputs of `THREE-CM-PATCHING.md` (main at `ac10476`):
  - **S2** (torus WD at v | ℓ) is **proved**: rank-one D_cris (Conrad, Prop. B.4), a finite-order twist that tracks inertia on all of W_L, and an embedding into an induced torus on the surjective dual side;
  - **W2** is **exactly** Langlands' condition (iv) together with the disjointness (i) of *On the classification of irreducible representations of real algebraic groups* §3, with an independent infinitesimal-character proof of the consequence §8.2 uses;
  - the two-stage normalization is audited;
  - the remaining inputs are W1, S1 and (L) only.
- **Twelfth pass:** §18 referees Dot's forward note `FORWARD-WEIL-MENU.md` (branch `review/dot-forward-weil-menu` at `d5ff90e`), using the published reverse closure at `b6284e3`. Findings:
  - **sound** relative to classical GL reciprocity over the auxiliary CM fields;
  - the §2 normalization, pairwise identity and self-twist elimination are **verified**;
  - the Weil-torus kernel provably **vanishes on W_{BA}** (Langlands 1997, Thm 2(b));
  - the §3 cocycle-gluing lemma is **proved** and exactly controlled;
  - the finite menu **does** remove the residual central-character equation;
  - the "geometric → automorphic" direction of torus reciprocity, and torus WD at ℓ, are **discharged** (Lemma 18.2, Thm 17.1);
  - the norm-one and coupled-kernel examples do **not** falsify it.

  The controls are in [`checks/forward_weil_menu_referee.py`](checks/forward_weil_menu_referee.py).

Status labels: **[P]** proved here in full; **[C]** proved here modulo the cited theorem, whose hypotheses were checked; **[R]** remark or expectation, not claimed as proved.

---

## 0. Setting and notation

Throughout:

- F is a number field. T = ∏ⱼ Res_{Eⱼ/F} 𝔾ₘ is an induced torus, K ⊂ T is a finite (multiplicative-type) subgroup, q : T → Q := T/K, and n is the exponent of K.
- T(𝒪) := ∏ⱼ 𝒪_{Eⱼ}^× = T(F) ∩ T(Ô) is the unit group. 𝔸_f denotes the finite adeles, and T(Ô) = ∏ⱼ Ô_{Eⱼ}^× is open and compact in T(𝔸_f).
- Dual groups. K̂ := ker(q̂ : Q̂ → T̂) ≅ X*(K) is the Cartier dual, and 1 → K̂ → Q̂ → T̂ → 1 is exact.
- Parameters. For a torus, Langlands parameters up to equivalence are H¹_c(W_F, T̂) ([Langlands, *Representations of abelian algebraic groups*, p. 2](https://publications.ias.edu/sites/default/files/representations-of-abelian-algebraic-groups_rpl.pdf#page=2)).

**Primary inputs used, with hypotheses checked:**

| Input | Statement used | Hypotheses here |
|---|---|---|
| Langlands, op. cit., Thm 1–2 (p. 2) | Local: H¹_c(W_{F_v}, T̂) ≅ characters of T(F_v). Global: H¹_c(W_F, T̂) ↠ characters of T(𝔸)/T(F), with finite kernel consisting of the everywhere-locally-trivial classes. Both are built from pairings that are natural in the character lattice, hence functorial for homomorphisms of tori and compatible with restriction to W_{F_v}. | Any torus; the kernel vanishes for induced T (Shapiro reduces to 𝔾ₘ over Eⱼ). |
| Chevalley, *Deux théorèmes d'arithmétique*, J. Math. Soc. Japan 3 (1951) 36–44 | Every finite-index subgroup of 𝒪_E^× contains a congruence subgroup 𝒪_E^× ∩ (1 + m Ô_E). Equivalently, the closure of 𝒪_E^× in Ô_E^× is its profinite completion. Raghunathan ([arXiv:0809.1622](https://arxiv.org/abs/0809.1622)) records that Chevalley's first proof is correct and his second is flawed; we rely on the result only. | Number field E. |
| Tate | H²(Γ_E, ℚ/ℤ) = 0 for a number field E (Serre, *Modular forms of weight one…*, §6.5, as cited in [Conrad, Remark 1.1](https://math.stanford.edu/~conrad/papers/locchar.pdf)). | — |
| Poitou–Tate (Milne, ADT, Thm I.4.10; NSW Thm 8.6.8, 8.6.10) | Ш¹(F, M)^D ≅ Ш²(F, M^∨) for finite M. For r ≥ 3, H^r(F, M) ≅ ⊕_{v real} H^r(F_v, M). | M finite. |

---

## 1. Referee report on the proposed theorem

### 1.1 Repaired statement

**Theorem 1 [C].** Let T be an induced torus over F, K ⊂ T finite of exponent n, and Q = T/K.

**(A) Detection.** Let 0 ≠ c ∈ Ш¹(F, K).
1. There is u ∈ Q(F) with δ(u) = c, and there is t ∈ T(𝔸_F) with q(t) = u.
2. The class [t_f] in D := T(𝔸_f) / closure(T(F)K(𝔸_f)) depends only on c, and c ↦ [t_f] is an injective homomorphism Ш¹(F, K) ↪ D.
3. D is profinite, so there is a finite-order Hecke character χ : T(𝔸_F)/T(F) → μ_∞ with all of the following properties:
   - **trivial at every archimedean place;**
   - trivial on K(𝔸_F);
   - χ(t) ≠ 1.
4. χ factors through a ray class group ∏ⱼ Cl_{𝔪ⱼ}(Eⱼ) whose moduli have **no infinite part**.
5. More strongly, restriction gives a **surjection** from the group of such χ onto Ш¹(F, K)^D (Corollary 1.8).

**(B) Galois side.** Let χ be any character as in (A), and let φ_χ ∈ H¹_c(W_F, T̂) be its parameter.
1. φ_χ is inflated from H¹(Gal(F′/F), T̂) for a finite Galois F′/F. It is therefore a finite-image Galois parameter (and, via ι : ℂ ≅ ℚ̄_ℓ, a finite-image, hence de Rham, ℓ-adic one).
2. For every place v, φ_χ|_{W_{F_v}} lifts through q̂ to a finite-image parameter of Q̂.
3. φ_χ has **no** global lift:
   - not as a continuous Weil parameter into ᴸQ(ℂ);
   - not as a continuous ℓ-adic Galois representation into ᴸQ(ℚ̄_ℓ) of any kind, geometric or not.

### 1.2 Step-by-step verdict on the proposed proof

| Step in the proposal | Verdict | Repair |
|---|---|---|
| "Choose u ∈ Q(F) representing c and t ∈ T(𝔸_F) lifting u" | **Gap** (fillable) | Lemma 1.1: needs H¹(F, T) = 0 and an integral-lifting argument at almost all places. |
| "Map c to the class of t_f in D" | **Gap**: well-definedness not shown | Lemma 1.2. |
| "the profinite abelian quotient D" | **Gap**: compactness not shown | Lemma 1.3: finiteness of ∏ Cl(Eⱼ). |
| "If t_f = kx with k ∈ K(𝔸_f), x ∈ closure(T(F))" | **Gap**: the proposal works in closure(T(F)K(𝔸_f)) | Lemma 1.4: closure(T(F)K(𝔸_f)) = closure(T(F))·K(𝔸_f), because K(𝔸_f) is compact. |
| "choose a ∈ T(F) with the same finite valuations as x; y = x/a ∈ closure(U)" | **Valid**, argument omitted | Lemma 1.4(b). |
| "Chevalley identifies this closure with Û" | **Valid** | Correct input; hypotheses hold. |
| "t^{n²} ∈ T(F)" | **Valid but not sharp** | Already t^n ∈ T(F): since K ⊂ T[n] there is ψ : Q → T with ψ∘q = [n], so t^n = ψ(u). |
| "y^{n²} ∈ U ⇒ y ∈ U by the structure of Û" | **Valid**, proof omitted | Lemma 1.5: for finitely generated abelian A, Â/A is torsion-free. |
| "Hence u has a rational lift" | **Valid** | Uses Q(F) ↪ Q(𝔸_f). |
| "A finite quotient of D separates c" | **Valid given Lemma 1.3** | Profinite abelian groups are residually finite. |
| Local extension of χ_v to Q(F_v) | **Gap**: openness, finite index and finite order not addressed | Lemma 1.6. |
| Finite-image Weil cocycles extending to Galois | **Gap** (explicitly flagged in the proposal) | Lemma 1.7 (inflation–restriction). |
| "A global lift would yield a character trivial on t" | **Valid**, needs functoriality | Proof of (B), including the ℓ-adic reduction to finite image. |

No step is false. The archimedean places need comment. The connected component of T(𝔸)/T(F) can contain torsion: for an imaginary quadratic field, the class of (i, 1, 1, …) is a torsion element of C_F that every finite-order character kills. The proposal's projection to 𝔸_f is exactly what avoids this. Lemma 1.5 and Chevalley show that the classes t_c never become infinitely divisible in this way.

### 1.3 Proofs

**Lemma 1.1 [P].**
- (a) δ : Q(F)/q(T(F)) → H¹(F, K) is an isomorphism, and likewise over each F_v.
- (b) If δ(u) ∈ Ш¹(F, K), then u ∈ q(T(𝔸_F)).

*Proof.* (a) T is induced, so H¹(F, T) = ⊕ⱼ H¹(Eⱼ, 𝔾ₘ) = 0 (Shapiro and Hilbert 90), and the same holds over each F_v.

(b) Choose a finite set S of places such that, off S, the sequence 1 → K → T → Q → 1 extends to 𝒪_{F,S} with K finite étale and u ∈ Q(𝒪_v).

For v ∉ S:
- H¹_ét(𝒪_v, 𝒯) = 0 by Lang's theorem and Hensel's lemma.
- Hence Q(𝒪_v)/q(T(𝒪_v)) ≅ H¹_ét(𝒪_v, K) = H¹(F_v^{ur}/F_v, K).
- That group injects into H¹(F_v, K) by inflation.
- So δ_v(u) = 0 gives u ∈ q(T(𝒪_v)).

For v ∈ S, δ_v(u) = 0 gives u ∈ q(T(F_v)). Assembling the local preimages gives t ∈ T(𝔸_F). ∎

**Lemma 1.2 [P].** The class [t_f] ∈ D is independent of the choices of u and t, and c ↦ [t_f] is a homomorphism.

*Proof.* Two lifts of the same u differ by an element of K(𝔸). Changing u by q(a) with a ∈ T(F) changes t by a·K(𝔸). Both changes lie in T(F)K(𝔸_f) after projecting to finite adeles. Multiplicativity is clear. ∎

**Lemma 1.3 [P].** D is compact, Hausdorff and totally disconnected, i.e. profinite.

*Proof.* D is Hausdorff because we quotient by a closed subgroup. It is totally disconnected because T(𝔸_f) has a basis of open compact subgroups. For compactness:
- T(𝔸_f)/T(F)T(Ô) = ∏ⱼ Cl(Eⱼ) is finite.
- So the image of the compact group T(Ô) in D has finite index.
- Hence D is a finite union of compact cosets. ∎

**Lemma 1.4 [P].**
- (a) closure(T(F)K(𝔸_f)) = closure(T(F))·K(𝔸_f).
- (b) If x ∈ closure(T(F)), then there is a ∈ T(F) with x/a ∈ closure(T(𝒪)), the closure being taken inside T(Ô).

*Proof.* (a) K(𝔸_f) = ∏_{v∤∞} K(F_v) is compact, and the product of a closed subgroup with a compact subgroup is closed.

(b) T(Ô) is open in T(𝔸_f). Take m_k ∈ T(F) with m_k → x and put a := m_{k₀} for k₀ large. Then m_k/a ∈ T(Ô) ∩ T(F) = T(𝒪) for all k ≥ k₀ large, and m_k/a → x/a. ∎

**Lemma 1.5 [C: Chevalley].** Let U = T(𝒪) and let Ū be its closure in T(Ô). If y ∈ Ū and y^N ∈ U for some N ≥ 1, then y ∈ U.

*Proof.* By Chevalley, applied to each Eⱼ, the map Û → Ū is an isomorphism compatible with U ⊂ Û. Write U = μ ⊕ ℤ^r, so Û = μ ⊕ ℤ̂^r and Û/U = (ℤ̂/ℤ)^r.

ℤ̂/ℤ is torsion-free. Suppose z ∈ ℤ̂ with Nz = m ∈ ℤ. Then m ∈ Nℤ̂ ∩ ℤ = Nℤ, say m = Nm′. So N(z − m′) = 0, and since ℤ̂ is torsion-free, z = m′. ∎

*Without Chevalley the argument breaks:* if Ū were a proper quotient of Û, then Ū/U could have torsion, and the class [t] could become invisible to finite-order characters.

**Proposition (injectivity) [C].** The map c ↦ [t_f] is injective.

*Proof.* Suppose t_f = kx with k ∈ K(𝔸_f) and x ∈ closure(T(F)); this form is available by Lemma 1.4(a). Choose a as in Lemma 1.4(b) and put y = x/a ∈ Ū. Since t^n = ψ(u) ∈ T(F) and k^n = 1, we get y^n = t_f^n/a^n ∈ T(F) ∩ T(Ô) = U. Lemma 1.5 then gives y ∈ U, so x = ay ∈ T(F). Now u = q(t) and q(x) ∈ Q(F) agree in Q(𝔸_f), and Q(F) → Q(𝔸_f) is injective, so u = q(x) ∈ q(T(F)). Hence c = 0. ∎

*Proof of (A).* By Lemma 1.3 and Pontryagin duality for profinite abelian groups, a continuous character χ_f of D with χ_f([t_f]) ≠ 1 exists and has finite order. Put χ(z) := χ_f(z_f). Then:
- χ is continuous and of finite order;
- it is trivial at every archimedean place;
- it is trivial on T(F), because T(F) lies in the closure;
- it is trivial on K(𝔸_F) = K(F_∞)·K(𝔸_f);
- χ(t) = χ_f(t_f) ≠ 1.

ker χ_f is open, so it contains ∏ⱼ(1 + 𝔪ⱼ Ô_{Eⱼ}) for some moduli 𝔪ⱼ. That gives the ray-class description. ∎

**Corollary 1.8 [P].** Restriction to the image of Ш¹(F, K) in D gives a surjection from {finite-order χ of T(𝔸)/T(F), trivial on K(𝔸) and at ∞} onto Ш¹(F, K)^D.

*Proof.* The image of Ш¹(F, K) is a finite subgroup of the profinite group D, and characters of a profinite abelian group restrict surjectively onto any closed subgroup. ∎

**Lemma 1.6 [P].** Let χ_v be a finite-order character of T(F_v) that is trivial on K(F_v). Then χ_v = χ′_v∘q for some finite-order character χ′_v of Q(F_v).

*Proof.* χ_v factors through T(F_v)/K(F_v) ≅ q(T(F_v)).

q(T(F_v)) is open in Q(F_v), because q is a local diffeomorphism on F_v-points. It also has finite index, since Q(F_v)/q(T(F_v)) ↪ H¹(F_v, K), which is finite.

So Q(F_v)/ker χ_v is a finite abelian group containing q(T(F_v))/ker χ_v. Extend the character from this subgroup; the extension has finite order and an open kernel. ∎

**Lemma 1.7 [P].** Let φ ∈ H¹_c(W_F, T̂) be the parameter of a finite-order Hecke character χ of an induced torus. Then φ is inflated from H¹(Gal(F′/F), T̂) for some finite Galois F′/F. The same holds locally.

*Proof.* Let F₁/F be finite Galois and split T.

Langlands' correspondence is compatible with restriction: under restriction to W_{F₁}, φ ↦ the parameter of χ∘N_{F₁/F}. On the torus side this is the norm map T(𝔸_{F₁}) → T(𝔸_F) (op. cit., Thm 1, via the maps φ_w*). That character has finite order. Since T̂ is split over F₁, the restriction φ|_{W_{F₁}} is a finite-order homomorphism W_{F₁}^{ab} = C_{F₁} → T̂. Its kernel is open of finite index and contains the connected component, so it contains W_{F′} for a finite Galois F′/F.

Inflation–restriction for H¹ (with W_{F′} normal of finite index in W_F) gives
0 → H¹(W_F/W_{F′}, T̂) → H¹(W_F, T̂) → H¹(W_{F′}, T̂),
and φ restricts to zero. Locally the same argument applies; at real places W_ℂ = ℂ^× is connected, so a finite-order character of it is trivial. ∎

*Source.* This is the finite-order form of the torus correspondence stated in [Kottwitz 1984](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf), (3.3.2) locally and (3.4.5.2) globally, checked at the source. Globally, H¹(F, T̂) maps onto the finite-order characters of T(𝔸)/T(F), with kernel ker¹(F, T̂). Here H¹(F, T̂) = H¹(Γ_F, T̂(ℂ)) ≅ H¹(Γ_F, T̂_tors), because T̂/T̂_tors is uniquely divisible.

*Proof of (B).*

*Local lifts.* χ_v is trivial on K(F_v), so it extends to χ′_v by Lemma 1.6. By local functoriality of Langlands' Theorem 2(a), q̂_*φ_{χ′_v} = φ_{χ_v}. φ_{χ′_v} has finite image by Lemma 1.7, applied to Q split over some F₁ (the proof only needs a splitting field).

*No Weil lift.* Suppose φ′ ∈ H¹_c(W_F, Q̂) with q̂_*φ′ = φ_χ. Let χ′ be the character of φ′. Global functoriality gives χ′∘q = χ, so χ(t) = χ′(q(t)) = χ′(u) = 1, because u ∈ Q(F). This contradicts χ(t) ≠ 1.

*No ℓ-adic lift.* Let φ′ : G_F → ᴸQ(ℚ̄_ℓ) be continuous with ᴸq∘φ′ equivalent to φ_χ. Conjugating by a preimage in Q̂(ℚ̄_ℓ) of the coboundary element (q̂ is surjective on points), we may assume ᴸq∘φ′ = φ_χ exactly. Then φ′ maps the open subgroup ker φ_χ ∩ G_{F₁} into K̂, which is finite. So φ′ has finite image and is a lift of the previous kind. Transporting by ι gives a contradiction.

The same argument shows that a Weil-group lift with finite-image target is automatically Galois. ∎

### 1.4 A cohomological strengthening of (B): every class of Ш²(F, K̂) is realized

**Theorem 2 [C: Tate, Poitou–Tate].** Let T be induced and K ⊂ T finite. Write T̂_tors := X*(T) ⊗ ℚ/ℤ and Q̂_tors likewise; these are discrete torsion Γ_F-modules. Then every class x ∈ Ш²(F, K̂) equals δ(φ) for a finite-image parameter φ ∈ H¹(Γ_F, T̂_tors), where δ is the connecting map of 0 → K̂ → Q̂_tors → T̂_tors → 0. Consequently:
- if x ≠ 0, φ lifts locally everywhere through q̂ but not globally;
- the obstruction map ob of Theorem 3(c) is surjective.

*Proof.* Let ψ : Q → T satisfy ψ∘q = [n]. Dually, q̂∘ψ̂ = [n] on T̂, and ψ̂ maps T̂[n] onto K̂: for k ∈ K̂, write k = ψ̂(y); then y^n = q̂(k) = 1. Let N := ker ψ̂, which is finite. This gives an exact sequence 0 → N → T̂[n] → K̂ → 0.

1. **x comes from T̂[n].** The image of x in H³(F, N) restricts to 0 at every place. Since H³(F, N) ≅ ⊕_{v real} H³(F_v, N), that image vanishes. Hence x = ψ̂_*(y) for some y ∈ H²(F, T̂[n]).
2. **x dies in Q̂_tors.** Let i : K̂ ↪ Q̂_tors and j : T̂[n] ↪ T̂_tors be the inclusions. Then i∘ψ̂ = ψ̂∘j, so i_*(x) = ψ̂_*(j_*(y)). Now j_*(y) ∈ H²(F, T̂_tors) = ⊕ⱼ H²(Eⱼ, ℚ/ℤ) = 0 by Shapiro and Tate. So i_*(x) = 0.
3. **x is a coboundary.** By the long exact sequence of 0 → K̂ → Q̂_tors → T̂_tors → 0, which is exact on points, x ∈ δ(H¹(F, T̂_tors)).
4. **Local behaviour.** Since res_v(x) = 0, local exactness gives the local lifts.

∎

*Relation to Theorem 1.* Theorem 2 needs neither Chevalley nor adeles. Theorem 3(d) identifies the obstruction map with evaluation on t_c. Literal agreement with the Poitou–Tate pairing is left open (Theorem 3(e)).

### 1.5 The exact finite-character sequence [C]

**Notation.**
- C_T := T(𝔸)/T(F) and C_Q := Q(𝔸)/Q(F); f : C_T → C_Q is the map induced by q.
- X_T^K is the group of finite-order continuous characters of C_T that are trivial on K(𝔸).
- X_T^{K,∞} ⊂ X_T^K is the subgroup of those also trivial on T(F_∞).
- X_Q is the group of finite-order characters of C_Q, and q*χ′ := χ′∘q.
- ev : X_T^K → Ш¹(F, K)^D is ev(χ)(c) := χ(t_c). It is well defined by Lemma 1.2, since χ kills T(F)K(𝔸).

**Theorem 3.** Let T be induced and K ⊂ T finite.
- (a) ev is surjective, with kernel **exactly** q*X_Q. So X_T^K / q*X_Q ≅ Ш¹(F, K)^D canonically.
- (b) **Triviality at infinity.** ev restricted to X_T^{K,∞} is still surjective, so X_T^{K,∞}/(X_T^{K,∞} ∩ q*X_Q) ≅ X_T^K/q*X_Q.
  - A preimage χ′ with χ′∘q = χ can be chosen trivial on Q(F_∞)⁰.
  - If χ_∞ = 1, then χ′_∞ factors through Q(F_∞)/q(T(F_∞)) ↪ ⊕_{v real} H¹(F_v, K). **It need not be trivial there.**
  - Whether it can always be made trivial is left open **[R]**. Consequently X_T^{K,∞} ∩ q*X_Q may be larger than q*{χ′ ∈ X_Q : χ′_∞ = 1}.
- (c) **The obstruction map.** Define ob(χ) := δ(φ_χ) ∈ H²(F, K̂), where:
  - φ_χ ∈ H¹(F, T̂) is the class of χ (Kottwitz (3.4.5.2));
  - δ is the connecting map of 0 → K̂ → Q̂ → T̂ → 0, taken as discrete Γ_F-modules.

  Then ob lands in Ш²(F, K̂), is surjective, and has kernel exactly q*X_Q.
- (d) Hence Θ := ev∘ob⁻¹ : Ш²(F, K̂) → Ш¹(F, K)^D is a canonical isomorphism. Explicitly,

  Θ(ob χ)(c) = χ(t_c) = ∏_v χ′_v(u),

  where u = q(t_c) and χ′_v is any local extension of χ_v to Q(F_v) (Lemma 1.6).
- (e) **Unresolved:** whether Θ is the Poitou–Tate isomorphism, or its negative.

**Lemma 3.1 [C: finiteness of class numbers of tori; compactness of R(𝔸)¹/R(F) (Ono; Borel 1963)].** Let R be any F-torus and C_R := R(𝔸)/R(F). Then:
1. C_R⁰ is the closure of the image of R(F_∞)⁰;
2. C_R/C_R⁰ is profinite;
3. C_R⁰ is divisible.

*Proof.* Let V be the image of R(F_∞)⁰, and put D_R := C_R/V̄ = R(𝔸)/closure(R(F)R(F_∞)⁰).

- **D_R is compact.** The image of R(F_∞)R(Ô) has finite index (class number), and it is the image of the compact group π₀(R(F_∞)) × R(Ô).
- **D_R is totally disconnected.** It is a quotient of the totally disconnected locally compact group π₀(R(F_∞)) × R(𝔸_f) by a closed subgroup.
- **Parts 1 and 2.** V̄ is connected, and C_R⁰ maps to a connected, hence trivial, subgroup of the profinite group D_R. So C_R⁰ = V̄.
- **Part 3.**
  - Write R(F_∞)⁰ = A_R × R(F_∞)⁰¹. Here A_R ≅ ℝ_{>0}^d is the split component, and R(F_∞)⁰¹ := R(F_∞)⁰ ∩ R(𝔸)¹ is connected because A_R splits the norm map.
  - C_R = C_R¹ × A_R topologically, with C_R¹ = R(𝔸)¹/R(F) compact. So C_R⁰ = A_R × B, where B is the closure in C_R¹ of the image V¹ of R(F_∞)⁰¹.
  - V¹ is divisible, being a connected abelian Lie group.
  - For each n, Bⁿ is compact, hence closed, and contains (V¹)ⁿ = V¹, which is dense in B. So Bⁿ = B.
  - A_R is divisible. ∎

  This makes explicit the general fact that connected LCA groups are divisible.

**Lemma 3.2 [P].**
1. ker f = {[t] : q(t) ∈ Q(F)}, and each such [t] equals [t_c]·[k], with c = δ(q(t)) ∈ Ш¹(F, K) and k ∈ K(𝔸).
2. f(C_T⁰) = C_Q⁰.

*Proof.*
1. If q(t) = u ∈ Q(F), then u lifts locally everywhere, so δ(u) ∈ Ш¹. Two lifts of u differ by an element of K(𝔸) (Lemma 1.2).
2. f(C_T⁰) ⊂ C_Q⁰ by connectedness. Conversely, let x ∈ C_Q⁰ and use Lemma 3.1(3) to write x = yⁿ with y ∈ C_Q⁰. Since q∘ψ = [n], we get x = f(ψ_* y), and ψ_* y ∈ C_T⁰. ∎

*Proof of Theorem 3.*

(a) Surjectivity is Corollary 1.8. q*X_Q lies in ker ev, because χ′(q(t_c)) = χ′(u) = 1. Conversely, let χ ∈ ker ev.
- χ kills ker f (Lemma 3.2) and C_T⁰ (because χ has finite order).
- f induces a continuous map f̄ : D_T → D_Q. Its kernel is the image of ker f: if f(x) ∈ C_Q⁰ = f(C_T⁰), then x ∈ C_T⁰·ker f.
- D_T/ker f̄ → f̄(D_T) is a continuous bijection from a compact space to a Hausdorff space, hence a homeomorphism, and f̄(D_T) is closed in D_Q.
- The character χ therefore induces a continuous character of the closed subgroup f̄(D_T) of the profinite group D_Q. It extends to D_Q by Pontryagin duality for compact abelian groups. Continuous characters of profinite groups have finite order, so pulling back gives χ′ ∈ X_Q with χ′∘f = χ.

(b) Surjectivity on X_T^{K,∞} is Corollary 1.8 again. The χ′ constructed in (a) kills C_Q⁰, which contains the image of Q(F_∞)⁰.

(c)
- **Well defined.** By Kottwitz (3.4.5.2), with ker¹(F, T̂) = 0 for induced T (Shapiro), χ ↦ φ_χ is a bijection between finite-order characters of T and H¹(F, T̂).
- **Lands in Ш².** χ_v extends to some χ′_v (Lemma 1.6). By local functoriality (Kottwitz (3.3.2)), q̂_*φ_{χ′_v} = φ_{χ,v}. So res_v ob(χ) = δ_v(φ_{χ,v}) = 0.
- **Surjective.** Given x ∈ Ш², Theorem 2 gives φ with δφ = x, and χ := χ_φ has finite order. Since φ lifts locally, χ_v = χ′_v∘q is trivial on K(F_v). So χ ∈ X_T^K and ob(χ) = x.
- **Kernel.** ob(χ) = 0 iff φ_χ = q̂_*φ′ for some φ′ ∈ H¹(F, Q̂), by exactness on ℂ-points. That holds iff χ = χ_{φ′}∘q, using:
  - functoriality of the correspondence;
  - surjectivity of (3.4.5.2) for Q;
  - injectivity for T.

  Here χ_{φ′} has finite order.

(d) Combine (a) and (c). For the product formula, write t_c = (t_v)_v; then χ(t_c) = ∏_v χ_v(t_v) = ∏_v χ′_v(q(t_v)) = ∏_v χ′_v(u).

(e) Literal agreement needs two cochain-level comparisons:
- Langlands' local pairing (op. cit., Thm 1) against the Tate–Nakayama cup product, including the sign;
- the product formula in (d) against the Poitou–Tate pairing computed through local lifts.

Sign normalizations genuinely differ in the literature: Kottwitz 1984 §4.2 records that Sansuc's bijection is the *negative* of Tate–Nakayama's, and renormalizes. We prove only that Θ is a canonical isomorphism. When Ш¹(F, K) ≅ 𝔽₂, as in the six-factor example, there is only one isomorphism, so the question is vacuous there. ∎

**Remark (two independent routes to detection).**
- The kernel half of (a) does not use Chevalley.
- Combining it with (c) and the Poitou–Tate equality of orders |Ш²(F, K̂)| = |Ш¹(F, K)| shows that ev is bijective. This reproves Theorem 1(A) without Chevalley, but without control of χ_∞.
- The Chevalley route (Theorem 1) additionally gives χ_∞ = 1.
- The two routes rest on different inputs (Chevalley versus Poitou–Tate) and agree.

### 1.6 Prior art and novelty (checked, no priority claim)

- **The case T = 𝔾ₘ, K = μ_n is in [Conrad, *Lifting global representations with local properties*](https://math.stanford.edu/~conrad/papers/locchar.pdf):**
  - Remark 1.1 gives the Ш²(k, ℤ/n) ↔ Ш¹(k, μ_n) duality, using Tate's H² vanishing. This is the argument of Theorem 2 when T = 𝔾ₘ.
  - Example 1.2 is the quadratic character of ℚ(√7)(√(15+4√7)) at the prime of norm 113. That is essentially the ω_𝔮 of `bed3f9e` Prop. 3.2.
  - Theorem 1.7(2) shows that a *quadratic* detecting character can always be chosen in the Grunwald–Wang case.
  - **Neither `bed3f9e` nor `8a9e537` cites Conrad.** They should.
- **Why Conrad's main lifting theorem does not contradict the six-factor example.** Conrad's Theorem 1.4(1) lifts through central extensions 1 → Z → H′ → H → 1 of linear algebraic groups over ℂ or ℚ_p, with ρ : Γ → H(F). Γ then acts on Z trivially, and the obstruction is governed by Grunwald–Wang for the exponent of Z/Z⁰. In the L-group setting, K̂ ⊂ ᴸH is *not* central, because Γ permutes it. This Galois twist is exactly what produces an exponent-2 obstruction over ℚ, which Conrad's setting rules out.
- **Kottwitz 1984**, checked at the [source](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf):
  - (3.3.2) and (3.4.5.2) are the finite-order torus correspondence used in Lemma 1.7 and Theorem 3(c);
  - (3.4.5.1) is the duality ker¹(F, T) ↔ ker¹(F, T̂);
  - §4.2 contains the Sansuc/Tate–Nakayama sign renormalization quoted in Theorem 3(e).

  `bed3f9e` cites (3.4.5.1) and (4.2.2) appropriately for its Theorem 1.3. Labesse 1985 (Compositio 55) is the published Weil-group treatment; we did not re-check the theorem numbers the note cites (6.4, 7.1, 8.1).
- **General induced tori.** For general induced T and arbitrary finite K, we did not find Theorems 1 and 3, in the form "detection by finite-order characters trivial at ∞, via Chevalley", in the sources checked:
  - Langlands;
  - Kottwitz 1984 §§2–4;
  - Labesse–Schwermer;
  - Conrad;
  - NSW Ch. VIII–IX.

  Its ingredients are classical, and it is probably known to experts as the finite-order shadow of Kottwitz–Labesse ker¹ duality. **No novelty is claimed.**

---

## 2. The six-factor example over L = ℚ(√13, √17)

E₁ = ℚ(√13), E₂ = ℚ(√17) and E₃ = ℚ(√221) are the three quadratic subfields, fixed by σ₁, σ₂, σ₃ ∈ G = Gal(L/ℚ) ≅ V₄. The groups are:
- S = ∏ Res_{Eᵢ/ℚ} SL₂;
- T = ∏ Res_{Eᵢ/ℚ} 𝔾ₘ;
- W = Z(S) = ∏ Res_{Eᵢ/ℚ} μ₂ ⊂ T;
- ε : W → μ₂, ε = ∏ N_{Eᵢ/ℚ}, the total parity;
- K = ker ε;
- H = (S×T)/{(k, k⁻¹)};
- H′ = (S×T)/W ≅ ∏ Res GL₂.

### 2.1 Ш¹(ℚ, K) ≅ 𝔽₂ [P, cross-checked]

As a Γ-module, W = ⊕ᵢ 𝔽₂[G/⟨σᵢ⟩]: three permutation orbits of size 2. Take the cohomology sequence of 0 → K → W → μ₂ → 0.

1. **δ is injective.** Every element of W(ℚ) = ∏ μ₂(Eᵢ) has ε = ∏ xᵢ² = 1, so δ : μ₂ → H¹(ℚ, K) is injective.
2. **Ш¹(ℚ, W) = 0.** By Shapiro, compatible with localization (H¹(ℚ_v, Res μ₂) = ⊕_{w|v} H¹(E_{i,w}, μ₂)), Ш¹(ℚ, W) = ⊕ Ш¹(Eᵢ, μ₂) = 0. The last equality is the Hasse principle for squares, valid by Chebotarev.
3. **Ш¹(ℚ, K) ⊂ im δ.** By steps 1–2, any class in Ш¹(ℚ, K) maps to 0 in H¹(ℚ, W), so it lies in δ(μ₂).
4. **δ(1) is locally trivial.** δ(1) vanishes at v iff ε_v : W(ℚ_v) → μ₂ is onto, iff some Eᵢ splits at v, iff D_v(L/ℚ) ≠ V₄. All decomposition groups are cyclic:
   - ∞: L is totally real;
   - unramified primes, including 2 (13 ≡ 17 ≡ 1 mod 4): D_v is cyclic;
   - 13: splits in E₂, since (17/13) = 1;
   - 17: splits in E₁, since (13/17) = 1.

The script confirms all of this. It also computes Ш¹_cyc(V₄, K) = 𝔽₂ by linear algebra, generated by δ(1). As a control, the class dies if V₄ itself occurs as a decomposition group.

The adelic lift is w ∈ W(𝔸) ⊂ T(𝔸). Its component w_v is (−1, 1) on a factor E_{i(v)} split at v, and trivial elsewhere. Then q(w) = q(u₀) ∈ Q(ℚ) for any u₀ with ε(u₀) = −1.

### 2.2 An explicit quadratic detecting character, ray-class modulus 28 [P, cross-checked]

**Criterion (Lemma 2.1) [P].** Let χ = (χ₁, χ₂, χ₃), with χᵢ a finite-order Hecke character of Eᵢ. Then χ|_{K(𝔸)} = 1 iff for every place v of ℚ there is a_v ∈ {0, 1} such that:
- χ_{i,w}(−1) = (−1)^{a_v} for every i split at v and both w | v; and
- χ_{i,w}(−1) = 1 for every i not split at v.

In that case χ(w) = (−1)^{Σ_v a_v}.

*Proof.* K(ℚ_v) = ker(ε_v | W(ℚ_v)), and W(ℚ_v) is an elementary abelian 2-group. On a split factor, ε_v is the product of the two coordinates; on a non-split factor it is trivial (x ↦ x² = 1). A character of W(ℚ_v) kills ker ε_v iff it equals ε_v^{a_v}. Finally ε_v(w_v) = −1 at every v. ∎

This is the **simplest explicit control** we know for the six-factor example: it is quadratic, defined over ℚ, ramified only above 2 and 7, and trivial at infinity.

**Proposition 2.2 [P].** Let ψ = χ₂₈ be the even quadratic Dirichlet character of ℚ(√7)/ℚ, so ψ_v(x) = (7, x)_v. Put χ₃ := ψ∘N_{E₃/ℚ}, the quadratic character of E₃(√7)/E₃. Then

  **χ := (1, 1, χ₃)**

satisfies χ|_{K(𝔸)} = 1 and χ(w) = −1. Moreover:
- χ₃ is quadratic and trivial at both real places;
- its conductor is exactly 28𝒪_{E₃}: 7 splits in E₃ and 2 is inert, with ψ having conductor exponent 2 at 2 and the base change unramified there;
- it factors through Cl_{28𝒪_{E₃}}(E₃) with **no infinite part**.

*Proof.* For a non-split factor, χ_{3,w}(−1) = ψ_v(N(−1)) = ψ_v(1) = 1. For a split factor, χ_{3,w}(−1) = (7, −1)_v. That symbol is −1 exactly at v ∈ {2, 7}. At v = 2, E₃ is inert, so no condition arises. At v = 7, E₃ is the *only* factor that splits (E₁ and E₂ are inert, because 13 and 17 are non-squares mod 7). So a₇ = 1, a_v = 0 for every other v, and χ(w) = −1 by Lemma 2.1. ∎

**Ideal description.** For a prime 𝔓 ∤ 14 of E₃ above p, χ₃(𝔓) = χ₂₈(N𝔓): this is (7/p) if p splits in E₃, (7/p) if p ramifies (p = 13, 17), and 1 if p is inert. The script tabulates these values for p < 80.

**Why the coupling is essential.** χ₃ alone is not the square of any character of E₃, because 7 is not a sum of two squares in E₃: (7, −1) = −1 at 𝔓₇. So one factor by itself is obstructed even locally. Lemma 1.6 nevertheless lifts the triple χ locally, because K(ℚ₇) only sees the product over the two places above 7.

**Control.** (χ₋₄∘N_{E₁}, 1, 1) is *not* trivial on K(ℝ). At ∞ all three factors split and their signs disagree. This shows that triviality on K(𝔸) must be checked at the archimedean places too; the script verifies the failure.

**Comparison with `8a9e537` Prop. 5.2.** We independently re-verified the order-4 character ω₃ of conductor 7𝒪_{E₃}:
- ε₃ = (15+√221)/2 has norm +1;
- the narrow class number of ℚ(√221) is 4, computed from cycles of reduced forms; with N(ε₃) = +1 this gives h = 2;
- χ(α₅) = (−25/7) = −1.

Order 4 is forced at modulus 7. At modulus 28 a quadratic character exists. By Conrad's Theorem 1.7(2) analogy, together with the Hilbert-symbol existence theorem (O'Meara 71:19), one can also force splitting at prescribed finite sets of places. We do not need that here.

### 2.3 Constructive algorithm for general (F, T, K, c) [P: termination by Theorem 1]

1. Compute u ∈ Q(F) with δ(u) = c, and local preimages t_v at the finitely many bad places v ∈ S. Off S, take t_v integral (Lemma 1.1).
2. Enumerate tuples of moduli 𝔪 = (𝔪ⱼ) by increasing norm. For each, enumerate characters of ∏ Cl_{𝔪ⱼ}(Eⱼ) (no infinite part, so χ_∞ = 1).
3. Test triviality on K(F_v) only for v | 𝔪 ∪ {bad places of K}. Elsewhere χ_v is unramified and K(F_v) ⊂ T(𝒪_v), so the condition is automatic.
4. Evaluate χ(t) = ∏_{v∈S∪|𝔪|} χ_v(t_v), and stop when χ(t) ≠ 1.

Each step is a finite computation. Termination holds because, by Theorem 1, [t_f] survives in some finite quotient of D, and every finite quotient is dominated by one of these ray-class quotients. No a priori bound on the modulus is claimed **[R]**. For the six-factor example the search ends immediately at 𝔪 = (1, 1, 28).

### 2.4 The application [P]

**Baseline.** Take ρᵢ := ρ_{11a1,ℓ}|_{G_{Eᵢ}}.
- These are geometric, with Hodge–Tate weights {0, 1} at every embedding.
- Their projective image is Zariski dense in PGL₂: the image is open by Serre, 11a1 being non-CM, and restriction to an open subgroup preserves this.
- Shapiro gives φ′ : G_ℚ → ᴸH′. Push φ′ through ᴸH′ → ᴸH to get φ₀. This is an **actual** global Ĥ-parameter: it is the parameter of the pullback along H → H′ of ⊠ᵢ BC_{Eᵢ/ℚ}(π_{11a1}).

**Twist.** In the dual groups, Ĥ = ∏₆ GL₂(ℂ)/⟨(−1, …, −1)⟩, Z(Ĥ) = Q̂, and ker(Ĥ → Ŝ) = Z(Ĥ). Put φ̃ := (ρ̄, det ρ · φ_χ) : G_ℚ → ᴸ(S×T). This is a homomorphism because φ_χ is a cocycle with values in the central T̂. Its properties:
- **Geometric and regular**: the twist has finite image.
- **Discrete**: S_φ̃ = Z_{Ŝ}(ρ̄) × T̂^Γ = Z(Ŝ×T̂)^Γ, since dense projective image gives trivial centralizer.

**Locally liftable.** At each v choose a finite-image local lift c_v ∈ Z¹(Γ_v, Q̂) of φ_χ|_v (Theorem 1(B)). Then c_v·φ₀|_{Γ_v} is a geometric lift of φ̃|_{Γ_v} to ᴸH.

**Not globally liftable.** Suppose φ : G_ℚ → ᴸH(ℚ̄_ℓ) satisfies ᴸπ∘φ ~ φ̃. Conjugating by a preimage in Ĥ, we may assume equality. Then c(γ) := φ(γ)φ₀(γ)⁻¹ lies in ker(Ĥ → Ŝ) = Z(Ĥ) = Q̂. c is a cocycle because Q̂ is central, and q̂∘c = φ_χ. This contradicts Theorem 1(B).

*Scope of the "no Weil lift" claim.* φ̃ is an ℓ-adic representation. Its GL₂ components come from the non-CM curve 11a1, and they are not known to come from any continuous W_ℚ → ᴸ(S×T)(ℂ). No complex Weil-group version of φ̃ is claimed, and none should be inferred. The equivalence between Weil and Galois lifts is used only for the torus cocycle c = φφ₀⁻¹, which any hypothetical ℓ-adic lift produces and which is forced to have finite image (Theorem 1(B)).

The proposal's sentence about the "central preimage of T̂" is therefore correct as written.

---

## 3. What the example does and does not imply

### 3.1 Automorphic side: the obstruction is central, hence abstract

Let σ ⊂ ⊠ BC(π_{11a1})|_{S(𝔸)} be cuspidal, and put σ̃ := σ ⊠ χ on (S×T)(𝔸). This is the automorphic counterpart of φ̃, with the unitary normalization ω_Π = 1.

**Proposition 3.1 [P].**
- (a) σ̃ is trivial on K_diag(𝔸).
  - For every v, σ̃_v **occurs as a constituent of the restriction**, to the image of (S×T)(ℚ_v), of some irreducible admissible π_{H,v}. π_{H,v} can be taken unramified at almost all v.
  - So an **abstract** admissible ⊗′_v π_{H,v} of H(𝔸) exists whose restriction contains σ̃ as a constituent.
  - We do **not** claim a literal extension, i.e. restriction *equal* to σ̃_v. That holds iff σ̃_v is stable under H(ℚ_v)-conjugation, which fails in general for SL₂ L-packets of size > 1.
- (b) No irreducible admissible representation π_H of H(𝔸) whose restriction to the image of (S×T)(𝔸) contains σ̃ as a constituent, even abstractly, is automorphic. This covers every irreducible subquotient of 𝒜(H), not only cuspidal ones.

*Proof.* (a) On K_diag: ω_σ̃(k, k⁻¹) = ω_Π(k)·(ω_Π χ)(k)⁻¹ = χ(k)⁻¹ = 1.

Locally, σ̃_v is a representation of the open normal subgroup π((S×T)(ℚ_v)) ⊂ H(ℚ_v). The quotient embeds in H¹(ℚ_v, K) and is finite abelian. Clifford theory gives an irreducible π_{H,v} whose restriction contains σ̃_v. That restriction is a finite sum of H(ℚ_v)-conjugates of σ̃_v, not σ̃_v itself in general.

At almost all v, take the unramified extension, which exists because:
- q(T(ℚ_v)) ∩ Q(ℤ_v) = q(T(ℤ_v)), since X_*(T)^{Frob} ↪ X_*(Q)^{Frob};
- so the unramified χ_v extends unramified to Q(ℚ_v).

(b) Let h₀ = [u₀, u₀⁻¹] ∈ **Z(H)(ℚ)** and g̃₀ = (w, w⁻¹) ∈ Z(S×T)(𝔸), so that π(g̃₀) = h₀. If π_H restricted contains σ̃, then ω_{π_H}(h₀) = ω_σ̃(g̃₀) = χ(w)⁻¹ = −1. But Z(H)(ℚ) ⊂ H(ℚ) is central and acts trivially on 𝒜(H): f(gz) = f(zg) = f(g). Hence ω_{π_H}(h₀) = 1 for every automorphic π_H. ∎

**Embedded versus abstract.**
- In the Wang SL₈ → PGL₈ control (`bed3f9e` §3), the defect element h = [diag(16, 1, …)] is *not* central. Labesse–Schwermer's argument then controls only the embedded restriction space ℛ(Π) ⊂ L²_cusp. Passing to the abstract representation σ needs multiplicity input, e.g. m_cusp(σ) = 1.
- In the six-factor example the defect is central, and the obstruction is already a statement about central characters. The would-be central character ω_σ̃, which descends to π(Z(S×T)(𝔸)) ⊂ Z(H)(𝔸), takes the value −1 at the rational point h₀ ∈ Z(H)(ℚ). So it has no automorphic extension to Z(H)(𝔸), and no multiplicity statement is needed.

Proposition 4.3 below says exactly when the defect is central.

### 3.2 Galois side: actual versus locally consistent

- **Actual parameter of S×T.** φ̃ is an actual global parameter of S×T, attached to the actual automorphic representation σ̃.
- **Only locally consistent for H.** As an H-object, φ̃ is only a compatible family of local Ĥ-parameters (c_v φ₀)_v. No global Ĥ-parameter has these localizations up to the twist ambiguity. The Ш² class ob(φ_χ) ∈ Ш²(ℚ, K̂) ≅ 𝔽₂ is the precise obstruction.
- **Twisting by Q̂-cocycles.** Every *actual* Ĥ-parameter lifting (ρ̄, det ρ·λ) has the form c·φ₀ with c ∈ Z¹(G_ℚ, Q̂). The corresponding automorphic representation is π_{H′}∘(H → H′) ⊗ (χ_c∘ab), where ab : H → H/S = Q and χ_c is defined as follows.
   - c is a continuous ℓ-adic cocycle.
   - **c is geometric whenever φ and φ₀ are**, by the following argument. (An earlier version argued "de Rham-ness can be tested on a power". That is false: if ψ = ⟨χ_cyc⟩^{1/2} on G_{ℚ_p}, then ψ² = χ_cyc·ω⁻¹ is de Rham, but ψ has Sen weight 1/2 and is not Hodge–Tate.)
     1. Conjugate φ so that φ and φ₀ have literally the same Ŝ-projection ρ̄.
     2. Then Φ := (φ, φ₀) takes values in the closed subgroup X ⋊ Γ, where X := {(h, h′) ∈ Ĥ × Ĥ : ad h = ad h′}.
     3. The map m : X ⋊ Γ → Z(Ĥ) ⋊ Γ, ((h, h′), γ) ↦ (h h′⁻¹, γ), is an algebraic homomorphism, because h h′⁻¹ is central. Explicitly, h₁γ(h₂)γ(h₂′)⁻¹h₁′⁻¹ = (h₁h₁′⁻¹)·γ(h₂h₂′⁻¹).
     4. c ⋊ id = m∘Φ. Φ is de Rham and finitely ramified because both components are (use the direct sum of faithful representations of the two factors).
     5. A de Rham representation stays de Rham after composing with an algebraic homomorphism, since de Rham representations form a Tannakian subcategory closed under ⊗, duals and subquotients. Hence c is geometric.
   - χ_c is then the algebraic Hecke character attached to c by the algebraic torus correspondence (as recalled in Buzzard–Gee §5; that section number was not re-checked).

   With this premise, matching at unramified places holds because Z(Ĥ) = Q̂ = (H^{ab})^. **[C]** at almost all places; we make no all-place or packet statement.
- **Both sides are obstructed together.** On this locus reciprocity for H holds where it should and fails exactly where it should. Both failures are detected by the same number χ(w) = −1.

### 3.3 Consequences for the general reduction

1. **Pull-back data are not enough.** One cannot define global H-parameters, or H-automorphic objects, as S×T-objects trivial on K(𝔸) that are locally extendable everywhere. The reduction H_der × Z(H)⁰ → H must carry the global Ш²(F, μ̂) / Ш¹(F, μ) condition.
2. **The phenomenon is generic, not exotic.** Corollary 4.2 below shows that whenever Ш¹(F, H_der ∩ Z(H)⁰) ≠ 0 and Z(H)⁰ is induced, *every* regular discrete actual parameter has a twist that is regular, discrete, geometric and locally liftable but not globally liftable.
3. **What is not implied:**
   - no counterexample to any Langlands conjecture, since both sides are obstructed together;
   - nothing about Blasius-type twists on H_der or about packet multiplicities;
   - nothing about the hard existence direction (exact-lift selection, M1 of the note) for actual parameters;
   - no support for `8a9e537` Theorem 6.2, which we did not audit;
   - no new obstruction: the example *realizes* Ш¹(ℚ, K) and is not an obstruction beyond it.
4. **Exponent 2 needs a Galois twist.** By Conrad Theorem 1.4(1) and Grunwald–Wang, exponent-2 obstructions over ℚ need the nontrivial Galois action on μ̂. The three-orbit coupling is the minimal way to get it (cf. `8a9e537` Thm 4.3, not re-audited here).

---

## 4. Further consequences and strengthenings proved in this pass

1. **Sharper exponent [P].** t^n ∈ T(F), not just t^{n²}. So [t_f] has order dividing n in D.
2. **Surjectivity onto Ш¹(F, K)^D with χ_∞ = 1 [P]** (Corollary 1.8). Every character of Ш¹(F, K) is realized by a finite-order Hecke character of T that is trivial at all archimedean places and trivial on K(𝔸). The kernel is **exactly** q*X_Q. This is now proved as Theorem 3(a); the extending character of Q need not be trivial at ∞ (Theorem 3(b)).
5. **Canonical isomorphism Θ : Ш²(F, K̂) ≅ Ш¹(F, K)^D via evaluation on adelic lifts [C]** (Theorem 3(d)). Agreement with Poitou–Tate is unresolved; the question is vacuous for Ш¹ ≅ 𝔽₂.
3. **Realization of all of Ш²(F, K̂) by finite-image T̂-parameters [C]** (Theorem 2). This holds for any induced T, uses only Tate's theorems, and needs no Chevalley.
4. **Quadratic detection in the six-factor example [P]:** χ = (1, 1, χ₂₈∘N_{E₃/ℚ}), conductor 28, coming from ℚ.

**Corollary 4.2 (Galois realization in general) [P, given Theorem 1].** Let H be connected reductive over F, with H_der simply connected and Z(H)⁰ = T induced. Put μ := H_der ∩ T. Let φ_H be an actual global parameter of H (Weil or ℓ-adic), and let 0 ≠ c ∈ Ш¹(F, μ). Let χ be the character from Theorem 1 for (T, μ, c). Then twisting the T̂-component of ᴸπ∘φ_H by φ_χ gives a parameter of H_der × T that:
- is regular, discrete or geometric if φ_H is;
- lifts to ᴸH at every place;
- has no global lift.

*Proof.* Z(Ĥ) is connected because H_der is simply connected, and Z(Ĥ) = (H/H_der)^ = (T/μ)^. Also ker(Ĥ → Ĥ_ad) = Z(Ĥ), and the map Z(Ĥ) → T̂ is q̂. The argument is then that of §2.4 verbatim. ∎

**Proposition 4.3 (central representability) [P].** In the setting of Corollary 4.2, if Ш¹(F, Z(H_der)) = 0, then every class of Ш¹(F, μ) is δ(h) for some h ∈ Z(H)(F). In that case the automorphic obstruction of §3.1 holds at the abstract level.

*Proof.*
1. π⁻¹(Z(H)) = Z(H_der × T). For fixed g, the commutator map into the finite group μ is constant on the connected group H_der × T, so g is central.
2. Hence 1 → μ → Z(H_der) × T → Z(H) → 1 is exact.
3. Since H¹(F, T) = 0, im(Z(H)(F) → H¹(F, μ)) = ker(H¹(F, μ) → H¹(F, Z(H_der))).
4. The image of Ш¹(F, μ) lies in Ш¹(F, Z(H_der)) = 0.

The argument of §3.1(b) applies with h in place of h₀ and the T-component of the lift in place of w. The relevant value is χ(z_T) = χ(t_{ι(c)}) ≠ 1, where ι : μ ≅ μ′ ⊂ T is (x, x⁻¹) ↦ x⁻¹. ∎

In the six-factor example, Ш¹(ℚ, W) = 0, which recovers h₀.

---

## 5. Errata found in the reviewed branch

1. **`bed3f9e` Theorem 1.4(1) and Executive Summary item 1 are false as stated.** They claim "Ш¹(F, μ) = 0 for every odd-order μ".
   - **Counterexample:** F = ℚ and L = L₇L₁₈₁, where L₇ and L₁₈₁ are the cubic subfields of ℚ(ζ₇) and ℚ(ζ₁₈₁).
   - All decomposition groups of L/ℚ are cyclic: 7 is a cube mod 181 (7⁶⁰ ≡ 1), and 181 is a cube mod 7.
   - Take K = ker(⊕ᵢ Res_{Eᵢ/ℚ} ℤ/3 → ℤ/3) over the four cubic subfields Eᵢ, so |K| = 3¹¹.
   - The §2.1 argument gives Ш¹(ℚ, K) = 𝔽₃. The script confirms Ш¹_cyc(C₃², K) = 𝔽₃.
   - The proof's error: the cyclic-Sylow argument only covers *cyclic* odd modules.
   - `8a9e537` repairs this ("restrict cyclic-Sylow vanishing precisely", §4.2). The Dynkin-type table for a *single* absolutely almost simple factor is unaffected.
2. **`8a9e537` Theorem 5.3(1).** The bound "[Q(ℚ_v) : q(T(ℚ_v))] divides |H¹(ℚ_v, K)| ≤ 2⁵ = 32" is wrong. At v = 2:
   - E₁ and E₃ are inert and E₂ splits, so |H¹(ℚ₂, W)| = 2⁴·2⁶·2⁴ = 2¹⁴.
   - H¹(ℚ₂, K) injects into H¹(ℚ₂, W), because ε₂ is onto on H⁰. Its image is the kernel of a map to H¹(ℚ₂, μ₂), which has order 8.
   - Exactly, |H¹(ℚ₂, K)| = 2¹¹, by Tate's local Euler characteristic |H¹| = |H⁰|·|H²|·|K| for a 2-group over ℚ₂ (script §G):
     - H⁰ = K^{σ₂} has order 8;
     - H²(ℚ₂, K) ≅ H⁰(ℚ₂, K′)^D, with K′ = Hom(K, μ₂) = 𝔽₂⁶/⟨(1, …, 1)⟩, also has order 8;
     - |K| = 32.

   Only finiteness is used, so the theorem is unaffected.
3. **Missing citation.** Both commits omit Conrad (see §1.5). In particular, `bed3f9e`'s 113 character coincides in substance with Conrad's Example 1.2.

Nothing else in `bed3f9e` was audited line by line beyond what the proposed theorem depends on: §1.1–1.2 (z-extension factorization and the Ш¹_π identification) and the 113 congruences, which are re-verified in the script.

## 6. Reproducibility

```
python3 research/reductive-reciprocity/checks/central_isogeny_referee.py
```

The script checks:
- splitting and decomposition groups for all primes < 20000;
- Ш¹_cyc for V₄ and for C₃² by linear algebra over 𝔽_p;
- Hilbert symbols and the place-by-place verification that χ_v = ε_v^{a_v} on W(ℚ_v), with a_v = [v = 7], for all places up to 2000 and ∞. Larger primes are covered by the unramifiedness argument in §2.2;
- the failing archimedean control;
- the order-4 data for ω₃;
- the 113 congruences;
- §G: the exact value |H¹(ℚ₂, K)| = 2¹¹, with the cross-check |H¹(ℚ₂, W)| = 2¹⁴;
- §H: the real-place exponent counterexample for ambient-lift Theorem 2.2;
- §I: the (M3) identity im(Jᵀ mod 2) = μ_H[2]^⊥ and the parity criterion (M3-reg) on its controls.

It prints `ALL CHECKS PASSED`.

---

## 7. Targeted review of `AMBIENT-LIFT-RECIPROCITY.md` at `9562faf`

The note was checked at branch head **`9562faf8144920360feb37f310d1ad443d8ef1c4`** of `review/neon-general-reductive-central-isogeny`, fetched for this pass. Only the four requested items are covered. Out of scope: Theorems 2.1 and 4.x, the WD/all-place tiers, and `split-sl-cyclic.md`.

| Statement | Verdict | Correction or extra premise |
|---|---|---|
| Thm 1.1(4): dual fiber-product (Cartesian) square | **Rigorous, given a convention** | Fix Γ-stable pinnings compatibly along ι₁ and γ_sc, so the dual maps are literal Γ-equivariant homomorphisms. Replace "five-lemma" by the direct argument of §7.1. |
| Thm 1.1(2) | Rigorous | Wording: the kernel is finite because it is central in the semisimple group (H₁)_der, not because it lies in Z(H)×1. |
| Lemma 2.3: Chevalley archimedean extension | **Rigorous** | None. Chevalley is exactly the needed input. |
| Thm 2.2(1)(a): CM factors | Rigorous given a premise | State that the archimedean parameter of the constituent π_{H₁,v} is ᴸι₁ of the ambient parameter. |
| Thm 2.2(1)(b): totally real factors | **Incorrect as written (factor 2)** | α_{i,w}(x) = \|x\|^{c−ā_w}, and ω^targ_{i,w}(x) = \|x\|^{n_i c} sgn(x)^{ε_w}. |
| Thm 2.2(2) | Rigorous given (1) and the algebraic torus correspondence | — |
| Thm 3.3: odd-index coupling | **Rigorous under its hypotheses**, including non-simply-connected H_der | "Unconditionally" should read "given Patrikis Hyp. 3.2.4". Add two clarifying sentences (§7.3). |
| Thm 3.4, (M3) | **Exactly necessary and sufficient for Step 3**, but stated on constructed data | Replace by the intrinsic (M3-reg). "Automatic for SO₄" needs archimedean weight matching, which is not in weak `gln`. |
| Thm 3.4, (M2) wording | Harmless | Refer to the cone over the components of G_{φ̄_i} in GL_{n_i}; no linear lift exists over F in mixed parity. |

### 7.1 The dual fiber-product isomorphism

Let Φ := (pr₁, ι̂₁) : M̂ × Q̂₁ → M̂ ×_{Ŝ_sc} Ĥ₁.

- **Φ lands in the fiber product.** γ̂_sc∘ι̂₁ = ad∘pr₁, being dual to ι₁∘γ_sc = (incl_{S_sc}, 1); this uses that γ_sc(S_sc) = (H₁)_der dies in Q₁.
- **Injective.** Suppose Φ(x) = 1. Then x ∈ ker ι̂₁ = ν̂₁(D̂_M). Now pr₁∘ν̂₁ is the inclusion Z(M̂) ⊂ M̂: it is dual to ν₁|_{M×1} = ab_M, and Z(M̂) = D̂_M is connected because M_der is simply connected. So x = 1.
- **Surjective.** Given (m, h) with ad m = γ̂_sc h, choose x with ι̂₁x = h. Then m = pr₁(x)·d with d ∈ D̂_M, and x·ν̂₁(d) ↦ (m, h).
- **Isomorphism.** In characteristic 0, a bijective homomorphism of smooth groups is an isomorphism.

**Premise.** The identity on D̂_M and literal commutativity need dual maps chosen compatibly with fixed Γ-stable pinnings. This is possible because ι₁ and γ_sc have normal image (Borel, *Automorphic L-functions*, §2.5). Otherwise the squares commute only up to conjugacy.

With that convention, the parameter consequences hold:
- lifts of φ_{H₁} correspond to lifts of φ_sc;
- the ambient parameter is de Rham, or L-algebraic, iff both components are, via a closed embedding into ᴸM ×_Γ ᴸH₁.

### 7.2 Lemma 2.3 and the real-place exponent in Theorem 2.2

**Lemma 2.3 is correct.**
- The character is trivial on E^× ∩ (E_∞^× K_f) = 𝒪_E^×.
- (E^× E_∞^× K_f)/E^× has finite index in C_E.
- The character extends by divisibility of ℂ^×, and continuity is automatic because the subgroup is open.
- Chevalley is indispensable: the lemma is equivalent to every finite-order character of 𝒪_E^× being continuous for the congruence topology.

**The real-place error.**
- Local reciprocity W_ℝ^{ab} ≅ ℝ^× restricts on W_ℂ = ℂ^× to the norm z ↦ z z̄. So |x|^s on ℝ^× corresponds to (z z̄)^s = z^s z̄^s.
- Neon's α_{i,w}(x) = |x|^{2(c−ā_w)} therefore shifts each exponent pair (a_j, b_j) by 2(c − ā_w), not by c − ā_w.
- As a result Π_i ⊗ α_i∘det is **not L-algebraic** in general. Script §H gives exponents 7/6 and 1/6.

**Correction.**
- Set α_{i,w}(x) := |x|^{c−ā_w}. The shifted exponents are then (ã_j + c, −ã_j + c) ∈ ℤ², as intended.
- Correspondingly ω^targ_{i,w}(x) = |x|^{n_i c} sgn(x)^{ε_w}, with parallel exponent n_i c ∈ {0, n_i/2} ⊂ ℤ.
- The unit argument is unchanged: |N u| = 1, and ω_{Π_i,∞}(𝒪^×) is finite.

So (1)(b) is correct after this one-line fix. The CM case (a) works with z and z̄ exponents directly and is unaffected.

**Premise to state in (1).** The archimedean L-parameter of the H₁(F_v)-constituent of Π′_{amb,v} is ᴸι₁ of the ambient parameter, i.e. Langlands' real classification is compatible with restriction along the normal injection ι₁. This is used to deduce that ω′_{Q₁} is L-algebraic.

### 7.3 Theorem 3.3: odd-index coupling and Hodge symmetry

**Step 1.** X*(T_H) = {(λ_S, λ_T) : λ_S∘p_S = λ_T∘p_T on K}. This is correct with the K_diag inverse convention. θ_τ = λ_{S,τ}|_W is Patrikis' θ, namely the class of the projective Hodge–Tate cocharacter in X*(T_S)/ℤΦ = X*(W).

**Step 2.** For φ_T, Patrikis [1306.1242, Lemma 5.3(1)], checked at the source, gives HT quasi-cocharacters independent of τ when F has a real embedding. So θ_τ − θ_{τ′} ∈ X*(W/K).
- This is the **only** place where a non-simply-connected H_der enters. For k ∈ μ_H = ker p_T one gets λ_{S,τ}(k) = 0 for every τ. Correct.

**Step 3.** 2θ_τ ≡ −w_i (mod n_i) is correct. Two points should be made explicit:
- (i) V_top is the Cartan component of Sym^{n_i}(V₁) ⊗ det⁻¹. So for every Borel its highest weight is n_i·(highest weight of V₁) − det, and both extremal τ-HT weights are n_i h − Σ_j h_{τ,j} ≡ −θ_τ (mod n_i).
- (ii) If F′_cm is totally real, then c = id, and the hypothesis still yields the congruence.

Linear disjointness of F and F′_cm over E₀ holds because F′_cm/E₀ is Galois. E₀ is totally real, being a subfield of a CM field that has a real embedding.

**Step 4.** Patrikis [1306.1242, Prop. 5.5], checked at the source, applies to: F with at least one real embedding, a central torus kernel, and arbitrary (possibly disconnected) monodromy. Its conclusion is that a geometric lift exists iff θ_{ρ,τ} is independent of τ.

So conclusion (2) and both examples are correct:
- [W : K] = 9 for (SL₆×SL₆×𝔾_m)/(μ₂×μ₂);
- X*(W/K)[2] = ℤ/2 for SO₄.

### 7.4 Theorem 3.4: the (M3) kernel condition

**Setup.** Put β := (ω^{(K,0)}∘j₂)·ω_{Π^{(K)}} on T_W(𝔸_F) = C_F^r. Base change gives β∘N_{F′/F} = 1, so β = χ^b for some b ∈ 𝔽₂^r, where χ = χ_{F′/F}. The available adjustments are:
- ω ↦ ω·χ^a with a ∈ 𝔽₂^d, which changes b by Jᵀa;
- Π_i ↦ Π_i ⊗ χ, which changes b by n_i e_i. This is zero for even n_i, and μ_{n_i}[2] = 1 for odd n_i, so it never matters.

**M3 is exactly right.**
- ker(J mod 2) = μ_H[2], so im(Jᵀ mod 2) = μ_H[2]^⊥ (script §I).
- Hence Step 3 succeeds **iff** ⟨b, c⟩ = 0 for all c ∈ μ_H[2].
- Since F′ is CM, χ_v = sgn at each real place v. Evaluating at c placed at v gives (−1)^{⟨b,c⟩} = β_v(c) = ω_{Π,v}(c), because j₂(c) = 1.
- So (M3) is necessary and sufficient for Step 3.
- Moreover, ω_{Π,v}(c) for c ∈ μ_H[2] does not depend on K, on the descent choice, or on the λ-twists of Step 4. Each of these changes ω_{Π_i} by an n_i-th power, which is trivial at −1 for even n_i. So (M3) is an invariant, and the Step 4 patching is consistent with it.

**Genuine gaps.**
- (i) (M3) is stated in terms of the constructed Π, not φ_H.
- (ii) "Automatic for SO₄" is not justified under weak `gln`. Computing ω_{Π_i,v}(−1) needs Π(r_i)_∞ to be of the regular discrete-series type dictated by the HT weights of r_i. That is the `MatchesWeights` clause of strong `IsCompatible`.

**Under that premise:**
- For a regular GL_n(ℝ) parameter with n even, det Ind_{W_ℂ}^{W_ℝ}ψ = ψ|_{ℝ^×}·sgn. So ω(−1) = ∏_{j≤n/2} (−1)^{h_j − h_{n+1−j} + 1} = (−1)^{θ_i + n_i/2}.
- Ĥ-L-algebraicity gives θ_τ|_{μ_H} = 0, i.e. Σ_{i : c_i = −1} θ_{i,τ} ≡ 0 (mod 2).

**Proposed replacement**, under the regular discrete-series premise:

> **(M3-reg)** every c ∈ μ_H[2] has an even number of coordinates c_i = −1 lying in factors with n_i ≡ 2 (mod 4).

Controls (script §I):
- SO₄ satisfies (M3-reg): two coordinates, both with n_i = 2.
- (SL₆×SL₆×𝔾_m)/(μ₂×μ₂) satisfies it.
- **(SL₂×SL₄)/μ₂,diag fails it.** There the invariant is −1, no choice changes it, and Step 3 of Theorem 3.4 provably fails.
- PGL₂ fails it, consistently. A weight-k discrete series with trivial central character needs k even, which is C-algebraic, not L-algebraic. Theorem 3.4 is not needed for PGL₂ anyway.

**Scope of (M3-reg).** It is stated for **split** Q₁, where ker(J mod 2) = μ_H[2]. For induced Q₁, replace μ_H[2] by C(H) := {c ∈ 𝔽₂^r : M(j₂)c ≡ 0, c_i = 0 for odd n_i} (§8.2). C(H) can be nonzero even when μ_H = 1.

**Effect on the tiers.**
- Tier (b) for SO₄: correct once (M3-reg) is derived, since `MatchesWeights` is available there.
- Tier (a) for SO₄: needs archimedean weight matching for Π(r_i), or regularity of Π(r_i)_∞, as an **additional premise**.

**Not re-audited:** Steps 2 and 4 (which rely on `split-sl-cyclic.md`) and the tier (b) WD claims. The Serre zero-density step looks right: the Zariski closure over a finite extension has the same identity component, so its components are components of G_{φ̄_i}, and (M2) transfers.

### 7.5 Addendum: branch head `1df4d08` (appeared during this pass)

After §§7.1–7.4 were written against `9562faf`, Neon's branch advanced to **`1df4d08e7a13e07496f2eae67319d059fb794fb8`** ("fix real normalization, induced Q1 patching, equivariant lattice criterion, …"). A targeted reading of the same items there gives the following.

- **Theorem 2.2 real places: fixed as proposed.** The note now uses α_{i,w}(x) = |x|^{c−ā_w} and ω^targ = |x|^{n_i c} sgn^ε.
- **(M3) has been replaced by Neon's (M3′),** the mod-2 system M(j₂)ᵀb + diag(n_i)c ≡ a. For split Q₁ this is the same criterion as §7.4: im(Jᵀ mod 2) = μ_H[2]^⊥, and the odd-n_i twists are inert.
  - Neon's Remark 3.4.1, Case 1, now states that the SO₄ sign condition is forced only for discrete-series Π_i. This is the premise identified in §7.4.
  - That premise is still not supplied by weak `gln` (no `MatchesWeights`), so the weak-tier SO₄ claim still needs it as an explicit hypothesis.
  - Our (M3-reg) gives the general form of the forced sign under that premise, with the failing control (SL₂×SL₄)/μ₂.
- **Not reviewed:** the new Theorem 3.3 ("equivariant lattice criterion"), including its claim 𝒟(H) = 0 for the six-factor V₄ group over ℚ; Proposition 3.5 (odd-degree nonsplit Q₁); and the induced-Q₁ extension of Theorem 3.4.
- **Possible tension with §2.4, flagged but not resolved.** The new Theorem 3.3 claims every Hodge-symmetric geometric Ĥ-parameter of the six-factor V₄ group lifts geometrically to ∏ Res GL₂ over ℚ. There is no contradiction: our twisted φ̃ is not an Ĥ-parameter at all (§2.4), and the baseline φ₀ comes from ∏ Res GL₂ by construction.

---

## 8. Neon's new results at `1df4d08`: Theorem 3.3 (lattice criterion), Theorem 3.4 (induced Q₁), Proposition 3.5

Checked at branch head **`1df4d08e7a13e07496f2eae67319d059fb794fb8`**. Only material not covered in §7.5 is treated here. Neon's reverse mixed-parity work and Astra's exceptional descent are out of scope.

### 8.1 Theorem 3.3: the equivariant lattice criterion

**What is correct [C: Patrikis 1306.1242, Lemma 5.3(1) and Prop. 5.5; Hodge symmetry where stated].**
- Steps 1–4 hold: the coupling λ_{S,τ̃}|_K = λ_{T,τ̃}|_K, the parallel-weight argument for T induced from fields with a real embedding, and the 2-torsion from Hodge symmetry.
- Eq. A and Eq. B hold. Eq. B is in fact a consequence of Eq. A together with the equivariance θ_{τ̃∘g} = g⁻¹θ_{τ̃}.
- Conclusion (2)(i) and conclusion (2)(ii) are correct as **sufficient** criteria.

**Six-factor V₄ control: correct, and Hodge symmetry is not needed [P].**
- Neon's computation 𝒟(H) = 0 is right (script §J).
- More directly: the coupling forces θ_{τ̃} ∈ λ_T|_W + X*(W/K). Here λ_T|_W = (w₁, w₁, w₂, w₂, w₃, w₃) mod 2 and X*(W/K) = ⟨(1, …, 1)⟩, and both lie in X*(W)^Γ.
- So θ_{τ̃} is Γ-invariant for **every** geometric Ĥ-parameter, with no Hodge-symmetry hypothesis. Over ℚ this makes θ_{φ̄_i,ν} constant in ν, and Patrikis Prop. 5.5 gives the geometric lift to ∏ Res GL₂.

**Single-real-quadratic contrast: incorrect as stated.**
- Neon's 𝒟 ignores the affine coupling constraint θ|_K ∈ p_T*(X*(T)^Γ).
- For H′ = (Res_{E/ℚ}SL₂ × Res_{E/ℚ}𝔾_m)/μ₂ (rational μ₂, diagonal p_T): X*(T)^Γ = {(w, w)}, which restricts to 0 on K. So θ₁ + θ₂ ≡ 0 (mod 2), i.e. θ₁ = θ₂.
- **Every** geometric ᴸH′-parameter therefore has constant parity and lifts (Patrikis Prop. 5.5). 𝒟(H′) = 𝔽₂ is a non-sharp artefact, and **no** obstructed parameter exists for H′.

**Proposed sharp invariant.**
- Put C := res_K⁻¹(p_T*(X*(T)^Γ)) ⊂ X*(W), a subgroup.
- Put 𝒟♯(H) := C/(C ∩ X*(W)^Γ), and with Hodge symmetry 𝒟♯_HS(H) := (C ∩ B′)/(C ∩ X*(W)^Γ), where B′ = {θ : (g−1)θ ∈ X*(W)[2] ∀g}.
- Over ℚ, either 𝒟♯ = 0 or (under Hodge symmetry) 𝒟♯_HS = 0 suffices for the conclusion. Each refines 𝒟(H) = 0.
- Values: 𝒟♯(H′) = 0, 𝒟♯(Dot) = 0, 𝒟♯(Res_{E/ℚ}SL₂) = 𝔽₂ (script §J).

**A genuinely obstructed single-quadratic example [C, sketch], for H = Res_{E/ℚ}SL₂ with E real quadratic and M/E CM quadratic.**
1. Lemma 2.3 (Chevalley) gives a Hecke character β of M with infinity types z¹z̄⁻¹ and z²z̄⁻² at the two complex places; these have finite image on 𝒪_M^×.
2. β|_{𝔸_E^×} has finite order. Multiplying β by a finite-order extension κ of its inverse from C_E to C_M (C_E ↪ C_M is a closed embedding) arranges β|_{𝔸_E^×} = 1, hence ββ^c = 1.
3. The projective dihedral representation φ̄ : G_E → PGL₂ with φ̄|_{G_M} = [diag(β_ℓ, 1)] is geometric. Its θ-invariants are 1 and 0 (mod 2) at the two real embeddings, so it is mixed parity.
4. By Patrikis Prop. 5.5 (E has a real embedding), φ̄ has no geometric GL₂-lift. So Ind_{G_E}^{G_ℚ}φ̄ is a geometric ᴸH-parameter with no geometric lift to ᴸRes_{E/ℚ}GL₂.

This is consistent with Patrikis Cor. 5.10, checked at the source.

### 8.2 Theorem 3.4 for induced Q₁ and restriction-of-scalars factors

**Correct [P/C].**
- **Norm matrix.** Hom_F(Res_E𝔾_m, Res_D𝔾_m) = ℤ[Γ_D\Γ/Γ_E], i.e. one factor λ of E ⊗_F D for each double coset. χ_D∘φ_{j,i} = χ_E^{M(j₂)_{j,i}} follows from N_{L_λ/E}(x) = x^{[L_λ:E]} for x ∈ E.
- **Step 2.** The "if and only if" is correct. The descents of B_i are exactly Π_i ⊗ χ_{K,E_i}^{c_i}, those of ω_{D_j} are exactly ω_{D_j}·χ_{K,D_j}^{b_j}, and the class of a in 𝔽₂^r / im(M(j₂)ᵀ, diag n_i) does not depend on choices.
- **Twisted Satake step.**
  - Lifting along ν̂₁ gives the twisted equations.
  - Each cycle product satisfies Z_{i,u} M_{i,u} ∼ M_{i,u}, so Z_{i,u} = 1 when tr M_{i,u} ≠ 0.
  - The "cyclic Hilbert 90" is the elementwise statement: on an orbit of length f, where Frob^f acts trivially on coordinates, (z_k) is t·Frob(t)⁻¹ iff ∏ z_k = 1. It is **not** a group-cohomology vanishing Ĥ⁻¹(⟨Frob⟩, Ind ℂ^×), which can be nonzero.
  - The conclusion α_{D_j,w}(ϖ_w) = 1 is then correct.
- **Componentwise comparison.** This is correct and uses only rank-one reciprocity over D_jL. A Hecke character with |ψ(𝔭)| = 1 on a density-one set is unitary, and then trivial if ψ(𝔭) = 1 there. No strong multiplicity one for tori is used.
- **(M2′).** (M2′) is adequate as stated: N₀ contains the component fields, so each coset of the identity component is irreducible, and Serre's zero-density theorem applies.

**(M3′) versus (M3-reg), tested on an even-degree induced torus.**
- **Duality.** im(M(j₂)ᵀ, diag n_i) mod 2 = C(H)^⊥ with C(H) := {c : M(j₂)c ≡ 0, c_i = 0 for n_i odd}. So the correct generalization of (M3-reg) pairs a against C(H), not against μ_H[2]. For split Q₁, C(H) = μ_H[2].
- **The test group: H = (SL₂ × Res_{D/F}𝔾_m)/μ₂, [D:F] = 2 (Neon's Remark 3.4.1, Case 2).**
  - **Q₁ is misidentified in the note.** dim H₁ = 6, so dim Q₁ = 3, and Q₁ = (Res_{D/F}𝔾_m × 𝔾_m)/μ₂ ≅ Res_{D/F}𝔾_m × 𝔾_m, with j₂(z) = (z⁻¹, z²). So M(j₂) = (−2, 2)ᵀ ≡ 0 and C(H) = 𝔽₂ although μ_H = 1. Neon's conclusion "image 0" survives (script §K).
  - **The sign argument is wrong.** "N(D_w^×) = ℝ_{>0} forces ω_{Q₁,v}(−1) = +1" does not hold. The relevant value is ψ_w(−1), where ψ is the Res_{D/F}𝔾_m-component, a character of D_w^× = ℂ^× when D is CM at v. For infinity type z^p z̄^q it equals (−1)^{p+q}.
  - **The example is vacuous for mixed parity [P].** Ĥ = {(g, x₁, x₂) : det g = x₁x₂} ⋊ Γ, so every Ĥ-parameter is a pair (ρ, ψ) with det ρ = ψ∘Ver. Thus ρ is **already a GL₂-lift**, and Theorem 3.4 is never needed. At a real v where D is CM, det ρ(c_v) = ψ(c_v²) = 1, so ρ is even there.
  - Under the regular discrete-series premise the (M3′) value is −1. This is consistent with the non-existence of odd regular such ρ, not a new obstruction.
- **Intrinsic value.**
  - For c ∈ C(H), ⟨a, c⟩ is the sign of ω_Π·(ω_{Q₁}∘j₂) at an element e_c built from −1's at real places.
  - The ω_Π factor is computable from φ_H under the premise below.
  - The ω_{Q₁}∘j₂ factor is computable from upstairs data when j₂(e_c) is a norm from F′_v. That holds when the relevant D_j are CM at v, or j₂(e_c) = 1 as in the split case.
  - Otherwise, e.g. a D_j with real places over v, it is a genuine real-sign datum not forced by φ_H. Neon's Remark 3.4.1 says the same, correctly.

**Strong-tier archimedean parity: an additional premise is needed.**
- In the pinned `gln` [`WeilDeligne/Statement.lean`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean), checked at the source, `IsCompatible` has two archimedean clauses:
  - `hodgeTate`, which gives Hodge bases matching HT weights at every τ;
  - `sign`, which concerns ρ(c) at **real** τ of the base field of the pair (ρ, ψ).
- In Theorem 3.4 the pairs (r_i, Π(r_i)) live over the **CM** fields E′_i, so `sign` is vacuous.
- The real-place signs of the descended Π_i come only from three ingredients:
  - `hodgeTate` over E′_i;
  - archimedean compatibility of cyclic base change;
  - **the premise p_k ≠ q_k for every Hodge-basis index** (no self-conjugate characters of W_ℂ), which makes the W_ℝ-descent unique.
- That premise is not a `gln` statement. Without it, 1-dimensional W_ℝ-pieces carry an undetermined sign.
- So both tiers need it, or an explicit real-sign hypothesis, wherever (M3′) is not automatic.

### 8.3 Proposition 3.5: odd-degree splitting fields

**Part 1: correct [C: Tate–Nakayama].**
- **Restriction–corestriction.** Along E′_Q/F′ the two maps are Γ(F′/F)-equivariant: E′_Q/F is Galois with group Gal(E_Q/F) × C₂, and K is disjoint from E_Q. Their composite is multiplication by d_Q, which is invertible on the 2-torsion group Ĥ⁻¹.
- **Vanishing upstairs.** Q₁ splits over E_Q, so C_{Q₁}(E′_Q) ≅ C_{E′_Q}^{dim Q₁} with coordinatewise σ-action, and Ĥ⁻¹(C₂, C_{E′_Q}) ≅ H₂(C₂, ℤ) = 0. Hence Ĥ⁻¹(C₂, C_{Q₁}(F′)) = 0.
- **Norm-image topology.**
  - Locally the norm is open: the trace on Lie algebras is surjective. At almost all places N(Q₁(𝒪_w)) = Q₁(𝒪_v) by Lang.
  - So N(C_{Q₁}(F′)) is an open subgroup, of finite index by Tate–Nakayama.
  - The induced map is open by the open mapping theorem for σ-compact groups. So a σ-invariant character descends continuously and extends.
- **Descent ambiguity.** Ĥ⁰ ↪ (X_*(Q₁)/2)^{Gal(E_Q/F)}. For odd order, invariants equal coinvariants, so the ambiguity group is Hom_Γ(X_*(Q₁), 𝔽₂), as claimed.

**Part 2: correct [C: Langlands Thm 2; Voskresenskiĭ; Sansuc; Kottwitz (3.4.4.1)].** Precise form:
- The continuous characters of C_T(L) trivial on a density-one set of places are exactly those trivial at every place with **cyclic** decomposition group in E_QL/L. This group is the image of Ш¹_ω(G, T̂(ℂ)) ≅ Ш²_ω(G, X*(T)) ≅ H¹(L, Pic X̄) under Langlands' map.
- The kernel of that map is ker¹(W_L, T̂) ≅ Ш²(L, X*(T)) ≅ Ш¹(L, T)^D, so the quotient is A(T_L)^D.
- How the density condition reaches the cyclic subgroups:
  - restriction to the splitting field kills φ, by rank-one density;
  - inflation–restriction then lands φ in H¹(G, ·);
  - Chebotarev realizes every cyclic subgroup of G as some D_v with v in the density-one set.
- So "strong multiplicity one for T_L ⇔ A(T_L) = 0" is correct, with SMO meaning "trivial on a density-one set ⇒ trivial". No general-torus SMO is assumed.

**Part 3: correct in outline [C].**
- A(Q_{1,L}) = 0 whenever all decomposition groups of E_Q/F are cyclic, because then Ш²_ω ⊆ Ш².
- For nonsplit unramified Q₁ the twisted Satake step still gives α_v = 1: unramified characters correspond to Frob-coinvariants of Q̂₁, and a coboundary has trivial class.
- "Verbatim" also needs the decomposition C_{Q₁}(F)/N_{L/F} ≅ ((X_*/2)^{Gal(E_Q/F)})^{⊕2}, indexed by Gal(L/F) = C₂ × C₂, together with its functoriality under j₂. This should be written out; it does hold by odd-degree restriction–corestriction.

**Part 4: examples correct [P, script §L].**
- **Q(ζ₈) benchmark.** D₂ = V₄ is the only non-cyclic decomposition group. A = ℤ/2.
- **C₃² example: verified.**
  - 13 is a cube mod 7 (6 = 3³), so 13 splits in L₁ and D₁₃ = C₃.
  - 7 is not a cube mod 13 (7⁴ ≡ 9), so 7 is inert in L₂ and totally ramified in L₁. Hence D₇ = C₃², the unique non-cyclic decomposition group.
  - Tate's criterion gives Ш¹(R¹) = 0, because restriction H³(G, ℤ) → H³(D₇, ℤ) is the identity. So A(R¹_{L₃/ℚ}𝔾_m) ≅ H³(G, ℤ)^D ≅ H₂(C₃², ℤ) = ℤ/3.
  - η = ζ₃^{inv₇(·)} is well defined on the rational points by the reciprocity sum: H₂ of a cyclic group is 0.
- **Behaviour over auxiliary fields: verified.** Over L = K_aK_b:
  - [L_w : ℚ₇] divides 4, which is coprime to 9, so D_w(L₃L/L) = C₃² persists.
  - Hence A(Q_{1,L}) = ℤ/3.
  - Norm∘restriction is multiplication by [L_w : ℚ₇], a unit mod 3, so η∘N_{L/ℚ} remains nontrivial of order 3.

**Missing Lemma.** Neon's framing of the residual problem as A(Q_{1,L})^D-ambiguity is correct. The parenthetical "holds whenever Π_{v₀} has trivial local self-twist group" is unproved **[R]**.

### 8.4 Summary table for `1df4d08`

| Statement | Status | Exact repair or premise |
|---|---|---|
| Thm 3.3 Eq. A/B and criterion (2)(i)/(ii) | **Proved** (given Hodge symmetry, Patrikis 5.3/5.5) | — |
| Thm 3.3, six-factor V₄ control | **Proved**; Hodge symmetry superfluous | θ_{τ̃} ∈ λ_T\|_W + X*(W/K) ⊂ X*(W)^Γ |
| Thm 3.3, single-quadratic contrast H′ | **Incorrect** | Coupling forces θ₁ = θ₂, so no obstructed parameter. Use 𝒟♯. The genuine example is Res_{E/ℚ}SL₂ (§8.1). |
| Thm 3.4 norm matrix, Step 2 "if and only if", twisted Satake, componentwise comparison | **Proved** | Rephrase "cyclic Hilbert 90" as the elementwise statement |
| Thm 3.4 (M3′) | **Correct as an exact condition** | Its dual group is C(H), not μ_H[2] |
| Remark 3.4.1 Case 2 | **Incorrect** in Q₁ and in the sign argument; conclusion "image 0" survives | Q₁ ≅ Res_{D/F}𝔾_m × 𝔾_m, M = (−2, 2)ᵀ. The example is vacuous: Ĥ-parameters already lift to GL₂. |
| Strong-tier real parity | **Requires a premise** | p_k ≠ q_k at real places, or an explicit sign hypothesis. The `gln` `sign` clause is vacuous over CM E′_i. |
| Prop 3.5(1) | **Proved** | — |
| Prop 3.5(2) | **Proved** (Voskresenskiĭ/Sansuc/Kottwitz) | — |
| Prop 3.5(3) | **Conditional on the write-up** | Spell out the C₂×C₂ decomposition and its j₂-functoriality |
| Prop 3.5(4), both examples | **Proved** (script §L) | — |
| Missing Lemma, self-twist clause | **Unproved** | — |
| This report §3.2 (old) | **Incorrect argument**, true conclusion | Replaced by the fiber-product argument above |

---

## 9. Neon's `REVERSE-MIXED-PARITY-DESCENT.md` at `2cec89c`

Scope: the priority items only. The note depends on `split-sl-cyclic.md`, which is not audited here; that file supplies the fixed projective β_i and their matching.

### 9.1 Steps 1–2 (Prop. 1.2, Lemmas 1.1, 2.1, 2.2, Prop. 2.3): correct [C]
- **Lemma 1.1.** Ĵ = Ĥ·Z(Ĵ), because Ĵ_der ⊂ ker k̂_q = Ĥ.
- **Powered Satake, Prop. 1.2(3).** The twists ν̂₁(α_w(ϖ_w)) lie in ker ι̂₁. Unramified base change gives t(B′_{i,w}) = α_{i,w}(ϖ_w)·t(Π_{i,v})^{f_w}. So φ_E(Frob_w)^{ss} ∼ t(π_{H,v})^{f_w} in Ĥ, using Lemma 1.1.
- **Lemma 2.1 (central cancellation).** Lift the conjugator to M̂ × Q̂₁ (Q̂₁ is central there) and compare traces. Correct.
- **Serre density step.** Each Zariski component of the closure of r_{i,E}(G_E) is λ·G̃⁰ with λI in it, because the projective monodromy is connected. So the trace is not identically zero on any component, and Serre's theorem applies.
- **Prop. 2.3.**
  - (1) c is a homomorphism because C is central.
  - (2) The centralizer equals C: a twist character trivial where tr ≠ 0 is trivial, then apply Schur.
  - (3) The C/C² class is the standard obstruction to extending from an index-2 subgroup. It is independent of choices, as checked.
  - (4) C/C² = π₀(C)/2, which vanishes iff |μ_H| is odd.

### 9.2 Lemma 4.2 (inert-Frobenius squaring): correct [C]
- **Setup.** v is inert in E and split in E′₂, so s := Frob_v ∉ G_E and s² = Frob_w.
- **Projective matching** β(Frob_v)^{ss} ∼ ad t(π_{H,v}) comes from Prop. 1.2(3) for E′₂, at a degree-1 place, together with β|_{G_{E′₂}} = ad∘φ_{E′₂} literally.
- **Jordan parts.** T² = z₀φ_E(s²) with z₀ central semisimple, so (T^{ss})² = z₀φ_E(s²)^{ss}. Lifting the Ĥ_ad-conjugator gives gT^{ss}g⁻¹ = u·t(π_{H,v}) with u ∈ C.
- **Squaring.** Squaring and using powered Satake gives (z₀u⁻²)·x ∼ x, where x = φ_E(Frob_w)^{ss}.
- **Conclusion.** Lemma 2.1 applies because the M̂-components α_{i,w}(ϖ_w)·t(Π_{i,v})² have nonzero trace. So z₀ = u² ∈ C².
- **Density.** The trace condition fails only on a density-0 set: Z_i = {tr(g̃²) = 0} misses 1, and β(coset) is Zariski-dense in the connected G_{β_i}. So the admissible v have density 1/4.
- **Consistency with Neon's warning control** (the weight-3 form with nebentypus χ₋₇): that form has no ambient lift on PGL₂, so hypothesis (3) of the lemma fails for it. There is no contradiction.

### 9.3 §3 patching and the passage from adjoint to H: correct [C]
- **Fields.** γ_{a,b} = φ^{(a)}/φ^{(b)} is a C-valued homomorphism. It vanishes on G_L, L = E_aE_b, by central cancellation at degree-1 primes of L and Lemma 2.2. So γ_{a,b} ∈ Hom(Gal(L/F), C[2]).
- **Patching.** The splitting γ₁γ₂ is unique. The triple intersection Hom(E₁E₃) ∩ Hom(E₂E₃) = Hom(E₃) holds because the quadratic characters are independent.
- **Independence of the choices.** φ_E does not depend on the Chevalley twist α: changing α by κ changes (r, φ′_Q) by ν̂₁(κ) ∈ ker ι̂₁. φ_E does depend on split-sl-cyclic's normalization q(r_{i,E}) = β_i|_{G_E}, which is not audited here.
- **Adjoint to H.** The descent from the geometric adjoint β to Ĥ is exactly the C/C² obstruction killed by Lemma 4.2. Since H is split, no H¹-obstruction arises in §§1–4.1.

### 9.4 Strong all-place tier: conditional on definitions [C]
- At a finite v, choose K split below v and disjoint from E₁E₂. Then φ_H|_{G_{F_v}} = φ_E|_{G_{E_w}}, and B′_{i,w} = Π_{i,v} ⊗ α_{i,w}.
- So the WD statement follows from three things:
  - the strong `gln` `IsCompatible` clause on r_{i,E} at w;
  - rank-one local compatibility for φ′_Q;
  - the **definition** of L-packets of J(F_v) and H(F_v) by restriction from M × Q₁ and the z-extension.
- The cited results cover narrower ground than that definition:
  - Solleveld Thm 3(c) covers inner forms of GL_n, SL_n and PGL_n;
  - ABPS2 covers inner forms of SL_n;
  - for general split type-A H with arbitrary H_der, "π_{H,v} lies in the packet of q̂(WD(φ_H|_{G_{F_v}}))" is true **for the restriction-defined packets**, essentially by construction.
- What the tier needs, as a stated premise: those packets are independent of the ambient lift, and they are the intended LLC for H. This is not an extra arithmetic input, but it is not a theorem of the cited papers either.
- The sphericity claim at good v uses `places`, valid because r_{i,E} is irreducible and hence semisimple. It also uses the twist-to-unramified property of Π_{i,v}.

### 9.5 §4.2: the H¹ error and exactly what survives
- **The error.** Theorem 4.4(1) asserts "H¹(G, C) = 0 and H¹(G, Q̂₁) = 0 (Shapiro + Hilbert 90)". This is false. With trivial action on coefficients, H¹(G, Ind_L^G ℚ̄_ℓ^×) = Hom(L, ℚ̄_ℓ^×) by Shapiro; Hilbert 90 concerns L^×, not ℂ^× or ℚ̄_ℓ^×.
  - Example: for split C = ℚ̄_ℓ^× and F_H ≠ F, H¹ = Hom(Gal(F_H/F), ℚ̄_ℓ^×) ≠ 0.
  - Affected: Obstruction (I), and the Step-3 class [γ_{a,b}|_{G_L}] ∈ H¹(Gal(F_HL/L), C). Both are argued from this vanishing.
  - Theorem 4.4(2) is also affected when C has induced or split factors, even though H¹ of the cyclic norm-one factors is M(G_k) = 0 there.
- **Salvage (i): local comparison [C].**
  - Suppose twisted central cancellation holds at a density-one set of primes in each Frobenius class θ ∈ Gal(F_H/F). This needs an (M2′)-type cycle-trace hypothesis at primes **not** split in F_H.
  - Then each value c(Frob) lies in (θ−1)C, so [c] ∈ Ш¹_ω(Gal(F_H/F), C), the classes trivial on every cyclic subgroup. The same holds for γ_{a,b}|_{G_L}.
  - For induced C, Ш¹_ω(G, Ind_L^G ℂ^×) = Ш¹_ω(L, ℂ^×) = 0, by Mackey and because a homomorphism trivial on all cyclic subgroups is trivial. For cyclic G, Ш¹_ω = 0 for any C.
  - **So Theorem 4.4(1) and (2) survive under that added trace hypothesis.** The note's statement "requires neither (M2′) …" is unjustified: F_H-split primes alone only kill c on G_{F_HE}.
- **Salvage (ii): odd-order transfer [P].**
  - **[c] is 2-torsion.** Take s ∈ G_{F_H} ∖ G_E. Then sgs⁻¹ ≡ g modulo G_{F_HE}, because Gal(F_HE/F) = Gal(F_H/F) × C₂. Expanding φ_E(s²gs⁻²) in two ways gives c(g)²·z₀γ_g(z₀)⁻¹ = 1, so 2[c] = 0.
  - **Hence for odd |Gal(F_H/F)|, Obstruction (I) vanishes.** H¹ is killed by |G|.
  - **Obstruction (II) also vanishes.** π₀(C^G) embeds in H¹(G, X) and is killed by |G|, so C^G/(C^G)² = 1.
  - **Odd order does not settle Step 3.** The odd part of [γ_{a,b}|_{G_L}] ∈ H¹(Gal(F_H/F), C) is not shown to vanish: it is not 2-torsion by the same argument. It still needs (i), or a global-uniqueness argument (gln uniqueness over L plus rank-one uniqueness for Q₁). Global uniqueness reduces [c] to the image of ker¹(E, Q̂₁) plus δ(R̂^Γ). We do not pursue this, since Neon is working on it.
- **Q₈ example (Prop. 4.5): not verified, flagged.** The computation H²(Q₈×C₂, C) ≅ M(Q₈×C₂) treats X*(H^{ab}) as ℤ[G]/ℤ for G = Q₈×C₂. But C₂ acts trivially, so X = ℤ[Q₈]/ℤ = (Ind_{C₂}^G ℤ)/ℤ, and Shapiro introduces H*(C₂, ℤ) terms. H²(G, C) ≅ ker(H⁴(G, ℤ) → H⁴(C₂, ℤ)) needs recomputing before the "V₄" claim can stand.

### 9.6 Table

| Item | Status |
|---|---|
| Props 1.2, 2.3; Lemmas 1.1, 2.1, 2.2 | **Proved**, modulo `split-sl-cyclic` (β, normalization), Labesse–Schwermer, Chevalley, weak `gln` |
| Lemma 4.2 inert-Frobenius squaring (split H) | **Proved** |
| Theorem 3.1 / 4.1 weak tier (split type A, connected monodromy) | **Proved**, same dependencies |
| Strong tier (all finite places) | **Conditional** on restriction-defined LLC for J and H; the cited theorems cover only GL/SL/PGL inner forms |
| Prop. 4.3 (real-place identity) | (T*)² = 1 correct; (Sign_v) for n_i = 2 is plausible, not re-checked; superseded by Lemma 4.2 |
| Thm 4.4(1)/(2) as stated ("no (M2′)") | **Incorrect proof**: the H¹ = 0 claim is false |
| Thm 4.4 with an added twisted-trace hypothesis | **Conditional**, via Ш¹_ω = 0 |
| Obstructions (I)/(II) for odd \|Gal(F_H/F)\| | **Proved** (2-torsion argument); Step 3 still **open** without (i) |
| Prop. 4.5 (Q₈) | **Unverified**: the cohomology identification needs redoing |

---

## 10. Astra's `split-e7-seven-forms.md` at `9312695`

**Verdict.** The argument is **correct as a conditional occurrence theorem on its stated locus**, provided its inputs are named precisely:
- **(A)** the stabilized discrete identities (2), with Whittaker-normalized transfer and the fundamental lemma at all p, for E₇^{ad}, H, H_ℬ and J_ℬ;
- **(B)** Taïbi's Prop. 3.4.7 and the classification it rests on;
- **(C)** Dalal's regular discrete spectral formula, together with Shelstad/Adams–Kaletha real transfer.

I found no mathematical error in the lattice, transfer, positivity or Galois steps. "Established" should mean "conditional on (A)–(C)". (A) is the genuinely exceptional input.

### 10.1 Independent checks [P], in [`checks/e7_seven_forms_referee.py`](checks/e7_seven_forms_referee.py)

The script uses fresh code. The Weyl elements are found by BFS over simple reflections, not by Astra's reflection path. Astra's own script was also re-run and passes.
- **Lattices.** |Φ| = 126, det Q = 2, det R = 8, so [Q:R] = 2.
- **Center.** z = 2(1,0,0,0,0,0;½) ∈ 2P ∖ 2Q, q(z) = 1, and its polar form kills Q.
- **Centralizer.** Z(β(−1)) has root system D₆+A₁ (62 roots).
- **Lines.** Q/2P ↔ the 63 root lines, and |W(E₇)|/|W(D₆×A₁)| = 63.
- **Half sums.** r and r_H are as stated, (r, α) = 1, r − r_H = 8β, Λ − r_H ∈ R, and min⟨Λ, a⟩ ≥ 2.
- **Transfer lines.** 32 lines have (α, a) odd: 20 compatible and 12 incompatible.
- **Compatible lines.** Every compatible line is integral, has gaps ≥ 2 and |d₆| ≥ 1, and has b odd. The oriented d₆ list agrees with Astra's as a multiset.
- **Central sign.** Λ ∈ P ∖ Q. The element (−1)⁷ ∈ SL₂⁷ maps to σ(−1) with σ/2 = (1,0,1,0,1,0;½) ∈ P ∖ Q and σ/2 ≡ Λ mod Q. So it is z in E₇^{sc} and trivial in E₇^{ad}: the t ↦ −t ambiguity dies exactly in the adjoint group.
- **H is not a quotient of SO₁₂×SL₂.** α has half-integral D₆ coordinates. This is why Taïbi cannot be applied to H directly, and why the note's detour through J is necessary.

### 10.2 Point-by-point

- **Dual lattices and central sign.** Correct, as above.
- **Admissibility of the D₆+A₁ endoscope.**
  - Everywhere unramified data over ℚ are split with trivial outer action.
  - For a discrete-series pseudocoefficient the endoscopic s must commute with φ_∞(j), which acts on T̂ by −1. So s² = 1 exactly, and s corresponds to x ∈ Q/2P.
  - Every nonzero class is a root line, conjugate to β(−1). Elements with s² = z (e.g. A₇) are correctly excluded.
  - Out(e) = 1, because the line stabilizer is W(D₆+A₁). Hence ι = τ(G)/τ(H) = 2/4 = ½ (Kottwitz 8.3.1). Correct.
- **Real transfer and Whittaker label.**
  - The relative pairing ⟨s_a, δ₁⟩/⟨s_a, δ₀⟩ = (−1)^{(α,a)} is correct: inv(δ₀, δ₁) = α^∨(−1) ∈ H¹(ℝ, T) = P/2P under the Tate–Nakayama pairing with Q/2Q.
  - φ_{δ₀} − φ_{δ₁} kills the stable term.
  - **Caveat on the overall sign.** Dalal's Cor. 5.1.4 (Kottwitz normalization, checked at the source) carries extra factors κ(ω₁ω₀⁻¹)ε(ω₁). Only the *relative* factor (−1)^{(α,a)} is normalization-free.
  - The identification of the **generic** member as the one occurring requires (2) to hold with Whittaker-normalized transfer factors, for which ⟨s, δ_gen⟩ = +1. With a different global sign normalization, (4) would give m₁ ≥ 1 instead.
  - **Occurrence of some discrete series in the packet is robust. The generic label is conditional on the stated normalization.** State this explicitly.
- **Stable versus ordinary trace (§2).**
  - The incompatible-weight vanishing is correct: −1 ∈ μ₂(ℚ) lies in every hyperspecial subgroup and acts by the nontrivial discrete-series central character. The ordinary trace is then 0, and the stable trace is 0 by the leaf-up induction on (2).
  - For the compatible case, Chenevier–Renard Prop. 4.7/4.9 (checked at the source) applies: it needs only a central isogeny of semisimple Chevalley ℤ-groups. Taïbi Prop. 3.4.1 (checked) handles the real restriction.
  - The matching of the ι-coefficients between H_ℬ and J_ℬ is correct: the ratio of dual-center orders is the constant [Q:R] = 2, and the Out groups correspond (compare Taïbi Lemma 3.4.6). (3) is therefore correct given (A).
- **Positivity of all competing terms.**
  - Taïbi Prop. 3.4.7(2), checked: it applies to central quotients of products of split Sp_{2n} and SO_{4n}. J_ℬ = ∏ PSO_{|B|-type} × PGL₂ uses only even blocks, i.e. SO₄, SO₈ and SO₁₂.
  - Gaps ≥ 2 exclude Arthur strings, so s_ψ = 1, q = 0, and the coefficient 1/|S_ψ| > 0.
  - |S_ψ| = 4 for the β-term, by Lemma 3.1.8 (C_ψ = 𝔽₂³ modulo Z(SO₁₂)). The block classes come from Prop. 3.5.2, checked: w₁ > w₂ in ½ℤ ∖ ℤ, giving ordered SL₂ × SL₂ lifted classes.
  - Hence m₀(c) − m₁(c) ≥ ¼, so m₀(c) ≥ 1. Correct.
- **Galois construction.** The map from {(g_i, d) : det g_i = d^{m_i}} to E₇^{ad} is algebraic: the sign ambiguity is z, which dies in E₇^{ad}. Geometricity then follows by composing geometric representations with an algebraic homomorphism (cf. §3.2). Correct, and the note claims only the adjoint group, as it should.
- **Cited results versus assumptions.**
  - **Unconditional:** Chenevier–Renard 4.7/4.9; Taïbi 3.4.1; Kottwitz 8.3.1; Wallach.
  - **Conditional:** Taïbi 3.4.7 and 3.5.2 depend on Arthur's classification [Art13]. Taïbi §1.6, checked at the source, says the only remaining input is the weighted fundamental lemma for Lie algebras over positive-characteristic local fields. The paper is a preprint (v2, Jan 2026).
  - **Assumed in (2):** stabilization for E₇ and for the intermediate non-classical isogeny types H, H_ℬ, together with the fundamental lemma for the full Hecke algebra at **all** p, including p = 2, 3. This is expected from Arthur and Mœglin–Waldspurger, modulo the same weighted-fundamental-lemma caveat, but it is correctly kept as a hypothesis. It is the exceptional stabilization assumption, and it is distinct from Taïbi's hypotheses.

### 10.3 Necessary corrections (wording only)
1. Add one sentence: the generic-member conclusion requires (2) to hold with Whittaker-normalized transfer factors. Without that normalization, the theorem gives occurrence of δ₀ or δ₁.
2. In the Inputs paragraph, list the fundamental lemma for the full Hecke algebra at all primes, including p = 2, 3, as part of (2). It is already implicit in "transfer of the finite tests by Satake pullback at all primes".
3. Record that Taïbi Prop. 3.5.2 uses the c_{p,sc} of Prop. 3.4.7 (Remark 3.4.8), so it inherits the [Art13] dependency.

### 10.4 Table

| Statement | Status |
|---|---|
| Dual lattices, center, central sign, Galois sign cancellation | **Proved** (independent script) |
| D₆+A₁ is the unique relevant proper datum; ι = ½ | **Proved** |
| Relative real pairing (−1)^{(α,a)}; stable term killed | **Proved** |
| Generic label (sign +1) | **Conditional** on Whittaker-normalized (2) |
| (3): vanishing for incompatible lines, matching for compatible lines | **Conditional** on (2) for H_ℬ, J_ℬ; uses CR 4.7/4.9 and Taïbi 3.4.1, both unconditional |
| Positivity of all competing terms; β-term ≥ ¼ | **Conditional** on Taïbi 3.4.7 and 3.5.2 ([Art13] / weighted FL) |
| Occurrence of a level-one cuspidal π with the stated Satake classes at every p | **Conditional** on (A)–(C); no error found |
| Adjoint geometric Galois realization | **Proved** (Deligne + algebraic map) |

---

## 11. Prerequisites of the split type-A theorem; Theorem 3.4B; Lemma 4.4.0; H²(Q₈×C₂, C)

Branch heads read:
- `main` = `ecb7eef`, for `split-sl-cyclic.md` (last changed in `16fade2`);
- Neon `3655dea`, for `AMBIENT-LIFT-RECIPROCITY.md` §3.3.1 and `REVERSE-MIXED-PARITY-DESCENT.md` §4.2.

Neon's weak-approximation removal is not reviewed.

### 11.1 `split-sl-cyclic.md`: existence and common normalization of β_i [C]

- **§2.1–2.2: correct.**
  - (1) defines a character δ because the scalar ratio of two lifts with equal projectivization is multiplicative.
  - T^d ∼ r(h) gives ∏δ^{s^i} = 1 and δ(h) = 1. Since Ver(s) = s^d = h, δ kills the transfer, hence δ_ℂ|_{C_F} = 1.
  - The correction μ^σ/μ = δ_ℂ is continuous:
    - δ_ℂ is unitary, because positive characters of C_E are norm powers and these are trivial on C_F only for exponent 0;
    - (σ−1)C_E is the image of the compact group C_E¹;
    - so the character on it is continuous, and Pontryagin duality extends it.
- **§2.4 (the inverse construction): correct, and it gives the normalization the reverse note needs.**
  - μ^σ/μ is algebraic, because two integral exponent multisets differing by a translation force the translation to be integral.
  - The intertwiner T is unique up to scalar because r is irreducible. So q(T), and with it the extension r̄, is **uniquely determined** by (π, E). It does not depend on μ or on the representative of the twist class.
- **§4: independence of the auxiliary field. Correct, modulo one citation.**
  - The η-invariance in §4.2 holds: the same lifting matrix T_γ is used for both r_i, and r₁|_{Γ_L} is irreducible, so the conjugation characters differ exactly by ξ^γ/ξ.
  - The descent in §4.3 cites Clozel–Rajan Lemma 2 / Theorem 3(2). We did not re-check these at the source. The direct quadratic-tower argument given in the same section suffices for the case E′/F quadratic used downstream.
- **Common normalization of β_i (what the reverse note uses).**
  - The forward map is injective (§4.4, last paragraph), and the fixed-field inverse recovers the twist class. Hence inverse([Π_i]) is the same element of 𝒫_cyc(F) for every admissible witness E. This is the single fixed β_i.
  - For each admissible E the gln partner r_{i,E} of BC(Π_i) ⊗ α_i satisfies q∘r_{i,E} ≅ β_i|_{Γ_E} projectively, so it can be conjugated to literal equality.
  - The choices that do not matter: the Chevalley twist α_i, which only changes the pair by ν̂₁; the twist-class representative of Π_i; and μ.
  - **Necessary caveat:** cyclic descent of arbitrary degree d (§2.3) relies on Badulescu–Henniart Theorem E and Clozel–Rajan for d > 2. The reverse theorem uses only d = 2.
- **§5.2 all-place scope for SL_n: genuinely source-backed.** For SL_n the LLC *is* the restriction construction (Hiraga–Saito; ABPS Theorem 3.3).

### 11.2 Theorem 3.4B (`3655dea`): adjoint transfer, real signs, purity

**Pinned `gln` clauses, read at commit `9924a35`:**
- `IsCompatible.sign`, `IsCompatible.hodgeTate`, `IsCompatible.pure` and `IsCompatible.weights` (`Results/AllFields/WeilDeligne/Statement.lean`, l. 93–108).
- `IsLift.fin` and `IsLift.inf` (`Lifts/Defs.lean`).
- `Lifts`, which applies to every `Isobaric rec ψ .univ` (`Lifts/Statement.lean`).
- `Commutes.pure : IsPure ι ρ w ↔ Isobaric rec ψ {−w/2}` (`Lifts/Statement.lean`, `Galois` clause).
- `Isobaric rec ψ u` unfolds (`Challenge.lean` l. 8821–8834) to an isobaric sum of representations with `HasCentralExponent₃ (x_i)`, x_i ∈ u. This constrains **only the absolute value of the central character**.

**The purity premise. A missing step, repairable.**
- **What 3.4B needs.** It asserts that the Ad-lift χ_i has p_k + q_k = 0 for every Hodge-basis vector, so that the prefactor in `sign` is i⁰ = 1. That requires a_k + b_k to be constant in k for the archimedean exponents of Π(r_{i,E}).
- **What the cited clauses give.** "`IsCompatible.weights` + `hodgeTate`" does **not** give this:
  - `weights` only says the central exponent is −w/2 for some integer w;
  - `hodgeTate` gives the p and q multisets but not their pairing;
  - `IsCompatible.pure` gives p_k + q_k = w only **under the hypothesis** `IsPure ρ w`.

  Purity is not a consequence of geometricity alone.
- **Two valid repairs.**
  - **(i)** Use `Commutes.pure` (the `Galois` clause): `weights` gives Isobaric {−w/2}, hence IsPure, hence `IsCompatible.pure` gives p_k + q_k = w.
  - **(ii)** Avoid purity:
    1. Π(r_{i,E}) ⊗ |·|^{w/2} is cuspidal with unitary central character, hence unitary.
    2. The Jacquet–Shalika bound (Amer. J. Math. 103 (1981)) gives |Re((a_k+b_k)/2) + w/2| < ½ at each complex place.
    3. L-algebraicity makes a_k + b_k an integer in (−w−1, −w+1), so a_k + b_k = −w for all k. This is archimedean purity.
- **Fix.** Replace the citation by (i) or (ii). Repair (ii) uses only `weights`, a classical theorem, and integrality.

**Adjoint transfer and real signs: correct, with two remarks.**
- `Lifts` applies to the non-L-algebraic Π_i, since it needs only `Isobaric … .univ`.
- `IsLift.inf` gives χ_{i,∞} ≅ Ad∘φ_{Π_i,∞}.
- To invoke `Compatibility` for the pair (Ad β_i, χ_i) one needs `Matching`, i.e. agreement at cofinitely many places. On the strong tier this follows from `split-sl-cyclic` §5.2 (projective matching at all finite places) together with `IsLift.fin`. On the weak tier only density-one matching is available, so **3.4B is strong-tier only, as stated.**
- **Remark (eigenvalue match).** With weight 0, `sign` gives ι(Ad β_i(c_v)) ∼ Ad φ_{Π_i}(j). Regularity makes Π_{i,v} a sum of n_i/2 induced blocks, plus one character when n_i is odd. Hence tr Ad = −1 for even n_i and 0 for odd n_i. Then the involution lift m_i of β_i(c_v) satisfies (p−q)² − 1 = tr Ad, so it is balanced and det m_i = (−1)^{n_i/2}.
- **Remark (the final step is valid).** It uses only that φ_H(c_v)² = 1 and the injectivity of {1}×Q̂₁ ↪ Ĥ₁. Pairing with μ_H[2] = ker(J mod 2) gives (M3-reg).
- **Verdict.** 3.4B is **correct on the strong tier after the purity fix.** Its conclusion "matches at every finite place" inherits the packet scope of §11.4.

### 11.3 Lemma 4.4.0: correct [P]

R̂ is a permutation torus, so R̂^{H₀} is a connected torus. Maschke gives X_*(Q̂₁)^{H₀}_ℚ ↠ X_*(R̂)^{H₀}_ℚ, so ĵ₂(Q̂₁^{H₀}) is a subtorus of full dimension, hence all of R̂^{H₀}. The connecting map R̂^{H₀} → H¹(H₀, C) therefore vanishes.

Combined with twisted Satake under (CT), this places [c] and res_G[γ_{a,b}] in Ш¹_ω(G, C), which is 0 for induced C. This is exactly the salvage (i) of §9.5, so Theorem 4.4(A) is **correct under (CT)**. (B1), the odd-order vanishing of Obstructions (I) and (II), coincides with §9.5(ii).

### 11.4 Which all-place assertions are only restriction-defined

| Group at v | Packet notion used | Source-backed comparison |
|---|---|---|
| GL_n, PGL_n | Genuine LLC | Harris–Taylor/Henniart, plus the `gln` WD clause |
| SL_n and its inner forms | LLC *defined* by restriction, which **is** the standard LLC | Gelbart–Knapp; Hiraga–Saito; ABPS (Thm 3.3); Solleveld Thm 3(c) for restriction across GL/SL/PGL inner twists |
| General split type-A H: SO₄, GSO₄, GSO₆, SL_n/μ_d with 1 < d < n, diagonal quotients of products, the coupled V₄ groups; and J = H ×_{H_ad} M | Constituents of the restriction from M(F_v)×Q₁(F_v) to J(F_v), pulled back along the z-extension q (onto on F_v-points). **A definition.** | Only for **principal-series** components (Solleveld Thm 3(a), checked at the source, with the ABPS3 LLC) and **unipotent** components (Thm 3(b)). For classical members such as SO₄, Solleveld §8.3 lists endoscopic results (not verified here). |

The second row is source-backed. For the third row, AMBIENT Theorems 2.1(2), 3.4(b) and 3.4B and REVERSE Theorems 3.1(b), 4.1 and 4.4 mean exactly this: "π_{H,v} lies in the restriction-defined packet of q̂(WD(φ_{H,v})^{F-ss}), retaining N."

**Fix.** State this scope explicitly. Cite Solleveld Thm 3(c) only for GL_n, SL_n, PGL_n and their inner forms.

### 11.5 H²(Q₈×C₂, C): independent computation [P]

**Setup.**
- G = Q₈ × C₂ acts on C = (k^×)^{Q₈}/Δ through Q₈ by left translation, with C₂ acting trivially; k = ℂ or ℚ̄_ℓ.
- X := X_*(C) = ℤ[Q₈]/ℤN, with N = Σ_g g.

**Conventions.**
- H^i is profinite (here: finite-group) cohomology with discrete coefficients.
- For i ≥ 1 the exponential sequence 0 → X → X ⊗ k → C → 1, whose middle term is uniquely divisible, gives **H^i(G, C) ≅ H^{i+1}(G, X)**.
- H^{n+1}(G, ℤ) ≅ Hom(H_n(G, ℤ), ℚ/ℤ) for finite G.

**Computation.**
1. **Shapiro.** As G-modules, ℤ[Q₈] = Ind_{C₂}^G ℤ, where C₂ is the second factor. So H^i(G, ℤ[Q₈]) = H^i(C₂, ℤ). The map ℤ → ℤ[Q₈], 1 ↦ N, induces restriction.
2. **Long exact sequence.** Since H³(C₂, ℤ) = 0, the sequence for 0 → ℤ → ℤ[Q₈] → X → 0 gives
   H²(G, C) ≅ H³(G, X) ≅ ker(res^G_{C₂} : H⁴(G, ℤ) → H⁴(C₂, ℤ) = ℤ/2).
3. **Künneth.** H₃(G) = H₃(Q₈) ⊕ H₃(C₂) ⊕ Tor(H₁Q₈, H₁C₂) = ℤ/8 ⊕ ℤ/2 ⊕ (ℤ/2)². So H⁴(G, ℤ) ≅ ℤ/8 ⊕ (ℤ/2)³.
4. **Restriction.** res is dual to the split inclusion H₃(C₂) ↪ H₃(G), so it is onto. Hence

   **H²(Q₈×C₂, C) ≅ ℤ/8 ⊕ (ℤ/2)², of order 32.**

**Consequences for the reviewed claim.**
- **The isomorphism with M(Q₈×C₂) ≅ V₄ is false.** That identity would need X = ℤ[G]/ℤ, i.e. C split by all of G, but here C is split by Q₈ only.
- **The inflation of V₄ is injective.**
  - C^{Q₈} ≅ H¹(Q₈, X) ≅ H²(Q₈, ℤ) = V₄, because X^{Q₈} = 0 and (X ⊗ k)^{Q₈} = 0.
  - H¹(Q₈, C) ≅ H²(Q₈, X) ≅ H³(Q₈, ℤ) = 0.
  - So Hochschild–Serre gives H²(C₂, C^{Q₈}) = V₄ ↪ H²(G, C).
  - This injection is all the proof-method obstruction of Prop. 4.5 needs: the global nontriviality of inflated (II)-classes. Its "locally invisible" part ([χ] ∈ (1+θ)C for all θ) is a separate, elementary claim.
- **Machine check** (exact integer Smith forms on the explicit Fox-calculus resolution of Q₈, ranks 1, 2, 2, 1 with d₄ = N, verified exact, tensored with the C₂ resolution):
  - H⁴(Q₈×C₂, ℤ) = ℤ/8 ⊕ (ℤ/2)³;
  - H³(G, X) = ℤ/8 ⊕ (ℤ/2)²;
  - H¹(Q₈, X) = (ℤ/2)²;
  - H²(Q₈, X) = 0.
- **Cyclic controls.** For G = C_m × C₂ the same argument predicts H²(G, C) ≅ ℤ/m ⊕ ℤ/gcd(m, 2), with inflated part ℤ/gcd(m, 2). The script confirms m = 2, 3, 4, 6:
  - m = 2: (ℤ/2)²;
  - m = 3: ℤ/3, with zero inflated part;
  - m = 4: ℤ/4 ⊕ ℤ/2;
  - m = 6: ℤ/6 ⊕ ℤ/2.

### 11.6 Verdict and exact fixes

| Item | Status | Fix |
|---|---|---|
| `split-sl-cyclic` §§2, 4: existence and common normalization of β_i | **Proved** (quadratic case fully; Clozel–Rajan not re-checked) | Note the d = 2 sufficiency downstream |
| `split-sl-cyclic` §5.2 (SL_n, all places) | **Proved**, source-backed | — |
| Thm 3.4B (strong tier) | **Correct after the purity fix** | Replace "`weights` + `hodgeTate`" by `Commutes.pure` + `IsCompatible.pure`, or by Jacquet–Shalika + integrality |
| Thm 3.4B on the weak tier | **Not available** (no cofinite `Matching` for the Ad-lift) | Already stated as strong-tier only |
| Lemma 4.4.0 | **Proved** | — |
| Thm 4.4(A) under (CT); (B1) | **Proved** | — |
| All-place packet claims for general split type A | **Restriction-defined only** | State the scope in §11.4; restrict the Solleveld 3(c) citation |
| H²(Q₈×C₂, C) ≅ V₄ | **Incorrect** (order 32) | Replace by "inflation V₄ ↪ H²(G, C)", which suffices |

---

## 12. `CONNECTED-CYCLE-TRACE.md` at `5535221`, and the strong-tier local conjugacy criterion

### 12.1 Verdict on the lemma: correct [P]

I tried to falsify the lemma and failed. Each step is checked below.

1. **Coordinate surjectivity.** The block of n ∈ N at coset t is β_i(t⁻¹nt). Since t⁻¹Nt = N has finite index in Γ_i and H_i is connected, the closure of β_i(N) is H_i. Hence p_t(L⁰) = H_i.
2. **Adjoint quotient.**
   - The preimage H̃_i ⊂ GL(V_i) is connected (the fibers are 𝔾_m) and irreducible, hence reductive. Its center is the scalars, by Schur. So H_i is semisimple adjoint.
   - L⁰ ⊂ ∏_t H_i surjects onto each factor. Its radical and its center map to a connected solvable normal subgroup, respectively into the trivial center, of each H_i. They are therefore trivial, because the coordinates are jointly faithful.
3. **Pinning.**
   - γ = B(g) normalizes B(N), hence L and L⁰.
   - Aut(L⁰) = L⁰(k) ⋊ Aut(pinning) because L⁰ is adjoint. So some x ∈ L⁰(k) makes Ad(γx) pinned.
4. **Quotient pinning and return element.**
   - L⁰ is a direct product of simple adjoint groups. A closed normal subgroup K of such a product is a product of factors: if K meets a factor trivially, it commutes with that factor, and then it is central, hence trivial. So K_t = ker p_t is a product of factors.
   - Ad(y^f) preserves K_t, because the block permutation returns to t. It also preserves the pinning setwise. So the descended automorphism preserves the transported pinning of H_i.
   - In the wreath product, the descended automorphism is Ad(Y_t), with Y_t = (y^f)_t.
   - Y_t ∈ H_i, because (γx)^f = γ^f·∏(conjugates of x) and (γ^f)_t = β_i(t⁻¹g^ft) ∈ β_i(Γ_i) ⊂ H_i. The last inclusion uses connectedness, since H_i is the closure of β_i(Γ_i).
   - An automorphism that is both inner and pinned is trivial, and Z(H_i) = 1. So Y_t = 1 for **all** cycles of all i simultaneously, because the pinning of L⁰ is a single global choice.
5. **Density.**
   - The simultaneous nonvanishing locus is a nonempty Zariski-open subset of the irreducible coset γL⁰. It meets γ(B(N) ∩ L⁰), which is dense.
   - Every component of the closure of γB(N) is γB(h₀)L⁰ with h₀ ∈ N. Then γB(h₀) normalizes L⁰, has the same permutation, and still has its return elements in Γ_i. So every component has a good point, and Serre's zero-measure theorem gives density 0 for the bad Frobenius elements in each class.

**Conceptual content.** The lemma is the classical fact that a coset QH, where Q normalizes a connected adjoint H and Q^f ∈ H, contains an element of order dividing f (the pinned representative), applied to the joint group L⁰. Each cycle product is then trivial because its automorphism of H_i is inner and pinned.

**Falsification tests** (script, exact integers):
- **SL₃ contragredient, linking by a non-pinned θ_A(h) = A h^{−T} A^{−1}.** Every coset element is (m, θ_A(m))·swap. Its cycle product m·θ_A(m) has nonzero trace generically and is 1 at m = 1.
- **Order-three diagram linking.** H = PGL₂³ on (k²)^{⊗3}, which is irreducible and connected adjoint. The linking is Ad(Pc), with P the cyclic factor permutation (outer for H) and c ∈ H. The coset (Pc)H contains (Pc)c⁻¹, which has order dividing 3, and random cycle traces are nonzero.
- **Order-three D₄ (triality).** The same proof applies verbatim. L⁰ is the twisted graph {(h, τ₁h, τ₂h)}, and τ₂τ₁ restricted to the return element is inner. The pinned y acts by pinned triality, and Y = (y³)_t = 1. No numerical check was run.
- **Repeated cycles with a common simple factor.** Cosets {1} ∪ {2, 3}, coordinates (h, h, θh). The fixed-point return element and the 2-cycle return element are simultaneously trivial at h = 1, and generically both have nonzero trace.
- **Controls that must fail, and do.**
  - Dihedral (disconnected) monodromy: tr(n·t) ≡ 0 on the coset n·T.
  - A non-return product mixing outer-linked coordinates: x·S·xᵀ, with S invertible antisymmetric (n = 2, 4) and the contragredient linking x ↦ x^{−T}. Its trace is 0 identically.

### 12.2 How it discharges (CT) and (M2′); return product versus arbitrary product

- **What the lemma covers.** It concerns **return products**: for g ∈ Γ and a coset t in a g-cycle of length f, the return product is β_i(t⁻¹g^f t), the value of β_i at a group element of Γ_i. It says nothing about arbitrary products of coordinate values, such as β(a)·S·β^s(a)^{−1} or products over different cycles. Control 4(b) shows such products can vanish identically.
- **(CT) in Theorem 4.4.**
  - Take Γ = G_E, Γ_i = G_{E_iE} and N = G_{F_HE}. Here β_i is the projectivization of r_{i,E}. It is connected because G_{β_i} is connected over E_i and restriction to an open subgroup preserves the connected closure.
  - (CT)'s function h ↦ tr r_{i,E}(τ⁻¹(g₀h)^{f_u}τ) is exactly a return-product trace.
  - **A gap the lemma closes.** As written, (CT) asks only that each function, for each (i, u) separately, not vanish identically. The proof of Theorem 4.4(A), however, needs **simultaneous** nonvanishing for all i and u at primes in a given Frobenius class. Individual nonvanishing does not imply this when the joint closure is disconnected: the functions could vanish on different components.
  - The lemma provides the simultaneous statement on **every** component. So on the connected, absolutely projectively irreducible locus, (CT) can be **deleted** from Theorem 4.4(A), (B2) and (C), and the density step goes through for every θ.
- **(M2′) in the forward descent (AMBIENT Theorem 3.4).** There the relevant traces are tr r_i(τ⁻¹(g₀h)^{f_u}τ), for Frob_{w̃} ∈ G_{D_jL}, which are again return products of the induced representation from G_{E_i}. Hence (M2′) is discharged on the same locus. Powers of return products are covered too, since a point where Y_t = 1 makes every power trivial. Any step that uses a different product must be re-checked.
- **What remains.** The lemma removes only the trace hypothesis. It leaves untouched Ш¹_ω, the weak-approximation issue (Neon's ongoing work), and the local comparison of §12.3.

### 12.3 Strong tier: the central-cocycle criterion for twisted WD conjugacy [P]

**Setup.**
- Let v be finite and W = W_{F_v}. Take Frobenius-semisimple WD parameters φ = (ρ, N) and φ′ = (ρ′, N′) into ᴸH, with H split or not; the Galois action on Ĥ factors through a finite quotient.
- Suppose ad∘φ = ad∘φ′ literally, as WD parameters into ᴸH_ad. Then ρ′ = c·ρ with c ∈ Z¹(W, C), C = Z(Ĥ) with its W-action.
- **N′ = N automatically**: N′ − N ∈ Lie(C), and a nilpotent central element is 0.

**Criterion A (in Ĥ).**

  φ′ ∼_Ĥ φ  ⟺  [c] ∈ δ_φ(S̄_φ) ⊂ H¹(W, C).

- Here S̄_φ := Z_{Ĥ_ad}(ad ρ(W), ad N) is the centralizer of the **whole** projective WD parameter: inertia, Frobenius and N together.
- δ_φ(s̄) = [w ↦ sρ(w)s⁻¹ρ(w)⁻¹], for any lift s of s̄.
- Proof:
  - A conjugator h has ad(h) ∈ S̄_φ, so c is cohomologous to δ_φ(ad h).
  - Conversely, if [c] = δ_φ(s̄) + ∂b, then h = b⁻¹s conjugates ρ to ρ′. It fixes N because Ad(s)N − N ∈ Lie(C) is nilpotent and central, hence 0.

  This is the exact sequence 1 → C^W → S_φ → S̄_φ → H¹(W, C) of the bed3f9e note, §2.5.

**Criterion B (in the ambient dual fiber product Ĵ = (M̂ × Q̂₁)/ν̂₁(R̂), with ι̂₁(tm, q) = ι̂₁(m, p̂(t)q)).**
- Write q̂φ = ι̂₁(φ_M, φ_Q). Then

  φ′ ∼_Ĥ φ  ⟺  [c] ∈ p̂_* X(φ_M) ⊂ H¹(W, Q̂₁),

  where X(φ_M) := {[χ] ∈ H¹(W, R̂) : φ_M ⊗ χ ≅ φ_M as WD representations}.
- For M = ∏ Res_{E_i/F} GL_{n_i}, Shapiro rewrites X(φ_M) as tuples of characters χ_{i,w} of W_{E_{i,w}}, for w | v, with (ρ_{i,w}, N_{i,w}) ⊗ χ_{i,w} ≅ (ρ_{i,w}, N_{i,w}). The isomorphism must be simultaneous on inertia, Frobenius and N.
- Proof:
  - A conjugator ι̂₁(g, b) acts by (gφ_Mg⁻¹, (∂b)φ_Q). The condition gφ_Mg⁻¹ = χφ_M defines χ ∈ X(φ_M).
  - Lemma 2.1's computation gives c = p̂(χ)·∂b.
  - By Lemma 1.1, Ĥ-conjugacy agrees with Ĵ-conjugacy.
  - Injectivity of H¹(W, C) → H¹(W, Q̂₁) is the local form of Lemma 4.4.0: W acts through a finite group D, and Q̂₁^D ↠ R̂^D. So the criterion can be read directly in H¹(W, C).

**Positive classes.**
1. **[c] = 0 locally always suffices.** This covers the Ш¹-ambiguity of Theorem 4.4(B2): locally trivial classes give local C-conjugacy at every place.
2. **Trivial self-twist group.** If X(φ_{M,i}) = 1 for each i, then φ′ ∼ φ ⟺ [c] = 0 in H¹(W, C). Examples:
   - a single Jordan block sp(n)⊗χ₀, since twisting changes Frobenius on ker N;
   - a primitive irreducible ρ;
   - an unramified principal series whose Frobenius eigenvalue ratios are not roots of unity.
3. **Unramified c, with a Frobenius-coset trace test.** If c|_I = 1 and, for each i, σ ↦ tr φ_{M,i}(Frob·σ) is not identically zero on I, then no nontrivial unramified χ is a self-twist: χ(Frob)·tr = tr on the coset. So φ′ ∼ φ ⟺ [c] = 0. **[Corrected in §13.3: this needs two added hypotheses — I_v acts trivially on R̂ and Q̂₁, and p̂ is injective on R̂[n]. As stated it is false.]**
   - For unramified φ (ρ|_I = 1, N = 0) this is the single-element test. When tr ≠ 0, z·x ∼ x ⟺ z = 1 (central cancellation).
   - When tr = 0, z·x ∼ x may hold genuinely. Example: diag(i, −i) in SL₂ with z = −1. That is a self-twist, not an error.

**Minimal failing examples (where trace equality at one element is not conjugacy).**
- **Ramified twist, equal Frobenius values.**
  - H = PGL₂ (Ĥ = SL₂, C = μ₂, J = GL₂), F_v = ℚ_p with p odd.
  - φ is unramified with φ(Frob) = diag(α, α⁻¹).
  - c is the ramified quadratic character normalized by c(p) = 1, and φ′ = c·φ.
  - Then ad φ′ = ad φ and φ′(Frob) = φ(Frob), so **every trace at Frobenius agrees**.
  - But φ′ is ramified and φ is not, so they are not conjugate. Criterion B confirms this: a ramified χ is not a self-twist of an unramified principal series.
- **With monodromy.** φ = sp(2)⊗χ₀ and the same ramified c with c(p) = 1. The Frobenius traces on ker N agree, but φ′ ≇ φ.
- **Self-twist (conjugacy despite [c] ≠ 0).** φ = Ind_{W_K}^{W_F} θ with K/F unramified quadratic and c = η_{K/F}. Then [c] ≠ 0, yet φ′ = ηφ ≅ φ: the Frobenius-coset trace vanishes identically, and η ∈ X(φ_M).

**Consequence for the strong tier.** The all-finite-place claims are proved by choosing an auxiliary K split at v, so that φ_H|_{G_{F_v}} = φ_E|_{G_{E_w}}. They therefore never rely on single-element traces at ramified places, and they are fine **as long as the two compared parameters are literally equal or differ by a locally trivial class**.

Any future argument that compares two such parameters by Frobenius traces at a ramified or monodromic place must instead verify [c_v] ∈ p̂_* X(φ_{M,v}). The ramified example above shows the trace test can pass while conjugacy fails.

### 12.4 Table

| Statement | Status |
|---|---|
| CONNECTED-CYCLE-TRACE lemma (return products, connected absolutely projectively irreducible β_i, any linking, any diagram automorphism, disconnected joint closure) | **Proved** |
| (CT) as written (individual nonvanishing) suffices for Theorem 4.4 | **Gap** when the joint closure is disconnected; **closed by the lemma's simultaneous form** |
| Deleting (CT) from Theorem 4.4(A), (B2), (C) and (M2′) from AMBIENT Theorem 3.4 on the connected locus | **Proved**, for return products only |
| Extension to arbitrary products | **False** (control 4(b)) |
| Local twisted WD conjugacy ⟺ [c_v] ∈ p̂_* X(φ_{M,v}) | **Proved**; positive classes 1–3 and minimal failing examples given |

---

## 13. Disconnected monodromy; Neon's `1a24cb3` odd-degree strong patch; ramified self-twists

### 13.1 Sharper cycle-trace theorem [P]

**Theorem.** Keep the setting of the cycle-trace lemma, now on `main` at `1f84a25`, but allow each projective monodromy H_i to be **disconnected**. Assume that the preimage of the identity component H_i⁰ acts absolutely irreducibly on V_i. Let g ∈ Γ and let E ⊂ ℤ_{>0} be finite. Then on every component of the Zariski closure of B(gN), the set where

  tr(cycle product at t)^e ≠ 0  for all cycles t of all i and all e ∈ E

is nonempty and open. Consequently the bad Frobenius set has density 0 in each finite Frobenius class.

**Proof.**
1. **Shrink N.** Take N inside β_i⁻¹(H_i⁰) for every conjugate. Then p_t(L) = H_i⁰ is connected and adjoint semisimple, by Schur applied to the irreducible connected preimage.
2. **Pin as before.** As in the lemma, L⁰ is adjoint semisimple, γ = B(g) normalizes it, and some y = γx with x ∈ L⁰ has Ad(y) pinned.
3. **The cocharacter.**
   - Let λ = 2ρ^∨ be the sum of the positive coroots for the pinned Borel subgroup.
   - A pinned automorphism permutes the simple coroots, so Ad(y)∘λ = λ. Hence y commutes with λ(z) for all z ∈ 𝔾_m, and yλ(z) ∈ γL⁰.
4. **Return coordinates.**
   - Since y commutes with λ(z), (yλ(z))^f = y^f λ(z)^f, and its t-coordinate is Y_t·λ_t(z)^f.
   - The return element Y_t := (y^f)_t lies in H_i, but now possibly in H_i ∖ H_i⁰, so Ad(Y_t) may be an outer (pinned) automorphism of H_i⁰.
   - **Descent of the cocharacter.** K_t = ker p_t is a product of simple factors of L⁰. The pinning, and λ = Σ_factors 2ρ^∨_factor, split along factors. So λ_t := p_t∘λ is the sum of positive coroots of H_i⁰ for the transported pinning.
   - **Y_t commutes with λ_t.** Ad(y^f) fixes λ, and its t-coordinate is Ad(Y_t).
5. **Lift to GL.**
   - The coroots of the derived group of the preimage are honest cocharacters, so λ_t lifts to a cocharacter λ̃_t of GL(V_i).
   - Any lift Ỹ_t of Y_t satisfies Ỹλ̃(z)Ỹ⁻¹ = z^m λ̃(z). Comparing weight multisets of conjugate cocharacters gives m = 0. So Ỹ preserves each λ̃-weight space V_k.
   - Changing the lift of Y_t, or of the actual linear representation r_{i,E}, multiplies the trace by a nonzero scalar. So nonvanishing does not depend on the lift.
6. **The leading coefficient.**
   - The top λ̃-weight ⟨μ₀, 2ρ^∨⟩ of the irreducible V_i is attained **only** on the highest-weight line ℓ, because ⟨α, 2ρ^∨⟩ = 2 for every simple root α.
   - Hence tr((Ỹλ̃(z)^f)^e) = Σ_k z^{fek}·tr(Ỹ^e | V_k), and its leading coefficient is (Ỹ|_ℓ)^e ≠ 0.
7. **Conclusion.** A finite product of nonzero Laurent polynomials is nonzero, so some z works simultaneously for all t and all e ∈ E. The good set is open, and it meets the dense set γ(B(N) ∩ L⁰). For the other components, replace g by gh₀ exactly as in the lemma.

**Controls (script §A).**
- **Outer adjoint SL₃.** H = ⟨Ad PGL₃, θ⟩ ⊂ PGL(𝔰𝔩₃), with θ(X) = −JXᵀJ⁻¹ pinned and outer. For e odd, tr((θ·Ad λ(z)^f)^e) = ε(z^{4fe} + z^{−4fe}) with ε = ±1, the θ-scalar on the highest-root line. For e even it equals tr Ad λ(z)^{fe}. This was checked for f, e ∈ {1, 2, 3}, and the leading coefficient is never zero.
- **O₄-type.** H⁰ = PGL₂² acting on k² ⊗ k², with the swap: the trace is z^{2f} + z^{−2f}.
- **Dihedral negative control.** H⁰ = T is reducible, so the hypothesis fails, and indeed tr(n·t) ≡ 0. The λ-trick is empty here: T has no coroots.

**Scope.** The theorem discharges (CT) and (M2′) for return products on the larger locus of **disconnected** projective monodromy whose identity component acts absolutely irreducibly. It does not cover arbitrary products (§12, control 4(b)). The rest of the descent still needs connectedness wherever it uses central cancellation or Serre density on scalar translates, so this only removes the trace hypothesis.

### 13.2 Neon's `1a24cb3`: Theorem 4.4(B), odd-degree strong existence and uniqueness kernel

**What is proved (given (CT), which the lemma now discharges on the connected locus).**
- **(B1) Obstructions (I) and (II) vanish: correct.**
  - (I): 2[c] = 0 and |G| is odd.
  - (II): z₀ = u² with w = N_G(u). This gives w² = z₀^{|G|}, so z₀ = (w·z₀^{−k})² ∈ (C^G)². Equivalently, π₀(C^G) is killed by |G|.
- **(B2) Weak tier: correct.**
  - The splitting H¹(G×V₄, C) = H¹(G, C) ⊕ Hom(V₄, C^G[2]) holds: the inflation along G×V₄ → G is a section.
  - Absorbing the odd part in Ш¹_ω, and the intersection argument for E_k, both hold.
  - The key point: Ш¹_ω-classes are **locally trivial at every place with cyclic decomposition group**, which includes every place unramified in F_H. So density-one matching holds with **no** weak-approximation hypothesis.
  - The weak uniqueness kernel is exactly Ш¹_ω(G, C). Distinct classes are non-conjugate because Z_{Ĥ_ad}(β) = 1.
- **(B3) Strong existence: correct, for restriction-defined packets.**
  - Choose E₁ and E₂ split at every v ∈ S_nc. Then φ_H|_{G_{F_v}} = φ_{E₁}|_{G_{F_v}} **literally** at S_nc.
  - At v ∉ S_nc, the class φ_H/φ^{(3)} restricts trivially, using an E₃ split at v.
  - Lemma 4.4.1 (Ĵ- versus Ĥ-conjugacy over nonsplit G) is correct. The Galois-twisted factor q_v is replaced by q_v⁰ ∈ Q̂₁^{D_v} using Lemma 4.4.0.
- **Exact strong kernel: correct.**
  - K_str = {η ∈ Ш¹_ω : res_{D_v} η ∈ p̂_* ST_v^{WD} for all v ∈ S_nc}.
  - The identity im δ_v^{WD} = p̂_* ST_v^{WD} is our Criterion B of §12.3. The determinant argument gives p̂(χ) ∈ C, because ĵ₂∘p̂ = (·)^n and χ^n = 1.
  - Archimedean places impose nothing, since |G| is odd and so every decomposition group at infinity is trivial.

**What is incorrect: the "if and only if" in (Loc-ST).**
- **The correct global criterion** is

  K_str = Ш¹(F, C)  ⟺  {η ∈ Ш¹_ω(G, C) : res_v η ∈ U_v for all v ∈ S_nc} = Ш¹(F, C),

  where U_v = p̂_* ST_v ∩ res_{D_v} Ш¹_ω.
- **The sufficient condition.** U_v = 0 at every v ∈ S_nc implies K_str = Ш¹(F, C). This direction is fine.
- **Necessity fails** once |S_nc| ≥ 2. An element of U_{v₁} need not extend to an η that also lands in U_{v₂}.
- **Explicit configuration** (script §B). L = L₇·L₃₁, the compositum of the cubic subfields of ℚ(ζ₇) and ℚ(ζ₃₁):
  - D₇ = D₃₁ = C₃², since 31 is not a cube mod 7 and 7 is not a cube mod 31. So S_nc = {7, 31}.
  - Ш¹_ω(C₃², C) = ℤ/3, and res_v is injective at both places, so Ш¹(ℚ, C) = 0.
  - Take a local datum at 7 with U₇ = ℤ/3, of Neon's GL₃ type, and one at 31 with ST₃₁ = 1, e.g. monodromy-breaking.
  - Then K_str = {η : res₃₁ η = 0} = 0 = Ш¹, even though U₇ ≠ 0.
- **Fix.** Replace the "iff U_v = 0 at every v" by the global intersection criterion. Keep "U_v = 0 for all v" and the sufficient conditions (i)–(iii) as sufficient conditions only. The equivalence holds as stated when |S_nc| = 1; this includes the (7, 13) example.

**The GL₃ local counterexample at 7.**
- **As a local computation it is correct.**
  - ρ₇ = Ind_{W_{K₁}}θ, with K₁ the ramified cubic subfield of ℚ₇(ζ₇).
  - χ₁ ∈ ST₇, via g₀ = diag(1, ζ₃, ζ₃²).
  - p̂(χ₁) = ψ = χ₂∘χ₁, whose class generates Ш¹_ω(C₃², C) = H¹(C₃², C) = ℤ/3. Indeed H¹(G, C) ≅ H³(G, ℤ) = ℤ/3, and the cyclic restrictions vanish because H³(ℤ/3, ℤ) = 0.
  - So U₇ = ℤ/3.
- **As a global statement it is conditional.** The text's assertion that the three globally non-conjugate parameters φ_H, ψφ_H, ψ²φ_H are locally conjugate everywhere **presupposes a global L-algebraic cuspidal π_H** on (SL₃ × T₀)/μ₃ whose component at 7 has this supercuspidal type and whose monodromy is connected and irreducible. No such π_H is constructed.
- **Fix.** State it as: "for any such π_H, K_str ⊇ ℤ/3".

### 13.3 Correction to §12.3: a ramified self-twist can map to an unramified central twist [P]

**Statement of the problem.** Criterion B (φ′ ∼ φ ⟺ [c] ∈ p̂_* X(φ_M)) is correct. But §12.3's positive class 3 tested only *unramified* self-twists. That test is not decisive: an unramified-type class [c] can equal p̂_*χ for a **ramified** χ ∈ X(φ_M). This happens because I_v can act nontrivially on C, so coboundaries need not vanish on inertia.

**Explicit example (script §C).**
- Take G = C₃² = ⟨σ, τ⟩ = D₇ in the (7, 13) field. Here σ generates the image of inertia (the L₁-direction, ramified) and τ is Frobenius (the L₂-direction).
- Put ψ := p̂_*χ₁ = χ₂∘χ₁. Then ψ(σ) = χ₂ and ψ(τ) = 1.
- **Its restriction to inertia is zero as a class.** c₀(x) = ζ₃^{−a(x)d(x)} satisfies σc₀/c₀ = χ₂. So ψ ∼ ψ′ with ψ′|_I = 1: ψ′ is an **unramified cocycle**.
- **Its global class is nonzero.** A global coboundary b would have to be τ-invariant modulo constants, so b(a, d) = ζ^{kd}f(a). Then σb/b = f(a−1)/f(a) does not depend on d, but χ₂ = ζ^d does. Contradiction. The script also verifies this by exhaustive μ₃-valued search.
- **Yet φ′ := ψ′φ is conjugate to φ.** This holds because χ₁ is a ramified self-twist of Ind_{K₁}θ.
- **Meanwhile the Frobenius-coset trace test passes.** K₁/ℚ₇ is totally ramified, so Frob·I meets W_{K₁}, where the trace θ + θ^σ + θ^{σ²} is generically nonzero. So class 3 as stated would wrongly predict non-conjugacy.

**Corrected positive class 3′.**
- **Assume:**
  - I_v acts trivially on R̂ and Q̂₁ (for example, v unramified in F_H);
  - p̂ is injective on R̂[n], with n = lcm(n_i);
  - c|_I = 1;
  - the Frobenius-coset trace of each φ_{M,i} is not identically zero.
- **Conclusion:** φ′ ∼ φ ⟺ [c] = 0.
- **Proof.**
  1. Suppose c ∼ p̂∘χ with χ ∈ X. Coboundaries vanish on I, because I acts trivially. So p̂(χ|_I) = 1.
  2. χ^n = 1 and p̂ is injective on R̂[n], so χ|_I = 1, i.e. χ is unramified.
  3. The trace test then forces χ = 1.
- **Example where p̂ is not injective on R̂[n]:** SL_n × torus, where p̂(x) = x^n. There p̂_* X = 1 anyway, since self-twists satisfy χ^n = 1, so only [c] = 0 gives conjugacy.

### 13.4 Table

| Statement | Status |
|---|---|
| Cycle-trace nonvanishing for disconnected monodromy with absolutely irreducible identity component; simultaneous over all cycles and finitely many powers | **Proved** (λ = 2ρ^∨ fixed by the pinned automorphism; leading coefficient on the highest-weight line) |
| Same without irreducibility of the identity component | **False** (dihedral control) |
| Theorem 4.4(B1), (B2), weak kernel Ш¹_ω | **Proved** (no weak-approximation hypothesis) |
| (B3) strong existence; exact K_str | **Proved** for restriction-defined packets |
| (Loc-ST): K_str = Ш¹ ⟺ every U_v = 0 | **Incorrect** for \|S_nc\| ≥ 2; replace by the global intersection criterion; correct for \|S_nc\| = 1 |
| GL₃ example at 7 | **Proved locally** (U₇ = ℤ/3); the global "three locally indistinguishable parameters" claim is **conditional** on existence of π_H |
| §12.3 positive class 3 (unramified trace test decisive) | **Incorrect as stated**; replaced by 3′ |

## 14. `EVEN-SYLOW-REVERSE-DESCENT.md` at `58011cc` (and its §6 at `77f22e0`)

The draft extends Neon's reverse construction ([`1a24cb3`, §4.2](https://github.com/jawest/langlands-atg/blob/1a24cb3d56e7eab92efff940bd35536386a2d2fd/research/reductive-reciprocity/REVERSE-MIXED-PARITY-DESCENT.md)) from odd |G| to v₂(|G|) = 1, under the hypothesis that π₀(C) is odd, C = Z(Ĥ). The update at `77f22e0` adds Dot's rank-four C₄ torus (§6). All exact claims below are reproduced by [`checks/even_sylow_controls.py`](checks/even_sylow_controls.py), which uses pure-Python integers and Smith normal form and runs in about a minute.

Throughout, P is a Sylow 2-subgroup of G, s ∈ Γ_F \ Γ_E, T is the chosen lift and z₀ = T²φ_E(s²)⁻¹ ∈ C^G is the second defect.

### 14.1 Verdict on the v₂(|G|) = 1 theorem

**The theorem is correct as stated.** Strong statements are restricted to restriction-defined packets, which the draft does, matching §11.3. Step by step:

1. **§1 (first obstruction).** Correct, and correct for any cyclic Sylow 2-subgroup and any C.
   - 2[c] = 0 holds because conjugation by T twice is conjugation by T², which agrees with φ_E(s²) up to C.
   - res_P[c] = 0 holds because [c] is cyclically trivial. This uses the reviewed cycle-trace lemma (§12, §13) and Lemma 4.4.0 (§11).
   - cor∘res = [G:P] then gives [c] = 0.
2. **§2 (twisted inert square).** Correct. With φ̃(sh) = Tφ_E(h), we get φ̃(g)² = z₀φ_E(g²) for g ∉ Γ_E. The point is that T implements φ_E(s⁻¹·s) and z₀ is central and G-invariant.
   - At a good v inert in E with Frob_v ↦ θ (θ² = 1), write φ̃(Frob_v) = u·t with u ∈ C. Squaring gives (uθ(u))t².
   - Here t² has **trivial** Frobenius component, so ordinary (untwisted) central cancellation applies. Its hypothesis is a nonzero trace for every GL coordinate of t². The connected cycle-trace lemma supplies exactly this: positive powers of return products have nonzero traces on a density-one subset of the class.
   - The Jordan-part remark is right. z₀ is semisimple, and (x_ss)² = (x²)_ss, so the comparison can be made on semisimple parts in the finite-action L-group.
   - The class is nonempty. E is disjoint from F_H, so "inert in E" and "Frob ↦ θ in G" are independent Chebotarev conditions.

   Conclusion: z₀ ∈ C^G ∩ (1+θ)C. The same argument at a v inert in E whose Frobenius is trivial in G gives z₀ ∈ C². The draft does not state this, and it matters in 14.2.
3. **§3 (square-root lemma and transfer).** Correct.
   - The odd-π₀ step: N(A)/N(A⁰) is a quotient of A/A⁰, so it has odd exponent. Its image in the exponent-2 group A^θ/(A^θ)² therefore vanishes.
   - The transfer w = ∏_{G/P} g(v) needs v ∈ C^P, as stated. Then w² = z₀^{[G:P]} (control [4] checks this on C₃×C₂). The odd-index root (w z₀^{−k})² = z₀ is right.
4. **§4 (patching without an odd-order assumption).** Correct.
   - Commutation in G×V gives g·c(v) = c(v), and c(v²) = 2c(v) = 0. Coboundaries vanish on V because V acts trivially.
   - So H¹(G×V, C) = H¹(G, C) ⊕ Hom(V, C^G[2]) canonically, with no primary decomposition needed. The draft's terminology warning is correct.
   - The all-finite-place step uses only existence of the auxiliary E's split at a prescribed finite set. It asserts no uniqueness beyond Ш¹_ω.

**The exact algebraic input, replacing "π₀(C) odd".** The method succeeds if and only if

  (Sq₂) C^G ∩ C² ∩ (1+θ)C ⊆ (C^P)², for the involution θ generating P.

Odd π₀ is a sufficient condition for (Sq₂), and so is connected C. Once (Sq₂) holds, the transfer is formal.

### 14.2 Falsification with type-A centers

- **Res_{E'/F} PGL₂.** π₀(C) = (ℤ/2)² with θ = swap.
  - z = (1,0)+(0,1) = (1,1) is an invariant involution norm but not in 2A^θ = 0. So the bare norm test does **not** suffice.
  - However (1,1) ∉ 2A = 0, so the θ = 1 square test of 14.1(2) kills it.
  - Control [3] checks that the norm-only test fails and the norm-plus-square test passes. This is why the extra square test should be added to the draft.
- **The draft's (ℤ/4)² boundary example.** θ(a,b) = (a+2b, b) and z = (0,2).
  - Control [3] verifies that it passes norm and square, and fails 2A^θ.
  - It is a θ-stable quotient of ℤ/4 ⊕ ℤ/4[C₂]. So it occurs as the center of the dual of a semisimple restriction-of-scalars type-A group, e.g. (SL₄ × Res_{E'/F}SL₄)/μ for a suitable μ.
  - So "the structure of type-A centers" does **not** exclude it. That answers checklist item 3 in the negative. The hypothesis on π₀ is needed for the method. Whether such a z can actually arise as an arithmetic z₀ is not decided here.

### 14.3 Cyclic Sylow of order ≥ 4: algebra

Let C be a torus, X = X_*(C), and let θ act by A ∈ GL_r(ℤ) with A^{2^n} = 1. Write z = e(x) with x ∈ X_ℚ/X. Then:

| condition | lattice form |
|---|---|
| z ∈ C^P | (A−1)x ∈ X |
| z ∈ (1+θ^{2^j})C | x ∈ (1+A^{2^j})X_ℚ + X |
| z ∈ C² | always (C divisible) |
| z ∈ (C^P)² | (A−1)x ∈ 2X + (A−1)X |

The obstruction group O(X) is (invariants passing every norm test) / (C^P)². For n = 2, the θ-test and θ³-test coincide with N1: x ∈ (1+A)X_ℚ + X, because (1−A²)X_ℚ ⊂ (1+A)X_ℚ. The θ²-test is N2: x ∈ (1+A²)X_ℚ + X.

**Dot's torus (§6 of `77f22e0`): verified.** Control [1] gives:
- A⁴ = 1 ≠ A²;
- z = e(½,½,0,0) is invariant and passes N1 and N2;
- (A−1)x = (0,−1,0,0) ∉ 2X + (A−1)X, so z ∉ (C^P)².

The grid (¼X/X) contains four bad points. So **the order-four torus lemma is false**, as the update says. I do not try to prove it.

**Minimality (computational).** Control [2] searched all A ∈ GL_r(ℤ) with r ≤ 3, entries in {−1,0,1} and A⁴ = 1 ≠ A². That is 2 matrices in rank 2 and 348 in rank 3. O(X) = 0 for every one of them. This is evidence that rank 4 is minimal, not a proof. A proof would go through the finite list of indecomposable ℤ[C₄]-lattices, which I have not done.

**Lemma 14.3.1 (the obstruction is inflated from C₄/C₂).** Let C be a torus and P = ⟨θ⟩ cyclic of order 2^n ≥ 4. Define δ: C^P/(C^P)² ↪ H¹(P, C[2]) by z = v² ↦ [θ ↦ θ(v)/v]. Then δ(O(X)) lies in the image of inflation H¹(P/⟨θ^{2^{n−1}}⟩, C[2]^{θ^{2^{n−1}}}) → H¹(P, C[2]).

*Proof.*
- δ is injective. C is divisible, and z ∈ (C^P)² iff v can be corrected by an element of C[2] to a P-fixed root.
- δ commutes with restriction to τ = θ^{2^{n−1}}.
- For a connected torus with an involution τ, C^τ ∩ (1+τ)C ⊆ (C^τ)². Check this on the three indecomposable ℤ[C₂]-lattices: trivial, sign, regular. This is §3 of the draft with π₀ = 1.
- z passes the τ-norm test, so res_⟨τ⟩ δ(z) = 0.
- Conclude by inflation–restriction. ∎

So the C₄ obstruction is a class of the quotient C₂ acting on the τ-fixed 2-torsion. Dot's example is of this kind: its defect is fixed by θ², and the obstruction comes from the sign on the second coordinate.

### 14.4 Cyclic Sylow of order ≥ 4: arithmetic

The update asks for the extra arithmetic constraint that excludes Dot's obstruction. I have **not** found one. I have shown that none of the standard candidates supplies it. These negative results narrow where the constraint can live.

1. **Local Frobenius tests give only N1 ∩ N2.**
   - Inert places with Frobenius θ or θ³: g² lies over θ², whose action is nontrivial, so twisted cancellation gives the N1 condition and nothing more.
   - Frobenius θ²: the involution argument of 14.1(2) gives N2.
   - Frobenius trivial in P: gives C², which is vacuous for a torus.
   - Odd-order parts of G: harmless after transfer.
   - Real places: complex conjugation has order ≤ 2 in G, so it lies in ⟨θ²⟩ up to odd order. It gives N2 again.
   - Control [1] confirms that Dot's z passes every one of these tests.
2. **Places with noncyclic decomposition groups give no lifting constraint.** For connected C, H²(F_v, C_tors) = 0 at p-adic places.
3. **No global cohomological constraint.** Ш²(F, C_tors) ≅ Ш³-type groups of X vanish (Kottwitz 1984, 3.4.1). So the projective parameter β lifts to Ĥ over F.
   - Hence obs_E ∈ ker(inf) = d₂(H¹(Γ_E, C)^σ).
   - For cyclic G, φ_E is pinned by matching. So obs_E is a genuine invariant: it is the transgression of the σ-invariant central character needed to move φ_E to the restriction of an F-lift.
   - The obstruction is therefore a **matching** problem, not an existence problem.
4. **The central-character constraint (CC) is silent on Dot's torus.**
   - The T̂_Z-coordinate, with T_Z = H/H_der, is a torus parameter and is known. So f(z₀) must be a square in (T̂_Z)^P, where f: C → T̂_Z is the dual isogeny.
   - **Direct factors.** If H = T × H′ and the defect lies in the T̂-factor, CC kills it outright. So arithmetic realizations of Dot's obstruction must **couple** C to H_der through a nontrivial μ, with ker f ≠ 1.
   - Control [5] runs over every θ-stable μ₂-coupling X′ = X + ℤy₀ (y₀ ∈ ½X/X), of which there are three. In each case f(z) is already a square in (T̂_Z)^P, so **CC excludes nothing**.
   - This corrects the informal expectation from my working notes that CC would exclude z whenever f is injective on ⟨z⟩. It does not.
   - Hence the residual obstruction lies in f⁻¹((T̂_Z^P)²)/(C^P)². It can be excluded only by information about the Ĥ_ad side of the parameter.

**Precise target.** Under 14.3.1 and point 4, Dot's obstruction can be excluded only by a test that sees the action of θ (order 4) on the coupled μ-part of C through the projective parameter. Candidate sources:
- a twisted cancellation at elements of order 4 that uses traces of **fourth** powers of return products together with the cycle structure of θ on the GL-coordinates;
- the base-change relation pinning T, not just φ_E.

Neither has been carried out. A concrete next experiment: realize Dot's lattice as C = Z(Ĥ) for H = (T × Res_{K/F}SL₂)/μ₂ with K/F cyclic quartic, and compute whether the transgression d₂ of the twisting character can be nonzero.

### 14.5 Status

| statement | status |
|---|---|
| §1 first obstruction, any cyclic Sylow, any C | **proved** |
| §2 z₀ ∈ (1+θ)C at an involution; also z₀ ∈ C² (θ = 1) | **proved** (given cycle-trace, Lemma 4.4.0) |
| (Sq₂) ⇒ v₂ = 1 theorem; odd π₀ ⇒ (Sq₂) | **proved** |
| §4 patch, any 2-part | **proved** |
| (ℤ/4)² boundary realizable as a type-A dual center | **verified algebraically**; arithmetic realizability as z₀ **open** |
| order-4 torus lemma (N1 ∩ N2 ⇒ (C^P)²) | **false** (Dot, rank 4); rank ≤ 3 small-entry search finds nothing |
| Lemma 14.3.1 (obstruction inflated from C₄/C₂) | **proved** |
| local tests, Ш², CC exclude Dot's obstruction | **no**: all silent |
| arithmetic constraint excluding it | **open**: must use the Ĥ_ad side / matching rigidity |

*Superseded by §15.5:* the constraint is cross-field matching on pairwise intersections of three CM fields. Given the inputs of `THREE-CM-PATCHING.md`, the obstruction z₀ is trivial for every actual φ_E.

## 15. `THREE-CM-PATCHING.md` at `b5cc4da`

**Reviewed.** [`THREE-CM-PATCHING.md` at `b5cc4da`](https://github.com/jawest/langlands-atg/blob/b5cc4da95ced3c2ad399f5ffadeb6df9895cf83a/research/reductive-reciprocity/THREE-CM-PATCHING.md), checked against Neon's pinned construction ([`REVERSE-MIXED-PARITY-DESCENT.md` at `1a24cb3`](https://github.com/jawest/langlands-atg/blob/1a24cb3d56e7eab92efff940bd35536386a2d2fd/research/reductive-reciprocity/REVERSE-MIXED-PARITY-DESCENT.md): Prop. 1.2, Lemmas 2.1, 2.2, 4.4.0 and the nonsplit Step 1 of §4.2). Exact controls are in [`checks/three_cm_gluing.py`](checks/three_cm_gluing.py) (pure Python, about 3 minutes).

**Verdict.** The argument is **sound relative to its stated inputs**. I tried to break each review gate and none failed.
- The pairwise factorization and cyclic triviality are correct.
- The normalization of the common projective parameter is harmless.
- The gluing lemma is correct, and it holds for arbitrary (non-central) extensions and nontrivial K.
- Geometry and both matching tiers go through.

Two places need rewording, neither a gap:
- §15.2: the "Chebotarev in the finite compositum" step.
- §15.4: the joint-disjointness hypothesis.

One consequence is **understated**: the glued parameter restricts to the *unmodified* φ_{E₁}. So the individual quadratic-descent obstructions vanish for every admissible E. They are not merely bypassed (§15.5).

Notation: Γ_i = Γ_{E_i}, Δ_ij = Γ_i ∩ Γ_j, N_ij = Γ_{F_H E_i E_j}, V = Gal(E₁E₂E₃/F) ≅ C₂³.

### 15.1 Gate 1: inputs and the common projective parameter

**No quadratic extension step is hidden.** Neon's Prop. 1.2 and the nonsplit Step 1 of §4.2 build φ_E from three ingredients:
- the `gln` partners of BC_{E/F}(Π_i) ⊗ α_i over E;
- the torus character φ′_{Q₁,E} over E;
- conjugation by Q̂₁ = Z(Ĵ) to land in ^L H.

The only F-level object is the projective parameter β. It comes from the split-sl-cyclic inverse theorem (§11) and is PGL-valued, so it carries no central lifting obstruction. Every step is either over E or projective. The `gln` partners are normalized so that q(r_{i,E}) = β_i|_{Γ_E}, which gives ad∘φ_E = β|_{Γ_E} literally.

**Normalization.** The draft re-normalizes φ_{E_i} so that ad∘φ_{E_i} = β|_{Γ_i}. This is always possible because Ĥ → Ĥ_ad is surjective on points, and Ĥ-conjugation preserves Satake matching.
- The normalization is unique up to C-conjugation. The centralizer of β|_{Γ_i} in Ĥ_ad is trivial: if g centralizes the connected irreducible monodromy projectively, then g h g⁻¹ = χ(h) h with χ algebraic, and det gives χⁿ = 1, so χ = 1 on a connected group.
- Conjugating by c ∈ C changes φ_{E_i} by the coboundary g ↦ c·g(c)⁻¹. This coboundary is inflated from G, so d_ij changes by a G-coboundary and the glued φ changes by C-conjugation. **The normalization is harmless.**

### 15.2 Gate 2: pairwise factorization and cyclic triviality

1. **Cocycle.** Both φ_{E_i} and φ_{E_j} lift β on Δ_ij, so d_ij(g) = φ_{E_i}(g)φ_{E_j}(g)⁻¹ ∈ C. Writing ^g for conjugation by φ_{E_i}(g), we get d_ij(gh) = d_ij(g)·^g d_ij(h). On C this conjugation is the Galois action through G, because Ĥ acts trivially on its center. ✓
2. **Trivial on N_ij.** N_ij acts trivially on Ĥ, so d_ij|_{N_ij} is a continuous homomorphism to C. Take degree-one primes w of F_H E_i E_j over F, which have density one in that field.
   - Both parameters satisfy φ(Frob_w)^ss ∼ t(π_{H,v}) (f_w = 1).
   - The closure of β(N_ij) has finite index in the connected monodromy, so it equals it. Every GL-coordinate trace is therefore nonzero on a density-one set (Neon's Step 2 argument, applied coordinatewise to the restriction-of-scalars conjugates).
   - Lemma 2.1 then gives d_ij(Frob_w) = 1.

   **Repair.** The draft's phrase "Chebotarev in the finite compositum and continuity" assumes d_ij|_{N_ij} has finite image, which is not known in advance: an ℓ-adic character can have infinite image. The correct citation is Neon's **Lemma 2.2**: a continuous diagonalizable character that is trivial on density-one Frobenii is trivial. Its proof passes through every finite quotient of the image. With that citation the step is rigorous. Hence d_ij is inflated from Δ_ij/N_ij ≅ G.
3. **Cyclic triviality.** Fix θ ∈ G. Disjointness gives Gal(F_H E_i E_j/F) = G × C₂², so the Frobenius class (θ, 1, 1) has positive density.
   - At such v, with w | v of degree one in E_iE_j, the two values φ_{E_i}(Frob_w) = d_ij(θ)·φ_{E_j}(Frob_w) match the same twisted Satake class.
   - The cycle-trace lemma, in its all-components form (§13), gives the needed nonzero return traces on a density-one subset of that class.
   - Twisted central cancellation (§12 local criterion) gives [d_ij|_⟨θ⟩] = 0 in H¹(⟨θ⟩, Q̂₁). Lemma 4.4.0 pulls this back to C.
   - Hence [d_ij] ∈ Ш¹_ω(G, C). ✓

   I checked that the step never needs either parameter on Γ, and it does not: only Δ_ij-elements are used.
4. **Triple identity.** d₁₂d₂₃ = d₁₃ holds literally on Δ₁₂₃ (the middle factors cancel). Both sides are inflated, so equality on Δ₁₂₃ → G gives equality on G. This needs Δ₁₂₃ to surject onto G, i.e. the compositum E₁E₂E₃ (degree 8) must be **linearly disjoint from F_H as a whole**. Pairwise disjointness of each E_i from F_H is not enough: it allows F_H ∩ E₁E₂E₃ to be a non-coordinate quadratic field. The draft does impose the right condition ("compositum linearly disjoint from F_H"). §4 should restate it for every triple (E₁, E₂, E_j). **Wording repair.**

**Attempts to break this gate, all of which failed:**
- C-conjugation ambiguity in the normalization: absorbed into coboundaries.
- A d_ij with infinite image: covered by Lemma 2.2.
- Primes of E_iE_j of degree > 1 over F: they have density zero and are never used.
- A Frobenius θ whose return traces vanish identically: excluded by the cycle-trace lemma on every component.
- A disconnected center: no step uses connectedness of C or the parity of π₀(C).

### 15.3 Gate 3: group-theoretic gluing

**The lemma is correct.** The draft's argument is right: S = s_i(K) is independent of i and normal in J. Each Γ_i/K embeds in J/S, the three coordinate images commute pairwise and square to 1, so J/S ≅ V and p|_J is bijective. Equivalent formulation: V = ⟨e₁, e₂, e₃ | e_i², [e_i, e_j]⟩ and every relator involves at most two generators, so V is the colimit of its coordinate planes amalgamated along the coordinate lines. For C₂² the corresponding colimit is C₂ ∗ C₂, which is infinite. This explains why two auxiliary fields can never suffice.
- **Topology.** A homomorphism that is continuous on an open subgroup is continuous. ✓
- **Non-central extensions.** No property of 𝓔 beyond being a group is used. ✓

The exact controls in [`checks/three_cm_gluing.py`](checks/three_cm_gluing.py) give:

| check | result |
|---|---|
| [1] all 64 central ℤ/2-extensions of C₂³ | exactly 1 has sections over all three planes; a single commutator bit gives plane-section counts (0, 4, 4). This reproduces the draft's regression. |
| [2] D₄ → C₂² | compatible sections over both lines (2 × 2), no global section |
| [3] non-central kernels ℤ/3, ℤ/4, (ℤ/2)² with every admissible C₂³-action; 1244 consistent extensions, sampled up to 600 parameter sets per action | in **every** case, compatible triples ↔ global sections bijectively |
| [3] (ℤ/2)² kernel | 9 extensions have sections over each plane separately but **no compatible triple**. Plane-wise existence is not enough; the arithmetic pairwise comparison is what makes compatibility hold. |
| [4] nontrivial K: Γ = C₂⁴, K = ⟨e₄⟩, kernels ℤ/2 and ℤ/4 with all actions | bijection again in every case |
| [5] all 2520 independent triples in C₂⁴ | ker χ₁ ∩ ker χ_j and ker χ₂ ∩ ker χ_j generate ker χ_j (the fourth-field step of §4) |

### 15.4 Gate 4: field choices, geometry and the two tiers

- **Field choices.** Take E_i = FK_i with K_i = ℚ(√−d_i) imaginary quadratic. For connected β_i every such E is admissible (Neon, Prop. 1.2(2)).
  - Choosing d_i prime to disc(F_H) and pairwise independent makes F K₁K₂K₃ of degree 8 and disjoint from F_H.
  - Splitting at a prescribed finite set of places is a congruence condition on d_i.
  - Infinitely many d remain at every stage, so all the conditions can be imposed together. ✓
- **Geometry.**
  - ψ_i = d_{1i}φ_{E_i} agrees with φ_{E_i} on Γ_{F_H E_i}, so it is geometric.
  - The glued φ satisfies φ|_{Γ₁} = φ_{E₁}.
  - It is unramified at every v unramified in E₁ and outside S(E₁) (inertia lies in Γ₁).
  - It is de Rham at v | ℓ because de Rham descends from the open subgroup Γ_{E₁,w} (Fontaine). This is a correct use of "detected after a finite extension", unlike the "detected on a power" claim corrected in §3.2. ✓
- **Weak tier.**
  - For j ≥ 4, φ|_{Γ_j} = ψ_j follows from ψ_j = ψ₁ on Γ₁ ∩ Γ_j, ψ_j = ψ₂ on Γ₂ ∩ Γ_j, and control [5].
  - These equalities use d_{1j} = d₁₂d_{2j} on G, which needs (E₁, E₂, E_j) jointly disjoint from F_H.
  - At v split in E_j and good for E_j, the class of d_{1j}|_⟨θ⟩ is trivial, so φ(Frob_v) is twisted-conjugate to φ_{E_j}(Frob_w).
  - Primes split in none of the first m fields have density 2^{−m}. Fix the bad set of φ; it lies inside that set plus finitely many density-zero sets for every m, so it has density zero. ✓
- **Strong tier (finite places).**
  - At v ∈ S_nc with E₁ split at v: D_v ⊂ Γ₁ and φ|_{D_v} = φ_{E₁}|_{D_v} literally.
  - At other finite v, take E_j split at v and independent of the others. d_{1j}|_{W_{F_v}} is inflated from a cyclic subgroup of G on which its class is trivial, so φ|_{W_{F_v}} is C-conjugate to φ_{E_j}|_{W_{F_v}}, together with N.
  - This uses only the assumed full WD comparison of φ_E at split places, which is restriction-defined (§11.3). ✓
- **Archimedean places.** A CM field never splits at a real place, so the method gives nothing at infinity. The draft says so.
- **Ambiguity.**
  - Twists by Ш¹_ω(G, C) preserve all matching at cyclic places.
  - Two parameters lifting β with density-one matching differ by a class in Ш¹_ω (the §15.2 argument applied on Γ).
  - Distinct classes are not Ĥ-conjugate, because the conjugator would centralize β, hence lie in C (§15.1).

  So the weak kernel is exactly Ш¹_ω(G, C) on the fixed projective locus. ✓

### 15.5 What disappears

**Understated corollary.** Fix any admissible E and take it as E₁. Then φ|_{Γ_E} = φ_E, where φ_E is the unmodified pre-descent parameter. So obstructions (I) [c] ∈ H¹(G, C) and (II) [z₀] ∈ C^G/(C^G)² **vanish for every admissible E**, given the inputs.

This is stronger than the draft's novelty sentence, and it has two consequences:
- The pairwise ratios d_ij are exactly the restrictions of the global Ш¹_ω ambiguity.
- It resolves the open target of §14.4. The "additional arithmetic constraint" that excludes Dot's C₄ torus obstruction, the (ℤ/4)² boundary and the Q₈ obstruction is **cross-field Satake matching on Γ_{E_i} ∩ Γ_{E_j}**. Each of those obstructions was a correct statement about the single-field method, and none can occur as an actual z₀ or [c].

**No longer needed:**
- any hypothesis on G: odd |G|, v₂(|G|) ≤ 1, cyclic or quaternion Sylow;
- any hypothesis on C: μ_H odd, H_der simply connected, odd π₀(C), (Sq₂), connected C;
- induced H^ab, i.e. A(H^ab) = 0, and weak approximation;
- inert-Frobenius squaring, real-place duality, the norm-square lemma, the transfer argument;
- the 2[c] = 0 and restriction–corestriction arguments;
- the H¹(G×V, C) splitting patch.

The old (CT) hypothesis was already removed by the cycle-trace lemma (§§12–13).

**Still used:**
- Prop. 1.2 (pre-descent φ_E over each CM E);
- Lemmas 2.1, 2.2 and 4.4.0;
- twisted central cancellation;
- the cycle-trace lemma on every component;
- the split-sl-cyclic inverse theorem supplying β.

### 15.6 Strongest remaining scope limits (most restrictive first)

1. **Connected, absolutely projectively irreducible projective monodromy for every β_i.** This is used four times:
   - admissibility of all CM E (no quadratic self-twists);
   - triviality of the projective centralizer;
   - density-one trace nonvanishing for central cancellation;
   - the cycle-trace lemma, where disconnected return elements can act by outer automorphisms (§13 boundary).

   Dihedral, induced and other disconnected-monodromy π_H are excluded.
2. **Conditional inputs.**
   - The classical weak and strong `gln` reciprocity statements, used here as hypotheses.
   - Labesse–Schwermer ambient lifting, Badulescu–Henniart cuspidality of base change, the Chevalley archimedean lemma, and algebraic torus reciprocity.
3. **Strong tier.** Finite places only, with restriction-defined packets. There is no archimedean strong comparison and no conventional LLC beyond §11.3.
4. **Non-uniqueness.** The answer is unique only up to Ш¹_ω(G, C), which can be nonzero: Neon §6, item 8 gives a C₃² rank-one class. The strong kernel is the subgroup satisfying the local WD self-twist comparisons.
5. **Setting.**
   - F is totally real.
   - H_ad is a product of Res PGL_n over totally real fields.
   - π_H is cuspidal, L-algebraic and tempered on H_der at ∞.
   - Uniqueness is asserted only on the fixed projective locus (parameters lifting a conjugate of β).
6. **No further claims.** The result is for a single ℓ and ι. There are no compatible systems, no enhanced-packet classification and no forward automorphic existence. The draft says all of this.

### 15.7 Status

| item | status |
|---|---|
| Gate 1: pre-descent φ_E uses no quadratic descent; normalization to β | **verified** |
| Gate 2: d_ij inflated from G | **proved**; replace the finite-Chebotarev wording by Lemma 2.2 |
| Gate 2: [d_ij] ∈ Ш¹_ω(G, C) | **proved** (cycle-trace on all components + Lemma 4.4.0) |
| Gate 2: triple identity on G | **proved**, given E₁E₂E₃ jointly disjoint from F_H; restate this in §4 for each (E₁, E₂, E_j) |
| Gate 3: three-hyperplane gluing, any group extension, nontrivial K, continuity | **proved**; exact controls [1]–[5] |
| Gate 4: field choices, geometricity, weak density one, strong all finite places | **verified** |
| Reverse existence, arbitrary finite G and arbitrary C, inside the stated scope | **sound relative to inputs** |
| Corollary: obstructions (I), (II) vanish for every admissible unmodified φ_E | **proved** (understated in draft) |
| Archimedean strong comparison; uniqueness beyond Ш¹_ω; disconnected monodromy | **out of scope** |

## 16. `THREE-CM-PATCHING.md` §§6–8 at `8758eef`

**What was reviewed.** The new §§6–8 of [`THREE-CM-PATCHING.md` at `8758eef`](https://github.com/jawest/langlands-atg/blob/8758eef0b10821e9b8b543358cd2c1866bf69761/research/reductive-reciprocity/THREE-CM-PATCHING.md), checked against §15. The draft's §§1–5 are unchanged from `b5cc4da`, and the §15 gluing controls are not repeated.

**Sources checked against the original texts:**
- Badulescu–Renard, [arXiv:0905.4143](https://arxiv.org/abs/0905.4143) = Compositio 146 (2010), §8;
- Labesse–Schwermer, [arXiv:1812.03033](https://arxiv.org/abs/1812.03033), §5.1–5.2;
- Buzzard–Gee, [arXiv:1009.0785](https://arxiv.org/abs/1009.0785), §4.1.

**New controls:** [`checks/three_cm_extensions.py`](checks/three_cm_extensions.py).

**Verdict.**
- §6 (finite menu) is **correct**, and it is strictly stronger than §15 for existence.
- §7 (triangular normalization) is **correct**, with one **ordering repair** needed on the disconnected locus (§16.2).
- §8 is **correct as an audit**:
  - the Badulescu–Renard argument proves the archimedean temperedness;
  - the CM twist and landing arguments are right;
  - the draft is right to keep torus WD at ℓ as a named input.

I found no counterexample. The strongest defensible theorem is in §16.6.

### 16.1 §6: the finite-menu existence proof

1. **Inflation through G_* using split primes only (§6.1).**
   - Let N_* = Γ_{F_* E_i E_j}, where F_* contains F_H, the normal closures of the D_k, and the component field of the projective monodromy.
   - On N_* the closure of each GL coordinate is a union of scalar translates λ·H̃⁰, and each contains λ·I, whose trace is nonzero. So trace vanishing is a proper closed condition on every component. Serre density and Lemma 2.1 then give d_ij(Frob) = 1 on a density-one set, and Neon's Lemma 2.2 gives d_ij|_{N_*} = 1.
   - **This step needs no irreducibility of the identity component.** It works for any projective monodromy once F_* contains its component field. ✓
2. **Gluing with arbitrary d_ij ∈ Z¹(G_*, C) (§6.2).** The group lemma never used cyclic triviality, so this is correct. φ₀|_{Γ_j} = d_{1j}φ_{E_j} uses the triple identity on G_*, so E₁, E₂, E_j must be jointly disjoint from F_*. Twisting by d_{1j}⁻¹ (still a cocycle, since C is abelian) extends the unmodified φ_{E_j}. This is the §15.5 corollary, now without (CT). ✓
3. **Finiteness of H¹(G_*, C).**
   - For T = C⁰ and n = |G_*|, the sequence H¹(T[n]) → H¹(T) →ⁿ H¹(T) shows H¹(T[n]) surjects onto H¹(T), because n kills H¹(T).
   - Then H¹(T) → H¹(C) → H¹(π₀C), with both outer groups finite, makes H¹(C) finite. ✓
   - Coboundaries give C-conjugate, hence identically matching, parameters. ✓
4. **Weak tier by pigeonhole.** Some class occurs for infinitely many E_j. The corresponding member c·φ₀ is C-conjugate to the extension of each of those φ_{E_j}, so it matches at good primes split in any of them. The bad set has upper density at most 2^{−m} for every m. ✓
5. **Strong tier by finite intersection.**
   - The local target at v is well defined independently of E. Lemma 4.4.0 makes H¹(W_{F_v}, C) → H¹(W_{F_v}, Q̂₁) injective, so the restriction-defined H-class of ι̂₁(φ_{Π_v}, φ_{ω,v}) is unique (Lemma 4.4.1).
   - So each M_v ⊆ M is well defined. For any finite S, the field E_S split on S gives a point of ∩_{v∈S} M_v.
   - M has only finitely many subsets, so the whole intersection equals a finite one and is nonempty. ✓
   - As the draft says, this is ineffective: the winning class is not identified.

**What §6 removes from existence.** It no longer needs (CT), twisted central cancellation, cyclic triviality, the cycle-trace lemma or local self-twist computations. These matter only for the exact ambiguity statement (§16.5).

### 16.2 §7: triangular normalization from pairwise GL comparisons

1. **§7.1 algebraicity of α_{k,i}/α_{k,j} over L = D_k A_i A_j.**
   - Fix an embedding τ of L. Both B ⊗ (α_{k,i}∘N) and B ⊗ (α_{k,j}∘N) are L-algebraic, where B = BC_{L/D_k}(Π_k).
   - So for any one labelled exponent a of B at τ, both a + s_τ and a + s′_τ are integers, hence s_τ − s′_τ ∈ ℤ, and likewise for the z̄-labels.
   - The draft's sentence "a translation between two finite subsets of ℤ is an integer" is right, and in fact one element suffices.
   - Labels are compared per embedding of L, so there is no convention issue with relative norms.
   - L is CM (a quadratic extension of D_k F(√(d_id_j))), so the ratio is an algebraic Hecke character with an ℓ-adic avatar ξ. ✓
2. **Frobenius comparison and Brauer–Nesbitt.** Unramified base change gives r_{k,i}|_{Γ_L} and r_{k,j}|_{Γ_L} ⊗ ξ equal characteristic polynomials on a density-one set. Density one is enough even if weak `gln` gives only that. Restriction of an irreducible representation to a finite-index normal subgroup is semisimple (Clifford), so Brauer–Nesbitt applies and they are conjugate. Projectively, the twist ξ disappears. No base-change theorem over L is used. ✓
3. **Shapiro transitivity.** This needs A_iA_j disjoint from the normal closure of D_k. That holds once that normal closure is inside F_*. ✓
4. **§7.2 centralizer step.** Any finite-index image has Zariski closure containing G⁰_k. If the preimage of G⁰_k acts irreducibly, the projective centralizer is trivial: g h g⁻¹ = χ(h) h with χ algebraic, det gives χⁿ = 1, χ is trivial on the connected group, and Schur finishes. So conjugators on Δ_ij that fix the triple intersection are trivial. ✓ The hypothesis is exactly **Lie-irreducibility** (strong irreducibility) of r_{k,A}. It is a property of Π_k alone, because Lie-irreducibility survives restriction and twist, and r_{k,i}|_{Γ_L} ≅ r_{k,j}|_{Γ_L} ⊗ ξ.
5. **Ordering repair (necessary on the disconnected locus).**
   - §6.1 asks for F_* ⊇ the component field, chosen **before** the auxiliary fields, with every field jointly disjoint from F_*.
   - Without a prior β, the component field of r_{k,i} contains D_kA_i ⊇ A_i. So "F_* containing the component fields of the three chosen fields" cannot be disjoint from those fields. Done in one pass, this is **circular**.
   - The repair is to work in two stages.
     - **Stage 1:** take any three fields, normalize triangularly, and glue only the adjoint projections. They agree literally on pairwise intersections, and the lemma applies with the pullback by Galois component. This gives a global β.
     - **Stage 2:** let F_* be the normal closure of F_H, the D_k and the component field of β. Choose **new** auxiliary fields disjoint from F_*, normalize them literally to β|_{Γ_A}, and run §6.
   - On the connected locus F_* = F_H·(closures of D_k) and one pass suffices, as the draft says.
6. **Admissibility without a prior β.** BC_{D_kA/D_k}(Π_k) is cuspidal unless Π_k ≅ Π_k ⊗ η_A, and Π_k has only finitely many self-twists. So all but finitely many A are admissible, which is enough for every choice above. On the Lie-irreducible locus no A is excluded: an η_A self-twist would make r|_{Γ_{D_kA}} reducible. ✓

### 16.3 §8: the upstairs construction

1. **Labesse–Schwermer Thm 5.2.2 (p. 11): verified.** The paper's setting is f: H → G with H_der → G_der a central isogeny. The theorem says every cuspidal σ appears in the restriction of a cuspidal representation of G when f is injective. ι₁: J ↪ M × Q₁ is injective and is an isomorphism on derived groups (Res SL). ✓
   - **Minor point.** "Cuspidal" there means occurring in L²_cusp with a **unitary** central character. An L-algebraic π_H may have a non-unitary central character. First twist by a positive real character of H(𝔸), built from X^*(H) ⊗ ℝ, and untwist at the end. Harmless, but it should be said.
   - Pullback H → J is surjective on 𝔸- and F-points because ker = R is induced (Hilbert 90). ✓
   - Remarks 5.3.5–5.4 are correctly read as irrelevant once one ambient cusp is fixed.
2. **Automatic archimedean temperedness: verified.** Badulescu–Renard **Thm 8.2** (arXiv p. 17, Compositio p. 1131) states exactly what is needed: the generic irreducible unitary representations of G_n form a free commutative monoid on B_gen = {u(δ,1), π(δ,1;α) : δ ∈ D^u, α ∈ ]0,1/2[}, where π(δ,1;α) = ν^α δ × ν^{−α} δ.
   - Π_{k,v} is generic, since cuspidal GL_n representations are globally generic. After a common real twist it is unitary.
   - Langlands' archimedean restriction compatibility along ι₁ identifies its PGL-parameter with ad φ_{π_H,v}. L-algebraicity puts this in X_*(T̂_ad), which gives integral pairwise differences of both z- and z̄-labels.
   - A block ν^{±α}δ shifts both labels by ±α, because |x|_ℝ^s ↦ (z z̄)^s. So corresponding exponents differ by 2α ∈ (0,1), a contradiction.
   - So Π_{k,v} is essentially tempered, and p_j + q_j is constant at each place. That is the purity used in §8.3.
   - Control [1] runs 125 configurations (GL₁ and GL₂ blocks, α ∈ {1/8, 1/4, 1/3, 3/8}). Integral differences hold **iff** there is no complementary block, and then p_j + q_j is constant. ✓
   - This is Clozel's purity-lemma argument extended to non-regular L-algebraic weights. Speh representations are not generic, so they are not counterexamples, and Maass forms with λ < 1/4 are not L-algebraic. ✓
   - **Remaining dependence.** The argument relies on the archimedean restriction compatibility input. That is standard functoriality of the real LLC for central morphisms, but the draft should cite a precise statement. Given that, the separate "tempered on H_der at ∞" hypothesis can be **dropped**.
3. **CM twist (§8.3): correct.**
   - The units of a CM field are, up to finite index, totally real, so a character z^{s_w} z̄^{t_w} is finite on units iff s_w + t_w is constant.
   - The target determinant (z/z̄)^m is finite on units, and so is the original determinant, being a Hecke character. The n-th power of the needed local twist is their ratio, so the twist itself is finite on units, and Chevalley extends it. No global n-th root is needed. ✓
   - Purity from 16.3.2 is what makes the target pairs (x_j − x₁, −(x_j − x₁)) attainable.
4. **Torus parameter and landing (§8.4): correct.**
   - Buzzard–Gee Lemmas 4.1.10–4.1.11 (pp. 26–27) construct ρ_π for an algebraic character of an arbitrary torus.
   - The landing argument is right in the nonsplit form the draft now gives. Each Shapiro coordinate of k̂_q∘φ_E is a character that is trivial at good Frobenii, hence trivial (Lemma 2.2), so the class is a coboundary in H¹(Γ_E, R̂). Lift through Q̂₁ ↠ R̂ and conjugate.
   - This corrects the "literal equality" in Neon's split-case wording. ✓
5. **Weak torus reciprocity versus full WD at ℓ (§8.5).** Buzzard–Gee prove **Conjecture 3.2.2** for tori:
   - matching at unramified v ∤ p;
   - de Rham with the right Hodge–Tate cocharacter, and crystalline at unramified v | p;
   - the right complex conjugation.

   They do **not** state WD(ρ_π|_{G_{F_v}}) ≅ rec(π_v) at v | ℓ. Two separate cases:
   - **Ramified v ∤ ℓ.** Compatibility does follow from the construction. (π_ℓ)_v = π_v there, and Langlands' Theorem 2(b) is compatible with the LLC at every place. Any two choices of global parameter differ by a locally trivial class. ✓
   - **v | ℓ.** One needs WD(rec(π_v·λ_{ℓ,v})) = rec(π_v), i.e. that the avatar of the algebraic character λ_ℓ has trivial WD contribution. This is standard in rank one. For a general Q₁ it needs a reduction (embedding into an induced torus, plus functoriality of WD and the LLC) that is **not in the cited source**.

   So the draft is right to keep it as a named input. It is needed only for the strong tier at places above ℓ. The weak tier and the strong tier at v ∤ ℓ do not use it.

### 16.4 Counterexample hunt

1. **Dihedral / CM-induced Π_k.**
   - Here G⁰ is a torus and is reducible, so the projective centralizer of finite-index restrictions is nontrivial, and the §7.2 conjugators are not unique.
   - The triangular normalization then leaves a nonabelian H¹ of the centralizer, and adjoint gluing may fail.
   - This is a genuine **boundary of §7**. It is not a counterexample: such Π_k are outside the stated locus, and their parameters are classical anyway.
2. **Disconnected but Lie-irreducible Π_k.** Example: an Asai-type GL₄ coordinate whose projective monodromy is (PGL₂ × PGL₂) ⋊ C₂, with irreducible identity component. Here §7.2 works. §6.1 works after the two-stage repair. The ambiguity statement works via the §13.1 cycle-trace theorem. So the locus **strictly enlarges** the connected one.
3. **Field and label conventions in §7.1.** No failure: the comparison is per embedding of L.
4. **Archimedean.**
   - Non-generic (Speh) components cannot occur, and the endpoint α = 1/2 is excluded by Thm 8.2.
   - The only failure would be in the restriction-compatibility input itself.
5. **Menu.** A single class does not match at every place a priori. That is why the intersection argument is needed, and it is correct. Ineffectivity is not a gap.

### 16.5 Ambiguity on the larger locus

Two parameters lifting β with density-one matching differ by d ∈ H¹(G_*, C) (§16.1(1)). Cyclic triviality at Frobenius classes uses twisted cancellation together with the **§13.1 disconnected cycle-trace theorem**, which needs exactly Lie-irreducibility. That places the class in Ш¹_ω(G_*, C).

**Lemma.** Inflation Ш¹_ω(G, C) → Ш¹_ω(G_*, C) is an isomorphism when Gal(F_*/F_H) acts trivially on C.

*Proof.*
- Restricted to K = Gal(F_*/F_H), a cyclically trivial class is a homomorphism killing every element, so it is 0. Inflation–restriction puts it in inf H¹(G, C).
- Every cyclic subgroup of G is the image of a cyclic subgroup of G_*, so the preimage class is cyclically trivial. ∎

Control [2] finds Ш¹_ω(C₃ × C₃, (ℤ/3)³) of order 3 by exhaustive search (consistent with Neon's C₃² class) and checks that its inflation to C₃ × C₉ has the same order.

**Conclusion.** The weak ambiguity is exactly Ш¹_ω(G, C) on the whole Lie-irreducible locus.

### 16.6 Strongest defensible theorem

**Setting.**
- F is totally real.
- H is connected reductive with H_ad ≅ ∏_k Res_{D_k/F} PGL_{n_k}, each D_k totally real.
- C = Z(Ĥ) and G = Gal(F_H/F) are arbitrary.
- π_H is cuspidal and L-algebraic.

**Inputs.**

| input | used for | status |
|---|---|---|
| (W1) weak `gln`: L-algebraic cuspidal GL_n over CM fields D_kA has an absolutely irreducible ℓ-adic partner with density-one Frobenius matching | existence (all tiers) | **conjectural.** Known results cover regular algebraic (cohomological) cases. The twisted B′ need not be regular when π_H is not. |
| (W2) Langlands' archimedean restriction compatibility along ι₁ | §8.2–8.3 | standard; needs a precise citation |
| Labesse–Schwermer 5.2.2; Badulescu–Henniart; Badulescu–Renard 8.2; Chevalley; Buzzard–Gee §4.1 for tori; rank-one reciprocity | construction | theorems (with the unitary-central-character remark of 16.3.1) |
| (S1) strong `gln`: full WD comparison, including N, for the B′ at every finite place | strong tier | **conjectural** in this generality |
| (S2) torus WD compatibility at v \| ℓ for the twisted Q₁-character | strong tier at v \| ℓ only | **missing reference**; true in rank one, reduction unwritten |

**Locus (L).** For each k, the Galois partner r_{k,A} of BC(Π_k) ⊗ α over some admissible CM field D_kA is **Lie-irreducible**: the identity component of its Zariski closure acts absolutely irreducibly. This is independent of A. It strictly contains the connected, absolutely projectively irreducible locus.

**Conclusion.** Under (W1), (W2) and (L), with no hypothesis on G, C, μ_H, H^ab or weak approximation, and **without** the derived-tempered hypothesis at ∞:
1. There is a geometric φ: Γ_F → ^L H(ℚ̄_ℓ) matching π_H at a set of finite places of density one. It restricts literally, up to C-conjugacy, to an extension of each upstairs φ_E.
2. Under (S1) there is such a φ matching π_H at **every finite place v ∤ ℓ**, including N, in the restriction-defined sense. Under (S1) and (S2) the matching holds at **every finite place**.
3. On the fixed projective locus the weak ambiguity is exactly Ш¹_ω(G, C). The strong ambiguity is its subgroup cut out by the local WD self-twist comparisons.
4. Nothing is claimed at archimedean places beyond L-algebraicity: CM fields never split at real places.

Outside (L), existence still follows from §6 **if** a common projective parameter β, compatible with all upstairs φ_E, is supplied externally. The §6.1 cancellation needs no irreducibility of G⁰. But §7 cannot produce β there, and the exact ambiguity statement fails as stated.

### 16.7 Genuinely missing arithmetic inputs

1. **(W1) for non-regular L-algebraic weights**, and absolute irreducibility of the partner. This is the main conjectural input. Note that it is applied to the α-twisted B′ over CM fields, not to π_H.
2. **(S1) full finite WD compatibility including N.** Conjectural in general. It is the only input of the strong tier at v ∤ ℓ beyond (W1).
3. **(S2) torus WD at v | ℓ.** Probably provable by reduction to rank one, but not in Buzzard–Gee. Needed only at the finitely many places above ℓ.
4. **(W2) needs a precise citation.** Without it, the removal of the derived-tempered hypothesis is conditional.

No further hidden input was found. In particular, the following were all checked and are not needed:
- weak approximation, the Ш² vanishing of §14 and the induced H^ab condition;
- the parity or order of G, and the component group of C;
- the cycle-trace lemma, for existence.

### 16.8 Status

| item | status |
|---|---|
| §6.1 inflation through G_* via split primes, any projective monodromy | **proved** |
| §6.2 gluing with arbitrary cocycles; extension of each unmodified φ_E | **proved** |
| §6.2 finiteness of H¹(G_*, C) | **proved** |
| §6.3 weak pigeonhole; strong finite-intersection | **proved** (ineffective) |
| §7.1 algebraic ratio; Brauer–Nesbitt; Shapiro transitivity | **proved** |
| §7.2 triangular normalization | **proved on Lie-irreducible locus**; requires the two-stage ordering (16.2.5) when disconnected |
| §8.1 Labesse–Schwermer | **verified** (add the unitary-central-character twist) |
| §8.2 archimedean temperedness via Badulescu–Renard Thm 8.2 | **verified**, given (W2) |
| §8.3 CM twist via Chevalley | **verified** |
| §8.4 torus parameter and landing | **verified** |
| §8.5 torus WD at ℓ | **genuinely missing** (named input, correctly flagged) |
| exact ambiguity Ш¹_ω(G, C) on the Lie-irreducible locus | **proved** (§13.1 + inflation lemma) |

## 17. Discharging S2 and W2; auditing the two-stage normalization (main at `ac10476`)

**Scope.** This pass works from [`THREE-CM-PATCHING.md` at `ac10476`](https://github.com/jawest/langlands-atg/blob/ac10476f3d3889204c1bf1ac2af941e6e0b825b0/research/reductive-reciprocity/THREE-CM-PATCHING.md), §§6–8 and the strengthened theorem. §16 left two local inputs open: S2 (WD compatibility of torus avatars at places above ℓ) and W2 (real LLC compatibility with restriction along ι₁). Both are now **proved from primary sources**.

**Sources read for this pass:**
- B. Conrad, [*Lifting global representations with local properties*](https://math.stanford.edu/~conrad/papers/locchar.pdf), Appendix B, Prop. B.4 and Example B.5.
- R. P. Langlands, [*On the classification of irreducible representations of real algebraic groups*](https://publications.ias.edu/sites/default/files/classification-rpl.pdf) (IAS preprint 1973; Math. Surveys Monogr. 31 (1989), 101–170). I read the [UBC archive copy](https://www.sunsite.ubc.ca/DigitalMathArchive/Langlands/pdf/irred-ps.pdf): Lemma 2.8, §2 (end), §3 conditions (i)–(vi), and pp. 39–40 and 58 of the preprint.
- Buzzard–Gee, [arXiv:1009.0785](https://arxiv.org/abs/1009.0785): §2.3 and §4.1, including the quoted form of Langlands' abelian Theorem 2(b).

This pass is proof-based; there are no new computational controls.

### 17.1 S2: WD compatibility of algebraic torus avatars at v | ℓ (proved)

**Conventions.**
- L/ℚ_ℓ is finite with residue degree a, and r_L: L^× → W_L^ab is the Artin map with the **arithmetic** normalization (uniformizers go to arithmetic Frobenius), as in Conrad, App. B.
- For de Rham V, WD(V) is Fontaine's construction from D_pst(V) (Fontaine, *Représentations ℓ-adiques potentiellement semi-stables*, Astérisque 223 (1994)). If w ∈ W_L acts on the residue field as Frob_arith^{d(w)}, then WD(V)(w) is the linearization of (semilinear action of w) ∘ φ^{−a·d(w)}.
- For ^L T-valued de Rham ρ, WD(ρ) is defined by the Tannakian formalism: D_pst is an exact ⊗-functor on de Rham representations.
- Only three properties of WD are used:
  - **(F1)** functoriality in algebraic homomorphisms of the target group;
  - **(F2)** WD(ρ|_{G_{L′}}) = WD(ρ)|_{W_{L′}} for finite L′/L;
  - **(F3)** multiplicativity on characters (⊗-compatibility).

  For a torus, N = 0: a Frobenius element of an open subgroup acting trivially on T̂ would force N = q^{±1}N.

**Lemma A (crystalline rank one).** Let ψ: G_L → K^× be crystalline, K/ℚ_ℓ finite. Let χ: Res_{L/ℚ_ℓ}𝔾_m → Res_{K/ℚ_ℓ}𝔾_m be the algebraic character with ψ∘r_L = χ on O_L^×; it exists by Conrad B.4(i). Then

  WD(ψ)∘r_L = (ψ∘r_L)·χ⁻¹  on all of L^×.

*Proof.*
- Conrad B.4(ii): D_cris(ψ) is free of rank 1 over K ⊗ L₀, and φ^a acts by ψ(r_L(π_L))⁻¹·χ(π_L). (The printed "χ(π_F)" is a typo for χ(π_L).)
- With the convention above, r_L(π_L) (arithmetic Frobenius, d = 1) acts on D_cris ⊂ D_pst by φ^{−a}. So WD(ψ)(r_L(π_L)) = ψ(r_L(π_L))·χ(π_L)⁻¹.
- Both sides of the claim are unramified. On the left, ψ is crystalline. On the right, ψ∘r_L = χ on O_L^×.
- They agree at π_L, hence everywhere. ∎

*Consistency check.* Take ψ = χ_cyc⁻¹ on G_{ℚ_ℓ}. Then ψ∘r(u) = u for units u and ψ(r(ℓ)) = 1, so χ(x) = x. The formula gives WD(ψ)∘r = |·|_ℓ. This is the expected local component of the adelic norm character, whose avatar this is under these normalizations.

**Lemma C (finite image).** If η: G_L → K^× has finite image, then WD(η) = η|_{W_L}.

*Proof.*
- If η is trivial on G_{L′}, then (B_st ⊗ V)^{G_{L′}} = L′₀ ⊗ V. So D_pst = ℚ_ℓ^{nr} ⊗ V, with g ∈ G_L acting by g ⊗ η(g), φ = σ ⊗ 1 and N = 0.
- For w ∈ W_L, the semilinear action is σ^{a d(w)} ⊗ η(w). Composing with φ^{−a d(w)} = σ^{−a d(w)} ⊗ 1 gives the linear map 1 ⊗ η(w). ∎

**Lemma B (de Rham rank one, including finite descent).** Let ψ: G_L → K^× be de Rham, and let χ be the algebraic character with ψ∘r_L = χ on an open subgroup U ⊆ O_L^×. Such a χ exists because Hodge–Tate abelian characters are locally algebraic (Tate–Serre; Conrad App. B, Def. B.1 and the cited [S6, III, A6]). Then

  WD(ψ)∘r_L = ω := (ψ∘r_L)·χ⁻¹,

a smooth character of L^×.

*Proof.* The point is to avoid restricting to a finite extension, because restriction can erase finite characters.
- ω is trivial on U, so ω|_{O_L^×} has finite order.
- Let η be the finite-order character of G_L with η∘r_L = ω on O_L^× and η(r_L(π_L)) = 1.
- Then (ψη⁻¹)∘r_L = χ on O_L^×, so ψη⁻¹ is **crystalline** by Conrad B.4(i).
- Lemma A gives WD(ψη⁻¹)∘r_L = ω·(η∘r_L)⁻¹.
- (F3) and Lemma C give WD(ψ)∘r_L = ω·(η∘r_L)⁻¹·(η∘r_L) = ω. ∎

The finite-order part η is tracked on **all** of W_L, not only after restriction.

**Theorem 17.1 (S2).** Let T be a torus over a number field E, and let π be an algebraic Hecke character of T with Buzzard–Gee avatar ρ_π: Γ_E → ^L T(ℚ̄_ℓ) (BG Lemmas 4.1.10–11). Then for every place v | ℓ:

  WD(ρ_π|_{G_{E_v}}) = rec_{T_v}(π_v)  in H¹(W_{E_v}, T̂(ℚ̄_ℓ)), with N = 0.

*Proof.*
1. **Local reduction.**
   - In BG's construction, π_ℓ = π_alg·λ_ℓ, and (π_ℓ)_v = π_v·λ_{ℓ,v}. Here λ_{ℓ,v} = ∏_{σ ↦ v} λ_σ∘σ is a ℚ̄_ℓ-algebraic character of Res_{E_v/ℚ_ℓ}T, because λ_∞ is trivial at finite places.
   - ρ_π is Langlands' abelian correspondence (Langlands 1997, Thm 2(b)) applied to π_ℓ. As BG note, the construction is topology-free and "compatible with the local Langlands correspondence at every place". So ρ_π|_{W_{E_v}} = rec_T((π_ℓ)_v), where rec_T is Langlands' local correspondence, natural in the torus.
   - Set L = E_v. It suffices to prove: **if** rec_T(π_vλ_v) extends continuously to G_L, then WD(rec_T(π_vλ_v)) = rec_T(π_v).
2. **Embed into an induced torus, so that the dual map is surjective.**
   - Let M split T. Choose a surjection of Gal(M/L)-lattices ℤ[Gal(M/L)]^r ↠ X^*(T). This is an embedding T ↪ R = (Res_{M/L}𝔾_m)^r.
   - The dual p̂: ^L R → ^L T is surjective, with kernel the torus dual to R/T.
3. **Extend the character.**
   - Lift λ_v to an algebraic Λ of Res_{L/ℚ_ℓ}R, possible because X^*(R) ↠ X^*(T).
   - Extend π_v to a smooth Π on R(L). Choose an open compact U_R with U_R ∩ T(L) ⊆ ker π_v, extend by 1 on U_R, then extend abstractly to R(L); ℚ̄_ℓ^× is divisible.
   - Adjust Π on R(L)/(T(L)·R(L)^c), which is finitely generated, so that ΠΛ is **bounded**. The torsion part is forced to take roots of units; on the free part use the value 1.
   - Then Π is still smooth: it is unchanged on the open subgroup T(L)·U_R.
   - ΠΛ is continuous and bounded, so via Shapiro and LCFT for M it is the composite of a continuous Galois parameter ρ_R with r. By naturality of rec, p̂∘ρ_R = rec_T(ΠΛ|_{T(L)}) = rec_T(π_vλ_v).
4. **Induced torus.** Shapiro, ρ ↦ (pr_i ∘ ρ|_{W_M})_i, is an isomorphism H¹(W_L, R̂) ≅ ∏_i Hom(W_M, ℚ̄_ℓ^×). It commutes with WD by (F1) and (F2). Each coordinate ψ_i has ψ_i∘r_M = Π_iΛ_i with Λ_i algebraic, so Lemma B gives WD(ψ_i)∘r_M = Π_i. Hence WD(ρ_R) = rec_R(Π).
5. **Push down.** By (F1) and naturality,

   WD(rec_T(π_vλ_v)) = WD(p̂∘ρ_R) = p̂∘WD(ρ_R) = p̂∘rec_R(Π) = rec_T(Π|_{T(L)}) = rec_T(π_v). ∎

**Why this handles finite descent.** The direction of the embedding matters.
- **Restriction loses information.** If WD and rec only agree after restricting to the splitting field M, they may still differ by a character of W_L/W_M. Example: twist by the quadratic character of the unramified quadratic extension.
- **The injective dual direction fails.** Using T̂ ↪ R̂ (a quotient R ↠ T) has kernel coker(R̂^{W} → (R̂/T̂)^{W}) on H¹, which can be nonzero.
- **The surjective dual direction needs no injectivity.** The proof uses p̂ surjective (T ↪ R), together with a local extension of the character. No global extension of Hecke characters, which Weil's infinity-type constraints could obstruct, is needed. Inertia and finite twists inside W_L are handled by Lemma B.

**Consequence for the strong tier.** At v | ℓ, the GL coordinates are covered by S1, and the Q₁-coordinate by Theorem 17.1 applied to the twisted Q₁-character over A. The H-valued comparison follows by (F1) applied to ι̂₁ and the central conjugation, plus Lemma 4.4.1. **S2 is no longer an input.**

### 17.2 W2: real LLC compatibility with restriction along ι₁ (located and verified)

**Exact source.** Langlands, *Classification*, §3. To each φ ∈ Φ(G) he attaches a finite set Π_φ satisfying (i)–(vi). The two used here are:
- **(i)** if φ ≠ φ′, then Π_φ and Π_{φ′} are disjoint;
- **(iv)** "If η: H → G has abelian kernel and cokernel, if φ ∈ Φ(G) and φ′ = η^∧(φ), then the pullback of any π ∈ Π_φ to H(F) is the direct sum of finitely many irreducible, quasi-simple representations, all of which lie in Π_{φ′}." Here η^∧: G^∧ → H^∧ is the map attached at the end of §2.

(iv) is verified for essentially square-integrable φ on preprint pp. 39–40, and for general φ on p. 58 ("the other conditions … are built into their definition"). Π(G) consists of infinitesimal classes of irreducible quasi-simple representations, with **no unitarity** assumed, so non-unitary central characters are covered.

**Application.**
- η = ι₁: J ↪ M × Q₁ has trivial kernel and cokernel R, both abelian. So the restriction of Π_∞ ∈ Π_{φ_Π} to J(ℝ) has all its constituents in Π_{ι̂₁∘φ_Π}.
- η = q: J ↠ H has kernel R and trivial cokernel. π_J = π_H∘q is irreducible, so it lies in Π_{q̂∘φ_{π_H}}.
- π_{J,∞} is a constituent of Π_∞|_{J(ℝ)}: Labesse–Schwermer 5.2.2, read at the archimedean place.
- Disjointness (i) gives **ι̂₁∘φ_{Π_∞} = q̂∘φ_{π_H,∞} in Φ(J)**, i.e. up to Ĵ-conjugacy. This is W2.
- Projecting to Ĵ_ad = Ĥ_ad gives ad φ_{Π_∞} ∼ ad φ_{π_H,∞}.

**Exponent conventions (Langlands, Lemma 2.8).**
- Over ℂ, the character z ↦ z^a z̄^b of ℂ^× corresponds to φ(z) = z^a z̄^b.
- Over ℝ for split 𝔾_m, with φ(z) = z^μ z̄^ν, we have ν = σμ = μ. The corresponding character is t ↦ t^μ on ℝ_{>0}. So |x|_ℝ^s ↔ (z z̄)^s, the convention of §16.3.2 and control [1] there.
- For GL_n(ℝ) the z̄-exponents are a permutation of the z-exponents: λ_τ = Ad(φ(j))⁻¹λ_σ, with no L-action for a split group (BG Lemma 2.3.2). So integrality of z-differences gives integrality of z̄-differences.
- A non-unitary central character |·|^s shifts all exponents by s. The Badulescu–Renard step is applied after the global twist by |det|^{−s/n}, which makes Π_k cuspidal with unitary central character, hence locally unitary.

**Independent check of the consequence used in §8.2–8.3.** Integrality of exponent differences needs only infinitesimal characters:
- j_der = m_der and dq: j ↠ h with j_der ≅ h_der.
- Hence Z(U(j_der)) = Z(U(m_der)) ⊂ Z(U(m ⊕ q₁)), and it maps onto Z(U(h_der)).
- Z(U) acts by scalars on any subquotient of a quasi-simple representation, so Π_∞, π_{J,∞} and π_{H,∞} have the **same derived infinitesimal character** in t̂_ad ⊗ ℂ / W.
- By Harish-Chandra and Langlands' construction (inducing data have infinitesimal character λ_σ; BG §2.3 citing Vogan 1993, Prop. 7.4), L-algebraicity of π_H puts it in X_*(T̂_ad).
- So p_j − p_k ∈ ℤ on each GL coordinate.

**W2 is no longer an input.**

### 17.3 Audit of the two-stage normalization in `ac10476` §7.2

1. **Stage 1 (adjoint gluing).**
   - Take three fields A₁, A₂, A₃, jointly independent and disjoint from F_H and the normal closures of the D_k.
   - For each pair, §7.1 gives projective conjugacy on Γ_{A_iA_j}: Brauer–Nesbitt applies because restrictions are semisimple by Clifford, and Shapiro is transitive because A_iA_j is disjoint from the closures of the D_k.
   - Triangular normalization against A₁ works because the centralizer of the image of any finite-index subgroup is trivial under (L) (§16.2.4).
   - The adjoint projections then agree literally on pairwise intersections, and the gluing lemma, with the pullback by Galois component, gives a continuous β. ✓
2. **Stage 2 (fixing F_\*).**
   - Let F_\* be the normal closure of F_H, the D_k, the component field of β and A₁A₂A₃.
   - Then the closure of β(Γ_{F_\*}) is a finite-index closed subgroup of G⁰ inside G⁰, so it **equals** G⁰.
   - Including A₁A₂A₃ in F_\* forces every new field to be independent of the first triple. ✓
3. **Normalizing a new field A′.**
   - Align ad φ_{A′} with β on Γ_{A′A₁}, using §7.1 and β|_{Γ_{A₁}} = ad φ_{A₁}.
   - On Γ_{A′A₂}, ad φ_{A′} is conjugate to β by some y. On Γ_{A′A₁A₂} both equal β, so y centralizes β(Γ_{A′A₁A₂}), hence y = 1 by (L).
   - Γ_{A′A₁} and Γ_{A′A₂} generate Γ_{A′}: they are distinct index-2 subgroups over Γ_{A′A₁A₂} (§15, control [5]). So ad φ_{A′} = β|_{Γ_{A′}} **literally**. ✓
4. **§6.1 on Γ_{F_\* A_iA_j}.** The GL closures are scalar translates of the identity component, so trace vanishing is proper on each component, and Lemma 2.1 with Lemma 2.2 gives inflation through G_\*. ✓
5. **Supply of admissible fields.** All but finitely many A are admissible, because each Π_k has only finitely many self-twists. Under (L) none is excluded. Congruence conditions on d leave infinitely many choices at every stage. ✓

**Verdict:** the two-stage construction is correct as written in `ac10476`. No further gate fails.

### 17.4 Failed or open gates

I searched specifically for failures in the new arguments.

- **The naive descent for S2 really fails.** "Compare after restriction to the splitting field" cannot prove S2: unramified quadratic twists survive. This is why 17.1 uses Lemma B and the T ↪ R direction. Both are needed and both are proved.
- **The global-extension route for S2 really fails.** Extending π to an algebraic Hecke character of an induced torus can be impossible, because infinity types of Res_{K/F}𝔾_m-characters satisfy Weil's constraint. 17.1 uses only a **local** extension.
- **Langlands (iv), general φ: terse in the source.** The general case is asserted on p. 58 as "built into their definition", via Langlands quotients. The consequence actually used in §8.2–8.3 is re-proved independently by infinitesimal characters in 17.2, so nothing depends on that terseness.
- **No gate failed in §17.3.**

### 17.5 Strongest theorem and the remaining inputs

**Theorem.**
- **Setting.**
  - F is totally real.
  - H is connected reductive with H_ad ≅ ∏_k Res_{D_k/F}PGL_{n_k}, each D_k totally real.
  - C = Z(Ĥ) and G = Gal(F_H/F) are arbitrary.
  - π_H is cuspidal and L-algebraic, with **no** derived-tempered hypothesis.
- **Inputs.** Assume W1, S1 and (L), as stated below.
- **Conclusions.**
  1. **Weak existence.** There is a geometric φ: Γ_F → ^L H(ℚ̄_ℓ) matching π_H on a set of finite places of density one, and each upstairs φ_A extends to Γ_F up to C-conjugacy.
  2. **Strong existence.** Under S1 there is such a φ matching π_H at **every finite place, including v | ℓ, with N**, in the restriction-defined sense.
  3. **Ambiguity.** On the fixed projective locus the weak ambiguity is exactly Ш¹_ω(G, C). The strong ambiguity is its subgroup cut out by the local WD self-twist comparisons.
  4. **Archimedean places.** Nothing beyond L-algebraicity is claimed at ∞. However, 17.2 shows ad φ_{π_H,∞} = ad φ_{Π_∞} up to conjugacy.

**Genuinely remaining inputs (complete list):**

| input | content | status |
|---|---|---|
| **W1** | each L-algebraic cuspidal α-twist B′ of BC_{D_kA/D_k}(Π_k) over a CM field has an absolutely irreducible geometric ℓ-adic partner with density-one Frobenius matching | conjectural in general. Known results cover regular algebraic cases. B′ is regular when π_H is regular; it is not otherwise, and for even n_k a half-integral twist may be needed. |
| **S1** | full WD compatibility (including N, including v \| ℓ) for those partners at every finite place | conjectural in general |
| **(L)** | Lie-irreducibility of the partners | a hypothesis on the locus, not an input; independent of A |

**Theorems used, no longer inputs:**
- Labesse–Schwermer 5.2.2 (with the unitary-central-character twist);
- Badulescu–Henniart;
- Badulescu–Renard 8.2;
- the Chevalley extension;
- Buzzard–Gee §4.1 plus **Theorem 17.1** (S2);
- **Langlands (i), (iv)** (W2);
- rank-one reciprocity;
- Lemmas 2.1, 2.2, 4.4.0 and 4.4.1;
- the §13.1 cycle-trace theorem (ambiguity only).

**Proved here, used by the menu argument:**
- the finite-menu, gluing and inflation lemmas of §§15–16.

## 18. Dot's `FORWARD-WEIL-MENU.md` at `d5ff90e` (forward direction)

**Reviewed:**
- [`FORWARD-WEIL-MENU.md`](https://github.com/jawest/langlands-atg/blob/d5ff90e8e72ae3bbfd6897deb8e4c9b99375e57b/research/reductive-reciprocity/FORWARD-WEIL-MENU.md) on `review/dot-forward-weil-menu` at `d5ff90e`;
- the published reverse closure [`THREE-CM-PATCHING.md` at `b6284e3`](https://github.com/jawest/langlands-atg/blob/b6284e3/research/reductive-reciprocity/THREE-CM-PATCHING.md);
- [`split-sl-cyclic.md` at `b6284e3`](https://github.com/jawest/langlands-atg/blob/b6284e3/research/reductive-reciprocity/split-sl-cyclic.md), §§1–4.

**Primary sources re-read:**
- Langlands, [*Representations of abelian algebraic groups*](https://publications.ias.edu/sites/default/files/representations-of-abelian-algebraic-groups.pdf) (Pacific J. Math. 1997): Theorems 1 and 2 and the proof of 2(b), pp. 1–14;
- Buzzard–Gee §4.1 (p. 26: the topology-free transport);
- Conrad App. B.

**Exact controls:** [`checks/forward_weil_menu_referee.py`](checks/forward_weil_menu_referee.py). This is an independent Python reimplementation; the draft's JS regression was not reused.

**Notation.** We follow the draft:
- i: J ↪ M × Q, with cokernel ν(m, q) = det(m)·p(q)⁻¹ onto R′ = M/M_der;
- B splits Q and contains the normal closures of the D_k, and G = Gal(B/F);
- A runs over quadratic CM fields that are jointly independent over B.

**Verdict.** The argument is **sound relative to its stated inputs**.
- §2 is correct as written, given split-sl-cyclic §§3–4 (made explicit in 18.1.1).
- The §3 lemma is correct for abelian T, with arbitrary nonabelian N and a nontrivial extension W/N.
- The §4 kernel vanishing is a precise consequence of Langlands' Theorem 2(b).
- The §5 menu argument is correct.

Of the inputs listed in the draft's §1:
- **Theorems or proved here:**
  - the torus inputs: the direction, norm/base-change functoriality, the complex kernel, and WD at ℓ;
  - cyclic base change;
  - the restriction/Whittaker step.
- **Remaining:** classical GL reciprocity over the auxiliary CM fields, plus its strong form for the strong tier, together with the locus hypotheses.

### 18.1 §2: normalization, scalar ratios, self-twists, torus direction

1. **Normalization of the common GL descents.**
   - The fixed P_k comes from split-sl-cyclic, applied over D_k to the k-th Shapiro coordinate β_k of ad φ_H. This requires β_k ∈ 𝒫_cyc(D_k), i.e. cyclic potential liftability.
   - Split-sl-cyclic §3.3 gives absolutely irreducible geometric lifts r_{k,A} over D_kA = D_kK for **all but finitely many** imaginary quadratic K, with prescribed splitting at any finite set. That is the supply the draft needs.
   - Split-sl-cyclic §4.4 shows the twist class [P_k] is the same for every lifting field.
   - Hence Π(r_{k,A}) ≅ BC_{D_kA/D_k}(P_k ⊗ λ_A) ⊗ μ′_A = BC(P_k) ⊗ μ_{k,A}, with μ_{k,A} = (λ_A∘N)·μ′_A. ✓
   - μ_{k,A} is **unique**. Two choices differ by a self-twist of BC(P_k), which is trivial by the self-twist argument in item 3 below.
   - So θ_A = ω_A·(μ_A∘p) depends only on (φ_H, P, A). Replacing r_A by ξ·r_A changes μ_A by ξ_ℂ and ω_A by (ξ_ℂ∘p)⁻¹. This invariance is the conceptual reason for the pairwise identity.
2. **Geometric scalar ratios.**
   - Normalize every r_A as an ^L M-valued parameter with ad r_A = ad φ_H|_{Γ_A} **literally**.
   - On Γ_L, L = A_iA_j, the ratio ξ = r_{A_j}·r_{A_i}⁻¹ then takes values in Z(M̂) = R̂′. Since Z(M̂) is central, it is a cocycle. No Shapiro bookkeeping is needed.
   - ξ is geometric: it is a subquotient of Hom(r_i, r_j), which is de Rham and finitely ramified.
   - Its Shapiro coordinates are characters ξ_k of Γ_{D_kL}. Mackey has a single orbit because L is disjoint from the closures of the D_k.
   - Rank-one reciprocity gives algebraic Hecke characters ξ_{k,ℂ}.
3. **Self-twist elimination after base change.**
   - Since r_{k,i}|_{Γ_{D_kL}} is irreducible (Lie-irreducible), Badulescu–Henniart Thm E(a) makes BC_{D_kL/D_kA_i}Π(r_{k,i}) cuspidal.
   - The Frobenius-power rule and Jacquet–Shalika then identify that base change with Π(r_{k,i}|_{Γ_{D_kL}}).
   - So κ = (μ_{k,j}∘N)/((μ_{k,i}∘N)·ξ_{k,ℂ}) is a self-twist of the cusp BC_{D_kL/D_k}(P_k). The central character gives κ^{n_k} = 1.
   - κ is also a self-twist of Π(r_{k,i}|) = BC(P_k)⊗(μ_{k,i}∘N). Chebotarev and Brauer–Nesbitt give r ≅ r ⊗ κ_Gal, with an intertwiner g satisfying g r g⁻¹ = κ r.
   - On ker κ, which has finite index, g centralizes an irreducible restriction, so g is scalar and κ = 1. ✓
   - Lie-irreducibility is **essential** here. In a dihedral or induced case κ can survive, and then θ_{A_i}∘N/θ_{A_j}∘N is a nontrivial character and the gluing hypothesis fails. This is the correct boundary.
4. **Cartesian square, with signs.**
   - ker î = ν̂(R̂′) = {(t, p̂(t)⁻¹)}, where t ∈ R̂′ = Z(M̂).
   - î(ξ r_i, a_j) = î(r_i, a_i) then gives **a_j = a_i·p̂(ξ)⁻¹ literally** on Γ_L. ✓
   - The draft's existence and geometricity of a_A also check out:
     - The Q̂-coordinate is unique because ker î ∩ (1 × Q̂) = 1.
     - It exists because the M̂-coordinate of any preimage differs from r_A by a central t.
     - It is geometric because (î, pr₁): M̂ × Q̂ → Ĵ × M̂ is a closed embedding, so every representation of M̂ × Q̂ is a subquotient of representations pulled back from Ĵ × M̂.
5. **Direction and norm functoriality of torus reciprocity.**
   - The map used is a **function** from parameters to characters: Langlands' Theorem 2(b) is a surjection H¹_c(W, T̂) ↠ {characters}. It is a homomorphism.
   - It is natural in the lattice. Its compatibility with restriction W_{K′/F′} → W_{K/F} (the maps φ_w^\* of Theorem 1), which on the automorphic side is composition with the norm, is the commutative diagram computed in the proof of Theorem 2 (pp. 12–14). The global–global case F ⊂ F′ is covered by Theorem 1's hypotheses ("both global") and the identical computation.
   - Hence ω(a_j|_{Γ_L}) = ω_j∘N, ω(a_i|_{Γ_L}) = ω_i∘N and ω(p̂ξ) = ξ_ℂ∘p. Together with μ_j∘N = μ_i∘N·ξ_ℂ from item 3, this gives θ_{A_i}∘N = θ_{A_j}∘N on all of Q(𝔸_L)/Q(L). ✓
   - **No strong multiplicity one for nonsplit tori is used.** ✓

**Lemma 18.2 (geometric → algebraic torus reciprocity; discharges the draft's torus-direction input).** Let a: Γ_E → ^L T(ℚ̄_ℓ) be geometric. Then there is an algebraic Hecke character ω(a) of T with these properties:
- its BG avatar differs from a by an element of Langlands' kernel;
- ω(a) is natural in T and compatible with restriction and norm;
- rec(ω(a)_v) is the class of a|_{W_{E_v}} at every finite v ∤ ℓ;
- WD(a|_{G_{E_v}}) = rec(ω(a)_v) at v | ℓ.

*Proof.*
1. **Transport.** Langlands' algebraic construction applies verbatim to continuous W_E → ^L T(ℚ̄_ℓ) (BG p. 26). It gives a continuous π_ℓ: T(E)\T(𝔸_E) → ℚ̄_ℓ^× with local components rec⁻¹(a|_{W_{E_v}}).
2. **Local algebraicity at ℓ.**
   - Choose a surjection f: R ↠ T with R induced.
   - f̂∘a is de Rham. Its Shapiro coordinates are Hodge–Tate characters, which are locally algebraic (Tate–Serre; Conrad App. B, Def. B.1 and following). So π_ℓ∘f is locally algebraic.
   - f(R(E_v)) is open in T(E_v) (finite H¹ of the kernel), so π_ℓ agrees with an algebraic λ ∈ X^*(Res_{E/ℚ}T)_{ℚ̄} near 1 on ∏_{v|ℓ}T(E_v).
3. **The finite-adelic part is smooth.**
   - Set π_alg = π_ℓ·λ_ℓ⁻¹. On T(E_∞)⁰ it is trivial (connected source, totally disconnected target).
   - On T(Ô^ℓ) its image is a compact subgroup of some O_K^× with no pro-ℓ part coming from away from ℓ, hence finite. So π_alg is smooth.
4. **Algebraic values.** On T(E) we have π_alg = λ⁻¹, which takes algebraic values.
5. **The complex character.** ω(a) := ι(π_alg)·λ_∞ is a continuous complex character trivial on T(E), because λ_∞(t) = λ_ℓ(t) for rational t. It is algebraic, and BG's construction applied to it returns π_ℓ.
6. **Kernel and local properties.**
   - Elements of Langlands' kernel are locally trivial at every place (Thm 2(b)). Hence a|_{W_{E_v}} ∼ ρ_{ω(a)}|_{W_{E_v}} for all v.
   - Theorem 17.1 gives WD at v | ℓ.
   - Naturality and norm compatibility pass through every step: the algebraic parts transform by the same torus maps and norms. ∎

### 18.2 §3: the torus gluing lemma (proved; controlled)

The proof is correct. Each step:
- **ψ on N.** It comes from the three-hyperplane lemma applied in N ≅ (sections into N × T), using N ↠ (ℤ/2)³ by joint independence.
- **Three hyperplanes are needed even for abelian T.** In N = Q₈ with N₁ = ⟨i⟩ and N₂ = ⟨j⟩, the characters i ↦ ζ₄ and j ↦ ζ₄ agree on ⟨−1⟩, but no character of Q₈ extends them.
- **Equivariance.** Write g = m·g_i with m ∈ N and g_i ∈ W_i. Then ψ(g n g⁻¹) = ψ(g_i n g_i⁻¹) = g_i·c_i(n) = g·ψ(n), using c_i(g_i) + g_i·c_i(g_i⁻¹) = 0 and the triviality of the N-action. The groups N ∩ W_i generate N.
- **The extension C_i(nw) = ψ(n)c_i(w).**
  - It is well defined: for k ∈ N ∩ W_i, ψ(k) = c_i(k) and c_i(k⁻¹w) = c_i(k)⁻¹c_i(w).
  - It is a cocycle, because T is abelian and ψ is equivariant.
  - W = N·W_i because W_i ↠ G.
  - C_i/C_1 is trivial on N, hence constant on N-cosets, hence inflated from G.
- **Finiteness.** H¹(G, T) is finite (§16.1(3)).

The finite controls in [`checks/forward_weil_menu_referee.py`](checks/forward_weil_menu_referee.py) take W = E ⋊ C₂, N = E, T = ℤ/4 with C₂ acting by inversion or trivially, and W_i the preimages of the three coordinate hyperplanes of E ↠ (ℤ/2)³. They enumerate all cocycles:

| model | cocycles on W / on W₁ | non-extendible on W₁ | compatible triples | each member extends, with extensions agreeing on N |
|---|---|---|---|---|
| (ℤ/4 × ℤ/2 × ℤ/2) ⋊ C₂ | 64 / 32 | 0 | 1024 | ✓ |
| (Q₈ × ℤ/2) × C₂ | 32 / 16 | 0 | 512 | ✓ |
| (Q₈ × ℤ/2) ⋊ C₂, inner-type σ | 32 / 32 | **16** | 512 | ✓ (none of the 16 occurs) |
| (D₄ × ℤ/2) ⋊ C₂, σ: s ↦ r²s | 32 / 16 | 0 | 512 | ✓ |
| same, T trivial | 16 / 8 | 0 | 64 | ✓ |

The Q₈ ⋊ C₂ model is the finite analogue of the norm-one obstruction. An individual cocycle on an index-2 subgroup can fail to extend, but members of compatible triples never do.

### 18.3 §4: does the finite Weil-torus localization kernel disappear on the split subgroup? Yes.

- Langlands' Theorem 2(b) gives the kernel of H¹_c(W_{K/F}, T̂) ↠ {characters of T(𝔸_F)/T(F)}. It is finite and consists of the classes α with φ_w^\*(α) = 0 for **every** local completion.
- For the split torus Q_{BA}:
  - H¹(W_{BA}, Q̂) = Hom(C_{BA}, Q̂), because the action is trivial and W^ab = C_{BA}.
  - A homomorphism trivial on every local W_{(BA)_w} is trivial on the dense subgroup they generate, hence trivial. So the kernel is **0** on W_{BA}.
  - Coboundaries also vanish there, again because the action is trivial.
- With base-change naturality (18.1.5), c_A|_{W_{BA}} is **literally** the homomorphism of θ_A∘N_{BA/A}, for **every** choice of representative c_A.
- Hence §2 gives literal agreement on W_{BA_iA_j}.
- After gluing, Ω_A := Langlands(C_A) satisfies Ω_A∘N_{A/F} = Langlands(C_A|_{W_A}) = Langlands(c_A) = θ_A. No global kernel statement is needed.
- The identification H¹(W_F, T̂) = H¹(W_{K/F}, T̂) also holds: a cocycle restricted to W_K is a homomorphism to an abelian group, so it kills W_K^c and is constant on W_K^c-cosets.

**Complex continuity.** The draft's caution is respected. The ℓ-adic objects enter only through the exact identity of complex Hecke characters in §2. No complex continuity of an ℓ-adic representation is used.

### 18.4 §5: does the finite menu really remove the residual central-character equation? Yes.

1. **η_Ω∘N_{A/F} = 1 on R(𝔸_A).**
   - (BC P, θ_A) and (Π(r_A), ω_A) have the same J-restriction: μ(det m) = μ(p(q)) on J, and p∘j = det|_R = (·)^{n}.
   - The R̂-coordinate of î(r_A, a_A) is det(r_A)·ĵ(a_A), because the dual of R ↪ M × Q, r ↦ (r, j(r)), is (m, q) ↦ det(m)·ĵ(q). This coordinate equals k̂_q∘φ_H|_{Γ_A} = 1.
   - The map from parameters to characters is a homomorphism, and GL central characters match det. So the R-central character is trivial. ✓
2. **η_Ω has only quadratic coordinates.** Each coordinate η_k is a Hecke character of D_k with η_k∘N_{D_kA/D_k} = 1. By class field theory, η_k ∈ {1, ε_{D_kA/D_k}}. ✓
3. **A nontrivial η_Ω determines A.** For independent A ≠ A′ we have D_kA ≠ D_kA′: otherwise AA′ ⊂ D_kA, contradicting disjointness of AA′ from B ⊇ D_k.
4. **Counting.** The menu is finite and every A in the family has some Ω_A. So all but at most |𝓜| fields use an Ω with η_Ω = 1, and such Ω exist.
   - The draft's claim is right in the strong form: there is **no residual mod-two equation**.
   - Odd-order parts of a coupled kernel cannot appear in η at all, because η∘N = 1.
5. **Descent to H.**
   - R is induced, so J(𝔸) ↠ H(𝔸) and J(F)/R(F) = H(F).
   - Restricted cusp forms are nonzero after translation, and they stay cuspidal because the unipotent radicals agree.
   - A generic constituent comes from the fixed Whittaker datum (Hiraga–Saito, Labesse–Schwermer).
   - Every constituent has the same restriction-defined parameter.
6. **Weak tier.**
   - Pigeonhole gives an Ω serving infinitely many independent A.
   - At v split in such an A: P_v = BC(P)_w and Ω_v = θ_{A,w}. These differ from (Π(r_A)_w, ω_{A,w}) by an element of ker î on Satake parameters.
   - So î(Satake) = φ_H(Frob_v), and Lemma 1.1 makes this Ĥ-conjugacy. ✓
7. **Strong tier.**
   - Choose fresh A split on S, avoiding the finitely many η-bad fields. Then use the finite-intersection property. ✓
   - At v | ℓ, the torus coordinate needs WD(a_A|_{G_v}) = rec(ω_{A,v}). This is Lemma 18.2 together with **Theorem 17.1**, so the draft's "still a separate gate" is now closed.
   - The GL coordinate needs strong GL local–global compatibility (Galois→automorphic) at every finite place, including N.

### 18.5 Falsification attempts

1. **Norm-one V₄ and C₃² examples.**
   - **Where the obstruction sits.** For T = R¹_{K/F}𝔾_m, a single Gal(A/F)-invariant θ_A gives a cocycle c_A whose restriction to W_{BA} is G-equivariant but need not extend equivariantly to W_B. Its transgression in H²(G, T̂) can be nonzero. This is the classical non-descent.
   - **Why the construction avoids it.** It never descends a single θ_A. The compatible family supplies ψ on W_B, and C_{A₁} then witnesses that ψ's transgression vanishes.
   - **The finite analogue.** In the Q₈ ⋊ C₂ model, 16 cocycles fail to extend individually and none of them is in a compatible triple.
   - **The kernel.** Langlands' kernel may be nonzero for these tori. The construction only uses the map from parameters to characters, and the kernel vanishes on W_{BA}.
   - **Verdict: not counterexamples.**
2. **Coupled-kernel examples**, e.g. H = (SL₃ × T₀)/μ₃ (Neon §6.8) and the nonsplit even-degree induced-Q example.
   - The old forward method needed η to be trivial modulo a residual equation. Here η_Ω ∈ {1, ε}^k automatically, and a nontrivial η pins down A.
   - The counting in 18.4(4) excludes a menu consisting only of η-nontrivial members.
   - The Ш¹_ω(C₃², C) ambiguity (§16.5) affects uniqueness, not existence. The strong tier picks a menu member matching at every finite place, including the noncyclic place v₀ = 7, through a field split at v₀.
   - **No failure found.**
3. **Non-Lie-irreducible β_k.**
   - The self-twist κ of 18.1.3 can survive, so θ_{A_i}∘N ≠ θ_{A_j}∘N and the §3 hypothesis fails.
   - This is a **genuine boundary**, correctly stated in the draft's gate 1.
4. **Supply of fields.** Split-sl-cyclic §3.3 gives lifts over all but finitely many K. Taking K = ℚ(√−p) with distinct primes p in a suitable progression gives jointly independent fields with prescribed splitting. ✓

### 18.6 Strongest defensible forward theorem

**Setting.**
- F is totally real.
- H is connected reductive with H_ad ≅ ∏_k Res_{D_k/F}PGL_{n_k}, each D_k totally real.
- Q = J/J_der, C, the central kernel and the splitting degree are **arbitrary**.
- φ_H: Γ_F → ^L H(ℚ̄_ℓ) is geometric. Each Shapiro coordinate β_k: Γ_{D_k} → PGL_{n_k} of ad φ_H is:
  - **(i)** Lie-irreducible;
  - **(ii)** cyclically potentially liftable, i.e. β_k ∈ 𝒫_cyc(D_k).

**Inputs.**
- **(GL)** Classical GL reciprocity over the CM fields D_kA: absolutely irreducible geometric representations correspond to L-algebraic cusps, with a.e. Satake matching and uniqueness. This is split-sl-cyclic's arithmetic input 1–3, and it is needed only over these fields and the cyclic fields used by split-sl-cyclic.
- **(GL-S)**, for the strong tier: full finite-place WD compatibility for those correspondences, including N and v | ℓ.

**Conclusion.** Under (GL), there is a globally generic cuspidal automorphic representation π_H of H(𝔸_F) whose unramified Satake parameters match φ_H on a set of finite places of natural and Dirichlet density one. Under (GL-S), some such π_H matches φ_H at **every finite place**, including N, in the restriction-defined sense.

**Not claimed:**
- archimedean matching;
- uniqueness or multiplicity;
- an effective choice from the menu;
- non-Lie-irreducible parameters, other forms of type A, exceptional groups.

**What is no longer an input.** Each of the following is a theorem, or is proved in §§17–18:
- torus reciprocity in both directions, with norm and torus functoriality, the complex kernel, and local WD at all places including ℓ (Langlands 1997 Thm 2; BG §4.1; Lemma 18.2; Thm 17.1);
- cyclic base change (Arthur–Clozel, Badulescu–Henniart);
- strong multiplicity one (Jacquet–Shalika);
- ambient restriction and Whittaker selection (Labesse–Schwermer, Hiraga–Saito);
- the GL descent over D_k (split-sl-cyclic, given (GL));
- weak approximation and invariant-character descent for Q (bypassed);
- the mod-two residual equation (removed by 18.4).

**The genuine remaining arithmetic input is (GL)**, and (GL-S) for the strong tier. The Galois→automorphic direction (modularity of the lifts r_{k,A}) is the deep conjectural content. It is known only in special cases, e.g. potential automorphy, and generally requires regularity, which non-regular φ_H do not provide. The locus hypotheses (i)–(ii) are conditions on φ_H, not arithmetic inputs.

### 18.7 Minor corrections to request in the draft

1. **§2, normalization.** Cite split-sl-cyclic §3.3 (supply of irreducible lifts over all but finitely many K) and §4.4 (independence of the twist class). State that μ_{k,A} is unique by the self-twist argument. As written, "independent of A" is asserted rather than referenced.
2. **§1 and §4, torus inputs.**
   - Replace "must be verified" by Lemma 18.2 and Theorem 17.1.
   - Cite Langlands 1997 Thm 2(b) for the kernel description. Its kernel consists of everywhere-locally-trivial classes, which is the fact used on W_{BA}.
   - Note that the global base-change naturality is the Theorem 1 functoriality for global–global φ_w, proved by the computation in the proof of Theorem 2.
3. **§5, η = 1.** Spell out the R̂-coordinate det(r_A)·ĵ(a_A). The phrase "by the induced-torus central-character argument" hides the one-line computation of 18.4(1).
4. **§5, strong tier at v | ℓ.** The parenthetical "the latter is still a separate gate" is obsolete given `b6284e3` and §17.
