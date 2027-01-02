import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Tactic.LinearCombination

/-! # The determinant step of the determinant-preserving average

This file formalizes the determinant step of `INNER-SPEH-DEEP-MIXED.md`, §4
("A determinant-preserving average").

* `det_scalar_add_nilpotent`: over a domain, `N * N = 0` for a `2 × 2` matrix `N`
  gives `det (u I + v N) = u²`.
* `det_blockLower`: a lower block-triangular matrix on `Fin r × Fin 2` whose
  diagonal blocks are `u_k I + v_k N_k`, with `N_k² = 0`, has determinant `∏ u_k²`.
  This equals the determinant of `diag(u_k I)` (`det_diag_blocks`). We only need
  a domain; characteristic-zero fields are a special case. The proof uses
  Mathlib's block-triangular determinant theorem `BlockTriangular.det_fintype`.
* `det_flat_eq_diag`: the same statement for an actual `8 × 8` matrix on `Fin 8`.
  Block `k` occupies rows and columns `2k, 2k+1`, and the block structure is stated
  entrywise.
* `isUnit_of_det_eq`: two matrices over a domain `R` whose determinants agree in
  the fraction field `K` are invertible over `R` together. (`IsFractionRing R K`
  with `K` a field already forces `R` to be a domain, so no separate hypothesis.) `det_inv_mul_eq_one` is
  the same step as a composite of determinant one.
* `isUnit_average`: the step for the original lattices. An integral `Q_*` that is
  invertible over `R` and has the block shape over `K` forces any integral matrix
  equal to `diag(u_k I)` over `K` to be invertible over `R`.

The average is an input here; we do not construct it. Integrality of the average
(the group order is a unit) and the identification of its entries with the `u_k`
(sign and wild averaging) stay outside Lean. So do the limiting arguments that
produce `Q_*`. We never assume that the determinant of the average is a unit.
-/

namespace ReductiveReciprocity.JLAverageDet

open Matrix OrderDual

section Blocks

variable {K : Type*} [CommRing K] [IsDomain K]

/-- A square-zero `2 × 2` matrix over a domain has trace zero. -/
theorem trace_eq_zero_of_sq (N : Matrix (Fin 2) (Fin 2) K) (hN : N * N = 0) :
    N 0 0 + N 1 1 = 0 := by
  have h00 := congrFun (congrFun hN 0) 0
  have h01 := congrFun (congrFun hN 0) 1
  have h10 := congrFun (congrFun hN 1) 0
  have h11 := congrFun (congrFun hN 1) 1
  simp only [mul_apply, Fin.sum_univ_two, zero_apply] at h00 h01 h10 h11
  by_contra h
  have hb : N 0 1 = 0 :=
    (mul_eq_zero.mp (show N 0 1 * (N 0 0 + N 1 1) = 0 by linear_combination h01)).resolve_right h
  have hc : N 1 0 = 0 :=
    (mul_eq_zero.mp (show N 1 0 * (N 0 0 + N 1 1) = 0 by linear_combination h10)).resolve_right h
  have ha : N 0 0 = 0 := pow_eq_zero_iff two_ne_zero |>.mp (by rw [sq]; simpa [hb] using h00)
  have hd : N 1 1 = 0 := pow_eq_zero_iff two_ne_zero |>.mp (by rw [sq]; simpa [hb] using h11)
  exact h (by rw [ha, hd, add_zero])

/-- `det (u I + v N) = u²` when `N² = 0`. -/
theorem det_scalar_add_nilpotent (u v : K) (N : Matrix (Fin 2) (Fin 2) K) (hN : N * N = 0) :
    (u • (1 : Matrix (Fin 2) (Fin 2) K) + v • N).det = u ^ 2 := by
  have htr := trace_eq_zero_of_sq N hN
  have h00 := congrFun (congrFun hN 0) 0
  simp only [mul_apply, Fin.sum_univ_two, zero_apply] at h00
  rw [det_fin_two]
  simp only [add_apply, smul_apply, one_apply_eq, one_apply_ne (by decide : (0 : Fin 2) ≠ 1),
    one_apply_ne (by decide : (1 : Fin 2) ≠ 0), smul_eq_mul]
  linear_combination (u * v + v ^ 2 * N 0 0) * htr - v ^ 2 * h00

variable {r : ℕ}

/-- The rows and columns of block `k`. -/
def blockEquiv (k : (Fin r)ᵒᵈ) : {i : Fin r × Fin 2 // toDual i.1 = k} ≃ Fin 2 where
  toFun i := i.1.2
  invFun a := ⟨(ofDual k, a), rfl⟩
  left_inv i := by
    obtain ⟨⟨k', a⟩, h⟩ := i
    subst h
    rfl
  right_inv _ := rfl

/-- The block-triangular determinant theorem for lower block-triangular matrices whose
diagonal blocks are `u_k I + v_k N_k` with `N_k² = 0`. -/
theorem det_blockLower (Q : Matrix (Fin r × Fin 2) (Fin r × Fin 2) K) (u v : Fin r → K)
    (N : Fin r → Matrix (Fin 2) (Fin 2) K) (hN : ∀ k, N k * N k = 0)
    (hlow : ∀ i j : Fin r × Fin 2, i.1 < j.1 → Q i j = 0)
    (hdiag : ∀ k a c, Q (k, a) (k, c) = (u k • (1 : Matrix (Fin 2) (Fin 2) K) + v k • N k) a c) :
    Q.det = ∏ k, u k ^ 2 := by
  have hbt : Q.BlockTriangular (fun i => toDual i.1) := fun i j hij => hlow i j hij
  rw [hbt.det_fintype]
  refine (Fintype.prod_equiv toDual _ _ fun k => ?_).symm
  rw [← det_reindex_self (blockEquiv (toDual k)), ← det_scalar_add_nilpotent (u k) (v k) (N k) (hN k)]
  congr 1
  ext a c
  exact (hdiag k a c).symm

omit [IsDomain K] in
/-- `det diag(u_k I) = ∏ u_k²`. -/
theorem det_diag_blocks (u : Fin r → K) :
    (diagonal fun p : Fin r × Fin 2 => u p.1).det = ∏ k, u k ^ 2 := by
  rw [det_diagonal, Fintype.prod_prod_type]
  simp [Fin.prod_univ_two, sq]

theorem det_blockLower_eq_diag (Q : Matrix (Fin r × Fin 2) (Fin r × Fin 2) K) (u v : Fin r → K)
    (N : Fin r → Matrix (Fin 2) (Fin 2) K) (hN : ∀ k, N k * N k = 0)
    (hlow : ∀ i j : Fin r × Fin 2, i.1 < j.1 → Q i j = 0)
    (hdiag : ∀ k a c, Q (k, a) (k, c) = (u k • (1 : Matrix (Fin 2) (Fin 2) K) + v k • N k) a c) :
    Q.det = (diagonal fun p : Fin r × Fin 2 => u p.1).det := by
  rw [det_blockLower Q u v N hN hlow hdiag, det_diag_blocks]

/-! ### The flattened `8 × 8` matrix -/

/-- Row `2k + a` of `Fin 8`: slot `a` of block `k`. -/
def idx (k : Fin 4) (a : Fin 2) : Fin 8 := ⟨2 * k.val + a.val, by omega⟩

/-- The block of a row of `Fin 8`. -/
def blk (i : Fin 8) : Fin 4 := ⟨i.val / 2, by omega⟩

/-- The flattening `Fin 4 × Fin 2 ≃ Fin 8`. -/
def flat : Fin 4 × Fin 2 ≃ Fin 8 := finProdFinEquiv

theorem flat_eq_idx (p : Fin 4 × Fin 2) : flat p = idx p.1 p.2 := by
  ext; simp [flat, idx, finProdFinEquiv]; ring

theorem blk_idx (k : Fin 4) (a : Fin 2) : blk (idx k a) = k := by
  ext; simp [blk, idx]; omega

/-- The determinant step on the actual flattened `8 × 8` matrix. -/
theorem det_flat_eq_diag (Q : Matrix (Fin 8) (Fin 8) K) (u v : Fin 4 → K)
    (N : Fin 4 → Matrix (Fin 2) (Fin 2) K) (hN : ∀ k, N k * N k = 0)
    (hlow : ∀ i j : Fin 8, blk i < blk j → Q i j = 0)
    (hdiag : ∀ k a c,
      Q (idx k a) (idx k c) = (u k • (1 : Matrix (Fin 2) (Fin 2) K) + v k • N k) a c) :
    Q.det = (diagonal fun i : Fin 8 => u (blk i)).det ∧ Q.det = ∏ k, u k ^ 2 := by
  have hQ : (Q.submatrix flat flat).det = ∏ k, u k ^ 2 := by
    refine det_blockLower _ u v N hN (fun i j hij => ?_) (fun k a c => ?_)
    · simp only [submatrix_apply, flat_eq_idx]
      exact hlow _ _ (by rwa [blk_idx, blk_idx])
    · simp only [submatrix_apply, flat_eq_idx]
      exact hdiag k a c
  have hD : ((diagonal fun i : Fin 8 => u (blk i)).submatrix flat flat)
      = diagonal fun p : Fin 4 × Fin 2 => u p.1 := by
    ext p q
    simp only [submatrix_apply, diagonal_apply, EmbeddingLike.apply_eq_iff_eq]
    rw [flat_eq_idx, blk_idx]
  have e1 : Q.det = ∏ k, u k ^ 2 := by
    rw [← hQ, det_submatrix_equiv_self flat Q]
  have e2 : (diagonal fun i : Fin 8 => u (blk i)).det = ∏ k, u k ^ 2 := by
    rw [← det_submatrix_equiv_self flat, hD, det_diag_blocks]
  exact ⟨e1.trans e2.symm, e1⟩

end Blocks

/-! ## Equal determinants transfer invertibility over the domain -/

section Lattice

variable {R K : Type*} [CommRing R] [Field K] [Algebra R K] [IsFractionRing R K]
variable {n : Type*} [Fintype n] [DecidableEq n]

omit [IsFractionRing R K] in
theorem det_map_algebraMap (A : Matrix n n R) :
    (A.map (algebraMap R K)).det = algebraMap R K A.det :=
  ((algebraMap R K).map_det A).symm

/-- Equal determinants in the fraction field are equal in the domain. -/
theorem det_eq_of_map (A B : Matrix n n R)
    (h : (A.map (algebraMap R K)).det = (B.map (algebraMap R K)).det) : A.det = B.det := by
  rw [det_map_algebraMap, det_map_algebraMap] at h
  exact IsFractionRing.injective R K h

/-- If two integral matrices have equal determinant in `K` and one is invertible over
`R`, so is the other. -/
theorem isUnit_of_det_eq (A B : Matrix n n R)
    (h : (A.map (algebraMap R K)).det = (B.map (algebraMap R K)).det) (hA : IsUnit A) :
    IsUnit B := by
  rw [isUnit_iff_isUnit_det] at hA ⊢
  rwa [← det_eq_of_map A B h]

/-- The composite of the average with the inverse of an invertible `Q` is an integral
endomorphism of determinant one. -/
theorem det_inv_mul_eq_one (Q D : Matrix n n R)
    (h : (Q.map (algebraMap R K)).det = (D.map (algebraMap R K)).det) (hQ : IsUnit Q) :
    (Q⁻¹ * D).det = 1 := by
  rw [det_mul, ← det_eq_of_map Q D h, det_nonsing_inv, Ring.inverse_mul_cancel]
  exact (isUnit_iff_isUnit_det Q).mp hQ

/-- The determinant step for the original lattices. An integral `Q_*`, invertible over
`R`, whose image in `K` is lower block triangular with diagonal blocks `u_k I + v_k N`
(`N² = 0`). Any integral `D` equal to `diag(u_k I)` in `K` is invertible over `R`. -/
theorem isUnit_average (Q D : Matrix (Fin 8) (Fin 8) R) (u v : Fin 4 → K)
    (N : Matrix (Fin 2) (Fin 2) K) (hN : N * N = 0)
    (hlow : ∀ i j : Fin 8, blk i < blk j → Q i j = 0)
    (hdiag : ∀ k a c, algebraMap R K (Q (idx k a) (idx k c))
      = (u k • (1 : Matrix (Fin 2) (Fin 2) K) + v k • N) a c)
    (hD : D.map (algebraMap R K) = diagonal fun i => u (blk i)) (hQ : IsUnit Q) :
    IsUnit D := by
  refine isUnit_of_det_eq (K := K) Q D ?_ hQ
  rw [hD]
  refine (det_flat_eq_diag (Q.map (algebraMap R K)) u v (fun _ => N) (fun _ => hN)
    (fun i j hij => ?_) (fun k a c => hdiag k a c)).1
  simp [hlow i j hij]

end Lattice

end ReductiveReciprocity.JLAverageDet
