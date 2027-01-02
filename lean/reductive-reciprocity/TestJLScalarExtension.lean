import ReductiveReciprocity.JLScalarExtension
import Mathlib.Algebra.Group.MinimalAxioms
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Ring.Prod
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Matrix.Notation
import Mathlib.Tactic.FinCases

open ReductiveReciprocity.JLScalarExtension ReductiveReciprocity.JLKummerWitness
open ReductiveReciprocity.JLCompanionClasses ReductiveReciprocity.JLCompanionCount
open ReductiveReciprocity.JLTwoElements Matrix

/-! Regression for `ReductiveReciprocity.JLScalarExtension`. -/

namespace ScalarExtensionTest

/-! ## A Kummer model over any commutative ring `B`: `B² ⋊ Bˣ`, times an extra unit -/

@[ext] structure Aff (B : Type) [CommRing B] where
  v : B × B
  s : Bˣ

variable {B : Type} [CommRing B]

instance : Mul (Aff B) := ⟨fun a b => ⟨a.v + (a.s : B) • b.v, a.s * b.s⟩⟩
instance : One (Aff B) := ⟨⟨0, 1⟩⟩
instance : Inv (Aff B) := ⟨fun a => ⟨-(((a.s⁻¹ : Bˣ) : B) • a.v), a.s⁻¹⟩⟩

@[simp] theorem Aff.mul_v (a b : Aff B) : (a * b).v = a.v + (a.s : B) • b.v := rfl
@[simp] theorem Aff.mul_s (a b : Aff B) : (a * b).s = a.s * b.s := rfl
@[simp] theorem Aff.one_v : (1 : Aff B).v = 0 := rfl
@[simp] theorem Aff.one_s : (1 : Aff B).s = 1 := rfl
@[simp] theorem Aff.inv_v (a : Aff B) : a⁻¹.v = -(((a.s⁻¹ : Bˣ) : B) • a.v) := rfl
@[simp] theorem Aff.inv_s (a : Aff B) : a⁻¹.s = a.s⁻¹ := rfl

instance : Group (Aff B) := Group.ofLeftAxioms
  (fun a b c => by
    ext
    · simp only [Aff.mul_v, Aff.mul_s, Units.val_mul, smul_add, smul_smul, add_assoc]
    · simp only [Aff.mul_v, Aff.mul_s, Units.val_mul, smul_add, smul_smul, add_assoc]
    · simp only [Aff.mul_s, mul_assoc])
  (fun a => by ext <;> simp)
  (fun a => by
    ext
    · simp only [Aff.mul_v, Aff.inv_v, Aff.inv_s, Aff.one_v, neg_add_cancel]
    · simp only [Aff.mul_v, Aff.inv_v, Aff.inv_s, Aff.one_v, neg_add_cancel]
    · simp)

abbrev Gm (B : Type) [CommRing B] := Aff B × Bˣ

def sHom (B : Type) [CommRing B] : Aff B →* Bˣ where
  toFun := Aff.s
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The cyclotomic character. -/
def eps (B : Type) [CommRing B] : Gm B →* Bˣ := (sHom B).comp (MonoidHom.fst _ _)

/-- The parity action: the sign and an extra unit. -/
def Tpar (B : Type) [CommRing B] : Gm B →* Bˣ × Bˣ :=
  ((sHom B).comp (MonoidHom.fst _ _)).prod (MonoidHom.snd _ _)

/-- The Kummer pair over `B`. -/
def Xk (B : Type) [CommRing B] : Gm B → B × B := fun g => g.1.v

theorem Xk_crossed : IsCrossed (eps B) (Xk B) := fun _ _ => rfl

def q (B : Type) [CommRing B] : Gm B := (⟨0, -1⟩, 1)

theorem hq : eps B (q B) = -1 := rfl

theorem hcent (g : Gm B) : Tpar B (q B) * Tpar B g = Tpar B g * Tpar B (q B) := mul_comm _ _

/-- Starting surjectivity onto `B²` on `ker ε`, by elements outside `ker T`. -/
theorem hsurj (v : B × B) : ∃ p ∈ (eps B).ker, Xk B p = v :=
  ⟨(⟨v, 1⟩, -1), MonoidHom.mem_ker.2 rfl, rfl⟩

/-- The matrix family over `R`: `diag(1, f(sign))`, equal to `1` on `ker T`. -/
def Tmat {R : Type} [CommRing R] (f : B →+* R) (g : Gm B) : Matrix (Fin 2) (Fin 2) R :=
  diagonal ![1, f ((Tpar B g).1 : B)]

theorem Tmat_ker {R : Type} [CommRing R] (f : B →+* R) (n : Gm B) (hn : n ∈ (Tpar B).ker) :
    Tmat f n = 1 := by
  rw [Tmat, MonoidHom.mem_ker.1 hn]
  ext a b; fin_cases a <;> fin_cases b <;> simp [diagonal]

/-! ## Ring test: the diagonal `𝔽₃ → 𝔽₃ × 𝔽₃`

This is a test over a product ring, not a discrete valuation ring. The map is unital but
not surjective. The transported coordinates lie on the diagonal, while the parameters
range over all of `𝔽₃ × 𝔽₃`. -/

abbrev F3 := ZMod 3
abbrev R2 := ZMod 3 × ZMod 3

instance : Invertible (2 : F3) := ⟨2, by decide, by decide⟩

/-- The diagonal embedding. -/
def diag3 : F3 →+* R2 := (RingHom.id F3).prod (RingHom.id F3)

theorem diag3_not_surjective : ¬ Function.Surjective diag3 := by
  intro h
  obtain ⟨b, hb⟩ := h (0, 1)
  have h1 := congrArg Prod.fst hb
  have h2 := congrArg Prod.snd hb
  simp only [diag3, RingHom.prod_apply, RingHom.id_apply] at h1 h2
  rw [h1] at h2
  exact absurd h2 (by decide)

/-- The transported coordinates lie on the diagonal. -/
example (g : Gm F3) : xf diag3 (Xk F3) g ∈ Set.range diag3 := xf_mem_range _ _ g

def A2 : Matrix (Fin 2) (Fin 2) R2 := !![0, 1; 0, 0]

/-- **Equivalence.** Simultaneous intertwining of `V_s`, `V_t` over `𝔽₃ × 𝔽₃` is equality of
parameters, including parameters off the image of `f`. -/
theorem sim_iff_diag (s t : R2) :
    Sim A2 (Tmat diag3) (xf diag3 (Xk F3)) (yf diag3 (Xk F3)) id s t ↔ s = t :=
  sim_iff_scalar (i := 0) (j := 1) diag3 Xk_crossed hq hcent le_rfl hsurj isUnit_one
    (Tmat_ker diag3) id s t

/-- Two off-diagonal parameters, `(0,1)` and `(1,0)`, are not simultaneously intertwined,
although both transported Kummer coordinates lie on the diagonal. -/
example : ¬ Sim A2 (Tmat diag3) (xf diag3 (Xk F3)) (yf diag3 (Xk F3)) id (0, 1) (1, 0) := by
  rw [sim_iff_diag]; decide

/-- The diagonal copy of `𝔽₃` inside `R2`. -/
def inc : Fin 3 ↪ R2 := ⟨fun a => (a, a), fun _ _ h => congrArg Prod.fst h⟩

/-- The excluded residues are exactly the image of `f`. -/
example (z : R2) : z ∈ primeImage inc ↔ z ∈ Set.range diag3 := by
  simp only [primeImage, Finset.mem_map, Finset.mem_univ, true_and, Set.mem_range]
  constructor
  · rintro ⟨a, rfl⟩; exact ⟨a, rfl⟩
  · rintro ⟨b, rfl⟩; exact ⟨b, rfl⟩

abbrev Params := {z : R2 // z ∉ primeImage inc}

theorem hp : Parametrization inc id (Subtype.val : Params → R2) Subtype.val :=
  ⟨fun _ => rfl, fun t => t.2, fun x hx => ⟨⟨x, hx⟩, rfl⟩⟩

theorem hfib (a : R2) : (Finset.univ.filter (fun t : R2 => id t = a)).card = 9 ^ (1 - 1) := by
  have e : Finset.univ.filter (fun t : R2 => id t = a) = {a} := by ext; simp
  rw [e, Finset.card_singleton]; rfl

/-- **Count.** `(9 - 3) · 9⁰ = 6` simultaneous-intertwining classes among the off-diagonal
parameters. -/
theorem six :
    Nat.card (Quotient (scalarSetoid (i := 0) (j := 1) (A := A2) diag3 Xk_crossed hq hcent
      le_rfl hsurj isUnit_one (Tmat_ker diag3) (Subtype.val : Params → R2))) = 6 := by
  rw [scalar_class_count (i := 0) (j := 1) diag3 Xk_crossed hq hcent le_rfl hsurj isUnit_one
    (Tmat_ker diag3) inc id Subtype.val Subtype.val hp 9 1 (by decide) hfib]
  norm_num

/-! ## A non-injective map `ℤ/9 → ℤ/3` -/

instance : Invertible (2 : ZMod 9) := ⟨5, by decide, by decide⟩

def red93 : ZMod 9 →+* ZMod 3 := ZMod.castHom (show 3 ∣ 9 by norm_num) (ZMod 3)

theorem red93_not_injective : ¬ Function.Injective red93 := by
  intro h
  have : red93 0 = red93 3 := by rw [map_zero, map_ofNat]; decide
  exact absurd (h this) (by decide)

def A3 : Matrix (Fin 2) (Fin 2) (ZMod 3) := !![0, 1; 0, 0]

example (s t : ZMod 3) :
    Sim A3 (Tmat red93) (xf red93 (Xk (ZMod 9))) (yf red93 (Xk (ZMod 9))) id s t ↔ s = t :=
  sim_iff_scalar (i := 0) (j := 1) red93 Xk_crossed hq hcent le_rfl hsurj isUnit_one
    (Tmat_ker red93) id s t

end ScalarExtensionTest

#print axioms ReductiveReciprocity.JLScalarExtension.xf_mem_range
#print axioms ReductiveReciprocity.JLScalarExtension.yf_mem_range
#print axioms ReductiveReciprocity.JLScalarExtension.transported_witnesses
#print axioms ReductiveReciprocity.JLScalarExtension.sim_iff_scalar
#print axioms ReductiveReciprocity.JLScalarExtension.scalarSetoid
#print axioms ReductiveReciprocity.JLScalarExtension.scalar_class_count
#print axioms ScalarExtensionTest.Xk_crossed
#print axioms ScalarExtensionTest.Tmat_ker
#print axioms ScalarExtensionTest.diag3_not_surjective
#print axioms ScalarExtensionTest.sim_iff_diag
#print axioms ScalarExtensionTest.hp
#print axioms ScalarExtensionTest.hfib
#print axioms ScalarExtensionTest.six
#print axioms ScalarExtensionTest.red93_not_injective
