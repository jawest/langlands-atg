import Mathlib.Data.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! A rational orthogonal example where the component of the conjugating
similitude matters even though Frobenius and the multiplier agree. -/

namespace ReductiveReciprocity.Orthogonal

open Matrix

abbrev Mat := Matrix (Fin 4) (Fin 4) ℚ

def J : Mat := !![0,0,0,1; 0,0,1,0; 0,1,0,0; 1,0,0,0]
def R : Mat := !![1/5,0,0,0; 0,1,0,0; 0,0,1,0; 0,0,0,5]
def N : Mat := !![0,0,0,0; 1,0,0,0; 0,0,0,0; 0,0,-1,0]
def H : Mat := !![1,0,0,0; 0,0,1,0; 0,1,0,0; 0,0,0,1]
def N' : Mat := !![0,0,0,0; 0,0,0,0; 1,0,0,0; 0,-1,0,0]

-- Reduce all four coordinates even after simplification has eta-expanded the tail.
@[local simp] private lemma val2 {α : Type*} {n : ℕ} (a : α) (b : Fin (n+2) → α) :
    vecCons a b (2 : Fin (n+3)) = b 1 := rfl
@[local simp] private lemma val3 {α : Type*} (a : α) (b : Fin 3 → α) :
    vecCons a b (3 : Fin 4) = b 2 := rfl

private lemma det_expand (X : Mat) (h1 : X 0 1 = 0) (h2 : X 0 2 = 0) (h3 : X 0 3 = 0) :
    X.det = X 0 0 * (X 1 1 * X 2 2 * X 3 3 - X 1 1 * X 2 3 * X 3 2
      - X 1 2 * X 2 1 * X 3 3 + X 1 2 * X 2 3 * X 3 1
      + X 1 3 * X 2 1 * X 3 2 - X 1 3 * X 2 2 * X 3 1) := by
  rw [det_succ_row_zero, Fin.sum_univ_four]
  simp only [h1, h2, h3, mul_zero, zero_mul, add_zero, Fin.val_zero, pow_zero, one_mul,
    Fin.zero_succAbove, det_fin_three, submatrix_apply]
  rfl

theorem det_H : H.det = -1 := by
  rw [det_expand H rfl rfl rfl]
  norm_num [H]

theorem det_R : R.det = 1 := by
  rw [det_expand R rfl rfl rfl]
  norm_num [R]

local macro "check_entries" : tactic =>
  `(tactic| (ext i j; fin_cases i <;> fin_cases j <;>
    norm_num [J, R, N, H, N', Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]))

theorem symmetric : Jᵀ = J := by check_entries
theorem nondegenerate : J * J = 1 := by check_entries
theorem orthogonal_R : Rᵀ * J * R = J := by check_entries
theorem monodromy_square : N * N = 0 := by check_entries
theorem monodromy_skew : Nᵀ * J + J * N = 0 := by check_entries
theorem frobenius : R * N = (5 : ℚ) • (N * R) := by check_entries
theorem involution : H * H = 1 := by check_entries
theorem orthogonal_H : Hᵀ * J * H = J := by check_entries
theorem commutes_R : H * R = R * H := by check_entries
theorem conjugates : H * N = N' * H := by check_entries
theorem distinct : N' ≠ N := by decide
theorem monodromy_square' : N' * N' = 0 := by check_entries
theorem monodromy_skew' : N'ᵀ * J + J * N' = 0 := by check_entries
theorem frobenius' : R * N' = (5 : ℚ) • (N' * R) := by check_entries

/-- Commuting with Frobenius and monodromy leaves only a middle shear. -/
theorem centralizer_shape (X : Mat) (hr : X * R = R * X) (hn : X * N = N * X) :
    X = !![X 0 0,0,0,0; 0,X 0 0,X 1 2,0; 0,0,X 3 3,0; 0,0,0,X 3 3] := by
  have off (i j : Fin 4) := congrArg (fun Y : Mat => Y i j) hr
  have mon (i j : Fin 4) := congrArg (fun Y : Mat => Y i j) hn
  have e01 := off 0 1
  have e02 := off 0 2
  have e03 := off 0 3
  have e10 := off 1 0
  have e13 := off 1 3
  have e20 := off 2 0
  have e23 := off 2 3
  have e30 := off 3 0
  have e31 := off 3 1
  have e32 := off 3 2
  have a := mon 1 0
  have c := mon 2 0
  have d := mon 3 2
  norm_num [R, N, Matrix.mul_apply, Fin.sum_univ_four] at e01 e02 e03 e10 e13 e20 e23 e30 e31 e32 a c d
  have h01 : X 0 1 = 0 := by linarith only [e01]
  have h02 : X 0 2 = 0 := by linarith only [e02]
  have h03 : X 0 3 = 0 := by linarith only [e03]
  have h10 : X 1 0 = 0 := by linarith only [e10]
  have h13 : X 1 3 = 0 := by linarith only [e13]
  have h20 : X 2 0 = 0 := by linarith only [e20]
  have h23 : X 2 3 = 0 := by linarith only [e23]
  have h30 : X 3 0 = 0 := by linarith only [e30]
  have h31 : X 3 1 = 0 := by linarith only [e31]
  have h32 : X 3 2 = 0 := by linarith only [e32]
  ext i j
  fin_cases i <;> fin_cases j
  · rfl
  · exact h01
  · exact h02
  · exact h03
  · exact h10
  · exact a
  · rfl
  · exact h13
  · exact h20
  · exact c
  · exact d.symm
  · exact h23
  · exact h30
  · exact h31
  · exact h32
  · rfl

/-- The determinant is forced even before imposing invertibility. -/
theorem centralizer_det (X : Mat) (μ : ℚ) (hr : X * R = R * X) (hn : X * N = N * X)
    (hj : Xᵀ * J * X = μ • J) : X.det = μ ^ 2 := by
  have h := congrArg (fun Y : Mat => Y 0 3) hj
  rw [centralizer_shape X hr hn] at h ⊢
  norm_num [J, Matrix.mul_apply, Fin.sum_univ_four] at h
  rw [det_expand _ rfl rfl rfl]
  simp
  rw [← h]
  ring

/-- The entry in row 2, column 3 (one-based indexing) also vanishes in GO. -/
theorem centralizer_shear (X : Mat) (μ : ℚ) (hμ : μ ≠ 0)
    (hr : X * R = R * X) (hn : X * N = N * X) (hj : Xᵀ * J * X = μ • J) :
    X 1 2 = 0 := by
  have h := congrArg (fun Y : Mat => Y 0 3) hj
  have k := congrArg (fun Y : Mat => Y 2 2) hj
  rw [centralizer_shape X hr hn] at h k
  norm_num [J, Matrix.mul_apply, Fin.sum_univ_four] at h k
  have d : X 3 3 ≠ 0 := fun z => hμ (by rw [← h, z, mul_zero])
  exact (mul_eq_zero.mp (show X 1 2 * X 3 3 = 0 by linarith)).resolve_right d

/-- A similitude intertwining the two pairs has the opposite determinant sign. -/
theorem intertwiner_det (Y : Mat) (μ : ℚ) (hr : Y * R = R * Y) (hn : Y * N = N' * Y)
    (hj : Yᵀ * J * Y = μ • J) : Y.det = -(μ ^ 2) := by
  have a : H * N' = N * H := by
    have e := congrArg (fun Z : Mat => H * Z * H) conjugates
    change H * (H * N) * H = H * (N' * H) * H at e
    rw [← mul_assoc H H N, involution, one_mul, mul_assoc H (N' * H) H,
      mul_assoc N' H H, involution, mul_one] at e
    exact e.symm
  have h := centralizer_det (H * Y) μ
    (by rw [mul_assoc, hr, ← mul_assoc, commutes_R, mul_assoc])
    (by rw [mul_assoc, hn, ← mul_assoc, a, mul_assoc])
    (by rw [transpose_mul, mul_assoc Yᵀ Hᵀ J, mul_assoc Yᵀ, ← mul_assoc (Hᵀ * J), orthogonal_H, ← mul_assoc, hj])
  rw [det_mul, det_H, neg_one_mul] at h
  exact neg_eq_iff_eq_neg.mp h

theorem no_proper_intertwiner (Y : Mat) (μ : ℚ) (hμ : μ ≠ 0)
    (hr : Y * R = R * Y) (hn : Y * N = N' * Y) (hj : Yᵀ * J * Y = μ • J) :
    Y.det ≠ μ ^ 2 := by
  rw [intertwiner_det Y μ hr hn hj]
  intro e
  exact pow_ne_zero 2 hμ (by linarith)

end ReductiveReciprocity.Orthogonal
