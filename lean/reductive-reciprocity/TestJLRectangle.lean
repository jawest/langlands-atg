import ReductiveReciprocity.JLRectangle
import Mathlib.Data.Rat.Cast.CharZero
import Mathlib.Algebra.Order.Ring.Rat

open ReductiveReciprocity.JLRectangle Matrix

/-! Regression for `ReductiveReciprocity.JLRectangle`. Commutator iterates are evaluated
directly as integer matrices by `decide`, and compared with the theorems. -/

/-! ## `h = 2`, `n = 4` (five slots), `A = E₃₁` -/

example : (A 2 : Mat ℤ 4) = E 3 1 := rfl

/-- `∂A = E₄₁ - E₃₀`, by direct matrix computation. -/
example : der (A 2 : Mat ℤ 4) = E 4 1 - E 3 0 := by decide

/-- `∂²A = -2 E₄₀`: the term `E₅₁` is out of range and `E_{3,-1}` has a negative column. -/
example : der^[2] (A 2 : Mat ℤ 4) = (-2 : ℤ) • E 4 0 := by decide

example : der^[3] (A 2 : Mat ℤ 4) = 0 := by decide

/-- The same from the theorems: the last iterate is `(-1)^1 C(2,1) E₄₀`. -/
example : der^[2] (A 2 : Mat ℤ 4) = ((-1) ^ 1 * ((2 : ℕ).choose 1 : ℤ)) • E 4 0 :=
  iter_last (h := 2) (n := 4) (by decide) (by decide)

example : der^[3] (A 2 : Mat ℤ 4) = 0 := iter_vanish (n := 4) (by decide)

/-- The binomial formula at `m = 2`, with its out-of-range terms explicit. -/
example : der^[2] (A 2 : Mat ℤ 4) =
    ((1 : ℤ) • E 5 1 + (-2 : ℤ) • E 4 0 + (1 : ℤ) • E 3 (-1)) := by
  rw [iter_eq_sum]; simp [Finset.sum_range_succ]

/-- No wraparound: matrix units with out-of-range indices are zero. -/
example : (E 5 1 : Mat ℤ 4) = 0 ∧ (E 3 (-1) : Mat ℤ 4) = 0 := by decide

/-- Rectangle: the iterates lie in rows `> 2`, columns `< 2`, and multiply to zero. -/
example (m : ℕ) : der^[m] (A 2 : Mat ℤ 4) ∈ rect ℤ 4 2 := iter_mem m

example : der (A 2 : Mat ℤ 4) * der (A 2 : Mat ℤ 4) = 0 :=
  mul_eq_zero_of_mem (iter_mem 1) (iter_mem 1)

example : (A 2 : Mat ℤ 4) * der^[2] (A 2 : Mat ℤ 4) = 0 := by decide

/-- Nonvanishing and independence over `ℚ`: `A, ∂A, ∂²A`. -/
example : der^[2] (A 2 : Mat ℚ 4) ≠ 0 := iter_last_ne_zero (by decide) (by decide)

example : LinearIndependent ℚ (fun m : Fin (4 - 1) => der^[m] (A 2 : Mat ℚ 4)) :=
  iter_linearIndependent (by decide) (by decide)

/-! ## Off-centre: `h = 3`, `n = 5` (six slots), `A = E₄₂` -/

example : der (A 3 : Mat ℤ 5) = E 5 2 - E 4 1 := by decide

example : der^[2] (A 3 : Mat ℤ 5) = (-2 : ℤ) • E 5 1 + E 4 0 := by decide

/-- The last iterate `m = n - 2 = 3` is `(-1)^2 C(3,2) E₅₀ = 3 E₅₀`. -/
example : der^[3] (A 3 : Mat ℤ 5) = (3 : ℤ) • E 5 0 := by decide

example : der^[3] (A 3 : Mat ℤ 5) = ((-1) ^ 2 * ((3 : ℕ).choose 2 : ℤ)) • E 5 0 :=
  iter_last (h := 3) (n := 5) (by decide) (by decide)

example : der^[4] (A 3 : Mat ℤ 5) = 0 := by decide

example : LinearIndependent ℚ (fun m : Fin (5 - 1) => der^[m] (A 3 : Mat ℚ 5)) :=
  iter_linearIndependent (by decide) (by decide)

/-! ## Off-centre: `h = 1`, `n = 4`, `A = E₂₀`: a single string `∂^m A = E_{2+m,0}` -/

example : der^[2] (A 1 : Mat ℤ 4) = E 4 0 := by decide

example : der^[3] (A 1 : Mat ℤ 4) = 0 := by decide

/-! ## The grading preserves the rectangle -/

example (d e : Fin 6 → ℚ) :
    diagonal d * der^[2] (A 3 : Mat ℚ 5) * diagonal e ∈ rect ℚ 5 3 :=
  diagonal_mul_mem d e (iter_mem 2)

#print axioms ReductiveReciprocity.JLRectangle.J_mul_apply
#print axioms ReductiveReciprocity.JLRectangle.mul_J_apply
#print axioms ReductiveReciprocity.JLRectangle.der_apply
#print axioms ReductiveReciprocity.JLRectangle.der_mem
#print axioms ReductiveReciprocity.JLRectangle.der_iterate_mem
#print axioms ReductiveReciprocity.JLRectangle.A_mem
#print axioms ReductiveReciprocity.JLRectangle.iter_mem
#print axioms ReductiveReciprocity.JLRectangle.mul_eq_zero_of_mem
#print axioms ReductiveReciprocity.JLRectangle.diagonal_mul_mem
#print axioms ReductiveReciprocity.JLRectangle.iter_apply
#print axioms ReductiveReciprocity.JLRectangle.iter_eq_sum
#print axioms ReductiveReciprocity.JLRectangle.iter_last
#print axioms ReductiveReciprocity.JLRectangle.iter_vanish
#print axioms ReductiveReciprocity.JLRectangle.iter_apply_witness
#print axioms ReductiveReciprocity.JLRectangle.iter_ne_zero
#print axioms ReductiveReciprocity.JLRectangle.iter_last_ne_zero
#print axioms ReductiveReciprocity.JLRectangle.iter_linearIndependent
