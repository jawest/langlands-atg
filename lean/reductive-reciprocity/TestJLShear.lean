import ReductiveReciprocity.JLShear
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Data.Rat.Cast.CharZero
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum

open ReductiveReciprocity.JLShear

/-! Regression for `ReductiveReciprocity.JLShear` at `k = 4` over `ℚ`.
`J` and `A` are written out as matrices by hand, independently of `stdJ` and `stdA`. -/

abbrev ι := Fin 4 ⊕ Fin 4

noncomputable abbrev b4 : Basis ι ℚ (ι → ℚ) := Pi.basisFun ℚ ι

/-- The logarithm: `u_c ↦ u_{c+1}` and `v_c ↦ v_{c+1}`, with `u_3, v_3 ↦ 0`. -/
def Jm : Matrix ι ι ℚ := Matrix.of fun r c => match r, c with
  | .inl r, .inl c => if (r : ℕ) = c + 1 then 1 else 0
  | .inr r, .inr c => if (r : ℕ) = c + 1 then 1 else 0
  | _, _ => 0

/-- The perturbation: `v_c ↦ u_{c+2}`, `u_c ↦ 0`. -/
def Am : Matrix ι ι ℚ := Matrix.of fun r c => match r, c with
  | .inl r, .inr c => if (r : ℕ) = c + 2 then 1 else 0
  | _, _ => 0

theorem col (X : Matrix ι ι ℚ) (i : ι) : Matrix.toLin' X (b4 i) = fun r => X r i := by
  rw [Pi.basisFun_apply, Matrix.toLin'_apply, Matrix.mulVec_single_one]; rfl

/-- The hand matrices satisfy the chain hypotheses, checked entry by entry. -/
theorem chains4 : Chains b4 (Matrix.toLin' Jm) (Matrix.toLin' Am) := by
  constructor <;> intro j hj
  all_goals first
    | rw [show u b4 j = b4 (.inl ⟨j, hj⟩) from dif_pos hj, col]
    | rw [show v b4 j = b4 (.inr ⟨j, hj⟩) from dif_pos hj, col]
  all_goals interval_cases j <;> funext r <;> rcases r with r | r <;> fin_cases r <;>
    simp [u, v, Jm, Am, Pi.single_apply] <;> decide

noncomputable abbrev N4 (d : ℚ) : Module.End ℚ (ι → ℚ) :=
  Matrix.toLin' Jm + d • Matrix.toLin' Am

/-! Nonzero `d = 3`. -/

example : N4 3 * shear b4 3 = shear b4 3 * Matrix.toLin' Jm := intertwine chains4 3

example : shear b4 3 (v b4 1) = v b4 1 + (3 : ℚ) • u b4 2 := by
  rw [shear_v]; norm_num

example : shear b4 3 (v b4 2) = v b4 2 + (6 : ℚ) • u b4 3 := by
  rw [shear_v]; norm_num

/-- The shear in coordinates: `S v_2` has entry `6` at `u_3`, entry `1` at `v_2`. -/
example : shear b4 3 (v b4 2) = Pi.single (Sum.inr 2) 1 + Pi.single (Sum.inl 3) 6 := by
  rw [shear_v]
  funext r
  rcases r with r | r <;> fin_cases r <;> simp [u, v, Pi.single_apply]
  norm_num

/-- One step of the chain by hand: `(J + 3A)(v_1 + 3 u_2) = v_2 + 6 u_3`. -/
example : N4 3 (v b4 1 + (3 : ℚ) • u b4 2) = v b4 2 + (6 : ℚ) • u b4 3 := by
  simp only [LinearMap.add_apply, LinearMap.smul_apply, map_add, map_smul, chains4.Jv',
    chains4.Ju', chains4.Av', chains4.Au', smul_zero, add_zero]
  rw [add_assoc, ← add_smul]; norm_num

example : (N4 3 ^ 3) (v b4 0) = v b4 3 := by
  rw [chain chains4]; rw [u_of_ge b4 (by norm_num), smul_zero, add_zero]

example : (N4 3 ^ 4) (v b4 0) = 0 := chain_stop chains4 3

example : (N4 3 ^ 2) (v b4 0) = v b4 2 + (6 : ℚ) • u b4 3 := by
  rw [chain chains4]; norm_num

example : shear b4 (3 : ℚ) ≠ 1 := by
  intro e
  exact shear_v_ne (b := b4) 3 (by norm_num) le_rfl (by norm_num : 1 + 1 < 4)
    (by rw [e, Module.End.one_apply])

/-! Inverse: `S⁻¹ v_j = v_j - 3 j u_{j+1}`. -/

example : (shearEquiv b4 3).symm (v b4 2) = v b4 2 - (6 : ℚ) • u b4 3 := by
  rw [shearEquiv_symm_v]; norm_num

example : shear b4 (3 : ℚ) * shear b4 (-3) = 1 := by
  rw [shear_mul, add_neg_cancel, shear_zero]

/-! Top two boundary indices `j = 3, 2`. -/

example : shear b4 (3 : ℚ) (v b4 3) = v b4 3 := shear_v_top 3

example : N4 3 (shear b4 3 (v b4 3)) = 0 := shear_v_top_kernel chains4 3

example : shear b4 (3 : ℚ) (v b4 2) = v b4 2 + (((4 - 2 : ℕ) : ℚ) * 3) • u b4 3 :=
  shear_v_second (by norm_num) 3

example : N4 3 (shear b4 3 (v b4 2)) = shear b4 3 (v b4 3) :=
  shear_v_second_next chains4 (by norm_num) 3

example : Matrix.toLin' Am (v b4 2) = 0 := A_v_second chains4 (by norm_num)

example : Matrix.toLin' Am (v b4 3) = 0 := A_v_top chains4

example : Matrix.toLin' Am ≠ 0 := A_ne_zero chains4 (by norm_num)

/-! `d = 0`: the shear is the identity and `J + 0 A = J`. -/

example : shear b4 (0 : ℚ) = 1 := shear_zero b4

example : N4 0 * shear b4 0 = shear b4 0 * Matrix.toLin' Jm := intertwine chains4 0

example : shearEquiv b4 (0 : ℚ) = LinearEquiv.refl ℚ (ι → ℚ) := by
  ext x
  rw [shearEquiv_apply, shear_zero, Module.End.one_apply, LinearEquiv.refl_apply]

example : ∃ S : (ι → ℚ) ≃ₗ[ℚ] (ι → ℚ),
    N4 0 * S.toLinearMap = S.toLinearMap * Matrix.toLin' Jm ∧
      S = LinearEquiv.refl ℚ (ι → ℚ) := by
  obtain ⟨S, -, -, -, -, hJ, -, -, hS⟩ := theorem20_local_shear chains4 (by norm_num) (0 : ℚ)
  exact ⟨S, hJ, hS.2 rfl⟩

/-! Frobenius with weights `q^j` on `u_j` and `q^{j+1}` on `v_j`, `q = 9`. -/

example : shear b4 (3 : ℚ) * stdFrob b4 (fun j => 9 ^ j) =
    stdFrob b4 (fun j => 9 ^ j) * shear b4 3 :=
  shear_frobenius (std_frobenius b4 _) 3

example : stdFrob b4 (fun j => (9 : ℚ) ^ j) (v b4 2) = (729 : ℚ) • v b4 2 := by
  rw [(std_frobenius b4 _).Fv']; norm_num

/-! The hypotheses pin down `J` and `A`: the hand matrices are the standard ones. -/

example : Matrix.toLin' Jm = stdJ b4 ∧ Matrix.toLin' Am = stdA b4 := chains4.eq_std

/-! The packaged statement at `k = 4`, `d = 3`. -/

example : ∃ S : (ι → ℚ) ≃ₗ[ℚ] (ι → ℚ),
    (∀ j, S (u b4 j) = u b4 j) ∧
    (∀ j, S (v b4 j) = v b4 j + ((j : ℚ) * 3) • u b4 (j + 1)) ∧
    (∀ j, S.symm (u b4 j) = u b4 j) ∧
    (∀ j, S.symm (v b4 j) = v b4 j - ((j : ℚ) * 3) • u b4 (j + 1)) ∧
    N4 3 * S.toLinearMap = S.toLinearMap * Matrix.toLin' Jm ∧
    (∀ (φ : ℕ → ℚ) (F : Module.End ℚ (ι → ℚ)), DiagonalFrobenius b4 φ F →
      S.toLinearMap * F = F * S.toLinearMap) ∧
    Matrix.toLin' Am ≠ 0 ∧
    (S = LinearEquiv.refl ℚ (ι → ℚ) ↔ (3 : ℚ) = 0) :=
  theorem20_local_shear chains4 (by norm_num) 3

#print axioms theorem20_local_shear
#print axioms intertwine
#print axioms shearEquiv
#print axioms shearEquiv_symm_v
#print axioms shear_frobenius
#print axioms chain
#print axioms chain_stop
#print axioms shear_v_top_kernel
#print axioms shear_v_second_next
#print axioms shear_v_ne
#print axioms shear_zero
#print axioms A_ne_zero
#print axioms Chains.eq_std
#print axioms chains4
