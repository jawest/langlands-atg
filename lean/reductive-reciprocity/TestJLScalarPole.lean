import ReductiveReciprocity.JLScalarPole
import Mathlib.Data.Matrix.Basic

open ReductiveReciprocity.JLScalarPole

/-! Integer example where the two summands are not separately `0 mod 9`:
`ε = 2` (`2⁶ - 1 = 63 = 9·7`), `p = c = σ = S = w = 1`, `t = 0`, so `d₃z = -2`,
`d₉z = -2 + 63 = 61`. The summands are `2⁷ = 128 ≡ 2` and `61 ≡ 7`; the sum is `189 = 9·21`. -/

example : ¬ (9 : ℤ) ∣ 1 * 2 ^ 7 * 1 ∧ ¬ (9 : ℤ) ∣ 1 * (-(1 * 2 * 1) + (2 ^ 6 - 1) * 1) := by
  decide

example : (1 : ℤ) * 2 ^ 7 * 1 + 1 * (-(1 * 2 * 1) + (2 ^ 6 - 1) * 1) ∈ Ideal.span {(9 : ℤ)} :=
  cancellation_ideal 2 1 1 1 1 1 _ _ (by simp) (Ideal.mem_span_singleton'.mpr ⟨7, by norm_num⟩)
    rfl rfl

example : (1 : ℤ) * 2 ^ 7 * 1 + 1 * (-(1 * 2 * 1) + (2 ^ 6 - 1) * 1) = 9 * 21 := by norm_num

/-! A second example with `S ≠ σc`: `ε = 4`, `σ = 2`, `c = 5`, `S = 19 = 10 + 9`,
`p = 3`, `w = 7`. -/

example : ¬ (9 : ℤ) ∣ 3 * 4 ^ 7 * 19 ∧ ¬ (9 : ℤ) ∣ 2 * (-(3 * 4 * 5) + (4 ^ 6 - 1) * 7) := by
  decide

example : (3 : ℤ) * 4 ^ 7 * 19 + 2 * (-(3 * 4 * 5) + (4 ^ 6 - 1) * 7) ∈ Ideal.span {(9 : ℤ)} :=
  cancellation_ideal 4 2 5 19 3 7 _ _ (Ideal.mem_span_singleton'.mpr ⟨1, by norm_num⟩)
    (Ideal.mem_span_singleton'.mpr ⟨455, by norm_num⟩) rfl rfl

/-! Adjoint values in `2 × 2` integer matrices. -/

example : ∃ m : Matrix (Fin 2) (Fin 2) ℤ,
    ((2 : ℤ) ^ 7 * 1) • !![1, 2; 0, -1] +
      (1 : ℤ) • (-((2 * 1 : ℤ) • !![1, 2; 0, -1]) + ((2 : ℤ) ^ 6 - 1) • !![0, 1; 1, 0]) =
    (9 : ℤ) • m :=
  cancellation_mem 2 1 1 1 _ _ _ _ ⟨0, by norm_num⟩ ⟨7, by norm_num⟩ rfl rfl

/-! In `ℤ₃`, with `ε` an arbitrary unit. -/

example (ε σ c S p w : ℤ_[3]) (hε : IsUnit ε) (hS : S - σ * c ∈ Ideal.span {(9 : ℤ_[3])}) :
    p * ε ^ 7 * S + σ * (-(p * ε * c) + (ε ^ 6 - 1) * w) ∈ Ideal.span {(9 : ℤ_[3])} :=
  cancellation_ideal ε σ c S p w _ _ hS (padic_unit_pow_six ε hε) rfl rfl

/-! Negative controls: each hypothesis is needed. -/

-- without `S ≡ σc`: `S = 1`, `σ = 0`, `ε = p = 1`
example : ¬ (9 : ℤ) ∣ 1 * 1 ^ 7 * 1 + 0 * (-(1 * 1 * 0) + (1 ^ 6 - 1) * 0) := by decide
-- with twist difference four instead of six, at `ε = 5`
example : ¬ (9 : ℤ) ∣ 1 * 5 ^ 7 * 0 + 1 * (-(1 * 5 * 0) + (5 ^ 4 - 1) * 1) := twist_four_fails
-- with a non-unit `ε = 3`, `ε⁶ ≢ 1`
example : ¬ (9 : ℤ) ∣ 3 ^ 6 - 1 := by decide

/-! Sixth and fourth powers. -/

example : ∀ x : ZMod 9, IsUnit x → x ^ 6 = 1 := zmod9_unit_pow_six
example : (9 : ℤ) ∣ (-5) ^ 6 - 1 := int_pow_six (-5) (by decide)
example : (9 : ℤ) ∣ 17 ^ 6 - 1 := int_pow_six 17 (by decide)
example : (5 : ZMod 9) ^ 4 ≠ 1 := pow_four_fails.1
example : (5 : ℤ_[3]) ^ 4 - 1 ∉ Ideal.span {(9 : ℤ_[3])} := padic_pow_four_fails

/-! Scalar countercheck. -/

example : 3 * ((5 : ℚ) ^ 7 - 5) * (1 / 9) = 3 * 8680 := by norm_num
example : (9 : ℚ) * (1 / 9) = 1 := by norm_num
example : ∃ s : ℚ, (∃ k : ℤ, 3 * ((5 : ℚ) ^ 7 - 5) * s = 3 * k) ∧ ¬ ∃ k : ℤ, 9 * s = 3 * k :=
  scalar_countercheck

#print axioms ReductiveReciprocity.JLScalarPole.cancellation
#print axioms ReductiveReciprocity.JLScalarPole.cancellation_mem
#print axioms ReductiveReciprocity.JLScalarPole.cancellation_ideal
#print axioms ReductiveReciprocity.JLScalarPole.twist_four_fails
#print axioms ReductiveReciprocity.JLScalarPole.zmod9_three_mul_or_pow_six
#print axioms ReductiveReciprocity.JLScalarPole.zmod9_unit_pow_six
#print axioms ReductiveReciprocity.JLScalarPole.int_pow_six
#print axioms ReductiveReciprocity.JLScalarPole.padic_unit_pow_six
#print axioms ReductiveReciprocity.JLScalarPole.pow_four_fails
#print axioms ReductiveReciprocity.JLScalarPole.padic_pow_four_fails
#print axioms ReductiveReciprocity.JLScalarPole.five_seven_minus_five
#print axioms ReductiveReciprocity.JLScalarPole.scalar_countercheck
