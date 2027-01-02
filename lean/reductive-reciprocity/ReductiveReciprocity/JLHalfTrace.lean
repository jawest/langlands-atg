import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Group.Commute.Units
import Mathlib.Tactic.Ring

/-! A simultaneous intertwiner on adjacent two-dimensional slots.
The terminal filtration, and thus the existence of the indicated diagonal
units, is an external spectral hypothesis. No scalarity of Q11 or Q22 is used.
All determinant identities retain the factor two over arbitrary commutative rings. -/

namespace ReductiveReciprocity.JLHalfTrace

open Matrix

abbrev Block (R : Type*) := Matrix (Fin 2) (Fin 2) R

variable {R : Type*} [CommRing R]

/-- The diagonal and adjacent equations for one element, with M2 = ε • M.
The other two blocks X and Y stand for Q21 and Q22 respectively. -/
structure Adj (U : (Block R)ˣ) (X Y : Block R) (M : (Block R)ˣ)
    (ε c c' : R) : Prop where
  diagonal : Commute (↑U : Block R) (↑M : Block R)
  adjacent : X * ↑M + Y * (c • (↑M : Block R)) =
    (c' • (↑M : Block R)) * ↑U + (ε • (↑M : Block R)) * X

variable {U M : (Block R)ˣ} {X Y : Block R} {ε c c' : R}

/-- Take the trace after right multiplication by U⁻¹ and M⁻¹. -/
theorem Adj.twice (h : Adj U X Y M ε c c') :
    2 * c' = c * trace (Y * (U⁻¹).val) + (1 - ε) * trace (X * (U⁻¹).val) := by
  have t := congrArg (fun A : Block R => trace (A * (U⁻¹).val * (M⁻¹).val)) h.adjacent
  have hm : (↑M : Block R) * ((U⁻¹).val * (M⁻¹).val) = (U⁻¹).val := by
    rw [← mul_assoc, h.diagonal.units_inv_left.symm.eq, mul_assoc, Units.mul_inv, mul_one]
  simp only [mul_add, add_mul, Matrix.mul_smul, Matrix.smul_mul, mul_assoc,
    hm, ← mul_assoc (↑U : Block R) (U⁻¹).val, Units.mul_inv, one_mul, trace_add, trace_smul,
    smul_eq_mul, trace_one, Fintype.card_fin, Nat.cast_ofNat] at t
  rw [← mul_assoc X, ← mul_assoc (↑M : Block R), Matrix.trace_units_conj] at t
  rw [mul_comm (2 : R), ← sub_eq_iff_eq_add.mpr t]
  ring

/-- A two-row determinant, with columns given as consecutive pairs. -/
def minor (a b x y : R) : R := a * y - b * x

variable {M₂ M₃ : (Block R)ˣ} {ε₂ c₂ c₂' ε₃ c₃ c₃' : R}

/-- Both Cramer identities. The second recovers the coboundary numerator. -/
theorem Adj.pair (h : Adj U X Y M ε c c') (k : Adj U X Y M₂ ε₂ c₂ c₂') :
    2 * minor c' c₂' (1 - ε) (1 - ε₂) =
      trace (Y * (U⁻¹).val) * minor c c₂ (1 - ε) (1 - ε₂) ∧
    2 * minor c c₂ c' c₂' =
      trace (X * (U⁻¹).val) * minor c c₂ (1 - ε) (1 - ε₂) := by
  constructor
  · unfold minor
    rw [mul_sub, ← mul_assoc, ← mul_assoc (2 : R) c₂', h.twice, k.twice]
    ring
  · unfold minor
    rw [mul_sub, mul_left_comm (2 : R) c, mul_left_comm (2 : R) c₂, h.twice, k.twice]
    ring

/-- Determinant of three columns of readings. -/
def volume (a b c x y z u v w : R) : R :=
  Matrix.det !![a, x, u; b, y, v; c, z, w]

/-- A common choice of the three intertwiner blocks forces this minor to vanish
after multiplication by two, even when the individual seed matrices differ. -/
theorem Adj.triple (h : Adj U X Y M ε c c') (k : Adj U X Y M₂ ε₂ c₂ c₂')
    (l : Adj U X Y M₃ ε₃ c₃ c₃') :
    2 * volume c c₂ c₃ c' c₂' c₃' (1 - ε) (1 - ε₂) (1 - ε₃) = 0 := by
  calc
    _ = volume c c₂ c₃ (2 * c') (2 * c₂') (2 * c₃')
          (1 - ε) (1 - ε₂) (1 - ε₃) := by
      simp [volume, Matrix.det_fin_three]
      ring
    _ = 0 := by
      rw [h.twice, k.twice, l.twice]
      simp [volume, Matrix.det_fin_three]
      ring

/-- The raw Kummer-coordinate test uses neither division nor a choice of gauge. -/
theorem kummer_obstruction [IsDomain R] (two : (2 : R) ≠ 0)
    {a b a' b' x y x₂ y₂ x₃ y₃ : R}
    (coeff : a * b' - b * a' ≠ 0)
    (rows : volume x x₂ x₃ y y₂ y₃ (1 - ε) (1 - ε₂) (1 - ε₃) ≠ 0)
    (h : Adj U X Y M ε (a*x + b*y) (a'*x + b'*y))
    (k : Adj U X Y M₂ ε₂ (a*x₂ + b*y₂) (a'*x₂ + b'*y₂))
    (l : Adj U X Y M₃ ε₃ (a*x₃ + b*y₃) (a'*x₃ + b'*y₃)) : False := by
  apply (mul_ne_zero two (mul_ne_zero coeff rows))
  refine Eq.trans ?_ (h.triple k l)
  apply congrArg (fun z : R => 2 * z)
  simp [volume, Matrix.det_fin_three]
  ring

end ReductiveReciprocity.JLHalfTrace
