import PGLDecorated.TwistRep

/-!
# Regression checks for the real determinant twist

The checks listed in `PGL-TWIST-COLUMN-DERIVATIVE.md`, "Tests", as compiled statements:
* a strictly off-diagonal direction has no shift;
* at a complex place, the imaginary diagonal direction has no shift and the real one has shift
  `2s`; at a real place the diagonal shift is `s`;
* `n = 1` over `ℂ`, `s = 1/2`: real radial derivative `1`, elementary shift `1/2`, imaginary radial
  derivative `0`; and `s = -1/2`;
* rank two, `s = ±1/2`: central exponent `±1` (`centralNormPow_twistRep_half`, `…_neg_half` in
  `TwistRep.lean`);
* the inverse on a nonzero denominator.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField NumberField.InfinitePlace NumberField.InfinitePlace.Completion IsDedekindDomain Matrix
open AutomorphicRepresentation RamanujanSelberg

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-- **Off-diagonal direction:** no shift. -/
theorem lie_twist_offdiag {𝕜 : Type} [RCLike 𝕜] {w : InfinitePlace F} {e : w.Completion ≃+* 𝕜}
    (he : ChartIso w e) (s : ℝ) {f : AdelicFunction F n} (hf : SmFin f) {a b : Fin n} (hab : a ≠ b) (c : 𝕜) :
    lie (infinitePlaceEmbedding w e) (single a b c) (twist s f) =
      twist s (lie (infinitePlaceEmbedding w e) (single a b c) f) := by
  rw [lie_twist he s hf, Matrix.trace_single_eq_of_ne a b c hab, map_zero, mul_zero, Complex.ofReal_zero,
    zero_smul, add_zero]

/-- **Complex place, imaginary diagonal direction:** no shift. -/
theorem lie_twist_complex_imag (w : InfinitePlace F) (e : w.Completion ≃+* ℂ) (hec : Continuous e) (s : ℝ)
    {f : AdelicFunction F n} (hf : SmFin f) (b : Fin n) :
    lie (infinitePlaceEmbedding w e) (single b b Complex.I) (twist s f) =
      twist s (lie (infinitePlaceEmbedding w e) (single b b Complex.I) f) := by
  rw [lie_twist (chartIso_complex w e hec) s hf, Matrix.trace_single_eq_same]
  simp

/-- **Complex place, real diagonal direction:** shift `2s` (the real derivative counts the complex
place twice). -/
theorem lie_twist_complex_real (w : InfinitePlace F) (e : w.Completion ≃+* ℂ) (hec : Continuous e) (s : ℝ)
    {f : AdelicFunction F n} (hf : SmFin f) (b : Fin n) :
    lie (infinitePlaceEmbedding w e) (single b b 1) (twist s f) =
      twist s (lie (infinitePlaceEmbedding w e) (single b b 1) f + ((2 * s : ℝ) : ℂ) • f) := by
  rw [lie_twist (chartIso_complex w e hec) s hf, Matrix.trace_single_eq_same]
  simp [Complex.finrank_real_complex]

/-- **Real place, diagonal direction:** shift `s`. -/
theorem lie_twist_real_diag (w : InfinitePlace F) (e : w.Completion ≃+* ℝ) (s : ℝ)
    {f : AdelicFunction F n} (hf : SmFin f) (b : Fin n) :
    lie (infinitePlaceEmbedding w e) (single b b 1) (twist s f) =
      twist s (lie (infinitePlaceEmbedding w e) (single b b 1) f + (s : ℂ) • f) := by
  rw [lie_twist (chartIso_real w e) s hf, Matrix.trace_single_eq_same]
  simp

/-- **`n = 1`, `ℂ`, `s = 1/2`: the real radial derivative is `1`.** -/
theorem lie_twist_one_half_radial (w : InfinitePlace F) (e : w.Completion ≃+* ℂ) (hec : Continuous e)
    {f : AdelicFunction F 1} (hf : SmFin f) :
    lie (infinitePlaceEmbedding w e) 1 (twist (1 / 2) f) =
      twist (1 / 2) (lie (infinitePlaceEmbedding w e) 1 f + f) := by
  rw [lie_twist (chartIso_complex w e hec) (1 / 2) hf]
  congr 2
  simp [Matrix.trace_one, Complex.finrank_real_complex]

/-- **`n = 1`, `ℂ`, `s = 1/2`: the imaginary radial derivative is `0`.** -/
theorem lie_twist_one_half_imag (w : InfinitePlace F) (e : w.Completion ≃+* ℂ) (hec : Continuous e)
    {f : AdelicFunction F 1} (hf : SmFin f) :
    lie (infinitePlaceEmbedding w e) (Complex.I • 1) (twist (1 / 2) f) =
      twist (1 / 2) (lie (infinitePlaceEmbedding w e) (Complex.I • 1) f) := by
  rw [lie_twist (chartIso_complex w e hec) (1 / 2) hf]
  simp [Matrix.trace_smul, Matrix.trace_one]

/-- **`n = 1`, `ℂ`, `s = 1/2`: the elementary shift is `1/2`, not `1`.** -/
theorem eld_twist_one_half (w : InfinitePlace F) (e : w.Completion ≃+* ℂ) (hec : Continuous e)
    {f : AdelicFunction F 1} (hf : SmFin f) :
    elementaryLieDerivative (infinitePlaceEmbedding w e) 0 0 (twist (1 / 2) f) =
      twist (1 / 2) (elementaryLieDerivative (infinitePlaceEmbedding w e) 0 0 f + (1 / 2 : ℂ) • f) := by
  rw [eld_twist (chartIso_complex w e hec) (1 / 2) hf]
  simp

/-- **`s = -1/2`**: elementary shift `-1/2`, real radial derivative `-1` at a complex place. -/
theorem twist_neg_half_checks (w : InfinitePlace F) (e : w.Completion ≃+* ℂ) (hec : Continuous e)
    {f : AdelicFunction F 1} (hf : SmFin f) :
    elementaryLieDerivative (infinitePlaceEmbedding w e) 0 0 (twist (-1 / 2) f) =
        twist (-1 / 2) (elementaryLieDerivative (infinitePlaceEmbedding w e) 0 0 f + (-1 / 2 : ℂ) • f) ∧
      lie (infinitePlaceEmbedding w e) 1 (twist (-1 / 2) f) =
        twist (-1 / 2) (lie (infinitePlaceEmbedding w e) 1 f + (-1 : ℂ) • f) := by
  constructor
  · rw [eld_twist (chartIso_complex w e hec) (-1 / 2) hf]
    simp
  · rw [lie_twist (chartIso_complex w e hec) (-1 / 2) hf]
    congr 2
    simp [Matrix.trace_one, Complex.finrank_real_complex]
    norm_num

/-- **The inverse on a nonzero denominator.** If `P.W ≠ ⊥`, then `(T_s P).W ≠ ⊥`, and `T_{-s}`
returns exactly `P`, denominator included. -/
theorem twistRep_neg_nonzero_W (P : Rep F n) (hW : P.W ≠ ⊥) (s : ℝ) :
    (twistRep P s).W ≠ ⊥ ∧ twistRep (twistRep P s) (-s) = P := by
  refine ⟨?_, twistRep_neg P s⟩
  rw [twistRep_W]
  intro h
  apply hW
  rw [← map_twistL_neg P.W s, h, Submodule.map_bot]

end PGLDecorated

end
