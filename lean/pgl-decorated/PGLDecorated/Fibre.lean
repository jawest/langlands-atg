import PGLDecorated.Own
import PGLDecorated.GaloisBridge

/-!
# The exact constituent fibre, decorated for `PGL_n`

Dossier reference: `PGL-FULL-CLOSURE.md` (B1)–(B2).

Fix a geometric `ρ`, an isobaric family `ψ` matching it, and the isobaric `Q` with family `ψ`. The
**fibre** is the set of `Rep`s `P` whose family matches `ρ`. The mirrored pinned clause
`Gs.constituents` identifies it *exactly* with the constituents of the representations
cuspidally induced from a cuspidal datum of `ψ` (`fibre_iff_constituent`).

For a `PGL_n` member of the fibre (`FinTrivCC`, implied by `TrivCC`), `pgl_fibre` collects the
decorations:
1. **determinant:** `φ.fin v` is `SL_n`-valued at every finite `v` (pinned `cc`), and `det ρ = 1`
   (rank-one adic reciprocity and Strong Artin; no Chebotarev);
2. **finite traces:** `tr φ.fin v = tr ψ.fin v` on all of `W_{F_v}` (pinned `constituents`);
3. **isomorphism criterion:** `P ≅ Q` iff `ψ ≅ φ` (Flath), and at each place local components are
   isomorphic iff the WD parameters are (pinned `inj`);
4. **nonsemisimple control:** if `P` is the own representation of `ρ`, then `P ≅ Q` iff the
   monodromy ranks agree everywhere (`own_iso_isobaric_iff`).

The archimedean rule of (B2) (equal Hodge multisets, Lemma 3.8) is gate **G-arch-Hodge**.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter
open AutomorphicRepresentation LocalCorrespondence MainClauses.ArithmeticGeometry
open PGLDecorated.Mirror PGLDecorated.Mirror.Place PGLDecorated.Mirror.Gs PGLDecorated.Mirror.Field
open PGLDecorated.Mirror.Model (Isobaric Matching)
open MainClauses.ArithmeticGeometry.Model (Geometric)

variable {F : Type} [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime] {rec : Rec}

/-- **Exact fibre.** `P` (with family `φ`) lies in the Satake fibre of `ρ` iff `P` is a constituent of
the representation induced from a cuspidal datum of `ψ`. -/
theorem fibre_iff_constituent (hGs : GsClauses rec F) {ι : PadicAlgCl ℓ ≃+* ℂ}
    {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)} (hρ : Geometric ρ) {ψ : Fam F n}
    (hψ : Isobaric rec ψ .univ) (hm : Matching ι ρ ψ) {P : Rep F n} {φ : Fam F n} (hP : P.Rec rec φ) :
    Matching ι ρ φ ↔ ∃ (s : ℕ) (m : Fin s → ℕ) (σ : ∀ i, Rep F (m i)) (h : n = ∑ i, m i),
      ψ.Sum rec σ ∧ (h ▸ P).Constituent σ :=
  ((hGs ℓ n ι ρ ψ hρ hψ hm).constituents P φ hP).2

/-- **The decorated `PGL_n` fibre.** -/
theorem pgl_fibre {a : ArtinMapFamily} {ε : EpsilonFactorFunction}
    (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hSA : Mirror.Model.StrongArtinIsobaric rec F)
    (hU : FlathDecomposition.Uniqueness F rec) (hGs : GsClauses rec F)
    {ι : PadicAlgCl ℓ ≃+* ℂ} (hAR1 : Mirror.Model.AdicReciprocity rec F 1 ι) {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)} (hρ : Geometric ρ)
    {ψ : Fam F n} (hψ : Isobaric rec ψ .univ) (hm : Matching ι ρ ψ) {Q : Rep F n} (hQ : Q.Rec rec ψ)
    {P : Rep F n} {φ : Fam F n} (hP : P.Rec rec φ) (hcc : FinTrivCC P) (hPm : Matching ι ρ φ) :
    (∀ v, WDSL (φ.fin v)) ∧ (∀ g, (ρ g).val.det = 1) ∧
    (∀ v, (φ.fin v).tr = (ψ.fin v).tr) ∧
    (∃ (s : ℕ) (m : Fin s → ℕ) (σ : ∀ i, Rep F (m i)) (h : n = ∑ i, m i), ψ.Sum rec σ ∧ (h ▸ P).Constituent σ) ∧
    (P.IsoTo Q.W Q.V ↔ ψ.Iso φ) ∧
    (∀ v (σ τ : Irr (lf v) n), (rec _ _ σ).Iso (φ.fin v) → (rec _ _ τ).Iso (ψ.fin v) →
      (σ.Iso τ ↔ (φ.fin v).Iso (ψ.fin v))) := by
  have C := hGs ℓ n ι ρ ψ hρ hψ hm
  refine ⟨finTrivCC_fin_WDSL hL P hcc φ hP.1, det_eq_one_of_finTrivCC hL hLD hSA ι hAR1 P hcc hP.1 ρ hρ.continuous hPm,
    (C.constituents P φ hP).1 hPm, (C.constituents P φ hP).2.1 hPm, isoTo_iff_fam_iso hU hQ hP,
    fun v σ τ hσ hτ => loc_iso_iff hL hσ hτ⟩

end PGLDecorated

end
