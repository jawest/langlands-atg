import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
Elementary checks for the HPS Kummer fibre supplement.
Lean 4.19.0, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b.
Only the matrix and residue statements below are formalized.
-/

namespace HPSKummer

open Matrix

variable {K : Type*} [Field K]

def block (a b d : K) : Matrix (Fin 2) (Fin 2) K := !![a, d; d, b]

theorem block_det (a b d : K) :
    (block a b d).det = a * b - d ^ 2 := by
  rw [block, Matrix.det_fin_two_of, pow_two]

theorem block_zero (a b d : K) :
    block a b d = 0 ↔ a = 0 ∧ b = 0 ∧ d = 0 := by
  constructor
  · intro h
    exact ⟨congrArg (fun M => M 0 0) h, congrArg (fun M => M 1 1) h,
      congrArg (fun M => M 0 1) h⟩
  · rintro ⟨rfl, rfl, rfl⟩
    ext i j
    fin_cases i <;> fin_cases j <;> rfl

/-- Nonzero outer product is the elementary rank-one condition over a field. -/
theorem outer_iff (a b d : K) :
    (block a b d ≠ 0 ∧ ∃ x y : Fin 2 → K, block a b d = vecMulVec x y) ↔
      a * b = d ^ 2 ∧ ¬ (a = 0 ∧ b = 0 ∧ d = 0) := by
  constructor
  · rintro ⟨hne, x, y, h⟩
    have hz : (block a b d).det = 0 := by
      rw [h, Matrix.det_fin_two]
      simp only [vecMulVec_apply]
      ring
    rw [block_det, sub_eq_zero] at hz
    exact ⟨hz, fun u => hne ((block_zero a b d).mpr u)⟩
  · rintro ⟨he, hn⟩
    refine ⟨fun h => hn ((block_zero a b d).mp h), ?_⟩
    by_cases ha : a = 0
    · subst a
      have hd : d = 0 := by
        have h : d * d = 0 := by rw [← pow_two, ← he, zero_mul]
        exact (mul_eq_zero.mp h).elim id id
      subst d
      refine ⟨![0, b], ![0, 1], ?_⟩
      ext i j
      fin_cases i <;> fin_cases j <;> simp [block, vecMulVec_apply]
    · have hd : a * (d / a) = d := by
        rw [mul_comm, div_mul_cancel₀ _ ha]
      have hb : d * (d / a) = b := by
        rw [← mul_div_assoc, ← pow_two, ← he, mul_comm a, mul_div_cancel_right₀ _ ha]
      refine ⟨![a, d], ![1, d / a], ?_⟩
      ext i j
      fin_cases i <;> fin_cases j <;> simp [block, vecMulVec_apply, hd, hb]

theorem unit_roots :
    (43^2 : ℕ) % 361 = (43+1) % 361 ∧
    (319^2 : ℕ) % 361 = (319+1) % 361 := by decide

theorem unit_powers :
    (33^18 : ℕ) % 361 = 20 ∧ (3^18 : ℕ) % 361 = 343 ∧
    (43^18 : ℕ) % 361 = 77 ∧ (319^18 : ℕ) % 361 = 286 := by decide

theorem square_control :
    (6^2 : ℕ) % 19 = 17 ∧ (∀ x : Fin 19, x.val^2 % 19 ≠ 8) := by decide

#print axioms block_det
#print axioms block_zero
#print axioms outer_iff
#print axioms unit_roots
#print axioms unit_powers
#print axioms square_control

end HPSKummer
