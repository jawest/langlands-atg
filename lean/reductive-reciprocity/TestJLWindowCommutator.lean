import ReductiveReciprocity.JLWindowCommutator

open ReductiveReciprocity.JLWindowCommutator

#print axioms ReductiveReciprocity.JLWindowCommutator.window
#print axioms ReductiveReciprocity.JLWindowCommutator.corner
#print axioms ReductiveReciprocity.JLWindowCommutator.exchange
#print axioms ReductiveReciprocity.JLWindowCommutator.commutator
#print axioms ReductiveReciprocity.JLWindowCommutator.Present
#print axioms ReductiveReciprocity.JLWindowCommutator.second_witness
#print axioms ReductiveReciprocity.JLWindowCommutator.third_law
#print axioms ReductiveReciprocity.JLWindowCommutator.odd_rigidity

-- A genuine group commutator with the left outer step active.
example : ∃ p v : (Matrix (Fin 4) (Fin 4) ℤ)ˣ,
    (↑(p * v * p⁻¹ * v⁻¹) : Matrix (Fin 4) (Fin 4) ℤ) = corner (-7) := by
  let p : (Matrix (Fin 4) (Fin 4) ℤ)ˣ :=
    ⟨window 1 0 0 0 0 0, window (-1) 0 0 0 0 0,
      by ext i j; fin_cases i <;> fin_cases j <;> decide,
      by ext i j; fin_cases i <;> fin_cases j <;> decide⟩
  let v : (Matrix (Fin 4) (Fin 4) ℤ)ˣ :=
    ⟨window 0 0 0 0 7 0, window 0 0 0 0 (-7) 0,
      by ext i j; fin_cases i <;> fin_cases j <;> decide,
      by ext i j; fin_cases i <;> fin_cases j <;> decide⟩
  refine ⟨p,v,?_⟩
  have hp : Units.coeHom _ p = window 1 0 0 0 0 0 := rfl
  have hv : Units.coeHom _ v = window 0 0 0 0 7 0 := rfl
  simpa using ReductiveReciprocity.JLWindowCommutator.commutator
    (p := p) (v := v) (Units.coeHom (Matrix (Fin 4) (Fin 4) ℤ)) hp hv

-- The right outer step gives the opposite sign despite arbitrary higher entries.
example : window (0 : ℤ) 5 1 11 13 17 * window 0 0 0 7 19 23 =
    corner 7 * (window 0 0 0 7 19 23 * window 0 5 1 11 13 17) := by
  simpa using exchange (0 : ℤ) 5 1 11 13 17 7 19 23

-- Without endpoint asymmetry the two nonzero contributions can cancel.
example : window (1 : ℤ) 0 1 0 0 0 * window 0 0 0 7 7 0 =
    corner 0 * (window 0 0 0 7 7 0 * window 1 0 1 0 0 0) := by
  simpa using exchange (1 : ℤ) 0 1 0 0 0 7 7 0
