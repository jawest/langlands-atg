import PGLDecorated.CuspCentral
import PGLDecorated.CGroup

/-!
# The embedded two-way statement of `PGL-PINNED-CENTRAL-BRIDGE.md` §7A

Fix `F`, a rank `n`, pinned local Langlands data and `ι`. Relate the following two sets:
* **Galois side `GalSide ρ`:** geometric, irreducible `ρ : G_F → GL_n(\bar ℚ_ℓ)` with `det ρ = 1`;
* **automorphic side `AutSide P`:** actual pinned **cuspidal** records `P` with trivial scalar
  action (`TrivCC`) that admit an algebraic family.

They are related by `Rel ι ρ P :⇔ ∃ φ, P.Rec rec φ ∧ Matching ι ρ φ`.

**Theorem (`embedded_two_way`).**
1. Every `ρ` on the Galois side is related to some `P` on the automorphic side.
2. Every `P` on the automorphic side is related to some `ρ` on the Galois side.
3. For fixed `ρ`, two related records are isomorphic (pinned `IsoTo`). Equality of records is
   `cuspidal_record_eq` (heavy import, see `PGLDecoratedCentral`).
4. For fixed `P`, two related `ρ, ρ'` are conjugate by an element of `SL_n(\bar ℚ_ℓ)`.
5. `Rel` is invariant under conjugation of `ρ`.

So `Rel` induces a bijection between `SL_n`-conjugacy classes and isomorphism classes of records.
Record equality makes it a bijection onto records once `PGLDecoratedCentral` compiles.

**The determinant (2).** `det ρ = 1` is proved **without Chebotarev**, by the rank-one route of
the bridge's §1:
* the trivial rank-one family `oneFam` satisfies `oneFam.Gal 1`;
* pinned Strong Artin then makes `oneFam` isobaric;
* `oneFam` matches both the trivial character and `δ = det ρ`, because the good Frobenius
  determinants are `1` (pinned `cc`, from `FinTrivCC`);
* `representation_unique` in rank one gives `δ = 1`.

Hypotheses (types mirrored verbatim, conformance in the heavy layer):
* `Mirror.Model.AdicReciprocity rec F r ι`: five fields of the pinned clause, for every rank;
* `Mirror.Model.StrongArtinIsobaric rec F`: a projection of the pinned `Model.StrongArtin`;
* `CuspFamiliesIsobaric rec F`: families of embedded cusps are isobaric. This is **derived** from
  the pinned forms dictionary in `PGLDecoratedCentral/CuspCentralPinned.lean` (heavy); it is not
  a published input;
* the pinned light clauses already used by `trivCC_of_det_one_cuspidal`.

No published hypothesis is used.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence MainClauses.ArithmeticGeometry
open PGLDecorated.Mirror (IsSemisimple IsIrreducible)
open PGLDecorated.Mirror.Model (Matching Isobaric Algebraic AdicReciprocity StrongArtinIsobaric)
open MainClauses.ArithmeticGeometry.Model (Geometric Eigenvalues)

variable {F : Type} [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime]

/-! ### Generalities -/

lemma isSemisimple_of_isIrreducible {G E : Type} [Group G] [Field E] {m : ℕ} {τ : G →* GL (Fin m) E}
    (h : IsIrreducible τ) : IsSemisimple τ := by
  intro W hW
  rcases h.2 W hW with rfl | rfl
  · exact ⟨⊤, fun g v _ => Submodule.mem_top, isCompl_bot_top⟩
  · exact ⟨⊥, fun g v hv => by rw [(Submodule.mem_bot E).1 hv, Matrix.mulVec_zero]; exact Submodule.zero_mem _,
      isCompl_top_bot⟩

lemma submodule_fin_one {E : Type} [Field E] (W : Submodule E (Fin 1 → E)) : W = ⊥ ∨ W = ⊤ := by
  by_cases hW : W = ⊥
  · exact Or.inl hW
  · right
    obtain ⟨w, hw, hw0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hW
    have h0 : w 0 ≠ 0 := fun h => hw0 (funext fun i => by fin_cases i; exact h)
    refine eq_top_iff.2 fun x _ => ?_
    have : x = (x 0 / w 0) • w := funext fun i => by
      fin_cases i; simp [div_mul_cancel₀ _ h0]
    rw [this]; exact W.smul_mem _ hw

lemma isSemisimple_fin_one {G E : Type} [Group G] [Field E] (τ : G →* GL (Fin 1) E) : IsSemisimple τ := by
  intro W hW
  rcases submodule_fin_one W with rfl | rfl
  · exact ⟨⊤, fun g v _ => Submodule.mem_top, isCompl_bot_top⟩
  · exact ⟨⊥, fun g v hv => by rw [(Submodule.mem_bot E).1 hv, Matrix.mulVec_zero]; exact Submodule.zero_mem _,
      isCompl_top_bot⟩

lemma isobaric_univ {rec : Rec} {m : ℕ} {ψ : Fam F m} {u : Set ℝ} (h : Isobaric rec ψ u) : Isobaric rec ψ .univ := by
  obtain ⟨r, m', σ, x, h', P, hsum, -, hanti, hq, hM⟩ := h
  exact ⟨r, m', σ, x, h', P, hsum, fun _ => Set.mem_univ _, hanti, hq, hM⟩

/-! ### The trivial rank-one family -/

/-- The trivial one-dimensional WD representation. -/
def trivWD (x : LF) : WD x 1 where
  ρ := 1
  N := 0
  smooth := by simp
  nil := IsNilpotent.zero
  rel := fun w => by simp
  ss := fun w => by simp

variable (F) in
/-- The trivial rank-one family. -/
def oneFam : Fam F 1 where
  fin v := trivWD (lf v)
  inf _ := 1

lemma oneFam_gal : (oneFam F).Gal (1 : Gal(AlgebraicClosure F/F) →* GL (Fin 1) ℂ) := by
  refine ⟨fun v ι' _ => ⟨rfl, 1, fun w g _ => ?_⟩, fun θ => ⟨1, fun w g _ z => ?_⟩⟩
  · simp [oneFam, trivWD]
  · simp [oneFam]

lemma charpoly_scalar_one (d : PadicAlgCl ℓ) (ι : PadicAlgCl ℓ ≃+* ℂ) :
    ((Matrix.scalar (Fin 1) d).charpoly.map ι.toRingHom).roots = {ι d} := by
  have : (Matrix.scalar (Fin 1) d).charpoly = Polynomial.X - Polynomial.C d := by
    simp [Matrix.charpoly, Matrix.charmatrix]
  rw [this, Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C, Polynomial.roots_X_sub_C]
  rfl

lemma oneFam_hasFrob : CompletedLFunctionResults.HasFrobeniusEigenvalues (oneFam F) (fun _ => {1}) := by
  refine Filter.Eventually.of_forall fun v => ⟨⟨rfl, ?_⟩, fun Φ _ => ?_⟩
  · rw [WD.inv_eq_top_iff]; intro w _; rfl
  · show ((1 : Matrix (Fin 1) (Fin 1) ℂ)).charpoly.roots = {1}
    have : (1 : Matrix (Fin 1) (Fin 1) ℂ) = Matrix.scalar (Fin 1) 1 := by simp
    rw [this, show (Matrix.scalar (Fin 1) (1 : ℂ)).charpoly = Polynomial.X - Polynomial.C 1 by
      simp [Matrix.charpoly, Matrix.charmatrix], Polynomial.roots_X_sub_C]

/-- The determinant character of `ρ`, as a rank-one representation. -/
def detRep (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) :
    Gal(AlgebraicClosure F/F) →* GL (Fin 1) (PadicAlgCl ℓ) :=
  (CGroup.scal (PadicAlgCl ℓ) 1).comp (Matrix.GeneralLinearGroup.det.comp ρ)

omit [NumberField F] in
lemma detRep_val (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (g) :
    (detRep ρ g).val = Matrix.scalar (Fin 1) (ρ g).val.det := rfl

omit [NumberField F] in
lemma detRep_continuous {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)} (hρ : Continuous ρ) :
    Continuous (detRep ρ) := by
  rw [Units.continuous_iff]
  constructor
  · show Continuous fun g => Matrix.scalar (Fin 1) (ρ g).val.det
    exact (continuous_pi fun i => continuous_pi fun j => by
      simp only [Matrix.scalar_apply, Matrix.diagonal_apply]
      split_ifs
      · exact (Units.continuous_val.comp hρ).matrix_det
      · exact continuous_const)
  · show Continuous fun g => ((detRep ρ g)⁻¹ : GL (Fin 1) (PadicAlgCl ℓ)).val
    have : (fun g => ((detRep ρ g)⁻¹ : GL (Fin 1) (PadicAlgCl ℓ)).val) =
        fun g => Matrix.scalar (Fin 1) ((ρ g)⁻¹ : GL (Fin n) (PadicAlgCl ℓ)).val.det := by
      funext g; rw [← map_inv, detRep_val, map_inv]
    rw [this]
    exact continuous_pi fun i => continuous_pi fun j => by
      simp only [Matrix.scalar_apply, Matrix.diagonal_apply]
      split_ifs
      · exact (Units.continuous_coe_inv.comp hρ).matrix_det
      · exact continuous_const

/-! ### `det ρ = 1` from the central action, via rank one (no Chebotarev) -/

/-- At almost every place, the Frobenius determinant of `ρ` is `1`, provided the matched family
is `SL_n`-valued there. -/
lemma frob_det_one_ae (hLD : LocalDataNonempty) (ι : PadicAlgCl ℓ ≃+* ℂ)
    (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) {φ : Fam F n} (hm : Matching ι ρ φ)
    (hSL : ∀ v, WDSL (φ.fin v)) :
    ∀ᶠ v : HeightOneSpectrum (𝓞 F) in cofinite, Eigenvalues ι (detRep ρ) v.asIdeal {1} := by
  obtain ⟨b, hb, hev⟩ := hm
  filter_upwards [hb, hev] with v hv hv'
  intro 𝔓 h𝔓 hlies g hg
  obtain ⟨Φ, hΦ⟩ := (hLD.1 (lf v)).2.2
  have hprod : (b v).prod = 1 := by
    rw [← hv.2 Φ hΦ, ← Matrix.det_eq_prod_roots_charpoly]; exact hSL v Φ
  have hdet : ι (ρ g⁻¹).val.det = 1 := by rw [det_map_eq_prod_roots, hv' 𝔓 h𝔓 hlies g hg, hprod]
  rw [detRep_val, charpoly_scalar_one, hdet]

/-- **`FinTrivCC ⇒ det ρ = 1`, rank-one route.** Pinned rank-one adic reciprocity and the Strong
Artin projection replace Chebotarev density. -/
theorem det_one_of_finTrivCC_rankOne {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hSA : StrongArtinIsobaric rec F) (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR1 : AdicReciprocity rec F 1 ι)
    (P : Rep F n) (hP : FinTrivCC P) {φ : Fam F n} (hφ : P.RecFin rec φ)
    (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (hρ : Continuous ρ) (hm : Matching ι ρ φ) :
    ∀ g, (ρ g).val.det = 1 := by
  have hSL : ∀ v, WDSL (φ.fin v) := finTrivCC_fin_WDSL hL P hP φ hφ
  have hiso : Isobaric rec (oneFam F) .univ :=
    isobaric_univ (hSA 1 1 continuous_const (oneFam F) oneFam_gal)
  have hm1 : Matching ι (1 : Gal(AlgebraicClosure F/F) →* GL (Fin 1) (PadicAlgCl ℓ)) (oneFam F) := by
    refine ⟨fun _ => {1}, oneFam_hasFrob, Filter.Eventually.of_forall fun v 𝔓 _ _ g _ => ?_⟩
    have : ((1 : Gal(AlgebraicClosure F/F) →* GL (Fin 1) (PadicAlgCl ℓ)) g⁻¹).val = Matrix.scalar (Fin 1) 1 := by simp
    rw [this, charpoly_scalar_one, map_one]
  have hmδ : Matching ι (detRep ρ) (oneFam F) := ⟨fun _ => {1}, oneFam_hasFrob, frob_det_one_ae hLD ι ρ hm hSL⟩
  obtain ⟨T, hT⟩ := (hAR1.representation_unique 1 (detRep ρ) (oneFam F) hiso continuous_const
    (isSemisimple_fin_one _) (detRep_continuous hρ) (isSemisimple_fin_one _) hm1).1 hmδ
  intro g
  have h1 := congrArg (fun M : GL (Fin 1) (PadicAlgCl ℓ) => M.val 0 0) (hT g)
  simp only [MonoidHom.one_apply, mul_one, mul_inv_cancel, Units.val_one] at h1
  rw [detRep_val] at h1
  simpa using h1

/-! ### Matching is invariant under conjugation -/

lemma matching_conj {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ ρ' : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)}
    (T : GL (Fin n) (PadicAlgCl ℓ)) (hT : ∀ g, ρ' g = T * ρ g * T⁻¹) {φ : Fam F n} :
    Matching ι ρ φ ↔ Matching ι ρ' φ := by
  have key : ∀ g, (ρ' g).val.charpoly = (ρ g).val.charpoly := fun g => by
    rw [hT g, Units.val_mul, Units.val_mul, Matrix.coe_units_inv, Matrix.charpoly_units_conj]
  constructor <;> rintro ⟨b, hb, hev⟩ <;> refine ⟨b, hb, ?_⟩ <;> filter_upwards [hev] with v hv <;>
    intro 𝔓 h𝔓 hlies g hg
  · rw [key]; exact hv 𝔓 h𝔓 hlies g hg
  · rw [← key]; exact hv 𝔓 h𝔓 hlies g hg

/-! ### The two sides and the relation -/

/-- Families of embedded cusps are isobaric. Derived from the pinned forms dictionary in
`PGLDecoratedCentral/CuspCentralPinned.lean` (`cuspFamiliesIsobaric_of_forms`). -/
def CuspFamiliesIsobaric (rec : Rec) (F : Type) [Field F] [NumberField F] : Prop :=
  ∀ (m : ℕ) (P : Rep F m) (φ : Fam F m), P.Cuspidal → P.Rec rec φ → Isobaric rec φ .univ

/-- Galois side: geometric, irreducible, determinant one. -/
def GalSide (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) : Prop :=
  Geometric ρ ∧ IsIrreducible ρ ∧ ∀ g, (ρ g).val.det = 1

/-- Automorphic side: an actual embedded cusp with trivial scalar action and an algebraic family. -/
def AutSide (rec : Rec) (P : Rep F n) : Prop :=
  P.Cuspidal ∧ TrivCC P ∧ ∃ φ, P.Rec rec φ ∧ Algebraic φ

/-- The relation of §7A. -/
def Rel (rec : Rec) (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (P : Rep F n) : Prop :=
  ∃ φ, P.Rec rec φ ∧ Matching ι ρ φ

/-- **§7A, the embedded two-way statement.** -/
theorem embedded_two_way {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR : ∀ r, AdicReciprocity rec F r ι) (hSA : StrongArtinIsobaric rec F)
    (hCI : CuspFamiliesIsobaric rec F) :
    (∀ ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ), GalSide ρ → ∃ P, AutSide rec P ∧ Rel rec ι ρ P) ∧
    (∀ P : Rep F n, AutSide rec P → ∃ ρ, GalSide ρ ∧ Rel rec ι ρ P) ∧
    (∀ (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (P P' : Rep F n), GalSide ρ → AutSide rec P →
      AutSide rec P' → Rel rec ι ρ P → Rel rec ι ρ P' → P'.IsoTo P.W P.V) ∧
    (∀ (P : Rep F n) (ρ ρ' : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)), AutSide rec P → GalSide ρ →
      GalSide ρ' → Rel rec ι ρ P → Rel rec ι ρ' P →
      ∃ T : Matrix.SpecialLinearGroup (Fin n) (PadicAlgCl ℓ), ∀ g,
        ρ' g = Matrix.SpecialLinearGroup.toGL T * ρ g * (Matrix.SpecialLinearGroup.toGL T)⁻¹) ∧
    (∀ (ρ ρ' : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (P : Rep F n) (T : GL (Fin n) (PadicAlgCl ℓ)),
      (∀ g, ρ' g = T * ρ g * T⁻¹) → (Rel rec ι ρ P ↔ Rel rec ι ρ' P)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- ρ ↦ P: `automorphic`, `cuspidal`, then the central theorem
    rintro ρ ⟨hgeo, hirr, hdet⟩
    obtain ⟨ψ, hψ, hm⟩ := (hAR n).automorphic ρ hgeo (isSemisimple_of_isIrreducible hirr)
    obtain ⟨halg, hcusp⟩ := (hAR n).cuspidal ρ ψ hgeo (isSemisimple_of_isIrreducible hirr) hψ hm
    obtain ⟨P, hP, hPψ⟩ := hcusp.1 hirr
    exact ⟨P, ⟨hP, trivCC_of_det_one_cuspidal hA hL hLD hFr hLCC hFact hU P hP hPψ ι ρ hdet hm, ψ, hPψ, halg⟩,
      ψ, hPψ, hm⟩
  · -- P ↦ ρ: `galois`, `cuspidal`, and the rank-one determinant
    rintro P ⟨hP, hcc, φ, hφ, halg⟩
    have hiso := hCI n P φ hP hφ
    obtain ⟨ρ, hgeo, hss, hm⟩ := (hAR n).galois φ hiso halg
    have hirr : IsIrreducible ρ := ((hAR n).cuspidal ρ φ hgeo hss hiso hm).2.2 ⟨P, hP, hφ⟩
    exact ⟨ρ, ⟨hgeo, hirr, det_one_of_finTrivCC_rankOne hL hLD hSA ι (hAR 1) P hcc.finTrivCC hφ.1 ρ
      hgeo.continuous hm⟩, φ, hφ, hm⟩
  · -- fixed ρ: `form_unique` and Flath
    rintro ρ P P' ⟨hgeo, hirr, -⟩ ⟨hP, -⟩ ⟨hP', -⟩ ⟨φ, hφ, hm⟩ ⟨φ', hφ', hm'⟩
    have hiso : φ.Iso φ' :=
      ((hAR n).form_unique ρ φ φ' (hCI n P φ hP hφ) (hCI n P' φ' hP' hφ') hm).1 hm'
    exact (isoTo_iff_fam_iso hU hφ hφ').2 hiso
  · -- fixed P: Flath, `representation_unique`, rescaling to `SL_n`
    rintro P ρ ρ' ⟨hP, -⟩ ⟨hgeo, hirr, -⟩ ⟨hgeo', hirr', -⟩ ⟨φ, hφ, hm⟩ ⟨φ', hφ', hm'⟩
    have hφφ' : φ.Iso φ' := fam_iso_of_rec hU hφ hφ'
    have hm'φ : Matching ι ρ' φ := matching_congr (fun v => WD.iso_symm (hφφ'.1 v)) hm'
    obtain ⟨T, hT⟩ := ((hAR n).representation_unique ρ ρ' φ (hCI n P φ hP hφ) hgeo.continuous
      (isSemisimple_of_isIrreducible hirr) hgeo'.continuous (isSemisimple_of_isIrreducible hirr') hm).1 hm'φ
    have hn : n ≠ 0 := hP.1.ne'
    obtain ⟨S, hS⟩ := CGroup.exists_SL_conj hn T
    exact ⟨S, fun g => by rw [hT g, hS]⟩
  · -- conjugation invariance
    intro ρ ρ' P T hT
    exact ⟨fun ⟨φ, hφ, hm⟩ => ⟨φ, hφ, (matching_conj T hT).1 hm⟩,
      fun ⟨φ, hφ, hm⟩ => ⟨φ, hφ, (matching_conj T hT).2 hm⟩⟩

end PGLDecorated

end
