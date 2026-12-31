import Results.AllFields.RestrictedTensorProducts.Statement
import PGLDecorated.CentralCharacter

/-!
# Flath uniqueness: representation isomorphism ↔ family isomorphism; local fibre rules

Dossier reference: `PGL-FULL-CLOSURE.md` (B2) (finite places), Prop. 8.1 (first step) and §4
(well-definedness).

Pinned input, used only as a hypothesis of exactly its upstream type:
`MainClauses.ArithmeticGeometry.FlathDecomposition.Uniqueness F rec`
(`Results/AllFields/RestrictedTensorProducts/Statement.lean`). It is a conjunct of
`FlathDecomposition.Result`, which is a conjunct of `Results.words` at the pin. For the local
rules, the pinned LLC field `inj` is also used.
-/

open scoped Classical

noncomputable section

namespace PGLDecorated

open AutomorphicRepresentation LocalCorrespondence MainClauses.ArithmeticGeometry

variable {x : LF} {n : ℕ}

/-! ### `WD.Iso` and `Fam.Iso` are equivalence relations -/

lemma WD.iso_refl (V : WD x n) : V.Iso V := ⟨1, by simp, fun w => by simp⟩

lemma WD.iso_symm {V U : WD x n} (h : V.Iso U) : U.Iso V := by
  obtain ⟨X, hN, hρ⟩ := h
  refine ⟨X⁻¹, ?_, fun w => ?_⟩
  · have : X⁻¹.val * (U.N * X.val) * X⁻¹.val = X⁻¹.val * (X.val * V.N) * X⁻¹.val := by rw [hN]
    simpa [Matrix.mul_assoc, ← Units.val_mul] using this.symm
  · have : X⁻¹.val * (U.ρ w * X.val) * X⁻¹.val = X⁻¹.val * (X.val * V.ρ w) * X⁻¹.val := by rw [hρ w]
    simpa [Matrix.mul_assoc, ← Units.val_mul] using this.symm

lemma WD.iso_trans {V U T : WD x n} (h₁ : V.Iso U) (h₂ : U.Iso T) : V.Iso T := by
  obtain ⟨X, hN, hρ⟩ := h₁
  obtain ⟨Y, hN', hρ'⟩ := h₂
  refine ⟨Y * X, ?_, fun w => ?_⟩
  · simp only [Units.val_mul]
    rw [← Matrix.mul_assoc, hN', Matrix.mul_assoc, hN, Matrix.mul_assoc]
  · simp only [Units.val_mul]
    rw [← Matrix.mul_assoc, hρ', Matrix.mul_assoc, hρ, Matrix.mul_assoc]

/-- **Lemma 3.5 (GL- vs SL-conjugacy).** An isomorphism of pinned WD representations can be
realized by an element of `SL_n(ℂ)`. Rescale the intertwiner by `c` with `c^n = det X⁻¹`. -/
theorem WD.iso_SL {V U : WD x n} (h : V.Iso U) :
    ∃ X : Matrix.SpecialLinearGroup (Fin n) ℂ, U.N * (X : Matrix (Fin n) (Fin n) ℂ) = X * V.N ∧
      ∀ w, U.ρ w * (X : Matrix (Fin n) (Fin n) ℂ) = X * V.ρ w := by
  obtain ⟨X, hN, hρ⟩ := h
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact ⟨1, Subsingleton.elim _ _, fun _ => Subsingleton.elim _ _⟩
  have hdet : X.val.det ≠ 0 := (Matrix.isUnit_iff_isUnit_det _).1 X.isUnit |>.ne_zero
  obtain ⟨c, hc⟩ := IsAlgClosed.exists_pow_nat_eq (X.val.det)⁻¹ hn
  have hX : (c • X.val).det = 1 := by
    rw [Matrix.det_smul, Fintype.card_fin, hc, inv_mul_cancel₀ hdet]
  refine ⟨⟨c • X.val, hX⟩, ?_, fun w => ?_⟩
  · show U.N * (c • X.val) = (c • X.val) * V.N
    rw [Matrix.mul_smul, Matrix.smul_mul, hN]
  · show U.ρ w * (c • X.val) = (c • X.val) * V.ρ w
    rw [Matrix.mul_smul, Matrix.smul_mul, hρ w]

variable {F : Type} [Field F] [NumberField F]

lemma Fam.iso_refl (φ : Fam F n) : φ.Iso φ :=
  ⟨fun _ => WD.iso_refl _, fun _ => ⟨Representation.Equiv.refl _⟩⟩

lemma Fam.iso_symm {φ φ' : Fam F n} (h : φ.Iso φ') : φ'.Iso φ :=
  ⟨fun v => WD.iso_symm (h.1 v), fun τ => ⟨(h.2 τ).some.symm⟩⟩

lemma Fam.iso_trans {φ φ' φ'' : Fam F n} (h : φ.Iso φ') (h' : φ'.Iso φ'') : φ.Iso φ'' :=
  ⟨fun v => WD.iso_trans (h.1 v) (h'.1 v), fun τ => ⟨(h.2 τ).some.trans (h'.2 τ).some⟩⟩

/-! ### Flath uniqueness -/

variable {rec : Rec}

/-- **Representations are determined by their families.** For `P.Rec rec φ` and `P'.Rec rec φ'`:
`P' ≅ P` (pinned `IsoTo`) iff `φ ≅ φ'` (pinned `Fam.Iso`). -/
theorem isoTo_iff_fam_iso (hU : FlathDecomposition.Uniqueness F rec) {P P' : Rep F n} {φ φ' : Fam F n}
    (hP : P.Rec rec φ) (hP' : P'.Rec rec φ') : P'.IsoTo P.W P.V ↔ φ.Iso φ' := by
  have UP := ((hU n P).2 φ hP)
  have UP' := ((hU n P').2 φ' hP')
  constructor
  · intro h
    exact Fam.iso_symm ((UP'.1 φ).1 ((UP.2.2 P').2 h))
  · intro h
    exact (UP.2.2 P').1 ((UP'.1 φ).2 (Fam.iso_symm h))

/-- Families are unique up to `Fam.Iso`. This is §4 well-definedness. -/
theorem fam_iso_of_rec (hU : FlathDecomposition.Uniqueness F rec) {P : Rep F n} {φ φ' : Fam F n}
    (hP : P.Rec rec φ) (hP' : P.Rec rec φ') : φ.Iso φ' :=
  (((hU n P).2 φ hP).1 φ').1 hP'

/-- Every `Rep` has a family: the `∃ φ, π.Rec rec φ` conjunct of the pinned Flath uniqueness. -/
theorem exists_rec (hU : FlathDecomposition.Uniqueness F rec) (P : Rep F n) : ∃ φ, P.Rec rec φ :=
  (hU n P).1

/-! ### Local fibre rules at finite places -/

/-- **(B2), finite places, isomorphism criterion.** Let `σ, τ` be local components of two `Rep`s
at `v`, matched to `φ.fin v` and `ψ.fin v` by `rec`. Then `σ ≅ τ` iff `φ.fin v ≅ ψ.fin v`. This
uses the pinned LLC field `inj`. -/
theorem loc_iso_iff {a : ArtinMapFamily} {ε : EpsilonFactorFunction}
    (hL : IsLocalLanglandsCorrespondence a ε rec) {v : RamanujanSelberg.Pl F} {σ τ : Irr (lf v) n}
    {U U' : WD (lf v) n} (hσ : (rec _ _ σ).Iso U) (hτ : (rec _ _ τ).Iso U') :
    σ.Iso τ ↔ U.Iso U' := by
  rw [hL.inj]
  constructor
  · intro h; exact WD.iso_trans (WD.iso_symm hσ) (WD.iso_trans h hτ)
  · intro h; exact WD.iso_trans hσ (WD.iso_trans h (WD.iso_symm hτ))

/-- **(B2), global isomorphism criterion.** A constituent `P` with family `φ` is isomorphic to the
isobaric `Q` with family `ψ` iff the finite and archimedean parts agree. -/
theorem isoTo_iff_places (hU : FlathDecomposition.Uniqueness F rec) {P Q : Rep F n} {φ ψ : Fam F n}
    (hP : P.Rec rec φ) (hQ : Q.Rec rec ψ) :
    P.IsoTo Q.W Q.V ↔ (∀ v, (ψ.fin v).Iso (φ.fin v)) ∧ ∀ τ, Nonempty ((ψ.inf τ).Equiv (φ.inf τ)) :=
  isoTo_iff_fam_iso hU hQ hP

end PGLDecorated

end
