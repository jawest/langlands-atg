import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! The binomial divisibility behind §2 of
`research/reductive-reciprocity/INNER-SPEH-INTEGRAL-FORMS.md`, at every depth and including
`3 ∣ m`.

For `a ≥ 1` and `3^a ∣ u` (in `ℤ`) we prove
`3^(v₃(m) + 2a) ∣ (1 + u)^m - 1 - m u` for every `m` (the case `m = 0` is trivial). The proof
first cubes: `(1+u)^(3^k) = 1 + 3^k u + 3^(k+2a) w`; then for `m = 3^k m'` with arbitrary `m'`
(no coprimality needed) it uses `U² ∣ (1+U)^m' - 1 - m'U`. The conclusion is not multiplied by
the prime-to-three part of `m` (for `m = 2`, `u = 3` the value is `9`, not divisible by `18`).

Corollary: for `3 ∤ z` and `h = 2·3^(a-1)`, `u = z^h - 1` is divisible by `3^a`, hence
`3^(v₃(m) + 2a) ∣ z^(mh) - 1 - m (z^h - 1)`, i.e. `(z^n - 1)/m - (z^h - 1) ∈ 3^(2a) ℤ₍₃₎` for
`n = mh`. Only this integrality statement is proved; the lattice construction is not. -/

namespace ReductiveReciprocity.JLGradedCorner

/-- `U² ∣ (1 + U)^n - 1 - nU` in any commutative ring. -/
theorem sq_dvd_binomial {R : Type*} [CommRing R] (U : R) (n : ℕ) :
    ∃ Y, (1 + U) ^ n - 1 - n * U = U ^ 2 * Y := by
  induction n with
  | zero => exact ⟨0, by simp⟩
  | succ n ih =>
    obtain ⟨Y, hY⟩ := ih
    refine ⟨(1 + U) * Y + n, ?_⟩
    push_cast
    linear_combination (1 + U) * hY

/-- **Cubing.** If `a ≥ 1` and `3^a ∣ u`, then `(1+u)^(3^k) = 1 + 3^k u + 3^(k+2a) w`. -/
theorem pow_three_pow (a : ℕ) (ha : 1 ≤ a) (u : ℤ) (hu : (3 : ℤ) ^ a ∣ u) (k : ℕ) :
    ∃ w : ℤ, (1 + u) ^ (3 ^ k) = 1 + 3 ^ k * u + 3 ^ (k + 2 * a) * w := by
  obtain ⟨b, rfl⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
  obtain ⟨t, rfl⟩ := hu
  induction k with
  | zero => exact ⟨0, by simp⟩
  | succ k ih =>
    obtain ⟨w, hw⟩ := ih
    refine ⟨w + 3 ^ k * (t + 3 ^ (b + 1) * w) ^ 2 +
      3 ^ (2 * k + b) * (t + 3 ^ (b + 1) * w) ^ 3, ?_⟩
    rw [Nat.pow_succ, pow_mul, hw]
    ring

/-- **Main divisibility.** For `a ≥ 1`, `3^a ∣ u` and any `m`,
`3^(v₃(m) + 2a) ∣ (1+u)^m - 1 - m u`. -/
theorem graded_corner (a : ℕ) (ha : 1 ≤ a) (u : ℤ) (hu : (3 : ℤ) ^ a ∣ u) (m : ℕ) :
    (3 : ℤ) ^ (padicValNat 3 m + 2 * a) ∣ (1 + u) ^ m - 1 - m * u := by
  set k := padicValNat 3 m
  obtain ⟨m', hm'⟩ : 3 ^ k ∣ m := pow_padicValNat_dvd
  obtain ⟨w, hw⟩ := pow_three_pow a ha u hu k
  obtain ⟨t, rfl⟩ := hu
  set U := (3 : ℤ) ^ k * (3 ^ a * t) + 3 ^ (k + 2 * a) * w with hU
  obtain ⟨Y, hY⟩ := sq_dvd_binomial U m'
  have hUV : U = 3 ^ (k + a) * (t + 3 ^ a * w) := by rw [hU]; ring
  refine ⟨3 ^ k * (t + 3 ^ a * w) ^ 2 * Y + m' * w, ?_⟩
  have hpow : (1 + 3 ^ a * t) ^ m = (1 + U) ^ m' := by rw [hm', pow_mul, hw, hU]; ring
  rw [hpow, hm']
  push_cast
  have : (1 + U) ^ m' = 1 + m' * U + U ^ 2 * Y := by linear_combination hY
  rw [this, hUV]
  ring

/-- For `3 ∤ z`, `3 ∣ z² - 1`. -/
theorem three_dvd_sq_sub_one (z : ℤ) (hz : ¬ (3 : ℤ) ∣ z) : (3 : ℤ) ∣ z ^ 2 - 1 := by
  have h : ∀ x : ZMod 3, x ≠ 0 → x ^ 2 - 1 = 0 := by decide
  have hz' : (z : ZMod 3) ≠ 0 := fun e => hz ((ZMod.intCast_zmod_eq_zero_iff_dvd z 3).mp e)
  have := h _ hz'
  have e : ((z ^ 2 - 1 : ℤ) : ZMod 3) = 0 := by push_cast; exact this
  exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp e

/-- For `3 ∤ z` and `a ≥ 1`, `3^a ∣ z^(2·3^(a-1)) - 1`. -/
theorem three_pow_dvd_unit_pow (z : ℤ) (hz : ¬ (3 : ℤ) ∣ z) (a : ℕ) (ha : 1 ≤ a) :
    (3 : ℤ) ^ a ∣ z ^ (2 * 3 ^ (a - 1)) - 1 := by
  obtain ⟨w, hw⟩ := pow_three_pow 1 le_rfl (z ^ 2 - 1) (by simpa using three_dvd_sq_sub_one z hz)
    (a - 1)
  obtain ⟨t, ht⟩ := three_dvd_sq_sub_one z hz
  have e : z ^ (2 * 3 ^ (a - 1)) = (1 + (z ^ 2 - 1)) ^ (3 ^ (a - 1)) := by
    rw [pow_mul]; ring
  rw [e, hw, ht]
  obtain ⟨b, rfl⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
  refine ⟨t + 3 * w, ?_⟩
  simp only [Nat.add_sub_cancel]
  ring

/-- **Corollary.** For `3 ∤ z`, `a ≥ 1`, `h = 2·3^(a-1)` and any `m`,
`3^(v₃(m) + 2a) ∣ z^(m h) - 1 - m (z^h - 1)`. -/
theorem graded_corner_unit (z : ℤ) (hz : ¬ (3 : ℤ) ∣ z) (a : ℕ) (ha : 1 ≤ a) (m : ℕ) :
    (3 : ℤ) ^ (padicValNat 3 m + 2 * a) ∣
      z ^ (m * (2 * 3 ^ (a - 1))) - 1 - m * (z ^ (2 * 3 ^ (a - 1)) - 1) := by
  have := graded_corner a ha (z ^ (2 * 3 ^ (a - 1)) - 1) (three_pow_dvd_unit_pow z hz a ha) m
  rw [show (1 + (z ^ (2 * 3 ^ (a - 1)) - 1)) = z ^ (2 * 3 ^ (a - 1)) by ring, ← pow_mul,
    mul_comm (2 * 3 ^ (a - 1)) m] at this
  exact this

end ReductiveReciprocity.JLGradedCorner
