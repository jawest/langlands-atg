import ReductiveReciprocity.JLAdjacentComparison
import Mathlib.Data.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Abel

namespace ReductiveReciprocity.JLWindowCommutator

open JLParityPropagation JLOddString

variable {B : Type*} [Ring B]

/-- Three successive steps, two second steps and the extreme entry. -/
def window (a b c d e f : B) : Matrix (Fin 4) (Fin 4) B :=
  !![1, 0, 0, 0; a, 1, 0, 0; d, b, 1, 0; f, e, c, 1]

def corner (z : B) : Matrix (Fin 4) (Fin 4) B := window 0 0 0 0 0 z

theorem exchange (a b c d e f u v w : B) :
    window a b c d e f * window 0 0 0 u v w =
    corner (c*u - v*a) * (window 0 0 0 u v w * window a b c d e f) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [corner, window, Matrix.mul_apply, Fin.sum_univ_succ] <;> abel

variable {G : Type*} [Group G]

/-- The full window of [p,v]. No conditions on the higher entries of p
or on the extreme entry of v are needed. -/
theorem commutator (ρ : G →* Matrix (Fin 4) (Fin 4) B)
    {p v : G} {a b c d e f u t w : B}
    (hp : ρ p = window a b c d e f) (hv : ρ v = window 0 0 0 u t w) :
    ρ (p * v * p⁻¹ * v⁻¹) = corner (c*u - t*a) := by
  rw [mul_assoc (p*v), ← mul_inv_rev, map_mul, map_mul ρ p v, hp, hv,
    exchange, ← hv, ← hp, ← map_mul, mul_assoc, ← map_mul, mul_inv_cancel,
    map_one, mul_one]

variable {K : Type*} [Field K] {k : ℕ} {A : ℕ → Prop}
  {a b : ℕ → K} {V : Set G} {F : ℕ → G → B}

/-- V indexes the elements with no first steps. -/
def Present (V : Set G) (F : ℕ → G → B) (i : ℕ) : Prop :=
  ∃ v ∈ V, F i v ≠ 0

omit [Group G] in
theorem second_witness (hd : Defects k a b)
    (split : ∀ i, i + 1 < k → ¬ A i → a i = 0)
    (descent : ∀ i, i + 2 < k → ¬ Present V F i → b i = 0)
    {i : ℕ} (hi : i + 2 < k) (miss : ¬ A i ∨ ¬ A (i+1)) :
    Present V F i := by
  by_contra absent
  apply hd i hi
  rw [descent i hi absent]
  rcases miss with l | h
  · rw [split i (by omega) l, zero_mul, sub_zero]
  · rw [split _ hi h, mul_zero, sub_zero]

/-- Every in-range four-slot subquotient of the commutator has only
the extreme entry. This tests vanishing through distance two globally
when k ≥ 4. The third-label input concerns any such element. -/
theorem third_law {L : Type*} {r : ℕ → L}
    (hd : Defects k a b)
    (split : ∀ i, i + 1 < k → ¬ A i → a i = 0)
    (descent : ∀ i, i + 2 < k → ¬ Present V F i → b i = 0)
    (ρ : ℕ → G →* Matrix (Fin 4) (Fin 4) B) (p : G) (s : ℕ → B)
    (onStep : ∀ i, i + 1 < k → A i → s i = 1)
    (offStep : ∀ i, i + 1 < k → ¬ A i → s i = 0)
    (base : ∀ i, i + 3 < k → ∃ d e f,
      ρ i p = window (s i) (s (i+1)) (s (i+2)) d e f)
    (deep : ∀ v ∈ V, ∀ i, i + 3 < k → ∃ w,
      ρ i v = window 0 0 0 (F i v) (F (i+1) v) w)
    (labels3 : ∀ g : G, (∀ j, j + 3 < k → ∃ z, ρ j g = corner z) →
      ∀ i, i + 3 < k → ρ i g 3 0 ≠ 0 → r i = r (i+3)) :
    ∀ i, i + 3 < k → ¬ (A i ↔ A (i+2)) → r i = r (i+3) := by
  intro i hi asym
  have witness : ∃ v ∈ V, s (i+2) * F i v - F (i+1) v * s i ≠ 0 := by
    by_cases l : A i
    · have h : ¬ A (i+2) := fun h => asym ⟨fun _ => h, fun _ => l⟩
      obtain ⟨v,hv,nz⟩ := second_witness hd split descent (i := i+1) hi (.inr h)
      exact ⟨v,hv, by simp [onStep i (by omega) l, offStep _ hi h, nz]⟩
    · have h : A (i+2) := by
        by_contra n
        exact asym ⟨fun u => (l u).elim, fun u => (n u).elim⟩
      obtain ⟨v,hv,nz⟩ := second_witness hd split descent (i := i) (by omega) (.inl l)
      exact ⟨v,hv, by simp [offStep i (by omega) l, onStep _ hi h, nz]⟩
  obtain ⟨v,hv,nz⟩ := witness
  have all (j : ℕ) (hj : j + 3 < k) :
      ρ j (p*v*p⁻¹*v⁻¹) = corner (s (j+2) * F j v - F (j+1) v * s j) := by
    obtain ⟨_,_,_,hp⟩ := base j hj
    obtain ⟨_,hw⟩ := deep v hv j hj
    exact commutator (ρ j) hp hw
  apply labels3 (p*v*p⁻¹*v⁻¹) (fun j hj => ⟨_, all j hj⟩) i hi
  rw [all i hi]
  exact nz

/-- The odd-length conclusion with no assumed graph laws. -/
theorem odd_rigidity [CharZero K] {Ω : Type*} {r : ℕ → Ω → Kˣ}
    {x y : ℕ → Ω → K}
    (cmp : JLAdjacentComparison.Comparison k A (Present V F) r x y)
    (hk : 3 ≤ k) (ho : k % 2 = 1)
    (hd : Defects k a b) (hn : model k a b ^ k = 0)
    (split : ∀ i, i + 1 < k → ¬ A i → a i = 0)
    (descent : ∀ i, i + 2 < k → ¬ Present V F i → b i = 0)
    (labels2 : ∀ i, i + 2 < k → Present V F i → r i = r (i+2))
    (ρ : ℕ → G →* Matrix (Fin 4) (Fin 4) B) (p : G) (s : ℕ → B)
    (onStep : ∀ i, i + 1 < k → A i → s i = 1)
    (offStep : ∀ i, i + 1 < k → ¬ A i → s i = 0)
    (base : ∀ i, i + 3 < k → ∃ d e f,
      ρ i p = window (s i) (s (i+1)) (s (i+2)) d e f)
    (deep : ∀ v ∈ V, ∀ i, i + 3 < k → ∃ w,
      ρ i v = window 0 0 0 (F i v) (F (i+1) v) w)
    (labels3 : ∀ g : G, (∀ j, j + 3 < k → ∃ z, ρ j g = corner z) →
      ∀ i, i + 3 < k → ρ i g 3 0 ≠ 0 → r i = r (i+3)) :
    ∀ i, i + 1 < k → A i → ratio r i = 1 :=
  JLAdjacentComparison.odd_rigidity cmp hk ho hd hn split descent labels2
    (third_law hd split descent ρ p s onStep offStep base deep labels3)

end ReductiveReciprocity.JLWindowCommutator
