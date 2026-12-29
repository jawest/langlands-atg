import ReductiveReciprocity.E6Triples

open ReductiveReciprocity.E6Triples

example : triples ([0, 0] : List ℤ) = 0 := by decide
example : triples ([0, 0, 0, 0] : List ℤ) = 4 := by decide
example : triples ([1, 1, -2, -2] : List ℤ) = 2 := by decide
example : triples ([-2, 1, -2, 1] : List ℤ) = 2 := by decide
example : triples e6.reverse = 45 := (triples_perm (List.reverse_perm _)).trans e6_count
example : triples tensor.reverse = 36 := (triples_perm (List.reverse_perm _)).trans tensor_count
example : (0 : Weight) ∉ e6 ∧ (0 : Weight) ∉ tensor := by decide

#print axioms ReductiveReciprocity.E6Triples.pairs_perm
#print axioms ReductiveReciprocity.E6Triples.triples_perm
#print axioms ReductiveReciprocity.E6Triples.pairs_map
#print axioms ReductiveReciprocity.E6Triples.triples_map
#print axioms ReductiveReciprocity.E6Triples.generated
#print axioms ReductiveReciprocity.E6Triples.closed
#print axioms ReductiveReciprocity.E6Triples.orbit
#print axioms ReductiveReciprocity.E6Triples.e6_slots
#print axioms ReductiveReciprocity.E6Triples.tensor_slots
#print axioms ReductiveReciprocity.E6Triples.e6_count
#print axioms ReductiveReciprocity.E6Triples.tensor_count
#print axioms ReductiveReciprocity.E6Triples.distinct
