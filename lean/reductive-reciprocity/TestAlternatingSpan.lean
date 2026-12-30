import ReductiveReciprocity.AlternatingSpan

open Module ReductiveReciprocity.PrimePower.Alternating

example (C : (Fin 4 → ZMod 3) →ₗ[ZMod 3] (Fin 4 → ZMod 3) →ₗ[ZMod 3] ZMod 3) :
    C ∈ formSpan (ZMod 3) (Fin 4 → ZMod 3) ↔ C.IsAlt :=
  mem_span_iff_alt (by decide) 2 (by simp) C

example : Function.Injective (evaluatePairs (finBasis (ZMod 3) (Fin 6 → ZMod 3))) :=
  evaluatePairs_injective (by decide) 3 (by simp) _

example : Nat.card (Pairs (Fin 4)) = 6 := by
  rw [pairs_card, Fintype.card_fin]
  rfl

example : Nat.card (Pairs (Fin 6)) = 15 := by
  rw [pairs_card, Fintype.card_fin]
  rfl

example {N M : Type*} [Monoid N] [Monoid M] [Finite N]
    (phase : ZMod 3 → M) (hi : Function.Injective phase) (hzero : phase 0 = 1)
    (hadd : ∀ a b, phase (a + b) = phase a * phase b)
    (χ : Forms (ZMod 3) (Fin 4 → ZMod 3) → N →* M)
    (gen : ∀ i j : Fin (finrank (ZMod 3) (Fin 4 → ZMod 3)), i < j → ∃ n, ∀ B,
      χ B n = phase (B.val (finBasis (ZMod 3) (Fin 4 → ZMod 3) i)
        (finBasis (ZMod 3) (Fin 4 → ZMod 3) j))) :
    729 ≤ Nat.card N :=
  kernel_lower_bound (by decide) 2 (by simp) phase hi hzero hadd χ gen

#print axioms ReductiveReciprocity.PrimePower.Alternating.wedgeForm
#print axioms ReductiveReciprocity.PrimePower.Alternating.wedgeForm_apply
#print axioms ReductiveReciprocity.PrimePower.Alternating.form_surjective
#print axioms ReductiveReciprocity.PrimePower.Alternating.shear_difference
#print axioms ReductiveReciprocity.PrimePower.Alternating.wedge_difference
#print axioms ReductiveReciprocity.PrimePower.Alternating.forms_nonempty
#print axioms ReductiveReciprocity.PrimePower.Alternating.wedge_sum
#print axioms ReductiveReciprocity.PrimePower.Alternating.formSpan
#print axioms ReductiveReciprocity.PrimePower.Alternating.form_mem
#print axioms ReductiveReciprocity.PrimePower.Alternating.wedge_mem_span
#print axioms ReductiveReciprocity.PrimePower.Alternating.alt_mem_span
#print axioms ReductiveReciprocity.PrimePower.Alternating.mem_span_iff_alt
#print axioms ReductiveReciprocity.PrimePower.Alternating.Pairs
#print axioms ReductiveReciprocity.PrimePower.Alternating.pair_wedge
#print axioms ReductiveReciprocity.PrimePower.Alternating.evaluatePairs
#print axioms ReductiveReciprocity.PrimePower.Alternating.pair_recovery
#print axioms ReductiveReciprocity.PrimePower.Alternating.evaluatePairs_injective
#print axioms ReductiveReciprocity.PrimePower.Alternating.pairs_card
#print axioms ReductiveReciprocity.PrimePower.Alternating.readout_lower_bound
#print axioms ReductiveReciprocity.PrimePower.Alternating.realize_exponents
#print axioms ReductiveReciprocity.PrimePower.Alternating.kernel_lower_bound
