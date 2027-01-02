import ReductiveReciprocity.JLFilteredLimit
import Mathlib.Data.Matrix.Notation
import Mathlib.Tactic.FinCases

open Filter Topology
open ReductiveReciprocity.JLFilteredLimit ReductiveReciprocity.JLFilteredIntertwiner

namespace FilteredLimitRegression

variable {K : Type*} [NormedField K]

private def chain (u v x : K) : Matrix (Fin 3) (Fin 3) K :=
  !![0,0,0; u,0,0; x,v,0]

private def signMatrix (K : Type*) [NormedField K] : Matrix (Fin 3) (Fin 3) K :=
  !![-1,0,0; 0,1,0; 0,0,1]

private theorem strict_chain (u v x : K) : Strict (chain u v x) := by
  intro i j h
  fin_cases i <;> fin_cases j <;> simp [chain] at h ⊢

private theorem full_chain {u v : K} (x : K) (hu : u ≠ 0) (hv : v ≠ 0) :
    Full (chain u v x) := by
  intro i j h
  fin_cases i <;> fin_cases j <;> simp [chain, hu, hv] at h ⊢

private theorem decay {c x : ℕ → K} (hc : Tendsto c atTop (𝓝 0))
    (u v : Fin 3) (h : v.val < u.val) (h' : u.val < v.val + 2) :
    Tendsto (fun n => chain (c n) (c n) (x n) u v) atTop (𝓝 0) := by
  fin_cases u <;> fin_cases v <;> simp at h h' <;> first | exact hc

-- A nonconstant first subdiagonal and a sign-changing endpoint.
-- No explicit choice of scale or endpoint sequences is necessary.
example {c x : ℕ → K} {a b : K} (hc : ∀ n, c n ≠ 0)
    (hzero : Tendsto c atTop (𝓝 0))
    (hx : Tendsto x atTop (𝓝 a)) (hy : Tendsto (fun n => -x n) atTop (𝓝 b)) :
    b = -a := by
  have hneg : Tendsto (fun n => -c n) atTop (𝓝 0) := by
    rw [tendsto_iff_dist_tendsto_zero] at hzero ⊢
    simpa only [dist_zero_right, norm_neg] using hzero
  let A := fun n => chain (c n) (c n) (x n)
  let B := fun n => chain (-c n) (c n) (-x n)
  let P := fun _ : ℕ => signMatrix K
  have hinv : ∀ n, P n * P n = 1 := by
    intro n
    apply Matrix.ext
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp [P, signMatrix, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply]
  have he : ∀ n, P n * A n = B n * P n := by
    intro n
    apply Matrix.ext
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp [P, A, B, signMatrix, chain, Matrix.mul_apply, Fin.sum_univ_succ]
  have bd : ∀ n i j, ‖P n i j‖ ≤ (1 : ℝ) := by
    intro n i j
    fin_cases i <;> fin_cases j <;> simp [P, signMatrix]
  have lowB : ∀ u v : Fin 3, v.val < u.val → u.val < v.val + 2 →
      Tendsto (fun n => B n u v) atTop (𝓝 0) := by
    intro u v h h'
    fin_cases u <;> fin_cases v <;> simp at h h' <;> first | exact hzero | exact hneg
  have res := reading (A := A) (B := B) (P := P) (Q := P)
    (fun _ => strict_chain _ _ _) (fun _ => strict_chain _ _ _)
    (fun n => full_chain _ (hc n) (hc n))
    (fun n => full_chain _ (neg_ne_zero.mpr (hc n)) (hc n))
    he hinv hinv bd bd 0 2 2 rfl hc (fun _ => 1) (fun j => if j = 0 then -1 else 1)
    (by intro n j hj; rcases (by omega : j = 0 ∨ j = 1) with rfl | rfl <;>
          simp [edge, A, chain])
    (by intro n j hj; rcases (by omega : j = 0 ∨ j = 1) with rfl | rfl <;>
          simp [edge, B, chain])
    (decay (x := x) hzero) lowB hx hy
  simpa [Finset.prod_range_succ] using res

-- At an interior slot the reciprocal follows even without any limits.
example {A B P Q : Matrix (Fin 6) (Fin 6) K}
    (hA : Strict A) (hB : Strict B) (nzA : Full A) (nzB : Full B)
    (e : P * A = B * P) (pq : P * Q = 1) (qp : Q * P = 1) :
    P 3 3 ≠ 0 := by
  intro h
  have hp := pivot hA hB nzA nzB e pq qp 3
  simp [h] at hp

end FilteredLimitRegression

#print axioms ReductiveReciprocity.JLFilteredLimit.pivot
#print axioms ReductiveReciprocity.JLFilteredLimit.bounded_mul_zero
#print axioms ReductiveReciprocity.JLFilteredLimit.corner_zero
#print axioms ReductiveReciprocity.JLFilteredLimit.reading
