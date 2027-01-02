import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-! The finite divisibility step behind formula (2) of
`research/reductive-reciprocity/INNER-SPEH-SCALAR-POLE.md`.

Pointwise at a pair `(g, h)`, with `R` the coefficient ring and `M` an `R`-module of adjoint
values, write `ε = ε(g)`, `p = p(g)`, `c = c(h)`, `S = 27 s(h)` (integral by (1)), and let `w`
be the acted-on value of `z` entering `(d₉ - d₃) z`, so that `d₉z = d₃z + (ε⁶ - 1) w`. From
`S - σ c ∈ 9R`, `ε⁶ - 1 ∈ 9R` and `d₃z = -p ε c` we prove
`ε⁷ S p + σ d₉z ∈ 9M`, the denominator-cleared form of `P + (σ/3) d₉z ≡ 0 mod 3`.

We also prove that every unit of `ℤ₃` has sixth power `1` modulo nine (through `ZMod 9`),
record the failure of the exponent four at `5`, and the scalar countercheck `s = 1/9`.

Nothing here concerns Kummer theory, global reciprocity or any lifting theorem: the
hypotheses (1), `d₃z = -p ⌣ c` and the description of `d₉ - d₃` are inputs. -/

namespace ReductiveReciprocity.JLScalarPole

/-! ### The cancellation. -/

/-- **Denominator-cleared cancellation.** If `S - σc = 9t`, `ε⁶ - 1 = 9e`,
`d₃z = -(εc) p` and `d₉z = d₃z + (ε⁶ - 1) w`, then `ε⁷ S p + σ d₉z = 9 m` with the explicit
`m = (σ c ε e + ε⁷ t) p + (σ e) w`. -/
theorem cancellation {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (ε σ c S t e : R) (p w d3z d9z : M)
    (hS : S - σ * c = 9 * t) (hε : ε ^ 6 - 1 = 9 * e)
    (hd3 : d3z = -((ε * c) • p)) (hd9 : d9z = d3z + (ε ^ 6 - 1) • w) :
    (ε ^ 7 * S) • p + σ • d9z = (9 : R) • ((σ * c * ε * e + ε ^ 7 * t) • p + (σ * e) • w) := by
  have hS' : S = σ * c + 9 * t := by linear_combination hS
  have h7 : ε ^ 7 * S = σ * c * ε + σ * c * ε * (ε ^ 6 - 1) + 9 * (ε ^ 7 * t) := by
    rw [hS']; ring
  rw [hd9, hd3, h7, hε]
  module

/-- The same statement as divisibility by nine in `M`. -/
theorem cancellation_mem {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (ε σ c S : R) (p w d3z d9z : M)
    (hS : ∃ t, S - σ * c = 9 * t) (hε : ∃ e, ε ^ 6 - 1 = 9 * e)
    (hd3 : d3z = -((ε * c) • p)) (hd9 : d9z = d3z + (ε ^ 6 - 1) • w) :
    ∃ m : M, (ε ^ 7 * S) • p + σ • d9z = (9 : R) • m := by
  obtain ⟨t, ht⟩ := hS
  obtain ⟨e, he⟩ := hε
  exact ⟨_, cancellation ε σ c S t e p w d3z d9z ht he hd3 hd9⟩

/-- Scalar version (`M = R`), as membership in the ideal `9R`. -/
theorem cancellation_ideal {R : Type*} [CommRing R] (ε σ c S p w d3z d9z : R)
    (hS : S - σ * c ∈ Ideal.span {(9 : R)}) (hε : ε ^ 6 - 1 ∈ Ideal.span {(9 : R)})
    (hd3 : d3z = -(p * ε * c)) (hd9 : d9z = d3z + (ε ^ 6 - 1) * w) :
    p * ε ^ 7 * S + σ * d9z ∈ Ideal.span {(9 : R)} := by
  obtain ⟨t, ht⟩ := Ideal.mem_span_singleton'.mp hS
  obtain ⟨e, he⟩ := Ideal.mem_span_singleton'.mp hε
  have := cancellation ε σ c S t e p w d3z d9z (by rw [← ht]; ring) (by rw [← he]; ring)
    (by rw [hd3, smul_eq_mul]; ring) (by rw [hd9, smul_eq_mul])
  simp only [smul_eq_mul] at this
  rw [Ideal.mem_span_singleton']
  exact ⟨_, by rw [mul_comm _ (9 : R), ← this]; ring⟩

/-- Without `ε⁶ ≡ 1`, i.e. replacing the twist difference six by four, the cancellation
fails: at `ε = 5` (with `c = S = 0`, `σ = p = w = 1`) the sum is `5⁴ - 1 = 624 ∉ 9ℤ`. -/
theorem twist_four_fails :
    ¬ ((9 : ℤ) ∣ 1 * 5 ^ 7 * 0 + 1 * (-(1 * 5 * 0) + (5 ^ 4 - 1) * 1)) := by decide

/-! ### Sixth powers of units modulo nine. -/

theorem zmod9_three_mul_or_pow_six : ∀ x : ZMod 9, 3 * x = 0 ∨ x ^ 6 = 1 := by decide

/-- Every unit of `ZMod 9` has sixth power one. -/
theorem zmod9_unit_pow_six (x : ZMod 9) (hx : IsUnit x) : x ^ 6 = 1 := by
  rcases zmod9_three_mul_or_pow_six x with h | h
  · exfalso
    obtain ⟨y, hy⟩ := hx.exists_right_inv
    have : (3 : ZMod 9) = 0 := by
      calc (3 : ZMod 9) = 3 * (x * y) := by rw [hy, mul_one]
        _ = 0 := by rw [← mul_assoc, h, zero_mul]
    exact absurd this (by decide)
  · exact h

/-- Integers prime to three have sixth power `1` modulo nine. -/
theorem int_pow_six (n : ℤ) (hn : ¬ (3 : ℤ) ∣ n) : (9 : ℤ) ∣ n ^ 6 - 1 := by
  have key : ((n ^ 6 - 1 : ℤ) : ZMod 9) = 0 := by
    push_cast
    rcases zmod9_three_mul_or_pow_six (n : ZMod 9) with h | h
    · exfalso; apply hn
      have : ((3 * n : ℤ) : ZMod 9) = 0 := by push_cast; exact h
      have := (ZMod.intCast_zmod_eq_zero_iff_dvd (3 * n) 9).mp this
      omega
    · rw [h, sub_self]
  exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd _ 9).mp key

/-- **Every 3-adic unit has sixth power one modulo nine:** `x⁶ - 1 ∈ 9ℤ₃`. -/
theorem padic_unit_pow_six (x : ℤ_[3]) (hx : IsUnit x) :
    x ^ 6 - 1 ∈ Ideal.span {(9 : ℤ_[3])} := by
  have hk := PadicInt.ker_toZModPow (p := 3) 2
  have h9 : ((3 : ℕ) : ℤ_[3]) ^ 2 = 9 := by norm_num
  rw [h9] at hk
  rw [← hk, RingHom.mem_ker, map_sub, map_pow, map_one]
  have hu : IsUnit (PadicInt.toZModPow 2 x : ZMod (3 ^ 2)) := hx.map _
  exact sub_eq_zero.mpr (zmod9_unit_pow_six _ hu)

/-- The exponent four does not work: `5⁴ ≢ 1 mod 9`, although `5` is a unit. -/
theorem pow_four_fails : (5 : ZMod 9) ^ 4 ≠ 1 ∧ IsUnit (5 : ZMod 9) ∧ ¬ (9 : ℤ) ∣ 5 ^ 4 - 1 :=
  ⟨by decide, isUnit_of_mul_eq_one _ 2 (by decide), by decide⟩

theorem padic_pow_four_fails : (5 : ℤ_[3]) ^ 4 - 1 ∉ Ideal.span {(9 : ℤ_[3])} := by
  intro h
  have hk := PadicInt.ker_toZModPow (p := 3) 2
  have h9 : ((3 : ℕ) : ℤ_[3]) ^ 2 = 9 := by norm_num
  rw [h9] at hk
  rw [← hk, RingHom.mem_ker, map_sub, map_pow, map_one, map_ofNat] at h
  exact absurd h (by decide)

/-! ### The scalar countercheck. -/

/-- `5⁷ - 5 = 9 · 8680` with `3 ∤ 8680`: exactly two factors of three. -/
theorem five_seven_minus_five : (5 : ℤ) ^ 7 - 5 = 9 * 8680 ∧ ¬ (3 : ℤ) ∣ 8680 := by decide

/-- `3 (5⁷ - 5) s ∈ 3ℤ` does not imply `9 s ∈ 3ℤ`: take `s = 1/9`, where
`3 (5⁷ - 5) s = 26040 = 3 · 8680` but `9 s = 1`. -/
theorem scalar_countercheck :
    ∃ s : ℚ, (∃ k : ℤ, 3 * ((5 : ℚ) ^ 7 - 5) * s = 3 * k) ∧ ¬ ∃ k : ℤ, 9 * s = 3 * k := by
  refine ⟨1 / 9, ⟨8680, by norm_num⟩, ?_⟩
  rintro ⟨k, hk⟩
  have : (1 : ℚ) = 3 * k := by rw [← hk]; norm_num
  have : (1 : ℤ) = 3 * k := by exact_mod_cast this
  omega

end ReductiveReciprocity.JLScalarPole
