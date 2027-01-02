import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-! The mixed trace obstruction for the Jacquet–Langlands parity blocks.
All polynomial identities hold over commutative rings, including residue rings. -/

namespace ReductiveReciprocity.JLBlockTrace

open Matrix

variable {R : Type*} [CommRing R]

abbrev Seed (R : Type*) := Matrix (Fin 2) (Fin 2) R
abbrev Four := Fin 2 ⊕ Fin 2
abbrev Eight := Four ⊕ Four

/-- The linearized two-dimensional identity needs no division by two. -/
theorem traceFree_identity (p M : Seed R) (hp : p.trace = 0) :
    p * M + M * p - M.trace • p = (p * M).trace • (1 : Seed R) := by
  rw [trace_fin_two] at hp
  have h : p 0 0 = -p 1 1 := eq_neg_of_add_eq_zero_left hp
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply, h] <;> ring

/-- Evaluate the seed's monic quadratic on a square matrix of any size. -/
def test {n : Type*} [Fintype n] [DecidableEq n] (M : Seed R) (B : Matrix n n R) :=
  B * B - M.trace • B + M.det • (1 : Matrix n n R)

theorem test_seed (M : Seed R) : test M M = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [test, trace_fin_two, det_fin_two, Matrix.mul_apply, Fin.sum_univ_two,
      Matrix.one_apply] <;> ring

/-- A single four-dimensional parity block. -/
def block (p M : Seed R) : Matrix Four Four R := fromBlocks M 0 (p * M) M

theorem test_block (p M : Seed R) (hp : p.trace = 0) :
    test M (block p M) = fromBlocks 0 0 ((p * M).trace • M) 0 := by
  have h := congrArg (fun A : Seed R => A * M) (traceFree_identity p M hp)
  simp only [sub_mul, add_mul, smul_mul_assoc, one_mul, mul_assoc] at h
  have hM := test_seed M
  unfold test at hM ⊢
  simp only [sub_eq_add_neg] at hM h
  unfold block
  rw [← fromBlocks_one]
  simp only [sub_eq_add_neg, fromBlocks_multiply, fromBlocks_smul, fromBlocks_neg,
    fromBlocks_add, zero_mul, mul_zero, add_zero, zero_add, smul_zero, neg_zero,
    hM, mul_assoc, h]

/-- The lower-left block detects the trace even over a ring with zero divisors. -/
theorem test_block_zero_iff {p M : Seed R} (hp : p.trace = 0) (hM : IsUnit M) :
    test M (block p M) = 0 ↔ (p * M).trace = 0 := by
  rw [test_block p M hp]
  constructor
  · intro h
    have hs : (p * M).trace • M = 0 := congrArg Matrix.toBlocks₂₁ h
    have hi : (p * M).trace • (1 : Seed R) = 0 := by
      apply hM.mul_right_cancel
      rw [smul_mul_assoc, one_mul, hs, zero_mul]
    simpa using congrArg (fun A : Seed R => A 0 0) hi
  · intro h
    rw [h, zero_smul, fromBlocks_zero]

/-- The intertwiner can mix every coordinate. -/
theorem test_transport {n : Type*} [Fintype n] [DecidableEq n]
    {M : Seed R} {A B P : Matrix n n R}
    (hP : IsUnit P) (h : P * A = B * P) (hA : test M A = 0) :
    test M B = 0 := by
  have h₂ : P * (A * A) = B * B * P := by
    rw [← mul_assoc, h, mul_assoc, h, ← mul_assoc]
  have ht : P * test M A = test M B * P := by
    simp only [test, mul_add, mul_sub, add_mul, sub_mul, Matrix.smul_mul,
      Matrix.mul_smul, mul_one, one_mul, h₂, h]
  apply hP.mul_right_cancel
  rw [← ht, hA, mul_zero, zero_mul]

theorem trace_of_block_similarity {p q M : Seed R} {P : Matrix Four Four R}
    (hp : p.trace = 0) (hq : q.trace = 0) (hM : IsUnit M)
    (hP : IsUnit P) (h : P * block p M = block q M * P)
    (hz : (p * M).trace = 0) : (q * M).trace = 0 :=
  (test_block_zero_iff hq hM).mp
    (test_transport hP h ((test_block_zero_iff hp hM).mpr hz))

/-- Two copies of the parity block, in parity order. -/
def pair (p M : Seed R) : Matrix Eight Eight R :=
  fromBlocks (block p M) 0 0 (block p M)

theorem test_pair (p M : Seed R) :
    test M (pair p M) =
      fromBlocks (test M (block p M)) 0 0 (test M (block p M)) := by
  unfold test pair
  rw [← fromBlocks_one]
  simp only [sub_eq_add_neg, fromBlocks_multiply, fromBlocks_smul, fromBlocks_neg,
    fromBlocks_add, zero_mul, mul_zero, add_zero, zero_add, smul_zero, neg_zero]

/-- An arbitrary eight-dimensional similarity preserves vanishing of the mixed trace. -/
theorem trace_of_pair_similarity {p q M : Seed R} {P : Matrix Eight Eight R}
    (hp : p.trace = 0) (hq : q.trace = 0) (hM : IsUnit M)
    (hP : IsUnit P) (h : P * pair p M = pair q M * P)
    (hz : (p * M).trace = 0) : (q * M).trace = 0 := by
  have ha : test M (pair p M) = 0 := by
    rw [test_pair, (test_block_zero_iff hp hM).mpr hz, fromBlocks_zero]
  have hb := test_transport hP h ha
  rw [test_pair] at hb
  exact (test_block_zero_iff hq hM).mp (congrArg Matrix.toBlocks₁₁ hb)

/-- The mixed trace difference has one factor from each perturbation.
This formula keeps the full correction matrices, without choosing residue lifts. -/
theorem trace_difference {p q D F : Seed R} {t u : R}
    (hp : p.trace = 0) (hq : q.trace = 0) (h : q - p = t • F) :
    (q * (1 + u • D)).trace - (p * (1 + u • D)).trace =
      (t * u) * (F * D).trace := by
  rw [← trace_sub, ← sub_mul, mul_add, mul_one, trace_add, trace_sub, hp, hq,
    sub_zero, zero_add, h, Matrix.smul_mul, Matrix.mul_smul, trace_smul, trace_smul]
  simp [mul_assoc]

/-- In characteristic three the singular and mixed tests force a common digit. -/
theorem common_digit {j aS aH aR : R} (h3 : (3 : R) = 0) (hj : j ^ 2 = -1)
    (hs : aH = aR)
    (hm : j * aS - (1 - j) * aH + j * (1 - j) * aR = 0) :
    aS = aH ∧ aH = aR := by
  refine ⟨?_, hs⟩
  rw [hs] at hm ⊢
  have h : j * (aS - aR) = 0 := by
    calc
      _ = (j * aS - (1 - j) * aR + j * (1 - j) * aR)
          - (3 * j - 1 - j ^ 2) * aR := by ring
      _ = 0 := by rw [hm, h3, hj]; ring
  apply sub_eq_zero.mp
  calc
    _ = -(j ^ 2) * (aS - aR) := by rw [hj, neg_neg, one_mul]
    _ = 0 := by rw [pow_two, neg_mul, mul_assoc, h, mul_zero, neg_zero]

end ReductiveReciprocity.JLBlockTrace
