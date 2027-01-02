import ReductiveReciprocity.JLMixedConjugator

open ReductiveReciprocity.JLMixedConjugator

#print axioms ReductiveReciprocity.JLMixedConjugator.L
#print axioms ReductiveReciprocity.JLMixedConjugator.V
#print axioms ReductiveReciprocity.JLMixedConjugator.Q
#print axioms ReductiveReciprocity.JLMixedConjugator.intertwine
#print axioms ReductiveReciprocity.JLMixedConjugator.readings
#print axioms ReductiveReciprocity.JLMixedConjugator.intertwine_iff
#print axioms ReductiveReciprocity.JLMixedConjugator.compose
#print axioms ReductiveReciprocity.JLMixedConjugator.identity
#print axioms ReductiveReciprocity.JLMixedConjugator.conjugator
#print axioms ReductiveReciprocity.JLMixedConjugator.invertible

-- Noncommuting blocks over ℤ. With e = u = b = 1, X = B = E₁₂ and M
-- the swap, the correct Z' is 3E₁₂ - E₂₁. A minus instead of plus
-- in (1+e)bX would incorrectly give E₁₂ - E₂₁.
example :
    let M : Matrix (Fin 2) (Fin 2) ℤ := !![0,1;1,0]
    let X : Matrix (Fin 2) (Fin 2) ℤ := !![0,1;0,0]
    let P := Q (1 : ℤ) 1 X
    let W := V (1 : ℤ) 2 M X
    IsUnit P ∧ P * W 0 = W !![0,3;-1,0] * P ∧ P * W 0 ≠ W !![0,1;-1,0] * P := by
  intro M X P W
  have h : M * M = 1 := by ext i j; fin_cases i <;> fin_cases j <;> decide
  let m : (Matrix (Fin 2) (Fin 2) ℤ)ˣ := ⟨M,M,h,h⟩
  refine ⟨ReductiveReciprocity.JLMixedConjugator.invertible isUnit_one 1 X, ?_, ?_⟩
  · apply intertwine (M := m) (e := (1 : ℤ)) (u := 1) (b := 1) (X := X) (B := X)
      (c := 2) (c' := 2) (Z := 0) (Z' := !![0,3;-1,0])
    · decide
    · change !![0,3;-1,0] = (1 : ℤ) • (0 : Matrix (Fin 2) (Fin 2) ℤ) +
        (((1 : ℤ)+1)*1) • X + X - (1 : ℤ)^3 • (M * X * M)
      ext i j; fin_cases i <;> fin_cases j <;> decide
  · intro eq
    have bad := congrArg (fun T : Matrix (Fin 4) (Fin 4) (Matrix (Fin 2) (Fin 2) ℤ) =>
      T 3 0 0 0) eq
    exact (by decide : (P * W 0) 3 0 0 0 ≠ (W !![0,1;-1,0] * P) 3 0 0 0) bad
