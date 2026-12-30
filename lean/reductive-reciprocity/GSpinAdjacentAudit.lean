import GSpinAdjacent
open ReductiveReciprocity.GSpinAdjacent
#print axioms translate_injective
#print axioms adjacent_injective
#print axioms stabilizer_iff
#print axioms signs_equal

example (x y : ZMod 5) (h : ({x, x + 1} : Set (ZMod 5)) = {y, y + 1}) : x = y :=
  adjacent_injective (by decide : 2 < 5) h

example (a b : ℤ) (h : a = 1 ∨ a = -1) (hp : a * b = 1) :
    a = -1 ↔ b = -1 := by rw [signs_equal h hp]
