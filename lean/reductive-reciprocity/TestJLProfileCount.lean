import ReductiveReciprocity.JLProfileCount
import Mathlib.Data.Fin.VecNotation

open ReductiveReciprocity.JLProfileCount

/-- The empty label at depth zero. -/
def a0 : Fin 0 → Fin 3 := fun i => i.elim0

/-! `d = 0`: the six directions modulo three, then `54`, `486`. -/

example : Fintype.card {p : Digits 1 × Digits 1 // Profile 1 0 a0 p} = 6 := by
  rw [profile_card 1 0 (by decide)]; rfl
example : Fintype.card {p : Digits 2 × Digits 2 // Profile 2 0 a0 p} = 54 := by
  rw [profile_card 2 0 (by decide)]; rfl
example : Fintype.card {p : Digits 3 × Digits 3 // Profile 3 0 a0 p} = 486 := by
  rw [profile_card 3 0 (by decide)]; rfl

/-! `d = 1`: `6` at `r = 2` and `54` at `r = 3`, for each of the three labels. -/

example (c : Fin 3) : Fintype.card {p : Digits 2 × Digits 2 // Profile 2 1 ![c] p} = 6 := by
  rw [profile_card 2 1 (by decide)]; rfl
example (c : Fin 3) : Fintype.card {p : Digits 3 × Digits 3 // Profile 3 1 ![c] p} = 54 := by
  rw [profile_card 3 1 (by decide)]; rfl

-- independent brute-force checks
example : Fintype.card {p : Digits 1 × Digits 1 // Profile 1 0 a0 p} = 6 := by decide
example : Fintype.card {p : Digits 2 × Digits 2 // Profile 2 1 ![2] p} = 6 := by decide

/-! Boundary `r ≤ d`: one truncated residue. -/

example : Fintype.card {p : Digits 1 × Digits 1 // Profile 1 2 ![1, 2] p} = 1 :=
  profile_card_boundary 1 2 (by decide) _
example : Fintype.card {p : Digits 2 × Digits 2 // Profile 2 2 ![1, 2] p} = 1 :=
  profile_card_boundary 2 2 le_rfl _
example : Fintype.card {p : Digits 0 × Digits 0 // Profile 0 0 a0 p} = 1 :=
  profile_card_boundary 0 0 le_rfl _

/-! The paper's examples modulo 27: `3j` and `6j` share the profile `d = 1`, `x ≡ 0`, while
`1 + 3j` has label `1` and lies in a disjoint fibre. -/

def x0 : Digits 3 := ![0, 0, 0]
def x1 : Digits 3 := ![1, 0, 0]
def y3 : Digits 3 := ![0, 1, 0]
def y6 : Digits 3 := ![0, 2, 0]

example : Profile 3 1 ![0] (x0, y3) ∧ Profile 3 1 ![0] (x0, y6) := by
  unfold Profile; decide
example : Profile 3 1 ![1] (x1, y3) := by unfold Profile; decide
example : ¬ Profile 3 1 ![0] (x1, y3) :=
  fun h => profile_disjoint_labels 3 1 (by decide) ![1] ![0] (by decide) _
    (by unfold Profile; decide) h

-- different depths are disjoint: `y = 3` has depth one, not depth zero or two
example : ¬ Profile 3 0 a0 (x0, y3) := fun h =>
  profile_disjoint_depths 3 0 1 (by decide) (by decide) a0 ![0] _ h
    (by unfold Profile; decide)
example : ¬ Profile 3 2 ![0, 0] (x0, y3) := by unfold Profile; decide

#print axioms ReductiveReciprocity.JLProfileCount.fixEquiv
#print axioms ReductiveReciprocity.JLProfileCount.card_fix
#print axioms ReductiveReciprocity.JLProfileCount.fixNeEquiv
#print axioms ReductiveReciprocity.JLProfileCount.card_fixNe
#print axioms ReductiveReciprocity.JLProfileCount.card_val_ge
#print axioms ReductiveReciprocity.JLProfileCount.card_ge
#print axioms ReductiveReciprocity.JLProfileCount.card_gt
#print axioms ReductiveReciprocity.JLProfileCount.card_x
#print axioms ReductiveReciprocity.JLProfileCount.card_y
#print axioms ReductiveReciprocity.JLProfileCount.profile_card
#print axioms ReductiveReciprocity.JLProfileCount.profile_card_boundary
#print axioms ReductiveReciprocity.JLProfileCount.profile_disjoint_labels
#print axioms ReductiveReciprocity.JLProfileCount.profile_disjoint_depths
