import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.CharP.Defs
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # The order-six finite calculation (`INNER-SPEH-PERIODIC-TESTS.md`, §9)

This file checks only the finite calculation of §9.1 and §9.4. It does not
prove the arithmetic reduction, the integral induction of §§3–5, or the
descent statements of §§9.2–9.3.

**Ring.** `A = k[δ]/δ²` is `DualNumber k` for a field `k` of characteristic
three, and `r = -1 + δ`.
* `rr_pow_fst`, `rr_pow_snd`: `r^d = (-1)^d (1 - dδ)`.
* `rr_pow_six`: `r^6 = 1`.
* The table of `1 - r^d`, for `d = 1, …, 6`.
* `one_sub_rr_pow_two_mul_eps`, `one_sub_rr_pow_four_mul_eps`: the factors
  for `d = 2, 4` kill `δ`.
* `factor_inj`: multiplication by `1 - r^d` is injective on the constant copy
  `k ⊂ A` whenever `6 ∤ d`, in particular for `d = 2, 4`.

**Recurrence (R2).** The two defects `E₁₇`, `E₅` are defined over any
commutative ring `S` with a parameter `r`. Series are coefficient sequences
`ℕ → S`, and `1/a` is computed recursively, assuming `a₀ = 1`.

* `step_d` (`d = 1, …, 5`): given the earlier coefficients, the degree-`d`
  defects have the affine form of (R1) in the new base-valued coefficients
  `x = a_d`, `y = b_d`:
  `(E₁₇, E₅)_d = (s_d, t_d) + (1 - r^d) [[-(d+1), -d], [-d, d-1]] (x, y)`.
  The constants `s_d`, `t_d` are computed, not assumed.
* `solve`: the (R1) determinant `1 - 2d²` is never zero in characteristic
  three. With `factor_inj`, each step has at most one base-valued solution.
* `forced_d`: the solution is the displayed one.
* `forced_through_five`: for base-valued `a, b` with `a₀ = b₀ = 1`, the
  defects vanish through degree five exactly when `a = 1 - x - x³` and
  `b = 1 - x² + x³` through degree five.
* `defect_six`: for those series, `(E₁₇, E₅)₆ = (δ, -δ)`, for arbitrary
  `A`-valued sixth coefficients.

**Controls.** With `δ = 0` (`S = k`, `r = -1`), the degree-two and
degree-four equations hold for every choice of the new coefficients, and the
degree-six defect vanishes (`control_*`). With `A`-valued unknowns the
degree-four equations have the extra solution `a₄ = δ` (`nonbase_four`). -/

namespace ReductiveReciprocity.JLPeriodicSix

open TrivSqZeroExt

/-! ### The recurrence over any commutative ring -/

section Generic
variable {S : Type*} [CommRing S]

/-- Product of two series, coefficientwise. -/
def mulS (f g : ℕ → S) (i : ℕ) : S := ∑ j ∈ Finset.range (i + 1), f j * g (i - j)

/-- The inverse series, assuming `f 0 = 1`. -/
def invS (f : ℕ → S) : ℕ → S
  | 0 => 1
  | n + 1 => -∑ j ∈ Finset.range (n + 1), f (j + 1) * invS f (n - j)
decreasing_by omega

/-- Multiplication by `x`. -/
def xS (f : ℕ → S) : ℕ → S
  | 0 => 0
  | i + 1 => f i

/-- `D = x d/dx`. -/
def DS (f : ℕ → S) (i : ℕ) : S := (i : S) * f i

/-- `Δf = f(x) - f(rx)`. -/
def dS (r : S) (f : ℕ → S) (i : ℕ) : S := (1 - r ^ i) * f i

/-- `Σf = f(x) + f(rx)`. -/
def sS (r : S) (f : ℕ → S) (i : ℕ) : S := (1 + r ^ i) * f i

/-- `M = a - x/a` (and `L` for `b`). -/
def Mser (a : ℕ → S) : ℕ → S := a - xS (invS a)
/-- `N = a + x/a` (and `C` for `b`). -/
def Nser (a : ℕ → S) : ℕ → S := a + xS (invS a)
/-- `H = -Da/a` (and `J` for `b`). -/
def Hser (a : ℕ → S) : ℕ → S := -mulS (DS a) (invS a)

/-- `E₁₇ = ΔJ + ΣC ΔM - ΣL ΔH`. -/
def E17 (r : S) (a b : ℕ → S) : ℕ → S :=
  dS r (Hser b) + mulS (sS r (Nser b)) (dS r (Mser a)) - mulS (sS r (Mser b)) (dS r (Hser a))

/-- `F_* = ΔL ΔM - ΔC ΔH`. -/
def Fstar (r : S) (a b : ℕ → S) : ℕ → S :=
  mulS (dS r (Mser b)) (dS r (Mser a)) - mulS (dS r (Nser b)) (dS r (Hser a))

/-- `E₅ = DΔC + F_* ΔC + ΔH + ΣN ΔL`. -/
def E5 (r : S) (a b : ℕ → S) : ℕ → S :=
  DS (dS r (Nser b)) + mulS (Fstar r a b) (dS r (Nser b)) + dS r (Hser a) +
    mulS (sS r (Nser a)) (dS r (Mser b))

/-- In degree zero both defects vanish identically. -/
theorem degree_zero (r : S) (a b : ℕ → S) : E17 r a b 0 = 0 ∧ E5 r a b 0 = 0 := by
  constructor <;> simp [E17, E5, Fstar, mulS, DS, dS, sS]

/-- Degree one, exactly, over any commutative ring. -/
theorem step_one_generic (r : S) (a b : ℕ → S) (x y : S) (ha0 : a 0 = 1) (hb0 : b 0 = 1)
    (ha1 : a 1 = x) (hb1 : b 1 = y) :
    E17 r a b 1 = (1 - r) * (4 * x - y - 2) ∧ E5 r a b 1 = (1 - r) * (3 * y - x - 1) := by
  constructor <;>
  simp [E17, E5, Fstar, mulS, invS, xS, DS, dS, sS, Mser, Nser, Hser, Finset.sum_range_succ,
    ha0, hb0, ha1, hb1] <;> ring

end Generic

/-! ### Characteristic three -/

section CharThree
variable {k : Type*} [Field k] [CharP k 3]

theorem three_eq_zero : (3 : k) = 0 := by exact_mod_cast CharP.cast_eq_zero k 3

theorem two_ne_zero' : (2 : k) ≠ 0 := by
  intro h
  exact one_ne_zero (by linear_combination three_eq_zero (k := k) - h : (1 : k) = 0)

/-- Reduce a numeral modulo three. -/
theorem ofNat_red (n : ℕ) [n.AtLeastTwo] (_h : 3 ≤ n) :
    (OfNat.ofNat n : k) = ((n % 3 : ℕ) : k) := by
  have e : (OfNat.ofNat n : k) = ((n : ℕ) : k) := (Nat.cast_ofNat).symm
  rw [e]
  conv_lhs => rw [← Nat.mod_add_div n 3]
  push_cast
  rw [three_eq_zero]
  ring

theorem two_eq_neg_one : (2 : k) = -1 := by linear_combination three_eq_zero (k := k)

/-- Normalize a polynomial identity in characteristic three. -/
macro "mod3" : tactic => `(tactic| (
  (try rw [← sub_eq_zero])
  (try ring_nf)
  (try simp (disch := norm_num) only [ofNat_red, two_eq_neg_one, Nat.reduceMod, Nat.cast_ofNat,
    Nat.cast_zero, Nat.cast_one])
  (try ring_nf)
  (try simp (disch := norm_num) only [ofNat_red, two_eq_neg_one, Nat.reduceMod, Nat.cast_ofNat,
    Nat.cast_zero, Nat.cast_one])
  (try ring_nf)))

/-- `1 - 2d²` (the (R1) determinant) is never zero in characteristic three. -/
theorem det_ne_zero (d : ℕ) : (1 - 2 * (d : k) ^ 2) ≠ 0 := by
  have e : (1 - 2 * (d : k) ^ 2) = ((1 + d ^ 2 : ℕ) : k) := by
    push_cast
    linear_combination (-(d : k) ^ 2) * three_eq_zero (k := k)
  rw [e, Ne, CharP.cast_eq_zero_iff k 3]
  intro h
  have h' := Nat.mod_eq_zero_of_dvd h
  rw [Nat.add_mod, Nat.pow_mod] at h'
  rcases (by omega : d % 3 = 0 ∨ d % 3 = 1 ∨ d % 3 = 2) with h3 | h3 | h3 <;>
    rw [h3] at h' <;> norm_num at h'

/-! ### The dual numbers -/

/-- `A = k[δ]/δ²`. -/
abbrev A (k : Type*) [Field k] := DualNumber k

/-- `δ`. -/
abbrev eps : A k := DualNumber.eps

/-- `r = -1 + δ`. -/
def rr : A k := -1 + eps

omit [CharP k 3] in
theorem rr_pow_fst (d : ℕ) : (rr ^ d : A k).fst = (-1) ^ d := by
  rw [fst_pow]; simp [rr, eps]

omit [CharP k 3] in
theorem rr_pow_snd (d : ℕ) : (rr ^ d : A k).snd = -((-1 : k) ^ d * (d : k)) := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [pow_succ, snd_mul, rr_pow_fst, ih]
    simp [rr, eps]
    ring

omit [CharP k 3] in
/-- `r^d = (-1)^d (1 - dδ)`. -/
theorem rr_pow (d : ℕ) :
    (rr ^ d : A k) = inl ((-1 : k) ^ d) - inl ((-1 : k) ^ d * (d : k)) * eps := by
  ext
  · simp [rr_pow_fst, -fst_pow, eps]
  · simp [rr_pow_snd, -snd_pow, eps]

theorem rr_pow_six : (rr ^ 6 : A k) = 1 := by
  ext
  · rw [rr_pow_fst]; norm_num
  · rw [rr_pow_snd]; simp; linear_combination 2 * three_eq_zero (k := k)

/-- The table of `1 - r^d`, `d = 1, …, 6`. -/
theorem factor_table :
    (1 - rr ^ 1 : A k) = inl 2 - eps ∧ (1 - rr ^ 2 : A k) = inl 2 * eps ∧ (1 - rr ^ 3 : A k) = inl 2 ∧
      (1 - rr ^ 4 : A k) = eps ∧ (1 - rr ^ 5 : A k) = inl 2 - inl 2 * eps ∧ (1 - rr ^ 6 : A k) = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext <;>
    simp [rr_pow_fst, rr_pow_snd, -fst_pow, -snd_pow, -pow_one, eps] <;> mod3

theorem one_sub_rr_pow_two_mul_eps : (1 - rr ^ 2 : A k) * eps = 0 := by
  rw [factor_table.2.1, mul_assoc, DualNumber.eps_mul_eps, mul_zero]

theorem one_sub_rr_pow_four_mul_eps : (1 - rr ^ 4 : A k) * eps = 0 := by
  rw [factor_table.2.2.2.1, DualNumber.eps_mul_eps]

omit [CharP k 3] in
theorem eps_ne_zero : (eps : A k) ≠ 0 := by
  intro h
  have := congrArg snd h
  simp [eps] at this

/-- **Injectivity on the base.** If `6 ∤ d`, multiplication by `1 - r^d` is
injective on the constant copy of `k`. -/
theorem factor_inj {d : ℕ} (hd : ¬ 6 ∣ d) {u : k} (h : (1 - rr ^ d : A k) * inl u = 0) :
    u = 0 := by
  have h1 := congrArg fst h
  have h2 := congrArg snd h
  simp only [fst_mul, snd_mul, fst_sub, snd_sub, fst_one, snd_one, rr_pow_fst, rr_pow_snd,
    fst_inl, snd_inl, smul_eq_mul, MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op, fst_zero,
    snd_zero, mul_zero, zero_add] at h1 h2
  rcases Nat.even_or_odd d with he | ho
  · rw [he.neg_one_pow] at h2
    have hd3 : (d : k) ≠ 0 := by
      rw [Ne, CharP.cast_eq_zero_iff k 3]
      intro h3
      exact hd (Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide) (even_iff_two_dvd.1 he) h3)
    have : (d : k) * u = 0 := by linear_combination h2
    exact (mul_eq_zero.1 this).resolve_left hd3
  · rw [ho.neg_one_pow] at h1
    have : (2 : k) * u = 0 := by linear_combination h1
    exact (mul_eq_zero.1 this).resolve_left two_ne_zero'

/-- Nonzero zero-divisors: the factors for `d = 2, 4` are nonzero. -/
theorem factor_two_four_ne_zero : (1 - rr ^ 2 : A k) ≠ 0 ∧ (1 - rr ^ 4 : A k) ≠ 0 := by
  constructor <;> intro h
  · exact one_ne_zero (factor_inj (d := 2) (by norm_num) (u := (1 : k)) (by rw [h, zero_mul]))
  · exact one_ne_zero (factor_inj (d := 4) (by norm_num) (u := (1 : k)) (by rw [h, zero_mul]))

/-! ### The (R1) system -/

/-- First row of (R1): `-(d+1)x - dy`. -/
def rowA (d : ℕ) (x y : k) : k := -((d : k) + 1) * x - (d : k) * y
/-- Second row of (R1): `-dx + (d-1)y`. -/
def rowB (d : ℕ) (x y : k) : k := -(d : k) * x + ((d : k) - 1) * y

/-- **Uniqueness of each step.** For `6 ∤ d`, an affine system of the form (R1)
has at most one base-valued solution; if `(x₀, y₀)` solves it, it is the
solution. -/
theorem solve {d : ℕ} (hd : ¬ 6 ∣ d) (s t : A k) (x₀ y₀ : k)
    (h₀ : s + (1 - rr ^ d) * inl (rowA d x₀ y₀) = 0)
    (h₀' : t + (1 - rr ^ d) * inl (rowB d x₀ y₀) = 0) (x y : k) :
    (s + (1 - rr ^ d) * inl (rowA d x y) = 0 ∧ t + (1 - rr ^ d) * inl (rowB d x y) = 0) ↔
      x = x₀ ∧ y = y₀ := by
  constructor
  · rintro ⟨h, h'⟩
    have e1 : rowA d x y - rowA d x₀ y₀ = 0 := factor_inj hd (by
      rw [inl_sub, mul_sub]; linear_combination h - h₀)
    have e2 : rowB d x y - rowB d x₀ y₀ = 0 := factor_inj hd (by
      rw [inl_sub, mul_sub]; linear_combination h' - h₀')
    simp only [rowA, rowB] at e1 e2
    have hdet := det_ne_zero (k := k) d
    constructor
    · have : (1 - 2 * (d : k) ^ 2) * (x - x₀) = 0 := by
        linear_combination ((d : k) - 1) * e1 + (d : k) * e2
      exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left hdet)
    · have : (1 - 2 * (d : k) ^ 2) * (y - y₀) = 0 := by
        linear_combination (d : k) * e1 - ((d : k) + 1) * e2
      exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left hdet)
  · rintro ⟨rfl, rfl⟩
    exact ⟨h₀, h₀'⟩

/-! ### The steps, from the recurrence -/

/-- Unfold the recurrence and compare components. -/
macro "jl_unfold" : tactic => `(tactic| (
  simp only [E17, E5, Fstar, mulS, invS, xS, DS, dS, sS, Mser, Nser, Hser, Finset.sum_range_succ,
    Finset.sum_range_zero, Pi.add_apply, Pi.sub_apply, Pi.neg_apply, Nat.reduceSub, Nat.reduceAdd,
    zero_add, rr, rowA, rowB, *]
  all_goals (ext <;> simp [pow_succ, -Nat.cast_ofNat, fst_natCast, snd_natCast] <;> mod3)))

/-- Degree one: `(s₁, t₁) = (1 - r)(-2, -1)`. -/
theorem step_one (a b : ℕ → A k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = inl x)
    (hb0 : b 0 = 1) (hb1 : b 1 = inl y) :
    E17 rr a b 1 = (1 - rr) * inl (-2) + (1 - rr ^ 1) * inl (rowA 1 x y) ∧
      E5 rr a b 1 = (1 - rr) * inl (-1) + (1 - rr ^ 1) * inl (rowB 1 x y) := by
  constructor <;> jl_unfold

set_option maxHeartbeats 1000000 in
/-- Degree two: `(s₂, t₂) = (-δ, -δ)`. -/
theorem step_two (a b : ℕ → A k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = inl x)
    (hb0 : b 0 = 1) (hb1 : b 1 = 0) (hb2 : b 2 = inl y) :
    E17 rr a b 2 = -eps + (1 - rr ^ 2) * inl (rowA 2 x y) ∧
      E5 rr a b 2 = -eps + (1 - rr ^ 2) * inl (rowB 2 x y) := by
  constructor <;> jl_unfold

set_option maxHeartbeats 2000000 in
/-- Degree three: `(s₃, t₃) = (1, -1)`. -/
theorem step_three (a b : ℕ → A k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0)
    (ha3 : a 3 = inl x) (hb0 : b 0 = 1) (hb1 : b 1 = 0) (hb2 : b 2 = -1) (hb3 : b 3 = inl y) :
    E17 rr a b 3 = 1 + (1 - rr ^ 3) * inl (rowA 3 x y) ∧
      E5 rr a b 3 = -1 + (1 - rr ^ 3) * inl (rowB 3 x y) := by
  constructor <;> jl_unfold

set_option maxHeartbeats 2000000 in
/-- Degree four: `(s₄, t₄) = (0, 0)`. -/
theorem step_four (a b : ℕ → A k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0)
    (ha3 : a 3 = -1) (ha4 : a 4 = inl x) (hb0 : b 0 = 1) (hb1 : b 1 = 0) (hb2 : b 2 = -1)
    (hb3 : b 3 = 1) (hb4 : b 4 = inl y) :
    E17 rr a b 4 = 0 + (1 - rr ^ 4) * inl (rowA 4 x y) ∧
      E5 rr a b 4 = 0 + (1 - rr ^ 4) * inl (rowB 4 x y) := by
  constructor <;> jl_unfold

set_option maxHeartbeats 3000000 in
/-- Degree five: `(s₅, t₅) = (0, 0)`. -/
theorem step_five (a b : ℕ → A k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0)
    (ha3 : a 3 = -1) (ha4 : a 4 = 0) (ha5 : a 5 = inl x) (hb0 : b 0 = 1) (hb1 : b 1 = 0)
    (hb2 : b 2 = -1) (hb3 : b 3 = 1) (hb4 : b 4 = 0) (hb5 : b 5 = inl y) :
    E17 rr a b 5 = 0 + (1 - rr ^ 5) * inl (rowA 5 x y) ∧
      E5 rr a b 5 = 0 + (1 - rr ^ 5) * inl (rowB 5 x y) := by
  constructor <;> jl_unfold

set_option maxHeartbeats 4000000 in
/-- **Degree six.** After the forced coefficients, the defect is `(δ, -δ)` for
arbitrary `A`-valued sixth coefficients. -/
theorem defect_six (a b : ℕ → A k) (X Y : A k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0)
    (ha3 : a 3 = -1) (ha4 : a 4 = 0) (ha5 : a 5 = 0) (ha6 : a 6 = X) (hb0 : b 0 = 1)
    (hb1 : b 1 = 0) (hb2 : b 2 = -1) (hb3 : b 3 = 1) (hb4 : b 4 = 0) (hb5 : b 5 = 0)
    (hb6 : b 6 = Y) :
    E17 rr a b 6 = eps ∧ E5 rr a b 6 = -eps := by
  constructor <;> jl_unfold

/-! ### The forced coefficients -/

/-- Evaluate a small closed identity in `A`. -/
macro "jl_small" : tactic => `(tactic| (
  simp only [rowA, rowB, rr]
  ext <;> simp [pow_succ, -Nat.cast_ofNat] <;> mod3))

theorem forced_one (a b : ℕ → A k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = inl x)
    (hb0 : b 0 = 1) (hb1 : b 1 = inl y) :
    (E17 rr a b 1 = 0 ∧ E5 rr a b 1 = 0) ↔ x = -1 ∧ y = 0 := by
  obtain ⟨e1, e2⟩ := step_one a b x y ha0 ha1 hb0 hb1
  rw [e1, e2, pow_one]
  rw [← pow_one (rr : A k)]
  exact solve (d := 1) (by norm_num) _ _ (-1) 0 (by jl_small) (by jl_small) x y

theorem forced_two (a b : ℕ → A k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = inl x)
    (hb0 : b 0 = 1) (hb1 : b 1 = 0) (hb2 : b 2 = inl y) :
    (E17 rr a b 2 = 0 ∧ E5 rr a b 2 = 0) ↔ x = 0 ∧ y = -1 := by
  obtain ⟨e1, e2⟩ := step_two a b x y ha0 ha1 ha2 hb0 hb1 hb2
  rw [e1, e2]
  exact solve (d := 2) (by norm_num) _ _ 0 (-1) (by jl_small) (by jl_small) x y

theorem forced_three (a b : ℕ → A k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0)
    (ha3 : a 3 = inl x) (hb0 : b 0 = 1) (hb1 : b 1 = 0) (hb2 : b 2 = -1) (hb3 : b 3 = inl y) :
    (E17 rr a b 3 = 0 ∧ E5 rr a b 3 = 0) ↔ x = -1 ∧ y = 1 := by
  obtain ⟨e1, e2⟩ := step_three a b x y ha0 ha1 ha2 ha3 hb0 hb1 hb2 hb3
  rw [e1, e2]
  exact solve (d := 3) (by norm_num) _ _ (-1) 1 (by jl_small) (by jl_small) x y

theorem forced_four (a b : ℕ → A k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0)
    (ha3 : a 3 = -1) (ha4 : a 4 = inl x) (hb0 : b 0 = 1) (hb1 : b 1 = 0) (hb2 : b 2 = -1)
    (hb3 : b 3 = 1) (hb4 : b 4 = inl y) :
    (E17 rr a b 4 = 0 ∧ E5 rr a b 4 = 0) ↔ x = 0 ∧ y = 0 := by
  obtain ⟨e1, e2⟩ := step_four a b x y ha0 ha1 ha2 ha3 ha4 hb0 hb1 hb2 hb3 hb4
  rw [e1, e2]
  exact solve (d := 4) (by norm_num) _ _ 0 0 (by jl_small) (by jl_small) x y

theorem forced_five (a b : ℕ → A k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0)
    (ha3 : a 3 = -1) (ha4 : a 4 = 0) (ha5 : a 5 = inl x) (hb0 : b 0 = 1) (hb1 : b 1 = 0)
    (hb2 : b 2 = -1) (hb3 : b 3 = 1) (hb4 : b 4 = 0) (hb5 : b 5 = inl y) :
    (E17 rr a b 5 = 0 ∧ E5 rr a b 5 = 0) ↔ x = 0 ∧ y = 0 := by
  obtain ⟨e1, e2⟩ := step_five a b x y ha0 ha1 ha2 ha3 ha4 ha5 hb0 hb1 hb2 hb3 hb4 hb5
  rw [e1, e2]
  exact solve (d := 5) (by norm_num) _ _ 0 0 (by jl_small) (by jl_small) x y

/-- **The forced series.** Let `a, b` have constant term one and base-valued
coefficients `α i`, `β i` in degrees `1, …, 5`. The defects vanish in degrees
`0, …, 5` exactly when `α = (-1, 0, -1, 0, 0)` and `β = (0, -1, 1, 0, 0)`,
i.e. `a = 1 - x - x³`, `b = 1 - x² + x³` through degree five. -/
theorem forced_through_five (a b : ℕ → A k) (α β : ℕ → k) (ha0 : a 0 = 1) (hb0 : b 0 = 1)
    (ha : ∀ i, 1 ≤ i → i ≤ 5 → a i = inl (α i)) (hb : ∀ i, 1 ≤ i → i ≤ 5 → b i = inl (β i)) :
    (∀ d ≤ 5, E17 rr a b d = 0 ∧ E5 rr a b d = 0) ↔
      (α 1 = -1 ∧ α 2 = 0 ∧ α 3 = -1 ∧ α 4 = 0 ∧ α 5 = 0) ∧
        (β 1 = 0 ∧ β 2 = -1 ∧ β 3 = 1 ∧ β 4 = 0 ∧ β 5 = 0) := by
  have a1 := ha 1 le_rfl (by norm_num); have a2 := ha 2 (by norm_num) (by norm_num)
  have a3 := ha 3 (by norm_num) (by norm_num); have a4 := ha 4 (by norm_num) (by norm_num)
  have a5 := ha 5 (by norm_num) le_rfl
  have b1 := hb 1 le_rfl (by norm_num); have b2 := hb 2 (by norm_num) (by norm_num)
  have b3 := hb 3 (by norm_num) (by norm_num); have b4 := hb 4 (by norm_num) (by norm_num)
  have b5 := hb 5 (by norm_num) le_rfl
  constructor
  · intro h
    obtain ⟨x1, y1⟩ := (forced_one a b _ _ ha0 a1 hb0 b1).1 (h 1 (by norm_num))
    have a1' : a 1 = -1 := by rw [a1, x1, inl_neg, inl_one]
    have b1' : b 1 = 0 := by rw [b1, y1, inl_zero]
    obtain ⟨x2, y2⟩ := (forced_two a b _ _ ha0 a1' a2 hb0 b1' b2).1 (h 2 (by norm_num))
    have a2' : a 2 = 0 := by rw [a2, x2, inl_zero]
    have b2' : b 2 = -1 := by rw [b2, y2, inl_neg, inl_one]
    obtain ⟨x3, y3⟩ := (forced_three a b _ _ ha0 a1' a2' a3 hb0 b1' b2' b3).1 (h 3 (by norm_num))
    have a3' : a 3 = -1 := by rw [a3, x3, inl_neg, inl_one]
    have b3' : b 3 = 1 := by rw [b3, y3, inl_one]
    obtain ⟨x4, y4⟩ :=
      (forced_four a b _ _ ha0 a1' a2' a3' a4 hb0 b1' b2' b3' b4).1 (h 4 (by norm_num))
    have a4' : a 4 = 0 := by rw [a4, x4, inl_zero]
    have b4' : b 4 = 0 := by rw [b4, y4, inl_zero]
    obtain ⟨x5, y5⟩ :=
      (forced_five a b _ _ ha0 a1' a2' a3' a4' a5 hb0 b1' b2' b3' b4' b5).1 (h 5 le_rfl)
    exact ⟨⟨x1, x2, x3, x4, x5⟩, ⟨y1, y2, y3, y4, y5⟩⟩
  · rintro ⟨⟨x1, x2, x3, x4, x5⟩, ⟨y1, y2, y3, y4, y5⟩⟩ d hd
    have a1' : a 1 = -1 := by rw [a1, x1, inl_neg, inl_one]
    have b1' : b 1 = 0 := by rw [b1, y1, inl_zero]
    have a2' : a 2 = 0 := by rw [a2, x2, inl_zero]
    have b2' : b 2 = -1 := by rw [b2, y2, inl_neg, inl_one]
    have a3' : a 3 = -1 := by rw [a3, x3, inl_neg, inl_one]
    have b3' : b 3 = 1 := by rw [b3, y3, inl_one]
    have a4' : a 4 = 0 := by rw [a4, x4, inl_zero]
    have b4' : b 4 = 0 := by rw [b4, y4, inl_zero]
    interval_cases d
    · exact degree_zero _ _ _
    · exact (forced_one a b _ _ ha0 a1 hb0 b1).2 ⟨x1, y1⟩
    · exact (forced_two a b _ _ ha0 a1' a2 hb0 b1' b2).2 ⟨x2, y2⟩
    · exact (forced_three a b _ _ ha0 a1' a2' a3 hb0 b1' b2' b3).2 ⟨x3, y3⟩
    · exact (forced_four a b _ _ ha0 a1' a2' a3' a4 hb0 b1' b2' b3' b4).2 ⟨x4, y4⟩
    · exact (forced_five a b _ _ ha0 a1' a2' a3' a4' a5 hb0 b1' b2' b3' b4' b5).2 ⟨x5, y5⟩

/-- **The order-six calculation.** If base-valued `a, b` with constant term
one have vanishing defects through degree five, then the degree-six defect
is `(δ, -δ) ≠ 0`, whatever the (even `A`-valued) sixth coefficients. -/
theorem periodic_six (a b : ℕ → A k) (α β : ℕ → k) (ha0 : a 0 = 1) (hb0 : b 0 = 1)
    (ha : ∀ i, 1 ≤ i → i ≤ 5 → a i = inl (α i)) (hb : ∀ i, 1 ≤ i → i ≤ 5 → b i = inl (β i))
    (h : ∀ d ≤ 5, E17 rr a b d = 0 ∧ E5 rr a b d = 0) :
    E17 rr a b 6 = eps ∧ E5 rr a b 6 = -eps ∧ (eps : A k) ≠ 0 := by
  obtain ⟨⟨x1, x2, x3, x4, x5⟩, ⟨y1, y2, y3, y4, y5⟩⟩ :=
    (forced_through_five a b α β ha0 hb0 ha hb).1 h
  have e : ∀ {i : ℕ} {v : k}, 1 ≤ i → i ≤ 5 → (∀ j, 1 ≤ j → j ≤ 5 → a j = inl (α j)) →
      α i = v → a i = inl v := fun h1 h2 h3 h4 => by rw [h3 _ h1 h2, h4]
  obtain ⟨d1, d2⟩ := defect_six a b (a 6) (b 6) ha0
    (by rw [ha 1 le_rfl (by norm_num), x1, inl_neg, inl_one])
    (by rw [ha 2 (by norm_num) (by norm_num), x2, inl_zero])
    (by rw [ha 3 (by norm_num) (by norm_num), x3, inl_neg, inl_one])
    (by rw [ha 4 (by norm_num) (by norm_num), x4, inl_zero])
    (by rw [ha 5 (by norm_num) le_rfl, x5, inl_zero]) rfl hb0
    (by rw [hb 1 le_rfl (by norm_num), y1, inl_zero])
    (by rw [hb 2 (by norm_num) (by norm_num), y2, inl_neg, inl_one])
    (by rw [hb 3 (by norm_num) (by norm_num), y3, inl_one])
    (by rw [hb 4 (by norm_num) (by norm_num), y4, inl_zero])
    (by rw [hb 5 (by norm_num) le_rfl, y5, inl_zero]) rfl
  exact ⟨d1, d2, eps_ne_zero⟩

/-! ### Controls -/

set_option maxHeartbeats 2000000 in
/-- With `A`-valued unknowns the degree-four equations do not force the
coefficients: `a₄ = δ`, `b₄ = 0` is a second solution. -/
theorem nonbase_four (a b : ℕ → A k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0)
    (ha3 : a 3 = -1) (ha4 : a 4 = eps) (hb0 : b 0 = 1) (hb1 : b 1 = 0) (hb2 : b 2 = -1)
    (hb3 : b 3 = 1) (hb4 : b 4 = 0) :
    E17 rr a b 4 = 0 ∧ E5 rr a b 4 = 0 := by
  constructor <;> jl_unfold

end CharThree

section Control
variable {k : Type*} [Field k] [CharP k 3]

/-- Normalize after unfolding, in `k` itself. -/
macro "jl_unfold_k" : tactic => `(tactic| (
  simp only [E17, E5, Fstar, mulS, invS, xS, DS, dS, sS, Mser, Nser, Hser, Finset.sum_range_succ,
    Finset.sum_range_zero, Pi.add_apply, Pi.sub_apply, Pi.neg_apply, Nat.reduceSub, Nat.reduceAdd,
    zero_add, *]
  all_goals (simp [pow_succ]; mod3)))

omit [CharP k 3] in
set_option maxHeartbeats 1000000 in
/-- **Control `δ → 0`, degree two.** Over `k` with `r = -1` the degree-two
equations hold for every `a₂, b₂`: nothing is forced. -/
theorem control_two (a b : ℕ → k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = x)
    (hb0 : b 0 = 1) (hb1 : b 1 = 0) (hb2 : b 2 = y) :
    E17 (-1) a b 2 = 0 ∧ E5 (-1) a b 2 = 0 := by
  constructor <;> jl_unfold_k

omit [CharP k 3] in
set_option maxHeartbeats 2000000 in
/-- **Control `δ → 0`, degree four.** Nothing is forced either. -/
theorem control_four (a b : ℕ → k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0)
    (ha3 : a 3 = -1) (ha4 : a 4 = x) (hb0 : b 0 = 1) (hb1 : b 1 = 0) (hb2 : b 2 = -1)
    (hb3 : b 3 = 1) (hb4 : b 4 = y) :
    E17 (-1) a b 4 = 0 ∧ E5 (-1) a b 4 = 0 := by
  constructor <;> jl_unfold_k

omit [CharP k 3] in
set_option maxHeartbeats 4000000 in
/-- **Control `δ → 0`, degree six.** The degree-six defect vanishes. -/
theorem control_six (a b : ℕ → k) (x y : k) (ha0 : a 0 = 1) (ha1 : a 1 = -1) (ha2 : a 2 = 0)
    (ha3 : a 3 = -1) (ha4 : a 4 = 0) (ha5 : a 5 = 0) (ha6 : a 6 = x) (hb0 : b 0 = 1)
    (hb1 : b 1 = 0) (hb2 : b 2 = -1) (hb3 : b 3 = 1) (hb4 : b 4 = 0) (hb5 : b 5 = 0)
    (hb6 : b 6 = y) :
    E17 (-1) a b 6 = 0 ∧ E5 (-1) a b 6 = 0 := by
  constructor <;> jl_unfold_k

end Control

end ReductiveReciprocity.JLPeriodicSix
