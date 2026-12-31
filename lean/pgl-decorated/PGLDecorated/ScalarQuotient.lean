import PGLDecorated.EmbeddedEquiv

/-!
# The adelic scalar quotient `GL_n(𝔸_F)/𝔸_F^×` and descent of actual cusp spaces

Reference: `PGL-PINNED-CENTRAL-BRIDGE.md` §6 (at `7bb8901`), "The scalar quotient on actual
functions", and `PGL-FULL-CLOSURE.md` Lemma 3.2.

**The group.** `PGLAd F n := G F n ⧸ scalarSubgroup F n`.
* `G F n = GL_n(𝔸_F)` is the pinned adelic group (`RamanujanSelberg.G`).
* `scalarSubgroup` is the range of the pinned idèle scalars `z ↦ blockScalarDiagonal n z`,
  `z ∈ 𝔸_F^×`; it is central, hence normal.

`PGLAd` is the **scalar quotient**. It is *not* the independently defined restricted product
`∏' PGL_n(F_v)` of local projective groups.
* Proved here: each local group `GL_n(F_v)/F_v^×` maps **injectively** into `PGLAd`
  (`localToAd_injective`), via the pinned `finitePlaceEmbedding`.
* Not formalized here: the identification of `PGLAd` with that restricted product. That is the
  surjectivity of Lemma 3.1 (Hilbert 90 together with integral lifting almost everywhere); see
  gate **G-RP** in `DEPENDENCIES.md`.

**Functions.**
* `pbL : (PGLAd → ℂ) →ₗ AdelicFunction` is pullback along the projection.
* `descL` descends through the chosen representative `Quotient.out`.
* `descL ∘ pbL = id` always. `pbL ∘ descL = id` exactly on scalar-invariant functions
  (`pbL_descL_iff`).
* So `scalarInvSubmodule ≃ₗ (PGLAd → ℂ)` (`descEquiv`), with both inverse laws.

**Structure transported, all proved, not defined by pullback:**
* *Rational left invariance* (`leftRatInv_iff`). The upstream `IsAut.inv` for `φ` is equivalent
  to invariance of `descL φ` under the image of `GL_n(F)`.
* *Right translations* (`descL_rt`). Descent intertwines `rt h` with right translation by
  `proj h` on `PGLAd`.
* *The constant-term test* (`hasVanishingConstantTerms_iff`). The pinned
  `HasVanishingConstantTerms φ` is equivalent to the same integrals of `descL φ` along the
  projected unipotent radicals. Those radicals embed in `PGLAd`
  (`proj_uni_injective`: a unipotent radical meets the scalars trivially).

**Application to `embeddedEquiv`.** For every actual embedded cusp `P : AutPt F n rec`,
`descSpace P = P.V.map descL` has the following properties:
* `P.V ≃ₗ descSpace P` (`descSpaceEquiv`), and pullback recovers `P.V` exactly
  (`map_pbL_descSpace`);
* every element is left `GL_n(F)`-invariant;
* the space is stable under right translation by the projected finite adelic group and by the
  projected archimedean maximal compact;
* every element satisfies the transported constant-term test.

`embeddedEquiv_descSpace` states this for `embeddedEquiv … q`, for every class `q`.

**Rank one regression.**
* `PGLAd F 1` is trivial (`pglAd_one_subsingleton`).
* Scalar-invariant functions on `GL_1(𝔸)` are constant (`scalarInv_one_const`).
* Every rank-one `AutPt` descends to constants.

**Not done (gates).** Intrinsic smoothness, `K`-finiteness, centre-finiteness and growth on
`PGLAd` (§6, "Charts and growth" and "Capelli") are **not** defined by pullback and called proved.
The one analytic statement proved is `adjHeight`, §6's adjoint height, together with its exact
invariance under archimedean scalars (`adjHeight_scalar`) and the comparison
`adjHeight ≤ 1 + height²` with the pinned `height` (`adjHeight_le`).
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain MeasureTheory Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-! ### The scalar subgroup and the quotient group -/

variable (F n) in
/-- The pinned idèle scalars `z ↦ z · 1_n` as a homomorphism `𝔸_F^× → GL_n(𝔸_F)`. -/
def scalarHom : (Ad F)ˣ →* G F n where
  toFun z := blockScalarDiagonal n z
  map_one' := blockScalarDiagonal_one
  map_mul' z w := blockScalarDiagonal_mul z w

variable (F n) in
/-- The subgroup of idèle scalars. -/
def scalarSubgroup : Subgroup (G F n) := (scalarHom F n).range

lemma mem_scalarSubgroup {g : G F n} : g ∈ scalarSubgroup F n ↔ ∃ z : (Ad F)ˣ, blockScalarDiagonal n z = g :=
  Iff.rfl

instance scalarSubgroup_normal : (scalarSubgroup F n).Normal :=
  ⟨fun s hs g => by
    obtain ⟨z, rfl⟩ := hs
    refine ⟨z, ?_⟩
    show blockScalarDiagonal n z = g * blockScalarDiagonal n z * g⁻¹
    rw [blockScalarDiagonal_comm, mul_assoc, mul_inv_cancel, mul_one]⟩

variable (F n) in
/-- **The adelic scalar quotient** `GL_n(𝔸_F)/𝔸_F^×`. -/
abbrev PGLAd : Type := G F n ⧸ scalarSubgroup F n

variable (F n) in
/-- The projection `GL_n(𝔸_F) → PGLAd`. -/
def proj : G F n →* PGLAd F n := QuotientGroup.mk' (scalarSubgroup F n)

lemma proj_surjective : Function.Surjective (proj F n) := QuotientGroup.mk'_surjective _

lemma proj_eq_iff (g g' : G F n) : proj F n g = proj F n g' ↔ ∃ z : (Ad F)ˣ, g' = g * blockScalarDiagonal n z := by
  rw [proj, QuotientGroup.mk'_apply, QuotientGroup.mk'_apply, QuotientGroup.eq]
  constructor
  · rintro ⟨z, hz⟩; exact ⟨z, by rw [show blockScalarDiagonal n z = g⁻¹ * g' from hz]; group⟩
  · rintro ⟨z, rfl⟩; exact ⟨z, by show blockScalarDiagonal n z = g⁻¹ * (g * blockScalarDiagonal n z); group⟩

lemma proj_scalar (z : (Ad F)ˣ) : proj F n (blockScalarDiagonal n z) = 1 :=
  (QuotientGroup.eq_one_iff _).2 ⟨z, rfl⟩

variable (F n) in
/-- The image of `GL_n(F)` (rational points) in `PGLAd`. -/
def ratMap : GL (Fin n) F →* PGLAd F n := (proj F n).comp (Matrix.GeneralLinearGroup.map (algebraMap F (Ad F)))

/-! ### Pullback and descent of complex functions -/

/-- A function on `GL_n(𝔸_F)` invariant under the idèle scalars. -/
def ScalarInv (φ : AdelicFunction F n) : Prop := ∀ z : (Ad F)ˣ, rt (blockScalarDiagonal n z) φ = φ

variable (F n) in
/-- Pullback along `proj`. -/
def pbL : (PGLAd F n → ℂ) →ₗ[ℂ] AdelicFunction F n where
  toFun f := f ∘ proj F n
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

variable (F n) in
/-- Descent through the chosen representatives. -/
def descL : AdelicFunction F n →ₗ[ℂ] (PGLAd F n → ℂ) where
  toFun φ q := φ (Quotient.out q)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

lemma pbL_apply (f : PGLAd F n → ℂ) (g : G F n) : pbL F n f g = f (proj F n g) := rfl

lemma descL_apply (φ : AdelicFunction F n) (q : PGLAd F n) : descL F n φ q = φ (Quotient.out q) := rfl

/-- The projection of a representative is the class. -/
lemma proj_out (q : PGLAd F n) : proj F n (Quotient.out q) = q := Quotient.out_eq q

lemma out_proj (g : G F n) : ∃ z : (Ad F)ˣ, Quotient.out (proj F n g) = g * blockScalarDiagonal n z :=
  (proj_eq_iff g _).1 (proj_out _).symm

/-- **Inverse law (1).** `descL ∘ pbL = id`. -/
theorem descL_pbL (f : PGLAd F n → ℂ) : descL F n (pbL F n f) = f := by
  funext q; rw [descL_apply, pbL_apply, proj_out]

/-- Pullbacks are scalar invariant. -/
theorem scalarInv_pbL (f : PGLAd F n → ℂ) : ScalarInv (pbL F n f) := by
  intro z; funext g
  simp only [rt, pbL_apply, map_mul, proj_scalar, mul_one]

/-- **Inverse law (2).** `pbL ∘ descL = id` exactly on scalar-invariant functions. -/
theorem pbL_descL_iff (φ : AdelicFunction F n) : pbL F n (descL F n φ) = φ ↔ ScalarInv φ := by
  constructor
  · intro h; rw [← h]; exact scalarInv_pbL _
  · intro h; funext g
    obtain ⟨z, hz⟩ := out_proj (F := F) (n := n) g
    rw [pbL_apply, descL_apply, hz]
    exact congrFun (h z) g

variable (F n) in
/-- The scalar-invariant functions. -/
def scalarInvSubmodule : Submodule ℂ (AdelicFunction F n) where
  carrier := {φ | ScalarInv φ}
  add_mem' {φ ψ} hφ hψ z := by
    funext g; simp only [rt, Pi.add_apply]
    exact congrArg₂ (· + ·) (congrFun (hφ z) g) (congrFun (hψ z) g)
  zero_mem' z := rfl
  smul_mem' c φ hφ z := by
    funext g; simp only [rt, Pi.smul_apply, smul_eq_mul]
    exact congrArg (c * ·) (congrFun (hφ z) g)

variable (F n) in
/-- **Scalar-invariant functions on `GL_n(𝔸_F)` = all functions on `PGLAd`.** -/
def descEquiv : scalarInvSubmodule F n ≃ₗ[ℂ] (PGLAd F n → ℂ) where
  toFun φ := descL F n φ.1
  invFun f := ⟨pbL F n f, scalarInv_pbL f⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv φ := Subtype.ext ((pbL_descL_iff φ.1).2 φ.2)
  right_inv f := descL_pbL f

/-! ### Rational left invariance and right translations -/

/-- Left invariance under `GL_n(F)`, the pinned `IsAut.inv`. -/
def LeftRatInv (φ : AdelicFunction F n) : Prop :=
  ∀ (γ : GL (Fin n) F) g, φ (Matrix.GeneralLinearGroup.map (algebraMap F (Ad F)) γ * g) = φ g

/-- **Rational invariance transports.** For a scalar-invariant `φ`, `φ` is left `GL_n(F)`-invariant
iff `descL φ` is invariant under left multiplication by the image of `GL_n(F)`. -/
theorem leftRatInv_iff {φ : AdelicFunction F n} (hφ : ScalarInv φ) :
    LeftRatInv φ ↔ ∀ (γ : GL (Fin n) F) (q : PGLAd F n), descL F n φ (ratMap F n γ * q) = descL F n φ q := by
  have key : ∀ g, descL F n φ (proj F n g) = φ g := fun g => congrFun ((pbL_descL_iff φ).2 hφ) g
  constructor
  · intro h γ q
    obtain ⟨g, rfl⟩ := proj_surjective q
    rw [ratMap, MonoidHom.comp_apply, ← map_mul, key, key, h]
  · intro h γ g
    rw [← key, ← key g, map_mul]
    exact h γ (proj F n g)

/-- Right translation on `PGLAd`. -/
def rtQ (q : PGLAd F n) (f : PGLAd F n → ℂ) : PGLAd F n → ℂ := fun x => f (x * q)

lemma scalarInv_rt {φ : AdelicFunction F n} (hφ : ScalarInv φ) (h : G F n) : ScalarInv (rt h φ) := by
  intro z
  rw [← rt_mul, ← blockScalarDiagonal_comm, rt_mul, hφ]

/-- **Right translations transport.** `pbL` intertwines `rtQ (proj h)` with `rt h`, and `descL`
does on scalar-invariant functions. -/
theorem pbL_rtQ (h : G F n) (f : PGLAd F n → ℂ) : pbL F n (rtQ (proj F n h) f) = rt h (pbL F n f) := by
  funext g; simp [pbL_apply, rtQ, rt, map_mul]

theorem descL_rt {φ : AdelicFunction F n} (hφ : ScalarInv φ) (h : G F n) :
    descL F n (rt h φ) = rtQ (proj F n h) (descL F n φ) := by
  have e : pbL F n (descL F n (rt h φ)) = pbL F n (rtQ (proj F n h) (descL F n φ)) := by
    rw [(pbL_descL_iff _).2 (scalarInv_rt hφ h), pbL_rtQ, (pbL_descL_iff _).2 hφ]
  have := congrArg (descL F n) e
  rwa [descL_pbL, descL_pbL] at this

/-! ### The unipotent radicals and the constant-term test -/

lemma blk_add {A : Type} [CommRing A] {i : ℕ} (x y : Blk n i → A) :
    RamanujanSelberg.blk (x + y) = RamanujanSelberg.blk x + RamanujanSelberg.blk y := by
  ext c d
  simp only [RamanujanSelberg.blk, Matrix.of_apply, Matrix.add_apply]
  split_ifs <;> simp

lemma uni_add {A : Type} [CommRing A] {i : ℕ} (x y : Blk n i → A) :
    (uni (x + y) : GL (Fin n) A) = uni x * uni y := by
  apply Units.ext
  show 1 + RamanujanSelberg.blk (x + y) = (1 + RamanujanSelberg.blk x) * (1 + RamanujanSelberg.blk y)
  rw [blk_add, add_mul, mul_add, mul_add, one_mul, mul_one, one_mul, RamanujanSelberg.blk_mul, add_zero]
  abel

/-- **A unipotent radical meets the scalars trivially.** For `0 < n`, `uni x` scalar forces
`x = 0`. -/
lemma uni_eq_scalar {i : ℕ} (hn : 0 < n) (x : Blk n i → Ad F) (z : (Ad F)ˣ)
    (h : (uni x : G F n) = blockScalarDiagonal n z) : x = 0 := by
  have hval := congrArg Units.val h
  rw [blockScalarDiagonal_eq_scalar] at hval
  -- diagonal entries of `uni x` are `1`, so `z = 1`
  have hz : (z : Ad F) = 1 := by
    have := congrFun (congrFun hval ⟨0, hn⟩) ⟨0, hn⟩
    simp only [uni, Units.val_mk, Matrix.add_apply, Matrix.one_apply_eq, Matrix.scalar_apply,
      Matrix.diagonal_apply_eq] at this
    have h0 : RamanujanSelberg.blk x ⟨0, hn⟩ ⟨0, hn⟩ = 0 := by
      simp only [RamanujanSelberg.blk, Matrix.of_apply]
      rw [dite_eq_right (by omega)]
    rw [h0, add_zero] at this; exact this.symm
  funext p
  have := congrFun (congrFun hval p.1.1) p.1.2
  have hne : p.1.1 ≠ p.1.2 := fun e => by have := p.2; omega
  simp only [uni, Units.val_mk, Matrix.add_apply, Matrix.one_apply_ne hne, Matrix.scalar_apply,
    Matrix.diagonal_apply_ne _ hne, zero_add] at this
  have hb : RamanujanSelberg.blk x p.1.1 p.1.2 = x p := by
    simp only [RamanujanSelberg.blk, Matrix.of_apply]
    rw [dite_eq_left p.2]
  rw [hb] at this; exact this

/-- The projected unipotent radical is injective, so the constant-term integrals on `PGLAd` are
over a faithful copy of `Blk n i → 𝔸_F`. -/
theorem proj_uni_injective {i : ℕ} (hn : 0 < n) :
    Function.Injective fun x : Blk n i → Ad F => proj F n (uni x) := by
  intro x y hxy
  have h1 : proj F n (uni (x - y)) = 1 := by
    have e : (uni (x - y) : G F n) = uni x * (uni y)⁻¹ := by
      have : (uni x : G F n) = uni (x - y) * uni y := by rw [← uni_add, sub_add_cancel]
      rw [this]; group
    simp only at hxy
    rw [e, map_mul, map_inv, hxy, mul_inv_cancel]
  obtain ⟨z, hz⟩ := (QuotientGroup.eq_one_iff _).1 h1
  exact sub_eq_zero.1 (uni_eq_scalar hn (x - y) z hz.symm)

/-- The constant-term vanishing test on `PGLAd`, with the projected unipotent radicals. -/
def QHasVanishingConstantTerms (f : PGLAd F n → ℂ) : Prop :=
  ∀ i, 0 < i → i < n → ∀ (μ : Measure (Blk n i → Ad F)) [μ.IsAddHaarMeasure] (E : Set (Blk n i → Ad F)),
    IsAddFundamentalDomain (AddSubgroup.pi Set.univ fun _ : Blk n i => AdeleRing.principalSubgroup (𝓞 F) F) E μ →
    ∀ q, ∫ x in E, f (proj F n (uni x) * q) ∂μ = 0

/-- **The constant-term test transports.** -/
theorem hasVanishingConstantTerms_pbL_iff (f : PGLAd F n → ℂ) :
    HasVanishingConstantTerms (pbL F n f) ↔ QHasVanishingConstantTerms f := by
  constructor
  · intro h i hi hin μ _ E hE q
    obtain ⟨g, rfl⟩ := proj_surjective q
    have := h i hi hin μ E hE g
    simpa [pbL_apply, map_mul] using this
  · intro h i hi hin μ _ E hE g
    have := h i hi hin μ E hE (proj F n g)
    simpa [pbL_apply, map_mul] using this

theorem hasVanishingConstantTerms_iff {φ : AdelicFunction F n} (hφ : ScalarInv φ) :
    HasVanishingConstantTerms φ ↔ QHasVanishingConstantTerms (descL F n φ) := by
  rw [← hasVanishingConstantTerms_pbL_iff, (pbL_descL_iff φ).2 hφ]

/-! ### Local projective groups embed (but `PGLAd` is not defined as a restricted product) -/

variable (n) in
/-- Local scalars `F_v^× → GL_n(F_v)`. -/
def localScalarSubgroup (v : Pl F) : Subgroup (GL (Fin n) (v.adicCompletion F)) :=
  (⟨⟨fun z => blockScalarDiagonal n z, blockScalarDiagonal_one⟩, blockScalarDiagonal_mul⟩ :
    (v.adicCompletion F)ˣ →* GL (Fin n) (v.adicCompletion F)).range

instance (v : Pl F) : (localScalarSubgroup n v).Normal :=
  ⟨fun s hs g => by
    obtain ⟨z, rfl⟩ := hs
    refine ⟨z, ?_⟩
    show blockScalarDiagonal n z = g * blockScalarDiagonal n z * g⁻¹
    rw [blockScalarDiagonal_comm, mul_assoc, mul_inv_cancel, mul_one]⟩

/-- The map `GL_n(F_v)/F_v^× → PGLAd` induced by the pinned `finitePlaceEmbedding`. -/
def localToAd (v : Pl F) : GL (Fin n) (v.adicCompletion F) ⧸ localScalarSubgroup n v →* PGLAd F n :=
  QuotientGroup.lift _ ((proj F n).comp (finitePlaceEmbedding v)) fun s hs => by
    obtain ⟨z, rfl⟩ := hs
    show proj F n (finitePlaceEmbedding v (blockScalarDiagonal n z)) = 1
    rw [finitePlaceEmbedding_scalar, proj_scalar]

/-- **Each local projective group embeds in `PGLAd`.** -/
theorem localToAd_injective (v : Pl F) (hn : 0 < n) : Function.Injective (localToAd (F := F) (n := n) v) := by
  rw [injective_iff_map_eq_one]
  intro q hq
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
  obtain ⟨z, hz⟩ := (QuotientGroup.eq_one_iff _).1 (hq : proj F n (finitePlaceEmbedding v g) = 1)
  -- read the `v`-component of `finitePlaceEmbedding v g = z · 1`
  have hz' : (blockScalarDiagonal n z : G F n) = finitePlaceEmbedding v g := hz
  have hval := congrArg Units.val hz'
  rw [blockScalarDiagonal_eq_scalar, finitePlaceEmbedding_eq] at hval
  have key : ∀ a b, g.val a b = ((Matrix.scalar (Fin n) (z : Ad F)) a b).2 v := by
    intro a b
    have h1 : ((Matrix.scalar (Fin n) (z : Ad F)) a b).2 v =
        (((emb (placeIncl F v) g : GL (Fin n) (Ad F)) : Matrix (Fin n) (Fin n) (Ad F)) a b).2 v := by
      rw [hval]
    rw [h1]
    symm
    show ((1 : Matrix (Fin n) (Fin n) (Ad F)) a b).2 v +
      RestrictedProduct.single (fun w : Pl F => w.adicCompletionIntegers F) v
        (g.val a b - (1 : Matrix (Fin n) (Fin n) (v.adicCompletion F)) a b) v = g.val a b
    rw [RestrictedProduct.single_eq_same]
    by_cases hab : a = b
    · subst hab
      rw [Matrix.one_apply_eq, Matrix.one_apply_eq]
      show (1 : v.adicCompletion F) + (g.val a a - 1) = g.val a a
      ring
    · rw [Matrix.one_apply_ne hab, Matrix.one_apply_ne hab]
      show (0 : v.adicCompletion F) + (g.val a b - 0) = g.val a b
      ring
  have hgval : g.val = Matrix.scalar (Fin n) ((z : Ad F).2 v) := by
    ext a b
    rw [key]
    by_cases hab : a = b
    · subst hab; simp [Matrix.scalar_apply]
    · simp [Matrix.scalar_apply, Matrix.diagonal_apply_ne _ hab]; rfl
  have hu : IsUnit ((z : Ad F).2 v) := by
    have hdet : IsUnit (g.val.det) := (Matrix.isUnit_iff_isUnit_det _).1 g.isUnit
    rw [hgval, CGroup.det_scalar'] at hdet
    exact (isUnit_pow_iff hn.ne').1 hdet
  refine (QuotientGroup.eq_one_iff _).2 ⟨hu.unit, Units.ext ?_⟩
  show (blockScalarDiagonal n hu.unit : GL (Fin n) (v.adicCompletion F)).val = g.val
  rw [blockScalarDiagonal_eq_scalar, IsUnit.unit_spec, hgval]

/-! ### Application to the actual embedded cusps of `embeddedEquiv` -/

/-- Every function of an embedded `Rep` with trivial scalar action is scalar invariant. -/
lemma scalarInv_of_trivCC {P : Rep F n} (hW : P.W = ⊥) (hP : TrivCC P) {φ : AdelicFunction F n} (hφ : φ ∈ P.V) :
    ScalarInv φ := fun z => by
  have := hP z φ hφ
  rw [hW, Submodule.mem_bot, sub_eq_zero] at this
  exact this

/-- The descended cusp space on `PGLAd`. -/
def descSpace (P : Rep F n) : Submodule ℂ (PGLAd F n → ℂ) := P.V.map (descL F n)

/-- Descent is injective on an embedded scalar-invariant cusp space, so `P.V ≃ₗ descSpace P`. -/
def descSpaceEquiv {P : Rep F n} (hW : P.W = ⊥) (hP : TrivCC P) : P.V ≃ₗ[ℂ] descSpace P :=
  LinearEquiv.ofInjective ((descL F n).domRestrict P.V) (by
    intro φ ψ h
    apply Subtype.ext
    have h' := congrArg (pbL F n) h
    simp only [LinearMap.domRestrict_apply] at h'
    rwa [(pbL_descL_iff _).2 (scalarInv_of_trivCC hW hP φ.2),
      (pbL_descL_iff _).2 (scalarInv_of_trivCC hW hP ψ.2)] at h') |>.trans
    (LinearEquiv.ofEq _ _ (by rw [LinearMap.range_domRestrict]; rfl))

/-- Pullback recovers the original cusp space exactly. -/
theorem map_pbL_descSpace {P : Rep F n} (hW : P.W = ⊥) (hP : TrivCC P) :
    (descSpace P).map (pbL F n) = P.V := by
  rw [descSpace, ← Submodule.map_comp]
  ext φ
  simp only [Submodule.mem_map, LinearMap.coe_comp, Function.comp_apply]
  constructor
  · rintro ⟨ψ, hψ, rfl⟩; rwa [(pbL_descL_iff _).2 (scalarInv_of_trivCC hW hP hψ)]
  · intro hφ; exact ⟨φ, hφ, (pbL_descL_iff _).2 (scalarInv_of_trivCC hW hP hφ)⟩

/-- **Descent of an actual embedded cusp.** -/
theorem descSpace_props {rec : Rec} (P : AutPt F n rec) :
    (∀ f ∈ descSpace P.1, ∀ (γ : GL (Fin n) F) q, f (ratMap F n γ * q) = f q) ∧
    (∀ f ∈ descSpace P.1, ∀ h, rtQ (proj F n (finiteAdelicInclusion h)) f ∈ descSpace P.1) ∧
    (∀ f ∈ descSpace P.1, ∀ k ∈ UnitaryMatrices n (InfiniteAdeleSpace F), rtQ (proj F n (jArch k)) f ∈ descSpace P.1) ∧
    (∀ f ∈ descSpace P.1, QHasVanishingConstantTerms f) := by
  obtain ⟨P, hcusp, hcc, -⟩ := P
  have hW : P.W = ⊥ := hcusp.2.1
  refine ⟨?_, ?_, ?_, ?_⟩
  · rintro _ ⟨φ, hφ, rfl⟩ γ q
    exact (leftRatInv_iff (scalarInv_of_trivCC hW hcc hφ)).1 (fun γ g => (P.aut φ hφ).inv γ g) γ q
  · rintro _ ⟨φ, hφ, rfl⟩ h
    rw [← descL_rt (scalarInv_of_trivCC hW hcc hφ)]
    exact ⟨_, ((P.irr.2.1 φ hφ).2.2 h), rfl⟩
  · rintro _ ⟨φ, hφ, rfl⟩ k hk
    rw [← descL_rt (scalarInv_of_trivCC hW hcc hφ)]
    exact ⟨_, ((P.irr.2.1 φ hφ).2.1 k hk), rfl⟩
  · rintro _ ⟨φ, hφ, rfl⟩
    exact (hasVanishingConstantTerms_iff (scalarInv_of_trivCC hW hcc hφ)).1 (hcusp.2.2 φ hφ)


section equiv
variable {ℓ : ℕ} [Fact ℓ.Prime] {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
  (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
  (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
  (hFact : MainClauses.ArithmeticGeometry.FlathDecomposition.Factorisation F)
  (hU : MainClauses.ArithmeticGeometry.FlathDecomposition.Uniqueness F rec)
  (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR : ∀ r, Mirror.Model.AdicReciprocity rec F r ι)
  (hSA : Mirror.Model.StrongArtinIsobaric rec F)
  (hCI : CuspFamiliesIsobaric rec F) (hR : CuspidalRecordUnique rec F)

/-- **The cusps of `embeddedEquiv` descend to `PGLAd`.** For every `SL_n`-conjugacy class `q`, the
actual cusp space `V` of the record `embeddedEquiv … q` has the following properties:
* `V ≃ₗ descSpace` by descent, and pullback of `descSpace` is `V` exactly;
* `descSpace` consists of left `GL_n(F)`-invariant functions;
* it is stable under right translation by the projected finite adeles and by the projected
  archimedean maximal compact;
* every element satisfies the transported constant-term test. -/
theorem embeddedEquiv_descSpace (q : SLClass F ℓ n) :
    let P := embeddedEquiv hA hL hLD hFr hLCC hFact hU ι hAR hSA hCI hR q
    Nonempty (P.1.V ≃ₗ[ℂ] descSpace P.1) ∧ (descSpace P.1).map (pbL F n) = P.1.V ∧
    (∀ f ∈ descSpace P.1, ∀ (γ : GL (Fin n) F) x, f (ratMap F n γ * x) = f x) ∧
    (∀ f ∈ descSpace P.1, ∀ h, rtQ (proj F n (finiteAdelicInclusion h)) f ∈ descSpace P.1) ∧
    (∀ f ∈ descSpace P.1, ∀ k ∈ UnitaryMatrices n (InfiniteAdeleSpace F), rtQ (proj F n (jArch k)) f ∈ descSpace P.1) ∧
    (∀ f ∈ descSpace P.1, QHasVanishingConstantTerms f) := by
  intro P
  have hW : P.1.W = ⊥ := P.2.1.2.1
  exact ⟨⟨descSpaceEquiv hW P.2.2.1⟩, map_pbL_descSpace hW P.2.2.1, descSpace_props P⟩
end equiv

/-! ### Rank one regression -/

/-- `GL_1(𝔸_F)` consists of scalars, so `PGLAd F 1` is trivial. -/
theorem pglAd_one_subsingleton : Subsingleton (PGLAd F 1) := by
  refine ⟨fun q q' => ?_⟩
  obtain ⟨g, rfl⟩ := proj_surjective q
  obtain ⟨g', rfl⟩ := proj_surjective q'
  have hs : ∀ h : G F 1, proj F 1 h = 1 := fun h => by
    have hu : IsUnit (h.val 0 0) := by
      have := (Matrix.isUnit_iff_isUnit_det _).1 h.isUnit
      simpa [Matrix.det_fin_one] using this
    refine (QuotientGroup.eq_one_iff _).2 ⟨hu.unit, ?_⟩
    ext a b; fin_cases a; fin_cases b
    simp [scalarHom, blockScalarDiagonal, IsUnit.unit_spec]
  rw [hs g, hs g']

/-- Scalar-invariant functions on `GL_1(𝔸_F)` are constant. -/
theorem scalarInv_one_const {φ : AdelicFunction F 1} (hφ : ScalarInv φ) (g g' : G F 1) : φ g = φ g' := by
  have := pglAd_one_subsingleton (F := F)
  rw [← congrFun ((pbL_descL_iff φ).2 hφ) g, ← congrFun ((pbL_descL_iff φ).2 hφ) g', pbL_apply, pbL_apply,
    Subsingleton.elim (proj F 1 g) (proj F 1 g')]

/-- Every rank-one embedded cusp with trivial scalar action consists of constant functions. -/
theorem autPt_one_const {rec : Rec} (P : AutPt F 1 rec) {φ : AdelicFunction F 1} (hφ : φ ∈ P.1.V)
    (g g' : G F 1) : φ g = φ g' :=
  scalarInv_one_const (scalarInv_of_trivCC P.2.1.2.1 P.2.2.1 hφ) g g'

end PGLDecorated

end
