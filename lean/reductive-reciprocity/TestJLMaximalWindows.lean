import ReductiveReciprocity.JLMaximalWindows
import Mathlib.Data.Rat.Cast.CharZero
import Mathlib.Tactic.NormNum

open Module ReductiveReciprocity.JLLists ReductiveReciprocity.JLMaximal

/-! Regression for `ReductiveReciprocity.JLMaximalWindows`. -/

/-! ## Dimensions, for every `t` including `t = 0` and `t = -1` -/

example : finrank ℚ (L 0 (0 : ℚ)) = 0 := finrank_L 0 0
example : finrank ℚ (L 2 (0 : ℚ)) = 2 := finrank_L 2 0
example : finrank ℚ (L 3 (0 : ℚ)) = 3 := finrank_L 3 0
example : finrank ℚ (L 4 (0 : ℚ)) = 3 := finrank_L 4 0
example : finrank ℚ (L 50 (0 : ℚ)) = 3 := finrank_L 50 0
example : finrank ℚ (L 9 (-1 : ℚ)) = 3 := finrank_L 9 (-1)
example (t : ℚ) (n : ℕ) (hn : 3 ≤ n) : finrank ℚ (L n t) = 3 := by
  rw [finrank_L]; omega

/-! ## `t = 0`: free endpoints, constant interior -/

example : ![5, 1, 1, 7] ∈ L 4 (0 : ℚ) := by
  rw [mem_L_iff]; intro i hi; obtain rfl : i = 0 := by omega
  simp

example : ![0, 1, 2, 0] ∉ L 4 (0 : ℚ) := by
  rw [mem_L_iff]; intro h
  have := h 0 le_rfl
  norm_num at this

/-! ## `t = 1/3` recovers the quadratic lists -/

example (n : ℕ) : L n (1 / 3 : ℚ) = quadratics ℚ n := L_third n

example : ![0, 1, 4, 9] ∈ L 4 (1 / 3 : ℚ) := by
  rw [mem_L_iff]; intro i hi; obtain rfl : i = 0 := by omega
  norm_num

example : ![0, 1, 4, 8] ∉ L 4 (1 / 3 : ℚ) := by
  rw [mem_L_iff]; intro h
  have := h 0 le_rfl
  norm_num at this

example : Maximal (quadraticFamily ℚ) := quadratic_maximal

example {t : ℚ} (h : ∀ n, (quadraticFamily ℚ).space n = L n t) : t = 1 / 3 :=
  quadratic_parameter h

/-! ## The classification and its converse -/

example (C : Family ℚ) (hC : Maximal C) : ∃! t : ℚ, ∀ n, C.space n = L n t :=
  hC.classification

example (C : Family ℚ) : Maximal C ↔ ∃ t : ℚ, ∀ n, C.space n = L n t := maximal_iff C

example (t : ℚ) : Maximal (lineFamily t) := lineFamily_maximal t

/-- The parameter is recovered from the family, including `t = 0` and `t = -1`. -/
example (t t' : ℚ) (h : ∀ n, (lineFamily t).space n = L n t') : t' = t :=
  (lineFamily_maximal t).classification.unique h fun _ => rfl

example : (L 4 (0 : ℚ)) ≠ L 4 (-1) := fun h => by
  have := L_four_injective h
  norm_num at this

/-! ## Negative control for the exclusion: `s_i = s_{i+3}` -/

/-- The relation `s_0 - s_3`, the formal limit `t = ∞`. -/
def endRel : (Fin 4 → ℚ) →ₗ[ℚ] ℚ where
  toFun x := x 0 - x 3
  map_add' := by intros; simp only [Pi.add_apply]; ring
  map_smul' := by intros; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem endRel_ne_zero : endRel ≠ 0 := by
  intro h
  have bad := DFunLike.congr_fun h (Pi.single (0 : Fin 4) (1 : ℚ))
  simp [endRel, Pi.single_apply] at bad

def periodicFamily : Family ℚ where
  space n := solutions endRel n
  constants n a s h := by simp [endRel, window]
  windows := by
    intro n m x hx s h i hi
    have := hx (s + i) (by omega)
    simpa [endRel, window, Nat.add_assoc] using this

/-- It has the right dimensions and contains the palindromes, but also `(0,1,-1,0)`. -/
example (n : ℕ) : finrank ℚ (periodicFamily.space n) = min n 3 :=
  finrank_solutions_eq (d := 3) _ endRel_ne_zero n

example (a b : ℚ) : ![a, b, b, a] ∈ periodicFamily.space 4 := by
  intro s h; obtain rfl : s = 0 := by omega
  simp [endRel, window]

example : ![0, 1, -1, 0] ∈ periodicFamily.space 4 := by
  intro s h; obtain rfl : s = 0 := by omega
  simp [endRel, window]

/-- So it is not any `L(t)`: dropping the exclusion breaks the classification. -/
example : ¬ ∃ t : ℚ, ∀ n, periodicFamily.space n = L n t := by
  rintro ⟨t, ht⟩
  apply (lineFamily_maximal t).exclusion
  change _ ∈ L 4 t
  rw [← ht 4]
  intro s h; obtain rfl : s = 0 := by omega
  simp [endRel, window]

/-! ## Overlapping palindromic windows -/

/-- For `t ≠ -1`: both windows palindromic forces a constant list. -/
example {t : ℚ} (ht : t ≠ -1) {x : Fin 6 → ℚ} (hx : x ∈ L 6 t)
    (h0 : ∀ i : Fin 5, window x 0 (by omega) i = window x 0 (by omega) i.rev)
    (h1 : ∀ i : Fin 5, window x 1 (by omega) i = window x 1 (by omega) i.rev)
    (i : Fin 6) : x i = x 0 :=
  constant_of_palindromic_windows (d := 4) ht (by norm_num) hx h0 h1 i

/-- Two-periodicity needs no relation at all. -/
example (x : Fin 5 → ℚ)
    (h0 : ∀ i : Fin 4, window x 0 (by omega) i = window x 0 (by omega) i.rev)
    (h1 : ∀ i : Fin 4, window x 1 (by omega) i = window x 1 (by omega) i.rev) :
    x 0 = x 2 ∧ x 1 = x 3 ∧ x 2 = x 4 :=
  ⟨two_periodic_of_palindromic_windows (d := 3) x h0 h1 0 (by norm_num),
    two_periodic_of_palindromic_windows (d := 3) x h0 h1 1 (by norm_num),
    two_periodic_of_palindromic_windows (d := 3) x h0 h1 2 (by norm_num)⟩

/-! ## Negative controls at `t = -1` -/

/-- `(0,1,0,1)` lies in `L_4(-1)`, both length-3 windows are palindromes, and it is
not constant. -/
example : ![0, 1, 0, 1] ∈ L 4 (-1 : ℚ) ∧
    (∀ i : Fin 3, window (![0, 1, 0, 1] : Fin 4 → ℚ) 0 (by omega) i =
      window (![0, 1, 0, 1] : Fin 4 → ℚ) 0 (by omega) i.rev) ∧
    (∀ i : Fin 3, window (![0, 1, 0, 1] : Fin 4 → ℚ) 1 (by omega) i =
      window (![0, 1, 0, 1] : Fin 4 → ℚ) 1 (by omega) i.rev) ∧
    (![0, 1, 0, 1] : Fin 4 → ℚ) 1 ≠ (![0, 1, 0, 1] : Fin 4 → ℚ) 0 := by
  refine ⟨?_, ?_, ?_, by norm_num⟩
  · rw [mem_L_iff]; intro i hi; obtain rfl : i = 0 := by omega
    norm_num
  all_goals intro i; fin_cases i <;> rfl

/-- The same at length six, with palindromic windows of length five. -/
example : ![0, 1, 0, 1, 0, 1] ∈ L 6 (-1 : ℚ) ∧
    (∀ i : Fin 5, window (![0, 1, 0, 1, 0, 1] : Fin 6 → ℚ) 0 (by omega) i =
      window (![0, 1, 0, 1, 0, 1] : Fin 6 → ℚ) 0 (by omega) i.rev) ∧
    (∀ i : Fin 5, window (![0, 1, 0, 1, 0, 1] : Fin 6 → ℚ) 1 (by omega) i =
      window (![0, 1, 0, 1, 0, 1] : Fin 6 → ℚ) 1 (by omega) i.rev) ∧
    (![0, 1, 0, 1, 0, 1] : Fin 6 → ℚ) 1 ≠ (![0, 1, 0, 1, 0, 1] : Fin 6 → ℚ) 0 := by
  refine ⟨?_, ?_, ?_, by norm_num⟩
  · rw [mem_L_iff]; intro i hi
    have : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases this with rfl | rfl | rfl <;> norm_num
  all_goals intro i; fin_cases i <;> rfl

/-- For `t ≠ -1` the two-periodic list `(0,1,0,1)` is excluded from `L_4(t)`. -/
example {t : ℚ} (ht : t ≠ -1) : ![0, 1, 0, 1] ∉ L 4 t := by
  rw [mem_L_iff]; intro h
  have := h 0 le_rfl
  simp at this
  exact ht (by linarith)

#print axioms ReductiveReciprocity.JLMaximal.rel_ne_zero
#print axioms ReductiveReciprocity.JLMaximal.finrank_L
#print axioms ReductiveReciprocity.JLMaximal.Maximal.exists_antisymmetric
#print axioms ReductiveReciprocity.JLMaximal.Maximal.exists_generator
#print axioms ReductiveReciprocity.JLMaximal.Maximal.space_four
#print axioms ReductiveReciprocity.JLMaximal.Maximal.classification
#print axioms ReductiveReciprocity.JLMaximal.L_four_injective
#print axioms ReductiveReciprocity.JLMaximal.lineFamily_maximal
#print axioms ReductiveReciprocity.JLMaximal.maximal_iff
#print axioms ReductiveReciprocity.JLMaximal.L_third
#print axioms ReductiveReciprocity.JLMaximal.quadratic_maximal
#print axioms ReductiveReciprocity.JLMaximal.quadratic_parameter
#print axioms ReductiveReciprocity.JLMaximal.two_periodic_of_palindromic_windows
#print axioms ReductiveReciprocity.JLMaximal.constant_of_two_periodic
#print axioms ReductiveReciprocity.JLMaximal.constant_of_palindromic_windows
