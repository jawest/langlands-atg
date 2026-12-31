# PGL weighted central action: status of the Lean implementation

**Status note** for §2 of [PGL-ANCHOR-CHARACTER.md](https://github.com/jawest/langlands-atg/blob/b7cf8fb4d7cbd9325aea4d16bb4095615ecd7d07/research/reductive-reciprocity/PGL-ANCHOR-CHARACTER.md) (`b7cf8fb`, branch `review/dot-pgl-central-bridge`, read without merging).

The branch `review/opus-pgl-weighted-central` starts at `bc14bdb` (`review/opus-pgl-scalar-transport`). The code is in `lean/pgl-decorated`:
- `PGLDecorated/WeightedCentral.lean` (new);
- `finite_scalar_formula_pt` in `PGLDecorated/CuspCentral.lean`.

The pin is unchanged: gln `9924a35`, Lean `v4.34.1`, mathlib `d13f23b`. There are no dependency changes, no `sorry`, no new axioms and no new hypotheses. §1 of the note, the anchor-vector construction of a character of unspecified weight, is **not** formalized.

## Main theorem

For every `k : ℤ` and every pinned `Rep` `P` with arbitrary `W`:

```lean
theorem centralNormPow_of_WDDetNrm {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec)
    (hLCC : LocalCentralCharacters) (hFact : FlathDecomposition.Factorisation F)
    (hU : FlathDecomposition.Uniqueness F rec) (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (k : ℤ) (hgood : ∀ᶠ v in cofinite, WDDetNrm (φ.fin v) k) : CentralNormPow P k

theorem WDDetNrm_of_cofinite … (hgood : ∀ᶠ v in cofinite, WDDetNrm (φ.fin v) k) :
    ∀ v, WDDetNrm (φ.fin v) k

theorem centralNormPow_iff_WDDetNrm … (k : ℤ) :
    (CentralNormPow P k ↔ ∀ᶠ v in cofinite, WDDetNrm (φ.fin v) k) ∧
      (CentralNormPow P k ↔ ∀ v, WDDetNrm (φ.fin v) k)
```

The inputs are those of `trivCC_of_det_one`, with `hArch` removed: it is now `archSpan_finiteDimensional`. `CentralNormPow P k` is `CentralBy P (fun z => ((adelicAbs z : ℝ) : ℂ) ^ k)`, with the pinned `adelicAbs`.

What is not used:
- no global central character;
- no closedness of `W`;
- no Schur lemma;
- no spherical-vector argument.

## What is proved, step by step

1. **Pointwise finite formula** (`finite_scalar_formula_pt`).
   - `b` comes before the finite set, and the premise is `ω_v(b_v) = 1` off `S` for that particular `b`.
   - Only `hcoef` needed the change.
   - `finite_scalar_formula` keeps its old statement, now as a one-line corollary. All existing uses compile unchanged.
2. **Weighted finite formula** (`finite_scalar_formula_normPow`).
   - Assume `ω_v(x) = ‖x‖_v^k` off `S`. For each `b`, take `T = S ∪ {v : ‖b_v‖ ≠ 1}`, which is finite by `FiniteAdeleRing.hasFiniteMulSupport_norm`.
   - Then `∏_{v∈T} ω_v(b_v) = ‖b‖_f^k · ∏_{v∈S} δ_v(b_v)`, where `δ_v = ω_v ‖·‖^{-k}` (`corr`). The factor `‖b‖_f = ∏ᶠ_v ‖b_v‖` (`finNorm`) is obtained by `finprod_eq_prod_of_mulSupport_subset`.
   - `T` depends on `b` and is used only here.
3. **Pinned norm conventions, from mathlib.**
   - `adelicAbs_idele`: `|z|_𝔸 = N_∞(z_∞)·‖z_f‖_f`, where `N_∞ = mixedEmbedding.norm`.
   - `mixedNorm_ringEquiv`: `N_∞` has multiplicity `InfinitePlace.mult`, the same as the pinned `adelicAbs`. It is two at complex places.
   - `finNorm_eq_norm`, `finNorm_mul`, `finNorm_inv`: `finNorm` is mathlib's finite-adele norm, and it is multiplicative.
   - **Principal product formula** `adelicAbs_principal`: `adelicAbs a = 1` for `a ∈ F^×`. It follows from `InfiniteAdeleRing.coe_norm_eq_abs_norm` and `FiniteAdeleRing.coe_norm_eq_inv_abs_norm`.
   - **Inverse principal shift** `finNorm_principal_shift`: `‖a_f⁻¹ z_f‖_f = N_∞(a)·‖z_f‖_f`.
4. **Limit** (`centralNormPow_of_finite_formula`). This is the weighted `trivCC_of_finite_formula`.
   - The coefficient is `N_∞(m)^k · ‖z_f‖_f^k · ∏_{v∈S} δ_v(z_v/t_v)`. It keeps the archimedean norm power and the fixed finite norm power.
   - The coefficient is continuous on the unit locus for every `k`, by `ContinuousOn.zpow₀` and `corrExt_continuousOn`.
   - At a principal `a`, the inverse principal shift and `rt_principalInf_shift` turn `Ψ(a)` into the weighted finite formula at `b = a_f⁻¹ z_f`. So `Ψ(a)` lies in `W ⊓ (R(z_f) archSpan f + ℂ f)`, which is closed because it is finite-dimensional.
   - `weakApproximation S`, with only the fixed bad set `S`, gives `R(z) f − |z|^k f ∈ W`.
5. **Assembly.**
   - `rec_WDDetNrm_iff` and the inverse Flath isomorphism (`WD.iso_symm`) turn cofinite `WDDetNrm` into `ω_v = ‖·‖^k` off a finite set.
   - The converse `normPow_fin_WDDetNrm` upgrades this to every finite place.
6. **Regressions (compiled).**
   - `k = 0`: `WDDetNrm_zero_iff` (`WDDetNrm V 0 ↔ WDSL V`) and `centralNormPow_zero_iff` (`CentralNormPow P 0 ↔ TrivCC P`). `trivCC_of_det_one_weighted` reproves `trivCC_of_det_one_subquotient`.
   - `k = −1`: an `example` gives `CentralBy P (|·|_𝔸⁻¹)`.
   - Complex places: `adelicAbs_infPlace` gives `‖t‖^{mult w}`, and `adelicAbs_complexPlace` gives `‖t‖²`.
   - Inverse principal shift over `ℚ`: `finNorm (2_f)⁻¹ = 2`, and in general `finNorm_principalFin_inv`. So at `a = p`, `z_f = 1`, the required scalar is `p^k`.
   - The set depends on `b`: by `rt_local_normPow`, an idèle concentrated at one place `v ∉ S` acts by `‖t‖_v^k`, not by `1`. Over `ℚ` with `t = p`, that is `p^{−k}`.

## Build and audit evidence (this machine, 2026-12-31)

The `.lake` was copied (`cp -a`) from the `review/opus-pgl-scalar-transport` worktree, built at the same pin. No running build was touched.
- `lake build`, default targets `PGLDecorated` and `PGLDecoratedTest`: **9,345 jobs, 0 errors**.
- `lake build PGLDecoratedAxioms`: **162 theorems** (141 old + 21 new). Each depends on a subset of `propext`, `Classical.choice`, `Quot.sound` (`AXIOMS.txt`). The first 141 lines are identical to the previous file.
- `python3 -I scripts/check_mirror.py .lake/packages/gln PGLDecorated/Mirror.lean`: 29/29 declarations match, exit 0.

**Not run:** the heavy layers `PGLDecoratedPinned` (G-heavy), `PGLDecoratedCentral` (G-heavy+) and `PGLDecoratedInstantiate` (G-main). The new theorems import none of them.

## Remaining assumptions, and what this does not do

- **Hypotheses**, all typed and none an axiom: `IsArt a`, `IsLocalLanglandsCorrespondence a ε rec`, `LocalCentralCharacters` (the verbatim type of `Existence.central.2.2`), Flath `Factorisation F` and `Uniqueness F rec`. Their pinned discharge is G-heavy+ / G-main, exactly as for `trivCC_of_det_one_subquotient`. The first untested lemma on that path is still `Pinned.localCentralCharacters_of_existence`.
- **Distinction from the global cyclotomic step (G-ε, G-WDdet).** The input here is local: `WDDetNrm (φ.fin v) k` at almost all places. Getting it from a Galois statement `det ρ = ε_ℓ^k` needs two things not done here. First, the ℓ-adic cyclotomic character in pinned light types with its Frobenius normalization (G-ε). Second, `det WD_v(ρ) = det ρ|_{W_v}` at the relevant places (G-WDdet).
- **Distinction from the twist step (G-twist).** Nothing here constructs the automorphic twist `f ↦ |det|^s f` of pinned `Rep`s (Lemma 3.9). The result identifies the central action of a given `P` only. It does not move between weights.
- **§1 of the note** is not formalized: the anchor-vector construction of `Ω` with unspecified weight, its continuity, and the finite premise from spherical vectors. The `PGL_n` route uses only the prescribed weight `|·|^k`.
