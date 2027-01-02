import ReductiveReciprocity.JLResidual
import Mathlib.Tactic.LinearCombination

/-! Finite arithmetic behind the unit-progression test at two Frobenius squares
(`research/reductive-reciprocity/INNER-SPEH-UNIT-DEPTH.md`).

Everything is computed in the pair rings `JLResidual.QR m D` of `ZMod m [√D]`:

* §3 at three: the ratios `R = [5+2w]`, `R' = [1+w]`, `S = RR'`, the root of unity
  `ζ = (-1 + w/u)/2` for `u = √-2 ≡ 5`, and `S/ζ`, `Rζ`, all modulo 27 with the
  denominators checked to be units; the uniformizer data `π = ζ - 1` giving the residue
  equation `X³ - X = -1`, and the translation of its roots by Frobenius and its square;
* §3 at seventeen: `u = 7`, `ζ`, `S ≡ -1`, `R⁶ = 8 + 6w = ζ⁻¹` and `R⁹⁶ = ζ⁻¹`;
* §2: `289ⁿ = 10` in `(ZMod 27)ˣ` for every integer `n ≡ -1 mod 3`, and the readings
  `A_H(g₁₇) = 3`, `(2L)_H(g₁₇) = 6` modulo nine;
* the final comparison: from the two corrected readings over any ring of characteristic
  three (in particular `𝔽₉` or any extension) the ordinary digit is `C = -1`, whence
  `a₃ ≡ 16 mod 27`; the external value `a₃ ≡ 7` is a named hypothesis, not a theorem.

The Kummer readings themselves (that the Kummer cocycle of a ratio at a Frobenius square
is read off from these residue powers), the local primitives and the modular-symbol
computation are not formalized; they enter only as explicit hypotheses. -/

namespace ReductiveReciprocity.JLUnitDepth

open ReductiveReciprocity.JLResidual ReductiveReciprocity.JLResidual.QR

/-! ### Reduction maps between the pair rings. -/

/-- Reduction `ZMod n [√D] → ZMod k [√D]` for `k ∣ n`. -/
def red {n k : ℕ} (h : k ∣ n) (D : ℤ) : QR n D →+* QR k D where
  toFun x := ⟨ZMod.castHom h (ZMod k) x.re, ZMod.castHom h (ZMod k) x.im⟩
  map_one' := by ext <;> simp only [QR.one_re, QR.one_im, map_one, map_zero]
  map_zero' := by ext <;> simp only [QR.zero_re, QR.zero_im, map_zero]
  map_add' _ _ := by ext <;> simp only [QR.add_re, QR.add_im, map_add]
  map_mul' _ _ := by
    ext <;> simp only [QR.mul_re, QR.mul_im, map_add, map_mul, map_intCast]

theorem red_comp {n k l : ℕ} (h : k ∣ n) (h' : l ∣ k) (D : ℤ) (x : QR n D) :
    red h' D (red h D x) = red (h'.trans h) D x := by
  have e : ∀ y : ZMod n, ZMod.castHom h' (ZMod l) (ZMod.castHom h (ZMod k) y) =
      ZMod.castHom (h'.trans h) (ZMod l) y := fun y =>
    congrArg (fun f : ZMod n →+* ZMod l => f y)
      (Subsingleton.elim ((ZMod.castHom h' (ZMod l)).comp (ZMod.castHom h (ZMod k)))
        (ZMod.castHom (h'.trans h) (ZMod l)))
  ext <;> simp only [red, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, e]

/-- The rings of integers modulo `9`, `27` of `ℚ₃(i)` and the residue field `𝔽₉`. -/
abbrev O9 := QR 9 (-1)
abbrev O27 := QR 27 (-1)
abbrev F9 := QR 3 (-1)

abbrev r93 : O9 →+* F9 := red (by norm_num) (-1)
abbrev r273 : O27 →+* F9 := red (by norm_num) (-1)
abbrev r279 : O27 →+* O9 := red (by norm_num) (-1)

theorem F9_three : (3 : F9) = 0 := by decide

/-- Division by three from `O/9` to the residue field: `3x ≡ 0 mod 9` forces `x ≡ 0 mod 3`. -/
theorem r93_of_three_mul : ∀ x : O9, 3 * x = 0 → r93 x = 0 := by
  intro ⟨a, b⟩; revert a b; decide

/-- `3x` modulo nine only depends on `x` modulo three. -/
theorem three_mul_of_r93 : ∀ x : O9, r93 x = 0 → 3 * x = 0 := by
  intro ⟨a, b⟩; revert a b; decide

theorem three_mul_congr {x y : O9} (h : r93 x = r93 y) : 3 * x = 3 * y := by
  rw [← sub_eq_zero, ← mul_sub]; apply three_mul_of_r93; rw [map_sub, h, sub_self]

/-- `9c` modulo 27 only depends on `c` modulo three; the case `c ≡ -1`. -/
theorem nine_mul_of_r273 : ∀ c : O27, r273 c = -1 → 9 * c = -9 := by
  intro ⟨a, b⟩; revert a b; decide

/-! ### §3 at three: the middle Kummer coordinate modulo 27, `w² = 6`, `u = 5`. -/

abbrev W27 := QR 27 6

/-- The ratios modulo 27, with denominators checked: `N(5+2w) = 1`, `N(1+w) = -5 ≡ 22`
with inverse `16`. `R = 22 + 20w`, `R' = 4 + 5w`, `S = RR' = 13 + w`. -/
theorem three_ratios :
    norm (⟨5, 2⟩ : W27) = 1 ∧ norm (⟨1, 1⟩ : W27) = 22 ∧ (22 : ZMod 27) * 16 = 1 ∧
    ratio (⟨5, 2⟩ : W27) 1 = ⟨22, 20⟩ ∧ ratio (⟨1, 1⟩ : W27) 16 = ⟨4, 5⟩ ∧
    ratio (⟨5, 2⟩ : W27) 1 * ratio ⟨1, 1⟩ 16 = ⟨13, 1⟩ := by decide

/-- `u = 5` is a square root of `-2` modulo 27, and `ζ = (-1 + w/u)/2` — the unique `z` with
`u (2z + 1) = w` — is `13 + 19w`, a nontrivial cube root of unity. Moreover `S/ζ = 1 + 9w`,
`Rζ = 1 + 3w`, and `S = ζ (1 + 3w)³`. -/
theorem three_zeta :
    (5 : ZMod 27) * 5 = -2 ∧
    (∀ a b : ZMod 27, scalar 5 * (2 * (⟨a, b⟩ : W27) + 1) = sqrtD ↔ (a = 13 ∧ b = 19)) ∧
    (⟨13, 19⟩ : W27) ^ 3 = 1 ∧ (⟨13, 19⟩ : W27) ≠ 1 ∧
    ratio (⟨5, 2⟩ : W27) 1 * ratio ⟨1, 1⟩ 16 = ⟨13, 19⟩ * ⟨1, 9⟩ ∧
    ratio (⟨5, 2⟩ : W27) 1 * ⟨13, 19⟩ = ⟨1, 3⟩ ∧
    ratio (⟨5, 2⟩ : W27) 1 * ratio ⟨1, 1⟩ 16 = ⟨13, 19⟩ * (⟨1, 3⟩ : W27) ^ 3 := by
  refine ⟨by decide, ?_, by decide, by decide, by decide, by decide, by decide⟩
  intro a b; revert a b; decide

/-- The uniformizer `π = ζ - 1 = 12 + 19w`: `π = w (19 + 2w)` with `19 + 2w ≡ 1`, and
`π² = 3 (5 + 8w)` with `5 + 8w ≡ -1` in the residue field `𝔽₃`; so `π³ = 3w·v` with
`v = (19+2w)(5+8w) ≡ -1`, while `B - 1 ≡ 3w`. Dividing `(1+πX)³ = B` by `π³` gives the
residue equation `X³ - X = -1`. -/
theorem three_uniformizer :
    (⟨13, 19⟩ : W27) - 1 = sqrtD * ⟨19, 2⟩ ∧ ((19 : ZMod 27).val % 3 = 1) ∧
    ((⟨13, 19⟩ : W27) - 1) ^ 2 = 3 * ⟨5, 8⟩ ∧ ((5 : ZMod 27).val % 3 = 2) ∧
    ((⟨13, 19⟩ : W27) - 1) ^ 3 = 3 * sqrtD * (⟨19, 2⟩ * ⟨5, 8⟩) ∧
    (⟨19, 2⟩ * ⟨5, 8⟩ : W27).re.val % 3 = 2 := by decide

/-- The residue equation `X³ - X + 1` has no root in `𝔽₃`. -/
theorem residue_cubic_no_root : ∀ x : ZMod 3, x ^ 3 - x + 1 ≠ 0 := by decide

/-- Frobenius on a root of `X³ - X + 1` in any ring of characteristic three translates it by
`-1`, and its square by `-2`. -/
theorem frobenius_translate {K : Type*} [CommRing K] (h3 : (3 : K) = 0) (x : K)
    (hx : x ^ 3 - x + 1 = 0) : x ^ 3 = x - 1 ∧ (x ^ 3) ^ 3 = x - 2 := by
  have h1 : x ^ 3 = x - 1 := by linear_combination hx
  refine ⟨h1, ?_⟩
  rw [h1]
  linear_combination (x - x ^ 2) * h3 + hx

/-- `K_H(g₃) = 3 · κ̄(R)(g₃) / 2 = 3 (-2)/2 = -3` modulo nine. -/
theorem three_K : (2 : ZMod 9) * (-3) = 3 * (-2) := by decide

/-! ### §3 at seventeen, `u = 7`. -/

abbrev W17 := QR 17 6

/-- At seventeen: `7² = -2`; `ζ = 8 + 11w`; `N(1+w) = 12` with inverse `10`;
`(5+2w)(1+w) = 17 + 7w` (already in `ℤ[√6]`), so `S = -(17+7w)²/5 ≡ -1`;
`R⁶ = 8 + 6w = ζ⁻¹` and `R⁹⁶ = ζ⁻¹`, `96 = (17² - 1)/3`; `S⁹⁶ = 1`. -/
theorem seventeen_powers :
    (7 : ZMod 17) * 7 = -2 ∧
    (∀ a b : ZMod 17, scalar 7 * (2 * (⟨a, b⟩ : W17) + 1) = sqrtD ↔ (a = 8 ∧ b = 11)) ∧
    (⟨5, 2⟩ * ⟨1, 1⟩ : ℤ√6) = ⟨17, 7⟩ ∧
    norm (⟨1, 1⟩ : W17) = 12 ∧ (12 : ZMod 17) * 10 = 1 ∧
    ratio (⟨5, 2⟩ : W17) 1 * ratio ⟨1, 1⟩ 10 * 5 = -(⟨17, 7⟩ : W17) ^ 2 ∧
    ratio (⟨5, 2⟩ : W17) 1 * ratio ⟨1, 1⟩ 10 = -1 ∧
    ratio (⟨5, 2⟩ : W17) 1 ^ 6 = ⟨8, 6⟩ ∧ (⟨8, 6⟩ : W17) * ⟨8, 11⟩ = 1 ∧
    (⟨8, 11⟩ : W17) ^ 3 = 1 ∧ (⟨8, 11⟩ : W17) ≠ 1 ∧
    (17 ^ 2 - 1) / 3 = 96 ∧ ratio (⟨5, 2⟩ : W17) 1 ^ 96 = ⟨8, 6⟩ ∧
    (ratio (⟨5, 2⟩ : W17) 1 * ratio ⟨1, 1⟩ 10) ^ 96 = 1 := by
  have hR6 : ratio (⟨5, 2⟩ : W17) 1 ^ 6 = ⟨8, 6⟩ := by decide
  have hS : ratio (⟨5, 2⟩ : W17) 1 * ratio ⟨1, 1⟩ 10 = -1 := by decide
  refine ⟨by decide, ?_, by decide, by decide, by decide, by decide, hS, hR6,
    by decide, by decide, by decide, by decide, ?_, ?_⟩
  · intro a b; revert a b; decide
  · rw [show 96 = 6 * 16 by rfl, pow_mul, hR6]; decide
  · rw [hS, show 96 = 2 * 48 by rfl, pow_mul]; simp

/-! ### §2: the Frobenius square at seventeen. -/

/-- `289 = 17²` as a unit modulo 27 (`289 ≡ 19`, inverse `10`). -/
def u289 : (ZMod 27)ˣ := ⟨289, 10, by decide, by decide⟩

theorem u289_pow_three : u289 ^ 3 = 1 := by decide

/-- For every integer `n ≡ -1 mod 3`, including negative `n`, `289ⁿ ≡ 10 mod 27`. -/
theorem u289_zpow (n : ℤ) (hn : n ≡ -1 [ZMOD 3]) : ((u289 ^ n : (ZMod 27)ˣ) : ZMod 27) = 10 := by
  have hr : n % 3 = 2 := hn
  have e : n = 3 * (n / 3) + 2 := by omega
  have h3z : u289 ^ (3 : ℤ) = 1 := by decide
  rw [e, zpow_add, zpow_mul, h3z, one_zpow, one_mul]
  decide

/-- `(289ⁿ - 1)/3 ≡ 3 mod 9` when `289ⁿ ≡ 10 mod 27`. -/
theorem third_of_ten : ∀ t : ZMod 9, 3 * ((t.val : ℕ) : ZMod 27) = 10 - 1 → t = 3 := by
  decide

/-- `A_H(g₁₇) = -(289ⁿ - 1)/6 = 3` modulo nine: whenever `t ≡ (289ⁿ - 1)/3` (i.e.
`3t ≡ 289ⁿ - 1 mod 27`) and `2A = -t`, then `A = 3`. -/
theorem A17_reading (n : ℤ) (hn : n ≡ -1 [ZMOD 3]) (t : ZMod 9)
    (ht : 3 * ((t.val : ℕ) : ZMod 27) = ((u289 ^ n : (ZMod 27)ˣ) : ZMod 27) - 1)
    (A : ZMod 9) (hA : 2 * A = -t) : A = 3 := by
  rw [u289_zpow n hn] at ht
  rw [third_of_ten t ht] at hA
  revert A; decide

/-- `(2L)_H(g₁₇) = (289 - 1)/(-17 · 3) = 6` modulo nine. -/
theorem L17_reading : ∀ y : ZMod 9, y * (-17) = ((289 - 1) / 3 : ℕ) ↔ y = 6 := by decide

/-! ### The comparison of the two corrected readings. -/

/-- Over any ring of characteristic three: if the residual class has readings in the ratio
`Z₃ = 2 Z₁₇` and the corrected readings are `Z₃ = 4C - 1`, `Z₁₇ = -1`, then `C = -1`.
No assumption that `C` lies in the prime field. -/
theorem char_three_comparison {K : Type*} [CommRing K] (h3 : (3 : K) = 0) (C z3 z17 : K)
    (hspan : z3 = 2 * z17) (hz3 : z3 = 4 * C - 1) (hz17 : z17 = -1) : C = -1 := by
  linear_combination hspan - hz3 + 2 * hz17 - C * h3

theorem char_three_comparison_field {K : Type*} [Field K] [CharP K 3] (C z3 z17 : K)
    (hspan : z3 = 2 * z17) (hz3 : z3 = 4 * C - 1) (hz17 : z17 = -1) : C = -1 :=
  char_three_comparison (by exact_mod_cast CharP.cast_eq_zero K 3) C z3 z17 hspan hz3 hz17

/-- Every residual class `Z = a·[R] + b·[S]` of the middle row has `Z(g₃) = 2·Z(g₁₇)` in
any ring, given the readings `κ̄(R) = -2, -1` and `κ̄(S) = 0, 0`. -/
theorem span_factor_two {K : Type*} [CommRing K] (a b : K) :
    a * (-2) + b * 0 = 2 * (a * (-1) + b * 0) := by
  ring

/-- The ordinary unit root `α = 1 + 9C` has inverse `1 - 9C` modulo 27, and
`a₃ = α - 3/α = -2 + 9C` since `ψ(3) = -1`. -/
def ordinaryTrace (C : O27) : O27 := (1 + 9 * C) - 3 * (1 - 9 * C)

theorem ordinary_inverse (C : O27) : (1 + 9 * C) * (1 - 9 * C) = 1 := by
  have h81 : (81 : O27) = 0 := by decide
  linear_combination (-C ^ 2) * h81

theorem ordinaryTrace_eq (C : O27) : ordinaryTrace C = -2 + 9 * C := by
  have h27 : (27 : O27) = 0 := by decide
  unfold ordinaryTrace; linear_combination C * h27

theorem ordinaryTrace_of_minus_one (C : O27) (h : r273 C = -1) : ordinaryTrace C = 16 := by
  rw [ordinaryTrace_eq, nine_mul_of_r273 C h]; decide

/-- The main reduction. Inputs (all as hypotheses):
* `C` (mod 27) is the digit of the ordinary quotient `χ(φ₃) = 1 + 9C`;
* `Z3`, `Z17` are lifts to `O/9` of the readings of the residual class `Z`,
  `Z = a·[R] + b·[S]` with Kummer readings `κR3, κS3, κR17, κS17 ∈ 𝔽₉`;
* at `g₃`: `A = 0`, `(2L) = -12C`, `2K = 3 k₃` with `k₃ ∈ O/9` lifting `κR3`;
  at `g₁₇`: `2A = -t` with `3t ≡ 289ⁿ - 1`, `(2L)(-17) = 96`, `2K = 3 k₁₇` with `k₁₇`
  lifting `κS17` (so the factor `1/2` and the factor `3` are explicit);
* the certificate identity `A = 2L - K + 3Z` at both squares.
With the computed readings `κR3 = -2`, `κS3 = 0`, `κR17 = -1`, `κS17 = 0`, the conclusion is
`C ≡ -1` and `a₃ ≡ 16 mod 27`. -/
theorem unit_depth_reduction (n : ℤ) (hn : n ≡ -1 [ZMOD 3]) (C : O27)
    (a b : F9) (κR3 κS3 κR17 κS17 : F9)
    (hR3 : κR3 = -2) (hS3 : κS3 = 0) (hR17 : κR17 = -1) (hS17 : κS17 = 0)
    (Z3 Z17 : O9) (hZ3 : r93 Z3 = a * κR3 + b * κS3) (hZ17 : r93 Z17 = a * κR17 + b * κS17)
    (A3 L3 K3 A17 L17 K17 : O9) (t : ZMod 9)
    (k3 k17 : O9) (hk3 : r93 k3 = κR3) (hk17 : r93 k17 = κS17)
    (hA3 : A3 = 0) (hL3 : L3 = -12 * r279 C) (hK3 : 2 * K3 = 3 * k3)
    (ht : 3 * ((t.val : ℕ) : ZMod 27) = ((u289 ^ n : (ZMod 27)ˣ) : ZMod 27) - 1)
    (hA17 : 2 * A17 = scalar (-t)) (hL17 : L17 * (-17) = 96) (hK17 : 2 * K17 = 3 * k17)
    (h3 : A3 = L3 - K3 + 3 * Z3) (h17 : A17 = L17 - K17 + 3 * Z17) :
    r273 C = -1 ∧ ordinaryTrace C = 16 := by
  have h2 : ∀ x y : O9, 2 * x = y → x = 5 * y := fun x y h => by
    have e : (5 : O9) * 2 = 1 := by decide
    rw [← h, ← mul_assoc, e, one_mul]
  -- the readings modulo nine at `g₁₇`
  have hA17' : A17 = 3 := by
    have ht3 : t = 3 := by
      rw [u289_zpow n hn] at ht; exact third_of_ten t ht
    rw [h2 _ _ hA17, ht3]; decide
  have hL17' : L17 = 6 := by
    have e : L17 * (-17) = L17 := by
      have : (-17 : O9) = 1 := by decide
      rw [this, mul_one]
    rw [← e, hL17]; decide
  have hK3' : K3 = -3 := by
    rw [h2 _ _ hK3, three_mul_congr (y := -2) (by rw [hk3, hR3]; decide)]; decide
  have hK17' : K17 = 0 := by
    rw [h2 _ _ hK17, three_mul_congr (y := 0) (by rw [hk17, hS17]; simp)]; simp
  -- corrected readings in the residue field
  have hz3 : r93 Z3 = 4 * r273 C - 1 := by
    have e : 3 * (Z3 - (4 * r279 C - 1)) = 0 := by
      rw [hA3, hL3, hK3'] at h3; linear_combination -h3
    have := r93_of_three_mul _ e
    rw [map_sub, map_sub, map_mul, map_one, red_comp, sub_eq_zero] at this
    simpa using this
  have hz17 : r93 Z17 = -1 := by
    have e : 3 * (Z17 - (-1)) = 0 := by
      rw [hA17', hL17', hK17'] at h17
      linear_combination -h17
    have := r93_of_three_mul _ e
    rw [map_sub, map_neg, map_one, sub_eq_zero] at this
    exact this
  have hspan : r93 Z3 = 2 * r93 Z17 := by
    rw [hZ3, hZ17, hR3, hS3, hR17, hS17]; exact span_factor_two a b
  have hC := char_three_comparison F9_three _ _ _ hspan hz3 hz17
  exact ⟨hC, ordinaryTrace_of_minus_one C hC⟩

/-- The externally computed Hecke eigenvalue `a₃ ≡ 7 mod 27` (modular symbols, `jl_unit27.py`),
recorded as a named hypothesis on the ordinary digit `C`, not as a theorem. -/
def ExternalA3 (C : O27) : Prop := ordinaryTrace C = 7

/-- With the external value `a₃ ≡ 7`, the reduction is contradictory: no order-nine
certificate exists on the progression `n ≡ -1 mod 3`. -/
theorem unit_depth_contradiction (n : ℤ) (hn : n ≡ -1 [ZMOD 3]) (C : O27)
    (a b : F9) (κR3 κS3 κR17 κS17 : F9)
    (hR3 : κR3 = -2) (hS3 : κS3 = 0) (hR17 : κR17 = -1) (hS17 : κS17 = 0)
    (Z3 Z17 : O9) (hZ3 : r93 Z3 = a * κR3 + b * κS3) (hZ17 : r93 Z17 = a * κR17 + b * κS17)
    (A3 L3 K3 A17 L17 K17 : O9) (t : ZMod 9)
    (k3 k17 : O9) (hk3 : r93 k3 = κR3) (hk17 : r93 k17 = κS17)
    (hA3 : A3 = 0) (hL3 : L3 = -12 * r279 C) (hK3 : 2 * K3 = 3 * k3)
    (ht : 3 * ((t.val : ℕ) : ZMod 27) = ((u289 ^ n : (ZMod 27)ˣ) : ZMod 27) - 1)
    (hA17 : 2 * A17 = scalar (-t)) (hL17 : L17 * (-17) = 96) (hK17 : 2 * K17 = 3 * k17)
    (h3 : A3 = L3 - K3 + 3 * Z3) (h17 : A17 = L17 - K17 + 3 * Z17)
    (hext : ExternalA3 C) : False := by
  have := (unit_depth_reduction n hn C a b κR3 κS3 κR17 κS17 hR3 hS3 hR17 hS17 Z3 Z17 hZ3 hZ17
    A3 L3 K3 A17 L17 K17 t k3 k17 hk3 hk17 hA3 hL3 hK3 ht hA17 hL17 hK17 h3 h17).2
  rw [ExternalA3, this] at hext
  exact absurd hext (by decide)

/-- The digit `C = 1` is the one compatible with `a₃ ≡ 7`, and `C = -1` gives `16`. -/
theorem ordinaryTrace_values : ordinaryTrace 1 = 7 ∧ ordinaryTrace (-1) = 16 ∧
    (7 : O27) ≠ 16 := by decide

end ReductiveReciprocity.JLUnitDepth
