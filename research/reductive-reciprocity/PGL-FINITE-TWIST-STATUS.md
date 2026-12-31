# PGL finite-place twist: status of the Lean implementation

**Status note** for §3 of [PGL-FINITE-SECTION-HECKE.md](https://github.com/jawest/langlands-atg/blob/e400d6a43a9adf781ab2ef56b9887320568c8ee3/research/reductive-reciprocity/PGL-FINITE-SECTION-HECKE.md) (`e400d6a`, branch `review/dot-pgl-central-bridge`, read without merging).

The branch `review/opus-pgl-finite-twist` starts at `c0c754c` (`review/opus-pgl-real-twist`). The code is in `lean/pgl-decorated`:
- `PGLDecorated/FiniteTwist.lean`;
- `PGLDecorated/FiniteTwistControls.lean`.

The pin is unchanged: gln `9924a35`, Lean `v4.34.1`, mathlib `d13f23b`. There is no `sorry`, no new axiom, no mock interface, and no circular hypothesis. The only inputs are the pinned `IsArt` and `IsLocalLanglandsCorrespondence` (field `tw`).

## Main theorems

The relation used throughout is defined as follows. `U` is the norm twist of `V`: same monodromy, Weil action multiplied by `q^{s deg w}`, up to an invertible change of basis.

```lean
def WD.Intw (c : x.W → ℂ) (V U : WD x n) : Prop :=
  ∃ X : GL (Fin n) ℂ, U.N * X.val = X.val * V.N ∧ ∀ w, U.ρ w * X.val = c w • (X.val * V.ρ w)
def WD.IsNormTwist (V U : WD x n) (s : ℝ) : Prop := WD.Intw (fun w => LF.nrm (s : ℂ) w) V U
```

The theorems, for any real `s`, any `W`, ramified places and nonzero monodromy included:

```lean
theorem recFin_twistRep_of_isNormTwist (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec)
    (P : Rep F n) (s : ℝ) {φ ψ : Fam F n} (hφ : P.RecFin rec φ)
    (hψ : ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s) : (twistRep P s).RecFin rec ψ
theorem recFin_of_twistRep (hA hL) (P s) {φ ψ} (h : (twistRep P s).RecFin rec ψ)
    (hψ : ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s) : P.RecFin rec φ
theorem exists_recFin_twistRep (hA hL) (P s) {φ} (hφ : P.RecFin rec φ) :
    ∃ ψ, (twistRep P s).RecFin rec ψ ∧ (∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s) ∧ ψ.inf = φ.inf
theorem twistFam_iso (hA hL) {P φ ψ} (hφ : P.RecFin rec φ) (s) (hψ : ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s) (v) :
    ((twistFam rec hφ s).fin v).Iso (ψ.fin v)
theorem hasSatakeParameters_twistRep (P : Rep F n) (s : ℝ) (v : Pl F) {a : Multiset ℂ}
    (h : P.HasSatakeParameters v a) :
    (twistRep P s).HasSatakeParameters v (a.map fun z => ((q v ^ (-s) : ℝ) : ℂ) * z)
```

## How each step is done

1. **`Irr.normTwist`** acts on the same space by `π_s(g) = ‖det g‖^s π(g)` (`twistRepr`).
   - *Smoothness* (`isOpen_twistStab`). The stabilizer of `a` is a subgroup containing `{π g a = a} ∩ intDetLoc`. Here `intDetLoc` is the set where `det g` and `det g⁻¹` are integral; it is open, contains `1`, and there `‖det g‖ = 1`.
   - *Irreducibility* (`subrepTwist`). An order isomorphism between subrepresentations, with the same submodules.
   - `isDetCharacterTwist_normTwist` holds with `LinearEquiv.refl`.
2. **`Loc` transport** (`loc_twistRep`). The witness `T` becomes `twistL s ∘ T`.
   - The inclusion factor is `D_s(ι_v g) = ‖det g‖_v^s` (`detAbs_fpe`, via the finite evaluation ring hom `finEval`).
   - The nonzero class stays nonzero modulo `T_s W`, because `T_s` is injective.
3. **Parameters.**
   - `normRpowChar_art`: the `IsArt` equation `‖a(w)‖ = q^{deg w}` gives `‖a(w)‖^s = nrm s w`.
   - `isNormTwist_rec`: LLC `tw` gives the matrix `X` with `rec(σ_s) ⤳ rec(σ)`, `N` preserved.
   - In `recFin_twistRep_of_isNormTwist` the isomorphism `rec(σ_s) ≅ ψ_v` is `Z · Y · X⁻¹`, where `Y : rec σ ≅ φ_v` and `Z : φ_v ⤳ ψ_v`. It is built as `(IsNormTwist.symm (tw)).iso_right Y`, then `Intw.trans` with `Z`. The scalars cancel by `nrm s · nrm(−s) = 1`. When `Z = 1`, the intertwiner is `Y X⁻¹`.
   - The converse applies the same theorem to `T_s P` with `−s` and uses `twistRep_neg`.
   - Existence: `twistFam` sets `ψ.fin v := rec(σ_v.normTwist s)` from the chosen witnesses, and `ψ.inf := φ.inf`. No claim is made at infinity.
   - Independence: any two norm twists are isomorphic (`IsNormTwist.unique`).
4. **Satake** (`hasSatakeParameters_twistRep`).
   - `hecke_twist`: `H_t(T_s f) = ‖det t‖^s T_s(H_t f)`, with the same representatives on both sides. The proof uses `norm_det_out_of_mem_orbit`: `h.out = k t k'` with `k, k' ∈ KO`, and `norm_det_KO` says `|det KO| = 1`.
   - For `t = diag(ϖ I_i, I_{n−i})`: `‖det t‖ = q^{-i}` (`norm_det_bsd`, `norm_uniformizer` from `FinitePlace.norm_def`).
   - `esymm` homogeneity (`esymm_map_mul`) gives the scaling of the multiset by `q^{-s}`. The square-root factor is unchanged.
   - The witness `T_s φ` is `KO`-fixed and lies outside `T_s W`. Both `V` and `W` are transported.

## Tests (compiled, `FiniteTwistControls.lean`)

- **`s = 0`.** `twistRep_zero : twistRep P 0 = P`; `recFin_twistRep_zero` keeps the same family; `satake_twist_zero` leaves the Satake multiset unchanged.
- **`s = ±1/2`.** Both the existence of the twisted family and the Satake scaling by `q^{∓1/2}` are checked as `example`s.
- **Degree `−1`.** `nrm_deg_neg_one` gives `nrm s Φ = q^{-s}`. `WD.IsNormTwist.frob` gives the twisted Weil action at a geometric Frobenius, and `WD.IsNormTwist.det_frob` its determinant, `q^{-ns}` times the original.
- **Central `i = n`.** `esymm_top_twist`: the product scales by `q^{-ns}`, and the square-root factor is `1`.
- **Inverse with `W ≠ ⊥`.** `recFin_inverse_nonzero_W`: `(T_s P).W ≠ ⊥`, and `(T_s P).RecFin rec ψ ↔ P.RecFin rec φ`.

## Build and audit evidence (this machine, 2026-12-31)

The `.lake` was copied (`cp -a`) from the `review/opus-pgl-real-twist` worktree. No heavy job was run or touched.
- `lake build`: **9,352 jobs, 0 errors**.
- `lake build PGLDecoratedAxioms`: **285 theorems** (240 old + 45 new). Each depends on a subset of `propext`, `Classical.choice`, `Quot.sound`. The first 240 lines of `AXIOMS.txt` are unchanged.
- `python3 -I scripts/check_mirror.py .lake/packages/gln PGLDecorated/Mirror.lean`: 29/29 declarations match, exit 0.

## Remaining gap

`RecFin` and Satake are transported. The full pinned `Rep.Rec` also needs `RecAt` at infinity.

The smallest missing piece is the archimedean statement:

```lean
theorem recAt_twistRep (P : Rep F n) (s : ℝ) (τ : F →+* ℂ) (a : Representation ℂ (W τ) (Fin n → ℂ))
    (h : P.RecAt τ a) : (twistRep P s).RecAt τ (a ⊗ ‖·‖^{2s})
```

Its first sub-lemma is transport of a `Rep.Receives` witness by `T_s L T_{-s,v}`, with the local twist on `GL_n(𝕜)`-functions. The real-twist analytic core (`lie_twist`) supplies the Lie part; the `IsRealParameterOf`/`IsComplexParameterOf` bookkeeping is not started. Also not done:
- `InInd`/`Quotient`;
- `IsoTo` witnesses;
- `Fam.Sum`/`Isobaric` exponent shifts;
- spectral labels;
- the heavy-import replay.
