import ReductiveReciprocity.JLLocalPropagation
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.NormNum

open ReductiveReciprocity.JLOddString ReductiveReciprocity.JLLocalPropagation

example : upper 5 (fun _ => (2 : ℚ)) (fun _ => 0) 4 = 80 := by
  obtain ⟨hu,hl⟩ := zero_second (k := 5) (a := fun _ => (2 : ℚ))
    (b := fun _ => 0) (fun _ _ => rfl) 4 (by decide)
  rw [hu,hl]
  norm_num [Finset.prod_range_succ]

#print axioms ReductiveReciprocity.JLLocalPropagation.zero_second
#print axioms ReductiveReciprocity.JLLocalPropagation.second_exists
#print axioms ReductiveReciprocity.JLLocalPropagation.odd_rigidity
