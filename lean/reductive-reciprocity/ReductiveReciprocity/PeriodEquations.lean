import ReductiveReciprocity.PeriodTransport

/-!
# Direct calculation from the periods for V and its multiplier

This route bypasses the choice of a second basis for the twisted dual.
It uses the product rule, the period action on each of the two bases,
and the fact that the relevant operators fix the constant entries.
-/

set_option autoImplicit false
noncomputable section
open Matrix
namespace ReductiveReciprocity.Period
variable {K R n I : Type*} [Field K] [CommRing R] [Algebra K R]
variable [Fintype n] [DecidableEq n]

omit [DecidableEq n] in
theorem value_up_mul (v : R →ₗ[K] K) (A : Matrix n n K) (B : Matrix n n R) :
    (up R A * B).map v = A * B.map v := by
  ext i j
  simp only [map_apply, mul_apply, map_sum, up]
  exact Finset.sum_congr rfl fun k _ => by
    rw [← Algebra.smul_def, map_smul, smul_eq_mul]

omit [Fintype n] [DecidableEq n] in
theorem up_smul (R : Type*) [CommRing R] [Algebra K R] (a : K) (P : Matrix n n K) :
    up R (a • P) = algebraMap K R a • up R P := by
  ext i j
  simp [up]

omit [Fintype n] [DecidableEq n] in
theorem up_transpose (R : Type*) [CommRing R] [Algebra K R] (A : Matrix n n K) :
    up R Aᵀ = (up R A)ᵀ := transpose_map

omit [DecidableEq n] in
theorem up_mul (R : Type*) [CommRing R] [Algebra K R] (A B : Matrix n n K) :
    up R (A * B) = up R A * up R B := Matrix.map_mul

section Derivation
variable (δ : R →ₗ[K] R) (leib : ∀ a b, δ (a * b) = δ a * b + a * δ b)
include leib

omit [DecidableEq n] in
theorem deriv_mul (A B : Matrix n n R) :
    (A * B).map δ = A.map δ * B + A * B.map δ := by
  ext i j
  simp only [map_apply, mul_apply, map_sum, leib, Matrix.add_apply, Finset.sum_add_distrib]

/-- The line has zero monodromy. Its inverse period also has derivative zero. -/
theorem deriv_line {y t : R} (hy : y * t = 1) (dy : δ y = 0) : δ t = 0 := by
  have h1 := leib 1 1
  simp only [one_mul, mul_one] at h1
  have hz : δ 1 = 0 := by
    exact (add_left_cancel (h1.symm.trans (add_zero (δ 1)).symm))
  have h := leib y t
  rw [hy, hz, dy, zero_mul, zero_add] at h
  calc
    δ t = t * (y * δ t) := by rw [← mul_assoc, mul_comm t y, hy, one_mul]
    _ = 0 := by rw [← h, mul_zero]

omit [DecidableEq n] in
/-- Derive the skew equation before taking values. The derivative kills the
constant entries of C. No monodromy equation for the dual is required. -/
theorem deriv_coeff {P N : Matrix n n K} {Z : Matrix n n R} {y t : R}
    (hy : y * t = 1) (dy : δ y = 0) (dZ : Z.map δ = Z * up R N)
    (dc : ∀ i j, δ (coeff P Z t i j) = 0) :
    up R Nᵀ * coeff P Z t + coeff P Z t * up R N = 0 := by
  have dt := deriv_line δ leib hy dy
  have h1 : δ 1 = 0 := by
    have h := leib 1 1
    simp only [one_mul, mul_one] at h
    exact add_left_cancel (h.symm.trans (add_zero (δ 1)).symm)
  have dP : (up R P).map δ = 0 := by
    ext i j
    change δ (algebraMap K R (P i j)) = 0
    rw [← mul_one (algebraMap K R _), ← Algebra.smul_def, map_smul, h1, smul_zero]
  have dT : (t • Zᵀ).map δ = up R Nᵀ * (t • Zᵀ) := by
    rw [up_transpose, Matrix.mul_smul, ← transpose_mul, ← dZ, ← transpose_map]
    ext i j
    simp only [map_apply, smul_apply, smul_eq_mul, leib, dt, zero_mul, zero_add]
  have h : (coeff P Z t).map δ = 0 := Matrix.ext dc
  unfold coeff at *
  rw [deriv_mul δ leib, deriv_mul δ leib, dT, dP, dZ, Matrix.mul_zero, add_zero] at h
  simpa only [Matrix.mul_assoc] using h

omit [DecidableEq n] in
theorem skew_of_periods (v : R →ₗ[K] K) {P N : Matrix n n K} {Z : Matrix n n R} {y t : R}
    (hy : y * t = 1) (dy : δ y = 0) (dZ : Z.map δ = Z * up R N)
    (dc : ∀ i j, δ (coeff P Z t i j) = 0) :
    Nᵀ * gram v P Z t + gram v P Z t * N = 0 := by
  have h := deriv_coeff δ leib hy dy dZ dc
  have e := congrArg (fun A : Matrix n n R => A.map v) h
  have add (A B : Matrix n n R) : (A + B).map v = A.map v + B.map v :=
    Matrix.ext fun _ _ => map_add v _ _
  simpa only [add, value_up_mul, value_mul_up, Matrix.map_zero _ (map_zero v), gram] using e
end Derivation

section Line

/-- Read the scalar period and its inverse from a one-dimensional basis.
The line monodromy has already been identified with the zero matrix. -/
theorem line_basis (δ : R →ₗ[K] R) {Y T : Matrix (Fin 1) (Fin 1) R}
    (inv : Y * T = 1) (der : Y.map δ = Y * up R (0 : Matrix (Fin 1) (Fin 1) K)) :
    Y 0 0 * T 0 0 = 1 ∧ δ (Y 0 0) = 0 := by
  constructor
  · simpa [mul_apply] using congrFun₂ inv 0 0
  · simpa [mul_apply, up] using congrFun₂ der 0 0

/-- Reduce a one-dimensional Acts equation to the multiplier equation. -/
theorem line_acts (f : R →ₐ[K] R) {A B : Matrix (Fin 1) (Fin 1) K}
    {Y : Matrix (Fin 1) (Fin 1) R} (act : up R A * Y.map f = Y * up R B) :
    algebraMap K R (A 0 0) * f (Y 0 0) = Y 0 0 * algebraMap K R (B 0 0) := by
  simpa [mul_apply, up] using congrFun₂ act 0 0

end Line

section Weil

omit [Fintype n] [DecidableEq n] in
theorem act_up (f : R →ₐ[K] R) (A : Matrix n n K) :
    (up R A).map f = up R A := Matrix.ext fun _ _ => f.commutes _

omit [DecidableEq n] in
theorem act_coeff (f : R →ₐ[K] R) (P : Matrix n n K) (Z : Matrix n n R) (t : R) :
    (coeff P Z t).map f = coeff P (Z.map f) (f t) := by
  have mul (A B : Matrix n n R) :
      (A * B).map f = A.map f * B.map f := Matrix.map_mul (f := f.toRingHom)
  have sm : (t • Zᵀ).map f = f t • (Z.map f)ᵀ := by
    ext i j
    simp
  unfold coeff
  rw [mul, mul, sm, act_up]

/-- Character-line equation in inverse-period coordinates. -/
theorem line_scale (f : R →ₐ[K] R) {a m : K} {y t : R} (hy : y * t = 1)
    (line : algebraMap K R a * f y = y * algebraMap K R m) :
    t * algebraMap K R a = algebraMap K R m * f t := by
  calc
    _ = t * algebraMap K R a * (f y * f t) := by rw [← map_mul, hy, map_one, mul_one]
    _ = t * (algebraMap K R a * f y) * f t := by simp only [mul_assoc]
    _ = _ := by rw [line, ← mul_assoc t, mul_comm t y, hy, one_mul]

omit [DecidableEq n] in
/-- Matrix identity for a semilinear period action. The entrywise action
on C is still present, so this works for both smoothness and Weil lifts. -/
theorem act_sim (f : R →ₐ[K] R) {A P B : Matrix n n K} {Z : Matrix n n R}
    {a m : K} {y t : R} (hy : y * t = 1)
    (sim : Aᵀ * P * A = a • P)
    (basis : up R A * Z.map f = Z * up R B)
    (line : algebraMap K R a * f y = y * algebraMap K R m) :
    (up R B)ᵀ * coeff P Z t * up R B = algebraMap K R m • (coeff P Z t).map f := by
  have h := congrArg (up R) sim
  rw [up_mul, up_mul, up_transpose, up_smul] at h
  rw [act_coeff]
  calc
    _ = t • ((Z * up R B)ᵀ * up R P * (Z * up R B)) := by
      unfold coeff
      simp only [transpose_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_assoc]
    _ = t • ((Z.map f)ᵀ * ((up R A)ᵀ * up R P * up R A) * Z.map f) := by
      rw [← basis, transpose_mul]
      simp only [Matrix.mul_assoc]
    _ = _ := by
      rw [h, Matrix.mul_smul, Matrix.smul_mul, smul_smul, line_scale f hy line]
      unfold coeff
      rw [Matrix.smul_mul, Matrix.smul_mul, smul_smul]

/-- A smooth action on the two bases fixes C. -/
theorem fixed_of_smooth (f : R →ₐ[K] R) {A P : Matrix n n K} {Z : Matrix n n R}
    {a : K} {y t : R} (hy : y * t = 1) (sim : Aᵀ * P * A = a • P)
    (basis : up R A * Z.map f = Z) (line : algebraMap K R a * f y = y) :
    (coeff P Z t).map f = coeff P Z t := by
  have hu : up R (1 : Matrix n n K) = 1 :=
    Matrix.map_one _ (map_zero (algebraMap K R)) (map_one (algebraMap K R))
  have h := act_sim f (B := 1) (m := 1) hy sim
    (by rw [basis, hu, Matrix.mul_one]) (by rw [line, map_one, mul_one])
  simpa only [hu, transpose_one, Matrix.one_mul, Matrix.mul_one, map_one, one_smul] using h.symm

omit [DecidableEq n] in
theorem sim_of_periods (v : R →ₗ[K] K) (f : R →ₐ[K] R)
    {A P B : Matrix n n K} {Z : Matrix n n R} {a m : K} {y t : R}
    (hy : y * t = 1) (sim : Aᵀ * P * A = a • P)
    (basis : up R A * Z.map f = Z * up R B)
    (line : algebraMap K R a * f y = y * algebraMap K R m)
    (fix : ∀ i j, f (coeff P Z t i j) = coeff P Z t i j) :
    Bᵀ * gram v P Z t * B = m • gram v P Z t := by
  have h := act_sim f hy sim basis line
  rw [← up_transpose, show (coeff P Z t).map f = coeff P Z t from Matrix.ext fix] at h
  unfold gram
  rw [← value_up_mul, ← value_mul_up, h]
  ext i j
  simp only [map_apply, smul_apply, smul_eq_mul, ← Algebra.smul_def, map_smul]
end Weil

open Filter

/-- One lift of a Weil element, with the same operator on both periods.
The scalar a and matrix A represent the arithmetic action at the lift. -/
def Lift (constant : R → Prop) (P : Matrix n n K) (Z : Matrix n n R) (y : R)
    (B : Matrix n n K) (m : K) : Prop :=
  ∃ (f : R →ₐ[K] R) (A : Matrix n n K) (a : K),
    Aᵀ * P * A = a • P ∧ up R A * Z.map f = Z * up R B ∧
    algebraMap K R a * f y = y * algebraMap K R m ∧ ∀ x, constant x → f x = x

theorem sim_of_inverse {B A J : Matrix n n K} {m a : K}
    (hr : B * A = 1) (hm : m * a = 1) (h : Bᵀ * J * B = a • J) :
    Aᵀ * J * A = m • J := by
  have e : J = a • (Aᵀ * J * A) := by
    have k := congrArg (fun X => Aᵀ * X * A) h
    dsimp only at k
    rw [← Matrix.mul_assoc Aᵀ, ← Matrix.mul_assoc Aᵀ, ← transpose_mul, hr,
      transpose_one, Matrix.one_mul, Matrix.mul_assoc, hr, Matrix.mul_one,
      Matrix.mul_smul, Matrix.smul_mul] at k
    exact k
  exact ((congrArg (m • ·) e).trans (by rw [smul_smul, hm, one_smul])).symm

/-- Direct route from period equations. The common smooth neighbourhood
produces constant entries. The Weil lift may exist for w or for its inverse.
This input does not specify any property of the evaluated pairing. -/
theorem ofPeriods {G : Type*} [Inv I] (v : R →ₗ[K] K)
    (δ : R →ₗ[K] R) (leib : ∀ a b, δ (a * b) = δ a * b + a * δ b)
    (constant : R → Prop) (kill : ∀ x, constant x → δ x = 0)
    (extract : ∀ C : Unit → Matrix n n R, (∀ i a b, constant (C i a b)) →
      ∃ η, v η = 1 ∧ ∀ i, η • C i = η • up R ((C i).map v))
    (F : Filter G) (f : G → R →ₐ[K] R)
    (recognize : ∀ x, (∀ᶠ g in F, f g x = x) → constant x)
    {P Q : Matrix n n K} {Z Z' : Matrix n n R} {y t : R}
    {r : I → Matrix n n K} {μ : I → K} {N : Matrix n n K}
    (hP : Q * P = 1) (alt : Pᵀ = -P) (hZ : Z * Z' = 1) (hy : y * t = 1)
    (hr : ∀ w, r w⁻¹ * r w = 1) (hm : ∀ w, μ w * μ w⁻¹ = 1)
    (dy : δ y = 0) (dZ : Z.map δ = Z * up R N)
    (smooth : ∀ᶠ g in F, ∃ (A : Matrix n n K) (a : K),
      Aᵀ * P * A = a • P ∧ up R A * Z.map (f g) = Z ∧ algebraMap K R a * f g y = y)
    (lift : ∀ w, Lift constant P Z y (r w) (μ w) ∨
      Lift constant P Z y (r w⁻¹) (μ w⁻¹)) :
    Compatible (gram v P Z t) r μ N := by
  have hc (i j : n) : constant (coeff P Z t i j) := by
    apply recognize
    exact smooth.mono fun g hg => by
      obtain ⟨A, a, sim, basis, line⟩ := hg
      exact congrFun₂ (fixed_of_smooth (f g) hy sim basis line) i j
  obtain ⟨η, hη, he⟩ := extract (fun _ => coeff P Z t) (fun _ => hc)
  refine ⟨gram_perfect v hP hZ hy ⟨η, hη, he ()⟩, gram_transpose v alt Z t, ?_,
    skew_of_periods δ leib v hy dy dZ (fun i j => kill _ (hc i j))⟩
  have aux (u : I) (h : Lift constant P Z y (r u) (μ u)) :
      (r u)ᵀ * gram v P Z t * r u = μ u • gram v P Z t := by
    obtain ⟨g, A, a, sim, basis, line, fix⟩ := h
    exact sim_of_periods v g hy sim basis line (fun i j => fix _ (hc i j))
  intro w
  rcases lift w with l | l
  · exact aux w l
  · exact sim_of_inverse (hr w) (hm w) (aux w⁻¹ l)

end ReductiveReciprocity.Period
