import ReductiveReciprocity.JLSparse

open ReductiveReciprocity.JLJordan ReductiveReciprocity.JLSparse

/-! Checks for the sparse noncommuting model, `jl-monodromy.tex` Example `sparse`. -/

/-! The path count `k + (k-2)c` and the paper's coefficient. -/

example (c : ℚ) : pathCount ℚ 5 c = 5 + 3 * c := by norm_num [pathCount]

example : paperCoeff ℚ 4 = -2 := by norm_num [paperCoeff]

example : paperCoeff ℚ 5 = -5 / 3 := by norm_num [paperCoeff]

example : pathCount ℚ 5 (paperCoeff ℚ 5) = 0 := by norm_num [pathCount, paperCoeff]

/-! Boundary `k = 3`: the model is the §4 operator with `z = -3`, and
`A`, `B` commute. -/

example : paperCoeff ℚ 3 = -3 := paperCoeff_three

example : sparseN ℚ 3 (paperCoeff ℚ 3) = jlN ℚ 3 (-3) := by
  rw [paperCoeff_three, sparseN_three]

example : sparseN ℚ 3 (paperCoeff ℚ 3) ^ 3 = 0 := (sparse_example (le_refl 3)).1

example : Module.finrank ℚ (LinearMap.ker (sparseN ℚ 3 (paperCoeff ℚ 3))) = 2 :=
  (sparse_example (le_refl 3)).2.2.2.1

example : shift ℚ 3 * sparseB ℚ 3 (-3) = sparseB ℚ 3 (-3) * shift ℚ 3 := by
  obtain ⟨h1, h2, -⟩ := sparse_three_commute (K := ℚ) (-3)
  rw [h1, h2]

example : Commute (xMul ℚ 3) (sparseN ℚ 3 (-3)) := (sparse_three_commute _).2.2

/-! Boundary `k = 4`: `c = -2`, the first noncommuting length. -/

example : sparseN ℚ 4 (paperCoeff ℚ 4) ^ 4 = 0 := (sparse_example (by norm_num)).1

example : Module.finrank ℚ (LinearMap.ker (sparseN ℚ 4 (paperCoeff ℚ 4))) = 2 :=
  (sparse_example (by norm_num)).2.2.2.1

example : ∃ b : Basis (Fin 2 × Fin 4) ℚ (JLSpace ℚ 4),
    ⇑b = sparseString ℚ 4 (paperCoeff ℚ 4) :=
  (sparse_example (by norm_num)).2.2.2.2.1

example : shift ℚ 4 * sparseB ℚ 4 (-2) ≠ sparseB ℚ 4 (-2) * shift ℚ 4 :=
  shift_mul_sparseB_ne (le_refl 4) (by norm_num)

example : ¬Commute (xMul ℚ 4) (sparseN ℚ 4 (-2)) :=
  not_commute_xMul_sparseN (le_refl 4) (by norm_num)

/-- Direct evaluation at `k = 4`, `c = -2`: `N³(0,p₀) = (p₂, -p₃)`, with
top-degree terms `N⁴(0,p₀) = 0`. -/
example : (sparseN ℚ 4 (-2) ^ 3) (0, mono ℚ 4 0) = (mono ℚ 4 2, -mono ℚ 4 3) := by
  rw [sparseN_pow_bottom (by norm_num) (-2) 1]
  norm_num

example : (sparseN ℚ 4 (-2) ^ 4) (0, mono ℚ 4 0) = 0 := by
  rw [sparseN_pow_self_bottom (by norm_num)]
  norm_num [pathCount]

/-! A larger length. -/

example : sparseN ℚ 11 (paperCoeff ℚ 11) ^ 11 = 0 ∧
    Module.finrank ℚ (LinearMap.ker (sparseN ℚ 11 (paperCoeff ℚ 11))) = 2 :=
  ⟨(sparse_example (by norm_num)).1, (sparse_example (by norm_num)).2.2.2.1⟩

/-! Failing controls. -/

/-- `c = 0` at `k = 4`: the path count is `4`, so `N⁴ ≠ 0`. -/
example : sparseN ℚ 4 0 ^ 4 ≠ 0 := by
  rw [Ne, sparseN_pow_self_eq_zero_iff (by norm_num)]
  norm_num [pathCount]

/-- `c = -1` at `k = 5` is not `-5/3`: `N⁵ ≠ 0`. -/
example : sparseN ℚ 5 (-1) ^ 5 ≠ 0 := by
  rw [Ne, sparseN_pow_self_eq_zero_iff (by norm_num)]
  norm_num [pathCount]

/-- At `c = 1` the kernel grows: `(p₀, -p₁)` lies in it for `k = 3`. -/
example : (mono ℚ 3 0, -mono ℚ 3 1) ∈ LinearMap.ker (sparseN ℚ 3 1) := by
  rw [mem_ker_sparseN, sparseB_mono_zero (by norm_num), shift_mono, shift_pow_mono]
  simp

example : (mono ℚ 3 0, -mono ℚ 3 1) ∉ LinearMap.ker (sparseN ℚ 3 (-3)) := by
  rw [ker_sparseN_eq_ker_jlN (le_refl 3) (by norm_num), mem_ker_jlN_of_ne_one zero_ne_one,
    shift_pow_mono]
  rintro ⟨-, h⟩
  exact mono_ne_zero (K := ℚ) (by norm_num) h

/-! Axioms. -/

#print axioms sparse_example
#print axioms sparse_chains
#print axioms sparseN_pow_self_eq_zero_iff
#print axioms sparseN_pow_self_bottom
#print axioms sparseN_pow_bottom
#print axioms sparseN_pow_second
#print axioms mem_ker_sparseN
#print axioms ker_sparseN_eq_ker_jlN
#print axioms ker_sparseN_eq_span
#print axioms finrank_ker_sparseN
#print axioms isHomog_sparseN_apply
#print axioms isHomog_sparseString
#print axioms paperCoeff_props
#print axioms shift_mul_sparseB_ne
#print axioms not_commute_xMul_sparseN
#print axioms sparseB_three
#print axioms sparseN_three
#print axioms sparse_three_commute
#print axioms paperCoeff_three
