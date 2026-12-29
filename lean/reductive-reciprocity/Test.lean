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

-- The determinant pairing on a plane detects the sign of a coordinate swap.
section Plane
variable (K : Type*) [Field K]

private def area : LinearMap.BilinForm K (K × K) :=
  LinearMap.mk₂ K (fun x y : K × K => x.1 * y.2 - x.2 * y.1)
    (by intros; simp; ring) (by intros; simp; ring)
    (by intros; simp; ring) (by intros; simp; ring)

private theorem area_alt : (area K).IsAlt := by
  intro x
  change x.1 * x.2 - x.2 * x.1 = 0
  ring

private theorem area_nondeg : (area K).Nondegenerate := by
  intro x hx
  have a : x.1 * 1 - x.2 * 0 = 0 := hx (0, 1)
  have b : x.1 * 0 - x.2 * 1 = 0 := hx (1, 0)
  exact Prod.ext (by simpa using a) (by simpa using b)

example :
    contraction (area_alt K) (exteriorPower.ιMulti K 2 ![((1,0) : K × K), (0,1)]) = 1 := by
  rw [contraction_apply]
  change (1 : K) * 1 - 0 * 0 = 1
  simp

example [CharZero K] :
    contraction (area_alt K)
      (exteriorPower.map 2 (LinearEquiv.prodComm K K K).toLinearMap
        (multiplierSection (area_nondeg K) 1)) = -1 := by
  have sim (x y : K × K) :
      area K (LinearEquiv.prodComm K K K x) (LinearEquiv.prodComm K K K y) =
        -1 * area K x y := by
    change x.2 * y.1 - x.1 * y.2 = -1 * (x.1 * y.2 - x.2 * y.1)
    ring
  rw [multiplierSection_map _ _ (-1) sim, contraction_section, mul_one]

end Plane

#print axioms ReductiveReciprocity.alternatingPair
#print axioms ReductiveReciprocity.contraction
#print axioms ReductiveReciprocity.contraction_apply
#print axioms ReductiveReciprocity.contraction_map
#print axioms ReductiveReciprocity.contraction_kernel_map
#print axioms ReductiveReciprocity.contraction_surjective
#print axioms ReductiveReciprocity.contraction_ne_zero
#print axioms ReductiveReciprocity.bivector
#print axioms ReductiveReciprocity.bivector_map
#print axioms ReductiveReciprocity.bivector_independent
#print axioms ReductiveReciprocity.contraction_bivector
#print axioms ReductiveReciprocity.multiplierSection
#print axioms ReductiveReciprocity.multiplierSection_apply
#print axioms ReductiveReciprocity.multiplierSection_map
#print axioms ReductiveReciprocity.contraction_section
#print axioms ReductiveReciprocity.multiplierSection_injective
#print axioms ReductiveReciprocity.multiplier_complement

-- Orthogonal control. The two monodromies are nonzero and are intertwined by
-- an orthogonal involution. The same pairs have no determinant-one isometry.
section OrthogonalControl
open ReductiveReciprocity.Orthogonal Matrix

example : N ≠ 0 ∧ N' ≠ 0 := by
  constructor
  · intro h
    have e : (1 : ℚ) = 0 := congrArg (fun Y : Mat => Y 1 0) h
    exact one_ne_zero e
  · intro h
    have e : (1 : ℚ) = 0 := congrArg (fun Y : Mat => Y 2 0) h
    exact one_ne_zero e

example : H * N * H = N' ∧ H.det = -1 := by
  exact ⟨by rw [conjugates, mul_assoc, involution, mul_one], det_H⟩

example (Y : Mat) (hr : Y * R = R * Y) (hn : Y * N = N' * Y) (hj : Yᵀ * J * Y = J) :
    Y.det ≠ 1 := by
  simpa using no_proper_intertwiner Y 1 one_ne_zero hr hn (by simpa using hj)

end OrthogonalControl

#print axioms ReductiveReciprocity.Orthogonal.det_H
#print axioms ReductiveReciprocity.Orthogonal.det_R
#print axioms ReductiveReciprocity.Orthogonal.symmetric
#print axioms ReductiveReciprocity.Orthogonal.nondegenerate
#print axioms ReductiveReciprocity.Orthogonal.orthogonal_R
#print axioms ReductiveReciprocity.Orthogonal.monodromy_square
#print axioms ReductiveReciprocity.Orthogonal.monodromy_skew
#print axioms ReductiveReciprocity.Orthogonal.frobenius
#print axioms ReductiveReciprocity.Orthogonal.involution
#print axioms ReductiveReciprocity.Orthogonal.orthogonal_H
#print axioms ReductiveReciprocity.Orthogonal.commutes_R
#print axioms ReductiveReciprocity.Orthogonal.conjugates
#print axioms ReductiveReciprocity.Orthogonal.distinct
#print axioms ReductiveReciprocity.Orthogonal.monodromy_square'
#print axioms ReductiveReciprocity.Orthogonal.monodromy_skew'
#print axioms ReductiveReciprocity.Orthogonal.frobenius'
#print axioms ReductiveReciprocity.Orthogonal.centralizer_shape
#print axioms ReductiveReciprocity.Orthogonal.centralizer_det
#print axioms ReductiveReciprocity.Orthogonal.centralizer_shear
#print axioms ReductiveReciprocity.Orthogonal.intertwiner_det
#print axioms ReductiveReciprocity.Orthogonal.no_proper_intertwiner
