import ReductiveReciprocity.JLPeriodicSix
import Mathlib.Algebra.Field.ZMod

open TrivSqZeroExt ReductiveReciprocity.JLPeriodicSix

/-! Checks for the order-six finite calculation, over `k = ZMod 3`. -/

instance : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩

abbrev F := ZMod 3

/-! The ring `k[δ]/δ²` and `r = -1 + δ`. -/

example : (rr ^ 6 : A F) = 1 := rr_pow_six

example : (1 - rr ^ 2 : A F) * eps = 0 ∧ (1 - rr ^ 4 : A F) * eps = 0 :=
  ⟨one_sub_rr_pow_two_mul_eps, one_sub_rr_pow_four_mul_eps⟩

example (u : F) (h : (1 - rr ^ 2 : A F) * inl u = 0) : u = 0 := factor_inj (by norm_num) h
example (u : F) (h : (1 - rr ^ 4 : A F) * inl u = 0) : u = 0 := factor_inj (by norm_num) h

example : (1 - rr ^ 2 : A F) ≠ 0 ∧ (1 - rr ^ 4 : A F) ≠ 0 := factor_two_four_ne_zero

/-- Negative: at `d = 6` the factor kills the constants too. -/
example : (1 - rr ^ 6 : A F) * inl 1 = 0 := by rw [rr_pow_six, sub_self, zero_mul]

/-- Negative: on all of `A` the degree-four factor is not injective. -/
example : (1 - rr ^ 4 : A F) * eps = 0 ∧ (eps : A F) ≠ 0 :=
  ⟨one_sub_rr_pow_four_mul_eps, eps_ne_zero⟩

/-! The forced series `a = 1 - x - x³`, `b = 1 - x² + x³`. -/

def aS : ℕ → A F
  | 0 => 1
  | 1 => -1
  | 3 => -1
  | _ => 0

def bS : ℕ → A F
  | 0 => 1
  | 2 => -1
  | 3 => 1
  | _ => 0

def αS : ℕ → F
  | 1 => -1
  | 3 => -1
  | _ => 0

def βS : ℕ → F
  | 2 => -1
  | 3 => 1
  | _ => 0

theorem aS_base : ∀ i, 1 ≤ i → i ≤ 5 → aS i = inl (αS i) := by
  intro i h1 h5
  interval_cases i <;> simp [aS, αS]

theorem bS_base : ∀ i, 1 ≤ i → i ≤ 5 → bS i = inl (βS i) := by
  intro i h1 h5
  interval_cases i <;> simp [bS, βS]

/-- The defects vanish through degree five. -/
example : ∀ d ≤ 5, E17 rr aS bS d = 0 ∧ E5 rr aS bS d = 0 :=
  (forced_through_five aS bS αS βS rfl rfl aS_base bS_base).2
    ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl, rfl, rfl⟩⟩

/-- The degree-six defect is `(δ, -δ)`. -/
example : E17 rr aS bS 6 = eps ∧ E5 rr aS bS 6 = -eps :=
  let h := (forced_through_five aS bS αS βS rfl rfl aS_base bS_base).2
    ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl, rfl, rfl⟩⟩
  ⟨(periodic_six aS bS αS βS rfl rfl aS_base bS_base h).1,
    (periodic_six aS bS αS βS rfl rfl aS_base bS_base h).2.1⟩

/-- The defect is endpoint-independent: any `A`-valued sixth coefficients. -/
example (X Y : A F) (a b : ℕ → A F) (ha : ∀ i ≠ 6, a i = aS i) (hb : ∀ i ≠ 6, b i = bS i)
    (ha6 : a 6 = X) (hb6 : b 6 = Y) : E17 rr a b 6 = eps ∧ E5 rr a b 6 = -eps :=
  defect_six a b X Y (by rw [ha 0 (by norm_num)]; rfl) (by rw [ha 1 (by norm_num)]; rfl)
    (by rw [ha 2 (by norm_num)]; rfl) (by rw [ha 3 (by norm_num)]; rfl)
    (by rw [ha 4 (by norm_num)]; rfl) (by rw [ha 5 (by norm_num)]; rfl) ha6
    (by rw [hb 0 (by norm_num)]; rfl) (by rw [hb 1 (by norm_num)]; rfl)
    (by rw [hb 2 (by norm_num)]; rfl) (by rw [hb 3 (by norm_num)]; rfl)
    (by rw [hb 4 (by norm_num)]; rfl) (by rw [hb 5 (by norm_num)]; rfl) hb6

/-- Negative: the defect is invisible after `δ → 0` (first component). -/
example : (E17 rr aS bS 6).fst = 0 ∧ (E5 rr aS bS 6).fst = 0 := by
  have h := (forced_through_five aS bS αS βS rfl rfl aS_base bS_base).2
    ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl, rfl, rfl⟩⟩
  obtain ⟨h1, h2, -⟩ := periodic_six aS bS αS βS rfl rfl aS_base bS_base h
  rw [h1, h2]
  simp [eps]

/-- Negative: a wrong second coefficient `a₂ = 1` violates degree two. -/
example (a b : ℕ → A F) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = inl 1)
    (hb0 : b 0 = 1) (hb1 : b 1 = 0) (hb2 : b 2 = inl (-1)) :
    ¬(E17 rr a b 2 = 0 ∧ E5 rr a b 2 = 0) := by
  rw [forced_two a b 1 (-1) ha0 ha1 ha2 hb0 hb1 hb2]
  rintro ⟨h, -⟩
  exact one_ne_zero h

/-- Negative: with `A`-valued unknowns, `a₄ = δ` is a second solution. -/
example (a b : ℕ → A F) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0) (ha3 : a 3 = -1)
    (ha4 : a 4 = eps) (hb0 : b 0 = 1) (hb1 : b 1 = 0) (hb2 : b 2 = -1) (hb3 : b 3 = 1)
    (hb4 : b 4 = 0) : E17 rr a b 4 = 0 ∧ E5 rr a b 4 = 0 :=
  nonbase_four a b ha0 ha1 ha2 ha3 ha4 hb0 hb1 hb2 hb3 hb4

/-! Control `δ → 0`: over `k` with `r = -1`. -/

example (x y : F) : E17 (-1) (fun i => if i = 0 then 1 else if i = 1 then -1 else if i = 2 then x
    else 0) (fun i => if i = 0 then 1 else if i = 2 then y else 0) 2 = 0 :=
  (control_two _ _ x y rfl rfl rfl rfl rfl rfl).1

example (x y : F) (a b : ℕ → F) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0) (ha3 : a 3 = -1)
    (ha4 : a 4 = x) (hb0 : b 0 = 1) (hb1 : b 1 = 0) (hb2 : b 2 = -1) (hb3 : b 3 = 1)
    (hb4 : b 4 = y) : E17 (-1) a b 4 = 0 ∧ E5 (-1) a b 4 = 0 :=
  control_four a b x y ha0 ha1 ha2 ha3 ha4 hb0 hb1 hb2 hb3 hb4

example (x y : F) (a b : ℕ → F) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0) (ha3 : a 3 = -1)
    (ha4 : a 4 = 0) (ha5 : a 5 = 0) (ha6 : a 6 = x) (hb0 : b 0 = 1) (hb1 : b 1 = 0)
    (hb2 : b 2 = -1) (hb3 : b 3 = 1) (hb4 : b 4 = 0) (hb5 : b 5 = 0) (hb6 : b 6 = y) :
    E17 (-1) a b 6 = 0 ∧ E5 (-1) a b 6 = 0 :=
  control_six a b x y ha0 ha1 ha2 ha3 ha4 ha5 ha6 hb0 hb1 hb2 hb3 hb4 hb5 hb6

/-! Degree one holds exactly over any commutative ring, e.g. `ℤ`. -/

example (r x y : ℤ) (a b : ℕ → ℤ) (ha0 : a 0 = 1) (hb0 : b 0 = 1) (ha1 : a 1 = x)
    (hb1 : b 1 = y) : E17 r a b 1 = (1 - r) * (4 * x - y - 2) :=
  (step_one_generic r a b x y ha0 hb0 ha1 hb1).1

/-! Axioms. -/

#print axioms rr_pow
#print axioms rr_pow_six
#print axioms factor_table
#print axioms one_sub_rr_pow_two_mul_eps
#print axioms one_sub_rr_pow_four_mul_eps
#print axioms factor_inj
#print axioms factor_two_four_ne_zero
#print axioms det_ne_zero
#print axioms solve
#print axioms step_one_generic
#print axioms step_one
#print axioms step_two
#print axioms step_three
#print axioms step_four
#print axioms step_five
#print axioms defect_six
#print axioms forced_one
#print axioms forced_two
#print axioms forced_three
#print axioms forced_four
#print axioms forced_five
#print axioms forced_through_five
#print axioms periodic_six
#print axioms nonbase_four
#print axioms control_two
#print axioms control_four
#print axioms control_six
