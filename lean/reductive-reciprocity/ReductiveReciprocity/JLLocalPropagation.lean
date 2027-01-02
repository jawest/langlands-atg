import ReductiveReciprocity.JLOddString
import ReductiveReciprocity.JLParityPropagation
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Tactic.Ring

/-! Connecting the special local logarithm to the parity argument.

The graph laws, the vanishing of a local reading on a split edge, and the
vanishing of the second reading across two variable steps remain inputs.
Neither active parity nor exclusion of full variation is a hypothesis.
-/

namespace ReductiveReciprocity.JLLocalPropagation

open JLOddString JLParityPropagation

variable {K : Type*} [Field K] {k : ℕ} {a b : ℕ → K}

/-- When the second shift vanishes, the upper coordinate is the
number of possible positions of the seed transition times the lower one. -/
theorem zero_second (hb : ∀ i, i + 2 < k → b i = 0)
    (i : ℕ) (hi : i < k) :
    upper k a b i = ((i : K) + 1) * lower k a b i ∧
    lower k a b i = ∏ j ∈ Finset.range i, a j := by
  induction i with
  | zero =>
    simp [upper_zero a b hi, lower, hi, start]
  | succ i ih =>
    obtain ⟨hu, hl⟩ := ih (by omega)
    have step' : lower k a b (i+1) = a i * lower k a b i := by
      cases i with
      | zero => rw [lower_one a b hi, hl]; simp
      | succ j => rw [lower_step a b hi, hb j hi, zero_mul, zero_add]
    constructor
    · rw [upper_step a b hi, step', hu, Nat.cast_succ]
      ring
    · rw [step', hl, Finset.prod_range_succ, mul_comm]

/-- Nonzero local defects and the prescribed nilpotence force some
second shift to be nonzero, with no global assumptions. -/
theorem second_exists [CharZero K] (hk : 3 ≤ k)
    (hd : Defects k a b) (hn : model k a b ^ k = 0) :
    ∃ i, i + 2 < k ∧ b i ≠ 0 := by
  by_contra h
  have hb : ∀ i, i + 2 < k → b i = 0 :=
    fun i hi => Classical.byContradiction fun h' => h ⟨i,hi,h'⟩
  have ha : ∀ j, j + 1 < k → a j ≠ 0 := by
    intro j hj hz
    cases j with
    | zero =>
      apply hd 0 (by omega)
      rw [hb 0 (by omega), hz, zero_mul, sub_zero]
    | succ i =>
      apply hd i hj
      rw [hb i hj, hz, mul_zero, sub_zero]
  have hi : k - 1 < k := by omega
  have aux : ∀ m, m < k → (∏ j ∈ Finset.range m, a j) ≠ 0 := by
    intro m hm
    induction m with
    | zero => simp
    | succ n ih =>
      rw [Finset.prod_range_succ]
      exact mul_ne_zero (ih (by omega)) (ha n hm)
  have hp := aux (k-1) hi
  have hzero : upper k a b (k-1) = 0 := by
    rw [upper, dif_pos hi, show k - 1 + 1 = k by omega, hn]
    rfl
  obtain ⟨hu,hl⟩ := zero_second (a := a) hb _ hi
  rw [hu, hl, ← Nat.cast_succ] at hzero
  exact mul_ne_zero (Nat.cast_ne_zero.mpr (by omega)) hp hzero

/-- In odd length, combine the actual local endomorphism test with
the window laws. Split edges have vanishing first readings; two
varying consecutive edges have vanishing second reading. -/
theorem odd_rigidity [CharZero K] {G : Type*} [Group G]
    {A : ℕ → Prop} {r : ℕ → G}
    (hk : 3 ≤ k) (ho : k % 2 = 1)
    (hd : Defects k a b) (hn : model k a b ^ k = 0)
    (split : ∀ i, i + 1 < k → ¬ A i → a i = 0)
    (pair : ∀ i, i + 2 < k → Varies A r i → Varies A r (i + 1) → b i = 0)
    (laws : Laws k A r) :
    ∀ i, i + 1 < k → A i → ratio r i = 1 := by
  have both := both_active ho hd hn split
  apply exclusion laws (both 0 (by decide)) (both 1 (by decide))
  intro full
  obtain ⟨i, hi, hbi⟩ := second_exists hk hd hn
  exact hbi (pair i hi (full i (by omega)) (full (i+1) hi))

end ReductiveReciprocity.JLLocalPropagation
