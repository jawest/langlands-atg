import ReductiveReciprocity.JLUnitDepth

open ReductiveReciprocity.JLResidual ReductiveReciprocity.JLResidual.QR
open ReductiveReciprocity.JLUnitDepth

/-! Denominators and ratios modulo 27. -/

example : ratio (⟨1, 1⟩ : W27) 16 * conj ⟨1, 1⟩ = ⟨1, 1⟩ :=
  (ratio_spec _ 16 (by decide)).2.1
example : IsUnit (conj (⟨5, 2⟩ : W27)) := (ratio_spec _ 1 (by decide)).1
example : IsUnit (conj (⟨1, 1⟩ : W17)) := (ratio_spec _ 10 (by decide)).1
example : ratio (⟨5, 2⟩ : W27) 1 * ratio ⟨1, 1⟩ 16 = ⟨13, 1⟩ := three_ratios.2.2.2.2.2
example : ratio (⟨5, 2⟩ : W27) 1 * ⟨13, 19⟩ = ⟨1, 3⟩ := three_zeta.2.2.2.2.2.1

/-! Frobenius squares. -/

example : ((u289 ^ (-1 : ℤ) : (ZMod 27)ˣ) : ZMod 27) = 10 := u289_zpow _ (by decide)
example : ((u289 ^ (-7 : ℤ) : (ZMod 27)ˣ) : ZMod 27) = 10 := u289_zpow _ (by decide)
example : ((u289 ^ (5 : ℤ) : (ZMod 27)ˣ) : ZMod 27) = 10 := u289_zpow _ (by decide)
-- the other residues give other values
example : ((u289 ^ (-3 : ℤ) : (ZMod 27)ˣ) : ZMod 27) = 1 := by decide
example : ((u289 ^ (-2 : ℤ) : (ZMod 27)ˣ) : ZMod 27) = 19 := by decide
example (x : ZMod 3) : x ^ 3 - x + 1 ≠ 0 := residue_cubic_no_root x

/-! `C = -1` versus `C = 1`: the hypotheses of the reduction are satisfiable with `C = -1`
(so the reduction is not vacuous), its conclusion then contradicts `a₃ ≡ 7`, and `C = 1`
(the digit matching `a₃ ≡ 7`) is incompatible with the readings. -/

example : ordinaryTrace 1 = 7 ∧ ordinaryTrace (-1) = 16 := ⟨by decide, by decide⟩
example : ExternalA3 1 := by unfold ExternalA3; decide
example : ¬ ExternalA3 (-1) := by unfold ExternalA3; decide

/-- A concrete satisfying instance with `C = -1`, `n = -1`. -/
example : r273 (-1) = -1 ∧ ordinaryTrace (-1) = 16 :=
  unit_depth_reduction (-1) (by decide) (-1) 1 0 (-2) 0 (-1) 0 rfl rfl rfl rfl
    1 8 (by decide) (by decide) 0 3 (-3) 3 6 0 3 7 0 (by decide) (by decide)
    rfl (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide)

/-- With `C = 1` no readings satisfy the hypotheses. -/
example (n : ℤ) (hn : n ≡ -1 [ZMOD 3]) (a b κR3 κS3 κR17 κS17 : F9)
    (hR3 : κR3 = -2) (hS3 : κS3 = 0) (hR17 : κR17 = -1) (hS17 : κS17 = 0)
    (Z3 Z17 : O9) (hZ3 : r93 Z3 = a * κR3 + b * κS3) (hZ17 : r93 Z17 = a * κR17 + b * κS17)
    (A3 L3 K3 A17 L17 K17 : O9) (t : ZMod 9) (k3 k17 : O9)
    (hk3 : r93 k3 = κR3) (hk17 : r93 k17 = κS17)
    (hA3 : A3 = 0) (hL3 : L3 = -12 * r279 1) (hK3 : 2 * K3 = 3 * k3)
    (ht : 3 * ((t.val : ℕ) : ZMod 27) = ((u289 ^ n : (ZMod 27)ˣ) : ZMod 27) - 1)
    (hA17 : 2 * A17 = scalar (-t)) (hL17 : L17 * (-17) = 96) (hK17 : 2 * K17 = 3 * k17)
    (h3 : A3 = L3 - K3 + 3 * Z3) (h17 : A17 = L17 - K17 + 3 * Z17) : False := by
  have := (unit_depth_reduction n hn 1 a b κR3 κS3 κR17 κS17 hR3 hS3 hR17 hS17 Z3 Z17 hZ3 hZ17
    A3 L3 K3 A17 L17 K17 t k3 k17 hk3 hk17 hA3 hL3 hK3 ht hA17 hL17 hK17 h3 h17).1
  exact absurd this (by decide)

/-! The factor two in `Z(g₃) = 2 Z(g₁₇)` matters: with factor one the same readings
would force `C = 0`, and `2 ≠ 1` in `𝔽₉`. -/

example {K : Type*} [CommRing K] (h3 : (3 : K) = 0) (C z3 z17 : K)
    (hspan : z3 = 1 * z17) (hz3 : z3 = 4 * C - 1) (hz17 : z17 = -1) : C = 0 := by
  linear_combination hspan - hz3 + hz17 - C * h3
example : (2 : F9) ≠ 1 := by decide
example : (-1 : F9) ≠ 1 := by decide
example (C : F9) (z3 z17 : F9) (hspan : z3 = 2 * z17) (hz3 : z3 = 4 * C - 1)
    (hz17 : z17 = -1) : C = -1 := char_three_comparison F9_three C z3 z17 hspan hz3 hz17
-- `C` in `𝔽₉` need not be in the prime field a priori; `i` is a legitimate value to test
example : (4 * (⟨0, 1⟩ : F9) - 1) ≠ 2 * (-1) := by decide

/-! The external input appears only as a hypothesis. -/

example (C : O27) (h : ExternalA3 C) : r273 C ≠ -1 := fun hC => by
  rw [ExternalA3, ordinaryTrace_of_minus_one C hC] at h; exact absurd h (by decide)

#print axioms ReductiveReciprocity.JLUnitDepth.red
#print axioms ReductiveReciprocity.JLUnitDepth.red_comp
#print axioms ReductiveReciprocity.JLUnitDepth.F9_three
#print axioms ReductiveReciprocity.JLUnitDepth.r93_of_three_mul
#print axioms ReductiveReciprocity.JLUnitDepth.three_mul_of_r93
#print axioms ReductiveReciprocity.JLUnitDepth.three_mul_congr
#print axioms ReductiveReciprocity.JLUnitDepth.nine_mul_of_r273
#print axioms ReductiveReciprocity.JLUnitDepth.three_ratios
#print axioms ReductiveReciprocity.JLUnitDepth.three_zeta
#print axioms ReductiveReciprocity.JLUnitDepth.three_uniformizer
#print axioms ReductiveReciprocity.JLUnitDepth.residue_cubic_no_root
#print axioms ReductiveReciprocity.JLUnitDepth.frobenius_translate
#print axioms ReductiveReciprocity.JLUnitDepth.three_K
#print axioms ReductiveReciprocity.JLUnitDepth.seventeen_powers
#print axioms ReductiveReciprocity.JLUnitDepth.u289
#print axioms ReductiveReciprocity.JLUnitDepth.u289_pow_three
#print axioms ReductiveReciprocity.JLUnitDepth.u289_zpow
#print axioms ReductiveReciprocity.JLUnitDepth.third_of_ten
#print axioms ReductiveReciprocity.JLUnitDepth.A17_reading
#print axioms ReductiveReciprocity.JLUnitDepth.L17_reading
#print axioms ReductiveReciprocity.JLUnitDepth.char_three_comparison
#print axioms ReductiveReciprocity.JLUnitDepth.char_three_comparison_field
#print axioms ReductiveReciprocity.JLUnitDepth.span_factor_two
#print axioms ReductiveReciprocity.JLUnitDepth.ordinaryTrace
#print axioms ReductiveReciprocity.JLUnitDepth.ordinary_inverse
#print axioms ReductiveReciprocity.JLUnitDepth.ordinaryTrace_eq
#print axioms ReductiveReciprocity.JLUnitDepth.ordinaryTrace_of_minus_one
#print axioms ReductiveReciprocity.JLUnitDepth.unit_depth_reduction
#print axioms ReductiveReciprocity.JLUnitDepth.ExternalA3
#print axioms ReductiveReciprocity.JLUnitDepth.unit_depth_contradiction
#print axioms ReductiveReciprocity.JLUnitDepth.ordinaryTrace_values
