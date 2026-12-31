# PGL archimedean twist: status of the Lean implementation

**Status note** for [PGL-ARCHIMEDEAN-RECEIVES.md](https://github.com/jawest/langlands-atg/blob/4815d3ee3ef9295adb997bcf94fccbe4c47fdb03/research/reductive-reciprocity/PGL-ARCHIMEDEAN-RECEIVES.md) (`4815d3e`, branch `review/dot-pgl-central-bridge`, read without merging).

The branch `review/opus-pgl-arch-twist` starts at `5b7daa7` (`review/opus-pgl-finite-twist`). The code is in `lean/pgl-decorated`:
- `PGLDecorated/ArchTwist.lean`;
- `PGLDecorated/ArchTwistControls.lean`.

The pin is unchanged: gln `9924a35`, Lean `v4.34.1`, mathlib `d13f23b`. There is no `sorry`, no new axiom, no placeholder, and no assumption of the target.

## Main theorems

```lean
theorem receives_twistRep (P : Rep F n) (s : ℝ) {w} {e : w.Completion ≃+* 𝕜} (he : ChartIso w e)
    {M M' : Set (GL (Fin n) 𝕜 → ℂ)} (hMs : ∀ f ∈ M, SmoothAt (MonoidHom.id _) f)
    (h1 : ∀ f ∈ M, locTwist s f ∈ M') (h2 : ∀ f ∈ M', locTwist (-s) f ∈ M)
    (hR : P.Receives (infinitePlaceEmbedding w e) M) : (twistRep P s).Receives (infinitePlaceEmbedding w e) M'
theorem recAt_twistRep_iff (P : Rep F n) (s : ℝ) (τ : F →+* ℂ) (a : Representation ℂ (W τ) (Fin n → ℂ)) :
    P.RecAt τ a ↔ (twistRep P s).RecAt τ (ArchimedeanLanglandsParameter.tw s a)
theorem rec_twistRep_iff (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (s : ℝ)
    {φ ψ : Fam F n} (hfin : ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s)
    (hinf : ∀ τ, ψ.inf τ = ArchimedeanLanglandsParameter.tw s (φ.inf τ)) :
    P.Rec rec φ ↔ (twistRep P s).Rec rec ψ
theorem exists_rec_twistRep (hA hL) (P s) {φ} (hφ : P.Rec rec φ) :
    ∃ ψ, (twistRep P s).Rec rec ψ ∧ (∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s) ∧
      ∀ τ, ψ.inf τ = ArchimedeanLanglandsParameter.tw s (φ.inf τ)
def twistFamAll (rec) (hφ : P.RecFin rec φ) (s) : Fam F n :=
  { fin := fun v => (twistFam rec hφ s).fin v, inf := fun τ => ArchimedeanLanglandsParameter.tw s (φ.inf τ) }
```

`twistFamAll` is a **new** family. `twistFam.inf` (which is `φ.inf`) is not reused.

## How each step is done

1. **Local twist** `D_s f(h) = ‖det h‖^{ds} f(h)`, `d = [𝕜 : ℝ]` (`locTwist`, `locTwistL`).
   - It is a linear equivalence of the whole function space, with inverse `D_{-s}`, and it is unitary-invariant (`rt_locTwist_unitary`).
   - It preserves the pinned `SmoothAt` (`smoothAt_locTwist`), because `‖det x‖^p = (‖det x‖²)^{p/2}` is smooth on `det ≠ 0`.
   - `hasDerivAt_lie_id` reads the pinned `lie (.id _)` from the `SmoothAt` chart composed with the exponential curve.
   - `lie_locTwist`: `lie_X (D_s f) = D_s(lie_X f + d s Re tr X · f)`, from `hasDerivAt_norm_det_exp_rpow`.
2. **`Receives` transport** (`receives_twistRep`). The witness is `T_s ∘ A ∘ D_{-s}`, linear on the entire space.
   - The product rule is applied only to the smooth `f ∈ M` (`lie_locTwist`) and to `A f ∈ V` (`lie_twist`). The two `d s Re tr X · A f` terms cancel.
   - The compact defect is `T_s` of the old one, since both determinant factors are `1` on unitaries.
   - Only the two inclusions `D_s M ⊆ M'` and `D_{-s} M' ⊆ M` are used: the first for the nonzero witness, the second for the universal quantifier. There is no Lie-stability of `M` and no monotonicity of `Receives`.
3. **Sets.**
   - *Principal series* (`locTwist_mem_principalSeries`): with `χ' = χ ‖·‖^{ds}` on nonzero arguments, the twisted `f` satisfies the pinned equivariance. Diagonal entries of invertible triangular matrices are nonzero, the modular factors are unchanged, and unitary translates span the `D_s`-image of the old span.
   - *Quasi-characters*: `complexQuasiCharacter_add` and `realQuasiCharacter_add`, via `cpow_add` at a positive base.
   - *Real blocks*: `rotation_transpose_mul` proves `rᵀr = I` from `P² = P`, `J² = −P`, `PJ = JP = J`, `Pᵀ = P`, `Jᵀ = −J`. This gives `|det r(θ)| = 1` (`abs_det_rotation`), and `dsbc_locTwist` takes the constant `D_s(g)` out of each Fourier integral.
4. **Weil side** (`isOrderedWeightBasis_tw`): same basis and `l`, with `u ↦ u + s`, using `‖(z : ℍ)‖ = ‖z‖`. At real places `‖j‖ = 1`, so signs, pairings, adjacency and parity are the original ones.
5. **`RecAt`** (`recAt_twistRep`).
   - It holds at every real chart (`chartIso_real`) and every continuous complex chart extending `τ` (`chartIso_complex`).
   - The converse uses `twistRep_neg` and `tw (−s) ∘ tw s = id` (`tw_tw`, `tw_zero`).
   - `Rec` then combines this with the finite result. The generalization to any supplied family with `WD.IsNormTwist` at finite places and literal `tw` at infinity is `rec_twistRep_iff`.

## Tests (compiled)

- **`s = ±1/2`.** `Rec` transport with the new family.
- **Complex raw-derivative control** (`s = 1/2`, `X = E_bb`).
  - Local shift `1` (`lie_locTwist_complex_half`) and global shift `1` (`raw_derivative_control`), so the defect shifts by `0`.
  - `spurious_half`: a local exponent `s` instead of `2s` would leave `−1/2`.
- **Real block.** `l = (1, −1)`, equal `u`, `s = −1/2`: the exponent difference is unchanged (`real_block_shift`). The signs `e` and `l` are reused verbatim.
- **`s = 0`.** `recAt_twistRep_zero`.
- **Inverse with `W ≠ ⊥`.** `rec_inverse_nonzero_W`: the denominator stays nonzero and `Rec` is equivalent in both directions.

## Build and audit evidence (this machine, 2026-12-31)

The `.lake` was copied (`cp -a`) from the `review/opus-pgl-finite-twist` worktree. No heavy job was run or touched.
- `lake build`: **9,354 jobs, 0 errors**.
- `lake build PGLDecoratedAxioms`: **323 theorems** (285 old + 38 new). Each depends on a subset of `propext`, `Classical.choice`, `Quot.sound`. The first 285 lines of `AXIOMS.txt` are unchanged.
- `python3 -I scripts/check_mirror.py .lake/packages/gln PGLDecorated/Mirror.lean`: 29/29 declarations match, exit 0.

## First remaining gap

Lemma 3.9 for `Rep.Rec` is closed. The next item is induction. Within the Lemma 3.9 file of the PGL dossier, the first missing statement is the induced-space transport for `Rep.Quotient` and `Rep.Constituent`:

```lean
theorem inInd_twist (σ : ∀ i, Rep F (m i)) (f) (hf : InInd σ f) (s : ℝ) :
    InInd (fun i => twistRep (σ i) s) (twist s f)
```

This requires `|det(pk)|^s = ∏_i |det y_i|^s` for block-triangular `p` and the stipulated compact `k`, together with twisting each factor of each pure product in the `prods` witness. Spectral labels (`Fam.Sum`, `Model.Isobaric` exponent sets `B ↦ B + s`) and the heavy-import replay are separate and not started.
