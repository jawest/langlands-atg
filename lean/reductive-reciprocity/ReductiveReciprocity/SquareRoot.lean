import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Polynomial square roots of invertible endomorphisms by successive linear factors. -/

namespace ReductiveReciprocity
open Polynomial
variable {K : Type*} [Field K] [IsAlgClosed K] [CharZero K]

/-- Adjust q to q + c f when q² - X = f g. At a repeated root the
correction equation becomes linear, with nonzero coefficient 2q(a). -/
private theorem correction (a q f g : K) (ha : a ≠ 0) (h : q ^ 2 - a = f * g) :
    ∃ c : K, g + 2 * c * q + c ^ 2 * f = 0 := by
  by_cases hf : f = 0
  · subst f
    have hq : q ≠ 0 := by
      intro e
      simp [e, ha] at h
    refine ⟨-g / (2 * q), ?_⟩
    field_simp
    ring
  · obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq a (n := 2) (by decide)
    refine ⟨(z - q) / f, ?_⟩
    apply mul_left_cancel₀ hf
    rw [mul_zero]
    calc
      _ = f * g + (z ^ 2 - q ^ 2) := by field_simp; ring
      _ = 0 := by rw [← h, hz]; ring

/-- A square root of X modulo any polynomial nonvanishing at zero. -/
theorem sqrtMod (P : K[X]) (hP : P.eval 0 ≠ 0) : ∃ q : K[X], P ∣ q ^ 2 - X := by
  by_cases hd : P.natDegree = 0
  · have hn : P.coeff 0 ≠ 0 := by
      intro e
      apply hP
      rw [eq_C_of_natDegree_eq_zero hd, e, map_zero, eval_zero]
    refine ⟨0, ?_⟩
    rw [eq_C_of_natDegree_eq_zero hd]
    exact (isUnit_C.mpr (isUnit_iff_ne_zero.mpr hn)).dvd
  obtain ⟨a, ha⟩ := IsAlgClosed.exists_root P (fun e => hd (by
    rw [natDegree, e]; rfl))
  obtain ⟨f, fac⟩ := dvd_iff_isRoot.mpr ha
  rw [fac] at hP ⊢
  have hf : f.eval 0 ≠ 0 := fun e => hP (by simp [e])
  have ha0 : a ≠ 0 := fun e => hP (by simp [e])
  have fn : f ≠ 0 := fun e => hf (by simp [e])
  obtain ⟨q, g, hg⟩ := sqrtMod f hf
  obtain ⟨c, hc⟩ := correction a (q.eval a) (f.eval a) (g.eval a) ha0 (by
    simpa using congrArg (eval a) hg)
  have ht : X - C a ∣ g + 2 * C c * q + C c ^ 2 * f := by
    apply dvd_iff_isRoot.mpr
    simpa [IsRoot] using hc
  refine ⟨q + C c * f, ?_⟩
  rw [mul_comm (X - C a)]
  convert mul_dvd_mul_left f ht using 1
  calc
    _ = (q ^ 2 - X) + f * (2 * C c * q + C c ^ 2 * f) := by ring
    _ = _ := by rw [hg]; ring
termination_by P.natDegree
decreasing_by
  rw [fac, natDegree_mul (X_sub_C_ne_zero _) fn, natDegree_X_sub_C]
  exact Nat.lt_add_of_pos_left Nat.one_pos

/-- No choice of Jordan basis or semisimplicity of A is required. -/
theorem polynomialSquareRoot {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (A : V ≃ₗ[K] V) : ∃ p : K[X], aeval A.toLinearMap p ^ 2 = A.toLinearMap := by
  let T := A.toLinearMap
  have hn : minpoly K T ≠ 0 := minpoly.ne_zero (IsIntegral.of_finite K T)
  have h0 : (minpoly K T).eval 0 ≠ 0 := by
    intro e
    obtain ⟨f, hf⟩ := dvd_iff_isRoot.mpr (show IsRoot (minpoly K T) 0 from e)
    rw [map_zero, sub_zero] at hf
    have fn : f ≠ 0 := fun h => hn (by rw [hf, h, mul_zero])
    have h := minpoly.aeval K T
    rw [hf, map_mul, aeval_X] at h
    have he : aeval T f = 0 := by
      ext x
      apply A.injective
      exact (DFunLike.congr_fun h x).trans (map_zero A).symm
    have le := natDegree_le_of_dvd (minpoly.dvd K T he) fn
    rw [hf, natDegree_mul X_ne_zero fn, natDegree_X] at le
    exact (Nat.not_le_of_lt (Nat.lt_add_of_pos_left Nat.one_pos)) le
  obtain ⟨p, g, hg⟩ := sqrtMod (minpoly K T) h0
  refine ⟨p, sub_eq_zero.mp ?_⟩
  simpa only [map_sub, map_pow, aeval_X, map_mul, minpoly.aeval, zero_mul] using
    congrArg (aeval T) hg

end ReductiveReciprocity
