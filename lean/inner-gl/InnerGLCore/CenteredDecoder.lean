/-
Arbitrary centered-interval spectral decoder
(INNER-GL-FULL-CLOSURE.md §6 "decode-or-reject"; referee §3.5).

Exponents are integers `j`; the common center is `c2 / 2` with `c2 : ℤ`
(integral or half-integral center).  A unitary compatible discrete block of
length `L` is the interval of exponents `c2/2 - (L-1)/2, …, c2/2 + (L-1)/2`;
its endpoints are integers exactly when `c2 - L + 1` is even (`Good`).

Verified here:
* `decomp_eq_dec`  : the block multiplicities are recovered by the
  successive differences `M(rEnd L) - M(rEnd L + 1)`, hence `decomp_unique`;
* `accepts_iff`    : the closed-form decoder accepts exactly the vectors that
  have a centered decomposition with `K ∣ L` (decode-or-reject), and
  `rejects_iff` lists the three rejection reasons (asymmetry, a negative
  difference, a length not divisible by `K`);
* `decomp_strMul`  : a decoded datum is `B_K`-divisible with quotient the
  `L/K` starts spaced by `K` of each block (agreement with Theorem A);
* `decomp_shift`   : invariance under Tate twist (exponents and center move
  together).
Nothing here refers to automorphic representations.
-/
import InnerGLCore.StringDivision

namespace InnerGL

open Finset

/-- The interval `s, s+1, …, s+L-1` with multiplicity one. -/
noncomputable def interval (s : ℤ) (L : ℕ) : Mult := ∑ t ∈ range L, Finsupp.single (s + t) 1

theorem interval_apply (s : ℤ) (L : ℕ) (j : ℤ) :
    interval s L j = if s ≤ j ∧ j < s + L then 1 else 0 := by
  simp only [interval, Finsupp.finsetSum_apply, Finsupp.single_apply]
  split_ifs with h
  · rw [sum_eq_single (j - s).toNat]
    · rw [if_pos (by omega)]
    · intro b _ hb; rw [if_neg (by omega)]
    · intro hb; exfalso; exact hb (mem_range.mpr (by omega))
  · refine sum_eq_zero fun b hb => ?_
    have := mem_range.mp hb
    rw [if_neg (by omega)]

theorem shift_interval (a s : ℤ) (L : ℕ) : shift a (interval s L) = interval (s + a) L := by
  ext j; simp only [shift_apply, interval_apply]; congr 1; apply propext; omega

/-- A length is admissible for the center `c2/2`: positive, integral endpoints. -/
def Good (c2 : ℤ) (L : ℕ) : Prop := 0 < L ∧ (c2 - L + 1) % 2 = 0

instance (c2 : ℤ) (L : ℕ) : Decidable (Good c2 L) := by unfold Good; infer_instance

/-- Left endpoint `c2/2 - (L-1)/2`. -/
def lEnd (c2 : ℤ) (L : ℕ) : ℤ := (c2 - L + 1) / 2
/-- Right endpoint `c2/2 + (L-1)/2`. -/
def rEnd (c2 : ℤ) (L : ℕ) : ℤ := (c2 + L - 1) / 2

/-- The centered block of length `L`. -/
noncomputable def cblock (c2 : ℤ) (L : ℕ) : Mult := interval (lEnd c2 L) L

theorem cblock_apply {c2 : ℤ} {L : ℕ} (hL : Good c2 L) (j : ℤ) :
    cblock c2 L j = if |2 * j - c2| ≤ L - 1 then 1 else 0 := by
  obtain ⟨hL0, hpar⟩ := hL
  rw [cblock, interval_apply, lEnd]
  congr 1; apply propext
  rw [abs_le]; omega

theorem cblock_symm {c2 : ℤ} {L : ℕ} (hL : Good c2 L) (j : ℤ) :
    cblock c2 L (c2 - j) = cblock c2 L j := by
  rw [cblock_apply hL, cblock_apply hL]
  congr 1; apply propext
  rw [show 2 * (c2 - j) - c2 = -(2 * j - c2) by ring, abs_neg]

theorem shift_cblock (a c2 : ℤ) (L : ℕ) : shift a (cblock c2 L) = cblock (c2 + 2 * a) L := by
  rw [cblock, cblock, shift_interval, lEnd, lEnd]
  congr 1; omega

theorem good_shift (a c2 : ℤ) (L : ℕ) : Good (c2 + 2 * a) L ↔ Good c2 L := by
  unfold Good; omega

/-- A centered decomposition: multiplicities `n L` of blocks of length `L`,
all of admissible length divisible by the minimal length `K`. -/
def CDecomp (K : ℕ) (c2 : ℤ) (M : Mult) (n : ℕ →₀ ℕ) : Prop :=
  (∀ L ∈ n.support, Good c2 L ∧ K ∣ L) ∧ M = n.sum fun L m => (m : ℤ) • cblock c2 L

theorem decomp_apply {K : ℕ} {c2 : ℤ} {M : Mult} {n : ℕ →₀ ℕ} (h : CDecomp K c2 M n) (j : ℤ) :
    M j = ∑ L ∈ n.support, if |2 * j - c2| ≤ L - 1 then (n L : ℤ) else 0 := by
  rw [h.2, Finsupp.sum, Finsupp.finsetSum_apply]
  refine sum_congr rfl fun L hL => ?_
  rw [Finsupp.smul_apply, cblock_apply (h.1 L hL).1, smul_eq_mul]
  split_ifs <;> simp

/-- Closed-form decoder: successive differences at the right endpoints. -/
def dec (c2 : ℤ) (M : ℤ → ℤ) (L : ℕ) : ℤ :=
  if Good c2 L then M (rEnd c2 L) - M (rEnd c2 L + 1) else 0

/-- Block multiplicities are the successive differences (§6). -/
theorem decomp_eq_dec {K : ℕ} {c2 : ℤ} {M : Mult} {n : ℕ →₀ ℕ} (h : CDecomp K c2 M n) (L : ℕ) :
    (n L : ℤ) = dec c2 M L := by
  unfold dec
  split_ifs with hL
  · obtain ⟨hL0, hpar⟩ := hL
    rw [decomp_apply h, decomp_apply h, ← sum_sub_distrib]
    have e1 : |2 * rEnd c2 L - c2| = L - 1 := by
      rw [rEnd, abs_of_nonneg (by omega)]; omega
    have e2 : |2 * (rEnd c2 L + 1) - c2| = L + 1 := by
      rw [rEnd, abs_of_nonneg (by omega)]; omega
    simp_rw [e1, e2]
    by_cases hmem : L ∈ n.support
    · rw [sum_eq_single L]
      · simp
      · intro L' hL' hne
        have hg := (h.1 L' hL').1
        unfold Good at hg
        split_ifs <;> first | omega | simp
      · intro hn; exact absurd hmem hn
    · rw [Finsupp.notMem_support_iff.mp hmem]
      refine (sum_eq_zero fun L' hL' => ?_).symm
      have hg := (h.1 L' hL').1
      unfold Good at hg
      have hne : L' ≠ L := fun e => hmem (e ▸ hL')
      split_ifs <;> first | omega | simp
  · by_contra hn
    have hmem : L ∈ n.support := Finsupp.mem_support_iff.mpr (by exact_mod_cast fun e => hn (by simp [e]))
    exact hL (h.1 L hmem).1

theorem decomp_unique {K : ℕ} {c2 : ℤ} {M : Mult} {n n' : ℕ →₀ ℕ}
    (h : CDecomp K c2 M n) (h' : CDecomp K c2 M n') : n = n' := by
  ext L
  have := (decomp_eq_dec h L).trans (decomp_eq_dec h' L).symm
  exact_mod_cast this

/-- The acceptance test of the decoder. -/
def Accepts (K : ℕ) (c2 : ℤ) (M : Mult) : Prop :=
  (∀ j, M j = M (c2 - j)) ∧ (∀ L, 0 ≤ dec c2 M L) ∧ (∀ L, dec c2 M L ≠ 0 → K ∣ L)

theorem decomp_symm {K : ℕ} {c2 : ℤ} {M : Mult} {n : ℕ →₀ ℕ} (h : CDecomp K c2 M n) (j : ℤ) :
    M j = M (c2 - j) := by
  rw [h.2, Finsupp.sum, Finsupp.finsetSum_apply, Finsupp.finsetSum_apply]
  refine sum_congr rfl fun L hL => ?_
  simp only [Finsupp.smul_apply, cblock_symm (h.1 L hL).1]

private theorem dec_ne_zero_bound {c2 : ℤ} {M : Mult} {L : ℕ} (h : dec c2 M L ≠ 0) :
    L ∈ M.support.image (fun j => (2 * j - c2 + 1).toNat) ∪
      M.support.image (fun j => (2 * j - c2 - 1).toNat) := by
  unfold dec at h
  split_ifs at h with hL
  · obtain ⟨hL0, hpar⟩ := hL
    by_cases h1 : M (rEnd c2 L) = 0
    · have h2 : M (rEnd c2 L + 1) ≠ 0 := by intro h2; apply h; rw [h1, h2]; simp
      refine mem_union_right _ (mem_image.mpr ⟨rEnd c2 L + 1, Finsupp.mem_support_iff.mpr h2, ?_⟩)
      rw [rEnd]; omega
    · refine mem_union_left _ (mem_image.mpr ⟨rEnd c2 L, Finsupp.mem_support_iff.mpr h1, ?_⟩)
      rw [rEnd]; omega
  · exact absurd rfl h

/-- The decoded multiplicities as a finitely supported function. -/
noncomputable def decoded (c2 : ℤ) (M : Mult) : ℕ →₀ ℕ :=
  Finsupp.onFinset (M.support.image (fun j => (2 * j - c2 + 1).toNat) ∪
      M.support.image (fun j => (2 * j - c2 - 1).toNat))
    (fun L => (dec c2 M L).toNat)
    (fun L hL => dec_ne_zero_bound (fun h => hL (by simp [h])))

theorem decoded_apply (c2 : ℤ) (M : Mult) (L : ℕ) : decoded c2 M L = (dec c2 M L).toNat := rfl

/-- Decode-or-reject: the decoder accepts exactly when a centered
decomposition exists, and then the decomposition is the decoded one. -/
theorem accepts_iff (K : ℕ) (c2 : ℤ) (M : Mult) :
    Accepts K c2 M ↔ ∃ n, CDecomp K c2 M n := by
  constructor
  · rintro ⟨hsym, hnn, hdiv⟩
    refine ⟨decoded c2 M, fun L hL => ?_, ?_⟩
    · have hd : dec c2 M L ≠ 0 := by
        intro h0; apply Finsupp.mem_support_iff.mp hL; simp [decoded_apply, h0]
      refine ⟨?_, hdiv L hd⟩
      by_contra hg; apply hd; simp [dec, hg]
    -- bound on all relevant lengths and distances
    set B : ℕ := M.support.sup (fun j => (2 * j - c2 + 3).toNat)
    have hMB : ∀ j, M j ≠ 0 → 2 * j - c2 + 3 ≤ B := by
      intro j hj
      have := Finset.le_sup (f := fun j => (2 * j - c2 + 3).toNat) (Finsupp.mem_support_iff.mpr hj)
      omega
    have hdecB : ∀ L, dec c2 M L ≠ 0 → L < B := by
      intro L hL
      have hL0 : 0 < L := by
        by_contra h0; apply hL; unfold dec; rw [if_neg (by unfold Good; omega)]
      rcases mem_union.mp (dec_ne_zero_bound hL) with h | h <;>
      · obtain ⟨j, hj, rfl⟩ := mem_image.mp h
        have := hMB j (Finsupp.mem_support_iff.mp hj); omega
    have hsub : (decoded c2 M).support ⊆ range B := by
      intro L hL
      have hd : dec c2 M L ≠ 0 := by
        intro h0; apply Finsupp.mem_support_iff.mp hL; simp [decoded_apply, h0]
      exact mem_range.mpr (hdecB L hd)
    -- tail sums
    let Tl : ℤ → ℤ := fun f => ∑ L ∈ range B, if f + 1 ≤ (L : ℤ) then dec c2 M L else 0
    have hRHS : ∀ j, ((decoded c2 M).sum fun L m => (m : ℤ) • cblock c2 L) j = Tl |2 * j - c2| := by
      intro j
      rw [Finsupp.sum_of_support_subset _ hsub _ (by intros; simp), Finsupp.finsetSum_apply]
      refine sum_congr rfl fun L _ => ?_
      rw [Finsupp.smul_apply, decoded_apply, smul_eq_mul]
      by_cases hg : Good c2 L
      · rw [cblock_apply hg, Int.toNat_of_nonneg (hnn L)]
        split_ifs <;> first | omega | simp
      · simp [dec, hg]
    have hpos : ∀ k : ℕ, ∀ j, 0 ≤ 2 * j - c2 → (B : ℤ) ≤ 2 * j - c2 + 2 * k → M j = Tl (2 * j - c2) := by
      intro k
      induction k with
      | zero =>
        intro j hj hB
        have hM : M j = 0 := by by_contra h0; have := hMB j h0; omega
        rw [hM]; refine (sum_eq_zero fun L hL => ?_).symm
        have := mem_range.mp hL; rw [if_neg (by omega)]
      | succ k ih =>
        intro j hj hB
        have h1 := ih (j + 1) (by omega) (by push_cast at hB ⊢; omega)
        have hdiff : Tl (2 * j - c2) - Tl (2 * (j + 1) - c2) = dec c2 M (2 * j - c2 + 1).toNat := by
          simp only [Tl, ← sum_sub_distrib]
          have hgood : Good c2 (2 * j - c2 + 1).toNat := by unfold Good; omega
          have hr : rEnd c2 (2 * j - c2 + 1).toNat = j := by rw [rEnd]; omega
          by_cases hlt : (2 * j - c2 + 1).toNat < B
          · rw [sum_eq_single (2 * j - c2 + 1).toNat]
            · rw [if_pos (by omega), if_neg (by omega)]; ring
            · intro L _ hne
              by_cases hL2 : (L : ℤ) = 2 * j - c2 + 2
              · have : ¬ Good c2 L := by unfold Good; omega
                simp [dec, this]
              · split_ifs <;> first | omega | simp
            · intro h; exact absurd (mem_range.mpr hlt) h
          · have h0 : dec c2 M (2 * j - c2 + 1).toNat = 0 := by
              by_contra h0; exact hlt (hdecB _ h0)
            rw [h0]; refine sum_eq_zero fun L hL => ?_
            have hLB := mem_range.mp hL
            by_cases hL2 : (L : ℤ) = 2 * j - c2 + 2
            · have : ¬ Good c2 L := by unfold Good; omega
              simp [dec, this]
            · split_ifs <;> first | omega | simp
        have hdec : dec c2 M (2 * j - c2 + 1).toNat = M j - M (j + 1) := by
          have hgood : Good c2 (2 * j - c2 + 1).toNat := by unfold Good; omega
          have hr : rEnd c2 (2 * j - c2 + 1).toNat = j := by rw [rEnd]; omega
          simp [dec, hgood, hr]
        linarith
    ext j
    rw [hRHS]
    by_cases hj : 0 ≤ 2 * j - c2
    · rw [abs_of_nonneg hj]; exact hpos B j hj (by omega)
    · rw [hsym j, abs_of_neg (by omega)]
      have := hpos B (c2 - j) (by omega) (by omega)
      rw [this]; congr 1; ring
  · rintro ⟨n, h⟩
    refine ⟨decomp_symm h, fun L => ?_, fun L hL => ?_⟩
    · rw [← decomp_eq_dec h]; positivity
    · rw [← decomp_eq_dec h] at hL
      have hmem : L ∈ n.support := Finsupp.mem_support_iff.mpr (by exact_mod_cast hL)
      exact (h.1 L hmem).2

/-- The three rejection reasons of the decoder. -/
theorem rejects_iff (K : ℕ) (c2 : ℤ) (M : Mult) :
    (¬ ∃ n, CDecomp K c2 M n) ↔
      (∃ j, M j ≠ M (c2 - j)) ∨ (∃ L, dec c2 M L < 0) ∨ (∃ L, dec c2 M L ≠ 0 ∧ ¬ K ∣ L) := by
  rw [← accepts_iff, Accepts]
  simp only [not_and_or, not_forall, not_le, ne_eq, exists_prop]

/-- An accepted vector decodes to `decoded`. -/
theorem decomp_decoded {K : ℕ} {c2 : ℤ} {M : Mult} {n : ℕ →₀ ℕ} (h : CDecomp K c2 M n) :
    n = decoded c2 M := by
  ext L; rw [decoded_apply, ← decomp_eq_dec h]; simp

/-! ### Agreement with Theorem A -/

/-- `m` starts spaced by `K` from `s`. -/
noncomputable def spaced (K : ℕ) (s : ℤ) (m : ℕ) : Mult :=
  ∑ i ∈ range m, Finsupp.single (s + i * K) 1

theorem strMul_single (K : ℕ) (a : ℤ) : strMul K (Finsupp.single a 1) = interval a K := by
  ext j; rw [strMul_apply, interval_apply]
  simp only [Finsupp.single_apply]
  split_ifs with h
  · rw [sum_eq_single (j - a).toNat]
    · rw [if_pos (by omega)]
    · intro b _ hb; rw [if_neg (by omega)]
    · intro hb; exfalso; exact hb (mem_range.mpr (by omega))
  · refine sum_eq_zero fun b hb => ?_
    have := mem_range.mp hb
    rw [if_neg (by omega)]

theorem interval_add (s : ℤ) (a b : ℕ) : interval s (a + b) = interval s a + interval (s + a) b := by
  ext j; simp only [Finsupp.add_apply, interval_apply]; push_cast
  split_ifs <;> omega

/-- A length-`mK` interval is `m` consecutive minimal strings. -/
theorem strMul_spaced (K : ℕ) (s : ℤ) (m : ℕ) : strMul K (spaced K s m) = interval s (m * K) := by
  induction m with
  | zero => ext j; simp [spaced, strMul_apply, interval]
  | succ m ih =>
    rw [spaced, sum_range_succ, ← spaced, strMul_add, ih, strMul_single, Nat.succ_mul,
      interval_add]
    push_cast; rfl

theorem spaced_nonneg (K : ℕ) (s : ℤ) (m : ℕ) : Nonneg (spaced K s m) := by
  intro j; simp only [spaced, Finsupp.finsetSum_apply]
  exact sum_nonneg fun i _ => by simp [Finsupp.single_apply]; split_ifs <;> simp

/-- The minimal-string quotient of a decoded datum. -/
noncomputable def decQuot (K : ℕ) (c2 : ℤ) (n : ℕ →₀ ℕ) : Mult :=
  n.sum fun L m => (m : ℤ) • spaced K (lEnd c2 L) (L / K)

theorem decomp_strMul {K : ℕ} {c2 : ℤ} {M : Mult} {n : ℕ →₀ ℕ} (h : CDecomp K c2 M n) :
    strMul K (decQuot K c2 n) = M := by
  rw [h.2, decQuot, Finsupp.sum, Finsupp.sum]
  rw [show strMul K (∑ L ∈ n.support, (n L : ℤ) • spaced K (lEnd c2 L) (L / K)) =
      ∑ L ∈ n.support, (n L : ℤ) • strMul K (spaced K (lEnd c2 L) (L / K)) by
    ext j; simp [strMul_apply, Finsupp.finsetSum_apply, Finset.mul_sum]
    exact Finset.sum_comm]
  refine sum_congr rfl fun L hL => ?_
  rw [strMul_spaced, Nat.div_mul_cancel (h.1 L hL).2, cblock]

theorem decQuot_nonneg (K : ℕ) (c2 : ℤ) (n : ℕ →₀ ℕ) : Nonneg (decQuot K c2 n) := by
  intro j
  simp only [decQuot, Finsupp.sum, Finsupp.finsetSum_apply, Finsupp.smul_apply, smul_eq_mul]
  exact sum_nonneg fun L _ => mul_nonneg (by positivity) (spaced_nonneg _ _ _ j)

/-- Every decoded datum passes the minimal-string test (1), and its quotient
is the union of the starts of its blocks (Theorem A agreement). -/
theorem decomp_admissible {K : ℕ} {c2 : ℤ} {M : Mult} {n : ℕ →₀ ℕ} (h : CDecomp K c2 M n) :
    Admissible K M :=
  ⟨decQuot K c2 n, decQuot_nonneg K c2 n, decomp_strMul h⟩

theorem decomp_quotient_eq {K : ℕ} (hK : 0 < K) {c2 : ℤ} {M Q : Mult} {n : ℕ →₀ ℕ}
    (h : CDecomp K c2 M n) (hQ : strMul K Q = M) : Q = decQuot K c2 n :=
  quotient_unique hK hQ (decomp_strMul h)

/-! ### Discrete criterion (§6, Badulescu–Renard 18.1/18.2 shape) -/

/-- The single-block datum `T^s B_{hK}`: one discrete string of length `hK`. -/
theorem discrete_quotient {K : ℕ} (hK : 0 < K) (s : ℤ) (h : ℕ) {Q : Mult}
    (hQ : strMul K Q = interval s (h * K)) : Q = spaced K s h :=
  quotient_unique hK hQ (strMul_spaced K s h)

/-! ### Tate invariance -/

theorem dec_shift (a c2 : ℤ) (M : Mult) (L : ℕ) :
    dec (c2 + 2 * a) (shift a M) L = dec c2 M L := by
  by_cases hL : Good c2 L
  · have hL' : Good (c2 + 2 * a) L := (good_shift a c2 L).mpr hL
    simp only [dec, if_pos hL, if_pos hL', shift_apply, rEnd]
    obtain ⟨_, hpar⟩ := hL
    have e1 : (c2 + 2 * a + L - 1) / 2 - a = (c2 + L - 1) / 2 := by omega
    have e2 : (c2 + 2 * a + L - 1) / 2 + 1 - a = (c2 + L - 1) / 2 + 1 := by omega
    rw [e1, e2]
  · have hL' : ¬ Good (c2 + 2 * a) L := fun h => hL ((good_shift a c2 L).mp h)
    simp only [dec, if_neg hL, if_neg hL']

theorem decomp_shift (K : ℕ) (a c2 : ℤ) (M : Mult) (n : ℕ →₀ ℕ) :
    CDecomp K (c2 + 2 * a) (shift a M) n ↔ CDecomp K c2 M n := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun L hL => ⟨(good_shift a c2 L).mp (h1 L hL).1, (h1 L hL).2⟩, ?_⟩
    have : M = shift (-a) (shift a M) := by rw [shift_shift]; simp
    rw [this, h2]; ext j
    simp only [Finsupp.sum, Finsupp.finsetSum_apply, Finsupp.smul_apply, shift_apply]
    refine sum_congr rfl fun L hL => ?_
    rw [← shift_cblock]; simp
  · rintro ⟨h1, h2⟩
    refine ⟨fun L hL => ⟨(good_shift a c2 L).mpr (h1 L hL).1, (h1 L hL).2⟩, ?_⟩
    rw [h2]; ext j
    simp only [Finsupp.sum, Finsupp.finsetSum_apply, Finsupp.smul_apply, shift_apply]
    refine sum_congr rfl fun L hL => ?_
    rw [← shift_cblock]; simp

theorem accepts_shift (K : ℕ) (a c2 : ℤ) (M : Mult) :
    Accepts K (c2 + 2 * a) (shift a M) ↔ Accepts K c2 M := by
  rw [accepts_iff, accepts_iff]
  exact exists_congr fun n => decomp_shift K a c2 M n

end InnerGL
