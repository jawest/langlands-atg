import PGLDecorated.ArchSlice
import PGLDecorated.CapelliAlgebra

/-!
# Radial slices from the pinned `centreFinite` (N1 general, N2, N4 of the subquotient audit)

This file discharges `RadialSlice P` for every pinned `Rep`, using only:
* the pinned `SmFin.smooth` chart;
* the pinned `Stable P.V` (from `IrrSub`);
* the pinned `IsAut.centreFinite` Capelli witness.

So `TrivCC` holds for every pinned subquotient with Flath data and the cofinite determinant test
(`trivCC_of_det_one_subquotient`).

* **Factorisation (`placeι`, `ipe_eq`).** `infinitePlaceEmbedding w e = jArch ∘ emb (placeι w e)`,
  with `placeι w e x = ringEquiv_mixedSpace (Pi.single w (e.symm x))`. This is continuous when
  `e.symm` is (`archFactor_of_continuous_symm`).
* **N1/N2 (`exists_lie_linear`).** For a `SmFin` function `ψ`, the curve `t ↦ ψ(g j(exp tX))` has
  derivative `L X` at `0`, with `L` real-linear in `X`.
  - Hence `lie j X` is `ℂ`-linear on `SmFin` functions (`lie_add`, `lie_smul`).
  - Hence `lie j X ψ g` is real-linear in `X`.
* **Conjugation (`lie_conj`).** `lie j_{ē} X = lie j_e X̄`, by `map_exp`.
* **N3 on `V`.** The `elementaryLieDerivative`s restrict to `ℂ`-linear endomorphisms of `V`.
  - The pinned `capelli` foldr is the abstract `capOp` of `CapelliAlgebra.lean` (`capelli_eq_capOp`).
  - So `∑_b elementaryLieDerivative j b b ψ ∈ U` for any Capelli-stable `U` and `ψ ∈ U ⊓ V`
    (`sum_eld_mem`).
* **N4.**
  - At a real place the sum is `lie j 1`.
  - At a complex place, the sums for `e` and `ē` add to `lie j_e 1` (`lie_one_mem`).
  - Finally `lie j_c 1 = radD c` for the canonical identification (`radD_eq_lie`).
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField NumberField.InfinitePlace NumberField.InfinitePlace.Completion IsDedekindDomain Filter Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence MainClauses.ArithmeticGeometry

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-! ### Factorisation of the place embeddings through `jArch` -/

section factor

variable {𝕜 : Type} [RCLike 𝕜]

/-- `Pi.single` into the infinite adele ring, at its own type. -/
def adSingle (w : InfinitePlace F) (y : w.Completion) : InfiniteAdeleRing F :=
  Pi.single (M := fun w : InfinitePlace F => w.Completion) w y

omit [NumberField F] in
lemma adSingle_mul (w : InfinitePlace F) (x y : w.Completion) :
    adSingle w (x * y) = adSingle w x * adSingle w y := Pi.single_mul _ _ _

omit [NumberField F] in
lemma adSingle_add (w : InfinitePlace F) (x y : w.Completion) :
    adSingle w (x + y) = adSingle w x + adSingle w y := Pi.single_add _ _ _

omit [NumberField F] in
lemma adSingle_zero (w : InfinitePlace F) : adSingle w 0 = 0 := Pi.single_zero _

/-- The coordinate embedding `𝕜 → ℝ^{r₁} × ℂ^{r₂}` at the place `w`, via `e`. -/
def placeι (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜) : 𝕜 →ₙ+* InfiniteAdeleSpace F where
  toFun x := InfiniteAdeleRing.ringEquiv_mixedSpace F (adSingle w (e.symm x))
  map_mul' x y := by simp only [map_mul, adSingle_mul]
  map_zero' := by simp only [map_zero, adSingle_zero]
  map_add' x y := by simp only [map_add, adSingle_add]

section embfun
variable {A B C : Type} [CommRing A] [CommRing B] [CommRing C]

lemma emb_comp (ι₁ : A →ₙ+* B) (ι₂ : B →ₙ+* C) (h : GL (Fin n) A) :
    emb ι₂ (emb ι₁ h) = emb (ι₂.comp ι₁) h := by
  ext a b
  simp [emb, Matrix.map_apply]

lemma map_eq_emb (f : A →+* B) (h : GL (Fin n) A) :
    GeneralLinearGroup.map f h = emb (f : A →ₙ+* B) h := by
  ext a b
  show f ((h : Matrix (Fin n) (Fin n) A) a b) = (1 : Matrix (Fin n) (Fin n) B) a b +
    f ((h : Matrix (Fin n) (Fin n) A) a b - (1 : Matrix (Fin n) (Fin n) A) a b)
  rw [map_sub]
  by_cases hab : a = b <;> simp [Matrix.one_apply, hab]

end embfun

lemma ipe_eq (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜) (h : GL (Fin n) 𝕜) :
    infinitePlaceEmbedding w e h = jArch (emb (placeι w e) h) := by
  unfold infinitePlaceEmbedding jArch
  refine Eq.trans (congrArg (fun κ : 𝕜 →ₙ+* Ad F => emb κ h) ?_) (emb_comp _ _ h).symm
  ext y : 1
  show _ = ((InfiniteAdeleRing.ringEquiv_mixedSpace F).symm ((InfiniteAdeleRing.ringEquiv_mixedSpace F)
    (adSingle w (e.symm y))), 0)
  rw [RingEquiv.symm_apply_apply]
  rfl

/-- `j` factors through `jArch` along a continuous coordinate embedding. -/
def ArchFactor (j : GL (Fin n) 𝕜 →* G F n) : Prop :=
  ∃ ι : 𝕜 →ₙ+* InfiniteAdeleSpace F, Continuous ι ∧ ∀ h, j h = jArch (emb ι h)

omit [NumberField F] in
lemma continuous_ringEquiv_mixedSpace :
    Continuous (InfiniteAdeleRing.ringEquiv_mixedSpace F) := by
  have : (InfiniteAdeleRing.ringEquiv_mixedSpace F : InfiniteAdeleRing F → mixedEmbedding.mixedSpace F) =
      fun x => (fun v => extensionEmbeddingOfIsReal v.2 (x v.1), fun v => extensionEmbedding v.1 (x v.1)) := by
    funext x; exact InfiniteAdeleRing.ringEquiv_mixedSpace_apply F x
  rw [this]
  refine Continuous.prodMk (continuous_pi fun v => ?_) (continuous_pi fun v => ?_)
  · exact (isometry_extensionEmbeddingOfIsReal v.2).continuous.comp (continuous_apply _)
  · exact (isometry_extensionEmbedding v.1).continuous.comp (continuous_apply _)

lemma archFactor_of_continuous_symm (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜) (he : Continuous e.symm) :
    ArchFactor (n := n) (infinitePlaceEmbedding w e) :=
  ⟨placeι w e, continuous_ringEquiv_mixedSpace.comp ((continuous_single w).comp he), ipe_eq w e⟩

end factor

/-! ### Conjugate identifications -/

lemma ipe_conj (w : InfinitePlace F) (e : w.Completion ≃+* ℂ) (h : GL (Fin n) ℂ) :
    infinitePlaceEmbedding w (e.trans starRingAut) h =
      infinitePlaceEmbedding w e (GeneralLinearGroup.map (starRingEnd ℂ) h) := by
  unfold infinitePlaceEmbedding
  rw [map_eq_emb, emb_comp]
  rfl

/-! ### N1/N2: the Lie derivative is a linear functional of the direction -/

section lin

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {𝕜 : Type} [RCLike 𝕜]

lemma hasDerivAt_exp_real_smul (X : Matrix (Fin n) (Fin n) 𝕜) :
    HasDerivAt (fun t : ℝ => NormedSpace.exp ((t : 𝕜) • X)) X 0 := by
  have h := hasDerivAt_exp_smul_const (𝕂 := ℝ) X (0 : ℝ)
  rw [zero_smul, NormedSpace.exp_zero, one_mul] at h
  have e : (fun t : ℝ => NormedSpace.exp ((t : 𝕜) • X)) = fun t : ℝ => NormedSpace.exp (t • X) :=
    funext fun t => by rw [RCLike.real_smul_eq_coe_smul (K := 𝕜)]
  rw [e]
  exact h

/-- **N1/N2.** For `ψ` with a pinned smooth chart, the Lie curve has derivative `L X` at `0`, with `L`
real-linear in the direction `X`. -/
theorem exists_lie_linear {j : GL (Fin n) 𝕜 →* G F n} (hj : ArchFactor j) {ψ : AdelicFunction F n}
    (hψ : SmFin ψ) (g : G F n) :
    ∃ L : Matrix (Fin n) (Fin n) 𝕜 →ₗ[ℝ] ℂ, ∀ X,
      HasDerivAt (fun t : ℝ => ψ (g * j (Matrix.isUnit_exp ((t : 𝕜) • X)).unit)) (L X) 0 := by
  obtain ⟨ι, hι, hjι⟩ := hj
  obtain ⟨Φ, hΦ, hΦeq⟩ := hψ.smooth g
  set ιL : 𝕜 →L[ℝ] InfiniteAdeleSpace F := (ι : 𝕜 →+ InfiniteAdeleSpace F).toRealLinearMap hι
  let mapL : Matrix (Fin n) (Fin n) 𝕜 →ₗ[ℝ] (Fin n → Fin n → InfiniteAdeleSpace F) :=
    { toFun := fun X a b => ιL (X a b)
      map_add' := fun X Y => by funext a b; exact map_add ιL _ _
      map_smul' := fun r X => by funext a b; exact map_smul ιL r (X a b) }
  refine ⟨(fderiv ℝ Φ (1 : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F))).toLinearMap.comp mapL, fun X => ?_⟩
  set γ : ℝ → (Fin n → Fin n → InfiniteAdeleSpace F) := fun t a b =>
    (1 : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)) a b +
      (ιL (NormedSpace.exp ((t : 𝕜) • X) a b) - ιL ((1 : Matrix (Fin n) (Fin n) 𝕜) a b))
  have hcurve : (fun t : ℝ => ψ (g * j (Matrix.isUnit_exp ((t : 𝕜) • X)).unit)) = Φ ∘ γ := by
    funext t
    rw [Function.comp_apply, hjι, hΦeq]
    congr 1
    funext a b
    show (1 : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)) a b +
      ι ((NormedSpace.exp ((t : 𝕜) • X) - 1) a b) = _
    rw [Matrix.sub_apply, map_sub]
    rfl
  have hγ0 : γ 0 = (1 : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)) := by
    funext a b
    simp only [γ, RCLike.ofReal_zero, zero_smul, NormedSpace.exp_zero, sub_self, add_zero]
  have hγ : HasDerivAt γ (mapL X) 0 := by
    refine hasDerivAt_pi.2 fun a => hasDerivAt_pi.2 fun b => ?_
    let ent : Matrix (Fin n) (Fin n) 𝕜 →L[ℝ] 𝕜 := LinearMap.toContinuousLinearMap
      { toFun := fun A => A a b, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
    have h1 : HasDerivAt (fun t : ℝ => ιL (NormedSpace.exp ((t : 𝕜) • X) a b)) (ιL (X a b)) 0 :=
      (ιL.comp ent).hasFDerivAt.comp_hasDerivAt (0 : ℝ) (hasDerivAt_exp_real_smul X)
    exact (h1.sub_const _).const_add _
  have hopen : IsOpen {x : Fin n → Fin n → InfiniteAdeleSpace F | IsUnit (Matrix.of x).det} :=
    isOpen_isUnit_mixed.preimage (Continuous.matrix_det continuous_id)
  have hmem : ((1 : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)) : Fin n → Fin n → InfiniteAdeleSpace F) ∈
      {x : Fin n → Fin n → InfiniteAdeleSpace F | IsUnit (Matrix.of x).det} := by
    show IsUnit (1 : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)).det
    rw [Matrix.det_one]; exact isUnit_one
  have hΦd : DifferentiableAt ℝ Φ (1 : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)) :=
    (hΦ.contDiffAt (hopen.mem_nhds hmem)).differentiableAt (by simp)
  rw [hcurve]
  rw [← hγ0] at hΦd
  have := hΦd.hasFDerivAt.comp_hasDerivAt (0 : ℝ) hγ
  rw [hγ0] at this
  exact this

lemma lie_eq_of_hasDerivAt {j : GL (Fin n) 𝕜 →* G F n} {ψ : AdelicFunction F n} {g : G F n}
    {L : Matrix (Fin n) (Fin n) 𝕜 →ₗ[ℝ] ℂ}
    (hL : ∀ X, HasDerivAt (fun t : ℝ => ψ (g * j (Matrix.isUnit_exp ((t : 𝕜) • X)).unit)) (L X) 0)
    (X : Matrix (Fin n) (Fin n) 𝕜) : lie j X ψ g = L X :=
  (hL X).deriv

/-- **N2 (additivity in the function).** -/
theorem lie_add {j : GL (Fin n) 𝕜 →* G F n} (hj : ArchFactor j) {ψ₁ ψ₂ : AdelicFunction F n}
    (h₁ : SmFin ψ₁) (h₂ : SmFin ψ₂) (X : Matrix (Fin n) (Fin n) 𝕜) :
    lie j X (ψ₁ + ψ₂) = lie j X ψ₁ + lie j X ψ₂ := by
  funext g
  obtain ⟨L₁, hL₁⟩ := exists_lie_linear hj h₁ g
  obtain ⟨L₂, hL₂⟩ := exists_lie_linear hj h₂ g
  rw [Pi.add_apply, lie_eq_of_hasDerivAt hL₁, lie_eq_of_hasDerivAt hL₂]
  exact ((hL₁ X).add (hL₂ X)).deriv

/-- **N2 (homogeneity in the function).** -/
theorem lie_smul {j : GL (Fin n) 𝕜 →* G F n} (hj : ArchFactor j) {ψ : AdelicFunction F n}
    (hψ : SmFin ψ) (c : ℂ) (X : Matrix (Fin n) (Fin n) 𝕜) :
    lie j X (c • ψ) = c • lie j X ψ := by
  funext g
  obtain ⟨L, hL⟩ := exists_lie_linear hj hψ g
  rw [Pi.smul_apply, lie_eq_of_hasDerivAt hL, smul_eq_mul]
  exact ((hL X).const_mul c).deriv

lemma exp_map_conj (X : Matrix (Fin n) (Fin n) ℂ) (t : ℝ) :
    (NormedSpace.exp ((t : ℂ) • X)).map (starRingEnd ℂ) = NormedSpace.exp ((t : ℂ) • X.map (starRingEnd ℂ)) := by
  have hc : Continuous fun M : Matrix (Fin n) (Fin n) ℂ => M.map (starRingEnd ℂ) :=
    Continuous.matrix_map (m := Fin n) (n := Fin n) continuous_id Complex.continuous_conj
  have h := NormedSpace.map_exp ((starRingEnd ℂ).mapMatrix (m := Fin n)) (by exact hc) ((t : ℂ) • X)
  rw [RingHom.mapMatrix_apply, RingHom.mapMatrix_apply] at h
  have hX : ((t : ℂ) • X).map (starRingEnd ℂ) = (t : ℂ) • X.map (starRingEnd ℂ) := by
    ext a b; simp [Complex.conj_ofReal]
  rw [hX] at h
  exact h

/-- **Conjugation.** `lie j_{ē} X = lie j_e X̄`; an identity of curves, no differentiability used. -/
theorem lie_conj (w : InfinitePlace F) (e : w.Completion ≃+* ℂ) (X : Matrix (Fin n) (Fin n) ℂ)
    (ψ : AdelicFunction F n) :
    lie (infinitePlaceEmbedding w (e.trans starRingAut)) X ψ =
      lie (infinitePlaceEmbedding w e) (X.map (starRingEnd ℂ)) ψ := by
  funext g
  simp only [lie]
  congr 1
  funext t
  rw [ipe_conj]
  congr 3
  ext a b
  exact congrFun (congrFun (exp_map_conj X t) a) b

end lin

/-! ### N3 on `V`: the elementary Lie derivatives as endomorphisms -/

section endo

variable {𝕜 : Type} [RCLike 𝕜]

/-- Lie-stability of a subspace along `j`. -/
def LieStable (j : GL (Fin n) 𝕜 →* G F n) (V : Submodule ℂ (AdelicFunction F n)) : Prop :=
  ∀ X, ∀ φ ∈ V, lie j X φ ∈ V

lemma eld_eq (j : GL (Fin n) 𝕜 →* G F n) (a b : Fin n) (φ : AdelicFunction F n) :
    elementaryLieDerivative j a b φ =
      ((Module.finrank ℝ 𝕜 : ℂ)⁻¹) • (lie j (single a b 1) φ - Complex.I • lie j (single a b RCLike.I) φ) := by
  funext g
  simp [elementaryLieDerivative, div_eq_inv_mul]

lemma eld_mem {j : GL (Fin n) 𝕜 →* G F n} {V : Submodule ℂ (AdelicFunction F n)} (hV : LieStable j V)
    (a b : Fin n) {φ : AdelicFunction F n} (hφ : φ ∈ V) : elementaryLieDerivative j a b φ ∈ V := by
  rw [eld_eq]
  exact V.smul_mem _ (V.sub_mem (hV _ _ hφ) (V.smul_mem _ (hV _ _ hφ)))

/-- `elementaryLieDerivative j a b` as a `ℂ`-linear endomorphism of `V`. -/
def eldOp {j : GL (Fin n) 𝕜 →* G F n} (hj : ArchFactor j) {V : Submodule ℂ (AdelicFunction F n)}
    (hVs : ∀ φ ∈ V, SmFin φ) (hV : LieStable j V) (a b : Fin n) : Module.End ℂ V where
  toFun φ := ⟨elementaryLieDerivative j a b φ, eld_mem hV a b φ.2⟩
  map_add' φ₁ φ₂ := by
    ext1
    simp only [Submodule.coe_add, eld_eq, lie_add hj (hVs _ φ₁.2) (hVs _ φ₂.2)]
    module
  map_smul' c φ := by
    ext1
    simp only [Submodule.coe_smul, eld_eq, lie_smul hj (hVs _ φ.2), RingHom.id_apply]
    module

lemma capelli_foldr {j : GL (Fin n) 𝕜 →* G F n} (hj : ArchFactor j) {V : Submodule ℂ (AdelicFunction F n)}
    (hVs : ∀ φ ∈ V, SmFin φ) (hV : LieStable j V) (σ : Equiv.Perm (Fin n)) (u : ℂ) (l : List (Fin n))
    (φ : V) :
    List.foldr (fun b f x => elementaryLieDerivative j (σ b) b f x +
        if σ b = b then (u + ((n : ℂ) - 1) / 2 - b.val) * f x else 0) (φ : AdelicFunction F n) l =
      ((l.map fun b => eldOp hj hVs hV (σ b) b +
        if σ b = b then algebraMap ℂ (Module.End ℂ V) (u + capShift n b) else 0).prod φ : V) := by
  induction l with
  | nil => simp
  | cons b l ih =>
    rw [List.foldr_cons, ih, List.map_cons, List.prod_cons, Module.End.mul_apply]
    funext x
    simp only [LinearMap.add_apply]
    split_ifs with hb
    · simp only [Submodule.coe_add, Pi.add_apply, Module.algebraMap_end_apply, Submodule.coe_smul,
        Pi.smul_apply, smul_eq_mul, capShift]
      rw [add_sub_assoc]; rfl
    · simp only [LinearMap.zero_apply, add_zero]; rfl

/-- **N3 on `V`.** The pinned `capelli` is the abstract Capelli operator on `V`. -/
theorem capelli_eq_capOp {j : GL (Fin n) 𝕜 →* G F n} (hj : ArchFactor j) {V : Submodule ℂ (AdelicFunction F n)}
    (hVs : ∀ φ ∈ V, SmFin φ) (hV : LieStable j V) (u : ℂ) (φ : V) :
    capelli j u (φ : AdelicFunction F n) = (capOp (eldOp hj hVs hV) u φ : V) := by
  funext g
  simp only [capelli, capOp, LinearMap.sum_apply, Finset.sum_apply, Submodule.coe_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [Module.End.mul_apply, Module.End.intCast_apply, Submodule.coe_smul_of_tower, Pi.smul_apply,
    ← capelli_foldr hj hVs hV σ u, zsmul_eq_mul]

/-- **N3 + N3′.** For a Capelli-stable `U`, `∑_b elementaryLieDerivative j b b ψ ∈ U` whenever
`ψ ∈ U ⊓ V`. -/
theorem sum_eld_mem {j : GL (Fin n) 𝕜 →* G F n} (hj : ArchFactor j) {V : Submodule ℂ (AdelicFunction F n)}
    (hVs : ∀ φ ∈ V, SmFin φ) (hV : LieStable j V) (hn : 0 < n) {U : Submodule ℂ (AdelicFunction F n)}
    (hU : ∀ u, ∀ ψ ∈ U, capelli j u ψ ∈ U) {ψ : AdelicFunction F n} (hψU : ψ ∈ U) (hψV : ψ ∈ V) :
    ∑ b, elementaryLieDerivative j b b ψ ∈ U := by
  set E := eldOp hj hVs hV
  have hsum : ∀ u : ℂ, ∑ k ∈ Finset.range (n + 1), u ^ k • (((capPoly E).coeff k ⟨ψ, hψV⟩ : V) :
      AdelicFunction F n) ∈ U := fun u => by
    have h := hU u ψ hψU
    rw [show ψ = ((⟨ψ, hψV⟩ : V) : AdelicFunction F n) from rfl, capelli_eq_capOp hj hVs hV u, capOp_eq_sum] at h
    simpa [LinearMap.sum_apply, Finset.sum_apply, Submodule.coe_sum] using h
  have := mem_of_forall_sum_mem U (n + 1) _ hsum (n - 1) (by omega)
  rw [capPoly_coeff_pred E hn] at this
  simpa [E, eldOp, LinearMap.sum_apply, Finset.sum_apply, Submodule.coe_sum] using this

end endo

/-! ### N4: radial stability of `U ⊓ V` -/

section N4

lemma smFin_V (P : Rep F n) : ∀ φ ∈ P.V, SmFin φ := fun φ hφ => (P.aut φ hφ).toSmFin

lemma lieStable_V_real (P : Rep F n) (w : InfinitePlace F) (e : w.Completion ≃+* ℝ) :
    LieStable (infinitePlaceEmbedding w e) P.V := fun X φ hφ => ((P.irr.2.1 φ hφ).1 w).1 e X

lemma lieStable_V_complex (P : Rep F n) (w : InfinitePlace F) (e : w.Completion ≃+* ℂ) (he : Continuous e) :
    LieStable (infinitePlaceEmbedding w e) P.V := fun X φ hφ => ((P.irr.2.1 φ hφ).1 w).2 e he X

omit [NumberField F] in
lemma sum_single_diag {𝕜 : Type} [RCLike 𝕜] (c : 𝕜) :
    ∑ b : Fin n, Matrix.single b b c = c • (1 : Matrix (Fin n) (Fin n) 𝕜) := by
  ext a b
  simp only [Matrix.sum_apply, Matrix.single_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
  by_cases hab : a = b
  · subst hab; simp
  · rw [Finset.sum_eq_zero fun x _ => ite_eq_right fun h => hab (h.1.symm.trans h.2)]
    simp [hab]

omit [NumberField F] in
lemma single_map_conj (a b : Fin n) (c : ℂ) :
    (Matrix.single a b c).map (starRingEnd ℂ) = Matrix.single a b (starRingEnd ℂ c) := by
  ext x y
  simp only [Matrix.map_apply, Matrix.single_apply]
  split_ifs <;> simp

/-- **N4, real place.** -/
theorem lie_one_mem_real (P : Rep F n) (hn : 0 < n) (w : InfinitePlace F) (hw : w.IsReal)
    {U : Submodule ℂ (AdelicFunction F n)}
    (hU : ∀ u, ∀ ψ ∈ U, capelli (infinitePlaceEmbedding w (ringEquivRealOfIsReal hw)) u ψ ∈ U)
    {ψ : AdelicFunction F n} (hψU : ψ ∈ U) (hψV : ψ ∈ P.V) :
    lie (infinitePlaceEmbedding w (ringEquivRealOfIsReal hw)) 1 ψ ∈ U := by
  set e := ringEquivRealOfIsReal hw
  have hj : ArchFactor (n := n) (infinitePlaceEmbedding w e) :=
    archFactor_of_continuous_symm w e (by exact (isometryEquivRealOfIsReal hw).symm.continuous)
  have h := sum_eld_mem hj (smFin_V P) (lieStable_V_real P w e) hn hU hψU hψV
  convert h using 1
  funext g
  obtain ⟨L, hL⟩ := exists_lie_linear hj (smFin_V P ψ hψV) g
  simp only [Finset.sum_apply, elementaryLieDerivative, lie_eq_of_hasDerivAt hL, RCLike.I_to_real,
    Matrix.single_zero, map_zero, mul_zero, sub_zero, Module.finrank_self, Nat.cast_one, div_one]
  rw [← map_sum, sum_single_diag, one_smul]

/-- **N4, complex place.** The Capelli sums for `e` and `ē` add to `lie j_e 1`. -/
theorem lie_one_mem_complex (P : Rep F n) (hn : 0 < n) (w : InfinitePlace F) (hw : w.IsComplex)
    {U : Submodule ℂ (AdelicFunction F n)}
    (hU : ∀ e : w.Completion ≃+* ℂ, Continuous e →
      ∀ u, ∀ ψ ∈ U, capelli (infinitePlaceEmbedding w e) u ψ ∈ U)
    {ψ : AdelicFunction F n} (hψU : ψ ∈ U) (hψV : ψ ∈ P.V) :
    lie (infinitePlaceEmbedding w (ringEquivComplexOfIsComplex hw)) 1 ψ ∈ U := by
  set e := ringEquivComplexOfIsComplex hw
  have hec : Continuous e := by exact (isometryEquivComplexOfIsComplex hw).continuous
  have hes : Continuous e.symm := by exact (isometryEquivComplexOfIsComplex hw).symm.continuous
  have hēc : Continuous (e.trans starRingAut) := by exact Complex.continuous_conj.comp hec
  have hēs : Continuous (e.trans starRingAut).symm := by exact hes.comp Complex.continuous_conj
  have hj := archFactor_of_continuous_symm (n := n) w e hes
  have hj' := archFactor_of_continuous_symm (n := n) w (e.trans starRingAut) hēs
  have h1 := sum_eld_mem hj (smFin_V P) (lieStable_V_complex P w e hec) hn (hU e hec) hψU hψV
  have h2 := sum_eld_mem hj' (smFin_V P) (lieStable_V_complex P w _ hēc) hn (hU _ hēc) hψU hψV
  convert U.add_mem h1 h2 using 1
  funext g
  obtain ⟨L, hL⟩ := exists_lie_linear hj (smFin_V P ψ hψV) g
  have key : ∀ b : Fin n, elementaryLieDerivative (infinitePlaceEmbedding w e) b b ψ g +
      elementaryLieDerivative (infinitePlaceEmbedding w (e.trans starRingAut)) b b ψ g = L (Matrix.single b b 1) := by
    intro b
    have hneg : L (Matrix.single b b (-Complex.I)) = -L (Matrix.single b b Complex.I) := by
      rw [← Matrix.single_neg, map_neg]
    simp only [elementaryLieDerivative, lie_conj, single_map_conj, lie_eq_of_hasDerivAt hL, RCLike.I_to_complex,
      Complex.conj_I, map_one, Complex.finrank_real_complex, hneg]
    push_cast
    ring
  simp only [Pi.add_apply, Finset.sum_apply, ← Finset.sum_add_distrib, key, lie_eq_of_hasDerivAt hL]
  rw [← map_sum, sum_single_diag, one_smul]

end N4

/-! ### `radD` is the pinned `lie j 1` at the canonical identification -/

section radial

variable {𝕜 : Type} [RCLike 𝕜]

lemma exp_scalar (s : ℝ) :
    NormedSpace.exp ((s : 𝕜) • (1 : Matrix (Fin n) (Fin n) 𝕜)) =
      Matrix.diagonal fun _ => NormedSpace.exp (s : 𝕜) := by
  rw [Matrix.smul_one_eq_diagonal, Matrix.exp_diagonal, Pi.exp_def]

lemma radD_eq_lie (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜) (c : ArchCoord F)
    (hc : ∀ s : ℝ, 1 + placeι w e (NormedSpace.exp (s : 𝕜) - 1) = radVal c s) (ψ : AdelicFunction F n) :
    radD c ψ = lie (infinitePlaceEmbedding w e) (1 : Matrix (Fin n) (Fin n) 𝕜) ψ := by
  funext g
  simp only [radD, lie]
  congr 1
  funext s
  congr 2
  rw [ipe_eq, J]
  congr 1
  refine Units.ext (Matrix.ext fun a b => ?_)
  show (Matrix.diagonal fun a : Fin n => if a.val < n then ((radUnit c s : (mixedEmbedding.mixedSpace F)ˣ) :
      mixedEmbedding.mixedSpace F) else 1) a b = (1 : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)) a b +
    placeι w e ((NormedSpace.exp ((s : 𝕜) • (1 : Matrix (Fin n) (Fin n) 𝕜)) - 1) a b)
  rw [exp_scalar, Matrix.sub_apply]
  by_cases hab : a = b
  · subst hab
    simp only [Matrix.diagonal_apply_eq, Matrix.one_apply_eq, a.isLt, ite_true]
    exact (hc s).symm
  · simp [Matrix.diagonal_apply_ne _ hab, Matrix.one_apply_ne hab]

omit [NumberField F] in
lemma ne_of_real_complex {v w : InfinitePlace F} (hv : v.IsComplex) (hw : w.IsReal) : v ≠ w := by
  rintro rfl; exact not_isReal_iff_isComplex.2 hv hw

omit [NumberField F] in
lemma adSingle_same (w : InfinitePlace F) (y : w.Completion) : adSingle w y w = y := Pi.single_eq_same _ _

omit [NumberField F] in
lemma adSingle_ne {v w : InfinitePlace F} (h : v ≠ w) (y : w.Completion) : adSingle w y v = 0 :=
  Pi.single_eq_of_ne h _

omit [NumberField F] in
lemma placeι_fst (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜) (x : 𝕜) (v : {v : InfinitePlace F // v.IsReal}) :
    (placeι w e x).1 v = extensionEmbeddingOfIsReal v.2 (adSingle w (e.symm x) v.1) := rfl

omit [NumberField F] in
lemma placeι_snd (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜) (x : 𝕜) (v : {v : InfinitePlace F // v.IsComplex}) :
    (placeι w e x).2 v = extensionEmbedding v.1 (adSingle w (e.symm x) v.1) := rfl

lemma radD_eq_lie_real (w : InfinitePlace F) (hw : w.IsReal) (ψ : AdelicFunction F n) :
    radD (Sum.inl ⟨w, hw⟩) ψ = lie (infinitePlaceEmbedding w (ringEquivRealOfIsReal hw)) 1 ψ := by
  refine radD_eq_lie w _ _ (fun s => ?_) ψ
  rw [← Real.exp_eq_exp_ℝ, RCLike.ofReal_real_eq_id, id]
  refine Prod.ext (funext fun v => ?_) (funext fun v => ?_)
  · simp only [radVal, Prod.fst_add, Prod.fst_one, Pi.add_apply, Pi.one_apply, placeι_fst]
    by_cases hv : v = ⟨w, hw⟩
    · subst hv
      rw [adSingle_same, ite_eq_left rfl]
      rw [show extensionEmbeddingOfIsReal hw ((ringEquivRealOfIsReal hw).symm (Real.exp s - 1)) =
        Real.exp s - 1 from (ringEquivRealOfIsReal hw).apply_symm_apply _]
      ring
    · have hv' : v.1 ≠ w := fun h => hv (Subtype.ext h)
      rw [adSingle_ne hv', map_zero, add_zero, ite_eq_right (fun h => hv (Sum.inl_injective h))]
  · have hv' : v.1 ≠ w := ne_of_real_complex v.2 hw
    simp only [radVal, Prod.snd_add, Prod.snd_one, Pi.add_apply, Pi.one_apply, placeι_snd]
    rw [adSingle_ne hv', map_zero, add_zero, ite_eq_right Sum.inr_ne_inl]

lemma radD_eq_lie_complex (w : InfinitePlace F) (hw : w.IsComplex) (ψ : AdelicFunction F n) :
    radD (Sum.inr ⟨w, hw⟩) ψ = lie (infinitePlaceEmbedding w (ringEquivComplexOfIsComplex hw)) 1 ψ := by
  refine radD_eq_lie w _ _ (fun s => ?_) ψ
  have hE : NormedSpace.exp ((s : ℝ) : ℂ) = ((Real.exp s : ℝ) : ℂ) := by
    rw [← Complex.exp_eq_exp_ℂ, Complex.ofReal_exp]
  erw [hE]
  refine Prod.ext (funext fun v => ?_) (funext fun v => ?_)
  · have hv' : v.1 ≠ w := (ne_of_real_complex hw v.2).symm
    simp only [radVal, Prod.fst_add, Prod.fst_one, Pi.add_apply, Pi.one_apply, placeι_fst]
    rw [adSingle_ne hv', map_zero, add_zero, ite_eq_right Sum.inl_ne_inr]
  · simp only [radVal, Prod.snd_add, Prod.snd_one, Pi.add_apply, Pi.one_apply, placeι_snd]
    by_cases hv : v = ⟨w, hw⟩
    · subst hv
      rw [adSingle_same, ite_eq_left rfl]
      rw [show extensionEmbedding w ((ringEquivComplexOfIsComplex hw).symm ((Real.exp s : ℂ) - 1)) =
        (Real.exp s : ℂ) - 1 from (ringEquivComplexOfIsComplex hw).apply_symm_apply _]
      ring
    · have hv' : v.1 ≠ w := fun h => hv (Subtype.ext h)
      rw [adSingle_ne hv', map_zero, add_zero, ite_eq_right (fun h => hv (Sum.inr_injective h))]

end radial

/-! ### Assembly -/

/-- **`RadialSlice` holds for every pinned `Rep`.** The slice is `U_f ⊓ V`, where `U_f` is the
pinned `centreFinite` witness of `f`. -/
theorem radialSlice (P : Rep F n) : RadialSlice P := by
  intro f hf
  obtain ⟨U, hUfd, hfU, hU⟩ := (P.aut f hf).centreFinite
  refine ⟨U ⊓ P.V, Submodule.finiteDimensional_of_le inf_le_left, ⟨hfU, hf⟩, inf_le_right, ?_⟩
  intro c ψ hψ
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · have hJ : ∀ s, J 0 c s = 1 := fun s => Units.ext (Matrix.ext fun a => Fin.elim0 a)
    have : radD c ψ = 0 := by
      funext g; simp only [radD, hJ, mul_one, deriv_const, Pi.zero_apply]
    rw [this]; exact Submodule.zero_mem _
  rcases c with ⟨w, hw⟩ | ⟨w, hw⟩
  · rw [radD_eq_lie_real]
    exact ⟨lie_one_mem_real P hn w hw ((hU w).1 _) hψ.1 hψ.2, lieStable_V_real P w _ 1 ψ hψ.2⟩
  · rw [radD_eq_lie_complex]
    exact ⟨lie_one_mem_complex P hn w hw (hU w).2 hψ.1 hψ.2,
      lieStable_V_complex P w _ (by exact (isometryEquivComplexOfIsComplex hw).continuous) 1 ψ hψ.2⟩

/-- **N6, unconditional.** For every pinned `Rep` and `f ∈ V`, the archimedean scalar span of `f`
is finite-dimensional. -/
theorem archSpan_finiteDimensional (P : Rep F n) {f : AdelicFunction F n} (hf : f ∈ P.V) :
    FiniteDimensional ℂ (archSpan f) :=
  archSpan_finiteDimensional_of_radialSlice P (radialSlice P) hf

/-- **N9, unconditional on the archimedean side.** Every pinned subquotient `P` with Flath data and
determinant-one local parameters at almost all places has trivial central character. The inputs are
exactly the named pinned clauses. -/
theorem trivCC_of_det_one_subquotient {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec)
    (hLCC : LocalCentralCharacters) (hFact : FlathDecomposition.Factorisation F)
    (hU : FlathDecomposition.Uniqueness F rec) (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (hgood : ∀ᶠ v in cofinite, WDSL (φ.fin v)) : TrivCC P :=
  trivCC_of_det_one_radial hA hL hLCC hFact hU P hφ hgood (radialSlice P)

end PGLDecorated

end
