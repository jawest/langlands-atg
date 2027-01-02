import ReductiveReciprocity.JLHalfTrace
import Mathlib.Tactic.Abel

open ReductiveReciprocity.JLHalfTrace

namespace JLHalfTraceTests

-- A genuine coboundary with X = I, compatible with any seed unit.
theorem good {R : Type*} [CommRing R] (M : (Block R)ˣ) (ε c : R) :
    Adj 1 1 1 M ε c (c + (1 - ε)) := by
  constructor
  · exact Commute.one_left _
  · simp [add_smul, sub_smul]
    abel

example (M N : (Block ℤ)ˣ) :
    2 * minor 4 7 6 11 = Matrix.trace (1 : Block ℤ) * minor 4 7 2 4 := by
  simpa using ((good M (-1) 4).pair (good N (-3) 7)).2

-- With both cyclotomic values one, a nonzero numerator rules out any blocks.
example {U M N : (Block ℤ)ˣ} {X Y : Block ℤ}
    (h : Adj U X Y M 1 1 0) (k : Adj U X Y N 1 0 1) : False := by
  have bad := (h.pair k).2
  simp [minor] at bad

-- Both shear columns vary, and every pair of rows has a nonzero slope.
-- Three simultaneous rows are impossible regardless of the seed units.
example {U M N P : (Block ℤ)ˣ} {X Y : Block ℤ}
    (h : Adj U X Y M (-1) 0 0) (k : Adj U X Y N (-1) 1 1)
    (l : Adj U X Y P (-1) 2 3) : False := by
  apply kummer_obstruction (a := (1 : ℤ)) (b := 0) (a' := 0) (b' := 1)
    (x := 0) (y := 0) (x₂ := 1) (y₂ := 1) (x₃ := 2) (y₃ := 3)
    (U := U) (M := M) (M₂ := N) (M₃ := P) (X := X) (Y := Y)
    (ε := -1) (ε₂ := -1) (ε₃ := -1)
  · decide
  · decide
  · simp [volume, Matrix.det_fin_three]
  · simpa using h
  · simpa using k
  · simpa using l

#print axioms ReductiveReciprocity.JLHalfTrace.Block
#print axioms ReductiveReciprocity.JLHalfTrace.Adj
#print axioms ReductiveReciprocity.JLHalfTrace.volume
#print axioms Adj.twice
#print axioms Adj.pair
#print axioms Adj.triple
#print axioms kummer_obstruction
#print axioms good

end JLHalfTraceTests
