import ReductiveReciprocity.SplitSLPrimePower
import Mathlib.LinearAlgebra.SesquilinearForm
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.FieldTheory.Finiteness
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.Ring

/-!
# Counting actual nondegenerate alternating forms

A nonzero first row determines a kernel. Split the row and count the
remaining functional and the complementary nondegenerate alternating form.
The argument uses alternation, including in characteristic two.
-/

namespace ReductiveReciprocity.PrimePower.Alternating

noncomputable section

open Module

/-- Actual forms, with Mathlib's alternating and two-sided nondegeneracy predicates. -/
abbrev Forms (K V : Type*) [Field K] [AddCommGroup V] [Module K V] :=
  {B : V →ₗ[K] V →ₗ[K] K // B.IsAlt ∧ B.Nondegenerate}

section Transport

variable {K V W : Type*} [Field K] [AddCommGroup V] [Module K V]
  [AddCommGroup W] [Module K W]

theorem nondegenerate_of_left {B : V →ₗ[K] V →ₗ[K] K} (ha : B.IsAlt)
    (hl : B.SeparatingLeft) : B.Nondegenerate := by
  refine ⟨hl, fun x h => hl x (fun y => ?_)⟩
  rw [← ha.neg y x, h y, neg_zero]

/-- Pull back along a linear equivalence. -/
def pull (e : V ≃ₗ[K] W) (B : Forms K W) : Forms K V := by
  let C := B.val.compl₁₂ e.toLinearMap e.toLinearMap
  have ha : C.IsAlt := fun x => B.property.1 (e x)
  refine ⟨C, ha, nondegenerate_of_left ha ?_⟩
  intro x hx
  apply e.injective
  rw [map_zero]
  apply B.property.2.1
  intro y
  obtain ⟨z, rfl⟩ := e.surjective y
  exact hx z

theorem pull_apply (e : V ≃ₗ[K] W) (B : Forms K W) (x y : V) :
    (pull e B).val x y = B.val (e x) (e y) := rfl

/-- The type of forms is invariant under arbitrary linear changes of coordinates. -/
def formEquiv (e : V ≃ₗ[K] W) : Forms K W ≃ Forms K V where
  toFun := pull e
  invFun := pull e.symm
  left_inv := by
    intro B
    apply Subtype.ext
    apply LinearMap.ext
    intro x
    apply LinearMap.ext
    intro y
    simp only [pull_apply, LinearEquiv.apply_symm_apply]
  right_inv := by
    intro B
    apply Subtype.ext
    apply LinearMap.ext
    intro x
    apply LinearMap.ext
    intro y
    simp only [pull_apply, LinearEquiv.symm_apply_apply]

end Transport

section Rows

variable {K W U : Type*} [Field K] [AddCommGroup W] [Module K W]
  [AddCommGroup U] [Module K U]

/-- With a fixed first basis vector, nondegeneracy forces a nonzero row. -/
def firstRow (B : Forms K (K × W)) : {f : Dual K W // f ≠ 0} := by
  let f := (B.val (1, 0)).comp (LinearMap.inr K K W)
  refine ⟨f, ?_⟩
  intro hf
  have he : ((1 : K), (0 : W)) = 0 := by
    apply B.property.2.1
    rintro ⟨a, w⟩
    have hw : B.val (1, 0) (0, w) = 0 := (LinearMap.congr_fun hf w)
    have h : (a, w) = a • ((1 : K), (0 : W)) + (0, w) := by simp
    rw [h, map_add, map_smul, B.property.1 _, hw, smul_zero, add_zero]
  exact one_ne_zero (congrArg Prod.fst he : (1 : K) = 0)

theorem firstRow_apply (B : Forms K (K × W)) (w : W) :
    (firstRow B).val w = B.val (1, 0) (0, w) := rfl

theorem exists_one (f : Dual K W) (hf : f ≠ 0) : ∃ w, f w = 1 := by
  by_contra! h
  apply hf
  ext w
  change f w = 0
  by_contra hn
  apply h ((f w)⁻¹ • w)
  rw [map_smul, smul_eq_mul, inv_mul_cancel₀ hn]

/-- A chosen vector of value one splits a nonzero functional. -/
theorem split_kernel (f : Dual K W) (hf : f ≠ 0) :
    ∃ e : (K × ↥(LinearMap.ker f)) ≃ₗ[K] W, ∀ x, f (e x) = x.1 := by
  obtain ⟨w, hw⟩ := exists_one f hf
  let g : K × ↥(LinearMap.ker f) →ₗ[K] W :=
    { toFun := fun x => x.1 • w + x.2.val
      map_add' := by
        intro x y
        simp only [Prod.fst_add, Prod.snd_add, Submodule.coe_add, add_smul]
        abel
      map_smul' := by
        intro c x
        simp [smul_add, mul_smul] }
  have h (x : K × ↥(LinearMap.ker f)) : f (g x) = x.1 := by
    change f (x.1 • w + x.2.val) = x.1
    rw [map_add, map_smul, hw, LinearMap.mem_ker.mp x.2.property]
    simp
  have hbij : Function.Bijective g := by
    constructor
    · intro x y he
      have h₁ := (h x).symm.trans ((congrArg f he).trans (h y))
      apply Prod.ext h₁
      apply Subtype.ext
      change x.1 • w + x.2.val = y.1 • w + y.2.val at he
      rw [h₁] at he
      exact add_left_cancel he
    · intro y
      have hk : y - f y • w ∈ LinearMap.ker f := by simp [LinearMap.mem_ker, hw]
      refine ⟨(f y, ⟨_, hk⟩), ?_⟩
      change f y • w + (y - f y • w) = y
      abel
  exact ⟨LinearEquiv.ofBijective g hbij, h⟩

theorem split_row [FiniteDimensional K W] [FiniteDimensional K U]
    (dim : finrank K W = 1 + finrank K U) (f : Dual K W) (hf : f ≠ 0) :
    ∃ e : (K × U) ≃ₗ[K] W, ∀ x, f (e x) = x.1 := by
  obtain ⟨e, he⟩ := split_kernel f hf
  have hd := e.finrank_eq
  rw [finrank_prod, finrank_self, dim] at hd
  let t : U ≃ₗ[K] ↥(LinearMap.ker f) := LinearEquiv.ofFinrankEq U ↥(LinearMap.ker f) (Nat.add_left_cancel hd.symm)
  exact ⟨((LinearEquiv.refl K K).prodCongr t).trans e, fun x => he _⟩

/-- Forms with the first row fixed to projection onto the second coordinate. -/
abbrev Normalized (K U : Type*) [Field K] [AddCommGroup U] [Module K U] :=
  {B : Forms K (K × K × U) // ∀ x : K × U, B.val (1, 0, 0) (0, x) = x.1}

def normalizeFiber (f : {f : Dual K W // f ≠ 0})
    (e : (K × U) ≃ₗ[K] W) (he : ∀ x, f.val (e x) = x.1) :
    {B : Forms K (K × W) // firstRow B = f} ≃ Normalized K U := by
  apply Equiv.subtypeEquiv (formEquiv ((LinearEquiv.refl K K).prodCongr e))
  intro B
  change firstRow B = f ↔ ∀ x : K × U, B.val (1, e 0) (0, e x) = x.1
  rw [map_zero]
  constructor
  · intro h x
    change (firstRow B).val (e x) = x.1
    rw [h, he]
  · intro h
    apply Subtype.ext
    apply LinearMap.ext
    intro w
    obtain ⟨x, rfl⟩ := e.surjective w
    rw [he]
    exact h x

end Rows

section Block

variable {K U : Type*} [Field K] [AddCommGroup U] [Module K U]

/-- Border a form C by a hyperbolic pair and a free cross term b. -/
def border (b : Dual K U) (C : U →ₗ[K] U →ₗ[K] K) :
    (K × K × U) →ₗ[K] (K × K × U) →ₗ[K] K :=
  LinearMap.mk₂ K (fun x y =>
    x.1 * y.2.1 - x.2.1 * y.1 + x.2.1 * b y.2.2 - y.2.1 * b x.2.2 + C x.2.2 y.2.2)
    (by intros; simp; ring)
    (by intros; simp; ring)
    (by intros; simp; ring)
    (by intros; simp; ring)

theorem border_apply (b : Dual K U) (C : U →ₗ[K] U →ₗ[K] K)
    (a t c d : K) (x y : U) :
    border b C (a, t, x) (c, d, y) =
      a * d - t * c + t * b y - d * b x + C x y := rfl

theorem border_alt (b : Dual K U) {C : U →ₗ[K] U →ₗ[K] K} (ha : C.IsAlt) :
    (border b C).IsAlt := by
  rintro ⟨a, t, x⟩
  rw [border_apply, ha x]
  ring

/-- Exact left radical, valid for any bilinear C in every characteristic. -/
theorem border_radical (b : Dual K U) (C : U →ₗ[K] U →ₗ[K] K)
    (a t : K) (x : U) :
    (∀ z, border b C (a, t, x) z = 0) ↔
      t = 0 ∧ a = b x ∧ (∀ y, C x y = 0) := by
  constructor
  · intro h
    have ht : t = 0 := by
      have h₀ := h (1, 0, 0)
      rw [border_apply] at h₀
      simpa using h₀
    have ha : a = b x := by simpa [border_apply, ht, sub_eq_zero] using h (0, 1, 0)
    refine ⟨ht, ha, fun y => ?_⟩
    simpa [border_apply, ht] using h (0, 0, y)
  · rintro ⟨rfl, rfl, h⟩ ⟨c, d, y⟩
    rw [border_apply, h]
    ring

theorem border_nondegenerate_iff (b : Dual K U)
    {C : U →ₗ[K] U →ₗ[K] K} (ha : C.IsAlt) :
    (border b C).Nondegenerate ↔ C.Nondegenerate := by
  constructor
  · intro h
    apply nondegenerate_of_left ha
    intro x hx
    have hz := h.1 (b x, 0, x) ((border_radical b C (b x) 0 x).mpr ⟨rfl, rfl, hx⟩)
    exact congrArg (fun v : K × K × U => v.2.2) hz
  · intro h
    apply nondegenerate_of_left (border_alt b ha)
    rintro ⟨a, t, x⟩ hx
    obtain ⟨ht, ha', hC⟩ := (border_radical b C a t x).mp hx
    rw [ht, ha', h.1 x hC, map_zero]
    rfl

def includeTail (K U : Type*) [Field K] [AddCommGroup U] [Module K U] :
    U →ₗ[K] K × K × U :=
  (LinearMap.inr K K (K × U)).comp (LinearMap.inr K K U)

def tailForm (B : Normalized K U) : U →ₗ[K] U →ₗ[K] K :=
  B.val.val.compl₁₂ (includeTail K U) (includeTail K U)

def crossTerm (B : Normalized K U) : Dual K U :=
  (B.val.val (0, 1, 0)).comp (includeTail K U)

theorem tail_alt (B : Normalized K U) : (tailForm B).IsAlt :=
  fun x => B.val.property.1 (0, 0, x)

theorem decompose (a t : K) (x : U) :
    (a, t, x) = a • ((1 : K), (0 : K), (0 : U)) +
      t • ((0 : K), (1 : K), (0 : U)) + (0, 0, x) := by simp

/-- Every normalized alternating form has exactly the displayed block expression. -/
theorem recover_border (B : Normalized K U) :
    border (crossTerm B) (tailForm B) = B.val.val := by
  apply LinearMap.ext
  rintro ⟨a, t, x⟩
  apply LinearMap.ext
  rintro ⟨c, d, y⟩
  rw [border_apply]
  let A := B.val.val
  let e : K × K × U := (1, 0, 0)
  let f : K × K × U := (0, 1, 0)
  have hA : A.IsAlt := B.val.property.1
  have hef : A e f = 1 := B.property (1, 0)
  have hez (u : U) : A e (0, 0, u) = 0 := B.property (0, u)
  have hfe : A f e = -1 := by rw [← hA.neg e f, hef]
  have hze : A (0, 0, x) e = 0 := by rw [← hA.neg e, hez, neg_zero]
  have hzf : A (0, 0, x) f = -A f (0, 0, x) := (hA.neg _ _).symm
  change a * d - t * c + t * A f (0, 0, y) - d * A f (0, 0, x) +
    A (0, 0, x) (0, 0, y) = A (a, t, x) (c, d, y)
  have hx : (a, t, x) = a • e + t • f + (0, 0, x) := decompose _ _ _
  have hy : (c, d, y) = c • e + d • f + (0, 0, y) := decompose _ _ _
  rw [hx, hy]
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
    smul_eq_mul, hef, hez, hfe, hze, hzf, hA e, hA f]
  ring

def extendForm (b : Dual K U) (C : Forms K U) : Normalized K U := by
  refine ⟨⟨border b C.val, border_alt b C.property.1,
    (border_nondegenerate_iff b C.property.1).mpr C.property.2⟩, ?_⟩
  rintro ⟨d, y⟩
  change border b C.val (1, 0, 0) (0, d, y) = d
  rw [border_apply]
  simp

theorem tail_nondegenerate (B : Normalized K U) : (tailForm B).Nondegenerate := by
  apply (border_nondegenerate_iff (crossTerm B) (tail_alt B)).mp
  rw [recover_border B]
  exact B.val.property.2

/-- With the first row normalized, the other free data are an arbitrary
functional and a nondegenerate alternating form on the complement. -/
def blockEquiv (K U : Type*) [Field K] [AddCommGroup U] [Module K U] :
    Normalized K U ≃ Dual K U × Forms K U where
  toFun B := (crossTerm B, ⟨tailForm B, tail_alt B, tail_nondegenerate B⟩)
  invFun x := extendForm x.1 x.2
  left_inv := by
    intro B
    apply Subtype.ext
    apply Subtype.ext
    exact recover_border B
  right_inv := by
    rintro ⟨b, C⟩
    apply Prod.ext
    · apply LinearMap.ext
      intro x
      change border b C.val (0, 1, 0) (0, 0, x) = b x
      rw [border_apply]
      simp
    · apply Subtype.ext
      apply LinearMap.ext
      intro x
      apply LinearMap.ext
      intro y
      change border b C.val (0, 0, x) (0, 0, y) = C.val x y
      rw [border_apply]
      simp

end Block

section Counting

variable {K W U : Type*} [Field K] [AddCommGroup W] [Module K W]
  [AddCommGroup U] [Module K U]

/-- All first-row fibres have the same explicit type. -/
def rowEquiv [FiniteDimensional K W] [FiniteDimensional K U]
    (dim : finrank K W = 1 + finrank K U) :
    Forms K (K × W) ≃
      {f : Dual K W // f ≠ 0} × (Dual K U × Forms K U) := by
  let R := {f : Dual K W // f ≠ 0}
  have spl : ∀ f : R, ∃ e : (K × U) ≃ₗ[K] W, ∀ x, f.val (e x) = x.1 :=
    fun f => split_row dim f.val f.property
  choose e he using spl
  let E (f : R) : {B : Forms K (K × W) // firstRow B = f} ≃ Dual K U × Forms K U :=
    (normalizeFiber f (e f) (he f)).trans (blockEquiv K U)
  exact (Equiv.sigmaFiberEquiv firstRow).symm.trans
    ((Equiv.sigmaCongrRight E).trans (Equiv.sigmaEquivProd R (Dual K U × Forms K U)))

theorem dual_card [FiniteDimensional K W] :
    Nat.card (Dual K W) = Nat.card K ^ finrank K W := by
  rw [Module.natCard_eq_pow_finrank (K := K) (V := Dual K W), Subspace.dual_finrank_eq]

theorem nonzero_dual_card [Finite K] [FiniteDimensional K W] :
    Nat.card {f : Dual K W // f ≠ 0} = Nat.card K ^ finrank K W - 1 := by
  classical
  have hne : Nat.card (Dual K W) ≠ 0 := by
    rw [dual_card]
    exact pow_ne_zero _ (Nat.card_ne_zero.mpr ⟨inferInstance, inferInstance⟩)
  letI : Finite (Dual K W) := (Nat.card_ne_zero.mp hne).2
  letI : Fintype (Dual K W) := Fintype.ofFinite _
  rw [← dual_card (K := K) (W := W), Nat.card_eq_fintype_card, Nat.card_eq_fintype_card,
    Fintype.card_subtype_compl (fun f : Dual K W => f = 0), Fintype.card_subtype_eq]

theorem row_card [Finite K] [FiniteDimensional K W] [FiniteDimensional K U]
    (dim : finrank K W = 1 + finrank K U) :
    Nat.card (Forms K (K × W)) =
      (Nat.card K ^ finrank K W - 1) * (Nat.card K ^ finrank K U * Nat.card (Forms K U)) := by
  rw [Nat.card_congr (rowEquiv dim), Nat.card_prod, Nat.card_prod, dual_card, nonzero_dual_card]

/-- The zero-dimensional space has just one alternating form, and it is nondegenerate. -/
theorem zero_card (K V : Type*) [Field K] [AddCommGroup V] [Module K V] [Subsingleton V] :
    Nat.card (Forms K V) = 1 := by
  apply Nat.card_eq_one_iff_unique.mpr
  constructor
  · constructor
    intro A B
    apply Subtype.ext
    apply LinearMap.ext
    intro x
    rw [Subsingleton.elim x 0, map_zero, map_zero]
  · exact ⟨⟨0, fun _ => rfl, fun x _ => Subsingleton.elim x 0,
      fun y _ => Subsingleton.elim y 0⟩⟩

/-- Coordinate count. -/
def count (K : Type*) [Field K] (r : ℕ) :=
  Nat.card (Forms K (Fin (2 * r) → K))

theorem count_zero (K : Type*) [Field K] : count K 0 = 1 :=
  zero_card K (Fin 0 → K)

theorem count_succ (K : Type*) [Field K] [Finite K] (r : ℕ) :
    count K (r + 1) = Nat.card K ^ (2 * r) *
      (Nat.card K ^ (2 * r + 1) - 1) * count K r := by
  let W := Fin (2 * r + 1) → K
  let U := Fin (2 * r) → K
  have hw : finrank K W = 2 * r + 1 := by simp [W, finrank_pi]
  have hu : finrank K U = 2 * r := by simp [U, finrank_pi]
  have hd : finrank K W = 1 + finrank K U := by rw [hw, hu, add_comm]
  have he : finrank K (K × W) = finrank K (Fin (2 * (r+1)) → K) := by
    rw [finrank_prod, finrank_self, hw, finrank_pi, Fintype.card_fin]
    ring
  let e := LinearEquiv.ofFinrankEq (K × W) (Fin (2 * (r+1)) → K) he
  unfold count
  rw [Nat.card_congr (formEquiv e), row_card hd, hw, hu]
  exact (mul_left_comm _ _ _).trans (mul_assoc _ _ _).symm

end Counting

section Cardinality

/-- Dimension-only version of the cardinality formula over any finite field. -/
theorem card_forms (K E : Type*) [Field K] [Finite K] [AddCommGroup E] [Module K E]
    [FiniteDimensional K E] (r : ℕ) (dim : finrank K E = 2 * r) :
    Nat.card (Forms K E) = altCount (Nat.card K) r := by
  have hd : finrank K (Fin (2 * r) → K) = finrank K E := by
    rw [finrank_pi, Fintype.card_fin, dim]
  let e := LinearEquiv.ofFinrankEq (Fin (2 * r) → K) E hd
  rw [Nat.card_congr (formEquiv e)]
  exact count_eq_product (count K) (count_zero K) (count_succ K) r

/-- Finiteness of the actual subtype is independent of the count. -/
theorem forms_finite (K E : Type*) [Field K] [Finite K] [AddCommGroup E] [Module K E]
    [FiniteDimensional K E] : Finite (Forms K E) := by
  have nonzero : Nat.card E ≠ 0 := by
    rw [Module.natCard_eq_pow_finrank (K := K) (V := E)]
    exact pow_ne_zero _ (Nat.card_ne_zero.mpr ⟨inferInstance, inferInstance⟩)
  letI : Finite E := (Nat.card_ne_zero.mp nonzero).2
  apply Finite.of_injective (fun B : Forms K E => fun x y : E => B.val x y)
  intro B C he
  apply Subtype.ext
  apply LinearMap.ext
  intro x
  apply LinearMap.ext
  intro y
  exact congrFun (congrFun he x) y

/-- Fintype cardinality for any enumeration of the forms. -/
theorem fintype_card_forms (K E : Type*) [Field K] [Fintype K] [AddCommGroup E]
    [Module K E] [FiniteDimensional K E] [Fintype (Forms K E)]
    (r : ℕ) (dim : finrank K E = 2 * r) :
    Fintype.card (Forms K E) = altCount (Fintype.card K) r := by
  rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card]
  exact card_forms K E r dim

/-- The explicit product for the actual subtype of alternating nondegenerate
bilinear maps, with no abstract counting sequence in the statement. -/
theorem card_product (K : Type*) [Field K] [Finite K] (r : ℕ) :
    Nat.card {B : (Fin (2 * r) → K) →ₗ[K] (Fin (2 * r) → K) →ₗ[K] K //
      B.IsAlt ∧ B.Nondegenerate} =
      Nat.card K ^ (r * (r - 1)) *
        ∏ i ∈ Finset.range r, (Nat.card K ^ (2 * i + 1) - 1) :=
  count_eq_product (count K) (count_zero K) (count_succ K) r

/-- Specialization to the vector space over the prime field. -/
theorem card_prime_field (p r : ℕ) [Fact p.Prime] :
    Nat.card (Forms (ZMod p) (Fin (2 * r) → ZMod p)) = altCount p r := by
  have hp : Nat.card (ZMod p) = p := by rw [Nat.card_eq_fintype_card, ZMod.card]
  exact (count_eq_product (count (ZMod p)) (count_zero (ZMod p))
    (count_succ (ZMod p)) r).trans (by rw [hp])

theorem card_four_over_three :
    Nat.card (Forms (ZMod 3) (Fin 4 → ZMod 3)) = 468 :=
  (card_prime_field 3 2).trans count_degree_nine

theorem card_six_over_three :
    Nat.card (Forms (ZMod 3) (Fin 6 → ZMod 3)) = 9173736 :=
  (card_prime_field 3 3).trans count_degree_twenty_seven

end Cardinality

section OneBorder

variable {K W : Type*} [Field K] [AddCommGroup W] [Module K W]

/-- Add one row and its negative transpose to an alternating form. -/
def oneBorder (f : Dual K W) (C : W →ₗ[K] W →ₗ[K] K) :
    (K × W) →ₗ[K] (K × W) →ₗ[K] K :=
  LinearMap.mk₂ K (fun x y => x.1 * f y.2 - y.1 * f x.2 + C x.2 y.2)
    (by intros; simp; ring)
    (by intros; simp; ring)
    (by intros; simp; ring)
    (by intros; simp; ring)

theorem oneBorder_apply (f : Dual K W) (C : W →ₗ[K] W →ₗ[K] K)
    (s t : K) (x y : W) :
    oneBorder f C (s, x) (t, y) = s * f y - t * f x + C x y := rfl

theorem oneBorder_alt (f : Dual K W) {C : W →ₗ[K] W →ₗ[K] K} (ha : C.IsAlt) :
    (oneBorder f C).IsAlt := by
  rintro ⟨s, x⟩
  rw [oneBorder_apply, ha x]
  ring

/-- If k spans the radical, exactly the functionals nonzero at k work. -/
theorem oneBorder_iff (f : Dual K W) {C : W →ₗ[K] W →ₗ[K] K} (ha : C.IsAlt)
    (k : W) (hk : k ≠ 0) (hkC : C k = 0)
    (hspan : ∀ x, C x = 0 → ∃ a : K, a • k = x) :
    (oneBorder f C).Nondegenerate ↔ f k ≠ 0 := by
  constructor
  · intro h hzero
    apply hk
    have hrad := h.1 (0, k) (by
      rintro ⟨t, y⟩
      simp [oneBorder_apply, hkC, hzero])
    exact congrArg Prod.snd hrad
  · intro hf
    apply nondegenerate_of_left (oneBorder_alt f ha)
    rintro ⟨s, x⟩ h
    have hxk : C x k = 0 := by rw [← ha.neg k x, hkC]; simp
    have hs : s = 0 := by
      have hsk : s * f k = 0 := by simpa [oneBorder_apply, hxk] using h (0, k)
      exact (mul_eq_zero.mp hsk).resolve_right hf
    have hx : C x = 0 := by
      apply LinearMap.ext
      intro y
      simpa [oneBorder_apply, hs] using h (0, y)
    obtain ⟨a, rfl⟩ := hspan x hx
    have haf : a * f k = 0 := by simpa [oneBorder_apply, hs, hx] using h (1, 0)
    simp [hs, (mul_eq_zero.mp haf).resolve_right hf]

theorem radical_generator [FiniteDimensional K W]
    (C : W →ₗ[K] W →ₗ[K] K) (d : ℕ)
    (dim : finrank K W = d + 1) (rank : finrank K (LinearMap.range C) = d) :
    ∃ k : W, k ≠ 0 ∧ C k = 0 ∧ ∀ x, C x = 0 → ∃ a : K, a • k = x := by
  have hd := LinearMap.finrank_range_add_finrank_ker C
  rw [dim, rank] at hd
  obtain ⟨k, hk, hs⟩ := finrank_eq_one_iff'.mp (Nat.add_left_cancel hd)
  refine ⟨k.val, fun h => hk (Subtype.ext h), LinearMap.mem_ker.mp k.property, ?_⟩
  intro x hx
  obtain ⟨a, he⟩ := hs ⟨x, LinearMap.mem_ker.mpr hx⟩
  exact ⟨a, congrArg Subtype.val he⟩

theorem ker_finrank [FiniteDimensional K W] (g : Dual K W) (hg : g ≠ 0)
    (d : ℕ) (dim : finrank K W = d + 1) :
    finrank K ↥(LinearMap.ker g) = d := by
  obtain ⟨e, _⟩ := split_kernel g hg
  have hd := e.finrank_eq
  rw [finrank_prod, finrank_self, dim, add_comm d] at hd
  exact Nat.add_left_cancel hd

/-- Count the complement of a dual hyperplane. -/
theorem eval_ne_card [Finite K] [FiniteDimensional K W]
    (k : W) (hk : k ≠ 0) (d : ℕ) (dim : finrank K W = d + 1) :
    Nat.card {f : Dual K W // f k ≠ 0} = (Nat.card K - 1) * Nat.card K ^ d := by
  classical
  let g : Dual K W →ₗ[K] K := Dual.eval K W k
  have hg : g ≠ 0 := by
    intro h
    apply hk
    apply (Module.evalEquiv K W).injective
    rw [map_zero]
    exact h
  have hkdim := ker_finrank g hg d (by rw [Subspace.dual_finrank_eq, dim])
  have he : Nat.card {f : Dual K W // f k = 0} = Nat.card K ^ d := by
    change Nat.card ↥(LinearMap.ker g) = _
    rw [Module.natCard_eq_pow_finrank (K := K) (V := ↥(LinearMap.ker g)), hkdim]
  have hf : Nat.card (Dual K W) ≠ 0 := by
    rw [dual_card]
    exact pow_ne_zero _ (Nat.card_ne_zero.mpr ⟨inferInstance, inferInstance⟩)
  letI : Finite (Dual K W) := (Nat.card_ne_zero.mp hf).2
  letI : Fintype (Dual K W) := Fintype.ofFinite _
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype_compl (fun f : Dual K W => f k = 0),
    ← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, he, dual_card,
    dim, pow_succ, Nat.sub_mul, one_mul, mul_comm]

/-- A fixed rank-d alternating form in dimension d+1 admits exactly this many
one-coordinate extensions to a nondegenerate form, including d = 0. -/
theorem oneBorder_card [Finite K] [FiniteDimensional K W]
    {C : W →ₗ[K] W →ₗ[K] K} (ha : C.IsAlt) (d : ℕ)
    (dim : finrank K W = d + 1) (rank : finrank K (LinearMap.range C) = d) :
    Nat.card {f : Dual K W // (oneBorder f C).Nondegenerate} =
      (Nat.card K - 1) * Nat.card K ^ d := by
  obtain ⟨k, hk, hkC, hs⟩ := radical_generator C d dim rank
  have e : {f : Dual K W // (oneBorder f C).Nondegenerate} ≃ {f : Dual K W // f k ≠ 0} :=
    Equiv.subtypeEquiv (Equiv.refl _) fun f => oneBorder_iff f ha k hk hkC hs
  exact (Nat.card_congr e).trans (eval_ne_card k hk d dim)

end OneBorder

end

end ReductiveReciprocity.PrimePower.Alternating
