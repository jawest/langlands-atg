import PGLDecorated.FiniteTwistControls

/-!
# The real twist at infinity: `Receives` and `RecAt`

Reference: `research/reductive-reciprocity/PGL-ARCHIMEDEAN-RECEIVES.md` (branch
`review/dot-pgl-central-bridge`, `4815d3e`), read without merging.

* **Local twist** (`locTwist`). On functions on `GL_n(𝕜)`, `D_s f(h) = ‖det h‖^{d s} f(h)`,
  `d = [𝕜 : ℝ]`. It is a linear equivalence of the **whole** function space with inverse `D_{-s}`,
  commutes with unitary right translation, preserves the pinned `SmoothAt` test, and on a smooth
  `f` satisfies `lie_X (D_s f) = D_s(lie_X f + d s Re tr X · f)` (`lie_locTwist`).
* **`Receives` transport** (`receives_twistRep`). If `A` witnesses `P.Receives j M` and
  `D_s M ⊆ M'`, `D_{-s} M' ⊆ M`, then `T_s ∘ A ∘ D_{-s}` (linear on the whole space) witnesses
  `(T_s P).Receives j M'`. The product rules are used only for the smooth `f ∈ M` and `A f ∈ V`; the
  two shifts `d s Re tr X` cancel. The test set is not assumed Lie-stable, and monotonicity of
  `Receives` is not used.
* **Principal series** (`locTwist_mem_principalSeries`): `D_s` maps `principalSeries χ` into
  `principalSeries χ'` when `χ'_a(x) = χ_a(x) ‖x‖^{ds}` on `x ≠ 0` (diagonal entries of an invertible
  triangular matrix are nonzero). Real discrete-series blocks: the prescribed matrices are orthogonal
  (`rotation_transpose_mul`), so `|det| = 1` and the constant `D_s(g)` leaves each Fourier integral.
* **Parameters**: `tw s` keeps the basis, `l`, `e` and the quaternion `j` (norm one), with `u ↦ u + s`.
* **`RecAt`** in both directions (`recAt_twistRep`, `recAt_of_twistRep`), every pinned chart.
-/

set_option autoImplicit false

open scoped Classical ContDiff

noncomputable section

namespace PGLDecorated

open NumberField NumberField.InfinitePlace NumberField.InfinitePlace.Completion IsDedekindDomain Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence

/-! ### The local twist `D_s` -/

section loc

variable {𝕜 : Type} [RCLike 𝕜] {n : ℕ}

/-- `‖det h‖^{d s}`, `d = [𝕜 : ℝ]`. -/
def locFactor (s : ℝ) (h : GL (Fin n) 𝕜) : ℝ :=
  ‖(h : Matrix (Fin n) (Fin n) 𝕜).det‖ ^ ((Module.finrank ℝ 𝕜 : ℝ) * s)

lemma det_ne_zero_GL (h : GL (Fin n) 𝕜) : (h : Matrix (Fin n) (Fin n) 𝕜).det ≠ 0 :=
  ((Matrix.isUnit_iff_isUnit_det _).1 h.isUnit).ne_zero

lemma locFactor_pos (s : ℝ) (h : GL (Fin n) 𝕜) : 0 < locFactor s h :=
  Real.rpow_pos_of_pos (norm_pos_iff.2 (det_ne_zero_GL h)) _

lemma locFactor_mul (s : ℝ) (g h : GL (Fin n) 𝕜) : locFactor s (g * h) = locFactor s g * locFactor s h := by
  rw [locFactor, Units.val_mul, Matrix.det_mul, norm_mul, Real.mul_rpow (norm_nonneg _) (norm_nonneg _)]; rfl

lemma locFactor_add (s t : ℝ) (h : GL (Fin n) 𝕜) : locFactor (s + t) h = locFactor s h * locFactor t h := by
  rw [locFactor, locFactor, locFactor, mul_add, Real.rpow_add (norm_pos_iff.2 (det_ne_zero_GL h))]

lemma locFactor_zero (h : GL (Fin n) 𝕜) : locFactor 0 h = 1 := by simp [locFactor]

lemma locFactor_unitary (s : ℝ) {k : GL (Fin n) 𝕜} (hk : k.val ∈ unitaryGroup (Fin n) 𝕜) :
    locFactor s k = 1 := by
  have hu := Matrix.det_of_mem_unitary hk
  rw [locFactor, norm_eq_one_of_star_mul_self (Unitary.star_mul_self_of_mem hu), Real.one_rpow]

/-- **The local twist** `D_s f(h) = ‖det h‖^{d s} f(h)`. -/
def locTwist (s : ℝ) (f : GL (Fin n) 𝕜 → ℂ) : GL (Fin n) 𝕜 → ℂ := fun h => (locFactor s h : ℂ) * f h

lemma locTwist_apply (s : ℝ) (f : GL (Fin n) 𝕜 → ℂ) (h : GL (Fin n) 𝕜) :
    locTwist s f h = (locFactor s h : ℂ) * f h := rfl

lemma locTwist_locTwist (s t : ℝ) (f : GL (Fin n) 𝕜 → ℂ) : locTwist s (locTwist t f) = locTwist (s + t) f := by
  funext h; simp only [locTwist, locFactor_add, Complex.ofReal_mul]; ring

lemma locTwist_zero (f : GL (Fin n) 𝕜 → ℂ) : locTwist 0 f = f := by
  funext h; simp [locTwist, locFactor_zero]

lemma locTwist_neg_locTwist (s : ℝ) (f : GL (Fin n) 𝕜 → ℂ) : locTwist (-s) (locTwist s f) = f := by
  rw [locTwist_locTwist, neg_add_cancel, locTwist_zero]

lemma locTwist_locTwist_neg (s : ℝ) (f : GL (Fin n) 𝕜 → ℂ) : locTwist s (locTwist (-s) f) = f := by
  rw [locTwist_locTwist, add_neg_cancel, locTwist_zero]

/-- `D_s` as a `ℂ`-linear map on the **whole** function space. -/
def locTwistL (s : ℝ) : (GL (Fin n) 𝕜 → ℂ) →ₗ[ℂ] (GL (Fin n) 𝕜 → ℂ) where
  toFun := locTwist s
  map_add' f₁ f₂ := by funext h; simp only [locTwist, Pi.add_apply]; ring
  map_smul' c f := by funext h; simp only [locTwist, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

lemma rt_locTwist (s : ℝ) (k : GL (Fin n) 𝕜) (f : GL (Fin n) 𝕜 → ℂ) :
    rt k (locTwist s f) = (locFactor s k : ℂ) • locTwist s (rt k f) := by
  funext g; simp only [rt, locTwist, locFactor_mul, Pi.smul_apply, smul_eq_mul, Complex.ofReal_mul]; ring

lemma rt_locTwist_unitary (s : ℝ) {k : GL (Fin n) 𝕜} (hk : k.val ∈ unitaryGroup (Fin n) 𝕜)
    (f : GL (Fin n) 𝕜 → ℂ) : rt k (locTwist s f) = locTwist s (rt k f) := by
  rw [rt_locTwist, locFactor_unitary s hk, Complex.ofReal_one, one_smul]

/-! #### Local Lie derivatives -/

section lie

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- The exponential curve, entrywise, at the pinned chart's type. -/
lemma hasDerivAt_exp_entries (X : Matrix (Fin n) (Fin n) 𝕜) :
    HasDerivAt (fun t : ℝ => ((NormedSpace.exp ((t : 𝕜) • X) : Matrix (Fin n) (Fin n) 𝕜) :
      Fin n → Fin n → 𝕜)) (X : Fin n → Fin n → 𝕜) 0 := by
  refine hasDerivAt_pi.2 fun a => hasDerivAt_pi.2 fun b => ?_
  let ent : Matrix (Fin n) (Fin n) 𝕜 →L[ℝ] 𝕜 := LinearMap.toContinuousLinearMap
    { toFun := fun A => A a b, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  exact ent.hasFDerivAt.comp_hasDerivAt (0 : ℝ) (hasDerivAt_exp_real_smul X)

end lie

/-- **The local Lie curve is differentiable** for a function with the pinned `SmoothAt`, and its
derivative is the pinned `lie (.id _)`. -/
lemma hasDerivAt_lie_id {f : GL (Fin n) 𝕜 → ℂ} (hf : SmoothAt (MonoidHom.id _) f) (g : GL (Fin n) 𝕜)
    (X : Matrix (Fin n) (Fin n) 𝕜) :
    HasDerivAt (fun t : ℝ => f (g * (Matrix.isUnit_exp ((t : 𝕜) • X)).unit))
      (lie (MonoidHom.id _) X f g) 0 := by
  obtain ⟨Φ, hΦ, hΦeq⟩ := hf g
  have hopen : IsOpen {x : Fin n → Fin n → 𝕜 | (Matrix.of x).det ≠ 0} :=
    isOpen_ne_fun (Continuous.matrix_det continuous_id) continuous_const
  have h1 : ((1 : Matrix (Fin n) (Fin n) 𝕜) : Fin n → Fin n → 𝕜) ∈
      {x : Fin n → Fin n → 𝕜 | (Matrix.of x).det ≠ 0} := by
    show (1 : Matrix (Fin n) (Fin n) 𝕜).det ≠ 0
    rw [Matrix.det_one]; exact one_ne_zero
  have hΦd : DifferentiableAt ℝ Φ ((1 : Matrix (Fin n) (Fin n) 𝕜) : Fin n → Fin n → 𝕜) :=
    (hΦ.contDiffAt (hopen.mem_nhds h1)).differentiableAt (by simp)
  have hcurve : (fun t : ℝ => f (g * (Matrix.isUnit_exp ((t : 𝕜) • X)).unit)) =
      fun t : ℝ => Φ ((NormedSpace.exp ((t : 𝕜) • X) : Matrix (Fin n) (Fin n) 𝕜) : Fin n → Fin n → 𝕜) := by
    funext t; exact hΦeq _
  have hd : HasDerivAt (fun t : ℝ => f (g * (Matrix.isUnit_exp ((t : 𝕜) • X)).unit))
      (fderiv ℝ Φ ((1 : Matrix (Fin n) (Fin n) 𝕜) : Fin n → Fin n → 𝕜) (X : Fin n → Fin n → 𝕜)) 0 := by
    rw [hcurve]
    refine hΦd.hasFDerivAt.comp_hasDerivAt_of_eq (0 : ℝ) (hasDerivAt_exp_entries X) ?_
    show ((1 : Matrix (Fin n) (Fin n) 𝕜) : Fin n → Fin n → 𝕜) =
      ((NormedSpace.exp (((0 : ℝ) : 𝕜) • X) : Matrix (Fin n) (Fin n) 𝕜) : Fin n → Fin n → 𝕜)
    rw [RCLike.ofReal_zero, zero_smul, NormedSpace.exp_zero]
  have hlie : lie (MonoidHom.id _) X f g = _ := hd.deriv
  rw [hlie]
  exact hd

/-- **Local Lie shift.** `lie_X (D_s f) = D_s(lie_X f + d s Re(tr X) f)` for smooth `f`. -/
theorem lie_locTwist {f : GL (Fin n) 𝕜 → ℂ} (hf : SmoothAt (MonoidHom.id _) f) (s : ℝ)
    (X : Matrix (Fin n) (Fin n) 𝕜) :
    lie (MonoidHom.id _) X (locTwist s f) =
      locTwist s (lie (MonoidHom.id _) X f +
        ((((Module.finrank ℝ 𝕜 : ℝ) * s * RCLike.re X.trace : ℝ)) : ℂ) • f) := by
  funext g
  set p : ℝ := (Module.finrank ℝ 𝕜 : ℝ) * s
  have hφ := hasDerivAt_norm_det_exp_rpow X p
  have hL := hasDerivAt_lie_id hf g X
  have hcurve : (fun t : ℝ => locTwist s f (g * (MonoidHom.id _) (Matrix.isUnit_exp ((t : 𝕜) • X)).unit)) =
      fun t : ℝ => (locFactor s g : ℂ) * ((‖(NormedSpace.exp ((t : 𝕜) • X)).det‖ ^ p : ℝ) : ℂ) *
        f (g * (Matrix.isUnit_exp ((t : 𝕜) • X)).unit) := by
    funext t
    rw [MonoidHom.id_apply, locTwist_apply, locFactor_mul, Complex.ofReal_mul]
    rfl
  have hd : HasDerivAt (fun t : ℝ => (locFactor s g : ℂ) * ((‖(NormedSpace.exp ((t : 𝕜) • X)).det‖ ^ p : ℝ) : ℂ) *
        f (g * (Matrix.isUnit_exp ((t : 𝕜) • X)).unit))
      ((locFactor s g : ℂ) * ((p * RCLike.re X.trace : ℝ) : ℂ) *
          f (g * (Matrix.isUnit_exp (((0 : ℝ) : 𝕜) • X)).unit) +
        (locFactor s g : ℂ) * ((‖(NormedSpace.exp (((0 : ℝ) : 𝕜) • X)).det‖ ^ p : ℝ) : ℂ) *
          lie (MonoidHom.id _) X f g) 0 :=
    (hφ.ofReal_comp.const_mul (locFactor s g : ℂ)).mul hL
  have hval : f (g * (Matrix.isUnit_exp (((0 : ℝ) : 𝕜) • X)).unit) = f g := by
    rw [isUnit_exp_zero_unit, mul_one]
  have hφ0 : ‖(NormedSpace.exp (((0 : ℝ) : 𝕜) • X)).det‖ ^ p = 1 := by simp
  simp only [lie]
  rw [hcurve, hd.deriv]
  simp only [locTwist_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, hval, hφ0, Complex.ofReal_one,
    mul_one]
  push_cast
  ring

/-- `x ↦ ‖det x‖^p` is smooth on the determinant-unit locus (a real power of `‖det x‖²`). -/
lemma contDiffOn_norm_det_rpow (p : ℝ) :
    ContDiffOn ℝ ∞ (fun x : Fin n → Fin n → 𝕜 => ‖(Matrix.of x).det‖ ^ p) {x | (Matrix.of x).det ≠ 0} := by
  intro x hx
  have e : (fun x : Fin n → Fin n → 𝕜 => ‖(Matrix.of x).det‖ ^ p) =
      fun x => (‖(Matrix.of x).det‖ ^ 2) ^ (p / 2) := by
    funext x
    rw [← Real.rpow_natCast, ← Real.rpow_mul (norm_nonneg _)]
    congr 1; push_cast; ring
  rw [e]
  refine (((contDiff_norm_sq 𝕜).comp (contDiff_det_pi (A := 𝕜) (n := n))).contDiffAt.rpow_const_of_ne
    ?_).contDiffWithinAt
  exact pow_ne_zero 2 (norm_ne_zero_iff.2 hx)

/-- `D_s` preserves the pinned local smoothness test. -/
lemma smoothAt_locTwist (s : ℝ) {f : GL (Fin n) 𝕜 → ℂ} (hf : SmoothAt (MonoidHom.id _) f) :
    SmoothAt (MonoidHom.id _) (locTwist s f) := by
  intro g
  obtain ⟨Φ, hΦ, hΦeq⟩ := hf g
  refine ⟨fun x => (locFactor s g : ℂ) * ((‖(Matrix.of x).det‖ ^ ((Module.finrank ℝ 𝕜 : ℝ) * s) : ℝ) : ℂ) * Φ x,
    ?_, fun h => ?_⟩
  · exact (contDiffOn_const.mul (Complex.ofRealCLM.contDiff.comp_contDiffOn (contDiffOn_norm_det_rpow _))).mul hΦ
  · have hh := hΦeq h
    rw [MonoidHom.id_apply] at hh
    rw [MonoidHom.id_apply, locTwist_apply, locFactor_mul, Complex.ofReal_mul, hh]
    rfl

end loc

/-! ### Principal series and discrete-series blocks -/

section ps

open ArchimedeanLanglandsParameter

variable {𝕜 : Type} [RCLike 𝕜] {n : ℕ}

lemma diag_ne_zero_of_triangular {b : GL (Fin n) 𝕜} (hb : (b : Matrix (Fin n) (Fin n) 𝕜).BlockTriangular id)
    (a : Fin n) : (b : Matrix (Fin n) (Fin n) 𝕜) a a ≠ 0 := by
  have h := det_ne_zero_GL b
  rw [Matrix.det_of_isUpperTriangular hb] at h
  exact (Finset.prod_ne_zero_iff.1 h) a (Finset.mem_univ a)

lemma locFactor_triangular (s : ℝ) {b : GL (Fin n) 𝕜}
    (hb : (b : Matrix (Fin n) (Fin n) 𝕜).BlockTriangular id) :
    locFactor s b = ∏ a, ‖(b : Matrix (Fin n) (Fin n) 𝕜) a a‖ ^ ((Module.finrank ℝ 𝕜 : ℝ) * s) := by
  rw [locFactor, Matrix.det_of_isUpperTriangular hb, norm_prod,
    prod_rpow_of_nonneg' _ _ (fun a _ => norm_nonneg _)]

/-- **`D_s` on principal series.** If `χ'_a(x) = χ_a(x) ‖x‖^{ds}` for `x ≠ 0`, then `D_s` maps
`principalSeries χ` into `principalSeries χ'`. The modular factors are unchanged; the diagonal
entries of an invertible triangular matrix are nonzero. -/
theorem locTwist_mem_principalSeries {χ χ' : Fin n → 𝕜 → ℂ} (s : ℝ)
    (hχ : ∀ a (x : 𝕜), x ≠ 0 → χ' a x = χ a x * ((‖x‖ ^ ((Module.finrank ℝ 𝕜 : ℝ) * s) : ℝ) : ℂ))
    {f : GL (Fin n) 𝕜 → ℂ} (hf : f ∈ principalSeries χ) : locTwist s f ∈ principalSeries χ' := by
  obtain ⟨hsm, hfd, heq⟩ := hf
  refine ⟨smoothAt_locTwist s hsm, ?_, fun b g hb => ?_⟩
  · have hset : {f' | ∃ k : GL (Fin n) 𝕜, k.val ∈ unitaryGroup (Fin n) 𝕜 ∧ f' = fun g => locTwist s f (g * k)} =
        (locTwistL s) '' {f' | ∃ k : GL (Fin n) 𝕜, k.val ∈ unitaryGroup (Fin n) 𝕜 ∧ f' = fun g => f (g * k)} := by
      ext f'
      constructor
      · rintro ⟨k, hk, rfl⟩
        exact ⟨fun g => f (g * k), ⟨k, hk, rfl⟩, (rt_locTwist_unitary s hk f).symm⟩
      · rintro ⟨_, ⟨k, hk, rfl⟩, rfl⟩
        exact ⟨k, hk, (rt_locTwist_unitary s hk f).symm⟩
    rw [hset, Submodule.span_image]
    infer_instance
  · have hprod : (∏ a, χ' a ((b : Matrix (Fin n) (Fin n) 𝕜) a a) *
        (‖(b : Matrix (Fin n) (Fin n) 𝕜) a a‖ : ℂ) ^ (Module.finrank ℝ 𝕜 * (((n : ℂ) - 1) / 2 - a.val))) =
        (∏ a, χ a ((b : Matrix (Fin n) (Fin n) 𝕜) a a) *
          (‖(b : Matrix (Fin n) (Fin n) 𝕜) a a‖ : ℂ) ^ (Module.finrank ℝ 𝕜 * (((n : ℂ) - 1) / 2 - a.val))) *
          ((locFactor s b : ℝ) : ℂ) := by
      rw [locFactor_triangular s hb, Complex.ofReal_prod, ← Finset.prod_mul_distrib]
      refine Finset.prod_congr rfl fun a _ => ?_
      rw [hχ a _ (diag_ne_zero_of_triangular hb a)]
      ring
    rw [locTwist_apply, locTwist_apply, heq b g hb, locFactor_mul, hprod, Complex.ofReal_mul]
    ring

lemma complexQuasiCharacter_add (l : ℤ) (u : ℂ) (s : ℝ) {z : ℂ} (hz : z ≠ 0) :
    complexQuasiCharacter l (u + s) z =
      complexQuasiCharacter l u z * ((‖z‖ ^ ((Module.finrank ℝ ℂ : ℝ) * s) : ℝ) : ℂ) := by
  simp only [complexQuasiCharacter, Complex.finrank_real_complex]
  have hz' : ((‖z‖ : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 hz)
  rw [mul_add, Complex.cpow_add _ _ hz', Complex.ofReal_cpow (norm_nonneg _)]
  push_cast
  ring

lemma realQuasiCharacter_add (e : ℕ) (v : ℂ) (s : ℝ) {x : ℝ} (hx : x ≠ 0) :
    realQuasiCharacter e (v + s) x =
      realQuasiCharacter e v x * ((‖x‖ ^ ((Module.finrank ℝ ℝ : ℝ) * s) : ℝ) : ℂ) := by
  simp only [realQuasiCharacter, Module.finrank_self, Nat.cast_one, one_mul, Real.norm_eq_abs]
  have hx' : ((|x| : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (abs_ne_zero.2 hx)
  rw [Complex.cpow_add _ _ hx', Complex.ofReal_cpow (abs_nonneg _)]
  ring

/-- **The prescribed block rotations are orthogonal.** With `P = E_aa + E_a'a'` and
`J = E_aa' - E_a'a` (`a ≠ a'`): `P² = P`, `J² = -P`, `PJ = JP = J`, `Pᵀ = P`, `Jᵀ = -J`. -/
lemma rotation_transpose_mul {a a' : Fin n} (h : a ≠ a') (c t : ℝ) (hct : c ^ 2 + t ^ 2 = 1) :
    (1 + (c - 1) • (single a a (1 : ℝ) + single a' a' 1) + t • (single a a' (1 : ℝ) - single a' a 1))ᵀ *
      (1 + (c - 1) • (single a a (1 : ℝ) + single a' a' 1) + t • (single a a' (1 : ℝ) - single a' a 1)) = 1 := by
  set P : Matrix (Fin n) (Fin n) ℝ := single a a 1 + single a' a' 1
  set J : Matrix (Fin n) (Fin n) ℝ := single a a' 1 - single a' a 1
  have hP2 : P * P = P := by simp [P, add_mul, mul_add, h, h.symm]
  have hJ2 : J * J = -P := by simp [J, P, sub_mul, mul_sub, h, h.symm]; abel
  have hPJ : P * J = J := by simp [P, J, add_mul, mul_sub, h, h.symm]
  have hJP : J * P = J := by simp [P, J, sub_mul, mul_add, h, h.symm]; abel
  have hPt : Pᵀ = P := by simp [P]
  have hJt : Jᵀ = -J := by simp [J]
  have hcoef : (c - 1) + (c - 1) + (c - 1) * (c - 1) + t * t = 0 := by linear_combination hct
  rw [Matrix.transpose_add, Matrix.transpose_add, Matrix.transpose_one, Matrix.transpose_smul,
    Matrix.transpose_smul, hPt, hJt]
  calc (1 + (c - 1) • P + t • -J) * (1 + (c - 1) • P + t • J)
      = 1 + ((c - 1) + (c - 1) + (c - 1) * (c - 1) + t * t) • P := by
        simp only [add_mul, mul_add, Matrix.one_mul, Matrix.mul_one, Matrix.smul_mul, Matrix.mul_smul,
          smul_neg, neg_mul, hP2, hJ2, hPJ, hJP, smul_smul]
        module
    _ = 1 := by rw [hcoef, zero_smul, add_zero]

lemma abs_det_rotation {a a' : Fin n} (h : a ≠ a') (r : GL (Fin n) ℝ) (θ : ℝ)
    (hr : (r : Matrix (Fin n) (Fin n) ℝ) = 1 + (Real.cos θ - 1) • (single a a 1 + single a' a' 1) +
      Real.sin θ • (single a a' 1 - single a' a 1)) :
    |(r : Matrix (Fin n) (Fin n) ℝ).det| = 1 := by
  have horth := rotation_transpose_mul h (Real.cos θ) (Real.sin θ) (by rw [add_comm]; exact Real.sin_sq_add_cos_sq θ)
  rw [← hr] at horth
  have hd := congrArg Matrix.det horth
  rw [Matrix.det_mul, Matrix.det_transpose, Matrix.det_one] at hd
  have : |(r : Matrix (Fin n) (Fin n) ℝ).det| * |(r : Matrix (Fin n) (Fin n) ℝ).det| = 1 := by
    rw [← abs_mul, hd, abs_one]
  nlinarith [abs_nonneg (r : Matrix (Fin n) (Fin n) ℝ).det]

/-- **Discrete-series block condition transports.** The left rotations have `|det| = 1`, so the
integrand at `r(θ) g` is multiplied by the constant `D_s(g)`, which leaves the integral. -/
theorem dsbc_locTwist {a a' : Fin n} (h : a ≠ a') (k : ℤ) (s : ℝ) {f : GL (Fin n) ℝ → ℂ}
    (hf : DiscreteSeriesBlockCondition a a' k f) : DiscreteSeriesBlockCondition a a' k (locTwist s f) := by
  intro r hr m g hm
  have hconst : ∀ θ, locTwist s f (r θ * g) = (locFactor s g : ℂ) * f (r θ * g) := fun θ => by
    have h1 : locFactor s (r θ) = 1 := by
      rw [locFactor, Real.norm_eq_abs, abs_det_rotation h (r θ) θ (hr θ), Real.one_rpow]
    rw [locTwist_apply, locFactor_mul, h1, one_mul]
  have hint : (fun θ : ℝ => locTwist s f (r θ * g) * Complex.exp (-(m * θ * Complex.I))) =
      fun θ => (locFactor s g : ℂ) * (f (r θ * g) * Complex.exp (-(m * θ * Complex.I))) := by
    funext θ; rw [hconst, mul_assoc]
  rw [hint, intervalIntegral.integral_const_mul, hf r hr m g hm, mul_zero]

end ps

/-! ### `Receives` transport -/

section receives

variable {F : Type} [Field F] [NumberField F] {n : ℕ} {𝕜 : Type} [RCLike 𝕜]

/-- **`Receives` transport.** Let `A` witness `P.Receives j M` along an allowed chart, with `M` a set
of smooth local functions, and let `D_s M ⊆ M'`, `D_{-s} M' ⊆ M`. Then `T_s ∘ A ∘ D_{-s}`, linear on
the whole space, witnesses `(T_s P).Receives j M'`. -/
theorem receives_twistRep (P : Rep F n) (s : ℝ) {w : InfinitePlace F} {e : w.Completion ≃+* 𝕜}
    (he : ChartIso w e) {M M' : Set (GL (Fin n) 𝕜 → ℂ)} (hMs : ∀ f ∈ M, SmoothAt (MonoidHom.id _) f)
    (h1 : ∀ f ∈ M, locTwist s f ∈ M') (h2 : ∀ f ∈ M', locTwist (-s) f ∈ M)
    (hR : P.Receives (infinitePlaceEmbedding w e) M) :
    (twistRep P s).Receives (infinitePlaceEmbedding w e) M' := by
  obtain ⟨A, ⟨f₀, hf₀M, hf₀W⟩, hA⟩ := hR
  set A' : (GL (Fin n) 𝕜 → ℂ) →ₗ[ℂ] AdelicFunction F n := (twistL s).comp (A.comp (locTwistL (-s)))
  have hA' : ∀ f, A' (locTwist s f) = twist s (A f) := fun f => by
    show twist s (A (locTwist (-s) (locTwist s f))) = _
    rw [locTwist_neg_locTwist]
  refine ⟨A', ⟨locTwist s f₀, h1 f₀ hf₀M, ?_⟩, fun f' hf' => ?_⟩
  · rw [hA']
    rintro ⟨y, hy, hye⟩
    exact hf₀W (twistL_injective s hye ▸ hy)
  · set f := locTwist (-s) f'
    have hfM : f ∈ M := h2 f' hf'
    have hf' : f' = locTwist s f := (locTwist_locTwist_neg s f').symm
    obtain ⟨hAV, hAk, hAX⟩ := hA f hfM
    rw [hf']
    refine ⟨⟨A f, hAV, (hA' f).symm⟩, fun k hk => ?_, fun X => ?_⟩
    · refine ⟨A (rt k f) - rt (infinitePlaceEmbedding w e k) (A f), hAk k hk, ?_⟩
      have hj : twistFactor s (infinitePlaceEmbedding w e k) = 1 := by
        rw [twistFactor_ipe he]; exact locFactor_unitary s hk
      show twist s _ = A' (rt k (locTwist s f)) - rt (infinitePlaceEmbedding w e k) (A' (locTwist s f))
      rw [rt_locTwist_unitary s hk, hA', hA', rt_twist, hj, Complex.ofReal_one, one_smul]
      funext g
      simp only [twist_apply, Pi.sub_apply]
      ring
    · refine ⟨A (lie (MonoidHom.id _) X f) - lie (infinitePlaceEmbedding w e) X (A f), hAX X, ?_⟩
      have hAs : SmFin (A f) := (P.aut _ hAV).toSmFin
      show twist s _ = A' (lie (MonoidHom.id _) X (locTwist s f)) -
        lie (infinitePlaceEmbedding w e) X (A' (locTwist s f))
      rw [lie_locTwist (hMs f hfM) s X, hA', hA', lie_twist he s hAs X, map_add, map_smul]
      funext g
      simp only [twist_apply, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      ring

end receives

/-! ### The quaternionic twist of parameters -/

section param

open ArchimedeanLanglandsParameter
open scoped Quaternion

variable {Γ : Subgroup ℍˣ} {V : Type} [AddCommMonoid V] [Module ℂ V] {n : ℕ}

lemma norm_coeComplex (z : ℂ) : ‖(z : ℍ)‖ = ‖z‖ := by
  have h1 : ‖(z : ℍ)‖ * ‖(z : ℍ)‖ = ‖z‖ * ‖z‖ := by
    rw [← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def', Quaternion.re_coeComplex,
      Quaternion.imI_coeComplex, Quaternion.imJ_coeComplex, Quaternion.imK_coeComplex, ← sq,
      ← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
    ring
  nlinarith [norm_nonneg (z : ℍ), norm_nonneg z]

lemma norm_quatJ : ‖(⟨0, 0, 1, 0⟩ : ℍ)‖ = 1 := by
  have h1 : ‖(⟨0, 0, 1, 0⟩ : ℍ)‖ * ‖(⟨0, 0, 1, 0⟩ : ℍ)‖ = 1 := by
    rw [← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']
    norm_num
  nlinarith [norm_nonneg (⟨0, 0, 1, 0⟩ : ℍ)]

lemma norm_unit_pos (x : Γ) : 0 < ‖((x : ℍˣ) : ℍ)‖ := norm_pos_iff.2 (x : ℍˣ).ne_zero

lemma tw_apply (s : ℝ) (ρ : Representation ℂ Γ V) (x : Γ) (v : V) :
    tw s ρ x v = ((‖((x : ℍˣ) : ℍ)‖ ^ (2 * s) : ℝ) : ℂ) • ρ x v := rfl

lemma tw_tw (s t : ℝ) (ρ : Representation ℂ Γ V) : tw s (tw t ρ) = tw (s + t) ρ := by
  refine MonoidHom.ext fun x => LinearMap.ext fun v => ?_
  show tw s (tw t ρ) x v = tw (s + t) ρ x v
  rw [tw_apply, tw_apply, tw_apply, smul_smul, ← Complex.ofReal_mul, ← Real.rpow_add (norm_unit_pos x)]
  congr 3
  ring

lemma tw_zero (ρ : Representation ℂ Γ V) : tw 0 ρ = ρ := by
  refine MonoidHom.ext fun x => LinearMap.ext fun v => ?_
  show tw 0 ρ x v = ρ x v
  rw [tw_apply, mul_zero, Real.rpow_zero, Complex.ofReal_one, one_smul]

/-- **Weil side:** the same basis and weights `l`, with `u ↦ u + s`. On `z ∈ ℂ^×` the pinned scalar is
`|z|^{2s}`, which shifts the complex quasi-character by `s`. The real-part order is unchanged. -/
lemma isOrderedWeightBasis_tw {ρ : Representation ℂ Γ V} {b : Module.Basis (Fin n) ℂ V} {l : Fin n → ℤ}
    {u : Fin n → ℂ} (h : IsOrderedWeightBasis ρ b l u) (s : ℝ) :
    IsOrderedWeightBasis (tw s ρ) b l (fun a => u a + s) := by
  refine ⟨fun x z a hx => ?_, fun a a' haa => ?_⟩
  · have hz : z ≠ 0 := by
      rintro rfl
      have := (x : ℍˣ).ne_zero
      rw [hx] at this
      exact this (by ext <;> simp)
    rw [tw_apply, h.1 x z a hx, smul_smul, complexQuasiCharacter_add (l a) (u a) s hz, hx, norm_coeComplex,
      Complex.finrank_real_complex]
    push_cast
    ring_nf
  · show (u a' + s).re ≤ (u a + s).re
    simp only [Complex.add_re, Complex.ofReal_re]
    linarith [h.2 haa]

end param

/-! ### `IsComplexParameterOf`, `IsRealParameterOf`, `RecAt` -/

section recat

open ArchimedeanLanglandsParameter
open scoped Quaternion

variable {F : Type} [Field F] [NumberField F] {n : ℕ} {Γ : Subgroup ℍˣ}

/-- **Complex places.** -/
theorem isComplexParameterOf_twist (P : Rep F n) (s : ℝ) {w : InfinitePlace F} {ch : w.Completion ≃+* ℂ}
    (hch : ChartIso w ch) {ρ : Representation ℂ Γ (Fin n → ℂ)}
    (h : IsComplexParameterOf (P.Receives (infinitePlaceEmbedding w ch)) ρ) :
    IsComplexParameterOf ((twistRep P s).Receives (infinitePlaceEmbedding w ch)) (tw s ρ) := by
  obtain ⟨b, l, u, hb, hR⟩ := h
  refine ⟨b, l, fun a => u a + s, isOrderedWeightBasis_tw hb s, ?_⟩
  refine receives_twistRep P s hch (fun f hf => hf.1) (fun f hf => ?_) (fun f hf => ?_) hR
  · exact locTwist_mem_principalSeries s (fun a z hz => complexQuasiCharacter_add (l a) (u a) s hz) hf
  · refine locTwist_mem_principalSeries (-s) (fun a z hz => ?_) hf
    have := complexQuasiCharacter_add (l a) (u a + s) (-s) hz
    rwa [show u a + (s : ℂ) + ((-s : ℝ) : ℂ) = u a by push_cast; ring] at this

/-- **Real places.** Same basis, weights, signs `e` and quaternion `j` (norm one); `u ↦ u + s`. -/
theorem isRealParameterOf_twist (P : Rep F n) (s : ℝ) {w : InfinitePlace F} {ch : w.Completion ≃+* ℝ}
    (hch : ChartIso w ch) {ρ : Representation ℂ Γ (Fin n → ℂ)}
    (h : IsRealParameterOf (P.Receives (infinitePlaceEmbedding w ch)) ρ) :
    IsRealParameterOf ((twistRep P s).Receives (infinitePlaceEmbedding w ch)) (tw s ρ) := by
  obtain ⟨b, l, u, ep, x, hx, hb, hcond, hR⟩ := h
  have htx : ∀ v, tw s ρ x v = ρ x v := fun v => by
    rw [tw_apply, hx, norm_quatJ, Real.one_rpow, Complex.ofReal_one, one_smul]
  have hne : ∀ a a' : Fin n, a'.val = a.val + 1 → a ≠ a' := fun a a' ha hEq => by
    rw [hEq] at ha; omega
  refine ⟨b, l, fun a => u a + s, ep, x, hx, isOrderedWeightBasis_tw hb s, fun a => ?_, ?_⟩
  · obtain ⟨h0, hpos, hneg⟩ := hcond a
    refine ⟨fun hl => by rw [htx]; exact h0 hl, fun hl => ?_, hneg⟩
    obtain ⟨a', ha', hρ, hodd⟩ := hpos hl
    exact ⟨a', ha', by rw [htx]; exact hρ, hodd⟩
  · refine receives_twistRep P s hch (fun f hf => hf.1.1) ?_ ?_ hR
    · intro f hf
      refine ⟨?_, fun a a' ha hl => dsbc_locTwist (hne a a' ha) (l a) s (hf.2 a a' ha hl)⟩
      refine locTwist_mem_principalSeries s (fun a y hy => ?_) hf.1
      have := realQuasiCharacter_add (ep a) (u a + (l a : ℂ) / 2) s hy
      rwa [show u a + (l a : ℂ) / 2 + (s : ℂ) = u a + s + (l a : ℂ) / 2 by ring] at this
    · intro f hf
      refine ⟨?_, fun a a' ha hl => dsbc_locTwist (hne a a' ha) (l a) (-s) (hf.2 a a' ha hl)⟩
      refine locTwist_mem_principalSeries (-s) (fun a y hy => ?_) hf.1
      have := realQuasiCharacter_add (ep a) (u a + s + (l a : ℂ) / 2) (-s) hy
      rwa [show u a + (s : ℂ) + (l a : ℂ) / 2 + ((-s : ℝ) : ℂ) = u a + (l a : ℂ) / 2 by push_cast; ring] at this

/-- **`RecAt` transport**, at every pinned chart: every real chart and every continuous complex
chart extending `τ`. -/
theorem recAt_twistRep (P : Rep F n) (s : ℝ) (τ : F →+* ℂ)
    (a : Representation ℂ (ArchimedeanLanglandsParameter.W τ) (Fin n → ℂ)) (h : P.RecAt τ a) :
    (twistRep P s).RecAt τ (tw s a) :=
  ⟨fun ch => isRealParameterOf_twist P s (chartIso_real _ ch) (h.1 ch),
    fun ch hch hτ => isComplexParameterOf_twist P s (chartIso_complex _ ch hch) (h.2 ch hch hτ)⟩

/-- **`RecAt`, converse** via `T_{-s}` on the representation and `tw (-s)` on the parameter. -/
theorem recAt_of_twistRep (P : Rep F n) (s : ℝ) (τ : F →+* ℂ)
    (a : Representation ℂ (ArchimedeanLanglandsParameter.W τ) (Fin n → ℂ))
    (h : (twistRep P s).RecAt τ (tw s a)) : P.RecAt τ a := by
  have := recAt_twistRep (twistRep P s) (-s) τ (tw s a) h
  rwa [twistRep_neg, tw_tw, neg_add_cancel, tw_zero] at this

theorem recAt_twistRep_iff (P : Rep F n) (s : ℝ) (τ : F →+* ℂ)
    (a : Representation ℂ (ArchimedeanLanglandsParameter.W τ) (Fin n → ℂ)) :
    P.RecAt τ a ↔ (twistRep P s).RecAt τ (tw s a) :=
  ⟨recAt_twistRep P s τ a, recAt_of_twistRep P s τ a⟩

end recat

/-! ### All-place families and `Rep.Rec` -/

section rec

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-- **The all-place twisted family.** Finite parts from `twistFam` (`rec` of the local norm twists);
archimedean parts `tw s (φ.inf τ)`. This is a new family: `twistFam.inf` is not reused. -/
def twistFamAll (rec : Rec) {P : Rep F n} {φ : Fam F n} (hφ : P.RecFin rec φ) (s : ℝ) : Fam F n where
  fin v := (twistFam rec hφ s).fin v
  inf τ := ArchimedeanLanglandsParameter.tw s (φ.inf τ)

/-- **`Rec` transport for any supplied family** with `WD.IsNormTwist` at finite places and the
literal `tw` at infinity. -/
theorem rec_twistRep_of {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (s : ℝ) {φ ψ : Fam F n}
    (hφ : P.Rec rec φ) (hfin : ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s)
    (hinf : ∀ τ, ψ.inf τ = ArchimedeanLanglandsParameter.tw s (φ.inf τ)) : (twistRep P s).Rec rec ψ :=
  ⟨recFin_twistRep_of_isNormTwist hA hL P s hφ.1 hfin, fun τ => by
    rw [hinf τ]; exact recAt_twistRep P s τ _ (hφ.2 τ)⟩

/-- **`Rec`, converse.** -/
theorem rec_of_twistRep {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (s : ℝ) {φ ψ : Fam F n}
    (h : (twistRep P s).Rec rec ψ) (hfin : ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s)
    (hinf : ∀ τ, ψ.inf τ = ArchimedeanLanglandsParameter.tw s (φ.inf τ)) : P.Rec rec φ :=
  ⟨recFin_of_twistRep hA hL P s h.1 hfin, fun τ => recAt_of_twistRep P s τ _ (by rw [← hinf τ]; exact h.2 τ)⟩

/-- **`Rec` equivalence.** -/
theorem rec_twistRep_iff {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (s : ℝ) {φ ψ : Fam F n}
    (hfin : ∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s)
    (hinf : ∀ τ, ψ.inf τ = ArchimedeanLanglandsParameter.tw s (φ.inf τ)) :
    P.Rec rec φ ↔ (twistRep P s).Rec rec ψ :=
  ⟨fun h => rec_twistRep_of hA hL P s h hfin hinf, fun h => rec_of_twistRep hA hL P s h hfin hinf⟩

/-- **Existence**, with the new all-place family `twistFamAll`. -/
theorem exists_rec_twistRep {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (s : ℝ) {φ : Fam F n}
    (hφ : P.Rec rec φ) :
    ∃ ψ : Fam F n, (twistRep P s).Rec rec ψ ∧ (∀ v, (φ.fin v).IsNormTwist (ψ.fin v) s) ∧
      ∀ τ, ψ.inf τ = ArchimedeanLanglandsParameter.tw s (φ.inf τ) :=
  ⟨twistFamAll rec hφ.1 s, rec_twistRep_of hA hL P s hφ (twistFam_isNormTwist hA hL hφ.1 s) fun _ => rfl,
    twistFam_isNormTwist hA hL hφ.1 s, fun _ => rfl⟩

end rec

end PGLDecorated

end
