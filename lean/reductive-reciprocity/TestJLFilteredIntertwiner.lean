import ReductiveReciprocity.JLFilteredIntertwiner
import Mathlib.Data.Matrix.Notation
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.NormNum

open ReductiveReciprocity.JLFilteredIntertwiner

namespace FilteredRegression

-- Neither first subdiagonal is constant. The intermediate contribution
-- at (2,0) is 2*1 - 3*2 = -4, so dropping the sum would be incorrect.
private def A : Matrix (Fin 3) (Fin 3) ℚ := !![0,0,0; 2,0,0; 5,3,0]
private def B : Matrix (Fin 3) (Fin 3) ℚ := !![0,0,0; 4,0,0; 8,2,0]
private def P : Matrix (Fin 3) (Fin 3) ℚ := !![3,0,0; 1,6,0; 0,3,4]

private theorem hA : Strict A := by
  norm_num [Strict, A, Fin.forall_fin_succ]
  decide
private theorem hB : Strict B := by
  norm_num [Strict, B, Fin.forall_fin_succ]
  decide
private theorem nz : Full A := by norm_num [Full, A, Fin.forall_fin_succ]

private theorem intertwines : P * A = B * P := by
  apply Matrix.ext
  norm_num [P, A, B, Matrix.mul_apply, Fin.forall_fin_succ, Fin.sum_univ_succ]

example : P 2 2 * (2 * 3) = (4 * 2) * P 0 0 := by
  have eq := diagonal_product hA hB nz intertwines 0 2 2 rfl
  norm_num [window, Finset.prod_range_succ, edge, A, B] at eq ⊢
  exact eq

example : P 2 2 * A 2 0 - B 2 0 * P 0 0 = -4 := by
  rw [corner hA hB nz intertwines]
  norm_num [Finset.sum_filter, Fin.sum_univ_succ, A, B, P]
  change (2 : ℚ) - 3 * 2 = -4
  norm_num

example {Q : Matrix (Fin 3) (Fin 3) ℚ} (h : Q 0 2 ≠ 0) :
    Q * A ≠ B * Q := fun e => h (lower hA hB nz e 0 2 (by decide))

end FilteredRegression

-- A window strictly inside the chain, with no zero-gap hypothesis.
example {K : Type*} [Field K] {A B P : Matrix (Fin 7) (Fin 7) K}
    (hA : Strict A) (hB : Strict B) (nz : Full A) (e : P * A = B * P) :
    P 5 5 = (window B 2 3 / window A 2 3) * P 2 2 :=
  diagonal_ratio hA hB nz e 2 5 3 rfl

#print axioms ReductiveReciprocity.JLFilteredIntertwiner.lower
#print axioms ReductiveReciprocity.JLFilteredIntertwiner.corner
#print axioms ReductiveReciprocity.JLFilteredIntertwiner.diagonal_step
#print axioms ReductiveReciprocity.JLFilteredIntertwiner.edge_eq
#print axioms ReductiveReciprocity.JLFilteredIntertwiner.window_ne_zero
#print axioms ReductiveReciprocity.JLFilteredIntertwiner.diagonal_product
#print axioms ReductiveReciprocity.JLFilteredIntertwiner.diagonal_ratio
#print axioms ReductiveReciprocity.JLFilteredIntertwiner.discrepancy
#print axioms ReductiveReciprocity.JLFilteredIntertwiner.window_scaled
#print axioms ReductiveReciprocity.JLFilteredIntertwiner.scaled_product
