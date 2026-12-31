# Referee audit of GSP4-FULL-CLOSURE.md §§1–6 (at 447bb09)

**What was audited.** [GSP4-FULL-CLOSURE.md](GSP4-FULL-CLOSURE.md) at `447bb09f` (branch `review/neon-gsp4-full-closure`), §§1–6, against [COMPLETION-CRITERIA.md](COMPLETION-CRITERIA.md) and the reviewed precedent [PGL-FULL-CLOSURE.md](PGL-FULL-CLOSURE.md). The requested focus areas were:
- the full graded WD classification on the **original** Siegel, Klingen and Borel inductions (Lemma 3.9, with Lemmas 3.7, 3.8 and 3.10);
- the actual pinned `Gs.IsAutomorphic` hypotheses (`agree`, `exact`);
- the nonsemisimple attachment (B3);
- the parameter normalization;
- missing cases with nonsquare multipliers and wild inertia.

**Not re-audited.** Stabilization Gate G1 ([GT19] dependence) and §§7–13.

**Sources read in the original.**
- Roberts–Schmidt, *Local newforms for GSp(4)* (monograph, 27 June 2007 version): Table A.1 (classification), Table A.7 (L-parameters), and the composition tables (2.9)–(2.11) in §2.2.
- Gan–Takeda [GT11].
- The pinned `constantterm/gln` statement files at `9924a35`, read from the local audit clone:
  - `Results/AllFields/NonSemisimple/Statement.lean`;
  - `Results/AllFields/WeilDeligne/Statement.lean`;
  - `Results/AllFields/Transfers/Statement.lean`;
  - the `WeilDeligne` structure in `Challenge.lean`, used only for its definition.

**Table numbering.** The 2007 monograph numbers the relevant tables A.1, A.7 and (2.9)–(2.11). The request cites "Tables 2.2 and 3.1", which presumably belong to another edition's numbering. The content checked is the classification of Borel/Siegel/Klingen constituents and their L-parameters. I could not confirm the request's numbering.

**Reproducible check.** Run `python3 -I checks/check_gsp4_lemma39_referee.py` (pure Python, exact arithmetic, about 3 s). It re-derives Lemma 3.9 from Roberts–Schmidt's tables, independently of the dossier's case analysis (§3 below). The dossier's own `checks/check_gsp4_full_closure.py` also passes (8/8 suites).

## 0. Verdict

The mathematics of §§1–6 survives the audit. **I found no missing case with nonsquare multipliers or wild inertia, and no gap in the proof of (A), (B1)–(B3) or Lemmas 3.1–3.11.** There is one statement error and several citation or wording defects. Each is minor and is fixed in the companion commit to the dossier on this branch.

| Item | Verdict | Fix |
|---|---|---|
| §1.1 root datum and normalizations; (1.1), (1.2), Lemma 3.1, (D-iii) C-group | **PASS** | — |
| §1.2 seven classes (Lemma 3.2) | **PASS with correction** | Class V centralizer: SL₂, not PGL₂, when χ₀² = μ (connected either way) |
| §1.2 eleven Arthur-eligibility loci (Lemma 3.5) | **PASS with wording fix** | the non-Arthur bullet must say ξ ≠ 1 is a quadratic self-twist of U |
| §1.3 algebraicity, (1.3), ordinary packets | **PASS** | — |
| (A1) | **PASS** | — |
| (A2) occurrence of the non-tempered Langlands quotient | **FAIL (statement)** | add the cuspidal SK base case (§2.1) |
| (A3) all-place compatibility, including nonsquare multipliers and real conjugation | **PASS** | — |
| (B1), (B2) | **PASS** | — |
| (B3)(1)–(3) nonsemisimple attachment, nonemptiness, exact equivalence | **PASS** | — |
| (B3)(4) / §6.2(4) CAP overlap | **PASS with wording fix** | "monodromy ranks match" → "finite F-ss WD classes match" |
| §2 pinned interface table | **PARTIAL** | `agree` is misdescribed; four line anchors are wrong (§1) |
| Lemmas 3.3, 3.4, 3.6, 3.7, 3.8 | **PASS** | — |
| Lemma 3.9 (original-Levi graded WD theorem) | **PASS** (independently re-derived) | state that the flag comes from a self-dual composition series via `series`/`exact`. The hypothesis is essential (§3) |
| Lemma 3.10 | **PASS** at finite places against RS. Real-place K-type arguments checked arithmetically, not re-derived | — |
| Lemma 3.11 | **PASS with citation fix** | cite `agree` (L56) with its real hypothesis plus `Place.IsCompatible.semisimple` for ρ^ss, or cite `Place.IsCompatible.pure` directly |
| §4, §5.1–5.2 | **PASS** (multiplicities conditional on [GT19] exactly as marked) | — |
| §5.3, §5.4 | **PASS by reference** to earlier reviewed notes (not re-audited) | — |
| §6.1, §6.2 | **PASS with the fixes above** | — |

**Contract position.** Unchanged by this audit. The Full meter stays unflipped, for the dossier's own reason (Gate G1), and Lean is not counted.

## 1. The pinned clauses, read in the original

`Gs.IsAutomorphic` (NonSemisimple/Statement.lean) is applied to `spin∘ρ` with r = 4. It needs `Geometric ρ`, `Isobaric rec ψ .univ` and `Matching ι ρ ψ` (L75–76). Here ψ is supplied by `Field.GeometricRepresentations`.

- **`agree` (L56, not L55).** Exact statement:

  `IsSemisimple ρ ∨ (∃ w : ℤ, Isobaric rec ψ {-w/2, -(w+1)/2}) → IsFamilyOfRep ι ρ ψ ψ`.

  The hypothesis is that **every isobaric summand has real exponent in {−w/2, −(w+1)/2}**: constituent weights in {w, w+1}, not a single weight. The conclusion is that WD_v(ρ) F-semisimplifies to ψ.fin v at every finite v. The archimedean clause is tautological.
  - The dossier's use (single weight w, so all exponents equal −w/2) is a valid special case.
  - To compare with WD_v(ρ^ss), one must add `Place.IsCompatible.semisimple` (WeilDeligne L96) for ρ^ss. Alternatively, `Place.IsCompatible.pure` (L97) gives the same conclusion directly for pure, possibly nonsemisimple, ρ.
  - **New information:** `agree` also covers ρ^ss of Classes IVa/VI with weights {w, w+1} (w_μ = 2w+1 odd). There it forbids new monodromy outright, consistent with weight–monodromy and with Lemma 3.9.
- **`exact` (L50–52, not L49–52).** Given *any* `HasPieces e ρ τ`, i.e. a block upper-triangular Galois decomposition:
  - the pieces are geometric;
  - `Filtered e V U`: there is some X that simultaneously block-triangularizes V.N and V.ρ, with diagonal blocks WD_v(τ_i);
  - the local components of the isobaric matches of the pieces sum to ψ.fin v.

  This is a **GL-filtration statement**. It does not by itself say the WD flag is isotropic. `series` (L48–49) supplies a composition series with irreducible, pure, compatible pieces.
- **`monodromy` (L53–55).** Ranks of N^k can only increase. Equal ranks hold iff F-ss equals ψ.fin v. The third clause says that if ψ.fin v is the parameter of a **generic** irreducible representation of GL_r(F_v), no new monodromy is possible. That clause is what L55 actually points to. The dossier does not need it.
- **Transfers (Transfers/Statement.lean).**
  - `Signs.squares` is L45–49 (the dossier cites L43–49): any n, cuspidal π, **arbitrary** Hecke η, e-symmetric J with multiplier det μ. This is as the dossier says.
  - `Local` is L76–93 (the dossier cites L71–85): `pair` (sum and tensor), `contragredient`, `twist` and `subquotient` carry no semisimplicity hypothesis; `composite` requires ℓ ∤ v or semisimple ρ. Not used by the dossier.
- **`Place.IsCompatible` (L93–109).** `sign` gives ρ(c) ~ ψ.inf(j)·diag(i^{−p_i−q_i}) for every geometric ρ. This justifies the multi-weight Lemma 3.3(3).
- **`WeilDeligne.rel` (Challenge.lean L31914).** The pinned relation is ρ(w)·N = q^{deg w}·N·ρ(w), with deg Φ = −1 for geometric Frobenius. It agrees with the dossier's rNr⁻¹ = |u|N, and with the direction of every N_i in RS Table A.7 (arrows ν^{−1/2} → ν^{1/2}). **The normalization passes.** The GSp₄ LLC must be read through the pinned `rec` via Gan–Takeda's spin characterization; the dossier does so implicitly.

## 2. Statement-level corrections

### 2.1 (A2), non-tempered occurrence (FAIL → fixed)

The dossier says π_ρ^LQ occurs "in L²_res precisely in the CAP/residual base cases of (C1), and outside L² otherwise". The SK base member π^ar(∅) *is* the Siegel Langlands quotient. By the dossier's own Theorem 5.2, (5.2), it lies in **L²_cusp** when ε(½, τ₀) = +1 and L(½, τ₀) = 0.

Corrected text: π_ρ^LQ always occurs automorphically:
- in L²_res when the base member is residual (SK with ε = +1 and L(½, τ₀) ≠ 0; HPS; Soudry; principal);
- in L²_cusp for SK with ε(½, τ₀) = +1 and L(½, τ₀) = 0;
- outside L² otherwise (including SK with ε = −1).

### 2.2 Class V centralizer

With χ₀² = μ, the centralizer is Z_{Sp(V)} = μ₂ × SL₂ modulo Δμ₂, which is ≅ SL₂. Equivalently, Z_GSp/Z ≅ {g/a : a² = det g} = SL₂. The table's "PGL₂" is the IVb answer. Only connectedness is used, so nothing downstream changes.

### 2.3 Non-Arthur predicate

"χ₁ ≠ ξε^{±1}" must read "χ₁ ≠ ξε^{±1} for a **nontrivial** quadratic self-twist ξ of U". Otherwise Klingen χ₁ = ε^{±1} data (U ⊕ U(−1) with det U = λ) would be wrongly excluded from the non-Arthur list. Those data are non-Arthur, since τ[2] needs orthogonal τ.

### 2.4 CAP overlap (B3)(4)

Matching ranks of N^k do not by themselves identify a GSp₄-class across different graded structures: Vb and Vc have the same Weil part and rank-one N. The condition that is "immediate from the definition" is ιWD_v(ρ)^{F-ss} ≅ 𝒟(φ_{π^ar(T)_v}) at every finite v.

## 3. Lemma 3.9 re-derived independently (nonsquare multipliers and wild inertia)

**Method** (`checks/check_gsp4_lemma39_referee.py`).

*Weil characters.* Each is (x, s), with x ∈ ½ℤ the ν-exponent and s a label in (ℤ/2)² × ℤ: two independent quadratic characters ξ, ξ′ and a generic γ. Only group relations enter the WD constraints. So ramified and **wildly ramified** quadratic characters behave exactly like unramified ones, and nonsquare similitudes (s ≠ 0) are modelled.

*Supercuspidal blocks.* They carry their self-twist group T_U, covering all three p = 2 possibilities:
- primitive: T_U = 1;
- dihedral: T_U = {1, ξ};
- triply imprimitive: T_U = {1, ξ, ξ′, ξξ′}, with mutually anticommuting traceless intertwiners.

*Enumeration.* For each original Levi datum, the script enumerates every N that is:
1. W-equivariant, with arrows η → ην only, and block maps c·S_t;
2. skew for the spin form;
3. inducing the forced Steinberg arrows;
4. block upper triangular for a self-dual ordering of the graded pieces.

*Classification.* Each class is classified by isotypic rank data (type-A quiver invariants). It is matched against **RS Table A.7 encoded from the source**. Its canonical member (the generic one when the packet has two members) is tested against the JH set of the **original** induction, taken from RS Table A.1 and (2.9)–(2.11).

**Results: 45 data, all pass.** The classes found are exactly the dossier's.

| Original induction | Data tested | Classes found | Original JH |
|---|---|---|---|
| Siegel λSt ⋊ λ⁻¹ | λ = ν^{3/2} | IVa, IVc | {IVa, IVc} ✓ |
| | λ = ν^{1/2} | VIa, VIc | {VIa, VIc} ✓ |
| | λ = ξν^{1/2}, ξ′ν^{1/2} (ramified or wild ξ) | Va, Vc | {Va, Vc} ✓ |
| | λ ∈ {γ, ξν^{3/2}, γν^{1/2}} | IIa | {IIa} ✓ |
| Siegel supercuspidal | ω = ν, every T_U | XIa, XIb | {XIa, XIb} ✓ |
| | ω ∈ {γ, ξν (nonsquare), ξ} | X (N = 0 forced) | {X} ✓ |
| Klingen χ₁ ⋊ αSt | χ₁ = ν² | IVa, IVb | {IVa, IVb} ✓ |
| | χ₁ = ν | IIIa only | {IIIa} ✓ |
| | χ₁ = 1 | VIa (packet {VIa, VIb}) | {VIa, VIb} ✓ |
| | χ₁ ∈ {ξ, ξν, γ} | IIIa | {IIIa} ✓ |
| Klingen supercuspidal | χ₁ = ν, every T_U | VII (N = 0 forced by skewness) | {VII} ✓ |
| | χ₁ = 1 | VIIIa (packet {VIIIa, VIIIb}) | ✓ |
| | χ₁ = ξν, ξ′ν with ξ ∈ T_U | IXa, IXb | {IXa, IXb} ✓ |
| | χ₁ = ξν with ξ ∉ T_U, or χ₁ ∈ {ξ, γ} | VII | ✓ |
| Borel II–VI | — | every class in Groups I–VI; canonical member Borel-supported | ✓ |

**Two controls show exactly which hypothesis the lemma needs.**
1. **Allowing arbitrary GL orderings** of the graded pieces (non-self-dual flags) produces **no new classes**. The GL-filtration supplied by `exact` is robust here.
2. **Dropping the filtration altogether** produces exactly one failure. For Klingen 1 ⋊ St_{GSp(2)}:
   - the skew W-equivariant N with Steinberg diagonal blocks a, −a and off-diagonal x, y has det = −a² − xy;
   - so N has **rank 1** when xy = −a²;
   - this is the parameter of **VIc ∉ JH(1 ⋊ St_{GSp(2)}) = {VIa, VIb}**.

   Such an N is not a filtered extension: a rank-one N forces N = 0 on some graded quotient. The "filtered extension whose associated graded is 𝒟(φ_σ)" hypothesis of Lemma 3.9 is therefore **essential**. The dossier states it correctly and obtains it from `series`/`exact`.

**Recommended text** (applied in the companion commit). Take a self-dual Galois composition series (Lemma 3.2(1)); `series` (L48–49) supplies irreducible pieces. `exact` (L50–52) gives the WD filtration with graded pieces WD_v(τ_i) ≅ rec(σ_{i,v}). The WD flag is self-dual because WD is a tensor functor compatible with the pairing (Lemma 3.3(1); `Gq.Local.pair`, `contragredient`, `subquotient`).

**Other nonsquare or wild checks** (by hand, against RS and Lemma 3.7):
- **IVb has D(ρ) = ∅ despite nonsquare data.** U ⊗ ξ ≅ U forces U = Ind θ, so at places where ξ_v = 1 the local U_v is reducible.
- **Lemma 3.7(2)'s det condition handles χ₁,v = sgn at real places.**
- **Lemma 3.8 at p = 2:**
  - the unitary Klingen χ₁ ⋊ π is reducible only for χ₁ = 1;
  - the unitary Siegel π ⋊ σ is irreducible;
  - χ₁ ⋊ (η∘det) is IIIb for every unitary χ₁ ≠ 1, including quadratic and wild χ₁;
  - none of these depends on wildness.

**No missing case was found.**

## 4. The nonsemisimple attachment (B3)

- **Essentially tempered ρ^ss.** Lemma 3.11 holds, and is in fact implied by weight–monodromy purity of ρ. So Π^own_ρ = Π^{ord,aut}_{ρ^ss}. It is nonempty by GT11's generic member for Classes I–II and by the induced constituents for III–VI.
  - In Class II every ρ is semisimple, since V₁ is nondegenerate.
- **Non-tempered ρ^ss.** The finite places use Lemma 3.9 on the original Levi datum of the global cuspidal σ. The archimedean places use the Langlands quotient of the standard module from the same data, which is a constituent of Ind(σ_τ). Langlands' Prop. 2 then gives π_ρ^ind ∈ Π^own_ρ, unconditionally on G1.
- **Equivalence (1.5).** Exact.
- **Archimedean convention.** Π^own takes its archimedean data from ρ^ss, matching `own`'s isobaric convention.

**PASS.** This is the GSp₄ analogue of PGL (B3), with no extra local test. The contrast with inner GL, where the coefficient c_v > 0 was a genuine restriction, is explained by Lemma 3.9: for GSp₄, every filtered parameter has a constituent of the original induction.

## 5. Not audited here

- Gate G1: [GT19] stabilization, and with it every multiplicity claim for T ≠ ∅.
- §§7–13.
- The real-place K-type arguments of Lemma 3.10(2), (3), beyond the arithmetic check in the dossier's suite 8d.
- §§5.3–5.4 beyond their cited earlier notes.
- Lean.

## References

- [RS07] B. Roberts, R. Schmidt, *Local Newforms for GSp(4)*, LNM 1918 (2007). Monograph PDF: Tables A.1, A.7; tables (2.9)–(2.11). [PDF](https://sites.math.unt.edu/~schmidt/papers/NF.pdf)
- [Sch18] R. Schmidt, *Packet structure and paramodular forms*, Trans. AMS 370 (2018), Appendix (modified Table A.7). [PDF](https://sites.cos.unt.edu/~schmidt/papers/packets_paramodular.pdf)
- [GT11] W. T. Gan, S. Takeda, *The local Langlands conjecture for GSp(4)*, Ann. of Math. 173 (2011). [arXiv:0706.0952](https://arxiv.org/abs/0706.0952)
- Pinned `constantterm/gln` at [9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451):
  - [NonSemisimple L42–60](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L42-L60)
  - [WeilDeligne L93–109](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L109)
  - [Transfers L44–93](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L44-L93)
