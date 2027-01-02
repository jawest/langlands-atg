import ReductiveReciprocity.JLCompanionClasses
import Mathlib.Data.Matrix.Notation
import Mathlib.Data.ZMod.Defs

open ReductiveReciprocity.JLCompanionClasses

namespace CompanionClassesTest
abbrev M := Matrix (Fin 2) (Fin 2) (ZMod 9)
def step : M := !![0,1;0,0]

-- The first component is the parameter we can see.
-- Even when the second component changes, the two matrices are the same.
example (s t : ZMod 9 × Bool) :
    Sim step (fun _ : Bool => 1) (fun b => if b then 0 else 1)
      (fun b => if b then 1 else 0) Prod.fst s t ↔ s.1 = t.1 := by
  apply sim_iff (g₁ := false) (g₂ := true) (i := 0) (j := 1) <;> first | rfl | exact isUnit_one

-- A nine-element ring as a combinatorial test only, not the field F₉.
-- Nine possible coefficients, three forbidden, and duplicate Boolean labels.
open ReductiveReciprocity.JLCompanionCount
def symbols : Fin 3 ↪ ZMod 9 := ι9
abbrev Labels := {z : ZMod 9 // z ∉ primeImage symbols} × Bool
def readLabel (l : Labels) := l.1.1

theorem six :
    Nat.card (Quotient (simSetoid (i := 0) (j := 1)
      (A := step) (T := fun _ : Bool => 1)
      (x := fun b => if b then 0 else 1) (y := fun b => if b then 1 else 0)
      (g₁ := false) (g₂ := true) isUnit_one rfl rfl rfl rfl rfl rfl readLabel)) = 6 := by
  have hp : Parametrization symbols id readLabel readLabel :=
    ⟨fun _ => rfl, fun l => l.1.2, fun t ht => ⟨(⟨t,ht⟩,false),rfl⟩⟩
  have hf : ∀ a : ZMod 9, (Finset.univ.filter (fun t => id t = a)).card =
      Fintype.card (ZMod 9) ^ 0 := by
    intro a
    have e : (Finset.univ.filter (fun t : ZMod 9 => id t = a)) = {a} := by
      ext
      simp
    rw [e, Finset.card_singleton, pow_zero]
  rw [class_count _ _ _ _ _ _ _ symbols id readLabel readLabel hp 0 hf]
  decide

#print axioms CompanionClassesTest.six
#print axioms ReductiveReciprocity.JLCompanionClasses.Sim
#print axioms ReductiveReciprocity.JLCompanionClasses.sim_iff
#print axioms ReductiveReciprocity.JLCompanionClasses.simSetoid
#print axioms ReductiveReciprocity.JLCompanionClasses.class_count
end CompanionClassesTest
