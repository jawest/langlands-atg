import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-! The `m = 3` projective kernel test of
`research/reductive-reciprocity/INNER-SPEH-SAME-FIELD.md` (§"What survives on the kernel"),
for sum-zero triples `(a, b, -a-b)` over a field of characteristic zero.

The input is the explicit **entry formula** for the off-diagonal block `H_s(g)`, written as a
`3 × 3` array of `2 × 2` slots:

```
  s₀ c I                 0               0
  (s₀-s₁) z              s₁ c I          0
  (s₀-s₂) w + (s₀-2s₁+s₂) u I   (s₁-s₂) z   s₂ c I
```

with `z = Z₁`, `w = Z₂` (only `w` needs to be trace-free below). It is a hypothesis
(`H = blockFormula s c z w u`); none of its kernel consequences is assumed. We prove:

* for a nonzero pair `(a, b)`, `H = 0` iff `c = 0`, `z = 0`, `(2a+b) w = 0` and `3 b u = 0`,
  the last two obtained by taking trace and trace-free parts of the corner entry;
* the generic kernel `ker c ∩ ker z ∩ ker w ∩ ker u` off `[1:-2]` and `[1:0]`, and the two
  exceptional kernels (dropping `w`, resp. `u`), whose intersection is the generic kernel;
* nonproportional points such as `(1,1)` and `(1,2)` have identical kernels.

Nothing is assumed about independence of the coordinates, Galois realization, or ranks; the
kernels are subsets cut out by the given coordinate functions. -/

namespace ReductiveReciprocity.JLProjectiveKernel

open Matrix

variable {K : Type*} [Field K]

/-- Two-by-two matrices over `K`. -/
abbrev M2 (K : Type*) [Field K] := Matrix (Fin 2) (Fin 2) K

/-- The entry formula of SAME-FIELD for a list `s = (s₀, s₁, s₂)`. -/
def blockFormula (s : Fin 3 → K) (c : K) (z w : M2 K) (u : K) : Fin 3 → Fin 3 → M2 K :=
  ![![(s 0 * c) • 1, 0, 0],
    ![(s 0 - s 1) • z, (s 1 * c) • 1, 0],
    ![(s 0 - s 2) • w + ((s 0 - 2 * s 1 + s 2) * u) • 1, (s 1 - s 2) • z, (s 2 * c) • 1]]

/-- The sum-zero list `(a, b, -a-b)`. -/
def sumZero (a b : K) : Fin 3 → K := ![a, b, -a - b]

theorem smul_one_eq_zero (μ : K) : μ • (1 : M2 K) = 0 ↔ μ = 0 := by
  constructor
  · intro h; simpa using congrFun (congrFun h 0) 0
  · rintro rfl; simp

/-- **Trace and trace-free parts.** For trace-free `w` and `2 ≠ 0`, a scalar matrix plus a
multiple of `w` vanishes only if both parts vanish. -/
theorem tracefree_add_scalar (h2 : (2 : K) ≠ 0) (α μ : K) (w : M2 K) (hw : trace w = 0) :
    α • w + μ • (1 : M2 K) = 0 ↔ α • w = 0 ∧ μ = 0 := by
  constructor
  · intro h
    have ht := congrArg trace h
    rw [trace_add, trace_smul, trace_smul, hw, trace_one, smul_zero, zero_add,
      Fintype.card_fin, trace_zero, smul_eq_mul] at ht
    have hμ : μ = 0 := by
      have : μ * 2 = 0 := by exact_mod_cast ht
      exact (mul_eq_zero.mp this).resolve_right h2
    subst hμ
    simpa using h
  · rintro ⟨h1, rfl⟩; simp [h1]

/-- The corner entry for a sum-zero list. -/
theorem corner_sumZero (a b u : K) (w : M2 K) :
    blockFormula (sumZero a b) 0 0 w u 2 0 = (2 * a + b) • w + (-(3 * b * u)) • (1 : M2 K) := by
  simp only [blockFormula, sumZero]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two,
    Matrix.tail_cons]
  congr 2 <;> ring

/-- **Vanishing criterion.** For a nonzero sum-zero pair, `H_s(g) = 0` iff `c = z = 0`,
`(2a+b) w = 0` and `3 b u = 0`. -/
theorem vanishing_iff [CharZero K] (a b c u : K) (z w : M2 K) (hw : trace w = 0)
    (hab : a ≠ 0 ∨ b ≠ 0) (H : Fin 3 → Fin 3 → M2 K)
    (hH : H = blockFormula (sumZero a b) c z w u) :
    H = 0 ↔ c = 0 ∧ z = 0 ∧ (2 * a + b) • w = 0 ∧ 3 * b * u = 0 := by
  subst hH
  constructor
  · intro h
    have e : ∀ i j, blockFormula (sumZero a b) c z w u i j = 0 := fun i j => by rw [h]; rfl
    have e00 := e 0 0
    have e11 := e 1 1
    have e10 := e 1 0
    have e21 := e 2 1
    simp [blockFormula, sumZero] at e00 e11 e10 e21
    -- `c = 0`
    have hc : c = 0 := by
      rcases hab with ha | hb
      · exact (e00.resolve_left ha)
      · exact (e11.resolve_left hb)
    -- `z = 0`: otherwise the list would be constant, hence zero
    have hz : z = 0 := by
      by_contra hz
      have h1 : a - b = 0 := by
        rcases e10 with h | h
        · exact h
        · exact absurd h hz
      have h2 : b - (-a - b) = 0 := by
        rcases e21 with h | h
        · exact h
        · exact absurd h hz
      have hb : b = 0 := by
        have : (3 : K) * b = 0 := by linear_combination h2 - h1
        exact (mul_eq_zero.mp this).resolve_left (by norm_num)
      have ha : a = 0 := by linear_combination h1 + hb
      rcases hab with h | h <;> contradiction
    subst hc hz
    have e20 := e 2 0
    rw [corner_sumZero, tracefree_add_scalar (by norm_num) _ _ w hw] at e20
    exact ⟨rfl, rfl, e20.1, neg_eq_zero.mp e20.2⟩
  · rintro ⟨rfl, rfl, hw2, hu⟩
    funext i j
    fin_cases i <;> fin_cases j
    all_goals simp [blockFormula, sumZero]
    rw [show (a - (-a - b)) = 2 * a + b by ring, hw2, zero_add,
      show (a - 2 * b + (-a - b)) * u = -(3 * b * u) by ring, hu, neg_zero, zero_smul]

/-- The three cases on the projective line of nonzero pairs are mutually exclusive: `[1:0]`
(`b = 0`), `[1:-2]` (`2a + b = 0`), and the generic case. -/
theorem exceptional_disjoint [CharZero K] (a b : K) (hab : a ≠ 0 ∨ b ≠ 0) :
    ¬ (b = 0 ∧ 2 * a + b = 0) := by
  rintro ⟨hb, h⟩
  subst hb
  have : a = 0 := by
    have : (2 : K) * a = 0 := by simpa using h
    exact (mul_eq_zero.mp this).resolve_left (by norm_num)
  rcases hab with h | h <;> contradiction

/-! ### Kernels inside `N`. -/

section Kernels

variable {N : Type*} (cN uN : N → K) (zN wN : N → M2 K)

/-- The family of off-diagonal blocks satisfies the entry formula pointwise on `N`, with `w`
trace-free. -/
def EntryFormula (a b : K) (Hs : N → Fin 3 → Fin 3 → M2 K) : Prop :=
  (∀ g, Hs g = blockFormula (sumZero a b) (cN g) (zN g) (wN g) (uN g)) ∧
    ∀ g, trace (wN g) = 0

/-- The kernel of `V_s` inside `N`: the points where the off-diagonal block vanishes. -/
def kernel (Hs : N → Fin 3 → Fin 3 → M2 K) : Set N := {g | Hs g = 0}

theorem kernel_eq [CharZero K] (a b : K) (hab : a ≠ 0 ∨ b ≠ 0) (Hs : N → Fin 3 → Fin 3 → M2 K)
    (hH : EntryFormula cN uN zN wN a b Hs) :
    kernel Hs = {g | cN g = 0 ∧ zN g = 0 ∧ (2 * a + b) • wN g = 0 ∧ 3 * b * uN g = 0} := by
  ext g
  exact vanishing_iff a b (cN g) (uN g) (zN g) (wN g) (hH.2 g) hab (Hs g) (hH.1 g)

/-- **Generic kernel** (off `[1:-2]` and `[1:0]`): `ker c ∩ ker z ∩ ker w ∩ ker u`. -/
theorem kernel_generic [CharZero K] (a b : K) (hb : b ≠ 0) (h2 : 2 * a + b ≠ 0)
    (Hs : N → Fin 3 → Fin 3 → M2 K) (hH : EntryFormula cN uN zN wN a b Hs) :
    kernel Hs = {g | cN g = 0 ∧ zN g = 0 ∧ wN g = 0 ∧ uN g = 0} := by
  rw [kernel_eq cN uN zN wN a b (Or.inr hb) Hs hH]
  ext g
  have h3 : (3 : K) ≠ 0 := by norm_num
  simp only [Set.mem_setOf_eq, smul_eq_zero, h2, false_or, mul_eq_zero, hb, or_false, h3]

/-- **Exceptional point `[1:0]`** (`b = 0`): the `u`-equation disappears. -/
theorem kernel_b_zero [CharZero K] (a : K) (ha : a ≠ 0) (Hs : N → Fin 3 → Fin 3 → M2 K)
    (hH : EntryFormula cN uN zN wN a 0 Hs) :
    kernel Hs = {g | cN g = 0 ∧ zN g = 0 ∧ wN g = 0} := by
  rw [kernel_eq cN uN zN wN a 0 (Or.inl ha) Hs hH]
  ext g
  have h2 : (2 : K) * a + 0 ≠ 0 := by simpa using ha
  simp only [Set.mem_setOf_eq, smul_eq_zero, h2, false_or, mul_zero, zero_mul, and_true]

/-- **Exceptional point `[1:-2]`** (`b = -2a`): the `w`-equation disappears. -/
theorem kernel_minus_two [CharZero K] (a : K) (ha : a ≠ 0) (Hs : N → Fin 3 → Fin 3 → M2 K)
    (hH : EntryFormula cN uN zN wN a (-2 * a) Hs) :
    kernel Hs = {g | cN g = 0 ∧ zN g = 0 ∧ uN g = 0} := by
  rw [kernel_eq cN uN zN wN a (-2 * a) (Or.inl ha) Hs hH]
  ext g
  have h2 : (2 : K) * a + -2 * a = 0 := by ring
  have hb : (3 : K) * (-2 * a) ≠ 0 := by
    simp [ha]
  simp only [Set.mem_setOf_eq, h2, zero_smul, true_and, mul_eq_zero, hb, false_or]

/-- The two exceptional kernels intersect in the generic kernel (set level; no statement
about the resulting fields being different). -/
theorem exceptional_inter [CharZero K] (a a' b : K) (ha : a' ≠ 0) (ha' : a ≠ 0) (hb : b ≠ 0)
    (h2 : 2 * a + b ≠ 0) (Hs H0 H2 : N → Fin 3 → Fin 3 → M2 K)
    (hH : EntryFormula cN uN zN wN a b Hs) (h0 : EntryFormula cN uN zN wN a' 0 H0)
    (hm : EntryFormula cN uN zN wN a (-2 * a) H2) :
    kernel Hs = kernel H0 ∩ kernel H2 := by
  rw [kernel_generic cN uN zN wN a b hb h2 Hs hH, kernel_b_zero cN uN zN wN a' ha H0 h0,
    kernel_minus_two cN uN zN wN a ha' H2 hm]
  ext g
  simp only [Set.mem_setOf_eq, Set.mem_inter_iff]
  tauto

/-- Any two generic points have the same kernel, whether or not they are proportional. -/
theorem generic_same_kernel [CharZero K] (a b a' b' : K) (hb : b ≠ 0) (h2 : 2 * a + b ≠ 0)
    (hb' : b' ≠ 0) (h2' : 2 * a' + b' ≠ 0) (Hs Hs' : N → Fin 3 → Fin 3 → M2 K)
    (hH : EntryFormula cN uN zN wN a b Hs) (hH' : EntryFormula cN uN zN wN a' b' Hs') :
    kernel Hs = kernel Hs' := by
  rw [kernel_generic cN uN zN wN a b hb h2 Hs hH, kernel_generic cN uN zN wN a' b' hb' h2' Hs' hH']

/-- The points `[1:1]` and `[1:2]` are not proportional but have the same kernel. -/
theorem one_one_one_two [CharZero K] (Hs Hs' : N → Fin 3 → Fin 3 → M2 K)
    (hH : EntryFormula cN uN zN wN 1 1 Hs) (hH' : EntryFormula cN uN zN wN 1 2 Hs') :
    kernel Hs = kernel Hs' ∧ ¬ ∃ t : K, sumZero (1 : K) 2 = t • sumZero 1 1 := by
  refine ⟨generic_same_kernel cN uN zN wN 1 1 1 2 one_ne_zero (by norm_num) two_ne_zero
    (by norm_num) Hs Hs' hH hH', ?_⟩
  rintro ⟨t, ht⟩
  have h0 := congrFun ht 0
  have h1 := congrFun ht 1
  simp [sumZero] at h0 h1
  rw [← h0] at h1
  norm_num at h1

end Kernels

end ReductiveReciprocity.JLProjectiveKernel
