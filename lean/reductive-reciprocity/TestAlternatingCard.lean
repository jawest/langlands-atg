import ReductiveReciprocity.AlternatingCard

/-!
These tests concern the actual cardinalities. Include the zero-dimensional
case and characteristic two to guard the alternation hypothesis.
-/

open ReductiveReciprocity.PrimePower
open ReductiveReciprocity.PrimePower.Alternating

local instance : Fact (Nat.Prime 5) := ⟨by decide⟩
local instance : Fact (Nat.Prime 7) := ⟨by decide⟩

example : Nat.card (Forms (ZMod 3) (Fin 0 → ZMod 3)) = 1 := count_zero (ZMod 3)

example : Nat.card (Forms (ZMod 2) (Fin 4 → ZMod 2)) = 28 := by
  refine (card_prime_field 2 2).trans ?_
  rw [altCount_succ 2 1, altCount_succ 2 0, altCount_zero]
  rfl

example : Nat.card (Forms (ZMod 3) (Fin 2 → ZMod 3)) = 2 :=
  (card_prime_field 3 1).trans count_degree_three

example : Nat.card (Forms (ZMod 5) (Fin 2 → ZMod 5)) = 4 := by
  refine (card_prime_field 5 1).trans ?_
  rw [altCount_succ 5 0, altCount_zero]
  rfl

example : Nat.card (Forms (ZMod 3) (Fin 4 → ZMod 3)) = 468 := card_four_over_three

example : Nat.card (Forms (ZMod 5) (Fin 4 → ZMod 5)) = 12400 := by
  refine (card_prime_field 5 2).trans ?_
  rw [altCount_succ 5 1, altCount_succ 5 0, altCount_zero]
  rfl

example : Nat.card (Forms (ZMod 7) (Fin 4 → ZMod 7)) = 100548 := by
  refine (card_prime_field 7 2).trans ?_
  rw [altCount_succ 7 1, altCount_succ 7 0, altCount_zero]
  rfl

example : Nat.card (Forms (ZMod 3) (Fin 6 → ZMod 3)) = 9173736 :=
  card_six_over_three

/-- In dimension one the zero form has two valid borders over the field of order three. -/
example :
    Nat.card {f : Module.Dual (ZMod 3) (ZMod 3) //
      (oneBorder f (0 : ZMod 3 →ₗ[ZMod 3] ZMod 3 →ₗ[ZMod 3] ZMod 3)).Nondegenerate} = 2 := by
  have ha : (0 : ZMod 3 →ₗ[ZMod 3] ZMod 3 →ₗ[ZMod 3] ZMod 3).IsAlt := fun _ => rfl
  refine (oneBorder_card ha 0 (by simp) (by simp)).trans ?_
  rw [Nat.card_eq_fintype_card, ZMod.card]
  rfl

#print axioms ReductiveReciprocity.PrimePower.Alternating.Forms
#print axioms ReductiveReciprocity.PrimePower.Alternating.nondegenerate_of_left
#print axioms ReductiveReciprocity.PrimePower.Alternating.pull
#print axioms ReductiveReciprocity.PrimePower.Alternating.pull_apply
#print axioms ReductiveReciprocity.PrimePower.Alternating.formEquiv
#print axioms ReductiveReciprocity.PrimePower.Alternating.firstRow
#print axioms ReductiveReciprocity.PrimePower.Alternating.firstRow_apply
#print axioms ReductiveReciprocity.PrimePower.Alternating.exists_one
#print axioms ReductiveReciprocity.PrimePower.Alternating.split_kernel
#print axioms ReductiveReciprocity.PrimePower.Alternating.split_row
#print axioms ReductiveReciprocity.PrimePower.Alternating.Normalized
#print axioms ReductiveReciprocity.PrimePower.Alternating.normalizeFiber
#print axioms ReductiveReciprocity.PrimePower.Alternating.border
#print axioms ReductiveReciprocity.PrimePower.Alternating.border_apply
#print axioms ReductiveReciprocity.PrimePower.Alternating.border_alt
#print axioms ReductiveReciprocity.PrimePower.Alternating.border_radical
#print axioms ReductiveReciprocity.PrimePower.Alternating.border_nondegenerate_iff
#print axioms ReductiveReciprocity.PrimePower.Alternating.includeTail
#print axioms ReductiveReciprocity.PrimePower.Alternating.tailForm
#print axioms ReductiveReciprocity.PrimePower.Alternating.crossTerm
#print axioms ReductiveReciprocity.PrimePower.Alternating.tail_alt
#print axioms ReductiveReciprocity.PrimePower.Alternating.decompose
#print axioms ReductiveReciprocity.PrimePower.Alternating.recover_border
#print axioms ReductiveReciprocity.PrimePower.Alternating.extendForm
#print axioms ReductiveReciprocity.PrimePower.Alternating.tail_nondegenerate
#print axioms ReductiveReciprocity.PrimePower.Alternating.blockEquiv
#print axioms ReductiveReciprocity.PrimePower.Alternating.rowEquiv
#print axioms ReductiveReciprocity.PrimePower.Alternating.dual_card
#print axioms ReductiveReciprocity.PrimePower.Alternating.nonzero_dual_card
#print axioms ReductiveReciprocity.PrimePower.Alternating.row_card
#print axioms ReductiveReciprocity.PrimePower.Alternating.zero_card
#print axioms ReductiveReciprocity.PrimePower.Alternating.count
#print axioms ReductiveReciprocity.PrimePower.Alternating.count_zero
#print axioms ReductiveReciprocity.PrimePower.Alternating.count_succ
#print axioms ReductiveReciprocity.PrimePower.Alternating.card_forms
#print axioms ReductiveReciprocity.PrimePower.Alternating.forms_finite
#print axioms ReductiveReciprocity.PrimePower.Alternating.fintype_card_forms
#print axioms ReductiveReciprocity.PrimePower.Alternating.card_product
#print axioms ReductiveReciprocity.PrimePower.Alternating.card_prime_field
#print axioms ReductiveReciprocity.PrimePower.Alternating.card_four_over_three
#print axioms ReductiveReciprocity.PrimePower.Alternating.card_six_over_three
#print axioms ReductiveReciprocity.PrimePower.Alternating.oneBorder
#print axioms ReductiveReciprocity.PrimePower.Alternating.oneBorder_apply
#print axioms ReductiveReciprocity.PrimePower.Alternating.oneBorder_alt
#print axioms ReductiveReciprocity.PrimePower.Alternating.oneBorder_iff
#print axioms ReductiveReciprocity.PrimePower.Alternating.radical_generator
#print axioms ReductiveReciprocity.PrimePower.Alternating.ker_finrank
#print axioms ReductiveReciprocity.PrimePower.Alternating.eval_ne_card
#print axioms ReductiveReciprocity.PrimePower.Alternating.oneBorder_card
