import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Logic.Equiv.Prod
import Mathlib.Tactic.Ring

/-! The positive-depth parameter count of Example 6 (§7) of
`research/reductive-reciprocity/jl-parity-criterion/jl-parity-criterion.tex`.

A parameter residue `t = x + j y` modulo `3ʳ` is modelled by two digit strings
`x, y : Fin r → Fin 3` (base three, least significant digit first). A profile at depth `d`
with label `a : Fin d → Fin 3` consists of the pairs with

* the first `d` digits of `x` equal to `a` (`x ≡ a mod 3^d`),
* the first `d` digits of `y` zero and digit `d` of `y` nonzero (`v₃(y) = d`).

For `d < r` there are exactly `3^(r-d) · 2 · 3^(r-d-1) = 6 · 9^(r-d-1)` such pairs, computed
through explicit equivalences. Distinct labels, and distinct depths, give disjoint fibres. For
`r ≤ d` the nonvanishing digit lies beyond the truncation and a fixed full profile leaves a
single truncated residue.

This counts parameter residues only; it makes no claim about orbits of matrix markings. -/

namespace ReductiveReciprocity.JLProfileCount

/-- Digit strings of length `r` in base three, least significant first. -/
abbrev Digits (r : ℕ) := Fin r → Fin 3

/-- The (truncated) profile condition at depth `d` with label `a`. For `r ≤ d` the last clause
is vacuous. -/
def Profile (r d : ℕ) (a : Fin d → Fin 3) (p : Digits r × Digits r) : Prop :=
  (∀ i : Fin r, ∀ h : i.val < d, p.1 i = a ⟨i.val, h⟩) ∧
    ((∀ i : Fin r, i.val < d → p.2 i = 0) ∧ ∀ i : Fin r, i.val = d → p.2 i ≠ 0)

instance (r d : ℕ) (a : Fin d → Fin 3) : DecidablePred (Profile r d a) := by
  unfold Profile; infer_instance

/-! ### Generic fibre counts. -/

section Generic

variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [Fintype α] [DecidableEq α]

/-- Functions with prescribed values on `S` correspond to functions on the complement. -/
def fixEquiv (S : ι → Prop) [DecidablePred S] (f : ∀ i, S i → α) :
    {x : ι → α // ∀ i (h : S i), x i = f i h} ≃ ({i // ¬ S i} → α) where
  toFun x j := x.1 j
  invFun g := ⟨fun i => if h : S i then f i h else g ⟨i, h⟩, fun i h => by simp [h]⟩
  left_inv x := by
    ext i
    by_cases h : S i
    · simp [h, x.2 i h]
    · simp [h]
  right_inv g := by
    funext j
    simp [j.2]

theorem card_fix (S : ι → Prop) [DecidablePred S] (f : ∀ i, S i → α) :
    Fintype.card {x : ι → α // ∀ i (h : S i), x i = f i h} =
      Fintype.card α ^ Fintype.card {i // ¬ S i} := by
  rw [Fintype.card_congr (fixEquiv S f), Fintype.card_fun]

/-- Functions with prescribed values on `S` and a value `≠ z` at a point `i₀ ∉ S`. -/
def fixNeEquiv (S : ι → Prop) [DecidablePred S] (f : ∀ i, S i → α) (i₀ : ι) (hi₀ : ¬ S i₀)
    (z : α) :
    {x : ι → α // (∀ i (h : S i), x i = f i h) ∧ x i₀ ≠ z} ≃
      {c : α // c ≠ z} × ({i // ¬ S i ∧ i ≠ i₀} → α) where
  toFun x := (⟨x.1 i₀, x.2.2⟩, fun j => x.1 j)
  invFun cg := ⟨fun i => if h : S i then f i h else if h' : i = i₀ then cg.1.1
      else cg.2 ⟨i, h, h'⟩, fun i h => by simp [h], by simp [hi₀, cg.1.2]⟩
  left_inv x := by
    ext i
    by_cases h : S i
    · simp [h, x.2.1 i h]
    · by_cases h' : i = i₀
      · subst h'; simp [h]
      · simp [h, h']
  right_inv cg := by
    obtain ⟨c, g⟩ := cg
    refine Prod.ext (Subtype.ext ?_) ?_
    · simp [hi₀]
    · funext j; simp [j.2.1, j.2.2]

theorem card_fixNe (S : ι → Prop) [DecidablePred S] (f : ∀ i, S i → α) (i₀ : ι)
    (hi₀ : ¬ S i₀) (z : α) :
    Fintype.card {x : ι → α // (∀ i (h : S i), x i = f i h) ∧ x i₀ ≠ z} =
      (Fintype.card α - 1) * Fintype.card α ^ Fintype.card {i // ¬ S i ∧ i ≠ i₀} := by
  rw [Fintype.card_congr (fixNeEquiv S f i₀ hi₀ z), Fintype.card_prod, Fintype.card_fun,
    Fintype.card_subtype_compl, Fintype.card_subtype_eq]

end Generic

/-! ### Index counts. -/

theorem card_val_ge (r e : ℕ) : Fintype.card {i : Fin r // e ≤ i.val} = r - e := by
  rw [← Fintype.card_fin (r - e)]
  exact Fintype.card_congr
    { toFun := fun i => ⟨i.1.val - e, by have := i.1.2; have := i.2; omega⟩
      invFun := fun j => ⟨⟨j.val + e, by have := j.2; omega⟩, by simp⟩
      left_inv := fun i => by
        have := i.2
        apply Subtype.ext; apply Fin.ext; simp; omega
      right_inv := fun j => by apply Fin.ext; simp }

theorem card_ge (r d : ℕ) : Fintype.card {i : Fin r // ¬ i.val < d} = r - d := by
  rw [← card_val_ge r d]
  exact Fintype.card_congr (Equiv.subtypeEquivRight fun i => not_lt)

theorem card_gt (r d : ℕ) (hdr : d < r) :
    Fintype.card {i : Fin r // ¬ i.val < d ∧ i ≠ ⟨d, hdr⟩} = r - d - 1 := by
  rw [Nat.sub_sub, ← card_val_ge r (d + 1)]
  refine Fintype.card_congr (Equiv.subtypeEquivRight fun i => ?_)
  rw [Ne, Fin.ext_iff]
  simp only
  omega

/-! ### The profile count. -/

/-- The `x`-digits of a profile. -/
theorem card_x (r d : ℕ) (a : Fin d → Fin 3) :
    Fintype.card {x : Digits r // ∀ i : Fin r, ∀ h : i.val < d, x i = a ⟨i.val, h⟩} =
      3 ^ (r - d) := by
  have := card_fix (α := Fin 3) (fun i : Fin r => i.val < d) (fun i h => a ⟨i.val, h⟩)
  rw [Fintype.card_fin, card_ge] at this
  convert this

/-- The `y`-digits of a profile with `d < r`: `2 · 3^(r-d-1)`. -/
theorem card_y (r d : ℕ) (hdr : d < r) :
    Fintype.card {y : Digits r // (∀ i : Fin r, i.val < d → y i = 0) ∧
      ∀ i : Fin r, i.val = d → y i ≠ 0} = 2 * 3 ^ (r - d - 1) := by
  have e : {y : Digits r // (∀ i : Fin r, i.val < d → y i = 0) ∧
      ∀ i : Fin r, i.val = d → y i ≠ 0} ≃
      {y : Digits r // (∀ i (_ : i.val < d), y i = (fun _ _ => 0) i ‹_›) ∧ y ⟨d, hdr⟩ ≠ 0} :=
    Equiv.subtypeEquivRight fun y => by
      refine and_congr Iff.rfl ⟨fun h => h _ rfl, fun h i hi => ?_⟩
      have : i = ⟨d, hdr⟩ := Fin.ext hi
      subst this; exact h
  have := card_fixNe (α := Fin 3) (fun i : Fin r => i.val < d) (fun _ _ => 0) ⟨d, hdr⟩
    (by simp) 0
  rw [Fintype.card_fin, card_gt r d hdr, show (3 : ℕ) - 1 = 2 from rfl] at this
  rw [Fintype.card_congr e]
  convert this

/-- **Profile count.** For `d < r`, a fixed profile at depth `d` has exactly
`6 · 9^(r-d-1)` parameter residues modulo `3ʳ`. -/
theorem profile_card (r d : ℕ) (hdr : d < r) (a : Fin d → Fin 3) :
    Fintype.card {p : Digits r × Digits r // Profile r d a p} = 6 * 9 ^ (r - d - 1) := by
  have e : {p : Digits r × Digits r // Profile r d a p} ≃
      {x : Digits r // ∀ i : Fin r, ∀ h : i.val < d, x i = a ⟨i.val, h⟩} ×
      {y : Digits r // (∀ i : Fin r, i.val < d → y i = 0) ∧
        ∀ i : Fin r, i.val = d → y i ≠ 0} :=
    Equiv.subtypeProdEquivProd (p := fun x : Digits r =>
      ∀ i : Fin r, ∀ h : i.val < d, x i = a ⟨i.val, h⟩)
      (q := fun y : Digits r => (∀ i : Fin r, i.val < d → y i = 0) ∧
        ∀ i : Fin r, i.val = d → y i ≠ 0)
  rw [Fintype.card_congr e, Fintype.card_prod, card_x, card_y r d hdr]
  obtain ⟨m, hm⟩ : ∃ m, r - d = m + 1 := ⟨r - d - 1, by omega⟩
  rw [hm, Nat.add_sub_cancel, show (9 : ℕ) = 3 ^ 2 by rfl, ← pow_mul]
  ring

/-- **Boundary `r ≤ d`.** The truncation of a fixed full profile is a single residue: the
first `r` digits of `x` are prescribed by the label and those of `y` are zero. -/
theorem profile_card_boundary (r d : ℕ) (hrd : r ≤ d) (a : Fin d → Fin 3) :
    Fintype.card {p : Digits r × Digits r // Profile r d a p} = 1 := by
  have e : {p : Digits r × Digits r // Profile r d a p} ≃
      {x : Digits r // ∀ i : Fin r, ∀ h : i.val < d, x i = a ⟨i.val, h⟩} ×
      {y : Digits r // (∀ i : Fin r, i.val < d → y i = 0) ∧
        ∀ i : Fin r, i.val = d → y i ≠ 0} :=
    Equiv.subtypeProdEquivProd (p := fun x : Digits r =>
      ∀ i : Fin r, ∀ h : i.val < d, x i = a ⟨i.val, h⟩)
      (q := fun y : Digits r => (∀ i : Fin r, i.val < d → y i = 0) ∧
        ∀ i : Fin r, i.val = d → y i ≠ 0)
  have e' : {y : Digits r // (∀ i : Fin r, i.val < d → y i = 0) ∧
      ∀ i : Fin r, i.val = d → y i ≠ 0} ≃
      {y : Digits r // ∀ i (_ : i.val < d), y i = (fun _ _ => 0) i ‹_›} :=
    Equiv.subtypeEquivRight fun y =>
      ⟨fun h => h.1, fun h => ⟨h, fun i hi => absurd hi (by have := i.2; omega)⟩⟩
  have hy : Fintype.card {y : Digits r // ∀ i (_ : i.val < d), y i = (fun _ _ => 0) i ‹_›}
      = 1 := by
    have := card_fix (α := Fin 3) (fun i : Fin r => i.val < d) (fun _ _ => 0)
    rw [Fintype.card_fin, card_ge, Nat.sub_eq_zero_of_le hrd] at this
    convert this
  rw [Fintype.card_congr e, Fintype.card_prod, card_x, Fintype.card_congr e', hy,
    Nat.sub_eq_zero_of_le hrd]
  rfl

/-- Distinct labels at the same depth have disjoint fibres. -/
theorem profile_disjoint_labels (r d : ℕ) (hdr : d ≤ r) (a a' : Fin d → Fin 3) (haa : a ≠ a')
    (p : Digits r × Digits r) (h : Profile r d a p) : ¬ Profile r d a' p := by
  intro h'
  apply haa
  funext j
  have hj : j.val < r := by omega
  rw [← h.1 ⟨j.val, hj⟩ j.2, h'.1 ⟨j.val, hj⟩ j.2]

/-- Profiles at distinct depths `d < d' < r` are disjoint (the valuation of `y` differs). -/
theorem profile_disjoint_depths (r d d' : ℕ) (hdd : d < d') (hdr : d' < r)
    (a : Fin d → Fin 3) (a' : Fin d' → Fin 3) (p : Digits r × Digits r)
    (h : Profile r d a p) : ¬ Profile r d' a' p := by
  intro h'
  exact h.2.2 ⟨d, by omega⟩ rfl (h'.2.1 ⟨d, by omega⟩ hdd)

end ReductiveReciprocity.JLProfileCount
