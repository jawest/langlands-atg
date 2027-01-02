import ReductiveReciprocity.JLCommutingShift
import Mathlib.Algebra.Field.Rat

open ReductiveReciprocity.JLCommutingShift

namespace JLCommutingShiftTests

abbrev Four := ℚ × ℚ × ℚ × ℚ

/-- One nilpotent string of length four. -/
def A : Module.End ℚ Four where
  toFun x := (0, x.1, x.2.1, x.2.2.1)
  map_add' _ _ := by simp
  map_smul' _ _ := by simp

def N := diagonal A A
def J := shift (A ^ 2)

theorem fourth : A ^ 4 = 0 := by
  apply LinearMap.ext
  intro x
  rfl

theorem third : A ^ 3 ≠ 0 := by
  intro h
  have e := congrArg (fun H : Module.End ℚ Four => (H (1, 0, 0, 0)).2.2.2) h
  exact one_ne_zero (show (1 : ℚ) = 0 from e)

/-- The identity matching violates the length-four bound. -/
theorem matched (a : ℚ) (ha : a ≠ 0) :
    (N + a • shift (LinearMap.id : Four →ₗ[ℚ] Four)) ^ 4 ≠ 0 :=
  two_copies (by decide) ha fourth third

/-- At length one the full transfer is still detected. -/
example : (diagonal (0 : Module.End ℚ ℚ) 0 +
    (1 : ℚ) • shift (LinearMap.id : ℚ →ₗ[ℚ] ℚ)) ^ 1 ≠ 0 := by
  apply two_copies (by decide) one_ne_zero (by rw [pow_one])
  intro h
  have e := congrArg (fun H : Module.End ℚ ℚ => H 1) h
  exact one_ne_zero (show (1 : ℚ) = 0 from e)

/-- The transfer A² only matches the first two source positions to the
last two targets. It satisfies the other hypotheses but kills the last layer. -/
theorem truncated :
    N ≠ 0 ∧ N ^ 4 = 0 ∧ N ^ 3 ≠ 0 ∧ J ≠ 0 ∧ J ^ 2 = 0 ∧ N * J = J * N ∧
    J * N ^ 3 = 0 ∧ ∀ a : ℚ, (N + a • J) ^ 4 = 0 := by
  have hN : N ^ 4 = 0 := diagonal_zero fourth fourth
  have hJ : J ^ 2 = 0 := shift_square _
  have hc : N * J = J * N := diagonal_commutes (fun _ => rfl)
  have hl : J * N ^ 3 = 0 := by
    apply LinearMap.ext
    intro x
    rfl
  refine ⟨?_, hN, ?_, ?_, hJ, hc, hl, ?_⟩
  · intro h
    have e := congrArg (fun H : Module.End ℚ (Four × Four) =>
      (H ((1, 0, 0, 0), 0)).1.2.1) h
    exact one_ne_zero (show (1 : ℚ) = 0 from e)
  · intro h
    have e := congrArg (fun H : Module.End ℚ (Four × Four) =>
      (H ((1, 0, 0, 0), 0)).1.2.2.2) h
    exact one_ne_zero (show (1 : ℚ) = 0 from e)
  · intro h
    have e := congrArg (fun H : Module.End ℚ (Four × Four) =>
      (H ((1, 0, 0, 0), 0)).2.2.2.1) h
    exact one_ne_zero (show (1 : ℚ) = 0 from e)
  · intro a
    rw [shift_power (by decide : 1 ≤ 4) hJ hc, hN, show 4 - 1 = 3 by decide,
      hl, smul_zero, add_zero]

end JLCommutingShiftTests

#print axioms ReductiveReciprocity.JLCommutingShift.shift_power
#print axioms ReductiveReciprocity.JLCommutingShift.shifted_ne_zero
#print axioms ReductiveReciprocity.JLCommutingShift.diagonal
#print axioms ReductiveReciprocity.JLCommutingShift.shift
#print axioms ReductiveReciprocity.JLCommutingShift.diagonal_power
#print axioms ReductiveReciprocity.JLCommutingShift.diagonal_zero
#print axioms ReductiveReciprocity.JLCommutingShift.shift_square
#print axioms ReductiveReciprocity.JLCommutingShift.diagonal_commutes
#print axioms ReductiveReciprocity.JLCommutingShift.last_layer
#print axioms ReductiveReciprocity.JLCommutingShift.full_matching
#print axioms ReductiveReciprocity.JLCommutingShift.two_copies
#print axioms JLCommutingShiftTests.Four
#print axioms JLCommutingShiftTests.A
#print axioms JLCommutingShiftTests.N
#print axioms JLCommutingShiftTests.J
#print axioms JLCommutingShiftTests.fourth
#print axioms JLCommutingShiftTests.third
#print axioms JLCommutingShiftTests.matched
#print axioms JLCommutingShiftTests.truncated
