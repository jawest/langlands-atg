import ReductiveReciprocity.JLFourDifferences

open ReductiveReciprocity.JLFourDifferences

example (t : ℚ) : Controls t 3 2 3 3 2 0 0 2 (-1) := by
  apply onlyX (x:=1) (y:=0) <;> first | decide | constructor <;> first | decide | ring

example (t : ℚ) : Controls t 1 1 4 1 0 (-2) 0 1 (-2) := by
  apply onlyY (x:=0) (y:=1) <;> first | decide | constructor <;> first | decide | ring

example (t : ℚ) : Controls t 3 1 3 1 (3/2) 0 (3/2) (3/2) (-(3/2)) := by
  apply both (x:=2) (y:=2) <;> first | decide | constructor <;> first | decide | ring

/-- Without the constraints the corner can vanish identically while
both distance-two entries stay equal to one for every nonzero t. -/
theorem hidden_mixing {K : Type*} [Field K] [CharZero K] (t : K) (ht : t ≠ 0) :
    let u := 1 + 2*(t^2)⁻¹
    let M := conjDiag t u 1 1 u
    M 3 0 = 0 ∧ M 2 0 = 1 ∧ M 3 1 = 1 := by
  dsimp only
  rw [entries]
  have h : t^2 * (t^2)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero 2 ht)
  refine ⟨?_,?_,?_⟩
  · simp
  · simp
    exact Eq.trans (by ring) h
  · simp
    exact Eq.trans (by ring) h

#print axioms shift_nilpotent
#print axioms jet_expansion
#print axioms entries
#print axioms onlyX
#print axioms onlyY
#print axioms both
#print axioms uniformControls
#print axioms limits
#print axioms diagonal_rigidity
#print axioms hidden_mixing


-- A genuine nonzero probe with one unmatched diagonal.
example : Conditions (1 : ℚ) 0 3 2 3 3 := by
  apply conditions_of_commute (t := (2 : ℚ)) (by decide) (.inl (by decide))
  show conjDiag _ _ _ _ _ * _ = _ * _
  rw [entries]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [probe, Matrix.mul_apply, Fin.sum_univ_four]

#print axioms ReductiveReciprocity.JLFourDifferences.Four
#print axioms shift
#print axioms jet
#print axioms shift_two
#print axioms shift_three
#print axioms conjDiag
#print axioms Conditions
#print axioms Controls
#print axioms probe
#print axioms conditions_of_commute
#print axioms equal_limits
