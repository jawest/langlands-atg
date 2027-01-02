import ReductiveReciprocity.JLTwoWeightDigits

open ReductiveReciprocity.JLResidual ReductiveReciprocity.JLResidual.QR
open ReductiveReciprocity.JLUnitDepth ReductiveReciprocity.JLNonunitDigits
open ReductiveReciprocity.JLTwoWeightDigits

/-! Positive: the inputs other than the matching are jointly satisfiable. -/

example : TwoWeightHecke 142 19 37 := ⟨rfl, rfl, rfl⟩

example : TwoWeightRoots 142 19 37 37 19 37 :=
  ⟨by decide, isUnit_of_mul_eq_one _ (46 : O243) (by decide),
   by decide, isUnit_of_mul_eq_one _ (10 : O27) (by decide),
   by decide, isUnit_of_mul_eq_one _ (46 : O243) (by decide)⟩

example : TwoWeightComparison 37 19 37 18 :=
  ⟨⟨1, 1, 0, 10, 10, by decide, by decide, by decide, by decide, by decide, by decide⟩⟩

example : (37 : O243) ^ 2 - 142 * 37 - 3 = 0 := by decide
example : (10 : O27) ^ 2 * 10 = 1 ∧ (19 : O27) = 10 * 10 := by decide

-- forced values
example (α2 α8 : O243) (α6 : O27) (hr : TwoWeightRoots 142 19 37 α2 α6 α8) :
    α2 = 37 ∧ α6 = 19 ∧ α8 = 37 :=
  two_weight_roots _ _ _ _ _ _ ⟨rfl, rfl, rfl⟩ hr

example (α2 α8 : O243) (α6 : O27) (B3 : O27) (hr : TwoWeightRoots 142 19 37 α2 α6 α8)
    (hc : TwoWeightComparison α2 α6 α8 B3) : B3 = 18 :=
  two_weight_reading _ _ _ _ _ _ _ ⟨rfl, rfl, rfl⟩ hr hc

-- the reading 0 is not available at the true data
example : ¬ TwoWeightComparison 37 19 37 0 := fun hc => by
  have := two_weight_reading 142 19 37 37 19 37 0 ⟨rfl, rfl, rfl⟩
    ⟨by decide, isUnit_of_mul_eq_one _ (46 : O243) (by decide),
     by decide, isUnit_of_mul_eq_one _ (10 : O27) (by decide),
     by decide, isUnit_of_mul_eq_one _ (46 : O243) (by decide)⟩ hc
  exact absurd this (by decide)

example (α2 α8 : O243) (α6 A3 A17 B3 B17 Z3 Z17 : O27)
    (hr : TwoWeightRoots 142 19 37 α2 α6 α8) (hc : TwoWeightComparison α2 α6 α8 B3)
    (hm : CertificateMatching A3 A17 B3 B17 Z3 Z17) : False :=
  two_weight_contradiction _ _ _ _ _ _ _ _ _ _ _ _ ⟨rfl, rfl, rfl⟩ hr hc hm

/-! Negative controls. -/

-- Weight eight at modulus 81: everything is consistent.
example : ∃ (a2 a8 α2 α8 : O81) (a6 α6 : O27) (A3 A17 B3 B17 Z3 Z17 : O27),
    a2 = 142 ∧ a6 = 19 ∧ a8 = 37 ∧
    α2 ^ 2 - a2 * α2 - 3 = 0 ∧ IsUnit α2 ∧ α6 ^ 2 - a6 * α6 - 3 ^ 5 = 0 ∧ IsUnit α6 ∧
    α8 ^ 2 - a8 * α8 - 3 ^ 7 = 0 ∧ IsUnit α8 ∧
    TwoWeightComparison81 α2 α6 α8 B3 ∧ CertificateMatching A3 A17 B3 B17 Z3 Z17 :=
  precision81_consistent

-- At 81 the readings 18, 0 and 9 are all compatible.
example : TwoWeightComparison81 37 19 37 18 ∧ TwoWeightComparison81 37 19 37 0 ∧
    TwoWeightComparison81 37 19 37 9 :=
  ⟨⟨⟨1, 1, 0, 10, 10, by decide, by decide, by decide, by decide, by decide, by decide⟩⟩,
   ⟨⟨1, 1, 9, 10, 10, by decide, by decide, by decide, by decide, by decide, by decide⟩⟩,
   ⟨⟨1, 1, 18, 10, 10, by decide, by decide, by decide, by decide, by decide, by decide⟩⟩⟩

example : mul9 81 9 = 0 ∧ mul9 243 9 ≠ 0 := ⟨by decide, by decide⟩

-- Without the weight-six correction the weight-eight digit alone gives 0: no contradiction.
example (r8 s8 : O243) (D3 : O27) (hr : (37 : O243) = r8 * 37) (hs : s8 * r8 ^ 2 = 1)
    (hD : mul9 243 D3 = s8 - 1) : D3 = 0 := (weight8_divided r8 s8 D3 hr hs hD).2.2
example : CertificateMatching 0 0 0 0 0 0 :=
  ⟨by simp, by simp, rfl, rfl, rfl, ⟨0, 0, -2, 0, -1, 0, rfl, rfl, rfl, rfl, by simp, by simp⟩⟩

-- A weight-six reading with `α₆ ≡ α₂` (e.g. `a₆ = 10`) would give correction 0.
example : TwoWeightComparison 37 10 37 0 :=
  ⟨⟨1, 1, 0, 1, 1, by decide, by decide, by decide, by decide, by decide, by decide⟩⟩

-- The sign matters: adding the correction instead of subtracting gives 9, not 18.
example : (0 : O27) + ((10 : O27) - 1) = 9 ∧ (0 : O27) - ((10 : O27) - 1) = 18 := by decide

#print axioms ReductiveReciprocity.JLTwoWeightDigits.mul9
#print axioms ReductiveReciprocity.JLTwoWeightDigits.unit_root_of_vanishing
#print axioms ReductiveReciprocity.JLTwoWeightDigits.O27_three_pow_six
#print axioms ReductiveReciprocity.JLTwoWeightDigits.TwoWeightHecke
#print axioms ReductiveReciprocity.JLTwoWeightDigits.TwoWeightRoots
#print axioms ReductiveReciprocity.JLTwoWeightDigits.two_weight_roots
#print axioms ReductiveReciprocity.JLTwoWeightDigits.weight8_divided
#print axioms ReductiveReciprocity.JLTwoWeightDigits.weight6_correction
#print axioms ReductiveReciprocity.JLTwoWeightDigits.TwoWeightComparison
#print axioms ReductiveReciprocity.JLTwoWeightDigits.two_weight_reading
#print axioms ReductiveReciprocity.JLTwoWeightDigits.two_weight_contradiction
#print axioms ReductiveReciprocity.JLTwoWeightDigits.TwoWeightComparison81
#print axioms ReductiveReciprocity.JLTwoWeightDigits.precision81_divided_ambiguous
#print axioms ReductiveReciprocity.JLTwoWeightDigits.precision81_consistent
