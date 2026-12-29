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
