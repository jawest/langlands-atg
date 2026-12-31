import PGLDecorated.FiniteTwist
import PGLDecorated.TwistControls

/-!
# Regression checks for the finite-place twist

* `s = 0`: `T_0 P = P`, `RecFin` with the same family, Satake parameters unchanged;
* `s = ±1/2`: existence of the twisted family; Satake scaling by `q^{∓1/2}`;
* degree `-1`: at a geometric Frobenius the Weil action is multiplied by `q^{-s}`, and its
  determinant by `q^{-ns}`;
* central `i = n`: the top elementary symmetric function (the product) scales by `q^{-ns}`;
* inverse transport with `W ≠ ⊥`.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence LocalCorrespondence.LF

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-! ### `s = 0` -/

theorem twistRep_zero (P : Rep F n) : twistRep P 0 = P := by
  obtain ⟨V, W, aut, irr⟩ := P
  simp only [twistRep, map_twistL_zero]

theorem recFin_twistRep_zero {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) {φ : Fam F n}
    (hφ : P.RecFin rec φ) : (twistRep P 0).RecFin rec φ :=
  recFin_twistRep_of_isNormTwist hA hL P 0 hφ fun _ => WD.isNormTwist_zero _

theorem satake_twist_zero (a : Multiset ℂ) (v : Pl F) :
    (a.map fun z => ((RamanujanSelberg.q v ^ (-(0 : ℝ)) : ℝ) : ℂ) * z) = a := by
  simp

/-! ### `s = ±1/2` -/

example {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) {φ : Fam F n}
    (hφ : P.RecFin rec φ) :
    (∃ ψ : Fam F n, (twistRep P (1 / 2)).RecFin rec ψ ∧ ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) (1 / 2)) ∧
      ∃ ψ : Fam F n, (twistRep P (-1 / 2)).RecFin rec ψ ∧ ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) (-1 / 2) := by
  obtain ⟨ψ, h1, h2, -⟩ := exists_recFin_twistRep hA hL P (1 / 2) hφ
  obtain ⟨ψ', h1', h2', -⟩ := exists_recFin_twistRep hA hL P (-1 / 2) hφ
  exact ⟨⟨ψ, h1, h2⟩, ⟨ψ', h1', h2'⟩⟩

example (P : Rep F n) (v : Pl F) {a : Multiset ℂ} (h : P.HasSatakeParameters v a) :
    (twistRep P (1 / 2)).HasSatakeParameters v
        (a.map fun z => ((RamanujanSelberg.q v ^ (-(1 / 2 : ℝ)) : ℝ) : ℂ) * z) ∧
      (twistRep P (-1 / 2)).HasSatakeParameters v
        (a.map fun z => ((RamanujanSelberg.q v ^ (-(-1 / 2 : ℝ)) : ℝ) : ℂ) * z) :=
  ⟨hasSatakeParameters_twistRep P (1 / 2) v h, hasSatakeParameters_twistRep P (-1 / 2) v h⟩

/-! ### Degree `-1` -/

lemma nrm_deg_neg_one {x : LF} (s : ℝ) {w : x.W} (hw : LF.deg w = -1) :
    LF.nrm (s : ℂ) w = ((x.q : ℂ) ^ (s : ℂ))⁻¹ := by
  rw [LF.nrm, hw, Int.cast_neg, Int.cast_one, neg_one_mul, Complex.cpow_neg]

/-- At a geometric Frobenius the twisted Weil action is `q^{-s}` times the original one. -/
theorem WD.IsNormTwist.frob {x : LF} {V U : WD x n} {s : ℝ} (h : V.IsNormTwist U s) {Φ : x.W}
    (hΦ : LF.deg Φ = -1) :
    ∃ X : GL (Fin n) ℂ, U.ρ Φ * X.val = ((x.q : ℂ) ^ (s : ℂ))⁻¹ • (X.val * V.ρ Φ) := by
  obtain ⟨X, -, hρ⟩ := h
  refine ⟨X, ?_⟩
  rw [hρ]
  exact congrArg (· • (X.val * V.ρ Φ)) (nrm_deg_neg_one s hΦ)

/-- Determinants: `det U(w) = (q^{s deg w})^n det V(w)`. -/
theorem WD.IsNormTwist.det {x : LF} {V U : WD x n} {s : ℝ} (h : V.IsNormTwist U s) (w : x.W) :
    (U.ρ w).det = LF.nrm (s : ℂ) w ^ n * (V.ρ w).det := by
  obtain ⟨X, -, hρ⟩ := h
  have hX : X.val.det ≠ 0 := (Matrix.isUnit_iff_isUnit_det _).1 X.isUnit |>.ne_zero
  have := congrArg Matrix.det (hρ w)
  rw [Matrix.det_mul, Matrix.det_smul, Matrix.det_mul, Fintype.card_fin] at this
  apply mul_right_cancel₀ hX
  rw [this]
  ring

/-- **Degree `-1`, determinant:** `det U(Φ) = q^{-ns} det V(Φ)`. -/
theorem WD.IsNormTwist.det_frob {x : LF} {V U : WD x n} {s : ℝ} (h : V.IsNormTwist U s) {Φ : x.W}
    (hΦ : LF.deg Φ = -1) : (U.ρ Φ).det = (((x.q : ℂ) ^ (s : ℂ))⁻¹) ^ n * (V.ρ Φ).det := by
  rw [WD.IsNormTwist.det h Φ, nrm_deg_neg_one s hΦ]

/-! ### Central `i = n` -/

/-- The product of the Satake multiset (the `i = n` Hecke eigenvalue, whose square-root factor is
`1`) scales by `q^{-ns}`. -/
theorem esymm_top_twist (a : Multiset ℂ) (s : ℝ) (v : Pl F) :
    (a.map fun z => ((RamanujanSelberg.q v ^ (-s) : ℝ) : ℂ) * z).esymm a.card =
      ((RamanujanSelberg.q v ^ (-s) : ℝ) : ℂ) ^ a.card * a.esymm a.card :=
  esymm_map_mul _ a a.card

/-- The square-root factor at `i = n` is `1`. -/
example (v : Pl F) : ((√(RamanujanSelberg.q v) : ℂ)) ^ (n * (n - n)) = 1 := by simp

/-! ### Inverse transport with a nonzero denominator -/

theorem recFin_inverse_nonzero_W {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (hW : P.W ≠ ⊥) (s : ℝ)
    {φ ψ : Fam F n} (hψ : ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s) :
    (twistRep P s).W ≠ ⊥ ∧ ((twistRep P s).RecFin rec ψ ↔ P.RecFin rec φ) :=
  ⟨(twistRep_neg_nonzero_W P hW s).1, fun h => recFin_of_twistRep hA hL P s h hψ,
    fun h => recFin_twistRep_of_isNormTwist hA hL P s h hψ⟩

end PGLDecorated

end
