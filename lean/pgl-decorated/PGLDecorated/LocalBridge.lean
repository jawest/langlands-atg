import Reciprocity.RegularWeight.PadicGroups.LocalLanglands.Statement

/-!
# Local bridge: central character ↔ determinant of the Langlands parameter

Dossier reference: `PGL-FULL-CLOSURE.md`, Lemma 3.3 (finite places) and the local half of
Lemma 3.4. It is also the finite-place determinant normalization used in (D-i)/(D-ii).

Everything here is stated for the pinned upstream types
`LocalCorrespondence.{LF, WD, Irr, Rec, IsArt, IsLocalLanglandsCorrespondence}`
(`Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean` at gln `9924a35`).

The only pinned input used is the field `cc` of `IsLocalLanglandsCorrespondence`
(`det ∘ rec = ω ∘ a`), together with two fields of `IsArt` for the converse directions:
surjectivity of the Artin map, and its normalization `‖a w‖ = q^{deg w}`.
No published theorem is used.
-/

namespace PGLDecorated

open LocalCorrespondence LocalCorrespondence.LF

variable {x : LF} {n : ℕ}

/-- The WD representation takes values in `SL_n`: the pinned `WD` analogue of `SLParam`. -/
def WDSL (V : WD x n) : Prop := ∀ w, (V.ρ w).det = 1

/-- `det V = nrm k`, i.e. `det V = |·|^k ∘ Art` (geometric normalization, `nrm s w = q^{deg w · s}`).
For `k = k_n = n(n-1)/2` this is the finite-place form of `det ρ = ε^{k_n}`. -/
def WDDetNrm (V : WD x n) (k : ℤ) : Prop := ∀ w, (V.ρ w).det = nrm (k : ℂ) w

/-- The determinant of a WD representation is an isomorphism invariant. -/
lemma WD.det_eq_of_iso {V U : WD x n} (h : V.Iso U) (w : x.W) : (U.ρ w).det = (V.ρ w).det := by
  obtain ⟨X, -, hX⟩ := h
  have h1 := congrArg Matrix.det (hX w)
  rw [Matrix.det_mul, Matrix.det_mul] at h1
  have hX0 : X.val.det ≠ 0 := (Matrix.isUnit_iff_isUnit_det _).1 X.isUnit |>.ne_zero
  rw [mul_comm (X.val.det)] at h1
  exact mul_right_cancel₀ hX0 h1

lemma WDSL.of_iso {V U : WD x n} (h : V.Iso U) (hV : WDSL V) : WDSL U := fun w => by
  rw [WD.det_eq_of_iso h, hV]

lemma WDDetNrm.of_iso {V U : WD x n} (h : V.Iso U) {k : ℤ} (hV : WDDetNrm V k) : WDDetNrm U k :=
  fun w => by rw [WD.det_eq_of_iso h, hV]

variable {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {r : Rec}

/-- `det rec(σ) = ω ∘ a` for a central character `ω` of `σ`: the pinned field `cc`. -/
theorem det_rec_eq (hL : IsLocalLanglandsCorrespondence a ε r) (σ : Irr x n) (ω : x.Kˣ →* ℂˣ)
    (hω : σ.IsCentralCharacter ω) (w : x.W) : ((r x n σ).ρ w).det = ω (a x w) :=
  hL.cc x n σ ω hω w

/-- **Lemma 3.3 (finite places).** If `σ` has central character `ω`, then `rec σ` is
`SL_n`-valued iff `ω` is trivial. -/
theorem rec_WDSL_iff (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε r) (σ : Irr x n)
    (ω : x.Kˣ →* ℂˣ) (hω : σ.IsCentralCharacter ω) : WDSL (r x n σ) ↔ ω = 1 := by
  constructor
  · intro h
    ext z
    obtain ⟨w, rfl⟩ := (hA x).1 z
    have := h w
    rw [det_rec_eq hL σ ω hω w] at this
    simpa using this
  · rintro rfl w
    rw [det_rec_eq hL σ 1 hω w]; simp

/-- The value of `nrm k` at `w` is `‖a w‖^k`, by the normalization `‖a w‖ = q^{deg w}` in `IsArt`. -/
lemma nrm_eq_norm_art (hA : IsArt a) (k : ℤ) (w : x.W) :
    nrm (k : ℂ) w = (((‖(a x w : x.K)‖ : ℝ) : ℂ)) ^ k := by
  rw [(hA x).2.1 w, nrm]
  have : ((deg w : ℂ) * (k : ℂ)) = ((deg w * k : ℤ) : ℂ) := by push_cast; ring
  rw [this, Complex.cpow_intCast]
  push_cast
  rw [zpow_mul]

/-- **Twisted Lemma 3.3.** For `k : ℤ`, `det rec σ = nrm k` iff the central character is
`|·|^k`. With `k = k_n` this is the finite-place C-normalization of (D-i)/(D-ii). -/
theorem rec_WDDetNrm_iff (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε r) (σ : Irr x n)
    (ω : x.Kˣ →* ℂˣ) (hω : σ.IsCentralCharacter ω) (k : ℤ) :
    WDDetNrm (r x n σ) k ↔ ∀ z : x.Kˣ, (ω z : ℂ) = (((‖(z : x.K)‖ : ℝ) : ℂ)) ^ k := by
  constructor
  · intro h z
    obtain ⟨w, rfl⟩ := (hA x).1 z
    rw [← det_rec_eq hL σ ω hω w, h w, nrm_eq_norm_art hA k w]
  · intro h w
    rw [det_rec_eq hL σ ω hω w, h, nrm_eq_norm_art hA k w]

/-- The finite-place form of `det ρ = ε^{k}`: for geometric Frobenius `Φ` (`deg Φ = -1`),
`det V(Φ) = q^{-k}`. -/
lemma WDDetNrm.det_frob {V : WD x n} {k : ℤ} (h : WDDetNrm V k) (Φ : x.W) (hΦ : deg Φ = -1) :
    (V.ρ Φ).det = ((x.q : ℂ) ^ k)⁻¹ := by
  rw [h Φ, nrm, hΦ]
  have : (((-1 : ℤ) : ℂ) * (k : ℂ)) = ((-k : ℤ) : ℂ) := by push_cast; ring
  rw [this, Complex.cpow_intCast, zpow_neg]

/-- A WD representation has full inertia invariants iff inertia acts trivially. -/
lemma WD.inv_eq_top_iff (V : WD x n) : V.inv = ⊤ ↔ ∀ w : x.W, LF.deg w = 0 → V.ρ w = 1 := by
  constructor
  · intro h w hw
    have hmem : ∀ y : Fin n → ℂ, y ∈ V.inv := fun y => h ▸ Submodule.mem_top
    have hker : ∀ y : Fin n → ℂ, Matrix.mulVec (V.ρ w - 1) y = 0 := fun y => by
      have := hmem y
      simp only [WD.inv, Submodule.mem_iInf] at this
      exact LinearMap.mem_ker.1 (this w hw)
    have h0 : V.ρ w - 1 = 0 := by
      ext i j
      have := congrFun (hker (Pi.single j 1)) i
      simpa [Matrix.mulVec_single_one] using this
    exact sub_eq_zero.1 h0
  · intro h
    refine eq_top_iff.2 fun y _ => ?_
    simp only [WD.inv, Submodule.mem_iInf]
    intro w hw
    simp [h w hw]

end PGLDecorated
