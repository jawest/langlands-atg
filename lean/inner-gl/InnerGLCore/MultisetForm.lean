/-
Theorem A in multiset form.  A semisimple parameter `R` is the multiset of
its irreducible constituents `U_o(j)`, recorded as pairs `(o, j)` (Tate orbit,
exponent relative to a chosen representative).  A cuspidal support is the
multiset of its string starts `(o, s)`; each start contributes the `K o`
consecutive twists `(o, s), …, (o, s + K o - 1)`.

Verified here:
* `count_expandP`, `slice_expandP` : the expansion is the string operator
  orbit by orbit;
* `expandP_injective` : the support is determined by `R`;
* `admissibleP_iff`   : `R` is an expansion iff every orbit passes (1);
* `admissibleP_twist` : invariance under change of all representatives.
-/
import InnerGLCore.StringDivision

namespace InnerGL

open Finset

variable {O : Type*} [DecidableEq O]

/-- Each start `(o, s)` contributes `K o` consecutive twists. -/
def expandP (K : O → ℕ) (P : Multiset (O × ℤ)) : Multiset (O × ℤ) :=
  P.bind fun p => (Multiset.range (K p.1)).map fun i : ℕ => (p.1, p.2 + (i : ℤ))

omit [DecidableEq O] in
theorem expandP_cons (K : O → ℕ) (p : O × ℤ) (P : Multiset (O × ℤ)) :
    expandP K (p ::ₘ P) =
      (Multiset.range (K p.1)).map (fun i : ℕ => (p.1, p.2 + (i : ℤ))) + expandP K P :=
  Multiset.cons_bind _ _ _

omit [DecidableEq O] in
/-- Dimension bookkeeping: a start on orbit `o` contributes `K o` constituents. -/
theorem sum_map_fst_expandP (K : O → ℕ) (f : O → ℕ) (P : Multiset (O × ℤ)) :
    ((expandP K P).map fun p => f p.1).sum = (P.map fun p => K p.1 * f p.1).sum := by
  induction P using Multiset.induction_on with
  | empty => simp [expandP]
  | cons p P ih =>
    rw [expandP_cons, Multiset.map_add, Multiset.sum_add, ih, Multiset.map_cons, Multiset.sum_cons,
      Multiset.map_map]
    simp [Function.comp_def, Multiset.map_const', Multiset.sum_replicate]

/-- The multiplicity function of `R` on the orbit `o`. -/
noncomputable def slice (R : Multiset (O × ℤ)) (o : O) : Mult :=
  Finsupp.onFinset ((R.toFinset.filter fun p => p.1 = o).image Prod.snd)
    (fun j => (R.count (o, j) : ℤ))
    (fun j hj => by
      have : (o, j) ∈ R := Multiset.count_ne_zero.mp (by exact_mod_cast hj)
      exact mem_image.mpr ⟨(o, j), mem_filter.mpr ⟨Multiset.mem_toFinset.mpr this, rfl⟩, rfl⟩)

@[simp] theorem slice_apply (R : Multiset (O × ℤ)) (o : O) (j : ℤ) :
    slice R o j = (R.count (o, j) : ℤ) := rfl

/-- The number of `i < K` with `(o, j) = (o', s + i)`. -/
private theorem card_filter_string (K : ℕ) (o o' : O) (s j : ℤ) :
    ((range K).filter fun i : ℕ => (o, j) = (o', s + i)).card =
      if o' = o ∧ s ≤ j ∧ j < s + K then 1 else 0 := by
  split_ifs with h
  · rw [Finset.card_eq_one]
    refine ⟨(j - s).toNat, ?_⟩
    ext i; simp only [mem_filter, mem_range, mem_singleton, Prod.mk.injEq]
    constructor
    · rintro ⟨_, _, h2⟩; omega
    · rintro rfl; exact ⟨by omega, h.1.symm, by omega⟩
  · rw [Finset.card_eq_zero]
    ext i; simp only [mem_filter, mem_range, Prod.mk.injEq, notMem_empty, iff_false, not_and]
    intro hi ho hj; exact h ⟨ho.symm, by omega, by omega⟩

private theorem count_string (K : O → ℕ) (p : O × ℤ) (o : O) (j : ℤ) :
    ((Multiset.range (K p.1)).map fun i : ℕ => (p.1, p.2 + (i : ℤ))).count (o, j) =
      ∑ i ∈ range (K o), if (o, j - i) = p then 1 else 0 := by
  obtain ⟨o', s⟩ := p
  rw [Multiset.count_map, sum_boole]
  have h1 : (Multiset.filter (fun i : ℕ => (o, j) = (o', s + (i : ℤ))) (Multiset.range (K o'))).card =
      ((range (K o')).filter fun i : ℕ => (o, j) = (o', s + i)).card := rfl
  rw [h1, card_filter_string]
  have h2 : ((range (K o)).filter fun i : ℕ => (o, j - i) = (o', s)) =
      ((range (K o)).filter fun i : ℕ => (o, j) = (o', s + i)) := by
    ext i; simp only [mem_filter, Prod.mk.injEq]; constructor <;> rintro ⟨h, h', h''⟩ <;> exact ⟨h, h', by omega⟩
  rw [h2, card_filter_string]
  by_cases ho : o' = o
  · subst ho; rfl
  · rw [if_neg (fun h => ho h.1), if_neg (fun h => ho h.1)]; simp

theorem slice_cons (a : O × ℤ) (P : Multiset (O × ℤ)) (o : O) :
    slice (a ::ₘ P) o = slice P o + if a.1 = o then Finsupp.single a.2 1 else 0 := by
  ext j
  obtain ⟨o', s⟩ := a
  simp only [slice_apply, Multiset.count_cons, Finsupp.add_apply, Prod.mk.injEq]
  by_cases ho : o' = o
  · subst ho; by_cases hj : j = s
    · subst hj; simp
    · simp [hj]
  · simp [ho, Ne.symm ho]

theorem slice_zero (o : O) : slice (0 : Multiset (O × ℤ)) o = 0 := by ext j; simp

/-- The starts `j, j+K, …, j+(h-1)K` of one discrete block, on its orbit. -/
theorem slice_spacedStarts (K : ℕ) (o : O) (j : ℤ) (h : ℕ) :
    slice ((Multiset.range h).map fun i : ℕ => (o, j + i * (K : ℤ))) o =
      ∑ i ∈ range h, Finsupp.single (j + i * K) 1 := by
  induction h with
  | zero => simp [slice_zero]
  | succ h ih =>
    rw [Multiset.range_succ, Multiset.map_cons, slice_cons, ih, sum_range_succ, if_pos rfl]

theorem slice_spacedStarts_ne (K : ℕ) {o o' : O} (hne : o' ≠ o) (j : ℤ) (h : ℕ) :
    slice ((Multiset.range h).map fun i : ℕ => (o, j + i * (K : ℤ))) o' = 0 := by
  induction h with
  | zero => simp [slice_zero]
  | succ h ih =>
    rw [Multiset.range_succ, Multiset.map_cons, slice_cons, ih, if_neg (Ne.symm hne), add_zero]

theorem count_expandP (K : O → ℕ) (P : Multiset (O × ℤ)) (o : O) (j : ℤ) :
    (expandP K P).count (o, j) = ∑ i ∈ range (K o), P.count (o, j - i) := by
  induction P using Multiset.induction_on with
  | empty => simp [expandP]
  | cons p P ih =>
    rw [expandP, Multiset.cons_bind, Multiset.count_add, ← expandP, ih, count_string]
    simp only [Multiset.count_cons, sum_add_distrib]
    ring

theorem slice_expandP (K : O → ℕ) (P : Multiset (O × ℤ)) (o : O) :
    slice (expandP K P) o = strMul (K o) (slice P o) := by
  ext j; rw [slice_apply, count_expandP, strMul_apply]; push_cast; simp

theorem multiset_ext_slice {R R' : Multiset (O × ℤ)} (h : ∀ o, slice R o = slice R' o) : R = R' := by
  ext ⟨o, j⟩
  have := congrArg (fun F : Mult => F j) (h o)
  simp only [slice_apply] at this
  exact_mod_cast this

/-- The cuspidal support is determined by the semisimple parameter. -/
theorem expandP_injective {K : O → ℕ} (hK : ∀ o, 0 < K o) : Function.Injective (expandP K) := by
  intro P P' h
  refine multiset_ext_slice fun o => strMul_injective (hK o) ?_
  rw [← slice_expandP, ← slice_expandP, h]

/-- Inner-support admissibility of a semisimple parameter, (1) on every orbit. -/
def AdmissibleP (K : O → ℕ) (R : Multiset (O × ℤ)) : Prop := ∀ o, Admissible (K o) (slice R o)

theorem slice_nonneg (R : Multiset (O × ℤ)) (o : O) : Nonneg (slice R o) := fun j => by simp

theorem admissibleP_iff (K : O → ℕ) (R : Multiset (O × ℤ)) :
    AdmissibleP K R ↔ ∃ P, expandP K P = R := by
  constructor
  · intro h
    choose Q hQ hQM using h
    -- orbits occurring in `R` and the starts of each
    let os := R.toFinset.image Prod.fst
    let F : (O × ℤ) →₀ ℕ := Finsupp.onFinset (os.biUnion fun o => (Q o).support.image fun j => (o, j))
      (fun p => if p.1 ∈ os then (Q p.1 p.2).toNat else 0) (fun p hp => by
        simp only [ne_eq, ite_eq_right_iff, not_forall] at hp
        obtain ⟨ho, hq⟩ := hp
        refine mem_biUnion.mpr ⟨p.1, ho, mem_image.mpr ⟨p.2, Finsupp.mem_support_iff.mpr ?_, rfl⟩⟩
        intro h0; rw [h0] at hq; simp at hq)
    refine ⟨Multiset.toFinsupp.symm F, multiset_ext_slice fun o => ?_⟩
    rw [slice_expandP]
    by_cases ho : o ∈ os
    · have hs : slice (Multiset.toFinsupp.symm F) o = Q o := by
        ext j
        rw [slice_apply, show (Multiset.toFinsupp.symm F).count (o, j) = F (o, j) from by
          rw [← Multiset.toFinsupp_apply, AddEquiv.apply_symm_apply]]
        simp only [F, Finsupp.onFinset_apply, if_pos ho]
        exact Int.toNat_of_nonneg (hQ o j)
      rw [hs, hQM]
    · have hR : slice R o = 0 := by
        ext j; simp only [slice_apply, Finsupp.coe_zero, Pi.zero_apply, Nat.cast_eq_zero,
          Multiset.count_eq_zero]
        intro hm; exact ho (mem_image.mpr ⟨(o, j), Multiset.mem_toFinset.mpr hm, rfl⟩)
      have hs : slice (Multiset.toFinsupp.symm F) o = 0 := by
        ext j
        rw [slice_apply, show (Multiset.toFinsupp.symm F).count (o, j) = F (o, j) from by
          rw [← Multiset.toFinsupp_apply, AddEquiv.apply_symm_apply]]
        simp [F, ho]
      rw [hs, hR]; ext j; simp [strMul_apply]
  · rintro ⟨P, rfl⟩ o
    exact ⟨slice P o, slice_nonneg P o, (slice_expandP K P o).symm⟩

/-- Changing every orbit representative (twisting coordinates by `t o`). -/
def retwist (t : O → ℤ) (R : Multiset (O × ℤ)) : Multiset (O × ℤ) := R.map fun p => (p.1, p.2 + t p.1)

theorem slice_retwist (t : O → ℤ) (R : Multiset (O × ℤ)) (o : O) :
    slice (retwist t R) o = shift (t o) (slice R o) := by
  have hinj : Function.Injective fun p : O × ℤ => (p.1, p.2 + t p.1) := by
    rintro ⟨a, b⟩ ⟨a', b'⟩ h
    simp only [Prod.mk.injEq] at h
    obtain ⟨rfl, h2⟩ := h
    simp only [Prod.mk.injEq, true_and]; omega
  ext j
  have e : (o, j) = (fun p : O × ℤ => (p.1, p.2 + t p.1)) (o, j - t o) := by simp
  rw [slice_apply, shift_apply, slice_apply, retwist, e, Multiset.count_map_eq_count' _ _ hinj]

theorem admissibleP_twist (K : O → ℕ) (t : O → ℤ) (R : Multiset (O × ℤ)) :
    AdmissibleP K (retwist t R) ↔ AdmissibleP K R := by
  refine forall_congr' fun o => ?_
  rw [slice_retwist, admissible_shift]

end InnerGL
