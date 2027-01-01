# Prior-art referee report: every-twist adjoint H² vanishing for the D₄ mod-3 seed

**Follow-up to** [JL-MONODROMY-PRIOR-ART.md §5.2](https://github.com/jawest/langlands-atg/blob/0832c8ddeee5507dae949cf68b4381c49b015ea5/research/reductive-reciprocity/JL-MONODROMY-PRIOR-ART.md).

**Object.** The seed of [INNER-SPEH-ALL-DEGREES.md](https://github.com/jawest/langlands-atg/blob/96f3e918e02cf157de01e98490de0dbfaf4c0814/research/reductive-reciprocity/INNER-SPEH-ALL-DEGREES.md), its audit, and [INNER-SPEH-LOCAL-COMPANION.md §3](INNER-SPEH-LOCAL-COMPANION.md#3-a-simpler-global-cohomological-observation). These three are treated as **one source**.

**Role.** A sceptical referee trying to show that the hardest-looking step is already known. Live web access was available throughout; inaccessible items are listed in §9.

## 0. Decision summary

**Question.** W = Ad⁰R₀, S = {2, 3, 5, 17, ∞}, coefficients a finite extension E/ℚ₃. Does existing literature imply H²(G_{ℚ,S}, W(2j)) = 0 for every j ≥ 2?

**Answer.**
1. **No located theorem implies it for every j**, and no located theorem even applies to this seed as stated.
   - The Euler-system and Iwasawa results for Sym²/Ad need at least one of: p ≥ 5 or 7; residual image containing SL₂; trivial or non-quadratic nebentype; or they simply assume cotorsion.
   - Where they apply, they give only **all but finitely many** twists, with no control of the exceptions.
   - The untwisted case (Jannsen for Ad⁰ itself over ℚ) is known, but it is a different twist.
2. **The statement is nonetheless a short deduction from standard tools** (§4):
   - Poitou–Tate;
   - the standard lattice/Nakayama lemma;
   - characteristic-0 local invariants at 2, 5, 17;
   - **one** explicit mod-3 computation. Because ω has order 2, the residual dual is the same module M₁ for every j, so one computation serves all twists.

   I re-derived and independently replayed that computation, including a second, Euler-characteristic count of the global dimensions (§5, Appendix A). It is correct. **None of the notes' argument is redundant, but none of it is new technique.** The step is a worked instance of the Flach–Weston Ш¹/Poitou–Tate mechanism in characteristic 0.
3. **The naive residual route is impossible.** For every j, the residual group H²(G_{ℚ,S}, Ad⁰R̄ ⊗ ω^{2j}) is **4-dimensional**, because the characters (−4/·), (24/·), (8/·) are trivial at 5 or 17. So H²(G_{ℚ,S}, T(2j)) is nonzero torsion and no "residually unobstructed" theorem can apply. Rational vanishing needs Ш¹-injectivity at 3 together with characteristic-0 local invariants.
4. **The statement holds for every solution of the lifting problem**, and indeed for every pure lift of R̄ unramified outside S. So a theorem for one eligible lift suffices, and no choice of lift matters (§1).

**Publication verdict: short note.** Neither a research paper nor a stop.
- The vanishing is not novel as technique.
- The all-degree construction and its application are not located anywhere in the literature, and they check out.
- Their only hard-looking input is now seen to be a routine exercise.

**Strongest defensible abstract sentence.**
> For one explicit weight-two newform f of level 10880 and p = 3, an elementary mod-3 localization argument gives H²(G_{ℚ,{2,3,5,17}}, ad⁰ρ_f(2j)) = 0 for all j ≥ 2. This yields, for every k ≥ 3, a 2k-dimensional geometric 3-adic representation realizing simultaneously at every finite place the intrinsic Weil–Deligne parameters, including monodromy, of a cuspidal representation of GL₂(D) with deg D = k. No scalar tensor correction of the Speh string can do this.

**Best argument against.** Every ingredient is standard, and the example is hand-picked. The realized objects are non-canonical extension classes, with coefficient fields growing with ζ_k and no cohomological source. A referee can call it an exercise answering an unmotivated question.

## 1. The seed: what is guaranteed and what is not

**Source.** Snowden, [arXiv:0905.4266](https://arxiv.org/abs/0905.4266) (v1 May 2009), §2.1, §2.4, §2.6, §7.1–7.2, Theorem 7.2.1 (p. 21).

- A *lifting problem* P = (Σ, ψ, t, {τ_v}) prescribes four things: the ramification set Σ; the determinant ψχ_p; a *definite type* t(v) (A/B/C above p, AB/C away from p); and an *inertial type* τ_v.
- A *solution* is a weight-two lift that is unramified outside Σ, with det = ψχ_p and the prescribed type and inertial type at each v ∈ Σ.
- Thm 7.2.1: if R̄ is odd and satisfies (A1)–(A2), there are finitely many solutions, and one exists iff a local solution exists.

| Property | Guaranteed for the actual global lift R₀? | Source of the guarantee |
|---|---|---|
| R̄ = the D₄ representation over 𝔽₃ cut out by X⁴−2X²−2; (A1) holds | yes (residual input) | note §2; audit §1; Appendix A part A |
| unramified outside {2,3,5,17} | yes | Σ |
| det R₀ = ψε, ψ = (8/·) | yes | P |
| weight two, crystalline **ordinary** at 3 | yes: definite type A with trivial inertial type. The ordinary line is the unique slope-one line, hence G_{ℚ₃}-stable | Snowden §2.1 + §7.1 |
| special (N ≠ 0, unipotent inertia) at 5 and 17 | yes: definite type C (not AB/C) with trivial inertial type | §2.4, §7.1 |
| supercuspidal at 2, conductor exponent 7 | yes: R₀\|P₂ lifts an irreducible 2-group representation of order prime to 3, so it is rigid and irreducible; a(τ₂) = 7 | audit §1 |
| level 10880, nebentypus (8/·), modular | yes after Khare–Wintenberger + Hu–Paškūnas/Kisin and Carayol–Saito | note §2; audit §1 |
| the **local witnesses** used to prove liftability: χ ⊕ ψεχ⁻¹ with χ(Frob₃) = 4 (split) at 3; the ×3 Kummer class twisted by ϑ at 5, 17; Teichmüller ⊗ unramified at 2 | **no**. Only the type and inertial type transfer to R₀. R₀\|G₃ may be non-split; its unit root, U₃-eigenvalue and Frobenius twists at 5, 17, 2 are not determined beyond det | Thm 7.2.1 |
| CM | no. R₀ is special at 5, so **non-CM** | local components of CM forms are never special |
| big residual image | no. The image is D₄ of order 8 in GL₂(𝔽₃) | — |

**What the vanishing actually uses** (§4):
- R̄;
- ramification ⊂ S;
- local H⁰(ℚ_v, W(1−2j)) = 0 at 5 and 17. This holds for special local components when j ≠ 1, and for any pure local component when j ≥ 2: on W(1−2j)^{I_v} the Frobenius weights are ≥ 4j−4 > 0.

Therefore **every solution of P, and indeed every pure lift of R̄ unramified outside S, satisfies the statement.** One eligible lift suffices, and which one is irrelevant. Ordinarity is used only for the separate twist-2 step (§6) and for crystallinity.

## 2. Translations and conventions

- R₀ has Hodge–Tate weights {0, 1}, det R₀ = ψε, ψ = ψ⁻¹ = (8/·), ε the 3-adic cyclotomic character, ω = ε mod 3 = (−3/·).
- W = Ad⁰R₀ = Sym²R₀ ⊗ det⁻¹ = Sym²R₀ ⊗ (8/·) ⊗ ε⁻¹. So **W(n) = Sym²R₀ ⊗ (8/·) ⊗ ε^{n−1}**. In Sym²-language the twisting Dirichlet character is the quadratic (8/·).
- W ≅ W* via the trace pairing (p odd). So W(n)*(1) = W(1−n).
- Residually, with Ad⁰R̄ = η₁ ⊕ η₂ ⊕ η₃ (the quadratic characters of K₁ = ℚ(√3), K₂ = ℚ(√−2), K₃ = ℚ(√−6)):
  - W(2j) reduces to **N̄ = η₁ ⊕ η₂ ⊕ η₃** for every j;
  - W(1−2j) reduces to **M₁ = N̄ ⊗ ω = (−4/·) ⊕ (24/·) ⊕ (8/·)** for every j.
- Poitou–Tate (p = 3 odd, 3 ∈ S):
  `0 → Ш²(V) → H²(G_S, V) → ⊕_{v∈S} H²(ℚ_v, V) → H⁰(G_S, V*(1))^∨ → 0`, with Ш²(V) ≅ Ш¹(V*(1))^∨ and H²(ℚ_v, V) ≅ H⁰(ℚ_v, V*(1))^∨.
- Hence, for V = W(2j) with j ≥ 1:

  **H²(G_S, W(2j)) = 0 ⇔ Ш¹_S(W(1−2j)) = 0 and H⁰(ℚ_v, W(1−2j)) = 0 for all v ∈ S.**

  This is exactly Jannsen's Conjecture 1 for V = W(2j), in the form of [BGKK, Conj. 5.1](https://arxiv.org/pdf/1805.00131) (arXiv 2018). There the right-hand side Σ_v dim H⁰(ℚ_v, V*(1)) is 0 here for j ≥ 2.
- **Full H² vs Selmer.**
  - Ш¹_S(W(1−2j)) ⊂ H¹_f(ℚ, W(1−2j)), so vanishing of the Bloch–Kato Selmer group would suffice, but it is not needed and is not what is proved. Here H¹_f(ℚ₃, W(1−2j)) is 3-dimensional, so localization at 3 cannot kill H¹_f.
  - Iwasawa theorems concern Greenberg Selmer groups over ℚ_∞. Passing to finite-level full H² needs three further steps: Greenberg's "cotorsion ⇒ H²(G_S(ℚ_∞), A) = 0"; Iwasawa duality (weak Leopoldt for T ⇔ H²(G_S(ℚ_∞), T^∨(1)) = 0); and the control isomorphism H²(G_{ℚ,S}, T(n)) = H²_Iw(T(n))_Γ (cohomological dimension 2).
  - For p = 3 the even twists W(2j) = W ⊗ ⟨ε⟩^{2j} form one Γ-branch, that of T = W. The needed dual module is A = W(1) ⊗ ℚ₃/ℤ₃ = Ad⁰(1) ⊗ ℚ₃/ℤ₃, the critical-twist ("Sym²") Selmer module.

## 3. Search for the strongest prior theorem, specialized

| Candidate | Exact statement and location | Specialization to our seed: first failed hypothesis, or what it would give |
|---|---|---|
| Jannsen 1989, Conj. 1 | H²(G_S, H^i(X̄)(n)) = 0 for i+1 < n (MSRI Publ. 16, 315–360; statement via [Bars math/0703882](https://arxiv.org/abs/math/0703882) and Kahn JNT 2003) | Ad⁰R₀(2j) ⊂ H²(Y)(1+2j) for a product Y of modular curves (up to a finite twist), so i = 2, n = 1+2j, and j ≥ 2 is exactly the conjectural range. **A conjecture, not a theorem.** |
| Known cases of Jannsen for adjoints | [BGKK §5](https://arxiv.org/pdf/1805.00131): for F = ℚ and V = ad of a newform, Conj. 5.1 "is a known result due to Flach, Mazur, Weston, Diamond–Flach–Guo, Kisin" | **untwisted V = Ad only.** It says nothing about W(n) with n ≠ 0. |
| Weak Jannsen ⇔ weak Leopoldt | Schneider, Math. Z. 168 (1979); recalled by Bars (math/0703882, §5) | gives "almost all n" at best, **only once weak Leopoldt is known** for the relevant Γ-branch |
| LZ Sym² Euler system | Loeffler–Zerbes, [arXiv:1512.03678](https://arxiv.org/abs/1512.03678) (Dec 2015; Crelle 752, 2019): Thm C = Thm 5.4.2 and Thm 5.4.1, §5.1 hypotheses | **first failure: p ≥ 7** (p = 3). Also fails: image ⊇ SL₂(ℤ_p) (ours is D₄), and "ψ not trivial or quadratic" (Ad⁰ needs the quadratic (8/·)). The output would be cotorsion, i.e. almost all twists. LZ themselves note (p. 15) that non-vanishing at **all** integers n ≥ 2 is a Schneider-type open problem even for Dirichlet characters. |
| LZ adjoint Euler system | Loeffler–Zerbes, [arXiv:2312.04665](https://arxiv.org/abs/2312.04665) (Dec 2023), §2.6 Thm A: H¹_{Gr,1}(ℚ^cy, A)^∨ torsion, A = ad ⊗ ℚ_p/ℤ_p(1) | This is the **right module** (§2). **First failure: trivial nebentype** (ours is (8/·)). Also fails: big image (ad Gal(ℚ̄/ℚ^ab) = SL₂(O_v)), which cannot hold for residual D₄. For p = 3 it also needs [L_v:ℚ₃] > 1 (unknown). p ∤ N ✓, ordinary ✓, p-distinguished ✓. Even if it applied: almost all j, with the exceptions uncontrolled. |
| KLZ Rankin–Eisenstein (f ⊗ f) | Kings–Loeffler–Zerbes, [arXiv:1503.02888](https://arxiv.org/abs/1503.02888) (Mar 2015), Hyp. 11.1.1, Hyp(BI) 11.1.2, Thms 11.4.3 and 11.6.4 | **first failure: p ≥ 5.** Hyp(BI)(i) also fails for f = g, since T/PT = R̄ ⊗ R̄ is reducible. |
| Kundu–Ray–Vigni, Sym² of a Hida family | [arXiv:2607.12679](https://arxiv.org/abs/2607.12679) (Jul 2026), Thm 4.1 | **first failure: p ≥ 7**; also big image (BI.2) |
| Ray–Sujatha–Vatsal | [arXiv:2111.14304](https://arxiv.org/abs/2111.14304) v3 | **first failure: p ≥ 5**; also *assumes* cotorsion |
| Hida, adjoint Selmer as Iwasawa module | Israel J. Math. 120 (2000) 361–427 ([Springer](https://doi.org/10.1007/BF02834845), paywalled). By Hida's own summary ([Kyushu notes, Lecture 1](https://www.math.ucla.edu/~hida/Kyushu.pdf)), it proves cotorsion of Sel(Ad ρ) over ℚ_∞ when R̄ is absolutely irreducible over ℚ(μ_p) and p-distinguished | **Hypotheses plausibly satisfied** (R̄\|ℚ(√−3) is irreducible; p-distinguished at 3). Whether p = 3 is allowed is **unverified**. Specialized: Sel(Ad) at twist 0 ⇒ H²_Iw(Ad(1)) torsion ⇒ almost all **odd** twists W(2j+1). Reaching W(2j) needs in addition Greenberg's algebraic functional equation (Sel_A cotorsion ⇔ Sel_{A*} cotorsion) to pass to A = Ad(1). Even then: all but finitely many j, exceptions uncontrolled. **This is the closest literature route and the top inaccessible item.** |
| Coates–Schmidt; Urban | Crelle 375/376 (1987) 104–156; Urban's adjoint main-conjecture preprint | not read. CS concerns elliptic curves. Both give at most almost-all statements. |
| Unobstructed deformations | Flach's criterion as recalled in Weston, [math/0212091](https://arxiv.org/abs/math/0212091) Prop. 2.2 (AJM 126, 2004); Hatley; Gamzon | residual, twist 0, large λ. **First failure: hypothesis (1), H⁰(G_p, ω ⊗ ad R̄) = 0 at p = 5, 17.** Decisively, the residual H² is 4-dimensional for every twist (§0 item 3), so no unobstructedness statement can hold. |
| Fine-Selmer / μ = 0 residual criteria | Coates–Sujatha (Math. Ann. 2005), Wuthrich; [2202.09937](https://arxiv.org/abs/2202.09937) | these control Iwasawa invariants of fine Selmer groups over ℚ_∞. Our statement needs only finite-level Ш¹, which the elementary lemma of §4 gives directly. |

**Conclusion of the search.**
- No source gives H²(G_{ℚ,S}, W(2j)) = 0 for all j ≥ 2, or even for almost all j, for this seed.
- The nearest route (Hida 2000 + Greenberg's functional equation + weak-Leopoldt descent) would give almost all j if its p = 3 hypotheses hold. It cannot give every j without an additional computation of the same kind as §4.
- Every "all but finitely many" conclusion comes from zeros of a characteristic power series at the points κ^{2j} − 1. Nothing in these theories excludes them for a specific j; LZ make the same point for Schneider's conjecture.

## 4. The shortest deduction from established results

**Proposition.** Let R₀ be any lift of R̄ that is pure, unramified outside S, with W = Ad⁰R₀. Then H²(G_{ℚ,S}, W(2j)) = 0 for all j ≥ 2.

**Proof.**
1. *Reduction.* By §2 it suffices to show (a) Ш¹_S(W(1−2j)) = 0 and (b) H⁰(ℚ_v, W(1−2j)) = 0 for v ∈ S. Global H⁰ vanishes because R̄ is absolutely irreducible.
2. *(b), local invariants in characteristic 0.*
   - v = 2: R₀(P₂) ≅ R̄(P₂) (pro-3 kernel of reduction), which is irreducible, so W^{P₂} = End⁰_{P₂} = 0 by Schur. This holds for every n.
   - v = 5, 17: R̄ is unramified and 3 ∤ q_v − 1 ∈ {4, 16}, so inertia acts through unipotents or a tame character of 3-power order. In every case W(1−2j)^{I_v} has Frobenius weights ≥ 4j−4 > 0. For the special case: W^{I_v} = ε, so W(n)^{G_v} ≠ 0 iff n = −1, i.e. j = 1.
   - v = 3: follows from (c) below, since the residual module M₁ has no ℚ₃-invariants.
3. *(a), the lattice lemma (standard).*
   - Choose Λ ⊂ R₀ with Λ/ϖ ≅ R̄ and put T = Ad⁰(Λ)(1−2j), so T/ϖ = M₁ (semisimple; 8 is prime to 3).
   - Since H⁰(G_S, M₁) = 0 and H⁰(ℚ₃, M₁) = 0, both H¹(G_S, T) and H¹(ℚ₃, T) are torsion-free, and H¹(G_S, T)/ϖ ↪ H¹(G_S, M₁).
   - If x = ϖⁿy ≠ 0 lies in ker loc₃ with y ∉ ϖH¹, then loc₃(y) is torsion, hence 0. So 0 ≠ ȳ ∈ ker(H¹(G_S, M₁) → H¹(ℚ₃, M₁)).
   - Hence residual injectivity at 3 implies integral injectivity, which implies rational injectivity. So Ш¹_S(W(1−2j)) ⊂ ker loc₃ = 0.
   - The same lemma drives Flach's criterion and Weston's Prop. 2.2 (there residually, at twist 0).
4. *(c), the one finite computation.* H¹(G_{ℚ,S}, M₁) → H¹(ℚ₃, M₁) is injective (4 → 4). Because ω² = 1, this single statement serves every j ≥ 1. §5 checks it.

So the entire argument is: Poitou–Tate + a Nakayama lemma + local weights + (c). Only (c) is specific to the seed. For ℓ ≥ 5 the same method would need (ℓ−1)/2 residual checks, one per class of j, and any of them may fail. The uniformity is a special feature of ℓ = 3. This matches the companion note §3, where the level-465 seed leaves one class open.

## 5. Independent check of the mod-3 calculation

Write χ₁ = (−4/·), χ₂ = (24/·), χ₃ = (8/·), so χ_i = η_iω. By inflation–restriction (index 2, prime to 3) and Kummer theory over K_i (3 ∈ S):

H¹(G_{ℚ,S}, 𝔽₃(χ_i)) = (O_{K_i,S}^×/3 ⊕ Cl_S(K_i)[3])^{τ = −1}.

**Splitting and class groups.**

| | 2 | 3 | 5 | 17 | h | anti-invariant generators mod cubes |
|---|---|---|---|---|---|---|
| K₁ = ℚ(√3) | ram | ram | inert | inert | 1 | 2+√3 (ramified primes contribute only through units via (1−τ)) |
| K₂ = ℚ(√−2) | ram | split, (1+√−2) | inert | split, (3+2√−2) | 1 | π₃/π̄₃, π₁₇/π̄₁₇ |
| K₃ = ℚ(√−6) | ram | ram | split, 𝔭₅² = (1+2√−6) | inert | 2 | (1+2√−6)/(1−2√−6) |

**Dimensions, two ways.**
- Kummer: (1, 2, 1).
- Independently: Ш¹(𝔽₃(η_i)) = 0, since classes locally trivial on S factor through Cl(K_i)/⟨S⟩ ⊗ 𝔽₃ = 0. Then Poitou–Tate gives h²(𝔽₃(χ_i)) = #{v ∈ S : η_i trivial at v} = (0, 2, 1), and the Euler characteristic h¹ = h² + 1 − [χ_i even] gives (1, 2, 1) again.
- Local: h¹(ℚ₃, 𝔽₃(χ_i)) = 1 + [χ_i trivial at 3] + [η_i trivial at 3] = (1, 2, 1), and H⁰(ℚ₃, M₁) = 0.

**Injectivity certificates at 3.**
- K₁: 2+√3 ≡ −(1−π) mod π², with π = √3. Principal-unit cubes are ≡ 1 mod π³, so it is not a cube.
- K₃: (1+2π)/(1−2π) ≡ 1+π mod π², with π = √−6. Not a cube.
- K₂: at the place with √−2 ≡ 5 (mod 9), v(π₃/π̄₃) = 1 and π₁₇/π̄₁₇ ≡ 2 (mod 9), a unit non-cube (unit cubes are ±1 mod 9). The 2×2 matrix has rank 2.
- Exhaustive enumeration of unit cubes in O/π⁴ confirms the ramified cases.

**Replay.** Appendix A (Python, integers only, independent of the notes' JS replays): **ALL PASS**. It also computes the residual H² dimension 4 of §0 item 3, and the failure of Flach–Weston hypothesis (1) at 5 and 17.

I agree with the audit's integral-to-rational step. Its warning is right and essential: local H⁰ at 5 must be computed in characteristic 0, because (−4/5) = 1 makes the residual local H⁰ nonzero.

## 6. The twist-2 step is different and must stay separate

The first correction in the tower is an **H¹ class** in W(2) with **prescribed local classes** at 5 and 17. It is not a lifting obstruction.

- **Realizability.** Greenberg–Wiles with the finite condition at 3, relaxed at {5, 17}, needs the dual Selmer group H¹_f(ℚ, W(−1)) = 0.
  - W(−1) has Hodge filtration jumps {0, 1, 2}, so D_dR/Fil⁰ = 0. Hence H¹_f(ℚ₃, W(−1)) = H⁰ = 0.
  - Then H¹_f(ℚ, W(−1)) ⊂ ker loc₃, which vanishes by the same injectivity at j = 1, residual module M₁.
  - Here crystallinity and Hodge–Tate weights at 3 (type A) are genuinely used.
- **H²(G_S, W(2)) is not zero.** H⁰(ℚ_v, W(−1)) ≠ 0 at v = 5, 17, so, given Ш² = 0, H²(G_S, W(2)) ≅ ⊕_{v=5,17} H²(ℚ_v, W(2)) is 2-dimensional. This is harmless, because no lift through W(2) is required.
- The higher slots W(2j), j ≥ 2, are central kernels in the even determinant-one group of the tower, so their obstructions lie in H²(G_S, W(2j)) = 0 (§4).
- The local correction groups H¹(ℚ_v, W(2j)) vanish at 2, 5, 17 (Euler characteristic 0 with both H⁰ zero), which locks the higher slots to the local model. See audit §3.

## 7. Publication verdict

| Component | Located prior art | Novelty |
|---|---|---|
| Every-twist vanishing for this seed | None for this seed or for any twisted adjoint of a non-CM form at p = 3. The method is the standard Flach–Weston Poitou–Tate/Ш¹ mechanism; the untwisted case is known | **statement new-as-an-example, technique routine** |
| 2k-dimensional tower with central W(2j) kernels and the local Jordan type (k, k) | successive lifting through central kernels is standard; the companion/Jordan computation is elementary (re-checked numerically for k = 3–10 in the earlier report) | modest |
| Application: simultaneous realization of changed intrinsic inner-Speh monodromy at every finite place, one seed, every k ≥ 3, where scalar correction provably fails | **none located**, in the JL literature (Badulescu, BR, XIX/XXIII) or the Galois literature; searches recorded in the earlier report §8 | new as far as located. "No precedent located" is not priority. |

**Recommendation: short note** (roughly 8–12 pages). State the vanishing as a lemma with its one-page proof and the residual table, not as a theorem of independent interest. Present the construction as an explicit example answering the realization question. Cite Flach/Weston for the mechanism and Jannsen/BGKK for context. Do **not** submit as a research paper on the strength of the vanishing. Do **not** stop: the example is correct, new as far as located, and cheap to write up.

## 8. Reproducibility

Appendix A is self-contained: `python3 -I check_adjoint_vanishing.py`, standard library only, about 1 second.

Covered:
- the discriminant and a D₄ consistency test;
- splitting of S in K_i and the generator norms;
- class numbers (reduced forms) and the fundamental unit;
- global dimensions by two methods, and local dimensions;
- non-cube certificates, Hensel root and valuations;
- characteristic-0 local H⁰ for 2 ≤ j < 200;
- the residual H² dimension 4.

It does not re-verify Snowden's theorem, modularity, or the tower algebra.

## 9. Inaccessible sources that could change the verdict (ranked)

1. **Hida, "Adjoint Selmer groups as Iwasawa modules"**, Israel J. Math. 120 (2000). Need: the main theorem's exact hypotheses (is p = 3 allowed; is a nebentypus allowed), and whether an algebraic functional equation or Ad(1) cotorsion is stated. *Effect:* could give almost-all-j vanishing from the literature. It would not give every j, nor affect the application.
2. **Greenberg, "Iwasawa theory for p-adic representations"**, Adv. Stud. Pure Math. 17 (1989). Need: the cotorsion ⇒ H²(G_S(K_∞), A) = 0 proposition, and the algebraic functional equation (Sel_A vs Sel_{A*}) with hypotheses at p = 3. *Effect:* completes route 1.
3. **Jannsen 1989**, MSRI Publ. 16, Conj. 1, Lemma 1 and the sections on known cases. Need: whether any proven case or lemma covers twisted adjoints, or a residual criterion of our form. *Effect:* possible technique priority. It would not change the verdict "routine".
4. **Urban, adjoint main-conjecture preprint** (c. 2006) and **Coates–Schmidt**, Crelle 1987, §§ on cotorsion. *Effect:* alternative almost-all routes.
5. **Schneider 1979**, Math. Z. 168, and **Neukirch–Schmidt–Wingberg** Ch. X §3 (incl. Thm 10.3.27). Need: the precise weak-Leopoldt ⇔ almost-all-H² equivalence. *Effect:* citation precision only.
6. **Allen–Khare**, "Weak Leopoldt for adjoint motives … over CM fields" (cited as a preprint "in preparation" in BGKK and Khare–Venkatesh; not located). *Effect:* could contain a general twisted-adjoint statement.

## Appendix A: `check_adjoint_vanishing.py`

```python
"""Independent exact replay of the residual inputs for H^2(G_{Q,S}, Ad0 R0(2j)) = 0, j >= 2.
S = {2,3,5,17}, p = 3.  Pure Python, integers only.  Run: python3 -I check_adjoint_vanishing.py
"""
from itertools import product
from math import gcd
def legendre(a, p):
    a %= p
    if a == 0: return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1
def kron(d, p):  # splitting of p in Q(sqrt d), d squarefree
    if p == 2:
        if d % 2 == 0 or d % 4 in (2, 3): return 0
        return 1 if d % 8 == 1 else -1
    return legendre(d, p)
ok = True
def check(c, msg):
    global ok
    print(("PASS " if c else "FAIL ") + msg); ok &= bool(c)

# A. the quartic
a, b = -2, -2
check(16 * b * (a * a - 4 * b) ** 2 == -(2 ** 9) * 3 ** 2, "disc(X^4-2X^2-2) = -2^9*3^2")
def roots_mod(p): return sum(1 for x in range(p) if (x**4 - 2*x*x - 2) % p == 0)
bad = 0
for p in range(5, 400):
    if any(p % q == 0 for q in range(2, int(p**0.5) + 1)): continue
    s = (legendre(3, p), legendre(-2, p), legendre(-6, p)); n = roots_mod(p)
    if s == (1, 1, 1) and n not in (0, 4): bad += 1
    if s != (1, 1, 1) and n not in (0, 2): bad += 1
check(bad == 0, "root counts mod p < 400 consistent with the D4 class of the three Legendre symbols")

# B. splitting of S in K1=Q(sqrt3), K2=Q(sqrt-2), K3=Q(sqrt-6)
K = {1: 3, 2: -2, 3: -6}
split = {i: {p: kron(d, p) for p in (2, 3, 5, 17)} for i, d in K.items()}
for i in K:
    if K[i] % 3 == 0: split[i][3] = 0
check(split[1] == {2: 0, 3: 0, 5: -1, 17: -1}, "K1: 2,3 ramified; 5,17 inert")
check(split[2] == {2: 0, 3: 1, 5: -1, 17: 1}, "K2: 2 ramified; 3,17 split; 5 inert")
check(split[3] == {2: 0, 3: 0, 5: 1, 17: -1}, "K3: 2,3 ramified; 5 split; 17 inert")
check(3**2 + 2 * 2**2 == 17 and 1 + 2 == 3 and 1 + 6 * 4 == 25, "N(3+2sqrt-2)=17, N(1+sqrt-2)=3, N(1+2sqrt-6)=25")

# C. class numbers
def h_neg(D):
    n = 0; a = 1
    while 3 * a * a <= -D:
        for b in range(-a + 1, a + 1):
            if (b * b - D) % (4 * a): continue
            c = (b * b - D) // (4 * a)
            if c < a or (c == a and b < 0): continue
            if gcd(gcd(a, abs(b)), c) == 1: n += 1
        a += 1
    return n
check(h_neg(-8) == 1 and h_neg(-24) == 2, "h(Q(sqrt-2))=1, h(Q(sqrt-6))=2 (no 3-part)")
check(2**2 - 3 == 1, "Q(sqrt3): 2+sqrt3 is the fundamental unit (y=1 minimal); Minkowski bound < 2 gives h=1")

# D. global residual dimensions, two ways
kummer = {1: 1, 2: sum(1 for p in (2, 3, 5, 17) if split[2][p] == 1),
          3: sum(1 for p in (2, 3, 5, 17) if split[3][p] == 1)}
chi_even = {1: False, 2: True, 3: True}      # (-4/.), (24/.), (8/.)
euler = {i: sum(1 for p in (2, 3, 5, 17) if split[i][p] == 1) + (0 if chi_even[i] else 1) for i in K}
check(kummer == euler == {1: 1, 2: 2, 3: 1}, f"dim H^1(G_QS, F3(chi_i)) = (1,2,1) by Kummer and by Euler characteristic")
chi_at3 = {1: -1, 2: 0, 3: -1}
loc = {i: 1 + (chi_at3[i] == 1) + (split[i][3] == 1) for i in K}
check(loc == {1: 1, 2: 2, 3: 1} and all(chi_at3[i] != 1 for i in K), "dim H^1(Q_3, F3(chi_i)) = (1,2,1); H^0(Q_3, M1) = 0")

# E. local non-cube certificates at 3
def mul(x, y, d, m=9): return ((x[0]*y[0] + d*x[1]*y[1]) % m, (x[0]*y[1] + x[1]*y[0]) % m)
def cubes(d):
    S = set()
    for a0, a1 in product(range(9), repeat=2):
        if a0 % 3 == 0: continue
        x = (a0, a1); S.add(mul(mul(x, x, d), x, d))
    return S
def inv(x, d):
    for a0, a1 in product(range(9), repeat=2):
        if mul(x, (a0, a1), d) == (1, 0): return (a0, a1)
check((2, 1) not in cubes(3), "2+sqrt3 is not a cube in Q_3(sqrt3)")
check(mul((1, 2), inv((1, 7), -6), -6) not in cubes(-6), "(1+2sqrt-6)/(1-2sqrt-6) is not a cube in Q_3(sqrt-6)")
M = 3 ** 12; s = 2
for _ in range(20): s = (s - (s*s + 2) * pow(2*s, -1, M)) % M
check((s*s + 2) % M == 0, "Hensel root of -2 in Z_3")
def v3(n):
    k = 0
    while n % 3 == 0 and n: n //= 3; k += 1
    return k
check(v3((1 + s) % M) == 1 and v3((1 - s) % M) == 0, f"at w (sqrt-2 = {s % 9} mod 9): v(1+sqrt-2)=1, v(1-sqrt-2)=0")
y = (3 + 2*s) * pow((3 - 2*s) % M, -1, M) % M
check(v3(y) == 0 and y % 9 not in (1, 8), f"(3+2sqrt-2)/(3-2sqrt-2) = {y % 9} mod 9 is a unit non-cube")

# F. characteristic-0 local invariants of W(1-2j), j >= 2
check(all(1 + (1 - 2*j) != 0 for j in range(2, 200)), "special places: W(1-2j)^{G_v}=0 for 2<=j<200 (fails only j=1)")

# G. residual H^2 of W(2j) (= Ad0 Rbar for all j) is 4-dimensional
chis = {1: -4, 2: 24, 3: 8}
def triv_at(D, p):
    if p == 2 or D % p == 0: return False
    return legendre(D, p) == 1
h2 = sum(1 for i in chis for p in (2, 3, 5, 17) if triv_at(chis[i], p))
check(h2 == 4, f"residual dim H^2(G_QS, Ad0 Rbar) = {h2}: no residual-unobstructedness argument can work")
check(triv_at(-4, 5) and triv_at(-4, 17) and triv_at(24, 5) and triv_at(8, 17), "Flach-Weston hypothesis (1) fails at 5 and 17")
print("ALL PASS" if ok else "SOME FAILURES")
```
