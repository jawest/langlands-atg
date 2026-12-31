/-
Executable deciders for the two finite tests, proved equivalent to the
mathematical specifications.  They are kernel-evaluable (`decide`), which is
what the regression file uses; no `native_decide` is used anywhere.

* `admissibleB K m` decides (1) for the window `m` read from exponent `lo`
  (`admissibleB_iff`);
* `decodeB K c2 lo m` decides the centered decode-or-reject test
  (`decodeB_iff`).
-/
import InnerGLCore.CenteredDecoder

namespace InnerGL

open Finset

/-- The multiplicity function of the window `m` starting at exponent `lo`. -/
def getM (lo : ℤ) (m : List ℤ) (j : ℤ) : ℤ :=
  if lo ≤ j ∧ j < lo + m.length then m.getD (j - lo).toNat 0 else 0

/-- The window as a finitely supported function. -/
noncomputable def ofList (lo : ℤ) (m : List ℤ) : Mult :=
  ∑ i ∈ range m.length, Finsupp.single (lo + i) (m.getD i 0)

theorem ofList_apply (lo : ℤ) (m : List ℤ) (j : ℤ) : ofList lo m j = getM lo m j := by
  simp only [ofList, getM, Finsupp.finsetSum_apply, Finsupp.single_apply]
  split_ifs with h
  · rw [sum_eq_single (j - lo).toNat]
    · rw [if_pos (by omega)]
    · intro b _ hb; rw [if_neg (by omega)]
    · intro hb; exfalso; exact hb (mem_range.mpr (by omega))
  · refine sum_eq_zero fun b hb => ?_
    have := mem_range.mp hb
    rw [if_neg (by omega)]

theorem ofList_suppIn (lo : ℤ) (m : List ℤ) : SuppIn (ofList lo m) lo m.length := by
  intro j hj; rw [ofList_apply, getM] at hj; split_ifs at hj with h
  · exact h
  · exact absurd rfl hj

/-! ### Division -/

/-- `fqList K m n = [q_{n-1}, …, q_0]`, the formal quotient by structural recursion. -/
def fqList (K : ℕ) (m : List ℤ) : ℕ → List ℤ
  | 0 => []
  | n + 1 =>
    let prev := fqList K m n
    ((if K ≤ n then prev.getD (K - 1) 0 else 0) + m.getD n 0 - (if n = 0 then 0 else m.getD (n - 1) 0))
      :: prev

theorem fqList_length (K : ℕ) (m : List ℤ) (n : ℕ) : (fqList K m n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [fqList, ih]

theorem getD_ofList_window (lo : ℤ) (m : List ℤ) (n : ℕ) :
    getM lo m (lo + n) = m.getD n 0 := by
  unfold getM
  split_ifs with h
  · congr 1; omega
  · rw [List.getD_eq_default]; push_cast at h; omega

theorem getM_below (lo : ℤ) (m : List ℤ) : getM lo m (lo - 1) = 0 := by
  unfold getM; rw [if_neg (by omega)]

theorem fqList_getD {K : ℕ} (hK : 0 < K) (lo : ℤ) (m : List ℤ) (n i : ℕ) (hi : i < n) :
    (fqList K m n).getD i 0 = fq K hK (getM lo m) lo (n - 1 - i) := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    rcases Nat.eq_zero_or_pos i with rfl | hi0
    · simp only [fqList, List.getD_cons_zero, Nat.sub_zero, add_tsub_cancel_right]
      rw [fq_eq]
      have e1 : getM lo m (lo + n) = m.getD n 0 := getD_ofList_window lo m n
      have e2 : getM lo m (lo + n - 1) = if n = 0 then 0 else m.getD (n - 1) 0 := by
        split_ifs with hn
        · subst hn; simpa using getM_below lo m
        · have := getD_ofList_window lo m (n - 1)
          rw [show lo + ((n - 1 : ℕ) : ℤ) = lo + n - 1 by omega] at this; exact this
      rw [e1, e2]
      congr 2
      split_ifs with hKn
      · rw [ih (K - 1) (by omega)]; congr 1; omega
      · rfl
    · obtain ⟨i', rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
      simp only [fqList, List.getD_cons_succ]
      rw [ih i' (by omega)]; congr 1; omega

/-- The formal quotient values `q_0, …, q_{n-1}`. -/
def qs (K : ℕ) (m : List ℤ) (n : ℕ) : List ℤ := (fqList K m n).reverse

theorem qs_getD {K : ℕ} (hK : 0 < K) (lo : ℤ) (m : List ℤ) (n k : ℕ) (hk : k < n) :
    (qs K m n).getD k 0 = fq K hK (getM lo m) lo k := by
  unfold qs
  rw [List.getD_eq_getElem _ _ (by simp [fqList_length]; omega), List.getElem_reverse,
    ← List.getD_eq_getElem _ 0 (by simp [fqList_length]; omega), fqList_getD hK lo m n _ (by
      simp [fqList_length]; omega)]
  congr 1; simp [fqList_length]; omega

/-- Executable decision of (1). -/
def admissibleB (K : ℕ) (m : List ℤ) : Bool :=
  let N := m.length
  let q := qs K m (N + K)
  (List.range (N + K)).all fun n =>
    if n + K ≤ N then decide (0 ≤ q.getD n 0) else decide (q.getD n 0 = 0)

theorem fq_getM_ofList {K : ℕ} (hK : 0 < K) (lo : ℤ) (m : List ℤ) :
    fq K hK (ofList lo m) lo = fq K hK (getM lo m) lo := by
  have : (⇑(ofList lo m) : ℤ → ℤ) = getM lo m := funext (ofList_apply lo m)
  rw [this]

theorem admissibleB_iff {K : ℕ} (hK : 0 < K) (lo : ℤ) (m : List ℤ) :
    admissibleB K m = true ↔ Admissible K (ofList lo m) := by
  rw [admissible_iff_fq hK (ofList lo m) lo m.length (ofList_suppIn lo m), fq_getM_ofList]
  simp only [admissibleB, List.all_eq_true, List.mem_range]
  refine forall_congr' fun n => ?_
  constructor
  · intro h hn
    have h' := h hn
    rw [qs_getD hK lo m _ n hn] at h'
    split_ifs at h' with hc
    · exact ⟨fun _ => of_decide_eq_true h', fun h2 => absurd hc (by omega)⟩
    · exact ⟨fun h2 => absurd h2 hc, fun _ => of_decide_eq_true h'⟩
  · intro h hn
    rw [qs_getD hK lo m _ n hn]
    split_ifs with hc
    · exact decide_eq_true ((h hn).1 hc)
    · exact decide_eq_true ((h hn).2 (by omega))

/-- The quotient as a list (exponents `lo, lo+1, …`). -/
def quotientList (K : ℕ) (m : List ℤ) : List ℤ := qs K m (m.length + 1 - K)

/-! ### Centered decoder -/

/-- Executable decode-or-reject test. -/
def decodeB (K : ℕ) (c2 lo : ℤ) (m : List ℤ) : Bool :=
  let N := m.length
  let B := (2 * (lo + N) - c2 + 3).toNat
  (List.range N).all (fun i => decide (getM lo m (lo + i) = getM lo m (c2 - (lo + i)))) &&
  (List.range B).all (fun L => decide (0 ≤ dec c2 (getM lo m) L) &&
    (decide (dec c2 (getM lo m) L = 0) || decide (K ∣ L)))

/-- The decoded block list `(L, multiplicity)`. -/
def decodeBlocks (c2 lo : ℤ) (m : List ℤ) : List (ℕ × ℕ) :=
  let B := (2 * (lo + m.length) - c2 + 3).toNat
  ((List.range B).map fun L => (L, (dec c2 (getM lo m) L).toNat)).filter (fun p => p.2 ≠ 0)

theorem dec_ofList (c2 lo : ℤ) (m : List ℤ) :
    dec c2 (ofList lo m) = dec c2 (getM lo m) := by
  have : (⇑(ofList lo m) : ℤ → ℤ) = getM lo m := funext (ofList_apply lo m)
  rw [this]

theorem dec_window_bound (c2 lo : ℤ) (m : List ℤ) (L : ℕ) (h : dec c2 (getM lo m) L ≠ 0) :
    L < (2 * (lo + m.length) - c2 + 3).toNat := by
  unfold dec at h
  split_ifs at h with hL
  · obtain ⟨hL0, _⟩ := hL
    by_contra hB
    have h1 : getM lo m (rEnd c2 L) = 0 := by unfold getM rEnd; rw [if_neg (by omega)]
    have h2 : getM lo m (rEnd c2 L + 1) = 0 := by unfold getM rEnd; rw [if_neg (by omega)]
    rw [h1, h2] at h; simp at h
  · exact absurd rfl h

theorem decodeB_iff (K : ℕ) (c2 lo : ℤ) (m : List ℤ) :
    decodeB K c2 lo m = true ↔ ∃ n, CDecomp K c2 (ofList lo m) n := by
  rw [← accepts_iff, Accepts, dec_ofList]
  simp only [decodeB, Bool.and_eq_true, List.all_eq_true, List.mem_range, decide_eq_true_eq,
    Bool.or_eq_true]
  constructor
  · rintro ⟨hsym, hdec⟩
    refine ⟨fun j => ?_, fun L => ?_, fun L hL => ?_⟩
    · rw [ofList_apply, ofList_apply]
      by_cases hj : lo ≤ j ∧ j < lo + m.length
      · have := hsym (j - lo).toNat (by omega)
        rwa [show lo + ((j - lo).toNat : ℤ) = j by omega] at this
      · by_cases hj' : lo ≤ c2 - j ∧ c2 - j < lo + m.length
        · have := hsym (c2 - j - lo).toNat (by omega)
          rw [show lo + ((c2 - j - lo).toNat : ℤ) = c2 - j by omega,
            show c2 - (c2 - j) = j by ring] at this
          exact this.symm
        · unfold getM; rw [if_neg hj, if_neg hj']
    · by_cases h0 : dec c2 (getM lo m) L = 0
      · rw [h0]
      · exact (hdec L (dec_window_bound c2 lo m L h0)).1
    · rcases (hdec L (dec_window_bound c2 lo m L hL)).2 with h | h
      · exact absurd h hL
      · exact h
  · rintro ⟨hsym, hnn, hdiv⟩
    refine ⟨fun i _ => ?_, fun L _ => ⟨hnn L, ?_⟩⟩
    · rw [← ofList_apply, ← ofList_apply]; exact hsym _
    · by_cases h0 : dec c2 (getM lo m) L = 0
      · exact Or.inl h0
      · exact Or.inr (hdiv L h0)

end InnerGL
