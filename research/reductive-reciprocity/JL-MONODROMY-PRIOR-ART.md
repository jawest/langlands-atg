# Prior-art referee report: "Realizing monodromy after Jacquet–Langlands transfer"

**Pin.** `jawest/langlands-atg` at `96f3e918e02cf157de01e98490de0dbfaf4c0814`, directory `research/reductive-reciprocity/`. The OpenAI series is cited at `openai/math` `a2bbc6fd79ca59f967fa6599169d1e688ca75185`, merged 2026-12-31 22:34 UTC as PR #12.

**Role.** This is a sceptical referee assessment of whether there is enough new mathematics for a short paper. It is not a draft of that paper. Our own notes are treated as **one source**: the scalar note, the non-scalar note, the all-degree note, its audit, the inner-GL closure referee, and PGL §8 are mutually dependent. None of them counts as independent confirmation of another.

**Access.** Live web access was available for the whole pass. Primary PDFs and TeX were read directly, except where §8 says otherwise.

## 0. Decision

**Referee decision: short expository note**, with an option to **pivot to the non-scalar result**. The scalar theorem does not merit a standalone paper.

- **Local part of the scalar theorem: routine.** The three-case criterion is not stated anywhere I could locate. It follows in about a page from Badulescu's (3.9), already written in parameter form in XIX Lemma 21.2 / (21.4), plus Clebsch–Gordan and one maximal-length argument (§3).
- **Global part of the scalar theorem: routine.** Simultaneous global realization of arbitrary prescribed cuts, crystalline above ℓ, is a corollary of Hain–Matsumoto's freeness theorem for ℓ-adic mixed Tate modules (HM Prop. 9.6). Two further facts are needed: the Deligne–Goncharov inertia lemma (DG Lemma 1.8, argument) and Kummer valuations (§4). The note's own Soulé + Bloch–Kato induction is correct, but it is a reproof of a special case. Chatzistamatiou–Ünver (Prop. 1.3.8, Ex. 1.3.13) also remove the hypothesis that D splits above ℓ, provided the seed has full local compatibility there. This is a deduction, not a new technique (§4.1).
- **The non-scalar direction has a real but narrow additional argument (§5).** It shows every-twist vanishing of H²(G_S, Ad⁰R₀(2j)) for one explicit mod-3 dihedral seed via residual periodicity, together with an explicit local Jordan computation. The first of these is a case of Jannsen's Conjecture 1 for one adjoint motive. Its novelty has to be judged against that literature, not the JL literature.

**Strongest defensible one-sentence abstract claim.**
> For every k ≥ 3 there is a nonsemisimple geometric 3-adic representation of G_ℚ of dimension 2k whose semisimplification is the Speh string R₀ ⊕ R₀(1) ⊕ … ⊕ R₀(k−1) of one fixed weight-two newform of level 10880. Its Frobenius-semisimplified Weil–Deligne parameter, including N, equals the intrinsic local Langlands parameter of a cuspidal automorphic representation of GL₂(D) at every finite place. Here D/ℚ has degree k and full local index at 5 and 17. At those places no scalar tensor correction R₀ ⊗ T can achieve this.

**Most serious reason it might fail.** The object has no canonical source. It is one of many extension classes, with coefficient field growing with ζ_k, and it is not known to occur in any cohomology. A referee can fairly call the question ("realize a non-base-point local L-parameter by *some* geometric extension") unmotivated. Its only hard input is a Jannsen-type H² vanishing for one explicit seed, which is a known technique. If one instead writes the scalar paper, it fails outright: both halves are short corollaries of Badulescu (3.9) and Hain–Matsumoto Prop. 9.6.

**Three closest sources.**
1. **OpenAI, XIX "Nonlinear Poisson summation and transfer on automorphic forms", §21** (Lemma 21.2, (21.4), Prop. 21.3, Prop. 21.5, Example 21.6). It gives the parameter form of the rectangle transfer, the explicit endpoint permutation, the minimal length, orbit-closure specialization and the quaternion example. It has no global nonsemisimple realization.
2. **Badulescu, arXiv:0704.2920, Prop. 3.6(b) and (3.9)** (Invent. Math. 172 (2008); Prop. 3.7 in the published/revised numbering). This is the representation-level source of the changed monodromy.
3. **Hain–Matsumoto, arXiv:math/0006158, §9.4, Prop. 9.6** (Compositio 139 (2003)). It gives freeness of the crystalline-constrained ℓ-adic mixed Tate category, hence realization of any adjacent Kummer data.

"No precedent located" below is never a claim of priority.

## 1. The question, fixed

Data:
- F a number field, D/F central division of degree d, with local index d_v.
- A matched seed: an absolutely irreducible geometric R₀ with full Frobenius-semisimple WD comparison with the L-algebraic cusp A at every finite place (named input; the full gln package is not assumed).
- A compatible Speh length k.
- An odd coefficient prime ℓ with D split at every v | ℓ.

Question: when is there one geometric T with T^ss = ⊕_{j<k} ε^j such that WD_v(R₀ ⊗ T)^{F-ss} equals the intrinsic ordinary parameter rec_{H,v}(π′_v) at every finite v simultaneously, including N?

The question is not whether JL changes monodromy; that is classical. It is whether one global object can carry the changed monodromy.

## 2. Audit 1: what is already explicit

### 2.1 Convention dictionary

| Notes (inner-gl-speh) | Badulescu 0704.2920 | BR 0905.4143 | XIX §21 | XXIII §(copying:inner) |
|---|---|---|---|---|
| d_v | d | d_v | d = d_v | h_v |
| p = dim τ | p (ρ ∈ C_p) | deg δ / l(δ) | m | dim ρ |
| b (Deligne length) | l (σ = Z^u(ρ,l)) | l(δ) | s | a |
| k (Speh length) | k | k | k | r |
| s = d_v/gcd(d_v,p) | s (least with d \| sp) | implicit in Prop 15.3 | e | e_v(ρ) |
| q, r with b = sq + r | a, b with l = as + b | — | a, b with s = ae + b | via (b−a) mod e |
| h = k/s | k′ | — | c | — |
| X_k | exponents (k−1)/2, … | same | S_k | S_r |
| ū′(·, k) with step s | u′(·, k) (step s(σ′)) | MW′ step ν^{k_ρ} | U_e(·, c) | — |
| "intrinsic ordinary WD" | (representation level only) | (representation level only) | "ordinary parameter" p′_v | "Deligne strings" |
| split semisimple string | — | — | "placed parameter" p_v | — |

**Numbering across versions.**
- Badulescu: arXiv v1 (23 Apr 2007, the only arXiv version) Prop. 3.6 = revised text [jl12.pdf](https://imag.umontpellier.fr/~ioan-badulescu/Files/jl12.pdf) Prop. 3.7. Both keep equations (3.8)–(3.10). arXiv Prop. 3.8 (unitary irreducibility) = revised Prop. 3.9. BR and XIX cite "Prop. 3.7", i.e. the published numbering.
- BR: arXiv v1 (26 May 2009, the only version), Thm 18.1 / Prop. 18.2 = introduction Thm 1.4 / Props 1.5–1.6 in the same file. XIX cites the latter; XVI.C cites "Theorem 18.1(a) in the preprint".
- XIX's §21 numbers are inferred from XXIII's cross-references (Lemma 21.2, (21.4), Prop. 21.3), not from compiling the 34k-line TeX. The inferred mapping is Lemma 21.2 = `inner:rectangle`, (21.4) = `inner:ends`, Prop. 21.3 = `inner:strings`.

### 2.2 What each source makes explicit

| Item | Closest exact statement | Where | First public | Status |
|---|---|---|---|---|
| Split support of inner discrete spectrum, MW(ρ,k) | BR Thm 18.1, Prop. 18.2(a–c); Badulescu §5 | [0905.4143 p.44](https://arxiv.org/pdf/0905.4143#page=44); [0704.2920](https://arxiv.org/abs/0704.2920) | 2009-05-26; 2007-04-23 | established |
| Local compatibility s \| b or s \| k | Badulescu Prop. 3.6(a–c), Lemma 3.7; BR Prop. 15.3 | [0704.2920 p.18](https://arxiv.org/pdf/0704.2920#page=18); [0905.4143 p.39](https://arxiv.org/pdf/0905.4143#page=39) | 2007; 2009 | established |
| Minimal Speh length | BR Prop. 18.2(a) (existence of k_ρ \| d); explicit lcm formula in XIX (21.5)/`inner:minimum`, Prop. 21.3 | XIX TeX L12255–12351 | 2026-12-31 (XIX) | BR established; XIX unrefereed |
| Inner residual as segments of length k_ρ | Grbac–Grobner, Franke-filtration JL (segment decomposition, length k_ρ) | [arXiv:2602.23936](https://arxiv.org/abs/2602.23936) §§ on segments for G′_n | 2026-02-27 | preprint; support only, no parameters |
| Representation-level changed transfer | Badulescu (3.9) (and (3.8)); (3.10) has swapped multiplicities | [0704.2920 p.20](https://arxiv.org/pdf/0704.2920#page=20) | 2007 | established; (3.10) misprint re-verified here for d=s=k=3, p=b=1: it prints 2 factors of inner rank 1 where the target has inner rank 1 |
| Parameter form: rearrangement of Deligne blocks | XIX Lemma 21.2 with (21.2) and endpoint permutation (21.4); XXIII restates the rule with the example a=1, e=r=3 ⇒ ρ[3] | XIX L12163–12239; XXIII L26813–26907 | 2026-12-31 | unrefereed; agrees with notes' (6) |
| LLC for inner forms used to read N | Cohen, Def. 3.2, Thm 4.6; ABPS §2 | [CJM 70(3) 2018](https://doi.org/10.4153/CJM-2017-017-5) (preprint June 2016; arXiv id not verified); [1305.2638](https://arxiv.org/abs/1305.2638) | 2016; 2013 | established |
| Qualitative change in ranks of N^j | XIX Prop. 21.5: p_v ∈ closure of O_{p′_v}; hence rank N^j ≤ rank N′^j for all j, with pole comparison | XIX L12407–12522 | 2026-12-31 | unrefereed |
| Quantitative change | notes' (7a) J(N′)−J(N) = k Σ p r(s−r) and (7b) per-power ranks | inner-gl-speh §3.3 | 2026-12-30 (notes) | new in print as far as located, but a one-line consequence of (6): for each y, s blocks of length b become r of length U and s−r of length L |
| Quaternion example (trivial rep of D^×: 1⊕ν vs ν^{1/2}⊠S₂) | XIX Example 21.6 (with L-factor pole count) | XIX L12524–12545 | 2026-12-31 | unrefereed; classical content (JL of trivial = St) |

**Finding.** Everything in Audit 1 except (7a)/(7b) is explicit in published work or in XIX/XXIII. (7a)/(7b) are immediate. Neither XIX nor XXIII constructs a global Galois object carrying p′_v. I grepped all 39 paper.tex files of the series at the pin for Badulescu/Kummer/Soulé/Hain/mixed Tate. Only XIX and XXIII treat inner Speh strings, and their global side is the semisimple "placed" string (21.6).

## 3. Audit 2: is the three-case scalar criterion known or immediate?

**Not located as a statement.** I searched Badulescu, BR, XIX, XXIII, Grbac–Grobner, Cohen and Grobner–Raghuram. I also searched the wider literature for Galois realization of non-base-point inner parameters (§8). It is, however, a **two-paragraph corollary** of (3.9)/(21.2) and Clebsch–Gordan.

**Shortest deduction.**

*Setup.*
- A geometric T with T^ss = ⊕ε^j has WD_v(T), for v ∤ ℓ, equal to a subdivision of the k ordered Tate slots into contiguous chains of lengths l_i. This is because the Frobenius eigenvalues q^{−j} are distinct and N raises the index by one.
- Tensoring τ⊠S_b with a chain of length l gives the lengths b+l−1, b+l−3, …, |b−l|+1 on the same τ with the chain's center (Clebsch–Gordan).
- The target (6) has all lengths divisible by s, because relevance is checked blockwise.

*Necessity.*
- If some l ≥ 2 and some block has b ≥ 2, the Clebsch–Gordan list contains two lengths differing by 2. So s ≤ 2 for that block, or b = 1.
- If s = 2, every l has parity opposite to b.
- On the κ-multiplicity space of any inertia orbit, where p and hence s are constant, the longest target block is b_max for an unchanged orbit, b_max + 1 for s = 2 with b odd (by (6)), and s for b = 1.
- The longest tensor block is b_max + l_max − 1.
- Equating maxima forces l_max = 1 (all unchanged), l_max = 2 (s = 2, all b odd), or all l = s (s ≥ 3, all b = 1).
- A wholly unchanged orbit coexisting with l_max > 1 is impossible by the same maximum.

*Sufficiency.*
- For s = 2, b = 2q+1: S_b ⊗ S₂ = S_{b+1} ⊕ S_{b−1}, which is (6) with r = s−r = 1 and the same center 2y.
- For b = 1: S₁ ⊗ S_s = S_s, which is (6) with q = 0, r = 1.

**Repeated inertia types.** The note's orbit argument is correct. It uses p constant on an inertia orbit (Clifford theory; multiplicity-one of κ in an irreducible Weil representation) and compares *maxima of actual direct sums*. So no cancellation between summands sharing κ can evade it. I also checked the mixed case: d_v = 2 with an unchanged even-b block and a changed odd-b block at one place is excluded. This is exactly the case the non-scalar note's §4 then handles.

**Independent replay** (Python, exact rationals, outside the repository). It enumerates seeds of 1–3 blocks with:
- labelled Weil types, including repeated labels with the same p;
- p ∈ {1,2,3,4}, b ≤ 4, centers in {0, ½};
- d_v ∈ {2,3,4,6}, k ≤ 6.

For each seed it compares the full multiset of (type, length, center) of R₀ ⊗ T, for **every** composition of k, against (6). Result: no disagreement in 115,325 cases (§9). The repository's own JS check compares partitions only, with one s per place and no types or centers. The replay is therefore strictly stronger on repeated types and centers.

**Verdict on item 2:** explicit prior result, none located. Unstated but immediate corollary: yes. It belongs in a remark or appendix, not as a theorem of a paper.

## 4. Audit 3: is simultaneous global realization standard mixed Tate theory?

**Yes, with one two-line addition.**

| Input | Exact statement | Source |
|---|---|---|
| Vanishing of higher obstructions | H²(G_{F,S}, ℚ_ℓ(n)) = 0 for n ≥ 2 | Soulé, Invent. Math. 55 (1979), Thm 5 (rational); ℓ = 2 by Rognes–Weibel, as cited by HM §1 |
| Freeness, motivic | Ext² = 0 in MT(O_S) (Prop. 1.9); u^gr_ω free (Prop. 2.3); MT(O_S) ≃ graded u^gr-modules (Prop. 2.2(ii)) | Deligne–Goncharov, [math/0302267](https://arxiv.org/abs/math/0302267), ASENS 38 (2005); first public 2003-02 |
| Unramified outside S | M ∈ MT(O_v) ⇔ M_ℓ unramified at v (Prop. 1.7), via Lemma 1.8 | DG §1.7–1.8 |
| Crystalline above ℓ | DG explicitly excludes the crystalline aspect (§1.6: "aspect cristallin exclus"). The gap is filled by Chatzistamatiou–Ünver Thm 2.2.3: the p-adic realization of M ∈ MT(E) at x \| p is crystalline iff M is unramified at x | DG; [CU, arXiv:1110.0923](https://arxiv.org/abs/1110.0923) v1 (2011-10-05, only version, no journal ref on arXiv) |
| Semistable above ℓ, for any mixed Tate local representation | Every p-adic representation of G_K with an even weight filtration and Tate graded pieces is semistable (Prop. 1.3.8, via Nekovář 1993 Prop. 1.28). For the Kummer class of q ∈ K^×: φ(e_i) = p^{−i}e_i, N e₀ = −ν_K(q) e₁ (Ex. 1.3.13) | [CU p.12–13](https://arxiv.org/pdf/1110.0923#page=12) |
| Freeness, ℓ-adic crystalline | MTM_ℓ(O_{F,S}) for S ∌ [ℓ]: modules unramified outside S ∪ [ℓ], crystalline at [ℓ] ∖ S. Gr^W k_{F,S} is free, with H¹ = ⊕_n H¹_f(G_{F,S}, ℚ_ℓ(n)) ⊗ ℚ_ℓ(−n), in degree 1 equal to O_{F,S}^× ⊗ ℚ_ℓ (Prop. 9.6; exactness of H¹_f on crystalline sequences via BK Cor. 3.8.4) | Hain–Matsumoto, [math/0006158](https://arxiv.org/abs/math/0006158) v2 §9.4, Prop. 9.6; Compositio 139 (2003); first public 2000-06 |
| Local finite parts | H¹_f(K, ℚ_ℓ(1)) = units; H¹_f = H¹ for n ≥ 2 | Bloch–Kato, Grothendieck Festschrift I, Ex. 3.9 (p. 359), Cor. 3.8.4 |

**Shortest deduction of the note's §3.**
1. Let S₀ be the finite nonsplit places where some cut is prescribed; ℓ ∉ S₀ by hypothesis.
2. Choose a_j ∈ O_{S₀}^× ⊗ ℚ with v(a_j) ≠ 0 exactly at the v ∈ S₀ where arrow j → j+1 is prescribed. This is possible because the class group is finite.
3. On V = ⊕_{j<k} ℚ_ℓ(j), let the degree-one generators of Gr^W k_{F,S₀} act by the adjacent maps (pairing with κ(a_j)), and the higher generators act by 0.
4. By HM Prop. 9.6 this is a representation (freeness). After a G_m-splitting it is an object T of MTM_ℓ(O_{F,S₀}): unramified outside S₀ ∪ [ℓ], crystalline above ℓ, with adjacent extension classes κ(a_j).
5. At v ∈ S₀: inertia acts unipotently through t_ℓ, and N: gr_j → gr_{j+1} only (the argument of DG Lemma 1.8: Hom_{G_v}(ℚ_ℓ(j+1), ℚ_ℓ(j+r−1)) = 0 for r > 2). Its (j, j+1) entry is v(a_j) up to a unit (Kummer / Tate curve). Since the Frobenius eigenvalues are distinct, the WD isomorphism class is exactly the prescribed cut pattern.

**What controls what.**
- *Higher extensions:* only through Soulé's H² = 0 (freeness). They are otherwise irrelevant to local N at v ∤ ℓ, because N has only adjacent entries.
- *Ramification outside the chosen set:* none, by construction (S₀ ∪ [ℓ]).
- *Crystallinity above ℓ:* HM's constraint P. The note's direct proof (dim H¹_f(K,V) = (m−1)[K:ℚ_ℓ] equals the codimension-one preimage of the unit classes) is correct; I rechecked the dimension count, duality and Euler characteristic.

**Arbitrary strings vs prescribed local monodromy.** HM/DG give arbitrary iterated extensions, i.e. existence of strings with prescribed adjacent classes. Prescribing local monodromy needs only step 5. No published statement of step 5 in exactly this form was located, but it is the standard Kummer/Tate-curve computation combined with DG Lemma 1.8.

**Where mixed Tate freeness is genuinely needed.** Suppose every changed nonsplit place uses the same step s. Then the explicit T = ⊕_{y<k/s} Sym^{s−1}(E_a)(sy), with one Kummer element a, already works, and no H² is needed. Compare PGL-FULL-CLOSURE Cor. 8.5 for s = k. Freeness is needed only when different places need different steps. Example: s = 2 at v₁ and s = 3 at v₂ with k = 6 need arrow sets {0,2,4} and {0,1,3,4}. That is the only point where the scalar global theorem exceeds the symmetric-power construction, and it is a corollary of HM.

**Verdict on item 3:** standard. The note's §3 should cite HM Prop. 9.6 and DG Lemma 1.8, not present its induction as new.

### 4.1 Dropping the hypothesis that D splits above ℓ

**Answer: yes, provided the seed has full local compatibility at every v | ℓ**, i.e. ι WD(D_pst(R₀|G_v))^{F-ss} ≃ rec(A_v) including N. This is a **deduction from existing theory** (Chatzistamatiou–Ünver plus Fontaine's ⊗-functor WD), **not a new technique**. The odd-ℓ restriction is kept, as in the note.

*Local structure of T at v | ℓ (necessity and sufficiency).*
1. T is a global extension of Tate twists, so T|G_{F_v} lies in CU's category MTG_K (Def. 1.3.7). By CU Prop. 1.3.8 it is semistable. This needs no crystalline choice and no Bloch–Kato computation.
2. On D_st(T), the linearized φ^{f} has eigenvalue q_v^{−j} on slot j, so the eigenvalues are distinct. Nφ = pφN forces N to map slot j to slot j+1 only; this is the same adjacency as at v ∤ ℓ.
3. Exactness of D_st means the (j, j+1) entry is the N of the adjacent two-dimensional subquotient, which is the Kummer class of a_j at v. By CU Ex. 1.3.13, that N is −ν_v(a_j) ≠ 0 iff ν_v(a_j) ≠ 0.
4. Hence WD_v(T) is F-semisimple and is exactly a contiguous cut pattern, as at finite places v ∤ ℓ. It is crystalline iff every adjacent valuation at v vanishes.

*Tensor step.*
- R₀ is potentially semistable at v and T is semistable, so D_pst is a ⊗-functor compatible with φ, N and the Weil action, and WD(R₀ ⊗ T) = WD(R₀) ⊗ WD(T).
- Frobenius semisimplification commutes with ⊗: the semisimple part of Φ_A ⊗ Φ_B is (Φ_A)_s ⊗ (Φ_B)_s.
- With the seed's full compatibility at v, the purely local analysis of the scalar note §§1–2 (formula (6) and Clebsch–Gordan) applies verbatim at v | ℓ. The three-case criterion therefore extends to nonsplit places above ℓ.

*Global existence.*
- Let S₀ be the finite places (now possibly above ℓ) where cuts are prescribed, and choose a_j ∈ O_{S₀}^× ⊗ ℚ with the prescribed support (class group finite).
- Realize the adjacent data with HM Thm 7.2 (S ⊇ [ℓ], free weighted completion, no crystalline constraint) or with the note's Soulé induction. Either way T is unramified outside S₀ ∪ [ℓ].
- T is semistable at every v | ℓ by CU 1.3.8, hence de Rham, hence geometric. It is crystalline at each v | ℓ where all ν_v(a_j) = 0 (step 4). This includes the split places above ℓ, where the target requires N = 0.
- The HM §9.4 constraint and the note's Bloch–Kato crystallinity computation both become unnecessary. If ℓ ∉ S₀, the motivic route MT(O_{S₀}) also works: DG Props 1.9 and 2.3 give existence, and CU Thm 2.2.3 gives crystallinity.

*What is not removed.*
- The burden moves to the seed hypothesis. Full WD comparison at a *nonsplit* v | ℓ is needed exactly where A_v may be ramified. It is unconditional only in known cases, such as Saito's theorem for modular forms and the BLGGT/Caraiani-type comparisons in the polarized case. It remains a named input otherwise.
- For the D₄ all-degree seed, 3 is split, so nothing changes there.
- The non-scalar constructions (Ad⁰-corrections) are *not* mixed Tate. CU 1.3.8 does not apply to them, and their behaviour at a nonsplit v | ℓ would need a separate semistability argument (e.g. Nekovář's Prop. 1.28 gluing with a Hodge-weight check). That is not claimed here.

## 5. Audit 4: the non-scalar result with one fixed seed and unbounded degree

### 5.1 What existing theorems give

| Step | Existing theorem | Added by our notes? |
|---|---|---|
| Residual D₄ representation, local lifts, lifting problem | Snowden, [0905.4266](https://arxiv.org/abs/0905.4266) Thm 7.2.1 | choice of data only |
| Modularity of R₀ | Khare–Wintenberger; Hu–Paškūnas [1803.07451](https://arxiv.org/abs/1803.07451) Thm 4.7 (or Kisin; the audit notes the HP-new case is not used) | no |
| Cuspidal π′_k on GL₂(D) for every k with full index k at 5, 17 | BR Prop. 15.3(a), 18.2(b) | no |
| Intrinsic target (S_k ⊕ S_k with centers) | Badulescu (3.9) / XIX (21.2) with b = 2, s = k, q = 0, r = 2 | no |
| Scalar impossibility | §3 (Clebsch–Gordan gives (k+1, k−1)) | corollary |
| Existence of a global class at slot 2 with prescribed local classes | Greenberg–Wiles / Poitou–Tate; needs H¹_f(ℚ, Ad⁰R₀(−1)) = 0 | **yes: verified for this seed** |
| Unobstructed higher slots | needs H²(G_S, Ad⁰R₀(2j)) = 0 for all j ≥ 2 | **yes: all j at once via ω² = 1 mod 3** |
| Local Jordan type (k,k) | N = xI + E₀₁ + u²x²E₁₀, u = (ζ_k−1)/(ζ_k+1), so N^k = 0 because ((1+u)/(1−u))^k = 1 | **yes, elementary**; re-checked numerically here for k = 3,…,10 (ranks 2k−2, 2k−4, …, 0; exactly two blocks of length k) |
| Crystallinity at 3 of all slots | BK Cor. 3.8.4 exactness and H¹ = H¹_f for positive twists | routine |

### 5.2 The first genuinely additional argument

The every-twist vanishing H²(G_{ℚ,S}, Ad⁰R₀(2j)) = 0, j ≥ 2. For R₀ modular of weight two, Ad⁰R₀ is a weight-0 constituent of H²(Y)(1) for a product Y of modular curves (after a finite twist). So Ad⁰R₀(2j) = H²(Y)(1+2j) up to that twist, and the statement is **Jannsen's Conjecture 1** (H²(G_S, H^i(X̄)(n)) = 0 for i+1 < n) in exactly the range j ≥ 2. See Jannsen, MSRI Publ. 16 (1989), 315–360, as recalled by Kahn (J. Number Theory 2003) and Bars, [math/0703882](https://arxiv.org/abs/math/0703882).

- "All but finitely many j" would follow from weak Leopoldt for the cyclotomic ℤ₃-tower of Ad⁰R₀ (Schneider's equivalence, as recalled by Bars). I did not determine whether weak Leopoldt is known for this adjoint. This is the **main open prior-art check** for a non-scalar paper.
- The notes' residual argument covers every j uniformly and is short. The ingredients: Ad⁰ R̄ = η₁ ⊕ η₂ ⊕ η₃ and ω of order 2, so all residual Tate duals are the same module M₁; an explicit 4 → 4 localization isomorphism at 3; and characteristic-zero local H⁰ checks at 2, 5, 17.
- I re-derived the integral passage (torsion-freeness from H⁰(M̄) = 0, then Nakayama) and the Poitou–Tate step. They are correct as stated in the audit.

### 5.3 Does it make a better paper?

Better than the scalar paper: yes. It proves that a global realization exists in unbounded division degree exactly where the scalar mechanism provably fails.

Still narrow:
- one seed;
- two ramified places;
- coefficients growing with k;
- no uniqueness or canonical source;
- the mixed-quaternion §4 and elliptic §2 families of the non-scalar note are conditional or low-degree variants.

I did not re-audit the level-465 §4 construction that the all-degree note imports. I relied on the existing all-degree audit for it, which is the same source family.

**Recommendation.** If pursued, state it as: *a Jannsen-type every-twist vanishing for one explicit adjoint, with an application to global realization of intrinsic inner Speh monodromy*. Put the scalar criterion and the mixed Tate realization in a preliminary section with the citations of §§3–4.

## 6. Audit 5: the same mechanism elsewhere (brief)

| Setting | Closest located work | Same mechanism? |
|---|---|---|
| Unitary Arthur strings (U(3) Rogawski non-tempered) | Bellaïche–Chenevier, [math/0212282](https://arxiv.org/abs/math/0212282), ASENS 37 (2004); Astérisque 324 (2009) | No. They produce nonsplit Bloch–Kato extensions by p-adic deformation of a non-tempered form (families), not by prescribing a non-base-point local L-parameter. |
| Unitary Shimura cohomology, Speh at split places | Boyer, Invent. Math. 177 (2009) [doi](https://doi.org/10.1007/s00222-009-0183-9); K. Liu, [2511.18629](https://arxiv.org/abs/2511.18629) | No. Cohomology gives the semisimple Arthur direction; places where the division algebra ramifies are not the object. |
| GSp₄ CAP (Saito–Kurokawa, Soudry) | Schmidt, "Paramodular forms in CAP representations of GSp(4)" (non-base points); Gan, "The Saito–Kurokawa space of PGSp₄ and its transfer to inner forms" (local L-parameter ρ_τ ⊕ ρ_St of π′_{v₀} differs from the SK one); Brown (Compositio 2007), Skinner–Urban (2006), Sorensen thesis (mod-ℓ/p-adic extensions from congruences) | The **local phenomenon** (non-base-point or inner-form member whose L-parameter differs from φ_ψ) is documented. **Global realization by a prescribed geometric extension: not located.** This is the natural second test case. |
| G₂ cubic unipotent / SL̃₂ lifts | Gan–Gurevich–Savin / Gan–Gurevich (non-tempered A-packets) | Not located. |

## 7. Corrections and cautions for the notes (no edits made)

1. **INNER-SPEH-SCALAR-CRITERION §3.** Present it as a corollary of HM Prop. 9.6 plus DG Lemma 1.8 and Kummer valuations. Keep the Bloch–Kato crystallinity computation as a remark. The claim "the assertion is about the form R₀ ⊗ T" is correctly scoped and should stay.
2. **Cite XIX §21 alongside Badulescu** for (6) and the endpoint rule. XIX (public 2026-12-31) and the note (first commit 2026-12-30) are essentially simultaneous and both unrefereed, so neither is evidence of priority for the other.
3. **(7a)/(7b)** should be labelled an immediate consequence of (6). XIX Prop. 21.5 already gives the inequality direction.
4. **The (3.10) misprint** is confirmed independently here (d = s = k = 3, p = b = 1). XIX and the notes correctly avoid (3.10).
5. **Splitting above ℓ.** The scalar note's hypothesis that D splits at every v | ℓ can be replaced by full seed compatibility at the nonsplit v | ℓ, citing CU Prop. 1.3.8 and Ex. 1.3.13 (§4.1). Keep the odd-ℓ restriction.

## 8. Searches, inaccessible items, failures

**Read in full text:**
- Badulescu 0704.2920 v1 and revised jl12.pdf;
- BR 0905.4143 v1;
- DG math/0302267;
- HM math/0006158 v2;
- Chatzistamatiou–Ünver arXiv:1110.0923 v1 (Prop. 1.3.8, Ex. 1.3.13, Thm 2.2.3);
- Grbac–Grobner 2602.23936 (homepage PDF);
- Grobner–Raghuram "Arithmetic properties of automorphic forms of GL_m over a division algebra" (homepage PDF; no Galois or WD content);
- XIX and XXIII at the pin, plus a keyword scan of all 39 paper.tex files.

**Not read in full:**
- Cohen CJM 2018 (abstract and citations only; arXiv id not verified);
- Jannsen 1989 (statement via Kahn and Bars);
- Soulé 1979 (statement via HM and the note's citation);
- the Compositio version of BR and the Invent. Math. version of Badulescu (numbering inferred via the revised text and BR's citations);
- Schmidt, Gan, Bellaïche–Chenevier and Boyer: abstracts and search snippets only (item 5 was kept brief on purpose).

**Searches with no relevant hit:**
- "non-semisimple Galois representation realizing local Langlands parameter of residual automorphic representation inner form";
- "trivial representation quaternion Steinberg Kummer extension … non-tempered";
- "Saito–Kurokawa non-base-point … realize local parameter".

**Not attempted:** weak Leopoldt / Iwasawa results for Sym²/Ad⁰ of a weight-two form at p = 3 (Loeffler–Zerbes and others). This is the key check in §5.2.

## 9. Independent controls

- **Scalar criterion replay:** 115,325 admissible (seed, d_v, k) cases. 43,809 admit a matching scalar T. 0 disagreements with the three-case criterion. In every positive case the matching composition is unique and equals the predicted one: all 1, all 2, or all s.
- **Non-scalar local Jordan type:** the numeric check described in §5.1, k = 3,…,10.
- **(3.10) misprint:** hand check (§2.2).
- The scripts live outside the repository (`/home/james/math/jl-monodromy-scratch/`) and are not part of this commit.
