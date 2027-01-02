import ReductiveReciprocity.JLResidual

open ReductiveReciprocity.JLResidual ReductiveReciprocity.JLResidual.QR

/-! Integral generators reduce to the pairs used in the tables. -/

example : (reduce (⟨5, 2⟩ : ℤ√6) : R2) = ⟨5, 2⟩ := by simp
example : (reduce (star (⟨1, 1⟩ : ℤ√6)) : R2) = conj ⟨1, 1⟩ := reduce_star _
example : ((Zsqrtd.norm (⟨1, 1⟩ : ℤ√6) : ℤ) : ZMod 9) = 4 := by
  rw [reduce_norm]; simp; decide

/-! The denominators are units and the ratios are genuinely `x / x̄`. -/

example : ratio (⟨5, 2⟩ : R2) 1 * conj ⟨5, 2⟩ = ⟨5, 2⟩ :=
  (ratio_spec _ 1 (by decide)).2.1
example : ratio (⟨1, 1⟩ : R2) 7 * conj ⟨1, 1⟩ = ⟨1, 1⟩ :=
  (ratio_spec _ 7 (by decide)).2.1
example : IsUnit (conj (⟨2, 1⟩ : R1)) := (ratio_spec _ 2 (by decide)).1
example : IsUnit (conj (⟨4, 1⟩ : R1)) := (ratio_spec _ 8 (by decide)).1
example : IsUnit (conj (⟨1, 1⟩ : R3)) := (ratio_spec _ 8 (by decide)).1
example : IsUnit (conj (⟨5, 2⟩ : R3)) := (ratio_spec _ 8 (by decide)).1
example : IsUnit (conj (⟨1, 1⟩ : QR 17 6)) := (ratio_spec _ 10 (by decide)).1
example : IsUnit (conj (⟨5, 2⟩ : QR 5 2)) := (ratio_spec _ 3 (by decide)).1
example (r : R2) (h : r * conj ⟨1, 1⟩ = ⟨1, 1⟩) : r = ⟨4, 5⟩ := by
  rw [(ratio_spec _ 7 (by decide)).2.2 r h]; decide

/-! The displayed values. -/

example : ratio (⟨2, 1⟩ : R1) 2 ^ 8 = ⟨1, 3⟩ := axis1_eighth.1
example : ratio (⟨5, 2⟩ : R3) 8 ^ 8 = ⟨1, 3⟩ := axis3_eighth.2
example : ratio (⟨5, 2⟩ : R2) 1 * ratio ⟨1, 1⟩ 7 = ⟨4, 1⟩ := axis2_ratios.2.2.2.2.2.1
example : ratio (⟨1, 1⟩ : QR 17 6) 10 ^ 6 = ⟨8, -6⟩ := axis2_at17.2.2.2.2.2.1
example : ratio (⟨1, 1⟩ : QR 5 2) 4 ^ 2 = ⟨2, 2⟩ := axis3_at5.2.2.2.2.2.1

/-! Cube test and noncube consequences. -/

example (x : R2ˣ) : (x : R2) ^ 3 = 1 ∨ (x : R2) ^ 3 = -1 := axis2_cube_test _ x.isUnit
example (c : R2) : c ^ 3 ≠ ⟨4, 1⟩ := by
  have := (axis2_not_cube c).2.2.1; rwa [axis2_ratios.2.2.2.2.2.1] at this
example (c : R1) (hc : IsUnit c) : (c ^ 3) ^ 8 = 1 := axis1_eighth_of_cube c hc
example (c : R3) : c ^ 3 ≠ ratio ⟨1, 1⟩ 8 := axis13_not_cube.2.2.1 c

/-! Sign regression: `√-2 ≡ 5` gives `ζ = 4 + √6`, not `ζ⁻¹ = 4 + 8√6`. -/

example : scalar 5 * (2 * (⟨4, 1⟩ : R2) + 1) = sqrtD :=
  ((zeta_regression.2.2.1 4 1).2 ⟨rfl, rfl⟩)
example : scalar 5 * (2 * (⟨4, 8⟩ : R2) + 1) ≠ sqrtD := fun h =>
  absurd ((zeta_regression.2.2.1 4 8).1 h).2 (by decide)
example : scalar 4 * (2 * (⟨4, 1⟩ : R2) + 1) ≠ sqrtD := fun h =>
  absurd ((zeta_regression.2.2.2.1 4 1).1 h).2 (by decide)
example : (⟨4, 1⟩ : R2) ≠ ⟨4, 8⟩ := by decide

#print axioms ReductiveReciprocity.JLResidual.QR.ratio_spec
#print axioms ReductiveReciprocity.JLResidual.QR.norm_unit_of_isUnit
#print axioms ReductiveReciprocity.JLResidual.QR.reduce_norm
#print axioms ReductiveReciprocity.JLResidual.axis1_ratios
#print axioms ReductiveReciprocity.JLResidual.axis1_eighth
#print axioms ReductiveReciprocity.JLResidual.axis3_ratios
#print axioms ReductiveReciprocity.JLResidual.axis3_eighth
#print axioms ReductiveReciprocity.JLResidual.axis1_eighth_of_cube
#print axioms ReductiveReciprocity.JLResidual.axis3_eighth_of_cube
#print axioms ReductiveReciprocity.JLResidual.axis13_not_cube
#print axioms ReductiveReciprocity.JLResidual.axis2_ratios
#print axioms ReductiveReciprocity.JLResidual.axis2_cube_test
#print axioms ReductiveReciprocity.JLResidual.axis2_not_cube
#print axioms ReductiveReciprocity.JLResidual.zeta_regression
#print axioms ReductiveReciprocity.JLResidual.axis2_at17
#print axioms ReductiveReciprocity.JLResidual.axis3_at5
#print axioms ReductiveReciprocity.JLResidual.norm_one_card
