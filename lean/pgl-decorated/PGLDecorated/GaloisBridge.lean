import PGLDecorated.Mirror
import PGLDecorated.CentralCharacter
import PGLDecorated.Hypotheses
import PGLDecorated.CGroup

/-!
# Galois side of the determinant bridge (Lemma 3.4, `k = 0`, direction ⇐), without Chebotarev

Dossier reference: `PGL-FULL-CLOSURE.md` Lemma 3.4: `det ρ = ε^k ⟺ ω_P = |·|^k` whenever
`Matching ι ρ φ` and `P.Rec rec φ`.

**Proved here (`det_eq_one_of_finTrivCC`).** Suppose a `Rep` `P` has trivial finite-adelic central
character (`FinTrivCC`, implied by `TrivCC` and invariant under `IsoTo`), and its family `φ` matches
a continuous `ρ`. Then `det ρ = 1` on all of `Gal(F̄/F)`.

This follows the route of `PGL-PINNED-CENTRAL-BRIDGE.md` §1; the earlier `FrobeniusDense`
hypothesis is eliminated.
1. **Good places** (`frob_det_one_ae`, the old `hgood` step factored out). At almost every `v`,
   `φ.fin v` is unramified and `SL_n`-valued (pinned `cc`). So for every arithmetic Frobenius
   lift `g`, the characteristic roots of `ρ(g⁻¹)` have product `1`: the **inverse** Frobenius
   is kept. For `δ = det ρ` viewed in `GL_1`, this is `Eigenvalues ι δ v {1}`.
2. **One trivial family.** `oneFam` has trivial Weil actions, zero monodromy and trivial
   archimedean parts. The singleton `{1}` witnesses both `Matching ι 1 oneFam` and
   `Matching ι δ oneFam`.
3. **Isobaricity.** Apply the Strong Artin projection to the trivial complex representation and
   `oneFam`. The identity intertwiners prove `oneFam.Gal 1`. Then enlarge `{0}` to `univ`.
4. **Rank one** `AdicReciprocity.representation_unique` (`AdicStatement.lean`, lines 25–35 at the
   pin) applies to `1, δ`: both are continuous and semisimple, and no geometricity is needed. It
   gives `δ = T · 1 · T⁻¹ = 1`.

Steps 2–4 are factored out as `rankOne_eq_one`, and as the rank-one uniqueness lemma for
`det ρ / χ` with an arbitrary continuous character `χ` (`det_eq_char_of_frob`). The theorem
`det_eq_one_of_finTrivCC` is its case `χ = 1`; `Cyclotomic.lean` uses `χ = ε_ℓ^k`.

Inputs: pinned `cc`, `LocalDataNonempty`, `Mirror.Model.AdicReciprocity rec F 1 ι` and
`Mirror.Model.StrongArtinIsobaric rec F`. The last two are verbatim/projection mirrors, discharged
in `PGLDecoratedPinned/Transport.lean` from the real `Model.AdicReciprocity` /
`Model.StrongArtin`. The latter comes from `Results.base_change_induction_strong_artin`
(`Results/Main.lean`, line 139).
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter
open AutomorphicRepresentation LocalCorrespondence MainClauses.ArithmeticGeometry
open Matrix
open PGLDecorated.Mirror (IsSemisimple IsIrreducible)
open PGLDecorated.Mirror.Model (Matching Isobaric AdicReciprocity StrongArtinIsobaric)
open MainClauses.ArithmeticGeometry.Model (Eigenvalues)

variable {F : Type} [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime]

/-- `det` is the product of the roots of the characteristic polynomial, after `ι`. -/
lemma det_map_eq_prod_roots (ι : PadicAlgCl ℓ ≃+* ℂ) (M : Matrix (Fin n) (Fin n) (PadicAlgCl ℓ)) :
    ι M.det = (M.charpoly.map ι.toRingHom).roots.prod := by
  rw [← Matrix.charpoly_map, ← Matrix.det_eq_prod_roots_charpoly]
  exact (RingHom.map_det ι.toRingHom M)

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

/-- At almost every place, the determinant of `ρ` at **every** inverse arithmetic Frobenius lift
equals the determinant of the matched family at **every** geometric Frobenius (`deg Φ = -1`). The
lifts and `Φ` need not come from a common embedding of closures: both sides are the product of the
same multiset `b v`. -/
lemma frob_det_ae (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    {φ : Fam F n} (hm : Matching ι ρ φ) :
    ∀ᶠ v : HeightOneSpectrum (𝓞 F) in cofinite, ∀ Φ : (lf v).W, LF.deg Φ = -1 →
      ∀ 𝔓 : Ideal (𝓞 (AlgebraicClosure F)), 𝔓.IsMaximal → 𝔓.LiesOver v.asIdeal →
        ∀ g : Gal(AlgebraicClosure F/F), (∀ x : 𝓞 (AlgebraicClosure F), g • x - x ^ Ideal.absNorm v.asIdeal ∈ 𝔓) →
          ι (ρ g⁻¹).val.det = ((φ.fin v).ρ Φ).det := by
  obtain ⟨b, hb, hev⟩ := hm
  filter_upwards [hb, hev] with v hv hv'
  intro Φ hΦ 𝔓 h𝔓 hlies g hg
  rw [det_map_eq_prod_roots, hv' 𝔓 h𝔓 hlies g hg, ← hv.2 Φ hΦ, ← Matrix.det_eq_prod_roots_charpoly]

/-! ### Rank-one uniqueness for `det ρ / χ` -/

/-- **Rank-one uniqueness.** A continuous rank-one `η` whose inverse-Frobenius eigenvalue is `1` at
almost every place is trivial. The trivial family `oneFam` is isobaric (Strong Artin projection)
and matches both `1` and `η` with multiset `{1}`; pinned rank-one `representation_unique` gives
`η = T · 1 · T⁻¹ = 1`. Both are semisimple by dimension one; no geometricity is used. -/
theorem rankOne_eq_one {rec : Rec} (hSA : StrongArtinIsobaric rec F) (ι : PadicAlgCl ℓ ≃+* ℂ)
    (hAR1 : AdicReciprocity rec F 1 ι) (η : Gal(AlgebraicClosure F/F) →* GL (Fin 1) (PadicAlgCl ℓ))
    (hη : Continuous η)
    (hev : ∀ᶠ v : HeightOneSpectrum (𝓞 F) in cofinite, Eigenvalues ι η v.asIdeal {1}) :
    ∀ g, η g = 1 := by
  have hiso : Isobaric rec (oneFam F) .univ :=
    isobaric_univ (hSA 1 1 continuous_const (oneFam F) oneFam_gal)
  have hm1 : Matching ι (1 : Gal(AlgebraicClosure F/F) →* GL (Fin 1) (PadicAlgCl ℓ)) (oneFam F) := by
    refine ⟨fun _ => {1}, oneFam_hasFrob, Filter.Eventually.of_forall fun v 𝔓 _ _ g _ => ?_⟩
    have : ((1 : Gal(AlgebraicClosure F/F) →* GL (Fin 1) (PadicAlgCl ℓ)) g⁻¹).val = Matrix.scalar (Fin 1) 1 := by simp
    rw [this, charpoly_scalar_one, map_one]
  obtain ⟨T, hT⟩ := (hAR1.representation_unique 1 η (oneFam F) hiso continuous_const
    (isSemisimple_fin_one _) hη (isSemisimple_fin_one _) hm1).1 ⟨fun _ => {1}, oneFam_hasFrob, hev⟩
  intro g
  rw [hT g, MonoidHom.one_apply, mul_one, mul_inv_cancel]

/-- The rank-one representation `det ρ · χ⁻¹`, sent to scalar `1 × 1` matrices (not a twist of the
rank-`n` matrix `ρ`). -/
def ratioRep (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (χ : Gal(AlgebraicClosure F/F) →* (PadicAlgCl ℓ)ˣ) :
    Gal(AlgebraicClosure F/F) →* GL (Fin 1) (PadicAlgCl ℓ) :=
  (CGroup.scal (PadicAlgCl ℓ) 1).comp ((Matrix.GeneralLinearGroup.det.comp ρ) / χ)

omit [NumberField F] in
lemma ratioRep_val (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (χ : Gal(AlgebraicClosure F/F) →* (PadicAlgCl ℓ)ˣ) (g : Gal(AlgebraicClosure F/F)) :
    (ratioRep ρ χ g).val = Matrix.scalar (Fin 1) ((ρ g).val.det * ((χ g)⁻¹ : (PadicAlgCl ℓ)ˣ)) := by
  simp [ratioRep, div_eq_mul_inv, Matrix.GeneralLinearGroup.val_det_apply]

omit [NumberField F] in
lemma ratioRep_continuous {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)}
    {χ : Gal(AlgebraicClosure F/F) →* (PadicAlgCl ℓ)ˣ} (hρ : Continuous ρ) (hχ : Continuous χ) :
    Continuous (ratioRep ρ χ) := by
  have hdet : Continuous (Matrix.GeneralLinearGroup.det.comp ρ) := by
    rw [Units.continuous_iff]
    constructor
    · show Continuous fun g => ((Matrix.GeneralLinearGroup.det (ρ g) : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ)
      simp only [Matrix.GeneralLinearGroup.val_det_apply]
      exact (Units.continuous_val.comp hρ).matrix_det
    · have : (fun g => (((Matrix.GeneralLinearGroup.det.comp ρ) g)⁻¹ : (PadicAlgCl ℓ)ˣ).val) =
          fun g => ((ρ g)⁻¹ : GL (Fin n) (PadicAlgCl ℓ)).val.det := by
        funext g; rw [MonoidHom.comp_apply, ← map_inv, Matrix.GeneralLinearGroup.val_det_apply]
      rw [this]
      exact (Units.continuous_coe_inv.comp hρ).matrix_det
  have hscal : Continuous (CGroup.scal (PadicAlgCl ℓ) 1) := by
    refine Continuous.units_map _ ?_
    have : ((Matrix.scalar (Fin 1) : PadicAlgCl ℓ →+* Matrix (Fin 1) (Fin 1) (PadicAlgCl ℓ)).toMonoidHom :
        PadicAlgCl ℓ → Matrix (Fin 1) (Fin 1) (PadicAlgCl ℓ)) = fun x => Matrix.diagonal fun _ => x := by
      funext x; simp [Matrix.scalar_apply]
    rw [this]
    exact Continuous.matrix_diagonal (continuous_pi fun _ => continuous_id)
  exact hscal.comp (hdet.div' hχ)

/-- **`det ρ = χ` from inverse-Frobenius values (rank-one uniqueness for `det ρ / χ`).** Let `χ`
be any continuous character. If at almost every place `det ρ(g⁻¹) = χ(g⁻¹)` for **every** prime
`𝔓` above `v` and **every** lift `g` satisfying the pinned Frobenius congruences, then
`det ρ = χ`. No semisimplicity of `ρ`, de Rham condition or continuity of `ι` is used. -/
theorem det_eq_char_of_frob {rec : Rec} (hSA : StrongArtinIsobaric rec F) (ι : PadicAlgCl ℓ ≃+* ℂ)
    (hAR1 : AdicReciprocity rec F 1 ι) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (hρ : Continuous ρ) (χ : Gal(AlgebraicClosure F/F) →* (PadicAlgCl ℓ)ˣ) (hχ : Continuous χ)
    (h : ∀ᶠ v : HeightOneSpectrum (𝓞 F) in cofinite,
      ∀ 𝔓 : Ideal (𝓞 (AlgebraicClosure F)), 𝔓.IsMaximal → 𝔓.LiesOver v.asIdeal →
        ∀ g : Gal(AlgebraicClosure F/F), (∀ x : 𝓞 (AlgebraicClosure F), g • x - x ^ Ideal.absNorm v.asIdeal ∈ 𝔓) →
          (ρ g⁻¹).val.det = χ g⁻¹) :
    ∀ g, (ρ g).val.det = χ g := by
  have hη := rankOne_eq_one hSA ι hAR1 (ratioRep ρ χ) (ratioRep_continuous hρ hχ) (by
    filter_upwards [h] with v hv
    intro 𝔓 h𝔓 hlies g hg
    rw [ratioRep_val, hv 𝔓 h𝔓 hlies g hg, Units.mul_inv, charpoly_scalar_one, map_one])
  intro g
  have h1 := congrArg (fun M : GL (Fin 1) (PadicAlgCl ℓ) => M.val 0 0) (hη g)
  simp only [ratioRep_val, Units.val_one, Matrix.scalar_apply, Matrix.diagonal_apply_eq,
    Matrix.one_apply_eq] at h1
  rwa [Units.mul_inv_eq_iff_eq_mul, one_mul] at h1

/-- **Lemma 3.4 (`k = 0`, ⇐): `FinTrivCC ⇒ det ρ = 1`.** The specialization `χ = 1` of
`det_eq_char_of_frob`. Pinned rank-one adic reciprocity (`representation_unique`, which needs
continuity and semisimplicity, not de Rhamness) and the Strong Artin isobaricity projection replace
Chebotarev density. -/
theorem det_eq_one_of_finTrivCC {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hSA : StrongArtinIsobaric rec F) (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR1 : AdicReciprocity rec F 1 ι)
    (P : Rep F n) (hP : FinTrivCC P) {φ : Fam F n} (hφ : P.RecFin rec φ)
    (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (hρ : Continuous ρ) (hm : Matching ι ρ φ) :
    ∀ g, (ρ g).val.det = 1 := by
  have hSL : ∀ v, WDSL (φ.fin v) := finTrivCC_fin_WDSL hL P hP φ hφ
  have := det_eq_char_of_frob hSA ι hAR1 ρ hρ 1 continuous_const (by
    filter_upwards [frob_det_ae ι ρ hm] with v hv
    intro 𝔓 h𝔓 hlies g hg
    obtain ⟨Φ, hΦ⟩ := (hLD.1 (lf v)).2.2
    have h1 : ι (ρ g⁻¹).val.det = ι 1 := by rw [hv Φ hΦ 𝔓 h𝔓 hlies g hg, hSL v Φ, map_one]
    rw [ι.injective h1, MonoidHom.one_apply, Units.val_one])
  intro g
  rw [this g, MonoidHom.one_apply, Units.val_one]

end PGLDecorated

end
