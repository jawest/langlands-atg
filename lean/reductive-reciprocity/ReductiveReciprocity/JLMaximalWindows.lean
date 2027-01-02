import ReductiveReciprocity.JLListRigidity
import Mathlib.Data.Fin.VecNotation

/-!
# Maximal window-closed list families

The linear classification of `INNER-SPEH-MAXIMAL-TOWERS.md`. This file does not
address arithmetic existence. Let `C` be a window-closed family over a field of
characteristic zero with `dim C_n = min(n, 3)`. Suppose every length-four
palindrome lies in `C_4` and `(0, 1, -1, 0)` does not. Then there is a unique `t`
with `C_n = L_n(t)` for every `n`, where `L_n(t)` is cut out by
`t (s_i - s_{i+3}) = s_{i+1} - s_{i+2}`. The length-four relation is derived, not
assumed. Reversal invariance of `C` is not needed.

Conversely each `L(t)` is such a family, and `dim L_n(t) = min(n, 3)` for every
`t`, including `t = 0`. The quadratic lists are `L(1/3)`. If both overlapping
windows of a list are palindromes, the list is two-periodic. A two-periodic
list in `L_n(t)` with `n ≥ 4` and `t ≠ -1` is constant.
-/

namespace ReductiveReciprocity.JLMaximal

open Module ReductiveReciprocity.JLLists

variable {E : Type*} [Field E]

/-- The window relation `t (s_0 - s_3) - (s_1 - s_2)`. -/
def rel (t : E) : (Fin 4 → E) →ₗ[E] E where
  toFun x := t * (x 0 - x 3) - (x 1 - x 2)
  map_add' := by intros; simp only [Pi.add_apply]; ring
  map_smul' := by intros; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem rel_apply (t : E) (x : Fin 4 → E) : rel t x = t * (x 0 - x 3) - (x 1 - x 2) := rfl

/-- The relation is nonzero for every `t`: the coefficient of `s_1` is `-1`. -/
theorem rel_ne_zero (t : E) : rel t ≠ 0 := by
  intro h
  have bad := DFunLike.congr_fun h (Pi.single (1 : Fin 4) (1 : E))
  simp [rel, Pi.single_apply] at bad

/-- `L_n(t)`: all lists satisfying (1) on every length-four window. -/
abbrev L (n : ℕ) (t : E) : Submodule E (Fin n → E) := solutions (rel t) n

theorem mem_L_iff {n : ℕ} {t : E} {x : Fin n → E} :
    x ∈ L n t ↔ ∀ (i : ℕ) (h : i + 4 ≤ n),
      t * (x ⟨i, by omega⟩ - x ⟨i + 3, by omega⟩) =
        x ⟨i + 1, by omega⟩ - x ⟨i + 2, by omega⟩ := by
  refine forall_congr' fun i => forall_congr' fun h => ?_
  change rel t (window x i h) = 0 ↔ _
  rw [rel_apply, sub_eq_zero]
  rfl

/-- **Dimension for every `t`, including `t = 0`.** -/
theorem finrank_L (n : ℕ) (t : E) : finrank E (L n t) = min n 3 :=
  finrank_solutions_eq (d := 3) _ (rel_ne_zero t) n

/-- The palindromes of length four, as the image of `E²`. -/
def pal : (Fin 2 → E) →ₗ[E] (Fin 4 → E) where
  toFun y := ![y 0, y 1, y 1, y 0]
  map_add' := by
    intro y z; funext i; fin_cases i <;> rfl
  map_smul' := by
    intro a y; funext i; fin_cases i <;> rfl

/-- The hypotheses of the classification. -/
structure Maximal (C : Family E) : Prop where
  dim : ∀ n, finrank E (C.space n) = min n 3
  palindromes : ∀ a b : E, ![a, b, b, a] ∈ C.space 4
  exclusion : ![0, 1, -1, 0] ∉ C.space 4

theorem Maximal.pal_mem {C : Family E} (hC : Maximal C) (y : Fin 2 → E) :
    pal y ∈ C.space 4 :=
  hC.palindromes (y 0) (y 1)

/-- Some nonzero antisymmetric vector `(a, b, -b, -a)` lies in `C_4`. -/
theorem Maximal.exists_antisymmetric {C : Family E} (hC : Maximal C) :
    ∃ a b : E, (a ≠ 0 ∨ b ≠ 0) ∧ ![a, b, -b, -a] ∈ C.space 4 := by
  have hnot : ¬ C.space 4 ≤ LinearMap.range (pal (E := E)) := by
    intro hle
    have h1 := Submodule.finrank_mono hle
    have h2 := LinearMap.finrank_range_le (pal (E := E))
    rw [hC.dim 4, finrank_pi, Fintype.card_fin] at *
    omega
  obtain ⟨x, hx, hxr⟩ := Set.not_subset.1 hnot
  refine ⟨x 0 - x 3, x 1 - x 2, ?_, ?_⟩
  · rw [← not_and_or]
    intro h
    apply hxr
    refine ⟨![x 0, x 1], ?_⟩
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact sub_eq_zero.1 h.2
    · exact sub_eq_zero.1 h.1
  · have hm : (2 : E) • x - pal ![x 0 + x 3, x 1 + x 2] ∈ C.space 4 :=
      Submodule.sub_mem _ (Submodule.smul_mem _ _ hx) (hC.pal_mem _)
    convert hm using 1
    funext i
    fin_cases i <;> simp [pal] <;> ring

/-- The antisymmetric generator has nonzero first entry, so it normalizes to
`(1, t, -t, -1)`. -/
theorem Maximal.exists_generator {C : Family E} (hC : Maximal C) :
    ∃ t : E, ![1, t, -t, -1] ∈ C.space 4 := by
  obtain ⟨a, b, hab, hm⟩ := hC.exists_antisymmetric
  by_cases ha : a = 0
  · have hb : b ≠ 0 := hab.resolve_left (not_not.2 ha)
    exfalso
    apply hC.exclusion
    convert Submodule.smul_mem _ b⁻¹ hm using 1
    funext i
    fin_cases i <;> simp [ha, hb]
  · refine ⟨b / a, ?_⟩
    convert Submodule.smul_mem _ a⁻¹ hm using 1
    funext i
    fin_cases i <;> simp [ha] <;> field_simp

variable [CharZero E]

/-- **The length-four relation.** `C_4 = L_4(t)` for the normalized generator. -/
theorem Maximal.space_four {C : Family E} (hC : Maximal C) {t : E}
    (ht : ![1, t, -t, -1] ∈ C.space 4) : C.space 4 = L 4 t := by
  symm
  have hle : L 4 t ≤ C.space 4 := by
    intro x hx
    have hrel : t * (x 0 - x 3) = x 1 - x 2 := (mem_L_iff.1 hx) 0 le_rfl
    have h2 : (2 : E) • x = pal ![x 0 + x 3, x 1 + x 2] + (x 0 - x 3) • ![1, t, -t, -1] := by
      funext i
      fin_cases i <;> simp [pal]
      · ring
      · linear_combination -hrel
      · linear_combination hrel
      · ring
    have hm : (2 : E) • x ∈ C.space 4 := by
      rw [h2]
      exact Submodule.add_mem _ (hC.pal_mem _) (Submodule.smul_mem _ _ ht)
    have := Submodule.smul_mem _ (2 : E)⁻¹ hm
    rwa [smul_smul, inv_mul_cancel₀ two_ne_zero, one_smul] at this
  apply Submodule.eq_of_le_of_finrank_eq hle
  rw [finrank_L, hC.dim]

/-- **Classification.** A maximal family is `L(t)` for a unique `t`. -/
theorem Maximal.classification {C : Family E} (hC : Maximal C) :
    ∃! t : E, ∀ n, C.space n = L n t := by
  obtain ⟨t, ht⟩ := hC.exists_generator
  have h4 := hC.space_four ht
  refine ⟨t, fun n => ?_, fun t' ht' => ?_⟩
  · have hle : C.space n ≤ L n t := by
      intro x hx s hs
      have hw := C.windows hx s hs
      rw [h4] at hw
      exact hw 0 le_rfl
    apply Submodule.eq_of_le_of_finrank_eq hle
    rw [finrank_L, hC.dim]
  · have hm := ht' 4 ▸ ht
    have hrel := (mem_L_iff.1 hm) 0 le_rfl
    simp at hrel
    have : (2 : E) * (t' - t) = 0 := by linear_combination hrel
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h two_ne_zero
    · exact (sub_eq_zero.1 h)

/-- Uniqueness already at length four: `C_4` determines `t`. -/
theorem L_four_injective {t t' : E} (h : L 4 t = L 4 t') : t = t' := by
  have hm : ![1, t, -t, -1] ∈ L 4 t' := by
    rw [← h, mem_L_iff]
    intro i hi
    obtain rfl : i = 0 := by omega
    simp
    ring
  have hrel := (mem_L_iff.1 hm) 0 le_rfl
  simp at hrel
  have : (2 : E) * (t' - t) = 0 := by linear_combination hrel
  exact (sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left two_ne_zero)).symm

omit [CharZero E] in
/-- Each `L(t)` is window-closed and contains the constants. -/
def lineFamily (t : E) : Family E where
  space n := L n t
  constants n a := by
    rw [mem_L_iff]
    intro i h
    ring
  windows := by
    intro n m x hx s h
    change window x s h ∈ L m t
    rw [mem_L_iff] at hx ⊢
    intro i hi
    have := hx (s + i) (by omega)
    simpa [window, Nat.add_assoc] using this

/-- **Converse.** Each `L(t)` satisfies the hypotheses. -/
theorem lineFamily_maximal (t : E) : Maximal (lineFamily t) where
  dim n := finrank_L n t
  palindromes a b := by
    change _ ∈ L 4 t
    rw [mem_L_iff]
    intro i hi
    obtain rfl : i = 0 := by omega
    simp
  exclusion := by
    change _ ∉ L 4 t
    rw [mem_L_iff]
    intro h
    have := h 0 le_rfl
    simp at this
    norm_num at this

/-- The classification as an equivalence of conditions. -/
theorem maximal_iff (C : Family E) : Maximal C ↔ ∃ t : E, ∀ n, C.space n = L n t := by
  constructor
  · intro hC
    exact hC.classification.exists
  · rintro ⟨t, ht⟩
    have hsp : C.space = (lineFamily t).space := funext ht
    obtain ⟨dim, pal, excl⟩ := lineFamily_maximal t
    exact ⟨fun n => hsp ▸ dim n, fun a b => hsp ▸ pal a b, hsp ▸ excl⟩

/-! ## Quadratic lists are `t = 1/3` -/

theorem rel_third (x : Fin 4 → E) : rel (1 / 3) x * 3 = -(third E x) := by
  have h3 : (3 : E) ≠ 0 := by norm_num
  simp only [rel_apply, third, LinearMap.coe_mk, AddHom.coe_mk]
  field_simp
  ring

theorem L_third (n : ℕ) : L n (1 / 3 : E) = quadratics E n := by
  rw [quadratics_eq_solutions]
  ext x
  refine forall_congr' fun s => forall_congr' fun h => ?_
  have h3 : (3 : E) ≠ 0 := by norm_num
  have := rel_third (window x s h)
  constructor
  · intro hz
    rw [hz, zero_mul] at this
    exact neg_eq_zero.1 this.symm
  · intro hz
    rw [hz, neg_zero] at this
    exact (mul_eq_zero.1 this).resolve_right h3

theorem quadratic_maximal : Maximal (quadraticFamily E) :=
  (maximal_iff _).2 ⟨1 / 3, fun n => (L_third n).symm⟩

/-- The quadratic family has parameter `1/3`. -/
theorem quadratic_parameter {t : E} (h : ∀ n, (quadraticFamily E).space n = L n t) :
    t = 1 / 3 :=
  quadratic_maximal.classification.unique h fun n => (L_third n).symm

/-! ## Two overlapping palindromic windows -/

omit [Field E] [CharZero E] in
/-- If both length-`(d+1)` windows of a length-`(d+2)` list are palindromes,
then `s_i = s_{i+2}`. -/
theorem two_periodic_of_palindromic_windows {d : ℕ} (x : Fin (d + 2) → E)
    (h0 : ∀ i : Fin (d + 1), window x 0 (by omega) i = window x 0 (by omega) i.rev)
    (h1 : ∀ i : Fin (d + 1), window x 1 (by omega) i = window x 1 (by omega) i.rev)
    (i : ℕ) (hi : i + 2 < d + 2) : x ⟨i, by omega⟩ = x ⟨i + 2, hi⟩ := by
  have e0 := h0 ⟨i, by omega⟩
  have e1 := h1 ⟨d - i - 1, by omega⟩
  simp only [window, Fin.rev, Fin.val_mk] at e0 e1
  calc x ⟨i, _⟩ = x ⟨0 + i, by omega⟩ := congrArg x (Fin.ext (by dsimp only; omega))
    _ = x ⟨0 + (d + 1 - (i + 1)), by omega⟩ := e0
    _ = x ⟨1 + (d - i - 1), by omega⟩ := congrArg x (Fin.ext (by dsimp only; omega))
    _ = x ⟨1 + (d + 1 - (d - i - 1 + 1)), by omega⟩ := e1
    _ = x ⟨i + 2, hi⟩ := congrArg x (Fin.ext (by dsimp only; omega))

omit [CharZero E] in
/-- A two-periodic list in `L_n(t)` with `n ≥ 4` and `t ≠ -1` is constant. -/
theorem constant_of_two_periodic {n : ℕ} {t : E} (ht : t ≠ -1) (hn : 4 ≤ n)
    {x : Fin n → E} (hx : x ∈ L n t)
    (hper : ∀ (i : ℕ) (hi : i + 2 < n), x ⟨i, by omega⟩ = x ⟨i + 2, hi⟩) (i : Fin n) :
    x i = x ⟨0, by omega⟩ := by
  have h01 : x ⟨1, by omega⟩ = x ⟨0, by omega⟩ := by
    have hrel := (mem_L_iff.1 hx) 0 hn
    simp only [Nat.zero_add] at hrel
    rw [← hper 0 (by omega), ← hper 1 (by omega)] at hrel
    have : (t + 1) * (x ⟨0, by omega⟩ - x ⟨1, by omega⟩) = 0 := by linear_combination hrel
    rcases mul_eq_zero.1 this with h | h
    · exact absurd (eq_neg_of_add_eq_zero_left h) ht
    · exact (sub_eq_zero.1 h).symm
  obtain ⟨i, hi⟩ := i
  induction i using Nat.strong_induction_on with
  | _ i ih =>
    rcases Nat.lt_or_ge i 2 with h | h
    · interval_cases i
      · rfl
      · exact h01
    · have := hper (i - 2) (by omega)
      simp only [show i - 2 + 2 = i by omega] at this
      rw [← this]
      exact ih (i - 2) (by omega) (by omega)

omit [CharZero E] in
/-- **Overlapping palindromes.** If both windows of a list in `L_{d+2}(t)` are
palindromes, `d ≥ 2` and `t ≠ -1`, the list is constant. -/
theorem constant_of_palindromic_windows {d : ℕ} {t : E} (ht : t ≠ -1) (hd : 2 ≤ d)
    {x : Fin (d + 2) → E} (hx : x ∈ L (d + 2) t)
    (h0 : ∀ i : Fin (d + 1), window x 0 (by omega) i = window x 0 (by omega) i.rev)
    (h1 : ∀ i : Fin (d + 1), window x 1 (by omega) i = window x 1 (by omega) i.rev)
    (i : Fin (d + 2)) : x i = x ⟨0, by omega⟩ :=
  constant_of_two_periodic ht (by omega) hx (two_periodic_of_palindromic_windows x h0 h1) i

end ReductiveReciprocity.JLMaximal
