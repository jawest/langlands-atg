import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/- Only the two-by-two linear algebra of the nonsplit residue test. -/
namespace SoudryResidue
variable {K : Type*} [Field K]
def R (t : K) : Matrix (Fin 2) (Fin 2) K := !![0, t; 1, 0]
def M (A B C : K) : Matrix (Fin 2) (Fin 2) K := !![A, B; B, C]

theorem transport (t A B C : K) :
    R t * M A B C * (R t).transpose = M (t^2*C) (t*B) A := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [R, M, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem relation (t A B C : K) (ht : t ≠ 0) :
    R t * M A B C * (R t).transpose = t • M A B C ↔ C = A / t := by
  rw [transport, eq_div_iff ht]
  constructor
  · intro h
    have h' := congrArg (fun X : Matrix (Fin 2) (Fin 2) K => X 1 1) h
    simpa [M, mul_comm, eq_comm] using h'
  · intro h
    rw [← h]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [M] <;> ring

theorem determinant (t A B C : K) (ht : t ≠ 0)
    (h : R t * M A B C * (R t).transpose = t • M A B C) :
    (M A B C).det = A^2/t - B^2 := by
  rw [(relation t A B C ht).mp h, Matrix.det_fin_two]
  simp [M, div_eq_mul_inv]
  ring

#print axioms transport
#print axioms relation
#print axioms determinant
end SoudryResidue
