import PGLDecorated.TwistCore

/-!
# The real determinant twist of a pinned `Rep`

Reference: `PGL-TWIST-COLUMN-DERIVATIVE.md`, "From the chart to a representation" and "Remaining
checks", and §5 of `PGL-PINNED-CENTRAL-BRIDGE.md` (`18efacea`).

For a pinned `Rep` `P` and real `s`, both spaces are transported: `V ↦ T_s V`, `W ↦ T_s W`, with
inverse `T_{-s}`.
* **`IsAut`** of `T_s f`, `f ∈ V`, field by field:
  - `level`: the stabilizer contains the old one intersected with the open set of `k` whose
    determinant and inverse determinant are integral everywhere (`intDetSet`, open by
    `RestrictedProduct.isOpen_forall_mem`); there `‖det k‖_f = 1`;
  - `smooth`: the chart is `D_s(g) · N_∞(det x)^s · Φ(x)`, smooth on the determinant-unit locus;
    `N_∞(y)^s` is a product of real powers of the positive squared moduli `normAtPlace² `;
  - `compactFinite`: unitary determinants have modulus one at every place;
  - `inv`: the principal product formula;
  - `centreFinite`: the witness is `T_s(U ⊓ V)`, **not** `T_s U`, using `capelli_twist`;
  - `growth`: `N_∞(det h)^s ≤ (n!)^{d|s|} H^{⌈n d |s|⌉}`, using `h` and `h⁻¹` (`H = height h`).
* **`Stable`** transports along `T_s` for any subspace of smooth functions (`stable_map_twist`).
* **`IrrSub`**: stability in both directions, then irreducibility.
* **Central action**: `CentralBy P Ω ⇒ CentralBy (P.twist s) (Ω · |·|^{n s})`.

Family transport (`Rep.Rec`, `Loc`, `RecAt`) and spectral labels are **not** treated here.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField NumberField.InfinitePlace NumberField.InfinitePlace.Completion IsDedekindDomain Filter Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence MainClauses.ArithmeticGeometry
open NumberField.mixedEmbedding (normAtPlace)
open scoped Topology

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-! ### Finite level -/

/-- `|det fai(k)|_𝔸 = ‖det k‖_f`. -/
lemma detAbs_fai (k : GL (Fin n) (FiniteAdeleRingOf F)) :
    detAbs (finiteAdelicInclusion k) = finNorm (Matrix.GeneralLinearGroup.det k) := by
  have h1 : ((finiteAdelicInclusion k : G F n) : Matrix (Fin n) (Fin n) (Ad F)).det.1 = 1 := by
    rw [finiteAdelicInclusion_eq]
    exact det_emb_of_comp_zero (finIncl F) (RingHom.fst (InfiniteAdeleRing F) (FiniteAdeleRingOf F))
      (fun _ => rfl) k
  have h2 : ((finiteAdelicInclusion k : G F n) : Matrix (Fin n) (Fin n) (Ad F)).det.2 =
      (k : Matrix (Fin n) (Fin n) (FiniteAdeleRingOf F)).det := by
    rw [finiteAdelicInclusion_eq]
    exact det_emb_of_comp (finIncl F) (RingHom.snd (InfiniteAdeleRing F) (FiniteAdeleRingOf F))
      (RingHom.id _) (fun _ => rfl) k
  rw [detAbs, Matrix.GeneralLinearGroup.val_det_apply, adelicAbs_eq_mul, h1, h2]
  have h3 : (∏ w : InfinitePlace F, ‖(1 : InfiniteAdeleRing F) w‖ ^ w.mult) = 1 :=
    Finset.prod_eq_one fun w _ => by
      rw [show (1 : InfiniteAdeleRing F) w = 1 from rfl, norm_one, one_pow]
  rw [h3, one_mul]
  rfl

variable (F n) in
/-- Finite `k` with determinant and inverse determinant integral at every place. -/
def intDetSet : Set (GL (Fin n) (FiniteAdeleRingOf F)) :=
  {k | (∀ v : Pl F, (k : Matrix (Fin n) (Fin n) (FiniteAdeleRingOf F)).det v ∈ v.adicCompletionIntegers F) ∧
    ∀ v : Pl F, ((k⁻¹ : GL (Fin n) (FiniteAdeleRingOf F)) : Matrix (Fin n) (Fin n) (FiniteAdeleRingOf F)).det v ∈
      v.adicCompletionIntegers F}

lemma isOpen_intDetSet : IsOpen (intDetSet F n) := by
  have hA : IsOpen {f : FiniteAdeleRingOf F | ∀ v : Pl F, f v ∈ v.adicCompletionIntegers F} :=
    RestrictedProduct.isOpen_forall_mem (fun v : Pl F => Valued.isOpen_valuationSubring _)
  exact (hA.preimage (Continuous.matrix_det Units.continuous_val)).inter
    (hA.preimage (Continuous.matrix_det Units.continuous_coe_inv))

lemma one_mem_intDetSet : (1 : GL (Fin n) (FiniteAdeleRingOf F)) ∈ intDetSet F n := by
  refine ⟨fun v => ?_, fun v => ?_⟩
  · rw [Units.val_one, Matrix.det_one]; exact (v.adicCompletionIntegers F).one_mem
  · rw [inv_one, Units.val_one, Matrix.det_one]; exact (v.adicCompletionIntegers F).one_mem

lemma finNorm_det_of_mem {k : GL (Fin n) (FiniteAdeleRingOf F)} (hk : k ∈ intDetSet F n) :
    finNorm (Matrix.GeneralLinearGroup.det k) = 1 := by
  refine finprod_eq_one_of_forall_eq_one fun v => ?_
  set x := (k : Matrix (Fin n) (Fin n) (FiniteAdeleRingOf F)).det v
  set y := ((k⁻¹ : GL (Fin n) (FiniteAdeleRingOf F)) : Matrix (Fin n) (Fin n) (FiniteAdeleRingOf F)).det v
  have hxy : x * y = 1 := by
    have h : (k : Matrix (Fin n) (Fin n) (FiniteAdeleRingOf F)).det *
        ((k⁻¹ : GL (Fin n) (FiniteAdeleRingOf F)) : Matrix (Fin n) (Fin n) (FiniteAdeleRingOf F)).det = 1 := by
      rw [← Matrix.det_mul, ← Units.val_mul, mul_inv_cancel, Units.val_one, Matrix.det_one]
    exact congrArg (fun z : FiniteAdeleRingOf F => z v) h
  have hx : ‖x‖ ≤ 1 := Valued.toNormedField.norm_le_one_iff.2 (hk.1 v)
  have hy : ‖y‖ ≤ 1 := Valued.toNormedField.norm_le_one_iff.2 (hk.2 v)
  have hn : ‖x‖ * ‖y‖ = 1 := by rw [← norm_mul, hxy, norm_one]
  show ‖x‖ = 1
  nlinarith [norm_nonneg x, norm_nonneg y]

/-- The finite stabilizer of `φ`, as a subgroup. -/
def finStab (φ : AdelicFunction F n) : Subgroup (GL (Fin n) (FiniteAdeleRingOf F)) where
  carrier := {k | rt (finiteAdelicInclusion k) φ = φ}
  mul_mem' := fun {a b} ha hb => by
    simp only [Set.mem_ofPred_eq] at *
    rw [map_mul, rt_mul, hb, ha]
  one_mem' := by simp only [Set.mem_ofPred_eq, map_one, rt_one']
  inv_mem' := fun {a} ha => by
    simp only [Set.mem_ofPred_eq] at *
    calc rt (finiteAdelicInclusion a⁻¹) φ = rt (finiteAdelicInclusion a⁻¹) (rt (finiteAdelicInclusion a) φ) := by
          rw [ha]
    _ = φ := by rw [← rt_mul, ← map_mul, inv_mul_cancel, map_one, rt_one']

/-- **Level.** The stabilizer of `T_s φ` contains `stab(φ) ∩ intDetSet`, so it is open. -/
theorem level_twist {φ : AdelicFunction F n} (hφ : SmFin φ) (s : ℝ) :
    IsOpen {k | rt (finiteAdelicInclusion k) (twist s φ) = twist s φ} := by
  have hsub : ({k | rt (finiteAdelicInclusion k) φ = φ} : Set _) ∩ intDetSet F n ⊆
      (finStab (twist s φ) : Set (GL (Fin n) (FiniteAdeleRingOf F))) := by
    rintro k ⟨hk1, hk2⟩
    show rt (finiteAdelicInclusion k) (twist s φ) = twist s φ
    rw [rt_twist, twistFactor, detAbs_fai, finNorm_det_of_mem hk2, Real.one_rpow, Complex.ofReal_one,
      one_smul]
    rw [show rt (finiteAdelicInclusion k) φ = φ from hk1]
  have hnhds : (finStab (twist s φ) : Set (GL (Fin n) (FiniteAdeleRingOf F))) ∈
      𝓝 (1 : GL (Fin n) (FiniteAdeleRingOf F)) :=
    Filter.mem_of_superset ((hφ.level.inter isOpen_intDetSet).mem_nhds
      ⟨(finStab φ).one_mem, one_mem_intDetSet⟩) hsub
  exact (finStab (twist s φ)).isOpen_of_mem_nhds hnhds

/-! ### Unitary determinants, compact finiteness, rational invariance -/

omit [NumberField F] in
lemma norm_eq_one_of_star_mul_self {K : Type} [NormedField K] [StarRing K] [NormedStarGroup K] {x : K}
    (h : star x * x = 1) : ‖x‖ = 1 := by
  have h1 : ‖x‖ * ‖x‖ = 1 := by
    have e : ‖star x * x‖ = ‖x‖ * ‖x‖ := by rw [norm_mul, norm_star]
    rw [← e, h, norm_one]
  nlinarith [norm_nonneg x]

lemma detAbs_jArch_unitary {k : GL (Fin n) (InfiniteAdeleSpace F)}
    (hk : k ∈ UnitaryMatrices n (InfiniteAdeleSpace F)) : detAbs (jArch k) = 1 := by
  rw [detAbs_jArch, mixedEmbedding.norm_apply]
  have hu := Matrix.det_of_mem_unitary hk
  have hsd := Unitary.star_mul_self_of_mem hu
  refine Finset.prod_eq_one fun w _ => ?_
  by_cases hw : w.IsReal
  · rw [mixedEmbedding.normAtPlace_apply_of_isReal hw]
    have := congrArg (fun z : InfiniteAdeleSpace F => z.1 ⟨w, hw⟩) hsd
    rw [norm_eq_one_of_star_mul_self (K := ℝ) this, one_pow]
  · have hc := not_isReal_iff_isComplex.1 hw
    rw [mixedEmbedding.normAtPlace_apply_of_isComplex hc]
    have := congrArg (fun z : InfiniteAdeleSpace F => z.2 ⟨w, hc⟩) hsd
    rw [norm_eq_one_of_star_mul_self (K := ℂ) this, one_pow]

lemma rt_jArch_unitary_twist (s : ℝ) {k : GL (Fin n) (InfiniteAdeleSpace F)}
    (hk : k ∈ UnitaryMatrices n (InfiniteAdeleSpace F)) (φ : AdelicFunction F n) :
    rt (jArch k) (twist s φ) = twist s (rt (jArch k) φ) := by
  rw [rt_twist, twistFactor, detAbs_jArch_unitary hk, Real.one_rpow, Complex.ofReal_one, one_smul]

/-- **Compact finiteness.** The unitary translates of `T_s φ` are the `T_s`-image of those of `φ`. -/
theorem compactFinite_twist {φ : AdelicFunction F n} (hφ : SmFin φ) (s : ℝ) :
    FiniteDimensional ℂ (Submodule.span ℂ {ψ | ∃ k ∈ UnitaryMatrices n (InfiniteAdeleSpace F),
      ψ = rt (jArch k) (twist s φ)}) := by
  have hset : {ψ | ∃ k ∈ UnitaryMatrices n (InfiniteAdeleSpace F), ψ = rt (jArch k) (twist s φ)} =
      (twistL s) '' {ψ | ∃ k ∈ UnitaryMatrices n (InfiniteAdeleSpace F), ψ = rt (jArch k) φ} := by
    ext ψ
    constructor
    · rintro ⟨k, hk, rfl⟩
      exact ⟨rt (jArch k) φ, ⟨k, hk, rfl⟩, (rt_jArch_unitary_twist s hk φ).symm⟩
    · rintro ⟨_, ⟨k, hk, rfl⟩, rfl⟩
      exact ⟨k, hk, (rt_jArch_unitary_twist s hk φ).symm⟩
  rw [hset, Submodule.span_image]
  have := hφ.compactFinite
  infer_instance

/-- **Rational invariance**, by the principal product formula. -/
theorem inv_twist {φ : AdelicFunction F n} (hφ : IsAut φ) (s : ℝ) (γ : GL (Fin n) F) (g : G F n) :
    twist s φ (GeneralLinearGroup.map (algebraMap F (Ad F)) γ * g) = twist s φ g := by
  rw [twist_rat, hφ.inv]
  rfl

/-! ### The Capelli witness `T_s(U ⊓ V)` -/

/-- **Centre finiteness.** For `f ∈ P.V` with pinned witness `U`, the witness for `T_s f` is
`T_s(U ⊓ V)`: it contains `T_s f` and is stable under every complete Capelli operator, by
`capelli_twist` and Lie stability of `V`. -/
theorem centreFinite_twist (P : Rep F n) {f : AdelicFunction F n} (hf : f ∈ P.V) (s : ℝ) :
    ∃ U : Submodule ℂ (AdelicFunction F n), FiniteDimensional ℂ U ∧ twist s f ∈ U ∧
      AtInf fun _ _ j => ∀ u, ∀ ψ ∈ U, capelli j u ψ ∈ U := by
  obtain ⟨U, hUfd, hfU, hU⟩ := (P.aut f hf).centreFinite
  have : FiniteDimensional ℂ (U ⊓ P.V : Submodule ℂ (AdelicFunction F n)) :=
    Submodule.finiteDimensional_inf_left _ _
  refine ⟨(U ⊓ P.V).map (twistL s), inferInstance, ⟨f, ⟨hfU, hf⟩, rfl⟩,
    fun w => ⟨fun e u ψ' hψ' => ?_, fun e he u ψ' hψ' => ?_⟩⟩
  · obtain ⟨ψ, ⟨hψU, hψV⟩, rfl⟩ := hψ'
    refine ⟨capelli (infinitePlaceEmbedding w e) (u + s) ψ,
      ⟨(hU w).1 e (u + s) ψ hψU, capelli_mem w e (lieStable_V_real P w e) _ hψV⟩, ?_⟩
    exact (capelli_twist w e (chartIso_real w e) s (smFin_V P) (lieStable_V_real P w e) u hψV).symm
  · obtain ⟨ψ, ⟨hψU, hψV⟩, rfl⟩ := hψ'
    refine ⟨capelli (infinitePlaceEmbedding w e) (u + s) ψ,
      ⟨(hU w).2 e he (u + s) ψ hψU, capelli_mem w e (lieStable_V_complex P w e he) _ hψV⟩, ?_⟩
    exact (capelli_twist w e (chartIso_complex w e he) s (smFin_V P) (lieStable_V_complex P w e he) u
      hψV).symm

/-! ### Stability transports -/

/-- **`Stable` transports along `T_s`**, for any subspace of smooth functions. -/
theorem stable_map_twist {U : Submodule ℂ (AdelicFunction F n)} (hUs : ∀ φ ∈ U, SmFin φ)
    (hU : Stable U) (s : ℝ) : Stable (U.map (twistL s)) := by
  rintro _ ⟨ψ, hψ, rfl⟩
  obtain ⟨hlie, hunit, hfin⟩ := hU ψ hψ
  refine ⟨fun w => ⟨fun e X => ?_, fun e he X => ?_⟩, fun k hk => ?_, fun h => ?_⟩
  · exact ⟨_, U.add_mem ((hlie w).1 e X) (U.smul_mem _ hψ),
      (lie_twist (chartIso_real w e) s (hUs ψ hψ) X).symm⟩
  · exact ⟨_, U.add_mem ((hlie w).2 e he X) (U.smul_mem _ hψ),
      (lie_twist (chartIso_complex w e he) s (hUs ψ hψ) X).symm⟩
  · exact ⟨rt (jArch k) ψ, hunit k hk, (rt_jArch_unitary_twist s hk ψ).symm⟩
  · refine ⟨(twistFactor s (finiteAdelicInclusion h) : ℂ) • rt (finiteAdelicInclusion h) ψ,
      U.smul_mem _ (hfin h), ?_⟩
    show _ = rt (finiteAdelicInclusion h) (twist s ψ)
    rw [map_smul, rt_twist]
    rfl

/-! ### The smooth chart -/

section smooth

open scoped ContDiff

omit [NumberField F] in
lemma prod_rpow_of_nonneg' {ι : Type} (t : Finset ι) (f : ι → ℝ) (hf : ∀ i ∈ t, 0 ≤ f i) (r : ℝ) :
    (∏ i ∈ t, f i) ^ r = ∏ i ∈ t, f i ^ r := by
  induction t using Finset.induction_on with
  | empty => simp
  | insert a t ha ih =>
    rw [Finset.prod_insert ha, Finset.prod_insert ha,
      Real.mul_rpow (hf a (Finset.mem_insert_self a t)) (Finset.prod_nonneg fun i hi => hf i (Finset.mem_insert_of_mem hi)),
      ih fun i hi => hf i (Finset.mem_insert_of_mem hi)]

/-- `det` on `Fin n → Fin n → A` is smooth, for a normed commutative `ℝ`-algebra `A`. -/
lemma contDiff_det_pi {A : Type} [NormedCommRing A] [NormedAlgebra ℝ A] :
    ContDiff ℝ ∞ (fun x : Fin n → Fin n → A => (Matrix.of x).det) := by
  have e : (fun x : Fin n → Fin n → A => (Matrix.of x).det) =
      fun x => ∑ σ : Equiv.Perm (Fin n), ((σ.sign : ℤ) : A) * ∏ i, x (σ i) i := by
    funext x
    rw [Matrix.det_apply]
    refine Finset.sum_congr rfl fun σ _ => ?_
    rw [Units.smul_def, zsmul_eq_mul]
    rfl
  rw [e]
  refine ContDiff.sum fun σ _ => contDiff_const.mul (contDiff_prod fun i _ => ?_)
  exact ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin n => A) i).comp
    (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin n => Fin n → A) (σ i))).contDiff

/-- `normAtPlace w y ²` is smooth in `y` (a squared real or complex modulus). -/
lemma contDiff_normAtPlace_sq (w : InfinitePlace F) :
    ContDiff ℝ ∞ (fun y : mixedEmbedding.mixedSpace F => normAtPlace w y ^ 2) := by
  by_cases hw : w.IsReal
  · have e : (fun y : mixedEmbedding.mixedSpace F => normAtPlace w y ^ 2) = fun y => ‖y.1 ⟨w, hw⟩‖ ^ 2 :=
      funext fun y => by rw [mixedEmbedding.normAtPlace_apply_of_isReal hw]
    rw [e]
    exact (contDiff_norm_sq ℝ).comp ((contDiff_apply ℝ ℝ (⟨w, hw⟩ : {w : InfinitePlace F // w.IsReal})).comp
      contDiff_fst)
  · have hc := not_isReal_iff_isComplex.1 hw
    have e : (fun y : mixedEmbedding.mixedSpace F => normAtPlace w y ^ 2) = fun y => ‖y.2 ⟨w, hc⟩‖ ^ 2 :=
      funext fun y => by rw [mixedEmbedding.normAtPlace_apply_of_isComplex hc]
    rw [e]
    exact (contDiff_norm_sq ℝ).comp ((contDiff_apply ℝ ℂ (⟨w, hc⟩ : {w : InfinitePlace F // w.IsComplex})).comp
      contDiff_snd)

/-- `N_∞(y)^s = ∏_w (normAtPlace w y²)^{mult w · s / 2}`, a product of real powers of squared moduli. -/
lemma mixedNorm_rpow (y : mixedEmbedding.mixedSpace F) (s : ℝ) :
    mixedEmbedding.norm y ^ s = ∏ w, (normAtPlace w y ^ 2) ^ ((w.mult : ℝ) * s / 2) := by
  rw [mixedEmbedding.norm_apply, prod_rpow_of_nonneg' _ _ (fun w _ => pow_nonneg (mixedEmbedding.normAtPlace_nonneg w y) _)]
  refine Finset.prod_congr rfl fun w _ => ?_
  rw [← Real.rpow_natCast, ← Real.rpow_mul (mixedEmbedding.normAtPlace_nonneg w y), ← Real.rpow_natCast,
    ← Real.rpow_mul (mixedEmbedding.normAtPlace_nonneg w y)]
  congr 1
  push_cast
  ring

lemma contDiffAt_mixedNorm_det_rpow (s : ℝ) {x : Fin n → Fin n → mixedEmbedding.mixedSpace F}
    (hx : IsUnit (Matrix.of x).det) :
    ContDiffAt ℝ ∞ (fun x : Fin n → Fin n → mixedEmbedding.mixedSpace F =>
      mixedEmbedding.norm (Matrix.of x).det ^ s) x := by
  have e : (fun x : Fin n → Fin n → mixedEmbedding.mixedSpace F => mixedEmbedding.norm (Matrix.of x).det ^ s) =
      fun x => ∏ w, (normAtPlace w (Matrix.of x).det ^ 2) ^ ((w.mult : ℝ) * s / 2) :=
    funext fun x => mixedNorm_rpow _ s
  rw [e]
  refine contDiffAt_prod fun w _ => ?_
  refine ContDiffAt.rpow_const_of_ne
    ((contDiff_normAtPlace_sq w).comp (contDiff_det_pi (n := n))).contDiffAt ?_
  exact pow_ne_zero 2 (hx.map (normAtPlace w)).ne_zero

/-- **Smooth chart.** The chart of `T_s φ` at `g` is `D_s(g) · N_∞(det x)^s · Φ(x)`. -/
theorem smooth_twist {φ : AdelicFunction F n} (hφ : SmFin φ) (s : ℝ) (g : G F n) :
    ∃ Φ : (Fin n → Fin n → InfiniteAdeleSpace F) → ℂ, ContDiffOn ℝ ∞ Φ {x | IsUnit (Matrix.of x).det} ∧
      ∀ h, twist s φ (g * jArch h) = Φ h.val := by
  obtain ⟨Φ, hΦ, hΦeq⟩ := hφ.smooth g
  refine ⟨fun x => (twistFactor s g : ℂ) * ((mixedEmbedding.norm (Matrix.of x).det ^ s : ℝ) : ℂ) * Φ x,
    ?_, fun h => ?_⟩
  · refine (contDiffOn_const.mul ?_).mul hΦ
    intro x hx
    exact (Complex.ofRealCLM.contDiff.contDiffAt.comp x (contDiffAt_mixedNorm_det_rpow s hx)).contDiffWithinAt
  · have e1 : twistFactor s (jArch h) =
        mixedEmbedding.norm (h : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)).det ^ s := by
      rw [twistFactor, detAbs_jArch]
    rw [twist_apply, twistFactor_mul, e1, hΦeq, Complex.ofReal_mul]
    rfl

end smooth

/-! ### Growth -/

section growth

/-- `‖det A‖ ≤ n! B^n` when every entry has norm at most `B`. -/
lemma norm_det_le {K : Type} [NormedField K] (A : Matrix (Fin n) (Fin n) K) {B : ℝ} (_hB0 : 0 ≤ B)
    (hB : ∀ a b, ‖A a b‖ ≤ B) : ‖A.det‖ ≤ n.factorial * B ^ n := by
  rw [Matrix.det_apply]
  calc ‖∑ σ : Equiv.Perm (Fin n), σ.sign • ∏ i, A (σ i) i‖
      ≤ ∑ σ : Equiv.Perm (Fin n), ‖σ.sign • ∏ i, A (σ i) i‖ := norm_sum_le _ _
    _ ≤ ∑ _σ : Equiv.Perm (Fin n), B ^ n := Finset.sum_le_sum fun σ _ => by
        have hs : ‖σ.sign • ∏ i, A (σ i) i‖ = ‖∏ i, A (σ i) i‖ := by
          rcases Int.units_eq_one_or σ.sign with h | h <;> rw [h] <;> simp
        rw [hs, norm_prod]
        calc ∏ i, ‖A (σ i) i‖ ≤ ∏ _i : Fin n, B :=
              Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) fun i _ => hB _ _
          _ = B ^ n := by rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin]
    _ = n.factorial * B ^ n := by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_perm, Fintype.card_fin, nsmul_eq_mul]

lemma norm_entry_le_height (h : GL (Fin n) (InfiniteAdeleSpace F)) (a b : Fin n) :
    ‖h.val a b‖ ≤ height h ∧ ‖h⁻¹.val a b‖ ≤ height h := by
  unfold height
  have hab : ‖h.val a b‖ + ‖h⁻¹.val a b‖ ≤ ∑ a, ∑ b, (‖h.val a b‖ + ‖h⁻¹.val a b‖) :=
    (Finset.single_le_sum (f := fun b => ‖h.val a b‖ + ‖h⁻¹.val a b‖)
      (fun b _ => add_nonneg (norm_nonneg _) (norm_nonneg _)) (Finset.mem_univ b)).trans
    (Finset.single_le_sum (f := fun a => ∑ b, (‖h.val a b‖ + ‖h⁻¹.val a b‖))
      (fun a _ => Finset.sum_nonneg fun b _ => add_nonneg (norm_nonneg _) (norm_nonneg _)) (Finset.mem_univ a))
  constructor <;> nlinarith [norm_nonneg (h.val a b), norm_nonneg (h⁻¹.val a b)]

/-- `normAtPlace w (det M) ≤ n! B^n` when every entry has norm at most `B`. -/
lemma normAtPlace_det_le (w : InfinitePlace F) (M : Matrix (Fin n) (Fin n) (mixedEmbedding.mixedSpace F))
    {B : ℝ} (hB0 : 0 ≤ B) (hB : ∀ a b, ‖M a b‖ ≤ B) : normAtPlace w M.det ≤ n.factorial * B ^ n := by
  by_cases hw : w.IsReal
  · rw [mixedEmbedding.normAtPlace_apply_of_isReal hw]
    let π : mixedEmbedding.mixedSpace F →+* ℝ :=
      (Pi.evalRingHom (fun _ : {w : InfinitePlace F // w.IsReal} => ℝ) ⟨w, hw⟩).comp (RingHom.fst _ _)
    have e : M.det.1 ⟨w, hw⟩ = (M.map π).det := RingHom.map_det π M
    rw [e]
    refine norm_det_le _ hB0 fun a b => ?_
    exact ((norm_le_pi_norm (M a b).1 ⟨w, hw⟩).trans (norm_fst_le (M a b))).trans (hB a b)
  · have hc := not_isReal_iff_isComplex.1 hw
    rw [mixedEmbedding.normAtPlace_apply_of_isComplex hc]
    let π : mixedEmbedding.mixedSpace F →+* ℂ :=
      (Pi.evalRingHom (fun _ : {w : InfinitePlace F // w.IsComplex} => ℂ) ⟨w, hc⟩).comp (RingHom.snd _ _)
    have e : M.det.2 ⟨w, hc⟩ = (M.map π).det := RingHom.map_det π M
    rw [e]
    refine norm_det_le _ hB0 fun a b => ?_
    exact ((norm_le_pi_norm (M a b).2 ⟨w, hc⟩).trans (norm_snd_le (M a b))).trans (hB a b)

/-- `N_∞(det M) ≤ (n! B^n)^{[F:ℚ]}`. -/
lemma mixedNorm_det_le (M : Matrix (Fin n) (Fin n) (mixedEmbedding.mixedSpace F)) {B : ℝ} (hB0 : 0 ≤ B)
    (hB : ∀ a b, ‖M a b‖ ≤ B) :
    mixedEmbedding.norm M.det ≤ (n.factorial * B ^ n) ^ Module.finrank ℚ F := by
  rw [mixedEmbedding.norm_apply, ← InfinitePlace.sum_mult_eq, ← Finset.prod_pow_eq_pow_sum]
  exact Finset.prod_le_prod₀ (fun w _ => pow_nonneg (mixedEmbedding.normAtPlace_nonneg w _) _)
    fun w _ => pow_le_pow_left₀ (mixedEmbedding.normAtPlace_nonneg w _) (normAtPlace_det_le w M hB0 hB) _

/-- **The determinant factor along `jArch`, bounded by a power of the height**, for every real `s`.
For `s < 0` the bound uses `h⁻¹`. -/
theorem mixedNorm_det_rpow_le (h : GL (Fin n) (InfiniteAdeleSpace F)) (s : ℝ) :
    mixedEmbedding.norm (h : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)).det ^ s ≤
      ((n.factorial : ℝ) ^ ((Module.finrank ℚ F : ℝ) * |s|)) *
        height h ^ ⌈(n : ℝ) * Module.finrank ℚ F * |s|⌉₊ := by
  set H := height h
  set d : ℕ := Module.finrank ℚ F
  have hH : 1 ≤ H := one_le_height h
  have hH0 : 0 ≤ H := by linarith
  set M : ℝ := n.factorial * H ^ n
  have hM0 : 0 ≤ M := mul_nonneg (Nat.cast_nonneg _) (pow_nonneg hH0 _)
  have hN := mixedNorm_det_le (F := F) (h : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)) hH0
    fun a b => (norm_entry_le_height h a b).1
  have hNi := mixedNorm_det_le (F := F)
    ((h⁻¹ : GL (Fin n) (InfiniteAdeleSpace F)) : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F))
    hH0 fun a b => (norm_entry_le_height h a b).2
  set N := mixedEmbedding.norm (h : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)).det
  set Ni := mixedEmbedding.norm
    ((h⁻¹ : GL (Fin n) (InfiniteAdeleSpace F)) : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)).det
  have hNNi : N * Ni = 1 := by
    rw [← map_mul, ← Matrix.det_mul, ← Units.val_mul, mul_inv_cancel, Units.val_one, Matrix.det_one, map_one]
  have hN00 : 0 ≤ N := mixedEmbedding.norm_nonneg _
  have hNi00 : 0 ≤ Ni := mixedEmbedding.norm_nonneg _
  have hN0 : 0 < N := by nlinarith
  have hNi0 : 0 < Ni := by nlinarith
  -- `N^s ≤ (M^d)^{|s|}`
  have hstep : N ^ s ≤ (M ^ d) ^ |s| := by
    rcases le_or_gt 0 s with hs | hs
    · rw [abs_of_nonneg hs]
      exact Real.rpow_le_rpow hN0.le hN hs
    · have hNi' : N ^ s = Ni ^ (-s) := by
        rw [show Ni = N⁻¹ from (eq_inv_of_mul_eq_one_right hNNi), Real.inv_rpow hN0.le, Real.rpow_neg hN0.le,
          inv_inv]
      rw [hNi', abs_of_neg hs]
      exact Real.rpow_le_rpow hNi0.le hNi (by linarith)
  refine hstep.trans ?_
  -- `(M^d)^{|s|} = (n!)^{d|s|} H^{n d |s|} ≤ (n!)^{d|s|} H^{⌈n d |s|⌉}`
  have e : (M ^ d) ^ |s| = (n.factorial : ℝ) ^ ((d : ℝ) * |s|) * H ^ ((n : ℝ) * d * |s|) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hM0, Real.mul_rpow (Nat.cast_nonneg _) (pow_nonneg hH0 _),
      ← Real.rpow_natCast H n, ← Real.rpow_mul hH0]
    congr 2
    ring
  rw [e]
  refine mul_le_mul_of_nonneg_left ?_ (Real.rpow_nonneg (Nat.cast_nonneg _) _)
  rw [← Real.rpow_natCast]
  exact Real.rpow_le_rpow_of_exponent_le hH (Nat.le_ceil _)

/-- **Growth.** -/
theorem growth_twist {φ : AdelicFunction F n} (hφ : IsAut φ) (s : ℝ) (g : G F n) :
    ∃ (C : ℝ) (N : ℕ), ∀ h, ‖twist s φ (g * jArch h)‖ ≤ C * height h ^ N := by
  obtain ⟨C₀, N₀, hC₀⟩ := hφ.growth g
  refine ⟨twistFactor s g * ((n.factorial : ℝ) ^ ((Module.finrank ℚ F : ℝ) * |s|)) * C₀,
    N₀ + ⌈(n : ℝ) * Module.finrank ℚ F * |s|⌉₊, fun h => ?_⟩
  have hf := hC₀ h
  have hb := mixedNorm_det_rpow_le h s
  have e1 : twistFactor s (jArch h) =
      mixedEmbedding.norm (h : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)).det ^ s := by
    rw [twistFactor, detAbs_jArch]
  have hpos : 0 < twistFactor s g * twistFactor s (jArch h) :=
    mul_pos (twistFactor_pos s g) (twistFactor_pos s _)
  rw [twist_apply, norm_mul, twistFactor_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hpos, e1]
  calc twistFactor s g * mixedEmbedding.norm (h : Matrix (Fin n) (Fin n) (InfiniteAdeleSpace F)).det ^ s *
        ‖φ (g * jArch h)‖
      ≤ twistFactor s g * (((n.factorial : ℝ) ^ ((Module.finrank ℚ F : ℝ) * |s|)) *
          height h ^ ⌈(n : ℝ) * Module.finrank ℚ F * |s|⌉₊) * (C₀ * height h ^ N₀) := by
        refine mul_le_mul (mul_le_mul_of_nonneg_left hb (twistFactor_pos s g).le) hf (norm_nonneg _) ?_
        exact mul_nonneg (twistFactor_pos s g).le (mul_nonneg (Real.rpow_nonneg (Nat.cast_nonneg _) _)
          (pow_nonneg (by linarith [one_le_height h]) _))
    _ = _ := by rw [pow_add]; ring

end growth

/-! ### `IsAut`, irreducibility, and the twisted `Rep` -/

/-- **`IsAut` transports.** For `f ∈ P.V`, `T_s f` is a pinned automorphic form. -/
theorem isAut_twist (P : Rep F n) {f : AdelicFunction F n} (hf : f ∈ P.V) (s : ℝ) : IsAut (twist s f) where
  level := level_twist (P.aut f hf).toSmFin s
  smooth := smooth_twist (P.aut f hf).toSmFin s
  compactFinite := compactFinite_twist (P.aut f hf).toSmFin s
  inv := inv_twist (P.aut f hf) s
  centreFinite := centreFinite_twist P hf s
  growth := growth_twist (P.aut f hf) s

lemma twistL_injective (s : ℝ) : Function.Injective (twistL (F := F) (n := n) s) := fun f₁ f₂ h => by
  have := congrArg (twist (-s)) h
  simpa only [twistL, LinearMap.coe_mk, AddHom.coe_mk, twist_twist, neg_add_cancel, twist_zero] using this

lemma map_twistL_twistL (X : Submodule ℂ (AdelicFunction F n)) (s t : ℝ) :
    (X.map (twistL s)).map (twistL t) = X.map (twistL (s + t)) := by
  rw [← Submodule.map_comp]
  congr 1
  ext f g
  simp only [LinearMap.comp_apply]
  show twist t (twist s f) g = twist (s + t) f g
  rw [twist_twist, add_comm]

lemma map_twistL_zero (X : Submodule ℂ (AdelicFunction F n)) : X.map (twistL 0) = X := by
  have : (twistL (F := F) (n := n) 0) = LinearMap.id := by
    ext f g; show twist 0 f g = f g; rw [twist_zero]
  rw [this, Submodule.map_id]

lemma map_twistL_neg (X : Submodule ℂ (AdelicFunction F n)) (s : ℝ) :
    (X.map (twistL s)).map (twistL (-s)) = X := by
  rw [map_twistL_twistL, add_neg_cancel, map_twistL_zero]

/-- **`IrrSub` transports.** Stability is transported in both directions (`T_s`, `T_{-s}`) before
irreducibility is used. -/
theorem irrSub_twist (P : Rep F n) (s : ℝ) : IrrSub (P.W.map (twistL s)) (P.V.map (twistL s)) := by
  have hVs := smFin_V P
  have hWs : ∀ φ ∈ P.W, SmFin φ := fun φ hφ => hVs φ (P.irr.2.2.1.le hφ)
  refine ⟨stable_map_twist hWs P.irr.1 s, stable_map_twist hVs P.irr.2.1 s,
    Submodule.map_strictMono_of_injective (twistL_injective s) P.irr.2.2.1, fun U hU hWU hUV => ?_⟩
  have hUs : ∀ φ ∈ U, SmFin φ := fun φ hφ => by
    obtain ⟨f, hf, rfl⟩ := hUV hφ
    exact (isAut_twist P hf s).toSmFin
  have hU' := stable_map_twist hUs hU (-s)
  have hW' : P.W ≤ U.map (twistL (-s)) := by
    rw [← map_twistL_neg P.W s]; exact Submodule.map_mono hWU
  have hV' : U.map (twistL (-s)) ≤ P.V := by
    rw [← map_twistL_neg P.V s]; exact Submodule.map_mono hUV
  have hUU : U = (U.map (twistL (-s))).map (twistL s) := by
    rw [map_twistL_twistL, neg_add_cancel, map_twistL_zero]
  rcases P.irr.2.2.2 _ hU' hW' hV' with h | h
  · left; rw [hUU, h]
  · right; rw [hUU, h]

/-- **The real determinant twist of a pinned `Rep`**: `(T_s W ⊂ T_s V)`. -/
def twistRep (P : Rep F n) (s : ℝ) : Rep F n where
  V := P.V.map (twistL s)
  W := P.W.map (twistL s)
  aut := by
    rintro _ ⟨f, hf, rfl⟩
    exact isAut_twist P hf s
  irr := irrSub_twist P s

@[simp] lemma twistRep_V (P : Rep F n) (s : ℝ) : (twistRep P s).V = P.V.map (twistL s) := rfl
@[simp] lemma twistRep_W (P : Rep F n) (s : ℝ) : (twistRep P s).W = P.W.map (twistL s) := rfl

/-- `T_t ∘ T_s = T_{s+t}` on pinned `Rep`s. -/
theorem twistRep_twistRep (P : Rep F n) (s t : ℝ) : twistRep (twistRep P s) t = twistRep P (s + t) := by
  obtain ⟨V, W, aut, irr⟩ := P
  simp only [twistRep, map_twistL_twistL]

/-- **The inverse is `T_{-s}`**, on both spaces, for any denominator `W`. -/
theorem twistRep_neg (P : Rep F n) (s : ℝ) : twistRep (twistRep P s) (-s) = P := by
  rw [twistRep_twistRep, add_neg_cancel]
  obtain ⟨V, W, aut, irr⟩ := P
  simp only [twistRep, map_twistL_zero]

/-! ### Central action -/

lemma adelicAbs_one : adelicAbs (1 : Ad F) = 1 := by
  have := adelicAbs_principal (F := F) 1
  rwa [show ((principal (1 : Fˣ) : (Ad F)ˣ) : Ad F) = 1 by simp [principal]] at this

lemma adelicAbs_pow_units (z : (Ad F)ˣ) (k : ℕ) :
    adelicAbs ((z ^ k : (Ad F)ˣ) : Ad F) = adelicAbs (z : Ad F) ^ k := by
  induction k with
  | zero => simp [adelicAbs_one]
  | succ k ih => rw [pow_succ, adelicAbs_mul_units, ih, pow_succ]

lemma detAbs_scalar (z : (Ad F)ˣ) : detAbs (blockScalarDiagonal n z : G F n) = adelicAbs (z : Ad F) ^ n := by
  have h : ((Matrix.GeneralLinearGroup.det (blockScalarDiagonal n z : G F n) : (Ad F)ˣ) : Ad F) =
      ((z ^ n : (Ad F)ˣ) : Ad F) := by
    rw [Matrix.GeneralLinearGroup.val_det_apply, blockScalarDiagonal_eq_scalar, Matrix.scalar_apply,
      Matrix.det_diagonal, Finset.prod_const, Finset.card_univ, Fintype.card_fin, Units.val_pow_eq_pow_val]
  rw [detAbs, h, adelicAbs_pow_units]

/-- `D_s(z · 1_n) = |z|_𝔸^{n s}`. -/
lemma twistFactor_scalar (s : ℝ) (z : (Ad F)ˣ) :
    twistFactor s (blockScalarDiagonal n z : G F n) = adelicAbs (z : Ad F) ^ ((n : ℝ) * s) := by
  rw [twistFactor, detAbs_scalar, ← Real.rpow_natCast, ← Real.rpow_mul (adelicAbs_units_pos z).le]

/-- **Central action.** `CentralBy P Ω ⇒ CentralBy (T_s P) (Ω · |·|^{n s})`; central exponents
increase by `s`. -/
theorem centralBy_twistRep (P : Rep F n) {Ω : (Ad F)ˣ → ℂ} (hP : CentralBy P Ω) (s : ℝ) :
    CentralBy (twistRep P s) fun z => Ω z * ((adelicAbs (z : Ad F) ^ ((n : ℝ) * s) : ℝ) : ℂ) := by
  rintro z _ ⟨f, hf, rfl⟩
  refine ⟨(twistFactor s (blockScalarDiagonal n z : G F n) : ℂ) •
    (rt (blockScalarDiagonal n z) f - Ω z • f), P.W.smul_mem _ (hP z f hf), ?_⟩
  show twist s _ = rt (blockScalarDiagonal n z) (twist s f) - _ • twist s f
  rw [rt_twist, twistFactor_scalar]
  funext g
  simp only [twist_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
  ring

/-! ### Regressions -/

/-- **Integer weights.** `CentralNormPow P k ⇒ CentralNormPow (T_s P) (k + m)` whenever `n s = m`. -/
theorem centralNormPow_twistRep (P : Rep F n) {k : ℤ} (hP : CentralNormPow P k) (s : ℝ) (m : ℤ)
    (hm : (n : ℝ) * s = m) : CentralNormPow (twistRep P s) (k + m) := by
  have h := centralBy_twistRep P hP s
  intro z φ hφ
  have := h z φ hφ
  have hz : (adelicAbs (z : Ad F) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (adelicAbs_units_pos z).ne'
  have e : ((adelicAbs (z : Ad F) ^ ((n : ℝ) * s) : ℝ) : ℂ) = (adelicAbs (z : Ad F) : ℂ) ^ m := by
    rw [hm, Real.rpow_intCast, Complex.ofReal_zpow]
  simp only at this ⊢
  rw [e, ← zpow_add₀ hz] at this
  exact this

/-- **Rank two, `s = 1/2`**: trivial central action becomes `|·|_𝔸^1` (central exponent `1`), though
`n s = 1` while `s = 1/2`. -/
theorem centralNormPow_twistRep_half (P : Rep F 2) (hP : TrivCC P) :
    CentralNormPow (twistRep P (1 / 2)) 1 := by
  simpa using centralNormPow_twistRep P ((centralNormPow_zero_iff P).2 hP) (1 / 2) 1 (by norm_num)

/-- **Rank two, `s = -1/2`**: trivial central action becomes `|·|_𝔸^{-1}`. -/
theorem centralNormPow_twistRep_neg_half (P : Rep F 2) (hP : TrivCC P) :
    CentralNormPow (twistRep P (-1 / 2)) (-1) := by
  simpa using centralNormPow_twistRep P ((centralNormPow_zero_iff P).2 hP) (-1 / 2) (-1) (by norm_num)

end PGLDecorated

end
