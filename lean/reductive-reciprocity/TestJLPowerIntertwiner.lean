import ReductiveReciprocity.JLPowerIntertwiner
import Mathlib.Data.Matrix.Notation
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

open Matrix ReductiveReciprocity.JLPowerIntertwiner

#print axioms diagonal_intertwiner
#print axioms ReductiveReciprocity.JLPowerIntertwiner.transport
#print axioms of_power
#print axioms of_power_map
#print axioms conjugator

-- An integral swap intertwines reversed diagonal matrices.
-- Supply the square identity over ℤ and verify separation over ℚ.
example :
    let A : Matrix (Fin 2) (Fin 2) ℤ := !![2,0;0,3]
    let B : Matrix (Fin 2) (Fin 2) ℤ := !![3,0;0,2]
    let Q : Matrix (Fin 2) (Fin 2) ℤ := !![0,1;1,0]
    Q * Q = 1 ∧ Q * A = B * Q := by
  intro A B Q
  constructor
  · ext i j; fin_cases i <;> fin_cases j <;> decide
  apply of_power_map (Int.castRingHom ℚ) (by exact_mod_cast Int.cast_injective)
    (a := ![2,3]) (b := ![3,2]) (N := 2) 1 1
  · simp only [Units.val_one, mul_one, one_mul]
    ext i j
    change ((A i j : ℤ) : ℚ) = _
    fin_cases i <;> fin_cases j <;> norm_num [A, diagonal_apply]
  · simp only [Units.val_one, mul_one, one_mul]
    ext i j
    change ((B i j : ℤ) : ℚ) = _
    fin_cases i <;> fin_cases j <;> norm_num [B, diagonal_apply]
  · intro i j
    fin_cases i <;> fin_cases j <;> norm_num
  · ext i j; fin_cases i <;> fin_cases j <;> decide

-- Collision in a single spectrum. The invertible swap centralizes the square only.
example :
    let A : Matrix (Fin 2) (Fin 2) ℤ := !![1,0;0,-1]
    let Q : Matrix (Fin 2) (Fin 2) ℤ := !![0,1;1,0]
    Q * Q = 1 ∧ Q * A ^ 2 = A ^ 2 * Q ∧ Q * A ≠ A * Q := by
  intro A Q
  refine ⟨?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> decide
  · ext i j; fin_cases i <;> fin_cases j <;> decide
  · intro h
    exact (by decide : (Q * A) 0 1 ≠ (A * Q) 0 1)
      (congrArg (fun M : Matrix (Fin 2) (Fin 2) ℤ => M 0 1) h)
