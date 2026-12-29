import ReductiveReciprocity.G2Character

open ReductiveReciprocity.G2Character

-- Repeated zero weight, a short root and a doubled short root.
example : standard.count (0, 0) = 1 ∧ symmetricSquare.count (0, 0) = 4 ∧
    exteriorCube.count (0, 0) = 5 ∧ exteriorCube.count (1, 0) = 3 ∧
    exteriorCube.count (2, 0) = 1 := by
  unfold standard symmetricSquare exteriorCube
  simp only [Multiset.coe_count]
  decide

-- The diagonal contributes all seven repeated-slot pairs.
example : (pairs.filter fun p => p.1 = p.2).length = 7 := by decide

-- Restrict to a=b, where distinct lattice characters become equal.
example : (exteriorCube.map (fun w => w.1 + w.2)).count 0 = 7 := by
  unfold exteriorCube
  rw [Multiset.map_coe, Multiset.coe_count]
  decide

#print axioms ReductiveReciprocity.G2Character.mem_pairs
#print axioms ReductiveReciprocity.G2Character.mem_triples
#print axioms ReductiveReciprocity.G2Character.slots_nodup
#print axioms ReductiveReciprocity.G2Character.pairs_nodup
#print axioms ReductiveReciprocity.G2Character.triples_nodup
#print axioms ReductiveReciprocity.G2Character.dimensions
#print axioms ReductiveReciprocity.G2Character.character_identity
#print axioms ReductiveReciprocity.G2Character.multiplicity
#print axioms ReductiveReciprocity.G2Character.specialize
