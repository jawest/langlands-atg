import Mathlib.Data.Matrix.Notation
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-! The four-slot scalar calculation over a characteristic-zero field.
We derive the three coefficient constraints from commutation, all entries, the exact
controls by the corner, and the limits over a normed field. -/

namespace ReductiveReciprocity.JLFourDifferences

open Matrix Filter Topology

abbrev Four (K : Type*) := Matrix (Fin 4) (Fin 4) K

section Algebra
variable {K : Type*} [Field K] [CharZero K]

def shift : Four K :=
  !![0,0,0,0; 1,0,0,0; 0,1,0,0; 0,0,1,0]

def jet (t : K) : Four K :=
  !![1,0,0,0; t,1,0,0; t^2/2,t,1,0; t^3/6,t^2/2,t,1]

omit [CharZero K] in
theorem shift_two : (shift : Four K)^2 = !![0,0,0,0;0,0,0,0;1,0,0,0;0,1,0,0] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [shift,pow_two,Matrix.mul_apply,Fin.sum_univ_four]

omit [CharZero K] in
theorem shift_three : (shift : Four K)^3 = !![0,0,0,0;0,0,0,0;0,0,0,0;1,0,0,0] := by
  rw [pow_succ, shift_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [shift,Matrix.mul_apply,Fin.sum_univ_four]

omit [CharZero K] in
theorem shift_nilpotent : (shift : Four K)^4 = 0 := by
  rw [pow_succ, shift_three]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [shift,Matrix.mul_apply,Fin.sum_univ_four]

omit [CharZero K] in
theorem jet_expansion (t : K) :
    jet t = 1 + t • (shift : Four K) + (t^2/2) • (shift : Four K)^2 +
      (t^3/6) • (shift : Four K)^3 := by
  rw [shift_three, shift_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [shift, jet, Matrix.one_apply]

def conjDiag (t a b c d : K) : Four K :=
  jet t * diagonal ![a,b,c,d] * jet (-t)

/-- Every entry of the conjugated diagonal, including all three differences. -/
theorem entries (t a b c d : K) :
    conjDiag t a b c d =
      !![a, 0, 0, 0;
         t*(a-b), b, 0, 0;
         t^2/2*(a-2*b+c), t*(b-c), c, 0;
         t^3/6*(a-3*b+3*c-d), t^2/2*(b-2*c+d), t*(c-d), d] := by
  ext i j
  unfold conjDiag
  rw [Matrix.mul_apply, Fin.sum_univ_four]
  simp only [Matrix.mul_diagonal]
  fin_cases i <;> fin_cases j <;> simp [jet] <;> ring

structure Conditions (x y a b c d : K) : Prop where
  active : x ≠ 0 ∨ y ≠ 0
  left : x*(a-c) = 0
  right : y*(b-d) = 0
  mix : x*(c-d) = y*(a-b)

def Controls (t a b c d p q r s v : K) : Prop :=
  let M := conjDiag t a b c d
  t^3*(a-b) = p*M 3 0 ∧ t^3*(a-c) = q*M 3 0 ∧ t^3*(a-d) = r*M 3 0 ∧
  t*M 2 0 = s*M 3 0 ∧ t*M 3 1 = v*M 3 0

variable {x y a b c d : K}

theorem onlyX (t : K) (h : Conditions x y a b c d) (hx : x ≠ 0) (hy : y = 0) :
    Controls t a b c d 2 0 0 2 (-1) := by
  have hac := sub_eq_zero.mp ((mul_eq_zero.mp h.left).resolve_left hx)
  have hm := h.mix
  rw [hy, zero_mul] at hm
  have hcd := sub_eq_zero.mp ((mul_eq_zero.mp hm).resolve_left hx)
  subst a d
  unfold Controls
  rw [entries]
  refine ⟨?_,?_,?_,?_,?_⟩ <;> simp <;> ring

theorem onlyY (t : K) (h : Conditions x y a b c d) (hx : x = 0) (hy : y ≠ 0) :
    Controls t a b c d 0 (-2) 0 1 (-2) := by
  have hbd := sub_eq_zero.mp ((mul_eq_zero.mp h.right).resolve_left hy)
  have hm := h.mix.symm
  rw [hx, zero_mul] at hm
  have hab := sub_eq_zero.mp ((mul_eq_zero.mp hm).resolve_left hy)
  subst a d
  unfold Controls
  rw [entries]
  refine ⟨?_,?_,?_,?_,?_⟩ <;> simp <;> ring

theorem both (t : K) (h : Conditions x y a b c d) (hx : x ≠ 0) (hy : y ≠ 0) :
    Controls t a b c d (3/2) 0 (3/2) (3/2) (-(3/2)) := by
  have hac := sub_eq_zero.mp ((mul_eq_zero.mp h.left).resolve_left hx)
  have hbd := sub_eq_zero.mp ((mul_eq_zero.mp h.right).resolve_left hy)
  subst c d
  unfold Controls
  rw [entries]
  refine ⟨?_,?_,?_,?_,?_⟩ <;> simp <;> ring

theorem uniformControls (x y : K) :
    ∃ p q r s v : K, ∀ t a b c d : K, Conditions x y a b c d → Controls t a b c d p q r s v := by
  by_cases hx : x = 0
  · exact ⟨0,-2,0,1,-2, fun t _ _ _ _ h => onlyY t h hx (h.active.resolve_left (not_not.mpr hx))⟩
  by_cases hy : y = 0
  · exact ⟨2,0,0,2,-1, fun t _ _ _ _ h => onlyX t h hx hy⟩
  exact ⟨3/2,0,3/2,3/2,-(3/2), fun t _ _ _ _ h => both t h hx hy⟩

/-- Scalar coefficient matrix of the distance-two nilpotent probe. -/
def probe (x y : K) : Four K :=
  !![0,0,0,0; 0,0,0,0; x,0,0,0; 0,y,0,0]

/-- Commutation with the probe gives the two endpoint constraints and the
mixed first difference. The last one uses that t is nonzero. -/
theorem conditions_of_commute {t : K} (ht : t ≠ 0) (ha : x ≠ 0 ∨ y ≠ 0)
    (h : Commute (conjDiag t a b c d) (probe x y)) :
    Conditions x y a b c d := by
  have get (i j : Fin 4) := congrArg (fun M : Four K => M i j) h.eq
  have h20 := get 2 0
  have h31 := get 3 1
  have h30 := get 3 0
  simp [entries, probe, Matrix.mul_apply, Fin.sum_univ_four] at h20 h31 h30
  refine ⟨ha, ?_, ?_, ?_⟩
  · rw [mul_sub, ← h20, mul_comm c x, sub_self]
  · rw [mul_sub, ← h31, mul_comm d y, sub_self]
  · apply mul_left_cancel₀ ht
    calc
      t * (x * (c-d)) = t * (c-d) * x := by ring
      _ = y * (t * (a-b)) := h30
      _ = _ := by ring

end Algebra

section Limits
variable {K : Type*} [NormedField K]

private theorem decay {t z w : ℕ → K} {r : ℕ} (hr : r ≠ 0)
    (ht : Tendsto (fun n => ‖t n‖) atTop atTop) {C : ℝ} (bounded : ∀ n, ‖w n‖ ≤ C)
    {p : K} (h : ∀ n, t n ^ r * z n = p * w n) : Tendsto z atTop (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  filter_upwards [ht.eventually (eventually_ge_atTop (1:ℝ)),
    ht.eventually (eventually_gt_atTop (‖p‖*C/ε))] with n h1 h2
  rw [dist_zero_right]
  apply lt_of_mul_lt_mul_left _ (show 0 ≤ ‖t n‖^r from pow_nonneg (norm_nonneg _) _)
  calc
    ‖t n‖^r * ‖z n‖ = ‖p‖ * ‖w n‖ := by rw [←norm_pow, ←norm_mul,h,norm_mul]
    _ ≤ ‖p‖*C := mul_le_mul_of_nonneg_left (bounded n) (norm_nonneg _)
    _ < ‖t n‖^r * ε := (div_lt_iff₀ hε).mp (lt_of_lt_of_le h2 (le_self_pow₀ h1 hr))

theorem equal_limits {a b : ℕ → K} {A B : K}
    (ha : Tendsto a atTop (𝓝 A)) (hb : Tendsto b atTop (𝓝 B))
    (hg : Tendsto (fun n => a n - b n) atTop (𝓝 0)) : A = B := by
  apply tendsto_nhds_unique ha
  rw [Metric.tendsto_nhds]
  intro ε he
  have hh := half_pos he
  filter_upwards [Metric.tendsto_nhds.mp hg _ hh, Metric.tendsto_nhds.mp hb _ hh] with n hn hm
  rw [dist_zero_right, ← dist_eq_norm] at hn
  exact lt_of_le_of_lt (dist_triangle _ (b n) _) ((add_lt_add hn hm).trans_eq (add_halves ε))

variable [CharZero K] {x y : K} {t a b c d : ℕ → K} {C : ℝ}

/-- A bounded corner alone suffices under the three coefficient equations.
No convergence of the diagonals is required. -/
theorem limits (h : ∀ n, Conditions x y (a n) (b n) (c n) (d n))
    (ht : Tendsto (fun n => ‖t n‖) atTop atTop)
    (hb : ∀ n, ‖conjDiag (t n) (a n) (b n) (c n) (d n) 3 0‖ ≤ C) :
    Tendsto (fun n => a n - b n) atTop (𝓝 0) ∧
    Tendsto (fun n => a n - c n) atTop (𝓝 0) ∧
    Tendsto (fun n => a n - d n) atTop (𝓝 0) ∧
    Tendsto (fun n => conjDiag (t n) (a n) (b n) (c n) (d n) 2 0) atTop (𝓝 0) ∧
    Tendsto (fun n => conjDiag (t n) (a n) (b n) (c n) (d n) 3 1) atTop (𝓝 0) := by
  obtain ⟨p,q,r,s,v,hc⟩ := uniformControls x y
  have hs := fun n => hc (t n) _ _ _ _ (h n)
  refine ⟨decay (r:=3) (by decide) ht hb (p:=p) (fun n => (hs n).1),
    decay (r:=3) (by decide) ht hb (p:=q) (fun n => (hs n).2.1),
    decay (r:=3) (by decide) ht hb (p:=r) (fun n => (hs n).2.2.1),
    decay (r:=1) (by decide) ht hb (p:=s) ?_,
    decay (r:=1) (by decide) ht hb (p:=v) ?_⟩
  · intro n
    rw [pow_one]
    exact (hs n).2.2.2.1
  · intro n
    rw [pow_one]
    exact (hs n).2.2.2.2

theorem diagonal_rigidity (h : ∀ n, Conditions x y (a n) (b n) (c n) (d n))
    (ht : Tendsto (fun n => ‖t n‖) atTop atTop)
    (hb : ∀ n, ‖conjDiag (t n) (a n) (b n) (c n) (d n) 3 0‖ ≤ C)
    {A B D F : K} (ha : Tendsto a atTop (𝓝 A)) (hb' : Tendsto b atTop (𝓝 B))
    (hc : Tendsto c atTop (𝓝 D)) (hd : Tendsto d atTop (𝓝 F)) :
    A = B ∧ A = D ∧ A = F := by
  obtain ⟨h₁,h₂,h₃,_⟩ := limits h ht hb
  exact ⟨equal_limits ha hb' h₁, equal_limits ha hc h₂, equal_limits ha hd h₃⟩

end Limits
end ReductiveReciprocity.JLFourDifferences
