import Results.AllFields.Existence.Objects
import Results.Clauses.NumberFields.ReciprocityModels.AdicStatement
import Results.Clauses.AutomorphicForms.AbstractNumberField.Statement
import PGLDecorated
import PGLDecoratedPinned.CuspEq
import PGLDecoratedPinned.Transport

/-!
# `det ρ = 1 ⇒ TrivCC` for an actual pinned cusp, with exact pinned types

This module imports the real pinned modules: `Existence/Objects.lean` for
`MainClauses.ArithmeticGeometry.Existence`, and `AdicStatement` for `Model.Matching`. Their import
closure is 73,549 gln modules. That is 5,675 more than the 67,874-module set of the heavy build
currently running, so this module is **not built** (`BUILD.md`, step 4b).

Every hypothesis has its exact upstream type:
* `IsLocalLanglandsData a ε rec`;
* `LocalCorrespondence.LLC`;
* `FlathDecomposition.Result`;
* `ArtinSatoTate.FrobeniusExistsAtEveryPlace`;
* `MainClauses.ArithmeticGeometry.Existence`;
* `Rep.Cuspidal`, `Rep.Rec`;
* `Model.Matching`.

There is no non-pinned input. Weak approximation is the compiled theorem
`PGLDecorated.weakApproximation`. The whole proof is the compiled light theorem
`PGLDecorated.trivCC_of_det_one_cuspidal`. The only mirror it uses is `Mirror.Model.Matching`,
which equals `Model.Matching` by `rfl` (checked in `PGLDecoratedPinned/Transport.lean`).
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated.Pinned

open MainClauses.ArithmeticGeometry
open AutomorphicRepresentation (Fam Rep)

/-- The pinned conjunct `Existence.central.2.2` has the type of `LocalCentralCharacters`. -/
theorem localCentralCharacters_of_existence (h : MainClauses.ArithmeticGeometry.Existence) :
    LocalCentralCharacters :=
  h.central.2.2

variable {a : LocalCorrespondence.ArtinMapFamily} {ε : LocalCorrespondence.EpsilonFactorFunction}
  {rec : LocalCorrespondence.Rec} {F : Type} [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime]

/-- **`det ρ = 1 ⇒` trivial scalar action, for an actual embedded cusp, with pinned clauses.** -/
theorem trivCC_of_det_one_cuspidal_clauses (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec)
    (hLLC : LocalCorrespondence.LLC) (hFlath : FlathDecomposition.Result)
    (hFrob : ArtinSatoTate.FrobeniusExistsAtEveryPlace) (hEx : MainClauses.ArithmeticGeometry.Existence)
    (P : Rep F n) (hP : P.Cuspidal) {φ : Fam F n} (hφ : P.Rec rec φ)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (hdet : ∀ g, (ρ g).val.det = 1) (hm : Model.Matching ι ρ φ) : TrivCC P :=
  trivCC_of_det_one_cuspidal hl.1 hl.2.2 hLLC.2.1 (frobeniusElementsExist_of_pinned hFrob F)
    (localCentralCharacters_of_existence hEx) (hFlath.2 F).1 ((hFlath.2 F).2 a ε rec hl)
    P hP hφ ι ρ hdet hm

#print axioms trivCC_of_det_one_cuspidal_clauses


/-! ### §7A with exact pinned types -/

/-- **Families of embedded cusps are isobaric** (`Forms.bijection`, `OneRepresentation.parameters`,
`Forms.isobaric`). -/
theorem cuspFamiliesIsobaric_of_dictionary (hE : Model.Extensions) (hD : Model.AutomorphicFormDictionary ε rec) :
    CuspFamiliesIsobaric rec F := by
  intro m P φ hP hφ
  obtain ⟨k', hk', ⟨σ⟩⟩ := hE.1.1 F
  have hF : Model.Forms rec σ := (hD k' F σ).1
  have hm : 0 < m := hP.1
  obtain ⟨π, hπ, -⟩ := (hF.bijection m).2 P hP
  have hHas : Model.Has σ φ {AutomorphicTensorProduct.cf π hm} := ((hF.cuspidal m hm π P hπ).parameters φ).1 hφ
  exact (hF.isobaric m φ).2.1.2 ⟨_, hHas⟩

/-- **§7A, embedded two-way statement, with pinned clauses.** For fixed `ρ` the related cuspidal
record is unique **as a record** (`cuspidal_record_eq`). -/
theorem embedded_two_way_clauses (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec)
    (hLLC : LocalCorrespondence.LLC) (hFlath : FlathDecomposition.Result)
    (hFrob : ArtinSatoTate.FrobeniusExistsAtEveryPlace) (hEx : MainClauses.ArithmeticGeometry.Existence)
    (hE : Model.Extensions) (hD : Model.AutomorphicFormDictionary ε rec)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR : ∀ r, Model.AdicReciprocity rec F r ι) (hSA : Model.StrongArtin ε rec F) :
    (∀ ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ), GalSide ρ → ∃ P, AutSide rec P ∧ Rel rec ι ρ P) ∧
    (∀ P : Rep F n, AutSide rec P → ∃ ρ, GalSide ρ ∧ Rel rec ι ρ P) ∧
    (∀ (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (P P' : Rep F n), GalSide ρ → AutSide rec P →
      AutSide rec P' → Rel rec ι ρ P → Rel rec ι ρ P' → P = P') ∧
    (∀ (P : Rep F n) (ρ ρ' : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)), AutSide rec P → GalSide ρ →
      GalSide ρ' → Rel rec ι ρ P → Rel rec ι ρ' P →
      ∃ T : Matrix.SpecialLinearGroup (Fin n) (PadicAlgCl ℓ), ∀ g,
        ρ' g = Matrix.SpecialLinearGroup.toGL T * ρ g * (Matrix.SpecialLinearGroup.toGL T)⁻¹) ∧
    (∀ (ρ ρ' : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (P : Rep F n) (T : GL (Fin n) (PadicAlgCl ℓ)),
      (∀ g, ρ' g = T * ρ g * T⁻¹) → (Rel rec ι ρ P ↔ Rel rec ι ρ' P)) := by
  have hU := (hFlath.2 F).2 a ε rec hl
  have H := embedded_two_way hl.1 hl.2.2 hLLC.2.1 (frobeniusElementsExist_of_pinned hFrob F)
    (localCentralCharacters_of_existence hEx) (hFlath.2 F).1 hU ι (fun r => adicReciprocity_of_pinned (hAR r))
    (strongArtinIsobaric_of_pinned hSA) (cuspFamiliesIsobaric_of_dictionary hE hD)
  refine ⟨H.1, H.2.1, fun ρ P P' hρ hP hP' hR hR' => ?_, H.2.2.2.1, H.2.2.2.2⟩
  obtain ⟨k', hk', ⟨σ⟩⟩ := hE.1.1 F
  exact cuspidal_record_eq_of_isoTo (hD k' F σ).1 hU hP.1 hP'.1 (H.2.2.1 ρ P P' hρ hP hP' hR hR')

/-! ### §7A as an equivalence, with exact pinned types -/

/-- **§7A as an equivalence, with pinned clauses.** `SL_n`-conjugacy classes of geometric
irreducible `ρ` with `det ρ = 1` are in bijection with actual embedded algebraic cusps with
trivial scalar action. Record equality is `cuspidalRecordUnique_of_dictionary` (pinned `Forms`). -/
def embeddedEquiv_clauses (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec)
    (hLLC : LocalCorrespondence.LLC) (hFlath : FlathDecomposition.Result)
    (hFrob : ArtinSatoTate.FrobeniusExistsAtEveryPlace) (hEx : MainClauses.ArithmeticGeometry.Existence)
    (hE : Model.Extensions) (hD : Model.AutomorphicFormDictionary ε rec)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR : ∀ r, Model.AdicReciprocity rec F r ι) (hSA : Model.StrongArtin ε rec F) :
    SLClass F ℓ n ≃ AutPt F n rec :=
  embeddedEquiv hl.1 hl.2.2 hLLC.2.1 (frobeniusElementsExist_of_pinned hFrob F)
    (localCentralCharacters_of_existence hEx) (hFlath.2 F).1 ((hFlath.2 F).2 a ε rec hl) ι
    (fun r => adicReciprocity_of_pinned (hAR r)) (strongArtinIsobaric_of_pinned hSA)
    (cuspFamiliesIsobaric_of_dictionary hE hD) (cuspidalRecordUnique_of_dictionary hE hD)

/-- The graph of `embeddedEquiv_clauses` is `Rel`. -/
theorem embeddedEquiv_clauses_mk_eq_iff (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec)
    (hLLC : LocalCorrespondence.LLC) (hFlath : FlathDecomposition.Result)
    (hFrob : ArtinSatoTate.FrobeniusExistsAtEveryPlace) (hEx : MainClauses.ArithmeticGeometry.Existence)
    (hE : Model.Extensions) (hD : Model.AutomorphicFormDictionary ε rec)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR : ∀ r, Model.AdicReciprocity rec F r ι) (hSA : Model.StrongArtin ε rec F)
    (ρ : GalPt F ℓ n) (P : AutPt F n rec) :
    embeddedEquiv_clauses hl hLLC hFlath hFrob hEx hE hD ι hAR hSA ⟦ρ⟧ = P ↔ Rel rec ι ρ.1 P.1 :=
  embeddedEquiv_mk_eq_iff _ _ _ _ _ _ _ _ _ _ _ _ ρ P

end PGLDecorated.Pinned

end
