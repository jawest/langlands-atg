import ReductiveReciprocity.E7Weights

open ReductiveReciprocity.E7Weights

example : e7.reverse.Perm e7 := List.reverse_perm _
example : (0 : W) ∉ e7 := by decide
example : ∃ x ∈ e7, -x ∈ e7 :=
  ⟨pair 0 1, by decide, opposite (by decide)⟩
example : ¬ (e7.map (AddMonoidHom.id W)).Perm (dual.map (AddMonoidHom.id W)) :=
  (exclude_cubes _ _ (fun _ _ h => h)).2
example : sym2 ([1,1,2] : List ℤ) = [2,2,3,2,3,4] := by decide
example : (tensor vector7 sym7).length = 56 := by decide
example : (tensor vector7 sym7).Nodup := by decide
example : (0,0,0) ∈ vector7 ∧ (1,0,0) ∈ vector7 ∧ (-1,0,0) ∈ vector7 := by decide

#print axioms ReductiveReciprocity.E7Weights.sphere
#print axioms ReductiveReciprocity.E7Weights.slots
#print axioms ReductiveReciprocity.E7Weights.radii
#print axioms ReductiveReciprocity.E7Weights.e7_simple
#print axioms ReductiveReciprocity.E7Weights.cube_simple
#print axioms ReductiveReciprocity.E7Weights.centered
#print axioms ReductiveReciprocity.E7Weights.basis_differences
#print axioms ReductiveReciprocity.E7Weights.opposite
#print axioms ReductiveReciprocity.E7Weights.missing
#print axioms ReductiveReciprocity.E7Weights.exclude_midpoint
#print axioms ReductiveReciprocity.E7Weights.exclude_unpaired
#print axioms ReductiveReciprocity.E7Weights.exclude_cubes
#print axioms ReductiveReciprocity.E7Weights.exclude_tensor
#print axioms ReductiveReciprocity.E7Weights.exclude_sym7
#print axioms ReductiveReciprocity.E7Weights.exclude_sym2
#print axioms ReductiveReciprocity.E7Weights.exclude_vector7
