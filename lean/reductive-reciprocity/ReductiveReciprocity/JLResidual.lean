import Mathlib.Data.ZMod.Basic
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Tactic.Ring

/-! Finite arithmetic behind the six residual coordinates of the JL monodromy note
(`research/reductive-reciprocity/jl-monodromy/jl-monodromy.tex`, §9.1).

We work in `ZMod m [√D]`, i.e. pairs `a + b√D` over `ZMod m`, and check:

* the conjugate ratios `x / x̄` of the table generators, with the norm of each
  generator a unit modulo `m` (so the denominator `x̄` is a unit);
* the eighth powers modulo nine on axes 1 (`D = -1`) and 3 (`D = 2`), and that
  the eighth power of every unit cube there is one, so these ratios are noncubes;
* the two middle ratios, their product and quotient modulo nine for `D = 6`, and the
  cube test: every unit cube modulo nine in `ZMod 9 [√6]` is `±1`;
* the regression `√-2 ≡ 5 mod 9` giving `ζ = (-1 + √6/√-2)/2 = 4 + √6`, which is the
  product of the middle ratios, while the other sign `√-2 ≡ 4` gives `ζ⁻¹ = 4 + 8√6`;
* the sixth powers at seventeen (axis 2) and second powers at five (axis 3).

Only residual arithmetic is formalized; no global Kummer, Selmer or modularity
statement is made. -/

namespace ReductiveReciprocity.JLResidual

/-- `a + b√D` with coefficients in `ZMod m`. -/
@[ext]
structure QR (m : ℕ) (D : ℤ) where
  re : ZMod m
  im : ZMod m
  deriving DecidableEq

namespace QR

variable {m : ℕ} {D : ℤ}

instance : Zero (QR m D) := ⟨⟨0, 0⟩⟩
instance : One (QR m D) := ⟨⟨1, 0⟩⟩
instance : Add (QR m D) := ⟨fun x y => ⟨x.re + y.re, x.im + y.im⟩⟩
instance : Neg (QR m D) := ⟨fun x => ⟨-x.re, -x.im⟩⟩
instance : Sub (QR m D) := ⟨fun x y => ⟨x.re - y.re, x.im - y.im⟩⟩
instance : Mul (QR m D) :=
  ⟨fun x y => ⟨x.re * y.re + (D : ZMod m) * x.im * y.im, x.re * y.im + x.im * y.re⟩⟩
instance : NatCast (QR m D) := ⟨fun n => ⟨n, 0⟩⟩
instance : IntCast (QR m D) := ⟨fun n => ⟨n, 0⟩⟩
instance : SMul ℕ (QR m D) := ⟨fun n x => ⟨n • x.re, n • x.im⟩⟩
instance : SMul ℤ (QR m D) := ⟨fun n x => ⟨n • x.re, n • x.im⟩⟩

@[simp] theorem zero_re : (0 : QR m D).re = 0 := rfl
@[simp] theorem zero_im : (0 : QR m D).im = 0 := rfl
@[simp] theorem one_re : (1 : QR m D).re = 1 := rfl
@[simp] theorem one_im : (1 : QR m D).im = 0 := rfl
@[simp] theorem add_re (x y : QR m D) : (x + y).re = x.re + y.re := rfl
@[simp] theorem add_im (x y : QR m D) : (x + y).im = x.im + y.im := rfl
@[simp] theorem neg_re (x : QR m D) : (-x).re = -x.re := rfl
@[simp] theorem neg_im (x : QR m D) : (-x).im = -x.im := rfl
@[simp] theorem sub_re (x y : QR m D) : (x - y).re = x.re - y.re := rfl
@[simp] theorem sub_im (x y : QR m D) : (x - y).im = x.im - y.im := rfl
@[simp] theorem mul_re (x y : QR m D) :
    (x * y).re = x.re * y.re + (D : ZMod m) * x.im * y.im := rfl
@[simp] theorem mul_im (x y : QR m D) : (x * y).im = x.re * y.im + x.im * y.re := rfl
@[simp] theorem natCast_re (n : ℕ) : (n : QR m D).re = n := rfl
@[simp] theorem natCast_im (n : ℕ) : (n : QR m D).im = 0 := rfl
@[simp] theorem intCast_re (n : ℤ) : (n : QR m D).re = n := rfl
@[simp] theorem intCast_im (n : ℤ) : (n : QR m D).im = 0 := rfl
@[simp] theorem nsmul_re (n : ℕ) (x : QR m D) : (n • x).re = n • x.re := rfl
@[simp] theorem nsmul_im (n : ℕ) (x : QR m D) : (n • x).im = n • x.im := rfl
@[simp] theorem zsmul_re (n : ℤ) (x : QR m D) : (n • x).re = n • x.re := rfl
@[simp] theorem zsmul_im (n : ℤ) (x : QR m D) : (n • x).im = n • x.im := rfl

instance : CommRing (QR m D) where
  add_assoc _ _ _ := by ext <;> simp [add_assoc]
  zero_add _ := by ext <;> simp
  add_zero _ := by ext <;> simp
  nsmul := (· • ·)
  nsmul_zero _ := by ext <;> simp
  nsmul_succ _ _ := by ext <;> simp [add_one_mul]
  zsmul := (· • ·)
  zsmul_zero' _ := by ext <;> simp
  zsmul_succ' _ _ := by ext <;> simp [add_mul]
  zsmul_neg' _ _ := by ext <;> simp [Int.negSucc_eq, add_mul]
  neg_add_cancel _ := by ext <;> simp
  add_comm _ _ := by ext <;> simp [add_comm]
  sub_eq_add_neg _ _ := by ext <;> simp [sub_eq_add_neg]
  left_distrib _ _ _ := by ext <;> simp <;> ring
  right_distrib _ _ _ := by ext <;> simp <;> ring
  zero_mul _ := by ext <;> simp
  mul_zero _ := by ext <;> simp
  mul_assoc _ _ _ := by ext <;> simp <;> ring
  one_mul _ := by ext <;> simp
  mul_one _ := by ext <;> simp
  mul_comm _ _ := by ext <;> simp <;> ring
  natCast_zero := by ext <;> simp
  natCast_succ _ := by ext <;> simp
  intCast_ofNat _ := by ext <;> simp
  intCast_negSucc _ := by ext <;> simp

/-- The square root `√D`. -/
def sqrtD : QR m D := ⟨0, 1⟩

theorem sqrtD_mul_self : (sqrtD : QR m D) * sqrtD = (D : QR m D) := by
  ext <;> simp [sqrtD]

/-- Galois conjugation `a + b√D ↦ a - b√D`. -/
def conj (x : QR m D) : QR m D := ⟨x.re, -x.im⟩

/-- The norm `a² - D b²`. -/
def norm (x : QR m D) : ZMod m := x.re * x.re - (D : ZMod m) * x.im * x.im

theorem conj_mul (x y : QR m D) : conj (x * y) = conj x * conj y := by
  ext <;> simp [conj]
  ring

/-- Scalars `ZMod m → QR m D`. -/
def scalar (c : ZMod m) : QR m D := ⟨c, 0⟩

theorem mul_conj (x : QR m D) : x * conj x = scalar (norm x) := by
  ext <;> simp [conj, norm, scalar] <;> ring

/-- The conjugate ratio `x / x̄ = x² · N(x)⁻¹`, where `n` is a supplied inverse of the
norm. (The inverse is passed explicitly so that all values are kernel-computable.) -/
def ratio (x : QR m D) (n : ZMod m) : QR m D := x * x * scalar n

/-- Denominator check: if `N(x) * n = 1` then `x̄` is a unit and `ratio x n` really is
`x / x̄`, i.e. the unique `r` with `r * x̄ = x`. -/
theorem ratio_spec (x : QR m D) (n : ZMod m) (h : norm x * n = 1) :
    IsUnit (conj x) ∧ ratio x n * conj x = x ∧
      ∀ r : QR m D, r * conj x = x → r = ratio x n := by
  have hs : scalar (norm x) * scalar n = (1 : QR m D) := by
    ext <;> simp [scalar, h]
  have hu : conj x * (x * scalar n) = 1 := by
    rw [← hs, ← mul_conj]; ring
  have hr : ratio x n * conj x = x := by
    calc ratio x n * conj x = x * (conj x * (x * scalar n)) := by
          unfold ratio; ring
      _ = x := by rw [hu, mul_one]
  refine ⟨isUnit_of_mul_eq_one _ _ hu, hr, fun r hr' => ?_⟩
  calc r = r * (conj x * (x * scalar n)) := by rw [hu, mul_one]
    _ = (r * conj x) * (x * scalar n) := by ring
    _ = ratio x n := by rw [hr']; unfold ratio; ring

/-- A unit of `QR m D` has unit norm. -/
theorem norm_unit_of_isUnit {x : QR m D} (hx : IsUnit x) : ∃ n : ZMod m, norm x * n = 1 := by
  obtain ⟨y, hy⟩ := hx.exists_right_inv
  refine ⟨norm y, ?_⟩
  have hc : conj x * conj y = 1 := by
    rw [← conj_mul, hy]; ext <;> simp [conj]
  have hs : scalar (norm x * norm y) = (1 : QR m D) :=
    calc scalar (norm x * norm y) = (x * conj x) * (y * conj y) := by
          rw [mul_conj, mul_conj]; ext <;> simp [scalar]
      _ = (x * y) * (conj x * conj y) := by ring
      _ = 1 := by rw [hy, hc, one_mul]
  simpa [scalar] using congrArg QR.re hs

/-- Reduction `ℤ[√D] → ZMod m [√D]`, so that integral generators and their conjugates
and norms reduce compatibly. -/
def reduce : ℤ√D →+* QR m D := Zsqrtd.lift ⟨sqrtD, sqrtD_mul_self⟩

@[simp] theorem reduce_apply (z : ℤ√D) : (reduce z : QR m D) = ⟨z.re, z.im⟩ := by
  rw [reduce, Zsqrtd.lift_apply_apply]
  ext <;> simp [sqrtD]

theorem reduce_star (z : ℤ√D) : (reduce (star z) : QR m D) = conj (reduce z) := by
  ext <;> simp [conj]

theorem reduce_norm (z : ℤ√D) : ((z.norm : ℤ) : ZMod m) = norm (reduce z : QR m D) := by
  simp [Zsqrtd.norm_def, norm]

end QR

open QR

/-! ### Axis 1: `ℚ(i)`, `D = -1`, modulo nine. -/

abbrev R1 := QR 9 (-1)

/-- The ratios of `2+i` and `4+i`: norms `5` and `17 ≡ 8`, units mod 9 with inverses
`2` and `8`; the ratios are `6 + 8i` and `3 + i`. -/
theorem axis1_ratios :
    norm (⟨2, 1⟩ : R1) = 5 ∧ (5 : ZMod 9) * 2 = 1 ∧ ratio (⟨2, 1⟩ : R1) 2 = ⟨6, 8⟩ ∧
    norm (⟨4, 1⟩ : R1) = 8 ∧ (8 : ZMod 9) * 8 = 1 ∧ ratio (⟨4, 1⟩ : R1) 8 = ⟨3, 1⟩ := by
  decide

/-- Eighth powers on axis 1: both are `1 + 3i`. -/
theorem axis1_eighth :
    ratio (⟨2, 1⟩ : R1) 2 ^ 8 = ⟨1, 3⟩ ∧ ratio (⟨4, 1⟩ : R1) 8 ^ 8 = ⟨1, 3⟩ := by decide

/-! ### Axis 3: `ℚ(√2)`, `D = 2`, modulo nine. -/

abbrev R3 := QR 9 2

/-- The ratios of `1+√2` and `5+2√2`: norms `-1` and `17`, both `≡ 8 = 8⁻¹` mod 9;
the ratios are `6 + 7√2` and `3 + 7√2`. -/
theorem axis3_ratios :
    norm (⟨1, 1⟩ : R3) = 8 ∧ (8 : ZMod 9) * 8 = 1 ∧ ratio (⟨1, 1⟩ : R3) 8 = ⟨6, 7⟩ ∧
    norm (⟨5, 2⟩ : R3) = 8 ∧ ratio (⟨5, 2⟩ : R3) 8 = ⟨3, 7⟩ := by decide

/-- Eighth powers on axis 3: `1 + 6√2` and `1 + 3√2`. -/
theorem axis3_eighth :
    ratio (⟨1, 1⟩ : R3) 8 ^ 8 = ⟨1, 6⟩ ∧ ratio (⟨5, 2⟩ : R3) 8 ^ 8 = ⟨1, 3⟩ := by decide

private theorem R1_pow24 : ∀ x : R1, (∃ n : ZMod 9, norm x * n = 1) → x ^ 24 = 1 := by
  intro ⟨a, b⟩; revert a b; decide

private theorem R3_pow24 : ∀ x : R3, (∃ n : ZMod 9, norm x * n = 1) → x ^ 24 = 1 := by
  intro ⟨a, b⟩; revert a b; decide

/-- Unramified axes at three: the eighth power of every unit cube is one modulo nine. -/
theorem axis1_eighth_of_cube (c : R1) (hc : IsUnit c) : (c ^ 3) ^ 8 = 1 := by
  rw [← pow_mul]; exact R1_pow24 c (norm_unit_of_isUnit hc)

theorem axis3_eighth_of_cube (c : R3) (hc : IsUnit c) : (c ^ 3) ^ 8 = 1 := by
  rw [← pow_mul]; exact R3_pow24 c (norm_unit_of_isUnit hc)

private theorem isUnit_of_cube_eq {R : Type*} [CommRing R] {c r : R} (hr : IsUnit r)
    (h : c ^ 3 = r) : IsUnit c :=
  isUnit_of_dvd_unit ⟨c ^ 2, by rw [← pow_succ', h]⟩ hr

/-- Hence the axis-1 and axis-3 ratios are not cubes modulo nine: the cube of a unit has
eighth power one, while the eighth powers of the ratios are not one. -/
theorem axis13_not_cube :
    (∀ c : R1, c ^ 3 ≠ ratio ⟨2, 1⟩ 2) ∧ (∀ c : R1, c ^ 3 ≠ ratio ⟨4, 1⟩ 8) ∧
    (∀ c : R3, c ^ 3 ≠ ratio ⟨1, 1⟩ 8) ∧ (∀ c : R3, c ^ 3 ≠ ratio ⟨5, 2⟩ 8) := by
  have h1 : IsUnit (ratio (⟨2, 1⟩ : R1) 2) := isUnit_of_mul_eq_one _ (⟨6, 1⟩ : R1) (by decide)
  have h2 : IsUnit (ratio (⟨4, 1⟩ : R1) 8) := isUnit_of_mul_eq_one _ (⟨3, 8⟩ : R1) (by decide)
  have h3 : IsUnit (ratio (⟨1, 1⟩ : R3) 8) := isUnit_of_mul_eq_one _ (⟨6, 2⟩ : R3) (by decide)
  have h4 : IsUnit (ratio (⟨5, 2⟩ : R3) 8) := isUnit_of_mul_eq_one _ (⟨3, 2⟩ : R3) (by decide)
  refine ⟨fun c h => ?_, fun c h => ?_, fun c h => ?_, fun c h => ?_⟩
  · have := axis1_eighth_of_cube c (isUnit_of_cube_eq h1 h)
    rw [h, axis1_eighth.1] at this; exact absurd this (by decide)
  · have := axis1_eighth_of_cube c (isUnit_of_cube_eq h2 h)
    rw [h, axis1_eighth.2] at this; exact absurd this (by decide)
  · have := axis3_eighth_of_cube c (isUnit_of_cube_eq h3 h)
    rw [h, axis3_eighth.1] at this; exact absurd this (by decide)
  · have := axis3_eighth_of_cube c (isUnit_of_cube_eq h4 h)
    rw [h, axis3_eighth.2] at this; exact absurd this (by decide)

/-! ### Axis 2: `ℚ(√6)`, `D = 6`, modulo nine. -/

abbrev R2 := QR 9 6

/-- The middle ratios: `5+2s` (norm `1`) and `1+s` (norm `-5 ≡ 4`, inverse `7`) give
`4+2s` and `4+5s`; their product is `4+s` and their quotient is `1+6s`. -/
theorem axis2_ratios :
    norm (⟨5, 2⟩ : R2) = 1 ∧ ratio (⟨5, 2⟩ : R2) 1 = ⟨4, 2⟩ ∧
    norm (⟨1, 1⟩ : R2) = 4 ∧ (4 : ZMod 9) * 7 = 1 ∧ ratio (⟨1, 1⟩ : R2) 7 = ⟨4, 5⟩ ∧
    ratio (⟨5, 2⟩ : R2) 1 * ratio ⟨1, 1⟩ 7 = ⟨4, 1⟩ ∧
    (⟨1, 6⟩ : R2) * ratio ⟨1, 1⟩ 7 = ratio ⟨5, 2⟩ 1 := by decide

private theorem R2_cube : ∀ x : R2, (∃ n : ZMod 9, norm x * n = 1) → x ^ 3 = 1 ∨ x ^ 3 = -1 := by
  intro ⟨a, b⟩; revert a b; decide

/-- Cube test in `ZMod 9 [√6]`: the cube of every unit is `±1`. -/
theorem axis2_cube_test (x : R2) (hx : IsUnit x) : x ^ 3 = 1 ∨ x ^ 3 = -1 :=
  R2_cube x (norm_unit_of_isUnit hx)

/-- A unit other than `±1` is not a cube modulo nine in `ZMod 9 [√6]`. -/
theorem axis2_not_cube_of (r : R2) (hr : IsUnit r) (h1 : r ≠ 1) (h2 : r ≠ -1) (c : R2) :
    c ^ 3 ≠ r := by
  intro h
  rcases axis2_cube_test c (isUnit_of_cube_eq hr h) with e | e <;> rw [h] at e
  exacts [h1 e, h2 e]

/-- The two middle ratios, their product and their quotient are not cubes modulo nine. -/
theorem axis2_not_cube (c : R2) :
    c ^ 3 ≠ ratio ⟨5, 2⟩ 1 ∧ c ^ 3 ≠ ratio ⟨1, 1⟩ 7 ∧
    c ^ 3 ≠ ratio ⟨5, 2⟩ 1 * ratio ⟨1, 1⟩ 7 ∧ c ^ 3 ≠ ⟨1, 6⟩ := by
  refine ⟨axis2_not_cube_of _ (isUnit_of_mul_eq_one _ (⟨4, 7⟩ : R2) (by decide))
      (by decide) (by decide) c,
    axis2_not_cube_of _ (isUnit_of_mul_eq_one _ (⟨4, 4⟩ : R2) (by decide))
      (by decide) (by decide) c,
    axis2_not_cube_of _ (isUnit_of_mul_eq_one _ (⟨4, 8⟩ : R2) (by decide))
      (by decide) (by decide) c,
    axis2_not_cube_of _ (isUnit_of_mul_eq_one _ (⟨1, 3⟩ : R2) (by decide))
      (by decide) (by decide) c⟩

/-- Regression for the sign convention of `INNER-SPEH-EXPLICIT-SIGN.md`. With `w = √6` and
`u = √-2 ≡ 5 mod 9`, `ζ = (-1 + w/u)/2` is the unique `z` with `u (2z + 1) = w`; it is `4 + w`,
a primitive cube root of unity equal to the product of the middle ratios. The other square
root `u ≡ 4 = -5` gives `4 + 8w = ζ⁻¹ ≠ ζ`. -/
theorem zeta_regression :
    (5 : ZMod 9) * 5 = -2 ∧ (4 : ZMod 9) = -5 ∧
    (∀ a b : ZMod 9, scalar 5 * (2 * (⟨a, b⟩ : R2) + 1) = sqrtD ↔ (a = 4 ∧ b = 1)) ∧
    (∀ a b : ZMod 9, scalar 4 * (2 * (⟨a, b⟩ : R2) + 1) = sqrtD ↔ (a = 4 ∧ b = 8)) ∧
    (⟨4, 1⟩ : R2) ^ 3 = 1 ∧ (⟨4, 1⟩ : R2) ≠ 1 ∧ (⟨4, 1⟩ : R2) * ⟨4, 8⟩ = 1 ∧
    ratio (⟨5, 2⟩ : R2) 1 * ratio ⟨1, 1⟩ 7 = ⟨4, 1⟩ ∧
    ratio (⟨5, 2⟩ : R2) 1 * ratio ⟨1, 1⟩ 7 ≠ ⟨4, 8⟩ := by decide

/-! ### Special primes. -/

/-- At seventeen, axis 2: `6` is a nonsquare mod 17; the norms `1` and `-5 ≡ 12` are units
(inverses `1`, `10`); the ratios have norm one and their sixth powers are the inverse
nontrivial cube roots `8 + 6s`, `8 - 6s`. -/
theorem axis2_at17 :
    (∀ a : ZMod 17, a * a ≠ 6) ∧
    norm (⟨5, 2⟩ : QR 17 6) = 1 ∧ norm (⟨1, 1⟩ : QR 17 6) = 12 ∧ (12 : ZMod 17) * 10 = 1 ∧
    ratio (⟨5, 2⟩ : QR 17 6) 1 ^ 6 = ⟨8, 6⟩ ∧ ratio (⟨1, 1⟩ : QR 17 6) 10 ^ 6 = ⟨8, -6⟩ ∧
    norm (ratio (⟨5, 2⟩ : QR 17 6) 1) = 1 ∧ norm (ratio (⟨1, 1⟩ : QR 17 6) 10) = 1 ∧
    (⟨8, 6⟩ : QR 17 6) ^ 3 = 1 ∧ (⟨8, 6⟩ : QR 17 6) ≠ 1 ∧
    (⟨8, 6⟩ : QR 17 6) * ⟨8, -6⟩ = 1 := by decide

/-- At five, axis 3: `2` is a nonsquare mod 5; the norms `-1 ≡ 4` and `17 ≡ 2` are units
(inverses `4`, `3`); the ratios have norm one and their squares are `2 + 2√2` (a nontrivial
cube root of unity) and `1`. -/
theorem axis3_at5 :
    (∀ a : ZMod 5, a * a ≠ 2) ∧
    norm (⟨1, 1⟩ : QR 5 2) = 4 ∧ (4 : ZMod 5) * 4 = 1 ∧
    norm (⟨5, 2⟩ : QR 5 2) = 2 ∧ (2 : ZMod 5) * 3 = 1 ∧
    ratio (⟨1, 1⟩ : QR 5 2) 4 ^ 2 = ⟨2, 2⟩ ∧ ratio (⟨5, 2⟩ : QR 5 2) 3 ^ 2 = 1 ∧
    norm (ratio (⟨1, 1⟩ : QR 5 2) 4) = 1 ∧ norm (ratio (⟨5, 2⟩ : QR 5 2) 3) = 1 ∧
    (⟨2, 2⟩ : QR 5 2) ^ 3 = 1 ∧ (⟨2, 2⟩ : QR 5 2) ≠ 1 := by decide

/-- The norm-one groups in `𝔽₁₇[√6]` and `𝔽₅[√2]` have orders 18 and 6. -/
theorem norm_one_card :
    ((Finset.univ : Finset (ZMod 17 × ZMod 17)).filter
        (fun p => p.1 * p.1 - 6 * p.2 * p.2 = 1)).card = 18 ∧
    ((Finset.univ : Finset (ZMod 5 × ZMod 5)).filter
        (fun p => p.1 * p.1 - 2 * p.2 * p.2 = 1)).card = 6 := by decide

end ReductiveReciprocity.JLResidual
