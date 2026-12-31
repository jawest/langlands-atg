import PGLDecorated.CapelliSlice

/-!
# (B3): the own attachment of a determinant-one geometric `ρ` has trivial scalar action

Reference: `research/reductive-reciprocity/PGL-OWN-DETERMINANT.md` §1 (branch
`review/dot-pgl-central-bridge`, `010a51b`), read without merging.

The composition, in this order:
1. `IsOwnRep.matching`: the family `φ` of the own representation itself matches `ρ`. It is not
   replaced by the isobaric reference family `ψ`, whose monodromy can differ.
2. `good_places_WDSL`: `det ρ = 1` and matching give `det φ_v = 1` at almost every `v`.
3. `trivCC_of_det_one_subquotient`: hence `TrivCC P`, for the arbitrary pinned subquotient `P`.
4. `trivCC_fin_WDSL`: hence `det φ_v(w) = 1` at **every** finite place, for every family of `P`.

This needs neither a local Fontaine determinant theorem (`det ∘ D_pst = D_pst ∘ det`) nor a
surjection from the global Galois group onto a local one. Gate G-WDdet is not an input. It is a
statement about the central action on `V/W`; it does not give pointwise scalar invariance on `V`,
and it does not descend function spaces.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter
open AutomorphicRepresentation LocalCorrespondence MainClauses.ArithmeticGeometry
open PGLDecorated.Mirror PGLDecorated.Mirror.Gs
open PGLDecorated.Mirror.Model (Isobaric Matching)
open MainClauses.ArithmeticGeometry.Model (Geometric)

variable {F : Type} [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime]

/-- **(B3), central part.** An own representation of a geometric `ρ` with `det ρ = 1` has trivial
central action, for an arbitrary pinned subquotient. -/
theorem IsOwnRep.trivCC {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hGs : GsClauses rec F) (hLD : LocalDataNonempty) (hFr : FrobeniusElementsExist F)
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)}
    (hρ : Geometric ρ) (hdet : ∀ g, (ρ g).val.det = 1) {P : Rep F n} (hOwn : IsOwnRep rec ι ρ P) :
    TrivCC P := by
  obtain ⟨ψ, φ, hψ, hm, hPφ, hf⟩ := hOwn
  have hmatch := IsOwnRep.matching hGs hρ hψ hm hf
  have hgood := good_places_WDSL hLD hFr ι ρ hdet hmatch
  exact trivCC_of_det_one_subquotient hA hL hLCC hFact hU P hPφ hgood

/-- **(B3), local determinants.** For the same own representation, every family of `P` is
`SL_n`-valued at **every** finite place. -/
theorem IsOwnRep.fin_WDSL {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hGs : GsClauses rec F) (hLD : LocalDataNonempty) (hFr : FrobeniusElementsExist F)
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    {ι : PadicAlgCl ℓ ≃+* ℂ} {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)}
    (hρ : Geometric ρ) (hdet : ∀ g, (ρ g).val.det = 1) {P : Rep F n} (hOwn : IsOwnRep rec ι ρ P)
    (φ : Fam F n) (hφ : P.RecFin rec φ) (v : RamanujanSelberg.Pl F) : WDSL (φ.fin v) :=
  trivCC_fin_WDSL hL P (IsOwnRep.trivCC hGs hLD hFr hA hL hLCC hFact hU hρ hdet hOwn) φ hφ v

end PGLDecorated

end
