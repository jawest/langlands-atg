import PGLDecorated.SubquotientCentral
import PGLDecorated.LinearODE
import PGLDecorated.AdjHeight

/-!
# The archimedean slice (N1, N5, N6 of `PGL-SUBQUOTIENT-CENTRAL-AUDIT.md`)

This file discharges `hArch` (finite-dimensionality of `archSpan f`) down to the **radial slice
hypothesis** `RadialSlice P`: every `f ∈ V` lies in a finite-dimensional `U' ≤ V` stable under the
radial derivatives `radD c` at all archimedean coordinates `c`.

* **Radial curves.** `J c t = jArch (radUnit c t · 1_n)`, where `radUnit c t` has coordinate `e^t`
  at `c` and `1` elsewhere. These form a one-parameter group (`J_add`).
* **N1 (`hasDerivAt_radial`).** For `ψ ∈ V`, `t ↦ ψ(g · J c t)` is differentiable everywhere, with
  derivative `(radD c ψ)(g · J c t)`. This comes from the pinned `SmFin.smooth` chart, which is
  `C^∞` on the open set of invertible matrices; no new smoothness is assumed.
* **N5 (`rt_J_mem`).** If `U' ≤ V` is finite-dimensional and `radD c`-stable, then `R(J c t) U' ⊆ U'`.
  On a basis, `Y(t) = (ψ_i(g J c t))_i` solves `Y' = M Y`, so `Y t = exp(tM) Y 0` by
  `linear_ode_eq_exp`. Hence `R(J c t) ψ_i = ∑ exp(tM)_{ij} ψ_j` **exactly, as functions**; no limit
  modulo `W` is taken.
* **N6 (`archSpan_finiteDimensional_of_radialSlice`).**
  - Write any archimedean scalar as `m = u · ∏_c radUnit c (log|m_c|)`, with `u` unitary.
  - By N5, the radial factor keeps `U'`.
  - The unitary factor lies in the pinned compact `UnitaryMatrices`, whose translates of a basis of
    `U'` span a finite-dimensional space by the pinned `SmFin.compactFinite`.
* **Assembly (`trivCC_of_det_one_radial`).** N9 with `hArch` replaced by `RadialSlice`.

**Remaining.** `RadialSlice P` is the remaining intermediate hypothesis. It is the content of
N2–N4: Capelli coefficient extraction from the pinned `IsAut.centreFinite`, applied to
`U_f ⊓ V`, and the identification of `radD` with the pinned `lie j 1`. This is not formalized here.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence MainClauses.ArithmeticGeometry

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-! ### Radial curves -/

/-- Coordinate `e^t` at the archimedean coordinate `c`, and `1` elsewhere. -/
def radVal (c : ArchCoord F) (t : ℝ) : mixedEmbedding.mixedSpace F :=
  (fun w => if (Sum.inl w : ArchCoord F) = c then Real.exp t else 1,
   fun w => if (Sum.inr w : ArchCoord F) = c then (Real.exp t : ℂ) else 1)

omit [NumberField F] in
lemma radVal_mul (c : ArchCoord F) (s t : ℝ) : radVal c (s + t) = radVal c s * radVal c t := by
  refine Prod.ext (funext fun w => ?_) (funext fun w => ?_) <;>
    simp only [radVal, Prod.fst_mul, Prod.snd_mul, Pi.mul_apply] <;> split_ifs <;>
    simp [Real.exp_add]

omit [NumberField F] in
lemma radVal_zero (c : ArchCoord F) : radVal c 0 = 1 := by
  refine Prod.ext (funext fun w => ?_) (funext fun w => ?_) <;> simp [radVal]

/-- The radial unit. -/
def radUnit (c : ArchCoord F) (t : ℝ) : (mixedEmbedding.mixedSpace F)ˣ where
  val := radVal c t
  inv := radVal c (-t)
  val_inv := by rw [← radVal_mul, add_neg_cancel, radVal_zero]
  inv_val := by rw [← radVal_mul, neg_add_cancel, radVal_zero]

omit [NumberField F] in
lemma radUnit_add (c : ArchCoord F) (s t : ℝ) : radUnit c (s + t) = radUnit c s * radUnit c t :=
  Units.ext (radVal_mul c s t)

omit [NumberField F] in
lemma radUnit_zero (c : ArchCoord F) : radUnit c 0 = 1 := Units.ext (radVal_zero c)

variable (n) in
/-- The radial one-parameter group at `c`, through the pinned `jArch`. -/
def J (c : ArchCoord F) (t : ℝ) : G F n := jArch (blockScalarDiagonal n (radUnit c t))

lemma J_add (c : ArchCoord F) (s t : ℝ) : J n c (s + t) = J n c s * J n c t := by
  rw [J, J, J, radUnit_add, blockScalarDiagonal_mul, map_mul]

lemma J_zero (c : ArchCoord F) : J n c 0 = 1 := by
  rw [J, radUnit_zero, blockScalarDiagonal_one, map_one]

/-- The radial derivative at `c`. -/
def radD (c : ArchCoord F) (ψ : AdelicFunction F n) : AdelicFunction F n :=
  fun g => deriv (fun s : ℝ => ψ (g * J n c s)) 0

/-! ### N1: differentiability of radial curves, from the pinned chart -/

lemma radVal_differentiable (c : ArchCoord F) : Differentiable ℝ (radVal (F := F) c) := by
  refine Differentiable.prodMk (differentiable_pi.2 fun w => ?_) (differentiable_pi.2 fun w => ?_)
  · by_cases h : (Sum.inl w : ArchCoord F) = c
    · simp only [h, ite_true]; exact Real.differentiable_exp
    · simp only [h, ite_false]; exact differentiable_const _
  · by_cases h : (Sum.inr w : ArchCoord F) = c
    · simp only [h, ite_true]
      exact Complex.ofRealCLM.differentiable.comp Real.differentiable_exp
    · simp only [h, ite_false]; exact differentiable_const _

/-- **N1 (radial direction).** -/
theorem hasDerivAt_radial (P : Rep F n) {ψ : AdelicFunction F n} (hψ : ψ ∈ P.V) (c : ArchCoord F)
    (g : G F n) (t : ℝ) :
    HasDerivAt (fun s : ℝ => ψ (g * J n c s)) (radD c ψ (g * J n c t)) t := by
  obtain ⟨Φ, hΦ, hΦeq⟩ := (P.aut ψ hψ).smooth g
  set γ : ℝ → (Fin n → Fin n → InfiniteAdeleSpace F) := fun s => Matrix.diagonal fun _ => radVal c s
  have hy : (fun s : ℝ => ψ (g * J n c s)) = Φ ∘ γ := by
    funext s
    rw [Function.comp_apply, J, hΦeq, blockScalarDiagonal_eq_scalar]
    rfl
  have hγ : Differentiable ℝ γ := by
    refine differentiable_pi.2 fun a => differentiable_pi.2 fun b => ?_
    by_cases hab : a = b
    · subst hab; simp only [γ, Matrix.diagonal_apply_eq]; exact radVal_differentiable c
    · simp only [γ, Matrix.diagonal_apply_ne _ hab]; exact differentiable_const _
  have hopen : IsOpen {x : Fin n → Fin n → InfiniteAdeleSpace F | IsUnit (Matrix.of x).det} :=
    isOpen_isUnit_mixed.preimage (Continuous.matrix_det continuous_id)
  have hmem : ∀ s, γ s ∈ {x : Fin n → Fin n → InfiniteAdeleSpace F | IsUnit (Matrix.of x).det} := fun s => by
    show IsUnit (Matrix.diagonal fun _ : Fin n => radVal c s).det
    rw [Matrix.det_diagonal, Finset.prod_const]
    exact (radUnit c s).isUnit.pow _
  have hd : ∀ s, DifferentiableAt ℝ (Φ ∘ γ) s := fun s =>
    ((hΦ.contDiffAt (hopen.mem_nhds (hmem s))).differentiableAt (by simp)).comp s (hγ s)
  rw [hy]
  have hval : radD c ψ (g * J n c t) = deriv (Φ ∘ γ) t := by
    show deriv (fun s : ℝ => ψ (g * J n c t * J n c s)) 0 = _
    have : (fun s : ℝ => ψ (g * J n c t * J n c s)) = fun s => (Φ ∘ γ) (t + s) := by
      funext s; rw [mul_assoc, ← J_add, ← hy]
    rw [this, deriv_comp_const_add, add_zero]
  rw [hval]
  exact (hd t).hasDerivAt

/-! ### N5: radially stable finite-dimensional spaces are stable under the radial flow -/

/-- **N5.** -/
theorem rt_J_mem (P : Rep F n) (U' : Submodule ℂ (AdelicFunction F n)) [FiniteDimensional ℂ U']
    (hUV : U' ≤ P.V) (c : ArchCoord F) (hD : ∀ ψ ∈ U', radD c ψ ∈ U') (t : ℝ) :
    ∀ ψ ∈ U', rt (J n c t) ψ ∈ U' := by
  set b := Module.finBasis ℂ U'
  set M : Matrix (Fin (Module.finrank ℂ U')) (Fin (Module.finrank ℂ U')) ℂ :=
    fun i j => b.repr ⟨radD c (b i), hD _ (b i).2⟩ j
  have hDb : ∀ i, radD c (b i : AdelicFunction F n) = ∑ j, M i j • (b j : AdelicFunction F n) := by
    intro i
    have h := congrArg Subtype.val (b.sum_repr ⟨radD c (b i), hD _ (b i).2⟩)
    simp only [Submodule.coe_sum, Submodule.coe_smul] at h
    exact h.symm
  -- the flow on the basis, as functions
  have hflow : ∀ i, rt (J n c t) (b i : AdelicFunction F n) =
      ∑ j, (NormedSpace.exp (t • M)) i j • (b j : AdelicFunction F n) := by
    intro i
    funext g
    set Y : ℝ → Fin (Module.finrank ℂ U') → ℂ := fun s j => (b j : AdelicFunction F n) (g * J n c s)
    have hY : ∀ s, HasDerivAt Y (M *ᵥ Y s) s := by
      intro s
      refine hasDerivAt_pi.2 fun j => ?_
      have := hasDerivAt_radial P (hUV (b j).2) c g s
      rw [hDb j] at this
      convert this using 1
      simp [Y, Matrix.mulVec, dotProduct, Finset.sum_apply]
    have hode := congrFun (linear_ode_eq_exp M Y hY t) i
    have hY0 : Y 0 = fun j => (b j : AdelicFunction F n) g := by
      funext j; simp [Y, J_zero]
    rw [hY0] at hode
    simp only [rt, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    exact hode
  have hb : ∀ i, rt (J n c t) (b i : AdelicFunction F n) ∈ U' := fun i => by
    rw [hflow i]
    exact U'.sum_mem fun j _ => U'.smul_mem _ (b j).2
  intro ψ hψ
  have h := congrArg Subtype.val (b.sum_repr ⟨ψ, hψ⟩)
  simp only [Submodule.coe_sum, Submodule.coe_smul] at h
  rw [← h]
  have : rt (J n c t) (∑ i, (b.repr ⟨ψ, hψ⟩) i • (b i : AdelicFunction F n)) =
      ∑ i, (b.repr ⟨ψ, hψ⟩) i • rt (J n c t) (b i : AdelicFunction F n) := by
    rw [← rtL_apply, map_sum]; simp [rtL_apply]
  rw [this]
  exact U'.sum_mem fun i _ => U'.smul_mem _ (hb i)

/-! ### N6: assembly -/

/-- **The radial slice hypothesis.** Every `f ∈ V` lies in a finite-dimensional `U' ≤ V` stable under
all radial derivatives. This is the remaining intermediate hypothesis; see the file docstring. -/
def RadialSlice (P : Rep F n) : Prop :=
  ∀ f ∈ P.V, ∃ U' : Submodule ℂ (AdelicFunction F n), FiniteDimensional ℂ U' ∧ f ∈ U' ∧ U' ≤ P.V ∧
    ∀ c, ∀ ψ ∈ U', radD c ψ ∈ U'

lemma rt_one' (φ : AdelicFunction F n) : rt (1 : G F n) φ = φ := by funext g; simp [rt]

lemma rt_radProd_mem (P : Rep F n) (U' : Submodule ℂ (AdelicFunction F n)) [FiniteDimensional ℂ U']
    (hUV : U' ≤ P.V) (hD : ∀ c, ∀ ψ ∈ U', radD c ψ ∈ U') (t : ArchCoord F → ℝ) (C : Finset (ArchCoord F)) :
    ∀ ψ ∈ U', rt (jArch (blockScalarDiagonal n (∏ c ∈ C, radUnit c (t c)))) ψ ∈ U' := by
  induction C using Finset.induction_on with
  | empty =>
    intro ψ hψ
    rw [Finset.prod_empty, blockScalarDiagonal_one, map_one, rt_one']; exact hψ
  | insert a C ha ih =>
    intro ψ hψ
    rw [Finset.prod_insert ha, blockScalarDiagonal_mul, map_mul, rt_mul]
    exact rt_J_mem P U' hUV a (hD a) (t a) _ (ih ψ hψ)

omit [NumberField F] in
/-- The coordinates of a unit of `ℝ^{r₁} × ℂ^{r₂}` are nonzero. -/
lemma unit_coord_ne_zero (m : (mixedEmbedding.mixedSpace F)ˣ) :
    (∀ w, (m : mixedEmbedding.mixedSpace F).1 w ≠ 0) ∧ (∀ w, (m : mixedEmbedding.mixedSpace F).2 w ≠ 0) := by
  have h := m.isUnit
  rw [Prod.isUnit_iff, Pi.isUnit_iff, Pi.isUnit_iff] at h
  exact ⟨fun w => (h.1 w).ne_zero, fun w => (h.2 w).ne_zero⟩

/-- The unitary part `m / |m|` of an archimedean scalar. -/
def unitPart (m : (mixedEmbedding.mixedSpace F)ˣ) : (mixedEmbedding.mixedSpace F)ˣ where
  val := (fun w => (m : mixedEmbedding.mixedSpace F).1 w / |(m : mixedEmbedding.mixedSpace F).1 w|,
          fun w => (m : mixedEmbedding.mixedSpace F).2 w / (‖(m : mixedEmbedding.mixedSpace F).2 w‖ : ℂ))
  inv := (fun w => |(m : mixedEmbedding.mixedSpace F).1 w| / (m : mixedEmbedding.mixedSpace F).1 w,
          fun w => (‖(m : mixedEmbedding.mixedSpace F).2 w‖ : ℂ) / (m : mixedEmbedding.mixedSpace F).2 w)
  val_inv := by
    obtain ⟨h1, h2⟩ := unit_coord_ne_zero m
    refine Prod.ext (funext fun w => ?_) (funext fun w => ?_)
    · have := abs_pos.2 (h1 w)
      simp only [Prod.fst_mul, Pi.mul_apply, Prod.fst_one, Pi.one_apply]
      field_simp
      exact div_self (h1 w)
    · have : (‖(m : mixedEmbedding.mixedSpace F).2 w‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 (h2 w)
      simp only [Prod.snd_mul, Pi.mul_apply, Prod.snd_one, Pi.one_apply]
      field_simp [h2 w]
  inv_val := by
    obtain ⟨h1, h2⟩ := unit_coord_ne_zero m
    refine Prod.ext (funext fun w => ?_) (funext fun w => ?_)
    · have := abs_pos.2 (h1 w)
      simp only [Prod.fst_mul, Pi.mul_apply, Prod.fst_one, Pi.one_apply]
      field_simp
      exact div_self (h1 w)
    · have : (‖(m : mixedEmbedding.mixedSpace F).2 w‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 (h2 w)
      simp only [Prod.snd_mul, Pi.mul_apply, Prod.snd_one, Pi.one_apply]
      field_simp [h2 w]

lemma radProd_val (t : ArchCoord F → ℝ) :
    ((∏ c, radUnit c (t c) : (mixedEmbedding.mixedSpace F)ˣ) : mixedEmbedding.mixedSpace F) =
      (fun w => Real.exp (t (.inl w)), fun w => (Real.exp (t (.inr w)) : ℂ)) := by
  rw [Units.coe_prod]
  refine Prod.ext (funext fun w => ?_) (funext fun w => ?_)
  · rw [Prod.fst_prod, Finset.prod_apply]
    simp only [radUnit, radVal]
    rw [Finset.prod_ite_eq]; simp
  · rw [Prod.snd_prod, Finset.prod_apply]
    simp only [radUnit, radVal]
    rw [Finset.prod_ite_eq]; simp

/-- `m = unitPart m · ∏_c radUnit c (log |m_c|)`. -/
lemma unit_decomp (m : (mixedEmbedding.mixedSpace F)ˣ) :
    m = unitPart m * ∏ c, radUnit c (Real.log (cabs (m : mixedEmbedding.mixedSpace F) c)) := by
  obtain ⟨h1, h2⟩ := unit_coord_ne_zero m
  apply Units.ext
  rw [Units.val_mul, radProd_val]
  refine Prod.ext (funext fun w => ?_) (funext fun w => ?_)
  · simp only [Prod.fst_mul, Pi.mul_apply, unitPart, cabs]
    rw [Real.exp_log (by simpa using abs_pos.2 (h1 w))]
    have := abs_pos.2 (h1 w)
    rw [Real.norm_eq_abs]; field_simp
  · simp only [Prod.snd_mul, Pi.mul_apply, unitPart, cabs]
    rw [Real.exp_log (norm_pos_iff.2 (h2 w))]
    have : (‖(m : mixedEmbedding.mixedSpace F).2 w‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 (h2 w)
    field_simp

omit [NumberField F] in
/-- The unitary part gives a unitary scalar matrix. -/
lemma unitPart_unitary (m : (mixedEmbedding.mixedSpace F)ˣ) :
    (blockScalarDiagonal n (unitPart m) : GL (Fin n) (InfiniteAdeleSpace F)) ∈ UnitaryMatrices n (InfiniteAdeleSpace F) := by
  obtain ⟨h1, h2⟩ := unit_coord_ne_zero m
  have hstar : star ((unitPart m : (mixedEmbedding.mixedSpace F)ˣ) : mixedEmbedding.mixedSpace F) *
      ((unitPart m : (mixedEmbedding.mixedSpace F)ˣ) : mixedEmbedding.mixedSpace F) = 1 := by
    refine Prod.ext (funext fun w => ?_) (funext fun w => ?_)
    · simp only [Prod.fst_mul, Prod.fst_star, Pi.mul_apply, star_trivial, unitPart,
        Prod.fst_one, Pi.one_apply]
      have := abs_pos.2 (h1 w)
      rw [div_mul_div_comm, ← sq, ← sq, sq_abs, div_self (pow_ne_zero 2 (h1 w))]
    · simp only [Prod.snd_mul, Prod.snd_star, Pi.mul_apply, Pi.star_apply, unitPart, Prod.snd_one, Pi.one_apply]
      have hn : (‖(m : mixedEmbedding.mixedSpace F).2 w‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 (h2 w)
      rw [star_div₀, Complex.star_def, Complex.conj_ofReal, div_mul_div_comm, Complex.conj_mul', ← sq,
        div_self (pow_ne_zero 2 hn)]
  have hstar' : ((unitPart m : (mixedEmbedding.mixedSpace F)ˣ) : mixedEmbedding.mixedSpace F) *
      star ((unitPart m : (mixedEmbedding.mixedSpace F)ˣ) : mixedEmbedding.mixedSpace F) = 1 := by
    rw [mul_comm]; exact hstar
  show (blockScalarDiagonal n (unitPart m)).val ∈ Matrix.unitaryGroup (Fin n) (InfiniteAdeleSpace F)
  rw [blockScalarDiagonal_eq_scalar, Matrix.mem_unitaryGroup_iff, Matrix.star_eq_conjTranspose,
    Matrix.scalar_apply, Matrix.diagonal_conjTranspose, Matrix.diagonal_mul_diagonal]
  rw [← Matrix.diagonal_one]
  congr 1
  funext _
  exact hstar'

/-- **N6.** The radial slice hypothesis gives finite-dimensional archimedean spans. -/
theorem archSpan_finiteDimensional_of_radialSlice (P : Rep F n) (hR : RadialSlice P) {f : AdelicFunction F n}
    (hf : f ∈ P.V) : FiniteDimensional ℂ (archSpan f) := by
  obtain ⟨U', hfd, hfU, hUV, hD⟩ := hR f hf
  set b := Module.finBasis ℂ U'
  let K : Fin (Module.finrank ℂ U') → Submodule ℂ (AdelicFunction F n) := fun i =>
    Submodule.span ℂ {ψ' | ∃ k ∈ UnitaryMatrices n (InfiniteAdeleSpace F), ψ' = rt (jArch k) (b i : AdelicFunction F n)}
  have hK : ∀ i, FiniteDimensional ℂ (K i) := fun i => (P.aut _ (hUV (b i).2)).compactFinite
  set B : Submodule ℂ (AdelicFunction F n) := iSup K
  have hB : FiniteDimensional ℂ B := Submodule.finiteDimensional_iSup _
  refine Submodule.finiteDimensional_of_le (Submodule.span_le.2 ?_ : archSpan f ≤ B)
  rintro _ ⟨m, rfl⟩
  set r := ∏ c, radUnit c (Real.log (cabs (m : mixedEmbedding.mixedSpace F) c))
  have hm : rt (jArch (blockScalarDiagonal n m)) f =
      rt (jArch (blockScalarDiagonal n (unitPart m))) (rt (jArch (blockScalarDiagonal n r)) f) := by
    conv_lhs => rw [unit_decomp m]
    rw [blockScalarDiagonal_mul, map_mul, rt_mul]
  have hφ : rt (jArch (blockScalarDiagonal n r)) f ∈ U' := rt_radProd_mem P U' hUV hD _ Finset.univ f hfU
  have h := congrArg Subtype.val (b.sum_repr ⟨_, hφ⟩)
  simp only [Submodule.coe_sum, Submodule.coe_smul] at h
  rw [hm, ← h]
  have : rt (jArch (blockScalarDiagonal n (unitPart m))) (∑ i, (b.repr ⟨_, hφ⟩) i • (b i : AdelicFunction F n)) =
      ∑ i, (b.repr ⟨_, hφ⟩) i • rt (jArch (blockScalarDiagonal n (unitPart m))) (b i : AdelicFunction F n) := by
    rw [← rtL_apply, map_sum]; simp [rtL_apply]
  rw [this]
  refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ ?_
  exact (le_iSup K i) (Submodule.subset_span ⟨_, unitPart_unitary m, rfl⟩)

/-- **N9 with the radial slice.** `TrivCC` for an arbitrary pinned subquotient with Flath data and the
cofinite determinant test, assuming only `RadialSlice P`. -/
theorem trivCC_of_det_one_radial {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec)
    (hLCC : LocalCentralCharacters) (hFact : FlathDecomposition.Factorisation F)
    (hU : FlathDecomposition.Uniqueness F rec) (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (hgood : ∀ᶠ v in cofinite, WDSL (φ.fin v)) (hR : RadialSlice P) : TrivCC P :=
  trivCC_of_det_one hA hL hLCC hFact hU P hφ hgood fun _ hf => archSpan_finiteDimensional_of_radialSlice P hR hf

end PGLDecorated

end
