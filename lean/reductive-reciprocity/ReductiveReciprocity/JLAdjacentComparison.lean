import ReductiveReciprocity.JLLocalPropagation
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Group.Pi.Basic

/-! Consecutive normalized readings in §3 of the JL parity criterion.
The generic inputs Ω are common to both systems. The shift by an integer
comes from the normalized base point where both active readings equal one.
The commutator is taken in the order [p,p_*]. -/

namespace ReductiveReciprocity.JLAdjacentComparison

open JLParityPropagation JLOddString

variable {K : Type*} [Field K] [CharZero K]

/-- Two consecutive admissible shifts recover the sum. The signed
commutator difference distinguishes the ordered pair from its swap. -/
theorem shifted_comparison {x y x' y' : K} (bad : Finset ℤ)
    (prod : ∀ n : ℤ, n ∉ bad →
      (n + x) * (n + y) = (n + x') * (n + y'))
    (comm : y - x = y' - x') : x = x' ∧ y = y' := by
  let s := insert (0 : ℤ) bad
  let m := s.max' ⟨0, Finset.mem_insert_self _ _⟩
  have good (n : ℤ) (hn : m < n) : n ∉ bad :=
    fun h => (not_le.mpr hn) (s.le_max' n (Finset.mem_insert_of_mem h))
  let t := m + 1
  have h := prod t (good t (by omega))
  have h' := prod (t+1) (good _ (by omega))
  rw [Int.cast_add, Int.cast_one] at h'
  have sum : x + y = x' + y' := by
    calc
      x + y = (t + 1 + x) * (t + 1 + y) - (t + x) * (t + y) -
        (2 * (t : K) + 1) := by ring
      _ = x' + y' := by rw [h', h]; ring
  have hx : x = x' := by
    have nz : (2 : K) ≠ 0 := by
      exact_mod_cast (by decide : (2 : ℕ) ≠ 0)
    apply mul_left_cancel₀ nz
    calc
      2 * x = (x + y) - (y - x) := by ring
      _ = 2 * x' := by rw [sum, comm]; ring
  exact ⟨hx, add_left_cancel (hx ▸ sum : x' + y = x' + y')⟩

variable {Ω : Type*} {k : ℕ} {A H : ℕ → Prop} {r : ℕ → Ω → Kˣ}
  {x y : ℕ → Ω → K} {a b : ℕ → K}

/-- H i means a distance-two arrow exists. The inputs are generic
nonvanishing and the multiplier equation, commutator comparison (with
zero unprimed commutator on a missing arrow), and shifted products
on a present arrow. Here x and y are the unprimed and primed systems. -/
def Comparison (k : ℕ) (A H : ℕ → Prop) (r : ℕ → Ω → Kˣ)
    (x y : ℕ → Ω → K) : Prop :=
  (∀ i, i + 1 < k → A i → ∀ p, x i p ≠ 0 ∧ y i p = ↑(ratio r i p) * x i p) ∧
  (∀ i, i + 2 < k → A i → A (i+1) → ∀ p,
    x (i+1) p - x i p = y (i+1) p - y i p ∧
    (¬ H i → x (i+1) p - x i p = 0) ∧
    (H i → ∃ bad : Finset ℤ, ∀ n : ℤ, n ∉ bad →
      (n + x i p) * (n + x (i+1) p) = (n + y i p) * (n + y (i+1) p)))

/-- The first graph law, with the stronger conclusion on a present arrow. -/
theorem consecutive (cmp : Comparison k A H r x y)
    {i : ℕ} (hi : i + 2 < k) (l : A i) (h : A (i+1)) :
    ratio r i = ratio r (i+1) ∧ (H i → ratio r i = 1 ∧ ratio r (i+1) = 1) := by
  by_cases e : H i
  · have pt (p : Ω) : ratio r i p = 1 ∧ ratio r (i+1) p = 1 := by
      obtain ⟨d, _, pr⟩ := cmp.2 i hi l h p
      obtain ⟨bad, hp⟩ := pr e
      obtain ⟨hl, hr⟩ := shifted_comparison bad hp d
      obtain ⟨nl, el⟩ := cmp.1 i (by omega) l p
      obtain ⟨nr, er⟩ := cmp.1 _ hi h p
      constructor
      · apply Units.ext
        apply mul_right_cancel₀ nl
        rw [← el, Units.val_one, one_mul, hl]
      · apply Units.ext
        apply mul_right_cancel₀ nr
        rw [← er, Units.val_one, one_mul, hr]
    have hl : ratio r i = 1 := funext fun p => (pt p).1
    have hr : ratio r (i+1) = 1 := funext fun p => (pt p).2
    exact ⟨hl.trans hr.symm, fun _ => ⟨hl, hr⟩⟩
  · refine ⟨?_, fun he => (e he).elim⟩
    funext p
    obtain ⟨d, z, _⟩ := cmp.2 i hi l h p
    have hx := sub_eq_zero.mp (z e)
    have hy := sub_eq_zero.mp (d.symm.trans (z e))
    obtain ⟨nl, el⟩ := cmp.1 i (by omega) l p
    have er := (cmp.1 _ hi h p).2
    rw [hx, hy] at er
    exact Units.ext (mul_right_cancel₀ nl (el.symm.trans er))

/-- Weight descent remains an input. Variation of even the first of
two active steps suffices to force the local second reading to vanish. -/
theorem second_zero (cmp : Comparison k A H r x y)
    (descent : ∀ i, i + 2 < k → ¬ H i → b i = 0)
    {i : ℕ} (hi : i + 2 < k) (v : Varies A r i) (h : A (i+1)) : b i = 0 :=
  descent i hi fun e => v.2 ((consecutive cmp hi v.1 h).2 e).1

/-- Supply both the pair premise and the first two graph laws to the
local odd-length theorem. The third law still uses the distance-three
commutator argument. -/
theorem odd_rigidity (cmp : Comparison k A H r x y)
    (hk : 3 ≤ k) (ho : k % 2 = 1)
    (hd : Defects k a b) (hn : model k a b ^ k = 0)
    (split : ∀ i, i + 1 < k → ¬ A i → a i = 0)
    (descent : ∀ i, i + 2 < k → ¬ H i → b i = 0)
    (labels : ∀ i, i + 2 < k → H i → r i = r (i+2))
    (three : ∀ i, i + 3 < k → ¬ (A i ↔ A (i+2)) → r i = r (i+3)) :
    ∀ i, i + 1 < k → A i → ratio r i = 1 := by
  apply JLLocalPropagation.odd_rigidity hk ho hd hn split
  · exact fun _ hi v w => second_zero cmp descent hi v w.1
  refine ⟨fun _ hi l h => (consecutive cmp hi l h).1, ?_, three⟩
  intro i hi miss
  apply labels i hi
  by_contra absent
  apply hd i hi
  rw [descent i hi absent]
  rcases miss with l | h
  · rw [split i (by omega) l, zero_mul, sub_zero]
  · rw [split _ hi h, mul_zero, sub_zero]

end ReductiveReciprocity.JLAdjacentComparison
