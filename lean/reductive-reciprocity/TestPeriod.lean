import ReductiveReciprocity.PeriodEquations
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Roots

/-!
A polynomial model for testing the equations, with two equal summands.
This is a regression for the algebra, not a construction of B_st.
-/
set_option autoImplicit false
noncomputable section
open Matrix Polynomial Filter
namespace ReductiveReciprocity.Period.Tests

variable {K : Type*} [Field K]

abbrev Mat (k : Type*) := Matrix (Fin 4) (Fin 4) k

def blocks (a b : K) : Mat K :=
  !![0, a, 0, 0; -a, 0, 0, 0; 0, 0, 0, b; 0, 0, -b, 0]

def mono (K : Type*) [Field K] : Mat K :=
  !![0, 1, 0, 0; 0, 0, 0, 0; 0, 0, 0, 1; 0, 0, 0, 0]

def rho (w : Kˣ) : Mat K :=
  !![↑w, 0, 0, 0; 0, 1, 0, 0; 0, 0, ↑w, 0; 0, 0, 0, 1]

def unip {A : Type*} [CommRing A] (x : A) : Mat A :=
  !![1, x, 0, 0; 0, 1, 0, 0; 0, 0, 1, x; 0, 0, 0, 1]

def ev (K : Type*) [Field K] : K[X] →ₗ[K] K := (aeval (0 : K)).toLinearMap

def shift (s : K) : K[X] →ₐ[K] K[X] := aeval (X + C s)

def constant (p : K[X]) : Prop := p = C (ev K p)

theorem recognize [Infinite K] (p : K[X]) (h : ∀ᶠ s in ⊤, shift s p = p) : constant p := by
  apply Polynomial.funext
  intro s
  have e := congrArg (Polynomial.eval 0) (eventually_top.mp h s)
  change eval 0 (p.comp (X + C s)) = eval 0 p at e
  rw [eval_comp, eval_add, eval_X, eval_C, zero_add] at e
  rw [eval_C, e]
  simp [ev]

theorem extract (A : Unit → Mat K[X]) (h : ∀ i a b, constant (A i a b)) :
    ∃ η, ev K η = 1 ∧ ∀ i, η • A i = η • up K[X] ((A i).map (ev K)) := by
  refine ⟨1, by simp [ev], fun i => ?_⟩
  rw [one_smul, one_smul]
  exact Matrix.ext (h i)

theorem repeated (w : Kˣ) (a b c d : K) :
    rho w *ᵥ ![a,b,c,d] = ![↑w * a,b,↑w * c,d] ∧
    mono K *ᵥ ![a,b,c,d] = ![b,0,d,0] := by
  constructor <;> ext i <;> fin_cases i <;>
    simp [mulVec, dotProduct, Fin.sum_univ_four, rho, mono]

theorem monodromy (w : Kˣ) :
    mono K ≠ 0 ∧ mono K * mono K = 0 ∧ rho w * mono K = (w : K) • (mono K * rho w) := by
  refine ⟨fun h => ?_, ?_, ?_⟩
  · simpa [mono] using congrFun₂ h 0 1
  all_goals
    ext i j
    fin_cases i <;> fin_cases j <;> simp [mono, rho, mul_apply, Fin.sum_univ_four]

theorem rho_inv (w : Kˣ) : rho w⁻¹ * rho w = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rho, mul_apply, Fin.sum_univ_four, Matrix.one_apply]

theorem rho_sim (a b : K) (w : Kˣ) :
    (rho w)ᵀ * blocks a b * rho w = (w : K) • blocks a b := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rho, blocks, mul_apply, Fin.sum_univ_four, mul_comm]

theorem block_alt (a b : K) : (blocks a b)ᵀ = -blocks a b := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [blocks]

theorem block_inv (a b : K) (ha : a * a = 1) (hb : b * b = 1) :
    (-blocks a b) * blocks a b = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blocks, mul_apply, Fin.sum_univ_four, ha, hb, Matrix.one_apply]

theorem unip_inv (x : K[X]) : unip x * unip (-x) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [unip, mul_apply, Fin.sum_univ_four, Matrix.one_apply]

theorem periods_deriv :
    (unip (X : K[X])).map derivative = unip X * up K[X] (mono K) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [unip, up, mono, mul_apply, Fin.sum_univ_four]

theorem smooth_shift (a b s : K) :
    (unip (-s))ᵀ * blocks a b * unip (-s) = (1 : K) • blocks a b ∧
    up K[X] (unip (-s)) * (unip X).map (shift s) = unip X := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [blocks, unip, mul_apply, Fin.sum_univ_four, mul_comm]
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [unip, shift, up, mul_apply, Fin.sum_univ_four, algebraMap_eq]

theorem weil_lift (a b : K) (w : Kˣ) :
    Lift constant (blocks a b) (unip (X : K[X])) 1 (rho w) w := by
  refine ⟨aeval (C (↑w⁻¹ : K) * X), rho w, w, rho_sim a b w, ?_, by simp, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [up, rho, unip, mul_apply, Fin.sum_univ_four, algebraMap_eq, ← mul_assoc,
        ← map_mul]
  · intro p h
    change p = C (ev K p) at h
    rw [h, aeval_C, algebraMap_eq]

/-- Every hypothesis of the raw theorem is instantiated. Deliberately
supply the lift at w⁻¹ so that the inverse branch is exercised. -/
theorem raw [Infinite K] (a b : K) (ha : a * a = 1) (hb : b * b = 1) :
    Compatible (gram (ev K) (blocks a b) (unip X) 1) rho
      (fun w : Kˣ => (w : K)) (mono K) := by
  apply ofPeriods (ev K) derivative (fun _ _ => derivative_mul) constant
    (fun p hp => by rw [show p = C _ from hp, derivative_C]) extract
    ⊤ shift recognize (block_inv a b ha hb) (block_alt a b) (unip_inv X)
    (y := 1) (one_mul _) rho_inv Units.mul_inv derivative_one periods_deriv
  · exact eventually_top.mpr fun s => ⟨unip (-s), 1, (smooth_shift a b s).1,
      (smooth_shift a b s).2, by simp⟩
  · exact fun w => Or.inr (weil_lift a b w⁻¹)

theorem gram_blocks (a b : K) :
    gram (ev K) (blocks a b) (unip X) 1 = blocks a b := by
  have mv (A B : Mat K[X]) :
      (A * B).map (ev K) = A.map (ev K) * B.map (ev K) :=
    Matrix.map_mul (f := (aeval (0 : K)).toRingHom)
  have u : (unip X).map (ev K) = 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [ev, unip, Matrix.one_apply]
  have b0 : (up K[X] (blocks a b)).map (ev K) = blocks a b := by
    ext i j
    simp [up, ev, algebraMap_eq]
  unfold gram coeff
  rw [one_smul, mv, mv, transpose_map, u, transpose_one, Matrix.one_mul,
    Matrix.mul_one, b0]

/-- With a change of sign on just the second plane, the GL intertwiner
chosen below (the identity) fails the isometry condition. -/
theorem identity_fails [CharZero K] :
    form (blocks (1 : K) (-1)) (Pi.single 2 1) (Pi.single 3 1) ≠
    form (blocks (1 : K) 1) (Pi.single 2 1) (Pi.single 3 1) := by
  rw [form_apply, form_apply, mulVec_single_one, mulVec_single_one, single_dotProduct,
    single_dotProduct, one_mul, one_mul]
  change (-1 : K) ≠ 1
  norm_num

/-- Full correction with nonzero N on a repeated summand. -/
theorem corrected [CharZero K] [Infinite K] [IsAlgClosed K] :
    ∃ Y : (Fin 4 → K) ≃ₗ[K] (Fin 4 → K),
      (∀ w : Kˣ, ∀ x, Y (rho w *ᵥ x) = rho w *ᵥ (Y x)) ∧
      (∀ x, Y (mono K *ᵥ x) = mono K *ᵥ (Y x)) ∧
      ∀ x y, form (blocks 1 (-1)) (Y x) (Y y) = form (blocks 1 1) x y := by
  have h := raw (1 : K) 1 (one_mul _) (one_mul _)
  have k := raw (1 : K) (-1) (one_mul _) (by simp)
  rw [gram_blocks] at h k
  exact h.correct rho_inv (form_perfect k.perfect) (form_alt k.alternating)
    (s := action rho rho_inv) (M := (mono K).toLin')
    (fun w => form_sim (k.similitude w)) (form_skew k.skew)
    (LinearEquiv.refl K _) (fun _ _ => rfl) (fun _ => rfl)

/- Linearity plus the common-scalar certificate does not suffice to take
the value of an unweighted inverse. This tests our minimal algebraic
hypotheses. It makes no claim about the actual subalgebra of constants. -/
namespace Control

abbrev R := ℚ × ℚ × ℚ × ℚ

def value : R →ₗ[ℚ] ℚ where
  toFun p := p.1 + p.2.1 + p.2.2.1 - 2 * p.2.2.2
  map_add' p q := by simp; ring
  map_smul' r p := by simp; ring

def η : R := (1,0,0,0)
def c : Matrix Unit Unit R := Matrix.of fun _ _ => (1,1,3,2)
def l : Matrix Unit Unit R := Matrix.of fun _ _ => (1,1,1/3,1/2)

theorem weighted :
    value 1 = 1 ∧ value η = 1 ∧ η * η = η ∧ l * c = 1 ∧
    η • c = η • up R (c.map value) ∧
    (η • l).map value * c.map value = 1 ∧ l.map value * c.map value ≠ 1 := by
  have he : value η = 1 := by norm_num [value, η]
  have inv : l * c = 1 := by
    ext i j <;> cases i <;> cases j <;> norm_num [l, c, mul_apply]
  have cert : η • c = η • up R (c.map value) := by
    ext i j <;> norm_num [η, c, value, up, Algebra.algebraMap_eq_smul_one]
  refine ⟨by norm_num [value], he, by ext <;> norm_num [η], inv, cert,
    (inverse_value value inv he cert).1, ?_⟩
  intro h
  have e := congrFun₂ h () ()
  norm_num [l, c, value, mul_apply] at e
end Control

end ReductiveReciprocity.Period.Tests

-- Audit each new named declaration, and the comparison used in the proof.
#print axioms ReductiveReciprocity.fixedMultiplierIsometry
#print axioms ReductiveReciprocity.Period.up
#print axioms ReductiveReciprocity.Period.coeff
#print axioms ReductiveReciprocity.Period.gram
#print axioms ReductiveReciprocity.Period.OnConstants
#print axioms ReductiveReciprocity.Period.value_mul_up
#print axioms ReductiveReciprocity.Period.inverse_value
#print axioms ReductiveReciprocity.Period.coeff_left
#print axioms ReductiveReciprocity.Period.gram_transpose
#print axioms ReductiveReciprocity.Period.gram_perfect
#print axioms ReductiveReciprocity.Period.Compatible
#print axioms ReductiveReciprocity.Period.fromDual
#print axioms ReductiveReciprocity.Period.toDual
#print axioms ReductiveReciprocity.Period.transport
#print axioms ReductiveReciprocity.Period.ofBasisHom
#print axioms ReductiveReciprocity.Period.form
#print axioms ReductiveReciprocity.Period.form_apply
#print axioms ReductiveReciprocity.Period.form_alt
#print axioms ReductiveReciprocity.Period.form_perfect
#print axioms ReductiveReciprocity.Period.form_left
#print axioms ReductiveReciprocity.Period.form_sim
#print axioms ReductiveReciprocity.Period.form_skew
#print axioms ReductiveReciprocity.Period.action
#print axioms ReductiveReciprocity.Period.Compatible.correct
#print axioms ReductiveReciprocity.Period.periodIsometry
#print axioms ReductiveReciprocity.Period.value_up_mul
#print axioms ReductiveReciprocity.Period.up_smul
#print axioms ReductiveReciprocity.Period.up_transpose
#print axioms ReductiveReciprocity.Period.up_mul
#print axioms ReductiveReciprocity.Period.deriv_mul
#print axioms ReductiveReciprocity.Period.deriv_line
#print axioms ReductiveReciprocity.Period.deriv_coeff
#print axioms ReductiveReciprocity.Period.skew_of_periods
#print axioms ReductiveReciprocity.Period.line_basis
#print axioms ReductiveReciprocity.Period.line_acts
#print axioms ReductiveReciprocity.Period.act_up
#print axioms ReductiveReciprocity.Period.act_coeff
#print axioms ReductiveReciprocity.Period.line_scale
#print axioms ReductiveReciprocity.Period.act_sim
#print axioms ReductiveReciprocity.Period.fixed_of_smooth
#print axioms ReductiveReciprocity.Period.sim_of_periods
#print axioms ReductiveReciprocity.Period.Lift
#print axioms ReductiveReciprocity.Period.sim_of_inverse
#print axioms ReductiveReciprocity.Period.ofPeriods
#print axioms ReductiveReciprocity.Period.Tests.Mat
#print axioms ReductiveReciprocity.Period.Tests.blocks
#print axioms ReductiveReciprocity.Period.Tests.mono
#print axioms ReductiveReciprocity.Period.Tests.rho
#print axioms ReductiveReciprocity.Period.Tests.unip
#print axioms ReductiveReciprocity.Period.Tests.ev
#print axioms ReductiveReciprocity.Period.Tests.shift
#print axioms ReductiveReciprocity.Period.Tests.constant
#print axioms ReductiveReciprocity.Period.Tests.recognize
#print axioms ReductiveReciprocity.Period.Tests.extract
#print axioms ReductiveReciprocity.Period.Tests.repeated
#print axioms ReductiveReciprocity.Period.Tests.monodromy
#print axioms ReductiveReciprocity.Period.Tests.rho_inv
#print axioms ReductiveReciprocity.Period.Tests.rho_sim
#print axioms ReductiveReciprocity.Period.Tests.block_alt
#print axioms ReductiveReciprocity.Period.Tests.block_inv
#print axioms ReductiveReciprocity.Period.Tests.unip_inv
#print axioms ReductiveReciprocity.Period.Tests.periods_deriv
#print axioms ReductiveReciprocity.Period.Tests.smooth_shift
#print axioms ReductiveReciprocity.Period.Tests.weil_lift
#print axioms ReductiveReciprocity.Period.Tests.raw
#print axioms ReductiveReciprocity.Period.Tests.gram_blocks
#print axioms ReductiveReciprocity.Period.Tests.identity_fails
#print axioms ReductiveReciprocity.Period.Tests.corrected
#print axioms ReductiveReciprocity.Period.Tests.Control.R
#print axioms ReductiveReciprocity.Period.Tests.Control.value
#print axioms ReductiveReciprocity.Period.Tests.Control.η
#print axioms ReductiveReciprocity.Period.Tests.Control.c
#print axioms ReductiveReciprocity.Period.Tests.Control.l
#print axioms ReductiveReciprocity.Period.Tests.Control.weighted
