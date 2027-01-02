import ReductiveReciprocity.JLAverageDet
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Data.Rat.Cast.CharZero
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

open ReductiveReciprocity.JLAverageDet Matrix

/-! Checks for the determinant step of INNER-SPEH-DEEP-MIXED §4. -/

/-! ## The square-zero block -/

example (u v : ℚ) : (u • (1 : Matrix (Fin 2) (Fin 2) ℚ) + v • !![0, 1; 0, 0]).det = u ^ 2 :=
  det_scalar_add_nilpotent u v _ (by ext i j; fin_cases i <;> fin_cases j <;> simp)

/-- A nonzero square-zero matrix with both diagonal entries nonzero. -/
example (u v : ℚ) : (u • (1 : Matrix (Fin 2) (Fin 2) ℚ) + v • !![2, 4; -1, -2]).det = u ^ 2 :=
  det_scalar_add_nilpotent u v _ (by ext i j; fin_cases i <;> fin_cases j <;> simp <;> norm_num)

/-- Control: without `N² = 0` the identity fails (`N = swap`, `N² = 1`). -/
example : ((0 : ℚ) • (1 : Matrix (Fin 2) (Fin 2) ℚ) + (1 : ℚ) • !![0, 1; 1, 0]).det ≠ 0 ^ 2 := by
  simp [det_fin_two]

/-! ## A concrete flattened `8 × 8` matrix over `ℚ` -/

/-- The slot of a row of `Fin 8`. -/
def slot (i : Fin 8) : Fin 2 := ⟨i.val % 2, by omega⟩

theorem slot_idx (k : Fin 4) (a : Fin 2) : slot (idx k a) = a := by
  ext; simp [slot, idx]

def uEx : Fin 4 → ℚ := ![1, 2, -3, 5]
def vEx : Fin 4 → ℚ := ![7, -1, 0, 4]
def NEx : Matrix (Fin 2) (Fin 2) ℚ := !![2, 4; -1, -2]

theorem NEx_sq : NEx * NEx = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [NEx] <;> norm_num

/-- Lower block triangular; arbitrary entries below the diagonal blocks. -/
def QEx : Matrix (Fin 8) (Fin 8) ℚ := Matrix.of fun i j =>
  if blk i < blk j then 0
  else if blk i = blk j then (uEx (blk i) • (1 : Matrix (Fin 2) (Fin 2) ℚ) + vEx (blk i) • NEx) (slot i) (slot j)
  else (i.val + 3 * j.val : ℚ)

theorem QEx_det : QEx.det = (diagonal fun i : Fin 8 => uEx (blk i)).det ∧ QEx.det = 900 := by
  obtain ⟨h1, h2⟩ := det_flat_eq_diag QEx uEx vEx (fun _ => NEx) (fun _ => NEx_sq)
    (fun i j h => by simp [QEx, h])
    (fun k a c => by simp only [QEx, of_apply, blk_idx, slot_idx, lt_irrefl, if_false, if_true])
  refine ⟨h1, h2.trans ?_⟩
  simp [Fin.prod_univ_four, uEx]; norm_num

/-! ## Invertibility over `ℤ` from equal determinants in `ℚ` -/

example : IsUnit (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) :=
  isUnit_of_det_eq (K := ℚ) 1 _ (by simp [det_fin_two]; norm_num) isUnit_one

/-- The step for the original lattices, on an integral `8 × 8` matrix with `u = ±1`. -/
def uZ : Fin 4 → ℤ := ![1, -1, -1, 1]

def NZ : Matrix (Fin 2) (Fin 2) ℤ := !![2, 4; -1, -2]

def QZ : Matrix (Fin 8) (Fin 8) ℤ := Matrix.of fun i j =>
  if blk i < blk j then 0
  else if blk i = blk j then
    (uZ (blk i) • (1 : Matrix (Fin 2) (Fin 2) ℤ) + ((blk i).val : ℤ) • NZ) (slot i) (slot j)
  else (i.val * j.val : ℤ)

theorem NZ_sq : NZ * NZ = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [NZ]

theorem QZ_unit : IsUnit QZ := by
  rw [isUnit_iff_isUnit_det]
  have := (det_flat_eq_diag QZ uZ (fun k => (k.val : ℤ)) (fun _ => NZ) (fun _ => NZ_sq)
    (fun i j h => by simp [QZ, h])
    (fun k a c => by simp only [QZ, of_apply, blk_idx, slot_idx, lt_irrefl, if_false, if_true])).2
  rw [this]
  simp [Fin.prod_univ_four, uZ]

example : IsUnit (diagonal fun i : Fin 8 => uZ (blk i)) := by
  refine isUnit_average (K := ℚ) QZ _ (fun k => (uZ k : ℚ)) (fun k => (k.val : ℚ))
    !![2, 4; -1, -2] (by ext i j; fin_cases i <;> fin_cases j <;> simp <;> norm_num)
    (fun i j h => by simp [QZ, h]) (fun k a c => ?_) (by ext i j; simp [diagonal_apply]) QZ_unit
  simp only [QZ, of_apply, blk_idx, slot_idx, lt_irrefl, if_false, if_true, add_apply,
    smul_apply, smul_eq_mul, algebraMap_int_eq, eq_intCast, Int.cast_add, Int.cast_mul]
  fin_cases a <;> fin_cases c <;> simp [NZ, slot_idx]

/-! ## Negative controls: averages without determinant control -/

/-- `Q` is invertible over `ℤ`. -/
def QSign : Matrix (Fin 2) (Fin 2) ℤ := !![1, 1; 1, 0]
/-- The sign `diag(1, -1)`. -/
def SSign : Matrix (Fin 2) (Fin 2) ℚ := !![1, 0; 0, -1]
/-- The integral matrix that the sign average of `Q` equals. -/
def DSign : Matrix (Fin 2) (Fin 2) ℤ := !![1, 0; 0, 0]

example : IsUnit QSign := by
  rw [isUnit_iff_isUnit_det]; simp [QSign, det_fin_two]

/-- The sign average `(Q + S Q S) / 2` is integral. -/
example : (1 / 2 : ℚ) • (QSign.map (Int.castRingHom ℚ) + SSign * QSign.map (Int.castRingHom ℚ) * SSign)
    = DSign.map (Int.castRingHom ℚ) := by
  have hQ : QSign.map (Int.castRingHom ℚ) = !![1, 1; 1, 0] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [QSign]
  have hD : DSign.map (Int.castRingHom ℚ) = !![1, 0; 0, 0] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [DSign]
  rw [hQ, hD, SSign, mul_fin_two, mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> norm_num

/-- The average loses invertibility. -/
example : ¬ IsUnit DSign := by
  rw [isUnit_iff_isUnit_det]; simp [DSign, det_fin_two]

/-- Its determinant is not that of `Q`, so `isUnit_of_det_eq` does not apply. -/
example : (QSign.map (algebraMap ℤ ℚ)).det ≠ (DSign.map (algebraMap ℤ ℚ)).det := by
  simp [QSign, DSign, det_fin_two]

/-- Wild averaging replaces a block by its half-trace times the identity. For the
unimodular block `swap`, not of the form `u I + v N`, this gives `0`. -/
example : IsUnit (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) ∧
    ((!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ).trace / 2) • (1 : Matrix (Fin 2) (Fin 2) ℤ) = 0 := by
  refine ⟨?_, ?_⟩
  · rw [isUnit_iff_isUnit_det]; simp [det_fin_two]
  · simp [trace_fin_two]

#print axioms trace_eq_zero_of_sq
#print axioms det_scalar_add_nilpotent
#print axioms det_blockLower
#print axioms det_diag_blocks
#print axioms det_blockLower_eq_diag
#print axioms det_flat_eq_diag
#print axioms det_eq_of_map
#print axioms isUnit_of_det_eq
#print axioms det_inv_mul_eq_one
#print axioms isUnit_average
#print axioms QEx_det
#print axioms QZ_unit
