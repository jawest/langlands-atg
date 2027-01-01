# The pure quintic: every transported moving term is one

**Status: conditional proof, independent of any numerical local phase at a reversing place.** The note takes the pinned December manuscripts as hypotheses: openai/math `a2bbc6fd79ca59f967fa6599169d1e688ca75185`, `preprints/The-arithmetic-tensor-curve-December-30-2026/`. Links **X**, **A** and **I** point to line ranges of XXII, XXVI.A and XXI at that commit. Theorem numbers were recomputed from the `[section]` counters.

The note audits the analytic input of [E8-PURE-QUINTIC-THRESHOLD.md](E8-PURE-QUINTIC-THRESHOLD.md), §2 item 2. It uses the reference-ratio method of [E8-MIXED-REAL-CANCELLATION.md](E8-MIXED-REAL-CANCELLATION.md) and [E8-MIXED-NUMERICAL-REFEREE.md](E8-MIXED-NUMERICAL-REFEREE.md), the transport of [E8-ROTATION-PERIOD.md](E8-ROTATION-PERIOD.md), and the local calibration of [E8-CUBIC-TOWERS-REFEREE.md](E8-CUBIC-TOWERS-REFEREE.md). The character calculation of the threshold note is *not* repeated, only reproduced as a finite check. All finite and field facts are checked in [check_e8_quintic_average.py](check_e8_quintic_average.py).

## 0. Verdict

**Proved, conditionally, in a stronger form.** Let q be a full, regular, root-integral, bounded ordinary split-E₈ position over ℚ, with arbitrary finite monodromy. Let v be a normalized column at the reflection i. Then:

1. **Every single moving term is one:** ⟨v, gv⟩ = 1 for each of the 16 elements g ∉ H. In particular the average is exactly 1, so its real part exceeds 2/3.
2. **The column is H-fixed:** tv = v. This is your simplification. It holds even though t swaps the two real places of F and of KF, and it assumes nothing about sectors or vectors being fixed.
3. **x = m_{F(⁵√2)}(q) ≥ 1.** It is even, so x ≥ 2, whenever h = 0.

The proof needs **no** local theorem at a reversing real place. It uses no §35/§36 global formula of A on a mixed polygon, and no Gram theorem. It rests on two facts:

* **(P) Pairing law.** For any two unit-pin inputs, the cross pairing over F equals m_F = 1 and the binary-repeat pairing over KF equals x. This is proved globally from XXII by dividing by **one** rational toral reference with the same whole real parameter (§4).
* **(T) Vector transport.** For *every* g ∈ Gal(L/ℚ), including the 8 moving g outside D₁₀ that act on F, T_g v(a) = v(a^g) (§3).

Neither fact transports an identity. Each identity is applied to the given pair as it stands, and only the vectors are moved.

**Thresholds.** Together with the deck traces of the threshold note (its input 1, which I did not re-derive):

h = m_{ℚ(⁵√2)} = 0 ⟹ M ≥ 10, and h = 0 with R = m_{ℚ(ζ₅)} = 1 ⟹ M ≥ 16.

These are the strongest thresholds these tests justify. The threshold note's two models satisfy **all** of the full-data equations (§6).

The **non-dihedral transport is load-bearing**. With only the dihedral data, there is an explicit 6-dimensional model passing every test, so the bound drops to the trace-only value M ≥ 6. That model fails exactly at t and at the 8 non-dihedral terms.

Nothing here bounds M from above, so **no occurrence over ℚ(⁵√2) is claimed**. The only named extra hypotheses are in §7.

## 1. The fields and the group

Put α = 2^{1/5} ∈ ℝ, L = ℚ(α, ζ₅), K = ℚ(α), B = ℚ(ζ₅), F = ℚ(√5).

X⁵ − 2 is Eisenstein at 2, and the degrees 5 and 4 are coprime, so G = Gal(L/ℚ) has order 20. Label the roots αζ^k by k ∈ 𝔽₅. An element (a, b) acts by ζ ↦ ζ^a and α ↦ αζ^b, hence by k ↦ ak + b. So G = AGL(1,5).

| Object | Description |
|---|---|
| U | the translations |
| H = ⟨t⟩, t = (2,0) | stabilizer of the real root, fixes K |
| i = t² = (−1,0) | complex conjugation in the standard embedding |
| D₁₀ = Gal(L/F) | the elements with a = ±1; F is fixed by D₁₀ because √5 is the quadratic Gauss sum |
| KF = L^{⟨i⟩} | the reflection field F(⁵√2), of signature (2,4) |

Checked facts (script part A, with exact group parts in B):

* Complex conjugation in every embedding of L is a reflection. So both real places of F are **reversing**: each has one real vertex place per color, and the edges above it are complex.
* t fixes K and sends √5 ↦ −√5. Hence t **swaps the two real places of F, and the two real places of KF**.
* The centralizer of i is H. For g ∉ H, gig⁻¹ is a reflection different from i.
* Of the 16 moving g, 8 lie in D₁₀, and 8 act on F by −1.
* G is 2-transitive, so G ∖ H = HσH for the translation σ = (1,1), with every g ∈ HσH written uniquely as h₁σh₂.

**Consequence (exact, for any vector in any unitary representation).** With u = P_H v,

(1/16) Σ_{g∉H} ⟨v, gv⟩ = ⟨u, σu⟩ = (5‖P_G v‖² − ‖P_H v‖²)/4.

So your reduction to one translation holds for **every** v, not only for H-fixed ones. The script checks it exactly in the regular representation.

## 2. The objects

Fix a Galois-stable rational cut Σ and use every place above it. Σ contains:

* ∞, 2 and 5;
* the ramification of q;
* the prime l of the reference field (§4);
* at least one finite place kept regular (X L126317–L126320);
* all model and measure exceptions.

Use the standard character ψ_ℚ∘Tr, self-dual measures and the Chevalley form (X §226.3, L123585–L123600). Use cut measure on L²(E₈(L)\E₈(𝔸_L)) and unit spherical vectors off the cut. Use the Whittaker datum defined from the ℚ-pinning and ψ_ℚ∘Tr_{L/ℚ}. This datum is **Gal(L/ℚ)-invariant**.

Let V be the pinned multiplicity space of q|_L, with M = dim V, and let w be the normalized Whittaker vector. An *input* a for the vertex i consists of:

* a globalizing sector x_a. Finite sectors are neutral (A L39442). At each real place of KF the sector is a real form. Sectors globalize independently and the edge torsor is trivial, because L is totally complex (X L123555–L123573).
* a global chart;
* an open smoothing test f_a on the edge group over the cut.

For the reference-ratio method the input carries one common archimedean part and finite parts chosen separately for each source (§4). The column is

u_i(a) = (1 ⊗ W Π(f_a)) ℓ_{x_a}^*, and v_i(a) = D_{K_i} u_i(a)/√D_L, with D_T = r_T A_T^Σ (A L39143–L39162).

The input is **unit-pin** if each local lower pin equals 1 for the source in question. Pins are defined for open parameters, which include all bounded ones (X L96926–L96945), and they are nonzero on the sum over sectors (X L131192–L131216). So unit-pin inputs exist at every place.

Columns for the other reflections j are defined the same way with K_j.

## 3. (T) Transport by any Galois element

Let g ∈ Gal(L/ℚ) be arbitrary; it may act on F. Define:

* **A_g**, pullback by g⁻¹ on functions on E₈(L)\E₈(𝔸_L). This is unitary for the cut measure, because the cut, ψ_ℚ∘Tr and the Chevalley form are all Galois-invariant.
* **S_g**, the product of local intertwiners π_w → π_{gw}∘g that carry the fixed local Whittaker functionals to each other.

A_g preserves the pinned isotype. Because q comes from ℚ, q|_L is Galois-stable, and the localizations at w and gw correspond (X L528–L560). The pinned members are generic for the invariant datum.

Write A_g = T_g ⊗ S_g on the isotype. Then:

* S_gS_h and S_{gh} are both Whittaker-preserving intertwiners, so they agree by Schur's lemma. Hence g ↦ T_g is a **unitary representation** of G on V, with T_g w = w.
* Transport the whole datum (x, r, γ) of the cut-period model (X L134483–L134506) together with the chart. Then ℓ_{g x}(A_g φ) = ℓ_x(φ), and Π(f^g) = S_g Π(f) S_g^{-1}.
* Hence **T_g v_i(a) = v_{gig⁻¹}(a^g)**. The D-factors of the conjugate fields K_i and K_{gig⁻¹} coincide because q comes from ℚ.
* a^g is again unit-pin. Pins are local and phase-free, since W appears with W^*, and g transports the parameter, the lower Whittaker row and the open cell; the pinned Gauss cell is defined from split data, and the ambiguity is central, hence trivial (E8-ROTATION-PERIOD §2).
* For g ∉ D₁₀, a^g has at the real place ∞₁ the transported sector and test that a had at ∞₂, and vice versa. Nothing here requires x_a or f_a to be fixed.

This is exactly E8-ROTATION-PERIOD §2, with the rotation replaced by any element of Gal(L/ℚ). The only place that note used the rotation was to move **vectors**.

## 4. (P) The pairing law for arbitrary unit-pin pairs

**Claim.** Let a and a′ be unit-pin inputs.

* For distinct reflections i ≠ j (cross polygon over F): v_i(a)^* v_j(a′) = m_F(q) = 1.
* For the same reflection i (binary repeat over KF): v_i(a)^* v_i(a′) = x.

The sectors at real places may differ between a and a′, and between the two real places.

*Proof.* This is E8-MIXED-NUMERICAL-REFEREE §§1–6, with ground ℚ replaced by F or KF, applied to the fixed pair (a, a′).

**The reference b.** Take the rational toral reference of A Lemma 11.3 (L11057–L11081), with λ the real infinitesimal character of q.

* Its Weyl field is the degree-30 subfield of ℚ(μ_l), where l ≡ 31 (mod 60) is unramified in L and in the twin of step 5. This field is totally ramified at l, hence disjoint from both.
* **Real parameter.** b is "λ(z/z̄), inversion on T". The parameter of q at the real place is the unique bounded one with those labels (A Lemma 33.1, L38831–L38832). So b and q have the **same whole real map**, and therefore the same parameters at both real places of F and of KF, and at every complex place.
* **Counts.** A Lemma 11.2 (L10984–L11056) gives b a unique exterior, trivial centralizer, and pinned count and mass one "after finite extension retaining the Weyl image". That covers F, KF, K_j and L, **including the non-totally-real KF and L**.
* For q: F is totally real, so m_F(q) = 1 by A Prop 33.4 (L38909–L38923). Uniqueness and trivial symmetry for q|_T on every field come from A Lemma 33.2 (L38849–L38872).

**Step 1: one ground term.** Apply X Prop 246.7 (L130848–L130968) on each ground, after the selection of X Prop 246.4 (L130488–L130620).

* The polygon hypotheses hold: E₈ is split over L, and the edge action is free and transitive for the cross polygon over F and the repeat over KF (X L123508–L123527).
* The selection output is the entire exterior of x|_L together with its archimedean orbit, indexed by the infinite places of L (X L130550–L130556, L128603–L128605).
* Marking one and the unique descent leave one ground term, with coefficient B_D = m (X Cor 221.4). The merged orbit is X Lemma 246.6 (L130769–L130789).
* The auxiliary character is ω_C = (η∘ρ)|_C, with trivial average, as in the numerical referee §3.2.
* Real walls with reversing orientation are part of the transfer at infinity (X L129215–L129238, Thm 240.1 at L128676).

**Step 2: the left side is the pairing.** Use the finite-fibre representative of f_a^* P_Wh f_{a′} at each finite cut place. This exists by X Lemma 245.4, second assertion (L130095–L130111), because the ideal at the infinitesimal parameter has finite codimension (A L39306–L39323). At infinity use one regular representative of the smoothing matrix on the pinned member, zero on the other members of the finite list (first assertion). Global periods expand place by place (X L130171–L130177). The lists are uniform in level (X L130949–L130968), and for a full position they are contained in one tuple's packets. The selected contraction is exactly I_x(a, a′) = u(a)^*u(a′).

**Step 3: the quotient.** For both sources use **identical** archimedean data for the pair: sector pair, tests, representative, regular polygon input, central bump and gauged output. The joint real response is then the same for q and b. The reference is a single line, so X Lemma 254.1 (L134672–L134680) and Thm 254.2 (L134744–L134760) give

I_b(a, a′) = \overline{w_0^*u_b(a)}\, w_0^*u_b(a′)/‖w_0‖² ≠ 0.

So the common real factor is **nonzero** and cancels, **phase included**. As in the numerical referee (1), what remains is

[I] = m_ground(q) · [U]/[r_ground] · ∏_{v finite} [R_v].

**Step 4: finite places.** At each finite v of the ground:

* the pair has unit pins, so R_v(x) = α_v(x);
* C_v = α_v U_v r-ratio is a constant of the **labelled** local polygon for zero monodromy (A Prop 35.4 local assertion, L39381–L39398, realized on a totally real polygon by A Lemma 35.3);
* so [C_v] = 1, including its phase.

This covers every pair type, including the two D₁₀-classes of ordered pairs (ij = σ^{±1} and σ^{±2}), which give different labelled polygons. A transported pair (a, a^g) has at v the test a_v for i and the transport of a_{g⁻¹v} for j. Both are unit-pin for their own parameters, so nothing else is needed. The required upper fibres are, for each source separately, the fibres at λ(x_{L,w}) for w | v. No fibre is compared across sources or places. Substituting gives I_q = m_ground(q) D_L(q)/(D_{K_i}D_{K_j})(q), whose normalized form is the claim.

**Step 5: arbitrary monodromy.** Let S_N be the places of F with nonzero Deligne action. This set is Galois-stable, since q comes from ℚ. By A Lemma 35.3 (L39345–L39378), choose a **totally real** D₁₀-extension L⁺/F with split infinite places, whose labelled local maps at S_N agree with those of L/F up to conjugacy; conjugation is a left relabelling of edges. Then choose l so that the reference is disjoint from L⁺ as well.

On L⁺, q|_F has count one on all four fields (A Prop 33.4), and so does b. The single-line calculation (A L39426–L39470), allowed there because infinity splits, gives ∏_{twin cut}[C_v] = 1. Off S_N the ratios are one (step 4, or split places), so ∏_{v∈S_N}[C_v] = 1.

Transport the exceptional regular tests of the pair to the twin; identical labelled inputs give identical values by X Lemma 246.5 (L130722–L130762). For the repeat use L⁺/K_i⁺, which matches L/KF above S_N. This avoids the specialization route (N3) entirely. ∎

## 5. Consequences

1. **x ≥ 1.** The cross value v_i^*v_j = 1 forces v_i ≠ 0, and ‖v_i‖² = x. If x = 0, the repeat's single coefficient is zero and so ‖v_i‖² = 0, which is a contradiction. If in addition h = 0, the traces make x even, so x ≥ 2 (threshold note §3).
2. **tv = v, your simplification.** tv = T_t v(a) = v_i(a^t) by (T), since t normalizes ⟨i⟩. By (P) for the repeat, ⟨v, tv⟩ = x = ‖v‖² = ‖tv‖². Hence ‖v − tv‖² = 0. **So v ∈ V^H and u = v.** The two inputs a and a^t generally have different sectors at each real place of KF. That is allowed because X 246.7 holds for each sector pair separately, and the reference shares the data.
3. **Every moving term.** For g ∉ H, (T) gives gv = v_j(a^g) with j = gig⁻¹ ≠ i, and (P) gives ⟨v, gv⟩ = 1. This uses 16 cross pairs, 8 of them non-dihedral. Alternatively, items 2 and 1 give ⟨u, σu⟩ = ⟨v, σv⟩ = 1 with a **single dihedral** cross pair. Both routes agree, as they must by the double-coset identity.

So **Re avg = avg = 1 > 2/3**. The averaging of all transported inputs and the simplification are both available, and neither needs an assumption that a vector or sector is fixed.

## 6. Thresholds and their sharpness (script parts C, D)

Write V = n₀·𝟏 + c(χ + χ³) + n₂χ² + m·W. Impose h = 0, R ≡ 1 (mod 4), which comes from the separate space over B, and x ≥ 1. The minimal M under four levels of analytic input:

| Input used | min M | min M with R = 1 |
|---|---:|---:|
| deck traces only | 6 | 6 |
| dihedral data only (i-fixed v, eight dihedral terms = 1) | 6 | 6 |
| Re avg > 2/3 (threshold note) | 10 | 16 |
| full data of §5 (v ∈ V^H, every moving term = 1) | 10 | 16 |

With full data the column splits as ‖P_G v‖² = (x+4)/5 and (p−1)(x−1)/p in the W-part. This is feasible iff (x+4)/5 ≥ x²/M, with equality required when n₀ = 1.

* **The rows (M, x, R) = (10, 2, 5) and (16, 4, 1)** of the threshold note satisfy **every** full-data equation: x on H, 1 on all 16 moving g, and w^*v = x. So 10/16 is the strongest threshold these tests can justify.
* **The dihedral-only model** V = 𝟏 + χ² + W (M = 6, x = 2, R = 1) passes all dihedral tests. It gives ⟨v, tv⟩ = 14/15 ≠ 2 and ⟨v, gv⟩ = −1/15 ≠ 1 at the eight non-dihedral g. Without the non-dihedral part of (T)+(P), the analytic input adds **nothing** to the trace bound.

## 7. What is assumed, and what is not claimed

**Hypotheses.**

* *Manuscripts:* the statements cited in §§3–4, taken as stated.
* *Deck traces:* A Lemma 11.1 (L10940–L10981), with the Whittaker-preserving intertwiners of §3. This is input 1 of the threshold note, used only in §6, not in the proof of (P)/(T).
* *No extra hypothesis* beyond these is used for the average. In particular I do **not** use a local phase theorem at a reversing real place, an odd split-infinity or Gram proposition of A, the density/specialization Lemma A 35.2, or any equality of global selectors.

**Residual risks** (points where the deduction leans on an application of a cited statement rather than its literal wording):

1. **R_v is local.** It must depend only on the labelled local data listed in §4 step 4. This is the same point as in the cubic-towers reports.
2. **The reference's "same whole real map"** rests on the uniqueness clause of A Lemma 33.1 for q and on the conjugacy of lifts in A Lemma 11.3 for b.
3. **Whittaker-preserving intertwiners** must exist at every cut place for every g. This uses Galois-invariance of the ℚ-Whittaker datum.

**Not claimed.** No upper bound on M, hence **no occurrence** over ℚ(⁵√2). No multiplicity one. Nothing for p ≢ 1 (mod 4) or for other fields.

## 8. Reproduce

```
python3 -I research/reductive-reciprocity/check_e8_quintic_average.py
```

The script asserts:

* the AGL(1,5) structure, the reflection at each real place, the signature (2,4) of KF, and that t swaps its real places (floating-point embeddings);
* exactly: the double-coset identity in the regular representation; the −1/4 translation ratio of the H-fixed W-vector; the table of §6, including the failure of the dihedral-only model at t and at the 8 non-dihedral terms.

It checks no analytic identity.
