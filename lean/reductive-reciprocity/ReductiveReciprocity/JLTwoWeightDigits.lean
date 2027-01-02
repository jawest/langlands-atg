import ReductiveReciprocity.JLNonunitDigits

/-! Finite digit comparison for the two-weight route
(`research/reductive-reciprocity/INNER-SPEH-TWO-WEIGHTS.md`).

Coefficients are in `𝒪 = ℤ₃[i]` modulo `243`, `81` and `27`. From the Hecke readings

| weight | modulus | `a₃` |
|---|---|---|
| 2 | 243 | 142 |
| 6 | 27  | 19  |
| 8 | 243 | 37  |

and the unit-root equations `X² - a₃X - 3^(k-1)`, we force the ordinary roots `37 mod 243`,
`19 mod 27`, `37 mod 243`; the ratios `α₈/α₂ = 1 mod 243` and `α₆/α₂ = 10 mod 27`; the divided
weight-eight reading `((α₈/α₂)⁻² - 1)/9 = 0 mod 27` (the factor `9` is cleared at modulus 243);
and with the weight-six correction `(α₆/α₂)⁻² - 1 = 9 mod 27` the diagonal
`B_H(Φ₃²) = 0 - 9 = 18 mod 27`. With the certificate matching of the nonunit note this is
contradictory (`matching_forces_B3`).

The Hecke readings (`TwoWeightHecke`), the unit-root identification (`TwoWeightRoots`) and the
Galois-side formula for the diagonal of `B = D₃ - 3D₂` (`TwoWeightComparison`) are explicit
hypotheses. Nothing certifies the modular-symbol data, the weight-six/eight lifts or the local
matching. -/

namespace ReductiveReciprocity.JLTwoWeightDigits

open ReductiveReciprocity.JLResidual ReductiveReciprocity.JLResidual.QR
open ReductiveReciprocity.JLUnitDepth ReductiveReciprocity.JLNonunitDigits

abbrev O81 := QR 81 (-1)

/-- Reduction `𝒪/243 → 𝒪/27`. -/
abbrev r24327 : O243 →+* O27 := red (by norm_num) (-1)

/-- `9 · x̃` modulo `N` for a lift `x̃` of `x ∈ 𝒪/27`: division by nine from `𝒪/N`, well
defined for `N ∣ 243`, and determining `x` modulo 27 only when `N = 243`. -/
def mul9 (N : ℕ) (x : O27) : QR N (-1) := ⟨9 * (x.re.val : ZMod N), 9 * (x.im.val : ZMod N)⟩

/-- If `3ᵐ = 0`, the unit root of `x² - a x - 3ᵐ` is `a`. -/
theorem unit_root_of_vanishing {R : Type*} [CommRing R] {m : ℕ} (h : (3 : R) ^ m = 0)
    (a x : R) (hx : x ^ 2 - a * x - 3 ^ m = 0) (hxu : IsUnit x) : x = a := by
  obtain ⟨u, hu⟩ := hxu.exists_left_inv
  have e : x * (x - a) = 0 := by rw [h] at hx; linear_combination hx
  have := congrArg (u * ·) e
  simp only [← mul_assoc, hu, one_mul, mul_zero] at this
  exact sub_eq_zero.mp this

theorem O27_three_pow_six : (3 : O27) ^ 6 = 0 := by decide

/-- External Hecke readings (modular symbols), as hypotheses. -/
structure TwoWeightHecke (a2 : O243) (a6 : O27) (a8 : O243) : Prop where
  weight2 : a2 = 142
  weight6 : a6 = 19
  weight8 : a8 = 37

/-- Arithmetic-to-local input: the ordinary eigenvalues at `Φ₃` are the unit roots of
`X² - a₃X - 3^(k-1)` for `k = 2, 6, 8` (`ψ(3) = -1`). -/
structure TwoWeightRoots (a2 : O243) (a6 : O27) (a8 : O243) (α2 : O243) (α6 : O27)
    (α8 : O243) : Prop where
  root2 : α2 ^ 2 - a2 * α2 - 3 = 0
  unit2 : IsUnit α2
  root6 : α6 ^ 2 - a6 * α6 - 3 ^ 5 = 0
  unit6 : IsUnit α6
  root8 : α8 ^ 2 - a8 * α8 - 3 ^ 7 = 0
  unit8 : IsUnit α8

/-- The three ordinary roots are forced: `37 mod 243`, `19 mod 27`, `37 mod 243`. -/
theorem two_weight_roots (a2 : O243) (a6 : O27) (a8 : O243) (α2 : O243) (α6 : O27)
    (α8 : O243) (hk : TwoWeightHecke a2 a6 a8) (hr : TwoWeightRoots a2 a6 a8 α2 α6 α8) :
    α2 = 37 ∧ α6 = 19 ∧ α8 = 37 := by
  refine ⟨?_, ?_, ?_⟩
  · refine unit_root_unique O243_three_pow a2 α2 37 hr.root2 ?_ hr.unit2
      (isUnit_of_mul_eq_one _ (46 : O243) (by decide))
    rw [hk.weight2]; decide
  · rw [unit_root_of_vanishing (m := 5) (by decide) a6 α6 hr.root6 hr.unit6, hk.weight6]
  · rw [unit_root_of_vanishing (m := 7) (by decide) a8 α8 hr.root8 hr.unit8, hk.weight8]

/-- Weight eight against weight two modulo 243: `r = 1`, `r⁻² = 1`, and the divided reading
`(r⁻² - 1)/9` is `0` modulo 27. -/
theorem weight8_divided (r8 s8 : O243) (D3 : O27) (hr : (37 : O243) = r8 * 37)
    (hs : s8 * r8 ^ 2 = 1) (hD : mul9 243 D3 = s8 - 1) : r8 = 1 ∧ s8 = 1 ∧ D3 = 0 := by
  have hr1 : r8 = 1 := by
    calc r8 = r8 * (37 * 46) := by rw [show (37 : O243) * 46 = 1 by decide, mul_one]
      _ = 1 := by rw [← mul_assoc, ← hr]; decide
  have hs1 : s8 = 1 := by rw [hr1, one_pow, mul_one] at hs; exact hs
  refine ⟨hr1, hs1, ?_⟩
  rw [hs1, sub_self] at hD
  obtain ⟨b, c⟩ := D3
  have h1 := congrArg QR.re hD
  have h2 := congrArg QR.im hD
  simp only [mul9, zero_re, zero_im] at h1 h2
  have key : ∀ b : ZMod 27, 9 * ((b.val : ℕ) : ZMod 243) = 0 → b = 0 := by decide
  rw [key b h1, key c h2]; rfl

/-- Weight six against weight two modulo 27: `α₂ ≡ 10`, `r = 19/10 = 10`, `r⁻² = 10`, and the
correction `r⁻² - 1 = 9`. -/
theorem weight6_correction (r6 s6 : O27) (hr : (19 : O27) = r6 * r24327 37)
    (hs : s6 * r6 ^ 2 = 1) : r24327 37 = 10 ∧ r6 = 10 ∧ s6 = 10 ∧ s6 - 1 = 9 := by
  have h10 : r24327 37 = 10 := by decide
  rw [h10] at hr
  have hr10 : r6 = 10 := by
    calc r6 = r6 * (10 * 19) := by rw [show (10 : O27) * 19 = 1 by decide, mul_one]
      _ = 10 := by rw [← mul_assoc, ← hr]; decide
  have hs10 : s6 = 10 := by
    calc s6 = s6 * (10 ^ 2 * 10) := by rw [show (10 : O27) ^ 2 * 10 = 1 by decide, mul_one]
      _ = 10 := by rw [← mul_assoc, ← hr10, hs, one_mul, hr10]
  exact ⟨h10, hr10, hs10, by rw [hs10]; decide⟩

/-- Galois-side input: at `Φ₃²` (with `ε(Φ₃) = 1`) the diagonal of `B = D₃ - 3D₂` is
`((α₈/α₂)⁻² - 1)/9 - ((α₆/α₂)⁻² - 1)` modulo 27, the first quotient read at modulus 243. -/
structure TwoWeightComparison (α2 : O243) (α6 : O27) (α8 : O243) (B3 : O27) : Prop where
  reading : ∃ (r8 s8 : O243) (D3 r6 s6 : O27), α8 = r8 * α2 ∧ s8 * r8 ^ 2 = 1 ∧
    mul9 243 D3 = s8 - 1 ∧ α6 = r6 * r24327 α2 ∧ s6 * r6 ^ 2 = 1 ∧ B3 = D3 - (s6 - 1)

/-- The diagonal reading is forced to be `18` modulo 27. -/
theorem two_weight_reading (a2 : O243) (a6 : O27) (a8 : O243) (α2 : O243) (α6 : O27)
    (α8 : O243) (B3 : O27) (hk : TwoWeightHecke a2 a6 a8)
    (hr : TwoWeightRoots a2 a6 a8 α2 α6 α8) (hc : TwoWeightComparison α2 α6 α8 B3) :
    B3 = 18 := by
  obtain ⟨h2, h6, h8⟩ := two_weight_roots a2 a6 a8 α2 α6 α8 hk hr
  obtain ⟨r8, s8, D3, r6, s6, e8, hs8, hD, e6, hs6, hB⟩ := hc.reading
  rw [h2, h8] at e8
  rw [h2, h6] at e6
  have hD3 := (weight8_divided r8 s8 D3 e8 hs8 hD).2.2
  have hs6' := (weight6_correction r6 s6 e6 hs6).2.2.2
  rw [hB, hD3, hs6']; decide

/-- **Main theorem.** Two-weight data plus the certificate matching of the nonunit note are
contradictory. -/
theorem two_weight_contradiction (a2 : O243) (a6 : O27) (a8 : O243) (α2 : O243) (α6 : O27)
    (α8 : O243) (A3 A17 B3 B17 Z3 Z17 : O27) (hk : TwoWeightHecke a2 a6 a8)
    (hr : TwoWeightRoots a2 a6 a8 α2 α6 α8) (hc : TwoWeightComparison α2 α6 α8 B3)
    (hm : CertificateMatching A3 A17 B3 B17 Z3 Z17) : False := by
  have h18 := two_weight_reading a2 a6 a8 α2 α6 α8 B3 hk hr hc
  rw [matching_forces_B3 A3 A17 B3 B17 Z3 Z17 hm] at h18
  exact absurd h18 (by decide)

/-! ### Negative control: weight eight at modulus 81. -/

/-- The weight-eight comparison read only at modulus 81. -/
structure TwoWeightComparison81 (α2 : O81) (α6 : O27) (α8 : O81) (B3 : O27) : Prop where
  reading : ∃ (r8 s8 : O81) (D3 r6 s6 : O27), α8 = r8 * α2 ∧ s8 * r8 ^ 2 = 1 ∧
    mul9 81 D3 = s8 - 1 ∧ α6 = r6 * red (by norm_num : 27 ∣ 81) (-1) α2 ∧ s6 * r6 ^ 2 = 1 ∧
    B3 = D3 - (s6 - 1)

/-- At modulus 81 the divided digit is only known modulo nine: `9 · D̃ ≡ 0 mod 81` for
`D = 0, 9, 18`, while at 243 only `D = 0` survives. -/
theorem precision81_divided_ambiguous :
    mul9 81 0 = 0 ∧ mul9 81 9 = 0 ∧ mul9 81 18 = 0 ∧
    mul9 243 9 ≠ 0 ∧ mul9 243 18 ≠ 0 := by decide

/-- At modulus 81 all hypotheses, including the certificate matching, are satisfiable:
the choice `D₃ = 9` gives `B₃ = 9 - 9 = 0`, and the contradiction is lost. -/
theorem precision81_consistent :
    ∃ (a2 a8 α2 α8 : O81) (a6 α6 : O27) (A3 A17 B3 B17 Z3 Z17 : O27),
      a2 = 142 ∧ a6 = 19 ∧ a8 = 37 ∧
      α2 ^ 2 - a2 * α2 - 3 = 0 ∧ IsUnit α2 ∧ α6 ^ 2 - a6 * α6 - 3 ^ 5 = 0 ∧ IsUnit α6 ∧
      α8 ^ 2 - a8 * α8 - 3 ^ 7 = 0 ∧ IsUnit α8 ∧
      TwoWeightComparison81 α2 α6 α8 B3 ∧ CertificateMatching A3 A17 B3 B17 Z3 Z17 := by
  have hu : IsUnit (37 : O81) := isUnit_of_mul_eq_one _ (46 : O81) (by decide)
  refine ⟨142, 37, 37, 37, 19, 19, 0, 0, 0, 0, 0, 0, rfl, rfl, rfl, by decide, hu, by decide,
    isUnit_of_mul_eq_one _ (10 : O27) (by decide), by decide, hu,
    ⟨1, 1, 9, 10, 10, by decide, by decide, by decide, by decide, by decide, by decide⟩, ?_⟩
  exact ⟨by simp, by simp, rfl, rfl, rfl,
    ⟨0, 0, -2, 0, -1, 0, rfl, rfl, rfl, rfl, by simp, by simp⟩⟩

end ReductiveReciprocity.JLTwoWeightDigits
