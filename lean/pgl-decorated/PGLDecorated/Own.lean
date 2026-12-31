import PGLDecorated.Mirror
import PGLDecorated.Flath
import PGLDecorated.Hypotheses

/-!
# The nonsemisimple `own` attachment: existence, uniqueness, exact equivalence, isobaric criterion

Dossier reference: `PGL-FULL-CLOSURE.md` (B3) and Proposition 8.1.

Notation. `IsOwnRep rec ι ρ P` says that `P` is `π_ρ`: `P` has a family `φ` whose finite parts are
Frobenius semisimplifications of the Weil–Deligne representations of `ρ` (the pinned `Semisimplifies`)
and whose archimedean parts are those of an isobaric `ψ` matching `ρ`. This is literally the mirrored
`Gs.IsFamilyOfRep ι ρ ψ φ`.

Hypotheses (all sharply typed; nothing assumes a conclusion):
* `GsClauses rec F`: projection of the pinned `Gs.Automorphy rec F` (`Results.words`), via `Mirror`;
* `GeometricRepresentationsIsobaric rec F`: first conjunct of the pinned
  `Field.GeometricRepresentations rec F`;
* `FlathDecomposition.Uniqueness F rec`: pinned, actual upstream type;
* `LocalDataNonempty`: pinned (`LocalCorrespondence.LLC`), actual upstream type;
* `FrobeniusElementsExist F`: published (Hilbert/Frobenius; see `Hypotheses.lean`).

Results:
* `own_exists` and `own_unique`, i.e. (B3): every geometric `ρ` has an own representation,
  unique up to `IsoTo`;
* `own_equiv`, i.e. **Prop. 8.1**: `π_ρ ≅ π_ρ'` iff the Frobenius-semisimplified WD representations
  (the finite parts of the families) agree at **every** finite place. The archimedean agreement is
  *derived* rather than assumed;
* `own_iso_isobaric_iff`, i.e. the last clause of (B3): `π_ρ ≅ Π_{ρ^{ss}}` iff
  `rank (ψ.fin v).N^k = rank V.N^k` for every `v`, every WD representation `V` of `ρ` at `v`, and
  every `k`.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter Matrix
open AutomorphicRepresentation LocalCorrespondence MainClauses.ArithmeticGeometry
open PGLDecorated.Mirror PGLDecorated.Mirror.Place PGLDecorated.Mirror.Gs PGLDecorated.Mirror.Field
open PGLDecorated.Mirror.Model (Isobaric Matching Algebraic)
open MainClauses.ArithmeticGeometry.Model (Geometric Eigenvalues)

variable {F : Type} [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime]

/-! ### Invariance lemmas for the pinned local objects -/

section local_inv
variable {x : LF}

lemma WD.inv_eq_top_iff (V : WD x n) : V.inv = ⊤ ↔ ∀ w : x.W, LF.deg w = 0 → V.ρ w = 1 := by
  constructor
  · intro h w hw
    have hmem : ∀ y : Fin n → ℂ, y ∈ V.inv := fun y => h ▸ Submodule.mem_top
    have hker : ∀ y : Fin n → ℂ, (V.ρ w - 1) *ᵥ y = 0 := fun y => by
      have := hmem y
      simp only [WD.inv, Submodule.mem_iInf] at this
      exact LinearMap.mem_ker.1 (this w hw)
    have h0 : V.ρ w - 1 = 0 := by
      ext i j
      have := congrFun (hker (Pi.single j 1)) i
      simpa [Matrix.mulVec_single_one] using this
    exact sub_eq_zero.1 h0
  · intro h
    refine eq_top_iff.2 fun y _ => ?_
    simp only [WD.inv, Submodule.mem_iInf]
    intro w hw
    simp [h w hw]

lemma WD.unr_of_iso {V U : WD x n} (h : V.Iso U) (hV : V.Unr) : U.Unr := by
  obtain ⟨X, hN, hρ⟩ := h
  have hXu : IsUnit X.val := X.isUnit
  refine ⟨?_, ?_⟩
  · have : U.N * X.val = 0 := by rw [hN, hV.1, Matrix.mul_zero]
    simpa using congrArg (· * X⁻¹.val) this |>.trans (by simp)
  · have hV2 := (WD.inv_eq_top_iff V).1 hV.2
    rw [WD.inv_eq_top_iff]
    intro w hw
    have : U.ρ w * X.val = X.val := by rw [hρ w, hV2 w hw, Matrix.mul_one]
    have := congrArg (· * X⁻¹.val) this
    simpa [Matrix.mul_assoc, ← Units.val_mul] using this

lemma WD.charpoly_of_iso {V U : WD x n} (h : V.Iso U) (w : x.W) : (U.ρ w).charpoly = (V.ρ w).charpoly := by
  obtain ⟨X, -, hρ⟩ := h
  have : U.ρ w = X.val * V.ρ w * X⁻¹.val := by
    rw [← hρ w, Matrix.mul_assoc, ← Units.val_mul, mul_inv_cancel, Units.val_one, Matrix.mul_one]
  rw [this, Matrix.coe_units_inv, Matrix.charpoly_units_conj]

end local_inv

/-! ### Frobenius eigenvalues -/

lemma hasFrob_congr {φ φ' : Fam F n} (h : ∀ v, (φ.fin v).Iso (φ'.fin v)) {b : RamanujanSelberg.Pl F → Multiset ℂ}
    (hb : CompletedLFunctionResults.HasFrobeniusEigenvalues φ b) :
    CompletedLFunctionResults.HasFrobeniusEigenvalues φ' b := by
  filter_upwards [hb] with v hv
  exact ⟨WD.unr_of_iso (h v) hv.1, fun Φ hΦ => by rw [WD.charpoly_of_iso (h v) Φ]; exact hv.2 Φ hΦ⟩

lemma hasFrob_unique (hLD : LocalDataNonempty) {φ : Fam F n} {b b' : RamanujanSelberg.Pl F → Multiset ℂ}
    (hb : CompletedLFunctionResults.HasFrobeniusEigenvalues φ b)
    (hb' : CompletedLFunctionResults.HasFrobeniusEigenvalues φ b') : ∀ᶠ v in cofinite, b v = b' v := by
  filter_upwards [hb, hb'] with v hv hv'
  obtain ⟨Φ, hΦ⟩ := (hLD.1 (lf v)).2.2
  rw [← hv.2 Φ hΦ, ← hv'.2 Φ hΦ]

lemma eigenvalues_unique (hFr : FrobeniusElementsExist F) (ι : PadicAlgCl ℓ ≃+* ℂ)
    (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (v : HeightOneSpectrum (𝓞 F))
    {b b' : Multiset ℂ} (h : Eigenvalues ι ρ v.asIdeal b) (h' : Eigenvalues ι ρ v.asIdeal b') : b = b' := by
  obtain ⟨𝔓, h𝔓, hlies, g, hg⟩ := hFr v
  rw [← h 𝔓 h𝔓 hlies g hg, h' 𝔓 h𝔓 hlies g hg]

lemma matching_congr {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)}
    {φ φ' : Fam F n} (h : ∀ v, (φ.fin v).Iso (φ'.fin v)) (hm : Matching ι ρ φ) : Matching ι ρ φ' := by
  obtain ⟨b, hb, hev⟩ := hm
  exact ⟨b, hasFrob_congr h hb, hev⟩

/-- If `ρ` matches `ψ` and `φ`, if `ρ'` matches `φ'`, and if `φ, φ'` agree at every finite place,
then `ρ'` matches `ψ`. -/
lemma matching_transfer (hLD : LocalDataNonempty) (hFr : FrobeniusElementsExist F)
    {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ ρ' : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)}
    {ψ φ φ' : Fam F n} (hψ : Matching ι ρ ψ) (hφ : Matching ι ρ φ) (hφ' : Matching ι ρ' φ')
    (h : ∀ v, (φ.fin v).Iso (φ'.fin v)) : Matching ι ρ' ψ := by
  obtain ⟨b, hb, hev⟩ := hψ
  obtain ⟨b₁, hb₁, hev₁⟩ := hφ
  obtain ⟨b₂, hb₂, hev₂⟩ := hφ'
  have h12 := hasFrob_unique hLD hb₁ (hasFrob_congr (fun v => WD.iso_symm (h v)) hb₂)
  refine ⟨b, hb, ?_⟩
  filter_upwards [hev, hev₁, hev₂, h12] with v e e₁ e₂ e12
  rw [eigenvalues_unique hFr ι ρ v e e₁, e12]
  exact e₂

/-! ### The `own` representation -/

/-- `P` is an own representation `π_ρ` of `ρ` (with respect to `rec`, `ι`). -/
def IsOwnRep (rec : Rec) (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (P : Rep F n) : Prop :=
  ∃ ψ φ : Fam F n, Isobaric rec ψ .univ ∧ Matching ι ρ ψ ∧ P.Rec rec φ ∧ IsFamilyOfRep ι ρ ψ φ

variable {rec : Rec}

lemma isFamilyOfRep_congr {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)}
    {ψ ψ' φ : Fam F n} (hψ : ψ.Iso ψ') (h : IsFamilyOfRep ι ρ ψ φ) : IsFamilyOfRep ι ρ ψ' φ :=
  ⟨h.1, fun τ => ⟨((hψ.2 τ).some.symm).trans (h.2 τ).some⟩⟩

/-- Isobaric families matching the same geometric `ρ` are isomorphic. -/
lemma isobaric_unique (hGR : GeometricRepresentationsIsobaric rec F) {ι : PadicAlgCl ℓ ≃+* ℂ}
    {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)} (hρ : Geometric ρ) {ψ ψ' : Fam F n}
    (hψ : Isobaric rec ψ .univ) (hψ' : Isobaric rec ψ' .univ) (hm : Matching ι ρ ψ) (hm' : Matching ι ρ ψ') :
    ψ.Iso ψ' := by
  obtain ⟨ψ₀, -, -, hu⟩ := hGR ℓ n ι ρ hρ
  exact Fam.iso_trans (Fam.iso_symm ((hu ψ hψ).1 hm)) ((hu ψ' hψ').1 hm')

/-- `own` gives `Matching ι ρ φ` for the family of an own representation. -/
lemma IsOwnRep.matching (hGs : GsClauses rec F)
    {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)} (hρ : Geometric ρ)
    {ψ φ : Fam F n} (hψ : Isobaric rec ψ .univ) (hm : Matching ι ρ ψ) (hf : IsFamilyOfRep ι ρ ψ φ) :
    Matching ι ρ φ := by
  obtain ⟨φ₀, P₀, -, hm₀, hfam₀, -⟩ := (hGs ℓ n ι ρ ψ hρ hψ hm).own
  exact matching_congr ((hfam₀ φ).1 hf).1 hm₀

/-- **(B3), existence.** -/
theorem own_exists (hGs : GsClauses rec F) (hGR : GeometricRepresentationsIsobaric rec F)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (hρ : Geometric ρ) :
    ∃ P : Rep F n, IsOwnRep rec ι ρ P := by
  obtain ⟨ψ, hψ, -, hψu⟩ := hGR ℓ n ι ρ hρ
  have hm : Matching ι ρ ψ := (hψu ψ hψ).2 (Fam.iso_refl ψ)
  obtain ⟨φ, P, hP, -, hfam, -⟩ := (hGs ℓ n ι ρ ψ hρ hψ hm).own
  exact ⟨P, ψ, φ, hψ, hm, hP, (hfam φ).2 (Fam.iso_refl φ)⟩

/-- **(B3), uniqueness up to the pinned `IsoTo`.** -/
theorem own_unique (hGs : GsClauses rec F) (hGR : GeometricRepresentationsIsobaric rec F)
    (hU : FlathDecomposition.Uniqueness F rec) {ι : PadicAlgCl ℓ ≃+* ℂ}
    {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)} (hρ : Geometric ρ) {P P' : Rep F n}
    (hP : IsOwnRep rec ι ρ P) (hP' : IsOwnRep rec ι ρ P') : P'.IsoTo P.W P.V := by
  obtain ⟨ψ, φ, hψ, hm, hPφ, hf⟩ := hP
  obtain ⟨ψ', φ', hψ', hm', hPφ', hf'⟩ := hP'
  have hψψ' := isobaric_unique hGR hρ hψ hψ' hm hm'
  obtain ⟨φ₀, P₀, -, -, hfam₀, -⟩ := (hGs ℓ n ι ρ ψ hρ hψ hm).own
  have h1 : φ₀.Iso φ := (hfam₀ φ).1 hf
  have h2 : φ₀.Iso φ' := (hfam₀ φ').1 (isFamilyOfRep_congr (Fam.iso_symm hψψ') hf')
  exact (isoTo_iff_fam_iso hU hPφ hPφ').2 (Fam.iso_trans (Fam.iso_symm h1) h2)

/-- **Proposition 8.1 (exact equivalence of the `own` attachment).** For geometric `ρ, ρ'` with own
representations `P, P'` and families `φ, φ'`:
`P' ≅ P` iff `φ.fin v ≅ φ'.fin v` for every finite `v`, i.e. iff the Frobenius-semisimplified WD
representations agree everywhere. Archimedean agreement is derived via `matching_transfer`; it is not
assumed. -/
theorem own_equiv (hGs : GsClauses rec F) (hGR : GeometricRepresentationsIsobaric rec F)
    (hU : FlathDecomposition.Uniqueness F rec) (hLD : LocalDataNonempty) (hFr : FrobeniusElementsExist F)
    {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ ρ' : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)}
    (hρ : Geometric ρ) (hρ' : Geometric ρ') {P P' : Rep F n} {ψ φ ψ' φ' : Fam F n}
    (hψ : Isobaric rec ψ .univ) (hm : Matching ι ρ ψ) (hPφ : P.Rec rec φ) (hf : IsFamilyOfRep ι ρ ψ φ)
    (hψ' : Isobaric rec ψ' .univ) (hm' : Matching ι ρ' ψ') (hPφ' : P'.Rec rec φ') (hf' : IsFamilyOfRep ι ρ' ψ' φ') :
    P'.IsoTo P.W P.V ↔ ∀ v, (φ.fin v).Iso (φ'.fin v) := by
  rw [isoTo_iff_fam_iso hU hPφ hPφ']
  refine ⟨fun h => h.1, fun h => ⟨h, fun τ => ?_⟩⟩
  have hmφ := IsOwnRep.matching hGs hρ hψ hm hf
  have hmφ' := IsOwnRep.matching hGs hρ' hψ' hm' hf'
  have hmψρ' : Matching ι ρ' ψ := matching_transfer hLD hFr hm hmφ hmφ' h
  have hψψ' : ψ.Iso ψ' := isobaric_unique hGR hρ' hψ hψ' hmψρ' hm'
  exact ⟨((hf.2 τ).some.symm.trans (hψψ'.2 τ).some).trans (hf'.2 τ).some⟩

/-- **(B3), last clause.** Let `Q` be the isobaric representation, with family `ψ`. The own
representation of `ρ` is isomorphic to `Q` iff the monodromy ranks agree at every place. -/
theorem own_iso_isobaric_iff (hGs : GsClauses rec F) (hU : FlathDecomposition.Uniqueness F rec)
    {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)} (hρ : Geometric ρ)
    {P Q : Rep F n} {ψ φ : Fam F n} (hψ : Isobaric rec ψ .univ) (hm : Matching ι ρ ψ)
    (hPφ : P.Rec rec φ) (hf : IsFamilyOfRep ι ρ ψ φ) (hQ : Q.Rec rec ψ) :
    Q.IsoTo P.W P.V ↔
      ∀ v V, IsWeilDeligneAt ρ v V → ∀ k, ((ψ.fin v).N ^ k).rank = (V.N ^ k).rank := by
  have C := hGs ℓ n ι ρ ψ hρ hψ hm
  obtain ⟨φ₀, P₀, hP₀, -, hfam₀, -⟩ := C.own
  -- `Q ≅ P` iff `φ ≅ ψ` (Flath) iff `IsFamilyOfRep ψ ψ` (via `φ₀ ≅ φ`), and the monodromy clause
  -- converts the latter into rank equalities.
  have hφ₀φ : φ₀.Iso φ := (hfam₀ φ).1 hf
  rw [isoTo_iff_fam_iso hU hPφ hQ]
  constructor
  · intro hφψ v V hV k
    have hfamψ : IsFamilyOfRep ι ρ ψ ψ := (hfam₀ ψ).2 (Fam.iso_trans hφ₀φ hφψ)
    exact ((C.monodromy v V hV).2.1.1 (hfamψ.1 v V hV)) k
  · intro hrank
    have hfamψ : IsFamilyOfRep ι ρ ψ ψ :=
      ⟨fun v V hV => (C.monodromy v V hV).2.1.2 (hrank v V hV), fun τ => ⟨Representation.Equiv.refl _⟩⟩
    exact Fam.iso_trans (Fam.iso_symm hφ₀φ) ((hfam₀ ψ).1 hfamψ)

end PGLDecorated

end
