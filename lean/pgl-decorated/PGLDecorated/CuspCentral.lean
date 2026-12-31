import PGLDecorated.Own
import PGLDecorated.GaloisBridge
import PGLDecorated.WeakApprox

/-!
# `det ρ = 1 ⇒` trivial scalar action, for an actual embedded cusp (weight zero)

Reference: `PGL-PINNED-CENTRAL-BRIDGE.md` §§2, 3A, 7A (branch `review/dot-pgl-central-bridge`).
The target is the missing implication of Lemma 3.4 at `k = 0` for an **embedded** pinned `Rep`
(`W = ⊥`, e.g. `Cuspidal`). There is no global central character, and absolute values are never
substituted for phases.

Steps, all with the light closure:
* **A. Good places.** If `Matching ι ρ φ` and `det ρ = 1`, then `φ.fin v` is `SL_n`-valued at almost
  every `v` (`good_places_WDSL`). This uses pinned Frobenius existence and `LocalDataNonempty`.
* **B. Local characters.** Let `ω_v` be the local central characters of the Flath components
  `c.fin v`. The pinned `Existence.central.2.2` supplies them at **every** finite place, bad ones
  included (`LocalCentralCharacters`). LLC `cc` then gives `ω_v = 1` at good places, so off a
  finite set `S` (`exists_bad_finset`).
* **C. Finite product formula** (`finite_scalar_formula`, any `W`). For the whole finite scalar
  idèle `b`, `R(b) f ≡ (∏_{v ∈ S} ω_v(b_v)) f (mod W)`. The pointwise form
  `finite_scalar_formula_pt` only needs `ω_v(b_v) = 1` off `S`, for the given `b`. The proof
  applies Flath `IsProduct.finite` to `h = b·1_n` and pure restricted tensors, pulls out finitely
  many scalars by multilinearity, and extends by span induction and `IsProduct.onto`.
* **D. Principal invariance** (`rt_principal`): `R(a) f = f` for `a ∈ F^×`, exactly
  (`IsAut.inv`, centrality).
* **E. Archimedean identity for `W = ⊥`** (`rt_infPart_principal`):
  `R(a_∞) f = (∏_{v∈S} ω_v(a))⁻¹ f` for `a ∈ F^×`.
* **F. Elimination** (`localChars_trivial`, `trivCC_of_embedded`). Weak approximation at `∞ ∪ S` together with
  continuity of `m ↦ f(g · m)` on archimedean scalars (from `SmFin.smooth`) and of the `ω_v` give
  `ω_v = 1` for `v ∈ S`. Weak approximation at `∞` then gives triviality at infinity, so `TrivCC P`.

Joint weak approximation at `∞ ∪ S` (`WeakApproximation F`) is **proved**, as `weakApproximation`
in `PGLDecorated/WeakApprox.lean`, by one application of mathlib's
`AbsoluteValue.denseRange_algebraMap_pi`. So no published hypothesis remains here: the inputs are
the pinned clauses listed in `trivCC_of_det_one_embedded`.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence MainClauses.ArithmeticGeometry
open PGLDecorated.Mirror.Model (Matching)
open MainClauses.ArithmeticGeometry.Model (Eigenvalues)

variable {F : Type} [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime]

/-! ### A. Good places -/

section good
variable {x : LF}

lemma deg_mul (a b : x.W) : LF.deg (a * b) = LF.deg a + LF.deg b := by
  simp [LF.deg]

lemma deg_zpow (a : x.W) (k : ℤ) : LF.deg (a ^ k) = k * LF.deg a := by
  simp [LF.deg, toAdd_zpow]

/-- An unramified WD representation whose determinant is `1` at one geometric Frobenius is
`SL_n`-valued. -/
lemma wdsl_of_unr {V : WD x n} (hU : V.Unr) (Φ : x.W) (hΦ : LF.deg Φ = -1) (h : (V.ρ Φ).det = 1) :
    WDSL V := by
  have hinv := (WD.inv_eq_top_iff V).1 hU.2
  let d : x.W →* ℂˣ := MonoidHom.toHomUnits (Matrix.detMonoidHom.comp V.ρ)
  have hdΦ : d Φ = 1 := Units.ext (by simpa [d] using h)
  intro w
  set s : x.W := Φ ^ LF.deg w * w
  have hs : LF.deg s = 0 := by rw [deg_mul, deg_zpow, hΦ]; ring
  have hw : w = Φ ^ (-LF.deg w) * s := by simp [s, ← mul_assoc]
  have hds : d s = 1 := Units.ext (by simp [d, hinv s hs])
  have : d w = 1 := by rw [hw, map_mul, map_zpow, hdΦ, hds, one_zpow, one_mul]
  simpa [d] using congrArg Units.val this

end good

/-- **A.** `det ρ = 1` and `Matching ι ρ φ` give `SL_n`-valued `φ.fin v` at almost every place. -/
theorem good_places_WDSL (hLD : LocalDataNonempty) (hFr : FrobeniusElementsExist F)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (hdet : ∀ g, (ρ g).val.det = 1) {φ : Fam F n} (hm : Matching ι ρ φ) :
    ∀ᶠ v in cofinite, WDSL (φ.fin v) := by
  obtain ⟨b, hb, hev⟩ := hm
  filter_upwards [hb, hev] with v hv hv'
  obtain ⟨Φ, hΦ⟩ := (hLD.1 (lf v)).2.2
  obtain ⟨𝔓, h𝔓, hlies, g, hg⟩ := hFr v
  refine wdsl_of_unr hv.1 Φ hΦ ?_
  have h1 : ι (ρ g⁻¹).val.det = (b v).prod := by rw [det_map_eq_prod_roots, hv' 𝔓 h𝔓 hlies g hg]
  rw [hdet, map_one] at h1
  rw [Matrix.det_eq_prod_roots_charpoly, hv.2 Φ hΦ, ← h1]

/-! ### B. Local central characters (`Existence.central.2.2`) -/

/-- Verbatim type of the pinned conjunct `Existence.central.2.2`
(`Results/AllFields/Existence/Objects.lean`, line 18). It gives a continuous central character
for **every** irreducible smooth local representation. -/
def LocalCentralCharacters : Prop :=
  ∀ (x : LocalCorrespondence.LF) (n : ℕ) (σ : LocalCorrespondence.Irr x n), ∃ ω : x.Kˣ →* ℂˣ, Continuous ω ∧ σ.IsCentralCharacter ω

/-- **B.** At a place where `φ.fin v` is `SL_n`-valued, the central character of a component
matched to `φ.fin v` is trivial (`cc`, `IsArt`). -/
lemma localChar_trivial {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) {x : LF} {σ : Irr x n} {U : WD x n}
    (hσ : (rec _ _ σ).Iso U) (hU : WDSL U) (ω : x.Kˣ →* ℂˣ) (hω : σ.IsCentralCharacter ω) : ω = 1 :=
  (rec_WDSL_iff hA hL σ ω hω).1 (WDSL.of_iso (WD.iso_symm hσ) hU)


/-- **B'.** Choose the local central characters given by `LocalCentralCharacters`. If a Flath
component family `c` is matched to `φ` at every finite place and `φ.fin v` is `SL_n`-valued
cofinitely, then these characters are trivial off a finite set `S`. -/
theorem exists_bad_finset {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) {φ : Fam F n}
    (σ : ∀ v : Pl F, Irr (lf v) n) (hσ : ∀ v, (rec _ _ (σ v)).Iso (φ.fin v))
    (hgood : ∀ᶠ v in cofinite, WDSL (φ.fin v))
    (ω : ∀ v : Pl F, (lf v).Kˣ →* ℂˣ) (hω : ∀ v, (σ v).IsCentralCharacter (ω v)) :
    ∃ S : Finset (Pl F), ∀ v ∉ S, ω v = 1 := by
  have hfin : {v | ¬ WDSL (φ.fin v)}.Finite := Filter.eventually_cofinite.1 hgood
  refine ⟨hfin.toFinset, fun v hv => ?_⟩
  have : WDSL (φ.fin v) := not_not.1 fun hn => hv (hfin.mem_toFinset.2 hn)
  exact localChar_trivial hA hL (hσ v) this (ω v) (hω v)

/-! ### C. The finite product formula -/

section tensor
variable {ι : Type} {M : ι → Type} [∀ i, AddCommGroup (M i)] [∀ i, Module ℂ (M i)]

/-- Pulling finitely many scalars out of a pure tensor. -/
lemma tprod_smul_finset (y : ∀ i, M i) (c : ι → ℂ) (S : Finset ι) (hc : ∀ i ∉ S, c i = 1) :
    PiTensorProduct.tprod ℂ (fun i => c i • y i) = (∏ i ∈ S, c i) • PiTensorProduct.tprod ℂ y := by
  have key : ∀ T : Finset ι, PiTensorProduct.tprod ℂ (fun i => if i ∈ T then c i • y i else y i) =
      (∏ i ∈ T, c i) • PiTensorProduct.tprod ℂ y := by
    intro T
    induction T using Finset.induction_on with
    | empty => simp
    | insert a T ha ih =>
      have e₁ : (fun i => if i ∈ insert a T then c i • y i else y i) =
          Function.update (fun i => if i ∈ T then c i • y i else y i) a (c a • y a) := by
        funext i; by_cases h : i = a
        · subst h; simp
        · simp [Finset.mem_insert, h]
      have e₂ : (fun i => if i ∈ T then c i • y i else y i) =
          Function.update (fun i => if i ∈ T then c i • y i else y i) a (y a) := by
        funext i; by_cases h : i = a
        · subst h; simp [ha]
        · simp [Function.update_of_ne h]
      rw [e₁, MultilinearMap.map_update_smul, ← e₂, ih, Finset.prod_insert ha, mul_smul]
  have : (fun i => c i • y i) = fun i => if i ∈ S then c i • y i else y i := by
    funext i; by_cases h : i ∈ S
    · simp [h]
    · simp [h, hc i h]
  rw [this, key]
end tensor

/-- The component of a finite idèle unit at `v`. -/
def finUnitAt (b : (FiniteAdeleRingOf F)ˣ) (v : Pl F) : (v.adicCompletion F)ˣ where
  val := (b : FiniteAdeleRingOf F) v
  inv := ((b⁻¹ : (FiniteAdeleRingOf F)ˣ) : FiniteAdeleRingOf F) v
  val_inv := by
    have : ((b : FiniteAdeleRingOf F) * ((b⁻¹ : (FiniteAdeleRingOf F)ˣ) : FiniteAdeleRingOf F)) v = (1 : FiniteAdeleRingOf F) v := by rw [b.mul_inv]
    exact this
  inv_val := by
    have : (((b⁻¹ : (FiniteAdeleRingOf F)ˣ) : FiniteAdeleRingOf F) * (b : FiniteAdeleRingOf F)) v = (1 : FiniteAdeleRingOf F) v := by rw [b.inv_mul]
    exact this

lemma scalar_entry (b : (FiniteAdeleRingOf F)ˣ) (v : Pl F) (i j : Fin n) :
    (blockScalarDiagonal n (finUnitAt b v) : GL (Fin n) (v.adicCompletion F)).val i j =
      (blockScalarDiagonal n b : GL (Fin n) (FiniteAdeleRingOf F)).val i j v := by
  simp only [blockScalarDiagonal, Matrix.diagonal_apply, i.isLt, ite_true]
  by_cases h : i = j
  · simp [h, finUnitAt]
  · simp [h]; rfl

/-- Right translation as a linear map. -/
def rtL (g : G F n) : AdelicFunction F n →ₗ[ℂ] AdelicFunction F n where
  toFun := rt g
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

@[simp] lemma rtL_apply (g : G F n) (f : AdelicFunction F n) : rtL g f = rt g f := rfl

/-- **C. Finite product formula, pointwise premise.** Let `P` be any pinned `Rep` with Flath
product data `(c, e, T)`, and let the components `c.fin v` have central characters `ω v`. Fix a
finite scalar idèle `b` and a finite set `S` with `ω_v(b_v) = 1` for `v ∉ S` (the set may depend
on `b`). Then `b` acts on `P.V/P.W` by `∏_{v ∈ S} ω_v(b_v)`. -/
theorem finite_scalar_formula_pt (P : Rep F n) (c : FlathDecomposition.Components F n)
    (e : ∀ p, c.V p) (T : (PiTensorProduct ℂ fun p => c.V p) →ₗ[ℂ] AdelicFunction F n)
    (hT : c.IsProduct P e T) (ω : ∀ v : Pl F, (lf v).Kˣ →* ℂˣ)
    (hω : ∀ v, (c.fin v).IsCentralCharacter (ω v)) (b : (FiniteAdeleRingOf F)ˣ)
    (S : Finset (Pl F)) (hS : ∀ v ∉ S, ω v (finUnitAt b v) = 1)
    {f : AdelicFunction F n} (hf : f ∈ P.V) :
    rt (finiteAdelicInclusion (blockScalarDiagonal n b)) f -
      (∏ v ∈ S, (ω v (finUnitAt b v) : ℂ)) • f ∈ P.W := by
  set h : GL (Fin n) (FiniteAdeleRingOf F) := blockScalarDiagonal n b
  set D : ℂ := ∏ v ∈ S, (ω v (finUnitAt b v) : ℂ)
  -- the coefficient at each place
  let coef : FlathDecomposition.Place F → ℂ
    | .inl v => (ω v (finUnitAt b v) : ℂ)
    | .inr _ => 1
  have hcoef : ∀ p ∉ S.map Function.Embedding.inl, coef p = 1 := by
    rintro (v | w) hp
    · have hv : v ∉ S := fun hv => hp (Finset.mem_map_of_mem _ hv)
      simp [coef, hS v hv]
    · rfl
  have hprod : (∏ p ∈ S.map Function.Embedding.inl, coef p) = D := by
    rw [Finset.prod_map]; rfl
  -- pure restricted tensors
  have hpure : ∀ y : ∀ p, c.V p, (∀ᶠ p in cofinite, y p = e p) →
      D • T (PiTensorProduct.tprod ℂ y) - rt (finiteAdelicInclusion h) (T (PiTensorProduct.tprod ℂ y)) ∈ P.W := by
    intro y hy
    have := hT.finite h (fun v => blockScalarDiagonal n (finUnitAt b v)) y (fun p => coef p • y p) hy
      (fun v i j => scalar_entry b v i j) (fun v => (hω v (finUnitAt b v) (y (.inl v))).symm)
      (fun w => by simp [coef])
    rwa [tprod_smul_finset y coef _ hcoef, hprod, map_smul] at this
  -- span induction over the restricted tensor product, via the linear map `L = D - R(h)`
  set L : AdelicFunction F n →ₗ[ℂ] AdelicFunction F n := D • LinearMap.id - rtL (finiteAdelicInclusion h)
  have hLapp : ∀ u, L u = D • u - rt (finiteAdelicInclusion h) u := fun u => rfl
  have hres : FlathDecomposition.restricted e ≤ P.W.comap (L ∘ₗ T) := by
    refine Submodule.span_le.2 ?_
    rintro t ⟨y, hy, rfl⟩
    show L (T (PiTensorProduct.tprod ℂ y)) ∈ P.W
    rw [hLapp]; exact hpure y hy
  -- `P.V = T(restricted e) ⊔ P.W`
  have hf' : f ∈ (FlathDecomposition.restricted e).map T ⊔ P.W := by rw [hT.onto]; exact hf
  obtain ⟨u, hu, w, hw, rfl⟩ := Submodule.mem_sup.1 hf'
  obtain ⟨t, ht, rfl⟩ := Submodule.mem_map.1 hu
  have h1 : L (T t) ∈ P.W := hres ht
  have h2 : L w ∈ P.W := by
    rw [hLapp]; exact P.W.sub_mem (P.W.smul_mem D hw) ((P.irr.1 w hw).2.2 h)
  have : rt (finiteAdelicInclusion h) (T t + w) - D • (T t + w) = -(L (T t + w)) := by
    rw [hLapp]; abel
  rw [this, map_add]
  exact P.W.neg_mem (P.W.add_mem h1 h2)

/-- **C. Finite product formula** (original form, a corollary of `finite_scalar_formula_pt`).
If the `ω v` are trivial off a finite set `S`, the whole finite scalar idèle `b` acts on
`P.V/P.W` by `∏_{v ∈ S} ω_v(b_v)`. -/
theorem finite_scalar_formula (P : Rep F n) (c : FlathDecomposition.Components F n)
    (e : ∀ p, c.V p) (T : (PiTensorProduct ℂ fun p => c.V p) →ₗ[ℂ] AdelicFunction F n)
    (hT : c.IsProduct P e T) (ω : ∀ v : Pl F, (lf v).Kˣ →* ℂˣ)
    (hω : ∀ v, (c.fin v).IsCentralCharacter (ω v)) (S : Finset (Pl F)) (hS : ∀ v ∉ S, ω v = 1)
    (b : (FiniteAdeleRingOf F)ˣ) {f : AdelicFunction F n} (hf : f ∈ P.V) :
    rt (finiteAdelicInclusion (blockScalarDiagonal n b)) f -
      (∏ v ∈ S, (ω v (finUnitAt b v) : ℂ)) • f ∈ P.W :=
  finite_scalar_formula_pt P c e T hT ω hω b S (fun v hv => by rw [hS v hv, MonoidHom.one_apply]) hf


/-! ### D. Principal invariance -/

lemma blockScalarDiagonal_eq_scalar {A : Type} [CommRing A] (z : Aˣ) :
    (blockScalarDiagonal n z : GL (Fin n) A).val = Matrix.scalar (Fin n) (z : A) := by
  ext i j
  simp [blockScalarDiagonal, Matrix.diagonal_apply, Matrix.scalar_apply]

lemma blockScalarDiagonal_comm {A : Type} [CommRing A] (z : Aˣ) (g : GL (Fin n) A) :
    g * blockScalarDiagonal n z = blockScalarDiagonal n z * g := by
  ext1
  simp only [Units.val_mul, blockScalarDiagonal_eq_scalar]
  exact ((Matrix.scalar_commute (z : A) (fun r => Commute.all _ r) g.val)).symm

lemma rt_mul (h₁ h₂ : G F n) (f : AdelicFunction F n) : rt (h₁ * h₂) f = rt h₁ (rt h₂ f) := by
  funext g; simp [rt, mul_assoc]

/-- The principal idèle of `a ∈ F^×`. -/
def principal (a : Fˣ) : (Ad F)ˣ := Units.map (algebraMap F (Ad F)).toMonoidHom a

/-- **D.** Principal scalars act trivially on every pinned automorphic form, exactly. -/
theorem rt_principal (P : Rep F n) {f : AdelicFunction F n} (hf : f ∈ P.V) (a : Fˣ) :
    rt (blockScalarDiagonal n (principal a)) f = f := by
  funext g
  have hm : (blockScalarDiagonal n (principal a) : G F n) =
      Matrix.GeneralLinearGroup.map (algebraMap F (Ad F)) (blockScalarDiagonal n a) := by
    ext i j
    simp [blockScalarDiagonal, Matrix.diagonal_apply, principal]
    split_ifs <;> simp
  simp only [rt]
  rw [blockScalarDiagonal_comm, hm]
  exact (P.aut f hf).inv _ g

/-! ### E. The archimedean identity for an embedded representation -/

/-- An archimedean idèle `(z, 1)`. -/
def infUnit (z : (InfiniteAdeleRing F)ˣ) : (Ad F)ˣ where
  val := ((z : InfiniteAdeleRing F), 1)
  inv := (((z⁻¹ : (InfiniteAdeleRing F)ˣ) : InfiniteAdeleRing F), 1)
  val_inv := Prod.ext z.mul_inv (mul_one _)
  inv_val := Prod.ext z.inv_mul (mul_one _)

/-- The finite part of a principal idèle. -/
def principalFin (a : Fˣ) : (FiniteAdeleRingOf F)ˣ := Units.map (algebraMap F (FiniteAdeleRingOf F)).toMonoidHom a

/-- The infinite part of a principal idèle. -/
def principalInf (a : Fˣ) : (InfiniteAdeleRing F)ˣ := Units.map (algebraMap F (InfiniteAdeleRing F)).toMonoidHom a

lemma finIncl_fst (x : FiniteAdeleRingOf F) : (finIncl F x).1 = 0 := rfl
lemma finIncl_snd (x : FiniteAdeleRingOf F) : (finIncl F x).2 = x := rfl

lemma principal_eq (a : Fˣ) : principal a = infUnit (principalInf a) * unitVia (finIncl F) (principalFin a) := by
  apply Units.ext
  apply Prod.ext
  · show (algebraMap F (Ad F) (a : F)).1 = algebraMap F (InfiniteAdeleRing F) (a : F) *
      (1 + (finIncl F ((principalFin a : FiniteAdeleRingOf F) - 1)).1)
    rw [finIncl_fst, add_zero, mul_one]
    rfl
  · show (algebraMap F (Ad F) (a : F)).2 = 1 * (1 + (finIncl F ((principalFin a : FiniteAdeleRingOf F) - 1)).2)
    rw [finIncl_snd, one_mul, add_sub_cancel]
    rfl

lemma finUnitAt_principalFin (a : Fˣ) (v : Pl F) :
    ((finUnitAt (principalFin a) v : (v.adicCompletion F)ˣ) : v.adicCompletion F) = algebraMap F _ (a : F) := rfl

/-- **E.** For an embedded `Rep` (`W = ⊥`) with Flath data and local characters trivial off
`S`, the archimedean part of a principal scalar acts by the inverse finite correction. -/
theorem rt_infPart_principal (P : Rep F n) (hW : P.W = ⊥) (c : FlathDecomposition.Components F n)
    (e : ∀ p, c.V p) (T : (PiTensorProduct ℂ fun p => c.V p) →ₗ[ℂ] AdelicFunction F n)
    (hT : c.IsProduct P e T) (ω : ∀ v : Pl F, (lf v).Kˣ →* ℂˣ)
    (hω : ∀ v, (c.fin v).IsCentralCharacter (ω v)) (S : Finset (Pl F)) (hS : ∀ v ∉ S, ω v = 1)
    (a : Fˣ) {f : AdelicFunction F n} (hf : f ∈ P.V) :
    (∏ v ∈ S, (ω v (finUnitAt (principalFin a) v) : ℂ)) •
      rt (blockScalarDiagonal n (infUnit (principalInf a))) f = f := by
  set D := ∏ v ∈ S, (ω v (finUnitAt (principalFin a) v) : ℂ)
  have hfin : rt (finiteAdelicInclusion (blockScalarDiagonal n (principalFin a))) f = D • f := by
    have := finite_scalar_formula P c e T hT ω hω S hS (principalFin a) hf
    rw [hW, Submodule.mem_bot, sub_eq_zero] at this
    exact this
  rw [finiteAdelicInclusion_scalar] at hfin
  have h := rt_principal P hf a
  rw [principal_eq, blockScalarDiagonal_mul, rt_mul, hfin] at h
  exact (show D • rt (blockScalarDiagonal n (infUnit (principalInf a))) f =
    rt (blockScalarDiagonal n (infUnit (principalInf a))) (D • f) from rfl).trans h


/-! ### F. Archimedean continuity and the elimination step -/

variable (F) in
/-- The inclusion `ℝ^{r₁} × ℂ^{r₂} → 𝔸_F` used inside the pinned `jArch`. -/
def jIncl : mixedEmbedding.mixedSpace F →ₙ+* Ad F :=
  ((InfiniteAdeleRing.ringEquiv_mixedSpace F).symm.toNonUnitalRingHom).prod (0 : _ →ₙ+* FiniteAdeleRingOf F)

lemma jArch_eq (h : GL (Fin n) (InfiniteAdeleSpace F)) : jArch h = emb (jIncl F) h := rfl

lemma jIncl_fst (m : mixedEmbedding.mixedSpace F) :
    (jIncl F m).1 = (InfiniteAdeleRing.ringEquiv_mixedSpace F).symm m := rfl
lemma jIncl_snd (m : mixedEmbedding.mixedSpace F) : (jIncl F m).2 = 0 := rfl

/-- The archimedean unit of `𝔸_F^×` attached to a unit of `ℝ^{r₁} × ℂ^{r₂}`. -/
def mixedUnit (m : (mixedEmbedding.mixedSpace F)ˣ) : (InfiniteAdeleRing F)ˣ :=
  Units.map (InfiniteAdeleRing.ringEquiv_mixedSpace F).symm.toMonoidHom m

lemma jArch_scalar (m : (mixedEmbedding.mixedSpace F)ˣ) :
    jArch (blockScalarDiagonal n m : GL (Fin n) (InfiniteAdeleSpace F)) =
      blockScalarDiagonal n (infUnit (mixedUnit m)) := by
  rw [jArch_eq, emb_blockScalarDiagonal]
  congr 1
  apply Units.ext
  apply Prod.ext
  · show 1 + (jIncl F ((m : mixedEmbedding.mixedSpace F) - 1)).1 = (InfiniteAdeleRing.ringEquiv_mixedSpace F).symm m
    rw [jIncl_fst, map_sub, map_one, add_sub_cancel]
  · show 1 + (jIncl F ((m : mixedEmbedding.mixedSpace F) - 1)).2 = 1
    rw [jIncl_snd, add_zero]

/-- **Continuity at infinity, from `SmFin.smooth`.** For `f ∈ P.V` and a base point `g`, the function
`m ↦ f(g · (m, 1))` on archimedean scalars extends to a function continuous on the units of
`ℝ^{r₁} × ℂ^{r₂}`. -/
lemma arch_continuous (P : Rep F n) {f : AdelicFunction F n} (hf : f ∈ P.V) (g : G F n) :
    ∃ H : mixedEmbedding.mixedSpace F → ℂ, ContinuousOn H {m | IsUnit m} ∧
      ∀ m : (mixedEmbedding.mixedSpace F)ˣ, f (g * blockScalarDiagonal n (infUnit (mixedUnit m))) = H m := by
  obtain ⟨Φ, hΦ, hΦeq⟩ := (P.aut f hf).smooth g
  refine ⟨fun m => Φ (Matrix.diagonal fun _ => m), ?_, fun m => ?_⟩
  · refine hΦ.continuousOn.comp (Continuous.continuousOn ?_) ?_
    · exact Continuous.matrix_diagonal (continuous_pi fun _ => continuous_id)
    · intro m hm
      have : (Matrix.diagonal fun _ : Fin n => m).det = m ^ n := by
        rw [Matrix.det_diagonal, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
      show IsUnit (Matrix.diagonal fun _ : Fin n => m).det
      rw [this]; exact hm.pow _
  · rw [← jArch_scalar, hΦeq, blockScalarDiagonal_eq_scalar]
    rfl


lemma isOpen_isUnit_mixed : IsOpen {m : mixedEmbedding.mixedSpace F | IsUnit m} := by
  have : {m : mixedEmbedding.mixedSpace F | IsUnit m} =
      (⋂ w, {m : mixedEmbedding.mixedSpace F | m.1 w ≠ 0}) ∩ (⋂ w, {m : mixedEmbedding.mixedSpace F | m.2 w ≠ 0}) := by
    ext m; simp [Prod.isUnit_iff, Pi.isUnit_iff, isUnit_iff_ne_zero]
  rw [this]
  exact (isOpen_iInter_of_finite fun w => isOpen_ne_fun (by fun_prop) continuous_const).inter
    (isOpen_iInter_of_finite fun w => isOpen_ne_fun (by fun_prop) continuous_const)

omit [NumberField F] in
/-- The archimedean unit of a principal idèle, through the mixed embedding. -/
lemma principalInf_eq (a : Fˣ) : principalInf a = mixedUnit (Units.map (mixedEmbedding F).toMonoidHom a) := by
  apply Units.ext
  show algebraMap F (InfiniteAdeleRing F) (a : F) = (InfiniteAdeleRing.ringEquiv_mixedSpace F).symm (mixedEmbedding F a)
  rw [InfiniteAdeleRing.mixedEmbedding_eq_algebraMap_comp, RingEquiv.symm_apply_apply]

lemma infUnit_one : infUnit (1 : (InfiniteAdeleRing F)ˣ) = 1 := Units.ext rfl

lemma blockScalarDiagonal_one {A : Type} [CommRing A] : (blockScalarDiagonal n (1 : Aˣ) : GL (Fin n) A) = 1 := by
  ext i j; simp [blockScalarDiagonal, Matrix.one_apply]

omit [NumberField F] in
lemma mixedUnit_one : mixedUnit (1 : (mixedEmbedding.mixedSpace F)ˣ) = 1 := map_one _

/-- A character of `F_v^×`, extended by `0` to `F_v`. -/
def extChar {K : Type} [Field K] (ω : Kˣ →* ℂˣ) (t : K) : ℂ := if h : t = 0 then 0 else (ω (Units.mk0 t h) : ℂ)

lemma extChar_continuousOn {K : Type} [Field K] [TopologicalSpace K] [IsTopologicalDivisionRing K]
    (ω : Kˣ →* ℂˣ) (hω : Continuous ω) : ContinuousOn (extChar ω) {t | t ≠ 0} := by
  rw [continuousOn_iff_continuous_domRestrict]
  have : Set.domRestrict {t : K | t ≠ 0} (extChar ω) =
      (fun u : Kˣ => (ω u : ℂ)) ∘ (unitsHomeomorphNeZero (G₀ := K)).symm := by
    funext ⟨t, ht⟩
    have e : (unitsHomeomorphNeZero (G₀ := K)).symm ⟨t, ht⟩ = Units.mk0 t ht := by
      rw [Homeomorph.symm_apply_eq]; rfl
    show extChar ω t = (ω ((unitsHomeomorphNeZero (G₀ := K)).symm ⟨t, ht⟩) : ℂ)
    rw [e]
    exact dite_eq_right ht
  rw [this]
  exact (Units.continuous_val.comp hω).comp (unitsHomeomorphNeZero (G₀ := K)).symm.continuous

/-- **F₁. Elimination of the finite correction characters.** For an embedded `Rep` with Flath data
and continuous local characters trivial off `S`, joint weak approximation at `∞ ∪ S` forces all
local characters to be trivial. -/
theorem localChars_trivial (P : Rep F n) (hW : P.W = ⊥)
    (c : FlathDecomposition.Components F n) (e : ∀ p, c.V p)
    (T : (PiTensorProduct ℂ fun p => c.V p) →ₗ[ℂ] AdelicFunction F n) (hT : c.IsProduct P e T)
    (ω : ∀ v : Pl F, (lf v).Kˣ →* ℂˣ) (hωc : ∀ v, Continuous (ω v))
    (hω : ∀ v, (c.fin v).IsCentralCharacter (ω v)) (S : Finset (Pl F)) (hS : ∀ v ∉ S, ω v = 1) :
    ∀ v, ω v = 1 := by
  -- a nonzero value of a nonzero form
  obtain ⟨f, hf, hf0⟩ : ∃ f ∈ P.V, f ≠ 0 := by
    have hlt := P.irr.2.2.1
    rw [hW] at hlt
    exact Submodule.exists_mem_ne_zero_of_ne_bot (bot_lt_iff_ne_bot.1 hlt)
  obtain ⟨g₀, hg₀⟩ : ∃ g₀, f g₀ ≠ 0 := by
    by_contra h; push Not at h; exact hf0 (funext h)
  obtain ⟨H, hHc, hHeq⟩ := arch_continuous P hf g₀
  -- the identity at principal points
  have key : ∀ a : Fˣ, (∏ v ∈ S, (ω v (finUnitAt (principalFin a) v) : ℂ)) *
      H (mixedEmbedding F (a : F)) = f g₀ := by
    intro a
    have := congrFun (rt_infPart_principal P hW c e T hT ω hω S hS a hf) g₀
    simp only [Pi.smul_apply, smul_eq_mul, rt] at this
    rw [principalInf_eq, hHeq] at this
    exact this
  -- the comparison function on `mixedSpace × ∏_{v ∈ S} F_v`
  let G : (mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F)) → ℂ := fun p => H p.1 * ∏ v : S, extChar (ω v.1) (p.2 v)
  let O : Set (mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F)) := {p | IsUnit p.1 ∧ ∀ v, p.2 v ≠ 0}
  have hO : IsOpen O := by
    have : O = (Prod.fst ⁻¹' {m : mixedEmbedding.mixedSpace F | IsUnit m}) ∩ ⋂ v, {p : (mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F)) | p.2 v ≠ 0} := by
      ext p
      simp only [O, Set.mem_inter_iff, Set.mem_preimage, Set.mem_ofPred_eq, Set.mem_iInter]
    rw [this]
    exact (isOpen_isUnit_mixed.preimage continuous_fst).inter
      (isOpen_iInter_of_finite fun v => isOpen_ne_fun (by fun_prop) continuous_const)
  have hGc : ContinuousOn G O := by
    refine (hHc.comp continuous_fst.continuousOn fun p hp => hp.1).mul ?_
    refine continuousOn_finsetProd _ fun v _ => ?_
    exact (extChar_continuousOn (ω v.1) (hωc v.1)).comp (continuous_apply v |>.comp continuous_snd).continuousOn
      fun p hp => hp.2 v
  -- `G` is constant on principal points in `O`
  let pt : F → (mixedEmbedding.mixedSpace F × ((v : S) → v.1.adicCompletion F)) := fun a => (mixedEmbedding F a, fun v : S => algebraMap F (v.1.adicCompletion F) a)
  have hEq : Set.EqOn G (fun _ => f g₀) (O ∩ Set.range pt) := by
    rintro _ ⟨hp, a, rfl⟩
    have ha : a ≠ 0 := by
      rintro rfl
      have h0 : IsUnit (0 : mixedEmbedding.mixedSpace F) := by simpa [pt] using hp.1
      have : (mixedEmbedding F) 0 = (mixedEmbedding F) 1 := by
        rw [map_zero, map_one]; exact (isUnit_zero_iff.1 h0)
      exact zero_ne_one (mixedEmbedding_injective F this)
    have := key (Units.mk0 a ha)
    simp only [Units.val_mk0] at this
    rw [← this, mul_comm]
    show H (mixedEmbedding F a) * ∏ v : S, extChar (ω v.1) (algebraMap F (v.1.adicCompletion F) a) = _
    congr 1
    rw [← Finset.prod_coe_sort S]
    refine Finset.prod_congr rfl fun v _ => ?_
    have hne : algebraMap F (v.1.adicCompletion F) a ≠ 0 := (map_ne_zero _).2 ha
    simp only [extChar, dite_eq_right hne]
    rw [show Units.mk0 _ hne = finUnitAt (principalFin (Units.mk0 a ha)) v.1 from Units.ext rfl]
  have hEqO : Set.EqOn G (fun _ => f g₀) O :=
    hEq.of_subset_closure hGc continuousOn_const Set.inter_subset_left
      ((weakApproximation S).open_subset_closure_inter hO)
  -- evaluate at `(1, x)`
  have hprod : ∀ x : (v : S) → (v.1.adicCompletion F)ˣ, ∏ v : S, (ω v.1 (x v) : ℂ) = 1 := by
    intro x
    have hmem : ((1 : mixedEmbedding.mixedSpace F), fun v : S => ((x v : (v.1.adicCompletion F)ˣ) : v.1.adicCompletion F)) ∈ O :=
      ⟨isUnit_one, fun v => (x v).ne_zero⟩
    have h1 := hEqO hmem
    have hH1 : H 1 = f g₀ := by
      have := hHeq 1
      rw [mixedUnit_one, infUnit_one, blockScalarDiagonal_one, mul_one] at this
      exact this.symm
    simp only [G] at h1
    rw [hH1] at h1
    have : ∏ v : S, extChar (ω v.1) ((x v : (v.1.adicCompletion F)ˣ) : v.1.adicCompletion F) = ∏ v : S, (ω v.1 (x v) : ℂ) := by
      refine Finset.prod_congr rfl fun v _ => ?_
      simp only [extChar, dite_eq_right (x v).ne_zero, Units.mk0_val]
    rw [this] at h1
    exact (mul_eq_left₀ hg₀).1 h1
  intro w
  by_cases hw : w ∈ S
  · ext t
    have := hprod (Function.update (fun _ => 1) ⟨w, hw⟩ t)
    rw [Finset.prod_eq_single ⟨w, hw⟩ (fun b _ hb => by simp [Function.update_of_ne hb])
      (fun h => absurd (Finset.mem_univ _) h)] at this
    simpa using this
  · exact hS w hw


/-- Archimedean and finite components of an idèle unit. -/
def idInf (z : (Ad F)ˣ) : (InfiniteAdeleRing F)ˣ where
  val := (z : Ad F).1
  inv := ((z⁻¹ : (Ad F)ˣ) : Ad F).1
  val_inv := congrArg Prod.fst z.mul_inv
  inv_val := congrArg Prod.fst z.inv_mul

def idFin (z : (Ad F)ˣ) : (FiniteAdeleRingOf F)ˣ where
  val := (z : Ad F).2
  inv := ((z⁻¹ : (Ad F)ˣ) : Ad F).2
  val_inv := congrArg Prod.snd z.mul_inv
  inv_val := congrArg Prod.snd z.inv_mul

lemma idele_eq (z : (Ad F)ˣ) : z = infUnit (idInf z) * unitVia (finIncl F) (idFin z) := by
  apply Units.ext
  apply Prod.ext
  · show (z : Ad F).1 = (z : Ad F).1 * (1 + (finIncl F ((idFin z : FiniteAdeleRingOf F) - 1)).1)
    rw [finIncl_fst, add_zero, mul_one]
  · show (z : Ad F).2 = 1 * (1 + (finIncl F ((idFin z : FiniteAdeleRingOf F) - 1)).2)
    rw [finIncl_snd, one_mul, add_sub_cancel]; rfl

/-- **F₂. Triviality of the full scalar action.** For an embedded `Rep`, with Flath data and
continuous local central characters trivial off `S`, joint weak approximation gives `TrivCC`. -/
theorem trivCC_of_embedded (P : Rep F n) (hW : P.W = ⊥)
    (c : FlathDecomposition.Components F n) (e : ∀ p, c.V p)
    (T : (PiTensorProduct ℂ fun p => c.V p) →ₗ[ℂ] AdelicFunction F n) (hT : c.IsProduct P e T)
    (ω : ∀ v : Pl F, (lf v).Kˣ →* ℂˣ) (hωc : ∀ v, Continuous (ω v))
    (hω : ∀ v, (c.fin v).IsCentralCharacter (ω v)) (S : Finset (Pl F)) (hS : ∀ v ∉ S, ω v = 1) :
    TrivCC P := by
  have hall := localChars_trivial P hW c e T hT ω hωc hω S hS
  have hemp : ∀ v ∉ (∅ : Finset (Pl F)), ω v = 1 := fun v _ => hall v
  -- density of the mixed embedding (weak approximation with `S = ∅`)
  have hdense : DenseRange (mixedEmbedding F) := by
    have h0 := (weakApproximation : WeakApproximation F) ∅
    have hfst : DenseRange (Prod.fst : (mixedEmbedding.mixedSpace F × ((v : (∅ : Finset (Pl F))) →
        v.1.adicCompletion F)) → mixedEmbedding.mixedSpace F) :=
      (Prod.fst_surjective).denseRange
    exact hfst.comp h0 continuous_fst
  intro z f hf
  -- finite part acts trivially
  have hfin : rt (blockScalarDiagonal n (unitVia (finIncl F) (idFin z))) f = f := by
    have := finite_scalar_formula P c e T hT ω hω ∅ hemp (idFin z) hf
    rw [hW, Submodule.mem_bot, Finset.prod_empty, one_smul, sub_eq_zero, finiteAdelicInclusion_scalar] at this
    exact this
  -- archimedean part acts trivially
  have hinf : rt (blockScalarDiagonal n (infUnit (idInf z))) f = f := by
    funext g
    obtain ⟨H, hHc, hHeq⟩ := arch_continuous P hf g
    have hEq : Set.EqOn H (fun _ => f g) ({m | IsUnit m} ∩ Set.range (mixedEmbedding F)) := by
      rintro _ ⟨hm, a, rfl⟩
      have ha : a ≠ 0 := by
        rintro rfl
        simp at hm
      have := congrFun (rt_infPart_principal P hW c e T hT ω hω ∅ hemp (Units.mk0 a ha) hf) g
      simp only [Finset.prod_empty, one_smul, rt] at this
      rw [principalInf_eq, hHeq] at this
      exact this
    have hEqU := hEq.of_subset_closure hHc continuousOn_const Set.inter_subset_left
      (hdense.open_subset_closure_inter isOpen_isUnit_mixed)
    let m : (mixedEmbedding.mixedSpace F)ˣ := Units.map (InfiniteAdeleRing.ringEquiv_mixedSpace F).toMonoidHom (idInf z)
    have hm : mixedUnit m = idInf z := by
      apply Units.ext
      show (InfiniteAdeleRing.ringEquiv_mixedSpace F).symm ((InfiniteAdeleRing.ringEquiv_mixedSpace F) _) = _
      rw [RingEquiv.symm_apply_apply]
    have := hHeq m
    rw [hm] at this
    simp only [rt]
    rw [this]
    exact hEqU m.isUnit
  rw [idele_eq z, blockScalarDiagonal_mul, rt_mul, hfin, hinf, sub_self]
  exact P.W.zero_mem

/-- **F₃. `det ρ = 1 ⇒ TrivCC`, embedded case, weight zero.** Hypotheses, in order: pinned LLC
data (`IsArt`, `IsLocalLanglandsCorrespondence`, `LocalDataNonempty`), pinned Frobenius existence,
the pinned `Existence.central.2.2` (`LocalCentralCharacters`), pinned Flath `Factorisation` and
`Uniqueness`. Weak approximation is the theorem `weakApproximation` (`WeakApprox.lean`), not a
hypothesis. -/
theorem trivCC_of_det_one_embedded {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    (P : Rep F n) (hW : P.W = ⊥) {φ : Fam F n} (hφ : P.Rec rec φ)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (hdet : ∀ g, (ρ g).val.det = 1) (hm : Matching ι ρ φ) : TrivCC P := by
  obtain ⟨c, hc⟩ := (hFact n P).2.1
  have hcRec : c.Rec rec φ := (((hU n P).2 φ hφ).2.1 c).1 hc
  obtain ⟨⟨e, he⟩, hT, -⟩ := ((hFact n P).2.2 c).2 hc
  obtain ⟨T, hT⟩ := hT e he
  choose ω hωc hω using fun v : Pl F => hLCC (lf v) n (c.fin v)
  obtain ⟨S, hS⟩ := exists_bad_finset hA hL c.fin hcRec.1 (good_places_WDSL hLD hFr ι ρ hdet hm) ω hω
  exact trivCC_of_embedded P hW c e T hT ω hωc hω S hS

/-- The cuspidal case. -/
theorem trivCC_of_det_one_cuspidal {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    (P : Rep F n) (hP : P.Cuspidal) {φ : Fam F n} (hφ : P.Rec rec φ)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    (hdet : ∀ g, (ρ g).val.det = 1) (hm : Matching ι ρ φ) : TrivCC P :=
  trivCC_of_det_one_embedded hA hL hLD hFr hLCC hFact hU P hP.2.1 hφ ι ρ hdet hm

end PGLDecorated

end
