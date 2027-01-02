import ReductiveReciprocity.JLParityPropagation
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Algebra.Group.Int.Defs

open ReductiveReciprocity.JLParityPropagation

namespace JLParityTests

/-- Alternating labels in the infinite cyclic group, in multiplicative notation. -/
def alt (i : ℕ) : Multiplicative ℤ := Multiplicative.ofAdd (↑(i % 2) : ℤ)

/-- The short shift on eight slots has the three edges 1, 3, 5. -/
theorem short_laws : Laws 8 (fun i => i % 2 = 1) alt := by
  refine ⟨?_, ?_, ?_⟩
  · intro i _ h h'
    omega
  · intro i _ _
    unfold alt
    rw [show (i + 2) % 2 = i % 2 by omega]
  · intro i _ h
    exact (h (by omega)).elim

/-- Start at the interior edge, then propagate to both ends and recover
the whole active support. -/
theorem short_shift :
    Varies (fun i => i % 2 = 1) alt 1 ∧ Varies (fun i => i % 2 = 1) alt 5 ∧
    ratio alt 1 = ratio alt 5 ∧
    ∀ j, j + 1 < 8 → ((j % 2 = 1) ↔ 3 % 2 = j % 2) := by
  have h : Varies (fun i => i % 2 = 1) alt 3 := ⟨by decide, by decide⟩
  have nf : ¬ ∀ m, m + 1 < 8 → Varies (fun i => i % 2 = 1) alt m := by
    intro hall
    exact (by decide : ¬ 0 % 2 = 1) (hall 0 (by decide)).1
  have l := propagate short_laws (by decide : 3 + 1 < 8) (by decide : 1 + 1 < 8) (by decide) h
  have r := propagate short_laws (by decide : 3 + 1 < 8) (by decide : 5 + 1 < 8) (by decide) h
  exact ⟨l.1, r.1, l.2.trans r.2.symm, fun _ hj => support short_laws (by decide) h nf hj⟩

/-- Negative control. On four slots with just edge zero active, the consecutive
and step-two laws hold for alternating labels, but propagation fails. -/
theorem missing_step_three :
    (∀ i : ℕ, i + 2 < 4 → i = 0 → i + 1 = 0 → ratio alt i = ratio alt (i + 1)) ∧
    (∀ i : ℕ, i + 2 < 4 → alt i = alt (i + 2)) ∧
    Varies (fun i => i = 0) alt 0 ∧ ¬ Varies (fun i => i = 0) alt 2 ∧
    ¬ Laws 4 (fun i => i = 0) alt := by
  refine ⟨?_, ?_, ⟨rfl, by decide⟩, fun h => (by decide : 2 ≠ 0) h.1, ?_⟩
  · intro i _ _ h
    omega
  · intro i _
    unfold alt
    rw [show (i + 2) % 2 = i % 2 by omega]
  · intro L
    exact (by decide : alt 0 ≠ alt 3) (L.2.2 0 (by decide) (by decide))

/-- Odd length seven, with active edges of both parities and a missing edge.
The remaining local laws force even a distant active ratio to be trivial. -/
example {G : Type*} [Group G] {r : ℕ → G}
    (L : Laws 7 (fun i => i = 0 ∨ i = 2 ∨ i = 5) r) : ratio r 5 = 1 := by
  apply exclusion L ⟨0, by decide, .inl rfl, rfl⟩
    ⟨5, by decide, .inr (.inr rfl), rfl⟩ _ 5 (by decide) (.inr (.inr rfl))
  intro hall
  have h := (hall 1 (by decide)).1
  omega

end JLParityTests

#print axioms ReductiveReciprocity.JLParityPropagation.ratio
#print axioms ReductiveReciprocity.JLParityPropagation.Varies
#print axioms ReductiveReciprocity.JLParityPropagation.Laws
#print axioms ReductiveReciprocity.JLParityPropagation.window
#print axioms ReductiveReciprocity.JLParityPropagation.windows
#print axioms ReductiveReciprocity.JLParityPropagation.propagate
#print axioms ReductiveReciprocity.JLParityPropagation.active_ratio
#print axioms ReductiveReciprocity.JLParityPropagation.full_of_opposite
#print axioms ReductiveReciprocity.JLParityPropagation.support
#print axioms ReductiveReciprocity.JLParityPropagation.exclusion
#print axioms ReductiveReciprocity.JLParityPropagation.odd_exclusion
#print axioms JLParityTests.alt
#print axioms JLParityTests.short_laws
#print axioms JLParityTests.short_shift
#print axioms JLParityTests.missing_step_three
