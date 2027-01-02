import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Tactic.Ring
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Find
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.NormNum

/-! The finite identity behind `E[9^s] = 3^d` in §2 of
`research/reductive-reciprocity/INNER-SPEH-PAIR-PROBABILITY.md`.

On a finite sample space `Ω` with `s : Ω → ℕ`, `s ≤ d`, and tail counts
`4 · 3^r · #{s ≥ r} = 3 · #Ω` for `1 ≤ r ≤ d`, we derive `∑_ω 9^(s ω) = #Ω · 3^d`. The proof
telescopes `9^s = 1 + ∑_{r<s} 8 · 9^r`, exchanges the sums, and evaluates each tail with the
hypothesis; the geometric sum `∑_{r<d} 2·3^r = 3^d - 1` finishes. The identity is a theorem,
not a hypothesis.

This is a statement about finite uniform counts. Nothing here asserts that any Haar-random
pair of Galois elements has this distribution; the tail counts are inputs (checked below for
primitive pairs modulo `3` and `9`). -/

namespace ReductiveReciprocity.JLProfileMoment

open Finset

/-- Pointwise telescoping: `9^(min k d) = 1 + ∑_{r<d, r+1 ≤ k} 8 · 9^r`. -/
theorem telescope (k d : ℕ) :
    9 ^ min k d = 1 + ∑ r ∈ range d, if r + 1 ≤ k then 8 * 9 ^ r else 0 := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [sum_range_succ, ← add_assoc, ← ih]
    by_cases h : d + 1 ≤ k
    · rw [if_pos h, min_eq_right h, min_eq_right (by omega), pow_succ]
      ring
    · rw [if_neg h, add_zero, min_eq_left (by omega), min_eq_left (by omega)]

/-- The geometric sum `∑_{r<d} 2 · 3^r = 3^d - 1`, in the form `1 + ∑ = 3^d`. -/
theorem geom (d : ℕ) : 1 + ∑ r ∈ range d, 2 * 3 ^ r = 3 ^ d := by
  induction d with
  | zero => simp
  | succ d ih => rw [sum_range_succ, ← add_assoc, ih, pow_succ]; ring

variable {Ω : Type*} [Fintype Ω]

/-- The tail count `#{ω | r ≤ s ω}`. -/
def tail (s : Ω → ℕ) (r : ℕ) : ℕ := (univ.filter (fun ω => r ≤ s ω)).card

/-- **Moment identity.** If `s ≤ d` and `4 · 3^r · #{s ≥ r} = 3 · #Ω` for `1 ≤ r ≤ d`, then
`∑_ω 9^(s ω) = #Ω · 3^d`. -/
theorem moment (s : Ω → ℕ) (d : ℕ) (hs : ∀ ω, s ω ≤ d)
    (htail : ∀ r, 1 ≤ r → r ≤ d → 4 * 3 ^ r * tail s r = 3 * Fintype.card Ω) :
    ∑ ω, 9 ^ s ω = Fintype.card Ω * 3 ^ d := by
  -- telescope each term
  have h1 : ∀ ω, 9 ^ s ω = 1 + ∑ r ∈ range d, if r + 1 ≤ s ω then 8 * 9 ^ r else 0 := by
    intro ω; rw [← telescope, min_eq_left (hs ω)]
  simp only [h1, sum_add_distrib, sum_const, card_univ, smul_eq_mul, mul_one]
  rw [sum_comm]
  -- evaluate each tail
  have h2 : ∀ r ∈ range d,
      (∑ ω, if r + 1 ≤ s ω then 8 * 9 ^ r else 0) = Fintype.card Ω * (2 * 3 ^ r) := by
    intro r hr
    have hr' := htail (r + 1) (by omega) (by simpa using hr)
    have hcount : (∑ ω, if r + 1 ≤ s ω then 8 * 9 ^ r else 0) = 8 * 9 ^ r * tail s (r + 1) := by
      rw [← sum_filter, sum_const, smul_eq_mul, tail, mul_comm]
    rw [hcount]
    have key : 4 * 3 ^ r * tail s (r + 1) = Fintype.card Ω := by
      rw [pow_succ] at hr'
      have : 3 * (4 * 3 ^ r * tail s (r + 1)) = 3 * Fintype.card Ω := by rw [← hr']; ring
      omega
    calc 8 * 9 ^ r * tail s (r + 1) = 2 * 3 ^ r * (4 * 3 ^ r * tail s (r + 1)) := by
          rw [show (9 : ℕ) = 3 * 3 by rfl, mul_pow]; ring
      _ = Fintype.card Ω * (2 * 3 ^ r) := by rw [key]; ring
  rw [sum_congr rfl h2, ← mul_sum, ← mul_one_add, geom]

/-- Equivalent uniform-average form over `ℚ`-free arithmetic: `#Ω` divides the moment with
quotient `3^d`. -/
theorem moment_div (s : Ω → ℕ) (d : ℕ) (hs : ∀ ω, s ω ≤ d) [Nonempty Ω]
    (htail : ∀ r, 1 ≤ r → r ≤ d → 4 * 3 ^ r * tail s r = 3 * Fintype.card Ω) :
    (∑ ω, 9 ^ s ω) / Fintype.card Ω = 3 ^ d := by
  rw [moment s d hs htail, Nat.mul_div_cancel_left _ Fintype.card_pos]

/-! ### Primitive digit pairs modulo `3^d`.

`Ω_d` is the set of pairs `(A, B)` modulo `3^d` not both divisible by three, and
`s(A, B) = min(v₃(A + xB), d)` if `B` is a unit and `0` otherwise (when `B` is not a unit, `A`
is, so `A + xB` is a unit). We prove the tail counts `#{s ≥ r} = 2·3^(d-1)·3^(d-r)` for
`1 ≤ r ≤ d`, hence the hypothesis of `moment`, and `#Ω_d = 9^d - 9^(d-1)` for `d ≥ 1`. -/

section Primitive

/-- Elements of `ZMod N` whose value is divisible by `k` number `N / k`. -/
theorem card_dvd_val (N k : ℕ) [NeZero N] (hk : k ∣ N) (hk0 : 0 < k) :
    Fintype.card {C : ZMod N // k ∣ C.val} = N / k := by
  rw [← Fintype.card_fin (N / k)]
  have hN : 0 < N := Nat.pos_of_ne_zero (NeZero.ne N)
  refine Fintype.card_congr
    { toFun := fun C => ⟨C.1.val / k, Nat.div_lt_div_of_lt_of_dvd hk (ZMod.val_lt C.1)⟩
      invFun := fun j => ⟨((j.val * k : ℕ) : ZMod N), ?_⟩
      left_inv := fun C => ?_
      right_inv := fun j => ?_ }
  · have hj : j.val * k < N := by
      have := j.2
      calc j.val * k < N / k * k := Nat.mul_lt_mul_of_pos_right this hk0
        _ = N := Nat.div_mul_cancel hk
    rw [ZMod.val_natCast, Nat.mod_eq_of_lt hj]
    exact Dvd.intro_left _ rfl
  · apply Subtype.ext
    simp only
    rw [Nat.div_mul_cancel C.2, ZMod.natCast_zmod_val]
  · have hj : j.val * k < N := by
      have := j.2
      calc j.val * k < N / k * k := Nat.mul_lt_mul_of_pos_right this hk0
        _ = N := Nat.div_mul_cancel hk
    apply Fin.ext
    simp only
    rw [ZMod.val_natCast, Nat.mod_eq_of_lt hj, Nat.mul_div_cancel _ hk0]

variable (d : ℕ) (x : ℕ)

/-- Primitive pairs modulo `3^d`. -/
def Prim := {p : ZMod (3 ^ d) × ZMod (3 ^ d) // ¬ (3 ∣ p.1.val ∧ 3 ∣ p.2.val)}

instance : Fintype (Prim d) := by unfold Prim; infer_instance

/-- The profile depth `s(A, B)`. -/
def sPrim (p : Prim d) : ℕ :=
  if 3 ∣ p.1.2.val then 0 else Nat.findGreatest (fun r => 3 ^ r ∣ (p.1.1 + x * p.1.2).val) d

theorem sPrim_le (p : Prim d) : sPrim d x p ≤ d := by
  unfold sPrim; split_ifs
  · exact Nat.zero_le _
  · exact Nat.findGreatest_le d

theorem le_sPrim_iff (p : Prim d) (r : ℕ) (hr1 : 1 ≤ r) (hrd : r ≤ d) :
    r ≤ sPrim d x p ↔ ¬ 3 ∣ p.1.2.val ∧ 3 ^ r ∣ (p.1.1 + x * p.1.2).val := by
  unfold sPrim
  split_ifs with h
  · simp only [h, not_true_eq_false, false_and, iff_false]; omega
  · simp only [h, not_false_eq_true, true_and]
    constructor
    · intro hle
      have hs := Nat.findGreatest_spec (P := fun r => 3 ^ r ∣ (p.1.1 + x * p.1.2).val)
        (Nat.zero_le d) (by simp)
      exact (pow_dvd_pow 3 hle).trans hs
    · exact fun h => Nat.le_findGreatest (P := fun r => 3 ^ r ∣ (p.1.1 + x * p.1.2).val) hrd h

instance : NeZero (3 ^ d) := ⟨pow_ne_zero _ (by norm_num)⟩

omit x in
theorem card_prim (hd : 1 ≤ d) :
    Fintype.card (Prim d) = 3 ^ d * 3 ^ d - 3 ^ d / 3 * (3 ^ d / 3) := by
  have e := Equiv.subtypeProdEquivProd (p := fun C : ZMod (3 ^ d) => 3 ∣ C.val)
    (q := fun C : ZMod (3 ^ d) => 3 ∣ C.val)
  have h3 : Fintype.card {C : ZMod (3 ^ d) // 3 ∣ C.val} = 3 ^ d / 3 :=
    card_dvd_val _ 3 (dvd_pow_self 3 (by omega)) (by norm_num)
  have hc : Fintype.card (Prim d) = Fintype.card (ZMod (3 ^ d) × ZMod (3 ^ d)) -
      Fintype.card {p : ZMod (3 ^ d) × ZMod (3 ^ d) // 3 ∣ p.1.val ∧ 3 ∣ p.2.val} := by
    unfold Prim
    convert Fintype.card_subtype_compl (fun p : ZMod (3 ^ d) × ZMod (3 ^ d) =>
      3 ∣ p.1.val ∧ 3 ∣ p.2.val)
  rw [hc, Fintype.card_congr e, Fintype.card_prod, Fintype.card_prod, h3, ZMod.card]

/-- The primitive-digit tail count: for `1 ≤ r ≤ d`, `#{s ≥ r} = (3^d - 3^d/3) · 3^d/3^r`. -/
theorem tail_prim (r : ℕ) (hr1 : 1 ≤ r) (hrd : r ≤ d) :
    tail (sPrim d x) r = (3 ^ d - 3 ^ d / 3) * (3 ^ d / 3 ^ r) := by
  have e1 : {ω : Prim d // r ≤ sPrim d x ω} ≃
      {p : ZMod (3 ^ d) × ZMod (3 ^ d) // ¬ 3 ∣ p.2.val ∧ 3 ^ r ∣ (p.1 + x * p.2).val} :=
    { toFun := fun ω => ⟨ω.1.1, (le_sPrim_iff d x ω.1 r hr1 hrd).1 ω.2⟩
      invFun := fun p => ⟨⟨p.1, fun h => p.2.1 h.2⟩, (le_sPrim_iff d x _ r hr1 hrd).2 p.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  have e2 : {p : ZMod (3 ^ d) × ZMod (3 ^ d) // ¬ 3 ∣ p.2.val ∧ 3 ^ r ∣ (p.1 + x * p.2).val} ≃
      {q : ZMod (3 ^ d) × ZMod (3 ^ d) // 3 ^ r ∣ q.1.val ∧ ¬ 3 ∣ q.2.val} :=
    { toFun := fun p => ⟨(p.1.1 + x * p.1.2, p.1.2), p.2.2, p.2.1⟩
      invFun := fun q => ⟨(q.1.1 - x * q.1.2, q.1.2), q.2.2, by simpa using q.2.1⟩
      left_inv := fun p => by apply Subtype.ext; simp
      right_inv := fun q => by apply Subtype.ext; simp }
  have e3 := Equiv.subtypeProdEquivProd (p := fun C : ZMod (3 ^ d) => 3 ^ r ∣ C.val)
    (q := fun C : ZMod (3 ^ d) => ¬ 3 ∣ C.val)
  have hr : Fintype.card {C : ZMod (3 ^ d) // 3 ^ r ∣ C.val} = 3 ^ d / 3 ^ r :=
    card_dvd_val _ _ (pow_dvd_pow 3 hrd) (by positivity)
  have hu : Fintype.card {C : ZMod (3 ^ d) // ¬ 3 ∣ C.val} = 3 ^ d - 3 ^ d / 3 := by
    rw [Fintype.card_subtype_compl, ZMod.card,
      card_dvd_val _ 3 (dvd_pow_self 3 (by omega)) (by norm_num)]
  have ht : tail (sPrim d x) r = Fintype.card {ω : Prim d // r ≤ sPrim d x ω} := by
    rw [tail, Fintype.card_subtype]
  rw [ht, Fintype.card_congr (e1.trans (e2.trans e3)), Fintype.card_prod, hr, hu, mul_comm]

/-- The tail hypothesis of `moment` holds for primitive digit pairs. -/
theorem tail_prim_hyp (r : ℕ) (hr1 : 1 ≤ r) (hrd : r ≤ d) :
    4 * 3 ^ r * tail (sPrim d x) r = 3 * Fintype.card (Prim d) := by
  rw [tail_prim d x r hr1 hrd, card_prim d (by omega)]
  obtain ⟨e, rfl⟩ : ∃ e, d = e + 1 := ⟨d - 1, by omega⟩
  have hq : 3 ^ (e + 1) / 3 = 3 ^ e := by rw [pow_succ, Nat.mul_div_cancel _ (by norm_num)]
  have hr : 3 ^ r * (3 ^ (e + 1) / 3 ^ r) = 3 ^ (e + 1) := by
    rw [Nat.mul_div_cancel' (pow_dvd_pow 3 hrd)]
  rw [hq]
  have h1 : 3 ^ (e + 1) - 3 ^ e = 2 * 3 ^ e := by rw [pow_succ]; omega
  have h2 : 3 ^ (e + 1) * 3 ^ (e + 1) - 3 ^ e * 3 ^ e = 8 * (3 ^ e * 3 ^ e) := by
    rw [pow_succ]
    have : 3 ^ e * 3 * (3 ^ e * 3) = 9 * (3 ^ e * 3 ^ e) := by ring
    rw [this]
    generalize 3 ^ e * 3 ^ e = b
    omega
  rw [h1, h2]
  calc 4 * 3 ^ r * (2 * 3 ^ e * (3 ^ (e + 1) / 3 ^ r))
      = 8 * 3 ^ e * (3 ^ r * (3 ^ (e + 1) / 3 ^ r)) := by ring
    _ = 3 * (8 * (3 ^ e * 3 ^ e)) := by rw [hr, pow_succ]; ring

/-- `#Ω_d = 8 · 9^(d-1)` for `d ≥ 1`. -/
theorem card_prim_eq (hd : 1 ≤ d) : Fintype.card (Prim d) = 8 * 9 ^ (d - 1) := by
  rw [card_prim d hd]
  obtain ⟨e, rfl⟩ : ∃ e, d = e + 1 := ⟨d - 1, by omega⟩
  rw [pow_succ, Nat.mul_div_cancel _ (by norm_num), Nat.add_sub_cancel,
    show (9 : ℕ) = 3 * 3 by rfl, mul_pow]
  have : 3 ^ e * 3 * (3 ^ e * 3) = 9 * (3 ^ e * 3 ^ e) := by ring
  rw [this]
  generalize 3 ^ e * 3 ^ e = b
  omega

/-- **Primitive-digit moment.** `∑_{Ω_d} 9^s = #Ω_d · 3^d`, derived from the tail counts. -/
theorem moment_prim : ∑ ω : Prim d, 9 ^ sPrim d x ω = Fintype.card (Prim d) * 3 ^ d :=
  moment (sPrim d x) d (sPrim_le d x) (fun r hr1 hrd => tail_prim_hyp d x r hr1 hrd)

end Primitive

end ReductiveReciprocity.JLProfileMoment
