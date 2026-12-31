import Functoriality.Statements.Statements.AutomorphicRepresentations.Functoriality
import PGLDecorated.LocalBridge

/-!
# The concrete central-character / determinant bridge for pinned `Rep`s

Dossier reference: `PGL-FULL-CLOSURE.md` §3:
* Lemma 3.2, step 5: a local component has the local component of the central character;
* Lemma 3.3: trivial central character gives `det rec(π_v) = 1`;
* the finite-place part of Lemma 3.4: central character `|·|^k` gives `det = nrm k`, the
  determinant normalization of (D-i)/(D-ii) for `k = k_n`.

Everything is stated for the pinned upstream types `AutomorphicRepresentation.{Rep, Fam}`,
`Rep.Loc`, `Rep.RecFin` and `RamanujanSelberg.{finitePlaceEmbedding, blockScalarDiagonal, rt,
adelicAbs}`. `TrivCC` has exactly the shape proposed in dossier §11, also used by lane A
(`review/opus-pgl-pinned-interface`).

**What is proved, with no hypotheses beyond the pinned definitions.** Suppose a `Rep` `P` has
adelic central character `Ω`, meaning `rt (scalar z) φ - Ω z • φ ∈ P.W` for all `φ ∈ P.V`. Then
every finite local component `σ` (`P.Loc v σ.π`) satisfies `σ(scalar z) = Ω(z_v) · id`. Here
`z_v` is the idele equal to `z` at `v` and to `1` elsewhere (`loc_central`). The proof uses
irreducibility of `σ` (`Irr.irr`) and stability of `P.W` (`IrrSub`).

**What the pinned `cc` adds.** With `IsLocalLanglandsCorrespondence`:
* `TrivCC P` and `P.RecFin rec φ` give `det (φ.fin v).ρ = 1` at **every** finite place
  (`trivCC_fin_WDSL`);
* central character `|·|^k` gives `det (φ.fin v).ρ = nrm k` at every finite place
  (`normPow_fin_WDDetNrm`). For `k = k_n` this is (D-i)'s finite-place normalization.

**`IsoTo` invariance (gate G-arch).** `IsoTo` intertwines only the `(𝔤, K) × G(𝔸_f)`
structure, and archimedean scalars act through `rt` on the archimedean factor. Here only the
finite-adelic part is transported (`FinTrivCC.of_isoTo`), and the local conclusions above depend
only on that part (`finTrivCC_fin_WDSL`). The full invariance `TrivCC.of_isoTo`, and
`CentralBy.of_isoTo` for an arbitrary `Ω`, are proved in `ScalarTransport.lean` by finite scalar
interpolation (`trivCC_iff_finTrivCC`).
-/

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField AutomorphicRepresentation RamanujanSelberg LocalCorrespondence

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-! ### Embedding of a local scalar as an idele -/

section units
variable {A B : Type} [CommRing A] [CommRing B]

/-- The unit `1 + ι(z - 1)` of `B`, for a non-unital ring hom `ι : A →ₙ+* B` and `z ∈ Aˣ`.
For `ι` the inclusion of `F_v` into the adeles, this is the idele `z_v` (`z` at `v`, `1` elsewhere). -/
def unitVia (ι : A →ₙ+* B) (z : Aˣ) : Bˣ where
  val := 1 + ι ((z : A) - 1)
  inv := 1 + ι (((z⁻¹ : Aˣ) : A) - 1)
  val_inv := by
    have : (1 + ι ((z : A) - 1)) * (1 + ι (((z⁻¹ : Aˣ) : A) - 1)) =
        1 + ι (((z : A) - 1) + (((z⁻¹ : Aˣ) : A) - 1) + ((z : A) - 1) * (((z⁻¹ : Aˣ) : A) - 1)) := by
      rw [map_add, map_add, map_mul]; ring
    rw [this]
    have h0 : ((z : A) - 1) + (((z⁻¹ : Aˣ) : A) - 1) + ((z : A) - 1) * (((z⁻¹ : Aˣ) : A) - 1) = 0 := by
      have := z.mul_inv; linear_combination this
    rw [h0, map_zero, add_zero]
  inv_val := by
    have : (1 + ι (((z⁻¹ : Aˣ) : A) - 1)) * (1 + ι ((z : A) - 1)) =
        1 + ι ((((z⁻¹ : Aˣ) : A) - 1) + ((z : A) - 1) + (((z⁻¹ : Aˣ) : A) - 1) * ((z : A) - 1)) := by
      rw [map_add, map_add, map_mul]; ring
    rw [this]
    have h0 : (((z⁻¹ : Aˣ) : A) - 1) + ((z : A) - 1) + (((z⁻¹ : Aˣ) : A) - 1) * ((z : A) - 1) = 0 := by
      have := z.inv_mul; linear_combination this
    rw [h0, map_zero, add_zero]

/-- `unitVia ι` is a group homomorphism. -/
def unitViaHom (ι : A →ₙ+* B) : Aˣ →* Bˣ where
  toFun := unitVia ι
  map_one' := by ext; simp [unitVia]
  map_mul' z w := by
    ext
    simp only [unitVia, Units.val_mul]
    have : ((z : A) * w - 1) = ((z : A) - 1) + ((w : A) - 1) + ((z : A) - 1) * ((w : A) - 1) := by ring
    rw [this, map_add, map_add, map_mul]; ring

lemma blockScalarDiagonal_mul (t s : Aˣ) :
    (blockScalarDiagonal n (t * s) : GL (Fin n) A) = blockScalarDiagonal n t * blockScalarDiagonal n s := by
  ext i j
  simp only [blockScalarDiagonal, Units.val_mul, Matrix.diagonal_mul_diagonal]
  by_cases h : i = j
  · subst h; simp only [Matrix.diagonal_apply_eq]; split_ifs <;> simp
  · simp [Matrix.diagonal_apply_ne _ h]

/-- `emb ι` sends the scalar `z` to the scalar `unitVia ι z`. -/
lemma emb_blockScalarDiagonal (ι : A →ₙ+* B) (z : Aˣ) :
    emb ι (blockScalarDiagonal n z : GL (Fin n) A) = blockScalarDiagonal n (unitVia ι z) := by
  ext i j
  simp only [emb, Units.coe_map, MonoidHom.coe_mk, OneHom.coe_mk, blockScalarDiagonal, unitVia]
  by_cases h : i = j
  · subst h
    simp [Matrix.sub_apply, Matrix.diagonal_apply_eq]
  · simp [Matrix.one_apply_ne h, Matrix.sub_apply, Matrix.diagonal_apply_ne _ h, map_zero]

/-- Functoriality of `emb`. -/
lemma emb_emb {C : Type} [CommRing C] (ι₁ : A →ₙ+* B) (ι₂ : B →ₙ+* C) (g : GL (Fin n) A) :
    emb ι₂ (emb ι₁ g) = emb (ι₂.comp ι₁) g := by
  ext i j
  simp [emb, Matrix.map_apply, Matrix.sub_apply, Matrix.add_apply]

lemma emb_congr {ι ι' : A →ₙ+* B} (h : ∀ a, ι a = ι' a) (g : GL (Fin n) A) : emb ι g = emb ι' g := by
  have : ι = ι' := NonUnitalRingHom.ext h
  rw [this]

end units

variable (F) in
/-- The inclusion `F_v → 𝔸_F` used inside the pinned `finitePlaceEmbedding`. -/
def placeIncl (v : Pl F) : v.adicCompletion F →ₙ+* Ad F where
  toFun x := (0, RestrictedProduct.single (fun w : Pl F => w.adicCompletionIntegers F) v x)
  map_zero' := Prod.ext rfl (RestrictedProduct.single_zero ..)
  map_add' x y := Prod.ext (add_zero _).symm (RestrictedProduct.single_add ..)
  map_mul' x y := Prod.ext (mul_zero _).symm (by
    refine Eq.trans ?_ (RestrictedProduct.single_mul ..); rw [RestrictedProduct.single_eq_same])

lemma finitePlaceEmbedding_eq (v : Pl F) (g : GL (Fin n) (v.adicCompletion F)) :
    finitePlaceEmbedding v g = emb (placeIncl F v) g := rfl

variable (F) in
/-- The inclusion `F_v → 𝔸_{F,f}`. -/
def placeInclFin (v : Pl F) : v.adicCompletion F →ₙ+* FiniteAdeleRingOf F where
  toFun x := RestrictedProduct.single (fun w : Pl F => w.adicCompletionIntegers F) v x
  map_zero' := RestrictedProduct.single_zero ..
  map_add' x y := RestrictedProduct.single_add ..
  map_mul' x y := by
    refine Eq.trans ?_ (RestrictedProduct.single_mul ..); rw [RestrictedProduct.single_eq_same]

/-- `finitePlaceEmbedding v` factors through `finiteAdelicInclusion`. -/
lemma finitePlaceEmbedding_eq_finiteAdelicInclusion (v : Pl F) (g : GL (Fin n) (v.adicCompletion F)) :
    finitePlaceEmbedding v g = finiteAdelicInclusion (emb (placeInclFin F v) g) := by
  apply Units.ext
  simp only [finitePlaceEmbedding, finiteAdelicInclusion, emb, placeInclFin, Units.coe_map,
    MonoidHom.coe_mk, OneHom.coe_mk, add_sub_cancel_left]
  congr 1

variable (F) in
/-- The idele `z_v`: `z` at `v` and `1` at every other place. -/
def localIdele (v : Pl F) : (v.adicCompletion F)ˣ →* (Ad F)ˣ := unitViaHom (placeIncl F v)

lemma finitePlaceEmbedding_scalar (v : Pl F) (z : (v.adicCompletion F)ˣ) :
    finitePlaceEmbedding v (blockScalarDiagonal n z : GL (Fin n) (v.adicCompletion F)) =
      (blockScalarDiagonal n (localIdele F v z) : GL (Fin n) (Ad F)) := by
  rw [finitePlaceEmbedding_eq, emb_blockScalarDiagonal]; rfl

/-! ### Central characters of pinned `Rep`s -/

/-- `P` has adelic central character `Ω` (modulo `P.W`). -/
def CentralBy (P : Rep F n) (Ω : (Ad F)ˣ → ℂ) : Prop :=
  ∀ z : (Ad F)ˣ, ∀ φ ∈ P.V, rt (blockScalarDiagonal n z) φ - Ω z • φ ∈ P.W

/-- Trivial central character: the `TrivCC` of dossier §11 / lane A, verbatim shape. -/
def TrivCC (P : Rep F n) : Prop :=
  ∀ z : (Ad F)ˣ, ∀ φ ∈ P.V, rt (blockScalarDiagonal n z) φ - φ ∈ P.W

lemma trivCC_iff_centralBy_one (P : Rep F n) : TrivCC P ↔ CentralBy P (fun _ => 1) := by
  simp [TrivCC, CentralBy]

/-- Central character `|·|^k` (exact, not only in absolute value as in upstream
`HasCentralExponent₃`). For `k = k_n` this is the central character of the C-normalized
inflation in (D-i). -/
def CentralNormPow (P : Rep F n) (k : ℤ) : Prop :=
  CentralBy P (fun z => ((adelicAbs (z : Ad F) : ℝ) : ℂ) ^ k)

/-- Finite-adelic trivial central character. -/
def FinTrivCC (P : Rep F n) : Prop :=
  ∀ z : (FiniteAdeleRingOf F)ˣ, ∀ φ ∈ P.V, rt (finiteAdelicInclusion (blockScalarDiagonal n z)) φ - φ ∈ P.W

/-- Stability of `W` under the finite-place action. -/
lemma rt_fpe_mem_W (P : Rep F n) (v : Pl F) (g : GL (Fin n) (v.adicCompletion F)) {φ : AdelicFunction F n}
    (hφ : φ ∈ P.W) : rt (finitePlaceEmbedding v g) φ ∈ P.W := by
  rw [finitePlaceEmbedding_eq_finiteAdelicInclusion]
  exact (P.irr.1 φ hφ).2.2 _

/-- **Lemma 3.2, step 5.** If `P` has central character `Ω`, every finite local component has
central character `z ↦ Ω(z_v)`. No hypothesis beyond the pinned definitions. -/
theorem loc_central (P : Rep F n) (Ω : (Ad F)ˣ → ℂ) (hP : CentralBy P Ω) (v : Pl F)
    (σ : Irr (lf v) n) (hσ : P.Loc v σ.π) (z : (v.adicCompletion F)ˣ) (a : σ.V) :
    σ.π (blockScalarDiagonal n z) a = Ω (localIdele F v z) • a := by
  obtain ⟨T, ⟨y₀, hy₀⟩, hT⟩ := hσ
  -- `S = T⁻¹(W)` is a subrepresentation, proper because `T y₀ ∉ W`, hence zero.
  let S : Subrepresentation σ.π :=
    { toSubmodule := (P.W).comap T
      apply_mem_toSubmodule := fun g y hy => by
        simp only [Submodule.mem_comap] at hy ⊢
        have h1 := (hT y).2 g
        have h2 := rt_fpe_mem_W P v g hy
        have := P.W.add_mem h1 h2
        simpa using this }
  have hS : S = ⊥ := by
    have := σ.irr
    rcases IsSimpleOrder.eq_bot_or_eq_top S with h | h
    · exact h
    · exfalso; apply hy₀
      have : y₀ ∈ S := by rw [h]; trivial
      exact this
  have hker : ∀ y, T y ∈ P.W → y = 0 := fun y hy => by
    have : y ∈ S := hy
    rw [hS] at this
    exact this
  apply sub_eq_zero.1
  apply hker
  have h1 := (hT a).2 (blockScalarDiagonal n z)
  rw [finitePlaceEmbedding_scalar] at h1
  have h2 := hP (localIdele F v z) (T a) (hT a).1
  have := P.W.add_mem h1 h2
  rw [map_sub, map_smul]
  convert this using 1
  abel

/-- `TrivCC` gives trivial local central characters at every finite place. -/
theorem loc_central_one (P : Rep F n) (hP : TrivCC P) (v : Pl F) (σ : Irr (lf v) n)
    (hσ : P.Loc v σ.π) : σ.IsCentralCharacter 1 := fun z a => by
  have := loc_central P (fun _ => 1) ((trivCC_iff_centralBy_one P).1 hP) v σ hσ z a
  simpa using this

/-- **Lemma 3.3, concrete form.** With the pinned LLC field `cc`, a `TrivCC` representation has
`SL_n`-valued finite family at **every** finite place. -/
theorem trivCC_fin_WDSL {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (hP : TrivCC P) (φ : Fam F n)
    (hφ : P.RecFin rec φ) (v : Pl F) : WDSL (φ.fin v) := by
  obtain ⟨σ, hσ, hiso⟩ := hφ v
  refine WDSL.of_iso hiso fun w => ?_
  rw [det_rec_eq hL σ 1 (loc_central_one P hP v σ hσ) w]
  simp

/-! ### Finite-adelic version and `IsoTo` invariance -/

variable (F) in
/-- The inclusion `𝔸_f → 𝔸` used inside the pinned `finiteAdelicInclusion`. -/
def finIncl : FiniteAdeleRingOf F →ₙ+* Ad F := (0 : FiniteAdeleRingOf F →ₙ+* InfiniteAdeleRing F).prod (.id _)

lemma finiteAdelicInclusion_eq (g : GL (Fin n) (FiniteAdeleRingOf F)) :
    finiteAdelicInclusion g = emb (finIncl F) g := rfl

lemma finiteAdelicInclusion_scalar (z : (FiniteAdeleRingOf F)ˣ) :
    finiteAdelicInclusion (blockScalarDiagonal n z : GL (Fin n) (FiniteAdeleRingOf F)) =
      (blockScalarDiagonal n (unitVia (finIncl F) z) : GL (Fin n) (Ad F)) := by
  rw [finiteAdelicInclusion_eq, emb_blockScalarDiagonal]

lemma TrivCC.finTrivCC {P : Rep F n} (hP : TrivCC P) : FinTrivCC P := fun z φ hφ => by
  rw [finiteAdelicInclusion_scalar]; exact hP _ φ hφ

/-- `FinTrivCC` is invariant under the pinned isomorphism `IsoTo`. -/
theorem FinTrivCC.of_isoTo {P P' : Rep F n} (hP : FinTrivCC P) (hiso : P'.IsoTo P.W P.V) :
    FinTrivCC P' := by
  -- `T : P.V/P.W ≅ P'.V/P'.W`; intertwines `rt ∘ finiteAdelicInclusion`.
  obtain ⟨T, hTonto, hT⟩ := hiso
  intro z φ' hφ'
  set g := finiteAdelicInclusion (blockScalarDiagonal n z)
  -- write φ' = T φ + w' with φ ∈ P.V, w' ∈ P'.W
  have hφ'mem : φ' ∈ P.V.map T ⊔ P'.W := by rw [hTonto]; exact hφ'
  obtain ⟨y, hy, w', hw', rfl⟩ := Submodule.mem_sup.1 hφ'mem
  obtain ⟨φ, hφ, rfl⟩ := Submodule.mem_map.1 hy
  have h1 : T (rt g φ - φ) ∈ P'.W := (hT _ (P.V.sub_mem ((P.irr.2.1 φ hφ).2.2 _) hφ)).1.2 (hP z φ hφ)
  have h2 : T (rt g φ) - rt g (T φ) ∈ P'.W := (hT φ hφ).2.2.2 _
  have h3 : rt g w' ∈ P'.W := (P'.irr.1 w' hw').2.2 _
  have : rt g (T φ + w') - (T φ + w') = (T (rt g φ - φ)) - (T (rt g φ) - rt g (T φ)) + rt g w' - w' := by
    simp only [map_sub]
    have : rt g (T φ + w') = rt g (T φ) + rt g w' := rfl
    rw [this]; abel
  rw [this]
  exact P'.W.sub_mem (P'.W.add_mem (P'.W.sub_mem h1 h2) h3) hw'

/-- The local conclusion needs only `FinTrivCC`. -/
theorem loc_central_one_of_fin (P : Rep F n) (hP : FinTrivCC P) (v : Pl F) (σ : Irr (lf v) n)
    (hσ : P.Loc v σ.π) : σ.IsCentralCharacter 1 := fun z a => by
  obtain ⟨T, ⟨y₀, hy₀⟩, hT⟩ := hσ
  let S : Subrepresentation σ.π :=
    { toSubmodule := (P.W).comap T
      apply_mem_toSubmodule := fun g y hy => by
        simp only [Submodule.mem_comap] at hy ⊢
        have := P.W.add_mem ((hT y).2 g) (rt_fpe_mem_W P v g hy)
        simpa using this }
  have hS : S = ⊥ := by
    have := σ.irr
    rcases IsSimpleOrder.eq_bot_or_eq_top S with h | h
    · exact h
    · exfalso; apply hy₀
      have : y₀ ∈ S := by rw [h]; trivial
      exact this
  have hker : ∀ y, T y ∈ P.W → y = 0 := fun y hy => by
    have : y ∈ S := hy
    rw [hS] at this; exact this
  apply sub_eq_zero.1
  apply hker
  have h1 := (hT a).2 (blockScalarDiagonal n z)
  rw [finitePlaceEmbedding_eq_finiteAdelicInclusion, emb_blockScalarDiagonal] at h1
  have h2 := hP (unitVia (placeInclFin F v) z) (T a) (hT a).1
  have := P.W.add_mem h1 h2
  simp only [MonoidHom.one_apply, Units.val_one, one_smul, map_sub]
  convert this using 1
  abel

theorem finTrivCC_fin_WDSL {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (hP : FinTrivCC P) (φ : Fam F n)
    (hφ : P.RecFin rec φ) (v : Pl F) : WDSL (φ.fin v) := by
  obtain ⟨σ, hσ, hiso⟩ := hφ v
  refine WDSL.of_iso hiso fun w => ?_
  rw [det_rec_eq hL σ 1 (loc_central_one_of_fin P hP v σ hσ) w]
  simp


/-! ### Central character `|·|^k` and the C-normalized determinant -/

lemma adelicAbs_localIdele (v : Pl F) (z : (v.adicCompletion F)ˣ) :
    adelicAbs ((localIdele F v z : (Ad F)ˣ) : Ad F) = ‖(z : v.adicCompletion F)‖ := by
  have h1 : ((localIdele F v z : (Ad F)ˣ) : Ad F).1 = 1 := by
    show ((1 : Ad F) + placeIncl F v ((z : v.adicCompletion F) - 1)).1 = 1
    show (1 : InfiniteAdeleRing F) + 0 = 1
    exact add_zero _
  have h2 : ∀ v' : Pl F, ((localIdele F v z : (Ad F)ˣ) : Ad F).2 v' =
      1 + RestrictedProduct.single (fun w : Pl F => w.adicCompletionIntegers F) v ((z : v.adicCompletion F) - 1) v' := by
    intro v'; rfl
  unfold adelicAbs
  rw [h1]
  simp only [h2]
  have h3 : ∀ w : InfinitePlace F, (1 : InfiniteAdeleRing F) w = 1 := fun w => rfl
  rw [finprod_eq_single _ v]
  · simp [h3]
  · intro v' hv'
    simp [RestrictedProduct.single_eq_of_ne _ _ hv']

/-- The character `z ↦ ‖z‖^k` of `F_v^×`. -/
def normPowChar (v : Pl F) (k : ℤ) : (lf v).Kˣ →* ℂˣ :=
  MonoidHom.toHomUnits
    { toFun := fun z => (((‖((z : (lf v).Kˣ) : (lf v).K)‖ : ℝ) : ℂ)) ^ k
      map_one' := by simp
      map_mul' := fun z w => by simp [norm_mul, mul_zpow] }

/-- Central character `|·|^k` gives local central character `‖·‖^k` at every finite place. -/
theorem loc_central_normPow (P : Rep F n) (k : ℤ) (hP : CentralNormPow P k) (v : Pl F)
    (σ : Irr (lf v) n) (hσ : P.Loc v σ.π) : σ.IsCentralCharacter (normPowChar v k) := fun z a => by
  have := loc_central P _ hP v σ hσ z a
  rw [this, adelicAbs_localIdele]
  rfl

/-- **(D-i)/(D-ii), finite places.** A `Rep` with central character `|·|^k` has
`det (φ.fin v).ρ = nrm k` at every finite place; for `k = k_n` this is `det = ε^{k_n}` locally. -/
theorem normPow_fin_WDDetNrm {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (P : Rep F n) (k : ℤ)
    (hP : CentralNormPow P k) (φ : Fam F n) (hφ : P.RecFin rec φ) (v : Pl F) :
    WDDetNrm (φ.fin v) k := by
  obtain ⟨σ, hσ, hiso⟩ := hφ v
  refine WDDetNrm.of_iso hiso ?_
  exact (rec_WDDetNrm_iff hA hL σ _ (loc_central_normPow P k hP v σ hσ) k).2 (fun z => rfl)

end PGLDecorated

end
