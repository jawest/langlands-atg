import ReductiveReciprocity.JLExactExponent

open ReductiveReciprocity.JLExactExponent

namespace ExactExponentTest

theorem n2 : IsGreatest {b : ℕ | b = 0 ∨ HasSlot 2 b} 0 := by
  have en : Even 2 := Nat.even_iff.mpr (by decide)
  apply exact_max
  · exact Or.inl rfl
  · rw [threshold en (by decide)]
    decide

theorem n4 : IsGreatest {b : ℕ | b = 0 ∨ HasSlot 4 b} 1 := by
  have en : Even 4 := Nat.even_iff.mpr (by decide)
  apply exact_max
  · exact Or.inr ((threshold en (by decide)).mpr (by decide))
  · rw [threshold en (by decide)]
    decide

theorem n6 : IsGreatest {b : ℕ | b = 0 ∨ HasSlot 6 b} 1 := by
  have en : Even 6 := Nat.even_iff.mpr (by decide)
  apply exact_max
  · exact Or.inr ((threshold en (by decide)).mpr (by decide))
  · rw [threshold en (by decide)]
    decide

theorem n12 : IsGreatest {b : ℕ | b = 0 ∨ HasSlot 12 b} 2 := by
  have en : Even 12 := Nat.even_iff.mpr (by decide)
  apply exact_max
  · exact Or.inr ((threshold en (by decide)).mpr (by decide))
  · rw [threshold en (by decide)]
    decide

theorem n14 : IsGreatest {b : ℕ | b = 0 ∨ HasSlot 14 b} 1 := by
  have en : Even 14 := Nat.even_iff.mpr (by decide)
  apply exact_max
  · exact Or.inr ((threshold en (by decide)).mpr (by decide))
  · rw [threshold en (by decide)]
    decide

theorem n36 : IsGreatest {b : ℕ | b = 0 ∨ HasSlot 36 b} 3 := by
  have en : Even 36 := Nat.even_iff.mpr (by decide)
  apply exact_max
  · exact Or.inr ((threshold en (by decide)).mpr (by decide))
  · rw [threshold en (by decide)]
    decide

#print axioms left_value
#print axioms right_value
#print axioms slot_iff
#print axioms threshold
#print axioms lower_exponent
#print axioms exact_max
#print axioms n2
#print axioms n4
#print axioms n6
#print axioms n12
#print axioms n14
#print axioms n36

end ExactExponentTest
