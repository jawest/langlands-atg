import Results.Main
import PGLDecorated

/-!
# Conformance of the mirrors with the pinned upstream, and pinned instantiation (GATED)

**Status: NOT COMPILED.** This module imports `Results.Main`, whose closure at gln `9924a35`
is about 68k modules (gate **G-heavy**). It is a separate `lean_lib`
(`PGLDecoratedConformance`), outside `defaultTargets`. Until it compiles:
* the statements below are *intended* checks, not established ones;
* they may need small syntactic repairs;
* no claim in this lane depends on them;
* nothing in this lane is claimed as "full Lean".

What it checks once compiled:
1. **Definitional identity.** Every non-structure mirror is `rfl`-equal to the upstream constant.
2. **Structure transport.** `Place.WeilDeligne` and its mirror are inverse by `rfl` (structure eta).
   Every predicate is preserved by `Iff.rfl`.
3. **Projection.** The pinned `Gs.Automorphy` gives `Mirror.Gs.GsClauses`, and the pinned
   `Field.GeometricRepresentations` gives `GeometricRepresentationsIsobaric`.
4. **Pinned instantiation.** Prop. 8.1 and the decorated fibre are restated with every pinned
   hypothesis discharged by `Results.words` / `Results.galois_to_automorphic`. Only the published
   hypotheses remain (`FrobeniusDense` for the fibre). `#print axioms` then audits the upstream proofs.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated.Conformance

open NumberField IsDedekindDomain
open LocalCorrespondence (LF lf)
open MainClauses.ArithmeticGeometry
open AutomorphicRepresentation (Fam Rep)

/-! ### 1. Definitional identity -/

example : @Mirror.Model.Isobaric = @Model.Isobaric := rfl
example : @Mirror.Model.Algebraic = @Model.Algebraic := rfl
example : @Mirror.Model.Matching = @Model.Matching := rfl
example : @Mirror.IsSemisimple = @MainClauses.ArithmeticGeometry.IsSemisimple := rfl

/-! ### 2. Structure transport for `Place.WeilDeligne` -/

section
variable {x : LF} {E : Type} [Field E] {n : ℕ}

def toMirror (V : Place.WeilDeligne x E n) : Mirror.Place.WeilDeligne x E n := ⟨V.ρ, V.N, V.smooth, V.nil, V.rel⟩
def ofMirror (V : Mirror.Place.WeilDeligne x E n) : Place.WeilDeligne x E n := ⟨V.ρ, V.N, V.smooth, V.nil, V.rel⟩

example (V : Place.WeilDeligne x E n) : ofMirror (toMirror V) = V := rfl
example (V : Mirror.Place.WeilDeligne x E n) : toMirror (ofMirror V) = V := rfl

example (V : Place.WeilDeligne x E n) (i : E →+* ℂ) (U : LocalCorrespondence.WD x n) :
    V.Semisimplifies i U ↔ (toMirror V).Semisimplifies i U := Iff.rfl
end

section
variable {F : Type} [Field F] [NumberField F] {ℓ r : ℕ} [Fact ℓ.Prime] (ι : PadicAlgCl ℓ ≃+* ℂ)
  (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin r) (PadicAlgCl ℓ)) (ψ : Fam F r)

example (v : HeightOneSpectrum (𝓞 F)) (V : Place.WeilDeligne (lf v) (PadicAlgCl ℓ) r) :
    Place.IsWeilDeligneAt ρ v V ↔ Mirror.Place.IsWeilDeligneAt ρ v (toMirror V) := Iff.rfl

lemma isFamilyOfRep_iff (φ : Fam F r) :
    SectionsAndComplements.Close.Gs.IsFamilyOfRep ι ρ ψ φ ↔ Mirror.Gs.IsFamilyOfRep ι ρ ψ φ := by
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨fun v V hV => h1 v (ofMirror V) hV, h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨fun v V hV => h1 v (toMirror V) hV, h2⟩

/-! ### 3. Projections of the pinned clauses -/

lemma clauses_of_isAutomorphic (rec : LocalCorrespondence.Rec)
    (h : SectionsAndComplements.Close.Gs.IsAutomorphic rec ι ρ ψ) : Mirror.Gs.Clauses rec ι ρ ψ where
  own := by
    obtain ⟨φ, P, h1, h2, h3, h4⟩ := h.own
    exact ⟨φ, P, h1, h2, fun φ' => (isFamilyOfRep_iff ι ρ ψ φ').symm.trans (h3 φ'),
      fun P' φ' hP' => (isFamilyOfRep_iff ι ρ ψ φ').symm.trans (h4 P' φ' hP')⟩
  isobaric := h.isobaric
  constituents := h.constituents
  monodromy := fun v V hV => h.monodromy v (ofMirror V) hV
  agree := fun hss => (isFamilyOfRep_iff ι ρ ψ ψ).1 (h.agree hss)
end

theorem gsClauses_of_pinned (rec : LocalCorrespondence.Rec) (F : Type) [Field F] [NumberField F]
    (h : SectionsAndComplements.Close.Gs.Automorphy rec F) : Mirror.Gs.GsClauses rec F :=
  fun ℓ r _ ι ρ ψ hρ hψ hm => clauses_of_isAutomorphic ι ρ ψ rec (h ℓ r ι ρ ψ hρ hψ hm)

theorem geomRepsIsobaric_of_pinned (rec : LocalCorrespondence.Rec) (F : Type) [Field F] [NumberField F]
    (h : Field.GeometricRepresentations rec F) : Mirror.Field.GeometricRepresentationsIsobaric rec F :=
  fun ℓ r _ ι ρ hρ => (h ℓ r ι ρ hρ).1

/-! ### 4. Pinned instantiation -/

/-- **Prop. 8.1, pinned.** Every hypothesis of `own_equiv` is discharged by the pinned top-level
theorems. -/
theorem own_equiv_pinned (a : LocalCorrespondence.ArtinMapFamily) (ε : LocalCorrespondence.EpsilonFactorFunction)
    (rec : LocalCorrespondence.Rec) (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec)
    (F : Type) [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime]
    {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ ρ' : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)}
    (hρ : Model.Geometric ρ) (hρ' : Model.Geometric ρ') {P P' : Rep F n} {ψ φ ψ' φ' : Fam F n}
    (hψ : Model.Isobaric rec ψ .univ) (hm : Model.Matching ι ρ ψ) (hPφ : P.Rec rec φ)
    (hf : SectionsAndComplements.Close.Gs.IsFamilyOfRep ι ρ ψ φ)
    (hψ' : Model.Isobaric rec ψ' .univ) (hm' : Model.Matching ι ρ' ψ') (hPφ' : P'.Rec rec φ')
    (hf' : SectionsAndComplements.Close.Gs.IsFamilyOfRep ι ρ' ψ' φ') :
    P'.IsoTo P.W P.V ↔ ∀ v, (φ.fin v).Iso (φ'.fin v) := by
  obtain ⟨_, hLLC, _, _, _, _, hFlath, _, _, _, _, _, _, _, hFrob⟩ := Results.words
  have hG := (Results.galois_to_automorphic a ε rec hl F).1
  exact own_equiv (gsClauses_of_pinned rec F hG.2.2) (geomRepsIsobaric_of_pinned rec F hG.1)
    (hFlath.2 F |>.2 a ε rec hl) hLLC.2.1 (frobeniusElementsExist_of_pinned hFrob F) hρ hρ'
    hψ hm hPφ ((isFamilyOfRep_iff ι ρ ψ φ).1 hf) hψ' hm' hPφ' ((isFamilyOfRep_iff ι ρ' ψ' φ').1 hf')

#print axioms own_equiv_pinned

end PGLDecorated.Conformance

end
