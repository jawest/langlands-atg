import ReductiveReciprocity.Orientation
import Mathlib.Tactic.NormNum

open Matrix ReductiveReciprocity.Orientation

namespace OrientationTest

private def reflection (d : ℕ) : Matrix (Fin d) (Fin d) ℚ :=
  diagonal (fun i => if i.val = 0 then -1 else 1)

private theorem isometry (d : ℕ) :
    (reflection d)ᵀ * 1 * reflection d = 1 := by
  rw [reflection, diagonal_transpose, mul_one, diagonal_mul_diagonal]
  refine Eq.trans ?_ (diagonal_one (n := Fin d) (α := ℚ))
  apply congrArg (diagonal : (Fin d → ℚ) → Matrix (Fin d) (Fin d) ℚ)
  funext i
  split <;> simp

-- A nonzero square-zero operator whose sign changes under the reflection.
private def T : Matrix (Fin 7) (Fin 7) ℚ :=
  Matrix.of fun i j => if i = 0 ∧ j = 1 then 1 else 0

example : T ≠ 0 ∧ T * T = 0 := by
  constructor
  · intro h
    have e : (1 : ℚ) = 0 := congrArg (fun Z => Z 0 1) h
    exact one_ne_zero e
  · ext i j
    simp [T, Matrix.mul_apply, Fin.sum_univ_succ]

example : Intertwines 1 (fun _ : Unit => 1) (fun _ => 1) T (-T) (-(reflection 7)) ∧
    (-(reflection 7)).det = 1 := by
  apply correct_negative
  · rw [Fintype.card_fin]
    exact ⟨3, rfl⟩
  · refine ⟨isometry 7, by simp, ?_⟩
    ext i j
    rw [reflection, diagonal_mul, neg_mul, neg_apply, mul_diagonal]
    by_cases h : i = 0 ∧ j = 1
    · obtain ⟨rfl, rfl⟩ := h
      norm_num [T]
    · simp [T, h]
  · norm_num [reflection, det_diagonal, Fin.prod_univ_succ]

-- The same reflection in even rank stays improper after negation.
example : (-(reflection 4)).det = -1 ∧ (-(reflection 4)).det ≠ 1 := by
  have h : Intertwines 1 (fun _ : Unit => 1) (fun _ => 1) 0 0 (reflection 4) :=
    ⟨isometry 4, by simp, by simp⟩
  have e : Even (Fintype.card (Fin 4)) := by rw [Fintype.card_fin]; exact ⟨2, rfl⟩
  rw [(even_obstruction e h).2]
  norm_num [reflection, det_diagonal, Fin.prod_univ_succ]

end OrientationTest

#print axioms ReductiveReciprocity.Orientation.Intertwines.neg
#print axioms ReductiveReciprocity.Orientation.det_sign
#print axioms ReductiveReciprocity.Orientation.correct_negative
#print axioms ReductiveReciprocity.Orientation.proper
#print axioms ReductiveReciprocity.Orientation.proper_sign_independent
#print axioms ReductiveReciprocity.Orientation.even_obstruction
