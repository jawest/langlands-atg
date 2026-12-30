import ReductiveReciprocity.MixedUnitary

/-! Regression checks for the repeated-length image and the mixed matrices. -/

open ReductiveReciprocity.MixedUnitary

-- The two odd columns coincide. Every central-compatible vector still lifts.
example (x : Fin 2 → Bit) (hx : central x = 0) :
    ∃ u, central (pull ![1, 3] ![2, 2] u) = 0 ∧ pull ![1, 3] ![2, 2] u = x := by
  apply (full_image_iff ![1, 3] ![2, 2]).mpr _ x hx
  exact Or.inr ⟨by decide, Or.inl (by decide)⟩

-- Central compatibility alone fails for three coordinates with a repeated length.
example : central ![1, 0, 1] = 0 := by
  norm_num [central, Fin.sum_univ_succ]
  decide

example : ¬ ∃ u, central (pull ![1, 3, 5] ![2, 2, 4] u) = 0 ∧
    pull ![1, 3, 5] ![2, 2, 4] u = ![1, 0, 1] := by
  rw [image_iff]
  intro h
  exact (one_ne_zero : (1 : Bit) ≠ 0) (h.2.2 0 1 rfl rfl rfl)

-- An even-rank index is invisible, even when lengths are distinct.
example : ¬ ∃ u, central (pull ![2, 3] ![2, 3] u) = 0 ∧
    pull ![2, 3] ![2, 3] u = ![1, 1] := by
  rw [image_iff]
  intro h
  exact (one_ne_zero : (1 : Bit) ≠ 0) (h.2.1 0 rfl)

-- A repeated odd pair and an invisible even index can coexist.
example : ∃ u, central (pull ![1, 3, 2] ![2, 2, 1] u) = 0 ∧
    pull ![1, 3, 2] ![2, 2, 1] u = ![1, 1, 0] := by
  refine ⟨fun _ => 1, ?_, ?_⟩
  · norm_num [central, Fin.sum_univ_succ, pull]
    decide
  · funext i
    fin_cases i <;> rfl

-- On evaluation there is no correction for this odd total degree.
example (x : Fin 2 → Bit) :
    (∃ b, central (evaluated ![1, 3] ![2, 1] b) = 0 ∧
      evaluated ![1, 3] ![2, 1] b = x) ↔ x = 0 := by
  apply evaluated_odd
  exact ⟨2, by norm_num [Fin.sum_univ_succ]⟩

-- Finite prescriptions are genuine sets. An empty allowed set blocks completion.
example : ¬ ∃ pick : Unit → Fin 2 → Bit, (∀ v, pick v ∈ (∅ : Set (Fin 2 → Bit))) ∧
    ∃ u, central (pull ![1, 1] ![2, 2] u) = 0 ∧
      (∑ v, pick v) + pull ![1, 1] ![2, 2] u = 0 := by
  rw [completion_iff (allowed := fun _ : Unit => ∅)]
  rintro ⟨_, h, _⟩
  exact h ()

example : powerRank 7 10 8 9 = powerRank 7 9 9 9 + 7 := by
  exact powerRank_gap 7 9 9

example : projected.rank = ordinary.rank := first_ranks.1.trans first_ranks.2.symm

example : (projected ^ 2).rank ≠ (ordinary ^ 2).rank := by
  rw [square_ranks.1, square_ranks.2]
  decide

example : ¬ ∃ S : M4, IsUnit S ∧ S * projected = ordinary * S := by
  rintro ⟨S, hS, he⟩
  exact no_conjugacy S hS he

#print axioms ReductiveReciprocity.MixedUnitary.Bit
#print axioms ReductiveReciprocity.MixedUnitary.pull
#print axioms ReductiveReciprocity.MixedUnitary.pull_cast
#print axioms ReductiveReciprocity.MixedUnitary.central
#print axioms ReductiveReciprocity.MixedUnitary.Compatible
#print axioms ReductiveReciprocity.MixedUnitary.image_iff
#print axioms ReductiveReciprocity.MixedUnitary.compatible_add
#print axioms ReductiveReciprocity.MixedUnitary.many_iff_one
#print axioms ReductiveReciprocity.MixedUnitary.completion_iff
#print axioms ReductiveReciprocity.MixedUnitary.full_image_iff
#print axioms ReductiveReciprocity.MixedUnitary.evaluated
#print axioms ReductiveReciprocity.MixedUnitary.evaluated_image_iff
#print axioms ReductiveReciprocity.MixedUnitary.evaluated_central
#print axioms ReductiveReciprocity.MixedUnitary.evaluated_odd
#print axioms ReductiveReciprocity.MixedUnitary.powerRank
#print axioms ReductiveReciprocity.MixedUnitary.powerRank_gap
#print axioms ReductiveReciprocity.MixedUnitary.first_rank_same
#print axioms ReductiveReciprocity.MixedUnitary.distinguishing_power
#print axioms ReductiveReciprocity.MixedUnitary.M4
#print axioms ReductiveReciprocity.MixedUnitary.Φ
#print axioms ReductiveReciprocity.MixedUnitary.projected
#print axioms ReductiveReciprocity.MixedUnitary.ordinary
#print axioms ReductiveReciprocity.MixedUnitary.phi_mul_inverse
#print axioms ReductiveReciprocity.MixedUnitary.phi_unit
#print axioms ReductiveReciprocity.MixedUnitary.conjugation
#print axioms ReductiveReciprocity.MixedUnitary.gram
#print axioms ReductiveReciprocity.MixedUnitary.first_ranks
#print axioms ReductiveReciprocity.MixedUnitary.projected_square
#print axioms ReductiveReciprocity.MixedUnitary.ordinary_square
#print axioms ReductiveReciprocity.MixedUnitary.square_ranks
#print axioms ReductiveReciprocity.MixedUnitary.cubes
#print axioms ReductiveReciprocity.MixedUnitary.rank_profiles
#print axioms ReductiveReciprocity.MixedUnitary.no_conjugacy
