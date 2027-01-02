import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

namespace ReductiveReciprocity.JLMixedConjugator

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

def L (c : R) (X Z : A) : Matrix (Fin 4) (Fin 4) A :=
  !![1, 0, 0, 0; c • (1 : A), 1, 0, 0; X, 0, 1, 0; Z, -X, c • (1 : A), 1]

def V (e c : R) (M X Z : A) : Matrix (Fin 4) (Fin 4) A :=
  L c X Z * Matrix.diagonal ![M, e • M, e^2 • M, e^3 • M]

def Q (u b : R) (B : A) : Matrix (Fin 4) (Fin 4) A :=
  !![1, 0, 0, 0; b • (1 : A), u • (1 : A), 0, 0;
    0, 0, 1, 0; B, 0, b • (1 : A), u • (1 : A)]

variable {e c c' u b : R} {X Z Z' B : A} {M : Aˣ}

/-- Sufficient without any faithfulness assumption on the scalar action. -/
theorem intertwine (hc : c' = u*c + (1-e)*b)
    (hz : Z' = u • Z + ((1+e)*b) • X + B - e^3 • (M.val * B * (M⁻¹).val)) :
    Q u b B * V e c M.val X Z = V e c' M.val X Z' * Q u b B := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [Matrix.mul_apply, Fin.sum_univ_succ] <;>
    simp [V, Matrix.mul_diagonal, L, Q, smul_mul_assoc, mul_smul_comm, smul_smul]
  · rw [← add_smul, ← add_smul, hc]
    congr 1
    ring
  · rw [mul_comm e u]
  · rw [hz, sub_mul, add_mul, add_mul, smul_mul_assoc, smul_mul_assoc,
      smul_mul_assoc, mul_assoc (M.val * B), M.inv_mul, mul_one,
      add_mul, one_mul, mul_comm e b, add_smul]
    abel
  · rw [mul_comm e u]
  · rw [← add_smul, ← add_smul, hc]
    congr 1
    ring
  · rw [mul_comm (e^3) u]

/-- Equality against a fixed right factor detects both readings, even
if that factor is singular. Only its first column is needed. -/
theorem readings [FaithfulSMul R A]
    (h : V e c M.val X Z * Q u b B = V e c' M.val X Z' * Q u b B) :
    c = c' ∧ Z = Z' := by
  have h1 := congrArg (fun T : Matrix (Fin 4) (Fin 4) A => T 1 0) h
  have h3 := congrArg (fun T : Matrix (Fin 4) (Fin 4) A => T 3 0) h
  simp only [Matrix.mul_apply, Fin.sum_univ_succ] at h1 h3
  simp [V, Matrix.mul_diagonal, L, Q, smul_mul_assoc, mul_smul_comm, smul_smul] at h1 h3
  rw [Algebra.smul_def, Algebra.smul_def] at h1
  exact ⟨FaithfulSMul.algebraMap_injective R A (M.mul_left_inj.mp h1), h3⟩

theorem intertwine_iff [FaithfulSMul R A] :
    Q u b B * V e c M.val X Z = V e c' M.val X Z' * Q u b B ↔
    c' = u*c + (1-e)*b ∧
      Z' = u • Z + ((1+e)*b) • X + B - e^3 • (M.val * B * (M⁻¹).val) := by
  constructor
  · intro h
    exact readings (M := M) (h.symm.trans (intertwine (M := M) rfl rfl))
  · exact fun h => intertwine h.1 h.2

/-- Composition of two changes of splitting, in their given order. -/
theorem compose (u b v d : R) (B D : A) :
    Q u b B * Q v d D = Q (u*v) (b+u*d) (B+u • D) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Q, Matrix.mul_apply, Fin.sum_univ_succ, smul_mul_assoc, mul_smul_comm,
      smul_smul, add_smul, mul_comm (a := u)]

theorem identity : Q (1 : R) 0 (0 : A) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Q, Matrix.one_apply]

/-- The inverse is defined over the same ring as the given parameters. -/
def conjugator (u : Rˣ) (b : R) (B : A) : (Matrix (Fin 4) (Fin 4) A)ˣ where
  val := Q u.val b B
  inv := Q (u⁻¹).val (-((u⁻¹).val*b)) (-((u⁻¹).val • B))
  val_inv := by
    rw [compose, mul_neg, ← mul_assoc, u.mul_inv, one_mul, smul_neg, smul_smul,
      u.mul_inv, one_smul, add_neg_cancel, add_neg_cancel, identity]
  inv_val := by
    rw [compose, u.inv_mul, neg_add_cancel, neg_add_cancel, identity]

theorem invertible (hu : IsUnit u) (b : R) (B : A) : IsUnit (Q u b B) := by
  obtain ⟨v,rfl⟩ := hu
  exact ⟨conjugator v b B, rfl⟩

end ReductiveReciprocity.JLMixedConjugator
