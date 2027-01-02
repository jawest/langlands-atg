import ReductiveReciprocity.JLVariableShear
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Data.Rat.Cast.CharZero
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum

open ReductiveReciprocity.JLShear ReductiveReciprocity.JLVariableShear Finset

/-! Regression for `ReductiveReciprocity.JLVariableShear` at `m = 2` (chains of
length 4) over `ℚ`. `J` and both `A` are hand-written matrices depending on a
list `(a₀, a₁)`. The test lists are `(1, -1)` (cancelling) and `(1, 2)`
(noncancelling). -/

abbrev ι := Fin 4 ⊕ Fin 4

noncomputable abbrev b4 : Basis ι ℚ (ι → ℚ) := Pi.basisFun ℚ ι

/-- The list `a₀, a₁`, extended by zero. -/
def lst (a₀ a₁ : ℚ) (i : ℕ) : ℚ := if i = 0 then a₀ else if i = 1 then a₁ else 0

/-- The logarithm: `u_c ↦ u_{c+1}`, `v_c ↦ v_{c+1}`. -/
def Jm : Matrix ι ι ℚ := Matrix.of fun r c => match r, c with
  | .inl r, .inl c => if (r : ℕ) = c + 1 then 1 else 0
  | .inr r, .inr c => if (r : ℕ) = c + 1 then 1 else 0
  | _, _ => 0

/-- Odd to even: `v_c ↦ a_{⌊c/2⌋} u_{c+2}`. -/
def AOE (a₀ a₁ : ℚ) : Matrix ι ι ℚ := Matrix.of fun r c => match r, c with
  | .inl r, .inr c => if (r : ℕ) = c + 2 then (if (c : ℕ) < 2 then a₀ else a₁) else 0
  | _, _ => 0

/-- Even to odd: `u_c ↦ a_{⌊c/2⌋} v_c`. -/
def AEO (a₀ a₁ : ℚ) : Matrix ι ι ℚ := Matrix.of fun r c => match r, c with
  | .inr r, .inl c => if r = c then (if (c : ℕ) < 2 then a₀ else a₁) else 0
  | _, _ => 0

theorem col (X : Matrix ι ι ℚ) (i : ι) : Matrix.toLin' X (b4 i) = fun r => X r i := by
  rw [Pi.basisFun_apply, Matrix.toLin'_apply, Matrix.mulVec_single_one]; rfl

theorem shift4 : Shift b4 (Matrix.toLin' Jm) := by
  constructor <;> intro j hj
  all_goals first
    | rw [show u b4 j = b4 (.inl ⟨j, hj⟩) from dif_pos hj, col]
    | rw [show v b4 j = b4 (.inr ⟨j, hj⟩) from dif_pos hj, col]
  all_goals interval_cases j <;> funext r <;> rcases r with r | r <;> fin_cases r <;>
    simp [u, v, Jm, Pi.single_apply] <;> decide

theorem oe4 (a₀ a₁ : ℚ) : OddToEven b4 (pairList (lst a₀ a₁)) (Matrix.toLin' (AOE a₀ a₁)) := by
  constructor <;> intro j hj
  all_goals first
    | rw [show u b4 j = b4 (.inl ⟨j, hj⟩) from dif_pos hj, col]
    | rw [show v b4 j = b4 (.inr ⟨j, hj⟩) from dif_pos hj, col]
  all_goals interval_cases j <;> funext r <;> rcases r with r | r <;> fin_cases r <;>
    simp [u, v, AOE, pairList, lst, Pi.single_apply, Fin.coe_ofNat_eq_mod]

theorem eo4 (a₀ a₁ : ℚ) : EvenToOdd b4 (pairList (lst a₀ a₁)) (Matrix.toLin' (AEO a₀ a₁)) := by
  constructor <;> intro j hj
  all_goals first
    | rw [show u b4 j = b4 (.inl ⟨j, hj⟩) from dif_pos hj, col]
    | rw [show v b4 j = b4 (.inr ⟨j, hj⟩) from dif_pos hj, col]
  all_goals interval_cases j <;> funext r <;> rcases r with r | r <;> fin_cases r <;>
    simp [u, v, AEO, pairList, lst, Pi.single_apply, Fin.coe_ofNat_eq_mod]

noncomputable abbrev NOE (a₀ a₁ : ℚ) : Module.End ℚ (ι → ℚ) :=
  Matrix.toLin' Jm + Matrix.toLin' (AOE a₀ a₁)

noncomputable abbrev NEO (a₀ a₁ : ℚ) : Module.End ℚ (ι → ℚ) :=
  Matrix.toLin' Jm + Matrix.toLin' (AEO a₀ a₁)

/-! Partial sums `b_j` for the two lists. -/

example : psum (pairList (lst 1 2)) 0 = 0 ∧ psum (pairList (lst 1 2)) 1 = 1 ∧
    psum (pairList (lst 1 2)) 2 = 2 ∧ psum (pairList (lst 1 2)) 3 = 4 ∧
    psum (pairList (lst 1 2)) 4 = 6 := by
  norm_num [psum, pairList, lst, sum_range_succ]

example : psum (pairList (lst 1 (-1))) 0 = 0 ∧ psum (pairList (lst 1 (-1))) 1 = 1 ∧
    psum (pairList (lst 1 (-1))) 2 = 2 ∧ psum (pairList (lst 1 (-1))) 3 = 1 ∧
    psum (pairList (lst 1 (-1))) 4 = 0 := by
  norm_num [psum, pairList, lst, sum_range_succ]

/-! ## Odd to even: always split, including the noncancelling list `(1, 2)` -/

example : ∃ S : (ι → ℚ) ≃ₗ[ℚ] (ι → ℚ),
    (∀ j, S (u b4 j) = u b4 j) ∧
    (∀ j, S (v b4 j) = v b4 j + psum (pairList (lst 1 2)) j • u b4 (j + 1)) ∧
    NOE 1 2 * S.toLinearMap = S.toLinearMap * Matrix.toLin' Jm ∧
    ∀ (φ : ℕ → ℚ) (F : Module.End ℚ (ι → ℚ)), DiagonalFrobenius b4 φ F →
      S.toLinearMap * F = F * S.toLinearMap :=
  inner_speh_odd_to_even (m := 2) _ shift4 (oe4 1 2)

/-- The shear values for `(1, 2)` at every index, including both top indices. -/
example : shearOE b4 (psum (pairList (lst 1 2))) (v b4 0) = v b4 0 ∧
    shearOE b4 (psum (pairList (lst 1 2))) (v b4 1) = v b4 1 + (1 : ℚ) • u b4 2 ∧
    shearOE b4 (psum (pairList (lst 1 2))) (v b4 2) = v b4 2 + (2 : ℚ) • u b4 3 ∧
    shearOE b4 (psum (pairList (lst 1 2))) (v b4 3) = v b4 3 := by
  simp only [shearOE_v, u_of_ge b4 (le_refl 4), smul_zero, add_zero]
  refine ⟨?_, ?_, ?_, trivial⟩ <;> congr 2 <;> norm_num [psum, pairList, lst, sum_range_succ]

/-- The last list entry does not enter in this direction: `A v_2 = a₁ u_4 = 0`. -/
example : Matrix.toLin' (AOE 1 2) (v b4 2) = 0 := by
  rw [(oe4 1 2).Av', u_of_ge b4 (by norm_num), smul_zero]

example : (NOE 1 2 ^ 4) (v b4 0) = 0 := oddToEven_chain_stop shift4 (oe4 1 2)

example : (NOE 1 2 ^ 3) (v b4 0) = v b4 3 := by
  obtain ⟨-, -, -, -, -, -, -, h⟩ := oddToEven_complementary shift4 (oe4 1 2)
  rw [h, u_of_ge b4 (by norm_num), smul_zero, add_zero]

/-- One chain step by hand: `(J + A)(v_1 + u_2) = v_2 + 2 u_3`. -/
example : NOE 1 2 (v b4 1 + u b4 2) = v b4 2 + (2 : ℚ) • u b4 3 := by
  simp only [LinearMap.add_apply, map_add, shift4.Jv', shift4.Ju', (oe4 1 2).Av',
    (oe4 1 2).Au', add_zero]
  simp only [pairList, lst]; norm_num
  rw [add_assoc, ← two_smul ℚ]

example : ∃ S : (ι → ℚ) ≃ₗ[ℚ] (ι → ℚ),
    NOE 1 (-1) * S.toLinearMap = S.toLinearMap * Matrix.toLin' Jm := by
  obtain ⟨S, -, -, h, -⟩ := inner_speh_odd_to_even (m := 2) _ shift4 (oe4 1 (-1))
  exact ⟨S, h⟩

/-! ## Even to odd, cancelling list `(1, -1)`: split -/

example : ∃ S : (ι → ℚ) ≃ₗ[ℚ] (ι → ℚ),
    (∀ j, j < 2 * 2 → S (u b4 j) = u b4 j + psum (pairList (lst 1 (-1))) j • v b4 (j - 1)) ∧
    (∀ j, S (v b4 j) = v b4 j) ∧
    NEO 1 (-1) * S.toLinearMap = S.toLinearMap * Matrix.toLin' Jm ∧
    ∀ (φ : ℕ → ℚ) (F : Module.End ℚ (ι → ℚ)), DiagonalFrobenius b4 φ F →
      S.toLinearMap * F = F * S.toLinearMap :=
  (inner_speh_even_to_odd (m := 2) _ (by norm_num) shift4 (eo4 1 (-1))).1.1
    (by simp [lst, sum_range_succ])

/-- The shear values for `(1, -1)` at both ends: `b_0 = 0`, `b_3 = 1`, `b_4 = 0`. -/
example : shearEO b4 (psum (pairList (lst 1 (-1)))) (u b4 0) = u b4 0 ∧
    shearEO b4 (psum (pairList (lst 1 (-1)))) (u b4 2) = u b4 2 + (2 : ℚ) • v b4 1 ∧
    shearEO b4 (psum (pairList (lst 1 (-1)))) (u b4 3) = u b4 3 + (1 : ℚ) • v b4 2 ∧
    psum (pairList (lst 1 (-1))) 4 = 0 := by
  rw [shearEO_u b4 _ (by norm_num), shearEO_u b4 _ (by norm_num), shearEO_u b4 _ (by norm_num)]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [psum_zero, zero_smul, add_zero]
  all_goals simp [psum, pairList, lst, sum_range_succ]; try norm_num

example : (NEO 1 (-1) ^ 4) (u b4 0) = 0 :=
  (inner_speh_even_to_odd (m := 2) _ (by norm_num) shift4 (eo4 1 (-1))).2.2.1
    (by simp [lst, sum_range_succ])

/-! ## Even to odd, noncancelling list `(1, 2)`: no conjugacy at all -/

example : (NEO 1 2 ^ 4) (u b4 0) = (6 : ℚ) • v b4 3 := by
  rw [inner_speh_even_to_odd_pow (m := 2) _ (by norm_num) shift4 (eo4 1 2)]
  norm_num [lst, sum_range_succ]

open Matrix in
/-- The same power by direct matrix iteration, independent of the general lemmas. -/
example : (Jm + AEO 1 2) *ᵥ ((Jm + AEO 1 2) *ᵥ ((Jm + AEO 1 2) *ᵥ ((Jm + AEO 1 2) *ᵥ
    Pi.single (Sum.inl 0) 1))) = Pi.single (Sum.inr 3) 6 := by
  funext r
  rcases r with r | r <;> fin_cases r <;>
    simp [Matrix.mulVec, dotProduct, Fintype.sum_sum_type, Fin.sum_univ_four, Jm, AEO,
      Pi.single_apply, Fin.coe_ofNat_eq_mod]
  norm_num

example : ¬ ∃ S : (ι → ℚ) ≃ₗ[ℚ] (ι → ℚ),
    NEO 1 2 * S.toLinearMap = S.toLinearMap * Matrix.toLin' Jm := by
  rw [← (inner_speh_even_to_odd (m := 2) _ (by norm_num) shift4 (eo4 1 2)).2.1]
  norm_num [lst, sum_range_succ]

example : psum (pairList (lst 1 2)) 4 ≠ 0 := by
  simp [psum, pairList, lst, sum_range_succ]; norm_num

/-! ## Constant list: Theorem 20 is the case `a_i = d` of the odd-to-even shear -/

example (d : ℚ) : shear b4 d = shearOE b4 (psum fun _ => d) := shear_eq_shearOE d

/-! ## Edge case `m = 1`: only `a₀`, and even to odd splits iff `a₀ = 0` -/

example {M : Type} [AddCommGroup M] [Module ℚ M] (b : Basis (Fin (2 * 1) ⊕ Fin (2 * 1)) ℚ M)
    {J A : Module.End ℚ M} (a : ℕ → ℚ) (hJ : Shift b J) (hA : EvenToOdd b (pairList a) A) :
    (∃ S : M ≃ₗ[ℚ] M, (J + A) * S.toLinearMap = S.toLinearMap * J) ↔ a 0 = 0 := by
  rw [← (inner_speh_even_to_odd a le_rfl hJ hA).2.1, sum_range_one]

#print axioms inner_speh_odd_to_even
#print axioms inner_speh_even_to_odd
#print axioms inner_speh_even_to_odd_pow
#print axioms oddToEven_complementary
#print axioms oddToEven_chain_stop
#print axioms evenToOdd_pow_succ
#print axioms evenToOdd_pow_length
#print axioms evenToOdd_obstruction
#print axioms evenToOdd_complementary
#print axioms intertwineOE
#print axioms intertwineEO
#print axioms frobeniusOE
#print axioms frobeniusEO
#print axioms psum_pairList
#print axioms shear_eq_shearOE
#print axioms Shift.pow_length
#print axioms shift4
#print axioms oe4
#print axioms eo4
