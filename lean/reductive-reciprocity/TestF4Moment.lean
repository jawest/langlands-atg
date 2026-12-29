import ReductiveReciprocity.F4Moment

open ReductiveReciprocity.F4Moment

-- Odd total rejects half-integral evaluations. Negative signs are included.
example : ¬ (∀ x ∈ signs 1 0 0 0, 2 ∣ x) := by rw [integral_iff]; decide
example : moment ([2,-2,0,0,0,0,0,0,0,0] ++ signs 1 0 0 0) = 24 := by decide
example : ∀ x ∈ signs (-3) 2 0 1, 2 ∣ x := by rw [integral_iff]; decide
example : moment (weights (-3) 2 0 1 (by decide)) = 84 := by decide
example : (weights 0 0 0 0 (by decide)).count 0 = 26 := by decide
example : (weights 1 1 0 0 (by decide)).count 0 = 14 ∧
    (weights 1 1 0 0 (by decide)).count 1 = 6 ∧
    (weights 1 1 0 0 (by decide)).count (-1) = 6 := by decide
example : block = [-12,-10,-8,-6,-4,-2,0,2,4,6,8,10,12] := by decide
example : (block ++ trivialBlock).count 0 = 14 ∧ (block ++ block).count 0 = 2 := by decide
example : moment (block ++ trivialBlock) % 6 = 2 ∧ moment (block ++ block) % 6 = 4 := by decide

#print axioms ReductiveReciprocity.F4Moment.integral_iff
#print axioms ReductiveReciprocity.F4Moment.moment_append
#print axioms ReductiveReciprocity.F4Moment.signs_moment
#print axioms ReductiveReciprocity.F4Moment.doubled_moment
#print axioms ReductiveReciprocity.F4Moment.halve
#print axioms ReductiveReciprocity.F4Moment.length_weights
#print axioms ReductiveReciprocity.F4Moment.weights_moment
#print axioms ReductiveReciprocity.F4Moment.block_sizes
#print axioms ReductiveReciprocity.F4Moment.block_moment
#print axioms ReductiveReciprocity.F4Moment.one_moment
#print axioms ReductiveReciprocity.F4Moment.two_moment
#print axioms ReductiveReciprocity.F4Moment.exclude_blocks
