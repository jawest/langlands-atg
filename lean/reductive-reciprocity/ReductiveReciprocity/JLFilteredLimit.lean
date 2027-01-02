import ReductiveReciprocity.JLFilteredIntertwiner
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Algebra.Monoid

/-!
# The limit of a filtered intertwining equation

The intertwining matrices and their inverses need only be bounded.
All limits are along a filter. No completeness or local compactness
assumption on the coefficient field is used.
-/

namespace ReductiveReciprocity.JLFilteredLimit

open Filter Topology JLFilteredIntertwiner

variable {k : ℕ} {K : Type*}

/-- The inverse intertwines in the opposite direction. Applying triangularity
to both matrices isolates the diagonal term in the inverse equation. -/
theorem pivot [Field K] {A B P Q : Matrix (Fin k) (Fin k) K}
    (hA : Strict A) (hB : Strict B) (nzA : Full A) (nzB : Full B)
    (e : P * A = B * P) (pq : P * Q = 1) (qp : Q * P = 1) (i : Fin k) :
    P i i * Q i i = 1 := by
  have rev : Q * B = A * Q := by
    calc
      _ = Q * (B * P) * Q := by rw [Matrix.mul_assoc Q, Matrix.mul_assoc B, pq,
                                    Matrix.mul_one]
      _ = _ := by rw [← e, ← Matrix.mul_assoc Q, qp, Matrix.one_mul]
  have eq : (P * Q) i i = 1 := by rw [pq, Matrix.one_apply_eq]
  rw [Matrix.mul_apply, Finset.sum_eq_single i] at eq
  · exact eq
  · intro j _ hne
    by_cases h : i.val < j.val
    · rw [lower hA hB nzA e i j h, zero_mul]
    · rw [lower hB hA nzB rev j i (by omega), mul_zero]
  · simp

variable {ι : Type*} {F : Filter ι} [NormedField K]

private theorem norm_zero {f : ι → K} :
    Tendsto f F (𝓝 0) ↔ Tendsto (fun n => ‖f n‖) F (𝓝 0) := by
  simp only [tendsto_iff_dist_tendsto_zero (f := f), dist_zero_right]

/-- A bounded factor need not have a limit. -/
theorem bounded_mul_zero {f g : ι → K} {C : ℝ}
    (hf : Tendsto f F (𝓝 0)) (hg : ∀ n, ‖g n‖ ≤ C) :
    Tendsto (fun n => f n * g n) F (𝓝 0) := by
  apply norm_zero.mpr
  apply squeeze_zero (fun _ => norm_nonneg _)
    (fun n => (norm_mul_le (f n) (g n)).trans
      (mul_le_mul_of_nonneg_left (hg n) (norm_nonneg _)))
  simpa only [zero_mul] using (norm_zero.mp hf).mul_const C

private theorem mul_limit {f : ι → K} {x : K} (hf : Tendsto f F (𝓝 x)) (c : K) :
    Tendsto (fun n => f n * c) F (𝓝 (x * c)) := by
  rw [tendsto_iff_dist_tendsto_zero] at hf ⊢
  simpa only [dist_eq_norm, ← sub_mul, norm_mul, zero_mul] using hf.mul_const ‖c‖

private theorem sub_limit {f g : ι → K} {x y : K}
    (hf : Tendsto f F (𝓝 x)) (hg : Tendsto g F (𝓝 y)) :
    Tendsto (fun n => f n - g n) F (𝓝 (x - y)) := by
  rw [tendsto_iff_dist_tendsto_zero] at hf hg ⊢
  refine squeeze_zero (fun _ => dist_nonneg)
    (g := fun n => dist (f n) x + dist (g n) y) ?_ ?_
  · intro n
    simp only [dist_eq_norm, sub_sub_sub_comm (f n) (g n) x y]
    exact norm_sub_le _ _
  · simpa only [zero_add] using hf.add hg

private theorem sum_zero {τ : Type*} (s : Finset τ) (f : τ → ι → K)
    (h : ∀ j ∈ s, Tendsto (f j) F (𝓝 0)) :
    Tendsto (fun n => ∑ j ∈ s, f j n) F (𝓝 0) := by
  apply norm_zero.mpr
  apply squeeze_zero (fun _ => norm_nonneg _) (fun n => norm_sum_le s (fun j => f j n))
  simpa only [Finset.sum_const_zero] using
    (tendsto_finset_sum (f := fun j n => ‖f j n‖) (a := fun _ => (0 : ℝ))
      s (fun j hj => norm_zero.mp (h j hj)))

/-- The actual corner discrepancy is the sum of all strictly intermediate
terms. Only the entries of A and B strictly below the chosen distance
need to decay. -/
theorem corner_zero {A B P : ι → Matrix (Fin k) (Fin k) K}
    (hA : ∀ n, Strict (A n)) (hB : ∀ n, Strict (B n)) (nzA : ∀ n, Full (A n))
    (e : ∀ n, P n * A n = B n * P n) {C : ℝ}
    (bd : ∀ n i j, ‖P n i j‖ ≤ C)
    (i r : Fin k) (m : ℕ) (h : r.val = i.val + m)
    (loA : ∀ u v : Fin k, v.val < u.val → u.val < v.val + m →
      Tendsto (fun n => A n u v) F (𝓝 0))
    (loB : ∀ u v : Fin k, v.val < u.val → u.val < v.val + m →
      Tendsto (fun n => B n u v) F (𝓝 0)) :
    Tendsto (fun n => P n r r * A n r i - B n r i * P n i i) F (𝓝 0) := by
  simp_rw [fun n => corner (hA n) (hB n) (nzA n) (e n) r i]
  apply sum_zero _ (fun l n => B n r l * P n l i - P n r l * A n l i)
  intro l hl
  obtain ⟨hl₁, hl₂⟩ := (Finset.mem_filter.mp hl).2
  have left := bounded_mul_zero (loB r l hl₂ (by omega)) (fun n => bd n l i)
  have right := bounded_mul_zero (loA l i hl₁ (by omega)) (fun n => bd n r l)
  simpa only [sub_zero, mul_comm (P _ r l)] using sub_limit left right

private theorem cancel_pivot {p q u a b x y : K}
    (hp : p * q = 1) (hd : u * a = b * p) :
    (u * x - y * p) * q * a = x * b - y * a := by
  rw [sub_mul, sub_mul, mul_right_comm (u * x) q a, mul_right_comm u x a,
      hd, mul_right_comm b p x, mul_assoc (b * x), hp, mul_one, mul_comm b x,
      mul_assoc y p q, hp, mul_one]

/-- The full-chain reading identity over an arbitrary nontrivial filter.
The same nonzero scale occurs on the source and target edges in the
window. It need not itself have a specified limit. -/
theorem reading [F.NeBot] {A B P Q : ι → Matrix (Fin k) (Fin k) K}
    (hA : ∀ n, Strict (A n)) (hB : ∀ n, Strict (B n))
    (nzA : ∀ n, Full (A n)) (nzB : ∀ n, Full (B n))
    (e : ∀ n, P n * A n = B n * P n)
    (pq : ∀ n, P n * Q n = 1) (qp : ∀ n, Q n * P n = 1)
    {C D : ℝ} (bdP : ∀ n i j, ‖P n i j‖ ≤ C) (bdQ : ∀ n i j, ‖Q n i j‖ ≤ D)
    (i r : Fin k) (m : ℕ) (h : r.val = i.val + m)
    {c : ι → K} (hc : ∀ n, c n ≠ 0) (a b : ℕ → K)
    (ha : ∀ n j, j < m → edge (A n) (i.val+j) = c n * a (i.val+j))
    (hb : ∀ n j, j < m → edge (B n) (i.val+j) = c n * b (i.val+j))
    (loA : ∀ u v : Fin k, v.val < u.val → u.val < v.val + m →
      Tendsto (fun n => A n u v) F (𝓝 0))
    (loB : ∀ u v : Fin k, v.val < u.val → u.val < v.val + m →
      Tendsto (fun n => B n u v) F (𝓝 0))
    {x y : K} (hx : Tendsto (fun n => A n r i) F (𝓝 x))
    (hy : Tendsto (fun n => B n r i) F (𝓝 y)) :
    (∏ j ∈ Finset.range m, a (i.val+j)) * y =
      (∏ j ∈ Finset.range m, b (i.val+j)) * x := by
  let u := ∏ j ∈ Finset.range m, a (i.val+j)
  let v := ∏ j ∈ Finset.range m, b (i.val+j)
  have hz := corner_zero hA hB nzA e bdP i r m h loA loB
  have hq := bounded_mul_zero hz (fun n => bdQ n i i)
  have ht : Tendsto (fun n => A n r i * v - B n r i * u) F (𝓝 0) := by
    have hu := mul_limit hq u
    rw [zero_mul] at hu
    apply hu.congr'
    apply Eventually.of_forall
    intro n
    exact cancel_pivot (pivot (hA n) (hB n) (nzA n) (nzB n) (e n) (pq n) (qp n) i)
      (scaled_product (hA n) (hB n) (nzA n) (e n) i r m h (hc n) a b (ha n) (hb n))
  have eq := sub_eq_zero.mp
    (tendsto_nhds_unique (sub_limit (mul_limit hx v) (mul_limit hy u)) ht)
  change u * y = v * x
  rw [mul_comm u, mul_comm v, eq]

end ReductiveReciprocity.JLFilteredLimit
