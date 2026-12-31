import PGLDecorated.CuspCentral

/-!
# `TrivCC` for an arbitrary pinned subquotient (N7–N9 of `PGL-SUBQUOTIENT-CENTRAL-AUDIT.md`)

Reference: `research/reductive-reciprocity/PGL-SUBQUOTIENT-CENTRAL-AUDIT.md` at `2996682`, §§2–3.

The goal is `TrivCC P` for a pinned `Rep` `P = (W ⊂ V)` with **arbitrary** `W`, not only
`W = ⊥`. `W` is never assumed closed, and no Schur lemma is used.

* **N6, as an explicit intermediate hypothesis.** `archSpan f` is the span of the archimedean
  scalar translates `R(jArch(m·1)) f`. The hypothesis is
  `hArch : ∀ f ∈ P.V, FiniteDimensional ℂ (archSpan f)`. It is a named hypothesis of the theorems
  below, not an axiom. It is discharged in `ArchSlice.lean`, as far as that file goes.
* **N7.** Finite-dimensional subspaces of `G(𝔸) → ℂ` (product topology) are closed
  (`Submodule.closed_of_finiteDimensional`).
* **N8 (`trivCC_of_finite_formula`).** Given Flath data, continuous local central characters
  trivial off `S`, and `hArch`, we get `TrivCC P`. Fix `z = (z_∞, z_f)` and `f ∈ V`, and
  consider the finite slice `X = R(z_f) archSpan f + ℂ f`. The limit is taken in the closed set
  `W ⊓ X`:
  - for principal `a`, the vector `R(a_∞, z_f) f − ∏_S ω_v(z_v/a) f` equals
    `R(a_f⁻¹ z_f) f − D f`, so it lies in `W` (`finite_scalar_formula`) and in `X`;
  - it depends continuously on `(a_∞, a_S)`, by `arch_continuous` and the continuity of `ω_v`;
  - by `weakApproximation`, the point `(z_∞, z_S)` is a limit of principal points.

  Its value there is `R(z) f − f`.
* **N9 (`trivCC_of_det_one`).** The same as `trivCC_of_det_one_embedded`, without `hW`. Only
  the cofinite determinant test `∀ᶠ v, WDSL (φ.fin v)` is used.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence MainClauses.ArithmeticGeometry

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-- **N6 object.** The span of the archimedean scalar translates of `f`. -/
def archSpan (f : AdelicFunction F n) : Submodule ℂ (AdelicFunction F n) :=
  Submodule.span ℂ {ψ | ∃ m : (mixedEmbedding.mixedSpace F)ˣ, ψ = rt (jArch (blockScalarDiagonal n m)) f}

lemma mem_archSpan (f : AdelicFunction F n) (m : (mixedEmbedding.mixedSpace F)ˣ) :
    rt (jArch (blockScalarDiagonal n m)) f ∈ archSpan f :=
  Submodule.subset_span ⟨m, rfl⟩

/-- **N7.** Finite-dimensional subspaces of functions on `G(𝔸)` are closed. -/
lemma isClosed_of_finiteDimensional (U : Submodule ℂ (AdelicFunction F n)) [FiniteDimensional ℂ U] :
    IsClosed (U : Set (AdelicFunction F n)) :=
  U.closed_of_finiteDimensional

/-- **N8. `TrivCC` for an arbitrary subquotient, from the finite formula.** -/
theorem trivCC_of_finite_formula (P : Rep F n) (c : FlathDecomposition.Components F n) (e : ∀ p, c.V p)
    (T : (PiTensorProduct ℂ fun p => c.V p) →ₗ[ℂ] AdelicFunction F n) (hT : c.IsProduct P e T)
    (ω : ∀ v : Pl F, (lf v).Kˣ →* ℂˣ) (hωc : ∀ v, Continuous (ω v))
    (hω : ∀ v, (c.fin v).IsCentralCharacter (ω v)) (S : Finset (Pl F)) (hS : ∀ v ∉ S, ω v = 1)
    (hArch : ∀ f ∈ P.V, FiniteDimensional ℂ (archSpan f)) : TrivCC P := by
  intro z f hf
  set zf : (FiniteAdeleRingOf F)ˣ := idFin z
  set Z : G F n := blockScalarDiagonal n (unitVia (finIncl F) zf)
  have hZ : Z = finiteAdelicInclusion (blockScalarDiagonal n zf) := (finiteAdelicInclusion_scalar zf).symm
  have hf' : rt Z f ∈ P.V := by rw [hZ]; exact (P.irr.2.1 f hf).2.2 _
  -- the finite slice `X = R(z_f) archSpan f + ℂ f` and the closed set `W ⊓ X`
  have := hArch f hf
  set X : Submodule ℂ (AdelicFunction F n) := (archSpan f).map (rtL Z) ⊔ Submodule.span ℂ {f}
  have hXfd : FiniteDimensional ℂ X := Submodule.finiteDimensional_sup _ _
  set Y : Submodule ℂ (AdelicFunction F n) := P.W ⊓ X
  have hYfd : FiniteDimensional ℂ Y := Submodule.finiteDimensional_inf_right _ _
  have hYc : IsClosed (Y : Set (AdelicFunction F n)) := isClosed_of_finiteDimensional Y
  -- archimedean continuity of `R(·) R(Z) f`, at every base point
  choose H hHc hHeq using fun g => arch_continuous P hf' g
  -- the finite correction, extended by `0`
  let zv : (v : S) → v.1.adicCompletion F := fun v => ((finUnitAt zf v.1 : (v.1.adicCompletion F)ˣ) : v.1.adicCompletion F)
  let D : ((v : S) → v.1.adicCompletion F) → ℂ := fun x => ∏ v : S, extChar (ω v.1) (zv v * (x v)⁻¹)
  let Ψ : (mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F)) → AdelicFunction F n :=
    fun p g => H g p.1 - D p.2 * f g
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
  have hDc : ContinuousOn (fun p : mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F) => D p.2) O := by
    refine continuousOn_finsetProd _ fun v _ => ?_
    refine (extChar_continuousOn (ω v.1) (hωc v.1)).comp ?_ ?_
    · exact continuousOn_const.mul ((continuousOn_inv₀).comp (continuous_apply v |>.comp continuous_snd).continuousOn
        fun p hp => hp.2 v)
    · intro p hp
      exact mul_ne_zero (finUnitAt zf v.1).ne_zero (inv_ne_zero (hp.2 v))
  have hΨc : ContinuousOn Ψ O := by
    refine continuousOn_pi.2 fun g => ?_
    exact ((hHc g).comp continuous_fst.continuousOn fun p hp => hp.1).sub (hDc.mul continuousOn_const)
  -- principal points land in `W ⊓ X`
  let pt : F → (mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F)) :=
    fun a => (mixedEmbedding F a, fun v : S => algebraMap F (v.1.adicCompletion F) a)
  have hprin : Ψ '' (O ∩ Set.range pt) ⊆ Y := by
    rintro _ ⟨_, ⟨hp, a, rfl⟩, rfl⟩
    have ha : a ≠ 0 := by rintro rfl; exact not_isUnit_zero (M₀ := mixedEmbedding.mixedSpace F) (by simpa [pt] using hp.1)
    set ua : Fˣ := Units.mk0 a ha
    set m : (mixedEmbedding.mixedSpace F)ˣ := Units.map (mixedEmbedding F).toMonoidHom ua
    have hm : mixedUnit m = principalInf ua := (principalInf_eq ua).symm
    set A : G F n := blockScalarDiagonal n (infUnit (principalInf ua))
    set b : (FiniteAdeleRingOf F)ˣ := (principalFin ua)⁻¹ * zf
    -- `H g (mixedEmbedding a) = R(A) R(Z) f (g)`
    have hH : (fun g => H g (pt a).1) = rt A (rt Z f) := by
      funext g
      have := hHeq g m
      rw [hm] at this
      exact this.symm
    -- `R(A) R(Z) f = R(b) f`, by principal invariance
    have hAZ : A * Z = blockScalarDiagonal n (principal ua) * blockScalarDiagonal n (unitVia (finIncl F) b) := by
      have hb : unitVia (finIncl F) b = (unitVia (finIncl F) (principalFin ua))⁻¹ * unitVia (finIncl F) zf := by
        show unitViaHom (finIncl F) b = (unitViaHom (finIncl F) (principalFin ua))⁻¹ * unitViaHom (finIncl F) zf
        rw [map_mul, map_inv]
      rw [principal_eq, hb, ← blockScalarDiagonal_mul, ← blockScalarDiagonal_mul]
      congr 1
      group
    have hRb : rt A (rt Z f) = rt (finiteAdelicInclusion (blockScalarDiagonal n b)) f := by
      rw [← rt_mul, hAZ, rt_mul, ← finiteAdelicInclusion_scalar]
      exact rt_principal P ((P.irr.2.1 f hf).2.2 _) ua
    -- the correction at the principal point
    have hDa : D (pt a).2 = ∏ v ∈ S, (ω v (finUnitAt b v) : ℂ) := by
      rw [← Finset.prod_coe_sort S]
      refine Finset.prod_congr rfl fun v _ => ?_
      have hne : zv v * ((pt a).2 v)⁻¹ ≠ 0 :=
        mul_ne_zero (finUnitAt zf v.1).ne_zero (inv_ne_zero ((map_ne_zero _).2 ha))
      simp only [extChar]
      rw [dite_eq_right hne]
      congr 2
      apply Units.ext
      show zv v * (algebraMap F (v.1.adicCompletion F) a)⁻¹ = algebraMap F (v.1.adicCompletion F) a⁻¹ * zv v
      rw [map_inv₀, mul_comm]
    have hΨa : Ψ (pt a) = rt (finiteAdelicInclusion (blockScalarDiagonal n b)) f -
        (∏ v ∈ S, (ω v (finUnitAt b v) : ℂ)) • f := by
      funext g
      simp only [Ψ, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
      rw [← hDa, ← hRb, ← hH]
    refine ⟨?_, ?_⟩
    · rw [hΨa]; exact finite_scalar_formula P c e T hT ω hω S hS b hf
    · -- membership in the slice `X`
      have h1 : rt A (rt Z f) ∈ (archSpan f).map (rtL Z) := by
        refine ⟨rt A f, ?_, ?_⟩
        · have := mem_archSpan f m
          rwa [jArch_scalar, hm] at this
        · show rt Z (rt A f) = rt A (rt Z f)
          rw [← rt_mul, ← rt_mul, blockScalarDiagonal_comm]
      have : Ψ (pt a) = rt A (rt Z f) - D (pt a).2 • f := by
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
  set pstar : (mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F)) := ((mz : mixedEmbedding.mixedSpace F), zv)
  have hpstar : pstar ∈ O := ⟨mz.isUnit, fun v => (finUnitAt zf v.1).ne_zero⟩
  have hmem : Ψ pstar ∈ Y := by
    have hcl : pstar ∈ closure (O ∩ Set.range pt) := (weakApproximation S).open_subset_closure_inter hO hpstar
    have := ((hΨc pstar hpstar).mono Set.inter_subset_left).mem_closure_image hcl
    exact closure_minimal hprin hYc this
  have hΨstar : Ψ pstar = rt (blockScalarDiagonal n z) f - f := by
    funext g
    have hD1 : D pstar.2 = 1 := by
      refine Finset.prod_eq_one fun v _ => ?_
      have hne : zv v * (zv v)⁻¹ ≠ 0 := by
        rw [mul_inv_cancel₀ (finUnitAt zf v.1).ne_zero]; exact one_ne_zero
      change extChar (ω v.1) (zv v * (zv v)⁻¹) = 1
      simp only [extChar]
      rw [dite_eq_right hne]
      have : Units.mk0 (zv v * (zv v)⁻¹) hne = 1 := Units.ext (mul_inv_cancel₀ (finUnitAt zf v.1).ne_zero)
      rw [this, map_one, Units.val_one]
    have hHz : H g mz = rt (blockScalarDiagonal n z) f g := by
      have := hHeq g mz
      rw [hmz] at this
      rw [← this]
      conv_rhs => rw [idele_eq z, blockScalarDiagonal_mul, rt_mul]
      rfl
    simp only [Ψ, pstar, Pi.sub_apply, hD1, one_mul]
    rw [hHz]
  rw [← hΨstar]
  exact hmem.1

/-- **N9. `det = 1` at almost all places ⇒ `TrivCC`, for an arbitrary subquotient.** The archimedean
slice finiteness `hArch` is the one intermediate hypothesis. -/
theorem trivCC_of_det_one {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec)
    (hLCC : LocalCentralCharacters) (hFact : FlathDecomposition.Factorisation F)
    (hU : FlathDecomposition.Uniqueness F rec) (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (hgood : ∀ᶠ v in cofinite, WDSL (φ.fin v))
    (hArch : ∀ f ∈ P.V, FiniteDimensional ℂ (archSpan f)) : TrivCC P := by
  obtain ⟨c, hc⟩ := (hFact n P).2.1
  have hcRec : c.Rec rec φ := (((hU n P).2 φ hφ).2.1 c).1 hc
  obtain ⟨⟨e, he⟩, hT, -⟩ := ((hFact n P).2.2 c).2 hc
  obtain ⟨T, hT⟩ := hT e he
  choose ω hωc hω using fun v : Pl F => hLCC (lf v) n (c.fin v)
  obtain ⟨S, hS⟩ := exists_bad_finset hA hL c.fin hcRec.1 hgood ω hω
  exact trivCC_of_finite_formula P c e T hT ω hωc hω S hS hArch

/-- **N9 with `Matching`.** -/
theorem trivCC_of_det_one_matching {ℓ : ℕ} [Fact ℓ.Prime] {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (hdet : ∀ g, (ρ g).val.det = 1) (hm : Mirror.Model.Matching ι ρ φ)
    (hArch : ∀ f ∈ P.V, FiniteDimensional ℂ (archSpan f)) : TrivCC P :=
  trivCC_of_det_one hA hL hLCC hFact hU P hφ (good_places_WDSL hLD hFr ι ρ hdet hm) hArch

end PGLDecorated

end
