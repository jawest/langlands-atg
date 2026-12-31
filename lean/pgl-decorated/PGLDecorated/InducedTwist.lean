import PGLDecorated.ArchTwistControls

/-!
# The real twist on induced spaces, constituents and quotients

Reference: `research/reductive-reciprocity/PGL-INDUCED-QUOTIENT-TWISTS.md` §§1–2 (branch
`review/dot-pgl-central-bridge`, `88aad27`), read without merging.

Every block uses its **own** determinant twist `T_s` (not `T_{m_i s}`); `s` is real.
* **Levi determinant** (`det_of_hasLeviBlocks`): for actual `HasLeviBlocks p y`,
  `det p = ∏_i det y_i`, by `Matrix.BlockTriangular.det_fintype` (empty fibres included) and
  `Matrix.det_submatrix_equiv_self` along `c ↦ finSigmaFinEquiv ⟨i, c⟩`. Hence
  `D_s(p k) = ∏_i D_s(y_i)` for `k` in the pinned `AdelicMaximalCompact` (`twistFactor_amc`: unitary
  archimedean part, and finite part with `h` **and** `h⁻¹` integral).
* **`InInd`** (`inInd_twist_iff`): `InInd σ f ↔ InInd (T_s σ) (T_s f)`. The witness `Φ` becomes
  `(∏_i D_s(y_i)) Φ`, a linear map carrying `prods` into `prods` (span induction on generators). The
  factor with exponents `rho m i` is unchanged. `SmFin` is assembled separately; no `IsAut` is
  assumed on the inducing space.
* **`IrrSub`** for a `SmFin` numerator (`irrSub_map_twist`), and **`IsoTo`** by `T_s ∘ A ∘ T_{-s}`
  (`isoTo_twist`): image equation, kernel, and the Lie, unitary and finite defects.
* **`Constituent`, `Quotient`**: both directions (`constituent_twist_iff`, `quotient_twist_iff`); for
  `Quotient` the full inducing space is matched, using the `InInd` equivalence at `-s`.
* **`Cuspidal`** and **`HasCentralExponent₃`** (`x ↦ x + s`, not `x + n s`).
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence

/-! ### The Levi determinant identity -/

section levi

variable {A : Type} [CommRing A] {r : ℕ} {m : Fin r → ℕ}

/-- **`det p = ∏_i det y_i` for actual `HasLeviBlocks`.** -/
theorem det_of_hasLeviBlocks {p : GL (Fin (∑ i, m i)) A} {y : ∀ i, GL (Fin (m i)) A}
    (h : HasLeviBlocks p y) :
    (p : Matrix (Fin (∑ i, m i)) (Fin (∑ i, m i)) A).det =
      ∏ i, ((y i : GL (Fin (m i)) A) : Matrix (Fin (m i)) (Fin (m i)) A).det := by
  rw [h.1.det_fintype]
  refine Finset.prod_congr rfl fun i _ => ?_
  have hinj : Function.Injective (fun c : Fin (m i) =>
      (⟨finSigmaFinEquiv ⟨i, c⟩, by simp⟩ : {a // (finSigmaFinEquiv.symm a).1 = i})) := by
    intro c d hcd
    have := finSigmaFinEquiv.injective (congrArg Subtype.val hcd)
    exact eq_of_heq (Sigma.mk.inj this).2
  have hsurj : Function.Surjective (fun c : Fin (m i) =>
      (⟨finSigmaFinEquiv ⟨i, c⟩, by simp⟩ : {a // (finSigmaFinEquiv.symm a).1 = i})) := by
    rintro ⟨a, ha⟩
    obtain ⟨⟨j, c⟩, rfl⟩ := finSigmaFinEquiv.surjective a
    simp only [Equiv.symm_apply_apply] at ha
    subst ha
    exact ⟨c, rfl⟩
  set e : Fin (m i) ≃ {a // (finSigmaFinEquiv.symm a).1 = i} := Equiv.ofBijective _ ⟨hinj, hsurj⟩
  rw [← Matrix.det_submatrix_equiv_self e]
  congr 1
  ext c d
  simp only [Matrix.submatrix_apply, Matrix.toSquareBlock_def, e]
  exact h.2 i c d

end levi

/-! ### The twist factor on Levi blocks and on the maximal compact -/

section factor

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

lemma adelicAbs_prod_units {ι : Type} (t : Finset ι) (u : ι → (Ad F)ˣ) :
    adelicAbs ((∏ i ∈ t, u i : (Ad F)ˣ) : Ad F) = ∏ i ∈ t, adelicAbs ((u i : (Ad F)ˣ) : Ad F) := by
  induction t using Finset.induction_on with
  | empty => simp [adelicAbs_one]
  | insert a t ha ih => rw [Finset.prod_insert ha, Finset.prod_insert ha, adelicAbs_mul_units, ih]

/-- **`D_s(p) = ∏_i D_s(y_i)`** for actual `HasLeviBlocks p y` over the adeles. -/
theorem twistFactor_levi {r : ℕ} {m : Fin r → ℕ} (s : ℝ) {p : G F (∑ i, m i)} {y : ∀ i, G F (m i)}
    (h : HasLeviBlocks p y) : twistFactor s p = ∏ i, twistFactor s (y i) := by
  have hdet : (Matrix.GeneralLinearGroup.det p : (Ad F)ˣ) = ∏ i, Matrix.GeneralLinearGroup.det (y i) := by
    ext1
    rw [Matrix.GeneralLinearGroup.val_det_apply, det_of_hasLeviBlocks h, Units.coe_prod]
    rfl
  rw [twistFactor, detAbs, hdet, adelicAbs_prod_units,
    prod_rpow_of_nonneg' _ _ (fun i _ => (adelicAbs_units_pos _).le)]
  rfl

lemma det_mem_subring {K : Type} [CommRing K] (S : Subring K) (M : Matrix (Fin n) (Fin n) K)
    (h : ∀ a b, M a b ∈ S) : M.det ∈ S := by
  rw [Matrix.det_apply]
  refine S.sum_mem fun σ _ => ?_
  rw [Units.smul_def]
  exact S.zsmul_mem (S.prod_mem fun i _ => h _ _) _

variable (F) in
/-- Evaluation `𝔸_{F,f} → F_v`. -/
def finEvalF (v : Pl F) : FiniteAdeleRingOf F →+* v.adicCompletion F where
  toFun z := z v
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

lemma det_apply_mem_of_entries {M : Matrix (Fin n) (Fin n) (FiniteAdeleRingOf F)} (v : Pl F)
    (h : ∀ a b, M a b v ∈ v.adicCompletionIntegers F) : M.det v ∈ v.adicCompletionIntegers F := by
  have e : M.det v = (M.map (finEvalF F v)).det := RingHom.map_det (finEvalF F v) M
  rw [e]
  exact det_mem_subring (v.adicCompletionIntegers F).toSubring _ fun a b => h a b

/-- **`D_s = 1` on the pinned `AdelicMaximalCompact`.** The finite part uses integrality of both the
matrix and its inverse. -/
theorem twistFactor_amc (s : ℝ) {k : G F n} (hk : k ∈ AdelicMaximalCompact) : twistFactor s k = 1 := by
  obtain ⟨k₀, hk₀, h, rfl, hint⟩ := hk
  have hmem : h ∈ intDetSet F n :=
    ⟨fun v => det_apply_mem_of_entries v fun a b => (hint a b v).1,
      fun v => det_apply_mem_of_entries v fun a b => (hint a b v).2⟩
  rw [twistFactor_mul, twistFactor, twistFactor, detAbs_jArch_unitary hk₀, detAbs_fai,
    finNorm_det_of_mem hmem, Real.one_rpow, one_mul]

end factor

/-! ### `SmFin`, `prods`, and `InInd` -/

section inind

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-- `SmFin` transports along `T_s`, assembled from the three field lemmas. -/
theorem smFin_twist {φ : AdelicFunction F n} (hφ : SmFin φ) (s : ℝ) : SmFin (twist s φ) :=
  ⟨level_twist hφ s, smooth_twist hφ s, compactFinite_twist hφ s⟩

variable {r : ℕ} {m : Fin r → ℕ}

/-- `Φ ↦ (y ↦ (∏_i D_s(y_i)) Φ(y))`, a linear map. -/
def blockTwistL (s : ℝ) : ((∀ i, G F (m i)) → ℂ) →ₗ[ℂ] ((∀ i, G F (m i)) → ℂ) where
  toFun Φ y := ((∏ i, twistFactor s (y i) : ℝ) : ℂ) * Φ y
  map_add' Φ₁ Φ₂ := by funext y; simp only [Pi.add_apply]; ring
  map_smul' c Φ := by funext y; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- **`prods` goes to `prods`.** On each generator `∏_i φ_i(y_i)` the block twist gives
`∏_i (T_s φ_i)(y_i)`; extend by span. -/
theorem blockTwist_mem_prods (s : ℝ) {σ : ∀ i, Rep F (m i)} {Φ : (∀ i, G F (m i)) → ℂ}
    (hΦ : Φ ∈ prods fun i => ((σ i).V : Set (AdelicFunction F (m i)))) :
    blockTwistL s Φ ∈ prods fun i => ((twistRep (σ i) s).V : Set (AdelicFunction F (m i))) := by
  have hle : (prods fun i => ((σ i).V : Set (AdelicFunction F (m i)))) ≤
      (prods fun i => ((twistRep (σ i) s).V : Set (AdelicFunction F (m i)))).comap (blockTwistL s) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨φ, hφ, rfl⟩
    refine Submodule.subset_span ⟨fun i => twist s (φ i), fun i => ⟨φ i, hφ i, rfl⟩, ?_⟩
    funext y
    simp only [blockTwistL, LinearMap.coe_mk, AddHom.coe_mk, twist_apply, Complex.ofReal_prod,
      Finset.prod_mul_distrib]
  exact hle hΦ

/-- **`InInd`, forward.** -/
theorem inInd_twist {σ : ∀ i, Rep F (m i)} {f : AdelicFunction F (∑ i, m i)} (hf : InInd σ f) (s : ℝ) :
    InInd (fun i => twistRep (σ i) s) (twist s f) := by
  obtain ⟨hsm, hk⟩ := hf
  refine ⟨smFin_twist hsm s, fun k hkK => ?_⟩
  obtain ⟨Φ, hΦ, hΦeq⟩ := hk k hkK
  refine ⟨blockTwistL s Φ, blockTwist_mem_prods s hΦ, fun p y hpy => ?_⟩
  rw [twist_apply, twistFactor_mul, twistFactor_amc s hkK, mul_one, twistFactor_levi s hpy,
    hΦeq p y hpy]
  simp only [blockTwistL, LinearMap.coe_mk, AddHom.coe_mk]
  ring

/-- **`InInd` equivalence** under the simultaneous twist of the function and of every block. -/
theorem inInd_twist_iff {σ : ∀ i, Rep F (m i)} {f : AdelicFunction F (∑ i, m i)} (s : ℝ) :
    InInd σ f ↔ InInd (fun i => twistRep (σ i) s) (twist s f) := by
  refine ⟨fun h => inInd_twist h s, fun h => ?_⟩
  have := inInd_twist h (-s)
  simp only [twistRep_neg, twist_twist, neg_add_cancel, twist_zero] at this
  exact this

end inind

/-! ### `IrrSub` and `IsoTo` for a `SmFin` numerator -/

section iso

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

lemma twist_mem_map_iff (s : ℝ) (X : Submodule ℂ (AdelicFunction F n)) (x : AdelicFunction F n) :
    twist s x ∈ X.map (twistL s) ↔ x ∈ X := by
  constructor
  · rintro ⟨y, hy, hye⟩
    exact twistL_injective s hye ▸ hy
  · intro hx
    exact ⟨x, hx, rfl⟩

/-- **`IrrSub` for a `SmFin` numerator.** Stability is transported in both directions before
irreducibility is used; no automorphy of the numerator is assumed. -/
theorem irrSub_map_twist {V₀ V₁ : Submodule ℂ (AdelicFunction F n)} (h : IrrSub V₀ V₁)
    (hs : ∀ f ∈ V₁, SmFin f) (s : ℝ) : IrrSub (V₀.map (twistL s)) (V₁.map (twistL s)) := by
  have hs₀ : ∀ f ∈ V₀, SmFin f := fun f hf => hs f (h.2.2.1.le hf)
  refine ⟨stable_map_twist hs₀ h.1 s, stable_map_twist hs h.2.1 s,
    Submodule.map_strictMono_of_injective (twistL_injective s) h.2.2.1, fun U hU hWU hUV => ?_⟩
  have hUs : ∀ φ ∈ U, SmFin φ := fun φ hφ => by
    obtain ⟨f, hf, rfl⟩ := hUV hφ
    exact smFin_twist (hs f hf) s
  have hU' := stable_map_twist hUs hU (-s)
  have hW' : V₀ ≤ U.map (twistL (-s)) := by
    rw [← map_twistL_neg V₀ s]; exact Submodule.map_mono hWU
  have hV' : U.map (twistL (-s)) ≤ V₁ := by
    rw [← map_twistL_neg V₁ s]; exact Submodule.map_mono hUV
  have hUU : U = (U.map (twistL (-s))).map (twistL s) := by
    rw [map_twistL_twistL, neg_add_cancel, map_twistL_zero]
  rcases h.2.2.2 _ hU' hW' hV' with h' | h'
  · left; rw [hUU, h']
  · right; rw [hUU, h']

/-- **`IsoTo` transport** by `T_s ∘ A ∘ T_{-s}` on the whole function space, for a `SmFin`
numerator and any denominator `W`. -/
theorem isoTo_twist (P : Rep F n) {V₀ V₁ : Submodule ℂ (AdelicFunction F n)} (h : P.IsoTo V₀ V₁)
    (hs : ∀ f ∈ V₁, SmFin f) (s : ℝ) :
    (twistRep P s).IsoTo (V₀.map (twistL s)) (V₁.map (twistL s)) := by
  obtain ⟨A, himg, hA⟩ := h
  set A' : AdelicFunction F n →ₗ[ℂ] AdelicFunction F n := (twistL s).comp (A.comp (twistL (-s)))
  have hA' : ∀ f, A' (twist s f) = twist s (A f) := fun f => by
    show twist s (A (twist (-s) (twist s f))) = _
    rw [twist_twist, neg_add_cancel, twist_zero]
  have hcomp : A'.comp (twistL s) = (twistL s).comp A := LinearMap.ext fun f => hA' f
  have hAV : ∀ f ∈ V₁, A f ∈ P.V := fun f hf => by
    rw [← himg]; exact Submodule.mem_sup_left ⟨f, hf, rfl⟩
  refine ⟨A', ?_, ?_⟩
  · show (V₁.map (twistL s)).map A' ⊔ P.W.map (twistL s) = P.V.map (twistL s)
    rw [← Submodule.map_comp, hcomp, Submodule.map_comp, ← Submodule.map_sup, himg]
  · rintro _ ⟨f, hf, rfl⟩
    obtain ⟨hker, hlie, hunit, hfin⟩ := hA f hf
    have hAs : SmFin (A f) := (P.aut _ (hAV f hf)).toSmFin
    have hfs := hs f hf
    show (A' (twist s f) ∈ P.W.map (twistL s) ↔ twist s f ∈ V₀.map (twistL s)) ∧ _
    refine ⟨by rw [hA', twist_mem_map_iff, twist_mem_map_iff]; exact hker,
      fun w => ⟨fun e X => ?_, fun e he X => ?_⟩, fun k hk => ?_, fun g => ?_⟩
    · have key : A' (lie (infinitePlaceEmbedding w e) X (twist s f)) -
          lie (infinitePlaceEmbedding w e) X (A' (twist s f)) =
          twist s (A (lie (infinitePlaceEmbedding w e) X f) - lie (infinitePlaceEmbedding w e) X (A f)) := by
        rw [lie_twist (chartIso_real w e) s hfs X, hA', hA', lie_twist (chartIso_real w e) s hAs X, map_add,
          map_smul]
        funext g; simp only [twist_apply, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
      rw [show (twistL s) f = twist s f from rfl, key, twistRep_W, twist_mem_map_iff]; exact (hlie w).1 e X
    · have key : A' (lie (infinitePlaceEmbedding w e) X (twist s f)) -
          lie (infinitePlaceEmbedding w e) X (A' (twist s f)) =
          twist s (A (lie (infinitePlaceEmbedding w e) X f) - lie (infinitePlaceEmbedding w e) X (A f)) := by
        rw [lie_twist (chartIso_complex w e he) s hfs X, hA', hA', lie_twist (chartIso_complex w e he) s hAs X,
          map_add, map_smul]
        funext g; simp only [twist_apply, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
      rw [show (twistL s) f = twist s f from rfl, key, twistRep_W, twist_mem_map_iff]; exact (hlie w).2 e he X
    · have key : A' (rt (jArch k) (twist s f)) - rt (jArch k) (A' (twist s f)) =
          twist s (A (rt (jArch k) f) - rt (jArch k) (A f)) := by
        rw [rt_jArch_unitary_twist s hk, hA', hA', rt_jArch_unitary_twist s hk]
        funext g; simp only [twist_apply, Pi.sub_apply]; ring
      rw [show (twistL s) f = twist s f from rfl, key, twistRep_W, twist_mem_map_iff]; exact hunit k hk
    · have key : A' (rt (finiteAdelicInclusion g) (twist s f)) - rt (finiteAdelicInclusion g) (A' (twist s f)) =
          twist s ((twistFactor s (finiteAdelicInclusion g) : ℂ) •
            (A (rt (finiteAdelicInclusion g) f) - rt (finiteAdelicInclusion g) (A f))) := by
        rw [rt_twist, map_smul, hA', hA', rt_twist]
        funext x; simp only [twist_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
      rw [show (twistL s) f = twist s f from rfl, key, twistRep_W, twist_mem_map_iff]; exact P.W.smul_mem _ (hfin g)

end iso

/-! ### `Constituent` and `Quotient` -/

section cq

variable {F : Type} [Field F] [NumberField F] {r : ℕ} {m : Fin r → ℕ}

/-- **`Constituent`, forward.** -/
theorem constituent_twist {P : Rep F (∑ i, m i)} {σ : ∀ i, Rep F (m i)} (h : P.Constituent σ) (s : ℝ) :
    (twistRep P s).Constituent fun i => twistRep (σ i) s := by
  obtain ⟨V₀, V₁, hirr, hind, hiso⟩ := h
  have hs : ∀ f ∈ V₁, SmFin f := fun f hf => (hind f hf).1
  refine ⟨V₀.map (twistL s), V₁.map (twistL s), irrSub_map_twist hirr hs s, ?_, isoTo_twist P hiso hs s⟩
  rintro _ ⟨f, hf, rfl⟩
  exact inInd_twist (hind f hf) s

/-- **`Constituent` equivalence** under the simultaneous twist of target and blocks. -/
theorem constituent_twist_iff (P : Rep F (∑ i, m i)) (σ : ∀ i, Rep F (m i)) (s : ℝ) :
    P.Constituent σ ↔ (twistRep P s).Constituent fun i => twistRep (σ i) s := by
  refine ⟨fun h => constituent_twist h s, fun h => ?_⟩
  have := constituent_twist h (-s)
  simp only [twistRep_neg] at this
  exact this

/-- **`Quotient`, forward.** Every newly induced function lies in `T_s V₁`: pull it back by
`T_{-s}` and use the old membership equivalence. -/
theorem quotient_twist {P : Rep F (∑ i, m i)} {σ : ∀ i, Rep F (m i)} (h : P.Quotient σ) (s : ℝ) :
    (twistRep P s).Quotient fun i => twistRep (σ i) s := by
  obtain ⟨V₀, V₁, hirr, hind, hiso⟩ := h
  have hs : ∀ f ∈ V₁, SmFin f := fun f hf => ((hind f).1 hf).1
  refine ⟨V₀.map (twistL s), V₁.map (twistL s), irrSub_map_twist hirr hs s, fun f' => ⟨?_, fun hf' => ?_⟩,
    isoTo_twist P hiso hs s⟩
  · rintro ⟨f, hf, rfl⟩
    exact inInd_twist ((hind f).1 hf) s
  · have hback : twist s (twist (-s) f') = f' := by rw [twist_twist, add_neg_cancel, twist_zero]
    have h1 : InInd σ (twist (-s) f') := (inInd_twist_iff s).2 (by rw [hback]; exact hf')
    exact ⟨twist (-s) f', (hind _).2 h1, hback⟩

/-- **`Quotient` equivalence.** -/
theorem quotient_twist_iff (P : Rep F (∑ i, m i)) (σ : ∀ i, Rep F (m i)) (s : ℝ) :
    P.Quotient σ ↔ (twistRep P s).Quotient fun i => twistRep (σ i) s := by
  refine ⟨fun h => quotient_twist h s, fun h => ?_⟩
  have := quotient_twist h (-s)
  simp only [twistRep_neg] at this
  exact this

end cq

/-! ### `Cuspidal` and `HasCentralExponent₃` -/

section cusp

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

lemma uni_upperTriangular {i : ℕ} (x : Blk n i → Ad F) :
    ((uni x : G F n) : Matrix (Fin n) (Fin n) (Ad F)).BlockTriangular id := by
  intro a b hba
  have hab : a ≠ b := fun h => by rw [h] at hba; exact lt_irrefl _ hba
  show (1 + RamanujanSelberg.blk x : Matrix (Fin n) (Fin n) (Ad F)) a b = 0
  rw [Matrix.add_apply, Matrix.one_apply_ne hab, zero_add]
  simp only [RamanujanSelberg.blk, Matrix.of_apply]
  rw [dite_eq_right]
  rintro ⟨h1, h2⟩
  exact absurd (lt_of_lt_of_le h1 h2) (not_lt.2 (le_of_lt hba))

lemma det_uni {i : ℕ} (x : Blk n i → Ad F) : ((uni x : G F n) : Matrix (Fin n) (Fin n) (Ad F)).det = 1 := by
  rw [Matrix.det_of_isUpperTriangular (uni_upperTriangular x)]
  refine Finset.prod_eq_one fun a _ => ?_
  show (1 + RamanujanSelberg.blk x : Matrix (Fin n) (Fin n) (Ad F)) a a = 1
  rw [Matrix.add_apply, Matrix.one_apply_eq]
  simp only [RamanujanSelberg.blk, Matrix.of_apply]
  rw [dite_eq_right, add_zero]
  rintro ⟨h1, h2⟩
  exact absurd (lt_of_lt_of_le h1 h2) (lt_irrefl _)

lemma twistFactor_uni (s : ℝ) {i : ℕ} (x : Blk n i → Ad F) : twistFactor s (uni x : G F n) = 1 := by
  have h : ((Matrix.GeneralLinearGroup.det (uni x : G F n) : (Ad F)ˣ) : Ad F) = 1 := by
    rw [Matrix.GeneralLinearGroup.val_det_apply, det_uni]
  rw [twistFactor, detAbs, h, adelicAbs_one, Real.one_rpow]

/-- **Constant terms scale by `D_s(g)`**, since unipotent determinants are one. -/
theorem hasVanishingConstantTerms_twist {φ : AdelicFunction F n} (hφ : HasVanishingConstantTerms φ)
    (s : ℝ) : HasVanishingConstantTerms (twist s φ) := by
  intro i hi hin μ _ E hE g
  have : (fun x : Blk n i → Ad F => twist s φ (uni x * g)) =
      fun x : Blk n i → Ad F => (twistFactor s g : ℂ) * φ (uni x * g) := by
    funext x; rw [twist_apply, twistFactor_mul, twistFactor_uni, one_mul]
  rw [this, MeasureTheory.integral_const_mul, hφ i hi hin μ E hE g, mul_zero]

/-- **`Cuspidal` transports.** -/
theorem cuspidal_twistRep {P : Rep F n} (hP : P.Cuspidal) (s : ℝ) : (twistRep P s).Cuspidal := by
  obtain ⟨hn, hW, hct⟩ := hP
  refine ⟨hn, by rw [twistRep_W, hW, Submodule.map_bot], ?_⟩
  rintro _ ⟨φ, hφ, rfl⟩
  exact hasVanishingConstantTerms_twist (hct φ hφ) s

theorem cuspidal_twistRep_iff (P : Rep F n) (s : ℝ) : P.Cuspidal ↔ (twistRep P s).Cuspidal :=
  ⟨fun h => cuspidal_twistRep h s, fun h => by simpa only [twistRep_neg] using cuspidal_twistRep h (-s)⟩

/-- **`HasCentralExponent₃` transports with `x ↦ x + s`** (not `x + n s`): multiply each scalar
witness at `z` by `|z|^{n s}`; the required modulus becomes `|z|^{n(x + s)}`. -/
theorem hasCentralExponent₃_twistRep {P : Rep F n} {x : ℝ} (hP : P.HasCentralExponent₃ x) (s : ℝ) :
    (twistRep P s).HasCentralExponent₃ (x + s) := by
  intro z
  obtain ⟨c, hc, hcW⟩ := hP z
  have hz := adelicAbs_units_pos z
  refine ⟨c * ((adelicAbs (z : Ad F) ^ ((n : ℝ) * s) : ℝ) : ℂ), ?_, ?_⟩
  · rw [norm_mul, hc, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.rpow_pos_of_pos hz _),
      ← Real.rpow_add hz]
    congr 1; ring
  · rintro _ ⟨φ, hφ, rfl⟩
    refine ⟨((adelicAbs (z : Ad F) ^ ((n : ℝ) * s) : ℝ) : ℂ) •
      (rt (blockScalarDiagonal n z) φ - c • φ), P.W.smul_mem _ (hcW φ hφ), ?_⟩
    show twist s _ = rt (blockScalarDiagonal n z) (twist s φ) - _ • twist s φ
    rw [rt_twist, twistFactor_scalar]
    funext g; simp only [twist_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

theorem hasCentralExponent₃_twistRep_iff (P : Rep F n) (x s : ℝ) :
    P.HasCentralExponent₃ x ↔ (twistRep P s).HasCentralExponent₃ (x + s) := by
  refine ⟨fun h => hasCentralExponent₃_twistRep h s, fun h => ?_⟩
  have := hasCentralExponent₃_twistRep h (-s)
  rwa [twistRep_neg, add_neg_cancel_right] at this

end cusp

end PGLDecorated

end
