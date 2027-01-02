import Mathlib.NumberTheory.Multiplicity
import Mathlib.NumberTheory.Padics.PadicVal.Basic

/-! Arithmetic of the two grading differences in §3 of the lattice count. -/
namespace ReductiveReciprocity.JLExactExponent

variable {h n a : ℕ}

theorem left_value (hh : 0 < h) :
    padicValNat 3 (4 ^ h - 1) = 1 + padicValNat 3 h := by
  have hx := padicValNat.pow_sub_pow (p := 3) (x := 4) (y := 1)
    ⟨1,rfl⟩ (by decide) (by decide) (by decide) hh.ne'
  rw [one_pow, show 4 - 1 = (3 : ℕ) by decide, padicValNat_self] at hx
  exact hx

theorem right_value (hn : h < n) :
    padicValNat 3 (4 ^ n - 4 ^ h) = 1 + padicValNat 3 (n - h) := by
  have hd : 0 < n - h := Nat.sub_pos_of_lt hn
  have ht : 1 < 4 ^ (n - h) := by
    simpa using Nat.pow_lt_pow_right (a := 4) (by decide) hd
  have hf : 4 ^ n - 4 ^ h = 4 ^ h * (4 ^ (n-h) - 1) := by
    rw [Nat.mul_sub, ← pow_add, Nat.add_sub_of_le hn.le, mul_one]
  have hu : ¬ 3 ∣ 4 ^ h := fun hx =>
    (by decide : ¬ 3 ∣ 4) (Nat.prime_three.dvd_of_dvd_pow hx)
  rw [hf, padicValNat.mul (pow_ne_zero _ (by decide)) (Nat.sub_pos_of_lt ht).ne',
    padicValNat.eq_zero_of_not_dvd hu, zero_add, left_value hd]

def HasSlot (n a : ℕ) : Prop :=
  ∃ h : ℕ, 0 < h ∧ h < n ∧ Even h ∧ 3 ^ a ∣ 4 ^ h - 1 ∧ 3 ^ a ∣ 4 ^ n - 4 ^ h

theorem slot_iff (ha : 0 < a) (hh : 0 < h) (hn : h < n) :
    (3 ^ a ∣ 4 ^ h - 1 ∧ 3 ^ a ∣ 4 ^ n - 4 ^ h) ↔
    (3 ^ (a-1) ∣ h ∧ 3 ^ (a-1) ∣ n-h) := by
  have ht : 1 < 4 ^ h := by simpa using Nat.pow_lt_pow_right (a := 4) (by decide) hh
  have hs := Nat.pow_lt_pow_right (a := 4) (by decide) hn
  rw [padicValNat_dvd_iff_le (Nat.sub_pos_of_lt ht).ne',
    padicValNat_dvd_iff_le (Nat.sub_pos_of_lt hs).ne',
    left_value hh, right_value hn, padicValNat_dvd_iff_le hh.ne',
    padicValNat_dvd_iff_le (Nat.sub_pos_of_lt hn).ne']
  omega

theorem threshold (en : Even n) (ha : 0 < a) :
    HasSlot n a ↔ 2 * 3 ^ (a-1) ∣ n ∧ 4 * 3 ^ (a-1) ≤ n := by
  let m := 3 ^ (a-1)
  have hm : 0 < m := Nat.pow_pos (by decide)
  have cop : Nat.Coprime 2 m := Nat.Coprime.pow_right _ (by decide : Nat.Coprime 2 3)
  change HasSlot n a ↔ 2 * m ∣ n ∧ 4 * m ≤ n
  constructor
  · rintro ⟨h,hh,hn,eh,h₁,h₂⟩
    obtain ⟨dl,dr⟩ := (slot_iff ha hh hn).mp ⟨h₁,h₂⟩
    have dh := even_iff_two_dvd.mp eh
    have left := cop.mul_dvd_of_dvd_of_dvd dh dl
    have right := cop.mul_dvd_of_dvd_of_dvd (Nat.dvd_sub (even_iff_two_dvd.mp en) dh) dr
    have hl := Nat.le_of_dvd hh left
    have hr := Nat.le_of_dvd (Nat.sub_pos_of_lt hn) right
    exact ⟨by simpa [Nat.add_sub_of_le hn.le] using dvd_add left right, by omega⟩
  · rintro ⟨dn,lb⟩
    have hh : 0 < 2*m := by omega
    have hn : 2*m < n := by omega
    refine ⟨2*m,hh,hn,even_iff_two_dvd.mpr (dvd_mul_right _ _), (slot_iff ha hh hn).mpr ?_⟩
    have dh : m ∣ 2*m := dvd_mul_left _ _
    exact ⟨dh, Nat.dvd_sub (dh.trans dn) dh⟩

theorem lower_exponent {b : ℕ} (hab : a ≤ b) (hb : HasSlot n b) : HasSlot n a := by
  obtain ⟨h,hh,hn,eh,hl,hr⟩ := hb
  exact ⟨h,hh,hn,eh,(pow_dvd_pow 3 hab).trans hl,(pow_dvd_pow 3 hab).trans hr⟩

/-- The zero fallback also covers lengths without an even interior slot. -/
theorem exact_max (top : a = 0 ∨ HasSlot n a) (nextFail : ¬ HasSlot n (a+1)) :
    IsGreatest {b : ℕ | b = 0 ∨ HasSlot n b} a := by
  refine ⟨top, ?_⟩
  rintro b (rfl | hb)
  · exact Nat.zero_le _
  · exact le_of_not_gt fun h => nextFail (lower_exponent h hb)

end ReductiveReciprocity.JLExactExponent
