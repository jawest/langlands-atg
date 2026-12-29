import ReductiveReciprocity.Comparison

namespace ReductiveReciprocity

open Polynomial
variable {K V I : Type*} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
variable {B D : LinearMap.BilinForm K V}

/-- Apply D's left duality map, then invert B's left duality map. -/
noncomputable def relativeMap (b : B.Nondegenerate) (d : D.Nondegenerate) : V ≃ₗ[K] V :=
  (D.toDual d).trans (B.toDual b).symm

theorem relativeMap_apply (b : B.Nondegenerate) (d : D.Nondegenerate) (x y : V) :
    B (relativeMap b d x) y = D x y :=
  LinearMap.BilinForm.apply_toDual_symm_apply (hB := b) (D.toDual d x) y

theorem relativeMap_unique (b : B.Nondegenerate) (d : D.Nondegenerate) (x z : V)
    (hz : ∀ y, B z y = D x y) : relativeMap b d x = z := by
  apply sub_eq_zero.mp
  apply b
  intro y
  rw [B.sub_left, relativeMap_apply, hz, sub_self]

/-- A finite-dimensional comparison from the two forms alone. -/
theorem finiteIsometry {r : I → V ≃ₗ[K] V} {μ : I → K} {N : Module.End K V}
    (b : B.Nondegenerate) (d : D.Nondegenerate) (alt : B.IsAlt) (alt' : D.IsAlt)
    (sim : ∀ i x y, B (r i x) (r i y) = μ i * B x y)
    (sim' : ∀ i x y, D (r i x) (r i y) = μ i * D x y)
    (skew : ∀ x y, B (N x) y = -B x (N y))
    (skew' : ∀ x y, D (N x) y = -D x (N y))
    (p : K[X]) (root : aeval (relativeMap b d).toLinearMap p ^ 2 = (relativeMap b d).toLinearMap) :
    ∃ S : V ≃ₗ[K] V, S.toLinearMap = aeval (relativeMap b d).toLinearMap p ∧
      (∀ i x, S (r i x) = r i (S x)) ∧
      (∀ x, S (N x) = N (S x)) ∧
      ∀ x y, B (S x) (S y) = D x y := by
  have h : Comparison B D (relativeMap b d) r μ N :=
    ⟨b, alt, alt', fun x y => (relativeMap_apply b d x y).symm, sim, sim', skew, skew'⟩
  exact h.isometry p root

end ReductiveReciprocity
