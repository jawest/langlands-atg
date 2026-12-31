import PGLDecorated.ArchTwist

/-!
# Regression checks for the archimedean twist

* `s = ±1/2`: `Rec` transport with the new all-place family;
* complex raw-derivative control at `s = 1/2`, `X = E_bb`: the local and global raw derivatives both
  shift by `1`, so the `Receives` defect shifts by `0`; a local exponent `s` instead of `2s` would leave
  a spurious `-1/2`;
* a real two-dimensional block with `l = (1, -1)` and equal `u` at `s = -1/2`: both inducing
  exponents shift, their difference does not;
* `s = 0`, and inverse transport with `W ≠ ⊥`.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField NumberField.InfinitePlace IsDedekindDomain Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-! ### `s = ±1/2` -/

example {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) {φ : Fam F n}
    (hφ : P.Rec rec φ) :
    (∃ ψ : Fam F n, (twistRep P (1 / 2)).Rec rec ψ ∧
        ∀ τ, ψ.inf τ = ArchimedeanLanglandsParameter.tw (1 / 2) (φ.inf τ)) ∧
      ∃ ψ : Fam F n, (twistRep P (-1 / 2)).Rec rec ψ ∧
        ∀ τ, ψ.inf τ = ArchimedeanLanglandsParameter.tw (-1 / 2) (φ.inf τ) := by
  obtain ⟨ψ, h1, -, h3⟩ := exists_rec_twistRep hA hL P (1 / 2) hφ
  obtain ⟨ψ', h1', -, h3'⟩ := exists_rec_twistRep hA hL P (-1 / 2) hφ
  exact ⟨⟨ψ, h1, h3⟩, ⟨ψ', h1', h3'⟩⟩

/-! ### Complex raw-derivative control -/

/-- **Local raw derivative, `ℂ`, `s = 1/2`, `X = E_bb`: shift `1`.** -/
theorem lie_locTwist_complex_half {f : GL (Fin n) ℂ → ℂ} (hf : SmoothAt (MonoidHom.id _) f) (b : Fin n) :
    lie (MonoidHom.id _) (single b b 1) (locTwist (1 / 2) f) =
      locTwist (1 / 2) (lie (MonoidHom.id _) (single b b 1) f + (1 : ℂ) • f) := by
  rw [lie_locTwist hf (1 / 2), Matrix.trace_single_eq_same]
  congr 2
  simp [Complex.finrank_real_complex]

/-- **Global raw derivative at the same chart: shift `1` as well**, so the defect
`A(lie_X f) - lie_{j,X}(A f)` shifts by `0`. -/
theorem raw_derivative_control (w : InfinitePlace F) (e : w.Completion ≃+* ℂ) (hec : Continuous e)
    {g : AdelicFunction F n} (hg : SmFin g) (b : Fin n) :
    lie (infinitePlaceEmbedding w e) (single b b 1) (twist (1 / 2) g) =
      twist (1 / 2) (lie (infinitePlaceEmbedding w e) (single b b 1) g + (1 : ℂ) • g) := by
  rw [lie_twist_complex_real w e hec (1 / 2) hg b]
  congr 2
  norm_num

/-- **Negative control.** With a local exponent `s` instead of `d s = 2s`, the local shift would be
`1/2` against the global `1`, leaving a spurious `-1/2` times the image. -/
theorem spurious_half : (1 : ℝ) * (1 / 2) * 1 - (Module.finrank ℝ ℂ : ℝ) * (1 / 2) * 1 = -1 / 2 := by
  rw [Complex.finrank_real_complex]; norm_num

/-! ### A real two-dimensional block -/

/-- `l = (1, -1)`, equal `u`, `s = -1/2`: both inducing exponents `u + l/2` shift by `s`; their
difference (the rotation cut) is unchanged. The signs `e` and `l` are reused verbatim by
`isRealParameterOf_twist`, so the parity test is the original one. -/
theorem real_block_shift (u : ℂ) :
    ((u + ((-1 / 2 : ℝ) : ℂ)) + ((1 : ℤ) : ℂ) / 2) - ((u + ((-1 / 2 : ℝ) : ℂ)) + ((-1 : ℤ) : ℂ) / 2) =
      (u + ((1 : ℤ) : ℂ) / 2) - (u + ((-1 : ℤ) : ℂ) / 2) := by
  ring

/-! ### `s = 0` and inverse transport with `W ≠ ⊥` -/

theorem recAt_twistRep_zero (P : Rep F n) (τ : F →+* ℂ)
    (a : Representation ℂ (ArchimedeanLanglandsParameter.W τ) (Fin n → ℂ)) :
    (twistRep P 0).RecAt τ (ArchimedeanLanglandsParameter.tw 0 a) ↔ P.RecAt τ a := by
  rw [twistRep_zero, tw_zero]

theorem rec_inverse_nonzero_W {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (hW : P.W ≠ ⊥) (s : ℝ)
    {φ ψ : Fam F n} (hfin : ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s)
    (hinf : ∀ τ, ψ.inf τ = ArchimedeanLanglandsParameter.tw s (φ.inf τ)) :
    (twistRep P s).W ≠ ⊥ ∧ ((twistRep P s).Rec rec ψ ↔ P.Rec rec φ) :=
  ⟨(twistRep_neg_nonzero_W P hW s).1, (rec_twistRep_iff hA hL P s hfin hinf).symm⟩

end PGLDecorated

end
