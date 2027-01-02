import ReductiveReciprocity.JLProjectorClasses

/-! The two images in §3 of jl-lattice-count. The corner coefficient is
an ambient scalar. Only C² = CP = 0 is used in the cancellation. -/

namespace ReductiveReciprocity.JLCornerImages

open JLTwoDenominators JLProjectorClasses

variable {R K V : Type*} [CommRing R] [CommRing K] [Algebra R K]
  [AddCommGroup V] [Module R V] [Module K V] [IsScalarTower R K V]

def corner (R : Type*) [CommRing R] [Module R V] [Algebra R K] [IsScalarTower R K V]
    (C : V →ₗ[K] V) (z : K) : V →ₗ[R] V :=
  (LinearMap.id + z • C : V →ₗ[K] V).restrictScalars R

def cornerImage (Λ : Submodule R V) (C : V →ₗ[K] V) (z : K) : Submodule R V :=
  Λ.map (corner R C z)

variable {Λ : Submodule R V} {P C D : V →ₗ[K] V} {δ d₀ dₕ dₙ L : R} {z : K}

theorem corner_inverse (hc : ∀ v, C (C v) = 0) (z : K) :
    Function.LeftInverse (corner R C (-z)) (corner R C z) := by
  intro v
  change v + z • C v + (-z) • C (v + z • C v) = v
  rw [map_add, map_smul, hc, smul_zero, add_zero, neg_smul, add_neg_cancel_right]

theorem inverse_after_projector (hcp : ∀ v, C (P v) = 0) (δ : R) (z : K) (v : V) :
    corner R C (-z) (changeOn P δ v) - v = δ • P v - z • C v := by
  change v + δ • P v + (-z) • C (v + δ • P v) - v = _
  rw [map_add, C.map_smul_of_tower, hcp, smul_zero, add_zero, neg_smul,
    add_assoc, add_sub_cancel_left, sub_eq_add_neg]

/-- Inclusion in the corner image already suffices for integrality. -/
theorem mixed_of_le (hc : ∀ v, C (C v) = 0) (hcp : ∀ v, C (P v) = 0)
    (incl : lattice Λ P δ ≤ cornerImage Λ C z) :
    ∀ v ∈ Λ, δ • P v - z • C v ∈ Λ := by
  intro v hv
  have hv' : changeOn P δ v ∈ lattice Λ P δ := Submodule.mem_map.mpr ⟨v,hv,rfl⟩
  obtain ⟨w,hw,he⟩ := Submodule.mem_map.mp (incl hv')
  rw [← inverse_after_projector hcp, ← he, corner_inverse hc z w]
  exact Λ.sub_mem hw hv

variable {ι : Type*}

theorem image_bound [IsDomain R]
    (hp : ∀ v, P (P v) = P v) (hc : ∀ v, C (C v) = 0) (hcp : ∀ v, C (P v) = 0)
    (h : Grading D P C d₀ dₕ dₙ) (stable : ∀ v ∈ Λ, D v ∈ Λ)
    (principal : ∃ g : R, parameterIdeal Λ P = Ideal.span {g})
    (hL : L ≠ 0) [Finite (R ⧸ Ideal.span {L})]
    (comb : ∃ a b : R, L = a * (dₕ - dₙ) + b * (dₕ - d₀))
    (param : ι → R) (units : ∀ i, IsUnit (1 + param i))
    (images : ∀ i, ∃ z : K, lattice Λ P (param i) = cornerImage Λ C z) :
    Finite (Set.range (fun i => lattice Λ P (param i))) ∧
    Nat.card (Set.range (fun i => lattice Λ P (param i))) ≤ Nat.card (R ⧸ Ideal.span {L}) := by
  apply lattice_bound hp h stable principal hL comb param units
  intro i
  obtain ⟨z,hz⟩ := images i
  exact ⟨z, mixed_of_le hc hcp hz.le⟩


/-- A unit grading difference forces the image to equal the base lattice.
This includes the parity sign when 2 is invertible. -/
theorem unit_image
    (hp : ∀ v, P (P v) = P v) (hc : ∀ v, C (C v) = 0) (hcp : ∀ v, C (P v) = 0)
    (h : Grading D P C d₀ dₕ dₙ) (stable : ∀ v ∈ Λ, D v ∈ Λ)
    (gap : IsUnit (dₕ - dₙ) ∨ IsUnit (dₕ - d₀))
    (unit : IsUnit (1 + δ))
    (images : ∃ z : K, lattice Λ P δ = cornerImage Λ C z) :
    lattice Λ P δ = Λ := by
  obtain ⟨z,hz⟩ := images
  have comb : ∃ a b : R, 1 = a * (dₕ - dₙ) + b * (dₕ - d₀) := by
    rcases gap with hl | hr
    · obtain ⟨u,hu⟩ := hl.exists_left_inv
      exact ⟨u,0,by rw [hu,zero_mul,add_zero]⟩
    · obtain ⟨u,hu⟩ := hr.exists_left_inv
      exact ⟨0,u,by rw [hu,zero_mul,zero_add]⟩
  have hm := combination_mem h stable (mixed_of_le hc hcp hz.le) comb
  have he : lattice Λ P δ = lattice Λ P (0:R) :=
    (lattice_eq_iff hp unit (by simp)).mpr (by simpa using hm)
  rw [he]
  simp [lattice,changeOn]

theorem unit_count [Nonempty ι]
    (hp : ∀ v, P (P v) = P v) (hc : ∀ v, C (C v) = 0) (hcp : ∀ v, C (P v) = 0)
    (h : Grading D P C d₀ dₕ dₙ) (stable : ∀ v ∈ Λ, D v ∈ Λ)
    (gap : IsUnit (dₕ - dₙ) ∨ IsUnit (dₕ - d₀))
    (param : ι → R) (units : ∀ i, IsUnit (1 + param i))
    (images : ∀ i, ∃ z : K, lattice Λ P (param i) = cornerImage Λ C z) :
    Nat.card (Set.range (fun i => lattice Λ P (param i))) = 1 := by
  have he : (fun i => lattice Λ P (param i)) = fun _ : ι => Λ :=
    funext fun i => unit_image hp hc hcp h stable gap (units i) (images i)
  rw [he, Set.range_const]
  simp

end ReductiveReciprocity.JLCornerImages
