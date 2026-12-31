import PGLDecorated.Embedded7A

/-!
# §7A as an equivalence

`embedded_two_way` relates the Galois side and the automorphic side by `Rel`. This file turns it
into an equivalence of types
`embeddedEquiv : SLClass F ℓ n ≃ {P : Rep F n // AutSide rec P}`,
from `SL_n(\bar ℚ_ℓ)`-conjugacy classes of geometric irreducible `ρ` with `det ρ = 1` onto actual
embedded algebraic cusps with trivial scalar action.

* **Record equality.** The map to records must land in records, not in `IsoTo`-classes. This
  uses the exact cuspidal uniqueness input `CuspidalRecordUnique`: cuspidal records with
  isomorphic families are equal. That is the statement of `Pinned.cuspidal_record_eq`, which is
  proved from the pinned `Model.Forms` (heavy, `PGLDecoratedPinned/CuspEq.lean`). It mentions
  neither `IsoTo` nor Flath. Only `form_unique` produces the family isomorphism
  (`rel_record_eq`). The `IsoTo` statement (3) of `embedded_two_way` is not used.
  `cuspidalMultiplicityOne_of_recordUnique` records how the `IsoTo` form follows with Flath.
* **The construction** is the generic `equivOfGraph`. A relation that is total, onto,
  single-valued on the nose and injective up to a setoid it respects is the graph of an
  equivalence out of the quotient. NC7 (`NegativeControls.lean`) shows that "single-valued only
  up to an equivalence" does not suffice.
* **Laws.** `embeddedEquiv_symm_apply_apply`, `embeddedEquiv_apply_symm_apply`, and the graph
  `embeddedEquiv_mk_eq_iff : embeddedEquiv ⟦ρ⟧ = P ↔ Rel rec ι ρ P`.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField
open AutomorphicRepresentation LocalCorrespondence MainClauses.ArithmeticGeometry
open PGLDecorated.Mirror.Model (AdicReciprocity StrongArtinIsobaric)

/-! ### The generic graph construction -/

section graph
variable {X Y : Type*} (s : Setoid X) (R : X → Y → Prop)

/-- Hypotheses making `R` the graph of an equivalence `Quotient s ≃ Y`. -/
structure IsQuotientGraph : Prop where
  resp : ∀ x x' y, s x x' → R x y → R x' y
  total : ∀ x, ∃ y, R x y
  onto : ∀ y, ∃ x, R x y
  single : ∀ x y y', R x y → R x y' → y = y'
  inj : ∀ x x' y, R x y → R x' y → s x x'

variable {s R}

/-- The equivalence whose graph is `R`. -/
def equivOfGraph (h : IsQuotientGraph s R) : Quotient s ≃ Y where
  toFun := Quotient.lift (fun x => Classical.choose (h.total x)) fun x x' hx =>
    h.single x' _ _ (h.resp x x' _ hx (Classical.choose_spec (h.total x))) (Classical.choose_spec (h.total x'))
  invFun y := ⟦Classical.choose (h.onto y)⟧
  left_inv := by
    refine Quotient.ind fun x => ?_
    show ⟦Classical.choose (h.onto (Classical.choose (h.total x)))⟧ = ⟦x⟧
    exact Quotient.sound (h.inj _ x _ (Classical.choose_spec (h.onto _)) (Classical.choose_spec (h.total x)))
  right_inv y := h.single _ _ _ (Classical.choose_spec (h.total _)) (Classical.choose_spec (h.onto y))

theorem equivOfGraph_mk_eq_iff (h : IsQuotientGraph s R) (x : X) (y : Y) :
    equivOfGraph h ⟦x⟧ = y ↔ R x y :=
  ⟨fun e => e ▸ Classical.choose_spec (h.total x), fun hR => h.single x _ _ (Classical.choose_spec (h.total x)) hR⟩

theorem equivOfGraph_symm_eq_iff (h : IsQuotientGraph s R) (x : X) (y : Y) :
    (equivOfGraph h).symm y = ⟦x⟧ ↔ R x y := by
  rw [Equiv.symm_apply_eq, eq_comm, equivOfGraph_mk_eq_iff]

end graph

/-! ### `SL_n`-conjugacy classes -/

variable {F : Type} [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime]

/-- `ρ'` is `SL_n(\bar ℚ_ℓ)`-conjugate to `ρ`. -/
def SLConj (ρ ρ' : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) : Prop :=
  ∃ T : Matrix.SpecialLinearGroup (Fin n) (PadicAlgCl ℓ), ∀ g,
    ρ' g = Matrix.SpecialLinearGroup.toGL T * ρ g * (Matrix.SpecialLinearGroup.toGL T)⁻¹

omit [NumberField F] in
lemma slConj_equivalence : Equivalence (SLConj (F := F) (ℓ := ℓ) (n := n)) where
  refl ρ := ⟨1, fun g => by simp⟩
  symm := by
    rintro ρ ρ' ⟨T, hT⟩
    exact ⟨T⁻¹, fun g => by rw [map_inv, inv_inv, hT g]; group⟩
  trans := by
    rintro ρ ρ' ρ'' ⟨T, hT⟩ ⟨S, hS⟩
    exact ⟨S * T, fun g => by rw [hS g, hT g, map_mul]; group⟩

variable (F ℓ n) in
/-- The Galois side of §7A as a type. -/
abbrev GalPt : Type := {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ) // GalSide ρ}

variable (F ℓ n) in
/-- `SL_n`-conjugacy on the Galois side. -/
def slSetoid : Setoid (GalPt F ℓ n) where
  r ρ ρ' := SLConj ρ.1 ρ'.1
  iseqv := ⟨fun ρ => slConj_equivalence.refl ρ.1, slConj_equivalence.symm, slConj_equivalence.trans⟩

variable (F ℓ n) in
/-- `SL_n`-conjugacy classes of geometric irreducible `ρ` with `det ρ = 1`. -/
abbrev SLClass : Type := Quotient (slSetoid F ℓ n)

variable (F n) in
/-- The automorphic side of §7A as a type: actual embedded algebraic cusps with `TrivCC`. -/
abbrev AutPt (rec : Rec) : Type := {P : Rep F n // AutSide rec P}

/-! ### Record equality, separated from `IsoTo` -/

/-- **Exact cuspidal uniqueness input.** Embedded cuspidal records with isomorphic families are
equal. This is the statement of `Pinned.cuspidal_record_eq` (pinned `Model.Forms`); it is
discharged in `PGLDecoratedPinned/CuspEq.lean` (`cuspidalRecordUnique_of_dictionary`). It does not
mention `IsoTo`. -/
def CuspidalRecordUnique (rec : Rec) (F : Type) [Field F] [NumberField F] : Prop :=
  ∀ (m : ℕ) (P P' : Rep F m) (φ φ' : Fam F m), P.Cuspidal → P'.Cuspidal → P.Rec rec φ → P'.Rec rec φ' →
    φ.Iso φ' → P = P'

/-- With Flath uniqueness, record uniqueness gives the `IsoTo` form `CuspidalMultiplicityOne`.
(Only this direction is claimed; the equivalence below does not use it.) -/
theorem cuspidalMultiplicityOne_of_recordUnique {rec : Rec} (hR : CuspidalRecordUnique rec F)
    (hU : FlathDecomposition.Uniqueness F rec) (m : ℕ) : CuspidalMultiplicityOne F m := by
  intro P P' hP hP' hiso
  obtain ⟨φ, hφ⟩ := (hU m P).1
  have hφ' : P'.Rec rec φ := (((hU m P).2 φ hφ).2.2 P').2 hiso
  rw [hR m P P' φ φ hP hP' hφ hφ' (Fam.iso_refl φ)]

/-- **For fixed `ρ`, related cusps are equal as records.** `form_unique` gives `φ ≅ φ'`, then
`CuspidalRecordUnique`. No `IsoTo`, no Flath. -/
theorem rel_record_eq {rec : Rec} {ι : PadicAlgCl ℓ ≃+* ℂ} (hAR : AdicReciprocity rec F n ι)
    (hCI : CuspFamiliesIsobaric rec F) (hR : CuspidalRecordUnique rec F)
    {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)} {P P' : Rep F n}
    (hP : P.Cuspidal) (hP' : P'.Cuspidal) (h : Rel rec ι ρ P) (h' : Rel rec ι ρ P') : P = P' := by
  obtain ⟨φ, hφ, hm⟩ := h
  obtain ⟨φ', hφ', hm'⟩ := h'
  exact hR n P P' φ φ' hP hP' hφ hφ' ((hAR.form_unique ρ φ φ' (hCI n P φ hP hφ) (hCI n P' φ' hP' hφ') hm).1 hm')

/-! ### The equivalence -/

section equiv
variable {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
  (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
  (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
  (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
  (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR : ∀ r, AdicReciprocity rec F r ι) (hSA : StrongArtinIsobaric rec F)
  (hCI : CuspFamiliesIsobaric rec F) (hR : CuspidalRecordUnique rec F)

include hA hL hLD hFr hLCC hFact hU hAR hSA hCI hR in
/-- `Rel` is the graph of an equivalence `SLClass ≃ AutPt`. -/
theorem rel_isQuotientGraph :
    IsQuotientGraph (slSetoid F ℓ n) fun (ρ : GalPt F ℓ n) (P : AutPt F n rec) => Rel rec ι ρ.1 P.1 := by
  have H := embedded_two_way (n := n) hA hL hLD hFr hLCC hFact hU ι hAR hSA hCI
  refine ⟨fun ρ ρ' P ⟨T, hT⟩ h => (H.2.2.2.2 ρ.1 ρ'.1 P.1 _ hT).1 h, fun ρ => ?_, fun P => ?_,
    fun ρ P P' h h' => Subtype.ext (rel_record_eq (hAR n) hCI hR P.2.1 P'.2.1 h h'),
    fun ρ ρ' P h h' => H.2.2.2.1 P.1 ρ.1 ρ'.1 P.2 ρ.2 ρ'.2 h h'⟩
  · obtain ⟨P, hP, h⟩ := H.1 ρ.1 ρ.2
    exact ⟨⟨P, hP⟩, h⟩
  · obtain ⟨ρ, hρ, h⟩ := H.2.1 P.1 P.2
    exact ⟨⟨ρ, hρ⟩, h⟩

/-- **§7A as an equivalence.** `SL_n`-conjugacy classes of geometric irreducible `ρ` with
`det ρ = 1` correspond to actual embedded algebraic cusps with trivial scalar action. -/
def embeddedEquiv : SLClass F ℓ n ≃ AutPt F n rec :=
  equivOfGraph (rel_isQuotientGraph hA hL hLD hFr hLCC hFact hU ι hAR hSA hCI hR)

/-- The graph of `embeddedEquiv` is `Rel`. -/
theorem embeddedEquiv_mk_eq_iff (ρ : GalPt F ℓ n) (P : AutPt F n rec) :
    embeddedEquiv hA hL hLD hFr hLCC hFact hU ι hAR hSA hCI hR ⟦ρ⟧ = P ↔ Rel rec ι ρ.1 P.1 :=
  equivOfGraph_mk_eq_iff _ ρ P

/-- The graph of the inverse is `Rel`. -/
theorem embeddedEquiv_symm_eq_iff (ρ : GalPt F ℓ n) (P : AutPt F n rec) :
    (embeddedEquiv hA hL hLD hFr hLCC hFact hU ι hAR hSA hCI hR).symm P = ⟦ρ⟧ ↔ Rel rec ι ρ.1 P.1 :=
  equivOfGraph_symm_eq_iff _ ρ P

/-- Inverse law on classes. -/
theorem embeddedEquiv_symm_apply_apply (q : SLClass F ℓ n) :
    (embeddedEquiv hA hL hLD hFr hLCC hFact hU ι hAR hSA hCI hR).symm
      (embeddedEquiv hA hL hLD hFr hLCC hFact hU ι hAR hSA hCI hR q) = q :=
  Equiv.symm_apply_apply _ q

/-- Inverse law on records. -/
theorem embeddedEquiv_apply_symm_apply (P : AutPt F n rec) :
    embeddedEquiv hA hL hLD hFr hLCC hFact hU ι hAR hSA hCI hR
      ((embeddedEquiv hA hL hLD hFr hLCC hFact hU ι hAR hSA hCI hR).symm P) = P :=
  Equiv.apply_symm_apply _ P

end equiv

end PGLDecorated

end
