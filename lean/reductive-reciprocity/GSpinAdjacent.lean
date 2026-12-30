import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Set.Insert

/-! Finite consequences used for the two adjacent ramification primes.
The product of residue signs is assumed. No reciprocity theorem is used here. -/

namespace ReductiveReciprocity.GSpinAdjacent

/-- Translates of the unordered support {0,d} are distinct if 2d is nonzero. -/
theorem translate_injective {G : Type*} [AddGroup G] (d : G) (hd : d + d ≠ 0) :
    Function.Injective (fun x : G => ({x, x + d} : Set G)) := by
  intro x y h
  change ({x, x + d} : Set G) = {y, y + d} at h
  have hx : x ∈ ({y, y + d} : Set G) := by rw [← h]; simp
  have hy : y ∈ ({x, x + d} : Set G) := by rw [h]; simp
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy
  rcases hx with hxy | hxy
  · exact hxy
  rcases hy with hyx | hyx
  · exact hyx.symm
  exfalso
  apply hd
  apply add_left_cancel (a := x)
  rw [add_zero, ← add_assoc, ← hyx, ← hxy]

/-- Every cyclic length greater than two works, including even lengths. -/
theorem adjacent_injective {m : ℕ} (hm : 2 < m) :
    Function.Injective (fun x : ZMod m => ({x, x + 1} : Set (ZMod m))) := by
  apply translate_injective
  intro h
  have hv := ZMod.val_natCast_of_lt hm
  have hc : ((2 : ℕ) : ZMod m) = 0 := by
    simpa only [Nat.cast_ofNat, one_add_one_eq_two] using h
  rw [hc, ZMod.val_zero] at hv
  exact (by decide : (0 : ℕ) ≠ 2) hv

theorem stabilizer_iff {m : ℕ} (hm : 2 < m) (t : ZMod m) :
    ({t, t + 1} : Set (ZMod m)) = {0, 1} ↔ t = 0 := by
  constructor
  · intro h
    apply adjacent_injective hm
    simpa only [zero_add] using h
  · rintro rfl
    rw [zero_add]

/-- Applied to the two residue symbols after Hilbert reciprocity. -/
theorem signs_equal {a b : ℤ} (ha : a = 1 ∨ a = -1) (hab : a * b = 1) :
    a = b := by
  rcases ha with rfl | rfl
  · simpa using hab.symm
  · rw [neg_one_mul] at hab
    omega

end ReductiveReciprocity.GSpinAdjacent
