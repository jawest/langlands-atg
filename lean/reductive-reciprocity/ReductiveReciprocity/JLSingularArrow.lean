import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.Ring

/-! The singular translation test over any commutative coefficient ring.
The two arrows together factor through two free coordinates. Every three-row
minor of that factorization vanishes, including after an arbitrary similarity. -/

namespace ReductiveReciprocity.JLSingularArrow

open Matrix Sum

variable {R : Type*} [CommRing R]

abbrev Seed (R : Type*) := Matrix (Fin 2) (Fin 2) R
abbrev Four := Fin 2 ⊕ Fin 2
abbrev Eight := Four ⊕ Four

def arrow (Y : Seed R) : Matrix Four Four R := fromBlocks 0 0 Y 0

def pair (Y : Seed R) : Matrix Eight Eight R :=
  fromBlocks (arrow Y) 0 0 (arrow Y)

/-- A factorization through two coordinates, valid even when the ring has zero divisors. -/
def ThroughTwo {n : Type*} (A : Matrix n n R) : Prop :=
  ∃ U : Matrix n (Fin 2) R, ∃ V : Matrix (Fin 2) n R, A = U * V

theorem pair_factor (u v : Fin 2 → R) : ThroughTwo (pair (vecMulVec u v)) := by
  let a : Four → R := Sum.elim (fun _ => 0) u
  let b : Four → R := Sum.elim v (fun _ => 0)
  have hab : arrow (vecMulVec u v) = vecMulVec a b := by
    ext i j
    cases i <;> cases j <;> simp [arrow, a, b, vecMulVec_apply]
  refine ⟨of (Sum.elim (fun i => ![a i, 0]) (fun i => ![0, a i])),
    of ![Sum.elim b (fun _ => 0), Sum.elim (fun _ => 0) b], ?_⟩
  unfold pair
  rw [hab]
  ext i j
  cases i <;> cases j <;> simp [vecMulVec_apply, Matrix.mul_apply, Fin.sum_univ_two]

theorem ThroughTwo.transport {n : Type*} [Fintype n] [DecidableEq n]
    {A B P : Matrix n n R} (ha : ThroughTwo A) (hp : IsUnit P)
    (h : P * A = B * P) : ThroughTwo B := by
  obtain ⟨U, V, rfl⟩ := ha
  obtain ⟨Q, rfl⟩ := hp
  refine ⟨Q.val * U, V * (Q⁻¹).val, ?_⟩
  rw [Matrix.mul_assoc, ← Matrix.mul_assoc U, ← Matrix.mul_assoc, h, Matrix.mul_assoc,
    Units.mul_inv, Matrix.mul_one]

theorem ThroughTwo.minor {n : Type*} {A : Matrix n n R} (ha : ThroughTwo A)
    (rows cols : Fin 3 → n) : (A.submatrix rows cols).det = 0 := by
  obtain ⟨U, V, rfl⟩ := ha
  rw [det_fin_three]
  simp only [submatrix_apply, Matrix.mul_apply, Fin.sum_univ_two]
  ring

def rows (i : Fin 2) : Fin 3 → Eight :=
  ![inl (inr 0), inl (inr 1), inr (inr i)]

def cols (j : Fin 2) : Fin 3 → Eight :=
  ![inl (inl 0), inl (inl 1), inr (inl j)]

theorem pair_minor (Y : Seed R) (i j : Fin 2) :
    ((pair Y).submatrix (rows i) (cols j)).det = Y.det * Y i j := by
  simp [det_fin_three, det_fin_two, rows, cols, pair, arrow]
  ring

/-- Even without a unit entry, the marked determinant annihilates every entry. -/
theorem det_mul_entry {Y Z : Seed R} {P : Matrix Eight Eight R}
    (hY : ∃ u v, Y = vecMulVec u v) (hp : IsUnit P)
    (h : P * pair Y = pair Z * P) (i j : Fin 2) : Z.det * Z i j = 0 := by
  obtain ⟨u, v, rfl⟩ := hY
  rw [← pair_minor]
  exact ((pair_factor u v).transport hp h).minor _ _

/-- No block condition on the ambient eight-dimensional intertwiner. -/
theorem det_zero_of_similarity {Y Z : Seed R} {P : Matrix Eight Eight R}
    (hY : ∃ u v, Y = vecMulVec u v) (hp : IsUnit P)
    (h : P * pair Y = pair Z * P) (hz : ∃ i j, IsUnit (Z i j)) : Z.det = 0 := by
  obtain ⟨i, j, hu⟩ := hz
  apply hu.mul_right_cancel
  rw [zero_mul]
  exact det_mul_entry hY hp h i j

theorem det_perturbation (Y F : Seed R) (t : R) :
    (Y + t • F).det = Y.det + t * (Y.trace * F.trace - (Y * F).trace) + t ^ 2 * F.det := by
  simp [det_fin_two, trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
  ring

/-- A square-zero last digit times the trace pairing vanishes. -/
theorem trace_obstruction {Y F : Seed R} {t : R} {P : Matrix Eight Eight R}
    (hY : ∃ u v, Y = vecMulVec u v) (hy : Y.trace = 0) (ht : t ^ 2 = 0)
    (hp : IsUnit P) (h : P * pair Y = pair (Y + t • F) * P)
    (hz : ∃ i j, IsUnit ((Y + t • F) i j)) : t * (Y * F).trace = 0 := by
  have hd : Y.det = 0 := by
    obtain ⟨u, v, rfl⟩ := hY
    simp only [det_fin_two, vecMulVec_apply]
    ring
  have he := det_zero_of_similarity hY hp h hz
  rw [det_perturbation, hd, hy, ht] at he
  simpa using he

/-- In the signed basis this is c(H - R), with upper-right entry 2c. -/
def signed (c : R) : Seed R := vecMulVec ![2 * c, 0] ![0, 1]

/-- The lower-left digit of the marked correction is c(aH - aR).
Multiplying the minor out avoids any separate unit-lifting assumption. -/
theorem signed_digit {c t aH aR : R} {F : Seed R} {P : Matrix Eight Eight R}
    (h2 : IsUnit (2 : R)) (hc : IsUnit c) (ht : t ^ 2 = 0)
    (hf : F 1 0 = c * (aH - aR)) (hp : IsUnit P)
    (h : P * pair (signed c) = pair (signed c + t • F) * P) :
    t * (aH - aR) = 0 := by
  have hz := det_mul_entry ⟨_, _, rfl⟩ hp h 0 1
  simp [det_fin_two, signed, vecMulVec_apply, hf] at hz
  apply ((h2.mul hc).mul ((h2.mul hc).mul hc)).mul_left_cancel
  rw [mul_zero]
  calc
    _ = -((t * F 0 0 * (t * F 1 1) - (2 * c + t * F 0 1) *
          (t * (c * (aH - aR)))) * (2 * c + t * F 0 1)) +
          t ^ 2 * ((F 0 0 * F 1 1 - F 0 1 * (c * (aH - aR))) *
            (2 * c + t * F 0 1) - 2 * c * F 0 1 * (c * (aH - aR))) := by ring
    _ = 0 := by rw [ht, zero_mul, add_zero]; simpa [mul_assoc] using hz

end ReductiveReciprocity.JLSingularArrow
