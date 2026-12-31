import PGLDecorated.Hypotheses

/-!
# Joint weak approximation at `∞ ∪ S`, unconditionally (`weakApproximation`)

This file proves `WeakApproximation F` (`Hypotheses.lean`) for every number field `F`, from
mathlib `d13f23b`. No equivalence between two completed fields is used.

1. **One application of abstract weak approximation.** `AbsoluteValue.denseRange_algebraMap_pi`
   is applied once to the family indexed by `InfinitePlace F ⊕ S`: `w ↦ w.1` and
   `v ↦ NumberField.adicAbv F v`.
   * *Nontriviality.* Infinite places by `InfinitePlace.isNontrivial`. A finite place takes a value
     `< 1` on a nonzero integer of its prime (`FinitePlace.norm_lt_one_iff_mem`).
   * *Pairwise inequivalence.*
     - two infinite places: `InfinitePlace.eq_iff_isEquiv`;
     - infinite against finite: the test element `2`, via `map_natCast` against
       `adicAbv_natCast_le_one` and `IsEquiv.one_lt_iff`;
     - two distinct finite places: an integer in one prime but not the other, with
       `IsEquiv.lt_one_iff` and `FinitePlace.norm_lt_one_iff_mem`.
2. **Maps out of `WithAbs`.**
   * Each finite `WithAbs (adicAbv F v)` maps to `v.adicCompletion F` by `WithAbs.equiv` followed
     by `algebraMap`. It is an isometry (`FinitePlace.norm_embedding` on differences) with dense
     range (`HeightOneSpectrum.denseRange_algebraMap`).
   * Each infinite `WithAbs w.1` maps to `w.Completion` exactly as in
     `InfiniteAdeleRing.denseRange_algebraMap`.
3. **Assembly, keeping the finite coordinates.** Split the dependent product by the `Sum` index
   (`Homeomorph.sumPiEquivProdPi`), map coordinatewise (`DenseRange.piMap`, `DenseRange.prodMap`),
   and compose with `ringEquiv_mixedSpace`. That map is continuous coordinatewise by
   `isometry_extensionEmbedding` and `isometry_extensionEmbeddingOfIsReal`, and it is surjective.
   Finish with `mixedEmbedding_eq_algebraMap_comp`.

Joint density is obtained from the joint density of step 1, never from separate densities.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain InfinitePlace.Completion

variable {F : Type} [Field F] [NumberField F]

/-! ### Step 1: the absolute values -/

/-- The family of absolute values indexed by `InfinitePlace F ⊕ S`. -/
def apxAbv (S : Finset (HeightOneSpectrum (𝓞 F))) : InfinitePlace F ⊕ S → AbsoluteValue F ℝ
  | .inl w => w.1
  | .inr v => HeightOneSpectrum.adicAbv F v.1

lemma adicAbv_lt_one_of_mem (v : HeightOneSpectrum (𝓞 F)) {a : 𝓞 F} (ha : a ∈ v.asIdeal) :
    HeightOneSpectrum.adicAbv F v (algebraMap (𝓞 F) F a) < 1 := by
  rw [← FinitePlace.norm_embedding]; exact (FinitePlace.norm_lt_one_iff_mem F v a).2 ha

lemma adicAbv_lt_one_iff (v : HeightOneSpectrum (𝓞 F)) (a : 𝓞 F) :
    HeightOneSpectrum.adicAbv F v (algebraMap (𝓞 F) F a) < 1 ↔ a ∈ v.asIdeal := by
  rw [← FinitePlace.norm_embedding]; exact FinitePlace.norm_lt_one_iff_mem F v a

lemma adicAbv_isNontrivial (v : HeightOneSpectrum (𝓞 F)) : (HeightOneSpectrum.adicAbv F v).IsNontrivial := by
  obtain ⟨a, ha, ha0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot v.ne_bot
  refine ⟨algebraMap (𝓞 F) F a, ?_, (adicAbv_lt_one_of_mem v ha).ne⟩
  exact (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective (𝓞 F) F)).2 ha0

lemma apxAbv_isNontrivial (S : Finset (HeightOneSpectrum (𝓞 F))) (i : InfinitePlace F ⊕ S) :
    (apxAbv S i).IsNontrivial := by
  rcases i with w | v
  · exact w.isNontrivial
  · exact adicAbv_isNontrivial v.1

/-- An infinite place is never equivalent to a finite one: test `2`. -/
lemma not_isEquiv_inf_fin (w : InfinitePlace F) (v : HeightOneSpectrum (𝓞 F)) :
    ¬ w.1.IsEquiv (HeightOneSpectrum.adicAbv F v) := by
  intro h
  have h1 : 1 < w.1 (2 : F) := by
    have := w.map_natCast 2
    simp only [Nat.cast_ofNat] at this
    rw [show w.1 (2 : F) = w (2 : F) from rfl, this]; norm_num
  have h2 := HeightOneSpectrum.adicAbv_natCast_le_one F v 2
  simp only [Nat.cast_ofNat] at h2
  exact absurd (h.one_lt_iff.1 h1) (not_lt.2 h2)

/-- Distinct finite places are inequivalent: an integer in one prime but not the other. -/
lemma not_isEquiv_fin_fin {v v' : HeightOneSpectrum (𝓞 F)} (hne : v ≠ v') :
    ¬ (HeightOneSpectrum.adicAbv F v).IsEquiv (HeightOneSpectrum.adicAbv F v') := by
  intro h
  have hnle : ¬ v.asIdeal ≤ v'.asIdeal := by
    intro hle
    apply hne
    exact HeightOneSpectrum.ext ((v.isMaximal.eq_of_le v'.isPrime.ne_top hle))
  obtain ⟨a, ha, ha'⟩ := Set.not_subset.1 hnle
  have := (h.lt_one_iff).1 (adicAbv_lt_one_of_mem v ha)
  exact ha' ((adicAbv_lt_one_iff v' a).1 this)

lemma apxAbv_pairwise (S : Finset (HeightOneSpectrum (𝓞 F))) :
    Pairwise fun i j : InfinitePlace F ⊕ S => ¬ (apxAbv S i).IsEquiv (apxAbv S j) := by
  rintro (w | v) (w' | v') hij h
  · exact hij (congrArg Sum.inl ((InfinitePlace.eq_iff_isEquiv).2 h))
  · exact not_isEquiv_inf_fin w v'.1 h
  · exact not_isEquiv_inf_fin w' v.1 h.symm
  · exact not_isEquiv_fin_fin (fun e => hij (congrArg Sum.inr (Subtype.ext e))) h

theorem apx_denseRange (S : Finset (HeightOneSpectrum (𝓞 F))) :
    DenseRange (algebraMap F ((i : InfinitePlace F ⊕ S) → WithAbs (apxAbv S i))) :=
  AbsoluteValue.denseRange_algebraMap_pi (apxAbv_isNontrivial S) (apxAbv_pairwise S)

/-! ### Step 2: maps out of the `WithAbs` factors -/

/-- `WithAbs (adicAbv F v) → v.adicCompletion F`: `WithAbs.equiv`, then `algebraMap`. -/
def finMap (v : HeightOneSpectrum (𝓞 F)) : WithAbs (HeightOneSpectrum.adicAbv F v) →+* v.adicCompletion F :=
  (algebraMap F (v.adicCompletion F)).comp (WithAbs.equiv _).toRingHom

lemma finMap_isometry (v : HeightOneSpectrum (𝓞 F)) : Isometry (finMap v) := by
  refine AddMonoidHomClass.isometry_of_norm (finMap v) fun x => ?_
  show ‖FinitePlace.embedding v (WithAbs.equiv _ x)‖ = ‖x‖
  rw [FinitePlace.norm_embedding]; rfl

lemma finMap_denseRange (v : HeightOneSpectrum (𝓞 F)) : DenseRange (finMap v) := by
  have h : Set.range (finMap v) = Set.range (algebraMap F (v.adicCompletion F)) :=
    (WithAbs.equiv (HeightOneSpectrum.adicAbv F v)).surjective.range_comp (algebraMap F (v.adicCompletion F))
  unfold DenseRange; rw [h]; exact HeightOneSpectrum.denseRange_algebraMap F v

/-- `WithAbs w.1 → w.Completion`, the coercion used in `InfiniteAdeleRing.denseRange_algebraMap`. -/
def infMap (w : InfinitePlace F) : WithAbs w.1 → w.Completion := fun x => (x : w.Completion)

/-! ### Step 3: assembly, keeping the finite coordinates -/

omit [NumberField F] in
lemma ringEquiv_mixedSpace_continuous :
    Continuous (InfiniteAdeleRing.ringEquiv_mixedSpace F) := by
  have : (InfiniteAdeleRing.ringEquiv_mixedSpace F : InfiniteAdeleRing F → mixedEmbedding.mixedSpace F) =
      fun x => (fun v : {w : InfinitePlace F // w.IsReal} => extensionEmbeddingOfIsReal v.2 (x v),
        fun v : {w : InfinitePlace F // w.IsComplex} => extensionEmbedding v.1 (x v)) := by
    funext x; exact InfiniteAdeleRing.ringEquiv_mixedSpace_apply F x
  rw [this]
  refine Continuous.prodMk (continuous_pi fun v => ?_) (continuous_pi fun v => ?_)
  · exact (isometry_extensionEmbeddingOfIsReal v.2).continuous.comp (continuous_apply v.1)
  · exact (isometry_extensionEmbedding v.1).continuous.comp (continuous_apply v.1)

/-- The assembled map out of the abstract product. -/
def apxMap (S : Finset (HeightOneSpectrum (𝓞 F))) :
    ((i : InfinitePlace F ⊕ S) → WithAbs (apxAbv S i)) → mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F) :=
  (Prod.map (InfiniteAdeleRing.ringEquiv_mixedSpace F ∘ Pi.map fun w => infMap w) (Pi.map fun v : S => finMap v.1)) ∘
    Homeomorph.sumPiEquivProdPi (InfinitePlace F) S (fun i => WithAbs (apxAbv S i))

lemma apxMap_continuous (S : Finset (HeightOneSpectrum (𝓞 F))) : Continuous (apxMap S) := by
  refine Continuous.comp ?_ (Homeomorph.sumPiEquivProdPi _ _ _).continuous
  refine Continuous.prodMap ?_ ?_
  · exact ringEquiv_mixedSpace_continuous.comp
      (continuous_pi fun w => (InfinitePlace.Completion.continuous_coe w).comp (continuous_apply w))
  · exact continuous_pi fun v => (finMap_isometry v.1).continuous.comp (continuous_apply v)

lemma apxMap_denseRange (S : Finset (HeightOneSpectrum (𝓞 F))) : DenseRange (apxMap S) := by
  refine DenseRange.comp ?_
    (Homeomorph.sumPiEquivProdPi (InfinitePlace F) S (fun i => WithAbs (apxAbv S i))).surjective.denseRange ?_
  · refine DenseRange.prodMap ?_ ?_
    · exact (InfiniteAdeleRing.ringEquiv_mixedSpace F).surjective.denseRange.comp
        (DenseRange.piMap fun w => InfinitePlace.Completion.denseRange_coe w)
        ringEquiv_mixedSpace_continuous
    · exact DenseRange.piMap fun v => finMap_denseRange v.1
  · exact Continuous.prodMap (ringEquiv_mixedSpace_continuous.comp
      (continuous_pi fun w => (InfinitePlace.Completion.continuous_coe w).comp (continuous_apply w)))
      (continuous_pi fun v => (finMap_isometry v.1).continuous.comp (continuous_apply v))

lemma apxMap_algebraMap (S : Finset (HeightOneSpectrum (𝓞 F))) (a : F) :
    apxMap S (algebraMap F _ a) = (mixedEmbedding F a, fun v : S => algebraMap F (v.1.adicCompletion F) a) := by
  refine Prod.ext ?_ rfl
  rw [InfiniteAdeleRing.mixedEmbedding_eq_algebraMap_comp]
  rfl

/-- **Weak approximation at `∞ ∪ S`, unconditionally.** -/
theorem weakApproximation : WeakApproximation F := by
  intro S
  have h := (apxMap_denseRange S).comp (apx_denseRange S) (apxMap_continuous S)
  have e : apxMap S ∘ algebraMap F _ =
      fun a : F => (mixedEmbedding F a, fun v : S => algebraMap F (v.1.adicCompletion F) a) :=
    funext (apxMap_algebraMap S)
  rwa [e] at h

end PGLDecorated

end
