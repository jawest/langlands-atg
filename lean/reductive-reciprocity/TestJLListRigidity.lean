import ReductiveReciprocity.JLListRigidity

open Module ReductiveReciprocity.JLLists

namespace JLListTests

/-- Both endpoint coefficients vanish. -/
def interior (E : Type*) [Field E] : (Fin 4 → E) →ₗ[E] E where
  toFun x := x 1 - x 2
  map_add' := by intros; simp only [Pi.add_apply]; ring
  map_smul' := by intros; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem interior_ne_zero (E : Type*) [Field E] : interior E ≠ 0 := by
  intro h
  have bad := DFunLike.congr_fun h (Pi.single (1 : Fin 4) (1 : E))
  simp [interior, Pi.single_apply] at bad

variable {E : Type*} [Field E]

example (a : E) : interior E (fun _ => a) = 0 := sub_self _
example : interior E (Pi.single 0 1) = 0 := by simp [interior, Pi.single_apply]
example : interior E (Pi.single 3 1) = 0 := by simp [interior, Pi.single_apply]

example (C : Family E) (ann : ∀ x ∈ C.space 4, x 1 = x 2) (n : ℕ) :
    finrank E (C.space n) ≤ 3 :=
  C.finrank_le_three (interior E) (interior_ne_zero E) (fun x hx => sub_eq_zero.mpr (ann x hx)) n

example : finrank ℚ (solutions (interior ℚ) 100) = 3 :=
  finrank_solutions_eq (d := 3) _ (interior_ne_zero ℚ) 100

example (C : Family E) (h : C.space 4 ≠ ⊤) (n : ℕ) :
    finrank E (C.space n) ≤ min n 3 :=
  C.finrank_le_of_proper (d := 3) h n

example (n : ℕ) : finrank ℚ ((quadraticFamily ℚ).space n) = min n 3 :=
  finrank_quadratics ℚ n

example : finrank ℚ (quadratics ℚ 0) = 0 := finrank_quadratics ℚ 0
example : finrank ℚ (quadratics ℚ 1) = 1 := finrank_quadratics ℚ 1
example : finrank ℚ (quadratics ℚ 2) = 2 := finrank_quadratics ℚ 2
example : finrank ℚ (quadratics ℚ 3) = 3 := finrank_quadratics ℚ 3
example : finrank ℚ (quadratics ℚ 120) = 3 := finrank_quadratics ℚ 120
example : quadratics ℚ 120 = solutions (third ℚ) 120 :=
  quadratics_eq_solutions ℚ 120

#print axioms finrank_solutions_le
#print axioms Family.finrank_le
#print axioms Family.finrank_le_three
#print axioms Family.finrank_le_of_proper
#print axioms finrank_solutions_eq
#print axioms samples_surjective
#print axioms finrank_quadratics
#print axioms quadratics_eq_solutions
#print axioms quadratic_iff_third
#print axioms interior_ne_zero

end JLListTests

