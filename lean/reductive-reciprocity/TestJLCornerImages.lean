import ReductiveReciprocity.JLCornerImages
import Mathlib.Algebra.Module.Prod
import Mathlib.Tactic.Ring

open ReductiveReciprocity.JLTwoDenominators

open ReductiveReciprocity.JLProjectorClasses

open ReductiveReciprocity.JLCornerImages

namespace CornerTest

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
  toFun v := (0,4*v.2.1,2*v.2.2)
  map_add' := by intros; simp [mul_add]
  map_smul' := by intros; simp [mul_left_comm]

def base : Submodule ℤ V where
  carrier := {v | 4 ∣ v.2.1 - v.1 + 2*v.2.2}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    change 4 ∣ x.2.1 - x.1 + 2*x.2.2 at hx
    change 4 ∣ y.2.1 - y.1 + 2*y.2.2 at hy
    simp only [Set.mem_setOf_eq, Prod.fst_add, Prod.snd_add]
    omega
  smul_mem' := by
    intro r x hx
    obtain ⟨t,ht⟩ := (show 4 ∣ x.2.1 - x.1 + 2*x.2.2 from hx)
    refine ⟨r*t, ?_⟩
    simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    calc
      _ = r*(x.2.1 - x.1 + 2*x.2.2) := by ring
      _ = _ := by rw [ht]; ring

theorem grading : Grading D P C (0:ℤ) 4 (2) := by
  constructor <;> intro v <;> simp [D,P,C]

theorem stable (v : V) (_ : v ∈ base) : D v ∈ base := by
  change 4 ∣ (D v).2.1 - (D v).1 + 2*(D v).2.2
  simp [D]
  omega

theorem ideal_eq : parameterIdeal base P = Ideal.span {(4 : ℤ)} := by
  ext r
  rw [mem_parameterIdeal, Ideal.mem_span_singleton]
  constructor
  · intro h
    have hv : ((1,1,0) : V) ∈ base := by show (4 : ℤ) ∣ 1 - 1 + 2*0; decide
    have hu := h _ hv
    let u := r • P (1,1,0)
    change 4 ∣ u.2.1 - u.1 + 2*u.2.2 at hu
    simpa [u,P] using hu
  · rintro ⟨b,rfl⟩ v _
    let u := (4*b) • P v
    change 4 ∣ u.2.1 - u.1 + 2*u.2.2
    simp [u,P,mul_assoc]


open Ideal


private theorem modTwo :
    Finite (ℤ ⧸ span {(2 : ℤ)}) ∧ Nat.card (ℤ ⧸ span {(2 : ℤ)}) ≤ 2 := by
  let f : Fin 2 → ℤ ⧸ span {(2 : ℤ)} :=
    fun i => Ideal.Quotient.mk _ (i.val : ℤ)
  have hs : Function.Surjective f := by
    intro y
    obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective y
    refine ⟨⟨(x % 2).toNat, by omega⟩, ?_⟩
    unfold f
    apply Ideal.Quotient.eq.mpr
    apply mem_span_singleton.mpr
    exact ⟨-(x / 2), by dsimp; omega⟩
  exact ⟨Finite.of_surjective f hs, by simpa using Nat.card_le_card_of_surjective f hs⟩


theorem idem (v : V) : P (P v) = P v := rfl

def param : Bool → ℤ
  | false => 0
  | true => -2

theorem units (i : Bool) : IsUnit (1 + param i) := by
  cases i
  · simp [param]
  · rw [show 1 + param true = (-1:ℤ) by decide]
    exact isUnit_one.neg

/-- On the full module the two parameters have identical images. -/
theorem coincide : lattice (⊤ : Submodule ℤ V) P (param true) =
    lattice (⊤ : Submodule ℤ V) P (param false) := by
  apply (lattice_eq_iff idem (units true) (units false)).mpr
  exact mem_parameterIdeal.mpr (fun _ _ => Submodule.mem_top)

/-- On the skew lattice the same parameters yield distinct images. -/
theorem distinct_images : lattice base P (param true) ≠ lattice base P (param false) := by
  rw [Ne, lattice_eq_iff idem (units true) (units false), ideal_eq, mem_span_singleton]
  decide

theorem c2 (v : V) : C (C v) = 0 := rfl
theorem cp (v : V) : C (P v) = 0 := rfl

theorem images (i : Bool) : ∃ z : ℤ, lattice base P (param i) = cornerImage base C z := by
  cases i
  · refine ⟨0, ?_⟩
    simp only [param,lattice,changeOn,cornerImage,corner,zero_smul,add_zero]
    rfl
  · refine ⟨-1,le_antisymm ?_ ?_⟩
    · intro v hv
      obtain ⟨⟨x,y,z⟩,hw,rfl⟩ := Submodule.mem_map.mp hv
      change 4 ∣ y - x + 2*z at hw
      refine Submodule.mem_map.mpr ⟨(x,-y,z+x), ?_, ?_⟩
      · change 4 ∣ -y - x + 2*(z+x)
        omega
      · ext <;> simp [corner,changeOn,P,C,param]
        ring
    · intro v hv
      obtain ⟨⟨x,y,z⟩,hw,rfl⟩ := Submodule.mem_map.mp hv
      change 4 ∣ y - x + 2*z at hw
      refine Submodule.mem_map.mpr ⟨(x,-y,z-x), ?_, ?_⟩
      · change 4 ∣ -y - x + 2*(z-x)
        omega
      · ext <;> simp [corner,changeOn,P,C,param] <;> ring

theorem actual_count :
    Nat.card (Set.range (fun i => lattice base P (param i))) = 2 := by
  letI := modTwo.1
  obtain ⟨hf,hu⟩ := image_bound idem c2 cp grading stable ⟨4,ideal_eq⟩ (L := 2)
    (by decide) ⟨1,0,by decide⟩ param units images
  letI := hf
  let f : Bool → Set.range (fun i => lattice base P (param i)) :=
    fun i => ⟨_, i, rfl⟩
  have inj : Function.Injective f := by
    intro i j h
    have he : lattice base P (param i) = lattice base P (param j) :=
      congrArg Subtype.val h
    cases i <;> cases j
    · rfl
    · exact (distinct_images he.symm).elim
    · exact (distinct_images he).elim
    · rfl
  exact le_antisymm (hu.trans modTwo.2) (by simpa using Nat.card_le_card_of_injective f inj)

theorem unit_example :
    Nat.card (Set.range (fun i => lattice (⊤ : Submodule ℤ V) P (param i))) = 1 := by
  have gr : Grading P P C (0 : ℤ) 1 0 := by
    constructor <;> intro v <;> simp [P,C]
  apply unit_count idem c2 cp gr (fun _ _ => Submodule.mem_top) (Or.inl (by simp)) param units
  intro i
  refine ⟨0, ?_⟩
  cases i
  · simp only [param,lattice,changeOn,cornerImage,corner,zero_smul,add_zero]
    rfl
  · rw [coincide]
    simp only [param,lattice,changeOn,cornerImage,corner,zero_smul,add_zero]
    rfl

#print axioms corner_inverse
#print axioms inverse_after_projector
#print axioms mixed_of_le
#print axioms image_bound
#print axioms unit_image
#print axioms unit_count
#print axioms images
#print axioms actual_count
#print axioms unit_example

end CornerTest
