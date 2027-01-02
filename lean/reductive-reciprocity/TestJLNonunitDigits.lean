import ReductiveReciprocity.JLNonunitDigits

open ReductiveReciprocity.JLResidual ReductiveReciprocity.JLResidual.QR
open ReductiveReciprocity.JLUnitDepth ReductiveReciprocity.JLNonunitDigits

/-! Positive: the inputs other than the matching are jointly satisfiable, with the
computed values. -/

example : HeckeReadings 628 523 := ⟨rfl, rfl⟩

example : UnitRoots 628 523 37 523 :=
  ⟨by decide, isUnit_of_mul_eq_one _ (532 : O729) (by decide), by decide,
    isUnit_of_mul_eq_one _ (46 : O729) (by decide)⟩

example : FrobeniusComparison 729 37 523 18 := ⟨⟨487, 487, by decide, by decide, by decide⟩⟩

example : (37 : O729) ^ 2 - 628 * 37 - 3 = 0 := by decide

example (α2 α20 : O729) (hu : UnitRoots 628 523 α2 α20) : α20 = (1 + 486) * α2 :=
  (unit_root_congruences _ _ _ _ ⟨rfl, rfl⟩ hu).2.2

example (B : O27) (hf : FrobeniusComparison 729 37 523 B) : B = 18 := by
  obtain ⟨r, s, hr, hs, hB⟩ := hf.reading
  rw [(quotient_congruence 37 523 r s rfl rfl hr hs).2] at hB
  exact divide_by_27 B hB

/-- The matching hypotheses alone are satisfiable (with `B₃ = 0`). -/
example : CertificateMatching 0 0 0 0 0 0 :=
  ⟨by simp, by simp, rfl, rfl, rfl, ⟨0, 0, -2, 0, -1, 0, rfl, rfl, rfl, rfl, by simp, by simp⟩⟩

/-- Matching with `B₃ = 18` is impossible. -/
example (A3 A17 B17 Z3 Z17 : O27) (hm : CertificateMatching A3 A17 18 B17 Z3 Z17) : False :=
  absurd (matching_forces_B3 _ _ _ _ _ _ hm) (by decide)

/-- The main contradiction, applied. -/
example (α2 α20 : O729) (A3 A17 B3 B17 Z3 Z17 : O27) (hu : UnitRoots 628 523 α2 α20)
    (hf : FrobeniusComparison 729 α2 α20 B3) (hm : CertificateMatching A3 A17 B3 B17 Z3 Z17) :
    False :=
  nonunit_contradiction 628 523 α2 α20 A3 A17 B3 B17 Z3 Z17 ⟨rfl, rfl⟩ hu hf hm

/-! Negative controls. -/

-- Precision 243: everything is consistent.
example : ∃ (a2 a20 α2 α20 : O243) (A3 A17 B3 B17 Z3 Z17 : O27),
    a2 = 142 ∧ a20 = 37 ∧
    α2 ^ 2 - a2 * α2 - 3 = 0 ∧ IsUnit α2 ∧ α20 ^ 2 - a20 * α20 - 3 ^ 19 = 0 ∧ IsUnit α20 ∧
    FrobeniusComparison 243 α2 α20 B3 ∧ CertificateMatching A3 A17 B3 B17 Z3 Z17 :=
  precision243_consistent

-- At precision 243 the readings 0 and 18 cannot be told apart.
example : FrobeniusComparison 243 37 37 18 ∧ FrobeniusComparison 243 37 37 0 :=
  ⟨⟨⟨1, 1, by decide, by decide, by decide⟩⟩, ⟨⟨1, 1, by decide, by decide, by decide⟩⟩⟩

-- At precision 729 they can.
example : ¬ FrobeniusComparison 729 37 523 0 := fun hf => by
  obtain ⟨r, s, hr, hs, hB⟩ := hf.reading
  rw [(quotient_congruence 37 523 r s rfl rfl hr hs).2] at hB
  exact absurd (divide_by_27 0 hB) (by decide)

-- Replacing the weight-twenty reading 523 by its mod-243 twin 37 removes the contradiction.
example : UnitRoots 628 37 37 37 ∧ FrobeniusComparison 729 37 37 0 ∧
    CertificateMatching 0 0 0 0 0 0 :=
  ⟨⟨by decide, isUnit_of_mul_eq_one _ (532 : O729) (by decide), by decide,
      isUnit_of_mul_eq_one _ (532 : O729) (by decide)⟩,
    ⟨⟨1, 1, by decide, by decide, by decide⟩⟩,
    ⟨by simp, by simp, rfl, rfl, rfl, ⟨0, 0, -2, 0, -1, 0, rfl, rfl, rfl, rfl, by simp, by simp⟩⟩⟩

-- The digit `18` is zero modulo nine.
example : r279 (18 : O27) = 0 := by decide

/-! Special primes. -/

example : u17 ^ (-18 : ℤ) = 1 := (special_exponents _ (by decide)).1
example : u5 ^ (36 : ℤ) = 1 := (special_exponents _ (by decide)).2
example : u17 ^ (9 : ℤ) ≠ 1 := special_exponent_sharp.1

#print axioms ReductiveReciprocity.JLNonunitDigits.mul27
#print axioms ReductiveReciprocity.JLNonunitDigits.unit_root_unique
#print axioms ReductiveReciprocity.JLNonunitDigits.unit_root_weight20
#print axioms ReductiveReciprocity.JLNonunitDigits.O729_three_pow
#print axioms ReductiveReciprocity.JLNonunitDigits.O243_three_pow
#print axioms ReductiveReciprocity.JLNonunitDigits.HeckeReadings
#print axioms ReductiveReciprocity.JLNonunitDigits.UnitRoots
#print axioms ReductiveReciprocity.JLNonunitDigits.unit_root_congruences
#print axioms ReductiveReciprocity.JLNonunitDigits.quotient_congruence
#print axioms ReductiveReciprocity.JLNonunitDigits.divide_by_27
#print axioms ReductiveReciprocity.JLNonunitDigits.nine_mul_of_r273_zero
#print axioms ReductiveReciprocity.JLNonunitDigits.FrobeniusComparison
#print axioms ReductiveReciprocity.JLNonunitDigits.CertificateMatching
#print axioms ReductiveReciprocity.JLNonunitDigits.matching_forces_B3
#print axioms ReductiveReciprocity.JLNonunitDigits.nonunit_contradiction
#print axioms ReductiveReciprocity.JLNonunitDigits.u17
#print axioms ReductiveReciprocity.JLNonunitDigits.u5
#print axioms ReductiveReciprocity.JLNonunitDigits.special_exponents
#print axioms ReductiveReciprocity.JLNonunitDigits.special_exponent_sharp
#print axioms ReductiveReciprocity.JLNonunitDigits.precision243_collapse
#print axioms ReductiveReciprocity.JLNonunitDigits.precision243_consistent
#print axioms ReductiveReciprocity.JLNonunitDigits.precision243_lifts
