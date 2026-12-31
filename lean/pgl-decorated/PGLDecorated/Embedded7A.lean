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
`EmbeddedEquiv.lean` makes it an actual equivalence onto records (`embeddedEquiv`), using the exact
cuspidal uniqueness input `CuspidalRecordUnique` in place of (3).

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
    exact ⟨ρ, ⟨hgeo, hirr, det_eq_one_of_finTrivCC hL hLD hSA ι (hAR 1) P hcc.finTrivCC hφ.1 ρ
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
