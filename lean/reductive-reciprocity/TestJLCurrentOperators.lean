import ReductiveReciprocity.JLCurrentOperators
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Data.Complex.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations

open ReductiveReciprocity.JLCurrentOperators MvPolynomial

/-! Checks for the current operators of INNER-SPEH-THREE-FIELDS §3 and
INNER-SPEH-KERNEL-FIELDS §3. -/

/-! ## The key identity on a concrete special logarithm -/

local notation "M₂" => Matrix (Fin 2) (Fin 2) ℚ

example : ⁅specialLog (3 : ℚ), ⁅specialLog (3 : ℚ), ⁅specialLog (3 : ℚ), (!![1, 2; 3, 4] : M₂)⁆⁆⁆
    = (12 : ℚ) • ⁅specialLog (3 : ℚ), (!![1, 2; 3, 4] : M₂)⁆ := by
  rw [specialLog_ad_cube]; norm_num

example : ⁅specialLog (3 : ℚ), (!![1, 2; 3, 4] : M₂)⁆ = !![3, 4; 3, 6] - !![6, 1; 12, 3] := by
  rw [Ring.lie_def, specialLog, Matrix.mul_fin_two, Matrix.mul_fin_two]; norm_num

/-- Control: without `Commute (a * a) b` the identity `ad_a³ b = 4 a² [a,b]` fails. For the idempotent
`a = E₁₁`, `ad_a³ = ad_a`. -/
example : ⁅(!![1, 0; 0, 0] : M₂), ⁅(!![1, 0; 0, 0] : M₂), ⁅(!![1, 0; 0, 0] : M₂),
      (!![0, 1; 0, 0] : M₂)⁆⁆⁆
    ≠ (4 : ℚ) • ((!![1, 0; 0, 0] : M₂) * !![1, 0; 0, 0]) * ⁅(!![1, 0; 0, 0] : M₂), !![0, 1; 0, 0]⁆ := by
  intro h
  have := congrFun (congrFun h 0) 1
  simp [Ring.lie_def, Matrix.mul_apply, Fin.sum_univ_two] at this

/-! ## The polynomial ring `ℂ[X, Y]` with `i = √-1` -/

local notation "P" => MvPolynomial (Fin 2) ℂ
local notation "𝕏" => (X 0 : P)
local notation "𝕐" => (X 1 : P)
local notation "𝕚" => (C Complex.I : P)
local notation "ℍ" => (axisH : Matrix (Fin 2) (Fin 2) P)

theorem i_sq : 𝕚 ^ 2 = -1 := by rw [← map_pow, Complex.I_sq, map_neg, map_one]

theorem two_Y_ne : (2 : P) * 𝕐 ≠ 0 := by
  intro h
  have := congrArg (eval fun _ => (1 : ℂ)) h
  simp at this

example (p : P) : op (𝕏 • ℍ) (𝕐 • ℍ) (p • axisIR 𝕚) = (p * (𝕏 + 𝕐)) • axisIS 𝕚 :=
  axis_sum_H_IR _ _ _ _

example (p : P) : op (𝕏 • axisIR 𝕚) (𝕐 • axisIR 𝕚) (p • axisIS 𝕚) = -((p * (𝕏 + 𝕐)) • ℍ) := by
  rw [axis_sum_IR_IS, i_sq, mul_neg_one, neg_smul]

example (p : P) : op (𝕏 • axisIS 𝕚) (𝕐 • axisIS 𝕚) (p • ℍ) = -((p * (𝕏 + 𝕐)) • axisIR 𝕚) :=
  axis_sum_IS_H _ _ _ _

example (p : P) : op (𝕏 • axisIR 𝕚) (𝕐 • axisIR 𝕚) (p • axisIR 𝕚) = (p * (𝕏 - 𝕐)) • 1 :=
  axis_diff_IR _ _ _ _ i_sq

example (p : P) : op (𝕏 • axisIS 𝕚) (𝕐 • axisIS 𝕚) (p • axisIS 𝕚) = -((p * (𝕏 - 𝕐)) • 1) :=
  axis_diff_IS _ _ _ _ i_sq

/-- The axes are the trace-free squares `1, 1, -1`. -/
example : axisIR 𝕚 * axisIR 𝕚 = 1 ∧ axisIS 𝕚 * axisIS 𝕚 = -1 := by
  rw [axisIR_sq, axisIS_sq, i_sq, neg_neg, one_smul, neg_one_smul]; exact ⟨rfl, rfl⟩

example : (axisIS 𝕚).trace = 0 ∧ axisIS 𝕚 * axisIS 𝕚 = (-(axisIS 𝕚).det) • 1 :=
  ⟨trace_axisIS _, sq_of_trace_zero _ (trace_axisIS _)⟩

/-- Two degree-two outputs: trace-free `(X² - Y²) H` and scalar `(X - Y)² I`. -/
example : op (𝕏 ^ 2 • ℍ) (𝕐 ^ 2 • ℍ) 1 = (𝕏 ^ 2 - 𝕐 ^ 2) • ℍ ∧
    op (𝕏 • ℍ) (𝕐 • ℍ) (op (𝕏 • ℍ) (𝕐 • ℍ) 1) = (𝕏 - 𝕐) ^ 2 • 1 :=
  ⟨axisH_degree_two _ _, axisH_degree_one_twice _ _⟩

/-- Repeating an anticommuting axis: `(X - Y) i r` becomes `(X - Y)(X + Y)² H² i r`. -/
example : (op (𝕏 • ℍ) (𝕐 • ℍ))^[2] ((𝕏 - 𝕐) • axisIR 𝕚)
    = ((𝕏 - 𝕐) * (𝕏 + 𝕐) ^ 2) • axisIR 𝕚 := by
  rw [anticomm_iterate _ _ _ _ _ (axisIR_anticomm _), sq ℍ, axisH_sq, one_mul]

/-! ## Negative controls in `ℂ[X, Y]` -/

example : op (𝕏 • ℍ) (𝕐 • ℍ) ((1 : P) • ℍ) ≠ ((1 : P) * (𝕏 + 𝕐)) • (ℍ * ℍ) :=
  axis_repeated_not_sum _ _ two_Y_ne

example : op (𝕏 • ℍ) (𝕐 • ℍ) ((1 : P) • (ℍ + axisIR 𝕚))
    ≠ ((1 : P) * (𝕏 + 𝕐)) • (ℍ * (ℍ + axisIR 𝕚)) :=
  axis_nonanticomm_not_sum _ _ _ two_Y_ne

/-- `H + i r` indeed fails to anticommute with `H`. -/
example : (ℍ + axisIR 𝕚) * ℍ ≠ -(ℍ * (ℍ + axisIR 𝕚)) := by
  intro h
  have := congrFun (congrFun h 0) 0
  simp [axisH, axisIR, Matrix.mul_apply, Fin.sum_univ_two] at this
  have h2 : (2 : P) = 0 := by linear_combination this
  exact two_Y_ne (by rw [h2, zero_mul])

/-! ## The truncation hypotheses are satisfiable: `ℚ[X, Y] / (X, Y)³` -/

section Truncated

local notation "I₀" => (Ideal.span {X 0, X 1} : Ideal (MvPolynomial (Fin 2) ℚ))
local notation "T" => MvPolynomial (Fin 2) ℚ ⧸ I₀ ^ 3
local notation "𝔪" => Ideal.map (Ideal.Quotient.mk (I₀ ^ 3)) I₀

theorem cube_bot : 𝔪 ^ 3 = ⊥ := by
  rw [← Ideal.map_pow, Ideal.map_quotient_self]

theorem memX (j : Fin 2) : Ideal.Quotient.mk (I₀ ^ 3) (X j) ∈ 𝔪 :=
  Ideal.mem_map_of_mem _ (Ideal.subset_span (by fin_cases j <;> simp))

example (d d' W : Matrix (Fin 2) (Fin 2) T)
    (hW : Trunc 𝔪 1 W) :
    let x := Ideal.Quotient.mk (I₀ ^ 3) (X 0)
    let y := Ideal.Quotient.mk (I₀ ^ 3) (X 1)
    op (x • d + x ^ 2 • d') (y • d + y ^ 2 • d') (op (x • d + x ^ 2 • d') (y • d + y ^ 2 • d') (1 + W))
      = (x - y) ^ 2 • (d * d) ∧
    op (x ^ 2 • d) (y ^ 2 • d) (1 + W) = (x ^ 2 - y ^ 2) • d :=
  ⟨trunc_degree_one_twice (memX 0) (memX 1) cube_bot d d' W hW,
    trunc_degree_two (memX 0) (memX 1) cube_bot d W hW⟩

end Truncated

#print axioms ad_cube_of_commute
#print axioms ad_cube_of_sq
#print axioms op_comm
#print axioms opHom_comm
#print axioms degree_two_pair
#print axioms degree_one_twice
#print axioms pure_power_pair
#print axioms pure_power_twice
#print axioms anticomm_defect
#print axioms anticomm_axis
#print axioms repeated_axis
#print axioms anticomm_iterate
#print axioms trunc_degree_two
#print axioms trunc_degree_one_lead
#print axioms trunc_degree_one_twice
#print axioms sq_of_trace_zero
#print axioms axis_sum_H_IR
#print axioms axis_sum_IR_IS
#print axioms axis_sum_IS_H
#print axioms axis_diff_IR
#print axioms axis_diff_IS
#print axioms axisH_degree_one_twice
#print axioms axis_repeated_not_sum
#print axioms axis_nonanticomm_not_sum
#print axioms specialLog_ad_cube
#print axioms bracket_specialLog_conj
#print axioms two_Y_ne
#print axioms cube_bot
