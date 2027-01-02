import ReductiveReciprocity.JLTwoElements
import Mathlib.Data.ZMod.Defs
import Mathlib.Data.Matrix.Notation
import Mathlib.Tactic.FinCases

open ReductiveReciprocity.JLTwoElements Matrix

/-! Regression for `ReductiveReciprocity.JLTwoElements` over `ZMod 9`, where `3` is a
zero divisor. This plays the role of `O/ϖ^r`. -/

abbrev M2 := Matrix (Fin 2) (Fin 2) (ZMod 9)

/-- The primitive arrow `A = E₁₂`, with unit entry at `(0, 1)`. -/
def A : M2 := !![0, 1; 0, 0]

theorem A_unit : IsUnit (A 0 1) := isUnit_one

theorem A_sq : A * A = 0 := by decide

/-! ## The two-element test with a zero-divisor difference -/

/-- `t - t' = 3` is a nonzero zero divisor, yet no invertible matrix intertwines the
pairs `(1 + A, 1)` and `(1 + A, 1 + 3A)`. -/
example : ¬ ∃ P : M2, IsUnit P ∧ P * (1 + A) = (1 + A) * P ∧
    P * (1 + (0 : ZMod 9) • A) = (1 + (3 : ZMod 9) • A) * P := by
  rintro ⟨P, hP, h₁, h₂⟩
  have := two_element_of_isUnit A_unit hP h₁ h₂
  revert this; decide

/-- Nor does a matrix with only a left inverse. -/
example (P Q : M2) (hQ : Q * P = 1) (h₁ : P * (1 + A) = (1 + A) * P)
    (h₂ : P * (1 + (3 : ZMod 9) • A) = (1 + (6 : ZMod 9) • A) * P) : False := by
  have := two_element A_unit hQ h₁ h₂
  revert this; decide

/-! ## With a common multiplier the conclusion is only `m (t - t') = 0` -/

/-- With `m = 3`, `t = 0`, `t' = 3`, the identity intertwines the cubes, because
`(1 + 3A)^3 = 1 + 9A = 1`. The conclusion `3 (0 - 3) = 0` holds, but `t ≠ t'`. -/
example : (1 : M2) * (1 + A) ^ 3 = (1 + A) ^ 3 * 1 ∧
    (1 : M2) * (1 + (0 : ZMod 9) • A) ^ 3 = (1 + (3 : ZMod 9) • A) ^ 3 * 1 ∧
    (0 : ZMod 9) ≠ 3 := by
  refine ⟨by simp, ?_, by decide⟩
  rw [one_add_smul_pow A_sq, one_add_smul_pow A_sq]; decide

example : ((3 : ℕ) : ZMod 9) * (0 - 3) = 0 :=
  two_element_pow A_unit A_sq (Q := 1) (mul_one 1) 3 (by simp)
    (by rw [one_add_smul_pow A_sq, one_add_smul_pow A_sq]; decide)

/-- With the unit multiplier `m = 2` the powers already force `t = t'`. -/
example (P Q : M2) (hQ : Q * P = 1) (h₁ : P * (1 + A) ^ 2 = (1 + A) ^ 2 * P)
    (h₂ : P * (1 + (1 : ZMod 9) • A) ^ 2 = (1 + (4 : ZMod 9) • A) ^ 2 * P) : False := by
  have := two_element_pow_of_isUnit A_unit A_sq hQ (m := 2) (isUnit_of_mul_eq_one _ 5 rfl) h₁ h₂
  revert this; decide

/-! ## A nonprimitive counterexample -/

/-- `A' = 3 E₁₂` has no unit entry. -/
def A' : M2 := !![0, 3; 0, 0]

theorem A'_no_unit (i j : Fin 2) : ¬ IsUnit (A' i j) := by
  intro hu
  have h3 : (3 : ZMod 9) * A' i j = 0 := by fin_cases i <;> fin_cases j <;> decide
  have := hu.mul_left_eq_zero.1 h3
  revert this; decide

/-- The identity intertwines `(1 + A', 1)` with `(1 + A', 1 + 3A')`, since `3A' = 0`,
although `0 ≠ 3`. -/
example : (1 : M2) * (1 + A') = (1 + A') * 1 ∧
    (1 : M2) * (1 + (0 : ZMod 9) • A') = (1 + (3 : ZMod 9) • A') * 1 ∧ (0 : ZMod 9) ≠ 3 := by
  decide

/-! ## A single element is not enough -/

/-- `diag(2, 1)` conjugates `1 + 2A` to `1 + 4A` (block scaling by a unit)... -/
def D : M2 := !![2, 0; 0, 1]

example : D * (1 + (2 : ZMod 9) • A) = (1 + (4 : ZMod 9) • A) * D := by decide

example : IsUnit D := ⟨⟨D, !![5, 0; 0, 1], by decide, by decide⟩, rfl⟩

/-- ...but it does not commute with `1 + A`, and no single intertwiner handles the pair. -/
example : D * (1 + A) ≠ (1 + A) * D := by decide

example : ¬ ∃ P : M2, IsUnit P ∧ P * (1 + A) = (1 + A) * P ∧
    P * (1 + (2 : ZMod 9) • A) = (1 + (4 : ZMod 9) • A) * P := by
  rintro ⟨P, hP, h₁, h₂⟩
  have := two_element_of_isUnit A_unit hP h₁ h₂
  revert this; decide

/-! ## Block shape `T₀ ⊕ T₁` of rank `2 + 2`, with `A` from the second summand to the first -/

abbrev M4 := Matrix (Fin 4) (Fin 4) (ZMod 9)

def A4 : M4 := !![0, 0, 1, 0; 0, 0, 0, 3; 0, 0, 0, 0; 0, 0, 0, 0]

example : A4 * A4 = 0 := by decide

/-- One unit entry suffices even though another entry is the zero divisor `3`. -/
example (P : M4) (hP : IsUnit P) (h₁ : P * (1 + A4) = (1 + A4) * P)
    (h₂ : P * (1 + (1 : ZMod 9) • A4) = (1 + (7 : ZMod 9) • A4) * P) : False := by
  have := two_element_of_isUnit (i := 0) (j := 2) isUnit_one hP h₁ h₂
  revert this; decide

/-! ## The family `c_t = x + t y` and the centralizer -/

section family

variable {G : Type*} {T : G → M2} {x y : G → ZMod 9}

example {g₁ g₂ : G} (hT₁ : T g₁ = 1) (hT₂ : T g₂ = 1) (hx₁ : x g₁ = 1) (hy₁ : y g₁ = 0)
    (hx₂ : x g₂ = 0) (hy₂ : y g₂ = 1) (P : M2) (hP : IsUnit P)
    (hI : ∀ g, P * V A T (fun g => x g + 2 * y g) g = V A T (fun g => x g + 5 * y g) g * P) :
    False := by
  have := family_eq A_unit hT₁ hT₂ hx₁ hy₁ hx₂ hy₂ hP hI
  revert this; decide

example (c : G → ZMod 9) {g₁ : G} (hg₁ : V A T c g₁ = 1 + A) :
    {P : M2 | ∀ g, P * V A T c g = V A T c g * P} =
      {P | P * A = A * P ∧ ∀ g, P * T g = T g * P} :=
  centralizer_eq A_sq T c hg₁

example [Mul G] {c ε : G → ZMod 9} (hT : ∀ g h, T (g * h) = T g * T h)
    (hTA : ∀ g, T g * A = ε g • (A * T g)) (hc : ∀ g h, c (g * h) = c g + ε g * c h)
    (g h : G) : V A T c (g * h) = V A T c g * V A T c h :=
  V_mul A_sq hT hTA hc g h

end family

/-- A concrete family on `G = Multiplicative (ZMod 9 × ZMod 9)` with trivial `T`:
`V_t(a, b) = 1 + (a + t b) A`. The parameters `t = 2` and `t' = 5` are not intertwined. -/
abbrev Gc := Multiplicative (ZMod 9 × ZMod 9)

def xc : Gc → ZMod 9 := fun g => (Multiplicative.toAdd g).1
def yc : Gc → ZMod 9 := fun g => (Multiplicative.toAdd g).2

example : ¬ ∃ P : M2, IsUnit P ∧ ∀ g : Gc,
    P * V A (fun _ => 1) (fun g => xc g + 2 * yc g) g =
      V A (fun _ => 1) (fun g => xc g + 5 * yc g) g * P := by
  rintro ⟨P, hP, hI⟩
  have := family_eq (g₁ := Multiplicative.ofAdd (1, 0)) (g₂ := Multiplicative.ofAdd (0, 1))
    A_unit rfl rfl rfl rfl rfl rfl hP hI
  revert this; decide

/-- The centralizer in this family: `1 + A` commutes with every `V_t(g)`. -/
example (g : Gc) : (1 + A) * V A (fun _ => 1) (fun g => xc g + 2 * yc g) g =
    V A (fun _ => 1) (fun g => xc g + 2 * yc g) g * (1 + A) := by
  have h := centralizer_eq A_sq (fun _ : Gc => (1 : M2)) (fun g => xc g + 2 * yc g)
    (g₁ := Multiplicative.ofAdd (1, 0)) (by simp [V, xc, yc])
  have hm : (1 + A) ∈ {P : M2 | P * A = A * P ∧ ∀ g : Gc, P * (fun _ => (1 : M2)) g =
      (fun _ => (1 : M2)) g * P} := ⟨by decide, fun _ => by simp⟩
  rw [← h] at hm
  exact hm g

#print axioms ReductiveReciprocity.JLTwoElements.eq_zero_of_smul_eq_zero
#print axioms ReductiveReciprocity.JLTwoElements.two_element
#print axioms ReductiveReciprocity.JLTwoElements.two_element_of_isUnit
#print axioms ReductiveReciprocity.JLTwoElements.two_element_mul
#print axioms ReductiveReciprocity.JLTwoElements.one_add_smul_pow
#print axioms ReductiveReciprocity.JLTwoElements.two_element_pow
#print axioms ReductiveReciprocity.JLTwoElements.two_element_pow_of_isUnit
#print axioms ReductiveReciprocity.JLTwoElements.centralizer_eq
#print axioms ReductiveReciprocity.JLTwoElements.V_mul
#print axioms ReductiveReciprocity.JLTwoElements.family_eq
#print axioms A'_no_unit
