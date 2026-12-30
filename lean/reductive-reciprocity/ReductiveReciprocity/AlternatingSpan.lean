import ReductiveReciprocity.AlternatingCard

/-!
# Spanning and separating by nondegenerate alternating forms

Use a rank-one change of variables to add or subtract a decomposable
alternating form. At least one sign works in characteristic different from two.
-/

namespace ReductiveReciprocity.PrimePower.Alternating

noncomputable section

open Module

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- The decomposable alternating form f ∧ g. -/
def wedgeForm (f g : Dual K V) : V →ₗ[K] V →ₗ[K] K :=
  LinearMap.mk₂ K (fun x y => f x * g y - f y * g x)
    (by intros; simp; ring) (by intros; simp; ring)
    (by intros; simp; ring) (by intros; simp; ring)

theorem wedgeForm_apply (f g : Dual K V) (x y : V) :
    wedgeForm f g x y = f x * g y - f y * g x := rfl

variable [FiniteDimensional K V]

/-- Nondegeneracy identifies V with its dual. -/
theorem form_surjective (B : Forms K V) : Function.Surjective B.val := by
  apply (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (by rw [Subspace.dual_finrank_eq]) (f := B.val)).mp
  apply LinearMap.ker_eq_bot.mp
  apply LinearMap.ker_eq_bot'.mpr
  intro x hx
  apply B.property.2.1
  intro y
  rw [hx]
  rfl

/-- Pull back B along x ↦ x + f(x) u. -/
theorem shear_difference (B : Forms K V) (f : Dual K V) (u : V) (h : 1 + f u ≠ 0) :
    ∃ A : Forms K V, A.val - B.val = wedgeForm f (B.val u) := by
  let s : V →ₗ[K] V := LinearMap.id + f.smulRight u
  have hi : Function.Injective s := by
    apply LinearMap.ker_eq_bot.mp
    apply LinearMap.ker_eq_bot'.mpr
    intro x hx
    change x + f x • u = 0 at hx
    have he := congrArg f hx
    rw [map_add, map_smul, smul_eq_mul, map_zero, ← mul_one (f x)] at he
    have hz : f x * (1 + f u) = 0 := by simpa [mul_add] using he
    have hf := (mul_eq_zero.mp hz).resolve_right h
    simpa [hf] using hx
  let e := LinearEquiv.ofInjectiveEndo s hi
  refine ⟨pull e B, ?_⟩
  apply LinearMap.ext
  intro x
  apply LinearMap.ext
  intro y
  change B.val (x + f x • u) (y + f y • u) - B.val x y = f x * B.val u y - f y * B.val u x
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
    B.property.1 u, ← B.property.1.neg u x]
  ring

/-- Each decomposable two-form is a difference of two nondegenerate forms. -/
theorem wedge_difference (h2 : (2 : K) ≠ 0) (B : Forms K V) (f g : Dual K V) :
    ∃ A C : Forms K V, A.val - C.val = wedgeForm f g := by
  obtain ⟨u, rfl⟩ := form_surjective B g
  by_cases h : 1 + f u = 0
  · have h' : 1 + (-f) u ≠ 0 := by
      intro he
      apply h2
      rw [LinearMap.neg_apply] at he
      calc
        (2 : K) = (1 + f u) + (1 + -f u) := by ring
        _ = 0 := by rw [h, he, add_zero]
    obtain ⟨A, ha⟩ := shear_difference B (-f) u h'
    refine ⟨B, A, ?_⟩
    rw [← neg_sub A.val, ha]
    apply LinearMap.ext
    intro x
    apply LinearMap.ext
    intro y
    simp only [LinearMap.neg_apply, wedgeForm_apply]
    ring
  · obtain ⟨A, ha⟩ := shear_difference B f u h
    exact ⟨A, B, ha⟩

/-- The prior cardinality theorem supplies the initial form in every even dimension. -/
theorem forms_nonempty [Finite K] (r : ℕ) (dim : finrank K V = 2 * r) :
    Nonempty (Forms K V) := by
  classical
  letI : Fintype K := Fintype.ofFinite _
  have hq : 1 < Nat.card K := by rw [Nat.card_eq_fintype_card]; exact Fintype.one_lt_card
  suffices h : 0 < Nat.card (Forms K V) from (Nat.card_pos_iff.mp h).1
  rw [card_forms K V r dim, altCount]
  apply Nat.mul_pos (pow_pos (by exact lt_trans Nat.zero_lt_one hq) _)
  apply Finset.prod_pos
  intro i _
  exact Nat.sub_pos_of_lt (one_lt_pow₀ hq (Nat.succ_ne_zero _))

omit [FiniteDimensional K V] in
/-- Sum of the elementary wedges in a basis, with a factor of two. -/
theorem wedge_sum {ι : Type*} [Fintype ι] (b : Basis ι K V)
    (C : V →ₗ[K] V →ₗ[K] K) (ha : C.IsAlt) :
    (∑ i, wedgeForm (b.coord i) (C (b i))) = (2 : K) • C := by
  have aux (x y : V) : ∑ i, b.coord i x * C (b i) y = C x y := by
    have he := congrArg (fun v => C v y) (b.sum_repr x)
    simpa only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply,
      smul_eq_mul, Basis.coord_apply] using he
  apply LinearMap.ext
  intro x
  apply LinearMap.ext
  intro y
  simp only [LinearMap.sum_apply, wedgeForm_apply, Finset.sum_sub_distrib, aux,
    LinearMap.smul_apply, smul_eq_mul, ← ha.neg x y]
  ring

/-- The span of all nondegenerate alternating forms in the ambient bilinear maps. -/
def formSpan (K V : Type*) [Field K] [AddCommGroup V] [Module K V] :
    Submodule K (V →ₗ[K] V →ₗ[K] K) :=
  Submodule.span K (Set.range (fun B : Forms K V => B.val))

omit [FiniteDimensional K V] in
theorem form_mem (X : Forms K V) : X.val ∈ formSpan K V := by
  unfold formSpan
  apply Submodule.subset_span
  exact ⟨X, rfl⟩

theorem wedge_mem_span (h2 : (2 : K) ≠ 0) (B : Forms K V) (f g : Dual K V) :
    wedgeForm f g ∈ formSpan K V := by
  obtain ⟨A, D, hd⟩ := wedge_difference h2 B f g
  rw [← hd]
  have he : A.val - D.val = A.val + (-1 : K) • D.val := by
    apply LinearMap.ext
    intro x
    apply LinearMap.ext
    intro y
    simp [sub_eq_add_neg]
  rw [he]
  exact (formSpan K V).add_mem (form_mem A) ((formSpan K V).smul_mem (-1 : K) (form_mem D))

theorem alt_mem_span (h2 : (2 : K) ≠ 0) (B : Forms K V)
    (C : V →ₗ[K] V →ₗ[K] K) (ha : C.IsAlt) : C ∈ formSpan K V := by
  have hc : (2 : K) • C ∈ formSpan K V := by
    rw [← wedge_sum (finBasis K V) C ha]
    exact (formSpan K V).sum_mem fun _ _ => wedge_mem_span h2 B _ _
  have hh := (formSpan K V).smul_mem (2 : K)⁻¹ hc
  rw [inv_smul_smul₀ h2] at hh
  exact hh

/-- Exact span inside all bilinear maps, in particular in characteristic three. -/
theorem mem_span_iff_alt [Finite K] (h2 : (2 : K) ≠ 0) (r : ℕ)
    (dim : finrank K V = 2 * r) (C : V →ₗ[K] V →ₗ[K] K) :
    C ∈ formSpan K V ↔ C.IsAlt := by
  constructor
  · intro hc
    unfold formSpan at hc
    induction hc using Submodule.span_induction with
    | mem _ h =>
      obtain ⟨B, rfl⟩ := h
      exact B.property.1
    | zero => exact fun _ => rfl
    | add A B _ _ ha hb =>
      intro x
      simp [ha x, hb x]
    | smul a A _ ha =>
      intro x
      simp [ha x]
  · obtain ⟨B⟩ := forms_nonempty r dim
    exact alt_mem_span h2 B C

section Evaluation

variable {ι : Type*} [LinearOrder ι]

/-- Indices of coordinates in the exterior square, in increasing order. -/
abbrev Pairs (ι : Type*) [LinearOrder ι] := {p : ι × ι // p.1 < p.2}

omit [FiniteDimensional K V] in
theorem pair_wedge (b : Basis ι K V) (p q : Pairs ι) :
    wedgeForm (b.coord p.val.1) (b.coord p.val.2) (b q.val.1) (b q.val.2) =
      if q = p then 1 else 0 := by
  rcases p with ⟨⟨i,j⟩, hij⟩
  rcases q with ⟨⟨k,l⟩, hkl⟩
  change i < j at hij
  change k < l at hkl
  simp only [wedgeForm_apply, Basis.coord_apply, Basis.repr_self,
    Finsupp.single_apply, Subtype.mk.injEq, Prod.mk.injEq]
  by_cases h : k = i
  · subst k
    simp [ne_of_lt hij, ne_of_lt hkl, ne_of_gt hkl, eq_comm]
  · by_cases he : l = i
    · subst l
      simp [h, ne_of_lt (lt_trans hkl hij), ne_of_gt (lt_trans hkl hij), Ne.symm h]
    · simp [h, he, Ne.symm h, Ne.symm he]

variable [Fintype ι]

/-- The simultaneous scalar exponents in a basis of the fixed domain. -/
def evaluatePairs (b : Basis ι K V) (z : Pairs ι → K) (B : Forms K V) : K :=
  ∑ q, z q * B.val (b q.val.1) (b q.val.2)

omit [FiniteDimensional K V] in
theorem pair_recovery (b : Basis ι K V) (z : Pairs ι → K) (p : Pairs ι)
    (A D : Forms K V)
    (hd : A.val - D.val = wedgeForm (b.coord p.val.1) (b.coord p.val.2)) :
    evaluatePairs b z A - evaluatePairs b z D = z p := by
  unfold evaluatePairs
  rw [← Finset.sum_sub_distrib]
  have h (q : Pairs ι) :
      A.val (b q.val.1) (b q.val.2) - D.val (b q.val.1) (b q.val.2) =
        if q = p then (1 : K) else 0 := by
    change (A.val - D.val) (b q.val.1) (b q.val.2) = _
    rw [hd, pair_wedge]
  simp_rw [← mul_sub, h]
  simp

/-- Evaluation on all nondegenerate forms separates every array of wedge coefficients. -/
theorem evaluatePairs_injective [Finite K] (h2 : (2 : K) ≠ 0) (r : ℕ)
    (dim : finrank K V = 2 * r) (b : Basis ι K V) :
    Function.Injective (evaluatePairs b) := by
  obtain ⟨B⟩ := forms_nonempty r dim
  intro x y he
  funext p
  obtain ⟨A, D, hd⟩ := wedge_difference h2 B (b.coord p.val.1) (b.coord p.val.2)
  rw [← pair_recovery b x p A D hd, ← pair_recovery b y p A D hd, he]

end Evaluation

section Size

/-- The number of independent increasing pairs. -/
theorem pairs_card (ι : Type*) [LinearOrder ι] [Fintype ι] :
    Nat.card (Pairs ι) = (Fintype.card ι).choose 2 := by
  let L := (Finset.univ : Finset (ι × ι)).filter fun x => x.1 < x.2
  let R := (Finset.univ : Finset (ι × ι)).filter fun x => x.2 < x.1
  have he : L.card = R.card := by
    apply Finset.card_bij (fun x _ => x.swap)
    · intro x hx
      simpa [L, R] using hx
    · exact fun x _ y _ h => congrArg Prod.swap h
    · intro x hx
      exact ⟨x.swap, by simpa [L, R] using hx, rfl⟩
  have hd : Disjoint L R := by
    rw [Finset.disjoint_left]
    intro x hx hy
    exact (not_lt_of_ge (Finset.mem_filter.mp hx).2.le) (Finset.mem_filter.mp hy).2
  have hu : (Finset.univ : Finset ι).offDiag = L ∪ R := by
    ext x
    simp only [L, R, Finset.mem_offDiag, Finset.mem_univ, Finset.mem_union,
      Finset.mem_filter, true_and]
    exact ne_iff_lt_or_gt
  rw [Nat.card_eq_fintype_card, Nat.choose_two_right]
  unfold Pairs
  rw [Fintype.card_subtype]
  change L.card = _
  symm
  apply Nat.div_eq_of_eq_mul_right Nat.zero_lt_two
  rw [Nat.mul_sub, Nat.mul_one, ← Finset.card_univ, ← Finset.offDiag_card,
    hu, Finset.card_union_of_disjoint hd, ← he, two_mul]

/-- Abstract lower bound. A finite set N on which a single readout realizes
all simultaneous evaluation vectors has at least q^(2r choose 2) elements.
No group structure or centrality of N is assumed. -/
theorem readout_lower_bound [Finite K] (h2 : (2 : K) ≠ 0) (r : ℕ)
    (dim : finrank K V = 2 * r) {N : Type*} [Finite N]
    (readout : N → Forms K V → K)
    (realizes : ∀ z, ∃ n, readout n = evaluatePairs (finBasis K V) z) :
    Nat.card K ^ (2 * r).choose 2 ≤ Nat.card N := by
  choose lift hl using realizes
  have hi : Function.Injective lift := by
    intro x y h
    apply evaluatePairs_injective h2 r dim (finBasis K V)
    rw [← hl, ← hl, h]
  have hc := Nat.card_le_card_of_injective lift hi
  rw [Nat.card_fun, pairs_card, Fintype.card_fin, dim] at hc
  exact hc

end Size

section Kernel

variable {p : ℕ} [Fact p.Prime] {N M : Type*} [Monoid N] [Monoid M]

/-- Products of chosen elements realize all prime-field linear combinations of
their exponents. The source need not commute, and no logarithm on M is needed. -/
theorem realize_exponents {ι J : Type*} [Fintype ι]
    (phase : ZMod p → M) (hzero : phase 0 = 1)
    (hadd : ∀ a b, phase (a + b) = phase a * phase b)
    (χ : J → N →* M) (a : ι → J → ZMod p)
    (gen : ∀ i, ∃ n, ∀ j, χ j n = phase (a i j)) (z : ι → ZMod p) :
    ∃ n, ∀ j, χ j n = phase (∑ i, z i * a i j) := by
  classical
  have power (i : ι) : ∃ n, ∀ j, χ j n = phase (z i * a i j) := by
    obtain ⟨n, hn⟩ := gen i
    refine ⟨n ^ (z i).val, fun j => ?_⟩
    have hp (k : ℕ) : χ j (n ^ k) = phase ((k : ZMod p) * a i j) := by
      induction k with
      | zero => simp [hzero]
      | succ k ih => rw [pow_succ, map_mul, ih, hn, Nat.cast_succ, add_mul, one_mul, hadd]
    simpa only [ZMod.natCast_zmod_val] using hp (z i).val
  have build (S : Finset ι) : ∃ n, ∀ j, χ j n = phase (∑ i ∈ S, z i * a i j) := by
    induction S using Finset.induction_on with
    | empty => exact ⟨1, fun j => by simp [hzero]⟩
    | @insert i S hi ih =>
      obtain ⟨n, hn⟩ := power i
      obtain ⟨m, hm⟩ := ih
      exact ⟨n * m, fun j => by rw [map_mul, hn, hm, Finset.sum_insert hi, hadd]⟩
  exact build Finset.univ

/-- Lower bound from individual commutator values in the kernel N. Each
nondegenerate form has a character of N. Only the specified values are
required to lie in the phase image. N may be nonabelian. -/
theorem kernel_lower_bound {E : Type*} [AddCommGroup E] [Module (ZMod p) E]
    [FiniteDimensional (ZMod p) E] [Finite N] (h2 : (2 : ZMod p) ≠ 0) (r : ℕ)
    (dim : finrank (ZMod p) E = 2 * r)
    (phase : ZMod p → M) (hi : Function.Injective phase) (hzero : phase 0 = 1)
    (hadd : ∀ a b, phase (a + b) = phase a * phase b)
    (χ : Forms (ZMod p) E → N →* M)
    (gen : ∀ i j : Fin (finrank (ZMod p) E), i < j → ∃ n, ∀ B,
      χ B n = phase (B.val (finBasis (ZMod p) E i) (finBasis (ZMod p) E j))) :
    p ^ (2 * r).choose 2 ≤ Nat.card N := by
  let b := finBasis (ZMod p) E
  let a := fun (t : Pairs (Fin (finrank (ZMod p) E))) (B : Forms (ZMod p) E) =>
    B.val (b t.val.1) (b t.val.2)
  have g (t) : ∃ n, ∀ B, χ B n = phase (a t B) := gen _ _ t.property
  choose lift hl using realize_exponents phase hzero hadd χ a g
  have hinj : Function.Injective lift := by
    intro x y h
    apply evaluatePairs_injective h2 r dim b
    funext B
    apply hi
    exact (hl x B).symm.trans ((congrArg (χ B) h).trans (hl y B))
  have hc := Nat.card_le_card_of_injective lift hinj
  rw [Nat.card_fun, Nat.card_zmod, pairs_card, Fintype.card_fin, dim] at hc
  exact hc

end Kernel

end

end ReductiveReciprocity.PrimePower.Alternating
