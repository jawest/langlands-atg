import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Field.Basic

/-!
# Intertwiners of truncated shift polynomials

In the basis 1, X, ..., X^(k-1), compare two jets without constant term.
The equation is P * jet a = jet b * P. No invertibility or triangularity
is assumed for P. Only the source linear coefficient must be nonzero.
-/

namespace ReductiveReciprocity.JLJetIntertwiner

variable {K : Type*} [Field K] {k : ℕ}

/-- Multiplication by the positive part of a series modulo X^k. -/
def jet (k : ℕ) (a : ℕ → K) : Matrix (Fin k) (Fin k) K :=
  Matrix.of fun i j => if j.val < i.val then a (i.val - j.val) else 0

variable {a b : ℕ → K} {P : Matrix (Fin k) (Fin k) K}

private theorem above (a : ℕ → K) {i j : Fin k} (h : i.val ≤ j.val) :
    jet k a i j = 0 := if_neg (not_lt.mpr h)

private theorem below (a : ℕ → K) {i j : Fin k} (h : j.val < i.val) :
    jet k a i j = a (i.val - j.val) := if_pos h

private theorem step (a : ℕ → K) {i j : Fin k} (h : i.val = j.val + 1) :
    jet k a i j = a 1 := by
  rw [below a (by omega : j.val < i.val), show i.val - j.val = 1 by omega]

/-- An intertwiner preserves every tail of the power basis. The induction
uses earlier rows and, within the current row, columns further right. -/
theorem lower (ha : a 1 ≠ 0) (e : P * jet k a = jet k b * P)
    (i j : Fin k) (h : i.val < j.val) : P i j = 0 := by
  suffices aux : ∀ n : ℕ, ∀ i j : Fin k, i.val * 2 + (k - j.val) = n →
      i.val < j.val → P i j = 0 from aux _ i j rfl h
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro i j hn hij
    let q : Fin k := ⟨j.val - 1, by omega⟩
    have hq : j.val = q.val + 1 := by dsimp [q]; omega
    have eq := congrArg (fun M : Matrix (Fin k) (Fin k) K => M i q) e
    change (P * jet k a) i q = (jet k b * P) i q at eq
    rw [Matrix.mul_apply, Matrix.mul_apply, Finset.sum_eq_single j] at eq
    · rw [step a hq, Finset.sum_eq_zero] at eq
      · exact (mul_eq_zero.mp eq).resolve_right ha
      · intro l _
        by_cases hl : i.val ≤ l.val
        · rw [above b hl, zero_mul]
        · have z : P l q = 0 := ih _ (by omega : l.val * 2 + (k - q.val) < n)
              l q rfl (by omega)
          rw [z, mul_zero]
    · intro l _ hne
      by_cases hl : l.val ≤ q.val
      · rw [above a hl, mul_zero]
      · have z : P i l = 0 := ih _ (by omega : i.val * 2 + (k - l.val) < n)
            i l rfl (by omega)
        rw [z, zero_mul]
    · simp

/-- The first subdiagonal equation, with no condition on higher terms. -/
theorem diagonal_step (ha : a 1 ≠ 0) (e : P * jet k a = jet k b * P)
    {i j : Fin k} (h : i.val = j.val + 1) :
    P i i * a 1 = b 1 * P j j := by
  have eq : (P * jet k a) i j = (jet k b * P) i j := by rw [e]
  rw [Matrix.mul_apply, Matrix.mul_apply, Finset.sum_eq_single i] at eq
  · rw [Finset.sum_eq_single j] at eq
    · rwa [step a h, step b h] at eq
    · intro l _ hne
      by_cases hl : i.val ≤ l.val
      · rw [above b hl, zero_mul]
      · rw [lower ha e l j (by omega), mul_zero]
    · simp
  · intro l _ hne
    by_cases hl : l.val ≤ j.val
    · rw [above a hl, mul_zero]
    · rw [lower ha e i l (by omega), zero_mul]
  · simp

/-- All diagonal entries are determined by the first. -/
theorem diagonal (ha : a 1 ≠ 0) (e : P * jet k a = jet k b * P)
    {z : Fin k} (hz : z.val = 0) (i : Fin k) :
    P i i = (b 1 / a 1) ^ i.val * P z z := by
  obtain ⟨n, hn⟩ := i
  induction n with
  | zero =>
    have he : (⟨0, hn⟩ : Fin k) = z := Fin.ext hz.symm
    simp only [Fin.val_mk, pow_zero, one_mul, he]
  | succ n ih =>
    let j : Fin k := ⟨n, by omega⟩
    have eq := diagonal_step ha e (i := ⟨n+1, hn⟩) (j := j) rfl
    have prev : P j j = (b 1 / a 1) ^ n * P z z := ih j.isLt
    rw [prev] at eq
    apply mul_right_cancel₀ ha
    rw [eq, Fin.val_mk, pow_succ', mul_assoc (b 1 / a 1) ((b 1 / a 1) ^ n) (P z z), mul_right_comm _ _ (a 1),
      div_mul_cancel₀ _ ha]

private theorem sum_pair (f : Fin k → K) {p q : Fin k} (hpq : p ≠ q)
    (h : ∀ l, l ≠ p → l ≠ q → f l = 0) :
    ∑ l, f l = f p + f q := by
  rw [← Finset.add_sum_erase Finset.univ f (Finset.mem_univ p)]
  congr 1
  apply Finset.sum_eq_single q
  · intro l hl hne
    exact h l (Finset.mem_erase.mp hl).1 hne
  · simp [Ne.symm hpq]

/-- The (m,0) entry when both jets have no terms strictly between 1 and m.
The two linear error terms are displayed with their original signs. -/
theorem corner (ha : a 1 ≠ 0) (e : P * jet k a = jet k b * P)
    {z u v m : Fin k} (hz : z.val = 0) (hu : u.val = 1)
    (hv : m.val = v.val + 1) (hm : 2 ≤ m.val)
    (gap : ∀ n : ℕ, 1 < n → n < m.val → a n = 0 ∧ b n = 0) :
    P m u * a 1 + P m m * a m.val =
      b 1 * P v z + b m.val * P z z := by
  have eq : (P * jet k a) m z = (jet k b * P) m z := by rw [e]
  rw [Matrix.mul_apply, Matrix.mul_apply,
      sum_pair _ (by omega : u ≠ m)] at eq
  · rw [sum_pair _ (by omega : v ≠ z)] at eq
    · rw [step a (show u.val = z.val + 1 by omega), step b hv,
          below a (by omega : z.val < m.val), below b (by omega : z.val < m.val),
          hz, Nat.sub_zero] at eq
      exact eq
    · intro l hl hne
      by_cases h : m.val ≤ l.val
      · rw [above b h, zero_mul]
      · rw [below b (by omega : l.val < m.val),
            (gap (m.val - l.val) (by omega) (by omega)).2, zero_mul]
  · intro l hl hne
    by_cases h : m.val < l.val
    · rw [lower ha e m l h, zero_mul]
    by_cases h' : l.val ≤ z.val
    · rw [above a h', mul_zero]
    · rw [below a (by omega : z.val < l.val),
          (gap (l.val - z.val) (by omega) (by omega)).1, mul_zero]

/-- Dividing out the source linear term in the recursion yields the
exact identity used before taking a bounded-conjugator limit. -/
theorem discrepancy (ha : a 1 ≠ 0) (e : P * jet k a = jet k b * P)
    {z u v m : Fin k} (hz : z.val = 0) (hu : u.val = 1)
    (hv : m.val = v.val + 1) (hm : 2 ≤ m.val)
    (gap : ∀ n : ℕ, 1 < n → n < m.val → a n = 0 ∧ b n = 0) :
    ((b 1 / a 1) ^ m.val * a m.val - b m.val) * P z z =
      b 1 * P v z - P m u * a 1 := by
  have eq := corner ha e hz hu hv hm gap
  rw [diagonal ha e hz m, mul_right_comm _ (P z z) (a m.val)] at eq
  rw [sub_mul, sub_eq_sub_iff_add_eq_add, add_comm _ (P m u * a 1)]
  exact eq

/-- A right inverse gives a reciprocal for the initial pivot. This also
applies to an invertible lower triangular limit without a jet equation. -/
theorem pivot {Q : Matrix (Fin k) (Fin k) K} (inv : P * Q = 1)
    {z : Fin k} (hz : z.val = 0)
    (tri : ∀ i j : Fin k, i.val < j.val → P i j = 0) :
    P z z * Q z z = 1 := by
  have eq : (P * Q) z z = 1 := by rw [inv, Matrix.one_apply_eq]
  rw [Matrix.mul_apply, Finset.sum_eq_single z] at eq
  · exact eq
  · intro i _ hi
    rw [tri z i (by omega), zero_mul]
  · simp

end ReductiveReciprocity.JLJetIntertwiner
