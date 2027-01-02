import ReductiveReciprocity.JLProfileMoment

open ReductiveReciprocity.JLProfileMoment

/-! `d = 0`: no tail conditions; `∑ 9^0 = #Ω`. -/

example : ∑ _ω : Fin 5, 9 ^ (fun _ : Fin 5 => 0) _ω = Fintype.card (Fin 5) * 3 ^ 0 :=
  moment (fun _ => 0) 0 (fun _ => le_rfl) (fun r h1 h2 => absurd h2 (by omega))

/-! `d = 1`: primitive pairs over `Fin 3`, `s = 1` exactly when `A = 0` and `B ≠ 0`. -/

abbrev P1 := {p : Fin 3 × Fin 3 // p ≠ (0, 0)}

def s1 (p : P1) : ℕ := if p.1.1 = 0 ∧ p.1.2 ≠ 0 then 1 else 0

example : Fintype.card P1 = 8 := by decide
example : tail s1 1 = 2 := by decide
example : 4 * 3 ^ 1 * tail s1 1 = 3 * Fintype.card P1 := by decide

example : ∑ p : P1, 9 ^ s1 p = Fintype.card P1 * 3 ^ 1 :=
  moment s1 1 (fun p => by unfold s1; split_ifs <;> omega)
    (fun r h1 h2 => by obtain rfl : r = 1 := by omega
                       decide)

-- direct check
example : ∑ p : P1, 9 ^ s1 p = 24 := by decide

/-! `d = 2`: a hand-made sample space of size 12, and primitive pairs modulo 9. -/

def s12 (i : Fin 12) : ℕ := if i.val = 0 then 2 else if i.val < 3 then 1 else 0

example : ∑ i, 9 ^ s12 i = Fintype.card (Fin 12) * 3 ^ 2 :=
  moment s12 2 (fun i => by unfold s12; split_ifs <;> omega)
    (fun r h1 h2 => by
      rcases (show r = 1 ∨ r = 2 by omega) with rfl | rfl <;> decide)
example : ∑ i, 9 ^ s12 i = 108 := by decide

example : Fintype.card (Prim 2) = 72 := by rw [card_prim_eq 2 (by decide)]; rfl
example : tail (sPrim 2 0) 1 = 18 := by rw [tail_prim 2 0 1 le_rfl (by decide)]; rfl
example : tail (sPrim 2 0) 2 = 6 := by rw [tail_prim 2 0 2 (by decide) le_rfl]; rfl
example : ∑ ω : Prim 2, 9 ^ sPrim 2 1 ω = 648 := by
  rw [moment_prim, card_prim_eq 2 (by decide)]; rfl

-- general `d`, any `x`
example (d x : ℕ) : ∑ ω : Prim d, 9 ^ sPrim d x ω = Fintype.card (Prim d) * 3 ^ d :=
  moment_prim d x
example (d x r : ℕ) (h1 : 1 ≤ r) (h2 : r ≤ d) :
    4 * 3 ^ r * tail (sPrim d x) r = 3 * Fintype.card (Prim d) := tail_prim_hyp d x r h1 h2
example : Fintype.card (Prim 3) = 648 := by rw [card_prim_eq 3 (by decide)]; rfl

/-! Negative control: without the tail condition the identity fails. -/

def sBad (i : Fin 2) : ℕ := if i.val = 0 then 1 else 0
example : 4 * 3 ^ 1 * tail sBad 1 ≠ 3 * Fintype.card (Fin 2) := by decide
example : ∑ i, 9 ^ sBad i ≠ Fintype.card (Fin 2) * 3 ^ 1 := by decide

#print axioms ReductiveReciprocity.JLProfileMoment.telescope
#print axioms ReductiveReciprocity.JLProfileMoment.geom
#print axioms ReductiveReciprocity.JLProfileMoment.tail
#print axioms ReductiveReciprocity.JLProfileMoment.moment
#print axioms ReductiveReciprocity.JLProfileMoment.moment_div
#print axioms ReductiveReciprocity.JLProfileMoment.card_dvd_val
#print axioms ReductiveReciprocity.JLProfileMoment.sPrim_le
#print axioms ReductiveReciprocity.JLProfileMoment.le_sPrim_iff
#print axioms ReductiveReciprocity.JLProfileMoment.card_prim
#print axioms ReductiveReciprocity.JLProfileMoment.tail_prim
#print axioms ReductiveReciprocity.JLProfileMoment.tail_prim_hyp
#print axioms ReductiveReciprocity.JLProfileMoment.card_prim_eq
#print axioms ReductiveReciprocity.JLProfileMoment.moment_prim
