import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.CharZero.Defs
import Mathlib.LinearAlgebra.LinearIndependent.Defs

/-!
# The embedded polynomial module in a square-zero rectangle

§1 of `research/reductive-reciprocity/INNER-SPEH-INTEGRAL-FORMS.md`. Matrices have slots
`0, …, n` and `J e_j = e_{j+1}` is the lower shift, so `J a b = 1` exactly when
`a = b + 1`. Let `∂Y = J Y - Y J` and `A = E_{h+1,h-1}` with `1 ≤ h < n`.

* `der_mem`, `iter_mem`: `∂` preserves support in rows `> h` and columns `< h`. This
  rectangle `rect h` squares to zero (`mul_eq_zero_of_mem`), and it is stable under
  diagonal scaling on both sides (`diagonal_mul_mem`).
* `iter_apply`: entrywise,
  `(∂^m A) a b = [a = b + m + 2 ∧ b < h] (-1)^(h-1-b) C(m, h-1-b)`, for every `h` and `n`.
* `iter_eq_sum`: `∂^m A = ∑_{j ≤ m} (-1)^j C(m, j) E_{h+1+m-j, h-1-j}`. The matrix units
  take integer indices and vanish out of range, so there is no wraparound.
* `iter_last`: `∂^(n-2) A = (-1)^(h-1) C(n-2, h-1) E_{n,0}`, nonzero in characteristic
  zero. `iter_vanish`: `∂^(n-1) A = 0` over any commutative ring.
* `iter_linearIndependent`: over a field of characteristic zero, `∂^m A` for
  `m < n - 1` are linearly independent, by degree `a - b = m + 2`.

Everything is stated for genuine matrices and the genuine commutator.
-/

namespace ReductiveReciprocity.JLRectangle

open Matrix Finset

variable {K : Type*} [CommRing K] {n : ℕ}

/-- Matrices on slots `0, …, n`. -/
abbrev Mat (K : Type*) [CommRing K] (n : ℕ) := Matrix (Fin (n + 1)) (Fin (n + 1)) K

/-- The lower shift `J e_j = e_{j+1}`, `J e_n = 0`. -/
def J : Mat K n := fun a b => if (a : ℕ) = b + 1 then 1 else 0

/-- Matrix unit with integer indices, zero when an index is out of range. -/
def E (r c : ℤ) : Mat K n := fun a b => if (a : ℤ) = r ∧ (b : ℤ) = c then 1 else 0

/-- `∂Y = J Y - Y J`. -/
def der (Y : Mat K n) : Mat K n := J * Y - Y * J

/-- The new arrow `A = E_{h+1,h-1}`. -/
def A (h : ℕ) : Mat K n := E ((h : ℤ) + 1) ((h : ℤ) - 1)

/-- Extension of a matrix by zero to all natural indices. -/
def ext (Y : Mat K n) (i j : ℕ) : K := if h : i < n + 1 ∧ j < n + 1 then Y ⟨i, h.1⟩ ⟨j, h.2⟩ else 0

theorem ext_fin (Y : Mat K n) (a b : Fin (n + 1)) : Y a b = ext Y a b := by
  rw [ext, dif_pos ⟨a.2, b.2⟩]

/-- Left multiplication by `J` moves rows down. -/
theorem J_mul_apply (Y : Mat K n) (G : ℕ → ℕ → K) (hY : ∀ c b : Fin (n + 1), Y c b = G c b)
    (a b : Fin (n + 1)) : ((J : Mat K n) * Y) a b = if 1 ≤ (a : ℕ) then G (a - 1) b else 0 := by
  rw [mul_apply]
  simp only [J, ite_mul, one_mul, zero_mul, hY]
  by_cases ha : 1 ≤ (a : ℕ)
  · rw [if_pos ha, Finset.sum_eq_single ⟨a - 1, by omega⟩]
    · rw [if_pos (by simp only; omega)]
    · intro c _ hc
      rw [if_neg]
      intro e
      exact hc (Fin.ext (by simp only; omega))
    · intro h; exact absurd (Finset.mem_univ _) h
  · rw [if_neg ha]
    exact Finset.sum_eq_zero fun c _ => if_neg (by omega)

/-- Right multiplication by `J` moves columns left. -/
theorem mul_J_apply (Y : Mat K n) (G : ℕ → ℕ → K) (hY : ∀ c b : Fin (n + 1), Y c b = G c b)
    (a b : Fin (n + 1)) : (Y * (J : Mat K n)) a b = if (b : ℕ) + 1 ≤ n then G a (b + 1) else 0 := by
  rw [mul_apply]
  simp only [J, mul_ite, mul_one, mul_zero, hY]
  by_cases hb : (b : ℕ) + 1 ≤ n
  · rw [if_pos hb, Finset.sum_eq_single ⟨b + 1, by omega⟩]
    · rw [if_pos rfl]
    · intro c _ hc
      rw [if_neg]
      intro e
      exact hc (Fin.ext (by simp only; omega))
    · intro h; exact absurd (Finset.mem_univ _) h
  · rw [if_neg hb]
    exact Finset.sum_eq_zero fun c _ => if_neg (by omega)

theorem der_apply (Y : Mat K n) (G : ℕ → ℕ → K) (hY : ∀ c b : Fin (n + 1), Y c b = G c b)
    (a b : Fin (n + 1)) :
    der Y a b = (if 1 ≤ (a : ℕ) then G (a - 1) b else 0) -
      (if (b : ℕ) + 1 ≤ n then G a (b + 1) else 0) := by
  rw [der, sub_apply, J_mul_apply Y G hY, mul_J_apply Y G hY]

/-! ## The rectangle -/

/-- Matrices supported in rows `> h` and columns `< h`. -/
def rect (K : Type*) [CommRing K] (n h : ℕ) : Submodule K (Mat K n) where
  carrier := {Y | ∀ a b : Fin (n + 1), ¬ (h < (a : ℕ) ∧ (b : ℕ) < h) → Y a b = 0}
  zero_mem' := fun _ _ _ => rfl
  add_mem' := by
    intro Y Z hY hZ a b hab
    rw [add_apply, hY a b hab, hZ a b hab, add_zero]
  smul_mem' := by
    intro c Y hY a b hab
    rw [smul_apply, hY a b hab, smul_zero]

variable {h : ℕ}

/-- **`∂` preserves the rectangle.** -/
theorem der_mem {Y : Mat K n} (hY : Y ∈ rect K n h) : der Y ∈ rect K n h := by
  intro a b hab
  rw [der_apply Y (ext Y) (ext_fin Y)]
  have h1 : (if 1 ≤ (a : ℕ) then ext Y (a - 1) b else 0) = 0 := by
    split_ifs with ha
    · rw [ext, dif_pos ⟨by omega, b.2⟩]
      exact hY ⟨a - 1, by omega⟩ b (by simp only; omega)
    · rfl
  have h2 : (if (b : ℕ) + 1 ≤ n then ext Y a (b + 1) else 0) = 0 := by
    split_ifs with hb
    · rw [ext, dif_pos ⟨a.2, by omega⟩]
      exact hY a ⟨b + 1, by omega⟩ (by simp only; omega)
    · rfl
  rw [h1, h2, sub_zero]

theorem der_iterate_mem {Y : Mat K n} (hY : Y ∈ rect K n h) (m : ℕ) :
    der^[m] Y ∈ rect K n h := by
  induction m with
  | zero => exact hY
  | succ m ih => rw [Function.iterate_succ_apply']; exact der_mem ih

theorem A_mem : (A h : Mat K n) ∈ rect K n h := by
  intro a b hab
  simp only [A, E]
  rw [if_neg]
  omega

/-- **Iterates of `A` stay in the rectangle.** -/
theorem iter_mem (m : ℕ) : der^[m] (A h : Mat K n) ∈ rect K n h :=
  der_iterate_mem A_mem m

/-- **The rectangle squares to zero.** -/
theorem mul_eq_zero_of_mem {Y Z : Mat K n} (hY : Y ∈ rect K n h) (hZ : Z ∈ rect K n h) :
    Y * Z = 0 := by
  ext a b
  rw [mul_apply, zero_apply]
  refine Finset.sum_eq_zero fun c _ => ?_
  by_cases hc : (c : ℕ) < h
  · rw [hZ c b (by omega), mul_zero]
  · rw [hY a c (by omega), zero_mul]

/-- The rectangle is stable under diagonal scaling (the grading `D_z`). -/
theorem diagonal_mul_mem (d e : Fin (n + 1) → K) {Y : Mat K n} (hY : Y ∈ rect K n h) :
    diagonal d * Y * diagonal e ∈ rect K n h := by
  intro a b hab
  rw [mul_diagonal, diagonal_mul, hY a b hab, mul_zero, zero_mul]

/-! ## The binomial formula -/

/-- The entries of `∂^m A`. -/
def F (h m a b : ℕ) : K :=
  if a = b + m + 2 ∧ b < h then (-1) ^ (h - 1 - b) * (m.choose (h - 1 - b) : K) else 0

/-- **Entrywise binomial formula.** -/
theorem iter_apply (m : ℕ) (a b : Fin (n + 1)) :
    (der^[m] (A h : Mat K n)) a b = F h m a b := by
  induction m generalizing a b with
  | zero =>
    simp only [Function.iterate_zero, id, A, E, F]
    by_cases hb : (b : ℕ) + 1 = h
    · by_cases ha : (a : ℕ) = b + 2
      · rw [if_pos (by omega), if_pos (by omega), show h - 1 - b = 0 by omega]; simp
      · rw [if_neg (by omega), if_neg (by omega)]
    · rw [if_neg (by omega)]
      split_ifs with h'
      · rw [Nat.choose_eq_zero_of_lt (by omega), Nat.cast_zero, mul_zero]
      · rfl
  | succ m ih =>
    have ha' := a.2
    have hb' := b.2
    rw [Function.iterate_succ_apply', der_apply _ (F h m) ih]
    by_cases hA : (a : ℕ) = b + m + 3 ∧ (b : ℕ) < h
    · rw [if_pos (show 1 ≤ (a : ℕ) by omega), if_pos (show (b : ℕ) + 1 ≤ n by omega)]
      simp only [F]
      rw [if_pos (show (a : ℕ) - 1 = b + m + 2 ∧ (b : ℕ) < h by omega),
        if_pos (show (a : ℕ) = b + (m + 1) + 2 ∧ (b : ℕ) < h by omega)]
      by_cases hb : (b : ℕ) + 1 < h
      · rw [if_pos (show (a : ℕ) = b + 1 + m + 2 ∧ (b : ℕ) + 1 < h by omega)]
        obtain ⟨j, hj⟩ : ∃ j, h - 1 - b = j + 1 := ⟨h - 2 - b, by omega⟩
        rw [show h - 1 - (b + 1) = j by omega, hj, Nat.choose_succ_succ', Nat.cast_add, pow_succ]
        ring
      · rw [if_neg (show ¬((a : ℕ) = b + 1 + m + 2 ∧ (b : ℕ) + 1 < h) by omega),
          show h - 1 - b = 0 by omega]
        simp
    · have e1 : (if 1 ≤ (a : ℕ) then F h m (a - 1) b else (0 : K)) = 0 := by
        split_ifs
        · simp only [F]; rw [if_neg (by omega)]
        · rfl
      have e2 : (if (b : ℕ) + 1 ≤ n then F h m a (b + 1) else (0 : K)) = 0 := by
        split_ifs
        · simp only [F]; rw [if_neg (by omega)]
        · rfl
      rw [e1, e2, sub_zero]
      simp only [F]; rw [if_neg (by omega)]

/-- **The binomial formula in matrix units.** Out-of-range indices give zero. -/
theorem iter_eq_sum (m : ℕ) :
    der^[m] (A h : Mat K n) = ∑ j ∈ range (m + 1),
      ((-1) ^ j * (m.choose j : K)) • E ((h : ℤ) + 1 + m - j) ((h : ℤ) - 1 - j) := by
  ext a b
  rw [iter_apply, Matrix.sum_apply]
  simp only [smul_apply, E, smul_eq_mul, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_eq_single (h - 1 - (b : ℕ))]
  · simp only [F]
    by_cases hc : (a : ℕ) = b + m + 2 ∧ (b : ℕ) < h
    · rw [if_pos hc, if_pos (by omega)]
    · rw [if_neg hc, if_neg (by omega)]
  · intro j _ hj
    rw [if_neg (by omega)]
  · intro hj
    rw [Nat.choose_eq_zero_of_lt (by simp at hj; omega), Nat.cast_zero, mul_zero, ite_self]

/-- **The last nonzero iterate.** -/
theorem iter_last (hh : 1 ≤ h) (hn : h < n) :
    der^[n - 2] (A h : Mat K n) = ((-1) ^ (h - 1) * ((n - 2).choose (h - 1) : K)) •
      E (n : ℤ) 0 := by
  ext a b
  have := a.2
  have := b.2
  rw [iter_apply, smul_apply, smul_eq_mul]
  simp only [F, E]
  by_cases hc : (a : ℕ) = n ∧ (b : ℕ) = 0
  · rw [if_pos (by omega), if_pos (by omega), hc.2, Nat.sub_zero, mul_one]
  · rw [if_neg (by omega), if_neg (by omega), mul_zero]

/-- **Vanishing at `n - 1`**, over any commutative ring. -/
theorem iter_vanish (hn : 1 ≤ n) : der^[n - 1] (A h : Mat K n) = 0 := by
  ext a b
  have := a.2
  rw [iter_apply, zero_apply]
  simp only [F]
  rw [if_neg (by omega)]

/-- The entry `(b + m + 2, b)` with `b = h - 1 - min(m, h - 1)` is `± C(m, min(m, h-1))`. -/
theorem iter_apply_witness (hh : 1 ≤ h) (hn : h < n) {m : ℕ} (hm : m ≤ n - 2) :
    (der^[m] (A h : Mat K n)) ⟨h - 1 - min m (h - 1) + m + 2, by omega⟩
      ⟨h - 1 - min m (h - 1), by omega⟩ =
      (-1) ^ min m (h - 1) * (m.choose (min m (h - 1)) : K) := by
  rw [iter_apply]
  simp only [F, Fin.val_mk]
  rw [if_pos ⟨trivial, by omega⟩, show h - 1 - (h - 1 - min m (h - 1)) = min m (h - 1) by omega]

theorem choose_ne_zero_cast [CharZero K] {m j : ℕ} (hj : j ≤ m) :
    (-1) ^ j * (m.choose j : K) ≠ 0 := by
  intro e
  have hu : IsUnit ((-1 : K) ^ j) := (isUnit_one.neg).pow j
  rw [hu.mul_right_eq_zero, Nat.cast_eq_zero] at e
  exact (Nat.choose_pos hj).ne' e

/-- **Every iterate up to `n - 2` is nonzero** in characteristic zero. -/
theorem iter_ne_zero [CharZero K] (hh : 1 ≤ h) (hn : h < n) {m : ℕ} (hm : m ≤ n - 2) :
    der^[m] (A h : Mat K n) ≠ 0 := by
  intro e
  have := iter_apply_witness (K := K) hh hn hm
  rw [e, zero_apply] at this
  exact choose_ne_zero_cast (min_le_left m (h - 1)) this.symm

theorem iter_last_ne_zero [CharZero K] (hh : 1 ≤ h) (hn : h < n) :
    der^[n - 2] (A h : Mat K n) ≠ 0 :=
  iter_ne_zero hh hn le_rfl

/-- **Linear independence by degree.** Over a field of characteristic zero, the iterates
`∂^m A`, `m < n - 1`, are linearly independent. Hence `x^m ↦ ∂^m A` embeds the truncated
polynomial space of length `n - 1 = k - 2` in the rectangle. -/
theorem iter_linearIndependent {L : Type*} [Field L] [CharZero L] (hh : 1 ≤ h) (hn : h < n) :
    LinearIndependent L (fun m : Fin (n - 1) => der^[m] (A h : Mat L n)) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg i
  have hi : (i : ℕ) ≤ n - 2 := by omega
  have he := congrArg (fun Y : Mat L n => Y ⟨h - 1 - min (i : ℕ) (h - 1) + i + 2, by omega⟩
    ⟨h - 1 - min (i : ℕ) (h - 1), by omega⟩) hg
  simp only [Matrix.sum_apply, smul_apply, smul_eq_mul, zero_apply] at he
  rw [Finset.sum_eq_single i] at he
  · rw [iter_apply_witness hh hn hi] at he
    exact (mul_eq_zero.1 he).resolve_right (choose_ne_zero_cast (min_le_left _ _))
  · intro m _ hm
    rw [iter_apply]
    simp only [F]
    rw [if_neg, mul_zero]
    intro hc
    exact hm (Fin.ext (by omega))
  · intro h'; exact absurd (Finset.mem_univ _) h'

end ReductiveReciprocity.JLRectangle
