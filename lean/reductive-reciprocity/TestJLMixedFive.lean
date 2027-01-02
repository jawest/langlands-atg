import ReductiveReciprocity.JLMixedFive
import Mathlib.Algebra.Field.ZMod

open Matrix ReductiveReciprocity.JLMixedFive

/-! Checks for the corrected mixed test at five. -/

/-! The `T, L` basis is the signed dihedral data at five: with `j² = -1`,
`T = jS₀ - RS₀`, `L = -jS₀ - RS₀`, `H = jR`, in characteristic three. -/

section Dihedral
variable {K : Type*} [Field K] [CharP K 3] (j : K) (hj : j * j = -1)

include hj in
example :
    let R : M2 K := !![0, -1; 1, 0]
    let S₀ : M2 K := !![1, 0; 0, -1]
    let T₅ : M2 K := j • S₀ - R * S₀
    let L₅ : M2 K := -(j • S₀) - R * S₀
    T₅ * T₅ = 0 ∧ L₅ * L₅ = 0 ∧ T₅ * L₅ + L₅ * T₅ = 1 ∧ br T₅ L₅ = j • R ∧
      L₅ - T₅ = j • S₀ := by
  intro R S₀ T₅ L₅
  have h3 : (3 : K) = 0 := three_eq_zero
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
    ext i k <;> fin_cases i <;> fin_cases k <;>
    simp [R, S₀, T₅, L₅, br, Matrix.mul_apply]
  all_goals first
      | linear_combination (0) * hj + (0) * h3
      | linear_combination (0) * hj + (1) * h3
      | linear_combination (0) * hj + (-1) * h3
      | linear_combination (0) * hj + (j) * h3
      | linear_combination (0) * hj + (-j) * h3
      | linear_combination (0) * hj + (j ^ 2) * h3
      | linear_combination (0) * hj + (-j ^ 2) * h3
      | linear_combination (0) * hj + (2) * h3
      | linear_combination (0) * hj + (-2) * h3
      | linear_combination (1) * hj + (0) * h3
      | linear_combination (1) * hj + (1) * h3
      | linear_combination (1) * hj + (-1) * h3
      | linear_combination (1) * hj + (j) * h3
      | linear_combination (1) * hj + (-j) * h3
      | linear_combination (1) * hj + (j ^ 2) * h3
      | linear_combination (1) * hj + (-j ^ 2) * h3

end Dihedral

/-! Positive: over `ZMod 3`, `Φ` negating the diagonal. -/

abbrev K3 := ZMod 3

instance : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩

theorem inv_two_K3 : (2 : K3)⁻¹ = 2 := inv_eq_of_mul_eq_one_right (by decide)

/-- Division by two in `ZMod 3` is multiplication by two; this makes the
definitions kernel-computable for `decide`. -/
theorem div_two_K3 (x : K3) : x / 2 = x * 2 := by rw [div_eq_mul_inv, inv_two_K3]

theorem pPow_rec : ∀ i, ((i + 1 : ℕ) : K3) • U K3 = ((i : ℕ) : K3) • U K3 + ((1 : ℕ) : K3) • U K3 :=
  fun i => by push_cast; rw [add_smul]

theorem QPow_rec : ∀ i, ((i + 1 : ℕ) : K3) • (U K3 + T K3) =
    ((i : ℕ) : K3) • (U K3 + T K3) + ((1 : ℕ) : K3) • (U K3 + T K3) :=
  fun i => by push_cast; rw [add_smul]

/-- The test value is `1`, for all diagonal entries and `U'(Φ)`. -/
example (α γ b uΦ χΦ : K3) (d₁ d₂ : Fin 2 → K3) :
    delta (tameFunctional (H K3) ((1 : K3) • H K3) (fun i => (i : K3) • U K3)
      (fun i => (i : K3) • (U K3 + T K3)) (α • H K3) (γ • H K3) (U K3 + diagonal d₁)
      (-b • U K3 + diagonal d₂) 0 0 0 uΦ negDiag χΦ) = 1 := by
  refine mixed_test_five pPow_rec QPow_rec α γ b uΦ χΦ d₁ d₂ negDiag
    (fun x => ⟨-x, negDiag_H x⟩) (by simp) ?_
  rw [residual_value_note]
  simp [U]

example : (1 : K3) ≠ 0 := by decide

/-- A direct evaluation, independent of the general formula. -/
example : delta (tameFunctional (H K3) (H K3) (fun i => (i : K3) • U K3)
      (fun i => (i : K3) • (U K3 + T K3)) (2 • H K3) (H K3) (U K3 + diagonal ![1, 2])
      (U K3 + diagonal ![2, 0]) 0 0 0 1 negDiag 1) = 1 := by
  simp only [tameFunctional, xi, trFree, delta, div_two_K3]
  decide

/-- The same from the gauge, with integral corrections. -/
example (X Y : M2 ℤ) :
    delta (tameFunctional (H K3) ((1 : K3) • H K3) (fun i => (i : K3) • U K3)
      (fun i => (i : K3) • (red K3 (threeLogInt X Y) + (1 : K3) • T K3)) ((1 : K3) • H K3)
      ((0 : K3) • H K3) (U K3 + diagonal ![2, 1]) (-(-1 : K3) • U K3 + diagonal ![0, 1])
      0 0 0 2 negDiag 1) = 1 :=
  mixed_test_five_of_gauge (fun i => by push_cast; rw [add_smul])
    (fun i => by push_cast; rw [add_smul]) 1 0 (-1) 2 1 ![2, 1] ![0, 1] negDiag
    (fun x => ⟨-x, negDiag_H x⟩) (by simp) X Y (by simp)

/-! The gauge in characteristic zero. -/

example : let ρ : M2 ℚ := 1 + (3 : ℚ) • T ℚ
    let V : M2 ℚ := (-(1 / 3 : ℚ)) • H ℚ
    ρ * V * ρ⁻¹ - V = (2 : ℚ) • T ℚ := dV_tau

example : (1 + (3 : ℤ) • T ℤ) * H ℤ * (1 - (3 : ℤ) • T ℤ) - H ℤ = (-6 : ℤ) • T ℤ := conj_H

/-! Negative controls. -/

/-- The gauge `dV(τ) = T` makes the test vanish. -/
example (α γ b uΦ χΦ : K3) (d₁ d₂ : Fin 2 → K3) :
    delta (tameFunctional (H K3) ((1 : K3) • H K3) (fun i => (i : K3) • U K3)
      (fun i => (i : K3) • (U K3 + (3 : K3) • T K3)) (α • H K3) (γ • H K3)
      (U K3 + diagonal d₁) (-b • U K3 + diagonal d₂) 0 0 0 uΦ negDiag χΦ) = 0 := by
  refine mixed_test_five_wrong_gauge pPow_rec ?_ α γ b uΦ χΦ d₁ d₂ negDiag
    (fun x => ⟨-x, negDiag_H x⟩) (by simp) ?_
  · intro i; push_cast; rw [add_smul]
  · rw [(regression_T (K := K3)).1]
    ext i k; fin_cases i <;> fin_cases k <;> decide

/-- The regression changes the table entry `Q(τ)`. -/
example : br (H K3) (L K3) + (2⁻¹ : K3) • br (H K3) (T K3) ≠
    br (H K3) (L K3) + (2⁻¹ : K3) • br (H K3) ((2 : K3) • T K3) := by
  rw [(regression_T (K := K3)).1, residual_value_note]
  exact (regression_T (K := K3)).2

/-- With `a = κ = 0` (no `T` in `Q(τ)`), the reading is `0`. -/
example : delta (tameFunctional (H K3) (0 • H K3) (fun i => (i : K3) • U K3)
      (fun i => (i : K3) • (U K3 + (0 : K3) • T K3)) (H K3) (H K3) (U K3) (U K3)
      0 0 0 0 negDiag 1) = 0 := by
  simp only [tameFunctional, xi, trFree, delta, div_two_K3]
  decide

/-- An unnormalized `c̄(Φ) = 1` kills the reading: `κ(1 + 2c(Φ)) = 0`. -/
example : delta (tameFunctional (H K3) (H K3) (fun i => (i : K3) • U K3)
      (fun i => (i : K3) • (U K3 + T K3)) (H K3) (H K3) (U K3) (U K3)
      0 0 1 0 negDiag 1) = 0 := by
  simp only [tameFunctional, xi, trFree, delta, div_two_K3]
  decide

/-- A nonzero `Ū'(τ)` shifts the reading by `-χ(Φ) U'(τ)`. -/
example : delta (tameFunctional (H K3) (H K3) (fun i => (i : K3) • U K3)
      (fun i => (i : K3) • (U K3 + T K3)) (H K3) (H K3) (U K3) (U K3)
      0 1 0 0 negDiag 1) = 0 := by
  simp only [tameFunctional, xi, trFree, delta, div_two_K3]
  decide

/-! Coboundaries, in a group where `Φτ = τ⁵Φ` holds nontrivially. -/

abbrev G := Multiplicative (ZMod 4 × ZMod 2)
def τG : G := Multiplicative.ofAdd (1, 0)
def ΦG : G := Multiplicative.ofAdd (0, 1)

theorem relG : ΦG * τG = τG ^ 5 * ΦG := by decide

/-- `Φ` negates the diagonal; powers of `τ` act trivially. -/
def actG (g : G) : M2 K3 → M2 K3 :=
  if (Multiplicative.toAdd g).2 = 1 then negDiag else id

theorem actG_tau (i : ℕ) : actG (τG ^ i) = id := by
  have : (Multiplicative.toAdd (τG ^ i)).2 = 0 := by
    simp [τG, toAdd_pow]
  unfold actG
  rw [if_neg (by rw [this]; decide)]

theorem actG_Phi (X : M2 K3) : delta (actG ΦG X) = -delta X := by
  have : (Multiplicative.toAdd ΦG).2 = 1 := rfl
  simp only [actG, this, if_true, delta_negDiag]

example (X : M2 K3) :
    delta (tameE 5 ΦG τG (cobound actG (fun g => if g = 1 then 0 else X))) = 0 :=
  delta_tameE_coboundary ΦG τG relG actG _ actG_tau actG_Phi (by
    have h1 : actG 1 = id := by simpa using actG_tau 0
    simp [cobound, h1])

/-- Without normalization a coboundary can have nonzero reading. -/
example : delta (tameE 5 ΦG τG (cobound actG (fun _ => H K3))) = -1 := by
  rw [delta_tameE_coboundary_general ΦG τG relG actG _ actG_tau actG_Phi]
  simp only [delta, div_two_K3]
  decide

/-! Axioms. -/

#print axioms conj_H
#print axioms conj_H_int
#print axioms dV_tau
#print axioms gaugeLog_eq
#print axioms threeGaugeLog_tau
#print axioms red_threeLogInt_eq_gaugeLog
#print axioms residual_tame_value
#print axioms residual_value_note
#print axioms regression_T
#print axioms delta_tameFunctional
#print axioms mixed_test_five
#print axioms mixed_test_five_of_gauge
#print axioms mixed_test_five_wrong_gauge
#print axioms tameE_eq_tameFunctional
#print axioms tameE_coboundary
#print axioms delta_tameE_coboundary
#print axioms delta_tameE_coboundary_general
