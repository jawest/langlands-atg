import ReductiveReciprocity.SplitSLPrimePower

/-!
Numerical regressions, a direct degree-nine application and a dependency audit
of all named declarations in the standalone module.
-/

open ReductiveReciprocity.PrimePower

example : altCount 3 2 = 468 := count_degree_nine
example : altCount 3 3 = 9173736 := count_degree_twenty_seven
example : altCount 5 1 = 4 := by rw [altCount_succ 5 0, altCount_zero]; rfl
example : altCount 5 2 = 12400 := by
  rw [altCount_succ 5 1, altCount_succ 5 0, altCount_zero]
  rfl
example : altCount 7 2 = 100548 := by
  rw [altCount_succ 7 1, altCount_succ 7 0, altCount_zero]
  rfl

example (A : (Fin 4 → Fin 3) → (Matrix (Fin 9) (Fin 9) ℚ)ˣ)
    (off : OrthogonalTraces A) :
    ∃ b : Basis (Fin 4 → Fin 3) ℚ (Matrix (Fin 9) (Fin 9) ℚ),
      ⇑b = fun i => (A i).val :=
  matrix_basis A (by simp) (translation_size 3 2) off

example {K Γ P : Type*} [Field K] [CharZero K] [Group Γ] [Group P]
    (q : Γ →* P) (V : Subgroup P) (slots : V ≃ (Fin 4 → Fin 3))
    (ρ : Γ →* Projective (Fin 9) K) (hq : Function.Surjective q)
    (hz : TranslationTraceZero q V ρ) :
    ∃! τ : P →* Projective (Fin 9) K, τ.comp q = ρ :=
  factor_primePower (p := 3) (r := 2) (by decide) q V slots ρ hq hz

#print axioms eval_sum
#print axioms independent_of_pairing
#print axioms basis_of_pairing
#print axioms reconstruct
#print axioms traceTest
#print axioms traceTest_apply
#print axioms traceTest_diag
#print axioms OrthogonalTraces
#print axioms matrix_basis
#print axioms matrix_reconstruct
#print axioms matrix_scalar
#print axioms scalarUnits
#print axioms scalarUnits_normal
#print axioms Projective
#print axioms project
#print axioms project_surjective
#print axioms trace_zero_of_project_eq
#print axioms project_scalar
#print axioms TranslationTraceZero
#print axioms trace_ratio
#print axioms normalized_lifts
#print axioms ker_le_of_trace_zero
#print axioms factor_of_trace_zero
#print axioms ker_on_translations
#print axioms ker_eq_of_inversion
#print axioms translation_size
#print axioms factor_primePower
#print axioms altCount
#print axioms altCount_zero
#print axioms altCount_succ
#print axioms count_eq_product
#print axioms count_degree_three
#print axioms count_degree_nine
#print axioms count_degree_twenty_seven
