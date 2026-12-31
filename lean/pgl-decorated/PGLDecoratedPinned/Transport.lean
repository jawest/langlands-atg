import Results.AllFields.NonSemisimple.Statement
import Results.Clauses.NumberFields.HasseWeilTransport.Statement
import PGLDecorated

/-!
# Mirror ↔ pinned transport, and the pinned-clause forms of Prop. 8.1 and the decorated fibre

This module imports the **real** pinned statement modules: `NonSemisimple.Statement`, which brings
`WeilDeligne.Statement` and `AdicStatement`, and `HasseWeilTransport.Statement`. Their closure is
about 68k gln modules. It does **not** import `Results.Main` (125k modules); the discharge through
`Results.words` is in `PGLDecoratedInstantiate.lean`.

Corrections relative to `ae63b9d` (review `PGL-DECORATED-INTERFACE-REVIEW.md` §2):
* `Place.IsLocalGaloisReading` and `Mirror.Place.IsLocalGaloisReading` are distinct inductive
  propositions. So `Place.IsWeilDeligneAt ρ v V ↔ Mirror.Place.IsWeilDeligneAt ρ v (toMirror V)`
  is **not** `Iff.rfl`.
* It is proved here in both directions, through the chain `reading_iff → isFontaine_iff →
  isWeilDeligne_iff → isWeilDeligneAt_iff`. Each step rebuilds the reading witness field by field,
  and the very same restriction witness `R` is kept.
* `isFamilyOfRep_iff` and the `monodromy` projection use these named equivalences.

The block between `BEGIN SHARED` and `END SHARED` is copied verbatim by
`scripts/gen_shadow_test.py` into `PGLDecoratedTest/ShadowTransport.lean`. That test runs the same
proofs against a second, nominally distinct copy of the upstream definitions, which compiles
without the heavy closure. It is a regression test for the nominal-type issue. It is **not** a
substitute for compiling this module.

The statements of `own_equiv_clauses` and `pgl_fibre_clauses` use only upstream constants
(`Model.Geometric/Isobaric/Matching`, `Gs.IsFamilyOfRep`, `Rep`, `Fam`) and take the pinned
clauses with their exact upstream types as hypotheses. The mirrors occur only inside the proofs.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated.Pinned

open NumberField IsDedekindDomain
open LocalCorrespondence (LF lf)
open MainClauses.ArithmeticGeometry SectionsAndComplements.Close
open AutomorphicRepresentation (Fam Rep)

/-! ### Definitional identities (non-structure mirrors) -/

example : @Mirror.Model.Isobaric = @Model.Isobaric := rfl
example : @Mirror.Model.Algebraic = @Model.Algebraic := rfl
example : @Mirror.Model.Matching = @Model.Matching := rfl
example : @Mirror.IsSemisimple = @MainClauses.ArithmeticGeometry.IsSemisimple := rfl
example : @Mirror.IsIrreducible = @MainClauses.ArithmeticGeometry.IsIrreducible := rfl

-- BEGIN SHARED
/-! ### Transport of the WD data record -/

section data
variable {x : LF} {E : Type} [Field E] {n : ℕ}

/-- Upstream WD record to mirror record (same five fields). -/
def toMirror (V : Place.WeilDeligne x E n) : Mirror.Place.WeilDeligne x E n := ⟨V.ρ, V.N, V.smooth, V.nil, V.rel⟩

/-- Mirror WD record to upstream record. -/
def ofMirror (V : Mirror.Place.WeilDeligne x E n) : Place.WeilDeligne x E n := ⟨V.ρ, V.N, V.smooth, V.nil, V.rel⟩

theorem ofMirror_toMirror (V : Place.WeilDeligne x E n) : ofMirror (toMirror V) = V := rfl
theorem toMirror_ofMirror (V : Mirror.Place.WeilDeligne x E n) : toMirror (ofMirror V) = V := rfl

/-- `Semisimplifies` only reads the data fields, so it transports by `Iff.rfl`. -/
theorem semisimplifies_iff (V : Place.WeilDeligne x E n) (i : E →+* ℂ) (U : LocalCorrespondence.WD x n) :
    V.Semisimplifies i U ↔ (toMirror V).Semisimplifies i U := Iff.rfl
end data

/-! ### The reading predicate and everything built on it (not definitional) -/

section reading
variable {x : LF} {ℓ r : ℕ} [Fact ℓ.Prime] (R : Gal(x.Kb/x.K) →* GL (Fin r) (PadicAlgCl ℓ))

/-- The two `IsLocalGaloisReading` structures are equivalent, by rebuilding fieldwise. -/
theorem reading_iff (b : x.Kb ≃+* PadicAlgCl ℓ) (K : PadicHodge.PadicCoeffField ℓ)
    (R' : PadicHodge.Γ ℓ → GL (Fin r) (PadicAlgCl ℓ)) :
    Place.IsLocalGaloisReading R b K R' ↔ Mirror.Place.IsLocalGaloisReading R b K R' :=
  ⟨fun h => ⟨h.continuous, h.range, h.eq⟩, fun h => ⟨h.continuous, h.range, h.eq⟩⟩

theorem isFontaine_iff (V : Place.WeilDeligne x (PadicAlgCl ℓ) r) :
    Place.IsFontaine R V ↔ Mirror.Place.IsFontaine R (toMirror V) := by
  constructor
  · rintro ⟨b, K, R', h₁, h₂⟩
    exact ⟨b, K, R', (reading_iff R b K R').1 h₁, h₂⟩
  · rintro ⟨b, K, R', h₁, h₂⟩
    exact ⟨b, K, R', (reading_iff R b K R').2 h₁, h₂⟩

theorem isWeilDeligne_iff (V : Place.WeilDeligne x (PadicAlgCl ℓ) r) :
    Place.IsWeilDeligne R V ↔ Mirror.Place.IsWeilDeligne R (toMirror V) := by
  constructor
  · rintro (⟨hℓ, hG⟩ | ⟨hℓ, hF⟩)
    · exact Or.inl ⟨hℓ, hG⟩
    · exact Or.inr ⟨hℓ, (isFontaine_iff R V).1 hF⟩
  · rintro (⟨hℓ, hG⟩ | ⟨hℓ, hF⟩)
    · exact Or.inl ⟨hℓ, hG⟩
    · exact Or.inr ⟨hℓ, (isFontaine_iff R V).2 hF⟩
end reading

section global
variable {F : Type} [Field F] [NumberField F] {ℓ r : ℕ} [Fact ℓ.Prime] (ι : PadicAlgCl ℓ ≃+* ℂ)
  (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin r) (PadicAlgCl ℓ)) (ψ : Fam F r)

/-- `IsWeilDeligneAt`, keeping the same restriction witness `R`. -/
theorem isWeilDeligneAt_iff (v : HeightOneSpectrum (𝓞 F)) (V : Place.WeilDeligne (lf v) (PadicAlgCl ℓ) r) :
    Place.IsWeilDeligneAt ρ v V ↔ Mirror.Place.IsWeilDeligneAt ρ v (toMirror V) := by
  constructor
  · rintro ⟨R, hR, hW⟩
    exact ⟨R, hR, (isWeilDeligne_iff R V).1 hW⟩
  · rintro ⟨R, hR, hW⟩
    exact ⟨R, hR, (isWeilDeligne_iff R V).2 hW⟩

/-- The same equivalence read from a mirror record. -/
theorem isWeilDeligneAt_ofMirror_iff (v : HeightOneSpectrum (𝓞 F)) (V : Mirror.Place.WeilDeligne (lf v) (PadicAlgCl ℓ) r) :
    Mirror.Place.IsWeilDeligneAt ρ v V ↔ Place.IsWeilDeligneAt ρ v (ofMirror V) :=
  (isWeilDeligneAt_iff ρ v (ofMirror V)).symm

theorem isFamilyOfRep_iff (φ : Fam F r) :
    Gs.IsFamilyOfRep ι ρ ψ φ ↔ Mirror.Gs.IsFamilyOfRep ι ρ ψ φ := by
  constructor
  · rintro ⟨h₁, h₂⟩
    refine ⟨fun v V hV => ?_, h₂⟩
    exact (semisimplifies_iff (ofMirror V) ι.toRingHom (φ.fin v)).1
      (h₁ v (ofMirror V) ((isWeilDeligneAt_ofMirror_iff ρ v V).1 hV))
  · rintro ⟨h₁, h₂⟩
    refine ⟨fun v V hV => ?_, h₂⟩
    exact (semisimplifies_iff V ι.toRingHom (φ.fin v)).2
      (h₁ v (toMirror V) ((isWeilDeligneAt_iff ρ v V).1 hV))

/-! ### Projection of the pinned `IsAutomorphic` onto the mirrored clauses -/

theorem clauses_of_isAutomorphic (rec : LocalCorrespondence.Rec) (h : Gs.IsAutomorphic rec ι ρ ψ) :
    Mirror.Gs.Clauses rec ι ρ ψ where
  own := by
    obtain ⟨φ, P, h₁, h₂, h₃, h₄⟩ := h.own
    exact ⟨φ, P, h₁, h₂, fun φ' => (isFamilyOfRep_iff ι ρ ψ φ').symm.trans (h₃ φ'),
      fun P' φ' hP' => (isFamilyOfRep_iff ι ρ ψ φ').symm.trans (h₄ P' φ' hP')⟩
  isobaric := h.isobaric
  constituents := h.constituents
  monodromy := fun v V hV => by
    have := h.monodromy v (ofMirror V) ((isWeilDeligneAt_ofMirror_iff ρ v V).1 hV)
    exact this
  agree := fun hss => (isFamilyOfRep_iff ι ρ ψ ψ).1 (h.agree hss)
end global
-- END SHARED

theorem gsClauses_of_automorphy (rec : LocalCorrespondence.Rec) (F : Type) [Field F] [NumberField F]
    (h : Gs.Automorphy rec F) : Mirror.Gs.GsClauses rec F :=
  fun ℓ r _ ι ρ ψ hρ hψ hm => clauses_of_isAutomorphic ι ρ ψ rec (h ℓ r ι ρ ψ hρ hψ hm)

theorem geomRepsIsobaric_of_pinned (rec : LocalCorrespondence.Rec) (F : Type) [Field F] [NumberField F]
    (h : Field.GeometricRepresentations rec F) : Mirror.Field.GeometricRepresentationsIsobaric rec F :=
  fun ℓ r _ ι ρ hρ => (h ℓ r ι ρ hρ).1

/-- The pinned `AdicReciprocity` (`AdicStatement.lean`, lines 25–35) projects onto the five mirrored
fields. -/
theorem adicReciprocity_of_pinned {rec : LocalCorrespondence.Rec} {F : Type} [Field F] [NumberField F]
    {ℓ r : ℕ} [Fact ℓ.Prime] {ι : PadicAlgCl ℓ ≃+* ℂ} (h : Model.AdicReciprocity rec F r ι) :
    Mirror.Model.AdicReciprocity rec F r ι :=
  ⟨h.galois, h.automorphic, h.form_unique, h.representation_unique, h.cuspidal⟩

/-- The pinned `Model.StrongArtin` projects onto `StrongArtinIsobaric`. -/
theorem strongArtinIsobaric_of_pinned {ε : LocalCorrespondence.EpsilonFactorFunction}
    {rec : LocalCorrespondence.Rec} {F : Type} [Field F] [NumberField F]
    (h : Model.StrongArtin ε rec F) : Mirror.Model.StrongArtinIsobaric rec F :=
  fun n r hr ψ hψ => (((h n).1 r hr).2 ψ hψ).1

/-! ### Pinned-clause forms (all statement types upstream) -/

section clauses
variable {a : LocalCorrespondence.ArtinMapFamily} {ε : LocalCorrespondence.EpsilonFactorFunction}
  {rec : LocalCorrespondence.Rec} {F : Type} [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime]

/-- **Prop. 8.1 with pinned clauses.** Hypotheses: `LLC`, `FlathDecomposition.Result`,
`FrobeniusExistsAtEveryPlace` (conjuncts of `Results.words`), and `Field.GeometricRepresentations`,
`Gs.Automorphy` (from `Results.galois_to_automorphic`), for one `IsLocalLanglandsData` triple. -/
theorem own_equiv_clauses (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec)
    (hLLC : LocalCorrespondence.LLC) (hFlath : FlathDecomposition.Result)
    (hFrob : ArtinSatoTate.FrobeniusExistsAtEveryPlace)
    (hGR : Field.GeometricRepresentations rec F) (hGs : Gs.Automorphy rec F)
    {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ ρ' : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)}
    (hρ : Model.Geometric ρ) (hρ' : Model.Geometric ρ') {P P' : Rep F n} {ψ φ ψ' φ' : Fam F n}
    (hψ : Model.Isobaric rec ψ .univ) (hm : Model.Matching ι ρ ψ) (hPφ : P.Rec rec φ)
    (hf : Gs.IsFamilyOfRep ι ρ ψ φ)
    (hψ' : Model.Isobaric rec ψ' .univ) (hm' : Model.Matching ι ρ' ψ') (hPφ' : P'.Rec rec φ')
    (hf' : Gs.IsFamilyOfRep ι ρ' ψ' φ') :
    P'.IsoTo P.W P.V ↔ ∀ v, (φ.fin v).Iso (φ'.fin v) :=
  own_equiv (gsClauses_of_automorphy rec F hGs) (geomRepsIsobaric_of_pinned rec F hGR)
    ((hFlath.2 F).2 a ε rec hl) hLLC.2.1 (frobeniusElementsExist_of_pinned hFrob F) hρ hρ'
    hψ hm hPφ ((isFamilyOfRep_iff ι ρ ψ φ).1 hf) hψ' hm' hPφ' ((isFamilyOfRep_iff ι ρ' ψ' φ').1 hf')

/-- **Decorated `PGL` fibre with pinned clauses.** No published hypothesis: `det ρ = 1` uses the
pinned rank-one `AdicReciprocity` and `StrongArtin`. -/
theorem pgl_fibre_clauses (hl : LocalCorrespondence.IsLocalLanglandsData a ε rec)
    (hLLC : LocalCorrespondence.LLC) (hFlath : FlathDecomposition.Result) (hGs : Gs.Automorphy rec F)
    (hSA : Model.StrongArtin ε rec F)
    {ι : PadicAlgCl ℓ ≃+* ℂ} (hAR1 : Model.AdicReciprocity rec F 1 ι) {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)} (hρ : Model.Geometric ρ)
    {ψ : Fam F n} (hψ : Model.Isobaric rec ψ .univ) (hm : Model.Matching ι ρ ψ) {Q : Rep F n} (hQ : Q.Rec rec ψ)
    {P : Rep F n} {φ : Fam F n} (hP : P.Rec rec φ) (hcc : FinTrivCC P) (hPm : Model.Matching ι ρ φ) :
    (∀ v, WDSL (φ.fin v)) ∧ (∀ g, (ρ g).val.det = 1) ∧
    (∀ v, (φ.fin v).tr = (ψ.fin v).tr) ∧
    (∃ (s : ℕ) (m : Fin s → ℕ) (σ : ∀ i, Rep F (m i)) (h : n = ∑ i, m i), ψ.Sum rec σ ∧ (h ▸ P).Constituent σ) ∧
    (P.IsoTo Q.W Q.V ↔ ψ.Iso φ) ∧
    (∀ v (σ τ : LocalCorrespondence.Irr (lf v) n), (rec _ _ σ).Iso (φ.fin v) → (rec _ _ τ).Iso (ψ.fin v) →
      (σ.Iso τ ↔ (φ.fin v).Iso (ψ.fin v))) :=
  pgl_fibre hl.2.2 hLLC.2.1 (strongArtinIsobaric_of_pinned hSA) ((hFlath.2 F).2 a ε rec hl)
    (gsClauses_of_automorphy rec F hGs) (adicReciprocity_of_pinned hAR1) hρ hψ hm hQ hP hcc hPm
end clauses

end PGLDecorated.Pinned

end
