import ReductiveReciprocity.JLSingularArrow
import Mathlib.Data.ZMod.Basic

open Matrix ReductiveReciprocity.JLSingularArrow

namespace SingularArrowTests

abbrev K := ZMod 9

def Y : Seed K := vecMulVec ![1, 0] ![0, 1]
def F : Seed K := vecMulVec ![0, 1] ![1, 0]

theorem factor : ∃ u v, Y = vecMulVec u v := ⟨_, _, rfl⟩

-- Positive control at the identity, with a unit away from the diagonal.
example : Y.det = 0 := by
  apply det_zero_of_similarity (P := 1) factor isUnit_one
  · simp
  · exact ⟨0, 1, by simp [Y, vecMulVec_apply]⟩

-- Both arrows reduce to the same E₁₂ modulo three. The lower-left
-- perturbation is a nonzero square-zero element modulo nine.
theorem negative_control :
    ¬ ∃ P : Matrix Eight Eight K, IsUnit P ∧
      P * pair Y = pair (Y + (3 : K) • F) * P := by
  rintro ⟨P, hp, hh⟩
  have hy : Y.trace = 0 := by simp [Y, trace_fin_two, vecMulVec_apply]
  have ht : (3 : K) ^ 2 = 0 := by decide
  have hz : IsUnit ((Y + (3 : K) • F) 0 1) := by simp [Y, F, vecMulVec_apply]
  have h := trace_obstruction factor hy ht hp hh ⟨0, 1, hz⟩
  have hv : (Y * F).trace = 1 := by
    simp [Y, F, trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two, vecMulVec_apply]
  rw [hv, mul_one] at h
  exact (by decide : (3 : K) ≠ 0) h

end SingularArrowTests

#print axioms pair_factor
#print axioms ThroughTwo.transport
#print axioms ThroughTwo.minor
#print axioms pair_minor
#print axioms det_mul_entry
#print axioms det_zero_of_similarity
#print axioms det_perturbation
#print axioms trace_obstruction
#print axioms signed_digit
#print axioms SingularArrowTests.negative_control
