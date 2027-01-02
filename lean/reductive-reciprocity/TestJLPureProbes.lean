import ReductiveReciprocity.JLPureProbes

open ReductiveReciprocity.JLPureProbes

#print axioms ReductiveReciprocity.JLPureProbes.sandwich_det
#print axioms ReductiveReciprocity.JLPureProbes.sandwich
#print axioms ReductiveReciprocity.JLPureProbes.double_conjugation
#print axioms ReductiveReciprocity.JLPureProbes.power
#print axioms ReductiveReciprocity.JLPureProbes.unipotent_inverse
#print axioms ReductiveReciprocity.JLPureProbes.cancel_cube
#print axioms ReductiveReciprocity.JLPureProbes.pure_seed
#print axioms ReductiveReciprocity.JLPureProbes.first_probe

-- All four entries of N are nonzero. The input does not commute with N
-- and the trace pairing is one, so the output tests the sign and factor.
example :
    let N : Matrix (Fin 2) (Fin 2) ℤ := !![1,1;-1,-1]
    let Y : Matrix (Fin 2) (Fin 2) ℤ := !![0,0;1,0]
    N * Y ≠ Y * N ∧
      (1 + N) * Y * (1 - N) + (1 - N) * Y * (1 + N) - 2 * Y =
        !![-2,-2;2,2] := by
  intro N Y
  have h : N ^ 2 = 0 := by ext i j; fin_cases i <;> fin_cases j <;> decide
  constructor
  · intro e
    exact (by decide : (N * Y) 0 0 ≠ (Y * N) 0 0)
      (congrArg (fun M : Matrix (Fin 2) (Fin 2) ℤ => M 0 0) e)
  · rw [double_conjugation h Y]
    ext i j; fin_cases i <;> fin_cases j <;> decide

-- The same square-zero correction has a concrete fifth root and inverse.
example :
    let X : Matrix (Fin 2) (Fin 2) ℤ := !![1,1;-1,-1]
    (1 + (3 : ℕ) • X) ^ 5 = 1 + (15 : ℕ) • X ∧
      (1 + X) ^ 3 * (1 - (3 : ℕ) • X) = 1 := by
  intro X
  have h : X ^ 2 = 0 := by ext i j; fin_cases i <;> fin_cases j <;> decide
  exact ⟨(cancel_cube h).1, (cancel_cube h).2.1⟩

-- Negative control. Even an invertible seed can spoil cancellation
-- if it does not commute with the square-zero correction.
example :
    let X : Matrix (Fin 2) (Fin 2) ℤ := !![0,1;0,0]
    let M : Matrix (Fin 2) (Fin 2) ℤ := !![1,0;0,-1]
    X ^ 2 = 0 ∧ M * M = 1 ∧
      ((1 + X) * M) ^ 3 * (1 - (3 : ℕ) • X) ≠ M ^ 3 := by
  intro X M
  refine ⟨?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> decide
  · ext i j; fin_cases i <;> fin_cases j <;> decide
  · intro e
    exact (by decide :
      (((1 + X) * M) ^ 3 * (1 - (3 : ℕ) • X) : Matrix (Fin 2) (Fin 2) ℤ) 0 1 ≠
      (M ^ 3 : Matrix (Fin 2) (Fin 2) ℤ) 0 1)
      (congrArg (fun A : Matrix (Fin 2) (Fin 2) ℤ => A 0 1) e)
