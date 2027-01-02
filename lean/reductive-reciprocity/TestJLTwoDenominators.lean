import ReductiveReciprocity.JLTwoDenominators
import Mathlib.Algebra.Module.Prod
import Mathlib.Tactic.Ring

open ReductiveReciprocity.JLTwoDenominators

namespace ThreeSlots

abbrev V := ℤ × ℤ × ℤ

def P : V →ₗ[ℤ] V where
  toFun v := (0,v.2.1,0)
  map_add' := by intros; simp
  map_smul' := by intros; simp

def C : V →ₗ[ℤ] V where
  toFun v := (0,0,v.1)
  map_add' := by intros; simp
  map_smul' := by intros; simp

def D : V →ₗ[ℤ] V where
  toFun v := (0,9*v.2.1,3*v.2.2)
  map_add' := by intros; simp [mul_add]
  map_smul' := by intros; simp [mul_left_comm]

def lattice : Submodule ℤ V where
  carrier := {v | 9 ∣ v.2.1 - v.1 + 3*v.2.2}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    change 9 ∣ x.2.1 - x.1 + 3*x.2.2 at hx
    change 9 ∣ y.2.1 - y.1 + 3*y.2.2 at hy
    simp only [Set.mem_setOf_eq, Prod.fst_add, Prod.snd_add]
    omega
  smul_mem' := by
    intro r x hx
    obtain ⟨t,ht⟩ := (show 9 ∣ x.2.1 - x.1 + 3*x.2.2 from hx)
    refine ⟨r*t, ?_⟩
    simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    calc
      _ = r*(x.2.1 - x.1 + 3*x.2.2) := by ring
      _ = _ := by rw [ht]; ring

theorem grading : Grading D P C (0:ℤ) 9 (3) := by
  constructor <;> intro v <;> simp [D,P,C]

theorem stable (v : V) (_ : v ∈ lattice) : D v ∈ lattice := by
  change 9 ∣ (D v).2.1 - (D v).1 + 3*(D v).2.2
  simp [D]
  omega

theorem mixed (v : V) (hv : v ∈ lattice) : (3:ℤ) • P v - (1:ℤ) • C v ∈ lattice := by
  change 9 ∣ v.2.1 - v.1 + 3*v.2.2 at hv
  let u := (3:ℤ) • P v - (1:ℤ) • C v
  change 9 ∣ u.2.1 - u.1 + 3*u.2.2
  simp [u,P,C]
  omega

theorem ideal_eq : parameterIdeal lattice P = Ideal.span {(9 : ℤ)} := by
  ext r
  rw [mem_parameterIdeal, Ideal.mem_span_singleton]
  constructor
  · intro h
    have hv : ((1,1,0) : V) ∈ lattice := by show (9 : ℤ) ∣ 1 - 1 + 3*0; decide
    have hu := h _ hv
    let u := r • P (1,1,0)
    change 9 ∣ u.2.1 - u.1 + 3*u.2.2 at hu
    simpa [u,P] using hu
  · rintro ⟨b,rfl⟩ v _
    let u := (9*b) • P v
    change 9 ∣ u.2.1 - u.1 + 3*u.2.2
    simp [u,P,mul_assoc]

/-- The mixed operator is integral even though its projector term is not. -/
theorem strict_example : (3 : ℤ) ∉ parameterIdeal lattice P := by
  rw [ideal_eq, Ideal.mem_span_singleton]
  decide

example : (9-3 : ℤ)*3 ∈ parameterIdeal lattice P ∧
    (9-0 : ℤ)*3 ∈ parameterIdeal lattice P :=
  two_denominators grading stable mixed

example : (9:ℤ) ∈ parameterIdeal lattice P :=
  combination_mem (δ := 3) (L := 3) grading stable mixed ⟨-1,1,by decide⟩

example : ∃ a b : ℤ, 9 = a * (9-3) + b * (9-0) :=
  combination_of_dvd (Or.inr (by decide))

open Ideal


private theorem modThree :
    Finite (ℤ ⧸ span {(3 : ℤ)}) ∧ Nat.card (ℤ ⧸ span {(3 : ℤ)}) ≤ 3 := by
  let f : Fin 3 → ℤ ⧸ span {(3 : ℤ)} :=
    fun i => Ideal.Quotient.mk _ (i.val : ℤ)
  have hs : Function.Surjective f := by
    intro y
    obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective y
    refine ⟨⟨(x % 3).toNat, by omega⟩, ?_⟩
    unfold f
    apply Ideal.Quotient.eq.mpr
    apply mem_span_singleton.mpr
    exact ⟨-(x / 3), by dsimp; omega⟩
  exact ⟨Finite.of_surjective f hs, by simpa using Nat.card_le_card_of_surjective f hs⟩


/-- Neither 6 nor 9 divides 3, but their combination gives the sharp bound. -/
theorem three_bound :
    let cls := fun i : ℤ => Ideal.Quotient.mk (span {(9:ℤ)}) (i*3)
    Finite (Set.range cls) ∧ Nat.card (Set.range cls) ≤ 3 := by
  letI := modThree.1
  have hi (i : ℤ) : ∃ z : ℤ, ∀ v ∈ lattice, (i*3) • P v - z • C v ∈ lattice := by
    refine ⟨i, fun v hv => ?_⟩
    simpa only [smul_sub, one_smul, mul_smul] using lattice.smul_mem i (mixed v hv)
  have h := class_bound grading stable ⟨9,ideal_eq⟩ (L := 3) (by decide)
    ⟨-1,1,by decide⟩ (fun i : ℤ => i*3)
    (fun i => Ideal.Quotient.mk (span {(9:ℤ)}) (i*3)) hi
    (fun i j hij => Ideal.Quotient.eq.mpr (ideal_eq ▸ hij))
  exact ⟨h.1,h.2.trans modThree.2⟩

theorem three_exact :
    Nat.card (Set.range (fun i : ℤ => Ideal.Quotient.mk (span {(9:ℤ)}) (i*3))) = 3 := by
  let cls := fun i : ℤ => Ideal.Quotient.mk (span {(9:ℤ)}) (i*3)
  letI : Finite (Set.range cls) := three_bound.1
  let f : Fin 3 → Set.range cls := fun i => ⟨cls i.val, i.val, rfl⟩
  have hf : Function.Injective f := by
    intro i j hij
    have h : cls i.val = cls j.val := congrArg Subtype.val hij
    obtain ⟨k,hk⟩ := mem_span_singleton.mp (Ideal.Quotient.eq.mp h)
    apply Fin.ext
    omega
  exact le_antisymm three_bound.2 (by simpa using Nat.card_le_card_of_injective f hf)

#print axioms three_exact
#print axioms mem_parameterIdeal
#print axioms two_denominators
#print axioms combination_mem
#print axioms combination_of_dvd
#print axioms class_bound
#print axioms strict_example
#print axioms three_bound

end ThreeSlots
