/-
Minimal compatible Speh-string division
(INNER-GL-FULL-CLOSURE.md §2, equation (1); referee §3.1 steps 6-7).

A Tate orbit of seeds `U(j)` is recorded by the multiplicity function
`M : ℤ →₀ ℤ`, `M j = mult_R (U(j))`.  The string operator
`strMul K Q j = ∑_{i<K} Q (j - i)` is multiplication by
`B_K(T) = 1 + T + ⋯ + T^(K-1)` (see `InnerGLCore.LaurentBridge`).

Verified here:
* `strMul_injective`  : the quotient is unique (no domain theory needed);
* `admissible_iff_fq` : an exact finite decision procedure (formal division
  by `B_K = (1 - T^K)/(1 - T)` with nonnegativity and tail tests);
* `admissible_shift`  : invariance under change of orbit representative;
* `starts_equiv`      : nonnegative quotients = multisets of string starts,
  and `expand` is a bijection from starts onto admissible multiplicities.

Nothing here refers to automorphic representations.
-/
import Mathlib

namespace InnerGL

open Finset

/-- Multiplicity functions on one Tate orbit (exponent ↦ multiplicity). -/
abbrev Mult := ℤ →₀ ℤ

/-- Translation `T^s ·`. -/
noncomputable def shift (s : ℤ) (Q : Mult) : Mult := Q.mapDomain (· + s)

@[simp] theorem shift_apply (s : ℤ) (Q : Mult) (j : ℤ) : shift s Q j = Q (j - s) := by
  have h : j = (j - s) + s := by ring
  conv_lhs => rw [h]
  exact Finsupp.mapDomain_apply_of_injective (add_left_injective s) Q (j - s)

theorem shift_shift (a b : ℤ) (Q : Mult) : shift a (shift b Q) = shift (a + b) Q := by
  ext j; simp [sub_sub]

@[simp] theorem shift_zero (Q : Mult) : shift 0 Q = Q := by ext j; simp

theorem shift_add (s : ℤ) (P Q : Mult) : shift s (P + Q) = shift s P + shift s Q := by
  ext j; simp

/-- The string operator: multiplication by `B_K`. -/
noncomputable def strMul (K : ℕ) (Q : Mult) : Mult := ∑ i ∈ range K, shift i Q

theorem strMul_apply (K : ℕ) (Q : Mult) (j : ℤ) :
    strMul K Q j = ∑ i ∈ range K, Q (j - i) := by
  simp [strMul, Finsupp.finsetSum_apply]

theorem strMul_add (K : ℕ) (P Q : Mult) : strMul K (P + Q) = strMul K P + strMul K Q := by
  ext j; simp [strMul_apply, sum_add_distrib]

theorem strMul_sub' (K : ℕ) (P Q : Mult) : strMul K (P - Q) = strMul K P - strMul K Q := by
  ext j; simp [strMul_apply, sum_sub_distrib]

theorem strMul_shift (K : ℕ) (s : ℤ) (Q : Mult) : strMul K (shift s Q) = shift s (strMul K Q) := by
  ext j; simp only [strMul_apply, shift_apply]
  refine sum_congr rfl fun i _ => ?_
  congr 1; ring

/-- The telescoping identity `(1 - T) B_K = 1 - T^K`, coefficientwise. -/
theorem strMul_sub_prev (K : ℕ) (Q : Mult) (j : ℤ) :
    strMul K Q j - strMul K Q (j - 1) = Q j - Q (j - K) := by
  simp only [strMul_apply]
  have h1 := sum_range_succ (fun i : ℕ => Q (j - i)) K
  have h2 := sum_range_succ' (fun i : ℕ => Q (j - i)) K
  have h3 : ∑ i ∈ range K, Q (j - ((i + 1 : ℕ) : ℤ)) = ∑ i ∈ range K, Q (j - 1 - i) := by
    refine sum_congr rfl fun i _ => ?_
    congr 1; push_cast; ring
  simp only [Nat.cast_zero, sub_zero] at h2
  rw [h3] at h2
  linarith

/-- Nonnegativity of a multiplicity function. -/
def Nonneg (Q : Mult) : Prop := ∀ j, 0 ≤ Q j

/-- `M = B_K · Q` with `Q ≥ 0`: inner-support admissibility of one orbit, (1). -/
def Admissible (K : ℕ) (M : Mult) : Prop := ∃ Q, Nonneg Q ∧ strMul K Q = M

/-! ### Uniqueness of the quotient -/

theorem strMul_eq_zero {K : ℕ} (hK : 0 < K) {D : Mult} (h : strMul K D = 0) : D = 0 := by
  by_contra hD
  have hne : D.support.Nonempty := Finsupp.support_nonempty_iff.mpr hD
  set j0 := D.support.min' hne
  have hj0 : D j0 ≠ 0 := Finsupp.mem_support_iff.mp (D.support.min'_mem hne)
  have below : ∀ j, j < j0 → D j = 0 := by
    intro j hj
    by_contra hj'
    exact absurd (D.support.min'_le j (Finsupp.mem_support_iff.mpr hj')) (not_le.mpr hj)
  have := congrArg (fun F : Mult => F j0) h
  simp only [strMul_apply, Finsupp.coe_zero, Pi.zero_apply] at this
  rw [← Nat.succ_pred_eq_of_pos hK, sum_range_succ'] at this
  rw [sum_eq_zero (fun i _ => below _ (by push_cast; linarith))] at this
  simp at this
  exact hj0 this

/-- The minimal-string quotient is unique (referee §3.1 step 6). -/
theorem strMul_injective {K : ℕ} (hK : 0 < K) : Function.Injective (strMul K) := by
  intro P Q h
  have : strMul K (P - Q) = 0 := by rw [strMul_sub', h, sub_self]
  exact sub_eq_zero.mp (strMul_eq_zero hK this)

theorem quotient_unique {K : ℕ} (hK : 0 < K) {M Q Q' : Mult}
    (h : strMul K Q = M) (h' : strMul K Q' = M) : Q = Q' :=
  strMul_injective hK (h.trans h'.symm)

/-! ### Tate-orbit invariance (change of representative) -/

theorem nonneg_shift (s : ℤ) (Q : Mult) : Nonneg (shift s Q) ↔ Nonneg Q := by
  constructor
  · intro h j; simpa using h (j + s)
  · intro h j; simpa using h (j - s)

theorem admissible_shift (K : ℕ) (s : ℤ) (M : Mult) :
    Admissible K (shift s M) ↔ Admissible K M := by
  constructor
  · rintro ⟨Q, hQ, h⟩
    refine ⟨shift (-s) Q, (nonneg_shift _ _).mpr hQ, ?_⟩
    rw [strMul_shift, h, shift_shift]; simp
  · rintro ⟨Q, hQ, h⟩
    exact ⟨shift s Q, (nonneg_shift _ _).mpr hQ, by rw [strMul_shift, h]⟩

/-- Changing the orbit representative translates the quotient by the same power. -/
theorem quotient_shift {K : ℕ} (hK : 0 < K) {M Q Q' : Mult} (s : ℤ)
    (h : strMul K Q = M) (h' : strMul K Q' = shift s M) : Q' = shift s Q :=
  quotient_unique hK h' (by rw [strMul_shift, h])

/-! ### Exact finite decision procedure -/

/-- Formal quotient of `M` by `B_K`, read from the lowest exponent `lo`:
`q n = q (n-K) + M (lo+n) - M (lo+n-1)`, the coefficient recursion for
`(1 - T^K) Q = (1 - T) M`. -/
def fq (K : ℕ) (hK : 0 < K) (M : ℤ → ℤ) (lo : ℤ) : ℕ → ℤ
  | n => (if h : K ≤ n then fq K hK M lo (n - K) else 0) + M (lo + n) - M (lo + n - 1)
termination_by n => n
decreasing_by omega

theorem fq_eq (K : ℕ) (hK : 0 < K) (M : ℤ → ℤ) (lo : ℤ) (n : ℕ) :
    fq K hK M lo n = (if K ≤ n then fq K hK M lo (n - K) else 0) + M (lo + n) - M (lo + n - 1) := by
  rw [fq]; simp only [dite_eq_ite]

/-- `M` is supported in `[lo, lo + N)`. -/
def SuppIn (M : Mult) (lo : ℤ) (N : ℕ) : Prop := ∀ j, M j ≠ 0 → lo ≤ j ∧ j < lo + N

private theorem quot_zero_below {K : ℕ} (hK : 0 < K) {M Q : Mult} {lo : ℤ} {N : ℕ}
    (hM : SuppIn M lo N) (h : strMul K Q = M) : ∀ j, j < lo → Q j = 0 := by
  intro j hj
  by_contra hQj
  have hne : Q.support.Nonempty := ⟨j, Finsupp.mem_support_iff.mpr hQj⟩
  set j0 := Q.support.min' hne
  have hj0 : Q j0 ≠ 0 := Finsupp.mem_support_iff.mp (Q.support.min'_mem hne)
  have hj0lo : j0 < lo := lt_of_le_of_lt (Q.support.min'_le j (Finsupp.mem_support_iff.mpr hQj)) hj
  have below : ∀ i, i < j0 → Q i = 0 := by
    intro i hi; by_contra hi'
    exact absurd (Q.support.min'_le i (Finsupp.mem_support_iff.mpr hi')) (not_le.mpr hi)
  have e := congrArg (fun F : Mult => F j0) h
  simp only [strMul_apply] at e
  rw [← Nat.succ_pred_eq_of_pos hK, sum_range_succ', sum_eq_zero (fun i _ => below _ (by push_cast; linarith))] at e
  simp only [Nat.cast_zero, sub_zero, zero_add] at e
  by_cases hM0 : M j0 = 0
  · exact hj0 (e.trans hM0)
  · exact absurd (hM j0 hM0).1 (not_le.mpr hj0lo)

private theorem quot_zero_above {K : ℕ} (hK : 0 < K) {M Q : Mult} {lo : ℤ} {N : ℕ}
    (hM : SuppIn M lo N) (h : strMul K Q = M) : ∀ j, lo + N < j + K → Q j = 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, K = k + 1 := ⟨K - 1, by omega⟩
  intro j hj
  by_contra hQj
  have hne : Q.support.Nonempty := ⟨j, Finsupp.mem_support_iff.mpr hQj⟩
  set j1 := Q.support.max' hne
  have hj1 : Q j1 ≠ 0 := Finsupp.mem_support_iff.mp (Q.support.max'_mem hne)
  have hjj1 : j ≤ j1 := Q.support.le_max' j (Finsupp.mem_support_iff.mpr hQj)
  have above : ∀ i, j1 < i → Q i = 0 := by
    intro i hi; by_contra hi'
    exact absurd (Q.support.le_max' i (Finsupp.mem_support_iff.mpr hi')) (not_le.mpr hi)
  have e := congrArg (fun F : Mult => F (j1 + k)) h
  simp only [strMul_apply] at e
  rw [sum_range_succ, sum_eq_zero (fun i hi => above _ (by
    have := mem_range.mp hi; omega))] at e
  simp only [zero_add, add_sub_cancel_right] at e
  by_cases hM0 : M (j1 + k) = 0
  · exact hj1 (e.trans hM0)
  · have := (hM _ hM0).2; push_cast at hj; omega

private theorem quot_eq_fq {K : ℕ} (hK : 0 < K) {M Q : Mult} {lo : ℤ} {N : ℕ}
    (hM : SuppIn M lo N) (h : strMul K Q = M) : ∀ n : ℕ, Q (lo + n) = fq K hK M lo n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rw [fq_eq]
    have key := strMul_sub_prev K Q (lo + n)
    rw [h] at key
    split_ifs with hn
    · have e : lo + n - K = lo + ((n - K : ℕ) : ℤ) := by push_cast [hn]; ring
      rw [← ih (n - K) (by omega), ← e]; linarith
    · have hz : Q (lo + n - K) = 0 := quot_zero_below hK hM h _ (by omega)
      linarith

/-- Exact decision procedure for (1): compute the formal quotient and test
nonnegativity on `[0, N-K]` and vanishing on `(N-K, N+K)`. -/
theorem admissible_iff_fq {K : ℕ} (hK : 0 < K) (M : Mult) (lo : ℤ) (N : ℕ) (hM : SuppIn M lo N) :
    Admissible K M ↔ ∀ n < N + K,
      (n + K ≤ N → 0 ≤ fq K hK M lo n) ∧ (N < n + K → fq K hK M lo n = 0) := by
  constructor
  · rintro ⟨Q, hQ, h⟩ n _
    refine ⟨fun _ => ?_, fun hn => ?_⟩
    · rw [← quot_eq_fq hK hM h]; exact hQ _
    · rw [← quot_eq_fq hK hM h]; exact quot_zero_above hK hM h _ (by omega)
  · intro H
    -- vanishing of the formal quotient beyond `N - K`
    have hvan : ∀ n : ℕ, N < n + K → fq K hK M lo n = 0 := by
      intro n
      induction n using Nat.strong_induction_on with
      | _ n ih =>
        intro hn
        by_cases hlt : n < N + K
        · exact (H n hlt).2 hn
        · rw [fq_eq, if_pos (by omega), ih (n - K) (by omega) (by omega)]
          have h1 : M (lo + n) = 0 := by
            by_contra h0; have := (hM _ h0).2; omega
          have h2 : M (lo + n - 1) = 0 := by
            by_contra h0; have := (hM _ h0).2; omega
          simp [h1, h2]
    let Q : Mult := ∑ n ∈ (range N).filter (fun n => n + K ≤ N), Finsupp.single (lo + n) (fq K hK M lo n)
    have hQ : ∀ j, Q j = if lo ≤ j ∧ (j - lo).toNat + K ≤ N then fq K hK M lo (j - lo).toNat else 0 := by
      intro j
      simp only [Q, Finsupp.finsetSum_apply, Finsupp.single_apply]
      split_ifs with hj
      · rw [sum_eq_single (j - lo).toNat]
        · rw [if_pos (by omega)]
        · intro b _ hb; rw [if_neg (by omega)]
        · intro hb; exfalso; apply hb; simp only [mem_filter, mem_range]; omega
      · refine sum_eq_zero fun b hb => ?_
        simp only [mem_filter, mem_range] at hb
        rw [if_neg]; omega
    have hQn : ∀ n : ℕ, Q (lo + n) = fq K hK M lo n := by
      intro n; rw [hQ]
      have : (lo + n - lo).toNat = n := by omega
      split_ifs with h
      · rw [this]
      · rw [hvan n (by omega)]
    have hQlo : ∀ j, j < lo → Q j = 0 := by
      intro j hj; rw [hQ, if_neg (by omega)]
    refine ⟨Q, fun j => ?_, ?_⟩
    · rw [hQ]; split_ifs with h
      · exact (H _ (by omega)).1 h.2
      · exact le_refl 0
    · ext j
      by_cases hj : j < lo
      · rw [strMul_apply, sum_eq_zero (fun i _ => hQlo _ (by omega))]
        by_contra h0; exact absurd (hM j (Ne.symm h0)).1 (by omega)
      · obtain ⟨n, rfl⟩ : ∃ n : ℕ, j = lo + n := ⟨(j - lo).toNat, by omega⟩
        induction n with
        | zero =>
          simp only [Nat.cast_zero, add_zero]
          have key := strMul_sub_prev K Q lo
          have h0 : strMul K Q (lo - 1) = 0 := by
            rw [strMul_apply, sum_eq_zero (fun i _ => hQlo _ (by omega))]
          have hM1 : M (lo - 1) = 0 := by
            by_contra h0'; exact absurd (hM _ h0').1 (by omega)
          have hq := hQn 0
          rw [fq_eq, if_neg (by omega)] at hq
          simp only [Nat.cast_zero, add_zero] at hq key
          rw [hQlo (lo - K) (by omega), h0] at key
          linarith
        | succ n ih =>
          have ih' := ih (by omega)
          have key := strMul_sub_prev K Q (lo + (n + 1 : ℕ))
          have hq := hQn (n + 1)
          rw [fq_eq] at hq
          have e1 : lo + ((n + 1 : ℕ) : ℤ) - 1 = lo + n := by push_cast; ring
          rw [e1, ih'] at key
          rw [e1] at hq
          split_ifs at hq with hn
          · have e2 : lo + ((n + 1 : ℕ) : ℤ) - K = lo + ((n + 1 - K : ℕ) : ℤ) := by
              push_cast [hn]; ring
            rw [e2, hQn (n + 1 - K)] at key; linarith
          · rw [hQlo (lo + ((n + 1 : ℕ) : ℤ) - K) (by omega)] at key; linarith

/-! ### Starts of minimal strings -/

/-- Cast a multiset of starts (as `ℤ →₀ ℕ`) to a multiplicity function. -/
noncomputable def ofStarts (S : ℤ →₀ ℕ) : Mult := S.mapRange (fun n : ℕ => (n : ℤ)) (by simp)

/-- The multiplicity polynomial of the cuspidal support with starts `S`:
each start contributes `K` consecutive Tate twists. -/
noncomputable def expand (K : ℕ) (S : ℤ →₀ ℕ) : Mult := strMul K (ofStarts S)

theorem ofStarts_nonneg (S : ℤ →₀ ℕ) : Nonneg (ofStarts S) := by
  intro j; simp [ofStarts]

theorem ofStarts_injective : Function.Injective ofStarts := by
  intro S S' h; ext j
  have := congrArg (fun F : Mult => F j) h
  simpa [ofStarts] using this

theorem nonneg_iff_ofStarts (Q : Mult) : Nonneg Q ↔ ∃ S, ofStarts S = Q := by
  constructor
  · intro hQ
    refine ⟨Q.mapRange Int.toNat (by simp), ?_⟩
    ext j; simp [ofStarts, Int.toNat_of_nonneg (hQ j)]
  · rintro ⟨S, rfl⟩; exact ofStarts_nonneg S

/-- Theorem A, combinatorial core for one orbit: supports (multisets of
string starts) are in bijection with admissible multiplicity polynomials. -/
theorem expand_injective {K : ℕ} (hK : 0 < K) : Function.Injective (expand K) :=
  (strMul_injective hK).comp ofStarts_injective

theorem admissible_iff_expand (K : ℕ) (M : Mult) : Admissible K M ↔ ∃ S, expand K S = M := by
  constructor
  · rintro ⟨Q, hQ, h⟩
    obtain ⟨S, rfl⟩ := (nonneg_iff_ofStarts Q).mp hQ
    exact ⟨S, h⟩
  · rintro ⟨S, rfl⟩; exact ⟨_, ofStarts_nonneg S, rfl⟩

/-- The bijection, packaged. -/
noncomputable def startsEquiv {K : ℕ} (hK : 0 < K) : (ℤ →₀ ℕ) ≃ {M : Mult // Admissible K M} :=
  Equiv.ofBijective (fun S => ⟨expand K S, (admissible_iff_expand K _).mpr ⟨S, rfl⟩⟩)
    ⟨fun S S' h => expand_injective hK (congrArg Subtype.val h),
     fun ⟨M, hM⟩ => by
       obtain ⟨S, hS⟩ := (admissible_iff_expand K M).mp hM
       exact ⟨S, Subtype.ext hS⟩⟩

/-- Starts multisets as Mathlib multisets. -/
noncomputable def startsMultisetEquiv {K : ℕ} (hK : 0 < K) :
    Multiset ℤ ≃ {M : Mult // Admissible K M} :=
  (Multiset.toFinsupp.toEquiv).trans (startsEquiv hK)

/-- A single start `s` contributes the string `s, s+1, …, s+K-1`. -/
theorem expand_single (K : ℕ) (s : ℤ) (j : ℤ) :
    expand K (Finsupp.single s 1) j = if s ≤ j ∧ j < s + K then 1 else 0 := by
  simp only [expand, strMul_apply, ofStarts, Finsupp.mapRange_single, Nat.cast_one,
    Finsupp.single_apply]
  split_ifs with h
  · rw [sum_eq_single (j - s).toNat]
    · rw [if_pos (by omega)]
    · intro b _ hb; rw [if_neg (by omega)]
    · intro hb; exfalso; exact hb (mem_range.mpr (by omega))
  · refine sum_eq_zero fun b hb => ?_
    have := mem_range.mp hb
    rw [if_neg (by omega)]

end InnerGL
