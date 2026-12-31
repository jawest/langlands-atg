import Results.Main
import PGLDecoratedPinned.Transport
import PGLDecoratedPinned.CuspEq
import PGLDecoratedCentral.CuspCentralPinned

/-!
# Pinned instantiation through `Results.words` / `Results.galois_to_automorphic`

Every pinned hypothesis of the clause-level theorems is discharged here by the top-level pinned
theorems. **Blocked:** `Results.Main` has an import closure of 125,229 gln modules (17.6M lines),
and that build has not been run (`BUILD.md`). This file is a separate `lean_lib`, outside
`defaultTargets`.

Conjunct positions are named by destructuring, not by counting `.2`s. Following the source at the
pin, `Results.words` has fifteen conjuncts. The ones used here are:
* 2nd `LLC`;
* 4th `Model.Extensions`;
* 5th `AutomorphicFormDictionary` (for each `IsLocalLanglandsData` triple);
* 7th `FlathDecomposition.Result`;
* 15th `ArtinSatoTate.FrobeniusExistsAtEveryPlace`.

The first conjunct of `Results.galois_to_automorphic a ε rec hl F` is
`Field.GeometricRepresentations ∧ Place.Compatibility ∧ Gs.Automorphy`; its first and third
components are used.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated.Pinned

open NumberField
open MainClauses.ArithmeticGeometry SectionsAndComplements.Close
open AutomorphicRepresentation (Fam Rep)
open LocalCorrespondence (lf)

variable {a : LocalCorrespondence.ArtinMapFamily} {ε : LocalCorrespondence.EpsilonFactorFunction}
  {rec : LocalCorrespondence.Rec} {F : Type} [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime]

/-- **Prop. 8.1, pinned.** No hypothesis beyond the choice of local Langlands data. -/
theorem own_equiv_pinned (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec)
    {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ ρ' : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)}
    (hρ : Model.Geometric ρ) (hρ' : Model.Geometric ρ') {P P' : Rep F n} {ψ φ ψ' φ' : Fam F n}
    (hψ : Model.Isobaric rec ψ .univ) (hm : Model.Matching ι ρ ψ) (hPφ : P.Rec rec φ)
    (hf : Gs.IsFamilyOfRep ι ρ ψ φ)
    (hψ' : Model.Isobaric rec ψ' .univ) (hm' : Model.Matching ι ρ' ψ') (hPφ' : P'.Rec rec φ')
    (hf' : Gs.IsFamilyOfRep ι ρ' ψ' φ') :
    P'.IsoTo P.W P.V ↔ ∀ v, (φ.fin v).Iso (φ'.fin v) := by
  obtain ⟨_, hLLC, _, _, _, _, hFlath, _, _, _, _, _, _, _, hFrob⟩ := Results.words
  have hG := (Results.galois_to_automorphic a ε rec hl F).1
  exact own_equiv_clauses hl hLLC hFlath hFrob hG.1 hG.2.2 hρ hρ' hψ hm hPφ hf hψ' hm' hPφ' hf'

/-- **Decorated `PGL` fibre, pinned.** No hypothesis beyond the choice of local Langlands data. -/
theorem pgl_fibre_pinned (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec)
    {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)} (hρ : Model.Geometric ρ)
    {ψ : Fam F n} (hψ : Model.Isobaric rec ψ .univ) (hm : Model.Matching ι ρ ψ) {Q : Rep F n} (hQ : Q.Rec rec ψ)
    {P : Rep F n} {φ : Fam F n} (hP : P.Rec rec φ) (hcc : FinTrivCC P) (hPm : Model.Matching ι ρ φ) :
    (∀ v, WDSL (φ.fin v)) ∧ (∀ g, (ρ g).val.det = 1) ∧
    (∀ v, (φ.fin v).tr = (ψ.fin v).tr) ∧
    (∃ (s : ℕ) (m : Fin s → ℕ) (σ : ∀ i, Rep F (m i)) (h : n = ∑ i, m i), ψ.Sum rec σ ∧ (h ▸ P).Constituent σ) ∧
    (P.IsoTo Q.W Q.V ↔ ψ.Iso φ) ∧
    (∀ v (σ τ : LocalCorrespondence.Irr (lf v) n), (rec _ _ σ).Iso (φ.fin v) → (rec _ _ τ).Iso (ψ.fin v) →
      (σ.Iso τ ↔ (φ.fin v).Iso (ψ.fin v))) := by
  obtain ⟨_, hLLC, _, _, _, _, hFlath, _, _, _, _, _, _, _, _⟩ := Results.words
  have hG := (Results.galois_to_automorphic a ε rec hl F).1
  exact pgl_fibre_clauses hl hLLC hFlath hG.2.2 (Results.base_change_induction_strong_artin.1 a ε rec hl F).2
    (Results.automorphic_to_galois.1 a ε rec hl F ℓ 1 ι) hρ hψ hm hQ hP hcc hPm

/-- **Embedded cuspidal records, pinned.** An `IsoTo` between cuspidal `Rep`s is an equality. -/
theorem cuspidal_record_eq_pinned (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec)
    {P P' : Rep F n} (hP : P.Cuspidal) (hP' : P'.Cuspidal) (hiso : P'.IsoTo P.W P.V) : P = P' := by
  obtain ⟨_, _, _, hExt, hDict, _, hFlath, _, _, _, _, _, _, _, _⟩ := Results.words
  obtain ⟨k', hk', ⟨σ⟩⟩ := hExt.1.1 F
  exact cuspidal_record_eq_of_isoTo (hDict a ε rec hl k' F σ).1 ((hFlath.2 F).2 a ε rec hl) hP hP' hiso

/-- **`det ρ = 1 ⇒ TrivCC` for an actual cusp, pinned.** No hypothesis beyond the choice of local
Langlands data. `Existence` is the 14th conjunct of `Results.words`. -/
theorem trivCC_of_det_one_cuspidal_pinned (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec)
    (P : Rep F n) (hP : P.Cuspidal) {φ : Fam F n} (hφ : P.Rec rec φ)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (hdet : ∀ g, (ρ g).val.det = 1) (hm : Model.Matching ι ρ φ) : TrivCC P := by
  obtain ⟨_, hLLC, _, _, _, _, hFlath, _, _, _, _, _, _, hEx, hFrob⟩ := Results.words
  exact trivCC_of_det_one_cuspidal_clauses hl hLLC hFlath hFrob hEx P hP hφ ι ρ hdet hm

/-- **§7A, embedded two-way statement, pinned.** No hypothesis beyond the choice of local
Langlands data. -/
theorem embedded_two_way_pinned (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec) (ι : PadicAlgCl ℓ ≃+* ℂ) :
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
  obtain ⟨_, hLLC, _, hExt, hDict, _, hFlath, _, _, _, _, _, _, hEx, hFrob⟩ := Results.words
  exact embedded_two_way_clauses hl hLLC hFlath hFrob hEx hExt (hDict a ε rec hl) ι
    (fun r => Results.automorphic_to_galois.1 a ε rec hl F ℓ r ι)
    (Results.base_change_induction_strong_artin.1 a ε rec hl F).2

/-! The conjuncts of `Results.words` used by the data-valued `embeddedEquiv_pinned`, extracted by
destructuring in `Prop` so that the `def` contains no `And` eliminations. -/

theorem words_llc : LocalCorrespondence.LLC := by
  obtain ⟨_, h, _, _, _, _, _, _, _, _, _, _, _, _, _⟩ := Results.words; exact h
theorem words_extensions : Model.Extensions := by
  obtain ⟨_, _, _, h, _, _, _, _, _, _, _, _, _, _, _⟩ := Results.words; exact h
theorem words_dictionary (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec) :
    Model.AutomorphicFormDictionary ε rec := by
  obtain ⟨_, _, _, _, h, _, _, _, _, _, _, _, _, _, _⟩ := Results.words; exact h a ε rec hl
theorem words_flath : FlathDecomposition.Result := by
  obtain ⟨_, _, _, _, _, _, h, _, _, _, _, _, _, _, _⟩ := Results.words; exact h
theorem words_existence : MainClauses.ArithmeticGeometry.Existence := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, h, _⟩ := Results.words; exact h
theorem words_frob : ArtinSatoTate.FrobeniusExistsAtEveryPlace := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, h⟩ := Results.words; exact h

/-- **§7A as an equivalence, pinned.** No hypothesis beyond the choice of local Langlands data. -/
def embeddedEquiv_pinned (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec) (ι : PadicAlgCl ℓ ≃+* ℂ) :
    SLClass F ℓ n ≃ AutPt F n rec :=
  embeddedEquiv_clauses hl words_llc words_flath words_frob words_existence words_extensions
    (words_dictionary hl) ι (fun r => Results.automorphic_to_galois.1 a ε rec hl F ℓ r ι)
    (Results.base_change_induction_strong_artin.1 a ε rec hl F).2

/-- The graph of `embeddedEquiv_pinned` is `Rel`. -/
theorem embeddedEquiv_pinned_mk_eq_iff (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : GalPt F ℓ n) (P : AutPt F n rec) :
    embeddedEquiv_pinned hl ι ⟦ρ⟧ = P ↔ Rel rec ι ρ.1 P.1 :=
  embeddedEquiv_clauses_mk_eq_iff _ _ _ _ _ _ _ _ _ _ ρ P

#print axioms embedded_two_way_pinned
#print axioms embeddedEquiv_pinned
#print axioms embeddedEquiv_pinned_mk_eq_iff
#print axioms trivCC_of_det_one_cuspidal_pinned
#print axioms own_equiv_pinned
#print axioms pgl_fibre_pinned
#print axioms cuspidal_record_eq_pinned

end PGLDecorated.Pinned

end
