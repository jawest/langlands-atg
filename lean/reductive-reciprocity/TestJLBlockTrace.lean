import ReductiveReciprocity.JLBlockTrace

open ReductiveReciprocity.JLBlockTrace

section
variable {R : Type*} [CommRing R] {p q M : Seed R}

example (hp : p.trace = 0) :
    test M (block p M) = Matrix.fromBlocks 0 0 ((p * M).trace • M) 0 :=
  test_block p M hp

example (hp : p.trace = 0) (hq : q.trace = 0) (hM : IsUnit M)
    (P : (Matrix Eight Eight R)ˣ)
    (h : P.val * pair p M = pair q M * P.val) (hz : (p * M).trace = 0) :
    (q * M).trace = 0 :=
  trace_of_pair_similarity hp hq hM P.isUnit h hz

end

#print axioms traceFree_identity
#print axioms test_seed
#print axioms test_block
#print axioms test_block_zero_iff
#print axioms test_transport
#print axioms trace_of_block_similarity
#print axioms test_pair
#print axioms trace_of_pair_similarity
#print axioms trace_difference
#print axioms common_digit
