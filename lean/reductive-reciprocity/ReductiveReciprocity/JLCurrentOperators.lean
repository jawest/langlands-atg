import Mathlib.Algebra.Ring.Commute
import Mathlib.Data.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.RingTheory.Ideal.Operations
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-! # Current operators behind the pure terminal directions

This file formalizes the noncommutative algebra of `INNER-SPEH-THREE-FIELDS.md`, §3,
and `INNER-SPEH-KERNEL-FIELDS.md`, §3.2–3.3.

* `ad_cube_of_commute`, `ad_cube_of_sq`: if `A²` commutes with `B`, then
  `[A,[A,[A,B]]] = 4 A² [A,B]`. In particular `A² = x • 1` gives `4x[A,B]`
  (THREE-FIELDS (6), KERNEL-FIELDS (11)).
* `op L R M = L M - M R` is the bimodule operator `D_(L,R)`. On the matrix
  polynomials one takes `L = A(X)` and `R = A(Y)`. `op_comm` is the commutator
  formula, and `opHom_comm` is its instance for evaluation homomorphisms
  (THREE-FIELDS (5)).
* `degree_one_twice`: the pair `(X D, Y D)` applied twice to `1` gives
  `(X - Y)² D²`. `degree_two_pair`: the pair `(X² D, Y² D)` gives `(X² - Y²) D`
  (THREE-FIELDS (7)–(8)). `pure_power_pair` and `pure_power_twice` give the
  degree-`h` leading terms `a_h M` and `b_h M²` (KERNEL-FIELDS (12)).
* `anticomm_axis`: on anticommuting axes, the pair `(X A, Y A)` multiplies by
  `X + Y` (KERNEL-FIELDS (13)). `repeated_axis`: on a repeated axis it multiplies
  by `X - Y`. `anticomm_defect` is the exact error term when anticommutation fails.
* `Trunc`: matrix entries in `m ^ k`. With `X, Y ∈ m` and `m ^ 3 = ⊥` this
  models total degree at most two. `trunc_degree_two` and `trunc_degree_one_twice`
  give (7) and (8) exactly for `v = 1 + W` with `W` of positive degree and the
  lift `A = x D + x² D'`.
* The axes `H = r s`, `i r`, `i s` over any commutative ring with `i² = -1`, and
  their outputs. `axis_repeated_not_sum` and `axis_nonanticomm_not_sum` are negative
  controls: the `X + Y` rule fails when the axes commute or do not anticommute.

Arithmetic descent, lattice generation, the quotient by `D Q_t`, and every
assertion about the actual image of `N_T` stay outside Lean.
-/

namespace ReductiveReciprocity.JLCurrentOperators

/-! ## The cubic adjoint identity -/

section KeyIdentity

variable {Λ : Type*} [Ring Λ]

/-- If `a²` commutes with `b` then `[a,[a,[a,b]]] = 4 a² [a,b]`. -/
theorem ad_cube_of_commute (a b : Λ) (h : Commute (a * a) b) :
    ⁅a, ⁅a, ⁅a, b⁆⁆⁆ = 4 * (a * a) * ⁅a, b⁆ := by
  have e : ⁅a, ⁅a, ⁅a, b⁆⁆⁆ = a * (a * a * b) - 3 * (a * a * b * a)
      + 3 * (a * (b * (a * a))) - b * (a * a) * a := by
    simp only [Ring.lie_def]; noncomm_ring
  rw [e, ← h.eq]
  simp only [Ring.lie_def]; noncomm_ring

variable {S : Type*} [CommRing S] [Algebra S Λ]

/-- The key identity: `a² = x • 1` with central scalar `x` gives
`[a,[a,[a,b]]] = 4x[a,b]`. -/
theorem ad_cube_of_sq (a b : Λ) (x : S) (h : a * a = x • (1 : Λ)) :
    ⁅a, ⁅a, ⁅a, b⁆⁆⁆ = (4 * x) • ⁅a, b⁆ := by
  have h4 : ∀ y : Λ, (4 : S) • y = 4 * y := fun y => by rw [Algebra.smul_def, map_ofNat]
  rw [ad_cube_of_commute a b (h ▸ (Commute.one_left b).smul_left x), h, mul_smul, h4,
    mul_smul_comm, mul_one, smul_mul_assoc, mul_smul_comm]

end KeyIdentity

/-! ## The bimodule operator -/

section Operator

variable {Λ : Type*} [Ring Λ]

/-- `D_(L,R)(M) = L M - M R`. -/
def op (L R M : Λ) : Λ := L * M - M * R

theorem op_add (L R M N : Λ) : op L R (M + N) = op L R M + op L R N := by
  simp only [op]; noncomm_ring

theorem op_add_pair (L₁ L₂ R₁ R₂ M : Λ) :
    op (L₁ + L₂) (R₁ + R₂) M = op L₁ R₁ M + op L₂ R₂ M := by
  simp only [op]; noncomm_ring

/-- The commutator of two operators is the operator of the bracketed pair. -/
theorem op_comm (L R L' R' M : Λ) :
    op L R (op L' R' M) - op L' R' (op L R M) = op ⁅L, L'⁆ ⁅R, R'⁆ M := by
  simp only [op, Ring.lie_def]; noncomm_ring

/-- The operator of a logarithm `a`, evaluated on the left by `φ` and on the right
by `ψ`: `D_a M = a(X) M - M a(Y)`. -/
def opHom {T : Type*} [Ring T] (φ ψ : T →+* Λ) (a : T) (M : Λ) : Λ := op (φ a) (ψ a) M

/-- `[D_a, D_b] = D_[a,b]` for evaluation homomorphisms. -/
theorem opHom_comm {T : Type*} [Ring T] (φ ψ : T →+* Λ) (a b : T) (M : Λ) :
    opHom φ ψ a (opHom φ ψ b M) - opHom φ ψ b (opHom φ ψ a M) = opHom φ ψ ⁅a, b⁆ M := by
  simp only [opHom, op_comm, Ring.lie_def, map_sub, map_mul]

variable {S : Type*} [CommRing S] [Algebra S Λ]

theorem op_smul (L R M : Λ) (s : S) : op L R (s • M) = s • op L R M := by
  simp only [op, mul_smul_comm, smul_mul_assoc, smul_sub]

/-- The basic scalar-pair rule. -/
theorem op_smul_pair (X Y p : S) (a c b : Λ) :
    op (X • a) (Y • c) (p • b) = (p * X) • (a * b) - (p * Y) • (b * c) := by
  simp only [op, mul_smul_comm, smul_mul_assoc, smul_smul, mul_comm X p, mul_comm Y p]

theorem op_smul_pair_one (X Y : S) (a c : Λ) : op (X • a) (Y • c) 1 = X • a - Y • c := by
  simp only [op, smul_mul_assoc, mul_one, one_mul]

/-- The degree-two pair applied to `1` gives `(X² - Y²) D`. -/
theorem degree_two_pair (X Y : S) (d : Λ) :
    op (X ^ 2 • d) (Y ^ 2 • d) 1 = (X ^ 2 - Y ^ 2) • d := by
  rw [op_smul_pair_one, sub_smul]

/-- The degree-one pair applied twice to `1` gives `(X - Y)² D²`. -/
theorem degree_one_twice (X Y : S) (d : Λ) :
    op (X • d) (Y • d) (op (X • d) (Y • d) 1) = (X - Y) ^ 2 • (d * d) := by
  rw [op_smul_pair_one, ← sub_smul, op_smul_pair]
  module

/-- Degree `h`: the pair `(X^h M, Y^h M)` applied to `1` gives `a_h M`. -/
theorem pure_power_pair (h : ℕ) (X Y : S) (m : Λ) :
    op (X ^ h • m) (Y ^ h • m) 1 = (X ^ h - Y ^ h) • m := by
  rw [op_smul_pair_one, sub_smul]

/-- Degree `h + 1`: a degree-one pair after a degree-`h` pair gives `b_(h+1) M²`. -/
theorem pure_power_twice (h : ℕ) (X Y : S) (m : Λ) :
    op (X • m) (Y • m) (op (X ^ h • m) (Y ^ h • m) 1)
      = ((X - Y) * (X ^ h - Y ^ h)) • (m * m) := by
  rw [pure_power_pair, op_smul_pair]
  module

/-- The exact defect of the `X + Y` rule. -/
theorem anticomm_defect (X Y p : S) (a b : Λ) :
    op (X • a) (Y • a) (p • b) = (p * (X + Y)) • (a * b) - (p * Y) • (a * b + b * a) := by
  rw [op_smul_pair]
  module

/-- On anticommuting axes the pair `(X A, Y A)` multiplies by `X + Y`. -/
theorem anticomm_axis (X Y p : S) (a b : Λ) (h : b * a = -(a * b)) :
    op (X • a) (Y • a) (p • b) = (p * (X + Y)) • (a * b) := by
  rw [anticomm_defect, h, add_neg_cancel, smul_zero, sub_zero]

/-- On a repeated axis the pair `(X B, Y B)` multiplies by `X - Y`. -/
theorem repeated_axis (X Y p : S) (b : Λ) :
    op (X • b) (Y • b) (p • b) = (p * (X - Y)) • (b * b) := by
  rw [op_smul_pair]
  module

/-- Repeating an anticommuting axis `k` times multiplies by `(X + Y)^k`. -/
theorem anticomm_iterate (X Y p : S) (a b : Λ) (h : b * a = -(a * b)) (k : ℕ) :
    (op (X • a) (Y • a))^[k] (p • b) = (p * (X + Y) ^ k) • (a ^ k * b) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hk : (a ^ k * b) * a = -(a * (a ^ k * b)) := by
      rw [mul_assoc, h, mul_neg, ← mul_assoc, ← pow_succ, pow_succ', mul_assoc]
    rw [Function.iterate_succ_apply', ih, anticomm_axis X Y _ a _ hk, pow_succ, pow_succ',
      mul_assoc, mul_assoc]

end Operator

/-! ## Truncation to total degree at most two -/

section Truncation

variable {S : Type*} [CommRing S] {n : Type*} (m : Ideal S)

/-- All entries lie in `m ^ k`. -/
def Trunc (k : ℕ) (M : Matrix n n S) : Prop := ∀ i j, M i j ∈ m ^ k

variable {m}

theorem Trunc.add {k : ℕ} {M N : Matrix n n S} (hM : Trunc m k M) (hN : Trunc m k N) :
    Trunc m k (M + N) := fun i j => Ideal.add_mem _ (hM i j) (hN i j)

theorem Trunc.sub {k : ℕ} {M N : Matrix n n S} (hM : Trunc m k M) (hN : Trunc m k N) :
    Trunc m k (M - N) := fun i j => Ideal.sub_mem _ (hM i j) (hN i j)

theorem Trunc.mono {k l : ℕ} (hkl : k ≤ l) {M : Matrix n n S} (hM : Trunc m l M) :
    Trunc m k M := fun i j => Ideal.pow_le_pow_right hkl (hM i j)

theorem trunc_smul_of_mem {k : ℕ} {s : S} (hs : s ∈ m ^ k) (M : Matrix n n S) :
    Trunc m k (s • M) := fun i j => by
  simpa [Matrix.smul_apply, smul_eq_mul] using Ideal.mul_mem_right (M i j) _ hs

theorem Trunc.eq_zero (hm : m ^ 3 = ⊥) {k : ℕ} (hk : 3 ≤ k) {M : Matrix n n S}
    (hM : Trunc m k M) : M = 0 := by
  ext i j
  have := Ideal.pow_le_pow_right hk (hM i j)
  rwa [hm, Ideal.mem_bot] at this

variable [Fintype n]

theorem Trunc.mul {a b : ℕ} {L M : Matrix n n S} (hL : Trunc m a L) (hM : Trunc m b M) :
    Trunc m (a + b) (L * M) := fun i j => by
  rw [Matrix.mul_apply, pow_add]
  exact Submodule.sum_mem _ fun l _ => Ideal.mul_mem_mul (hL i l) (hM l j)

variable [DecidableEq n]

/-- A pair of degree `a` raises the degree by `a`. -/
theorem Trunc.op {a b : ℕ} {L R M : Matrix n n S} (hL : Trunc m a L) (hR : Trunc m a R)
    (hM : Trunc m b M) : Trunc m (a + b) (op L R M) := by
  have h := hM.mul hR
  rw [Nat.add_comm] at h
  exact (hL.mul hM).sub h

variable {X Y : S} (hX : X ∈ m) (hY : Y ∈ m) (hm : m ^ 3 = ⊥)
include hX hY

include hm in
/-- (7): for `v = 1 + W` with `W` of positive degree, the pure degree-two pair
gives exactly `(X² - Y²) D`. -/
theorem trunc_degree_two (d W : Matrix n n S) (hW : Trunc m 1 W) :
    op (X ^ 2 • d) (Y ^ 2 • d) (1 + W) = (X ^ 2 - Y ^ 2) • d := by
  have h3 : op (X ^ 2 • d) (Y ^ 2 • d) W = 0 :=
    Trunc.eq_zero hm le_rfl <| Trunc.op (trunc_smul_of_mem (Ideal.pow_mem_pow hX 2) d)
      (trunc_smul_of_mem (Ideal.pow_mem_pow hY 2) d) hW
  rw [op_add, degree_two_pair, h3, add_zero]

/-- The lift `x D + x² D'` applied once to `v = 1 + W` is `(X - Y) D` plus degree two. -/
theorem trunc_degree_one_lead (d d' W : Matrix n n S) (hW : Trunc m 1 W) :
    Trunc m 2 (op (X • d + X ^ 2 • d') (Y • d + Y ^ 2 • d') (1 + W) - (X - Y) • d) := by
  have hX1 : X ∈ m ^ 1 := (pow_one m).symm ▸ hX
  have hY1 : Y ∈ m ^ 1 := (pow_one m).symm ▸ hY
  have hL : Trunc m 1 (X • d + X ^ 2 • d') :=
    (trunc_smul_of_mem hX1 d).add
      ((trunc_smul_of_mem (Ideal.pow_mem_pow hX 2) d').mono (by norm_num))
  have hR : Trunc m 1 (Y • d + Y ^ 2 • d') :=
    (trunc_smul_of_mem hY1 d).add
      ((trunc_smul_of_mem (Ideal.pow_mem_pow hY 2) d').mono (by norm_num))
  have e : op (X • d + X ^ 2 • d') (Y • d + Y ^ 2 • d') (1 + W) - (X - Y) • d
      = (X ^ 2 - Y ^ 2) • d' + op (X • d + X ^ 2 • d') (Y • d + Y ^ 2 • d') W := by
    rw [op_add, op_add_pair, op_smul_pair_one, op_smul_pair_one]
    module
  rw [e]
  exact (trunc_smul_of_mem (Ideal.sub_mem _ (Ideal.pow_mem_pow hX 2)
    (Ideal.pow_mem_pow hY 2)) d').add (hL.op hR hW)

include hm in
/-- (8): the lift `x D + x² D'` applied twice to `v = 1 + W` gives exactly
`(X - Y)² D²`. -/
theorem trunc_degree_one_twice (d d' W : Matrix n n S) (hW : Trunc m 1 W) :
    op (X • d + X ^ 2 • d') (Y • d + Y ^ 2 • d')
        (op (X • d + X ^ 2 • d') (Y • d + Y ^ 2 • d') (1 + W))
      = (X - Y) ^ 2 • (d * d) := by
  set L := X • d + X ^ 2 • d'
  set R := Y • d + Y ^ 2 • d'
  have hX1 : X ∈ m ^ 1 := (pow_one m).symm ▸ hX
  have hY1 : Y ∈ m ^ 1 := (pow_one m).symm ▸ hY
  have hL : Trunc m 1 L := (trunc_smul_of_mem hX1 d).add
    ((trunc_smul_of_mem (Ideal.pow_mem_pow hX 2) d').mono (by norm_num))
  have hR : Trunc m 1 R := (trunc_smul_of_mem hY1 d).add
    ((trunc_smul_of_mem (Ideal.pow_mem_pow hY 2) d').mono (by norm_num))
  have hE := trunc_degree_one_lead hX hY d d' W hW
  set E := op L R (1 + W) - (X - Y) • d
  have hsplit : op L R (1 + W) = (X - Y) • d + E := by simp [E]
  have hE0 : op L R E = 0 := Trunc.eq_zero hm le_rfl (hL.op hR hE)
  have hd' : op (X ^ 2 • d') (Y ^ 2 • d') ((X - Y) • d) = 0 :=
    Trunc.eq_zero hm le_rfl <| Trunc.op (trunc_smul_of_mem (Ideal.pow_mem_pow hX 2) d')
      (trunc_smul_of_mem (Ideal.pow_mem_pow hY 2) d')
      (trunc_smul_of_mem (Ideal.sub_mem _ hX1 hY1) d)
  rw [hsplit, op_add, hE0, add_zero, op_add_pair, hd', add_zero, op_smul_pair]
  module

end Truncation

/-! ## The trace-free axes -/

section Axes

variable {S : Type*} [CommRing S]

/-- A trace-free two-by-two matrix squares to a scalar. -/
theorem sq_of_trace_zero (b : Matrix (Fin 2) (Fin 2) S) (h : b.trace = 0) :
    b * b = (-b.det) • (1 : Matrix (Fin 2) (Fin 2) S) := by
  rw [Matrix.trace_fin_two] at h
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.det_fin_two] <;>
    first
    | linear_combination b 0 0 * h
    | linear_combination b 0 1 * h
    | linear_combination b 1 0 * h
    | linear_combination b 1 1 * h

/-- `r`, `s` and `H = r s` of THREE-FIELDS §1. -/
def rotR : Matrix (Fin 2) (Fin 2) S := !![0, -1; 1, 0]
def reflS : Matrix (Fin 2) (Fin 2) S := !![1, 0; 0, -1]
def axisH : Matrix (Fin 2) (Fin 2) S := !![0, 1; 1, 0]

variable (i : S)

/-- The axes `i r` and `i s`. -/
def axisIR : Matrix (Fin 2) (Fin 2) S := !![0, -i; i, 0]
def axisIS : Matrix (Fin 2) (Fin 2) S := !![i, 0; 0, -i]

theorem axisH_eq : (axisH : Matrix (Fin 2) (Fin 2) S) = rotR * reflS := by
  simp [axisH, rotR, reflS, Matrix.mul_fin_two]

theorem axisIR_eq : axisIR i = i • rotR := by
  ext a b; fin_cases a <;> fin_cases b <;> simp [axisIR, rotR]

theorem axisIS_eq : axisIS i = i • reflS := by
  ext a b; fin_cases a <;> fin_cases b <;> simp [axisIS, reflS]

theorem trace_axisH : (axisH : Matrix (Fin 2) (Fin 2) S).trace = 0 := by
  simp [axisH, Matrix.trace_fin_two]

theorem trace_axisIR : (axisIR i).trace = 0 := by
  simp [axisIR, Matrix.trace_fin_two]

theorem trace_axisIS : (axisIS i).trace = 0 := by
  simp [axisIS, Matrix.trace_fin_two]

theorem axisH_mul_axisIR : axisH * axisIR i = axisIS i := by
  simp [axisH, axisIR, axisIS, Matrix.mul_fin_two]

theorem axisIR_mul_axisIS : axisIR i * axisIS i = i ^ 2 • axisH := by
  ext a b; fin_cases a <;> fin_cases b <;>
    simp [axisH, axisIR, axisIS, Matrix.mul_fin_two, sq]

theorem axisIS_mul_axisH : axisIS i * axisH = -axisIR i := by
  ext a b; fin_cases a <;> fin_cases b <;> simp [axisH, axisIR, axisIS, Matrix.mul_fin_two]

theorem axisIR_anticomm : axisIR i * axisH = -(axisH * axisIR i) := by
  ext a b; fin_cases a <;> fin_cases b <;> simp [axisH, axisIR, Matrix.mul_fin_two]

theorem axisIS_anticomm : axisIS i * axisIR i = -(axisIR i * axisIS i) := by
  ext a b; fin_cases a <;> fin_cases b <;> simp [axisIR, axisIS, Matrix.mul_fin_two]

theorem axisH_anticomm : axisH * axisIS i = -(axisIS i * axisH) := by
  ext a b; fin_cases a <;> fin_cases b <;> simp [axisH, axisIS, Matrix.mul_fin_two]

theorem axisH_sq : (axisH : Matrix (Fin 2) (Fin 2) S) * axisH = 1 := by
  ext a b; fin_cases a <;> fin_cases b <;> simp [axisH, Matrix.mul_fin_two]

theorem axisIR_sq : axisIR i * axisIR i = (-i ^ 2) • (1 : Matrix (Fin 2) (Fin 2) S) := by
  ext a b; fin_cases a <;> fin_cases b <;> simp [axisIR, Matrix.mul_fin_two, sq]

theorem axisIS_sq : axisIS i * axisIS i = i ^ 2 • (1 : Matrix (Fin 2) (Fin 2) S) := by
  ext a b; fin_cases a <;> fin_cases b <;> simp [axisIS, Matrix.mul_fin_two, sq]

/-! ### The `X + Y` rule cycles through the axes -/

variable (X Y p : S)

theorem axis_sum_H_IR : op (X • axisH) (Y • axisH) (p • axisIR i) = (p * (X + Y)) • axisIS i := by
  rw [anticomm_axis X Y p _ _ (axisIR_anticomm i), axisH_mul_axisIR]

theorem axis_sum_IR_IS :
    op (X • axisIR i) (Y • axisIR i) (p • axisIS i) = (p * (X + Y) * i ^ 2) • axisH := by
  rw [anticomm_axis X Y p _ _ (axisIS_anticomm i), axisIR_mul_axisIS, smul_smul]

theorem axis_sum_IS_H :
    op (X • axisIS i) (Y • axisIS i) (p • axisH) = -((p * (X + Y)) • axisIR i) := by
  rw [anticomm_axis X Y p _ _ (axisH_anticomm i), axisIS_mul_axisH, smul_neg]

/-! ### The `X - Y` rule makes the output scalar -/

theorem axis_diff_H : op (X • axisH) (Y • axisH) (p • axisH)
    = (p * (X - Y)) • (1 : Matrix (Fin 2) (Fin 2) S) := by
  rw [repeated_axis, axisH_sq]

theorem axis_diff_IR (hi : i ^ 2 = -1) : op (X • axisIR i) (Y • axisIR i) (p • axisIR i)
    = (p * (X - Y)) • (1 : Matrix (Fin 2) (Fin 2) S) := by
  rw [repeated_axis, axisIR_sq, hi, neg_neg, one_smul]

theorem axis_diff_IS (hi : i ^ 2 = -1) : op (X • axisIS i) (Y • axisIS i) (p • axisIS i)
    = -((p * (X - Y)) • (1 : Matrix (Fin 2) (Fin 2) S)) := by
  rw [repeated_axis, axisIS_sq, hi, neg_one_smul, smul_neg]

/-! ### The two degree-two outputs on the axis `H` -/

theorem axisH_degree_two : op (X ^ 2 • axisH) (Y ^ 2 • axisH) 1
    = (X ^ 2 - Y ^ 2) • (axisH : Matrix (Fin 2) (Fin 2) S) :=
  degree_two_pair X Y _

theorem axisH_degree_one_twice : op (X • axisH) (Y • axisH) (op (X • axisH) (Y • axisH) 1)
    = (X - Y) ^ 2 • (1 : Matrix (Fin 2) (Fin 2) S) := by
  rw [degree_one_twice, axisH_sq]

/-! ### Negative controls -/

/-- The repeated axis `H` does not obey the `X + Y` rule. -/
theorem axis_repeated_not_sum (hY : (2 : S) * Y ≠ 0) :
    op (X • axisH) (Y • axisH) ((1 : S) • axisH) ≠ ((1 : S) * (X + Y)) • ((axisH : Matrix (Fin 2) (Fin 2) S) * axisH) := by
  rw [axis_diff_H, axisH_sq]
  intro h
  have := congrFun (congrFun h 0) 0
  simp at this
  exact hY (by linear_combination -this)

/-- `H + i r` does not anticommute with `H`, and the `X + Y` rule fails for it. -/
theorem axis_nonanticomm_not_sum (hY : (2 : S) * Y ≠ 0) :
    op (X • axisH) (Y • axisH) ((1 : S) • (axisH + axisIR i))
      ≠ ((1 : S) * (X + Y)) • (axisH * (axisH + axisIR i)) := by
  have hac : axisH * (axisH + axisIR i) + (axisH + axisIR i) * axisH
      = (2 : S) • (1 : Matrix (Fin 2) (Fin 2) S) := by
    rw [mul_add, add_mul, axisIR_anticomm, axisH_sq, two_smul]; abel
  rw [anticomm_defect, hac]
  intro h
  have h0 := congrFun (congrFun (sub_eq_self.mp h) 0) 0
  simp at h0
  exact hY (by linear_combination h0)

/-! ### A special logarithm `A² = x I` and a conjugate with another kernel line -/

/-- `A = [[0,1],[x,0]]`: trace-free with `A² = x I`, nilpotent constant term. -/
def specialLog (x : S) : Matrix (Fin 2) (Fin 2) S := !![0, 1; x, 0]

theorem specialLog_sq (x : S) : specialLog x * specialLog x = x • (1 : Matrix (Fin 2) (Fin 2) S) := by
  ext a b; fin_cases a <;> fin_cases b <;> simp [specialLog, Matrix.mul_fin_two]

theorem trace_specialLog (x : S) : (specialLog x).trace = 0 := by
  simp [specialLog, Matrix.trace_fin_two]

theorem specialLog_ad_cube (x : S) (b : Matrix (Fin 2) (Fin 2) S) :
    ⁅specialLog x, ⁅specialLog x, ⁅specialLog x, b⁆⁆⁆ = (4 * x) • ⁅specialLog x, b⁆ :=
  ad_cube_of_sq _ _ x (specialLog_sq x)

/-- The constant term `A₀` and its `H`-conjugate have different kernel lines; their
bracket is `s ≠ 0`. -/
theorem bracket_specialLog_conj :
    ⁅specialLog (0 : S), (axisH : Matrix (Fin 2) (Fin 2) S) * specialLog 0 * axisH⁆ = reflS := by
  ext a b; fin_cases a <;> fin_cases b <;>
    simp [Ring.lie_def, specialLog, axisH, reflS, Matrix.mul_fin_two]

end Axes

end ReductiveReciprocity.JLCurrentOperators
