import PGLDecorated.Mirror
import PGLDecorated.CentralCharacter
import PGLDecorated.Hypotheses

/-!
# Galois side of the determinant bridge (Lemma 3.4, `k = 0`, direction ⇐)

Dossier reference: `PGL-FULL-CLOSURE.md` Lemma 3.4: `det ρ = ε^k ⟺ ω_P = |·|^k` whenever
`Matching ι ρ φ` and `P.Rec rec φ`.

**Proved here (`det_eq_one_of_finTrivCC`).** Suppose a `Rep` `P` has trivial finite-adelic central
character (`FinTrivCC`, implied by `TrivCC` and invariant under `IsoTo`), and its family `φ` matches
a continuous `ρ` (mirrored `Matching`). Then `det ρ = 1` on all of `Gal(F̄/F)`.

Inputs: the pinned LLC field `cc` (through `finTrivCC_fin_WDSL`), the pinned `LocalDataNonempty`,
and the published Chebotarev density theorem `FrobeniusDense`. Nothing else.

**Not proved (gates).**
* `⇒` (`det ρ = 1 ⇒ TrivCC P`) needs three inputs. First, a central character of `P` (Schur's lemma
  for irreducible admissible `(𝔤,K) × G(𝔸_f)`-modules). Second, the reconstruction of a character of
  `𝔸^×/F^×` from almost all local components (weak approximation). Third, the archimedean central
  action. This is gate **G-cc⇒**.
* The `k ≠ 0` version needs the `ℓ`-adic cyclotomic character, which has no light-closure upstream
  definition. This is gate **G-ε**. Its finite-place half is `normPow_fin_WDDetNrm`.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter
open AutomorphicRepresentation LocalCorrespondence MainClauses.ArithmeticGeometry
open PGLDecorated.Mirror.Model (Matching)
open MainClauses.ArithmeticGeometry.Model (Eigenvalues)

variable {F : Type} [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime]

/-- `det` is the product of the roots of the characteristic polynomial, after `ι`. -/
lemma det_map_eq_prod_roots (ι : PadicAlgCl ℓ ≃+* ℂ) (M : Matrix (Fin n) (Fin n) (PadicAlgCl ℓ)) :
    ι M.det = (M.charpoly.map ι.toRingHom).roots.prod := by
  rw [← Matrix.charpoly_map, ← Matrix.det_eq_prod_roots_charpoly]
  exact (RingHom.map_det ι.toRingHom M)

/-- **Lemma 3.4 (`k = 0`, ⇐).** Trivial finite-adelic central character plus matching give
`det ρ = 1`. -/
theorem det_eq_one_of_finTrivCC {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty) (hFD : FrobeniusDense F)
    (P : Rep F n) (hP : FinTrivCC P) (φ : Fam F n) (hφ : P.RecFin rec φ)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (hρ : Continuous ρ) (hm : Matching ι ρ φ) : ∀ g, (ρ g).val.det = 1 := by
  obtain ⟨b, hb, hev⟩ := hm
  -- the good places: unramified with Frobenius eigenvalues `b v`, and `ρ` has eigenvalues `b v`
  have hgood : ∀ᶠ v in cofinite, (b v).prod = 1 ∧ Eigenvalues ι ρ v.asIdeal (b v) := by
    filter_upwards [hb, hev] with v hv hv'
    refine ⟨?_, hv'⟩
    obtain ⟨Φ, hΦ⟩ := (hLD.1 (lf v)).2.2
    rw [← hv.2 Φ hΦ, ← Matrix.det_eq_prod_roots_charpoly]
    exact finTrivCC_fin_WDSL hL P hP φ hφ v Φ
  set S := {v | ¬ ((b v).prod = 1 ∧ Eigenvalues ι ρ v.asIdeal (b v))}
  have hS : S.Finite := hgood
  -- the closed set `{det ρ = 1}` contains the dense set of Frobenius elements outside `S`
  have hclosed : IsClosed {g : Gal(AlgebraicClosure F/F) | (ρ g).val.det = 1} := by
    refine isClosed_eq ?_ continuous_const
    exact (Units.continuous_val.comp hρ).matrix_det
  have hsub : {g : Gal(AlgebraicClosure F/F) | ∃ v ∉ S, ∃ 𝔓 : Ideal (𝓞 (AlgebraicClosure F)), 𝔓.IsMaximal ∧
      𝔓.LiesOver v.asIdeal ∧ ∀ x : 𝓞 (AlgebraicClosure F), g • x - x ^ Ideal.absNorm v.asIdeal ∈ 𝔓} ⊆
      {g | (ρ g).val.det = 1} := by
    rintro g ⟨v, hv, 𝔓, h𝔓, hlies, hg⟩
    have hv' : (b v).prod = 1 ∧ Eigenvalues ι ρ v.asIdeal (b v) := by simpa [S] using hv
    have hroots := hv'.2 𝔓 h𝔓 hlies g hg
    have hdet : ι (ρ g⁻¹).val.det = 1 := by rw [det_map_eq_prod_roots, hroots, hv'.1]
    have hdet' : (ρ g⁻¹).val.det = 1 := by
      have := congrArg ι.symm hdet; simpa using this
    have : (ρ g).val.det * (ρ g⁻¹).val.det = 1 := by
      rw [← Matrix.det_mul, ← Units.val_mul, ← map_mul, mul_inv_cancel, map_one, Units.val_one,
        Matrix.det_one]
    rwa [hdet', mul_one] at this
  intro g
  have := (hFD S hS).closure_eq ▸ closure_minimal hsub hclosed
  exact this (Set.mem_univ g)

end PGLDecorated

end
