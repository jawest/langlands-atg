import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Tactic.FinCases

/-! The multiplier line in the second exterior power. -/

noncomputable section
namespace ReductiveReciprocity

open exteriorPower Module
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
variable {B : LinearMap.BilinForm K V}

/-- Regard an alternating bilinear form as a two-variable alternating map. -/
def alternatingPair (h : B.IsAlt) : V [⋀^Fin 2]→ₗ[K] K where
  toFun v := B (v 0) (v 1)
  map_update_add' := by
    intro _ v i x y
    fin_cases i <;> simp [Function.update, B.add_left, B.add_right]
  map_update_smul' := by
    intro _ v i c x
    fin_cases i <;> simp [Function.update, B.smul_left, B.smul_right]
  map_eq_zero_of_eq' := by
    intro v i j eq ne
    fin_cases i <;> fin_cases j <;> simp_all [h.self_eq_zero]

/-- The exterior square contracts to the scalar multiplier line. -/
def contraction (h : B.IsAlt) : ⋀[K]^2 V →ₗ[K] K :=
  alternatingMapLinearEquiv (alternatingPair h)

@[simp] theorem contraction_apply (h : B.IsAlt) (v : Fin 2 → V) :
    contraction h (ιMulti K 2 v) = B (v 0) (v 1) :=
  alternatingMapLinearEquiv_apply_ιMulti _ _

/-- Equivariance for a similitude, pointwise in the acting group. -/
theorem contraction_map (h : B.IsAlt) (g : V ≃ₗ[K] V) (μ : K)
    (sim : ∀ x y, B (g x) (g y) = μ * B x y) (z : ⋀[K]^2 V) :
    contraction h (exteriorPower.map 2 g.toLinearMap z) = μ * contraction h z := by
  have e : (contraction h).comp (exteriorPower.map 2 g.toLinearMap) = μ • contraction h := by
    apply exteriorPower.linearMap_ext
    ext v
    simp [sim]
  exact DFunLike.congr_fun e z

theorem contraction_kernel_map (h : B.IsAlt) (g : V ≃ₗ[K] V) (μ : K)
    (sim : ∀ x y, B (g x) (g y) = μ * B x y) {z : ⋀[K]^2 V}
    (hz : z ∈ LinearMap.ker (contraction h)) :
    exteriorPower.map 2 g.toLinearMap z ∈ LinearMap.ker (contraction h) := by
  rw [LinearMap.mem_ker] at hz ⊢
  rw [contraction_map h g μ sim, hz, mul_zero]

theorem contraction_surjective [Nontrivial V] (h : B.IsAlt) (b : B.Nondegenerate) :
    Function.Surjective (contraction h) := by
  obtain ⟨x, hx⟩ := exists_ne (0 : V)
  obtain ⟨y, hy⟩ := not_forall.mp (mt (b x) hx)
  intro t
  refine ⟨(t / B x y) • ιMulti K 2 ![x, y], ?_⟩
  rw [map_smul, contraction_apply]
  exact div_mul_cancel₀ _ hy

theorem contraction_ne_zero [Nontrivial V] (h : B.IsAlt) (b : B.Nondegenerate) :
    contraction h ≠ 0 := by
  obtain ⟨z, hz⟩ := contraction_surjective h b 1
  intro e
  simp [e] at hz

private def wedge (K : Type*) [Field K] {V : Type*} [AddCommGroup V] [Module K V]
    (x y : V) := ιMulti K 2 ![x, y]

private theorem map_wedge (g : V ≃ₗ[K] V) (x y : V) :
    exteriorPower.map 2 g.toLinearMap (wedge K x y) = wedge K (g x) (g y) := by
  unfold wedge
  rw [map_apply_ιMulti]
  congr 1
  funext i
  fin_cases i <;> rfl

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

omit [DecidableEq ι] in
private theorem wedge_expand_left (e : Basis ι K V) (x y : V) :
    wedge K x y = ∑ i, e.repr x i • wedge K (e i) y := by
  let L := (ιMulti K 2 (M := V)).toMultilinearMap.toLinearMap ![x,y] 0
  have hl (v : V) : L v = wedge K v y := by
    change ιMulti K 2 (Function.update ![x,y] 0 v) = _
    unfold wedge
    congr 1
    funext i
    fin_cases i <;> simp
  simp_rw [← hl, ← map_smul, ← map_sum, e.sum_repr]

omit [DecidableEq ι] in
private theorem wedge_expand_right (e : Basis ι K V) (g : V ≃ₗ[K] V) (x y : V) :
    (∑ i, e.repr (g.symm y) i • wedge K x (g (e i))) = wedge K x y := by
  let L := (ιMulti K 2 (M := V)).toMultilinearMap.toLinearMap ![x,y] 1
  have hl (v : V) : L v = wedge K x v := by
    change ιMulti K 2 (Function.update ![x,y] 1 v) = _
    unfold wedge
    congr 1
    funext i
    fin_cases i <;> simp
  simp_rw [← hl, ← map_smul, ← map_sum, e.sum_repr, LinearEquiv.apply_symm_apply]

/-- The inverse pairing in the exterior square, before dimension normalization. -/
def bivector (b : B.Nondegenerate) (e : Basis ι K V) : ⋀[K]^2 V :=
  ∑ i, wedge K (B.dualBasis b e i) (e i)

private theorem dual_eval (b : B.Nondegenerate) (e : Basis ι K V) (i : ι) (x : V) :
    B (B.dualBasis b e i) x = e.repr x i := by
  haveI := FiniteDimensional.of_fintype_basis e
  rw [LinearMap.BilinForm.dualBasis, Basis.map_apply,
    LinearMap.BilinForm.apply_toDual_symm_apply, Basis.dualBasis_apply]

/-- Independent choices of bases are allowed on the two sides. -/
theorem bivector_map (b : B.Nondegenerate) (e : Basis ι K V) (f : Basis κ K V)
    (g : V ≃ₗ[K] V) (μ : K) (sim : ∀ x y, B (g x) (g y) = μ * B x y) :
    exteriorPower.map 2 g.toLinearMap (bivector b e) = μ • bivector b f := by
  have coeff (i : ι) (j : κ) :
      (B.dualBasis b f).repr (g (B.dualBasis b e i)) j = μ * e.repr (g.symm (f j)) i := by
    rw [B.dualBasis_repr_apply, ← dual_eval b e]
    simpa using sim (B.dualBasis b e i) (g.symm (f j))
  unfold bivector
  rw [map_sum]
  simp_rw [map_wedge, wedge_expand_left (B.dualBasis b f) (g _) _, coeff, mul_smul]
  rw [Finset.sum_comm]
  simp_rw [← Finset.smul_sum, wedge_expand_right]

theorem bivector_independent (b : B.Nondegenerate) (e : Basis ι K V) (f : Basis κ K V) :
    bivector b e = bivector b f := by
  have h := bivector_map b e f (LinearEquiv.refl K V) 1 (by simp)
  change exteriorPower.map 2 LinearMap.id _ = _ at h
  simpa using h

theorem contraction_bivector (h : B.IsAlt) (b : B.Nondegenerate) (e : Basis ι K V) :
    contraction h (bivector b e) = (Fintype.card ι : K) := by
  simp [bivector, wedge, B.apply_dualBasis_left]

variable [FiniteDimensional K V]

/-- Dimension-normalized inverse bivector, independent of the chosen basis. -/
def multiplierSection (b : B.Nondegenerate) : K →ₗ[K] ⋀[K]^2 V :=
  LinearMap.toSpanSingleton K _ ((finrank K V : K)⁻¹ • bivector b (finBasis K V))

theorem multiplierSection_apply (b : B.Nondegenerate) (e : Basis ι K V) (t : K) :
    multiplierSection b t = t • ((finrank K V : K)⁻¹ • bivector b e) := by
  rw [← bivector_independent b (finBasis K V) e]
  rfl

theorem multiplierSection_map (b : B.Nondegenerate) (g : V ≃ₗ[K] V) (μ : K)
    (sim : ∀ x y, B (g x) (g y) = μ * B x y) (t : K) :
    exteriorPower.map 2 g.toLinearMap (multiplierSection b t) = multiplierSection b (μ * t) := by
  let e := finBasis K V
  rw [multiplierSection_apply b e, multiplierSection_apply b e, map_smul, map_smul,
    bivector_map b e e g μ sim, smul_comm _ μ, smul_comm t μ, mul_smul]

variable [Nontrivial V] [CharZero K]

theorem contraction_section (h : B.IsAlt) (b : B.Nondegenerate) (t : K) :
    contraction h (multiplierSection b t) = t := by
  have hn : (finrank K V : K) ≠ 0 := Nat.cast_ne_zero.mpr finrank_pos.ne'
  rw [multiplierSection_apply b (finBasis K V), map_smul, map_smul, contraction_bivector,
    Fintype.card_fin, smul_eq_mul, smul_eq_mul, inv_mul_cancel₀ hn, mul_one]

theorem multiplierSection_injective (h : B.IsAlt) (b : B.Nondegenerate) :
    Function.Injective (multiplierSection b) :=
  Function.LeftInverse.injective (contraction_section h b)

theorem multiplier_complement (h : B.IsAlt) (b : B.Nondegenerate) :
    IsCompl (LinearMap.ker (contraction h)) (LinearMap.range (multiplierSection b)) := by
  constructor
  · rw [Submodule.disjoint_def]
    rintro _ hx ⟨t, rfl⟩
    rw [LinearMap.mem_ker, contraction_section] at hx
    rw [hx, map_zero]
  · rw [codisjoint_iff, eq_top_iff]
    intro z _
    apply Submodule.mem_sup.mpr
    refine ⟨z - multiplierSection b (contraction h z), ?_, _, ⟨contraction h z, rfl⟩,
      sub_add_cancel _ _⟩
    rw [LinearMap.mem_ker, map_sub, contraction_section, sub_self]

end ReductiveReciprocity
