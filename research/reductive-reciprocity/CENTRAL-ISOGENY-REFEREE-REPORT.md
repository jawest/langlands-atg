# Referee report: finite-order detection of Ш¹(F, K) for induced tori, and the six-factor V₄ example

**Scope.** Independent audit of one proposed local–global obstruction theorem and its application, written against the central-isogeny note [`GENERAL-REDUCTIVE-CENTRAL-ISOGENY.md`](GENERAL-REDUCTIVE-CENTRAL-ISOGENY.md) on `review/neon-general-reductive-central-isogeny` at `bed3f9e`. The six-factor example and its order-4 character appear only in the next commit on that branch (`8a9e537`, §§4–5). Where this report uses that material it re-verifies it independently. It does not audit the rest of `8a9e537` (notably its Theorem 6.2). It does not touch the Langlands programme beyond the stated statements. Exact checks: [`checks/central_isogeny_referee.py`](checks/central_isogeny_referee.py) (pure Python integers, about 0.2 s).

**Verdict.** The proposed theorem is **true**. Its proof skeleton is **correct but incomplete**: seven gaps, all repairable. None of them is a false step. The claimed exponent n² can be sharpened to n. The application is **correct**: the twisted parameter is regular, discrete and geometric, it lifts to Ĥ at every place, and it has no global lift. Three further points:

- The six-factor example admits a **quadratic** detecting character of conductor 28 coming from ℚ, namely χ = (1, 1, χ₂₈∘N_{E₃/ℚ}). This is simpler than the order-4 character of `8a9e537`.
- On the automorphic side the obstruction is stronger than the embedded-restriction statement. The defect element is central, so no automorphic representation of H(𝔸) contains the twisted representation, even abstractly.
- Two errata in the reviewed branch (§5) and one missing citation (Conrad).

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

*Proof of (B).*

*Local lifts.* χ_v is trivial on K(F_v), so it extends to χ′_v by Lemma 1.6. By local functoriality of Langlands' Theorem 2(a), q̂_*φ_{χ′_v} = φ_{χ_v}. φ_{χ′_v} has finite image by Lemma 1.7, applied to Q split over some F₁ (the proof only needs a splitting field).

*No Weil lift.* Suppose φ′ ∈ H¹_c(W_F, Q̂) with q̂_*φ′ = φ_χ. Let χ′ be the character of φ′. Global functoriality gives χ′∘q = χ, so χ(t) = χ′(q(t)) = χ′(u) = 1, because u ∈ Q(F). This contradicts χ(t) ≠ 1.

*No ℓ-adic lift.* Let φ′ : G_F → ᴸQ(ℚ̄_ℓ) be continuous with ᴸq∘φ′ equivalent to φ_χ. Conjugating by a preimage in Q̂(ℚ̄_ℓ) of the coboundary element (q̂ is surjective on points), we may assume ᴸq∘φ′ = φ_χ exactly. Then φ′ maps the open subgroup ker φ_χ ∩ G_{F₁} into K̂, which is finite. So φ′ has finite image and is a lift of the previous kind. Transporting by ι gives a contradiction.

The same argument shows that a Weil-group lift with finite-image target is automatically Galois. ∎

### 1.4 A cohomological strengthening of (B): every class of Ш²(F, K̂) is realized

**Theorem 2 [C: Tate, Poitou–Tate].** Let T be induced and K ⊂ T finite. Write T̂_tors := X*(T) ⊗ ℚ/ℤ and Q̂_tors likewise; these are discrete torsion Γ_F-modules. Then every class x ∈ Ш²(F, K̂) equals δ(φ) for a finite-image parameter φ ∈ H¹(Γ_F, T̂_tors), where δ is the connecting map of 0 → K̂ → Q̂_tors → T̂_tors → 0. Consequently:
- if x ≠ 0, φ lifts locally everywhere through q̂ but not globally;
- the obstruction map from locally liftable finite-image T̂-parameters to Ш²(F, K̂) is surjective, and Ш²(F, K̂) ≅ Ш¹(F, K)^D by Poitou–Tate.

*Proof.* Let ψ : Q → T satisfy ψ∘q = [n]. Dually, q̂∘ψ̂ = [n] on T̂, and ψ̂ maps T̂[n] onto K̂: for k ∈ K̂, write k = ψ̂(y); then y^n = q̂(k) = 1. Let N := ker ψ̂, which is finite. This gives an exact sequence 0 → N → T̂[n] → K̂ → 0.

1. **x comes from T̂[n].** The image of x in H³(F, N) restricts to 0 at every place. Since H³(F, N) ≅ ⊕_{v real} H³(F_v, N), that image vanishes. Hence x = ψ̂_*(y) for some y ∈ H²(F, T̂[n]).
2. **x dies in Q̂_tors.** Let i : K̂ ↪ Q̂_tors and j : T̂[n] ↪ T̂_tors be the inclusions. Then i∘ψ̂ = ψ̂∘j, so i_*(x) = ψ̂_*(j_*(y)). Now j_*(y) ∈ H²(F, T̂_tors) = ⊕ⱼ H²(Eⱼ, ℚ/ℤ) = 0 by Shapiro and Tate. So i_*(x) = 0.
3. **x is a coboundary.** By the long exact sequence of 0 → K̂ → Q̂_tors → T̂_tors → 0, which is exact on points, x ∈ δ(H¹(F, T̂_tors)).
4. **Local behaviour.** Since res_v(x) = 0, local exactness gives the local lifts.

The final count is Poitou–Tate. ∎

*Relation to Theorem 1.* Theorem 2 needs neither Chevalley nor adeles, and it realizes every Ш² class. It does **not** show that a given c ∈ Ш¹(F, K) is detected by evaluation at t_c. That would require the compatibility ⟨ob(φ_χ), c⟩_{PT} = χ(t_c)^{±1} between the Poitou–Tate pairing and evaluation. **[R]** We expect this compatibility but have not proved it. Theorem 1(A) supplies the detection of a given c directly.

### 1.5 Prior art and novelty (checked, no priority claim)

- **The case T = 𝔾ₘ, K = μ_n is in [Conrad, *Lifting global representations with local properties*](https://math.stanford.edu/~conrad/papers/locchar.pdf):**
  - Remark 1.1 gives the Ш²(k, ℤ/n) ↔ Ш¹(k, μ_n) duality, using Tate's H² vanishing. This is the argument of Theorem 2 when T = 𝔾ₘ.
  - Example 1.2 is the quadratic character of ℚ(√7)(√(15+4√7)) at the prime of norm 113. That is essentially the ω_𝔮 of `bed3f9e` Prop. 3.2.
  - Theorem 1.7(2) shows that a *quadratic* detecting character can always be chosen in the Grunwald–Wang case.
  - **Neither `bed3f9e` nor `8a9e537` cites Conrad.** They should.
- **Why Conrad's main lifting theorem does not contradict the six-factor example.** Conrad's Theorem 1.4(1) lifts through central extensions 1 → Z → H′ → H → 1 of linear algebraic groups over ℂ or ℚ_p, with ρ : Γ → H(F). Γ then acts on Z trivially, and the obstruction is governed by Grunwald–Wang for the exponent of Z/Z⁰. In the L-group setting, K̂ ⊂ ᴸH is *not* central, because Γ permutes it. This Galois twist is exactly what produces an exponent-2 obstruction over ℚ, which Conrad's setting rules out.
- **General induced tori.** For general induced T and arbitrary finite K, we did not find Theorem 1, in the form "detection by finite-order characters trivial at ∞, via Chevalley", in the sources checked:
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

**Not globally liftable.** Suppose φ : G_ℚ → ᴸH(ℚ̄_ℓ) satisfies ᴸπ∘φ ~ φ̃. Conjugating by a preimage in Ĥ, we may assume equality. Then c(γ) := φ(γ)φ₀(γ)⁻¹ lies in ker(Ĥ → Ŝ) = Z(Ĥ) = Q̂. c is a cocycle because Q̂ is central, and q̂∘c = φ_χ. This contradicts Theorem 1(B). The same argument rules out Weil-group lifts into ᴸH(ℂ).

The proposal's sentence about the "central preimage of T̂" is therefore correct as written.

---

## 3. What the example does and does not imply

### 3.1 Automorphic side: the obstruction is central, hence abstract

Let σ ⊂ ⊠ BC(π_{11a1})|_{S(𝔸)} be cuspidal, and put σ̃ := σ ⊠ χ on (S×T)(𝔸). This is the automorphic counterpart of φ̃, with the unitary normalization ω_Π = 1.

**Proposition 3.1 [P].**
- (a) σ̃ is trivial on K_diag(𝔸). For every v it extends to an irreducible admissible representation of H(ℚ_v), unramified at almost all v. So an **abstract** admissible representation ⊗′_v π_{H,v} of H(𝔸) containing σ̃ exists.
- (b) No irreducible admissible representation π_H of H(𝔸) whose restriction to the image of (S×T)(𝔸) contains σ̃, even abstractly, is automorphic. This covers every irreducible subquotient of 𝒜(H), not only cuspidal ones.

*Proof.* (a) On K_diag: ω_σ̃(k, k⁻¹) = ω_Π(k)·(ω_Π χ)(k)⁻¹ = χ(k)⁻¹ = 1.

Locally, σ̃_v is a representation of the open normal subgroup π((S×T)(ℚ_v)) ⊂ H(ℚ_v). The quotient embeds in H¹(ℚ_v, K) and is finite abelian, so Clifford theory provides an extension.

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
- **Twisting by Q̂-cocycles.** Every *actual* Ĥ-parameter lifting (ρ̄, det ρ·λ) has the form c·φ₀ with c ∈ Z¹(G_ℚ, Q̂). The corresponding automorphic representation is π_{H′}∘(H → H′) ⊗ (χ_c∘ab), where ab : H → H/S = Q and χ_c is the Langlands character of c (op. cit., Thm 2(b)). At unramified places this matches because Z(Ĥ) = Q̂ = (H^{ab})^. **[P]** at almost all places; we do not claim all-place or packet statements.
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
2. **Surjectivity onto Ш¹(F, K)^D with χ_∞ = 1 [P]** (Corollary 1.8). Every character of Ш¹(F, K) is realized by a finite-order Hecke character of T that is trivial at all archimedean places and trivial on K(𝔸). **[R]** We expect the kernel to be exactly q*{finite-order characters of Q(𝔸)/Q(F)}. A proof sketch exists via the open mapping theorem and compactness of coker(H¹(F, K) → P¹(F, K)), but it is not verified here.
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
   - So |H¹(ℚ₂, K)| ≥ 2¹¹.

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
- the 113 congruences.

It prints `ALL CHECKS PASSED`.
