import ReductiveReciprocity.BlockOrientation
import Mathlib.Data.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

open Matrix ReductiveReciprocity.BlockOrientation

namespace BlockOrientationTest

variable {K : Type*} [Field K]

/-- Two irreducible planes distinguished by the last generator. -/
def plane (b : Bool) : Fin 3 → Mat K 2 :=
  ![!![1, 0; 0, -1], !![0, 1; 1, 0], if b then -1 else 1]

theorem orthogonal (b : Bool) (g : Fin 3) :
    (plane (K := K) b g)ᵀ * plane b g = 1 := by
  cases b <;> fin_cases g <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [plane, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply]

theorem irred [CharZero K] (b : Bool) : Irred (plane (K := K) b) := by
  refine ⟨by decide, ?_⟩
  intro U stable
  by_cases hu : U = ⊥
  · exact Or.inl hu
  right
  obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff U).mp hu
  have swap (v : Fin 2 → K) (hv : v ∈ U) : ![v 1, v 0] ∈ U := by
    have e : plane b 1 *ᵥ v = ![v 1, v 0] := by
      funext i
      fin_cases i <;> simp [plane, mulVec, vec2_dotProduct] <;> rfl
    exact e ▸ stable 1 v hv
  obtain ⟨v, hv, hn⟩ : ∃ v ∈ U, v 0 ≠ 0 := by
    by_cases h : x 0 = 0
    · refine ⟨_, swap x hx, ?_⟩
      change x 1 ≠ 0
      intro e
      apply hx0
      funext i
      fin_cases i <;> simp [h, e]
    exact ⟨x, hx, h⟩
  have hs : v 0 + v 0 ≠ 0 := by
    rw [← two_mul]
    exact mul_ne_zero two_ne_zero hn
  have h0 : ![(1 : K), 0] ∈ U := by
    have e : (v 0 + v 0)⁻¹ • (v + plane b 0 *ᵥ v) = ![1, 0] := by
      funext i
      fin_cases i <;> simp [plane, mulVec, vec2_dotProduct]
      exact inv_mul_cancel₀ hs
    exact e ▸ U.smul_mem _ (U.add_mem hv (stable 0 v hv))
  rw [Submodule.eq_top_iff']
  intro w
  have hw : w 0 • ![(1 : K), 0] + w 1 • ![(0 : K), 1] = w := by
    funext i
    fin_cases i <;> simp
  exact hw ▸ U.add_mem (U.smul_mem _ h0) (U.smul_mem _ (swap _ h0))

theorem distinct [CharZero K] (i j : Bool) (ne : i ≠ j) :
    ¬ Equivalent (plane (K := K) j) (plane i) := by
  rintro ⟨e, h⟩
  let x := ![(1 : K), 0]
  have hn : x ≠ 0 := fun h => one_ne_zero (congrFun h 0)
  have neg := (neg_ne_self K _).mpr (e.map_ne_zero_iff.mpr hn)
  have he := h 2 x
  cases i <;> cases j
  · exact ne rfl
  · change e ((-(1 : Mat K 2)) *ᵥ x) = (1 : Mat K 2) *ᵥ e x at he
    rw [neg_mulVec, one_mulVec, one_mulVec, map_neg] at he
    exact neg he
  · change e ((1 : Mat K 2) *ᵥ x) = (-(1 : Mat K 2)) *ᵥ e x at he
    rw [neg_mulVec, one_mulVec, one_mulVec] at he
    exact neg he.symm
  · exact ne rfl

/-- All commuting isometries, including ones not initially known to be
diagonal, have determinant +1 on this actual 2+2 example. -/
theorem two_planes [CharZero K] [IsAlgClosed K]
    (N : Bool → Mat K 2) (X : Total K (fun _ : Bool => 2))
    (hx : Centralizes (fun _ => 1) plane N X) : X.det = 1 := by
  have hj : ∀ _ : Bool, (1 : Mat K 2) ≠ 0 := fun _ => one_ne_zero
  obtain ⟨c, hc, rfl⟩ := (centralizes_iff hj irred distinct).mp hx
  exact det_one_of_even hc fun _ => ⟨1, rfl⟩

theorem no_reversal [CharZero K] [IsAlgClosed K] :
    ¬ ∃ X : Total K (fun _ : Bool => 2),
      Centralizes (fun _ => 1) plane (fun _ => 0) X ∧ X.det = -1 := by
  rintro ⟨X, h, hd⟩
  exact ((neg_ne_self K K).mpr one_ne_zero) (hd.symm.trans (two_planes _ _ h))

/-- Unequal even ranks give the same obstruction for arbitrary scalar signs. -/
theorem two_four (c : Bool → ℚ) (hc : ∀ i, c i * c i = 1) :
    (scales (fun b : Bool => if b then 2 else 4) c).det = 1 := by
  apply det_one_of_even hc
  intro i
  cases i
  · exact ⟨2, rfl⟩
  · exact ⟨1, rfl⟩

/-- A nonzero skew nilpotent on the three-dimensional block. -/
def D : Mat ℚ 3 := !![0,0,0; 1,0,0; 0,-1,0]
def H : Mat ℚ 3 := !![0,0,1; 0,1,0; 1,0,0]

theorem nonzero_N : D ≠ 0 ∧ D * D * D = 0 ∧ Dᵀ * H = -(H * D) := by
  refine ⟨fun h => ?_, ?_, ?_⟩
  · exact (one_ne_zero : (1 : ℚ) ≠ 0) (congrArg (fun Y : Mat ℚ 3 => Y 1 0) h)
  · ext i j
    fin_cases i <;> fin_cases j <;> norm_num [D, Matrix.mul_apply, Fin.sum_univ_succ]
  · ext i j
    fin_cases i <;> fin_cases j <;> norm_num [D, H, Matrix.mul_apply, Fin.sum_univ_succ]

def sizes : Bool → ℕ
  | false => 1
  | true => 3

def gram : ∀ b, Mat ℚ (sizes b)
  | false => 1
  | true => H

def mono : ∀ b, Mat ℚ (sizes b)
  | false => 0
  | true => D

/-- Total dimension four, with a sign change on the three-dimensional block. -/
theorem one_three (r : ∀ b, Unit → Mat ℚ (sizes b)) :
    ∃ X, Centralizes gram r mono X ∧ X.det = -1 :=
  reverse_of_odd gram r mono (j := true) ⟨1, rfl⟩
end BlockOrientationTest

#print axioms bijective_of_ne_zero
#print axioms scalar_of_commutes
#print axioms block_commutes
#print axioms scales_of_commutes
#print axioms det_scales
#print axioms scales_commute
#print axioms centralizes_scales
#print axioms sign_of_isometry
#print axioms centralizes_iff
#print axioms det_one_of_even
#print axioms reverse_of_odd
#print axioms reversing_iff_odd
#print axioms proper_iff_centralizer
#print axioms proper_iff_odd
#print axioms BlockOrientationTest.orthogonal
#print axioms BlockOrientationTest.irred
#print axioms BlockOrientationTest.distinct
#print axioms BlockOrientationTest.two_planes
#print axioms BlockOrientationTest.no_reversal
#print axioms BlockOrientationTest.two_four
#print axioms BlockOrientationTest.nonzero_N
#print axioms BlockOrientationTest.one_three
