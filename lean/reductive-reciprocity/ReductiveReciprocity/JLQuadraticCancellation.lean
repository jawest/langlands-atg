import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-!
# Quadratic cancellation behind the two-weight replacement

The noncommutative algebra of `research/reductive-reciprocity/INNER-SPEH-TWO-WEIGHTS.md`.
Work with `2 × 2` matrices over a commutative ring `A` with `27 = 0`, for example
`ZMod 27`. The adjoint action is `ρ(g) M = R(g) M R(g)⁻¹` for a monoid hom
`R : G →* GL₂(A)`.

Hypotheses. This file takes them as given and does not derive them from Galois
representations.
* The exact twisted product laws are stated in divided form:
  `D_d(gh) - D_d(g) - ρ(g) D_d(h) = t_d D_d(g) ρ(g) D_d(h)`, with `t_2 = 3` and
  `t_3 = 9`.
* The determinant identities are `tr D_d = -t_d det D_d`.
* The residual derivatives are opposite modulo three. This is witnessed by an
  explicit divided variable: `D_3 = -D_2 + 3 E`.

Then `B = D_3 - 3 D_2` has zero additive defect and zero trace.

Change of basis. For `C = 1 + t X` with an explicit inverse `C⁻¹`, the new
difference is defined integrally, without dividing by `t`, as
`D^new = C⁻¹ (D + X' - X + t D X')` with `X' = ρ(g) X`. It satisfies
`(1 + t X)(1 + t D^new) = (1 + t D)(1 + t X')` exactly. At `t = 3` and `t = 9`, with
`27 = 0`, we have `D^new = L + 3 Q + 9 K` and `D^new = L + 9 Q` respectively, where
`L = D + X' - X` and `Q = X² - X D + D X' - X X'`. Suppose the `X` pair and the `D`
pair both reduce to opposites. Then the quadratic errors cancel in `B` and
`B^new = B + (ρ(g) Y - Y)` with the integral matrix `Y = X_3 - 3 X_2`.
-/

namespace ReductiveReciprocity.JLQuadratic

open Matrix

variable {A : Type*} [CommRing A]

/-- `2 × 2` matrices. -/
abbrev Mat (A : Type*) [CommRing A] := Matrix (Fin 2) (Fin 2) A

/-- Conjugation by a unit: the adjoint action. -/
def conj (u : (Mat A)ˣ) (M : Mat A) : Mat A := (u : Mat A) * M * ((u⁻¹ : (Mat A)ˣ) : Mat A)

section conj

variable (u v : (Mat A)ˣ) (M N : Mat A)

theorem conj_add : conj u (M + N) = conj u M + conj u N := by
  simp only [conj, mul_add, add_mul]

theorem conj_sub : conj u (M - N) = conj u M - conj u N := by
  simp only [conj, mul_sub, sub_mul]

theorem conj_neg : conj u (-M) = -conj u M := by
  simp only [conj, mul_neg, neg_mul]

theorem conj_nsmul (n : ℕ) : conj u (n • M) = n • conj u M := by
  simp only [conj, mul_smul_comm, smul_mul_assoc]

theorem conj_mul : conj u (M * N) = conj u M * conj u N := by
  simp only [conj]
  rw [show (u : Mat A) * M * ((u⁻¹ : (Mat A)ˣ) : Mat A) * ((u : Mat A) * N *
      ((u⁻¹ : (Mat A)ˣ) : Mat A)) = (u : Mat A) * M * (((u⁻¹ : (Mat A)ˣ) : Mat A) *
      (u : Mat A)) * N * ((u⁻¹ : (Mat A)ˣ) : Mat A) by noncomm_ring, Units.inv_mul, mul_one,
    mul_assoc (u : Mat A) M N]

theorem conj_one_unit : conj 1 M = M := by
  simp [conj]

theorem conj_mul_unit : conj (u * v) M = conj u (conj v M) := by
  simp only [conj, Units.val_mul, mul_inv_rev]
  noncomm_ring

theorem trace_conj : trace (conj u M) = trace M := by
  rw [conj, trace_mul_comm, ← mul_assoc, Units.inv_mul, one_mul]

end conj

/-- With `27 = 0`, every matrix is killed by `27`. -/
theorem nsmul_27 (h27 : (27 : A) = 0) (M : Mat A) : (27 : ℕ) • M = 0 := by
  rw [← Nat.cast_smul_eq_nsmul A, Nat.cast_ofNat, h27, zero_smul]

variable {G : Type*} [Monoid G]

/-- The additive defect `D(gh) - D(g) - ρ(g) D(h)`. -/
def defect (R : G →* (Mat A)ˣ) (D : G → Mat A) (g h : G) : Mat A :=
  D (g * h) - D g - conj (R g) (D h)

/-- The exact twisted product law and the determinant identity at level `t`,
already divided by `t`. -/
structure TwistedLaw (R : G →* (Mat A)ˣ) (t : ℕ) (D : G → Mat A) : Prop where
  prod : ∀ g h, defect R D g h = t • (D g * conj (R g) (D h))
  det : ∀ g, trace (D g) = -((t : A) * det (D g))

/-- The combination `B = D_3 - 3 D_2`. -/
def comb (D₂ D₃ : G → Mat A) (g : G) : Mat A := D₃ g - 3 • D₂ g

theorem defect_comb (R : G →* (Mat A)ˣ) (D₂ D₃ : G → Mat A) (g h : G) :
    defect R (comb D₂ D₃) g h = defect R D₃ g h - 3 • defect R D₂ g h := by
  simp only [defect, comb, conj_sub, conj_nsmul, smul_sub]
  abel

variable {R : G →* (Mat A)ˣ} {D₂ D₃ E : G → Mat A}

/-- **Zero additive defect.** With opposite residuals the two quadratic defects
`9 D_3 D_3'` and `9 D_2 D_2'` agree modulo `27`. -/
theorem defect_comb_eq_zero (h27 : (27 : A) = 0) (h₂ : TwistedLaw R 3 D₂)
    (h₃ : TwistedLaw R 9 D₃) (hE : ∀ g, D₃ g = -D₂ g + 3 • E g) (g h : G) :
    defect R (comb D₂ D₃) g h = 0 := by
  rw [defect_comb, h₂.prod, h₃.prod, hE g, hE h, conj_add, conj_neg, conj_nsmul]
  have key : ∀ a b e f : Mat A, 9 • ((-a + 3 • e) * (-b + 3 • f)) - 3 • 3 • (a * b) =
      (27 : ℕ) • (-(a * f) - e * b + 3 • (e * f)) := by
    intros; noncomm_ring
  rw [key, nsmul_27 h27]

/-- **Zero trace.** `tr B = 9 (det D_2 - det D_3) = 0` modulo `27`. -/
theorem trace_comb_eq_zero (h27 : (27 : A) = 0) (h₂ : TwistedLaw R 3 D₂)
    (h₃ : TwistedLaw R 9 D₃) (hE : ∀ g, D₃ g = -D₂ g + 3 • E g) (g : G) :
    trace (comb D₂ D₃ g) = 0 := by
  have t2 := h₂.det g
  have t3 := h₃.det g
  rw [comb, trace_sub, trace_smul, t2, t3, hE g]
  simp only [det_fin_two, Matrix.add_apply, Matrix.neg_apply, Matrix.smul_apply]
  simp only [nsmul_eq_mul, Nat.cast_ofNat]
  linear_combination ((D₂ g 0 0 * E g 1 1 + E g 0 0 * D₂ g 1 1 - D₂ g 0 1 * E g 1 0 -
    E g 0 1 * D₂ g 1 0) - 3 * (E g 0 0 * E g 1 1 - E g 0 1 * E g 1 0)) * h27

/-! ## Change of basis -/

/-- Explicit inverse of `1 + 3X` when `27 = 0`. -/
def inv3 (X : Mat A) : Mat A := 1 - 3 • X + 9 • (X * X)

/-- Explicit inverse of `1 + 9X` when `27 = 0`. -/
def inv9 (X : Mat A) : Mat A := 1 - 9 • X

theorem inv3_spec (h27 : (27 : A) = 0) (X : Mat A) :
    (1 + 3 • X) * inv3 X = 1 ∧ inv3 X * (1 + 3 • X) = 1 := by
  have e1 : (1 + 3 • X) * inv3 X = 1 + (27 : ℕ) • (X * X * X) := by simp only [inv3]; noncomm_ring
  have e2 : inv3 X * (1 + 3 • X) = 1 + (27 : ℕ) • (X * X * X) := by simp only [inv3]; noncomm_ring
  rw [e1, e2, nsmul_27 h27, add_zero]
  exact ⟨rfl, rfl⟩

theorem inv9_spec (h27 : (27 : A) = 0) (X : Mat A) :
    (1 + 9 • X) * inv9 X = 1 ∧ inv9 X * (1 + 9 • X) = 1 := by
  have e1 : (1 + 9 • X) * inv9 X = 1 - 3 • (27 : ℕ) • (X * X) := by simp only [inv9]; noncomm_ring
  have e2 : inv9 X * (1 + 9 • X) = 1 - 3 • (27 : ℕ) • (X * X) := by simp only [inv9]; noncomm_ring
  rw [e1, e2, nsmul_27 h27, smul_zero, sub_zero]
  exact ⟨rfl, rfl⟩

variable (R)

/-- The difference after changing basis by `1 + tX`, defined integrally:
`D^new = C⁻¹ (D + X' - X + t D X')`, with `C⁻¹` supplied. -/
def newD (Cinv : Mat A) (t : ℕ) (X : Mat A) (D : G → Mat A) (g : G) : Mat A :=
  Cinv * (D g + conj (R g) X - X + t • (D g * conj (R g) X))

variable {R}

/-- `D^new` is the transformed difference:
`(1 + tX)(1 + t D^new) = (1 + t D)(1 + t X')`. -/
theorem newD_spec {Cinv : Mat A} {t : ℕ} {X : Mat A} (hC : (1 + t • X) * Cinv = 1)
    (D : G → Mat A) (g : G) :
    (1 + t • X) * (1 + t • newD R Cinv t X D g) =
      (1 + t • D g) * (1 + t • conj (R g) X) := by
  have : (1 + t • X) * (t • newD R Cinv t X D g) =
      t • (D g + conj (R g) X - X + t • (D g * conj (R g) X)) := by
    rw [newD, mul_smul_comm, ← mul_assoc, hC, one_mul]
  rw [mul_add, mul_one, this]
  simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_add,
    smul_sub]
  abel

/-- Equivalently `1 + t D^new = (1 + tX)⁻¹ (1 + t D)(1 + t X')`. -/
theorem newD_spec' {Cinv : Mat A} {t : ℕ} {X : Mat A} (hC : (1 + t • X) * Cinv = 1)
    (hC' : Cinv * (1 + t • X) = 1) (D : G → Mat A) (g : G) :
    1 + t • newD R Cinv t X D g = Cinv * ((1 + t • D g) * (1 + t • conj (R g) X)) := by
  rw [← newD_spec hC, ← mul_assoc, hC', one_mul]

/-- The linear part `L = D + X' - X`. -/
def linPart (X D X' : Mat A) : Mat A := D + X' - X

/-- The quadratic error `Q = X² - X D + D X' - X X'`. -/
def quadPart (X D X' : Mat A) : Mat A := X * X - X * D + D * X' - X * X'

/-- The cubic remainder at `t = 3`, which is multiplied by `9`. -/
def cubicPart (X D X' : Mat A) : Mat A := X * X * (D + X' - X) - X * D * X'

/-- **Expansion at `t = 3`.** `D^new = L + 3 Q + 9 K` exactly when `27 = 0`. -/
theorem newD_three (h27 : (27 : A) = 0) (X : Mat A) (D : G → Mat A) (g : G) :
    newD R (inv3 X) 3 X D g =
      linPart X (D g) (conj (R g) X) + 3 • quadPart X (D g) (conj (R g) X) +
        9 • cubicPart X (D g) (conj (R g) X) := by
  have : newD R (inv3 X) 3 X D g =
      linPart X (D g) (conj (R g) X) + 3 • quadPart X (D g) (conj (R g) X) +
        9 • cubicPart X (D g) (conj (R g) X) +
          (27 : ℕ) • (X * X * D g * conj (R g) X) := by
    simp only [newD, inv3, linPart, quadPart, cubicPart]
    noncomm_ring
  rw [this, nsmul_27 h27, add_zero]

/-- **Expansion at `t = 9`.** `D^new = L + 9 Q` exactly when `27 = 0`. -/
theorem newD_nine (h27 : (27 : A) = 0) (X : Mat A) (D : G → Mat A) (g : G) :
    newD R (inv9 X) 9 X D g =
      linPart X (D g) (conj (R g) X) + 9 • quadPart X (D g) (conj (R g) X) := by
  have : newD R (inv9 X) 9 X D g =
      linPart X (D g) (conj (R g) X) + 9 • quadPart X (D g) (conj (R g) X) -
        3 • (27 : ℕ) • (X * D g * conj (R g) X) := by
    simp only [newD, inv9, linPart, quadPart]
    noncomm_ring
  rw [this, nsmul_27 h27, smul_zero, sub_zero]

/-- The quadratic errors of opposite pairs agree modulo `3`, so `9 Q` cancels. -/
theorem quad_cancel (h27 : (27 : A) = 0) (X D X' W E W' : Mat A) :
    9 • quadPart (-X + 3 • W) (-D + 3 • E) (-X' + 3 • W') = 9 • quadPart X D X' := by
  have : 9 • quadPart (-X + 3 • W) (-D + 3 • E) (-X' + 3 • W') = 9 • quadPart X D X' +
      (27 : ℕ) • (-(X * W) - W * X + X * E + W * D - D * W' - E * X' + X * W' + W * X' +
        3 • (W * W - W * E + E * W' - W * W')) := by
    simp only [quadPart]
    noncomm_ring
  rw [this, nsmul_27 h27, add_zero]

variable (R)

/-- The transformed combination `B^new = D_3^new - 3 D_2^new`. -/
def newComb (X₂ X₃ : Mat A) (D₂ D₃ : G → Mat A) (g : G) : Mat A :=
  newD R (inv9 X₃) 9 X₃ D₃ g - 3 • newD R (inv3 X₂) 3 X₂ D₂ g

/-- The coboundary `ρ(g) Y - Y`. -/
def cobound (Y : Mat A) (g : G) : Mat A := conj (R g) Y - Y

variable {R}

/-- **Change of basis.** If both the `X` pair and the `D` pair reduce to opposites,
the quadratic errors cancel and `B^new = B + (ρ(g) Y - Y)`, with `Y = X_3 - 3 X_2`.
This is pointwise in `g` and uses no product law. -/
theorem newComb_eq (h27 : (27 : A) = 0) {X₂ X₃ W : Mat A} (hX : X₃ = -X₂ + 3 • W)
    {g : G} {e : Mat A} (hD : D₃ g = -D₂ g + 3 • e) :
    newComb R X₂ X₃ D₂ D₃ g = comb D₂ D₃ g + cobound R (X₃ - 3 • X₂) g := by
  have hX' : conj (R g) X₃ = -conj (R g) X₂ + 3 • conj (R g) W := by
    rw [hX, conj_add, conj_neg, conj_nsmul]
  have hq : 9 • quadPart X₃ (D₃ g) (conj (R g) X₃) = 9 • quadPart X₂ (D₂ g) (conj (R g) X₂) := by
    rw [hX', hD, hX]
    exact quad_cancel h27 _ _ _ _ _ _
  rw [newComb, newD_nine h27, newD_three h27, hq]
  have h81 : (3 : ℕ) • (9 : ℕ) • cubicPart X₂ (D₂ g) (conj (R g) X₂) = 0 := by
    rw [smul_smul, show 3 * 9 = 27 by norm_num, nsmul_27 h27]
  simp only [comb, cobound, linPart, conj_sub, conj_nsmul, smul_add, h81]
  rw [smul_smul, show (3 : ℕ) * 3 = 9 by norm_num]
  abel

/-! ## The coboundary is harmless -/

theorem defect_cobound (Y : Mat A) (g h : G) : defect R (cobound R Y) g h = 0 := by
  simp only [defect, cobound, map_mul, conj_mul_unit, conj_sub]
  abel

theorem trace_cobound (Y : Mat A) (g : G) : trace (cobound R Y g) = 0 := by
  rw [cobound, trace_sub, trace_conj, sub_self]

/-- **The transformed combination is a trace-free adjoint cocycle** modulo `27`:
zero additive defect and zero trace. -/
theorem newComb_cocycle (h27 : (27 : A) = 0) (h₂ : TwistedLaw R 3 D₂) (h₃ : TwistedLaw R 9 D₃)
    (hE : ∀ g, D₃ g = -D₂ g + 3 • E g) {X₂ X₃ W : Mat A} (hX : X₃ = -X₂ + 3 • W) :
    (∀ g h, defect R (newComb R X₂ X₃ D₂ D₃) g h = 0) ∧
      ∀ g, trace (newComb R X₂ X₃ D₂ D₃ g) = 0 := by
  have hB : newComb R X₂ X₃ D₂ D₃ = fun g => comb D₂ D₃ g + cobound R (X₃ - 3 • X₂) g :=
    funext fun g => newComb_eq h27 hX (hE g)
  refine ⟨fun g h => ?_, fun g => ?_⟩
  · have hsplit : defect R (newComb R X₂ X₃ D₂ D₃) g h =
        defect R (comb D₂ D₃) g h + defect R (cobound R (X₃ - 3 • X₂)) g h := by
      rw [hB]; simp only [defect, conj_add]; abel
    rw [hsplit, defect_comb_eq_zero h27 h₂ h₃ hE, defect_cobound, add_zero]
  · rw [hB, trace_add, trace_comb_eq_zero h27 h₂ h₃ hE, trace_cobound, add_zero]

end ReductiveReciprocity.JLQuadratic
