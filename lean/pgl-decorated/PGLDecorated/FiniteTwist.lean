import PGLDecorated.TwistRep

/-!
# The real twist at finite places: local components and `RecFin`

Reference: `research/reductive-reciprocity/PGL-FINITE-SECTION-HECKE.md` §3 (branch
`review/dot-pgl-central-bridge`, `e400d6a`), read without merging; and §5 of
`PGL-PINNED-CENTRAL-BRIDGE.md`.

For real `s`, `T_s f(g) = |det g|_𝔸^s f(g)` (`twistRep`, `TwistRep.lean`). Here:
* **Local twist** (`Irr.normTwist`). On the **same** space, `π_s(g) = ‖det g‖^s π(g)`.
  - smoothness: the stabilizer contains the old one intersected with the open set where the
    determinant and its inverse are integral, on which `‖det g‖ = 1`;
  - irreducibility: the invariant subspaces of `π_s` and `π` are identical (`subrepTwist`);
  - `IsDetCharacterTwist σ ‖·‖^s σ_s` with the identity map.
* **`Loc` transport** (`loc_twistRep`). Postcompose the witness with `twistL s`. The finite-place
  inclusion factor is `D_s(ι_v g) = ‖det g‖_v^s` (`twistFactor_fpe`); the nonzero class modulo `W`
  stays nonzero by injectivity of `T_s`. `W` is arbitrary.
* **Parameters** (`WD.Intw`, `WD.IsNormTwist`). `U` is the norm twist of `V` when an invertible `X`
  satisfies `U.N X = X V.N` and `U.ρ(w) X = q^{s deg w} X V.ρ(w)`: monodromy preserved, Weil action
  multiplied by `nrm s w`. `IsArt` gives `‖a(w)‖^s = q^{s deg w}`, and LLC `tw` gives such an `X`
  from `rec σ` to `rec σ_s`. With `Y : rec σ ≅ φ_v` and `Z : φ_v ⤳ ψ_v`, the isomorphism
  `rec σ_s ≅ ψ_v` is `Z Y X⁻¹`.
* **`RecFin`** (`recFin_twistRep_of_isNormTwist`, `recFin_of_twistRep`, `exists_recFin_twistRep`).
  No claim at infinity; ramification and nonzero monodromy are allowed.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence LocalCorrespondence.LF
open scoped Topology

/-! ### Twisting a representation by a character -/

section repr

variable {G V : Type} [Group G] [AddCommGroup V] [Module ℂ V]

/-- `g ↦ χ(g) π(g)`. -/
def twistRepr (π : Representation ℂ G V) (χ : G →* ℂˣ) : Representation ℂ G V where
  toFun g := ((χ g : ℂˣ) : ℂ) • π g
  map_one' := by rw [map_one, map_one, Units.val_one, one_smul]
  map_mul' g h := by
    refine LinearMap.ext fun v => ?_
    simp only [map_mul, Units.val_mul, LinearMap.smul_apply, Module.End.mul_apply, map_smul, smul_smul]
    rw [mul_comm]

lemma twistRepr_apply (π : Representation ℂ G V) (χ : G →* ℂˣ) (g : G) (v : V) :
    twistRepr π χ g v = ((χ g : ℂˣ) : ℂ) • π g v := rfl

/-- **Identical invariant subspaces.** -/
def subrepTwist (π : Representation ℂ G V) (χ : G →* ℂˣ) :
    Subrepresentation π ≃o Subrepresentation (twistRepr π χ) where
  toFun S := ⟨S.toSubmodule, fun g v hv => by
    rw [twistRepr_apply]; exact S.toSubmodule.smul_mem _ (S.apply_mem_toSubmodule g hv)⟩
  invFun S := ⟨S.toSubmodule, fun g v hv => by
    have h := S.apply_mem_toSubmodule g hv
    rw [twistRepr_apply] at h
    have := S.toSubmodule.smul_mem (((χ g)⁻¹ : ℂˣ) : ℂ) h
    rwa [smul_smul, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_smul] at this⟩
  left_inv S := rfl
  right_inv S := rfl
  map_rel_iff' := Iff.rfl

lemma isIrreducible_twistRepr {π : Representation ℂ G V} (χ : G →* ℂˣ) (h : π.IsIrreducible) :
    (twistRepr π χ).IsIrreducible :=
  (OrderIso.isSimpleOrder_iff (subrepTwist π χ)).1 h

/-- The stabilizer of `v` under `twistRepr π χ`, as a subgroup. -/
def twistStab (π : Representation ℂ G V) (χ : G →* ℂˣ) (v : V) : Subgroup G where
  carrier := {g | twistRepr π χ g v = v}
  mul_mem' := fun {a b} ha hb => by
    simp only [Set.mem_ofPred_eq] at *
    rw [map_mul, Module.End.mul_apply, hb, ha]
  one_mem' := by simp only [Set.mem_ofPred_eq, map_one, Module.End.one_apply]
  inv_mem' := fun {a} ha => by
    simp only [Set.mem_ofPred_eq] at *
    calc twistRepr π χ a⁻¹ v = twistRepr π χ a⁻¹ (twistRepr π χ a v) := by rw [ha]
    _ = v := by rw [← Module.End.mul_apply, ← map_mul, inv_mul_cancel, map_one, Module.End.one_apply]

/-- **Smoothness of the twist.** If `π` is smooth at `v` and `χ = 1` on an open neighbourhood of
`1`, the twisted stabilizer is open. -/
lemma isOpen_twistStab [TopologicalSpace G] [IsTopologicalGroup G] (π : Representation ℂ G V)
    (χ : G →* ℂˣ) (v : V) (hπ : IsOpen {g | π g v = v}) {U : Set G} (hU : IsOpen U) (h1 : (1 : G) ∈ U)
    (hχ : ∀ g ∈ U, χ g = 1) : IsOpen {g | twistRepr π χ g v = v} := by
  have hsub : {g | π g v = v} ∩ U ⊆ (twistStab π χ v : Set G) := by
    rintro g ⟨hg, hgU⟩
    show twistRepr π χ g v = v
    rw [twistRepr_apply, hχ g hgU, Units.val_one, one_smul]
    exact hg
  have hmem : (1 : G) ∈ {g | π g v = v} := by
    show π 1 v = v; rw [map_one, Module.End.one_apply]
  exact (twistStab π χ v).isOpen_of_mem_nhds
    (Filter.mem_of_superset ((hπ.inter hU).mem_nhds ⟨hmem, h1⟩) hsub)

end repr

/-! ### The local norm character and the norm-one open set -/

section localnorm

/-- The character `z ↦ ‖z‖^s` of `F_v^×`, `s` real. -/
def normRpowChar (x : LF) (s : ℝ) : x.Kˣ →* ℂˣ :=
  MonoidHom.toHomUnits
    { toFun := fun z => ((‖(z : x.K)‖ ^ s : ℝ) : ℂ)
      map_one' := by simp
      map_mul' := fun z w => by
        rw [Units.val_mul, norm_mul, Real.mul_rpow (norm_nonneg _) (norm_nonneg _), Complex.ofReal_mul] }

lemma normRpowChar_apply (x : LF) (s : ℝ) (z : x.Kˣ) :
    ((normRpowChar x s z : ℂˣ) : ℂ) = ((‖(z : x.K)‖ ^ s : ℝ) : ℂ) := rfl

lemma continuous_normRpowChar (x : LF) (s : ℝ) : Continuous (normRpowChar x s) := by
  have hc : ∀ f : x.Kˣ → x.K, Continuous f → (∀ z, f z ≠ 0) →
      Continuous fun z => ((‖f z‖ ^ s : ℝ) : ℂ) := fun f hf h0 =>
    Complex.continuous_ofReal.comp (hf.norm.rpow_const fun z => Or.inl (norm_ne_zero_iff.2 (h0 z)))
  rw [Units.continuous_iff]
  constructor
  · exact hc _ Units.continuous_val fun z => z.ne_zero
  · have e : (fun z : x.Kˣ => (((normRpowChar x s z)⁻¹ : ℂˣ) : ℂ)) =
        fun z => ((‖((z⁻¹ : x.Kˣ) : x.K)‖ ^ s : ℝ) : ℂ) := by
      funext z; rw [← map_inv]; rfl
    rw [e]
    exact hc _ Units.continuous_coe_inv fun z => (z⁻¹).ne_zero

/-- `g` with `det g` and `det g⁻¹` integral. -/
def intDetLoc (x : LF) (n : ℕ) : Set (x.G n) :=
  {g | (g : Matrix (Fin n) (Fin n) x.K).det ∈ x.v.adicCompletionIntegers x.F ∧
    ((g⁻¹ : x.G n) : Matrix (Fin n) (Fin n) x.K).det ∈ x.v.adicCompletionIntegers x.F}

lemma isOpen_intDetLoc (x : LF) {n : ℕ} : IsOpen (intDetLoc x n) :=
  ((Valued.isOpen_valuationSubring _).preimage (Continuous.matrix_det Units.continuous_val)).inter
    ((Valued.isOpen_valuationSubring _).preimage (Continuous.matrix_det Units.continuous_coe_inv))

lemma one_mem_intDetLoc (x : LF) {n : ℕ} : (1 : x.G n) ∈ intDetLoc x n := by
  refine ⟨?_, ?_⟩
  · rw [Units.val_one, Matrix.det_one]; exact (x.v.adicCompletionIntegers x.F).one_mem
  · rw [inv_one, Units.val_one, Matrix.det_one]; exact (x.v.adicCompletionIntegers x.F).one_mem

lemma norm_eq_one_of_mem_mem {x : LF} {a b : x.K} (ha : a ∈ x.v.adicCompletionIntegers x.F)
    (hb : b ∈ x.v.adicCompletionIntegers x.F) (hab : a * b = 1) : ‖a‖ = 1 := by
  have h1 : ‖a‖ ≤ 1 := Valued.toNormedField.norm_le_one_iff.2 ha
  have h2 : ‖b‖ ≤ 1 := Valued.toNormedField.norm_le_one_iff.2 hb
  have h3 : ‖a‖ * ‖b‖ = 1 := by rw [← norm_mul, hab, norm_one]
  nlinarith [norm_nonneg a, norm_nonneg b]

lemma norm_det_of_mem_intDetLoc {x : LF} {n : ℕ} {g : x.G n} (hg : g ∈ intDetLoc x n) :
    ‖(g : Matrix (Fin n) (Fin n) x.K).det‖ = 1 := by
  refine norm_eq_one_of_mem_mem hg.1 hg.2 ?_
  rw [← Matrix.det_mul, ← Units.val_mul, mul_inv_cancel, Units.val_one, Matrix.det_one]

end localnorm

end PGLDecorated

namespace LocalCorrespondence.Irr

open PGLDecorated

variable {x : LF} {n : ℕ}

/-- **The local norm twist** of a pinned `Irr`, on the same space: `π_s(g) = ‖det g‖^s π(g)`. -/
abbrev normTwist (σ : Irr x n) (s : ℝ) : Irr x n where
  V := σ.V
  addCommGroup₂ := σ.addCommGroup₂
  mod := σ.mod
  π := twistRepr σ.π ((normRpowChar x s).comp Matrix.GeneralLinearGroup.det)
  smooth a := isOpen_twistStab σ.π _ a (σ.smooth a) (isOpen_intDetLoc x) (one_mem_intDetLoc x)
    fun g hg => Units.ext (by
      rw [MonoidHom.comp_apply, normRpowChar_apply, Matrix.GeneralLinearGroup.val_det_apply,
        norm_det_of_mem_intDetLoc hg, Real.one_rpow, Complex.ofReal_one, Units.val_one])
  irr := isIrreducible_twistRepr _ σ.irr

lemma normTwist_π_apply (σ : Irr x n) (s : ℝ) (g : x.G n) (a : σ.V) :
    (σ.normTwist s).π g a =
      (((‖(g : Matrix (Fin n) (Fin n) x.K).det‖ ^ s : ℝ) : ℂ)) • σ.π g a := by
  show twistRepr σ.π _ g a = _
  rw [twistRepr_apply, MonoidHom.comp_apply, normRpowChar_apply, Matrix.GeneralLinearGroup.val_det_apply]

/-- **`IsDetCharacterTwist`** with the identity on the common space. -/
theorem isDetCharacterTwist_normTwist (σ : Irr x n) (s : ℝ) :
    σ.IsDetCharacterTwist (normRpowChar x s) (σ.normTwist s) :=
  ⟨LinearEquiv.refl ℂ σ.V, fun _ _ => rfl⟩

end LocalCorrespondence.Irr

namespace PGLDecorated

open NumberField IsDedekindDomain Filter Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence LocalCorrespondence.LF

/-! ### The norm character on the Weil group -/

section nrm

lemma nrm_ne_zero {x : LF} (s : ℂ) (w : x.W) : LF.nrm s w ≠ 0 := by
  have hq : (x.q : ℂ) ≠ 0 := by
    rw [Nat.cast_ne_zero, LF.q, Ne, Ideal.absNorm_eq_zero_iff]
    exact x.v.ne_bot
  simp only [LF.nrm]
  exact Complex.cpow_ne_zero_iff.2 (Or.inl hq)

lemma nrm_neg {x : LF} (s : ℂ) (w : x.W) : LF.nrm (-s) w = (LF.nrm s w)⁻¹ := by
  simp only [LF.nrm, mul_neg, Complex.cpow_neg]

lemma nrm_zero {x : LF} (w : x.W) : LF.nrm (0 : ℂ) w = 1 := by
  simp [LF.nrm]

end nrm

end PGLDecorated

namespace LocalCorrespondence.WD

open LocalCorrespondence.LF

/-! ### Intertwiners up to a scalar function of the Weil group -/

section intw

variable {x : LF} {n : ℕ}

/-- `X : V → U` intertwines monodromy, and the Weil actions up to the scalar `c w`. -/
def Intw (c : x.W → ℂ) (V U : WD x n) : Prop :=
  ∃ X : GL (Fin n) ℂ, U.N * X.val = X.val * V.N ∧ ∀ w, U.ρ w * X.val = c w • (X.val * V.ρ w)

/-- **The norm twist, up to WD isomorphism**: same monodromy, Weil action times `q^{s deg w}`. -/
def IsNormTwist (V U : WD x n) (s : ℝ) : Prop := Intw (fun w => LF.nrm (s : ℂ) w) V U

lemma iso_iff_intw {V U : WD x n} : V.Iso U ↔ Intw (fun _ => 1) V U := by
  simp only [WD.Iso, Intw, one_smul]

lemma Intw.congr {c d : x.W → ℂ} {V U : WD x n} (h : Intw c V U) (hcd : ∀ w, c w = d w) :
    Intw d V U := by
  obtain ⟨X, hN, hρ⟩ := h
  exact ⟨X, hN, fun w => by rw [hρ, hcd]⟩

lemma Intw.trans {c d : x.W → ℂ} {V U U' : WD x n} (h₁ : Intw c V U) (h₂ : Intw d U U') :
    Intw (fun w => d w * c w) V U' := by
  obtain ⟨X, hXN, hXρ⟩ := h₁
  obtain ⟨Y, hYN, hYρ⟩ := h₂
  refine ⟨Y * X, ?_, fun w => ?_⟩
  · rw [Units.val_mul, ← Matrix.mul_assoc, hYN, Matrix.mul_assoc, hXN, ← Matrix.mul_assoc]
  · rw [Units.val_mul, ← Matrix.mul_assoc, hYρ, Matrix.smul_mul, Matrix.mul_assoc, hXρ, Matrix.mul_smul,
      smul_smul, ← Matrix.mul_assoc]

lemma Intw.symm {c : x.W → ℂ} {V U : WD x n} (h : Intw c V U) (hc : ∀ w, c w ≠ 0) :
    Intw (fun w => (c w)⁻¹) U V := by
  obtain ⟨X, hXN, hXρ⟩ := h
  have hl : (X⁻¹ : GL (Fin n) ℂ).val * X.val = 1 := by rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
  have hr : X.val * (X⁻¹ : GL (Fin n) ℂ).val = 1 := by rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  refine ⟨X⁻¹, ?_, fun w => ?_⟩
  · calc V.N * (X⁻¹ : GL (Fin n) ℂ).val
        = (X⁻¹ : GL (Fin n) ℂ).val * (X.val * V.N) * (X⁻¹ : GL (Fin n) ℂ).val := by
          simp only [← Matrix.mul_assoc, hl, Matrix.one_mul]
      _ = (X⁻¹ : GL (Fin n) ℂ).val * (U.N * X.val) * (X⁻¹ : GL (Fin n) ℂ).val := by rw [hXN]
      _ = (X⁻¹ : GL (Fin n) ℂ).val * U.N := by
          simp only [Matrix.mul_assoc, hr, Matrix.mul_one]
  · have key : (X⁻¹ : GL (Fin n) ℂ).val * U.ρ w = c w • (V.ρ w * (X⁻¹ : GL (Fin n) ℂ).val) := by
      calc (X⁻¹ : GL (Fin n) ℂ).val * U.ρ w
          = (X⁻¹ : GL (Fin n) ℂ).val * (U.ρ w * X.val) * (X⁻¹ : GL (Fin n) ℂ).val := by
            simp only [Matrix.mul_assoc, hr, Matrix.mul_one]
        _ = (X⁻¹ : GL (Fin n) ℂ).val * (c w • (X.val * V.ρ w)) * (X⁻¹ : GL (Fin n) ℂ).val := by rw [hXρ]
        _ = c w • (V.ρ w * (X⁻¹ : GL (Fin n) ℂ).val) := by
            simp only [Matrix.mul_smul, Matrix.smul_mul, ← Matrix.mul_assoc, hl, Matrix.one_mul]
    rw [key, smul_smul, inv_mul_cancel₀ (hc w), one_smul]

/-- `s = 0`: every `V` is its own norm twist. -/
lemma isNormTwist_zero (V : WD x n) : V.IsNormTwist V 0 :=
  ⟨1, by simp, fun w => by
    show V.ρ w * (1 : GL (Fin n) ℂ).val = LF.nrm ((0 : ℝ) : ℂ) w • ((1 : GL (Fin n) ℂ).val * V.ρ w)
    rw [Complex.ofReal_zero, PGLDecorated.nrm_zero, one_smul, Units.val_one, Matrix.mul_one, Matrix.one_mul]⟩

/-- **Inverse:** a norm twist by `s` is undone by `-s`. -/
lemma IsNormTwist.symm {V U : WD x n} {s : ℝ} (h : V.IsNormTwist U s) : U.IsNormTwist V (-s) :=
  (Intw.symm h fun w => PGLDecorated.nrm_ne_zero _ w).congr fun w => by rw [Complex.ofReal_neg, PGLDecorated.nrm_neg]

/-- **Independence up to isomorphism.** Two norm twists of `V` by the same `s` are isomorphic. -/
lemma IsNormTwist.unique {V U U' : WD x n} {s : ℝ} (h : V.IsNormTwist U s) (h' : V.IsNormTwist U' s) :
    U.Iso U' :=
  iso_iff_intw.2 ((Intw.trans (Intw.symm h fun w => PGLDecorated.nrm_ne_zero _ w) h').congr
    fun w => mul_inv_cancel₀ (PGLDecorated.nrm_ne_zero _ w))

/-- A norm twist of an isomorphic source is a norm twist. -/
lemma IsNormTwist.of_iso {V V' U : WD x n} {s : ℝ} (hV : V'.Iso V) (h : V.IsNormTwist U s) :
    V'.IsNormTwist U s :=
  (Intw.trans (iso_iff_intw.1 hV) h).congr fun _ => mul_one _

/-- An isomorphic target of a norm twist is a norm twist. -/
lemma IsNormTwist.iso_right {V U U' : WD x n} {s : ℝ} (h : V.IsNormTwist U s) (hU : U.Iso U') :
    V.IsNormTwist U' s :=
  (Intw.trans h (iso_iff_intw.1 hU)).congr fun _ => one_mul _

end intw

end LocalCorrespondence.WD


namespace PGLDecorated

open NumberField IsDedekindDomain Filter Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence LocalCorrespondence.LF

/-! ### The finite-place inclusion factor and `Loc` -/

section global

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

variable (F) in
/-- Evaluation `𝔸_F → F_v` at a finite place. -/
def finEval (v : Pl F) : Ad F →+* v.adicCompletion F where
  toFun z := z.2 v
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

/-- **The finite-place inclusion factor:** `|det ι_v(g)|_𝔸 = ‖det g‖_v`. -/
lemma detAbs_fpe (v : Pl F) (g : GL (Fin n) (v.adicCompletion F)) :
    detAbs (finitePlaceEmbedding v g) = ‖(g : Matrix (Fin n) (Fin n) (v.adicCompletion F)).det‖ := by
  have h1 : ((finitePlaceEmbedding v g : G F n) : Matrix (Fin n) (Fin n) (Ad F)).det.1 = 1 := by
    rw [finitePlaceEmbedding_eq]
    exact det_emb_of_comp_zero (placeIncl F v) (RingHom.fst (InfiniteAdeleRing F) (FiniteAdeleRingOf F))
      (fun _ => rfl) g
  have hv : finEval F v ((finitePlaceEmbedding v g : G F n) : Matrix (Fin n) (Fin n) (Ad F)).det =
      (g : Matrix (Fin n) (Fin n) (v.adicCompletion F)).det := by
    rw [finitePlaceEmbedding_eq]
    exact det_emb_of_comp (placeIncl F v) (finEval F v) (RingHom.id _)
      (fun x => by
        show RestrictedProduct.single (fun w : Pl F => w.adicCompletionIntegers F) v x v = x
        exact RestrictedProduct.single_eq_same _ _ _) g
  have hne : ∀ v', v' ≠ v → finEval F v' ((finitePlaceEmbedding v g : G F n) :
      Matrix (Fin n) (Fin n) (Ad F)).det = 1 := fun v' hv' => by
    rw [finitePlaceEmbedding_eq]
    exact det_emb_of_comp_zero (placeIncl F v) (finEval F v')
      (fun x => by
        show RestrictedProduct.single (fun w : Pl F => w.adicCompletionIntegers F) v x v' = 0
        exact RestrictedProduct.single_eq_of_ne _ _ hv') g
  rw [detAbs, Matrix.GeneralLinearGroup.val_det_apply, adelicAbs_eq_mul, h1]
  have h3 : (∏ w : InfinitePlace F, ‖(1 : InfiniteAdeleRing F) w‖ ^ w.mult) = 1 :=
    Finset.prod_eq_one fun w _ => by
      rw [show (1 : InfiniteAdeleRing F) w = 1 from rfl, norm_one, one_pow]
  rw [h3, one_mul, finprod_eq_single _ v]
  · exact congrArg norm hv
  · intro v' hv'
    exact (congrArg norm (hne v' hv')).trans norm_one

lemma twistFactor_fpe (s : ℝ) (v : Pl F) (g : GL (Fin n) (v.adicCompletion F)) :
    twistFactor s (finitePlaceEmbedding v g) = ‖(g : Matrix (Fin n) (Fin n) (v.adicCompletion F)).det‖ ^ s := by
  rw [twistFactor, detAbs_fpe]

/-- **`Loc` transport.** Postcompose the witness with `T_s`. The nonzero class modulo `W` stays
nonzero, and the finite-place factor `‖det g‖^s` matches the local twist. `W` is arbitrary. -/
theorem loc_twistRep (P : Rep F n) (s : ℝ) (v : Pl F) (σ : Irr (lf v) n) (hσ : P.Loc v σ.π) :
    (twistRep P s).Loc v (σ.normTwist s).π := by
  obtain ⟨T, ⟨y₀, hy₀⟩, hT⟩ := hσ
  refine ⟨(twistL s).comp T, ⟨y₀, ?_⟩, fun y => ⟨⟨T y, (hT y).1, rfl⟩, fun g => ?_⟩⟩
  · rintro ⟨w, hw, hwe⟩
    exact hy₀ (twistL_injective s hwe ▸ hw)
  · set c : ℂ := ((‖(g : Matrix (Fin n) (Fin n) (v.adicCompletion F)).det‖ ^ s : ℝ) : ℂ)
    refine ⟨c • (T (σ.π g y) - rt (finitePlaceEmbedding v g) (T y)), P.W.smul_mem _ ((hT y).2 g), ?_⟩
    have hπ : (σ.normTwist s).π g y = c • σ.π g y := Irr.normTwist_π_apply σ s g y
    show twist s (c • (T (σ.π g y) - rt (finitePlaceEmbedding v g) (T y))) =
      twist s (T ((σ.normTwist s).π g y)) - rt (finitePlaceEmbedding v g) (twist s (T y))
    rw [hπ, map_smul, rt_twist, twistFactor_fpe]
    funext h
    simp only [twist_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, c]
    ring

/-! ### Local parameters: `IsArt` and LLC `tw` -/

/-- **The `IsArt` norm equation:** `‖a(w)‖^s = q^{s deg w}`. -/
lemma normRpowChar_art {a : ArtinMapFamily} (hA : IsArt a) (x : LF) (s : ℝ) (w : x.W) :
    ((normRpowChar x s (a x w) : ℂˣ) : ℂ) = LF.nrm (s : ℂ) w := by
  rw [normRpowChar_apply, (hA x).2.1 w, LF.nrm, ← Real.rpow_intCast, ← Real.rpow_mul (Nat.cast_nonneg _),
    Complex.ofReal_cpow (Nat.cast_nonneg _)]
  push_cast
  rfl

/-- **LLC `tw`:** `rec(σ_s)` is the norm twist of `rec(σ)`, with monodromy preserved. -/
theorem isNormTwist_rec {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec} (hA : IsArt a)
    (hL : IsLocalLanglandsCorrespondence a ε rec) {x : LF} (σ : Irr x n) (s : ℝ) :
    (rec x n σ).IsNormTwist (rec x n (σ.normTwist s)) s := by
  obtain ⟨X, hXN, hXρ⟩ := hL.tw x n σ (σ.normTwist s) (normRpowChar x s) (continuous_normRpowChar x s)
    (σ.isDetCharacterTwist_normTwist s)
  exact ⟨X, hXN, fun w => by rw [hXρ, normRpowChar_art hA]⟩

/-! ### `RecFin` -/

/-- **Main implication, for a supplied family.** If `P.RecFin rec φ` and each `ψ.fin v` is the norm
twist of `φ.fin v` (explicit intertwining data), then `(T_s P).RecFin rec ψ`. At each place the
isomorphism `rec(σ_s) ≅ ψ_v` is `Z Y X⁻¹`, where `X` comes from `tw`, `Y : rec σ ≅ φ_v`, and
`Z : φ_v ⤳ ψ_v`. -/
theorem recFin_twistRep_of_isNormTwist {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (s : ℝ) {φ ψ : Fam F n}
    (hφ : P.RecFin rec φ) (hψ : ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s) :
    (twistRep P s).RecFin rec ψ := fun v => by
  obtain ⟨σ, hσ, hY⟩ := hφ v
  refine ⟨σ.normTwist s, loc_twistRep P s v σ hσ, ?_⟩
  have h2 := (isNormTwist_rec hA hL σ s).symm.iso_right hY
  exact WD.iso_iff_intw.2 ((WD.Intw.trans h2 (hψ v)).congr fun w => by
    rw [Complex.ofReal_neg, nrm_neg, mul_inv_cancel₀ (nrm_ne_zero _ w)])

/-- **Reverse, via `-s`.** -/
theorem recFin_of_twistRep {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (s : ℝ) {φ ψ : Fam F n}
    (h : (twistRep P s).RecFin rec ψ) (hψ : ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s) :
    P.RecFin rec φ := by
  have := recFin_twistRep_of_isNormTwist hA hL (twistRep P s) (-s) h fun v => (hψ v).symm
  rwa [twistRep_neg] at this

/-- **The twisted family.** At each finite place, `rec` of the norm twist of the chosen local
component; at infinity the original parameters, about which nothing is claimed. -/
def twistFam (rec : Rec) {P : Rep F n} {φ : Fam F n} (hφ : P.RecFin rec φ) (s : ℝ) : Fam F n where
  fin v := rec _ _ ((hφ v).choose.normTwist s)
  inf := φ.inf

theorem twistFam_isNormTwist {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) {P : Rep F n} {φ : Fam F n}
    (hφ : P.RecFin rec φ) (s : ℝ) (v : Pl F) :
    (φ.fin v).IsNormTwist ((twistFam rec hφ s).fin v) s :=
  (isNormTwist_rec hA hL _ s).of_iso (WD.iso_symm (hφ v).choose_spec.2)

/-- **Existence.** `P.RecFin rec φ ⇒` there is `ψ`, a norm twist of `φ` at every finite place, with
`(T_s P).RecFin rec ψ`. -/
theorem exists_recFin_twistRep {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (s : ℝ) {φ : Fam F n}
    (hφ : P.RecFin rec φ) :
    ∃ ψ : Fam F n, (twistRep P s).RecFin rec ψ ∧ (∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s) ∧ ψ.inf = φ.inf :=
  ⟨twistFam rec hφ s, recFin_twistRep_of_isNormTwist hA hL P s hφ (twistFam_isNormTwist hA hL hφ s),
    twistFam_isNormTwist hA hL hφ s, rfl⟩

/-- **Independence up to isomorphism.** Any family whose finite parts are norm twists of `φ` agrees
with `twistFam` at every finite place up to WD isomorphism; in particular the choice of local
witnesses does not matter. -/
theorem twistFam_iso {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) {P : Rep F n} {φ ψ : Fam F n}
    (hφ : P.RecFin rec φ) (s : ℝ) (hψ : ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s) (v : Pl F) :
    ((twistFam rec hφ s).fin v).Iso (ψ.fin v) :=
  (twistFam_isNormTwist hA hL hφ s v).unique (hψ v)

end global

/-! ### Satake parameters scale by `q^{-s}`, on the pinned orbit sum -/

section satake

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

lemma det_map_subtype_mem {v : Pl F} (k₀ : GL (Fin n) (v.adicCompletionIntegers F)) :
    ((GeneralLinearGroup.map (v.adicCompletionIntegers F).subtype k₀ : GL (Fin n) (v.adicCompletion F)) :
      Matrix (Fin n) (Fin n) (v.adicCompletion F)).det ∈ v.adicCompletionIntegers F := by
  have e : ((GeneralLinearGroup.map (v.adicCompletionIntegers F).subtype k₀ : GL (Fin n) (v.adicCompletion F)) :
      Matrix (Fin n) (Fin n) (v.adicCompletion F)) =
      ((v.adicCompletionIntegers F).subtype).mapMatrix (m := Fin n)
        (k₀ : Matrix (Fin n) (Fin n) (v.adicCompletionIntegers F)) := by
    exact Matrix.ext fun a b => Matrix.GeneralLinearGroup.map_apply (v.adicCompletionIntegers F).subtype a b k₀
  have hd : (v.adicCompletionIntegers F).subtype (k₀ : Matrix (Fin n) (Fin n) (v.adicCompletionIntegers F)).det =
      (((v.adicCompletionIntegers F).subtype).mapMatrix (m := Fin n)
        (k₀ : Matrix (Fin n) (Fin n) (v.adicCompletionIntegers F))).det :=
    RingHom.map_det _ _
  rw [e, ← hd]
  exact ((k₀ : Matrix (Fin n) (Fin n) (v.adicCompletionIntegers F)).det).2

/-- Elements of the pinned `KO` have unit determinant. -/
lemma norm_det_KO {v : Pl F} {k : GL (Fin n) (v.adicCompletion F)} (hk : k ∈ KO v n) :
    ‖(k : Matrix (Fin n) (Fin n) (v.adicCompletion F)).det‖ = 1 := by
  obtain ⟨k₀, rfl⟩ := hk
  refine norm_det_of_mem_intDetLoc (x := lf v) ⟨det_map_subtype_mem k₀, ?_⟩
  rw [← map_inv]
  exact det_map_subtype_mem k₀⁻¹

/-- Every representative of every coset in the pinned orbit has the determinant norm of `t`. -/
lemma norm_det_out_of_mem_orbit {v : Pl F} {t : GL (Fin n) (v.adicCompletion F)}
    {h : GL (Fin n) (v.adicCompletion F) ⧸ KO v n}
    (hh : h ∈ MulAction.orbit (KO v n) (t : GL (Fin n) (v.adicCompletion F) ⧸ KO v n)) :
    ‖(h.out : Matrix (Fin n) (Fin n) (v.adicCompletion F)).det‖ = ‖(t : Matrix (Fin n) (Fin n) (v.adicCompletion F)).det‖ := by
  obtain ⟨k, rfl⟩ := hh
  have h1 : ((k • (t : GL (Fin n) (v.adicCompletion F) ⧸ KO v n)).out : GL (Fin n) (v.adicCompletion F) ⧸ KO v n) =
      (((k : GL (Fin n) (v.adicCompletion F)) * t : GL (Fin n) (v.adicCompletion F)) : _ ⧸ KO v n) := by
    rw [QuotientGroup.out_eq']
    rfl
  have hk' := QuotientGroup.eq.1 h1.symm
  set k' := ((k : GL (Fin n) (v.adicCompletion F)) * t)⁻¹ * (k • (t : GL (Fin n) (v.adicCompletion F) ⧸ KO v n)).out
  have hout : (k • (t : GL (Fin n) (v.adicCompletion F) ⧸ KO v n)).out = (k : GL (Fin n) (v.adicCompletion F)) * t * k' := by
    simp only [k', mul_inv_cancel_left]
  rw [hout, Units.val_mul, Units.val_mul, Matrix.det_mul, Matrix.det_mul, norm_mul, norm_mul, norm_det_KO k.2,
    norm_det_KO hk', one_mul, mul_one]

/-- **The pinned Hecke sum commutes with `T_s` up to `‖det t‖^s`**, with the same representatives
on both sides. -/
lemma hecke_twist (s : ℝ) (v : Pl F) (t : GL (Fin n) (v.adicCompletion F)) (φ : AdelicFunction F n) :
    hecke v t (twist s φ) =
      (((‖(t : Matrix (Fin n) (Fin n) (v.adicCompletion F)).det‖ ^ s : ℝ) : ℂ)) • twist s (hecke v t φ) := by
  funext g
  simp only [hecke, twist_apply, Pi.smul_apply, smul_eq_mul]
  rw [← mul_assoc, mul_finsum_mem]
  refine finsum_mem_congr rfl fun h hh => ?_
  rw [twistFactor_mul, twistFactor_fpe, norm_det_out_of_mem_orbit hh, Complex.ofReal_mul]
  ring

lemma norm_uniformizer {v : Pl F} {ϖ : (v.adicCompletion F)ˣ} (h : Unif v ϖ) :
    ‖(ϖ : v.adicCompletion F)‖ = (q v)⁻¹ := by
  rw [NumberField.FinitePlace.norm_def, h, WithZeroMulInt.toNNReal_neg_apply _ WithZero.exp_ne_zero]
  have : Multiplicative.toAdd (WithZero.unzero (WithZero.exp_ne_zero (a := (-1 : ℤ)))) = -1 := rfl
  rw [this, _root_.zpow_neg_one]
  simp [RamanujanSelberg.q]

lemma norm_det_bsd {v : Pl F} (ϖ : (v.adicCompletion F)ˣ) {i : ℕ} (hi : i ≤ n) :
    ‖((blockScalarDiagonal i ϖ : GL (Fin n) (v.adicCompletion F)) :
      Matrix (Fin n) (Fin n) (v.adicCompletion F)).det‖ = ‖(ϖ : v.adicCompletion F)‖ ^ i := by
  show ‖(Matrix.diagonal fun a : Fin n => if a.val < i then (ϖ : v.adicCompletion F) else 1).det‖ = _
  rw [Matrix.det_diagonal, norm_prod]
  simp only [apply_ite norm, norm_one]
  rw [Finset.prod_ite, Finset.prod_const, Finset.prod_const_one, mul_one, Fin.card_filter_val_lt,
    min_eq_right hi]

lemma q_pos (v : Pl F) : 0 < RamanujanSelberg.q v := by
  unfold RamanujanSelberg.q
  exact_mod_cast Nat.pos_of_ne_zero (by rw [Ne, Ideal.absNorm_eq_zero_iff]; exact v.ne_bot)

/-- Homogeneity of the elementary symmetric functions. -/
lemma esymm_map_mul (c : ℂ) (a : Multiset ℂ) (i : ℕ) :
    (a.map fun z => c * z).esymm i = c ^ i * a.esymm i := by
  simp only [Multiset.esymm, Multiset.powersetCard_map, Multiset.map_map]
  rw [← Multiset.sum_map_mul_left]
  congr 1
  refine Multiset.map_congr rfl fun t ht => ?_
  have hc : t.card = i := (Multiset.mem_powersetCard.1 ht).2
  simp only [Function.comp_apply]
  rw [Multiset.prod_map_mul, Multiset.map_const', Multiset.prod_replicate, Multiset.map_id', hc]

/-- **Satake parameters scale by `q^{-s}`.** The witness is `T_s φ`: it stays `KO`-fixed since
`|det KO| = 1`, outside `T_s W`, and each pinned Hecke eigenvalue acquires `q^{-s i}`; the
square-root factor is unchanged. Both `V` and `W` are transported. -/
theorem hasSatakeParameters_twistRep (P : Rep F n) (s : ℝ) (v : Pl F) {a : Multiset ℂ}
    (h : P.HasSatakeParameters v a) :
    (twistRep P s).HasSatakeParameters v (a.map fun z => ((q v ^ (-s) : ℝ) : ℂ) * z) := by
  obtain ⟨hcard, φ, hφV, hφW, hK, hH⟩ := h
  refine ⟨by rw [Multiset.card_map, hcard], twist s φ, ⟨φ, hφV, rfl⟩, ?_, fun k hk => ?_,
    fun ϖ hϖ i hi => ?_⟩
  · rintro ⟨w, hw, hwe⟩
    exact hφW (twistL_injective s hwe ▸ hw)
  · rw [rt_twist, twistFactor_fpe, norm_det_KO hk, Real.one_rpow, Complex.ofReal_one, one_smul, hK k hk]
  · set c : ℂ := ((q v ^ (-s) : ℝ) : ℂ)
    have hq := q_pos v
    have hdet : ((‖((blockScalarDiagonal i ϖ : GL (Fin n) (v.adicCompletion F)) :
        Matrix (Fin n) (Fin n) (v.adicCompletion F)).det‖ ^ s : ℝ) : ℂ) = c ^ i := by
      rw [norm_det_bsd ϖ hi, norm_uniformizer hϖ, ← Complex.ofReal_pow]
      congr 1
      rw [← Real.rpow_natCast, ← Real.rpow_mul (inv_nonneg.2 hq.le), Real.inv_rpow hq.le,
        ← Real.rpow_natCast (q v ^ (-s)), ← Real.rpow_mul hq.le, show -s * (i : ℝ) = -((i : ℝ) * s) by ring,
        Real.rpow_neg hq.le]
    refine ⟨c ^ i • (hecke v (blockScalarDiagonal i ϖ) φ -
      ((√(q v) : ℂ) ^ (i * (n - i)) * a.esymm i) • φ), P.W.smul_mem _ (hH ϖ hϖ i hi), ?_⟩
    show twist s _ = _
    rw [hecke_twist, hdet, esymm_map_mul]
    funext g
    simp only [twist_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
    ring

end satake

end PGLDecorated

end
