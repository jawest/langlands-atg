import ReductiveReciprocity.Orthogonal
import ReductiveReciprocity.Exterior
import ReductiveReciprocity.Finite
import ReductiveReciprocity.SquareRoot

namespace ReductiveReciprocity

variable {K V I : Type*} [Field K] [IsAlgClosed K] [CharZero K]
  [AddCommGroup V] [Module K V] [FiniteDimensional K V]
variable {B D : LinearMap.BilinForm K V}

/-- Fixed-multiplier comparison, retaining monodromy. The isometry from
D to B is obtained without specifying a comparison map or a square root. -/
theorem fixedMultiplierIsometry {r : I → V ≃ₗ[K] V} {μ : I → K} {N : Module.End K V}
    (b : B.Nondegenerate) (d : D.Nondegenerate) (alt : B.IsAlt) (alt' : D.IsAlt)
    (sim : ∀ i x y, B (r i x) (r i y) = μ i * B x y)
    (sim' : ∀ i x y, D (r i x) (r i y) = μ i * D x y)
    (skew : ∀ x y, B (N x) y = -B x (N y))
    (skew' : ∀ x y, D (N x) y = -D x (N y)) :
    ∃ S : V ≃ₗ[K] V, (∀ i x, S (r i x) = r i (S x)) ∧
      (∀ x, S (N x) = N (S x)) ∧
      ∀ x y, B (S x) (S y) = D x y := by
  obtain ⟨p, hp⟩ := polynomialSquareRoot (relativeMap b d)
  obtain ⟨S, _, hS⟩ := finiteIsometry b d alt alt' sim sim' skew skew' p hp
  exact ⟨S, hS⟩

end ReductiveReciprocity
