import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! The odd-length test for the special logarithm in the JL parity criterion.
The extreme entry is computed from powers of an actual endomorphism of two
copies of the k-dimensional slot space. No path-count assumption is needed. -/

namespace ReductiveReciprocity.JLOddString

variable {K : Type*} [Field K] {k i : ℕ}

abbrev Slots (K : Type*) (k : ℕ) := Fin k → K

/-- On basis vectors the step sends e_i to c_i e_(i+d), truncated at k. -/
def step (k d : ℕ) (c : ℕ → K) : Module.End K (Slots K k) where
  toFun x j := if h : d ≤ j.val then c (j.val - d) * x ⟨j.val - d, by omega⟩ else 0
  map_add' x y := by
    ext j
    by_cases h : d ≤ j.val <;> simp [h, mul_add]
  map_smul' s x := by
    ext j
    by_cases h : d ≤ j.val <;> simp [h, mul_left_comm]

/-- The block operator [[A,I],[B,A]], with upper component first. -/
def model (k : ℕ) (a b : ℕ → K) : Module.End K (Slots K k × Slots K k) where
  toFun p := (step k 1 a p.1 + p.2, step k 2 b p.1 + step k 1 a p.2)
  map_add' p q := by simp [add_add_add_comm]
  map_smul' s p := by simp [smul_add]

def start (K : Type*) [Field K] (k : ℕ) : Slots K k × Slots K k :=
  (0, fun j => if j.val = 0 then 1 else 0)

/-- Upper slot i after i+1 moves from lower slot zero. -/
def upper (k : ℕ) (a b : ℕ → K) (i : ℕ) : K :=
  if h : i < k then ((model k a b ^ (i + 1)) (start K k)).1 ⟨i, h⟩ else 0

/-- Lower slot i after i moves. -/
def lower (k : ℕ) (a b : ℕ → K) (i : ℕ) : K :=
  if h : i < k then ((model k a b ^ i) (start K k)).2 ⟨i, h⟩ else 0

variable (a b : ℕ → K)

theorem upper_zero (h : 0 < k) : upper k a b 0 = 1 := by
  simp [upper, h, model, start, step]

theorem upper_step (h : i + 1 < k) :
    upper k a b (i + 1) = a i * upper k a b i + lower k a b (i + 1) := by
  unfold upper lower
  rw [dif_pos h, dif_pos (show i < k by omega), dif_pos h, pow_succ', Module.End.mul_apply]
  simp [model, step]

theorem lower_one (h : 1 < k) : lower k a b 1 = a 0 := by
  simp [lower, h, model, step, start]

theorem lower_step (h : i + 2 < k) :
    lower k a b (i + 2) = b i * upper k a b i + a (i + 1) * lower k a b (i + 1) := by
  unfold upper lower
  rw [dif_pos h, dif_pos (show i < k by omega), dif_pos (show i + 1 < k by omega)]
  rw [pow_succ' (model k a b) (i + 1), Module.End.mul_apply]
  simp [model, step]

/-- Eliminate the lower row. The coefficient of the earlier term is
precisely the local defect. -/
theorem recurrence (h : i + 2 < k) :
    upper k a b (i + 2) = 2 * a (i + 1) * upper k a b (i + 1) +
      (b i - a i * a (i + 1)) * upper k a b i := by
  rw [upper_step a b h, lower_step a b h,
    upper_step a b (show i + 1 < k by omega)]
  ring

theorem upper_one (h : 1 < k) : upper k a b 1 = 2 * a 0 := by
  rw [upper_step a b (i := 0) h, lower_one a b h, upper_zero a b (by omega)]
  ring

variable {a b : ℕ → K} {m p : ℕ}

/-- All admissible adjacent coefficients of parity p vanish. -/
def Missing (k : ℕ) (a : ℕ → K) (p : ℕ) : Prop :=
  ∀ i, i + 1 < k → i % 2 = p → a i = 0

def Defects (k : ℕ) (a b : ℕ → K) : Prop :=
  ∀ i, i + 2 < k → b i - a i * a (i + 1) ≠ 0

theorem adjacent_zero (hp : p < 2) (hm : Missing k a p) (h : i + 2 < k) :
    a i * a (i + 1) = 0 := by
  by_cases he : i % 2 = p
  · rw [hm i (by omega) he, zero_mul]
  · rw [hm (i + 1) h (by omega), mul_zero]

/-- When even edges vanish, the odd upper readings vanish inductively. -/
theorem upper_odd_zero (b : ℕ → K) (hm : Missing k a 0) (h : 2 * m + 1 < k) :
    upper k a b (2 * m + 1) = 0 := by
  induction m with
  | zero => rw [upper_one a b h, hm 0 h rfl, mul_zero]
  | succ m ih =>
    rw [show 2 * (m + 1) + 1 = 2 * m + 1 + 2 by omega]
    rw [recurrence a b (by omega), hm (2 * m + 1 + 1) (by omega) (by omega),
      ih (by omega), mul_zero, zero_mul, mul_zero, add_zero]

/-- Either missing parity kills the middle term at an even destination. -/
theorem even_step (b : ℕ → K) (hp : p < 2) (hm : Missing k a p) (h : 2 * m + 2 < k) :
    upper k a b (2 * m + 2) = b (2 * m) * upper k a b (2 * m) := by
  rw [recurrence a b h, adjacent_zero hp hm h, sub_zero]
  rcases (show p = 0 ∨ p = 1 by omega) with rfl | rfl
  · rw [upper_odd_zero b hm (by omega), mul_zero, zero_add]
  · rw [hm (2 * m + 1) h (by omega), mul_zero, zero_mul, zero_add]

/-- Closed formula for the upper entry after 2m+1 moves. -/
theorem alternating_product (b : ℕ → K) (hp : p < 2) (hm : Missing k a p)
    (h : 2 * m < k) : upper k a b (2 * m) = ∏ j ∈ Finset.range m, b (2 * j) := by
  induction m with
  | zero => simp [upper_zero a b (show 0 < k by omega)]
  | succ m ih =>
    rw [Nat.mul_succ] at h ⊢
    rw [even_step b hp hm h, ih (by omega), Finset.prod_range_succ, mul_comm]

theorem extreme_ne_zero (hd : Defects k a b) (hp : p < 2) (hm : Missing k a p)
    (h : 2 * m < k) : upper k a b (2 * m) ≠ 0 := by
  induction m with
  | zero => simp [upper_zero a b (show 0 < k by omega)]
  | succ m ih =>
    rw [Nat.mul_succ] at h ⊢
    have hb := hd (2 * m) h
    rw [adjacent_zero hp hm h, sub_zero] at hb
    rw [even_step b hp hm h]
    exact mul_ne_zero hb (ih (by omega))

/-- In odd length the extreme entry obstructs the prescribed nilpotence. -/
theorem odd_power_ne_zero (hd : Defects (2 * m + 1) a b) (hp : p < 2)
    (hm : Missing (2 * m + 1) a p) :
    model (2 * m + 1) a b ^ (2 * m + 1) ≠ 0 := by
  intro he
  apply extreme_ne_zero hd hp hm (show 2 * m < 2 * m + 1 by omega)
  rw [upper, dif_pos (by omega), he]
  rfl

/-- Every parity has an actual nonzero local reading. -/
theorem both_readings (hd : Defects (2 * m + 1) a b)
    (hn : model (2 * m + 1) a b ^ (2 * m + 1) = 0) (hp : p < 2) :
    ∃ i, i + 1 < 2 * m + 1 ∧ a i ≠ 0 ∧ i % 2 = p := by
  by_contra h
  apply odd_power_ne_zero hd hp _ hn
  intro i hi he
  by_contra ha
  exact h ⟨i, hi, ha, he⟩

/-- The activity interface used in the parity propagation argument.
The only global input is that a split edge has zero local reading. -/
theorem both_active {active : ℕ → Prop} (hk : k % 2 = 1)
    (hd : Defects k a b) (hn : model k a b ^ k = 0)
    (split : ∀ i, i + 1 < k → ¬ active i → a i = 0) :
    ∀ p : ℕ, p < 2 → ∃ i, i + 1 < k ∧ active i ∧ i % 2 = p := by
  obtain ⟨m, rfl⟩ : ∃ m, k = 2 * m + 1 := ⟨k / 2, by omega⟩
  intro p hp
  obtain ⟨i, hi, ha, he⟩ := both_readings hd hn hp
  exact ⟨i, hi, Classical.byContradiction fun h => ha (split i hi h), he⟩

end ReductiveReciprocity.JLOddString
