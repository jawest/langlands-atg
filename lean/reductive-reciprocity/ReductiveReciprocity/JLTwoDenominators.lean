import Mathlib.Algebra.Algebra.Basic
import ReductiveReciprocity.JLParameterIdeal

/-! Two denominators in INNER-SPEH-SHARP-LATTICES §6.
The corner coefficient z may belong to the ambient scalar ring K even when
the lattice only admits R-scalars. Neither P nor C need preserve the lattice. -/

namespace ReductiveReciprocity.JLTwoDenominators

variable {R K V : Type*} [CommRing R] [CommRing K] [Algebra R K]
  [AddCommGroup V] [Module R V] [Module K V] [IsScalarTower R K V]

/-- Scalars that make P integral on Λ. -/
def parameterIdeal (Λ : Submodule R V) (P : V →ₗ[K] V) : Ideal R where
  carrier := {r | ∀ v ∈ Λ, r • P v ∈ Λ}
  zero_mem' := by intro v _; rw [zero_smul]; exact Λ.zero_mem
  add_mem' := by
    intro a b ha hb v hv
    rw [add_smul]
    exact Λ.add_mem (ha v hv) (hb v hv)
  smul_mem' := by
    intro a b hb v hv
    change (a * b) • P v ∈ Λ
    rw [mul_smul]
    exact Λ.smul_mem a (hb v hv)

omit [Algebra R K] [IsScalarTower R K V] in
theorem mem_parameterIdeal {Λ : Submodule R V} {P : V →ₗ[K] V} {r : R} :
    r ∈ parameterIdeal Λ P ↔ ∀ v ∈ Λ, r • P v ∈ Λ := Iff.rfl

/-- The grading has the same eigenvalue on both sides of the projector,
but acts by the last and first eigenvalues on the two sides of the corner. -/
structure Grading (D P C : V →ₗ[K] V) (d₀ dₕ dₙ : R) : Prop where
  leftP : ∀ v, D (P v) = dₕ • P v
  leftC : ∀ v, D (C v) = dₙ • C v
  rightP : ∀ v, P (D v) = dₕ • P v
  rightC : ∀ v, C (D v) = d₀ • C v

variable {Λ : Submodule R V} {D P C : V →ₗ[K] V} {d₀ dₕ dₙ δ L : R} {z : K}

/-- Apply D - dₙ on the left and D - d₀ on the right, separately. -/
theorem two_denominators (h : Grading D P C d₀ dₕ dₙ)
    (stable : ∀ v ∈ Λ, D v ∈ Λ)
    (mixed : ∀ v ∈ Λ, δ • P v - z • C v ∈ Λ) :
    (dₕ - dₙ) * δ ∈ parameterIdeal Λ P ∧
    (dₕ - d₀) * δ ∈ parameterIdeal Λ P := by
  constructor
  · apply mem_parameterIdeal.mpr
    intro v hv
    have hm := mixed v hv
    have ht := Λ.sub_mem (stable _ hm) (Λ.smul_mem dₙ hm)
    rw [map_sub, D.map_smul_of_tower, map_smul, h.leftP, h.leftC, smul_sub,
      smul_comm δ dₕ, smul_comm z dₙ, sub_sub_sub_cancel_right] at ht
    rw [mul_smul, sub_smul]
    exact ht
  · apply mem_parameterIdeal.mpr
    intro v hv
    have ht := Λ.sub_mem (mixed _ (stable v hv)) (Λ.smul_mem d₀ (mixed v hv))
    rw [h.rightP, h.rightC, smul_sub, smul_comm δ dₕ, smul_comm z d₀,
      sub_sub_sub_cancel_right] at ht
    rw [mul_smul, sub_smul]
    exact ht

/-- Any linear combination of the two differences clears the parameter. -/
theorem combination_mem (h : Grading D P C d₀ dₕ dₙ)
    (stable : ∀ v ∈ Λ, D v ∈ Λ)
    (mixed : ∀ v ∈ Λ, δ • P v - z • C v ∈ Λ)
    (comb : ∃ a b : R, L = a * (dₕ - dₙ) + b * (dₕ - d₀)) :
    L * δ ∈ parameterIdeal Λ P := by
  obtain ⟨hl, hr⟩ := two_denominators h stable mixed
  obtain ⟨a,b,rfl⟩ := comb
  rw [add_mul, mul_assoc, mul_assoc b]
  exact (parameterIdeal Λ P).add_mem ((parameterIdeal Λ P).mul_mem_left a hl)
    ((parameterIdeal Λ P).mul_mem_left b hr)

omit [Algebra R K] [IsScalarTower R K V] in
theorem combination_of_dvd (h : (dₕ - dₙ) ∣ L ∨ (dₕ - d₀) ∣ L) :
    ∃ a b : R, L = a * (dₕ - dₙ) + b * (dₕ - d₀) := by
  rcases h with ⟨a,rfl⟩ | ⟨b,rfl⟩
  · exact ⟨a,0, by rw [zero_mul, add_zero, mul_comm]⟩
  · exact ⟨0,b, by rw [zero_mul, zero_add, mul_comm]⟩

/-- The count uses one fixed lattice and projector for the entire family.
No finiteness condition is placed on the input indices. -/
theorem class_bound [IsDomain R] {ι Classes : Type*}
    (h : Grading D P C d₀ dₕ dₙ)
    (stable : ∀ v ∈ Λ, D v ∈ Λ)
    (principal : ∃ g : R, parameterIdeal Λ P = Ideal.span {g})
    (hL : L ≠ 0) [Finite (R ⧸ Ideal.span {L})]
    (comb : ∃ a b : R, L = a * (dₕ - dₙ) + b * (dₕ - d₀))
    (param : ι → R) (classOf : ι → Classes)
    (mixed : ∀ i, ∃ z : K, ∀ v ∈ Λ, param i • P v - z • C v ∈ Λ)
    (same : ∀ i j, param i - param j ∈ parameterIdeal Λ P → classOf i = classOf j) :
    Finite (Set.range classOf) ∧
      Nat.card (Set.range classOf) ≤ Nat.card (R ⧸ Ideal.span {L}) := by
  obtain ⟨g,hg⟩ := principal
  apply JLParameterIdeal.class_count (g := g) hL param classOf
  · intro i
    obtain ⟨u,hu⟩ := mixed i
    rw [← hg]
    exact combination_mem h stable hu comb
  · rw [← hg]
    exact same

end ReductiveReciprocity.JLTwoDenominators
