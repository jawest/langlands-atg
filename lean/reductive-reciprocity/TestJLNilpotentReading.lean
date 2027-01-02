import ReductiveReciprocity.JLNilpotentReading
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

open Matrix ReductiveReciprocity.JLNilpotentReading

section

local notation "N" => (!![0, 1; 0, 0] : Plane ℚ)
local notation "A" => (!![1, 2; 3, 4] : Plane ℚ)
local notation "C" => (!![21, 9; 9, 3] : Plane ℚ)
local notation "D" => (!![1, 0; 0, -2] : Plane ℚ)

example : det C = 3 ^ 2 * det A ∧ (N * C).trace = 3 * (N * A).trace := by
  have ht : N ^ 2 = 0 := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [sq, Matrix.mul_apply, Fin.sum_univ_two]
  have h : C = (3 : ℚ) • ((1 + (2 : ℚ) • N) * A * (1 + (-1 : ℚ) • N)) := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply]
  exact ⟨det_transform ht h, trace_transform ht h⟩

-- A scalar top arrow has zero mixed reading but retains its ordinary trace.
example : read N ((7 : ℚ) • (1 : Plane ℚ)) = 14 := by
  have ht : N ^ 2 = 0 := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [sq, Matrix.mul_apply, Fin.sum_univ_two]
  rw [read_scalar ht]
  norm_num

-- Equal determinants alone do not give two-sided equivalence.
example : det A = det D ∧
    ¬ ∃ u b d : ℚ, D = u • ((1 + b • N) * A * (1 + d • N)) := by
  constructor
  · norm_num [det_fin_two]
  rintro ⟨u, b, d, h⟩
  have ht : N ^ 2 = 0 := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [sq, Matrix.mul_apply, Fin.sum_univ_two]
  have he := eliminated ht h
  norm_num [det_fin_two, trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two] at he

end

#print axioms ReductiveReciprocity.JLNilpotentReading.Plane
#print axioms ReductiveReciprocity.JLNilpotentReading.det_zero
#print axioms ReductiveReciprocity.JLNilpotentReading.trace_zero
#print axioms ReductiveReciprocity.JLNilpotentReading.det_unipotent
#print axioms ReductiveReciprocity.JLNilpotentReading.det_transform
#print axioms ReductiveReciprocity.JLNilpotentReading.trace_transform
#print axioms ReductiveReciprocity.JLNilpotentReading.eliminated
#print axioms ReductiveReciprocity.JLNilpotentReading.gauge
#print axioms ReductiveReciprocity.JLNilpotentReading.mixed_intertwine
#print axioms ReductiveReciprocity.JLNilpotentReading.read
#print axioms ReductiveReciprocity.JLNilpotentReading.read_intertwine
#print axioms ReductiveReciprocity.JLNilpotentReading.read_scalar
#print axioms ReductiveReciprocity.JLNilpotentReading.four_arrow
#print axioms ReductiveReciprocity.JLNilpotentReading.middle_scale
