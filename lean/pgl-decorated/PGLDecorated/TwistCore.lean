import PGLDecorated.WeightedCentral

/-!
# The real determinant twist `T_s f(g) = |det g|_𝔸^s f(g)`: the analytic core

Reference: `research/reductive-reciprocity/PGL-TWIST-COLUMN-DERIVATIVE.md` and §5 of
`PGL-PINNED-CENTRAL-BRIDGE.md` (branch `review/dot-pgl-central-bridge`, `18efacea`), read without
merging. The exponent `s` is **real**.

* **One column at the identity** (`det_one_add_colPart`, `hasDerivAt_det_exp`). Write
  `X = ∑_b X_b`, where `X_b` keeps only column `b`. Then `det(1 + t X_b) = 1 + t X_bb` exactly, by
  `Matrix.det_updateCol_sum`. Since `det` is smooth (Leibniz formula), its differential `D` at `1`
  satisfies `D X_b = X_bb`, hence `D X = tr X`. Composing with `t ↦ exp(tX)` (value `1`, derivative
  `X`) gives `d/dt det(exp tX)|₀ = tr X`. No formula for `det(exp X)` is used.
* **The norm power** (`hasDerivAt_norm_det_exp_rpow`). `‖z‖^p = (re z² + im z²)^{p/2}`, a real power
  of a positive real polynomial near `1`; its derivative along the curve is `p · Re tr X`, for
  every real `p`, negative ones included.
* **The adelic factor** (`twistFactor`). `D_s(g) = |det g|_𝔸^s` is positive and multiplicative,
  `D_{s+t} = D_s D_t`, `D_0 = 1`, and `D_s(γ) = 1` for rational `γ` (product formula).
* **Charts** (`ChartIso`). For the charts quantified in the pinned `AtInf` the local absolute value
  is unchanged and `mult w = [𝕜 : ℝ]`: a real chart is the canonical one (a ring endomorphism of
  `ℝ` is the identity), and a continuous complex chart differs from the canonical one by `id` or
  complex conjugation. So `D_s(g · j h) = D_s(g) · ‖det h‖^{d s}`, `d = [𝕜 : ℝ]`.
* **Lie shift** (`lie_twist`). For `f` with the pinned smooth chart (`SmFin`),
  `lie_X (T_s f) = T_s(lie_X f + d s Re(tr X) f)`, by the product rule with `exists_lie_linear`.
* **Elementary shift** (`eld_twist`). For `E_ab` and `i E_ab`: the real derivative contributes
  `d s δ_ab`, the imaginary one `0`, and `elementaryLieDerivative` divides by `d`. So the shift is
  `s δ_ab` at real **and** complex places (at a complex place the real derivative gives `2s`).
* **Ordered Capelli conjugation** (`capelli_twist`). Induct on the fold from the inner tail, carrying
  the joint assertion that the untwisted tail at `u + s` lies in `V` and twists to the twisted tail
  at `u`. So `capelli(u) T_s = T_s capelli(u + s)` on any Lie-stable `V` of smooth functions.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField NumberField.InfinitePlace NumberField.InfinitePlace.Completion IsDedekindDomain Filter Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence MainClauses.ArithmeticGeometry

/-! ### One column at the identity -/

section column

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {𝕜 : Type} [RCLike 𝕜] {n : ℕ}

/-- The column part `X_b`: column `b` of `X`, zero elsewhere. -/
def colPart (X : Matrix (Fin n) (Fin n) 𝕜) (b : Fin n) : Matrix (Fin n) (Fin n) 𝕜 :=
  Matrix.of fun i j => if j = b then X i j else 0

lemma sum_colPart (X : Matrix (Fin n) (Fin n) 𝕜) : ∑ b, colPart X b = X := by
  ext i j
  simp [colPart, Matrix.sum_apply]

/-- **One updated column.** `det(1 + t X_b) = 1 + t X_bb`, by `Matrix.det_updateCol_sum`. -/
lemma det_one_add_colPart (X : Matrix (Fin n) (Fin n) 𝕜) (b : Fin n) (t : 𝕜) :
    (1 + t • colPart X b).det = 1 + t * X b b := by
  set c : Fin n → 𝕜 := fun i => (1 : Matrix (Fin n) (Fin n) 𝕜) i b + t * X i b
  have hc : (fun k => ∑ i, c i • (1 : Matrix (Fin n) (Fin n) 𝕜) k i) = c := by
    funext k
    simp [Matrix.one_apply]
  have hM : 1 + t • colPart X b = (1 : Matrix (Fin n) (Fin n) 𝕜).updateCol b c := by
    ext i j
    by_cases hj : j = b
    · subst hj; simp [colPart, c]
    · simp [colPart, hj]
  rw [hM, ← hc, Matrix.det_updateCol_sum, Matrix.det_one, smul_eq_mul, mul_one]
  simp [c]

/-- `det` is smooth over `ℝ` (Leibniz formula). -/
lemma contDiff_det : ContDiff ℝ ⊤ (fun A : Matrix (Fin n) (Fin n) 𝕜 => A.det) := by
  have e : (fun A : Matrix (Fin n) (Fin n) 𝕜 => A.det) =
      fun A => ∑ σ : Equiv.Perm (Fin n), ((σ.sign : ℤ) : 𝕜) * ∏ i, A (σ i) i := by
    funext A
    rw [Matrix.det_apply]
    refine Finset.sum_congr rfl fun σ _ => ?_
    rw [Units.smul_def, zsmul_eq_mul]
  rw [e]
  refine ContDiff.sum fun σ _ => contDiff_const.mul (contDiff_prod fun i _ => ?_)
  let ent : Matrix (Fin n) (Fin n) 𝕜 →L[ℝ] 𝕜 := LinearMap.toContinuousLinearMap
    { toFun := fun A => A (σ i) i, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  exact ent.contDiff

lemma hasDerivAt_ofReal_mul (c : 𝕜) : HasDerivAt (fun t : ℝ => (t : 𝕜) * c) c 0 := by
  have h := (RCLike.ofRealCLM : ℝ →L[ℝ] 𝕜).hasFDerivAt (x := (0 : ℝ))
  have h' : HasDerivAt (fun t : ℝ => (t : 𝕜)) 1 0 := by
    simpa using h.hasDerivAt
  simpa using h'.mul_const c

/-- **`d/dt det(exp tX)|₀ = tr X`**, from the differential of `det` at `1` on single columns. -/
theorem hasDerivAt_det_exp (X : Matrix (Fin n) (Fin n) 𝕜) :
    HasDerivAt (fun t : ℝ => (NormedSpace.exp ((t : 𝕜) • X)).det) X.trace 0 := by
  set D := fderiv ℝ (fun A : Matrix (Fin n) (Fin n) 𝕜 => A.det) 1
  have hdiff : DifferentiableAt ℝ (fun A : Matrix (Fin n) (Fin n) 𝕜 => A.det) 1 :=
    ((contDiff_det (𝕜 := 𝕜) (n := n)).differentiable (by simp)) 1
  -- along a straight line through `1`
  have hline : ∀ Y : Matrix (Fin n) (Fin n) 𝕜,
      HasDerivAt (fun t : ℝ => ((1 : Matrix (Fin n) (Fin n) 𝕜) + (t : 𝕜) • Y).det) (D Y) 0 := by
    intro Y
    have hc : HasDerivAt (fun t : ℝ => (1 : Matrix (Fin n) (Fin n) 𝕜) + (t : 𝕜) • Y) Y 0 := by
      have h1 : HasDerivAt (fun t : ℝ => t • Y) ((1 : ℝ) • Y) 0 := (hasDerivAt_id (0 : ℝ)).smul_const Y
      rw [one_smul] at h1
      have e : (fun t : ℝ => (t : 𝕜) • Y) = fun t : ℝ => t • Y :=
        funext fun t => (RCLike.real_smul_eq_coe_smul (K := 𝕜) t Y).symm
      have h1' : HasDerivAt (fun t : ℝ => (t : 𝕜) • Y) Y 0 := by rw [e]; exact h1
      exact h1'.const_add 1
    exact hdiff.hasFDerivAt.comp_hasDerivAt_of_eq (0 : ℝ) hc (by simp)
  have hcol : ∀ b, D (colPart X b) = X b b := by
    intro b
    have h2 : HasDerivAt (fun t : ℝ => ((1 : Matrix (Fin n) (Fin n) 𝕜) + (t : 𝕜) • colPart X b).det) (X b b) 0 := by
      have e : (fun t : ℝ => ((1 : Matrix (Fin n) (Fin n) 𝕜) + (t : 𝕜) • colPart X b).det) =
          fun t : ℝ => 1 + (t : 𝕜) * X b b := funext fun t => det_one_add_colPart X b t
      rw [e]
      exact (hasDerivAt_ofReal_mul (X b b)).const_add 1
    exact (hline (colPart X b)).unique h2
  have hDX : D X = X.trace := by
    conv_lhs => rw [← sum_colPart X]
    rw [map_sum]
    simp only [hcol, Matrix.trace, Matrix.diag]
  rw [← hDX]
  exact hdiff.hasFDerivAt.comp_hasDerivAt_of_eq (0 : ℝ) (hasDerivAt_exp_real_smul X) (by simp)

/-- **The local norm power.** For every real `p`,
`d/dt ‖det(exp tX)‖^p |₀ = p · Re(tr X)`. The base is the positive polynomial `re² + im²`. -/
theorem hasDerivAt_norm_det_exp_rpow (X : Matrix (Fin n) (Fin n) 𝕜) (p : ℝ) :
    HasDerivAt (fun t : ℝ => ‖(NormedSpace.exp ((t : 𝕜) • X)).det‖ ^ p) (p * RCLike.re X.trace) 0 := by
  set δ : ℝ → 𝕜 := fun t => (NormedSpace.exp ((t : 𝕜) • X)).det
  have hδ : HasDerivAt δ X.trace 0 := hasDerivAt_det_exp X
  have hδ0 : δ 0 = 1 := by simp [δ]
  have hre : HasDerivAt (fun t => RCLike.re (δ t)) (RCLike.re X.trace) 0 :=
    (RCLike.reCLM : 𝕜 →L[ℝ] ℝ).hasFDerivAt.comp_hasDerivAt (0 : ℝ) hδ
  have him : HasDerivAt (fun t => RCLike.im (δ t)) (RCLike.im X.trace) 0 :=
    (RCLike.imCLM : 𝕜 →L[ℝ] ℝ).hasFDerivAt.comp_hasDerivAt (0 : ℝ) hδ
  have hq : HasDerivAt (fun t => RCLike.re (δ t) * RCLike.re (δ t) + RCLike.im (δ t) * RCLike.im (δ t))
      (2 * RCLike.re X.trace) 0 := by
    have := (hre.mul hre).add (him.mul him)
    simp only [hδ0, RCLike.one_re, RCLike.one_im] at this
    convert this using 1; ring
  have hq0 : RCLike.re (δ 0) * RCLike.re (δ 0) + RCLike.im (δ 0) * RCLike.im (δ 0) = 1 := by
    simp [hδ0]
  have hpow := hq.rpow_const (p := p / 2) (Or.inl (by rw [hq0]; exact one_ne_zero))
  rw [hq0, Real.one_rpow, mul_one] at hpow
  have e : (fun t : ℝ => ‖δ t‖ ^ p) =
      fun t => (RCLike.re (δ t) * RCLike.re (δ t) + RCLike.im (δ t) * RCLike.im (δ t)) ^ (p / 2) := by
    funext t
    rw [← RCLike.normSq_apply, RCLike.normSq_eq_def', ← Real.rpow_natCast, ← Real.rpow_mul (norm_nonneg _)]
    congr 1; push_cast; ring
  show HasDerivAt (fun t : ℝ => ‖δ t‖ ^ p) _ 0
  rw [e]
  convert hpow using 1; ring

end column

/-! ### The adelic factor `D_s(g) = |det g|_𝔸^s` -/

section adelic

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

lemma idInf_mul (x y : (Ad F)ˣ) : idInf (x * y) = idInf x * idInf y := Units.ext rfl

lemma idFin_mul (x y : (Ad F)ˣ) : idFin (x * y) = idFin x * idFin y := Units.ext rfl

/-- `|·|_𝔸` is multiplicative on idèles. -/
lemma adelicAbs_mul_units (x y : (Ad F)ˣ) :
    adelicAbs ((x * y : (Ad F)ˣ) : Ad F) = adelicAbs (x : Ad F) * adelicAbs (y : Ad F) := by
  rw [adelicAbs_idele, adelicAbs_idele, adelicAbs_idele, idInf_mul, idFin_mul, Units.val_mul, map_mul,
    map_mul, finNorm_mul]
  ring

lemma finNorm_pos (b : (FiniteAdeleRingOf F)ˣ) : 0 < finNorm b := by
  have h0 : 0 ≤ finNorm b := finprod_nonneg fun _ => norm_nonneg _
  have h1 : finNorm b * finNorm b⁻¹ = 1 := by rw [← finNorm_mul, mul_inv_cancel, finNorm_one]
  exact lt_of_le_of_ne h0 fun h => by rw [← h, zero_mul] at h1; exact zero_ne_one h1

/-- `|z|_𝔸 > 0` on idèles. -/
lemma adelicAbs_units_pos (x : (Ad F)ˣ) : 0 < adelicAbs (x : Ad F) := by
  rw [adelicAbs_idele]
  refine mul_pos ?_ (finNorm_pos _)
  have hu : IsUnit (InfiniteAdeleRing.ringEquiv_mixedSpace F (idInf x : InfiniteAdeleRing F)) :=
    (idInf x).isUnit.map _
  exact lt_of_le_of_ne (mixedEmbedding.norm_nonneg _) (hu.map mixedEmbedding.norm).ne_zero.symm

/-- `|det g|_𝔸`. -/
def detAbs (g : G F n) : ℝ := adelicAbs ((Matrix.GeneralLinearGroup.det g : (Ad F)ˣ) : Ad F)

lemma detAbs_pos (g : G F n) : 0 < detAbs g := adelicAbs_units_pos _

lemma detAbs_mul (g h : G F n) : detAbs (g * h) = detAbs g * detAbs h := by
  rw [detAbs, map_mul, adelicAbs_mul_units]; rfl

/-- **Rational invariance of the factor** (principal product formula). -/
lemma detAbs_rat (γ : GL (Fin n) F) : detAbs (GeneralLinearGroup.map (algebraMap F (Ad F)) γ) = 1 := by
  have h : ((Matrix.GeneralLinearGroup.det (GeneralLinearGroup.map (algebraMap F (Ad F)) γ) : (Ad F)ˣ) : Ad F) =
      ((principal (Matrix.GeneralLinearGroup.det γ) : (Ad F)ˣ) : Ad F) := by
    rw [Matrix.GeneralLinearGroup.val_det_apply]
    show _ = algebraMap F (Ad F) (γ : Matrix (Fin n) (Fin n) F).det
    rw [RingHom.map_det]
    rfl
  rw [detAbs, h, adelicAbs_principal]

variable (s t : ℝ)

/-- **The twist factor** `D_s(g) = |det g|_𝔸^s`, `s` real. -/
def twistFactor (g : G F n) : ℝ := detAbs g ^ s

lemma twistFactor_pos (g : G F n) : 0 < twistFactor s g := Real.rpow_pos_of_pos (detAbs_pos g) s

lemma twistFactor_mul (g h : G F n) : twistFactor s (g * h) = twistFactor s g * twistFactor s h := by
  rw [twistFactor, detAbs_mul, Real.mul_rpow (detAbs_pos g).le (detAbs_pos h).le]; rfl

lemma twistFactor_add (g : G F n) : twistFactor (s + t) g = twistFactor s g * twistFactor t g :=
  Real.rpow_add (detAbs_pos g) s t

lemma twistFactor_zero (g : G F n) : twistFactor 0 g = 1 := Real.rpow_zero _

lemma twistFactor_rat (γ : GL (Fin n) F) : twistFactor s (GeneralLinearGroup.map (algebraMap F (Ad F)) γ) = 1 := by
  rw [twistFactor, detAbs_rat, Real.one_rpow]

/-- **The twist** `T_s f(g) = |det g|_𝔸^s f(g)`. -/
def twist (f : AdelicFunction F n) : AdelicFunction F n := fun g => (twistFactor s g : ℂ) * f g

lemma twist_apply (f : AdelicFunction F n) (g : G F n) : twist s f g = (twistFactor s g : ℂ) * f g := rfl

lemma twist_twist (f : AdelicFunction F n) : twist s (twist t f) = twist (s + t) f := by
  funext g; simp only [twist, twistFactor_add, Complex.ofReal_mul]; ring

lemma twist_zero (f : AdelicFunction F n) : twist 0 f = f := by
  funext g; simp [twist, twistFactor_zero]

/-- `T_s` as a `ℂ`-linear map. -/
def twistL : AdelicFunction F n →ₗ[ℂ] AdelicFunction F n where
  toFun := twist s
  map_add' f₁ f₂ := by funext g; simp only [twist, Pi.add_apply]; ring
  map_smul' c f := by funext g; simp only [twist, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- `T_s` as a linear equivalence, with inverse `T_{-s}`. -/
def twistEquiv : AdelicFunction F n ≃ₗ[ℂ] AdelicFunction F n :=
  { twistL s with
    invFun := twist (-s)
    left_inv := fun f => by
      show twist (-s) (twist s f) = f
      rw [twist_twist, neg_add_cancel, twist_zero]
    right_inv := fun f => by
      show twist s (twist (-s) f) = f
      rw [twist_twist, add_neg_cancel, twist_zero] }

@[simp] lemma twistEquiv_apply (f : AdelicFunction F n) : twistEquiv s f = twist s f := rfl
@[simp] lemma twistEquiv_symm_apply (f : AdelicFunction F n) : (twistEquiv s).symm f = twist (-s) f := rfl

/-- **Right translation.** `R(h) T_s = D_s(h) · T_s R(h)` (the factor is `D_s(h)`, not its inverse). -/
lemma rt_twist (h : G F n) (f : AdelicFunction F n) :
    rt h (twist s f) = (twistFactor s h : ℂ) • twist s (rt h f) := by
  funext g
  simp only [rt, twist, twistFactor_mul, Pi.smul_apply, smul_eq_mul, Complex.ofReal_mul]
  ring

/-- **Rational invariance.** -/
lemma twist_rat (f : AdelicFunction F n) (γ : GL (Fin n) F) (g : G F n) :
    twist s f (GeneralLinearGroup.map (algebraMap F (Ad F)) γ * g) =
      (twistFactor s g : ℂ) * f (GeneralLinearGroup.map (algebraMap F (Ad F)) γ * g) := by
  rw [twist_apply, twistFactor_mul, twistFactor_rat, one_mul]

end adelic

/-! ### Determinants of single-place and archimedean embeddings -/

section embdet

variable {n : ℕ}

lemma emb_val_map {A B C : Type} [CommRing A] [CommRing B] [CommRing C] (ι : A →ₙ+* B) (π : B →+* C)
    (h : GL (Fin n) A) :
    ((emb ι h : GL (Fin n) B) : Matrix (Fin n) (Fin n) B).map π =
      1 + ((h : Matrix (Fin n) (Fin n) A) - 1).map (fun x => π (ι x)) := by
  ext a b
  simp only [emb, Units.coe_map, MonoidHom.coe_mk, OneHom.coe_mk, Matrix.map_apply, Matrix.add_apply,
    map_add]
  congr 1
  by_cases hab : a = b
  · subst hab; simp
  · simp [Matrix.one_apply_ne hab]

lemma det_emb_of_comp {A B C : Type} [CommRing A] [CommRing B] [CommRing C] (ι : A →ₙ+* B) (π : B →+* C)
    (κ : A →+* C) (hκ : ∀ x, π (ι x) = κ x) (h : GL (Fin n) A) :
    π ((emb ι h : GL (Fin n) B) : Matrix (Fin n) (Fin n) B).det = κ (h : Matrix (Fin n) (Fin n) A).det := by
  rw [RingHom.map_det, RingHom.map_det, RingHom.mapMatrix_apply, RingHom.mapMatrix_apply, emb_val_map]
  congr 1
  ext a b
  simp only [Matrix.add_apply, Matrix.map_apply, hκ, Matrix.sub_apply, map_sub]
  by_cases hab : a = b
  · subst hab; simp
  · simp [Matrix.one_apply_ne hab]

lemma det_emb_of_comp_zero {A B C : Type} [CommRing A] [CommRing B] [CommRing C] (ι : A →ₙ+* B)
    (π : B →+* C) (hκ : ∀ x, π (ι x) = 0) (h : GL (Fin n) A) :
    π ((emb ι h : GL (Fin n) B) : Matrix (Fin n) (Fin n) B).det = 1 := by
  rw [RingHom.map_det, RingHom.mapMatrix_apply, emb_val_map]
  have : (1 : Matrix (Fin n) (Fin n) C) + ((h : Matrix (Fin n) (Fin n) A) - 1).map (fun x => π (ι x)) = 1 := by
    ext a b; simp [hκ]
  rw [this, Matrix.det_one]

variable {F : Type} [Field F] [NumberField F]

variable (F) in
/-- Evaluation `𝔸_F → F_v` at an infinite place. -/
def infEval (v : InfinitePlace F) : Ad F →+* v.Completion where
  toFun x := x.1 v
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The coordinate map inside the pinned `infinitePlaceEmbedding`. -/
def ipeι {𝕜 : Type} [RCLike 𝕜] (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜) : 𝕜 →ₙ+* Ad F where
  toFun := fun x => (Pi.single (M := fun w : InfinitePlace F => w.Completion) w (e.symm x), 0)
  map_zero' := Prod.ext (by simp; rfl) rfl
  map_add' := fun x y => Prod.ext (by rw [map_add]; exact Pi.single_add ..) (add_zero _).symm
  map_mul' := fun x y => Prod.ext (by rw [map_mul]; exact Pi.single_mul ..) (mul_zero _).symm

lemma ipe_eq_emb {𝕜 : Type} [RCLike 𝕜] (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜) (h : GL (Fin n) 𝕜) :
    infinitePlaceEmbedding w e h = emb (ipeι w e) h := rfl

lemma snd_det_ipe {𝕜 : Type} [RCLike 𝕜] (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜) (h : GL (Fin n) 𝕜) :
    ((infinitePlaceEmbedding w e h : G F n) : Matrix (Fin n) (Fin n) (Ad F)).det.2 = 1 := by
  rw [ipe_eq_emb]
  exact det_emb_of_comp_zero (ipeι w e) (RingHom.snd (InfiniteAdeleRing F) (FiniteAdeleRingOf F)) (fun _ => rfl) h

lemma infEval_det_ipe_same {𝕜 : Type} [RCLike 𝕜] (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜)
    (h : GL (Fin n) 𝕜) :
    ((infinitePlaceEmbedding w e h : G F n) : Matrix (Fin n) (Fin n) (Ad F)).det.1 w =
      e.symm (h : Matrix (Fin n) (Fin n) 𝕜).det := by
  rw [ipe_eq_emb]
  exact det_emb_of_comp (ipeι w e) (infEval F w) e.symm.toRingHom
    (fun _ => Pi.single_eq_same (M := fun w : InfinitePlace F => w.Completion) w _) h

lemma infEval_det_ipe_ne {𝕜 : Type} [RCLike 𝕜] (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜)
    (h : GL (Fin n) 𝕜) {v : InfinitePlace F} (hv : v ≠ w) :
    ((infinitePlaceEmbedding w e h : G F n) : Matrix (Fin n) (Fin n) (Ad F)).det.1 v = 1 := by
  rw [ipe_eq_emb]
  exact det_emb_of_comp_zero (ipeι w e) (infEval F v)
    (fun _ => Pi.single_eq_of_ne (M := fun w : InfinitePlace F => w.Completion) hv _) h

/-- **The factor along a single place:** `|det j(h)|_𝔸 = ‖e⁻¹(det h)‖_w^{mult w}`. -/
lemma detAbs_ipe {𝕜 : Type} [RCLike 𝕜] (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜) (h : GL (Fin n) 𝕜) :
    detAbs (infinitePlaceEmbedding w e h) = ‖e.symm (h : Matrix (Fin n) (Fin n) 𝕜).det‖ ^ w.mult := by
  rw [detAbs, Matrix.GeneralLinearGroup.val_det_apply, adelicAbs_eq_mul, snd_det_ipe]
  have h2 : (∏ᶠ v : Pl F, ‖(1 : FiniteAdeleRingOf F) v‖) = 1 :=
    finprod_eq_one_of_forall_eq_one fun v => (show ‖(1 : v.adicCompletion F)‖ = 1 from norm_one)
  rw [h2, mul_one, Finset.prod_eq_single w]
  · rw [infEval_det_ipe_same]
  · intro v _ hv
    rw [infEval_det_ipe_ne w e h hv, norm_one, one_pow]
  · intro h'; exact absurd (Finset.mem_univ w) h'

/-- **The factor along `jArch`:** `|det jArch(k)|_𝔸 = N_∞(det k)` (multiplicity two at complex places). -/
lemma detAbs_jArch (k : GL (Fin n) (InfiniteAdeleSpace F)) :
    detAbs (jArch k) = mixedEmbedding.norm (k : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)).det := by
  have h1 : ((jArch k : G F n) : Matrix (Fin n) (Fin n) (Ad F)).det.1 =
      (InfiniteAdeleRing.ringEquiv_mixedSpace F).symm (k : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)).det := by
    rw [jArch_eq]
    exact det_emb_of_comp (jIncl F) (RingHom.fst (InfiniteAdeleRing F) (FiniteAdeleRingOf F))
      (InfiniteAdeleRing.ringEquiv_mixedSpace F).symm.toRingHom (fun _ => rfl) k
  have h2 : ((jArch k : G F n) : Matrix (Fin n) (Fin n) (Ad F)).det.2 = 1 := by
    rw [jArch_eq]
    exact det_emb_of_comp_zero (jIncl F) (RingHom.snd (InfiniteAdeleRing F) (FiniteAdeleRingOf F)) (fun _ => rfl) k
  rw [detAbs, Matrix.GeneralLinearGroup.val_det_apply, adelicAbs_eq_mul, h2, h1]
  have h3 : (∏ᶠ v : Pl F, ‖(1 : FiniteAdeleRingOf F) v‖) = 1 :=
    finprod_eq_one_of_forall_eq_one fun v => (show ‖(1 : v.adicCompletion F)‖ = 1 from norm_one)
  rw [h3, mul_one, ← mixedNorm_ringEquiv, RingEquiv.apply_symm_apply]

end embdet

/-! ### Allowed charts -/

section charts

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-- An allowed chart: the local absolute value is unchanged, and `mult w = [𝕜 : ℝ]`. -/
structure ChartIso {𝕜 : Type} [RCLike 𝕜] (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜) : Prop where
  norm_symm : ∀ x : 𝕜, ‖e.symm x‖ = ‖x‖
  mult_eq : w.mult = Module.finrank ℝ 𝕜

omit [NumberField F] in
lemma not_ringEquiv_complex_real (φ : ℂ ≃+* ℝ) : False := by
  have h : φ Complex.I * φ Complex.I = -1 := by rw [← map_mul, Complex.I_mul_I, map_neg, map_one]
  nlinarith [mul_self_nonneg (φ Complex.I)]

omit [NumberField F] in
lemma not_ringEquiv_real_complex (φ : ℝ ≃+* ℂ) : False := by
  obtain ⟨r, hr⟩ := φ.surjective Complex.I
  have h : φ (r * r) = φ (-1) := by rw [map_mul, hr, Complex.I_mul_I, map_neg, map_one]
  have := φ.injective h
  nlinarith [mul_self_nonneg r]

omit [NumberField F] in
/-- **Every real chart is allowed.** A ring automorphism of `ℝ` is the identity. -/
lemma chartIso_real (w : InfinitePlace F) (e : w.Completion ≃+* ℝ) : ChartIso w e := by
  have hw : w.IsReal := by
    by_contra h
    exact not_ringEquiv_complex_real
      ((ringEquivComplexOfIsComplex (not_isReal_iff_isComplex.1 h)).symm.trans e)
  have hσ : ((ringEquivRealOfIsReal hw).symm.trans e).toRingHom = RingHom.id ℝ := Subsingleton.elim _ _
  have he : ∀ x, e x = ringEquivRealOfIsReal hw x := fun x => by
    have := RingHom.congr_fun hσ (ringEquivRealOfIsReal hw x)
    simp only [RingEquiv.toRingHom_eq_coe, RingHom.coe_coe, RingEquiv.trans_apply,
      RingEquiv.symm_apply_apply, RingHom.id_apply] at this
    exact this
  refine ⟨fun y => ?_, ?_⟩
  · have h1 : ‖ringEquivRealOfIsReal hw (e.symm y)‖ = ‖e.symm y‖ := by
      rw [ringEquivRealOfIsReal_apply]
      exact (isometry_extensionEmbeddingOfIsReal hw).norm_map_of_map_zero (map_zero _) _
    rw [← h1, ← he, RingEquiv.apply_symm_apply]
  · rw [show w.mult = 1 from InfinitePlace.mult_isReal ⟨w, hw⟩, Module.finrank_self]

omit [NumberField F] in
/-- **Every continuous complex chart is allowed.** It differs from the canonical one by `id` or
complex conjugation. -/
lemma chartIso_complex (w : InfinitePlace F) (e : w.Completion ≃+* ℂ) (hec : Continuous e) :
    ChartIso w e := by
  have hw : w.IsComplex := by
    by_contra h
    exact not_ringEquiv_real_complex
      ((ringEquivRealOfIsReal (not_isComplex_iff_isReal.1 h)).symm.trans e)
  set c := ringEquivComplexOfIsComplex hw
  have hcs : Continuous c.symm := by exact (isometryEquivComplexOfIsComplex hw).symm.continuous
  set σ := c.symm.trans e
  have hσc : Continuous σ.toRingHom := hec.comp hcs
  have hσ : ∀ z, ‖σ z‖ = ‖z‖ := fun z => by
    rcases Complex.ringHom_eq_id_or_conj_of_continuous hσc with h | h
    · have := congrArg (fun f : ℂ →+* ℂ => f z) h; simp only [RingEquiv.toRingHom_eq_coe,
        RingHom.coe_coe, RingHom.id_apply] at this; rw [this]
    · have := congrArg (fun f : ℂ →+* ℂ => f z) h; simp only [RingEquiv.toRingHom_eq_coe,
        RingHom.coe_coe] at this; rw [this, Complex.norm_conj]
  refine ⟨fun y => ?_, ?_⟩
  · have h1 : ‖c (e.symm y)‖ = ‖e.symm y‖ := by
      rw [ringEquivComplexOfIsComplex_apply]
      exact (isometry_extensionEmbedding w).norm_map_of_map_zero (map_zero _) _
    have h2 : σ (c (e.symm y)) = y := by simp [σ]
    rw [← h1, ← hσ, h2]
  · rw [show w.mult = 2 from InfinitePlace.mult_isComplex ⟨w, hw⟩, Complex.finrank_real_complex]

/-- An allowed chart is a factorisation of `j` through `jArch` with continuous coordinates. -/
lemma ChartIso.archFactor {𝕜 : Type} [RCLike 𝕜] {w : InfinitePlace F} {e : w.Completion ≃+* 𝕜}
    (he : ChartIso w e) : ArchFactor (n := n) (infinitePlaceEmbedding w e) := by
  refine archFactor_of_continuous_symm w e ?_
  have : Isometry e.symm := AddMonoidHomClass.isometry_of_norm e.symm he.norm_symm
  exact this.continuous

/-- `D_s(j h) = ‖det h‖^{d s}` along an allowed chart, `d = [𝕜 : ℝ]`. -/
lemma twistFactor_ipe {𝕜 : Type} [RCLike 𝕜] {w : InfinitePlace F} {e : w.Completion ≃+* 𝕜}
    (he : ChartIso w e) (s : ℝ) (h : GL (Fin n) 𝕜) :
    twistFactor s (infinitePlaceEmbedding w e h) =
      ‖(h : Matrix (Fin n) (Fin n) 𝕜).det‖ ^ ((Module.finrank ℝ 𝕜 : ℝ) * s) := by
  rw [twistFactor, detAbs_ipe, he.norm_symm, he.mult_eq, ← Real.rpow_natCast,
    ← Real.rpow_mul (norm_nonneg _)]

end charts

/-! ### The Lie shift, the elementary shift, and ordered Capelli conjugation -/

section shift

variable {F : Type} [Field F] [NumberField F] {n : ℕ} {𝕜 : Type} [RCLike 𝕜]

lemma isUnit_exp_zero_unit (X : Matrix (Fin n) (Fin n) 𝕜) :
    (Matrix.isUnit_exp (((0 : ℝ) : 𝕜) • X)).unit = 1 := by
  ext1; simp

/-- **Lie shift.** For `f` with the pinned smooth chart and an allowed chart `j`,
`lie_X (T_s f) = T_s(lie_X f + d s Re(tr X) f)`. -/
theorem lie_twist {w : InfinitePlace F} {e : w.Completion ≃+* 𝕜} (he : ChartIso w e) (s : ℝ)
    {f : AdelicFunction F n} (hf : SmFin f) (X : Matrix (Fin n) (Fin n) 𝕜) :
    lie (infinitePlaceEmbedding w e) X (twist s f) =
      twist s (lie (infinitePlaceEmbedding w e) X f +
        ((((Module.finrank ℝ 𝕜 : ℝ) * s * RCLike.re X.trace : ℝ)) : ℂ) • f) := by
  funext g
  obtain ⟨L, hL⟩ := exists_lie_linear he.archFactor hf g
  set p : ℝ := (Module.finrank ℝ 𝕜 : ℝ) * s
  have hφ := hasDerivAt_norm_det_exp_rpow X p
  have hcurve : (fun t : ℝ => twist s f (g * infinitePlaceEmbedding w e (Matrix.isUnit_exp ((t : 𝕜) • X)).unit)) =
      fun t : ℝ => (twistFactor s g : ℂ) * ((‖(NormedSpace.exp ((t : 𝕜) • X)).det‖ ^ p : ℝ) : ℂ) *
        f (g * infinitePlaceEmbedding w e (Matrix.isUnit_exp ((t : 𝕜) • X)).unit) := by
    funext t
    rw [twist_apply, twistFactor_mul, twistFactor_ipe he, Complex.ofReal_mul]
    rfl
  have hval : f (g * infinitePlaceEmbedding w e (Matrix.isUnit_exp (((0 : ℝ) : 𝕜) • X)).unit) = f g := by
    rw [isUnit_exp_zero_unit, map_one, mul_one]
  have hd : HasDerivAt (fun t : ℝ => (twistFactor s g : ℂ) * ((‖(NormedSpace.exp ((t : 𝕜) • X)).det‖ ^ p : ℝ) : ℂ) *
        f (g * infinitePlaceEmbedding w e (Matrix.isUnit_exp ((t : 𝕜) • X)).unit))
      ((twistFactor s g : ℂ) * ((p * RCLike.re X.trace : ℝ) : ℂ) *
          f (g * infinitePlaceEmbedding w e (Matrix.isUnit_exp (((0 : ℝ) : 𝕜) • X)).unit) +
        (twistFactor s g : ℂ) * ((‖(NormedSpace.exp (((0 : ℝ) : 𝕜) • X)).det‖ ^ p : ℝ) : ℂ) * L X) 0 :=
    (hφ.ofReal_comp.const_mul (twistFactor s g : ℂ)).mul (hL X)
  have hφ0 : ‖(NormedSpace.exp (((0 : ℝ) : 𝕜) • X)).det‖ ^ p = 1 := by simp
  simp only [lie]
  rw [hcurve, hd.deriv]
  simp only [twist_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, hval, hφ0, Complex.ofReal_one, mul_one,
    lie_eq_of_hasDerivAt hL]
  push_cast
  ring

/-- **Elementary shift.** `E_ab T_s = T_s(E_ab + s δ_ab)` along every allowed chart. At a complex
place the real derivative contributes `2s`, the imaginary one `0`, and the divisor is `2`. -/
theorem eld_twist {w : InfinitePlace F} {e : w.Completion ≃+* 𝕜} (he : ChartIso w e) (s : ℝ)
    {f : AdelicFunction F n} (hf : SmFin f) (a b : Fin n) :
    elementaryLieDerivative (infinitePlaceEmbedding w e) a b (twist s f) =
      twist s (elementaryLieDerivative (infinitePlaceEmbedding w e) a b f +
        (if a = b then (s : ℂ) else 0) • f) := by
  rw [eld_eq, eld_eq, lie_twist he s hf, lie_twist he s hf]
  have hd : (Module.finrank ℝ 𝕜 : ℂ) ≠ 0 := Nat.cast_ne_zero.2 Module.finrank_pos.ne'
  have tr1 : RCLike.re (Matrix.single a b (1 : 𝕜)).trace = if a = b then 1 else 0 := by
    by_cases hab : a = b
    · subst hab; simp [Matrix.trace_single_eq_same]
    · simp [Matrix.trace_single_eq_of_ne a b (1 : 𝕜) hab, hab]
  have trI : RCLike.re (Matrix.single a b (RCLike.I : 𝕜)).trace = 0 := by
    by_cases hab : a = b
    · subst hab; simp [Matrix.trace_single_eq_same]
    · rw [Matrix.trace_single_eq_of_ne a b _ hab, map_zero]
  funext g
  simp only [tr1, trI, twist_apply, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, mul_zero,
    Complex.ofReal_zero, zero_mul, add_zero]
  split_ifs
  · push_cast
    field_simp
    ring
  · push_cast
    ring

variable (w : InfinitePlace F) (e : w.Completion ≃+* 𝕜)

/-- The fold step of the pinned `capelli`, at parameter `u` and permutation `σ`. -/
def capStep (σ : Equiv.Perm (Fin n)) (u : ℂ) (b : Fin n) (f : AdelicFunction F n) : AdelicFunction F n :=
  fun x => elementaryLieDerivative (infinitePlaceEmbedding w e) (σ b) b f x +
    if σ b = b then (u + ((n : ℂ) - 1) / 2 - b.val) * f x else 0

lemma capelli_eq_capStep (u : ℂ) (φ : AdelicFunction F n) (g : G F n) :
    capelli (infinitePlaceEmbedding w e) u φ g =
      ∑ σ : Equiv.Perm (Fin n), (σ.sign : ℤ) * (List.finRange n).foldr (capStep w e σ u) φ g := rfl

/-- **Fold induction.** The untwisted tail at `u + s` lies in `V`, and its twist is the twisted
tail at `u`. Lie stability of `V` gives membership of the next tail, hence smoothness for the next
product rule. -/
lemma foldr_capStep_twist (he : ChartIso w e) (s : ℝ) {V : Submodule ℂ (AdelicFunction F n)}
    (hVs : ∀ φ ∈ V, SmFin φ) (hV : LieStable (infinitePlaceEmbedding w e) V) (σ : Equiv.Perm (Fin n))
    (u : ℂ) (l : List (Fin n)) {f : AdelicFunction F n} (hf : f ∈ V) :
    l.foldr (capStep w e σ u) (twist s f) = twist s (l.foldr (capStep w e σ (u + s)) f) ∧
      l.foldr (capStep w e σ (u + s)) f ∈ V := by
  induction l with
  | nil => exact ⟨rfl, hf⟩
  | cons b l ih =>
    obtain ⟨ih1, ih2⟩ := ih
    set ψ := l.foldr (capStep w e σ (u + s)) f
    have hstep : capStep w e σ (u + s) b ψ =
        elementaryLieDerivative (infinitePlaceEmbedding w e) (σ b) b ψ +
          (if σ b = b then (u + s + ((n : ℂ) - 1) / 2 - b.val) else 0) • ψ := by
      funext x; simp only [capStep, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; split_ifs <;> simp
    refine ⟨?_, ?_⟩
    · rw [List.foldr_cons, List.foldr_cons, ih1]
      funext x
      have h := congrFun (eld_twist he s (hVs ψ ih2) (σ b) b) x
      simp only [capStep, h, twist_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      split_ifs <;> ring
    · rw [List.foldr_cons, hstep]
      exact V.add_mem (eld_mem hV _ _ ih2) (V.smul_mem _ ih2)

/-- **Ordered Capelli conjugation.** `capelli(u) T_s = T_s capelli(u + s)` on any Lie-stable `V` of
smooth functions, along every allowed chart. -/
theorem capelli_twist (he : ChartIso w e) (s : ℝ) {V : Submodule ℂ (AdelicFunction F n)}
    (hVs : ∀ φ ∈ V, SmFin φ) (hV : LieStable (infinitePlaceEmbedding w e) V) (u : ℂ)
    {f : AdelicFunction F n} (hf : f ∈ V) :
    capelli (infinitePlaceEmbedding w e) u (twist s f) =
      twist s (capelli (infinitePlaceEmbedding w e) (u + s) f) := by
  funext g
  rw [capelli_eq_capStep, twist_apply, capelli_eq_capStep, Finset.mul_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [(foldr_capStep_twist w e he s hVs hV σ u _ hf).1, twist_apply]
  ring

/-- The untwisted Capelli operator preserves a Lie-stable `V`. -/
lemma capelli_mem {V : Submodule ℂ (AdelicFunction F n)} (hV : LieStable (infinitePlaceEmbedding w e) V)
    (u : ℂ) {f : AdelicFunction F n} (hf : f ∈ V) : capelli (infinitePlaceEmbedding w e) u f ∈ V := by
  have hfold : ∀ (σ : Equiv.Perm (Fin n)) (l : List (Fin n)), l.foldr (capStep w e σ u) f ∈ V := by
    intro σ l
    induction l with
    | nil => exact hf
    | cons b l ih =>
      rw [List.foldr_cons]
      have : capStep w e σ u b (l.foldr (capStep w e σ u) f) =
          elementaryLieDerivative (infinitePlaceEmbedding w e) (σ b) b (l.foldr (capStep w e σ u) f) +
            (if σ b = b then (u + ((n : ℂ) - 1) / 2 - b.val) else 0) • l.foldr (capStep w e σ u) f := by
        funext x; simp only [capStep, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; split_ifs <;> simp
      rw [this]
      exact V.add_mem (eld_mem hV _ _ ih) (V.smul_mem _ ih)
  have : capelli (infinitePlaceEmbedding w e) u f =
      ∑ σ : Equiv.Perm (Fin n), ((σ.sign : ℤ) : ℂ) • (List.finRange n).foldr (capStep w e σ u) f := by
    funext g; simp [capelli_eq_capStep, Finset.sum_apply]
  rw [this]
  exact V.sum_mem fun σ _ => V.smul_mem _ (hfold σ _)

end shift

end PGLDecorated

end
