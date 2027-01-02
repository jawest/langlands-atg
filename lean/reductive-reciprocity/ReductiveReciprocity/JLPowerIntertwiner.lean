import Mathlib.Data.Matrix.Basic
import Mathlib.Algebra.Field.Basic

/-! Power comparison on fixed lattices. Eigenbases are needed only
over the splitting field. The intertwiner itself never changes. -/

namespace ReductiveReciprocity.JLPowerIntertwiner

open Matrix

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
  {K : Type*} [Field K] {a b : ι → K} {N : ℕ}

/-- Cross-spectrum separation suffices, even with repeated eigenvalues. -/
theorem diagonal_intertwiner (Q : Matrix ι ι K)
    (sep : ∀ i j, a j ^ N = b i ^ N → a j = b i)
    (h : Q * diagonal a ^ N = diagonal b ^ N * Q) :
    Q * diagonal a = diagonal b * Q := by
  rw [diagonal_pow, diagonal_pow] at h
  ext i j
  have e := congrArg (fun M : Matrix ι ι K => M i j) h
  simp only [mul_diagonal, diagonal_mul, Pi.pow_apply] at e
  rw [mul_diagonal, diagonal_mul, mul_comm (b i)]
  by_cases hz : Q i j = 0
  · rw [hz, zero_mul, zero_mul]
  rw [mul_comm (b i ^ N)] at e
  rw [sep i j (mul_left_cancel₀ hz e)]

/-- U has right eigenvectors as columns and V has left eigenvectors
as rows. Express both sides of the equation in those bases. -/
theorem transport {A B : Matrix ι ι K} (Q : Matrix ι ι K)
    (U V : (Matrix ι ι K)ˣ)
    (ha : A * U.val = U.val * diagonal a) (hb : V.val * B = diagonal b * V.val)
    (n : ℕ) :
    Q * A ^ n = B ^ n * Q ↔
      (V.val * Q * U.val) * diagonal a ^ n = diagonal b ^ n * (V.val * Q * U.val) := by
  have l := (show SemiconjBy (U.val : Matrix ι ι K) (diagonal a) A from ha.symm).pow_right n
  have r := (show SemiconjBy (V.val : Matrix ι ι K) B (diagonal b) from hb).pow_right n
  rw [← U.mul_left_inj, ← V.mul_right_inj]
  simp only [mul_assoc]
  rw [← l.eq, ← mul_assoc (V.val : Matrix ι ι K) (B ^ n), r.eq]
  simp only [mul_assoc]

/-- A fixed intertwiner of the powers also intertwines the originals. -/
theorem of_power {A B Q : Matrix ι ι K}
    (U V : (Matrix ι ι K)ˣ)
    (ha : A * U.val = U.val * diagonal a) (hb : V.val * B = diagonal b * V.val)
    (sep : ∀ i j, a j ^ N = b i ^ N → a j = b i)
    (h : Q * A ^ N = B ^ N * Q) : Q * A = B * Q := by
  have d := diagonal_intertwiner _ sep ((transport Q U V ha hb N).mp h)
  simpa only [pow_one] using (transport Q U V ha hb 1).mpr (by simpa only [pow_one] using d)

/-- Apply in lattice bases over R via any embedding into the splitting
field. In particular an integral isomorphism Q keeps its original inverse. -/
theorem of_power_map {R : Type*} [CommRing R] (f : R →+* K) (hf : Function.Injective f)
    {A B Q : Matrix ι ι R} (U V : (Matrix ι ι K)ˣ)
    (ha : f.mapMatrix A * U.val = U.val * diagonal a)
    (hb : V.val * f.mapMatrix B = diagonal b * V.val)
    (sep : ∀ i j, a j ^ N = b i ^ N → a j = b i)
    (h : Q * A ^ N = B ^ N * Q) : Q * A = B * Q := by
  have h' := congrArg (f.mapMatrix (m := ι)) h
  simp only [map_mul, map_pow] at h'
  have e := of_power U V ha hb sep h'
  rw [← map_mul, ← map_mul] at e
  ext i j
  exact hf (congrArg (fun M : Matrix ι ι K => M i j) e)

/-- The literal same lattice conjugator, in similarity notation. -/
theorem conjugator {R : Type*} [CommRing R] (f : R →+* K) (hf : Function.Injective f)
    {A B : Matrix ι ι R} (Q : (Matrix ι ι R)ˣ) (U V : (Matrix ι ι K)ˣ)
    (ha : f.mapMatrix A * U.val = U.val * diagonal a)
    (hb : V.val * f.mapMatrix B = diagonal b * V.val)
    (sep : ∀ i j, a j ^ N = b i ^ N → a j = b i)
    (h : Q.val * A ^ N * (Q⁻¹).val = B ^ N) :
    Q.val * A * (Q⁻¹).val = B := by
  have e := congrArg (fun M : Matrix ι ι R => M * Q.val) h
  change Q.val * A ^ N * (Q⁻¹).val * Q.val = B ^ N * Q.val at e
  rw [mul_assoc, Q.inv_mul, mul_one] at e
  rw [of_power_map f hf U V ha hb sep e, mul_assoc, Q.mul_inv, mul_one]

end ReductiveReciprocity.JLPowerIntertwiner
