import PGLDecorated.CapelliSlice
import PGLDecorated.Flath
import PGLDecorated.ScalarQuotient

/-!
# Finite scalar translates determine the whole central action (gate G-arch)

Reference: `research/reductive-reciprocity/PGL-FINITE-SCALAR-INTERPOLATION.md` at `b92fc34`.

Everything is stated for the pinned records `AutomorphicRepresentation.Rep` and the pinned
`Rep.IsoTo`, imported from the light upstream module (no mirror).

* **Simultaneous interpolation, closed-intersection form (`scalar_interp`).** Let `f₁ ∈ P₁.V`,
  `f₂ ∈ P₂.V` and let `L` be any `ℂ`-linear map out of `(A × A) × ℂ`, with `A` the space of adelic
  functions, and `U` any submodule of the target. If `L(R(b) f₁, R(b) f₂, 1) ∈ U` for every finite
  idèle `b`, then `L(R(z) f₁, R(z) f₂, 1) ∈ U` for every idèle `z`.

  Proof. Fix `z`, put `Z = z_f`. The values `Ψ(m) = (R(m) R(Z) f₁, R(m) R(Z) f₂, 1)` lie in
  `E = R(Z) archSpan f₁ × R(Z) archSpan f₂ × ℂ`, which is finite-dimensional
  (`archSpan_finiteDimensional`, taken **before** any quotient). So `D = L⁻¹(U) ⊓ E` is a
  finite-dimensional, hence closed, subspace of the Hausdorff product. At principal `m = a_∞`,
  `Ψ(a_∞) = (R(a_f⁻¹ z_f) f₁, R(a_f⁻¹ z_f) f₂, 1) ∈ D` by rational invariance alone
  (`rt_principalInf_shift`). `Ψ` is continuous on the units (`arch_continuous`, coordinatewise),
  the principal units are dense (`weakApproximation`, empty finite set, first coordinate), and
  the units are open (`isOpen_isUnit_mixed`). So `Ψ(z_∞) ∈ D`.

  Neither `U`, nor `P.W`, nor the full finite-adelic orbit is assumed closed. No intertwiner is
  assumed continuous. No topology is put on any quotient.
* **`trivCC_iff_finTrivCC`.** `FinTrivCC P ↔ TrivCC P` for every pinned `Rep`
  (take `L(u, v, t) = u - t f`, `U = P.W`). Hence `TrivCC.of_isoTo` via `FinTrivCC.of_isoTo`.
* **Scalar stability (`rt_scalar_mem_W`, `rt_scalar_mem_V`).** `P.W` and `P.V` are stable under
  all scalar idèles.
* **`central_at_of_isoTo`.** Fix one idèle `z` and one `c ∈ ℂ`. If `R(z) - c` maps `P.V` into
  `P.W`, then it maps `P'.V` into `P'.W` for every `P'` with `P'.IsoTo P.W P.V`.
  - Two-vector interpolation on `(f, g)` with `T f - g ∈ P'.W`, for the graph relation
    `T u - v ∈ P'.W`, closed inside the product of the finite-dimensional spans.
  - Then the `W`-clause of `IsoTo` on `R(z) f - c f ∈ P.W ⊆ P.V`.

  Consequences, witness by witness: `CentralBy.of_isoTo` for an **arbitrary** `Ω : 𝔸ˣ → ℂ`,
  `CentralNormPow.of_isoTo`, `unitary_of_isoTo` and `hasCentralExponent₃_of_isoTo` (the
  pinned `Rep.Unitary` and `Rep.HasCentralExponent₃`), and a second proof of `TrivCC.of_isoTo`.
* **Families.** With Flath uniqueness, `CentralBy P Ω` depends only on the isomorphism class of
  the family (`centralBy_of_fam_iso`, `trivCC_of_fam_iso`).

This file does **not** construct a central character. In particular, no nonzero-weight character
is produced from finite determinant data; `Ω` is always given.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence MainClauses.ArithmeticGeometry

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-! ### Two inputs: density at infinity and the principal shift -/

/-- `F` is dense in `ℝ^{r₁} × ℂ^{r₂}`: weak approximation with no finite place. -/
theorem denseRange_mixedEmbedding : DenseRange (mixedEmbedding F) := by
  have h0 := (weakApproximation : WeakApproximation F) ∅
  have hfst : DenseRange (Prod.fst : (mixedEmbedding.mixedSpace F × ((v : (∅ : Finset (Pl F))) →
      v.1.adicCompletion F)) → mixedEmbedding.mixedSpace F) :=
    (Prod.fst_surjective).denseRange
  exact hfst.comp h0 continuous_fst

/-- **Principal shift.** For `a ∈ F^×` and a finite idèle `z_f`,
`R(a_∞) R(z_f) f = R(a_f⁻¹ z_f) f`, exactly, by rational invariance (no local correction). -/
lemma rt_principalInf_shift (P : Rep F n) {f : AdelicFunction F n} (hf : f ∈ P.V) (ua : Fˣ)
    (zf : (FiniteAdeleRingOf F)ˣ) :
    rt (blockScalarDiagonal n (infUnit (principalInf ua)) : G F n)
        (rt (blockScalarDiagonal n (unitVia (finIncl F) zf) : G F n) f) =
      rt (finiteAdelicInclusion (blockScalarDiagonal n ((principalFin ua)⁻¹ * zf))) f := by
  set b : (FiniteAdeleRingOf F)ˣ := (principalFin ua)⁻¹ * zf
  have hAZ : (blockScalarDiagonal n (infUnit (principalInf ua)) : G F n) *
      blockScalarDiagonal n (unitVia (finIncl F) zf) =
      blockScalarDiagonal n (principal ua) * blockScalarDiagonal n (unitVia (finIncl F) b) := by
    have hb : unitVia (finIncl F) b = (unitVia (finIncl F) (principalFin ua))⁻¹ * unitVia (finIncl F) zf := by
      show unitViaHom (finIncl F) b = (unitViaHom (finIncl F) (principalFin ua))⁻¹ * unitViaHom (finIncl F) zf
      rw [map_mul, map_inv]
    rw [principal_eq, hb, ← blockScalarDiagonal_mul, ← blockScalarDiagonal_mul]
    congr 1
    group
  rw [← rt_mul, hAZ, rt_mul, ← finiteAdelicInclusion_scalar]
  exact rt_principal P ((P.irr.2.1 f hf).2.2 _) ua

/-! ### Simultaneous interpolation -/

/-- **Simultaneous interpolation of finite scalar translates (closed-intersection form).** -/
theorem scalar_interp {P₁ P₂ : Rep F n} {f₁ f₂ : AdelicFunction F n} (h₁ : f₁ ∈ P₁.V) (h₂ : f₂ ∈ P₂.V)
    {M : Type} [AddCommGroup M] [Module ℂ M]
    (L : (AdelicFunction F n × AdelicFunction F n) × ℂ →ₗ[ℂ] M) (U : Submodule ℂ M)
    (hfin : ∀ b : (FiniteAdeleRingOf F)ˣ,
      L ((rt (finiteAdelicInclusion (blockScalarDiagonal n b)) f₁,
        rt (finiteAdelicInclusion (blockScalarDiagonal n b)) f₂), 1) ∈ U)
    (z : (Ad F)ˣ) :
    L ((rt (blockScalarDiagonal n z) f₁, rt (blockScalarDiagonal n z) f₂), 1) ∈ U := by
  set zf : (FiniteAdeleRingOf F)ˣ := idFin z
  set Z : G F n := blockScalarDiagonal n (unitVia (finIncl F) zf)
  have hZ : Z = finiteAdelicInclusion (blockScalarDiagonal n zf) := (finiteAdelicInclusion_scalar zf).symm
  have h₁' : rt Z f₁ ∈ P₁.V := by rw [hZ]; exact (P₁.irr.2.1 f₁ h₁).2.2 _
  have h₂' : rt Z f₂ ∈ P₂.V := by rw [hZ]; exact (P₂.irr.2.1 f₂ h₂).2.2 _
  -- the finite-dimensional slice, taken before any quotient
  have := archSpan_finiteDimensional P₁ h₁
  have := archSpan_finiteDimensional P₂ h₂
  set E₁ : Submodule ℂ (AdelicFunction F n) := (archSpan f₁).map (rtL Z)
  set E₂ : Submodule ℂ (AdelicFunction F n) := (archSpan f₂).map (rtL Z)
  set E : Submodule ℂ ((AdelicFunction F n × AdelicFunction F n) × ℂ) := (E₁.prod E₂).prod ⊤
  have hEfd : FiniteDimensional ℂ E :=
    Module.Finite.iff_fg.2 (((Module.Finite.iff_fg.1 (inferInstance : FiniteDimensional ℂ E₁)).prod
      (Module.Finite.iff_fg.1 (inferInstance : FiniteDimensional ℂ E₂))).prod (Module.Finite.fg_top (R := ℂ) (M := ℂ)))
  -- the closed set: the relation `L ∈ U`, intersected with the slice
  set D : Submodule ℂ ((AdelicFunction F n × AdelicFunction F n) × ℂ) := U.comap L ⊓ E
  have : FiniteDimensional ℂ D := Submodule.finiteDimensional_inf_right _ _
  have hDc : IsClosed (D : Set ((AdelicFunction F n × AdelicFunction F n) × ℂ)) := D.closed_of_finiteDimensional
  -- archimedean continuity of both coordinates
  choose H₁ hH₁c hH₁eq using fun g => arch_continuous P₁ h₁' g
  choose H₂ hH₂c hH₂eq using fun g => arch_continuous P₂ h₂' g
  let Ψ : mixedEmbedding.mixedSpace F → (AdelicFunction F n × AdelicFunction F n) × ℂ :=
    fun m => ((fun g => H₁ g m, fun g => H₂ g m), 1)
  have hΨc : ContinuousOn Ψ {m | IsUnit m} :=
    ((continuousOn_pi.2 fun g => hH₁c g).prodMk (continuousOn_pi.2 fun g => hH₂c g)).prodMk continuousOn_const
  -- principal points land in `D`
  have hprin : Ψ '' ({m | IsUnit m} ∩ Set.range (mixedEmbedding F)) ⊆ D := by
    rintro _ ⟨_, ⟨hm, a, rfl⟩, rfl⟩
    have ha : a ≠ 0 := by
      rintro rfl
      simp at hm
    set ua : Fˣ := Units.mk0 a ha
    set m : (mixedEmbedding.mixedSpace F)ˣ := Units.map (mixedEmbedding F).toMonoidHom ua
    have hm' : mixedUnit m = principalInf ua := (principalInf_eq ua).symm
    set A : G F n := blockScalarDiagonal n (infUnit (principalInf ua))
    have e₁ : (fun g => H₁ g (mixedEmbedding F a)) = rt A (rt Z f₁) := by
      funext g
      have := hH₁eq g m
      rw [hm'] at this
      exact this.symm
    have e₂ : (fun g => H₂ g (mixedEmbedding F a)) = rt A (rt Z f₂) := by
      funext g
      have := hH₂eq g m
      rw [hm'] at this
      exact this.symm
    have hmemE : ∀ f : AdelicFunction F n, rt A (rt Z f) ∈ (archSpan f).map (rtL Z) := by
      intro f
      refine ⟨rt A f, ?_, ?_⟩
      · have := mem_archSpan f m
        rwa [jArch_scalar, hm'] at this
      · show rt Z (rt A f) = rt A (rt Z f)
        rw [← rt_mul, ← rt_mul, blockScalarDiagonal_comm]
    have hΨa : Ψ (mixedEmbedding F a) = ((rt A (rt Z f₁), rt A (rt Z f₂)), 1) := by
      show ((fun g => H₁ g (mixedEmbedding F a), fun g => H₂ g (mixedEmbedding F a)), (1 : ℂ)) = _
      rw [e₁, e₂]
    rw [hΨa]
    refine ⟨?_, ?_⟩
    · show L ((rt A (rt Z f₁), rt A (rt Z f₂)), 1) ∈ U
      rw [rt_principalInf_shift P₁ h₁ ua zf, rt_principalInf_shift P₂ h₂ ua zf]
      exact hfin _
    · exact Submodule.mem_prod.2 ⟨Submodule.mem_prod.2 ⟨hmemE f₁, hmemE f₂⟩, Submodule.mem_top⟩
  -- the archimedean component of `z`, and the limit
  set mz : (mixedEmbedding.mixedSpace F)ˣ :=
    Units.map (InfiniteAdeleRing.ringEquiv_mixedSpace F).toMonoidHom (idInf z)
  have hmz : mixedUnit mz = idInf z := by
    apply Units.ext
    show (InfiniteAdeleRing.ringEquiv_mixedSpace F).symm ((InfiniteAdeleRing.ringEquiv_mixedSpace F) _) = _
    rw [RingEquiv.symm_apply_apply]
  have hcl : (mz : mixedEmbedding.mixedSpace F) ∈ closure ({m | IsUnit m} ∩ Set.range (mixedEmbedding F)) :=
    denseRange_mixedEmbedding.open_subset_closure_inter isOpen_isUnit_mixed mz.isUnit
  have hmem : Ψ mz ∈ D :=
    closure_minimal hprin hDc (((hΨc _ mz.isUnit).mono Set.inter_subset_left).mem_closure_image hcl)
  have hz : ∀ {f : AdelicFunction F n} (H : G F n → mixedEmbedding.mixedSpace F → ℂ),
      (∀ g (m : (mixedEmbedding.mixedSpace F)ˣ),
        rt Z f (g * blockScalarDiagonal n (infUnit (mixedUnit m))) = H g m) →
      ∀ g, H g mz = rt (blockScalarDiagonal n z) f g := by
    intro f H hHeq g
    have := hHeq g mz
    rw [hmz] at this
    rw [← this]
    conv_rhs => rw [idele_eq z, blockScalarDiagonal_mul, rt_mul]
    rfl
  have hΨz : Ψ mz = ((rt (blockScalarDiagonal n z) f₁, rt (blockScalarDiagonal n z) f₂), 1) := by
    show ((fun g => H₁ g mz, fun g => H₂ g mz), (1 : ℂ)) = _
    rw [funext (hz H₁ hH₁eq), funext (hz H₂ hH₂eq)]
  have := hmem.1
  rw [hΨz] at this
  exact this

/-! ### Item 1: `FinTrivCC ↔ TrivCC`, and transport -/

/-- **`FinTrivCC ⇒ TrivCC` for every pinned subquotient.** No Flath data, no determinant input. -/
theorem trivCC_of_finTrivCC (P : Rep F n) (hP : FinTrivCC P) : TrivCC P := by
  intro z f hf
  let L : (AdelicFunction F n × AdelicFunction F n) × ℂ →ₗ[ℂ] AdelicFunction F n :=
    LinearMap.fst ℂ _ _ ∘ₗ LinearMap.fst ℂ _ _ - (LinearMap.snd ℂ (AdelicFunction F n × AdelicFunction F n) ℂ).smulRight f
  have hL : ∀ u v (t : ℂ), L ((u, v), t) = u - t • f := fun _ _ _ => rfl
  have := scalar_interp hf hf L P.W (fun b => by rw [hL, one_smul]; exact hP b f hf) z
  rwa [hL, one_smul] at this

/-- **`FinTrivCC ↔ TrivCC`** for every pinned `Rep` (arbitrary `W`). -/
theorem trivCC_iff_finTrivCC (P : Rep F n) : TrivCC P ↔ FinTrivCC P :=
  ⟨TrivCC.finTrivCC, trivCC_of_finTrivCC P⟩

/-- **Gate G-arch.** `TrivCC` is invariant under the pinned `IsoTo`, through `FinTrivCC.of_isoTo`. -/
theorem TrivCC.of_isoTo {P P' : Rep F n} (hP : TrivCC P) (hiso : P'.IsoTo P.W P.V) : TrivCC P' :=
  trivCC_of_finTrivCC P' (hP.finTrivCC.of_isoTo hiso)

/-- `P.W` is stable under every scalar idèle. -/
theorem rt_scalar_mem_W (P : Rep F n) {w : AdelicFunction F n} (hw : w ∈ P.W) (z : (Ad F)ˣ) :
    rt (blockScalarDiagonal n z) w ∈ P.W := by
  have hwV : w ∈ P.V := P.irr.2.2.1.le hw
  let L : (AdelicFunction F n × AdelicFunction F n) × ℂ →ₗ[ℂ] AdelicFunction F n :=
    LinearMap.fst ℂ _ _ ∘ₗ LinearMap.fst ℂ (AdelicFunction F n × AdelicFunction F n) ℂ
  exact scalar_interp hwV hwV L P.W (fun b => (P.irr.1 w hw).2.2 _) z

/-- `P.V` is stable under every scalar idèle. -/
theorem rt_scalar_mem_V (P : Rep F n) {f : AdelicFunction F n} (hf : f ∈ P.V) (z : (Ad F)ˣ) :
    rt (blockScalarDiagonal n z) f ∈ P.V := by
  let L : (AdelicFunction F n × AdelicFunction F n) × ℂ →ₗ[ℂ] AdelicFunction F n :=
    LinearMap.fst ℂ _ _ ∘ₗ LinearMap.fst ℂ (AdelicFunction F n × AdelicFunction F n) ℂ
  exact scalar_interp hf hf L P.V (fun b => (P.irr.2.1 f hf).2.2 _) z

/-! ### Item 2: transport of an arbitrary prescribed central action -/

/-- **One idèle, one scalar.** If `R(z) - c` maps `P.V` into `P.W`, the same holds for every `P'`
with `P'.IsoTo P.W P.V`. The intertwiner is not assumed continuous, `P'.W` is not assumed closed,
and no quotient topology is used. -/
theorem central_at_of_isoTo {P P' : Rep F n} (hiso : P'.IsoTo P.W P.V) (z : (Ad F)ˣ) (c : ℂ)
    (hP : ∀ φ ∈ P.V, rt (blockScalarDiagonal n z) φ - c • φ ∈ P.W) :
    ∀ φ ∈ P'.V, rt (blockScalarDiagonal n z) φ - c • φ ∈ P'.W := by
  obtain ⟨T, hTonto, hT⟩ := hiso
  intro g hg
  -- a preimage `f ∈ P.V` with `T f - g ∈ P'.W`
  have hg' : g ∈ P.V.map T ⊔ P'.W := by rw [hTonto]; exact hg
  obtain ⟨y, hy, w', hw', hgy⟩ := Submodule.mem_sup.1 hg'
  obtain ⟨f, hf, rfl⟩ := Submodule.mem_map.1 hy
  have hTfg : T f - g ∈ P'.W := by
    rw [← hgy]
    simpa using P'.W.neg_mem hw'
  -- two-vector interpolation for the graph relation `T u - v ∈ P'.W`
  let L : (AdelicFunction F n × AdelicFunction F n) × ℂ →ₗ[ℂ] AdelicFunction F n :=
    T ∘ₗ (LinearMap.fst ℂ _ _ ∘ₗ LinearMap.fst ℂ (AdelicFunction F n × AdelicFunction F n) ℂ) -
      LinearMap.snd ℂ _ _ ∘ₗ LinearMap.fst ℂ (AdelicFunction F n × AdelicFunction F n) ℂ
  have hL : ∀ u v (t : ℂ), L ((u, v), t) = T u - v := fun _ _ _ => rfl
  have key := scalar_interp hf hg L P'.W (fun b => by
    rw [hL]
    set h : G F n := finiteAdelicInclusion (blockScalarDiagonal n b)
    have h1 : T (rt h f) - rt h (T f) ∈ P'.W := (hT f hf).2.2.2 _
    have h2 : rt h (T f - g) ∈ P'.W := (P'.irr.1 _ hTfg).2.2 _
    have e : T (rt h f) - rt h g = (T (rt h f) - rt h (T f)) + rt h (T f - g) := by
      have : rt h (T f - g) = rt h (T f) - rt h g := rfl
      rw [this]; abel
    rw [e]
    exact P'.W.add_mem h1 h2) z
  rw [hL] at key
  -- the `W`-clause of `IsoTo`, applied to `R(z) f - c f ∈ P.W ⊆ P.V`
  have hx : rt (blockScalarDiagonal n z) f - c • f ∈ P.W := hP f hf
  have h3 : T (rt (blockScalarDiagonal n z) f - c • f) ∈ P'.W := (hT _ (P.irr.2.2.1.le hx)).1.2 hx
  have e : rt (blockScalarDiagonal n z) g - c • g =
      T (rt (blockScalarDiagonal n z) f - c • f) -
        (T (rt (blockScalarDiagonal n z) f) - rt (blockScalarDiagonal n z) g) + c • (T f - g) := by
    rw [map_sub, map_smul, smul_sub]; abel
  rw [e]
  exact P'.W.add_mem (P'.W.sub_mem h3 key) (P'.W.smul_mem c hTfg)

/-- **`CentralBy` transports along `IsoTo`, for an arbitrary prescribed `Ω : 𝔸ˣ → ℂ`.** -/
theorem CentralBy.of_isoTo {P P' : Rep F n} {Ω : (Ad F)ˣ → ℂ} (hP : CentralBy P Ω)
    (hiso : P'.IsoTo P.W P.V) : CentralBy P' Ω :=
  fun z => central_at_of_isoTo hiso z (Ω z) (hP z)

/-- The central character `|·|^k` transports (any `k`, including `k ≠ 0`). -/
theorem CentralNormPow.of_isoTo {P P' : Rep F n} {k : ℤ} (hP : CentralNormPow P k)
    (hiso : P'.IsoTo P.W P.V) : CentralNormPow P' k :=
  CentralBy.of_isoTo hP hiso

/-- A second proof of the G-arch transport, through `CentralBy` with `Ω = 1`. -/
theorem TrivCC.of_isoTo' {P P' : Rep F n} (hP : TrivCC P) (hiso : P'.IsoTo P.W P.V) : TrivCC P' :=
  (trivCC_iff_centralBy_one P').2 (((trivCC_iff_centralBy_one P).1 hP).of_isoTo hiso)

/-- The pinned `Rep.Unitary` transports along `IsoTo`, witness by witness. -/
theorem unitary_of_isoTo {P P' : Rep F n} (hP : P.Unitary) (hiso : P'.IsoTo P.W P.V) : P'.Unitary :=
  fun z => by
    obtain ⟨c, hc, h⟩ := hP z
    exact ⟨c, hc, central_at_of_isoTo hiso z c h⟩

/-- The pinned `Rep.HasCentralExponent₃` transports along `IsoTo`, witness by witness. -/
theorem hasCentralExponent₃_of_isoTo {P P' : Rep F n} {x : ℝ} (hP : P.HasCentralExponent₃ x)
    (hiso : P'.IsoTo P.W P.V) : P'.HasCentralExponent₃ x :=
  fun z => by
    obtain ⟨c, hc, h⟩ := hP z
    exact ⟨c, hc, central_at_of_isoTo hiso z c h⟩

/-! ### Connection to the families: central actions depend only on `φ` up to isomorphism -/

/-- With pinned Flath uniqueness, the central action `Ω` of a `Rep` is determined by its family up
to isomorphism. -/
theorem centralBy_of_fam_iso {rec : Rec} (hU : FlathDecomposition.Uniqueness F rec)
    {P P' : Rep F n} {φ φ' : Fam F n} (hP : P.Rec rec φ) (hP' : P'.Rec rec φ') (hiso : φ.Iso φ')
    {Ω : (Ad F)ˣ → ℂ} (hΩ : CentralBy P Ω) : CentralBy P' Ω :=
  hΩ.of_isoTo ((isoTo_iff_fam_iso hU hP hP').2 hiso)

/-- With pinned Flath uniqueness, `TrivCC` is a property of the family up to isomorphism. -/
theorem trivCC_of_fam_iso {rec : Rec} (hU : FlathDecomposition.Uniqueness F rec)
    {P P' : Rep F n} {φ φ' : Fam F n} (hP : P.Rec rec φ) (hP' : P'.Rec rec φ') (hiso : φ.Iso φ')
    (hT : TrivCC P) : TrivCC P' :=
  hT.of_isoTo ((isoTo_iff_fam_iso hU hP hP').2 hiso)

/-- **(B2), decorated fibre.** A `PGL_n` member of the fibre (`FinTrivCC`, the hypothesis of
`pgl_fibre`) has `TrivCC`. So does every `Rep` whose family is isomorphic to its family, in
particular the isobaric `Q` of `pgl_fibre` when `ψ ≅ φ`. -/
theorem pgl_fibre_trivCC {rec : Rec} (hU : FlathDecomposition.Uniqueness F rec)
    {P : Rep F n} {φ : Fam F n} (hP : P.Rec rec φ) (hcc : FinTrivCC P) :
    TrivCC P ∧ ∀ (P' : Rep F n) (φ' : Fam F n), P'.Rec rec φ' → φ.Iso φ' → TrivCC P' :=
  ⟨trivCC_of_finTrivCC P hcc, fun _ _ hP' hiso => trivCC_of_fam_iso hU hP hP' hiso (trivCC_of_finTrivCC P hcc)⟩

/-- **Scalar quotient (§6 of the central bridge).** For an embedded `Rep`, finite-adelic triviality
already makes every function scalar invariant, so `descSpaceEquiv` applies under `FinTrivCC`. -/
lemma scalarInv_of_finTrivCC {P : Rep F n} (hW : P.W = ⊥) (hP : FinTrivCC P) {φ : AdelicFunction F n}
    (hφ : φ ∈ P.V) : ScalarInv φ :=
  scalarInv_of_trivCC hW (trivCC_of_finTrivCC P hP) hφ

/-! ### Regressions -/

/-- A nontrivial, non-unitary scalar character transports: `|·|^k` for `k ≠ 0`. -/
example {P P' : Rep F n} (hP : CentralBy P fun z => ((adelicAbs (z : Ad F) : ℝ) : ℂ) ^ (3 : ℤ))
    (hiso : P'.IsoTo P.W P.V) : CentralBy P' fun z => ((adelicAbs (z : Ad F) : ℝ) : ℂ) ^ (3 : ℤ) :=
  hP.of_isoTo hiso

/-- An arbitrary function `Ω`, not even a homomorphism, transports. -/
example {P P' : Rep F n} (Ω : (Ad F)ˣ → ℂ) (hP : CentralBy P Ω) (hiso : P'.IsoTo P.W P.V) :
    CentralBy P' Ω :=
  hP.of_isoTo hiso

/-- The interpolation is stated for an arbitrary target submodule `U`: there is no closedness or
topology hypothesis on `U`, on `P.W`, or on `M`. -/
example {P : Rep F n} {f : AdelicFunction F n} (hf : f ∈ P.V) (U : Submodule ℂ (AdelicFunction F n))
    (hU : ∀ b : (FiniteAdeleRingOf F)ˣ, rt (finiteAdelicInclusion (blockScalarDiagonal n b)) f ∈ U)
    (z : (Ad F)ˣ) : rt (blockScalarDiagonal n z) f ∈ U :=
  scalar_interp hf hf (LinearMap.fst ℂ _ _ ∘ₗ LinearMap.fst ℂ (AdelicFunction F n × AdelicFunction F n) ℂ) U hU z

end PGLDecorated

end
