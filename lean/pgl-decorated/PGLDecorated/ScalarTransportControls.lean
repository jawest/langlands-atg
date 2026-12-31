import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Regression controls for the scalar transport (`ScalarTransport.lean`)

Reference: the regression paragraph of `PGL-FINITE-SCALAR-INTERPOLATION.md` at `b92fc34`. These
are mathlib-only models of the two ways a proof of `scalar_interp` can go wrong.

* **NC9 (logarithmic Jordan action; one translate is not enough).** This is the rank-one model
  over `ℚ`. On functions of the positive reals, `R(t)` acts on `span{1, log}` through the Jordan
  block `log ↦ log + (log t)·1`. So `R(t)` is not scalar on the space `V`, although
  `R(t) log - log` lies in `W = span{1}`.
  - Finite idèle translates of `ℚ` have rational modulus.
  - The archimedean translate of modulus `√2` is **not** equal to any single rational translate,
    since `√2` is irrational.
  - It **is** the affine combination `½ R(1) + ½ R(2)`, with weights summing to `1`, on both `1`
    and `log`.

  A proof that silently replaces the affine combination of `scalar_interp` by one finite
  translate is therefore false.
* **NC10 (closing `W` is not available; closing the intersection is).**
  - The finitely supported sequences form a submodule of `ℕ → ℂ` that is **not closed** in the
    product topology.
  - Its intersection with any finite-dimensional subspace **is** closed.

  `scalar_interp` closes only intersections of this kind (`U.comap L ⊓ E`, with `E`
  finite-dimensional).
-/

set_option autoImplicit false

namespace PGLDecorated.ScalarTransportControls

open Filter Topology

/-! ### NC9 -/

/-- Multiplicative translation of a function on `ℝ`. -/
def tr (t : ℝ) (f : ℝ → ℝ) : ℝ → ℝ := fun x => f (x * t)

/-- **NC9.** The logarithmic Jordan action, and the necessity of affine combinations. -/
theorem nc9_log_jordan :
    -- Jordan block on `span{1, log}`; trivial action modulo `W = span{1}`
    (∀ t > 0, ∀ x > 0, tr t Real.log x = Real.log x + Real.log t * 1) ∧
    -- no single rational translate equals the translate by `√2`
    (∀ q : ℚ, 0 < q → tr (q : ℝ) Real.log ≠ tr (Real.sqrt 2) Real.log) ∧
    -- but `½ R(1) + ½ R(2)` does, on `log` ...
    (∀ x > 0, tr (Real.sqrt 2) Real.log x = (1 / 2 : ℝ) * tr 1 Real.log x + (1 / 2 : ℝ) * tr 2 Real.log x) ∧
    -- ... and on `1`, with the same weights
    (∀ x : ℝ, tr (Real.sqrt 2) (fun _ => (1 : ℝ)) x =
      (1 / 2 : ℝ) * tr 1 (fun _ => (1 : ℝ)) x + (1 / 2 : ℝ) * tr 2 (fun _ => (1 : ℝ)) x) := by
  refine ⟨fun t ht x hx => ?_, fun q hq h => ?_, fun x hx => ?_, fun x => ?_⟩
  · simp only [tr, mul_one]
    exact Real.log_mul hx.ne' ht.ne'
  · have h1 := congrFun h 1
    simp only [tr, one_mul] at h1
    have hs : (0 : ℝ) < Real.sqrt 2 := Real.sqrt_pos.2 two_pos
    have hq' : (0 : ℝ) < (q : ℝ) := by exact_mod_cast hq
    have heq : (q : ℝ) = Real.sqrt 2 := Real.log_injOn_pos hq' hs h1
    exact irrational_sqrt_two.ne_rat q heq.symm
  · have hs : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.2 two_pos).ne'
    simp only [tr, mul_one]
    rw [Real.log_mul hx.ne' hs, Real.log_mul hx.ne' two_ne_zero, Real.log_sqrt zero_le_two]
    ring
  · simp only [tr]
    norm_num

/-! ### NC10 -/

/-- Finitely supported complex sequences. -/
def finSupp : Submodule ℂ (ℕ → ℂ) where
  carrier := {f | (Function.support f).Finite}
  add_mem' := fun {a b} ha hb => (ha.union hb).subset (Function.support_add a b)
  zero_mem' := by simp
  smul_mem' := fun c f hf => hf.subset (Function.support_const_smul_subset c f)

/-- **NC10.** `finSupp` is not closed, but its intersection with every finite-dimensional
subspace is closed. -/
theorem nc10_nonclosed :
    ¬ IsClosed (finSupp : Set (ℕ → ℂ)) ∧
      ∀ X : Submodule ℂ (ℕ → ℂ), FiniteDimensional ℂ X →
        IsClosed ((finSupp ⊓ X : Submodule ℂ (ℕ → ℂ)) : Set (ℕ → ℂ)) := by
  refine ⟨fun hcl => ?_, fun X hX => ?_⟩
  · let u : ℕ → ℕ → ℂ := fun N k => if k < N then 1 else 0
    have hmem : ∀ N, u N ∈ finSupp := fun N =>
      (Set.finite_Iio N).subset fun k hk => by
        by_contra h
        exact hk (by simp [u, show ¬ k < N from h])
    have hlim : Tendsto u atTop (𝓝 fun _ => (1 : ℂ)) := by
      refine tendsto_pi_nhds.2 fun k => tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_gt_atTop k] with N hN
      simp [u, hN]
    have h1 : (fun _ => (1 : ℂ)) ∈ finSupp := hcl.mem_of_tendsto hlim (Eventually.of_forall hmem)
    have h2 : (Function.support fun _ : ℕ => (1 : ℂ)).Finite := h1
    rw [Function.support_const one_ne_zero] at h2
    exact Set.infinite_univ h2
  · have : FiniteDimensional ℂ (finSupp ⊓ X : Submodule ℂ (ℕ → ℂ)) := Submodule.finiteDimensional_inf_right _ _
    exact (finSupp ⊓ X).closed_of_finiteDimensional

end PGLDecorated.ScalarTransportControls
