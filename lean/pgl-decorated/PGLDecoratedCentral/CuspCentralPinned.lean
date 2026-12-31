import Results.AllFields.Existence.Objects
import Results.Clauses.NumberFields.ReciprocityModels.AdicStatement
import PGLDecorated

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

The single non-pinned input is the isolated `WeakApproximation F`, which is published (see
`PGLDecorated/Hypotheses.lean`). The whole proof is the compiled light theorem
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
    (hWA : WeakApproximation F)
    (P : Rep F n) (hP : P.Cuspidal) {φ : Fam F n} (hφ : P.Rec rec φ)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (hdet : ∀ g, (ρ g).val.det = 1) (hm : Model.Matching ι ρ φ) : TrivCC P :=
  trivCC_of_det_one_cuspidal hl.1 hl.2.2 hLLC.2.1 (frobeniusElementsExist_of_pinned hFrob F)
    (localCentralCharacters_of_existence hEx) (hFlath.2 F).1 ((hFlath.2 F).2 a ε rec hl) hWA
    P hP hφ ι ρ hdet hm

#print axioms trivCC_of_det_one_cuspidal_clauses

end PGLDecorated.Pinned

end
