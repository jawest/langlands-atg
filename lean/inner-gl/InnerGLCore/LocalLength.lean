/-
The minimal compatible length `K(A, D)` (INNER-GL-FULL-CLOSURE.md §2 and
inner-gl-speh.md §1), as a pure arithmetic rule on the indecomposable blocks
`τ ⊠ S_b` (dimension `p = dim τ`, length `b`) of each local seed parameter.

Representation-theoretic input taken as the *definition* of compatibility
(not proved here):
* [BR10, Prop. 15.3] `u(St(τ,b), k)` is compatible with `D_v` of index `dv`
  iff `dv ∣ p b` or `dv ∣ k p`;
* [BR10, Prop. 15.1] a product is compatible iff every factor is;
* [BR10, Prop. 15.4] at `ℝ/ℍ` (index 2, blocks with `b = 1`, `p ∈ {1,2}`)
  `k = 2` iff a character occurs: recovered by `real_char`/`real_two`.

Verified here: the per-block minimal length, the lcm rule and its
minimality, and the integrality of the inner rank `K·dim U / d` given the
Albert–Brauer–Hasse–Noether identity `d = lcm dv` as a hypothesis.
-/
import Mathlib

namespace InnerGL

/-- An indecomposable block `τ ⊠ S_b`: `p = dim τ`, `b` its length. -/
structure Block where
  p : ℕ
  b : ℕ
deriving DecidableEq, Repr

/-- [BR10, Prop. 15.3] compatibility of the length-`k` Speh block on `τ ⊠ S_b`. -/
def Compatible (dv : ℕ) (B : Block) (k : ℕ) : Prop := dv ∣ B.p * B.b ∨ dv ∣ k * B.p

/-- Minimal compatible length of a single block. -/
def blockLen (dv : ℕ) (B : Block) : ℕ := if dv ∣ B.p * B.b then 1 else dv / Nat.gcd dv B.p

theorem dvd_mul_iff_div_gcd_dvd {dv p k : ℕ} (hdv : 0 < dv) :
    dv ∣ k * p ↔ dv / Nat.gcd dv p ∣ k := by
  have hg : 0 < Nat.gcd dv p := Nat.gcd_pos_of_pos_left _ hdv
  obtain ⟨g, a, c, hg0, hac, ha, hc⟩ := Nat.exists_coprime' hg
  have hgcd : Nat.gcd dv p = g := by
    rw [ha, hc, Nat.gcd_mul_right, hac.gcd_eq_one, one_mul]
  have h1 : dv / Nat.gcd dv p = a := by
    rw [hgcd, ha]; exact Nat.mul_div_cancel _ hg0
  rw [h1, ha, hc, ← mul_assoc, Nat.mul_dvd_mul_iff_right hg0]
  exact hac.dvd_mul_right

theorem compatible_iff {dv : ℕ} (hdv : 0 < dv) (B : Block) (k : ℕ) :
    Compatible dv B k ↔ blockLen dv B ∣ k := by
  unfold Compatible blockLen
  split_ifs with h
  · simp [h]
  · simp only [h, false_or]; exact dvd_mul_iff_div_gcd_dvd hdv

theorem blockLen_pos {dv : ℕ} (hdv : 0 < dv) (B : Block) : 0 < blockLen dv B := by
  unfold blockLen; split_ifs
  · exact one_pos
  · exact Nat.div_pos (Nat.gcd_le_left _ hdv) (Nat.gcd_pos_of_pos_left _ hdv)

/-- Local minimal length: lcm over the blocks ([BR10, Prop. 15.1]). -/
def localLen (dv : ℕ) (bs : List Block) : ℕ := bs.foldr (fun B acc => Nat.lcm (blockLen dv B) acc) 1

theorem compatible_all_iff {dv : ℕ} (hdv : 0 < dv) (bs : List Block) (k : ℕ) :
    (∀ B ∈ bs, Compatible dv B k) ↔ localLen dv bs ∣ k := by
  induction bs with
  | nil => simp [localLen]
  | cons B bs ih =>
    simp only [List.mem_cons, forall_eq_or_imp, localLen, List.foldr_cons]
    rw [Nat.lcm_dvd_iff, compatible_iff hdv]; exact and_congr Iff.rfl ih

theorem localLen_pos {dv : ℕ} (hdv : 0 < dv) (bs : List Block) : 0 < localLen dv bs := by
  induction bs with
  | nil => simp [localLen]
  | cons B bs ih => exact Nat.lcm_pos (blockLen_pos hdv B) ih

/-- Dimension of a local parameter. -/
def dim (bs : List Block) : ℕ := (bs.map fun B => B.p * B.b).sum

theorem dvd_blockLen_mul {dv : ℕ} (hdv : 0 < dv) (B : Block) : dv ∣ blockLen dv B * (B.p * B.b) := by
  unfold blockLen; split_ifs with h
  · simpa using h
  · rw [← mul_assoc]
    exact Dvd.dvd.mul_right ((dvd_mul_iff_div_gcd_dvd (k := dv / Nat.gcd dv B.p) hdv).mpr dvd_rfl) _

theorem blockLen_dvd_localLen {dv : ℕ} {bs : List Block} {B : Block} (hB : B ∈ bs) :
    blockLen dv B ∣ localLen dv bs := by
  induction bs with
  | nil => simp at hB
  | cons B' bs ih =>
    simp only [localLen, List.foldr_cons]
    rcases List.mem_cons.mp hB with rfl | h
    · exact Nat.dvd_lcm_left _ _
    · exact (ih h).trans (Nat.dvd_lcm_right _ _)

theorem dvd_localLen_mul_dim {dv : ℕ} (hdv : 0 < dv) (bs : List Block) :
    dv ∣ localLen dv bs * dim bs := by
  unfold dim
  rw [← List.sum_map_mul_left]
  refine List.dvd_sum fun x hx => ?_
  obtain ⟨B, hB, rfl⟩ := List.mem_map.mp hx
  exact (dvd_blockLen_mul hdv B).trans (Nat.mul_dvd_mul_right (blockLen_dvd_localLen hB) _)

/-! ### Global minimal length -/

/-- A place's data: its local index and the blocks of the local seed parameter. -/
abbrev PlaceData := ℕ × List Block

/-- `K = lcm_v K_v`. -/
def globalLen (ps : List PlaceData) : ℕ := ps.foldr (fun v acc => Nat.lcm (localLen v.1 v.2) acc) 1

/-- Compatibility of the length-`k` string at every place ↔ `K ∣ k`. -/
theorem compatible_everywhere_iff (ps : List PlaceData) (hps : ∀ v ∈ ps, 0 < v.1) (k : ℕ) :
    (∀ v ∈ ps, ∀ B ∈ v.2, Compatible v.1 B k) ↔ globalLen ps ∣ k := by
  induction ps with
  | nil => simp [globalLen]
  | cons v ps ih =>
    simp only [List.mem_cons, forall_eq_or_imp, globalLen, List.foldr_cons] at hps ⊢
    rw [Nat.lcm_dvd_iff, compatible_all_iff hps.1]; exact and_congr Iff.rfl (ih hps.2)

theorem globalLen_pos (ps : List PlaceData) (hps : ∀ v ∈ ps, 0 < v.1) : 0 < globalLen ps := by
  induction ps with
  | nil => simp [globalLen]
  | cons v ps ih =>
    simp only [List.mem_cons, forall_eq_or_imp] at hps
    exact Nat.lcm_pos (localLen_pos hps.1 v.2) (ih hps.2)

/-- `K` is the *minimal* positive compatible length. -/
theorem globalLen_minimal (ps : List PlaceData) (hps : ∀ v ∈ ps, 0 < v.1) :
    (∀ v ∈ ps, ∀ B ∈ v.2, Compatible v.1 B (globalLen ps)) ∧
    ∀ k, 0 < k → (∀ v ∈ ps, ∀ B ∈ v.2, Compatible v.1 B k) → globalLen ps ≤ k := by
  refine ⟨(compatible_everywhere_iff ps hps _).mpr dvd_rfl, fun k hk h => ?_⟩
  exact Nat.le_of_dvd hk ((compatible_everywhere_iff ps hps k).mp h)

theorem localLen_dvd_globalLen {ps : List PlaceData} {v : PlaceData} (hv : v ∈ ps) :
    localLen v.1 v.2 ∣ globalLen ps := by
  induction ps with
  | nil => simp at hv
  | cons w ps ih =>
    simp only [globalLen, List.foldr_cons]
    rcases List.mem_cons.mp hv with rfl | h
    · exact Nat.dvd_lcm_left _ _
    · exact (ih h).trans (Nat.dvd_lcm_right _ _)

/-- Integrality of the inner rank `K · dim U / d` (§2), given that the global
index is the lcm of the local indices (Albert–Brauer–Hasse–Noether) and that
every local parameter has the seed dimension `n`. -/
theorem rank_integral (ps : List PlaceData) (hps : ∀ v ∈ ps, 0 < v.1) (d n : ℕ)
    (hd : d = ps.foldr (fun v acc => Nat.lcm v.1 acc) 1) (hdim : ∀ v ∈ ps, dim v.2 = n) :
    d ∣ globalLen ps * n := by
  subst hd
  induction ps with
  | nil => simp
  | cons v ps ih =>
    simp only [List.mem_cons, forall_eq_or_imp] at hps hdim
    simp only [List.foldr_cons]
    refine Nat.lcm_dvd ?_ ?_
    · have h1 := dvd_localLen_mul_dim hps.1 v.2
      rw [hdim.1] at h1
      exact h1.trans (Nat.mul_dvd_mul_right (localLen_dvd_globalLen (List.mem_cons_self ..)) _)
    · refine (ih hps.2 hdim.2).trans (Nat.mul_dvd_mul_right ?_ _)
      simp only [globalLen, List.foldr_cons]; exact Nat.dvd_lcm_right _ _

/-! ### Real quaternionic places ([BR10, Prop. 15.4]) -/

theorem real_char : blockLen 2 ⟨1, 1⟩ = 2 := by decide
theorem real_two : blockLen 2 ⟨2, 1⟩ = 1 := by decide

/-- Split places impose nothing. -/
theorem blockLen_split (B : Block) : blockLen 1 B = 1 := by simp [blockLen]

end InnerGL
