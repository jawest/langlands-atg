import Results.Clauses.NumberFields.ReciprocityModels.AdicDefs
import Results.Clauses.PadicHodgeTheory.PeriodRings.Defs
import Functoriality.Statements.Statements.CompletedLFunctions.PolesConductorsRootNumbers
import Functoriality.Statements.Statements.CompletedLFunctions.Statement

/-!
# Verbatim mirrors of pinned definitions whose modules have a heavy import closure

At gln `9924a35` the modules
`Results.Clauses.NumberFields.ReciprocityModels.AdicStatement` (`Matching`, `Algebraic`),
`Results.Clauses.AutomorphicForms.AbstractNumberField.Statement` (`Model.Isobaric`),
`Results.AllFields.WeilDeligne.Statement` (`Place.*`),
`Results.AllFields.NonSemisimple.Statement` (`Gs.*`) and
`Results.Clauses.NumberFields.HasseWeilTransport.Statement` (`Field.GeometricRepresentations`)
each import about 67.8k modules (~11.3M lines), because these statement files import proof
files. That closure is not built here (gate **G-heavy**, `DEPENDENCIES.md`).

Their *definitions*, however, only use constants from modules with small closures. These are
`AdicDefs` (3 modules), `PeriodRings.Defs` (367), `CompletedLFunctions.Statement` (15),
`PolesConductorsRootNumbers` (18) and `AutomorphicRepresentations.Functoriality` (8). This file
copies each needed definition **verbatim**: same body text, same binders, same `open`s. Upstream
names map to `PGLDecorated.Mirror.<upstream namespace tail>.<name>`.

Faithfulness is checked in two independent ways:
1. `scripts/check_mirror.py` compares each mirrored body textually against the pinned source;
2. `PGLDecorated/Conformance.lean` (gated on G-heavy, not part of the default build) proves every
   mirror equal to the upstream constant by `rfl`/`Iff.rfl`, or projects it out of the upstream
   structure.

For `IsAutomorphic` only the five fields used downstream are mirrored, as separate `Prop`s
(`OwnClause`, `IsobaricClause`, `ConstituentsClause`, `MonodromyClause`, `AgreeClause`). The
hypothesis `GsClauses` is therefore a *weakening* of the pinned `Gs.Automorphy`. Conformance
derives it by field projection.
-/

set_option autoImplicit false

/-! ## `Model` (AdicStatement.lean and AbstractNumberField/Statement.lean) -/

section AbstractNumberField
open NumberField Filter Matrix Complex
open scoped Classical
noncomputable section
namespace PGLDecorated.Mirror.Model
open AutomorphicRepresentation (Rep Fam)

variable (rec : LocalCorrespondence.Rec) {F : Type} [Field F] [NumberField F] {n : ℕ}

/-- Verbatim: `MainClauses.ArithmeticGeometry.Model.Isobaric`
(`Results/Clauses/AutomorphicForms/AbstractNumberField/Statement.lean`, line 28). -/
def Isobaric (ψ : Fam F n) (u : Set ℝ) : Prop := AutomorphicRepresentation.Automorphic rec (fun rec _ _ _ _ => Rep.Rec rec) ψ u

end PGLDecorated.Mirror.Model
end
end AbstractNumberField

section AdicStatement
open NumberField Filter
noncomputable section
namespace PGLDecorated.Mirror.Model
open AutomorphicRepresentation (Rep Fam)
open MainClauses.ArithmeticGeometry.Model (Eigenvalues)

variable (rec : LocalCorrespondence.Rec) {F : Type} [Field F] [NumberField F] {ℓ r : ℕ} [Fact ℓ.Prime] (ι : PadicAlgCl ℓ ≃+* ℂ)

/-- Verbatim: `MainClauses.ArithmeticGeometry.Model.Algebraic`
(`Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean`, line 16). -/
def Algebraic (ψ : Fam F r) : Prop := ∀ τ l u, CompletedLFunctionResults.wt (ψ.inf τ) l u ≠ ⊥ → ∃ p : ℤ, u + l / 2 = p

/-- Verbatim: `MainClauses.ArithmeticGeometry.Model.Matching` (same file, lines 18–19). -/
def Matching (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin r) (PadicAlgCl ℓ)) (ψ : Fam F r) : Prop :=
  ∃ b, CompletedLFunctionResults.HasFrobeniusEigenvalues ψ b ∧ ∀ᶠ v in cofinite, Eigenvalues ι ρ v.asIdeal (b v)

end PGLDecorated.Mirror.Model
end
end AdicStatement

/-! ## `IsSemisimple` (GaloisRepresentations/IsobaricSums/Defs.lean, line 20) -/

namespace PGLDecorated.Mirror
open Matrix

/-- Verbatim: `MainClauses.ArithmeticGeometry.IsSemisimple`. -/
def IsSemisimple {G E : Type} [Group G] [Field E] {n : ℕ} (τ : G →* GL (Fin n) E) : Prop :=
  ∀ W : Submodule E (Fin n → E), (∀ g, ∀ v ∈ W, (τ g).val *ᵥ v ∈ W) →
    ∃ W' : Submodule E (Fin n → E), (∀ g, ∀ v ∈ W', (τ g).val *ᵥ v ∈ W') ∧ IsCompl W W'

/-- Verbatim: `MainClauses.ArithmeticGeometry.IsIrreducible` (IsobaricSums/Defs.lean, line 24). -/
def IsIrreducible {G E : Type} [Group G] [Field E] {n : ℕ} (τ : G →* GL (Fin n) E) : Prop :=
  0 < n ∧ ∀ W : Submodule E (Fin n → E), (∀ g, ∀ v ∈ W, (τ g).val *ᵥ v ∈ W) → W = ⊥ ∨ W = ⊤

end PGLDecorated.Mirror

/-! ## `Model.AdicReciprocity`, first five fields (AdicStatement.lean, lines 25–32) -/

section AdicReciprocityCore
open NumberField Filter
noncomputable section
namespace PGLDecorated.Mirror.Model
open AutomorphicRepresentation (Rep Fam)
open MainClauses.ArithmeticGeometry.Model (Geometric)
open PGLDecorated.Mirror (IsSemisimple IsIrreducible)

variable (rec : LocalCorrespondence.Rec) {F : Type} [Field F] [NumberField F] {ℓ r : ℕ} [Fact ℓ.Prime] (ι : PadicAlgCl ℓ ≃+* ℂ)

variable (F r) in
/-- Verbatim: the fields `galois`, `automorphic`, `form_unique`, `representation_unique`, `cuspidal`
of `MainClauses.ArithmeticGeometry.Model.AdicReciprocity` (the field `models` is omitted). -/
structure AdicReciprocity : Prop where
  galois (ψ : Fam F r) : Isobaric rec ψ .univ → Algebraic ψ → ∃ ρ, Geometric ρ ∧ IsSemisimple ρ ∧ Matching ι ρ ψ
  automorphic (ρ) : Geometric ρ → IsSemisimple ρ → ∃ ψ : Fam F r, Isobaric rec ψ .univ ∧ Matching ι ρ ψ
  form_unique (ρ) (ψ ψ' : Fam F r) : Isobaric rec ψ .univ → Isobaric rec ψ' .univ → Matching ι ρ ψ → (Matching ι ρ ψ' ↔ ψ.Iso ψ')
  representation_unique (ρ ρ' : Gal(AlgebraicClosure F/F) →* GL (Fin r) (PadicAlgCl ℓ)) (ψ) : Isobaric rec ψ .univ → Continuous ρ → IsSemisimple ρ → Continuous ρ' → IsSemisimple ρ' →
    Matching ι ρ ψ → (Matching ι ρ' ψ ↔ ∃ T, ∀ g, ρ' g = T * ρ g * T⁻¹)
  cuspidal (ρ) (ψ : Fam F r) : Geometric ρ → IsSemisimple ρ → Isobaric rec ψ .univ → Matching ι ρ ψ → Algebraic ψ ∧ (IsIrreducible ρ ↔ ∃ π : Rep F r, π.Cuspidal ∧ π.Rec rec ψ)

variable (F) in
/-- Projection of the pinned `Model.StrongArtin ε rec F` (AbstractNumberField/Statement.lean,
lines 94–99): for a continuous complex representation `r`, every family `ψ` with `ψ.Gal r` is
isobaric with exponent set `{0}`. The epsilon factors `ε` do not enter this conjunct. -/
def StrongArtinIsobaric : Prop := ∀ (n : ℕ) (r : Gal(AlgebraicClosure F/F) →* GL (Fin n) ℂ), Continuous r →
  ∀ ψ : Fam F n, ψ.Gal r → Isobaric rec ψ {0}

end PGLDecorated.Mirror.Model
end
end AdicReciprocityCore

/-! ## `Place` (Results/AllFields/WeilDeligne/Statement.lean) -/

section WeilDeligneStatement
open NumberField IsDedekindDomain Matrix
noncomputable section
namespace PGLDecorated.Mirror.Place
open LocalCorrespondence (LF lf)
open LocalCorrespondence.LF (deg)
open AutomorphicRepresentation (Fam)
open MainClauses.ArithmeticGeometry

/-- Verbatim: `MainClauses.ArithmeticGeometry.Place.WeilDeligne` (line 15). -/
structure WeilDeligne (x : LF) (E : Type) [Field E] (n : ℕ) where
  ρ : x.W →* Matrix (Fin n) (Fin n) E
  N : Matrix (Fin n) (Fin n) E
  smooth : IsOpen {w | ρ w = 1}
  nil : IsNilpotent N
  rel : ∀ w, ρ w * N = (x.q : E) ^ deg w • (N * ρ w)

section
variable {x : LF} {E E' L : Type} [Field E] [Field E'] [Field L] {n : ℕ} (V : WeilDeligne x E n)

/-- Verbatim: `Place.WeilDeligne.IsoOver`. -/
def WeilDeligne.IsoOver (i : E →+* L) (V' : WeilDeligne x E' n) (i' : E' →+* L) : Prop :=
  ∃ X : GL (Fin n) L, V'.N.map i' * X.val = X.val * V.N.map i ∧ ∀ w, (V'.ρ w).map i' * X.val = X.val * (V.ρ w).map i

/-- Verbatim: `Place.WeilDeligne.IsoAfter`. -/
def WeilDeligne.IsoAfter (i : E →+* ℂ) (u : GL (Fin n) ℂ) (U : LocalCorrespondence.WD x n) : Prop :=
  ∃ X : GL (Fin n) ℂ, U.N * X.val = X.val * V.N.map i ∧ ∀ w, U.ρ w * X.val = X.val * ((V.ρ w).map i * (u ^ deg w).val)

/-- Verbatim: `Place.WeilDeligne.Semisimplifies`. -/
def WeilDeligne.Semisimplifies (i : E →+* ℂ) (U : LocalCorrespondence.WD x n) : Prop :=
  ∃ (Φ : x.W) (u : GL (Fin n) ℂ), deg Φ = -1 ∧ IsNilpotent (u.val - 1) ∧ Commute u.val ((V.ρ Φ).map i) ∧ V.IsoAfter i u U
end

section
variable {x : LF} {ℓ r : ℕ} [Fact ℓ.Prime] (R : Gal(x.Kb/x.K) →* GL (Fin r) (PadicAlgCl ℓ)) (V : WeilDeligne x (PadicAlgCl ℓ) r)

/-- Verbatim: `Place.IsGrothendieck`. -/
def IsGrothendieck : Prop := ∃ (Φ : x.W) (t : x.W → PadicAlgCl ℓ), deg Φ = -1 ∧ (∀ a b, deg a = 0 → deg b = 0 → t (a * b) = t a + t b) ∧
  ContinuousOn t {a | deg a = 0} ∧ (∃ a, deg a = 0 ∧ t a ≠ 0) ∧
  ∀ (a : ℤ) s, deg s = 0 → (R (Φ ^ a * s).1.1).val = V.ρ (Φ ^ a * s) * IsNilpotent.exp (t s • V.N)

variable (b : x.Kb ≃+* PadicAlgCl ℓ) (K : PadicHodge.PadicCoeffField ℓ) (R' : PadicHodge.Γ ℓ → GL (Fin r) (PadicAlgCl ℓ))

/-- Verbatim: `Place.IsLocalGaloisReading`. -/
structure IsLocalGaloisReading : Prop where
  continuous : Continuous fun a : x.K => b (algebraMap _ _ a)
  range : ∀ y, y ∈ K ↔ ∃ a : x.K, b (algebraMap _ _ a) = y
  eq : ∀ (g : PadicHodge.Γ ℓ) (s : Gal(x.Kb/x.K)), (∀ z, b (s z) = g (b z)) → R' g = R s

/-- Verbatim: `Place.IsFontaineAlong`. -/
def IsFontaineAlong : Prop :=
  ∃ D, (∀ (g : PadicHodge.Γ ℓ) (w : x.W), (∀ z, b (w.1.1 z) = g (b z)) → D g = V.ρ w) ∧ Ring.IsFontaineWeilDeligne K R' D V.N

/-- Verbatim: `Place.IsFontaine`. -/
def IsFontaine : Prop := ∃ b K R', IsLocalGaloisReading R b K R' ∧ IsFontaineAlong V b K R'

/-- Verbatim: `Place.IsWeilDeligne`. -/
def IsWeilDeligne : Prop := ((ℓ : 𝓞 x.F) ∉ x.v.asIdeal ∧ IsGrothendieck R V) ∨ ((ℓ : 𝓞 x.F) ∈ x.v.asIdeal ∧ IsFontaine R V)
end

section
variable {F : Type} [Field F] [NumberField F] {ℓ r : ℕ} [Fact ℓ.Prime]
  (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin r) (PadicAlgCl ℓ))

/-- Verbatim: `Place.IsRestriction`. -/
def IsRestriction (v : HeightOneSpectrum (𝓞 F)) (R : Gal((lf v).Kb/(lf v).K) →* GL (Fin r) (PadicAlgCl ℓ)) : Prop :=
  ∃ j : AlgebraicClosure F →+* (lf v).Kb, (∀ a : F, j (algebraMap F _ a) = algebraMap (lf v).K _ (algebraMap F _ a)) ∧
    ∀ (s : Gal((lf v).Kb/(lf v).K)) (g : Gal(AlgebraicClosure F/F)), (∀ z, j (g z) = s (j z)) → R s = ρ g

/-- Verbatim: `Place.IsWeilDeligneAt`. -/
def IsWeilDeligneAt (v : HeightOneSpectrum (𝓞 F)) (V : WeilDeligne (lf v) (PadicAlgCl ℓ) r) : Prop := ∃ R, IsRestriction ρ v R ∧ IsWeilDeligne R V
end

end PGLDecorated.Mirror.Place
end
end WeilDeligneStatement

/-! ## `Gs` (Results/AllFields/NonSemisimple/Statement.lean) -/

section NonSemisimpleStatement
open NumberField IsDedekindDomain Matrix
noncomputable section
namespace PGLDecorated.Mirror.Gs
open LocalCorrespondence (LF lf)
open LocalCorrespondence.LF (deg)
open AutomorphicRepresentation (Fam Rep)
open PGLDecorated.Mirror PGLDecorated.Mirror.Place
open PGLDecorated.Mirror.Model (Isobaric Matching)
open MainClauses.ArithmeticGeometry.Model (Geometric)

section
variable (rec : LocalCorrespondence.Rec) {F : Type} [Field F] [NumberField F] {ℓ r : ℕ} [Fact ℓ.Prime] (ι : PadicAlgCl ℓ ≃+* ℂ)
  (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin r) (PadicAlgCl ℓ)) (ψ : Fam F r)

/-- Verbatim: `Gs.IsFamilyOfRep` (line 41). -/
def IsFamilyOfRep (φ : Fam F r) : Prop :=
  (∀ v V, IsWeilDeligneAt ρ v V → V.Semisimplifies ι.toRingHom (φ.fin v)) ∧ ∀ τ, Nonempty ((ψ.inf τ).Equiv (φ.inf τ))

/-- Verbatim type of the field `Gs.IsAutomorphic.own`. -/
def OwnClause : Prop := ∃ (φ : Fam F r) (P : Rep F r), P.Rec rec φ ∧ Matching ι ρ φ ∧ (∀ φ', IsFamilyOfRep ι ρ ψ φ' ↔ φ.Iso φ') ∧
    ∀ (P' : Rep F r) φ', P'.Rec rec φ' → (IsFamilyOfRep ι ρ ψ φ' ↔ P'.IsoTo P.W P.V)

/-- Verbatim type of the field `Gs.IsAutomorphic.isobaric`. -/
def IsobaricClause : Prop := ∃ P : Rep F r, P.Rec rec ψ ∧ ∀ (P' : Rep F r) ψ', P'.Rec rec ψ' → (Isobaric rec ψ' .univ ∧ Matching ι ρ ψ' ↔ P'.IsoTo P.W P.V)

/-- Verbatim type of the field `Gs.IsAutomorphic.constituents`. -/
def ConstituentsClause : Prop := ∀ (P : Rep F r) (φ), P.Rec rec φ → (Matching ι ρ φ → ∀ v, (φ.fin v).tr = (ψ.fin v).tr) ∧
    (Matching ι ρ φ ↔ ∃ (s : ℕ) (m : Fin s → ℕ) (σ : ∀ i, Rep F (m i)) (h : r = ∑ i, m i), ψ.Sum rec σ ∧ (h ▸ P).Constituent σ)

/-- Verbatim type of the field `Gs.IsAutomorphic.monodromy`. -/
def MonodromyClause : Prop := ∀ (v V), IsWeilDeligneAt ρ v V → (∀ k, ((ψ.fin v).N ^ k).rank ≤ (V.N ^ k).rank) ∧
    (V.Semisimplifies ι.toRingHom (ψ.fin v) ↔ ∀ k, ((ψ.fin v).N ^ k).rank = (V.N ^ k).rank) ∧
    ∀ π : LocalCorrespondence.Irr (lf v) r, (rec _ _ π).Iso (ψ.fin v) → π.Generic → V.Semisimplifies ι.toRingHom (ψ.fin v)

/-- Verbatim type of the field `Gs.IsAutomorphic.agree`. -/
def AgreeClause : Prop := IsSemisimple ρ ∨ (∃ w : ℤ, Isobaric rec ψ {-(w : ℝ) / 2, -(w + 1 : ℝ) / 2}) → IsFamilyOfRep ι ρ ψ ψ

/-- The five mirrored fields of `Gs.IsAutomorphic rec ι ρ ψ`. -/
structure Clauses : Prop where
  own : OwnClause rec ι ρ ψ
  isobaric : IsobaricClause rec ι ρ ψ
  constituents : ConstituentsClause rec ι ρ ψ
  monodromy : MonodromyClause rec ι ρ ψ
  agree : AgreeClause rec ι ρ ψ
end

variable (rec : LocalCorrespondence.Rec) (F : Type) [Field F] [NumberField F]

/-- `Gs.Automorphy rec F` with `IsAutomorphic` replaced by the five mirrored fields; a projection of
the pinned clause (see `Conformance.lean`). -/
def GsClauses : Prop := ∀ (ℓ r : ℕ) [Fact ℓ.Prime] (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin r) (PadicAlgCl ℓ)) (ψ : Fam F r),
  Geometric ρ → Isobaric rec ψ .univ → Matching ι ρ ψ → Clauses rec ι ρ ψ

end PGLDecorated.Mirror.Gs
end
end NonSemisimpleStatement

/-! ## `Field.GeometricRepresentations`, first conjunct (HasseWeilTransport/Statement.lean, line 66) -/

section HasseWeilTransport
open NumberField IsDedekindDomain Filter
noncomputable section
namespace PGLDecorated.Mirror.Field
open AutomorphicRepresentation (Fam)
open PGLDecorated.Mirror.Model (Isobaric Algebraic Matching)
open MainClauses.ArithmeticGeometry.Model (Geometric)

variable (rec : LocalCorrespondence.Rec) (F : Type) [Field F] [NumberField F]

/-- First conjunct of `Field.GeometricRepresentations rec F`, verbatim. The second conjunct
(purity of irreducible `ρ`) is not used. -/
def GeometricRepresentationsIsobaric : Prop := ∀ (ℓ r : ℕ) [Fact ℓ.Prime] (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin r) (PadicAlgCl ℓ)), Geometric ρ →
  (∃ ψ : Fam F r, Isobaric rec ψ .univ ∧ Algebraic ψ ∧ ∀ ψ', Isobaric rec ψ' .univ → (Matching ι ρ ψ' ↔ ψ.Iso ψ'))

end PGLDecorated.Mirror.Field
end
end HasseWeilTransport
