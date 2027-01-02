import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.Matrix.Block
import Mathlib.Data.Matrix.RowCol
import Mathlib.Tactic.NoncommRing
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Module

/-! # The corner projector isomorphism of `INNER-SPEH-INTEGRAL-FORMS.md`, §3

Let `K` be a field, the fraction field of a local ring `O`, for instance a
discretely valued field and its valuation ring.

* `T = u vᵀ` with `v ⬝ u = 1` is an actual rank-one idempotent (`rankOne_idem`).
* `C = p qᵀ` with `q ⬝ p = 0` is a corner. For the matrix unit `E_{n0}` take
  `p = e_n`, `q = e_0`. Then `C² = 0`, and `TC = CT = 0` when `v ⬝ p = q ⬝ u = 0`.
* `S_x = I + (x / L) C` and `Q = I + ((y - x) / (L α β)) T`.

From the normalization `T / (α β) = C + L K`, `corner_conj` gives
`S_y⁻¹ Q S_x = I + (y - x) K`. `Q_inv` is the idempotent inverse
`Q⁻¹ = I - (s / (1 + s)) T`, and `corner_conj_inv` gives the exact inverse
`S_x⁻¹ Q⁻¹ S_y = S_{y-x} - (s / (1 + s)) T`. `det_corner_conj` gives determinant
`1 + s`, with `s = (y - x) / (L α β)`.

`isUnit_integral` is the integral step. Suppose `K` is integral, `y - x` is integral,
and `(L α β)⁻¹` lies in the maximal ideal. Then `I + (y - x) K` is the image of an
explicit `O`-matrix, and that `O`-matrix is a unit over `O`. Its determinant is
`1 + (y - x)(L α β)⁻¹ ∈ 1 + 𝔪`. Integrality of the conclusion is derived from the
integrality of `K`; it is not assumed.

`Q_comm` derives `Q V = V Q` for a tested action `V` from `T V = V T`, and
`intertwines` gives the intertwining of lattice coordinates.

The valuation bounds that give integrality of `K` and `(L α β)⁻¹ ∈ 𝔪` from the
sizes of `α`, `β`, `t`, `L` are inputs. So are the projector `T(t)` commuting with
`V(g)` and the case `z = 1`. `L ∈ 𝔪` is not needed here; only `L ≠ 0` is used.
-/

namespace ReductiveReciprocity.JLCornerProjector

open Matrix

/-! ## Rank-one matrices -/

section RankOne

variable {R : Type*} [CommRing R] {n : Type*} [Fintype n]

theorem vecMulVec_mul_vecMulVec (a b c d : n → R) :
    vecMulVec a b * vecMulVec c d = (b ⬝ᵥ c) • vecMulVec a d := by
  ext i j
  simp only [mul_apply, vecMulVec_apply, smul_apply, dotProduct, smul_eq_mul, Finset.sum_mul]
  exact Finset.sum_congr rfl fun k _ => by ring

/-- `T = u vᵀ` with `v ⬝ u = 1` is idempotent. -/
theorem rankOne_idem (u v : n → R) (h : v ⬝ᵥ u = 1) :
    vecMulVec u v * vecMulVec u v = vecMulVec u v := by
  rw [vecMulVec_mul_vecMulVec, h, one_smul]

theorem vecMulVec_mul_eq_zero (a b c d : n → R) (h : b ⬝ᵥ c = 0) :
    vecMulVec a b * vecMulVec c d = 0 := by
  rw [vecMulVec_mul_vecMulVec, h, zero_smul]

variable [DecidableEq n]

/-- Compare left and right multiplication by the same elementary block shear.
This avoids importing the spectral theory of positive definite matrices. -/
private theorem swap_det {m : Type*} [Fintype m] [DecidableEq m]
    (A : Matrix n m R) (B : Matrix m n R) :
    (1 + A * B).det = (1 + B * A).det := by
  let X := fromBlocks (1 : Matrix n n R) A (-B) (1 : Matrix m m R)
  let Y := fromBlocks (1 : Matrix n n R) (-A) (0 : Matrix m n R) (1 : Matrix m m R)
  have h : (Y * X).det = (X * Y).det := by rw [det_mul, det_mul, mul_comm]
  simp only [X, Y, fromBlocks_multiply, Matrix.one_mul, Matrix.mul_one, Matrix.zero_mul, Matrix.mul_zero,
    Matrix.neg_mul, Matrix.mul_neg, neg_neg, add_neg_cancel, neg_add_cancel, add_zero, zero_add,
    det_fromBlocks_zero₁₂, det_one, one_mul, mul_one] at h
  simpa only [add_comm (B * A)] using h

/-- The matrix determinant lemma for `I + c u vᵀ`. -/
theorem det_one_add_smul_vecMulVec (c : R) (u v : n → R) :
    (1 + c • vecMulVec u v).det = 1 + c * (v ⬝ᵥ u) := by
  have : c • vecMulVec u v = replicateCol Unit (c • u) * replicateRow Unit v := by
    rw [← vecMulVec_eq]; ext i j; simp [vecMulVec_apply, mul_assoc]
  rw [this, swap_det, det_unique, Pi.add_apply, Pi.add_apply, Matrix.one_apply_eq,
    replicateRow_mul_replicateCol_apply, dotProduct_smul, smul_eq_mul]

end RankOne

/-! ## The conjugation identity -/

section Identity

variable {K : Type*} [Field K] {n : Type*} [Fintype n] [DecidableEq n]

/-- `S_x = I + (x / L) C`. -/
def S (L x : K) (C : Matrix n n K) : Matrix n n K := 1 + (x / L) • C

/-- `Q = I + ((y - x) / (L α β)) T`. -/
def Q (T : Matrix n n K) (L α β x y : K) : Matrix n n K := 1 + ((y - x) / (L * α * β)) • T

variable {T C Km : Matrix n n K} {L α β : K}

theorem S_mul_S (hCC : C * C = 0) (x x' : K) : S L x C * S L x' C = S L (x + x') C := by
  simp only [S, mul_add, add_mul, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, hCC, smul_zero,
    add_zero]
  rw [add_div, add_smul]; abel

omit [Fintype n] in
theorem S_zero : S L 0 C = 1 := by simp [S]

theorem S_inv (hCC : C * C = 0) (x : K) : (S L x C)⁻¹ = S L (-x) C :=
  inv_eq_left_inv (by rw [S_mul_S hCC, neg_add_cancel, S_zero])

theorem S_mul_S_inv (hCC : C * C = 0) (x : K) : S L x C * (S L x C)⁻¹ = 1 := by
  rw [S_inv hCC, S_mul_S hCC, add_neg_cancel, S_zero]

omit [Fintype n] in
/-- The normalization rewrites `Q` as `I + ((y - x) / L) C + (y - x) K`. -/
theorem Q_eq (hL : L ≠ 0) (hnorm : (α * β)⁻¹ • T = C + L • Km) (x y : K) :
    Q T L α β x y = 1 + ((y - x) / L) • C + (y - x) • Km := by
  have e : ((y - x) / (L * α * β)) • T = ((y - x) / L) • ((α * β)⁻¹ • T) := by
    rw [smul_smul]; congr 1; ring
  rw [Q, e, hnorm, smul_add, smul_smul, div_mul_cancel₀ _ hL, add_assoc]

/-- `S_y⁻¹ Q S_x = I + (y - x) K`. -/
theorem corner_conj (hL : L ≠ 0) (hnorm : (α * β)⁻¹ • T = C + L • Km) (hTC : T * C = 0)
    (hCT : C * T = 0) (hCC : C * C = 0) (x y : K) :
    (S L y C)⁻¹ * Q T L α β x y * S L x C = 1 + (y - x) • Km := by
  have hQC : Q T L α β x y * C = C := by
    rw [Q, add_mul, one_mul, smul_mul_assoc, hTC, smul_zero, add_zero]
  have hCQ : C * Q T L α β x y = C := by
    rw [Q, mul_add, mul_one, mul_smul_comm, hCT, smul_zero, add_zero]
  have e1 : (S L y C)⁻¹ * Q T L α β x y = Q T L α β x y + (-y / L) • C := by
    rw [S_inv hCC, S, add_mul, one_mul, smul_mul_assoc, hCQ]
  have e2 : (Q T L α β x y + (-y / L) • C) * S L x C
      = Q T L α β x y + (x / L) • C + (-y / L) • C := by
    simp only [S, mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc, hQC, hCC, smul_zero,
      add_zero]
    abel
  rw [e1, e2, Q_eq hL hnorm]
  have : (y - x) / L + x / L + -y / L = 0 := by ring
  calc 1 + ((y - x) / L) • C + (y - x) • Km + (x / L) • C + (-y / L) • C
      = 1 + ((y - x) / L + x / L + -y / L) • C + (y - x) • Km := by module
    _ = 1 + (y - x) • Km := by rw [this, zero_smul, add_zero]

/-- The idempotent inverse: `(I + s T)⁻¹ = I - (s / (1 + s)) T`. -/
theorem Q_inv (hTT : T * T = T) (s : K) (hs : 1 + s ≠ 0) :
    (1 + s • T) * (1 - (s / (1 + s)) • T) = 1 := by
  have h : s - s / (1 + s) - s * (s / (1 + s)) = 0 := by field_simp; ring
  simp only [mul_sub, mul_one, add_mul, one_mul, smul_mul_assoc, mul_smul_comm, hTT, smul_smul]
  linear_combination (norm := module) h • T

/-- The exact inverse: `S_x⁻¹ Q⁻¹ S_y = S_{y-x} - (s / (1 + s)) T`. -/
theorem corner_conj_inv (hTT : T * T = T) (hTC : T * C = 0) (hCT : C * T = 0)
    (hCC : C * C = 0) (x y : K) (hs : 1 + (y - x) / (L * α * β) ≠ 0) :
    ((S L y C)⁻¹ * Q T L α β x y * S L x C)
      * (S L (y - x) C - ((y - x) / (L * α * β) / (1 + (y - x) / (L * α * β))) • T) = 1 := by
  set s := (y - x) / (L * α * β)
  have hST : ∀ w : K, S L w C * T = T := fun w => by
    rw [S, add_mul, one_mul, smul_mul_assoc, hCT, smul_zero, add_zero]
  have hTS : ∀ w : K, T * S L w C = T := fun w => by
    rw [S, mul_add, mul_one, mul_smul_comm, hTC, smul_zero, add_zero]
  have e : S L x C * (S L (y - x) C - (s / (1 + s)) • T)
      = (1 - (s / (1 + s)) • T) * S L y C := by
    rw [mul_sub, S_mul_S hCC, mul_smul_comm, hST, sub_mul, one_mul, smul_mul_assoc, hTS]
    rw [add_sub_cancel]
  rw [mul_assoc, e, ← mul_assoc, mul_assoc _ (Q T L α β x y), Q, Q_inv hTT s hs, mul_one,
    S_inv hCC, S_mul_S hCC, neg_add_cancel, S_zero]

/-- Commutation with a tested action is derived from `T V = V T`. -/
theorem Q_comm (V : Matrix n n K) (hTV : T * V = V * T) (x y : K) :
    Q T L α β x y * V = V * Q T L α β x y := by
  rw [Q, add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, hTV]

/-- In lattice coordinates `S_y⁻¹ Q S_x` intertwines `S_x⁻¹ V S_x` with `S_y⁻¹ V S_y`. -/
theorem intertwines (hCC : C * C = 0) (V : Matrix n n K) (hTV : T * V = V * T) (x y : K) :
    ((S L y C)⁻¹ * Q T L α β x y * S L x C) * ((S L x C)⁻¹ * V * S L x C)
      = ((S L y C)⁻¹ * V * S L y C) * ((S L y C)⁻¹ * Q T L α β x y * S L x C) := by
  have hx := S_mul_S_inv (L := L) hCC x
  have hy := S_mul_S_inv (L := L) hCC y
  calc ((S L y C)⁻¹ * Q T L α β x y * S L x C) * ((S L x C)⁻¹ * V * S L x C)
      = (S L y C)⁻¹ * (Q T L α β x y * V) * S L x C := by
        rw [← mul_assoc, mul_assoc _ (S L x C), ← mul_assoc (S L x C), hx, one_mul]; noncomm_ring
    _ = (S L y C)⁻¹ * (V * Q T L α β x y) * S L x C := by rw [Q_comm V hTV]
    _ = ((S L y C)⁻¹ * V * S L y C) * ((S L y C)⁻¹ * Q T L α β x y * S L x C) := by
        rw [show (S L y C)⁻¹ * V * S L y C * ((S L y C)⁻¹ * Q T L α β x y * S L x C)
          = (S L y C)⁻¹ * V * (S L y C * (S L y C)⁻¹) * Q T L α β x y * S L x C by noncomm_ring,
          hy, mul_one]
        noncomm_ring

end Identity

/-! ## Rank-one data and the determinant -/

section Determinant

variable {K : Type*} [Field K] {n : Type*} [Fintype n] [DecidableEq n]
variable {u v p q : n → K} {L α β : K}

theorem det_S (hqp : q ⬝ᵥ p = 0) (x : K) : (S L x (vecMulVec p q)).det = 1 := by
  rw [S, det_one_add_smul_vecMulVec, hqp, mul_zero, add_zero]

/-- `det (S_y⁻¹ Q S_x) = 1 + (y - x) / (L α β)`. -/
theorem det_corner_conj (hvu : v ⬝ᵥ u = 1) (hqp : q ⬝ᵥ p = 0) (x y : K) :
    ((S L y (vecMulVec p q))⁻¹ * Q (vecMulVec u v) L α β x y * S L x (vecMulVec p q)).det
      = 1 + (y - x) / (L * α * β) := by
  have hCC : vecMulVec p q * vecMulVec p q = 0 := vecMulVec_mul_eq_zero _ _ _ _ hqp
  rw [S_inv hCC, det_mul, det_mul, det_S hqp, det_S hqp, Q, det_one_add_smul_vecMulVec, hvu]
  ring

/-! ## The integral step -/

variable {O : Type*} [CommRing O] [IsLocalRing O] [Algebra O K] [IsFractionRing O K]

/-- The integral isomorphism step. The inputs are: `K` integral, `y - x` integral,
`(L α β)⁻¹ ∈ 𝔪`, and the normalization `T / (α β) = C + L K`. Then `S_y⁻¹ Q S_x`
is the image of the `O`-matrix `I + δ K₀`, and that matrix is a unit over `O`. -/
theorem isUnit_integral (hvu : v ⬝ᵥ u = 1) (hqp : q ⬝ᵥ p = 0) (hvp : v ⬝ᵥ p = 0)
    (hqu : q ⬝ᵥ u = 0) (hL : L ≠ 0) {Km : Matrix n n K}
    (hnorm : (α * β)⁻¹ • vecMulVec u v = vecMulVec p q + L • Km)
    (K₀ : Matrix n n O) (hK : K₀.map (algebraMap O K) = Km) {x y : K} (δ r : O)
    (hδ : algebraMap O K δ = y - x) (hr : algebraMap O K r = (L * α * β)⁻¹)
    (hrm : r ∈ IsLocalRing.maximalIdeal O) :
    (1 + δ • K₀).map (algebraMap O K)
        = (S L y (vecMulVec p q))⁻¹ * Q (vecMulVec u v) L α β x y * S L x (vecMulVec p q) ∧
      IsUnit (1 + δ • K₀) := by
  have hCC : vecMulVec p q * vecMulVec p q = 0 := vecMulVec_mul_eq_zero _ _ _ _ hqp
  have hmap : (1 + δ • K₀).map (algebraMap O K) = 1 + (y - x) • Km := by
    rw [← hK, ← hδ]
    ext i j
    by_cases h : i = j <;> simp [h, one_apply] <;> exact (Algebra.smul_def _ _).symm
  have hconj := corner_conj hL hnorm (vecMulVec_mul_eq_zero _ _ _ _ hvp)
    (vecMulVec_mul_eq_zero _ _ _ _ hqu) hCC x y
  refine ⟨hmap.trans hconj.symm, ?_⟩
  rw [isUnit_iff_isUnit_det]
  have hdet : (1 + δ • K₀).det = 1 + δ * r := by
    apply IsFractionRing.injective O K
    rw [RingHom.map_det, RingHom.mapMatrix_apply, hmap, ← hconj, det_corner_conj hvu hqp,
      map_add, map_one, map_mul, hδ, hr, div_eq_mul_inv]
  rw [hdet, ← sub_neg_eq_add]
  apply IsLocalRing.isUnit_one_sub_self_of_mem_nonunits
  rw [← IsLocalRing.mem_maximalIdeal]
  exact (IsLocalRing.maximalIdeal O).neg_mem_iff.mpr (Ideal.mul_mem_left _ δ hrm)

end Determinant

end ReductiveReciprocity.JLCornerProjector
