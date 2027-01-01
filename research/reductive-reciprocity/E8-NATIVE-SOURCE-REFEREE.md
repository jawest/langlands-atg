# Referee report: the native E₈ source over ℚ(i) and the packet-jump extension

**Scope.** This report covers jawest/langlands-atg at `491765c9b83dd56c56351a961130ac67194b6ac6`, in `research/reductive-reciprocity/`. It audits [E8-NATIVE-FIXED-LEVEL.md](E8-NATIVE-FIXED-LEVEL.md) (cited below as NFL), [E8-DEGREE-ONE-MARK.md](E8-DEGREE-ONE-MARK.md) (DOM), [E8-DISCRETE-PHASE.md](E8-DISCRETE-PHASE.md) (DP), [E8-PHASE-THROUGH-PACKET-JUMPS.md](E8-PHASE-THROUGH-PACKET-JUMPS.md) (PTJ) and §1 of [E8-BLOCK-AND-RANK-TESTS.md](E8-BLOCK-AND-RANK-TESTS.md) (BRT). Line numbers such as NFL:23 refer to those files at the pinned commit.

The December manuscripts are openai/math at `a2bbc6fd79ca59f967fa6599169d1e688ca75185`, under `preprints/The-arithmetic-tensor-curve-December-30-2026/`. The report uses XXI, XXII and XXVI.A from there **only as conditional inputs**. I read the statements at the cited lines and recomputed theorem numbers from the `\newtheorem{…}[section]` counters. I did not check the proofs of the cited results. Gram computations and the numerical inequalities are out of scope, as instructed.

Two claims are judged **separately**:

* **Claim A (native source).** Over F = ℚ(i) there is a full, occurring split-E₈ position q. It has principal Deligne data at v = (2+i) and is spherical at v̄ = (2−i). Its restrictions never come from a field not containing F, and it has positive pinned count over K = F(∛(2+i)).
* **Claim B (packet jump).** For every bounded ordinary local map z with nontrivial Deligne map, including points where the tempered induction splits, C_v(z) = C_v^0. Density for this comes from the single tempered block argument of BRT §1.

---

## 0. Verdicts

**Claim A: survives, conditionally.** I could not break any of the six audited steps: shrinking level, simultaneous isolation, Coxeter guard, fullness, field-of-origin test and transport at 5. The argument uses the cited statements within their printed scope. The corrections in §3 are precision issues or missing one-line justifications; none is a gap. The last clause (n_K > 0) still depends on the fixed-cut implication of [E8-FIXED-CUT-VANISHING.md](E8-FIXED-CUT-VANISHING.md), which I did not re-derive. In the native configuration its only delicate hypotheses are 1 and 2; see §2.9. The strongest surviving statement is in §4.

**Claim B: survives as a conditional local lemma, with a narrower consequence than the wording suggests.**

* The single tempered block argument of BRT §1 is correct. It gives density of globally realized local parameters inside the fixed-Deligne twist family {z_t}, near every target, including reducibility points.
* Step 2.3 of PTJ, including the maximality of T in Z(z_t)°, is correct.
* The value at a jump point then follows by continuity. This uses three inputs: XXVI.A Lemma 35.2, which is stated for bounded finite parameters with no zero-monodromy restriction; XXII Theorem 204.10 (r is constant on components of Inf_G); and continuity of the local adjoint factors.
* B does **not** produce an occurring source at a prescribed non-discrete z. It only produces sources at z_{t_n} with t_n → t. At the jump point itself there is no global reference; the value there is reached only by continuity.
* Claim A does not need B. B replaces A's exact local matching with density plus holomorphic specialization, so it depends on strictly more inputs.

See §5.

**Quartic test (DOM §"A quartic…"): passes.** The arithmetic is correct, and the construction carries over verbatim with the reference X³−4X−1 at 3. See §6.

---

## 1. What the cited statements actually say

| Cited as | Location (pinned) | Content used | In scope? |
|---|---|---|---|
| XXI Thm 1.3(1) | [XXI L291–L314](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L291-L314) | Definition 1.2 (pointwise spectrum) includes all irreducible discrete automorphic reps of any connected reductive G over any number field. If π_w is generic at one place where G is quasi-split, then π is tempered at every place. | Yes. It is applied to cusps with a generic supercuspidal component. |
| XXI Prop. (standards) | [XXI L49770–L49798](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L49770-L49798) | Branching formula for i_Pπ^M_{N,τ} in terms of standards Δ_{N,ρ} with the **same** N. For zero exponent, all constituents of a tempered induction have the same whole parameter. | Yes, as used in BRT:15. |
| XXII Notation (marked tower) | [XXII L528–L560](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L560) | Maps ι_v: W'_v = W_{F_v}×SU(2)_D → Z_F. Restriction to a sheet uses the identity on the Deligne factor. | Yes. This places the Deligne SU(2) inside the image of the global position. |
| XXII §204.5 "Two auxiliary conditions" | [XXII L114202–L114213](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L114202-L114213) | The centralizer of a principal Deligne homomorphism is the dual center. | Yes. It is trivial for E₈. |
| XXII Thm 204.10, Cor 204.12 | [XXII L114533–L114551](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L114533-L114551), [L114712–L114738](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L114712-L114738) | r_G(λ) is a **positive constant on each component of Inf_G**, one on toral components. The theorem applies to any nonarchimedean local field of characteristic 0, with no residue-characteristic restriction. | Yes. This is the load-bearing fact for r in Claim B. |
| XXII Cor 221.3 (Pinned member) | [XXII L121748–L121779](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121779) | For a bounded ordinary tuple y: a discrete member at y on some form exists iff some [p]→y passes the weight test, and **then the pinned member occurs**. The proof shows that every index at y is ordinary. | Yes. This is what makes the uncontrolled member at the deep-level place b harmless. |
| XXII Cor 221.4 (Recovery) | [XXII L121838–L121883](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121838-L121883) | B_D = n − C. C sums over S⁺∖Z, which is empty when the symmetry is trivial. | Yes. For full positions, B_D = n ≥ 1. |
| XXII Lemma 245.4 (regular access) | [XXII L130095–L130111](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130095-L130111) | Regular tests prescribe all bilinear matrices on invariant forms of finitely many irreducibles. eQ is finite over the center. | Yes. |
| XXII Def 247.2 + independence | [XXII L131192–L131222](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L131192-L131222) | Pins are defined for **open** ordinary parameters with a unitarizable generic member. Pins of distinct parameters are linearly independent on the sum over sectors, so each is nonzero. | Yes, for tempered parameters (open orbit). |
| XXVI.A Lemma 33.1 (Full companions) | [XXVI.A L38822–L38847](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38822-L38847) | Needs **integral** exponents on the roots. | **Not** applicable over ℚ(i) with free complex weights, and NFL does not use it. |
| XXVI.A Prop 33.4 | [XXVI.A L38909–L38923](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38909-L38923) | F totally real, q full bounded ordinary, regular root-integral: m_F(q) = 1. The same holds anew over each totally real finite extension. **No monodromy hypothesis.** | Yes, for the rational references only. |
| XXVI.A Lemma 34.1 (Approximation) | [XXVI.A L38944–L39114](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38944-L39114) | The statement requires zero monodromy. The proof contains the Coxeter guard (L38963–L38978), the weak-containment argument (L38996–L39029), the compact picture (L39031–L39081) and the root/torus dichotomy (L39083–L39114). | The statement is **not** applied. NFL and PTJ re-run pieces of the proof; see §2. |
| XXVI.A Lemma 35.1 (identity marking) | [XXVI.A L39192–L39268](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39192-L39268) | Principal coefficient B_D(z)/r(z) · A(z_L)/(A(z_i)A(z_j)) · ∏R. The two-period setup (L39117–L39190) requires split infinite places for odd a. F itself is unrestricted. | Yes. ℚ(i) has one complex place, which is split. |
| XXVI.A Lemma 35.2 (Specialization) | [XXVI.A L39272–L39335](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39272-L39335) | Stated for "a bounded finite parameter z" and its imaginary twists in a maximal centralizer torus. **No zero-monodromy qualification.** | Yes. It is the key input for Claim B. |
| XXVI.A Lemma 35.3 (Placing a polygon) | [XXVI.A L39345–L39378](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39345-L39378) | Prescribes local maps at finitely many places, with split infinity in the odd case. | Yes. |
| XXVI.A Prop 35.4 (Normalization) | [XXVI.A L39381–L39529](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39381-L39529) | Zero monodromy is required at nonsplit finite places; any parameter is allowed at split places. C_v is a **local** constant of the labelled polygon. The single-line reference computation is at L39426–L39470. | Yes. It is used at split and zero-monodromy slots. At v only the single-line **proof** is used, on a reference. |
| XXVI.A Prop 37.1 (Weil-only polygon) | [XXVI.A L39817–L39841](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39817-L39841) | Requires "regular root-integral **at every embedding**". | **Not** applicable. The native q has uncontrolled weight at the complex place; see §2.3. |

External: [Afgoustidis–Aubert, §2.1–2.2 and Prop. 2.1](https://arxiv.org/pdf/1901.00144#page=3) (checked). The Harish-Chandra decomposition C*_r(G) = ⊕_Θ C*_r(G)_Θ is stated there to hold "exactly as stated if F is any local field". The Gan–Savin citations (Lemma 10.8, Prop. 11.3) were **not** re-checked. They are not needed; see C2.

---

## 2. Claim A, step by step

### 2.1 Shrinking level (NFL:21–23)

Take S = {∞, u, a} and level U_n ↓ 1 at a fixed b ∉ S, hyperspecial elsewhere. For φ_n = Σ_γ f(γg) with f = f_S ⊗ vol(U_n)^{-1/2}1_{U_n} ⊗ 1_{K^{S∪b}}, unfolding gives ⟨R(x)φ_n, φ'_n⟩ = Σ_γ ∫_{H(𝔸)} f(gx) f̄'(γg) dg.

* The contributing γ lie in supp f' · x · (supp f)⁻¹. This is a fixed compact set because U_n ⊂ K_b, so the set of contributing γ is a fixed finite set.
* A nonidentity γ has γ_b ≠ 1, since H(B) → H(B_b) is injective. Hence γ_b ∉ U_n for n large.
* H = E₈ has trivial center, so no central terms appear.

For n large the matrix coefficients therefore equal those of λ_{G_S} on the given compact set, exactly, for the whole finite list. This gives λ_{G_S} ≺ {ρ_n}, with ρ_n = L²(H(B)\H(𝔸))^{U_nK^{S∪b}}. **Correct.**

This is the classical fixed-place version of the argument at XXVI.A L38996–L39029; the flag trick there is not needed. One precision: U_n must be compact open **subgroups** for U_nU_n⁻¹ = U_n, as NFL:23 implicitly assumes.

*Attempt to break: continuous spectrum.* The weak containment holds in all of L², continuous spectrum included, and that is harmless.

The supercuspidal cut at a is the element e_a = d(σ)·σ̄-coefficient. It annihilates every smooth representation with no σ-isotypic part. Local components at a of Eisenstein (continuous) and residual spectrum have proper cuspidal support, so they are killed. This needs no discreteness of L² and holds fibrewise in the direct integral. NFL:25 says "discrete cuspidal"; the residual spectrum is also killed, for the same reason (C1).

### 2.2 Temperedness and simultaneous isolation (NFL:25–27)

After the cut, every survivor is a cusp π with π_a = σ_a generic. By XXI Thm 1.3(1) it is tempered everywhere.

At u the target is Steinberg: a principal Deligne map with trivial Weil image. Its centralizer is Z(Ê₈) = 1 by XXII L114202–L114213. The packet is a singleton, and its pinned member is Steinberg. The class of (G, St) is a block Θ with Ĝ_Θ = {St}. By AA (2.1) the summand C*_r(G)_Θ ≅ 𝒦(H_St) is an ideal direct summand. Let c_u be any lift to C*(G_u) of a nonzero element of that summand. Then ρ(c_u) = 0 for every tempered ρ ≇ St.

The same holds at a real place for a discrete series of split E₈(ℝ). That group is connected, since it is simply connected, and rank K = rank G = 8.

Take c = e_a ⊗ c_u ⊗ c_∞ ∈ C*(G_S). The maximal tensor product equals C*(G_S) since the factors are type I. The target τ is tempered, so ‖τ(c)‖ ≤ ‖λ(c)‖ ≤ sup_n ‖ρ_n(c)‖. Hence some ρ_n(c) ≠ 0. After e_a, ρ_n is a direct sum of cuspidal irreducibles Π, and Π(c) = ⊗Π_w(c_w). So some Π has Π_u ≅ St, Π_a ≅ σ_a, and Π_∞ equal to the prescribed discrete series in the rational case.

**Correct.** The order of the cuts, supercuspidal first and tempered isolation second, is essential, and NFL and BRT:12 both state it.

At the complex place no isolation is possible or attempted. That is why the weight there is free.

### 2.3 What is not controlled, and why Prop 37.1 is unavailable

The component Π_b is arbitrary, and it may be a non-generic member of its packet. XXII Cor 221.3 nevertheless gives n(y) > 0 for the pinned tuple, and it produces a strict class [p] → y. NFL:31 uses exactly this; it should say so explicitly (C3).

The complex-place parameter is any tempered one, so XXVI.A Prop 37.1 (regular root-integral at every embedding) cannot be invoked. NFL:13 correctly says so, although for a different stated reason. This is why the support argument over K is needed at all.

### 2.4 Coxeter guard (NFL:20)

At a, with residue size q large and split in L, take t in the compact Cartan with (q − a)t = 0 for a Coxeter element a. Require all root values α(t) to be distinct and ≠ 1. This is possible because the kernel has order Φ₃₀(q) ≍ q⁸, while each excluded relation cuts out O(q⁷) points (cf. XXVI.A L23524–L23535).

Let ȧ be a compact Frobenius lift. Then Z(t) = T and T^a has order |det(1 − a)| = Φ₃₀(1) = 1. The pair has trivial centralizer, its infinitesimal parameter lies in no proper Levi, and its pinned member is a generic supercuspidal (XXVI.A L38963–L38978). The requirement "t^b regular" of XXVI.A is dropped. That is legitimate, because it only served the torus case, which does not arise here (§2.5).

### 2.5 Fullness (NFL:31–33)

Let 𝔨 be the complexified Lie algebra of the compact closure of q(Z_F). By XXII L528–L547 it contains dq(ι_u(𝔰𝔲(2)_D)), which is a principal 𝔰𝔩₂ and hence nonabelian.

Both t and ȧ lie in the image. Ad(t) has eigenvalue 1 exactly on 𝔥, and distinct eigenvalues on the individual root lines. Hence 𝔨 = (𝔨∩𝔥) ⊕ ⊕_{α∈Φ'} 𝔤_α with Φ' closed and symmetric. Since 𝔨 is nonabelian, Φ' ≠ ∅.

Φ' is a-stable. Its ℚ-span is a nonzero a-stable rational subspace, so it is everything, because the characteristic polynomial Φ₃₀ is irreducible. An a-orbit of simple components spans an invariant rational subspace, so the components are transitively permuted and of equal type.

a^k has no eigenvalue 1 for 0 < k < 30, because all exponents are prime to 30. So every a-orbit on roots has length exactly 30. The equal-type rank-8 simply laced candidates are A₈, D₈, A₄², D₄², A₂⁴, A₁⁸ and E₈, with 72, 112, 40, 48, 24, 16 and 240 roots. Only 240 ≡ 0 (mod 30) (recomputed). Hence 𝔨 = 𝔢₈, and q is Zariski dense.

**Correct.** NFL:33 is also right that deep new ramification at b threatens only the torus-normalizer branch (XXVI.A L39103–L39114). That branch is never entered.

### 2.6 Field-of-origin test (NFL:35; DOM:20)

Let E ⊇ F and B ⊉ F, and let M ⊇ E be normal over ℚ. Since F is quadratic, Gal(M/B) ↠ Gal(BF/B) ≅ Gal(F/ℚ). So some σ ∈ Gal(M/B) restricts to complex conjugation on F, and σ carries primes of M above v to primes above v̄.

If q|_E = q'|_E with q' over B, then the localizations of q|_M at P and at σP both restrict q' at the single place P∩B = σP∩B. On the Deligne factor they are D-conjugate.

However q|_M has the principal SU(2)_D at P, because restriction uses the identity on the Deligne factor (XXII L551–L556). At σP the Deligne factor is trivial, since Π_{v̄} is spherical tempered with N = 0. This is a contradiction. **Correct.**

The one implicit step is that conjugation by a lift of σ in Z_B carries the place lift at P to a Z_M-conjugate of the one at σP. This is part of the "place lifts" convention in XXII L528–L560 and [Converse, Lemma 16.1]; state it (C5).

DOM's generalization is also correct. If D_P ⊂ H = Gal(M/F), which is the degree-one condition, then the primes over v form H/D_P, and the setwise stabilizer of H/D_P inside G/D_P is exactly H. Without degree one the stabilizer of HD/D can be larger than H. So **degree one is needed for the origin test, not for the transport**; see C8.

### 2.7 Arithmetic at 5 (NFL:39; DOM:38–43)

All of the following was recomputed exactly; the script is described in §7.

* Embed F ↪ ℚ₅ with i ≡ −2 (mod 5), so that v(2+i) = 1. Then (2+i)/5 = 1/(2−i) is a unit. Every unit of ℤ₅ is a cube, because gcd(3, 4·5^∞) = 1. Hence K_v ≅ ℚ₅(∛5), and L_v = ℚ₅(∛5, ζ₃) has degree 6 because ζ₃ ∉ ℚ₅. So the local group is S₃.
* X³−25X−5 is Eisenstein at 5. Its discriminant is 61 825 = 5²·2473, with 2473 prime. This is positive and not a square, so the global group is S₃ and the splitting field is totally real. It ramifies only at 5 (tame, e = 3) and at 2473 (type 1+2).
* For α³ = 5 put X = αt. This gives t³ − 5αt − 1 = 0, whose reduction t³ − 1 has the single simple root 1 in 𝔽₅. This is consistent with the valuations 7/3 and 2/3 quoted at NFL:39. The map α ↦ αt_α is therefore an equivariant bijection of root sets, so the labelled local polygons agree.
* The Q(√−2) row of DOM: −2 ≡ 9 is a square mod 11, N(3+√−2) = 11, and the discriminant of X³−22X−11 is 39 325 = 5²·11²·13. Mod 5 that cubic has a double root, so 5 may ramify in the reference. It would be spherical there and is harmless, but the table should mention it (C9).

### 2.8 Transport of a nonzero regular response at 5 (NFL:41–45)

**Rational reference.** Use §2.1–2.5 over ℚ: Steinberg at 5, a Coxeter place a and a deep-level place b both split in the sextic, the principal-exponent discrete series at ∞, and hyperspecial level elsewhere. The result is full. Its real parameter has infinitesimal character ρ, which is regular and integral.

By Prop 33.4 its pinned count is 1 over ℚ, over both cubic vertex fields and over the sextic, since all four are totally real. By Cor 221.4 with trivial symmetry, B_D = 1 on all four.

On the pinned line, (35.1) and the single-line computation (XXVI.A L39426–L39470) give

v_i(f)*v_j(g) = \overline{w₀*v_i(f)} w₀*v_j(g) / w₀*w₀ ≠ 0

for usable pins; pins are nonzero by XXII Def 247.2 + independence. The regular realization of f⋆g and the single identity-marking product then force ∏_{w∈Σ} R_w(φ_w) ≠ 0. Hence **R_5(φ_5) ≠ 0 for some regular φ_5.** This uses the single-line proof only, not the density part of Prop 35.4, which needs zero monodromy.

**Transport.** R_v is a local distribution. It is built from the labelled local polygon (including all sheets above v), the local parameter, the auxiliary split torus and its η-twisted local factor ratio, the neutral finite sector, the charts, and the local measures and additive character (XXVI.A L39138–L39146 and L39236–L39268).

At v the two sides agree in every item:

* same ground field ℚ₅ and same sheets, namely one sheet of degree 3 on each vertex and one of degree 6 on the top;
* same whole parameter (Steinberg);
* same additive character, because ψ_ℚ∘Tr_{F/ℚ} restricts at the degree-one place to ψ_{ℚ₅};
* the neutral sector, which is the only one at finite places (XXVI.A L39436–L39442).

So R_v(φ_5) ≠ 0 over F. **Correct.**

The point that makes this work, and that fails for Claim B, is that the Steinberg parameter is **discrete**. It can therefore be imposed *exactly* on both sides by §2.2.

**Other slots of the F-cut** (NFL:45):

* **Split slots:** the complex place, a and b. Here α = r_v and C_v = 1 for any bounded parameter (Prop 35.4, first paragraph of proof).
* **Nonsplit, spherical with N = 0:**
  * v̄: unramified, Frobenius a reflection, since 2+i ≡ 4 is a unit, hence a cube in ℚ₅, while ζ₃ ∉ ℚ₅.
  * (1+i): unramified, Frobenius a reflection, since units of ℤ₂[i] are cubes and ζ₃ ∉ ℚ₂(i).
  * The place above 3: ramified, because ζ₃ ramifies.

  At these, C_v = C_v^0 ≠ 0 by the local part of Prop 35.4.
* All infinite places are split, and every sector is neutral. There are no real places over F or K, since H¹ of simply connected E₈ over p-adic and complex fields is trivial.

So the principal coefficient over F is a nonzero multiple of n_F(q) ≥ 1 times nonzero local responses. **The cross distribution J_ij over F is nonzero.**

### 2.9 Positivity over K (NFL:49–51): inherited, not re-derived

The route is as follows. If n_K(q|_K) = 0, then in the repeated comparison over K, with edge field L = K(ζ₃), the unique descent q|_K has B_D = 0. Hence J_ii ≡ 0 on all regular tests. By the fixed-cut implication, the i-period then vanishes on every selected copy, and therefore J_ij = 0, which contradicts §2.8.

Two features make the native case *easier* than the mixed cubic:

1. **The repeated side needs no local response at all.** The place w | v of K is nonsplit in L/K and carries the Steinberg parameter. Outside the scope of Prop 35.4 is harmless here: the vanishing comes from the global factor m_K = 0, not from any local value.
2. **No real places occur**, on F, K or L. The referee items (a) of [E8-SUPPORT-WITHOUT-GRAM.md](E8-SUPPORT-WITHOUT-GRAM.md) about real reflections and sign twists do not arise.

What remains is hypotheses 1 and 2 of E8-FIXED-CUT-VANISHING:

* inclusion of the cross edge isotypes in the repeated selection, with the same exterior and L-coordinates;
* finiteness of the repeated lists uniformly in test level. The proof of XXII Prop 246.7 (L130949–L130968) supplies this: finitely many members at fixed infinitesimal character at the complex places.

I accept these as stated but did not re-derive them. A failure there would remove only the last clause of Claim A.

---

## 3. Corrections to NFL and DOM

Each item is either a correction or a requested addition. None changes the conclusion.

* **C1 (NFL:25).** "The surviving part comes from discrete cuspidal representations": add that residual and continuous spectrum are killed as well, because their components at a have proper cuspidal support. Also state explicitly that e_a acts fibrewise in the direct integral.
* **C2 (NFL:27; DOM:26).** Replace "Gan–Savin, proof of Lemma 10.8", which I did not verify, by Afgoustidis–Aubert (2.1)–(2.2) and Prop. 2.1. That source explicitly covers every local field. Isolation means: lift any nonzero element of the ideal summand C*_r(G)_{(G,π)} ≅ 𝒦(H_π). The "compact picture" alternative is correct but unnecessary.
* **C3 (NFL:31).** Say that Π_b may be a non-generic member, and that Cor 221.3 ("in that case the pinned member on the quasi-split form occurs") converts *any* occurrence into n(y) > 0. Also say that B_D = n by Cor 221.4 with trivial symmetry.
* **C4 (NFL:21).** "Away from both primes over 5" makes sense only in the F-experiment; in the rational one there is a single prime. Also record that U_n are subgroups.
* **C5 (NFL:35).** State the place-lift conjugation compatibility used in the origin test (XXII L528–L560).
* **C6 (NFL:13).** Prop 37.1 is unavailable specifically because the complex-place weight of q cannot be prescribed: there is no isolation at a complex place. This is the reason the support argument is needed.
* **C7 (NFL:45).** List the nonsplit spherical slots explicitly. Over F: v̄, (1+i), (3). In the rational reference: 2473. This lets a reader check that b and a avoid them; being split in L already forces this.
* **C8 (DOM:3, DOM:20).** The transport does **not** need F_v = ℚ_p. One can realize F_v as a completion of a totally real field, as DP:20 does. Degree one is what the **origin** test needs, via D_P ⊂ H. Rephrase the opening claim accordingly.
* **C9 (DOM:41).** In the ℚ(√−2) row, the twin's discriminant is 5²·11²·13, so 5 may also ramify in the reference. It is spherical there, but should be listed.
* **C10 (NFL:11).** "Principal Deligne group at v" is stronger than what is built. The construction gives exactly the Steinberg parameter: principal Deligne map **and** trivial Weil image. State that.

---

## 4. Strongest surviving statement for Claim A

> **Proposition (conditional).** Assume the following as stated:
>
> * XXI Thm 1.3(1);
> * XXII Cor 221.3, Cor 221.4, Lemma 245.4, Def 247.2 with its independence assertion, and the two-period and mixed identities (Props 246.4, 246.7, Thm 254.2) in the form used by XXVI.A Lemma 35.1;
> * XXVI.A Prop 33.4, Lemma 35.1 and the local part of Prop 35.4.
>
> Let F = ℚ(i), v = (2+i), K = F(∛(2+i)) and L = K(ζ₃). Then there are auxiliary places a, b of F split completely in L, and a cuspidal automorphic representation Π of split E₈ over F, with the following properties.
>
> 1. Π_v is the Steinberg representation, Π_{v̄} is unramified, Π_a is a generic Coxeter supercuspidal, and Π is unramified outside {v, a, b} and tempered everywhere.
> 2. The strict position q of Π is Zariski dense, n_F(q) = B_D(q) ≥ 1, and q_v is the Steinberg parameter.
> 3. For every finite E ⊇ F, q|_E is not the restriction of any position over any number field B ⊉ F.
> 4. The cross distribution of the polygon L/F is nonzero on a tensor of regular tests.
>
> If in addition the fixed-cut implication of E8-FIXED-CUT-VANISHING holds (hypotheses 1–2), then n_K(q|_K) ≥ 1.
>
> The same holds for ℚ(√−2) with π = 3+√−2 at 11, and for F = ℚ(θ), θ⁴−θ+1 = 0, at v = (3, θ+1) with K obtained by adjoining a second root (§6).

Not claimed: control of Π_b or of the complex weight, integrality or geometricity, multiplicity one, or any numerical Gram identity. This is a **support** statement.

---

## 5. Claim B (PTJ with BRT §1): separate verdict

### 5.1 What is claimed

PTJ:9–11 claims the following for every bounded ordinary z with nontrivial Deligne map at a finite place: product-pin factorization through the upper infinitesimal fibre, and C_v(z) = C_v^0. PTJ:13–17 draws a global numerical consequence for every full position over a totally imaginary F.

This report covers only the local claim and its effect on sources. The numerical consequence additionally needs the common-column convention of DP §3, which is out of scope here.

### 5.2 Density: the single tempered block argument (BRT:7–15) is correct

Fix t in T, a maximal torus of Z(z)°, and let π_t be the pinned member of z_t. Let (D, δ) be its discrete support, unique up to association (AA §2.1). AA (2.1) gives the ideal summand C*_r(G)_{[D,δ]}. Plymen's description of that summand as W-equivariant 𝒦-valued fields over the twist orbit O ⊂ X_u(D) is the one BRT cites from Solleveld.

Multiply a section detected by π_t by a central scalar φ ∈ C(O/W) that equals 1 at the target and is supported in the image of U. Lift the product, and tensor it with e_a and the real isolators. By §2.1–2.2 some cusp Π has Π_v tempered and nonzero on this element. So Π_v is a constituent of I(δ⊗χ) with Wχ ∩ U ≠ ∅. Pick the representative in U.

By XXI Prop. (standards) at L49770–L49798, all constituents of I(δ⊗χ) share the parameter φ_δ·χ^∨, with χ^∨ ∈ Z(D^∨)°. **Correct**, including at reducibility points: the target need not be the generic constituent, and the approximants need not converge to it as representations. BRT:13 is right not to claim that.

### 5.3 Step 2.3 of PTJ (PTJ:27): correct

The twists s_n = χ_n^∨ lie in a *fixed* torus Z(D^∨)° ⊂ Z(z_t)°, so a single g ∈ Z(z_t)° conjugates it into T.

T is still maximal in Z(z_t)°. Indeed, suppose T' ⊃ T is a torus in Z(z_t). Then T' commutes with t ∈ T, so it centralizes r(Frob)t·t⁻¹ = r(Frob), as well as inertia and j. Hence T' ⊂ Z(z)°, and T' = T.

The realized local maps are therefore z_{t·t_n'} with t_n' → 1. Applying this at every t gives a dense set of realized points in the unitary torus T_u. I found no failure at a singular induction. Discrete support is unique, and the twist torus is constant on the subnet.

### 5.4 From dense realized points to every point

* **At realized points.** Each reference is full: j ≠ 0 gives a nonabelian image, and §2.5 applies. It is totally real with split real places and regular integral real parameter, so Prop 33.4 gives unit counts on all four fields. The single-line computation gives the product-pin formula and factorization through relative packet evaluations. Relative evaluations are killed by 𝔪_λ and so factor through the upper infinitesimal fibre. All other nonsplit slots are spherical and the split slots have C = 1, so the two-products comparison (DP:31–38) yields C_v(z_{t_n}) = C_v^0.
* **Extension.** XXVI.A Lemma 35.2 as **stated** covers "a bounded finite parameter". It gives factorization on the whole family, and product-pin with α continuous at usable pairs.
* **r.** XXII Thm 204.10 makes r constant on components of Inf_G. The family t ↦ λ(z_t|_E) on each sheet is connected, with Frobenius multiplied by t^d and a fixed commuting inertia factor, so r does not jump. PTJ:40 is right that the relevant object is the infinitesimal component, not π₀ of a centralizer.
* **A.** The inertia-fixed highest lines of the j-strings are t-stable. Their Frobenius eigenvalues have modulus q^{-m/2} ≤ 1, so each factor 1 − q^{-1}λ is a continuous nonvanishing unit (PTJ:41).
* **Usable pairs** exist at every point, since pins are nonzero by XXII Def 247.2 and the independence assertion.

Hence C_v(z) = C_v^0 at every point of the family, in particular at jump points. **I could not break this.**

### 5.5 Caveats that keep B separate from A

1. **More inputs.** B rests on the holomorphy claims inside the proof of Lemma 35.2: merged responses via "local bounds in XXII §246", and pin continuation via the full induction. A never uses Lemma 35.2. If the holomorphy at nonzero monodromy failed, A would be unaffected and B would fall.
2. **No source at a prescribed non-discrete z.** A non-discrete target cannot be isolated, so globally one only obtains z_{t_n}, never z itself. At a jump point t there is no reference; C there is reached only by continuity. The correct source-level consequence is stated in 5.6.
3. **The numerical inequality** (PTJ:13–17) is **not** established by this audit. It needs the simultaneous column tests of DP §3, which PTJ itself flags (PTJ:76).

### 5.6 Strongest surviving statement for Claim B

> **Lemma (conditional on §4's inputs plus XXVI.A Lemma 35.2 and XXII Thm 204.10 / Cor 204.12).** Let k be a nonarchimedean completion of a number field, fix a labelled local polygon within XXVI.A §35, and let z be a bounded ordinary local map for split E₈ with nontrivial Deligne map. Then the local response factors through the upper infinitesimal fibre, the product-pin identity holds on usable pairs, and C_v(z) = C_v^0 ≠ 0. This includes points where the tempered induction is reducible.
>
> **Consequence for sources.** The construction of §4 goes through with the Steinberg datum at v replaced by any nontrivial Deligne map j and inertia datum. The resulting source has parameter z_{t'} for some t' in a prescribed neighbourhood inside the twist family of z, **not** z itself. Its response at v is nonzero by the Lemma, not by exact transport. It is still native, because j ≠ 0 at v and the source is spherical at v̄.

---

## 6. The quartic base X⁴−X+1 at 3 (DOM:30–34)

All of the following was recomputed exactly.

* **The base field.** Disc(X⁴−X+1) = −27 + 256 = 229, which is prime. Factorization patterns: mod 2 it is [4]; mod 3, 5 and 11 it is [1, 3]; mod 7 and 13 it is [4]. This confirms a 4-cycle and a 3-cycle, hence Galois group S₄. The polynomial has minimum value 1 − (3/4)·4^{−1/3} > 0, so F is totally complex, with two complex places.
* **The place v.** Mod 3, X⁴−X+1 = (X+1)(X³−X²+X−2), and the cubic factor has no root in 𝔽₃. The place v = (3, θ+1) has degree one, and its decomposition group ⟨Frob⟩ of order 3 fixes θ. So D_P ⊂ H, and the origin test of §2.6 applies.
* **The other place over 3** has residue degree 3. It **splits completely** in L, because D_P ∩ Stab(θ') = 1 for θ' in the 3-cycle orbit, and it is spherical. Over 2 the unique place has degree 4 and also splits in L. The remaining nonsplit slots are above 229, and they are spherical.
* **The reference X³−4X−1.** Its discriminant is 229 (the same quadratic resolvent), it is totally real, and it is irreducible mod 3 with pattern [3]. So it is unramified at 3 with Frobenius a 3-cycle. The two 3-cycles in S₃ are conjugate, and conjugating the decomposition group is an automorphism of the labelled polygon by left translation. The local labelled polygons at v and at 3 therefore coincide, over ℚ₃ = F_v, with the same additive character.
* **Residue characteristic.** The residue characteristic 3 is bad for E₈. Neither XXII Thm 204.10 ("any nonarchimedean local field of characteristic zero") nor the other cited statements impose a residue-characteristic restriction, so I found no obstruction.
* **Statement of DOM:34.** The claim that complete splitting of 3 in F would force splitting in L is correct for unramified primes, because S₄ acts faithfully on the four roots.

**Verdict:** the quartic example is valid, and §4 applies verbatim. Because F is totally complex there are no sector issues.

---

## 7. Reproducibility and what was not done

The exact checks in §§2.7 and 6 used a short stand-alone Python script: polynomial arithmetic mod p with distinct-degree factorization, discriminants, primality, and the root counts of §2.5. The script is not committed, in accordance with the single-file push requirement. Every number it produced is quoted above. No Gram matrix, inner-product normalization or numerical inequality was computed.

Not re-derived:

* the proofs inside XXI, XXII and XXVI.A;
* hypotheses 1–2 of E8-FIXED-CUT-VANISHING;
* the Gan–Savin citations;
* the holomorphy assertions inside the proof of XXVI.A Lemma 35.2;
* the common-column convention of DP §3.
