import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.Ring

/-! Nilpotent readings for the two-sided comparison of four-slot extensions.
The determinant and mixed trace identities work in every characteristic.
Only the scalar middle-arrow calculation uses characteristic zero. -/

namespace ReductiveReciprocity.JLNilpotentReading

open Matrix

abbrev Plane (K : Type*) := Matrix (Fin 2) (Fin 2) K

variable {K : Type*} [Field K] {T F G : Plane K} {u b d : K}

theorem det_zero (ht : T ^ 2 = 0) : T.det = 0 := by
  apply sq_eq_zero_iff.mp
  rw [sq, ← det_mul, ← sq, ht, Matrix.det_zero]
  infer_instance

theorem trace_zero (ht : T ^ 2 = 0) : T.trace = 0 := by
  have h : T.trace ^ 2 = (T ^ 2).trace + 2 * T.det := by
    simp only [sq, trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two, det_fin_two]
    ring
  rw [ht, Matrix.trace_zero, det_zero ht, mul_zero, add_zero] at h
  exact sq_eq_zero_iff.mp h

theorem det_unipotent (ht : T ^ 2 = 0) (a : K) : (1 + a • T).det = 1 := by
  calc
    _ = 1 + a * T.trace + a ^ 2 * T.det := by
      simp [det_fin_two, trace_fin_two, Matrix.one_apply]
      ring
    _ = 1 := by rw [trace_zero ht, det_zero ht]; ring

theorem det_transform (ht : T ^ 2 = 0)
    (h : G = u • ((1 + b • T) * F * (1 + d • T))) :
    G.det = u ^ 2 * F.det := by
  rw [h, det_smul, det_mul, det_mul, det_unipotent ht, det_unipotent ht]
  simp

theorem trace_transform (ht : T ^ 2 = 0)
    (h : G = u • ((1 + b • T) * F * (1 + d • T))) :
    (T * G).trace = u * (T * F).trace := by
  have hl : T * (1 + b • T) = T := by
    rw [mul_add, mul_one, Matrix.mul_smul, ← sq, ht, smul_zero, add_zero]
  have hr : (1 + d • T) * T = T := by
    rw [add_mul, one_mul, Matrix.smul_mul, ← sq, ht, smul_zero, add_zero]
  rw [h, Matrix.mul_smul, trace_smul, ← mul_assoc, ← mul_assoc, hl,
    trace_mul_cycle, hr, smul_eq_mul]

/-- Eliminate the scale, with no nonvanishing conditions on either reading. -/
theorem eliminated (ht : T ^ 2 = 0)
    (h : G = u • ((1 + b • T) * F * (1 + d • T))) :
    F.det * (T * G).trace ^ 2 = G.det * (T * F).trace ^ 2 := by
  rw [det_transform ht h, trace_transform ht h]
  ring

/-- An element of the invertible nilpotent centralizer when the scale is nonzero. -/
def gauge (T : Plane K) (a b : K) : Plane K := a • (1 + b • T)

variable {a c : K}

theorem mixed_intertwine (ht : T ^ 2 = 0)
    (h : gauge T a b * F = G * gauge T c d) :
    a * (T * F).trace = c * (T * G).trace := by
  have h' := congrArg (fun M => (T * M).trace) h
  have hl : T * gauge T a b = a • T := by
    rw [gauge, Matrix.mul_smul, mul_add, mul_one, Matrix.mul_smul,
      ← sq, ht, smul_zero, add_zero]
  have hr : gauge T c d * T = c • T := by
    rw [gauge, Matrix.smul_mul, add_mul, one_mul, Matrix.smul_mul,
      ← sq, ht, smul_zero, add_zero]
  change (T * (gauge T a b * F)).trace = (T * (G * gauge T c d)).trace at h'
  rw [← mul_assoc, hl, trace_mul_cycle', ← mul_assoc, hr,
    Matrix.smul_mul, Matrix.smul_mul, trace_smul, trace_smul, smul_eq_mul, smul_eq_mul] at h'
  exact h'

/-- Fall back to ordinary trace on the zero locus of the mixed reading.
This also accommodates a scalar top arrow. -/
noncomputable def read (T F : Plane K) : K := by
  classical
  exact if (T * F).trace = 0 then F.trace else (T * F).trace

theorem read_intertwine (ht : T ^ 2 = 0) (ha : a ≠ 0) (hc : c ≠ 0)
    (h : gauge T a b * F = G * gauge T c d) :
    a * read T F = c * read T G := by
  have hm := mixed_intertwine ht h
  have iff0 : (T * F).trace = 0 ↔ (T * G).trace = 0 := by
    simpa [ha, hc] using (show a * (T * F).trace = 0 ↔ c * (T * G).trace = 0 by rw [hm])
  by_cases hz : (T * F).trace = 0
  · have hz' := iff0.mp hz
    rw [read, if_pos hz, read, if_pos hz']
    have he := congrArg Matrix.trace h
    rw [trace_mul_comm G] at he
    simpa [gauge, Matrix.smul_mul, add_mul, trace_add, trace_smul, hz, hz'] using he
  · simp only [read, if_neg hz, if_neg (mt iff0.mpr hz)]
    exact hm

theorem read_scalar (ht : T ^ 2 = 0) (x : K) :
    read T (x • (1 : Plane K)) = 2 * x := by
  simp [read, Matrix.mul_smul, trace_smul, trace_zero ht, trace_one, mul_comm]

/-- Four arrows in slot order X : 0 → 2, Y : 1 → 3, B : 1 → 2, Z : 0 → 3.
All readings may vanish. The diagonal scales alone must be nonzero. -/
theorem four_arrow {X X' Y Y' B B' Z Z' : Plane K}
    {a₀ a₁ a₂ a₃ b₀ b₁ b₂ b₃ : K}
    (ht : T ^ 2 = 0) (h₀ : a₀ ≠ 0) (h₁ : a₁ ≠ 0) (h₂ : a₂ ≠ 0) (h₃ : a₃ ≠ 0)
    (hx : gauge T a₂ b₂ * X = X' * gauge T a₀ b₀)
    (hy : gauge T a₃ b₃ * Y = Y' * gauge T a₁ b₁)
    (hb : gauge T a₂ b₂ * B = B' * gauge T a₁ b₁)
    (hz : gauge T a₃ b₃ * Z = Z' * gauge T a₀ b₀) :
    read T X' * read T Y' * read T B * read T Z =
      read T X * read T Y * read T B' * read T Z' := by
  apply mul_left_cancel₀ (mul_ne_zero h₀ h₁)
  calc
    _ = (a₀ * read T X') * (a₁ * read T Y') * read T B * read T Z := by ring
    _ = read T X * read T Y * (a₂ * read T B) * (a₃ * read T Z) := by
      rw [← read_intertwine ht h₂ h₀ hx, ← read_intertwine ht h₃ h₁ hy]
      ring
    _ = _ := by
      rw [read_intertwine ht h₂ h₁ hb, read_intertwine ht h₃ h₀ hz]
      ring

/-- The cross-ratio constraint for a scalar middle arrow. This form only
requires proportionality of readings at the chosen element. -/
theorem middle_scale [CharZero K] {X X' Y Y' Z Z' : Plane K}
    {a₀ a₁ a₂ a₃ b₀ b₁ b₂ b₃ B B' x y z : K}
    (ht : T ^ 2 = 0) (h₀ : a₀ ≠ 0) (h₁ : a₁ ≠ 0) (h₂ : a₂ ≠ 0) (h₃ : a₃ ≠ 0)
    (hx : gauge T a₂ b₂ * X = X' * gauge T a₀ b₀)
    (hy : gauge T a₃ b₃ * Y = Y' * gauge T a₁ b₁)
    (hb : gauge T a₂ b₂ * (B • (1 : Plane K)) = (B' • (1 : Plane K)) * gauge T a₁ b₁)
    (hz : gauge T a₃ b₃ * Z = Z' * gauge T a₀ b₀)
    (rx : read T X' = x * read T X) (ry : read T Y' = y * read T Y)
    (rz : read T Z' = z * read T Z)
    (hne : read T X * read T Y * read T Z ≠ 0) : x * y * B = z * B' := by
  have h := four_arrow ht h₀ h₁ h₂ h₃ hx hy hb hz
  rw [read_scalar ht, read_scalar ht, rx, ry, rz] at h
  apply mul_left_cancel₀ (mul_ne_zero (two_ne_zero : (2 : K) ≠ 0) hne)
  calc
    _ = (x * read T X) * (y * read T Y) * (2 * B) * read T Z := by ring
    _ = _ := by rw [h]; ring

end ReductiveReciprocity.JLNilpotentReading
