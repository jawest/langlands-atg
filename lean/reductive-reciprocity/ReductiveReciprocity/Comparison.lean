import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Algebra.Polynomial.AlgebraMap

/-! Fixed-multiplier comparison for alternating forms with monodromy. -/

namespace ReductiveReciprocity

open Polynomial
variable {K V I : Type*} [Field K] [AddCommGroup V] [Module K V]
variable {B D : LinearMap.BilinForm K V} {A : V ≃ₗ[K] V}

/-- Two alternating forms on one realization of the action and monodromy.
The index set may be the Weil group. No group law is needed here. -/
structure Comparison (B D : LinearMap.BilinForm K V) (A : V ≃ₗ[K] V)
    (r : I → V ≃ₗ[K] V) (μ : I → K) (N : Module.End K V) : Prop where
  nondeg : B.Nondegenerate
  alt : B.IsAlt
  alt' : D.IsAlt
  related : ∀ x y, D x y = B (A x) y
  sim : ∀ i x y, B (r i x) (r i y) = μ i * B x y
  sim' : ∀ i x y, D (r i x) (r i y) = μ i * D x y
  skew : ∀ x y, B (N x) y = -B x (N y)
  skew' : ∀ x y, D (N x) y = -D x (N y)

namespace Comparison
variable {r : I → V ≃ₗ[K] V} {μ : I → K} {N : Module.End K V}
variable (h : Comparison B D A r μ N)
include h

theorem selfAdjoint (x y : V) : B (A x) y = B x (A y) := by
  rw [← h.related, ← h.alt.neg_eq (A y) x, ← h.related, h.alt'.neg_eq]

theorem action (i : I) (x : V) : A (r i x) = r i (A x) := by
  apply sub_eq_zero.mp
  apply h.nondeg
  intro z
  obtain ⟨y, rfl⟩ := (r i).surjective z
  rw [B.sub_left, ← h.related, h.sim', h.sim, h.related, sub_self]

theorem monodromy (x : V) : A (N x) = N (A x) := by
  apply sub_eq_zero.mp
  apply h.nondeg
  intro y
  rw [B.sub_left, ← h.related, h.skew', h.skew, h.related, sub_self]

omit h in
theorem polynomial_commutes (T U : Module.End K V) (c : ∀ x, T (U x) = U (T x))
    (p : K[X]) (x : V) : aeval T p (U x) = U (aeval T p x) := by
  induction p using Polynomial.induction_on generalizing x with
  | C a =>
    rw [aeval_C]
    change a • U x = U (a • x)
    rw [map_smul]
  | add p q hp hq =>
    rw [map_add, LinearMap.add_apply, LinearMap.add_apply, map_add, hp, hq]
  | monomial n a ih =>
    rw [pow_succ, ← mul_assoc, map_mul, aeval_X, Module.End.mul_apply,
      Module.End.mul_apply, c, ih]

theorem polynomial_selfAdjoint (p : K[X]) (x y : V) :
    B (aeval A.toLinearMap p x) y = B x (aeval A.toLinearMap p y) := by
  induction p using Polynomial.induction_on generalizing x y with
  | C a =>
    rw [aeval_C]
    change B (a • x) y = B x (a • y)
    rw [B.smul_left, B.smul_right]
  | add p q hp hq =>
    rw [map_add, LinearMap.add_apply, LinearMap.add_apply, B.add_left, B.add_right, hp, hq]
  | monomial n a ih =>
    rw [pow_succ, ← mul_assoc, map_mul, aeval_X, Module.End.mul_apply,
      Module.End.mul_apply, ih, polynomial_commutes A.toLinearMap A.toLinearMap
        (fun _ => rfl) (C a * X ^ n) y]
    exact h.selfAdjoint _ _

/-- The square-root equation is an explicit input. The conclusion retains N. -/
theorem isometry (p : K[X]) (root : aeval A.toLinearMap p ^ 2 = A.toLinearMap) :
    ∃ S : V ≃ₗ[K] V, S.toLinearMap = aeval A.toLinearMap p ∧
      (∀ i x, S (r i x) = r i (S x)) ∧
      (∀ x, S (N x) = N (S x)) ∧
      ∀ x y, B (S x) (S y) = D x y := by
  let T := aeval A.toLinearMap p
  have sq (x : V) : T (T x) = A x := by
    rw [pow_two] at root
    exact DFunLike.congr_fun root x
  have bij : Function.Bijective T := by
    constructor
    · intro x y e
      apply A.injective
      rw [← sq, ← sq, e]
    · intro y
      obtain ⟨x, rfl⟩ := A.surjective y
      exact ⟨T x, sq x⟩
  refine ⟨LinearEquiv.ofBijective T bij, rfl, ?_, ?_, ?_⟩
  · intro i
    exact polynomial_commutes A.toLinearMap (r i).toLinearMap (h.action i) p
  · exact polynomial_commutes A.toLinearMap N h.monodromy p
  · intro x y
    change B (T x) (T y) = D x y
    exact (h.polynomial_selfAdjoint p (T x) y).symm.trans
      ((congrArg (fun z => B z y) (sq x)).trans (h.related x y).symm)

end Comparison
end ReductiveReciprocity
