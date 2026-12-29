import ReductiveReciprocity.G2Cubic
import Mathlib.Tactic.NormNum

open ReductiveReciprocity.G2Cubic Polynomial

-- The cubic (U-2)^3 gives seven copies of 1.
example : reciprocal (6 : ℚ) 12 8 = (X-1)^7 := by
  have h : Vieta (6 : ℚ) 12 8 (tr 1) (tr 1) (tr (1*1)) := by norm_num [Vieta, tr]
  rw [reciprocal_of_vieta one_ne_zero one_ne_zero h]
  simp only [pair, one_mul, inv_one, map_one]
  ring

-- The repeated trace -2 is ramified for t ↦ t + t⁻¹.
example : Vieta (-2 : ℚ) (-4) 8 (tr 1) (tr (-1)) (tr (1 * (-1))) := by
  norm_num [Vieta, tr]

-- For the fixed lifts 2 and 3, the third trace 13/6 requires inversion.
example : tr ((2 : ℚ)*3) ≠ 13/6 ∧ tr ((2 : ℚ)*3⁻¹) = 13/6 ∧
    (tr (2 : ℚ))^2 + (tr 3)^2 + (13/6)^2 = tr 2 * tr 3 * (13/6) + 4 := by
  refine ⟨by norm_num [tr], by norm_num [tr], ?_⟩
  exact (third_iff (by norm_num : (2 : ℚ) ≠ 0) (by norm_num : (3 : ℚ) ≠ 0) _).mpr
    (Or.inr (by norm_num [tr]))

section
variable {K : Type*} [Field K] [IsAlgClosed K] [CharZero K]

-- Triple root -1, without selecting a primitive cube root.
example : ∃ x y : K, x ≠ 0 ∧ y ≠ 0 ∧ tr x = -1 ∧ tr y = -1 ∧ tr (x*y) = -1 :=
  recover (by norm_num)

-- Three zero traces violate the coefficient equation.
example : ¬ ∃ x y : K, x ≠ 0 ∧ y ≠ 0 ∧ Vieta 0 0 0 (tr x) (tr y) (tr (x*y)) := by
  rw [← torus_iff]
  norm_num

end

#print axioms ReductiveReciprocity.G2Cubic.vieta_factor
#print axioms ReductiveReciprocity.G2Cubic.third_factor
#print axioms ReductiveReciprocity.G2Cubic.third_iff
#print axioms ReductiveReciprocity.G2Cubic.trace_relation
#print axioms ReductiveReciprocity.G2Cubic.pair_eq
#print axioms ReductiveReciprocity.G2Cubic.reciprocal_of_vieta
#print axioms ReductiveReciprocity.G2Cubic.lift_pair
#print axioms ReductiveReciprocity.G2Cubic.lift_trace
#print axioms ReductiveReciprocity.G2Cubic.recover
#print axioms ReductiveReciprocity.G2Cubic.cubic_roots
#print axioms ReductiveReciprocity.G2Cubic.torus_iff
#print axioms ReductiveReciprocity.G2Cubic.reciprocal_factor
