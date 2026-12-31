import Mathlib

/-!
# Linear ODE uniqueness with the matrix exponential (core of N5), and a Jordan-block regression

`linear_ode_eq_exp`: if `Y : ℝ → (Fin k → ℂ)` satisfies `Y'(t) = M *ᵥ Y(t)` for all `t`, then
`Y t = exp(t • M) *ᵥ Y 0`. The proof shows that `exp(t • (−M)) *ᵥ Y t` has derivative zero, and
then uses `exp(t•M) · exp(t•(−M)) = 1`.

`jordan_flow` is the regression for audit example E2. For the Jordan block `M = !![0,1;0,0]`,
`Y t = ![t + c, 1]` solves the system, and the flow is unipotent: `exp(t • M) = 1 + t • M`. This is
the matrix of `R(e^t) L = L + t·1` for `L = log|·|_𝔸`, where `1` and `L` span the slice.
-/

set_option autoImplicit false

open Matrix

namespace PGLDecorated

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {k : ℕ}

/-- The entry `(i, j)` as a continuous `ℝ`-linear map on matrices. -/
noncomputable def entryCLM (i j : Fin k) : Matrix (Fin k) (Fin k) ℂ →L[ℝ] ℂ :=
  LinearMap.toContinuousLinearMap
    { toFun := fun A => A i j, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }

lemma hasDerivAt_exp_entry (M : Matrix (Fin k) (Fin k) ℂ) (i j : Fin k) (t : ℝ) :
    HasDerivAt (fun t : ℝ => NormedSpace.exp (t • M) i j) ((NormedSpace.exp (t • M) * M) i j) t :=
  (entryCLM i j).hasFDerivAt.comp_hasDerivAt t (hasDerivAt_exp_smul_const M t)

lemma exp_mul_exp_neg (M : Matrix (Fin k) (Fin k) ℂ) (t : ℝ) :
    NormedSpace.exp (t • M) * NormedSpace.exp (t • -M) = 1 := by
  have h : Commute (t • M) (t • -M) := ((Commute.refl M).neg_right.smul_left t).smul_right t
  rw [← Matrix.exp_add_of_commute _ _ h]
  simp

/-- **Linear ODE uniqueness.** -/
theorem linear_ode_eq_exp (M : Matrix (Fin k) (Fin k) ℂ) (Y : ℝ → Fin k → ℂ)
    (hY : ∀ t, HasDerivAt Y (M *ᵥ Y t) t) (t : ℝ) : Y t = NormedSpace.exp (t • M) *ᵥ Y 0 := by
  set W : ℝ → Fin k → ℂ := fun t => NormedSpace.exp (t • -M) *ᵥ Y t
  have hW : ∀ t, HasDerivAt W 0 t := by
    intro t
    refine hasDerivAt_pi.2 fun i => ?_
    have hsum : HasDerivAt (fun t => ∑ j, NormedSpace.exp (t • -M) i j * Y t j)
        (∑ j, ((NormedSpace.exp (t • -M) * -M) i j * Y t j + NormedSpace.exp (t • -M) i j * (M *ᵥ Y t) j)) t :=
      HasDerivAt.fun_sum fun j _ => (hasDerivAt_exp_entry (-M) i j t).mul (hasDerivAt_pi.1 (hY t) j)
    have hzero : ∑ j, ((NormedSpace.exp (t • -M) * -M) i j * Y t j + NormedSpace.exp (t • -M) i j * (M *ᵥ Y t) j) = 0 := by
      rw [Finset.sum_add_distrib]
      have h1 : ∑ j, (NormedSpace.exp (t • -M) * -M) i j * Y t j = ((NormedSpace.exp (t • -M) * -M) *ᵥ Y t) i := rfl
      have h2 : ∑ j, NormedSpace.exp (t • -M) i j * (M *ᵥ Y t) j = (NormedSpace.exp (t • -M) *ᵥ (M *ᵥ Y t)) i := rfl
      rw [h1, h2, ← Matrix.mulVec_mulVec, Matrix.neg_mulVec, Matrix.mulVec_neg, Pi.neg_apply, neg_add_cancel]
    rw [hzero] at hsum
    exact hsum
  have hconst : ∀ t, W t = W 0 := fun t =>
    is_const_of_deriv_eq_zero (fun t => (hW t).differentiableAt) (fun t => (hW t).deriv) t 0
  have hW0 : W 0 = Y 0 := by simp [W]
  calc Y t = (NormedSpace.exp (t • M) * NormedSpace.exp (t • -M)) *ᵥ Y t := by rw [exp_mul_exp_neg, Matrix.one_mulVec]
    _ = NormedSpace.exp (t • M) *ᵥ W t := by rw [← Matrix.mulVec_mulVec]
    _ = NormedSpace.exp (t • M) *ᵥ Y 0 := by rw [hconst t, hW0]

/-! ### Regression: a Jordan block (audit example E2) -/

/-- The nilpotent Jordan block. -/
def jordan2 : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 0, 0]

/-- **The Jordan flow is unipotent.** Applying `linear_ode_eq_exp` to the explicit solution
`Y t = ![t + c, 1]` gives `exp(t • J) *ᵥ ![c, 1] = ![t + c, 1]`; that is, `R(e^t) L = L + t·1`
on the slice spanned by `L` and `1`. -/
theorem jordan_flow (c t : ℝ) :
    NormedSpace.exp (t • jordan2) *ᵥ ![(c : ℂ), 1] = ![(t : ℂ) + c, 1] := by
  have hY : ∀ s : ℝ, HasDerivAt (fun s : ℝ => ![((s : ℂ) + c), (1 : ℂ)]) (jordan2 *ᵥ ![(s : ℂ) + c, 1]) s := by
    intro s
    refine hasDerivAt_pi.2 fun i => ?_
    fin_cases i
    · simpa [jordan2, Matrix.mulVec, dotProduct] using ((Complex.ofRealCLM.hasDerivAt (x := s)).add_const (c : ℂ))
    · simpa [jordan2, Matrix.mulVec, dotProduct] using (hasDerivAt_const s (1 : ℂ))
  have := linear_ode_eq_exp jordan2 (fun s : ℝ => ![((s : ℂ) + c), (1 : ℂ)]) hY t
  simpa using this.symm

/-- Negative control for the regression: the flow of the Jordan block is not the identity, so
there is no scalar-invariant representative of `L` (audit E2, bridge §6). -/
theorem jordan_flow_ne (t : ℝ) (ht : t ≠ 0) :
    NormedSpace.exp (t • jordan2) *ᵥ ![(0 : ℂ), 1] ≠ ![(0 : ℂ), 1] := by
  intro h
  have := jordan_flow 0 t
  simp only [Complex.ofReal_zero, add_zero] at this
  rw [h] at this
  have h0 := congrFun this 0
  simp at h0
  exact ht (by exact_mod_cast h0.symm)

end PGLDecorated
