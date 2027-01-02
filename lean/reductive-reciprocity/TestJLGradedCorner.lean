import ReductiveReciprocity.JLGradedCorner

open ReductiveReciprocity.JLGradedCorner

theorem v3_three : padicValNat 3 3 = 1 := padicValNat.self (by norm_num)
theorem v3_nine : padicValNat 3 9 = 2 := by
  have := padicValNat.prime_pow (p := 3) 2
  simpa using this
theorem v3_two : padicValNat 3 2 = 0 := padicValNat.eq_zero_of_not_dvd (by decide)
theorem v3_six : padicValNat 3 6 = 1 := by
  rw [show 6 = 3 * 2 by rfl, padicValNat.mul (by norm_num) (by norm_num), v3_three, v3_two]

/-! `m = 3`, `a = 1`, `u = 3`: `4³ - 1 - 9 = 54`. -/

example : (3 : ℤ) ^ (1 + 2 * 1) ∣ (1 + 3) ^ 3 - 1 - (3 : ℕ) * 3 := by
  have := graded_corner 1 le_rfl 3 (by norm_num) 3
  rwa [v3_three] at this
example : (1 + 3 : ℤ) ^ 3 - 1 - 3 * 3 = 54 := by norm_num
-- the stronger exponent `v₃(m) + 2a + 1 = 4` fails
example : ¬ (3 : ℤ) ^ (1 + 2 * 1 + 1) ∣ (1 + 3) ^ 3 - 1 - 3 * 3 := by decide

/-! `m = 9`, `a = 1`, `u = 3`: `4⁹ - 1 - 27 = 262116 = 81 · 3236`, not divisible by `243`. -/

example : (3 : ℤ) ^ (2 + 2 * 1) ∣ (1 + 3) ^ 9 - 1 - (9 : ℕ) * 3 := by
  have := graded_corner 1 le_rfl 3 (by norm_num) 9
  rwa [v3_nine] at this
example : ¬ (3 : ℤ) ^ (2 + 2 * 1 + 1) ∣ (1 + 3) ^ 9 - 1 - 9 * 3 := by decide

/-! `m = 9`, `a = 2`, `u = 9`: exponent `6`, sharp. -/

example : (3 : ℤ) ^ (2 + 2 * 2) ∣ (1 + 9) ^ 9 - 1 - (9 : ℕ) * 9 := by
  have := graded_corner 2 (by norm_num) 9 (by norm_num) 9
  rwa [v3_nine] at this
example : ¬ (3 : ℤ) ^ (2 + 2 * 2 + 1) ∣ (1 + 9) ^ 9 - 1 - 9 * 9 := by decide

/-! `m = 2`, `u = 3`: the value is `9`; `3^(0+2) = 9` divides it, but `m · 3^(2a) = 18` does
not, so one must not multiply by the prime-to-three part of `m`. -/

example : (3 : ℤ) ^ (0 + 2 * 1) ∣ (1 + 3) ^ 2 - 1 - (2 : ℕ) * 3 := by
  have := graded_corner 1 le_rfl 3 (by norm_num) 2
  rwa [v3_two] at this
example : (1 + 3 : ℤ) ^ 2 - 1 - 2 * 3 = 9 := by norm_num
example : ¬ (2 * 3 ^ 2 : ℤ) ∣ (1 + 3) ^ 2 - 1 - 2 * 3 := by decide

-- `m = 6` mixes both parts
example : (3 : ℤ) ^ (1 + 2 * 1) ∣ (1 + 3) ^ 6 - 1 - (6 : ℕ) * 3 := by
  have := graded_corner 1 le_rfl 3 (by norm_num) 6
  rwa [v3_six] at this

/-! Corollary with `u = z^h - 1`. -/

example : (3 : ℤ) ^ 2 ∣ 2 ^ (2 * 3 ^ (2 - 1)) - 1 := three_pow_dvd_unit_pow 2 (by decide) 2 (by norm_num)
example : (2 : ℤ) ^ (2 * 3 ^ (2 - 1)) - 1 = 63 := by norm_num
example : (3 : ℤ) ^ (1 + 2 * 1) ∣ 2 ^ (3 * (2 * 3 ^ (1 - 1))) - 1 - (3 : ℕ) * (2 ^ (2 * 3 ^ (1 - 1)) - 1) := by
  have := graded_corner_unit 2 (by decide) 1 le_rfl 3
  rwa [v3_three] at this
-- `z = 2`, `a = 1`, `m = 3`: `2⁶ - 1 - 3·3 = 54`, exponent exactly three
example : ¬ (3 : ℤ) ^ 4 ∣ 2 ^ 6 - 1 - 3 * 3 := by decide

-- the hypothesis `3^a ∣ u` is needed: `u = 1`, `m = 3` gives `4`, not divisible by 27
example : ¬ (3 : ℤ) ^ (1 + 2 * 1) ∣ (1 + 1) ^ 3 - 1 - 3 * 1 := by decide

#print axioms ReductiveReciprocity.JLGradedCorner.sq_dvd_binomial
#print axioms ReductiveReciprocity.JLGradedCorner.pow_three_pow
#print axioms ReductiveReciprocity.JLGradedCorner.graded_corner
#print axioms ReductiveReciprocity.JLGradedCorner.three_dvd_sq_sub_one
#print axioms ReductiveReciprocity.JLGradedCorner.three_pow_dvd_unit_pow
#print axioms ReductiveReciprocity.JLGradedCorner.graded_corner_unit
