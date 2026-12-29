import ReductiveReciprocity

open ReductiveReciprocity Polynomial

-- A scalar comparison A = a² I uses the constant polynomial a.
-- The action and monodromy are arbitrary subject to Comparison.
example {K V I : Type*} [Field K] [AddCommGroup V] [Module K V]
    {B D : LinearMap.BilinForm K V} {A : V ≃ₗ[K] V} {r : I → V ≃ₗ[K] V}
    {μ : I → K} {N : Module.End K V} (h : Comparison B D A r μ N)
    (a : K) (ha : A.toLinearMap = algebraMap K (Module.End K V) (a ^ 2)) :
    ∃ S : V ≃ₗ[K] V, (∀ i x, S (r i x) = r i (S x)) ∧
      (∀ x, S (N x) = N (S x)) ∧ ∀ x y, B (S x) (S y) = D x y := by
  obtain ⟨S, _, hi⟩ := h.isometry (C a) (by rw [aeval_C, ← map_pow, ← ha])
  exact ⟨S, hi⟩

#print axioms ReductiveReciprocity.Comparison.selfAdjoint
#print axioms ReductiveReciprocity.Comparison.action
#print axioms ReductiveReciprocity.Comparison.monodromy
#print axioms ReductiveReciprocity.Comparison.polynomial_commutes
#print axioms ReductiveReciprocity.Comparison.polynomial_selfAdjoint
#print axioms ReductiveReciprocity.Comparison.isometry

-- Orientation check. Scaling the second form by four must give 4 I,
-- not its inverse. Construct nondegeneracy of the scaled form here.
example {K V : Type*} [Field K] [CharZero K] [AddCommGroup V] [Module K V]
    [FiniteDimensional K V] {B : LinearMap.BilinForm K V} (b : B.Nondegenerate) :
    ∃ d : ((4 : K) • B).Nondegenerate, ∀ x, relativeMap b d x = (4 : K) • x := by
  have four : (4 : K) ≠ 0 := by norm_num
  have d : ((4 : K) • B).Nondegenerate := by
    intro x hx
    apply b
    intro y
    have e : (4 : K) * B x y = 0 := hx y
    exact (mul_eq_zero.mp e).resolve_left four
  refine ⟨d, fun x => relativeMap_unique b d x _ ?_⟩
  intro y
  exact B.smul_left 4 x y

-- A repeated primary factor, including all four orders of contact.
example {K : Type*} [Field K] [CharZero K] [IsAlgClosed K] :
    ∃ q : K[X], (X - C (1 : K)) ^ 4 ∣ q ^ 2 - X :=
  sqrtMod _ (by simp)

#print axioms ReductiveReciprocity.relativeMap
#print axioms ReductiveReciprocity.relativeMap_apply
#print axioms ReductiveReciprocity.relativeMap_unique
#print axioms ReductiveReciprocity.finiteIsometry
#print axioms ReductiveReciprocity.sqrtMod
#print axioms ReductiveReciprocity.polynomialSquareRoot
#print axioms ReductiveReciprocity.fixedMultiplierIsometry
