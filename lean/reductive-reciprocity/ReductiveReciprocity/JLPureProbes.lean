import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

/-! Finite algebra of the pure probes in the four-slot depth argument.
These identities do not assert membership of a root or a conjugate in a
compact Galois image. That requires the separate group-image argument. -/

namespace ReductiveReciprocity.JLPureProbes

open Matrix

section Plane

variable {K : Type*} [CommRing K] {N : Matrix (Fin 2) (Fin 2) K}

/-- The rank-one identity with its determinant error retained. -/
theorem sandwich_det (N Y : Matrix (Fin 2) (Fin 2) K) :
    N * Y * N + N.det • Y.adjugate = (N * Y).trace • N := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [trace_fin_two, det_fin_two, adjugate_fin_two, Matrix.mul_apply,
      Fin.sum_univ_two] <;> ring

theorem sandwich [NoZeroDivisors K] (h : N ^ 2 = 0)
    (Y : Matrix (Fin 2) (Fin 2) K) :
    N * Y * N = (N * Y).trace • N := by
  have hd : N.det = 0 := by
    apply mul_self_eq_zero.mp
    rw [← det_mul, ← pow_two, h, det_zero]
    infer_instance
  simpa only [hd, zero_smul, add_zero] using sandwich_det N Y

/-- Conjugating by 1+N and its inverse 1-N, then subtracting twice
the input, projects onto the line through N up to a scalar. -/
theorem double_conjugation [NoZeroDivisors K] (h : N ^ 2 = 0)
    (Y : Matrix (Fin 2) (Fin 2) K) :
    (1 + N) * Y * (1 - N) + (1 - N) * Y * (1 + N) - 2 * Y =
      ((-2 : K) * (N * Y).trace) • N := by
  rw [MulAction.mul_smul, ← sandwich h Y, neg_smul, two_smul, two_mul]
  simp only [add_mul, sub_mul, mul_sub, mul_add, one_mul, mul_one]
  abel

end Plane

section Correction

variable {A : Type*} [Ring A] {X : A}

/-- The square-zero group law, with no division. -/
theorem power (h : X ^ 2 = 0) (n : ℕ) : (1 + X) ^ n = 1 + n • X := by
  rw [pow_two] at h
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih, mul_add, mul_one, add_mul, one_mul, smul_mul_assoc,
      h, smul_zero, add_zero, succ_nsmul, add_assoc]

theorem unipotent_inverse (h : X ^ 2 = 0) :
    (1 + X) * (1 - X) = 1 ∧ (1 - X) * (1 + X) = 1 := by
  rw [pow_two] at h
  simp only [add_mul, sub_mul, mul_add, mul_sub, one_mul, mul_one, h]
  constructor <;> abel

/-- 1+3X is a concrete fifth root of 1+15X. Its two-sided inverse
1-3X cancels the cubed correction. No fractional powers are postulated. -/
theorem cancel_cube (h : X ^ 2 = 0) :
    (1 + (3 : ℕ) • X) ^ 5 = 1 + (15 : ℕ) • X ∧
    (1 + X) ^ 3 * (1 - (3 : ℕ) • X) = 1 ∧
    (1 - (3 : ℕ) • X) * (1 + X) ^ 3 = 1 := by
  have sq : ((3 : ℕ) • X) ^ 2 = 0 := by
    rw [pow_two, smul_mul_assoc, mul_smul_comm, ← pow_two, h, smul_zero, smul_zero]
  rw [power h 3]
  refine ⟨?_, unipotent_inverse sq⟩
  rw [← power h 3, ← pow_mul, power h]

/-- The seed remains after cancellation, provided the correction commutes
with it. The seed is allowed to be any element of the ambient ring. -/
theorem pure_seed (h : X ^ 2 = 0) {M : A} (hm : Commute X M) :
    ((1 + X) * M) ^ 3 * (1 - (3 : ℕ) • X) = M ^ 3 := by
  have hc : Commute M (1 + X) := (Commute.one_right M).add_right hm.symm
  rw [← hc.eq, hc.mul_pow, mul_assoc, (cancel_cube h).2.1, mul_one]

end Correction

/-- Multiplicative version of the degree-one extraction. Here a and c
are the commuting first- and third-degree exponential factors. The two
displayed factorizations of g and its conjugate are inputs. -/
theorem first_probe {G : Type*} [Group G] {a c s g : G} (h : Commute a c)
    (hg : g = a ^ 2 * c) (hs : s * g * s⁻¹ = a ^ 8 * c ^ 64) :
    g ^ 64 * (s * g * s⁻¹)⁻¹ = a ^ 120 := by
  rw [hs, hg, (h.pow_left 2).mul_pow, ← pow_mul, mul_inv_rev,
    mul_assoc, ← mul_assoc (c ^ 64), mul_inv_cancel, one_mul]
  rw [show (2 : ℕ) * 64 = 120 + 8 by decide, pow_add, mul_assoc, mul_inv_cancel, mul_one]


end ReductiveReciprocity.JLPureProbes
