import ReductiveReciprocity.JLJordan

/-! # The noncommuting sparse model of `jl-monodromy.tex`, Example `sparse` (§8)

On `P² = (Fin k → K)²` (basis `p₀, …, p_(k-1)` in each copy) let `A` be the
unit shift and let `B p₀ = c p₂`, `B pᵢ = 0` for `i > 0`. Put
`N(v,w) = (Av + w, Bv + Aw)`. The paper's choice is `c = -k/(k-2)`.

We reuse the coefficient model, the grading `IsHomog` and the string lemma
of `JLJordan`. As there, `(pᵢ,0)` has degree `i+1` and `(0,pᵢ)` degree `i`,
and `N` raises degree by one.

* **Power formula.** `N^(j+2)(0,p₀) = ((2 + j(1+c)) p_(j+1), (1+c) p_(j+2))`
  and `N^(j+1)(p₀,0) = ((1 + jc) p_(j+1), c p_(j+2))`. Thus
  `N^k(0,p₀) = (k + (k-2)c) (p_(k-1), 0)`. This is the paper's path count:
  `k` paths of weight one and `k-2` of weight `c`. Every other basis vector
  has degree `≥ 1` and is sent to degree `> k`, where everything vanishes.
  So `N^k = 0 ↔ k + (k-2)c = 0`.
* **Kernel.** For `c ≠ 1` and `k ≥ 3`, `ker N` equals the kernel of the §4
  operator `jlN K k 0`, namely `{(v, -Av) : A²v = 0}`. It has dimension two.
* **Chains.** If moreover `1 + c ≠ 0` and `1 + (k-2)c ≠ 0`, the two
  homogeneous strings from `(0,p₀)` and `(p₀,0)` have length `k` and form a
  basis.
* **Noncommutation.** For `k ≥ 4` and `c ≠ 0`, `AB ≠ BA`, and `x` does not
  commute with `N`. For `k = 3`, `B = c A²`, so `N` is the §4 operator
  `jlN K 3 c`. Then `AB = BA = 0`, and the paper's `c = -3` is the §4 value
  `z = -3`. -/

namespace ReductiveReciprocity.JLSparse

open ReductiveReciprocity.JLJordan

variable (K : Type*) [Field K] (k : ℕ)

/-! ### The operators -/

/-- The coefficient of `p₀`. -/
def coeffZero : (Fin k → K) →ₗ[K] K :=
  if h : 0 < k then LinearMap.proj ⟨0, h⟩ else 0

/-- `B p₀ = c p₂` and `B pᵢ = 0` for `i > 0`. -/
def sparseB (c : K) : Module.End K (Fin k → K) :=
  c • (coeffZero K k).smulRight (mono K k 2)

/-- `N = [[A, I], [B, A]]`, i.e. `N(v,w) = (Av + w, Bv + Aw)`. -/
def sparseN (c : K) : Module.End K (JLSpace K k) :=
  xMul K k + (LinearMap.snd K _ _).prod ((sparseB K k c).comp (LinearMap.fst K _ _))

/-- The weighted path count `k + (k-2)c` from the bottom to the top degree. -/
def pathCount (c : K) : K := (k : K) + ((k : K) - 2) * c

/-- The paper's coefficient `-k/(k-2)`. -/
def paperCoeff : K := -(k : K) / ((k : K) - 2)

variable {K k}

theorem coeffZero_apply (hk : 0 < k) (p : Fin k → K) : coeffZero K k p = p ⟨0, hk⟩ := by
  simp [coeffZero, hk]

theorem sparseB_apply (hk : 0 < k) (c : K) (p : Fin k → K) :
    sparseB K k c p = (c * p ⟨0, hk⟩) • mono K k 2 := by
  simp [sparseB, coeffZero_apply hk, smul_smul]

theorem sparseB_mono_zero (hk : 0 < k) (c : K) : sparseB K k c (mono K k 0) = c • mono K k 2 := by
  rw [sparseB_apply hk]
  simp [mono]

theorem sparseB_mono_of_ne (hk : 0 < k) (c : K) {m : ℕ} (hm : m ≠ 0) :
    sparseB K k c (mono K k m) = 0 := by
  rw [sparseB_apply hk]
  simp [mono, Ne.symm hm]

/-- `BA = 0`: the shift has no `p₀` coefficient. -/
theorem sparseB_shift (c : K) (p : Fin k → K) : sparseB K k c (shift K k p) = 0 := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · exact Subsingleton.elim _ _
  · rw [sparseB_apply hk, shift_apply, dif_pos rfl, mul_zero, zero_smul]

theorem sparseN_apply (c : K) (v : JLSpace K k) :
    sparseN K k c v = (shift K k v.1 + v.2, sparseB K k c v.1 + shift K k v.2) :=
  Prod.ext rfl (add_comm _ _)

/-! ### The grading -/

/-- `N` raises degree by one. -/
theorem isHomog_sparseN_apply {d : ℕ} {v : JLSpace K k} (h : IsHomog d v) (c : K) :
    IsHomog (d + 1) (sparseN K k c v) := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · exact ⟨fun i => i.elim0, fun i => i.elim0⟩
  rw [sparseN_apply]
  constructor
  · intro i hi
    simp only [Pi.add_apply] at hi
    by_cases h2 : v.2 i = 0
    · rw [h2, add_zero, shift_apply] at hi
      split_ifs at hi with h0
      · exact absurd rfl hi
      · have := h.1 _ hi
        simp only at this
        omega
    · have := h.2 i h2
      omega
  · intro i hi
    simp only [Pi.add_apply] at hi
    by_cases h2 : (shift K k v.2) i = 0
    · rw [h2, add_zero, sparseB_apply hk, Pi.smul_apply, smul_eq_mul] at hi
      have h0 := h.1 _ (right_ne_zero_of_mul (left_ne_zero_of_mul hi))
      have hm := right_ne_zero_of_mul hi
      simp only [mono, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, not_not] at hm
      simp only at h0
      omega
    · rw [shift_apply] at h2
      split_ifs at h2 with h0
      · exact absurd rfl h2
      · have := h.2 _ h2
        simp only at this
        omega

theorem isHomog_sparseN_pow {d : ℕ} {v : JLSpace K k} (h : IsHomog d v) (c : K) (j : ℕ) :
    IsHomog (d + j) ((sparseN K k c ^ j) v) := by
  induction j with
  | zero => simpa using h
  | succ j ih =>
    rw [pow_succ', Module.End.mul_apply, ← add_assoc]
    exact isHomog_sparseN_apply ih c

/-- Nothing nonzero lives above the top degree `k`. -/
theorem isHomog_eq_zero {d : ℕ} {v : JLSpace K k} (h : IsHomog d v) (hd : k < d) : v = 0 := by
  refine Prod.ext (funext fun i => ?_) (funext fun i => ?_)
  · by_contra hne
    have := h.1 i hne
    have := i.isLt
    omega
  · by_contra hne
    have := h.2 i hne
    have := i.isLt
    omega

theorem isHomog_mono_fst (m : ℕ) : IsHomog (m + 1) ((mono K k m, 0) : JLSpace K k) := by
  constructor <;> intro i hi
  · have : (i : ℕ) = m := by
      by_contra h'
      simp [mono, h'] at hi
    omega
  · exact absurd rfl hi

theorem isHomog_mono_snd (m : ℕ) : IsHomog m ((0, mono K k m) : JLSpace K k) := by
  constructor <;> intro i hi
  · exact absurd rfl hi
  · by_contra h'
    simp [mono, h'] at hi

theorem single_eq_mono (i : Fin k) : (Pi.single i 1 : Fin k → K) = mono K k i := by
  ext j
  simp only [Pi.single_apply, mono, Fin.ext_iff]

/-! ### Power formulas -/

/-- The bottom string: `N^(j+2)(0,p₀) = ((2 + j(1+c)) p_(j+1), (1+c) p_(j+2))`. -/
theorem sparseN_pow_bottom (hk : 0 < k) (c : K) (j : ℕ) :
    (sparseN K k c ^ (j + 2)) (0, mono K k 0) =
      ((2 + (j : K) * (1 + c)) • mono K k (j + 1), (1 + c) • mono K k (j + 2)) := by
  induction j with
  | zero =>
    rw [pow_two, Module.End.mul_apply, sparseN_apply, sparseN_apply]
    simp only [map_zero, zero_add, shift_mono, map_add, sparseB_mono_zero hk,
      sparseB_mono_of_ne hk c one_ne_zero, Nat.cast_zero, zero_mul, add_zero]
    refine Prod.ext ?_ ?_
    · simp only
      rw [two_smul]
    · simp only
      rw [add_smul, one_smul, add_comm]
  | succ j ih =>
    rw [pow_succ', Module.End.mul_apply, ih, sparseN_apply]
    simp only [map_smul, shift_mono, sparseB_mono_of_ne hk c (Nat.succ_ne_zero j), smul_zero,
      zero_add]
    refine Prod.ext ?_ rfl
    simp only
    rw [show j + 1 + 1 = j + 2 from rfl, ← add_smul]
    congr 1
    push_cast
    ring

/-- The string from `(p₀,0)`: `N^(j+1)(p₀,0) = ((1 + jc) p_(j+1), c p_(j+2))`. -/
theorem sparseN_pow_second (hk : 0 < k) (c : K) (j : ℕ) :
    (sparseN K k c ^ (j + 1)) (mono K k 0, 0) =
      ((1 + (j : K) * c) • mono K k (j + 1), c • mono K k (j + 2)) := by
  induction j with
  | zero =>
    rw [pow_one, sparseN_apply]
    simp [shift_mono, sparseB_mono_zero hk]
  | succ j ih =>
    rw [pow_succ', Module.End.mul_apply, ih, sparseN_apply]
    simp only [map_smul, shift_mono, sparseB_mono_of_ne hk c (Nat.succ_ne_zero j), smul_zero,
      zero_add]
    refine Prod.ext ?_ rfl
    simp only
    rw [show j + 1 + 1 = j + 2 from rfl, ← add_smul]
    congr 1
    push_cast
    ring

/-- `N^k(0,p₀) = (k + (k-2)c) (p_(k-1), 0)`. -/
theorem sparseN_pow_self_bottom (hk : 2 ≤ k) (c : K) :
    (sparseN K k c ^ k) (0, mono K k 0) = (pathCount K k c • mono K k (k - 1), 0) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
  rw [sparseN_pow_bottom (by omega), mono_eq_zero le_rfl, smul_zero,
    show j + 2 - 1 = j + 1 by omega]
  congr 2
  simp only [pathCount]
  push_cast
  ring

/-- **Nilpotency criterion.** For `k ≥ 2`, `N^k = 0` iff the path count
`k + (k-2)c` vanishes. -/
theorem sparseN_pow_self_eq_zero_iff (hk : 2 ≤ k) (c : K) :
    sparseN K k c ^ k = 0 ↔ pathCount K k c = 0 := by
  constructor
  · intro h
    have := congrArg Prod.fst (sparseN_pow_self_bottom hk c)
    rw [h] at this
    exact (smul_eq_zero.1 this.symm).resolve_right (mono_ne_zero (by omega))
  · intro h
    apply Basis.ext ((Pi.basisFun K (Fin k)).prod (Pi.basisFun K (Fin k)))
    rintro (i | i)
    · simp only [Basis.prod_apply, Sum.elim_inl, Function.comp_apply, Pi.basisFun_apply,
        LinearMap.inl_apply, single_eq_mono, LinearMap.zero_apply]
      exact isHomog_eq_zero (isHomog_sparseN_pow (isHomog_mono_fst _) c k) (by omega)
    · simp only [Basis.prod_apply, Sum.elim_inr, Function.comp_apply, Pi.basisFun_apply,
        LinearMap.inr_apply, single_eq_mono, LinearMap.zero_apply]
      by_cases hi : (i : ℕ) = 0
      · rw [hi, sparseN_pow_self_bottom hk, h, zero_smul]
        rfl
      · exact isHomog_eq_zero (isHomog_sparseN_pow (isHomog_mono_snd _) c k) (by omega)

/-! ### The kernel -/

theorem mem_ker_sparseN (c : K) (v : JLSpace K k) :
    v ∈ LinearMap.ker (sparseN K k c) ↔
      v.2 = -shift K k v.1 ∧ sparseB K k c v.1 = (shift K k ^ 2) v.1 := by
  rw [LinearMap.mem_ker, sparseN_apply, Prod.mk_eq_zero]
  constructor
  · rintro ⟨h1, h2⟩
    have hq : v.2 = -shift K k v.1 := eq_neg_of_add_eq_zero_right h1
    refine ⟨hq, ?_⟩
    rw [hq, map_neg, ← sq_apply'] at h2
    exact sub_eq_zero.1 (by rw [sub_eq_add_neg]; exact h2)
  · rintro ⟨hq, h⟩
    refine ⟨by rw [hq]; abel, ?_⟩
    rw [hq, map_neg, ← sq_apply', h]
    abel

/-- `(B - A²)v = 0 ↔ A²v = 0` once `c ≠ 1`: the `p₂` coefficient of
`(B - A²)v` is `(c - 1)v₀`. -/
theorem sparseB_eq_sq_iff (hk : 3 ≤ k) {c : K} (hc : c ≠ 1) (p : Fin k → K) :
    sparseB K k c p = (shift K k ^ 2) p ↔ (shift K k ^ 2) p = 0 := by
  have h2 : ∀ q : Fin k → K, (shift K k ^ 2) q ⟨2, by omega⟩ = q ⟨0, by omega⟩ := by
    intro q
    rw [shift_pow_apply, dif_pos (by simp)]
    rfl
  constructor
  · intro h
    have e := congrFun h ⟨2, by omega⟩
    rw [h2, sparseB_apply (by omega)] at e
    simp only [Pi.smul_apply, mono, if_pos, smul_eq_mul, mul_one] at e
    have p0 : p ⟨0, by omega⟩ = 0 := by
      have : (c - 1) * p ⟨0, by omega⟩ = 0 := by linear_combination e
      exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hc)
    rw [← h, sparseB_apply (by omega), p0, mul_zero, zero_smul]
  · intro h
    have p0 : p ⟨0, by omega⟩ = 0 := by simpa [h] using (h2 p).symm
    rw [h, sparseB_apply (by omega), p0, mul_zero, zero_smul]

/-- For `c ≠ 1` the sparse kernel is the §4 kernel `{(v, -Av) : A²v = 0}`. -/
theorem ker_sparseN_eq_ker_jlN (hk : 3 ≤ k) {c : K} (hc : c ≠ 1) :
    LinearMap.ker (sparseN K k c) = LinearMap.ker (jlN K k 0) := by
  ext v
  rw [mem_ker_sparseN, mem_ker_jlN_of_ne_one zero_ne_one, sparseB_eq_sq_iff hk hc]

theorem ker_sparseN_eq_span (hk : 3 ≤ k) {c : K} (hc : c ≠ 1) :
    LinearMap.ker (sparseN K k c) =
      Submodule.span K (Set.range ![kerVec₀ K k, kerVec₁ K k]) := by
  rw [ker_sparseN_eq_ker_jlN hk hc, ker_jlN_eq_span zero_ne_one (by omega)]

/-- **Kernel dimension.** -/
theorem finrank_ker_sparseN (hk : 3 ≤ k) {c : K} (hc : c ≠ 1) :
    Module.finrank K (LinearMap.ker (sparseN K k c)) = 2 := by
  rw [ker_sparseN_eq_ker_jlN hk hc, finrank_ker_jlN zero_ne_one (by omega)]

/-! ### Two homogeneous chains of length `k` -/

variable (K k)

/-- `(i, j) ↦ N^j (startVec i)`, with `startVec 0 = (0,p₀)` and `startVec 1 = (p₀,0)`. -/
def sparseString (c : K) (p : Fin 2 × Fin k) : JLSpace K k :=
  (sparseN K k c ^ (p.2 : ℕ)) (startVec K k p.1)

variable {K k}

theorem isHomog_sparseString (c : K) (p : Fin 2 × Fin k) :
    IsHomog ((p.1 : ℕ) + p.2) (sparseString K k c p) :=
  isHomog_sparseN_pow (isHomog_startVec p.1) c p.2

/-- **Chains.** If `k ≥ 3`, `k + (k-2)c = 0`, `1 + c ≠ 0` and
`1 + (k-2)c ≠ 0`, then the `2k` vectors `N^j(0,p₀)`, `N^j(p₀,0)` (`j < k`)
form a basis. Both strings have length exactly `k`, and `N^j(startVec i)`
is homogeneous of degree `i + j`. -/
theorem sparse_chains (hk : 3 ≤ k) {c : K} (hP : pathCount K k c = 0) (h1 : 1 + c ≠ 0)
    (h2 : 1 + ((k : K) - 2) * c ≠ 0) :
    LinearIndependent K (sparseString K k c) ∧
      Submodule.span K (Set.range (sparseString K k c)) = ⊤ ∧
      (∀ i, (sparseN K k c ^ k) (startVec K k i) = 0) ∧
      (∀ i, (sparseN K k c ^ (k - 1)) (startVec K k i) ≠ 0) ∧
      ∀ p : Fin 2 × Fin k, IsHomog ((p.1 : ℕ) + p.2) (sparseString K k c p) := by
  have hN : sparseN K k c ^ k = 0 := (sparseN_pow_self_eq_zero_iff (by omega) c).2 hP
  obtain ⟨n, rfl⟩ : ∃ n, k = n + 3 := ⟨k - 3, by omega⟩
  have t0 : (sparseN K (n + 3) c ^ (n + 3 - 1)) (startVec K (n + 3) 0) =
      ((2 + (n : K) * (1 + c)) • mono K (n + 3) (n + 1), (1 + c) • mono K (n + 3) (n + 2)) := by
    rw [show n + 3 - 1 = n + 2 by omega]
    exact sparseN_pow_bottom (by omega) c n
  have t1 : (sparseN K (n + 3) c ^ (n + 3 - 1)) (startVec K (n + 3) 1) =
      ((1 + ((n + 3 : ℕ) - 2 : K) * c) • mono K (n + 3) (n + 2), 0) := by
    rw [show n + 3 - 1 = n + 1 + 1 by omega]
    change (sparseN K (n + 3) c ^ (n + 1 + 1)) (mono K (n + 3) 0, 0) = _
    rw [sparseN_pow_second (by omega), mono_eq_zero (m := n + 1 + 2) (by omega), smul_zero]
    congr 2
    push_cast
    ring
  have hm : mono K (n + 3) (n + 2) ≠ 0 := mono_ne_zero (by omega)
  have htop : LinearIndependent K fun i =>
      (sparseN K (n + 3) c ^ (n + 3 - 1)) (startVec K (n + 3) i) := by
    rw [Fintype.linearIndependent_iff]
    intro g hg
    rw [Fin.sum_univ_two, t0, t1] at hg
    have e2 := congrArg Prod.snd hg
    simp only [Prod.smul_snd, Prod.snd_add, smul_zero, add_zero, Prod.snd_zero, smul_smul] at e2
    have g0 : g 0 = 0 :=
      (mul_eq_zero.1 ((smul_eq_zero.1 e2).resolve_right hm)).resolve_right h1
    have e1 := congrArg Prod.fst hg
    simp only [Prod.smul_fst, Prod.fst_add, g0, zero_smul, zero_add, Prod.fst_zero,
      smul_smul] at e1
    have g1 : g 1 = 0 :=
      (mul_eq_zero.1 ((smul_eq_zero.1 e1).resolve_right hm)).resolve_right h2
    intro i
    fin_cases i
    · exact g0
    · exact g1
  have hli : LinearIndependent K (sparseString K (n + 3) c) :=
    linearIndependent_strings _ (n + 3) _ (fun i => by rw [hN]; rfl) htop
  refine ⟨hli, ?_, fun i => by rw [hN]; rfl, fun i => htop.ne_zero i, isHomog_sparseString c⟩
  haveI : Nonempty (Fin 2 × Fin (n + 3)) := ⟨(0, 0)⟩
  apply hli.span_eq_top_of_card_eq_finrank
  rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_fin, Module.finrank_prod,
    Module.finrank_fin_fun]
  ring

/-! ### The paper's coefficient `c = -k/(k-2)` -/

theorem paperCoeff_props [CharZero K] (hk : 3 ≤ k) :
    pathCount K k (paperCoeff K k) = 0 ∧ paperCoeff K k ≠ 1 ∧ 1 + paperCoeff K k ≠ 0 ∧
      1 + ((k : K) - 2) * paperCoeff K k ≠ 0 := by
  have hd : (k : K) - 2 ≠ 0 := by
    intro h
    have : (k : K) = 2 := by linear_combination h
    norm_cast at this
    omega
  have hcd : paperCoeff K k * ((k : K) - 2) = -k := div_mul_cancel₀ _ hd
  have hk1 : (k : K) ≠ 1 := by
    norm_cast
    omega
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [pathCount]
    linear_combination hcd
  · intro h
    rw [h, one_mul] at hcd
    exact hk1 (by linear_combination hcd / 2)
  · intro h
    have : paperCoeff K k = -1 := by linear_combination h
    rw [this] at hcd
    exact two_ne_zero (α := K) (by linear_combination hcd)
  · intro h
    exact hk1 (by linear_combination -h + hcd)

/-- **Example `sparse`.** Let `K` have characteristic zero, `k ≥ 3` and
`c = -k/(k-2)`. Then `N(v,w) = (Av + w, Bv + Aw)` satisfies:
* `N^k = 0`;
* `ker N = {(v, -Av) : A²v = 0}` is spanned by `(p_(k-2), -p_(k-1))` and
  `(p_(k-1), 0)`, so `dim ker N = 2`;
* the strings `N^j(0,p₀)`, `N^j(p₀,0)` (`j < k`) form a basis, i.e. two
  chains of length exactly `k`, homogeneous of degrees `j` and `j + 1`. -/
theorem sparse_example [CharZero K] (hk : 3 ≤ k) :
    sparseN K k (paperCoeff K k) ^ k = 0 ∧
      (∀ v, v ∈ LinearMap.ker (sparseN K k (paperCoeff K k)) ↔
        v.2 = -shift K k v.1 ∧ (shift K k ^ 2) v.1 = 0) ∧
      LinearMap.ker (sparseN K k (paperCoeff K k)) =
        Submodule.span K (Set.range ![kerVec₀ K k, kerVec₁ K k]) ∧
      Module.finrank K (LinearMap.ker (sparseN K k (paperCoeff K k))) = 2 ∧
      (∃ b : Basis (Fin 2 × Fin k) K (JLSpace K k), ⇑b = sparseString K k (paperCoeff K k)) ∧
      (∀ i, (sparseN K k (paperCoeff K k) ^ k) (startVec K k i) = 0 ∧
        (sparseN K k (paperCoeff K k) ^ (k - 1)) (startVec K k i) ≠ 0) ∧
      ∀ p : Fin 2 × Fin k,
        IsHomog ((p.1 : ℕ) + p.2) (sparseString K k (paperCoeff K k) p) := by
  obtain ⟨hP, hc1, h1, h2⟩ := paperCoeff_props (K := K) hk
  obtain ⟨hli, hspan, hk0, hk1, hdeg⟩ := sparse_chains hk hP h1 h2
  refine ⟨(sparseN_pow_self_eq_zero_iff (by omega) _).2 hP, fun v => ?_,
    ker_sparseN_eq_span hk hc1, finrank_ker_sparseN hk hc1,
    ⟨Basis.mk hli hspan.ge, Basis.coe_mk _ _⟩, fun i => ⟨hk0 i, hk1 i⟩, hdeg⟩
  rw [ker_sparseN_eq_ker_jlN hk hc1, mem_ker_jlN_of_ne_one zero_ne_one]

/-! ### Noncommutation for `k ≥ 4`; the case `k = 3` -/

/-- For `k ≥ 4` and `c ≠ 0`, `AB ≠ BA`: `ABp₀ = c p₃` while `BA = 0`. -/
theorem shift_mul_sparseB_ne (hk : 4 ≤ k) {c : K} (hc : c ≠ 0) :
    shift K k * sparseB K k c ≠ sparseB K k c * shift K k := by
  intro h
  have := congrArg (fun f : Module.End K (Fin k → K) => f (mono K k 0)) h
  simp only [Module.End.mul_apply, sparseB_mono_zero (by omega : 0 < k), map_smul, shift_mono,
    zero_add, sparseB_mono_of_ne (by omega : 0 < k) c one_ne_zero] at this
  exact mono_ne_zero (K := K) (k := k) (m := 2 + 1) (by omega)
    ((smul_eq_zero.1 this).resolve_left hc)

/-- For `k ≥ 4` and `c ≠ 0`, the variable `x` does not commute with `N`. -/
theorem not_commute_xMul_sparseN (hk : 4 ≤ k) {c : K} (hc : c ≠ 0) :
    ¬Commute (xMul K k) (sparseN K k c) := by
  intro h
  have := congrArg (fun f : Module.End K (JLSpace K k) => (f (mono K k 0, 0)).2) h.eq
  simp only [Module.End.mul_apply, sparseN_apply, xMul_apply, map_zero, add_zero,
    shift_mono, sparseB_mono_zero (by omega : 0 < k),
    sparseB_mono_of_ne (by omega : 0 < k) c one_ne_zero, map_smul, zero_add] at this
  exact mono_ne_zero (K := K) (k := k) (m := 2 + 1) (by omega)
    ((smul_eq_zero.1 this).resolve_left hc)

/-- For `k = 3`, `B = c A²`. -/
theorem sparseB_three (c : K) : sparseB K 3 c = c • shift K 3 ^ 2 := by
  refine LinearMap.ext fun p => funext fun i => ?_
  rw [sparseB_apply (by norm_num), LinearMap.smul_apply, Pi.smul_apply, Pi.smul_apply,
    shift_pow_apply]
  fin_cases i <;> simp [mono]

/-- For `k = 3` the sparse model is the §4 operator `jlN K 3 c`. -/
theorem sparseN_three (c : K) : sparseN K 3 c = jlN K 3 c := by
  refine LinearMap.ext fun v => ?_
  rw [sparseN_apply, jlN_apply, sparseB_three, LinearMap.smul_apply]

/-- For `k = 3`, `AB = BA = 0`, and `x` commutes with `N`. -/
theorem sparse_three_commute (c : K) :
    shift K 3 * sparseB K 3 c = 0 ∧ sparseB K 3 c * shift K 3 = 0 ∧
      Commute (xMul K 3) (sparseN K 3 c) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [sparseB_three, mul_smul_comm, ← pow_succ', shift_pow_self, smul_zero]
  · exact LinearMap.ext fun p => sparseB_shift c p
  · rw [sparseN_three, jlN]
    exact (Commute.refl _).add_right (xMul_commute_mMat c)

/-- For `k = 3` the paper's coefficient is `-3`, the §4 value `z = -3`. -/
theorem paperCoeff_three [CharZero K] : paperCoeff K 3 = -3 := by
  norm_num [paperCoeff]

end ReductiveReciprocity.JLSparse
