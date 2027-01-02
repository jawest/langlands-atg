import ReductiveReciprocity.JLCornerProjector
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.Tactic.NoncommRing

open ReductiveReciprocity.JLCornerProjector Matrix

/-! Checks for the corner projector step of INNER-SPEH-INTEGRAL-FORMS §3.

The model has slots `0, h, n` with `h = 1`, `n = 2`, in the `f`-basis. The column of
`T` is `(0, 1, α)` and the row is `(β, 1, 0)`. The corner is `C = E_{20}`, and
`α = t - 1/L`, `β = t + 1/L`. -/

/-! ## Symbolic `t`: the normalization over any field -/

section Symbolic

variable {K : Type*} [Field K] (t L : K)

/-- The normalized `K` for the length-three model. -/
def Kt (α β : K) : Matrix (Fin 3) (Fin 3) K :=
  !![0, 0, 0; 1 / (L * α), 1 / (L * α * β), 0; 0, 1 / (L * β), 0]

/-- The normalization holds for all nonzero `α`, `β`, `L`, in particular for
`α = t - 1/L`, `β = t + 1/L`. -/
theorem norm_model (α β : K) (hL : L ≠ 0) (hα : α ≠ 0) (hβ : β ≠ 0) :
    (α * β)⁻¹ • vecMulVec ![0, 1, α] ![β, 1, 0] = vecMulVec ![0, 0, 1] ![1, 0, 0] + L • Kt L α β := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Kt, vecMulVec_apply] <;> field_simp <;> ring

example (hL : L ≠ 0) (hα : t - 1 / L ≠ 0) (hβ : t + 1 / L ≠ 0) :
    ((t - 1 / L) * (t + 1 / L))⁻¹ • vecMulVec ![0, 1, t - 1 / L] ![t + 1 / L, 1, 0]
      = vecMulVec ![0, 0, 1] ![1, 0, 0] + L • Kt L (t - 1 / L) (t + 1 / L) :=
  norm_model L _ _ hL hα hβ

/-- The rank-one data: `v ⬝ u = 1`, `q ⬝ p = 0`, `v ⬝ p = 0`, `q ⬝ u = 0`. -/
example (α β : K) : ![β, 1, 0] ⬝ᵥ ![0, 1, α] = 1 ∧ ![(1 : K), 0, 0] ⬝ᵥ ![0, 0, 1] = 0 ∧
    ![β, 1, 0] ⬝ᵥ ![0, 0, 1] = 0 ∧ ![(1 : K), 0, 0] ⬝ᵥ ![0, 1, α] = 0 := by
  simp [dotProduct, Fin.sum_univ_three]

end Symbolic

/-! ## `t = 0`, `L = 3` over `ℤ_[3] ⊂ ℚ_[3]` -/

local notation "Kp" => ℚ_[3]
local notation "Op" => ℤ_[3]

@[simp] theorem coe_three : ((3 : ℤ_[3]) : ℚ_[3]) = 3 := by norm_cast

noncomputable def uP : Fin 3 → Kp := ![0, 1, -1 / 3]
noncomputable def vP : Fin 3 → Kp := ![1 / 3, 1, 0]
noncomputable def pP : Fin 3 → Kp := ![0, 0, 1]
noncomputable def qP : Fin 3 → Kp := ![1, 0, 0]
noncomputable def KmP : Matrix (Fin 3) (Fin 3) Kp := !![0, 0, 0; -1, -3, 0; 0, 1, 0]
noncomputable def K₀P : Matrix (Fin 3) (Fin 3) Op := !![0, 0, 0; -1, -3, 0; 0, 1, 0]

theorem hvu : vP ⬝ᵥ uP = 1 := by simp [vP, uP, dotProduct, Fin.sum_univ_three]
theorem hqp : qP ⬝ᵥ pP = 0 := by simp [qP, pP, dotProduct, Fin.sum_univ_three]
theorem hvp : vP ⬝ᵥ pP = 0 := by simp [vP, pP, dotProduct, Fin.sum_univ_three]
theorem hqu : qP ⬝ᵥ uP = 0 := by simp [qP, uP, dotProduct, Fin.sum_univ_three]

/-- `T` is an actual rank-one idempotent, not diagonal in these coordinates. -/
example : vecMulVec uP vP * vecMulVec uP vP = vecMulVec uP vP ∧
    vecMulVec uP vP = !![0, 0, 0; 1 / 3, 1, 0; -1 / 9, -1 / 3, 0] := by
  refine ⟨rankOne_idem _ _ hvu, ?_⟩
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [uP, vP, vecMulVec_apply]

/-- The normalization `T / (α β) = C + L K` with `α = -1/3`, `β = 1/3`, `L = 3`. -/
theorem hnormP : ((-1 / 3 : Kp) * (1 / 3))⁻¹ • vecMulVec uP vP = vecMulVec pP qP + (3 : Kp) • KmP := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [uP, vP, pP, qP, KmP, vecMulVec_apply] <;> norm_num

theorem hKP : K₀P.map (algebraMap Op Kp) = KmP := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K₀P, KmP]

theorem three_mem : (3 : Op) ∈ IsLocalRing.maximalIdeal Op := by
  rw [PadicInt.maximalIdeal_eq_span_p]
  exact_mod_cast Ideal.mem_span_singleton_self ((3 : ℕ) : Op)

/-- `(L α β)⁻¹ = -3 ∈ 𝔪`. -/
theorem hrP : algebraMap Op Kp (-3) = ((3 : Kp) * (-1 / 3) * (1 / 3))⁻¹ := by
  simp; norm_num

/-- The integral isomorphism for every pair `x, y ∈ ℤ_[3]`. -/
example (x y : Op) :
    (1 + (y - x) • K₀P).map (algebraMap Op Kp)
        = (S 3 (y : Kp) (vecMulVec pP qP))⁻¹ * Q (vecMulVec uP vP) 3 (-1 / 3) (1 / 3) (x : Kp) y
          * S 3 (x : Kp) (vecMulVec pP qP) ∧
      IsUnit (1 + (y - x) • K₀P) :=
  isUnit_integral hvu hqp hvp hqu (by norm_num) hnormP K₀P hKP (y - x) (-3)
    (by simp) hrP ((IsLocalRing.maximalIdeal Op).neg_mem_iff.mpr three_mem)

/-- Control: `Q` itself is not integral. Its corner entry is `(y - x) / L = 1/3` for
`x = 0`, `y = 1`, and `1/3 ∉ ℤ_[3]`. -/
example : Q (vecMulVec uP vP) 3 (-1 / 3) (1 / 3) 0 1 2 0 = 1 / 3 ∧
    ∀ z : Op, algebraMap Op Kp z ≠ 1 / 3 := by
  constructor
  · rw [Q_eq (by norm_num) hnormP]
    simp [pP, qP, KmP, vecMulVec_apply]
  · intro z hz
    have h1 : algebraMap Op Kp (3 * z) = algebraMap Op Kp 1 := by
      rw [map_mul, hz, map_one]; norm_num
    have hu : IsUnit (3 : Op) :=
      isUnit_of_mul_eq_one _ z (IsFractionRing.injective Op Kp h1)
    exact (IsLocalRing.mem_maximalIdeal _).mp three_mem hu

/-! ## A tested action commuting with `T` -/

/-- Any `c T + (1 - T) M (1 - T)` commutes with an idempotent `T`. -/
theorem commutes_of_idem {n : Type*} [Fintype n] [DecidableEq n] (T M : Matrix n n Kp)
    (hTT : T * T = T) (c : Kp) : T * (c • T + (1 - T) * M * (1 - T)) = (c • T + (1 - T) * M * (1 - T)) * T := by
  have e1 : T * (1 - T) = 0 := by rw [mul_sub, mul_one, hTT, sub_self]
  have e2 : (1 - T) * T = 0 := by rw [sub_mul, one_mul, hTT, sub_self]
  have h1 : T * ((1 - T) * M * (1 - T)) = 0 := by
    rw [← mul_assoc, ← mul_assoc, e1, zero_mul, zero_mul]
  have h2 : (1 - T) * M * (1 - T) * T = 0 := by
    rw [mul_assoc, e2, mul_zero]
  rw [mul_add, add_mul, h1, h2, mul_smul_comm, smul_mul_assoc, hTT]

example (x y : Kp) :
    let T := vecMulVec uP vP
    let V := (5 : Kp) • T + (1 - T) * !![2, 1, 0; 7, 1, 1; 0, 4, 9] * (1 - T)
    let C := vecMulVec pP qP
    Q T 3 (-1 / 3) (1 / 3) x y * V = V * Q T 3 (-1 / 3) (1 / 3) x y ∧
      ((S 3 y C)⁻¹ * Q T 3 (-1 / 3) (1 / 3) x y * S 3 x C) * ((S 3 x C)⁻¹ * V * S 3 x C)
        = ((S 3 y C)⁻¹ * V * S 3 y C) * ((S 3 y C)⁻¹ * Q T 3 (-1 / 3) (1 / 3) x y * S 3 x C) := by
  intro T V C
  have hTV : T * V = V * T := commutes_of_idem _ _ (rankOne_idem _ _ hvu) 5
  exact ⟨Q_comm V hTV x y, intertwines (vecMulVec_mul_eq_zero _ _ _ _ hqp) V hTV x y⟩

/-- The idempotent inverse of `Q` at `x = 0`, `y = 1`: `s = -3`, `1 + s = -2`. -/
example : Q (vecMulVec uP vP) 3 (-1 / 3) (1 / 3) 0 1 * (1 - ((-3 : Kp) / (1 + -3)) • vecMulVec uP vP) = 1 := by
  have hs : (1 - 0) / ((3 : Kp) * (-1 / 3) * (1 / 3)) = -3 := by norm_num
  rw [Q, hs]
  exact Q_inv (rankOne_idem _ _ hvu) (-3) (by norm_num)

#print axioms vecMulVec_mul_vecMulVec
#print axioms rankOne_idem
#print axioms det_one_add_smul_vecMulVec
#print axioms S_inv
#print axioms Q_eq
#print axioms corner_conj
#print axioms Q_inv
#print axioms corner_conj_inv
#print axioms Q_comm
#print axioms intertwines
#print axioms det_S
#print axioms det_corner_conj
#print axioms isUnit_integral
#print axioms hnormP
#print axioms three_mem
#print axioms commutes_of_idem
