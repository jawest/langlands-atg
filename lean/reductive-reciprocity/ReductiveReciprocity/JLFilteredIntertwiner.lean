import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Field.Basic

/-!
# Intertwiners of filtered chains

For P A = B P, the source A has a nonvanishing first subdiagonal.
The entries on all lower subdiagonals may vary independently. Neither
invertibility of P nor nonvanishing of the target edges is required.
-/

namespace ReductiveReciprocity.JLFilteredIntertwiner

variable {K : Type*} [Field K] {k : ℕ}

/-- The matrix vanishes on and above the diagonal. -/
def Strict (A : Matrix (Fin k) (Fin k) K) : Prop :=
  ∀ i j, i.val ≤ j.val → A i j = 0

/-- All adjacent arrows are nonzero. -/
def Full (A : Matrix (Fin k) (Fin k) K) : Prop :=
  ∀ i j, i.val = j.val + 1 → A i j ≠ 0

variable {A B P : Matrix (Fin k) (Fin k) K}

/-- An intertwiner preserves every tail of the power basis. The induction
uses earlier rows and, within the current row, columns further right. -/
theorem lower (hA : Strict A) (hB : Strict B) (nz : Full A) (e : P * A = B * P)
    (i j : Fin k) (h : i.val < j.val) : P i j = 0 := by
  suffices aux : ∀ n : ℕ, ∀ i j : Fin k, i.val * 2 + (k - j.val) = n →
      i.val < j.val → P i j = 0 from aux _ i j rfl h
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro i j hn hij
    let q : Fin k := ⟨j.val - 1, by omega⟩
    have hq : j.val = q.val + 1 := by dsimp [q]; omega
    have eq := congrArg (fun M : Matrix (Fin k) (Fin k) K => M i q) e
    change (P * A) i q = (B * P) i q at eq
    rw [Matrix.mul_apply, Matrix.mul_apply, Finset.sum_eq_single j] at eq
    · rw [Finset.sum_eq_zero] at eq
      · exact (mul_eq_zero.mp eq).resolve_right (nz j q hq)
      · intro l _
        by_cases hl : i.val ≤ l.val
        · rw [hB i l hl, zero_mul]
        · have z : P l q = 0 := ih _ (by omega : l.val * 2 + (k - q.val) < n)
              l q rfl (by omega)
          rw [z, mul_zero]
    · intro l _ hne
      by_cases hl : l.val ≤ q.val
      · rw [hA l q hl, mul_zero]
      · have z : P i l = 0 := ih _ (by omega : i.val * 2 + (k - l.val) < n)
            i l rfl (by omega)
        rw [z, zero_mul]
    · simp

/-- Split off the only possible endpoint of a one-sided sum. -/
private theorem splitSum (s : Finset (Fin k)) (t : Fin k) (f : Fin k → K)
    (ht : t ∉ s) (hz : ∀ l, l ∉ s → l ≠ t → f l = 0) :
    ∑ l, f l = f t + ∑ l ∈ s, f l := by
  rw [← Finset.sum_insert ht]
  symm
  apply Finset.sum_subset (Finset.subset_univ _)
  intro l _ hl
  simp only [Finset.mem_insert, not_or] at hl
  exact hz l hl.2 hl.1

/-- Exact entry equation at row i+m and column i (here denoted r and i).
All strictly intermediate terms appear with their original signs. -/
theorem corner (hA : Strict A) (hB : Strict B) (nz : Full A) (e : P * A = B * P)
    (r i : Fin k) :
    P r r * A r i - B r i * P i i =
      ∑ l : Fin k with i.val < l.val ∧ l.val < r.val,
        (B r l * P l i - P r l * A l i) := by
  let s := Finset.univ.filter (fun l : Fin k => i.val < l.val ∧ l.val < r.val)
  have eq : (P * A) r i = (B * P) r i := by rw [e]
  rw [Matrix.mul_apply, Matrix.mul_apply,
      splitSum s r (fun l => P r l * A l i) (by simp [s]),
      splitSum s i (fun l => B r l * P l i) (by simp [s])] at eq
  · rw [Finset.sum_sub_distrib, sub_eq_sub_iff_add_eq_add, add_comm _ (B r i * P i i)]
    exact eq
  · intro l hl hne
    simp only [s, Finset.mem_filter, Finset.mem_univ, true_and] at hl
    by_cases h : r.val ≤ l.val
    · rw [hB r l h, zero_mul]
    · rw [lower hA hB nz e l i (by omega), mul_zero]
  · intro l hl hne
    simp only [s, Finset.mem_filter, Finset.mem_univ, true_and] at hl
    by_cases h : l.val ≤ i.val
    · rw [hA l i h, mul_zero]
    · rw [lower hA hB nz e r l (by omega), zero_mul]

/-- The first subdiagonal has no strictly intermediate indices. -/
theorem diagonal_step (hA : Strict A) (hB : Strict B) (nz : Full A) (e : P * A = B * P)
    {r i : Fin k} (hi : r.val = i.val + 1) :
    P r r * A r i = B r i * P i i := by
  have eq := corner hA hB nz e r i
  rw [Finset.sum_eq_zero] at eq
  · exact sub_eq_zero.mp eq
  · intro l hl
    obtain ⟨hl₁, hl₂⟩ := (Finset.mem_filter.mp hl).2
    omega

/-- Arrow from slot n to n+1, extended by zero outside the chain. -/
def edge (A : Matrix (Fin k) (Fin k) K) (n : ℕ) : K :=
  if h : n + 1 < k then A ⟨n+1, h⟩ ⟨n, by omega⟩ else 0

theorem edge_eq (A : Matrix (Fin k) (Fin k) K) {r i : Fin k}
    (hi : r.val = i.val + 1) : edge A i.val = A r i := by
  unfold edge
  rw [dif_pos (by omega : i.val + 1 < k)]
  congr 1
  exact Fin.ext hi.symm

/-- Product along the m arrows beginning at i. -/
def window (A : Matrix (Fin k) (Fin k) K) (i m : ℕ) : K :=
  ∏ j ∈ Finset.range m, edge A (i+j)

theorem window_ne_zero (nz : Full A) {i m : ℕ} (h : i + m < k) :
    window A i m ≠ 0 := by
  apply Finset.prod_ne_zero_iff.mpr
  intro j hj
  have hj' := Finset.mem_range.mp hj
  unfold edge
  rw [dif_pos (by omega : i + j + 1 < k)]
  exact nz _ _ rfl

/-- Telescoping in an arbitrary window, without division by a diagonal entry. -/
theorem diagonal_product (hA : Strict A) (hB : Strict B) (nz : Full A)
    (e : P * A = B * P) (i r : Fin k) (m : ℕ) (h : r.val = i.val + m) :
    P r r * window A i.val m = window B i.val m * P i i := by
  induction m generalizing r with
  | zero =>
    have hr : r = i := Fin.ext (by omega)
    simp [hr, window]
  | succ m ih =>
    let j : Fin k := ⟨i.val + m, by omega⟩
    have hj : j.val = i.val + m := rfl
    have hr : r.val = j.val + 1 := by omega
    have step := diagonal_step hA hB nz e hr
    have prev := ih j hj
    unfold window at prev ⊢
    rw [Finset.prod_range_succ, Finset.prod_range_succ,
        ← hj, edge_eq A hr, edge_eq B hr,
        mul_comm _ (A r j), ← mul_assoc, step, mul_assoc, prev,
        mul_comm _ (B r j), mul_assoc]

/-- The ratio is meaningful even for a singular intertwiner: the only
denominator is the source window. -/
theorem diagonal_ratio (hA : Strict A) (hB : Strict B) (nz : Full A)
    (e : P * A = B * P) (i r : Fin k) (m : ℕ) (h : r.val = i.val + m) :
    P r r = (window B i.val m / window A i.val m) * P i i := by
  have hn := window_ne_zero nz (by omega : i.val + m < k)
  apply mul_right_cancel₀ hn
  rw [diagonal_product hA hB nz e i r m h, mul_right_comm _ _ (window A i.val m),
      div_mul_cancel₀ _ hn]

/-- Exact discrepancy after substituting the diagonal ratio. In the
bounded-conjugator argument only the sum on the right needs a limit. -/
theorem discrepancy (hA : Strict A) (hB : Strict B) (nz : Full A)
    (e : P * A = B * P) (i r : Fin k) (m : ℕ) (h : r.val = i.val + m) :
    (window B i.val m / window A i.val m * A r i - B r i) * P i i =
      ∑ l : Fin k with i.val < l.val ∧ l.val < r.val,
        (B r l * P l i - P r l * A l i) := by
  rw [← corner hA hB nz e r i, diagonal_ratio hA hB nz e i r m h,
      sub_mul, mul_right_comm _ (A r i) (P i i)]

/-- A common factor on the arrows contributes the same m-th power to
each window of length m. -/
theorem window_scaled (A : Matrix (Fin k) (Fin k) K) (i m : ℕ)
    (c : K) (a : ℕ → K)
    (h : ∀ j < m, edge A (i+j) = c * a (i+j)) :
    window A i m = c ^ m * ∏ j ∈ Finset.range m, a (i+j) := by
  unfold window
  calc
    _ = ∏ j ∈ Finset.range m, c * a (i+j) :=
      Finset.prod_congr rfl (fun j hj => h j (Finset.mem_range.mp hj))
    _ = _ := by rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range]

/-- Cancel a shared nonzero perturbation parameter from both windows.
No bound or convergence is assumed. -/
theorem scaled_product (hA : Strict A) (hB : Strict B) (nz : Full A)
    (e : P * A = B * P) (i r : Fin k) (m : ℕ) (h : r.val = i.val + m)
    {c : K} (hc : c ≠ 0) (a b : ℕ → K)
    (ha : ∀ j < m, edge A (i.val+j) = c * a (i.val+j))
    (hb : ∀ j < m, edge B (i.val+j) = c * b (i.val+j)) :
    P r r * (∏ j ∈ Finset.range m, a (i.val+j)) =
      (∏ j ∈ Finset.range m, b (i.val+j)) * P i i := by
  have eq := diagonal_product hA hB nz e i r m h
  rw [window_scaled A _ _ c a ha, window_scaled B _ _ c b hb,
      mul_left_comm (P r r), mul_assoc] at eq
  exact mul_left_cancel₀ (pow_ne_zero m hc) eq

end ReductiveReciprocity.JLFilteredIntertwiner
