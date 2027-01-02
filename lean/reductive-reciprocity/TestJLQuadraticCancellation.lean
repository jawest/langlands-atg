import ReductiveReciprocity.JLQuadraticCancellation
import Mathlib.Data.ZMod.Defs
import Mathlib.Data.Matrix.Notation
import Mathlib.Tactic.ReduceModChar
import Mathlib.Tactic.FinCases

open ReductiveReciprocity.JLQuadratic Matrix

/-! Regression for `ReductiveReciprocity.JLQuadraticCancellation` over `ZMod 27`. -/

abbrev M27 := Mat (ZMod 27)

theorem h27 : (27 : ZMod 27) = 0 := rfl

/-! ## The general statements, instantiated at `ZMod 27` -/

section general

variable {G : Type*} [Monoid G] {R : G →* M27ˣ} {D₂ D₃ E : G → M27}

example (h₂ : TwistedLaw R 3 D₂) (h₃ : TwistedLaw R 9 D₃) (hE : ∀ g, D₃ g = -D₂ g + 3 • E g)
    (g h : G) : defect R (comb D₂ D₃) g h = 0 :=
  defect_comb_eq_zero h27 h₂ h₃ hE g h

example (h₂ : TwistedLaw R 3 D₂) (h₃ : TwistedLaw R 9 D₃) (hE : ∀ g, D₃ g = -D₂ g + 3 • E g)
    (g : G) : trace (comb D₂ D₃ g) = 0 :=
  trace_comb_eq_zero h27 h₂ h₃ hE g

example {X₂ X₃ W : M27} (hX : X₃ = -X₂ + 3 • W) (g : G) (e : M27)
    (hD : D₃ g = -D₂ g + 3 • e) :
    newComb R X₂ X₃ D₂ D₃ g = comb D₂ D₃ g + cobound R (X₃ - 3 • X₂) g :=
  newComb_eq h27 hX hD

end general

/-! ## Explicit inverses, and why `27 = 0` is needed for them -/

example (X : M27) : (1 + 3 • X) * inv3 X = 1 := (inv3_spec h27 X).1
example (X : M27) : inv9 X * (1 + 9 • X) = 1 := (inv9_spec h27 X).2

/-- Over `ZMod 81` the cubic term survives: `(1 + 3)(1 - 3 + 9) = 28 ≠ 1`. -/
example : ((1 : Mat (ZMod 81)) + 3 • 1) * inv3 (1 : Mat (ZMod 81)) ≠ 1 := by
  simp only [inv3]; decide

/-! ## A concrete positive check with a nontrivial adjoint action -/

/-- The unipotent unit `[[1,1],[0,1]]`. -/
def u : M27ˣ := ⟨!![1, 1; 0, 1], !![1, 26; 0, 1], by decide, by decide⟩

abbrev Rid : M27ˣ →* M27ˣ := MonoidHom.id _

def Dc : M27 := !![2, 5; 7, 1]
def Ec : M27 := !![1, 4; 2, 8]
def Xc : M27 := !![3, 1; 2, 5]
def Wc : M27 := !![0, 2; 7, 1]

/-- Opposite pairs: `D_3 = -D_2 + 3E`, `X_3 = -X_2 + 3W`. -/
def D2c : M27ˣ → M27 := fun _ => Dc
def D3c : M27ˣ → M27 := fun _ => -Dc + 3 • Ec
def X3c : M27 := -Xc + 3 • Wc

/-- The formula `B^new = B + (ρ(u) Y - Y)` checked by direct evaluation. -/
example : newComb Rid Xc X3c D2c D3c u = comb D2c D3c u + cobound Rid (X3c - 3 • Xc) u := by
  decide

example : newComb Rid Xc X3c D2c D3c u = comb D2c D3c u + cobound Rid (X3c - 3 • Xc) u :=
  newComb_eq h27 rfl rfl

/-- The coboundary here is nonzero, so the check is not degenerate. -/
example : cobound Rid (X3c - 3 • Xc) u ≠ 0 := by decide

/-- The transformed difference really is `(1 + 9X)⁻¹ (1 + 9D)(1 + 9X')`. -/
example : 1 + 9 • newD Rid (inv9 X3c) 9 X3c D3c u =
    inv9 X3c * ((1 + 9 • D3c u) * (1 + 9 • conj (Rid u) X3c)) :=
  newD_spec' (inv9_spec h27 _).1 (inv9_spec h27 _).2 D3c u

example : newD Rid (inv3 Xc) 3 Xc D2c u =
    linPart Xc Dc (conj u Xc) + 3 • quadPart Xc Dc (conj u Xc) +
      9 • cubicPart Xc Dc (conj u Xc) := by decide

/-! ## Negative controls for the change of basis (`g = 1`, trivial action) -/

def E11 : M27 := !![1, 0; 0, 0]
def E12 : M27 := !![0, 1; 0, 0]

/-- `D` pair opposite, `X` pair not opposite (`X_2 = 0`, `X_3 = E12`): the quadratic
error `9[X, D] = 18 E12` survives. -/
example : newComb Rid 0 E12 (fun _ => E11) (fun _ => -E11) 1 ≠
    comb (fun _ => E11) (fun _ => -E11) 1 + cobound Rid (E12 - 3 • 0) 1 := by
  decide

example : newComb Rid 0 E12 (fun _ => E11) (fun _ => -E11) 1 -
    (comb (fun _ => E11) (fun _ => -E11) 1 + cobound Rid (E12 - 3 • 0) 1) = 18 • E12 := by
  decide

/-- `X` pair opposite, `D` pair equal rather than opposite: the error survives. -/
example : newComb Rid E12 (-E12) (fun _ => E11) (fun _ => E11) 1 ≠
    comb (fun _ => E11) (fun _ => E11) 1 + cobound Rid (-E12 - 3 • E12) 1 := by
  decide

/-! ## Negative control for the defect: a genuine cochain without opposite residuals

`G = Multiplicative (ZMod 27)`, trivial action, `D_2 = 0`, and
`D_3(a) = a D₀ + 18 a (a - 1) D₀²` with `D₀ = [[-9, 1], [-1, 0]]`. This comes from
`(1 + 9D₀)^a` with `det(1 + 9D₀) = 1`. Both exact laws hold, but `D_3 ≢ -D_2` mod 3. -/

def D₀ : M27 := !![18, 1; 26, 0]

def P (a : ZMod 27) : M27 := a • D₀ + (18 * a * (a - 1)) • (D₀ * D₀)

abbrev Gc := Multiplicative (ZMod 27)

abbrev Rtriv : Gc →* M27ˣ := 1

def D3bad : Gc → M27 := fun g => P (Multiplicative.toAdd g)

def D2bad : Gc → M27 := fun _ => 0

theorem conj_Rtriv (g : Gc) (M : M27) : conj (Rtriv g) M = M := by
  rw [MonoidHom.one_apply, conj_one_unit]

theorem P_law (a b : ZMod 27) : P (a + b) - P a - P b = (9 : ℕ) • (P a * P b) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [P, D₀, Matrix.mul_apply, Fin.sum_univ_two] <;> ring_nf <;> reduce_mod_char

theorem law3_bad : TwistedLaw Rtriv 9 D3bad where
  prod g h := by
    simp only [defect, D3bad, conj_Rtriv, toAdd_mul]
    exact P_law _ _
  det g := by
    simp only [D3bad]
    generalize Multiplicative.toAdd g = a
    simp only [trace_fin_two, det_fin_two]
    revert a
    decide

theorem law2_bad : TwistedLaw Rtriv 3 D2bad where
  prod g h := by simp [defect, D2bad, conj_Rtriv, conj_one_unit]
  det g := by simp [D2bad]

/-- The residuals are not opposite: no divided variable exists. -/
example : ¬ ∃ E : Gc → M27, ∀ g, D3bad g = -D2bad g + 3 • E g := by
  rintro ⟨E, hE⟩
  have h := congrFun (congrFun (hE (Multiplicative.ofAdd 1)) 0) 1
  simp only [D3bad, D2bad, toAdd_ofAdd, neg_zero, zero_add, Matrix.smul_apply] at h
  revert h
  generalize E (Multiplicative.ofAdd 1) 0 1 = e
  revert e
  decide

/-- The defect of `B` is `9 D₀² = 18 I ≠ 0`. -/
example : defect Rtriv (comb D2bad D3bad) (Multiplicative.ofAdd 1) (Multiplicative.ofAdd 1) =
    !![18, 0; 0, 18] := by
  rw [defect_comb, law3_bad.prod, law2_bad.prod]
  simp only [D3bad, D2bad, conj_Rtriv, toAdd_ofAdd, zero_mul, smul_zero, sub_zero]
  decide

example : defect Rtriv (comb D2bad D3bad) (Multiplicative.ofAdd 1)
    (Multiplicative.ofAdd 1) ≠ 0 := by
  rw [defect_comb, law3_bad.prod, law2_bad.prod]
  simp only [D3bad, D2bad, conj_Rtriv, toAdd_ofAdd, zero_mul, smul_zero, sub_zero]
  decide

/-- The trace of `B` is `tr D₀ = -9 det D₀ = 18 ≠ 0`. -/
example : trace (comb D2bad D3bad (Multiplicative.ofAdd 1)) = 18 := by
  simp only [comb, D3bad, D2bad, toAdd_ofAdd, smul_zero, sub_zero]
  decide

#print axioms ReductiveReciprocity.JLQuadratic.defect_comb_eq_zero
#print axioms ReductiveReciprocity.JLQuadratic.trace_comb_eq_zero
#print axioms ReductiveReciprocity.JLQuadratic.inv3_spec
#print axioms ReductiveReciprocity.JLQuadratic.inv9_spec
#print axioms ReductiveReciprocity.JLQuadratic.newD_spec
#print axioms ReductiveReciprocity.JLQuadratic.newD_spec'
#print axioms ReductiveReciprocity.JLQuadratic.newD_three
#print axioms ReductiveReciprocity.JLQuadratic.newD_nine
#print axioms ReductiveReciprocity.JLQuadratic.quad_cancel
#print axioms ReductiveReciprocity.JLQuadratic.newComb_eq
#print axioms ReductiveReciprocity.JLQuadratic.defect_cobound
#print axioms ReductiveReciprocity.JLQuadratic.trace_cobound
#print axioms ReductiveReciprocity.JLQuadratic.newComb_cocycle
#print axioms law3_bad
#print axioms law2_bad
