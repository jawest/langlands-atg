import Mathlib.Data.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Algebra.CharP.Defs
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Module
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-! # The corrected mixed test at five (`INNER-SPEH-THREE-BOUND.md`, §§3–5, 7)

This file checks the local matrix arithmetic of the test, with genuine
`2 × 2` matrices. It does not prove the arithmetic inputs: the table entries
taken from the rank note, equation (5), the normalization `c̄ = 0`,
`Ū'(τ) = 0`, integrality, or any global cohomology statement.

At five, in the basis `T = E₁₂`, `L = E₂₁`, put `H = [T,L] = diag(1,-1)` and
`U = L - T`.

**Gauge (§3).** With `ρ(τ) = 1 + 3T` and `V = -H/3`:
* `gaugeLog_eq`: the `X²` logarithmic coefficient of
  `exp(-XV) F(X) exp(X gV)` is `K - [V,p] - [V,dV]/2 + [p,dV]/2`.
* `dV_tau`: in characteristic zero, `dV(τ) = ρVρ⁻¹ - V = 2T`. The identity
  `(1+3T)H(1-3T) - H = -6T` is proved over every commutative ring, in
  particular over `ℤ` (`conj_H`).
* `threeGaugeLog_tau`: three times the coefficient is
  `3K_free + [H,p] + [H,T] + 3[p,T]`, an integral expression.
  `residual_tame_value` reduces it modulo three to `[H,L] + [H,T] = L - T = U`
  for integral `p ≡ L`, `K_free`.
* `regression_T`: using `T` instead of `2T` gives `L + T ≠ L - T`.

**Mixed test (§5).** `tameFunctional` is `𝓔₅` applied to the 2-cochain (6):
`Ξ(g,h) = -(Q_g p_g g c(h) + Q_g g z(h) + (gW'(h)) p_g + p_g gU'(h))⁰`.
Here `τ` acts trivially, because `ρ(τ) = 1 + 3T ≡ 1` and `ε(τ) = 1`.
`tameE_eq_tameFunctional` checks that this is `𝓔₅` for cochains on any monoid.
`δ(A) = (A₁₁ - A₂₂)/2`. The table used is:
* `p(τ) = U`, `p(Φ) = H`;
* `Q(τ) = U + κT`, `Q(Φ) = aH`;
* `z(τ) = αH`, `z(Φ) = U + diag`;
* `W'(τ) = γH`, `W'(Φ) = -bU + diag`.

All diagonal entries, `b`, `U'(Φ)` and the scalar action of `Φ` are
arbitrary. The values `p(τ^i)`, `Q(τ^i)` come from the cocycle relation.
* `delta_tameFunctional` (any field with `2 ≠ 0`): the three projected terms
  give `δ𝓔₅ = (5/2)κ + (25/2)κ c(Φ) + 15κ c(τ) - χ(Φ) U'(τ)`.
* `mixed_test_five` (characteristic three): with the gauge-derived
  `Q(τ) = U + T`, `a = κ = 1` and `c̄ = U'(τ) = 0`, the total is `5/2 = 1 ≠ 0`.
* `mixed_test_five_wrong_gauge`: with `dV(τ) = T` the same table gives `0`.

**Coboundaries.** `tameE_coboundary` telescopes with `Φτ = τ^qΦ` on any monoid.
`delta_tameE_coboundary`: at `q = 5` in characteristic three, the diagonal
functional kills a residual coboundary. This needs `τ` to act trivially,
`Φ` to negate `δ`, and `V(1) = dV(1,1) = 0` (a normalized cocycle). -/

namespace ReductiveReciprocity.JLMixedFive

open Matrix

-- Close an equation of numerals in characteristic three, given `h3 : (3 : K) = 0`.
set_option hygiene false in
macro "jl_mixed_char3" : tactic =>
  `(tactic| first
    | linear_combination h3 | linear_combination -h3 | linear_combination 2 * h3
    | linear_combination -2 * h3 | linear_combination 3 * h3 | linear_combination -3 * h3)

/-- `2 × 2` matrices. -/
abbrev M2 (R : Type*) := Matrix (Fin 2) (Fin 2) R

section Defs
variable (R : Type*) [CommRing R]

/-- `T = E₁₂`, the residual upper tame logarithm at five. -/
def T : M2 R := !![0, 1; 0, 0]
/-- `L = E₂₁`, the residual lower direction. -/
def L : M2 R := !![0, 0; 1, 0]
/-- `H = diag(1,-1)`. -/
def H : M2 R := !![1, 0; 0, -1]
/-- `U = L - T`. -/
def U : M2 R := L R - T R

end Defs

variable {R : Type*} [CommRing R]

/-- The matrix commutator. -/
def br (A B : M2 R) : M2 R := A * B - B * A

theorem br_T_L : br (T R) (L R) = H R := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [br, T, L, H, Matrix.mul_apply]

theorem T_mul_L_add : T R * L R + L R * T R = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [T, L, Matrix.mul_apply]

theorem br_T_U : br (T R) (U R) = H R := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [br, T, L, U, H, Matrix.mul_apply]

theorem U_mul_U : U R * U R = -1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [T, L, U, Matrix.mul_apply]

theorem T_mul_U : T R * U R = !![1, 0; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [T, L, U, Matrix.mul_apply]

theorem br_H_L : br (H R) (L R) = (-2 : R) • L R := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [br, L, H, Matrix.mul_apply]
  all_goals ring

theorem br_H_T : br (H R) (T R) = (2 : R) • T R := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [br, T, H, Matrix.mul_apply]
  all_goals ring

/-! ### The gauge correction (§3) -/

/-- `(1 + 3T)(1 - 3T) = 1`: `ρ(τ) = exp(3T) = 1 + 3T` has inverse `1 - 3T`. -/
theorem rho_mul_inv : (1 + (3 : R) • T R) * (1 - (3 : R) • T R) = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [T, Matrix.mul_apply]

/-- Over any commutative ring (e.g. `ℤ`): `(1 + 3T)H(1 - 3T) - H = -6T`. -/
theorem conj_H :
    (1 + (3 : R) • T R) * H R * (1 - (3 : R) • T R) - H R = (-6 : R) • T R := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [T, H, Matrix.mul_apply]
  all_goals ring

/-- Over `ℤ`, `2T` is the integral matrix with `3 • 2T = -((1+3T)H(1-3T) - H)`. -/
theorem conj_H_int :
    (3 : ℤ) • ((2 : ℤ) • T ℤ) = -((1 + (3 : ℤ) • T ℤ) * H ℤ * (1 - (3 : ℤ) • T ℤ) - H ℤ) := by
  rw [conj_H, smul_smul, neg_smul]
  norm_num

/-- **`dV(τ) = 2T`** in characteristic zero, for `V = -H/3` and `ρ(τ) = 1 + 3T`. -/
theorem dV_tau {F : Type*} [Field F] [CharZero F] :
    let ρ : M2 F := 1 + (3 : F) • T F
    let V : M2 F := (-(1 / 3 : F)) • H F
    ρ * V * ρ⁻¹ - V = (2 : F) • T F := by
  intro ρ V
  have hinv : ρ⁻¹ = 1 - (3 : F) • T F := Matrix.inv_eq_right_inv rho_mul_inv
  rw [hinv]
  have h := conj_H (R := F)
  calc ρ * V * (1 - (3 : F) • T F) - V
      = (-(1 / 3 : F)) • ((1 + (3 : F) • T F) * H F * (1 - (3 : F) • T F) - H F) := by
        simp only [ρ, V, Matrix.mul_smul, Matrix.smul_mul, smul_sub]
    _ = (2 : F) • T F := by rw [h, smul_smul]; norm_num

/-- The `X²` coefficient of a product of three truncated series
`(1 + a₁X + a₂X²)(1 + b₁X + b₂X²)(1 + c₁X + c₂X²)`. -/
def coeff2 (a₁ a₂ b₁ b₂ c₁ c₂ : M2 R) : M2 R := a₂ + b₂ + c₂ + a₁ * b₁ + a₁ * c₁ + b₁ * c₁

section Gauge
variable {F : Type*} [Field F] [CharZero F]

/-- The `X²` logarithmic coefficient `K'` of `exp(-XV) F(X) exp(X gV)`, with
`F(X) = 1 + pX + (K + p²/2)X² + ⋯`, `gV = V + D`, and `F' = 1 + p'X + (K' + p'²/2)X²`,
where `p' = p + D`. -/
def gaugeLog (K p V D : M2 F) : M2 F :=
  coeff2 (-V) ((2⁻¹ : F) • (V * V)) p (K + (2⁻¹ : F) • (p * p)) (V + D)
      ((2⁻¹ : F) • ((V + D) * (V + D))) - (2⁻¹ : F) • ((p + D) * (p + D))

/-- The gauge formula of §3: `K' = K - [V,p] - [V,dV]/2 + [p,dV]/2`. -/
theorem gaugeLog_eq (K p V D : M2 F) :
    gaugeLog K p V D = K - br V p - (2⁻¹ : F) • br V D + (2⁻¹ : F) • br p D := by
  simp only [gaugeLog, coeff2, br, mul_add, add_mul, neg_mul, smul_add, smul_sub, mul_sub,
    sub_mul]
  module

/-- Three times the coefficient at `τ`, with `V = -H/3` and `dV(τ) = 2T`:
`3K' = 3K_free + [H,p] + [H,T] + 3[p,T]`. -/
theorem threeGaugeLog_tau (Kfree p : M2 F) :
    (3 : F) • gaugeLog Kfree p ((-(1 / 3 : F)) • H F) ((2 : F) • T F) =
      (3 : F) • Kfree + br (H F) p + br (H F) (T F) + (3 : F) • br p (T F) := by
  rw [gaugeLog_eq]
  simp only [br, Matrix.smul_mul, Matrix.mul_smul, smul_sub, smul_add, smul_smul]
  module

end Gauge

/-- The integral expression `3K_free + [H,p] + [H,T] + 3[p,T]` with `p = L + 3X`. -/
def threeLogInt (X Y : M2 ℤ) : M2 ℤ :=
  (3 : ℤ) • Y + br (H ℤ) (L ℤ + (3 : ℤ) • X) + br (H ℤ) (T ℤ) +
    (3 : ℤ) • br (L ℤ + (3 : ℤ) • X) (T ℤ)

section Red
variable (K : Type*) [Field K]

/-- Reduction of integer matrices to `K`. -/
abbrev red : M2 ℤ →+* M2 K := (Int.castRingHom K).mapMatrix

variable {K}

theorem red_T : red K (T ℤ) = T K := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [T]
theorem red_L : red K (L ℤ) = L K := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [L]
theorem red_H : red K (H ℤ) = H K := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [H]

theorem red_smul (n : ℤ) (A : M2 ℤ) : red K (n • A) = (n : K) • red K A := by
  ext i j
  show ((n • A) i j : K) = (n : K) * (A i j : K)
  rw [Matrix.smul_apply, smul_eq_mul, Int.cast_mul]

theorem red_br (A B : M2 ℤ) : red K (br A B) = br (red K A) (red K B) := by
  simp [br, map_sub, map_mul]

end Red

section Reduction
variable {K : Type*} [Field K] [CharP K 3]

theorem three_eq_zero : (3 : K) = 0 := by exact_mod_cast CharP.cast_eq_zero K 3

theorem two_ne_zero' : (2 : K) ≠ 0 := by
  intro h
  have : (1 : K) = 0 := by linear_combination three_eq_zero (K := K) - h
  exact one_ne_zero this

/-- **Residual tame value.** The integral `3K'(τ)` reduces to
`[H,L] + [H,T] = L - T = U` in characteristic three, whatever the integral
corrections `X` (in `p = L + 3X`) and `Y` (in `3K_free = 3Y`). -/
theorem residual_tame_value (X Y : M2 ℤ) : red K (threeLogInt X Y) = U K := by
  have h3 : (3 : K) = 0 := three_eq_zero
  have h3' : ((3 : ℤ) : K) = 0 := by exact_mod_cast h3
  simp only [threeLogInt, map_add, red_smul, red_br, red_T, red_L, red_H, h3', zero_smul,
    add_zero]
  ext i j; fin_cases i <;> fin_cases j <;> simp [br, T, L, H, U, Matrix.mul_apply]
  all_goals jl_mixed_char3

/-- The integral expression is `3K'(τ)` in characteristic zero: with
`p = L + 3X`, `K_free = Y`, `V = -H/3` and `dV(τ) = 2T`. -/
theorem red_threeLogInt_eq_gaugeLog {F : Type*} [Field F] [CharZero F] (X Y : M2 ℤ) :
    red F (threeLogInt X Y) =
      (3 : F) • gaugeLog (red F Y) (red F (L ℤ + (3 : ℤ) • X)) ((-(1 / 3 : F)) • H F)
        ((2 : F) • T F) := by
  rw [threeGaugeLog_tau]
  simp only [threeLogInt, map_add, red_smul, red_br, red_T, red_L, red_H]
  push_cast
  rfl

/-- The residual value in the form of the note: `[H,L] + ½[H,2T] = L - T`. -/
theorem residual_value_note :
    br (H K) (L K) + (2⁻¹ : K) • br (H K) ((2 : K) • T K) = L K - T K := by
  have h2 : (2 : K) ≠ 0 := two_ne_zero'
  have h3 : (3 : K) = 0 := three_eq_zero
  rw [br_H_L, show br (H K) ((2 : K) • T K) = (2 : K) • br (H K) (T K) by
    simp [br, Matrix.mul_smul, Matrix.smul_mul, smul_sub], br_H_T, smul_smul,
    inv_mul_cancel₀ h2, one_smul]
  ext i j; fin_cases i <;> fin_cases j <;> simp [L, T]
  all_goals jl_mixed_char3

/-- **Regression.** With `dV(τ) = T` the residual value is `L + T`, not `L - T`. -/
theorem regression_T :
    br (H K) (L K) + (2⁻¹ : K) • br (H K) (T K) = L K + T K ∧ L K + T K ≠ L K - T K := by
  have h2 : (2 : K) ≠ 0 := two_ne_zero'
  have h3 : (3 : K) = 0 := three_eq_zero
  constructor
  · rw [br_H_L, br_H_T, smul_smul, inv_mul_cancel₀ h2, one_smul]
    ext i j; fin_cases i <;> fin_cases j <;> simp [L, T]
    all_goals jl_mixed_char3
  · intro h
    have := congrFun (congrFun h 0) 1
    simp [L, T] at this
    exact h2 (by linear_combination this)

/-- `ρ(τ) = 1 + 3T` is the identity in characteristic three. -/
theorem rho_tau_residual : (1 : M2 K) + (3 : K) • T K = 1 := by
  rw [three_eq_zero, zero_smul, add_zero]

end Reduction

/-! ### The mixed functional -/

section Functional
variable {K : Type*} [Field K]

/-- `δ(A) = (A₁₁ - A₂₂)/2`. -/
def delta (A : M2 K) : K := (A 0 0 - A 1 1) / 2

/-- Trace-free projection. -/
def trFree (A : M2 K) : M2 K := A - (A.trace / 2) • 1

theorem delta_add (A B : M2 K) : delta (A + B) = delta A + delta B := by
  simp only [delta, Matrix.add_apply]; ring
theorem delta_sub (A B : M2 K) : delta (A - B) = delta A - delta B := by
  simp only [delta, Matrix.sub_apply]; ring
theorem delta_neg (A : M2 K) : delta (-A) = -delta A := by
  simp only [delta, Matrix.neg_apply]; ring
theorem delta_smul (c : K) (A : M2 K) : delta (c • A) = c * delta A := by
  simp only [delta, Matrix.smul_apply, smul_eq_mul]; ring
theorem delta_nsmul (n : ℕ) (A : M2 K) : delta (n • A) = n * delta A := by
  rw [← Nat.cast_smul_eq_nsmul K, delta_smul]

theorem delta_sum (s : Finset ℕ) (f : ℕ → M2 K) : delta (∑ i ∈ s, f i) = ∑ i ∈ s, delta (f i) := by
  simp only [delta, Matrix.sum_apply, ← Finset.sum_sub_distrib, Finset.sum_div]

/-- The trace-free projection does not change `δ`. -/
theorem delta_trFree (A : M2 K) : delta (trFree A) = delta A := by
  simp only [trFree, delta_sub, delta_smul]
  simp [delta]

/-- The 2-cochain (6) at `(g,h)`, with the `g`-action already applied to the
`h`-values: `-(Q_g p_g c + Q_g z + W p_g + p_g U)⁰`. -/
def xi (Qg pg : M2 K) (ch : K) (zh Wh : M2 K) (uh : K) : M2 K :=
  -trFree (ch • (Qg * pg) + Qg * zh + Wh * pg + uh • pg)

theorem delta_xi (Qg pg : M2 K) (ch : K) (zh Wh : M2 K) (uh : K) :
    delta (xi Qg pg ch zh Wh uh) =
      -(ch * delta (Qg * pg) + delta (Qg * zh) + delta (Wh * pg) + uh * delta pg) := by
  simp only [xi, delta_neg, delta_trFree, delta_add, delta_smul]

/-- `𝓔₅` on (6). Here `τ^i` acts trivially, `Φ` acts by `actΦ` on matrices
and by `χΦ` on scalars. The inputs are the values at `Φ`, at `τ^i`
(`pPow`, `QPow`), and at `τ`, `Φ` for `z, W', c, U'`. -/
def tameFunctional (pΦ QΦ : M2 K) (pPow QPow : ℕ → M2 K) (zτ Wτ zΦ WΦ : M2 K)
    (cτ uτ cΦ uΦ : K) (actΦ : M2 K → M2 K) (χΦ : K) : M2 K :=
  xi QΦ pΦ (χΦ * cτ) (actΦ zτ) (actΦ Wτ) (χΦ * uτ)
    - xi (QPow 5) (pPow 5) cΦ zΦ WΦ uΦ
    - ∑ i ∈ Finset.range 5, xi (QPow i) (pPow i) cτ zτ Wτ uτ

/-- A cocycle with trivial `τ`-action is linear on powers of `τ`. -/
theorem pow_cocycle {f : ℕ → M2 K} (hf : ∀ i, f (i + 1) = f i + f 1) (i : ℕ) :
    f i = (i : K) • f 1 := by
  have h0 : f 0 = 0 := by
    have := hf 0
    simpa using this
  induction i with
  | zero => simpa using h0
  | succ i ih => rw [hf, ih]; push_cast; rw [add_smul, one_smul]

/-- **The three projected terms.** Over any field with `2 ≠ 0`, for the table
above with arbitrary diagonal entries and arbitrary Frobenius scalars. -/
theorem delta_tameFunctional (h2 : (2 : K) ≠ 0) {pPow QPow : ℕ → M2 K}
    (hp : ∀ i, pPow (i + 1) = pPow i + pPow 1) (hQ : ∀ i, QPow (i + 1) = QPow i + QPow 1)
    (κ a α γ b cτ uτ cΦ uΦ χΦ : K) (d₁ d₂ : Fin 2 → K) (actΦ : M2 K → M2 K)
    (hΦH : ∀ x : K, ∃ y : K, actΦ (x • H K) = y • H K)
    (hpτ : pPow 1 = U K) (hQτ : QPow 1 = U K + κ • T K) :
    delta (xi (a • H K) (H K) (χΦ * cτ) (actΦ (α • H K)) (actΦ (γ • H K)) (χΦ * uτ)) =
        -(χΦ * uτ) ∧
      delta (xi (QPow 5) (pPow 5) cΦ (U K + diagonal d₁) (-b • U K + diagonal d₂) uΦ) =
        -((25 / 2) * κ * cΦ + (5 / 2) * κ) ∧
      delta (∑ i ∈ Finset.range 5,
          xi (QPow i) (pPow i) cτ (α • H K) (γ • H K) uτ) = -(15 * κ * cτ) ∧
      delta (tameFunctional (H K) (a • H K) pPow QPow (α • H K) (γ • H K)
          (U K + diagonal d₁) (-b • U K + diagonal d₂) cτ uτ cΦ uΦ actΦ χΦ) =
        (5 / 2) * κ + (25 / 2) * κ * cΦ + 15 * κ * cτ - χΦ * uτ := by
  obtain ⟨y, hy⟩ := hΦH α
  obtain ⟨y', hy'⟩ := hΦH γ
  have hpi : ∀ i, pPow i = (i : K) • U K := fun i => by rw [pow_cocycle hp i, hpτ]
  have hQi : ∀ i, QPow i = (i : K) • (U K + κ • T K) := fun i => by rw [pow_cocycle hQ i, hQτ]
  have t1 : delta (xi (a • H K) (H K) (χΦ * cτ) (actΦ (α • H K)) (actΦ (γ • H K)) (χΦ * uτ)) =
      -(χΦ * uτ) := by
    rw [delta_xi, hy, hy']
    simp only [delta, Matrix.mul_apply, Fin.sum_univ_two, Matrix.smul_apply, smul_eq_mul, H,
      Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.empty_val', Matrix.cons_val_fin_one]
    field_simp
    norm_num
  have t2 : delta (xi (QPow 5) (pPow 5) cΦ (U K + diagonal d₁) (-b • U K + diagonal d₂) uΦ) =
      -((25 / 2) * κ * cΦ + (5 / 2) * κ) := by
    rw [delta_xi, hpi, hQi]
    simp only [delta, Matrix.mul_apply, Fin.sum_univ_two, Matrix.smul_apply, smul_eq_mul,
      Matrix.add_apply, Matrix.sub_apply, Matrix.neg_apply, U, T, L, Matrix.diagonal_apply,
      Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.empty_val', Matrix.cons_val_fin_one]
    simp
    field_simp
    ring
  have t3 : delta (∑ i ∈ Finset.range 5, xi (QPow i) (pPow i) cτ (α • H K) (γ • H K) uτ) =
      -(15 * κ * cτ) := by
    rw [delta_sum]
    simp only [delta_xi, hpi, hQi]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, delta, Matrix.mul_apply,
      Fin.sum_univ_two, Matrix.smul_apply, smul_eq_mul, Matrix.add_apply, Matrix.sub_apply,
      U, T, L, H, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.empty_val', Matrix.cons_val_fin_one]
    push_cast
    field_simp
    ring
  refine ⟨t1, t2, t3, ?_⟩
  rw [tameFunctional, delta_sub, delta_sub, t1, t2, t3]
  ring

/-- **The mixed test at five.** In characteristic three, with `Q(τ)` the
gauge-derived base value plus `aT` and with `a = 1` and `c̄ = 0`,
`Ū'(τ) = 0`, the total is `1`, whatever the diagonal entries of `z, W'`,
the coefficient `b`, `U'(Φ)` and the Frobenius actions. -/
theorem mixed_test_five [CharP K 3] {pPow QPow : ℕ → M2 K}
    (hp : ∀ i, pPow (i + 1) = pPow i + pPow 1) (hQ : ∀ i, QPow (i + 1) = QPow i + QPow 1)
    (α γ b uΦ χΦ : K) (d₁ d₂ : Fin 2 → K) (actΦ : M2 K → M2 K)
    (hΦH : ∀ x : K, ∃ y : K, actΦ (x • H K) = y • H K)
    (hpτ : pPow 1 = U K)
    (hQτ : QPow 1 = (br (H K) (L K) + (2⁻¹ : K) • br (H K) ((2 : K) • T K)) + (1 : K) • T K) :
    delta (tameFunctional (H K) ((1 : K) • H K) pPow QPow (α • H K) (γ • H K)
        (U K + diagonal d₁) (-b • U K + diagonal d₂) 0 0 0 uΦ actΦ χΦ) = 1 := by
  have hQτ' : QPow 1 = U K + (1 : K) • T K := by rw [hQτ, residual_value_note]; rfl
  rw [(delta_tameFunctional two_ne_zero' hp hQ 1 1 α γ b 0 0 0 uΦ χΦ d₁ d₂ actΦ hΦH hpτ
    hQτ').2.2.2]
  have h2 : (2 : K) ≠ 0 := two_ne_zero'
  field_simp
  linear_combination three_eq_zero (K := K)

/-- **The mixed test from the gauge.** The same conclusion, with `Q(τ)` the
reduction of the integral `3K'(τ) = red(threeLogInt X Y)` plus `aT` (`a = 1`),
for arbitrary integral corrections `X, Y`. -/
theorem mixed_test_five_of_gauge [CharP K 3] {pPow QPow : ℕ → M2 K}
    (hp : ∀ i, pPow (i + 1) = pPow i + pPow 1) (hQ : ∀ i, QPow (i + 1) = QPow i + QPow 1)
    (α γ b uΦ χΦ : K) (d₁ d₂ : Fin 2 → K) (actΦ : M2 K → M2 K)
    (hΦH : ∀ x : K, ∃ y : K, actΦ (x • H K) = y • H K)
    (hpτ : pPow 1 = U K) (X Y : M2 ℤ) (hQτ : QPow 1 = red K (threeLogInt X Y) + (1 : K) • T K) :
    delta (tameFunctional (H K) ((1 : K) • H K) pPow QPow (α • H K) (γ • H K)
        (U K + diagonal d₁) (-b • U K + diagonal d₂) 0 0 0 uΦ actΦ χΦ) = 1 := by
  refine mixed_test_five hp hQ α γ b uΦ χΦ d₁ d₂ actΦ hΦH hpτ ?_
  rw [hQτ, residual_tame_value, residual_value_note]
  rfl

/-- **Regression in the test.** If the gauge used `dV(τ) = T`, the base value
would be `L + T = U + 2T`, and the same table would give `0`. -/
theorem mixed_test_five_wrong_gauge [CharP K 3] {pPow QPow : ℕ → M2 K}
    (hp : ∀ i, pPow (i + 1) = pPow i + pPow 1) (hQ : ∀ i, QPow (i + 1) = QPow i + QPow 1)
    (α γ b uΦ χΦ : K) (d₁ d₂ : Fin 2 → K) (actΦ : M2 K → M2 K)
    (hΦH : ∀ x : K, ∃ y : K, actΦ (x • H K) = y • H K)
    (hpτ : pPow 1 = U K)
    (hQτ : QPow 1 = (br (H K) (L K) + (2⁻¹ : K) • br (H K) (T K)) + (1 : K) • T K) :
    delta (tameFunctional (H K) ((1 : K) • H K) pPow QPow (α • H K) (γ • H K)
        (U K + diagonal d₁) (-b • U K + diagonal d₂) 0 0 0 uΦ actΦ χΦ) = 0 := by
  have hQτ' : QPow 1 = U K + (3 : K) • T K := by
    rw [hQτ, regression_T.1]
    ext i j; fin_cases i <;> fin_cases j <;> simp [U, L, T]
    all_goals ring
  rw [(delta_tameFunctional two_ne_zero' hp hQ 3 1 α γ b 0 0 0 uΦ χΦ d₁ d₂ actΦ hΦH hpτ
    hQτ').2.2.2]
  rw [three_eq_zero]
  ring

end Functional

/-! ### From cochains on the local group -/

section Group
variable {K : Type*} [Field K] {G : Type*} [Monoid G]

/-- `𝓔_q(D) = D(Φ,τ) - D(τ^q,Φ) - ∑_{i<q} D(τ^i,τ)` for a 2-cochain `D`. -/
def tameE {A : Type*} [AddCommGroup A] (q : ℕ) (Φ τ : G) (D : G → G → A) : A :=
  D Φ τ - D (τ ^ q) Φ - ∑ i ∈ Finset.range q, D (τ ^ i) τ

/-- The 2-cochain (6) built from 1-cochains `p, Q, z, W'` and scalar cochains
`c, U'`, with matrix action `act` and scalar character `χ`. -/
def xiCochain (act : G → M2 K → M2 K) (χ : G → K) (p Q z W : G → M2 K) (c u : G → K)
    (g h : G) : M2 K :=
  xi (Q g) (p g) (χ g * c h) (act g (z h)) (act g (W h)) (χ g * u h)

/-- For cochains on any monoid with `τ` acting trivially, `𝓔₅` of (6) is
`tameFunctional` of the values. The cocycle relation for `p, Q` along powers
of `τ` is the recursion used there. -/
theorem tameE_eq_tameFunctional (Φ τ : G) (act : G → M2 K → M2 K) (χ : G → K)
    (p Q z W : G → M2 K) (c u : G → K) (hact : ∀ i, act (τ ^ i) = id)
    (hχ : ∀ i, χ (τ ^ i) = 1) :
    tameE 5 Φ τ (xiCochain act χ p Q z W c u) =
      tameFunctional (p Φ) (Q Φ) (fun i => p (τ ^ i)) (fun i => Q (τ ^ i)) (z τ) (W τ)
        (z Φ) (W Φ) (c τ) (u τ) (c Φ) (u Φ) (act Φ) (χ Φ) := by
  simp only [tameE, tameFunctional, xiCochain, hact, hχ, one_mul, id]

theorem pow_recursion_of_cocycle (τ : G) (act : G → M2 K → M2 K) (p : G → M2 K)
    (hact : ∀ i, act (τ ^ i) = id) (hp : ∀ g h, p (g * h) = p g + act g (p h)) (i : ℕ) :
    p (τ ^ (i + 1)) = p (τ ^ i) + p (τ ^ 1) := by
  rw [pow_succ, hp, hact, pow_one, id]

/-! ### Coboundaries -/

/-- The inhomogeneous coboundary `dV(g,h) = g·V(h) - V(gh) + V(g)`. -/
def cobound {A : Type*} [AddCommGroup A] (act : G → A → A) (V : G → A) (g h : G) : A :=
  act g (V h) - V (g * h) + V g

/-- **Telescoping.** With `Φτ = τ^qΦ`,
`𝓔_q(dV) = Φ·V(τ) - ∑_{i<q} τ^i·V(τ) - τ^q·V(Φ) + V(Φ) - V(1)`. -/
theorem tameE_coboundary {A : Type*} [AddCommGroup A] (q : ℕ) (Φ τ : G)
    (hrel : Φ * τ = τ ^ q * Φ) (act : G → A → A) (V : G → A) :
    tameE q Φ τ (cobound act V) =
      act Φ (V τ) - ∑ i ∈ Finset.range q, act (τ ^ i) (V τ) - act (τ ^ q) (V Φ) + V Φ - V 1 := by
  have htel : ∑ i ∈ Finset.range q, cobound act V (τ ^ i) τ =
      ∑ i ∈ Finset.range q, act (τ ^ i) (V τ) + (V 1 - V (τ ^ q)) := by
    simp only [cobound, ← pow_succ]
    rw [show (∑ i ∈ Finset.range q, (act (τ ^ i) (V τ) - V (τ ^ (i + 1)) + V (τ ^ i))) =
        ∑ i ∈ Finset.range q, act (τ ^ i) (V τ) + ∑ i ∈ Finset.range q, (V (τ ^ i) - V (τ ^ (i + 1)))
        by rw [← Finset.sum_add_distrib]; congr 1; ext i; abel,
      Finset.sum_range_sub' (fun i => V (τ ^ i)), pow_zero]
  rw [tameE, htel]
  simp only [cobound, hrel]
  abel

/-- **A residual coboundary has zero tame reading at five.** In characteristic
three, if `τ` acts trivially, `Φ` negates `δ`, and `dV(1,1) = 0`
(a normalized cocycle, with `1` acting trivially), then `δ 𝓔₅(dV) = 0`. -/
theorem delta_tameE_coboundary [CharP K 3] (Φ τ : G) (hrel : Φ * τ = τ ^ 5 * Φ)
    (act : G → M2 K → M2 K) (V : G → M2 K) (hact : ∀ i, act (τ ^ i) = id)
    (hΦ : ∀ X, delta (act Φ X) = -delta X) (hnorm : cobound act V 1 1 = 0) :
    delta (tameE 5 Φ τ (cobound act V)) = 0 := by
  have hV1 : V 1 = 0 := by
    have h1 : act 1 = id := by simpa using hact 0
    simpa [cobound, h1] using hnorm
  rw [tameE_coboundary 5 Φ τ hrel, hV1]
  simp only [hact, id, Finset.sum_const, Finset.card_range, sub_add_cancel, sub_zero]
  rw [delta_sub, hΦ, delta_nsmul]
  push_cast
  linear_combination (-2 * delta (V τ)) * three_eq_zero (K := K)

/-- Without normalization the functional does not kill coboundaries: the
defect is `-δ(V(1))`. -/
theorem delta_tameE_coboundary_general [CharP K 3] (Φ τ : G) (hrel : Φ * τ = τ ^ 5 * Φ)
    (act : G → M2 K → M2 K) (V : G → M2 K) (hact : ∀ i, act (τ ^ i) = id)
    (hΦ : ∀ X, delta (act Φ X) = -delta X) :
    delta (tameE 5 Φ τ (cobound act V)) = -delta (V 1) := by
  rw [tameE_coboundary 5 Φ τ hrel]
  simp only [hact, id, Finset.sum_const, Finset.card_range, sub_add_cancel]
  rw [delta_sub, delta_sub, hΦ, delta_nsmul]
  push_cast
  linear_combination (-2 * delta (V τ)) * three_eq_zero (K := K)

end Group

/-! ### The residual Frobenius action -/

section Frobenius
variable {K : Type*} [Field K]

/-- The residual action of `Φ` at five: it negates the diagonal and fixes the
off-diagonal entries (`ε(Φ) = 5 ≡ -1`, with seed conjugation by `5^{±1} ≡ -1`
on `T, L`). -/
def negDiag (X : M2 K) : M2 K := !![-X 0 0, X 0 1; X 1 0, -X 1 1]

theorem negDiag_H (x : K) : negDiag (x • H K) = (-x) • H K := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [negDiag, H]

theorem delta_negDiag (X : M2 K) : delta (negDiag X) = -delta X := by
  simp [delta, negDiag]; ring

end Frobenius

end ReductiveReciprocity.JLMixedFive
