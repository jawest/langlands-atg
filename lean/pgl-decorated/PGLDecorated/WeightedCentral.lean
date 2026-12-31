import PGLDecorated.ScalarTransport

/-!
# A prescribed weighted central action from cofinite local determinant data

Reference: `research/reductive-reciprocity/PGL-ANCHOR-CHARACTER.md` §2 (branch
`review/dot-pgl-central-bridge`, `b7cf8fb`), read without merging. §1 of that note (constructing a
character with unspecified weight from one anchor vector) is **not** formalized here.

The target: for every `k : ℤ` and every pinned `Rep` `P` with **arbitrary** `W`, given
`P.Rec rec φ` and the local/Flath inputs of `trivCC_of_det_one`, cofinite
`WDDetNrm (φ.fin v) k` implies `CentralNormPow P k`. No global central character is supplied,
`W` is not assumed closed, and no Schur lemma is used.

* **Weighted finite formula (`finite_scalar_formula_normPow`).** Let `ω_v(x) = ‖x‖_v^k` for
  `v ∉ S`. Fix a finite idèle `b` and put `T = S ∪ {v : ‖b_v‖_v ≠ 1}`, finite by
  `FiniteAdeleRing.hasFiniteMulSupport_norm`. Then `ω_v(b_v) = 1` off `T`, so
  `finite_scalar_formula_pt` gives `R(b) f ≡ ∏_{v ∈ T} ω_v(b_v) f`. Factor out the norm power:
  `∏_{v ∈ T} ω_v(b_v) = ‖b‖_f^k · ∏_{v ∈ S} δ_v(b_v)`, with `δ_v(x) = ω_v(x) ‖x‖^{-k}` (`corr`).
  The set `T` depends on `b` and never enters the limit argument.
* **Pinned norm conventions.** `adelicAbs z = N_∞(z_∞) · ‖z_f‖_f` (`adelicAbs_idele`), where
  `N_∞ = mixedEmbedding.norm` on `ℝ^{r₁} × ℂ^{r₂}` counts complex places twice
  (`mixedNorm_ringEquiv`), exactly like `InfinitePlace.mult` in the pinned `adelicAbs`.
  The **principal product formula** `adelicAbs a = 1` (`adelicAbs_principal`) follows from
  mathlib's `InfiniteAdeleRing.coe_norm_eq_abs_norm` and `FiniteAdeleRing.coe_norm_eq_inv_abs_norm`.
  The **inverse principal shift** is `‖a_f⁻¹ z_f‖_f = N_∞(a) ‖z_f‖_f` (`finNorm_principal_shift`).
* **Limit (`centralNormPow_of_finite_formula`).** The weighted version of
  `trivCC_of_finite_formula`, with `hArch` discharged by `archSpan_finiteDimensional`. Fix
  `z = (z_∞, z_f)` and `f ∈ V`. On the unit locus `O` of `ℝ^{r₁} × ℂ^{r₂} × ∏_{v ∈ S} F_v` put
  `Ψ(m, t) = R(m) R(z_f) f - N_∞(m)^k ‖z_f‖_f^k ∏_{v ∈ S} δ_v(z_v / t_v) f`.
  The coefficient keeps **both** the archimedean norm power and the fixed finite norm power. It is
  continuous on `O` for every `k`, negative ones included. At a principal `a`, the inverse
  principal shift makes `Ψ(a) = R(b) f - ‖b‖_f^k ∏_S δ_v(b_v) f` with `b = a_f⁻¹ z_f`, which lies
  in `W` by the weighted finite formula, and in the finite slice `R(z_f) archSpan f + ℂ f`. Weak
  approximation at `∞ ∪ S` gives `Ψ(z_∞, z_S) = R(z) f - |z|^k f ∈ W`. Only `S` occurs here.
* **Assembly (`centralNormPow_of_WDDetNrm`).** The inputs are those of `trivCC_of_det_one`, minus
  `hArch`: pinned LLC (`IsArt`, `IsLocalLanglandsCorrespondence`), `LocalCentralCharacters`, Flath
  `Factorisation` and `Uniqueness`. `rec_WDDetNrm_iff` turns cofinite `WDDetNrm` into
  `ω_v = ‖·‖^k` off a finite set. With `normPow_fin_WDDetNrm`, cofinite `WDDetNrm` upgrades to
  `WDDetNrm` at **every** finite place (`WDDetNrm_of_cofinite`, `centralNormPow_iff_WDDetNrm`).

This file does **not** construct the global cyclotomic character, prove its Frobenius
normalization, or implement the global automorphic twist `f ↦ |det|^s f` (gates G-ε, G-twist).
It also does not replay the heavy imports: `Rep`, `Fam`, `Rep.Rec`, `adelicAbs` are the light
pinned definitions, and `LocalCentralCharacters`, `Factorisation`, `Uniqueness`, `IsArt`,
`IsLocalLanglandsCorrespondence` remain hypotheses.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence MainClauses.ArithmeticGeometry

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-! ### Norms in the pinned `adelicAbs` convention -/

/-- The finite norm `‖b‖_f = ∏ᶠ_v ‖b_v‖_v` of a finite idèle: the finite factor of the pinned
`adelicAbs`. -/
def finNorm (b : (FiniteAdeleRingOf F)ˣ) : ℝ := ∏ᶠ v : Pl F, ‖(b : FiniteAdeleRingOf F) v‖

/-- `finNorm` is mathlib's norm on the finite adele ring. -/
lemma finNorm_eq_norm (b : (FiniteAdeleRingOf F)ˣ) : finNorm b = ‖(b : FiniteAdeleRingOf F)‖ :=
  (FiniteAdeleRing.norm_eq_finprod_of_unit b).symm

lemma finNorm_mul (b c : (FiniteAdeleRingOf F)ˣ) : finNorm (b * c) = finNorm b * finNorm c := by
  unfold finNorm
  rw [← finprod_mul_distrib (FiniteAdeleRing.hasFiniteMulSupport_norm b)
    (FiniteAdeleRing.hasFiniteMulSupport_norm c)]
  refine finprod_congr fun v => ?_
  rw [Units.val_mul]
  exact norm_mul ((b : FiniteAdeleRingOf F) v) ((c : FiniteAdeleRingOf F) v)

lemma finNorm_one : finNorm (1 : (FiniteAdeleRingOf F)ˣ) = 1 :=
  finprod_eq_one_of_forall_eq_one fun v => (show ‖(1 : v.adicCompletion F)‖ = 1 from norm_one)

lemma finNorm_inv (b : (FiniteAdeleRingOf F)ˣ) : finNorm b⁻¹ = (finNorm b)⁻¹ := by
  have h := finNorm_mul b b⁻¹
  rw [mul_inv_cancel, finNorm_one] at h
  exact eq_inv_of_mul_eq_one_right h.symm

/-- The finite half of the product formula: `‖a_f‖_f = |N a|⁻¹`. -/
lemma finNorm_principalFin (a : Fˣ) :
    finNorm (principalFin a) = |((Algebra.norm ℚ (a : F) : ℚ) : ℝ)|⁻¹ := by
  rw [finNorm_eq_norm]
  have := FiniteAdeleRing.coe_norm_eq_inv_abs_norm a.ne_zero
  rw [Rat.cast_inv, Rat.cast_abs] at this
  exact this

/-- The archimedean factor of the pinned `adelicAbs`, read on `ℝ^{r₁} × ℂ^{r₂}`: `mixedEmbedding.norm`
has multiplicity `InfinitePlace.mult` (two at complex places). -/
lemma mixedNorm_ringEquiv (x : InfiniteAdeleRing F) :
    mixedEmbedding.norm (InfiniteAdeleRing.ringEquiv_mixedSpace F x) =
      ∏ w : InfinitePlace F, ‖x w‖ ^ w.mult := by
  rw [mixedEmbedding.norm_apply]
  refine Finset.prod_congr rfl fun w _ => ?_
  congr 1
  by_cases hw : w.IsReal
  · rw [mixedEmbedding.normAtPlace_apply_of_isReal hw, InfiniteAdeleRing.ringEquiv_mixedSpace_apply]
    exact (InfinitePlace.Completion.isometry_extensionEmbeddingOfIsReal hw).norm_map_of_map_zero
      (map_zero _) _
  · have hc := InfinitePlace.not_isReal_iff_isComplex.1 hw
    rw [mixedEmbedding.normAtPlace_apply_of_isComplex hc, InfiniteAdeleRing.ringEquiv_mixedSpace_apply]
    exact (InfinitePlace.Completion.isometry_extensionEmbedding w).norm_map_of_map_zero (map_zero _) _

/-- The pinned definition, unfolded. -/
lemma adelicAbs_eq_mul (x : Ad F) :
    adelicAbs x = (∏ w : InfinitePlace F, ‖x.1 w‖ ^ w.mult) * ∏ᶠ v : Pl F, ‖x.2 v‖ := rfl

/-- `|z|_𝔸 = N_∞(z_∞) · ‖z_f‖_f` for an idèle `z`. -/
lemma adelicAbs_idele (z : (Ad F)ˣ) :
    adelicAbs (z : Ad F) = mixedEmbedding.norm (InfiniteAdeleRing.ringEquiv_mixedSpace F
      (idInf z : InfiniteAdeleRing F)) * finNorm (idFin z) := by
  rw [mixedNorm_ringEquiv]; rfl

/-- **Principal product formula, pinned convention.** `|a|_𝔸 = 1` for `a ∈ F^×`, with the pinned
`adelicAbs` (multiplicity two at complex places). Proved from mathlib. -/
theorem adelicAbs_principal (a : Fˣ) : adelicAbs ((principal a : (Ad F)ˣ) : Ad F) = 1 := by
  have h1 : (∏ w : InfinitePlace F, ‖((principal a : (Ad F)ˣ) : Ad F).1 w‖ ^ w.mult) =
      |((Algebra.norm ℚ (a : F) : ℚ) : ℝ)| :=
    (InfiniteAdeleRing.norm_def _).symm.trans (by
      have := InfiniteAdeleRing.coe_norm_eq_abs_norm (a : F)
      rw [Rat.cast_abs] at this
      exact this)
  have h2 : (∏ᶠ v : Pl F, ‖((principal a : (Ad F)ˣ) : Ad F).2 v‖) =
      |((Algebra.norm ℚ (a : F) : ℚ) : ℝ)|⁻¹ :=
    finNorm_principalFin a
  rw [adelicAbs_eq_mul, h1, h2]
  have : ((Algebra.norm ℚ (a : F) : ℚ) : ℝ) ≠ 0 := by
    rw [Rat.cast_ne_zero]; exact Algebra.norm_ne_zero_iff.2 a.ne_zero
  exact mul_inv_cancel₀ (abs_ne_zero.2 this)

/-- **Inverse principal shift.** `‖a_f⁻¹ z_f‖_f = N_∞(a) · ‖z_f‖_f`. -/
lemma finNorm_principal_shift (a : Fˣ) (zf : (FiniteAdeleRingOf F)ˣ) :
    finNorm ((principalFin a)⁻¹ * zf) = mixedEmbedding.norm (mixedEmbedding F (a : F)) * finNorm zf := by
  rw [finNorm_mul, finNorm_inv, finNorm_principalFin, inv_inv, mixedEmbedding.norm_eq_norm, Rat.cast_abs]

/-! ### Correction characters `δ_v = ω_v ‖·‖^{-k}` -/

/-- The correction `δ(x) = ω(x) ‖x‖^{-k}` at a unit of `F_v`. -/
def corr (k : ℤ) {v : Pl F} (ω : (lf v).Kˣ →* ℂˣ) (x : (lf v).Kˣ) : ℂ :=
  (ω x : ℂ) * ((‖(x : (lf v).K)‖ : ℝ) : ℂ) ^ (-k)

/-- The correction extended by `0` to `F_v`. -/
def corrExt (k : ℤ) {v : Pl F} (ω : (lf v).Kˣ →* ℂˣ) (t : (lf v).K) : ℂ :=
  extChar ω t * ((‖t‖ : ℝ) : ℂ) ^ (-k)

lemma corrExt_unit (k : ℤ) {v : Pl F} (ω : (lf v).Kˣ →* ℂˣ) (x : (lf v).Kˣ) :
    corrExt k ω (x : (lf v).K) = corr k ω x := by
  simp only [corrExt, corr, extChar, dite_eq_right x.ne_zero, Units.mk0_val]

lemma corrExt_one (k : ℤ) {v : Pl F} (ω : (lf v).Kˣ →* ℂˣ) : corrExt k ω 1 = 1 := by
  have h := corrExt_unit k ω 1
  rw [Units.val_one] at h
  rw [h]
  simp [corr]

lemma corrExt_continuousOn (k : ℤ) {v : Pl F} (ω : (lf v).Kˣ →* ℂˣ) (hω : Continuous ω) :
    ContinuousOn (corrExt k ω) {t | t ≠ 0} := by
  show ContinuousOn (fun t => extChar ω t * ((‖t‖ : ℝ) : ℂ) ^ (-k)) _
  refine (extChar_continuousOn ω hω).mul ?_
  refine ContinuousOn.zpow₀ (Complex.continuous_ofReal.comp continuous_norm).continuousOn (-k) ?_
  intro t ht
  exact Or.inl (Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 ht))

/-- If `ω = ‖·‖^k`, the correction is trivial. -/
lemma corr_eq_one {k : ℤ} {v : Pl F} {ω : (lf v).Kˣ →* ℂˣ}
    (h : ∀ x : (lf v).Kˣ, (ω x : ℂ) = ((‖(x : (lf v).K)‖ : ℝ) : ℂ) ^ k) (x : (lf v).Kˣ) :
    corr k ω x = 1 := by
  unfold corr
  rw [h x, _root_.zpow_neg, mul_inv_cancel₀]
  exact _root_.zpow_ne_zero k (Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 x.ne_zero))

/-- `ω(x) = ‖x‖^k δ(x)`. -/
lemma char_eq_normPow_mul_corr (k : ℤ) {v : Pl F} (ω : (lf v).Kˣ →* ℂˣ) (x : (lf v).Kˣ) :
    (ω x : ℂ) = ((‖(x : (lf v).K)‖ : ℝ) : ℂ) ^ k * corr k ω x := by
  have hne : ((‖(x : (lf v).K)‖ : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 x.ne_zero)
  unfold corr
  rw [_root_.zpow_neg, mul_left_comm, mul_inv_cancel₀ (_root_.zpow_ne_zero k hne), mul_one]

/-! ### The weighted finite formula -/

/-- **Weighted finite formula.** Let the local central characters satisfy `ω_v = ‖·‖^k` off a
finite set `S`. For every finite scalar idèle `b`, `R(b) f ≡ ‖b‖_f^k ∏_{v ∈ S} δ_v(b_v) f (mod W)`.
The finite set used in the tensor product is `S ∪ {v : ‖b_v‖ ≠ 1}`, which depends on `b`. -/
theorem finite_scalar_formula_normPow (P : Rep F n) (c : FlathDecomposition.Components F n)
    (e : ∀ p, c.V p) (T : (PiTensorProduct ℂ fun p => c.V p) →ₗ[ℂ] AdelicFunction F n)
    (hT : c.IsProduct P e T) (ω : ∀ v : Pl F, (lf v).Kˣ →* ℂˣ)
    (hω : ∀ v, (c.fin v).IsCentralCharacter (ω v)) (k : ℤ) (S : Finset (Pl F))
    (hS : ∀ v ∉ S, ∀ x : (lf v).Kˣ, (ω v x : ℂ) = ((‖(x : (lf v).K)‖ : ℝ) : ℂ) ^ k)
    (b : (FiniteAdeleRingOf F)ˣ) {f : AdelicFunction F n} (hf : f ∈ P.V) :
    rt (finiteAdelicInclusion (blockScalarDiagonal n b)) f -
      ((((finNorm b : ℝ) : ℂ) ^ k) * ∏ v ∈ S, corr k (ω v) (finUnitAt b v)) • f ∈ P.W := by
  -- the finite set `T' = S ∪ {v : ‖b_v‖ ≠ 1}`, depending on `b`
  have hsupp : (Function.mulSupport fun v : Pl F => ‖(b : FiniteAdeleRingOf F) v‖).Finite :=
    FiniteAdeleRing.hasFiniteMulSupport_norm b
  set T' : Finset (Pl F) := S ∪ hsupp.toFinset
  have hsub : Function.mulSupport (fun v : Pl F => ‖(b : FiniteAdeleRingOf F) v‖) ⊆ (T' : Set (Pl F)) :=
    fun v hv => Finset.mem_coe.2 (Finset.mem_union_right _ (hsupp.mem_toFinset.2 hv))
  have hpt : ∀ v ∉ T', ω v (finUnitAt b v) = 1 := fun v hv => by
    have hvS : v ∉ S := fun h => hv (Finset.mem_union_left _ h)
    have hn : ‖((finUnitAt b v : (lf v).Kˣ) : (lf v).K)‖ = 1 := by
      by_contra h
      exact hv (Finset.mem_coe.1 (hsub h))
    apply Units.ext
    rw [hS v hvS, hn, Units.val_one, Complex.ofReal_one, _root_.one_zpow]
  have key := finite_scalar_formula_pt P c e T hT ω hω b T' hpt hf
  -- factor out the norm power; only `S` remains in the corrections
  have hprod : ∏ v ∈ T', (ω v (finUnitAt b v) : ℂ) =
      ((finNorm b : ℝ) : ℂ) ^ k * ∏ v ∈ S, corr k (ω v) (finUnitAt b v) := by
    rw [Finset.prod_congr rfl fun v _ => char_eq_normPow_mul_corr k (ω v) (finUnitAt b v),
      Finset.prod_mul_distrib, Finset.prod_zpow]
    congr 1
    · congr 1
      rw [finNorm, finprod_eq_prod_of_mulSupport_subset _ hsub, Complex.ofReal_prod]
      rfl
    · exact (Finset.prod_subset Finset.subset_union_left fun v _ hv =>
        corr_eq_one (hS v hv) _).symm
  rwa [hprod] at key

/-! ### The limit argument -/

/-- **`CentralNormPow` for an arbitrary subquotient, from the weighted finite formula.** The
weighted version of `trivCC_of_finite_formula`; `hArch` is `archSpan_finiteDimensional`. -/
theorem centralNormPow_of_finite_formula (P : Rep F n) (c : FlathDecomposition.Components F n)
    (e : ∀ p, c.V p) (T : (PiTensorProduct ℂ fun p => c.V p) →ₗ[ℂ] AdelicFunction F n)
    (hT : c.IsProduct P e T) (ω : ∀ v : Pl F, (lf v).Kˣ →* ℂˣ) (hωc : ∀ v, Continuous (ω v))
    (hω : ∀ v, (c.fin v).IsCentralCharacter (ω v)) (k : ℤ) (S : Finset (Pl F))
    (hS : ∀ v ∉ S, ∀ x : (lf v).Kˣ, (ω v x : ℂ) = ((‖(x : (lf v).K)‖ : ℝ) : ℂ) ^ k) :
    CentralNormPow P k := by
  intro z f hf
  set zf : (FiniteAdeleRingOf F)ˣ := idFin z
  set Z : G F n := blockScalarDiagonal n (unitVia (finIncl F) zf)
  have hZ : Z = finiteAdelicInclusion (blockScalarDiagonal n zf) := (finiteAdelicInclusion_scalar zf).symm
  have hf' : rt Z f ∈ P.V := by rw [hZ]; exact (P.irr.2.1 f hf).2.2 _
  -- the finite slice `X = R(z_f) archSpan f + ℂ f` and the closed set `W ⊓ X`
  have := archSpan_finiteDimensional P hf
  set X : Submodule ℂ (AdelicFunction F n) := (archSpan f).map (rtL Z) ⊔ Submodule.span ℂ {f}
  have hXfd : FiniteDimensional ℂ X := Submodule.finiteDimensional_sup _ _
  set Y : Submodule ℂ (AdelicFunction F n) := P.W ⊓ X
  have hYfd : FiniteDimensional ℂ Y := Submodule.finiteDimensional_inf_right _ _
  have hYc : IsClosed (Y : Set (AdelicFunction F n)) := isClosed_of_finiteDimensional Y
  -- archimedean continuity of `R(·) R(Z) f`, at every base point
  choose H hHc hHeq using fun g => arch_continuous P hf' g
  -- the coefficient: archimedean norm power, fixed finite norm power, corrections at `S`
  let zv : (v : S) → v.1.adicCompletion F :=
    fun v => ((finUnitAt zf v.1 : (v.1.adicCompletion F)ˣ) : v.1.adicCompletion F)
  let Nz : ℂ := ((finNorm zf : ℝ) : ℂ) ^ k
  let D : ((v : S) → v.1.adicCompletion F) → ℂ :=
    fun x => ∏ v : S, corrExt k (ω v.1) (zv v * (x v)⁻¹)
  let C : (mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F)) → ℂ :=
    fun p => ((mixedEmbedding.norm p.1 : ℝ) : ℂ) ^ k * Nz * D p.2
  let Ψ : (mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F)) → AdelicFunction F n :=
    fun p g => H g p.1 - C p * f g
  let O : Set (mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F)) :=
    {p | IsUnit p.1 ∧ ∀ v, p.2 v ≠ 0}
  have hO : IsOpen O := by
    have : O = (Prod.fst ⁻¹' {m : mixedEmbedding.mixedSpace F | IsUnit m}) ∩
        ⋂ v, {p : mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F) | p.2 v ≠ 0} := by
      ext p
      simp only [O, Set.mem_inter_iff, Set.mem_preimage, Set.mem_ofPred_eq, Set.mem_iInter]
    rw [this]
    exact (isOpen_isUnit_mixed.preimage continuous_fst).inter
      (isOpen_iInter_of_finite fun v => isOpen_ne_fun (by fun_prop) continuous_const)
  have hDc : ContinuousOn (fun p : mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F) =>
      D p.2) O := by
    refine continuousOn_finsetProd _ fun v _ => ?_
    refine (corrExt_continuousOn k (ω v.1) (hωc v.1)).comp ?_ ?_
    · exact continuousOn_const.mul ((continuousOn_inv₀).comp
        (continuous_apply v |>.comp continuous_snd).continuousOn fun p hp => hp.2 v)
    · intro p hp
      exact mul_ne_zero (finUnitAt zf v.1).ne_zero (inv_ne_zero (hp.2 v))
  -- the archimedean norm power is continuous on the unit locus, for every `k`
  have hNc : ContinuousOn (fun p : mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F) =>
      ((mixedEmbedding.norm p.1 : ℝ) : ℂ) ^ k) O := by
    have hc : Continuous fun p : mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F) =>
        ((mixedEmbedding.norm p.1 : ℝ) : ℂ) :=
      Complex.continuous_ofReal.comp ((mixedEmbedding.continuous_norm F).comp continuous_fst)
    refine hc.continuousOn.zpow₀ k fun p hp => Or.inl ?_
    exact Complex.ofReal_ne_zero.2 (hp.1.map mixedEmbedding.norm).ne_zero
  have hCc : ContinuousOn C O := (hNc.mul continuousOn_const).mul hDc
  have hΨc : ContinuousOn Ψ O := by
    refine continuousOn_pi.2 fun g => ?_
    exact ((hHc g).comp continuous_fst.continuousOn fun p hp => hp.1).sub (hCc.mul continuousOn_const)
  -- principal points land in `W ⊓ X`
  let pt : F → (mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F)) :=
    fun a => (mixedEmbedding F a, fun v : S => algebraMap F (v.1.adicCompletion F) a)
  have hprin : Ψ '' (O ∩ Set.range pt) ⊆ Y := by
    rintro _ ⟨_, ⟨hp, a, rfl⟩, rfl⟩
    have ha : a ≠ 0 := by
      rintro rfl; exact not_isUnit_zero (M₀ := mixedEmbedding.mixedSpace F) (by simpa [pt] using hp.1)
    set ua : Fˣ := Units.mk0 a ha
    set m : (mixedEmbedding.mixedSpace F)ˣ := Units.map (mixedEmbedding F).toMonoidHom ua
    have hm : mixedUnit m = principalInf ua := (principalInf_eq ua).symm
    set A : G F n := blockScalarDiagonal n (infUnit (principalInf ua))
    set b : (FiniteAdeleRingOf F)ˣ := (principalFin ua)⁻¹ * zf
    have hH : (fun g => H g (pt a).1) = rt A (rt Z f) := by
      funext g
      have := hHeq g m
      rw [hm] at this
      exact this.symm
    -- `R(a_∞) R(z_f) f = R(a_f⁻¹ z_f) f`
    have hRb : rt A (rt Z f) = rt (finiteAdelicInclusion (blockScalarDiagonal n b)) f :=
      rt_principalInf_shift P hf ua zf
    -- the corrections at the principal point
    have hDa : D (pt a).2 = ∏ v ∈ S, corr k (ω v) (finUnitAt b v) := by
      rw [← Finset.prod_coe_sort S]
      refine Finset.prod_congr rfl fun v _ => ?_
      have hu : zv v * ((pt a).2 v)⁻¹ =
          ((finUnitAt b v.1 : (v.1.adicCompletion F)ˣ) : v.1.adicCompletion F) := by
        show zv v * (algebraMap F (v.1.adicCompletion F) a)⁻¹ =
          algebraMap F (v.1.adicCompletion F) a⁻¹ * zv v
        rw [map_inv₀, mul_comm]
      show corrExt k (ω v.1) (zv v * ((pt a).2 v)⁻¹) = _
      rw [hu, corrExt_unit]
    -- the norm powers at the principal point: the inverse principal shift
    have hb : finNorm b = mixedEmbedding.norm (mixedEmbedding F a) * finNorm zf :=
      finNorm_principal_shift ua zf
    have hCa : C (pt a) = ((finNorm b : ℝ) : ℂ) ^ k * ∏ v ∈ S, corr k (ω v) (finUnitAt b v) := by
      show ((mixedEmbedding.norm (mixedEmbedding F a) : ℝ) : ℂ) ^ k * Nz * D (pt a).2 = _
      rw [hDa, hb, Complex.ofReal_mul, _root_.mul_zpow]
    have hΨa : Ψ (pt a) = rt (finiteAdelicInclusion (blockScalarDiagonal n b)) f -
        (((finNorm b : ℝ) : ℂ) ^ k * ∏ v ∈ S, corr k (ω v) (finUnitAt b v)) • f := by
      funext g
      simp only [Ψ, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
      rw [← hCa, ← hRb, ← hH]
    refine ⟨?_, ?_⟩
    · rw [hΨa]; exact finite_scalar_formula_normPow P c e T hT ω hω k S hS b hf
    · -- membership in the slice `X`
      have h1 : rt A (rt Z f) ∈ (archSpan f).map (rtL Z) := by
        refine ⟨rt A f, ?_, ?_⟩
        · have := mem_archSpan f m
          rwa [jArch_scalar, hm] at this
        · show rt Z (rt A f) = rt A (rt Z f)
          rw [← rt_mul, ← rt_mul, blockScalarDiagonal_comm]
      have : Ψ (pt a) = rt A (rt Z f) - C (pt a) • f := by
        funext g; simp only [Ψ, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; rw [← hH]
      rw [this]
      exact X.sub_mem (Submodule.mem_sup_left h1)
        (Submodule.mem_sup_right (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self f)))
  -- the target point `(z_∞, z_S)`
  set mz : (mixedEmbedding.mixedSpace F)ˣ :=
    Units.map (InfiniteAdeleRing.ringEquiv_mixedSpace F).toMonoidHom (idInf z)
  have hmz : mixedUnit mz = idInf z := by
    apply Units.ext
    show (InfiniteAdeleRing.ringEquiv_mixedSpace F).symm ((InfiniteAdeleRing.ringEquiv_mixedSpace F) _) = _
    rw [RingEquiv.symm_apply_apply]
  set pstar : (mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F)) :=
    ((mz : mixedEmbedding.mixedSpace F), zv)
  have hpstar : pstar ∈ O := ⟨mz.isUnit, fun v => (finUnitAt zf v.1).ne_zero⟩
  have hmem : Ψ pstar ∈ Y := by
    have hcl : pstar ∈ closure (O ∩ Set.range pt) :=
      (weakApproximation S).open_subset_closure_inter hO hpstar
    have := ((hΨc pstar hpstar).mono Set.inter_subset_left).mem_closure_image hcl
    exact closure_minimal hprin hYc this
  -- at the target point all corrections are one and the norm powers combine to `|z|^k`
  have hCstar : C pstar = ((adelicAbs (z : Ad F) : ℝ) : ℂ) ^ k := by
    have hD1 : D pstar.2 = 1 := by
      refine Finset.prod_eq_one fun v _ => ?_
      change corrExt k (ω v.1) (zv v * (zv v)⁻¹) = 1
      rw [mul_inv_cancel₀ (finUnitAt zf v.1).ne_zero]
      exact corrExt_one k (ω v.1)
    show ((mixedEmbedding.norm (mz : mixedEmbedding.mixedSpace F) : ℝ) : ℂ) ^ k * Nz * D pstar.2 = _
    rw [hD1, mul_one, adelicAbs_idele z, Complex.ofReal_mul, _root_.mul_zpow]
    rfl
  have hΨstar : Ψ pstar = rt (blockScalarDiagonal n z) f - ((adelicAbs (z : Ad F) : ℝ) : ℂ) ^ k • f := by
    funext g
    have hHz : H g mz = rt (blockScalarDiagonal n z) f g := by
      have := hHeq g mz
      rw [hmz] at this
      rw [← this]
      conv_rhs => rw [idele_eq z, blockScalarDiagonal_mul, rt_mul]
      rfl
    show H g (mz : mixedEmbedding.mixedSpace F) - C pstar * f g = _
    rw [hHz, hCstar]
    rfl
  rw [← hΨstar]
  exact hmem.1

/-! ### Assembly from cofinite local determinant data -/

/-- **Cofinite `WDDetNrm` ⇒ `CentralNormPow`, for every `k : ℤ` and an arbitrary subquotient.** The
inputs are those of `trivCC_of_det_one`, without `hArch` (now `archSpan_finiteDimensional`). -/
theorem centralNormPow_of_WDDetNrm {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec)
    (hLCC : LocalCentralCharacters) (hFact : FlathDecomposition.Factorisation F)
    (hU : FlathDecomposition.Uniqueness F rec) (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (k : ℤ) (hgood : ∀ᶠ v in cofinite, WDDetNrm (φ.fin v) k) : CentralNormPow P k := by
  obtain ⟨c, hc⟩ := (hFact n P).2.1
  have hcRec : c.Rec rec φ := (((hU n P).2 φ hφ).2.1 c).1 hc
  obtain ⟨⟨e, he⟩, hT, -⟩ := ((hFact n P).2.2 c).2 hc
  obtain ⟨T, hT⟩ := hT e he
  choose ω hωc hω using fun v : Pl F => hLCC (lf v) n (c.fin v)
  have hfin : {v | ¬ WDDetNrm (φ.fin v) k}.Finite := Filter.eventually_cofinite.1 hgood
  refine centralNormPow_of_finite_formula P c e T hT ω hωc hω k hfin.toFinset fun v hv => ?_
  have hv' : WDDetNrm (φ.fin v) k := not_not.1 fun hn => hv (hfin.mem_toFinset.2 hn)
  exact (rec_WDDetNrm_iff hA hL (c.fin v) (ω v) (hω v) k).1 (hv'.of_iso (WD.iso_symm (hcRec.1 v)))

/-- **Upgrade: cofinite `WDDetNrm` ⇒ `WDDetNrm` at every finite place.** -/
theorem WDDetNrm_of_cofinite {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec)
    (hLCC : LocalCentralCharacters) (hFact : FlathDecomposition.Factorisation F)
    (hU : FlathDecomposition.Uniqueness F rec) (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (k : ℤ) (hgood : ∀ᶠ v in cofinite, WDDetNrm (φ.fin v) k) : ∀ v, WDDetNrm (φ.fin v) k :=
  normPow_fin_WDDetNrm hA hL P k (centralNormPow_of_WDDetNrm hA hL hLCC hFact hU P hφ k hgood) φ hφ.1

/-- **`CentralNormPow P k` ⟺ cofinite `WDDetNrm` ⟺ `WDDetNrm` everywhere.** -/
theorem centralNormPow_iff_WDDetNrm {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec)
    (hLCC : LocalCentralCharacters) (hFact : FlathDecomposition.Factorisation F)
    (hU : FlathDecomposition.Uniqueness F rec) (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (k : ℤ) :
    (CentralNormPow P k ↔ ∀ᶠ v in cofinite, WDDetNrm (φ.fin v) k) ∧
      (CentralNormPow P k ↔ ∀ v, WDDetNrm (φ.fin v) k) :=
  ⟨⟨fun h => Filter.Eventually.of_forall (normPow_fin_WDDetNrm hA hL P k h φ hφ.1),
      centralNormPow_of_WDDetNrm hA hL hLCC hFact hU P hφ k⟩,
    ⟨fun h => normPow_fin_WDDetNrm hA hL P k h φ hφ.1,
      fun h => centralNormPow_of_WDDetNrm hA hL hLCC hFact hU P hφ k (Filter.Eventually.of_forall h)⟩⟩

/-! ### Regressions -/

/-- `k = 0`: `WDDetNrm V 0` is `WDSL V`. -/
lemma WDDetNrm_zero_iff {x : LF} (V : WD x n) : WDDetNrm V 0 ↔ WDSL V := by
  simp [WDDetNrm, WDSL, LF.nrm]

/-- `k = 0`: `CentralNormPow P 0` is `TrivCC P`. -/
lemma centralNormPow_zero_iff (P : Rep F n) : CentralNormPow P 0 ↔ TrivCC P := by
  simp [CentralNormPow, CentralBy, TrivCC]

/-- `k = 0` recovers `trivCC_of_det_one_subquotient`. -/
theorem trivCC_of_det_one_weighted {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec)
    (hLCC : LocalCentralCharacters) (hFact : FlathDecomposition.Factorisation F)
    (hU : FlathDecomposition.Uniqueness F rec) (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (hgood : ∀ᶠ v in cofinite, WDSL (φ.fin v)) : TrivCC P :=
  (centralNormPow_zero_iff P).1 (centralNormPow_of_WDDetNrm hA hL hLCC hFact hU P hφ 0
    (hgood.mono fun _ hv => (WDDetNrm_zero_iff _).2 hv))

/-- `k = -1`: a negative weight, where the coefficient `|·|^{-1}` is continuous only on the unit
locus. -/
example {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec)
    (hLCC : LocalCentralCharacters) (hFact : FlathDecomposition.Factorisation F)
    (hU : FlathDecomposition.Uniqueness F rec) (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (hgood : ∀ᶠ v in cofinite, WDDetNrm (φ.fin v) (-1)) :
    CentralBy P fun z => (((adelicAbs (z : Ad F) : ℝ) : ℂ))⁻¹ := fun z φ hφ' => by
  have := centralNormPow_of_WDDetNrm hA hL hLCC hFact hU P hφ (-1) hgood z φ hφ'
  simpa [_root_.zpow_neg_one] using this

/-- **Complex-place multiplicity.** The pinned `adelicAbs` of the archimedean idèle `t` at the
place `w` is `‖t‖^{mult w}`. -/
lemma adelicAbs_infPlace (w : InfinitePlace F) (t : w.Completionˣ) :
    adelicAbs ((infUnit (Units.map (InfiniteAdeleRing.ofCompletion w) t) : (Ad F)ˣ) : Ad F) =
      ‖(t : w.Completion)‖ ^ w.mult := by
  rw [adelicAbs_eq_mul]
  have h2 : (∏ᶠ v : Pl F,
      ‖((infUnit (Units.map (InfiniteAdeleRing.ofCompletion w) t) : (Ad F)ˣ) : Ad F).2 v‖) = 1 :=
    finprod_eq_one_of_forall_eq_one fun v => by
      show ‖(1 : v.adicCompletion F)‖ = 1
      exact norm_one
  rw [h2, mul_one, Finset.prod_eq_single w]
  · show ‖(Pi.mulSingle w (t : w.Completion) : InfiniteAdeleRing F) w‖ ^ w.mult = _
    rw [Pi.mulSingle_eq_same]
  · intro w' _ hw'
    show ‖(Pi.mulSingle w (t : w.Completion) : InfiniteAdeleRing F) w'‖ ^ w'.mult = 1
    rw [Pi.mulSingle_eq_of_ne hw', norm_one, one_pow]
  · intro h; exact absurd (Finset.mem_univ w) h

/-- At a complex place the multiplicity is two. -/
lemma adelicAbs_complexPlace (w : InfinitePlace F) (hw : w.IsComplex) (t : w.Completionˣ) :
    adelicAbs ((infUnit (Units.map (InfiniteAdeleRing.ofCompletion w) t) : (Ad F)ˣ) : Ad F) =
      ‖(t : w.Completion)‖ ^ 2 := by
  rw [adelicAbs_infPlace, InfinitePlace.mult_isComplex ⟨w, hw⟩]

/-- **Inverse principal shift, over `ℚ`.** For `a = 2`, the finite idèle `a_f⁻¹` has finite norm
`2 = |a|_∞`, not `1/2`. So at the principal point `a` with `z_f = 1` the required scalar is
`2^k`. -/
example : finNorm ((principalFin (Units.mk0 (2 : ℚ) two_ne_zero))⁻¹) = 2 := by
  rw [finNorm_inv, finNorm_principalFin, inv_inv]
  simp [Algebra.norm_self]

/-- The inverse principal shift in general: `‖a_f⁻¹‖_f = N_∞(a)`. -/
lemma finNorm_principalFin_inv (a : Fˣ) :
    finNorm (principalFin a)⁻¹ = mixedEmbedding.norm (mixedEmbedding F (a : F)) := by
  have := finNorm_principal_shift a 1
  rwa [mul_one, finNorm_one, mul_one] at this

/-- **Regression: the finite set in the tensor product depends on `b`.** A finite idèle `t_v`
concentrated at one place `v ∉ S` acts by `‖t‖_v^k`, not by `1`. Over `ℚ`, `t = p` at `v = p`
gives `p^{-k}`. A tensor-product formula over `S` alone would predict `1`. -/
theorem rt_local_normPow (P : Rep F n) (c : FlathDecomposition.Components F n)
    (e : ∀ p, c.V p) (T : (PiTensorProduct ℂ fun p => c.V p) →ₗ[ℂ] AdelicFunction F n)
    (hT : c.IsProduct P e T) (ω : ∀ v : Pl F, (lf v).Kˣ →* ℂˣ)
    (hω : ∀ v, (c.fin v).IsCentralCharacter (ω v)) (k : ℤ) (S : Finset (Pl F))
    (hS : ∀ v ∉ S, ∀ x : (lf v).Kˣ, (ω v x : ℂ) = ((‖(x : (lf v).K)‖ : ℝ) : ℂ) ^ k)
    {v : Pl F} (hv : v ∉ S) (t : (v.adicCompletion F)ˣ) {f : AdelicFunction F n} (hf : f ∈ P.V) :
    rt (finiteAdelicInclusion (blockScalarDiagonal n (unitViaHom (placeInclFin F v) t))) f -
      (((‖(t : v.adicCompletion F)‖ : ℝ) : ℂ) ^ k) • f ∈ P.W := by
  set b : (FiniteAdeleRingOf F)ˣ := unitViaHom (placeInclFin F v) t
  have key := finite_scalar_formula_normPow P c e T hT ω hω k S hS b hf
  have hval : ∀ w, (b : FiniteAdeleRingOf F) w = 1 + RestrictedProduct.single
      (fun w : Pl F => w.adicCompletionIntegers F) v ((t : v.adicCompletion F) - 1) w := fun w => rfl
  have hne : ∀ w, w ≠ v → finUnitAt b w = 1 := fun w hw => by
    apply Units.ext
    show (b : FiniteAdeleRingOf F) w = 1
    rw [hval, RestrictedProduct.single_eq_of_ne _ _ hw, add_zero]
  have hnorm : finNorm b = ‖(t : v.adicCompletion F)‖ := by
    unfold finNorm
    rw [finprod_eq_single _ v]
    · rw [hval, RestrictedProduct.single_eq_same, add_sub_cancel]
    · intro w hw
      rw [hval, RestrictedProduct.single_eq_of_ne _ _ hw, add_zero, norm_one]
  have hcorr : ∏ w ∈ S, corr k (ω w) (finUnitAt b w) = 1 :=
    Finset.prod_eq_one fun w hw => by
      rw [hne w fun h => hv (h ▸ hw)]
      simp [corr]
  rwa [hcorr, mul_one, hnorm] at key

end PGLDecorated

end
