import ReductiveReciprocity.JLOddString
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

open ReductiveReciprocity.JLOddString

namespace OddStringTests

/-- Either missing parity gives the same extreme entry at length seven. -/
theorem seven (p : ℕ) (hp : p < 2) :
    upper 7 (fun i => if i % 2 = p then 0 else 1) (fun _ => (2 : ℚ)) 6 = 8 := by
  have hm : Missing 7 (fun i => if i % 2 = p then (0 : ℚ) else 1) p := by
    intro i _ he
    simp [he]
  rw [alternating_product (m := 3) _ hp hm (by decide)]
  norm_num [Finset.prod_range_succ]

/-- A genuine three-slot solution with nonzero defect. -/
theorem three :
    model 3 (fun _ => (1 : ℚ)) (fun _ => -3) ^ 3 = 0 := by
  apply LinearMap.ext
  intro v
  apply Prod.ext <;> funext i <;> fin_cases i <;>
    norm_num [pow_succ, Module.End.mul_apply, model, step]
  ring

example : ∀ p : ℕ, p < 2 → ∃ i : ℕ, i + 1 < 3 ∧ i ≤ 1 ∧ i % 2 = p := by
  apply both_active (by decide) _ three
  · intro i hi h
    omega
  · intro i _
    norm_num

-- Negative control for the defect premise. All edges can be absent
-- when B is zero and the only surviving block is the identity.
theorem zero_defect :
    model 3 (fun _ => (0 : ℚ)) (fun _ => 0) ^ 3 = 0 ∧
    ¬ Defects 3 (fun _ => (0 : ℚ)) (fun _ => 0) := by
  constructor
  · apply LinearMap.ext
    intro v
    apply Prod.ext <;> funext i <;> fin_cases i <;>
      norm_num [pow_succ, Module.End.mul_apply, model, step]
  · intro hd
    exact hd 0 (by decide) (by norm_num)

end OddStringTests

#print axioms ReductiveReciprocity.JLOddString.Slots
#print axioms ReductiveReciprocity.JLOddString.step
#print axioms ReductiveReciprocity.JLOddString.model
#print axioms ReductiveReciprocity.JLOddString.start
#print axioms ReductiveReciprocity.JLOddString.upper
#print axioms ReductiveReciprocity.JLOddString.lower
#print axioms ReductiveReciprocity.JLOddString.upper_zero
#print axioms ReductiveReciprocity.JLOddString.upper_step
#print axioms ReductiveReciprocity.JLOddString.lower_one
#print axioms ReductiveReciprocity.JLOddString.lower_step
#print axioms ReductiveReciprocity.JLOddString.recurrence
#print axioms ReductiveReciprocity.JLOddString.upper_one
#print axioms ReductiveReciprocity.JLOddString.Missing
#print axioms ReductiveReciprocity.JLOddString.Defects
#print axioms ReductiveReciprocity.JLOddString.adjacent_zero
#print axioms ReductiveReciprocity.JLOddString.upper_odd_zero
#print axioms ReductiveReciprocity.JLOddString.even_step
#print axioms ReductiveReciprocity.JLOddString.alternating_product
#print axioms ReductiveReciprocity.JLOddString.extreme_ne_zero
#print axioms ReductiveReciprocity.JLOddString.odd_power_ne_zero
#print axioms ReductiveReciprocity.JLOddString.both_readings
#print axioms ReductiveReciprocity.JLOddString.both_active
#print axioms OddStringTests.seven
#print axioms OddStringTests.three
#print axioms OddStringTests.zero_defect
