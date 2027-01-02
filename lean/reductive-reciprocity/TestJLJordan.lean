import ReductiveReciprocity.JLJordan

open ReductiveReciprocity.JLJordan

/-! Checks for the graded Jordan lemma of `jl-monodromy.tex`, §4. -/

/-! The admissibility polynomials `jlB z (k-1) = ∑ C(k, 2m+1) z^m`. -/

example (z : ℚ) : jlB z 2 = 3 + z := by
  simp only [jlB_succ, jlA_succ, jlA_zero, jlB_zero]; ring

example (z : ℚ) : jlB z 3 = 4 + 4 * z := by
  simp only [jlB_succ, jlA_succ, jlA_zero, jlB_zero]; ring

example (z : ℚ) : jlB z 4 = 5 + 10 * z + z ^ 2 := by
  simp only [jlB_succ, jlA_succ, jlA_zero, jlB_zero]; ring

/-! `k = 3`: a primitive cube root of unity gives `z = -3`. -/

example {K : Type*} [Field K] {ζ : K} (h : ζ ^ 2 + ζ + 1 = 0) :
    ((ζ - 1) / (ζ + 1)) ^ 2 = -3 := by
  have hp : ζ + 1 ≠ 0 := by
    intro e
    have : ζ = -1 := eq_neg_of_add_eq_zero_left e
    rw [this] at h
    norm_num at h
  rw [div_pow, div_eq_iff (pow_ne_zero 2 hp)]
  linear_combination 4 * h

/-- The whole lemma at `k = 3` over any characteristic-zero field with a
primitive cube root of unity. -/
example {K : Type*} [Field K] [CharZero K] {ζ : K} (h : ζ ^ 2 + ζ + 1 = 0) :
    jlN K 3 (-3) ^ 3 = 0 ∧ Module.finrank K (LinearMap.ker (jlN K 3 (-3))) = 2 := by
  have h3 : ζ ^ 3 = 1 := by linear_combination (ζ - 1) * h
  have h1 : ζ ≠ 1 := by
    rintro rfl
    norm_num at h
  have hm : ζ ≠ -1 := by
    rintro rfl
    norm_num at h
  have hz : (-3 : K) = ((ζ - 1) / (ζ + 1)) ^ 2 := by
    have hp : ζ + 1 ≠ 0 := fun e => hm (eq_neg_of_add_eq_zero_left e)
    rw [div_pow, eq_div_iff (pow_ne_zero 2 hp)]
    linear_combination -4 * h
  obtain ⟨hN, -, -, hdim, -⟩ := graded_jordan (le_refl 3) h3 h1 hm hz
  exact ⟨hN, hdim⟩

/-! `k = 3`, `z = -3` over `ℚ`, where no cube root of unity is needed. -/

theorem adm3 : jlB (-3 : ℚ) (3 - 1) = 0 := by
  norm_num [jlB_succ, jlA_succ]

example : jlN ℚ 3 (-3) ^ 3 = 0 := (jlN_pow_self_eq_zero_iff _ (by norm_num)).2 adm3

example : Module.finrank ℚ (LinearMap.ker (jlN ℚ 3 (-3))) = 2 :=
  finrank_ker_jlN (by norm_num) (by norm_num)

example : LinearMap.ker (jlN ℚ 3 (-3)) =
    Submodule.span ℚ (Set.range ![(mono ℚ 3 1, -mono ℚ 3 2), (mono ℚ 3 2, 0)]) :=
  ker_jlN_eq_span (by norm_num) (by norm_num)

example : ∃ b : Basis (Fin 2 × Fin 3) ℚ (JLSpace ℚ 3), ⇑b = string ℚ 3 (-3) :=
  exists_jordan_basis (by norm_num) (by norm_num) adm3

/-- Strings from degrees `0,1` to `2,3`; the degree multiplicities are `1,2,2,1`. -/
example : IsHomog 2 (string ℚ 3 (-3) (0, 2)) ∧ IsHomog 3 (string ℚ 3 (-3) (1, 2)) :=
  ⟨isHomog_string _ (0, 2), isHomog_string _ (1, 2)⟩

/-- A direct evaluation: `N² e₁ = (2x, (1 + z) x²)` at `z = -3`. -/
example : (jlN ℚ 3 (-3) ^ 2) (0, mono ℚ 3 0) = ((2 : ℚ) • mono ℚ 3 1, (-2 : ℚ) • mono ℚ 3 2) := by
  have := jlN_pow_succ (K := ℚ) (k := 3) (-3) 1
  rw [this]
  refine Prod.ext ?_ ?_ <;>
    simp [xMul_pow_apply, xMul_apply, mMat_apply, shift_mono, shift_pow_mono, jlA_succ,
      jlB_succ] <;> norm_num

/-! Failing controls. -/

/-- `z = 2` is not admissible for `k = 3`: `N³ = 5 x² M ≠ 0`. -/
example : jlN ℚ 3 2 ^ 3 ≠ 0 := by
  rw [Ne, jlN_pow_self_eq_zero_iff _ (by norm_num)]
  norm_num [jlB_succ, jlA_succ]

example : (jlN ℚ 3 2 ^ 3) (0, mono ℚ 3 0) = ((5 : ℚ) • mono ℚ 3 2, 0) := by
  rw [jlN_pow_self _ (by norm_num)]
  refine Prod.ext ?_ ?_ <;>
    simp [xMul_pow_apply, mMat_apply, shift_pow_mono, jlA_succ, jlB_succ]
  norm_num

/-- At `z = 1` the kernel criterion gives nothing. `(1, -x)` lies in
`ker N`, but not in `ker N` at `z = -3`. -/
example : (mono ℚ 3 0, -mono ℚ 3 1) ∈ LinearMap.ker (jlN ℚ 3 1) := by
  rw [mem_ker_jlN]
  simp [shift_mono]

example : (mono ℚ 3 0, -mono ℚ 3 1) ∉ LinearMap.ker (jlN ℚ 3 (-3)) := by
  rw [mem_ker_jlN_of_ne_one (by norm_num), shift_pow_mono]
  rintro ⟨-, h⟩
  exact mono_ne_zero (K := ℚ) (by norm_num) h

/-! Axioms. -/

#print axioms graded_jordan
#print axioms root_admissible
#print axioms jlN_pow_self_eq_zero_iff
#print axioms jlN_pow_self
#print axioms mem_ker_jlN
#print axioms mem_ker_jlN_of_ne_one
#print axioms ker_jlN_eq_span
#print axioms finrank_ker_jlN
#print axioms jordan_strings
#print axioms exists_jordan_basis
#print axioms isHomog_string
#print axioms linearIndependent_strings
#print axioms adm3
