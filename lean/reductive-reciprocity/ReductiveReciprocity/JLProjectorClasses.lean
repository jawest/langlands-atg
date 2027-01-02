import ReductiveReciprocity.JLTwoDenominators
import Mathlib.Tactic.Ring

/-! Images under a unit change on one projector summand, as in §6 of
INNER-SPEH-SHARP-LATTICES. We count actual submodules, with no choice
of isomorphism relation or congruence hypothesis on the family. -/

namespace ReductiveReciprocity.JLProjectorClasses

open JLTwoDenominators

variable {R K V : Type*} [CommRing R] [CommRing K] [Algebra R K]
  [AddCommGroup V] [Module R V] [Module K V] [IsScalarTower R K V]

def changeOn (P : V →ₗ[K] V) (a : R) : V →ₗ[R] V :=
  LinearMap.id + a • P.restrictScalars R

def lattice (Λ : Submodule R V) (P : V →ₗ[K] V) (a : R) : Submodule R V :=
  Λ.map (changeOn P a)

variable {Λ : Submodule R V} {P : V →ₗ[K] V} {a b u : R}

theorem compose (hp : ∀ v, P (P v) = P v) (a b : R) (v : V) :
    changeOn P a (changeOn P b v) = changeOn P (b + a * (1+b)) v := by
  change (v + b • P v) + a • P (v + b • P v) = v + (b + a * (1+b)) • P v
  rw [map_add, P.map_smul_of_tower, hp, add_assoc, add_smul, mul_smul, add_smul, one_smul]

/-- If u inverts 1+b, the inverse change has parameter u-1. -/
theorem inverse (hp : ∀ v, P (P v) = P v) (hu : u * (1+b) = 1) :
    Function.LeftInverse (changeOn P (u-1)) (changeOn P b) ∧
    Function.RightInverse (changeOn P (u-1)) (changeOn P b) := by
  have hz : b + (u-1)*(1+b) = 0 := by rw [sub_mul, hu, one_mul]; ring
  have hz' : u-1 + b*(1+(u-1)) = 0 := by
    rw [show u-1 + b*(1+(u-1)) = b + (u-1)*(1+b) by ring, hz]
  constructor
  · intro v
    rw [compose hp, hz]
    simp [changeOn]
  · intro v
    rw [compose hp, hz']
    simp [changeOn]

theorem relative_change (hp : ∀ v, P (P v) = P v) (hu : u * (1+b) = 1)
    (a : R) (v : V) :
    changeOn P (u-1) (changeOn P a v) = v + u • ((a-b) • P v) := by
  have he : a + (u-1)*(1+a) = u*(a-b) := by
    calc
      _ = u*(a-b) + (u*(1+b)-1) := by ring
      _ = _ := by rw [hu, sub_self, add_zero]
  rw [compose hp, he, ← mul_smul]
  rfl

/-- Inclusion already detects the ideal, using only the target unit. -/
theorem lattice_le_iff (hp : ∀ v, P (P v) = P v) (hb : IsUnit (1+b)) :
    lattice Λ P a ≤ lattice Λ P b ↔ a-b ∈ parameterIdeal Λ P := by
  obtain ⟨u,hu⟩ := hb.exists_left_inv
  obtain ⟨hl,hr⟩ := inverse hp hu
  constructor
  · intro h
    apply mem_parameterIdeal.mpr
    intro v hv
    obtain ⟨w,hw,hwv⟩ := Submodule.mem_map.mp
      (h (Submodule.mem_map.mpr ⟨v,hv,rfl⟩ : changeOn P a v ∈ lattice Λ P a))
    have he := relative_change hp hu a v
    rw [← hwv, hl w] at he
    have hm := Λ.sub_mem hw hv
    rw [he, add_sub_cancel_left] at hm
    have hm' := Λ.smul_mem (1+b) hm
    rw [← mul_smul, mul_comm _ u, hu, one_smul] at hm'
    exact hm'
  · intro h v hv
    obtain ⟨w,hw,rfl⟩ := Submodule.mem_map.mp hv
    refine Submodule.mem_map.mpr ⟨changeOn P (u-1) (changeOn P a w), ?_, hr _⟩
    rw [relative_change hp hu]
    exact Λ.add_mem hw (Λ.smul_mem u (mem_parameterIdeal.mp h w hw))

theorem lattice_eq_iff (hp : ∀ v, P (P v) = P v)
    (ha : IsUnit (1+a)) (hb : IsUnit (1+b)) :
    lattice Λ P a = lattice Λ P b ↔ a-b ∈ parameterIdeal Λ P := by
  refine ⟨fun h => (lattice_le_iff hp hb).mp h.le, fun h =>
    le_antisymm ((lattice_le_iff hp hb).mpr h) ((lattice_le_iff hp ha).mpr ?_)⟩
  simpa only [neg_sub] using (parameterIdeal Λ P).neg_mem h

/-- Count the distinct image submodules themselves for any indexing type. -/
theorem lattice_bound [IsDomain R] {ι : Type*}
    {D C : V →ₗ[K] V} {d₀ dₕ dₙ L : R}
    (hp : ∀ v, P (P v) = P v)
    (h : Grading D P C d₀ dₕ dₙ) (stable : ∀ v ∈ Λ, D v ∈ Λ)
    (principal : ∃ g : R, parameterIdeal Λ P = Ideal.span {g})
    (hL : L ≠ 0) [Finite (R ⧸ Ideal.span {L})]
    (comb : ∃ a b : R, L = a * (dₕ - dₙ) + b * (dₕ - d₀))
    (param : ι → R) (units : ∀ i, IsUnit (1 + param i))
    (mixed : ∀ i, ∃ z : K, ∀ v ∈ Λ, param i • P v - z • C v ∈ Λ) :
    Finite (Set.range (fun i => lattice Λ P (param i))) ∧
    Nat.card (Set.range (fun i => lattice Λ P (param i))) ≤ Nat.card (R ⧸ Ideal.span {L}) :=
  class_bound h stable principal hL comb param (fun i => lattice Λ P (param i))
    mixed (fun i j => (lattice_eq_iff hp (units i) (units j)).mpr)

end ReductiveReciprocity.JLProjectorClasses
