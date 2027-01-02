import ReductiveReciprocity.JLUnitDepth
import Mathlib.RingTheory.Nilpotent.Basic

/-! Finite arithmetic of the nonunit-progression test
(`research/reductive-reciprocity/INNER-SPEH-NONUNIT-DEPTH.md`, §§3–4).

Coefficients are in `𝒪 = ℤ₃[i]`, modelled by `O729 = ℤ[i]/729`, `O27 = ℤ[i]/27` and
`F9 = ℤ[i]/3` (the pair rings `JLResidual.QR`). We prove:

* the ordinary unit roots modulo 729 are forced by the Hecke readings: `α₂ = 37` from
  `a₃ = 628` (weight two, `x² - a₃x - 3`) and `α₂₀ = 523` from `a₃ = 523` (weight twenty,
  `x² - a₃x - 3¹⁹`); the quotient is `r_* = α₂₀/α₂ = 1 + 486`, and `r_*⁻² = 487`;
* the division by 27: `(r_*⁻² - 1)/27 = 18` modulo 27, so `B_H(σ₃²) = 18`;
* the final contradiction from `A = B + 9Z` at the two squared Frobenius elements together
  with the middle-axis comparison `Z(g₃) = 2 Z(g₁₇)` over `𝔽₉`;
* the special-prime exponents: `17ⁿ ≡ 1 mod 81` and `5ⁿ ≡ 1 mod 27` for all integers
  `n` with `18 ∣ n`;
* a negative control: modulo `243` the same data give `r_* ≡ 1`, the reading `18` is only
  seen modulo 9 (where it is `0`), and all hypotheses of the comparison are satisfiable.

The two Hecke readings are the structure `HeckeReadings`; the passage from Hecke
eigenvalues and local Galois conditions to these readings is the structures `UnitRoots`,
`FrobeniusComparison` and `CertificateMatching`. All are hypotheses, not axioms. Modular
symbols, the weight-twenty modularity lift and the global deformation argument are not
formalized. -/

namespace ReductiveReciprocity.JLNonunitDigits

open ReductiveReciprocity.JLResidual ReductiveReciprocity.JLResidual.QR
open ReductiveReciprocity.JLUnitDepth

abbrev O729 := QR 729 (-1)
abbrev O243 := QR 243 (-1)

/-- `27 · x̃` modulo `N` for a lift `x̃` of `x ∈ 𝒪/27`; well defined when `N ∣ 729`. This is
how a division by 27 from `𝒪/N` to `𝒪/27` (or `𝒪/(N/27)`) is expressed. -/
def mul27 (N : ℕ) (x : O27) : QR N (-1) := ⟨27 * (x.re.val : ZMod N), 27 * (x.im.val : ZMod N)⟩

/-! ### Unit roots of the Hecke polynomials. -/

private theorem nilpotent_three_mul {R : Type*} [CommRing R] (h : (3 : R) ^ 6 = 0) (u : R) :
    IsNilpotent (3 * u) := ⟨6, by rw [mul_pow, h, zero_mul]⟩

/-- Hensel uniqueness: if `3` is nilpotent, `x² - a x - 3` has at most one unit root. -/
theorem unit_root_unique {R : Type*} [CommRing R] (h : (3 : R) ^ 6 = 0) (a x y : R)
    (hx : x ^ 2 - a * x - 3 = 0) (hy : y ^ 2 - a * y - 3 = 0) (hxu : IsUnit x)
    (hyu : IsUnit y) : x = y := by
  obtain ⟨u, hu⟩ := hxu.exists_left_inv
  have hxa : x - a = 3 * u := by
    calc x - a = (u * x) * (x - a) := by rw [hu, one_mul]
      _ = u * (x ^ 2 - a * x - 3) + 3 * u := by ring
      _ = 3 * u := by rw [hx, mul_zero, zero_add]
  have hunit : IsUnit (y + 3 * u) :=
    (nilpotent_three_mul h u).isUnit_add_left_of_commute hyu (Commute.all _ _)
  have e : (x - y) * (y + 3 * u) = 0 := by
    rw [← hxa]; linear_combination hx - hy
  have := congrArg (· * (hunit.unit⁻¹ : Rˣ).1) e
  simp only [mul_assoc, IsUnit.mul_val_inv, mul_one, zero_mul] at this
  exact sub_eq_zero.mp this

/-- In weight twenty, `3¹⁹ = 0`, so the unit root of `x² - a x - 3¹⁹` is `a` itself. -/
theorem unit_root_weight20 {R : Type*} [CommRing R] (h : (3 : R) ^ 6 = 0) (a x : R)
    (hx : x ^ 2 - a * x - 3 ^ 19 = 0) (hxu : IsUnit x) : x = a := by
  have h19 : (3 : R) ^ 19 = 0 := by
    rw [show 19 = 6 + 13 by rfl, pow_add, h, zero_mul]
  obtain ⟨u, hu⟩ := hxu.exists_left_inv
  have e : x * (x - a) = 0 := by linear_combination hx + h19
  have := congrArg (u * ·) e
  simp only [← mul_assoc, hu, one_mul, mul_zero] at this
  exact (sub_eq_zero.mp this)

theorem O729_three_pow : (3 : O729) ^ 6 = 0 := by decide
theorem O243_three_pow : (3 : O243) ^ 6 = 0 := by decide

/-- External Hecke readings from the modular-symbol computation (both involution signs),
as hypotheses: `a₃ ≡ 628` in weight two and `a₃ ≡ 523` in weight twenty, modulo 729. -/
structure HeckeReadings (a2 a20 : O729) : Prop where
  weight2 : a2 = 628
  weight20 : a20 = 523

/-- Arithmetic-to-local input: the ordinary quotient eigenvalues at `σ₃` are the unit roots
of the Hecke polynomials `x² - a₃x + ψ(3) 3^(k-1)` with `ψ(3) = -1`, `k = 2, 20`. -/
structure UnitRoots (a2 a20 α2 α20 : O729) : Prop where
  root2 : α2 ^ 2 - a2 * α2 - 3 = 0
  unit2 : IsUnit α2
  root20 : α20 ^ 2 - a20 * α20 - 3 ^ 19 = 0
  unit20 : IsUnit α20

/-- The unit-root and quotient congruences modulo 729. -/
theorem unit_root_congruences (a2 a20 α2 α20 : O729) (hk : HeckeReadings a2 a20)
    (hu : UnitRoots a2 a20 α2 α20) :
    α2 = 37 ∧ α20 = 523 ∧ α20 = (1 + 486) * α2 := by
  have h37 : α2 = 37 := by
    refine unit_root_unique O729_three_pow a2 α2 37 hu.root2 ?_ hu.unit2
      (isUnit_of_mul_eq_one _ (532 : O729) (by decide))
    rw [hk.weight2]; decide
  have h523 : α20 = 523 := by
    rw [unit_root_weight20 O729_three_pow a20 α20 hu.root20 hu.unit20, hk.weight20]
  refine ⟨h37, h523, ?_⟩
  rw [h37, h523]; decide

/-- The quotient `r_* = α₂₀/α₂` and `r_*⁻²` modulo 729: both are `487 = 1 + 486`. -/
theorem quotient_congruence (α2 α20 r s : O729) (h2 : α2 = 37) (h20 : α20 = 523)
    (hr : α20 = r * α2) (hs : s * r ^ 2 = 1) : r = 1 + 486 ∧ s = 1 + 486 := by
  have hr' : r = 487 := by
    have : r = r * (37 * 532) := by rw [show (37 : O729) * 532 = 1 by decide, mul_one]
    rw [this, ← mul_assoc, ← h2, ← hr, h20]; decide
  refine ⟨hr'.trans (by decide), ?_⟩
  have : s = s * (487 ^ 2 * 487) := by
    rw [show (487 : O729) ^ 2 * 487 = 1 by decide, mul_one]
  rw [this, ← mul_assoc, ← hr', hs, one_mul]
  exact hr'.trans (by decide)

/-- Division by 27: if `27 · B̃ ≡ r_*⁻² - 1 = 486 mod 729`, then `B = 18 mod 27`. -/
theorem divide_by_27 (B : O27) (h : mul27 729 B = (1 + 486) - 1) : B = 18 := by
  obtain ⟨b, c⟩ := B
  have h1 := congrArg QR.re h
  have h2 := congrArg QR.im h
  simp only [mul27] at h1 h2
  have hb : ∀ b : ZMod 27, 27 * ((b.val : ℕ) : ZMod 729) = ((1 + 486 : O729) - 1).re →
      b = 18 := by decide
  have hc : ∀ c : ZMod 27, 27 * ((c.val : ℕ) : ZMod 729) = ((1 + 486 : O729) - 1).im →
      c = 0 := by decide
  rw [hb b h1, hc c h2]; rfl

/-- `9 z` modulo 27 only depends on `z` modulo three. -/
theorem nine_mul_of_r273_zero : ∀ z : O27, r273 z = 0 → 9 * z = 0 := by
  intro ⟨a, b⟩; revert a b; decide

/-! ### Local and global matching (§4), as hypotheses. -/

/-- Arithmetic-to-local at `σ₃²`: in compatible ordered eigenbases (with `ε(σ₃) = 1`) the
diagonal `H`-reading of `B = (R'R⁻¹ - I)/27` at `σ₃²` is `(r_*⁻² - 1)/27` for
`r_* = α₂₀/α₂`. -/
structure FrobeniusComparison (N : ℕ) (α2 α20 : QR N (-1)) (B3 : O27) : Prop where
  reading : ∃ r s : QR N (-1), α20 = r * α2 ∧ s * r ^ 2 = 1 ∧ mul27 N B3 = s - 1

/-- Certificate matching at the two squared Frobenius elements (`§4`): `A = B + 9Z`,
the normalized diagonal readings `A_H(g₃) = A_H(g₁₇) = B_H(g₁₇) = 0`, and the middle-axis
comparison of the unit calculation: `Z = a[R] + b[S]` with Kummer readings `-2, 0` at `g₃`
and `-1, 0` at `g₁₇`. -/
structure CertificateMatching (A3 A17 B3 B17 Z3 Z17 : O27) : Prop where
  at3 : A3 = B3 + 9 * Z3
  at17 : A17 = B17 + 9 * Z17
  A3_zero : A3 = 0
  A17_zero : A17 = 0
  B17_zero : B17 = 0
  middle : ∃ a b κR3 κS3 κR17 κS17 : F9, κR3 = -2 ∧ κS3 = 0 ∧ κR17 = -1 ∧ κS17 = 0 ∧
    r273 Z3 = a * κR3 + b * κS3 ∧ r273 Z17 = a * κR17 + b * κS17

/-- The matching forces `B_H(g₃) = 0` modulo 27. -/
theorem matching_forces_B3 (A3 A17 B3 B17 Z3 Z17 : O27)
    (hm : CertificateMatching A3 A17 B3 B17 Z3 Z17) : B3 = 0 := by
  obtain ⟨a, b, κR3, κS3, κR17, κS17, hR3, hS3, hR17, hS17, hZ3, hZ17⟩ := hm.middle
  have h17 : 9 * Z17 = 0 := by
    have := hm.at17; rw [hm.A17_zero, hm.B17_zero, zero_add] at this; exact this.symm
  -- `9 Z₁₇ = 0` forces `Z₁₇ ≡ 0 mod 3`
  have hz17 : r273 Z17 = 0 := by
    have : ∀ z : O27, 9 * z = 0 → r273 z = 0 := by intro ⟨a, b⟩; revert a b; decide
    exact this _ h17
  have hz3 : r273 Z3 = 0 := by
    have h' := hZ17
    rw [hR17, hS17, hz17] at h'
    rw [hZ3, hR3, hS3, span_factor_two, ← h', mul_zero]
  have := hm.at3
  rw [hm.A3_zero, nine_mul_of_r273_zero _ hz3, add_zero] at this
  exact this.symm

/-- **Main theorem.** The Hecke readings, the unit-root identification, the Frobenius
comparison at `σ₃²` and the certificate matching are contradictory. -/
theorem nonunit_contradiction (a2 a20 α2 α20 : O729) (A3 A17 B3 B17 Z3 Z17 : O27)
    (hk : HeckeReadings a2 a20) (hu : UnitRoots a2 a20 α2 α20)
    (hf : FrobeniusComparison 729 α2 α20 B3)
    (hm : CertificateMatching A3 A17 B3 B17 Z3 Z17) : False := by
  obtain ⟨h2, h20, -⟩ := unit_root_congruences a2 a20 α2 α20 hk hu
  obtain ⟨r, s, hr, hs, hB⟩ := hf.reading
  have hs' := (quotient_congruence α2 α20 r s h2 h20 hr hs).2
  rw [hs'] at hB
  have h18 := divide_by_27 B3 hB
  rw [matching_forces_B3 A3 A17 B3 B17 Z3 Z17 hm] at h18
  exact absurd h18 (by decide)

/-! ### Special-prime diagonals for `18 ∣ n`. -/

def u17 : (ZMod 81)ˣ := ⟨17, 62, by decide, by decide⟩
def u5 : (ZMod 27)ˣ := ⟨5, 11, by decide, by decide⟩

/-- `v₃(17ⁿ - 1) ≥ 4` and `v₃(5ⁿ - 1) ≥ 3` for every integer `n` with `18 ∣ n` (i.e. `n`
even and `9 ∣ n`), including negative `n`. -/
theorem special_exponents (n : ℤ) (hn : 18 ∣ n) : u17 ^ n = 1 ∧ u5 ^ n = 1 := by
  obtain ⟨k, rfl⟩ := hn
  have h17 : u17 ^ (18 : ℤ) = 1 := by decide
  have h5 : u5 ^ (18 : ℤ) = 1 := by decide
  rw [zpow_mul, zpow_mul, h17, h5, one_zpow, one_zpow]
  exact ⟨rfl, rfl⟩

/-- At `17`, `9 ∣ n` alone is not enough for the odd multiples: `17⁹ ≢ 1 mod 81`. -/
theorem special_exponent_sharp : u17 ^ (9 : ℤ) ≠ 1 ∧ u17 ^ (2 : ℤ) ≠ 1 ∧ u5 ^ (6 : ℤ) ≠ 1 := by
  decide

/-! ### Negative control: precision `243`. -/

/-- Modulo 243 the readings reduce to `a₃ ≡ 142` and `a₃ ≡ 37`, so both unit roots are `37`,
`r_* ≡ 1`, and `27 · B̃ ≡ 0` holds for `B = 0`, `9` and `18`: the reading is seen only modulo
nine, where `18 ≡ 0`. -/
theorem precision243_collapse :
    red (by norm_num : 243 ∣ 729) (-1) (628 : O729) = 142 ∧
    red (by norm_num : 243 ∣ 729) (-1) (523 : O729) = 37 ∧
    (37 : O243) ^ 2 - 142 * 37 - 3 = 0 ∧ (37 : O243) ^ 2 - 37 * 37 - 3 ^ 19 = 0 ∧
    (1 + 486 : O243) = 1 ∧
    mul27 243 18 = 0 ∧ mul27 243 9 = 0 ∧ mul27 243 0 = 0 ∧ mul27 729 18 ≠ 0 := by
  decide

/-- At precision 243 every hypothesis of the comparison is satisfiable: the contradiction is
lost. (The unit roots at precision 243 are again unique, by `unit_root_unique`.) -/
theorem precision243_consistent :
    ∃ (a2 a20 α2 α20 : O243) (A3 A17 B3 B17 Z3 Z17 : O27),
      a2 = 142 ∧ a20 = 37 ∧
      α2 ^ 2 - a2 * α2 - 3 = 0 ∧ IsUnit α2 ∧ α20 ^ 2 - a20 * α20 - 3 ^ 19 = 0 ∧ IsUnit α20 ∧
      FrobeniusComparison 243 α2 α20 B3 ∧ CertificateMatching A3 A17 B3 B17 Z3 Z17 := by
  have hu : IsUnit (37 : O243) := isUnit_of_mul_eq_one _ (46 : O243) (by decide)
  refine ⟨142, 37, 37, 37, 0, 0, 0, 0, 0, 0, rfl, rfl, by decide, hu, by decide, hu,
    ⟨1, 1, by decide, by decide, by decide⟩, ?_⟩
  exact ⟨by simp, by simp, rfl, rfl, rfl,
    ⟨0, 0, -2, 0, -1, 0, rfl, rfl, rfl, rfl, by simp, by simp⟩⟩

/-- Lifts agreeing modulo 243 give different readings modulo 27: `a₃ = 523` (the computed
value) gives `r_* = 523/37 = 487`, `r_*⁻² = 487` and `B_H = 18`, while the lift `a₃ = 37`
gives `r_* = 1` and `B_H = 0`. -/
theorem precision243_lifts :
    red (by norm_num : 243 ∣ 729) (-1) (523 : O729) =
      red (by norm_num : 243 ∣ 729) (-1) (37 : O729) ∧
    (37 : O729) * 532 = 1 ∧ (523 : O729) * 532 = 487 ∧ (487 : O729) * 487 ^ 2 = 1 ∧
    mul27 729 18 = (487 : O729) - 1 ∧
    (37 : O729) * 532 = 1 ∧ mul27 729 0 = (1 : O729) - 1 := by
  decide

end ReductiveReciprocity.JLNonunitDigits
