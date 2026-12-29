import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Ring.Parity

/-! Correcting the orientation of a matrix intertwining two families and monodromy. -/

namespace ReductiveReciprocity.Orientation

open Matrix

variable {K n ι : Type*} [Field K] [Fintype n] [DecidableEq n]
variable {J X : Matrix n n K} {r s : ι → Matrix n n K} {N M : Matrix n n K}

/-- A common Gram matrix, with no requirement that the two actions coincide. -/
structure Intertwines (J : Matrix n n K) (r s : ι → Matrix n n K)
    (N M X : Matrix n n K) : Prop where
  form : Xᵀ * J * X = J
  action : ∀ i, X * r i = s i * X
  monodromy : X * N = M * X

omit [DecidableEq n] in
theorem Intertwines.neg (h : Intertwines J r s N M X) : Intertwines J r s N M (-X) := by
  constructor
  · rw [transpose_neg, neg_mul, neg_mul_neg, h.form]
  · intro i
    rw [neg_mul, mul_neg, h.action]
  · rw [neg_mul, mul_neg, h.monodromy]

theorem det_sign (hj : J.det ≠ 0) (form : Xᵀ * J * X = J) :
    X.det = 1 ∨ X.det = -1 := by
  have h := congrArg Matrix.det form
  rw [det_mul, det_mul, det_transpose, mul_comm X.det J.det, mul_assoc] at h
  exact mul_self_eq_one_iff.mp (mul_left_cancel₀ hj (h.trans (mul_one _).symm))

/-- Multiplying by the central minus identity preserves both intertwining
equations and corrects an improper isometry in odd dimension. -/
theorem correct_negative (odd : Odd (Fintype.card n))
    (h : Intertwines J r s N M X) (hd : X.det = -1) :
    Intertwines J r s N M (-X) ∧ (-X).det = 1 := by
  exact ⟨h.neg, by rw [det_neg, odd.neg_one_pow, hd, neg_mul_neg, one_mul]⟩

/-- In odd dimension the determinant itself selects a proper representative. -/
theorem proper (odd : Odd (Fintype.card n)) (hj : J.det ≠ 0)
    (h : Intertwines J r s N M X) :
    Intertwines J r s N M (X.det • X) ∧ (X.det • X).det = 1 := by
  rcases det_sign hj h.form with e | e
  · rw [e, one_smul]
    exact ⟨h, e⟩
  · rw [e, neg_smul, one_smul]
    exact correct_negative odd h e

/-- Switching the input sign gives the same corrected matrix. -/
theorem proper_sign_independent (odd : Odd (Fintype.card n)) (Y : Matrix n n K) :
    (-Y).det • (-Y) = Y.det • Y := by
  rw [det_neg, odd.neg_one_pow, neg_one_mul, neg_smul, smul_neg, neg_neg]

/-- In even dimension the same sign correction cannot alter the determinant. -/
theorem even_obstruction (even : Even (Fintype.card n)) (h : Intertwines J r s N M X) :
    Intertwines J r s N M (-X) ∧ (-X).det = X.det :=
  ⟨h.neg, by rw [det_neg, even.neg_one_pow, one_mul]⟩

end ReductiveReciprocity.Orientation
