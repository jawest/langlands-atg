import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # The graded Jordan lemma of `jl-monodromy.tex`, §4

On `P_k² = (K[x]/(x^k))²` let `N(p,q) = (xp + q, z x² p + x q)`, i.e.
`N = xI + M` with `M = [[0,1],[z x²,0]]`. We use the truncated coefficient
model: `Fin k → K` holds the coefficients of `1, x, …, x^(k-1)`, and `x` acts
by the shift `shift`.

The paper uses a binomial expansion. We use a recurrence instead. Since
`xI` and `M` commute and `M² = z x² I`,
`N^(n+1) = jlA z n • x^(n+1) + jlB z n • x^n M`. The coefficients satisfy
`jlA ± u jlB = (1 ± u)^(n+1)` when `z = u²`. Hence
`N^k = jlB z (k-1) • x^(k-1) M`, and `N^k = 0` exactly when
`jlB z (k-1) = 0`. For `k = 3` this says `3 + z = 0`. When
`u = (ζ-1)/(ζ+1)` with `ζ^k = 1` and `ζ ≠ ±1`, the root identity
`1 + u = ζ (1 - u)` gives this vanishing.

For `z ≠ 1`, `ker N = {(p, -xp) : x²p = 0}`. It is spanned by
`(x^(k-2), -x^(k-1))` and `(x^(k-1), 0)`, so it has dimension two. The
vectors `N^j e₁` and `N^j e₀` (`0 ≤ j < k`) form a basis. Here `x^i e₀` has
degree `i+1` and `x^i e₁` has degree `i`. `N` raises degree by one, so these
are two strings of length `k` starting in degrees `0` and `1`. -/

namespace ReductiveReciprocity.JLJordan

variable (K : Type*) [Field K] (k : ℕ)

/-! ### The truncated polynomial ring in coefficients -/

/-- The coefficient vector of `x^m` in `K[x]/(x^k)`; it is zero once `m ≥ k`. -/
def mono (m : ℕ) : Fin k → K := fun i => if (i : ℕ) = m then 1 else 0

/-- Multiplication by `x` on `K[x]/(x^k)`, in coefficients. -/
def shift : Module.End K (Fin k → K) where
  toFun p i := if h : (i : ℕ) = 0 then 0 else p ⟨i - 1, by have := i.isLt; omega⟩
  map_add' p q := by
    ext i
    by_cases h : (i : ℕ) = 0 <;> simp [h]
  map_smul' c p := by
    ext i
    by_cases h : (i : ℕ) = 0 <;> simp [h]

variable {K k}

theorem shift_apply (p : Fin k → K) (i : Fin k) :
    shift K k p i =
      if h : (i : ℕ) = 0 then 0 else p ⟨i - 1, by have := i.isLt; omega⟩ :=
  rfl

theorem sq_apply' {V : Type*} [AddCommGroup V] [Module K V] (f : Module.End K V) (v : V) :
    (f ^ 2) v = f (f v) := by
  rw [pow_two, Module.End.mul_apply]

theorem shift_pow_apply (j : ℕ) (p : Fin k → K) (i : Fin k) :
    (shift K k ^ j) p i =
      if h : j ≤ (i : ℕ) then p ⟨i - j, by have := i.isLt; omega⟩ else 0 := by
  induction j generalizing i with
  | zero => simp
  | succ j ih =>
    rw [pow_succ', Module.End.mul_apply, shift_apply]
    by_cases h0 : (i : ℕ) = 0
    · rw [dif_pos h0, dif_neg (by omega)]
    · rw [dif_neg h0, ih]
      by_cases hj : j ≤ (i : ℕ) - 1
      · rw [dif_pos hj, dif_pos (by omega)]
        congr 1
        ext
        simp only
        omega
      · rw [dif_neg hj, dif_neg (by omega)]

theorem shift_mono (m : ℕ) : shift K k (mono K k m) = mono K k (m + 1) := by
  ext i
  simp only [shift_apply, mono]
  split_ifs <;> first | rfl | (exfalso; omega)

theorem shift_pow_mono (j m : ℕ) : (shift K k ^ j) (mono K k m) = mono K k (m + j) := by
  induction j with
  | zero => simp
  | succ j ih => rw [pow_succ', Module.End.mul_apply, ih, shift_mono, add_assoc]

theorem mono_eq_zero {m : ℕ} (hm : k ≤ m) : mono K k m = 0 := by
  ext i
  have := i.isLt
  simp only [mono, Pi.zero_apply]
  rw [if_neg (by omega)]

theorem mono_ne_zero {m : ℕ} (hm : m < k) : mono K k m ≠ 0 := by
  intro h
  have := congrFun h ⟨m, hm⟩
  simp [mono] at this

/-- `x^k = 0` in `K[x]/(x^k)`. -/
theorem shift_pow_self : shift K k ^ k = 0 := by
  refine LinearMap.ext fun p => funext fun i => ?_
  rw [shift_pow_apply, dif_neg (by have := i.isLt; omega)]
  rfl

theorem shift_sq_eq_zero_iff (p : Fin k → K) :
    (shift K k ^ 2) p = 0 ↔ ∀ i : Fin k, (i : ℕ) + 2 < k → p i = 0 := by
  constructor
  · intro h i hi
    have := congrFun h ⟨i + 2, hi⟩
    rw [shift_pow_apply, dif_pos (by simp)] at this
    simpa using this
  · intro h
    ext j
    rw [shift_pow_apply]
    split_ifs with hj
    · exact h _ (by simp only; have := j.isLt; omega)
    · rfl

/-! ### The local matrix `N = xI + M` -/

variable (K k)

/-- `P_k² = (K[x]/(x^k))²`, with first coordinate on `e₀` and second on `e₁`. -/
abbrev JLSpace := (Fin k → K) × (Fin k → K)

/-- Scalar multiplication by `x` on `P_k²`. -/
def xMul : Module.End K (JLSpace K k) := (shift K k).prodMap (shift K k)

/-- `M = [[0,1],[z x²,0]]`, i.e. `M(p,q) = (q, z x² p)`. -/
def mMat (z : K) : Module.End K (JLSpace K k) :=
  (LinearMap.snd K _ _).prod (z • ((shift K k ^ 2).comp (LinearMap.fst K _ _)))

/-- The graded nilpotent `N = xI + M` of (`nil`). -/
def jlN (z : K) : Module.End K (JLSpace K k) := xMul K k + mMat K k z

variable {K k}

theorem xMul_apply (v : JLSpace K k) : xMul K k v = (shift K k v.1, shift K k v.2) := rfl

theorem mMat_apply (z : K) (v : JLSpace K k) :
    mMat K k z v = (v.2, z • (shift K k ^ 2) v.1) := rfl

/-- `N(p,q) = (xp + q, z x² p + x q)`. -/
theorem jlN_apply (z : K) (v : JLSpace K k) :
    jlN K k z v = (shift K k v.1 + v.2, z • (shift K k ^ 2) v.1 + shift K k v.2) :=
  Prod.ext rfl (add_comm _ _)

theorem xMul_pow_apply (j : ℕ) (v : JLSpace K k) :
    (xMul K k ^ j) v = ((shift K k ^ j) v.1, (shift K k ^ j) v.2) := by
  induction j with
  | zero => rfl
  | succ j ih => rw [pow_succ', Module.End.mul_apply, ih, xMul_apply, pow_succ',
      Module.End.mul_apply, Module.End.mul_apply]

theorem xMul_pow_self : xMul K k ^ k = 0 := by
  ext v <;> simp [xMul_pow_apply, shift_pow_self]

theorem xMul_commute_mMat (z : K) : Commute (xMul K k) (mMat K k z) := by
  refine LinearMap.ext fun v => Prod.ext ?_ ?_
  · rfl
  · simp only [Module.End.mul_apply, xMul_apply, mMat_apply, map_smul]
    rw [← Module.End.mul_apply, ← Module.End.mul_apply, (Commute.self_pow _ 2).eq]

theorem mMat_sq (z : K) : mMat K k z * mMat K k z = z • (xMul K k * xMul K k) := by
  refine LinearMap.ext fun v => Prod.ext ?_ ?_ <;>
    simp [Module.End.mul_apply, xMul_apply, mMat_apply, sq_apply']

/-! ### The coefficient recurrence -/

/-- The pair `(jlA z n, jlB z n)`, with `N^(n+1) = jlA • x^(n+1) + jlB • x^n M`. -/
def coeff (z : K) : ℕ → K × K
  | 0 => (1, 1)
  | n + 1 => ((coeff z n).1 + z * (coeff z n).2, (coeff z n).1 + (coeff z n).2)

/-- Coefficient of `x^(n+1)` in `N^(n+1)`. -/
def jlA (z : K) (n : ℕ) : K := (coeff z n).1

/-- Coefficient of `x^n M` in `N^(n+1)`. The admissible `z` for
length `k` are the roots of `jlB · (k-1)`. -/
def jlB (z : K) (n : ℕ) : K := (coeff z n).2

@[simp] theorem jlA_zero (z : K) : jlA z 0 = 1 := rfl
@[simp] theorem jlB_zero (z : K) : jlB z 0 = 1 := rfl
theorem jlA_succ (z : K) (n : ℕ) : jlA z (n + 1) = jlA z n + z * jlB z n := rfl
theorem jlB_succ (z : K) (n : ℕ) : jlB z (n + 1) = jlA z n + jlB z n := rfl

/-- The closed form behind the paper's `((1+u)^k - (1-u)^k)/(2u)`. -/
theorem jlA_add_mul_jlB (u : K) (n : ℕ) :
    jlA (u ^ 2) n + u * jlB (u ^ 2) n = (1 + u) ^ (n + 1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [jlA_succ, jlB_succ, pow_succ (1 + u), ← ih]; ring

theorem jlA_sub_mul_jlB (u : K) (n : ℕ) :
    jlA (u ^ 2) n - u * jlB (u ^ 2) n = (1 - u) ^ (n + 1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [jlA_succ, jlB_succ, pow_succ (1 - u), ← ih]; ring

/-- Away from `z = 1` the two coefficients never vanish together. -/
theorem coeff_ne_zero {z : K} (hz : z ≠ 1) (n : ℕ) : ¬(jlA z n = 0 ∧ jlB z n = 0) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rintro ⟨hA, hB⟩
    rw [jlA_succ] at hA
    rw [jlB_succ] at hB
    have hb : jlB z n = 0 := by
      have : (z - 1) * jlB z n = 0 := by linear_combination hA - hB
      exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hz)
    exact ih ⟨by linear_combination hB - hb, hb⟩

theorem jlN_pow_succ (z : K) (n : ℕ) :
    jlN K k z ^ (n + 1) =
      jlA z n • xMul K k ^ (n + 1) + jlB z n • (xMul K k ^ n * mMat K k z) := by
  have hc := xMul_commute_mMat (K := K) (k := k) z
  induction n with
  | zero => simp [jlN]
  | succ n ih =>
    rw [pow_succ', ih, jlN]
    set X := xMul K k
    set M := mMat K k z
    have h1 : X * X ^ (n + 1) = X ^ (n + 2) := (pow_succ' X (n + 1)).symm
    have h2 : X * (X ^ n * M) = X ^ (n + 1) * M := by rw [← mul_assoc, ← pow_succ']
    have h3 : M * X ^ (n + 1) = X ^ (n + 1) * M := ((hc.pow_left (n + 1)).eq).symm
    have h4 : M * (X ^ n * M) = z • X ^ (n + 2) := by
      rw [← mul_assoc, ← (hc.pow_left n).eq, mul_assoc, mMat_sq, mul_smul_comm,
        ← mul_assoc, ← pow_succ, ← pow_succ]
    simp only [add_mul, mul_add, mul_smul_comm, h1, h2, h3, h4, jlA_succ, jlB_succ]
    module

/-- `N^k = jlB z (k-1) • x^(k-1) M`: all even binomial terms die modulo `x^k`. -/
theorem jlN_pow_self (z : K) (hk : 1 ≤ k) :
    jlN K k z ^ k = jlB z (k - 1) • (xMul K k ^ (k - 1) * mMat K k z) := by
  obtain ⟨n, rfl⟩ : ∃ n, k = n + 1 := ⟨k - 1, by omega⟩
  rw [jlN_pow_succ, xMul_pow_self, smul_zero, zero_add, Nat.add_sub_cancel]

/-- **Nilpotency criterion.** `N^k = 0` iff `z` is a root of `jlB · (k-1)`. -/
theorem jlN_pow_self_eq_zero_iff (z : K) (hk : 1 ≤ k) :
    jlN K k z ^ k = 0 ↔ jlB z (k - 1) = 0 := by
  rw [jlN_pow_self z hk]
  constructor
  · intro h
    have := congrArg (fun f : Module.End K (JLSpace K k) => (f (0, mono K k 0)).1) h
    simp only [LinearMap.smul_apply, Module.End.mul_apply, mMat_apply, xMul_pow_apply,
      shift_pow_mono, Prod.smul_fst, LinearMap.zero_apply, Prod.fst_zero, zero_add] at this
    exact (smul_eq_zero.1 this).resolve_right (mono_ne_zero (by omega))
  · intro h
    rw [h, zero_smul]

/-! ### The root-of-unity identity -/

/-- The root identity: for `ζ^k = 1`, `ζ ≠ ±1` and `u = (ζ-1)/(ζ+1)`,
`z = u²` is admissible for length `k` and `z ≠ 1`. -/
theorem root_admissible [CharZero K] (hk : 1 ≤ k) {ζ : K} (hζ : ζ ^ k = 1) (h1 : ζ ≠ 1)
    (hm : ζ ≠ -1) : ((ζ - 1) / (ζ + 1)) ^ 2 ≠ 1 ∧ jlB (((ζ - 1) / (ζ + 1)) ^ 2) (k - 1) = 0 := by
  have hp : ζ + 1 ≠ 0 := fun h => hm (eq_neg_of_add_eq_zero_left h)
  set u := (ζ - 1) / (ζ + 1) with hu
  have hu0 : u ≠ 0 := div_ne_zero (sub_ne_zero.2 h1) hp
  have hroot : 1 + u = ζ * (1 - u) := by rw [hu]; field_simp; ring
  constructor
  · intro h
    have : (u - 1) * (u + 1) = 0 := by linear_combination h
    rcases mul_eq_zero.1 this with h' | h'
    · have : ζ - 1 = 1 * (ζ + 1) := by
        rw [← div_eq_iff hp, ← hu]
        exact sub_eq_zero.1 h'
      exact two_ne_zero (α := K) (by linear_combination -this)
    · have : ζ = 0 := by
        have e : ζ - 1 = -1 * (ζ + 1) := by
          rw [← div_eq_iff hp, ← hu]
          exact eq_neg_of_add_eq_zero_left h'
        have : (2 : K) * ζ = 0 := by linear_combination e
        exact (mul_eq_zero.1 this).resolve_left two_ne_zero
      rw [this, zero_pow (by omega)] at hζ
      exact zero_ne_one hζ
  · obtain ⟨n, rfl⟩ : ∃ n, k = n + 1 := ⟨k - 1, by omega⟩
    rw [Nat.add_sub_cancel]
    have e : (2 * u) * jlB (u ^ 2) n = 0 := by
      have hk' : (1 + u) ^ (n + 1) = (1 - u) ^ (n + 1) := by rw [hroot, mul_pow, hζ, one_mul]
      linear_combination (jlA_add_mul_jlB u n) - (jlA_sub_mul_jlB u n) + hk'
    exact (mul_eq_zero.1 e).resolve_left (mul_ne_zero two_ne_zero hu0)

/-! ### The kernel -/

/-- **Kernel, arbitrary `z`.** `ker N = {(p, -xp) : (1 - z) x² p = 0}`. -/
theorem mem_ker_jlN (z : K) (v : JLSpace K k) :
    v ∈ LinearMap.ker (jlN K k z) ↔
      v.2 = -shift K k v.1 ∧ (1 - z) • (shift K k ^ 2) v.1 = 0 := by
  rw [LinearMap.mem_ker, jlN_apply, Prod.mk_eq_zero]
  constructor
  · rintro ⟨h1, h2⟩
    have hq : v.2 = -shift K k v.1 := eq_neg_of_add_eq_zero_right h1
    refine ⟨hq, ?_⟩
    rw [hq, map_neg, ← sq_apply'] at h2
    rw [sub_smul, one_smul, ← neg_eq_zero, ← h2]
    abel
  · rintro ⟨hq, h⟩
    refine ⟨by rw [hq]; abel, ?_⟩
    rw [hq, map_neg, ← sq_apply']
    rw [sub_smul, one_smul] at h
    rw [← neg_eq_zero, ← h]
    abel

theorem mem_ker_jlN_of_ne_one {z : K} (hz : z ≠ 1) (v : JLSpace K k) :
    v ∈ LinearMap.ker (jlN K k z) ↔ v.2 = -shift K k v.1 ∧ (shift K k ^ 2) v.1 = 0 := by
  rw [mem_ker_jlN, smul_eq_zero, or_iff_right (sub_ne_zero.2 hz.symm)]

variable (K k)

/-- `(x^(k-2), -x^(k-1))`, homogeneous of degree `k-1`. -/
def kerVec₀ : JLSpace K k := (mono K k (k - 2), -mono K k (k - 1))

/-- `(x^(k-1), 0)`, homogeneous of degree `k`. -/
def kerVec₁ : JLSpace K k := (mono K k (k - 1), 0)

variable {K k}

theorem linearIndependent_kerVec (hk : 2 ≤ k) :
    LinearIndependent K ![kerVec₀ K k, kerVec₁ K k] := by
  rw [LinearIndependent.pair_iff]
  intro s t h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [kerVec₀, kerVec₁, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    smul_zero, add_zero, smul_neg, neg_eq_zero, Prod.fst_zero, Prod.snd_zero] at h1 h2
  have hs : s = 0 := (smul_eq_zero.1 h2).resolve_right (mono_ne_zero (by omega))
  subst hs
  rw [zero_smul, zero_add] at h1
  exact ⟨rfl, (smul_eq_zero.1 h1).resolve_right (mono_ne_zero (by omega))⟩

/-- **Kernel, `z ≠ 1`.** `ker N` is spanned by `(x^(k-2), -x^(k-1))` and
`(x^(k-1), 0)`. -/
theorem ker_jlN_eq_span {z : K} (hz : z ≠ 1) (hk : 2 ≤ k) :
    LinearMap.ker (jlN K k z) = Submodule.span K (Set.range ![kerVec₀ K k, kerVec₁ K k]) := by
  apply le_antisymm
  · intro v hv
    rw [mem_ker_jlN_of_ne_one hz] at hv
    obtain ⟨hq, hp⟩ := hv
    rw [shift_sq_eq_zero_iff] at hp
    set a := v.1 ⟨k - 2, by omega⟩
    set b := v.1 ⟨k - 1, by omega⟩
    have hdec : v.1 = a • mono K k (k - 2) + b • mono K k (k - 1) := by
      ext i
      have := i.isLt
      simp only [Pi.add_apply, Pi.smul_apply, mono, smul_eq_mul, mul_ite, mul_one, mul_zero]
      by_cases h2 : (i : ℕ) = k - 2
      · rw [if_pos h2, if_neg (by omega), add_zero]
        exact congrArg v.1 (Fin.ext h2)
      · by_cases h1 : (i : ℕ) = k - 1
        · rw [if_neg h2, if_pos h1, zero_add]
          exact congrArg v.1 (Fin.ext h1)
        · rw [if_neg h2, if_neg h1, add_zero]
          exact hp i (by omega)
    have hv : v = a • kerVec₀ K k + b • kerVec₁ K k := by
      refine Prod.ext ?_ ?_
      · simpa [kerVec₀, kerVec₁] using hdec
      · rw [hq, hdec]
        simp only [kerVec₀, kerVec₁, map_add, map_smul, shift_mono, Prod.snd_add,
          Prod.smul_snd, smul_neg, smul_zero, add_zero]
        rw [show k - 2 + 1 = k - 1 by omega, show k - 1 + 1 = k by omega,
          mono_eq_zero le_rfl, smul_zero, add_zero]
    rw [hv]
    exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
      (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
  · rw [Submodule.span_le, Set.range_subset_iff]
    intro i
    fin_cases i
    · change kerVec₀ K k ∈ LinearMap.ker (jlN K k z)
      rw [mem_ker_jlN_of_ne_one hz]
      simp only [kerVec₀, shift_mono, shift_pow_mono]
      rw [show k - 2 + 1 = k - 1 by omega]
      exact ⟨rfl, mono_eq_zero (by omega)⟩
    · change kerVec₁ K k ∈ LinearMap.ker (jlN K k z)
      rw [mem_ker_jlN_of_ne_one hz]
      simp only [kerVec₁, shift_mono, shift_pow_mono]
      rw [mono_eq_zero (by omega), mono_eq_zero (by omega)]
      exact ⟨neg_zero.symm, rfl⟩

/-- **Kernel dimension.** For `z ≠ 1` and `k ≥ 2`, `dim ker N = 2`. -/
theorem finrank_ker_jlN {z : K} (hz : z ≠ 1) (hk : 2 ≤ k) :
    Module.finrank K (LinearMap.ker (jlN K k z)) = 2 := by
  rw [ker_jlN_eq_span hz hk, finrank_span_eq_card (linearIndependent_kerVec hk),
    Fintype.card_fin]

/-! ### The grading -/

/-- Homogeneity of degree `d`: `x^i e₀` has degree `i+1`, `x^i e₁` degree `i`. -/
def IsHomog (d : ℕ) (v : JLSpace K k) : Prop :=
  (∀ i : Fin k, v.1 i ≠ 0 → (i : ℕ) + 1 = d) ∧ (∀ i : Fin k, v.2 i ≠ 0 → (i : ℕ) = d)

/-- `N` raises degree by one. -/
theorem IsHomog.apply_jlN {d : ℕ} {v : JLSpace K k} (h : IsHomog d v) (z : K) :
    IsHomog (d + 1) (jlN K k z v) := by
  rw [jlN_apply]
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
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hi
    by_cases h2 : (shift K k v.2) i = 0
    · rw [h2, add_zero, shift_pow_apply] at hi
      split_ifs at hi with h0
      · have := h.1 _ (right_ne_zero_of_mul hi)
        simp only at this
        omega
      · exact absurd (mul_zero z) hi
    · rw [shift_apply] at h2
      split_ifs at h2 with h0
      · exact absurd rfl h2
      · have := h.2 _ h2
        simp only at this
        omega

theorem IsHomog.pow_jlN {d : ℕ} {v : JLSpace K k} (h : IsHomog d v) (z : K) (j : ℕ) :
    IsHomog (d + j) ((jlN K k z ^ j) v) := by
  induction j with
  | zero => simpa using h
  | succ j ih =>
    rw [pow_succ', Module.End.mul_apply, ← add_assoc]
    exact ih.apply_jlN z

theorem isHomog_kerVec₀ (hk : 2 ≤ k) : IsHomog (k - 1) (kerVec₀ K k) := by
  constructor <;> intro i hi <;> by_contra h <;> simp [kerVec₀, mono] at hi <;> omega

theorem isHomog_kerVec₁ : IsHomog k (kerVec₁ K k) := by
  constructor <;> intro i hi
  · by_contra h
    simp [kerVec₁, mono] at hi
    omega
  · simp [kerVec₁] at hi

/-! ### Two strings of length `k` -/

/-- If the `(k-1)`st iterates of the starting vectors are independent and
the `k`th vanish, then the strings `f^j (w i)`, `j < k`, are independent. -/
theorem linearIndependent_strings {V ι : Type*} [AddCommGroup V] [Module K V] [Fintype ι]
    (f : Module.End K V) (k : ℕ) (w : ι → V) (hk : ∀ i, (f ^ k) (w i) = 0)
    (hli : LinearIndependent K fun i => (f ^ (k - 1)) (w i)) :
    LinearIndependent K fun p : ι × Fin k => (f ^ (p.2 : ℕ)) (w p.1) := by
  classical
  rw [Fintype.linearIndependent_iff] at hli ⊢
  intro g hg
  suffices H : ∀ j : ℕ, ∀ jj : Fin k, (jj : ℕ) = j → ∀ i, g (i, jj) = 0 from
    fun p => H _ p.2 rfl p.1
  intro j
  induction j using Nat.strong_induction_on with
  | _ j ih =>
  intro jj hjj
  have hsum := congrArg (f ^ (k - 1 - j)) hg
  rw [map_sum, map_zero] at hsum
  have hterm : ∀ p : ι × Fin k, (f ^ (k - 1 - j)) (g p • (f ^ (p.2 : ℕ)) (w p.1)) =
      if p.2 = jj then g (p.1, jj) • (f ^ (k - 1)) (w p.1) else 0 := by
    rintro ⟨i, j'⟩
    dsimp only
    rw [map_smul, ← Module.End.mul_apply, ← pow_add]
    split_ifs with h
    · subst h
      have := j'.isLt
      rw [show k - 1 - j + j' = k - 1 by omega]
    · rcases lt_or_gt_of_ne (fun e => h (Fin.ext e) : (j' : ℕ) ≠ jj) with hlt | hgt
      · rw [ih j' (by omega) j' rfl i, zero_smul]
      · rw [show k - 1 - j + j' = (k - 1 - j + j' - k) + k by omega, pow_add,
          Module.End.mul_apply, hk, map_zero, smul_zero]
  simp only [hterm] at hsum
  rw [Fintype.sum_prod_type] at hsum
  simp only [Finset.sum_ite_eq', Finset.mem_univ, if_true] at hsum
  exact hli (fun i => g (i, jj)) hsum

variable (K k)

/-- The starting vectors: `e₁` (degree 0) and `e₀` (degree 1). -/
def startVec : Fin 2 → JLSpace K k := ![(0, mono K k 0), (mono K k 0, 0)]

/-- The candidate Jordan basis `(i, j) ↦ N^j (startVec i)`. -/
def string (z : K) (p : Fin 2 × Fin k) : JLSpace K k := (jlN K k z ^ (p.2 : ℕ)) (startVec K k p.1)

variable {K k}

theorem isHomog_startVec (i : Fin 2) : IsHomog (i : ℕ) (startVec K k i) := by
  fin_cases i <;> constructor <;> intro j hj <;> by_contra h <;> simp_all [startVec, mono]

/-- **Grading step.** The string vector `N^j (startVec i)` has degree `i + j`. -/
theorem isHomog_string (z : K) (p : Fin 2 × Fin k) :
    IsHomog ((p.1 : ℕ) + p.2) (string K k z p) :=
  (isHomog_startVec p.1).pow_jlN z p.2

/-- The tops of the two strings, for `k = n + 2`. -/
theorem jlN_pow_startVec_top (z : K) (n : ℕ) :
    (jlN K (n + 2) z ^ (n + 1)) (startVec K (n + 2) 0) =
        (jlB z n • mono K (n + 2) n, jlA z n • mono K (n + 2) (n + 1)) ∧
      (jlN K (n + 2) z ^ (n + 1)) (startVec K (n + 2) 1) =
        (jlA z n • mono K (n + 2) (n + 1), 0) := by
  have hz : mono K (n + 2) (2 + n) = 0 := mono_eq_zero (by omega)
  constructor <;> refine Prod.ext ?_ ?_ <;>
    simp [jlN_pow_succ, startVec, xMul_pow_apply, mMat_apply, shift_pow_mono, hz]

/-- **Jordan strings.** If `z ≠ 1`, `k ≥ 2` and `jlB z (k-1) = 0`, then the
`2k` vectors `N^j e₁`, `N^j e₀` (`j < k`) form a basis. These are two strings
of length `k`, with `N^k` killing both starting vectors and `N^(k-1)` killing
neither. The string starting at `e₁` begins in degree `0`, the one starting
at `e₀` in degree `1`. -/
theorem jordan_strings {z : K} (hz : z ≠ 1) (hk : 2 ≤ k) (hB : jlB z (k - 1) = 0) :
    LinearIndependent K (string K k z) ∧
      Submodule.span K (Set.range (string K k z)) = ⊤ ∧
      (∀ i, (jlN K k z ^ k) (startVec K k i) = 0) ∧
      (∀ i, (jlN K k z ^ (k - 1)) (startVec K k i) ≠ 0) ∧
      ∀ p : Fin 2 × Fin k, IsHomog ((p.1 : ℕ) + p.2) (string K k z p) := by
  have hN : jlN K k z ^ k = 0 := (jlN_pow_self_eq_zero_iff z (by omega)).2 hB
  obtain ⟨n, rfl⟩ : ∃ n, k = n + 2 := ⟨k - 2, by omega⟩
  have hA : jlA z n ≠ 0 := by
    intro hA
    rw [show n + 2 - 1 = n + 1 by omega, jlB_succ, hA, zero_add] at hB
    exact coeff_ne_zero hz n ⟨hA, hB⟩
  obtain ⟨t0, t1⟩ := jlN_pow_startVec_top (K := K) z n
  have hm : mono K (n + 2) (n + 1) ≠ 0 := mono_ne_zero (by omega)
  have htop : LinearIndependent K fun i => (jlN K (n + 2) z ^ (n + 2 - 1)) (startVec K (n + 2) i) := by
    rw [Fintype.linearIndependent_iff]
    intro g hg
    rw [Fin.sum_univ_two, show n + 2 - 1 = n + 1 by omega, t0, t1] at hg
    have h2 := congrArg Prod.snd hg
    simp only [Prod.smul_snd, Prod.snd_add, smul_zero, add_zero, Prod.snd_zero, smul_smul] at h2
    have g0 : g 0 = 0 := by
      have := (smul_eq_zero.1 h2).resolve_right hm
      exact (mul_eq_zero.1 this).resolve_right hA
    have h1 := congrArg Prod.fst hg
    simp only [Prod.smul_fst, Prod.fst_add, g0, zero_smul, zero_add, Prod.fst_zero,
      smul_smul] at h1
    have g1 : g 1 = 0 := by
      have := (smul_eq_zero.1 h1).resolve_right hm
      exact (mul_eq_zero.1 this).resolve_right hA
    intro i
    fin_cases i
    · exact g0
    · exact g1
  have hli : LinearIndependent K (string K (n + 2) z) :=
    linearIndependent_strings _ (n + 2) _ (fun i => by rw [hN]; rfl) htop
  refine ⟨hli, ?_, fun i => by rw [hN]; rfl, fun i => htop.ne_zero i, isHomog_string z⟩
  haveI : Nonempty (Fin 2 × Fin (n + 2)) := ⟨(0, 0)⟩
  apply hli.span_eq_top_of_card_eq_finrank
  rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_fin, Module.finrank_prod,
    Module.finrank_fin_fun]
  ring

/-- The strings as a `Basis` indexed by `Fin 2 × Fin k`. -/
theorem exists_jordan_basis {z : K} (hz : z ≠ 1) (hk : 2 ≤ k) (hB : jlB z (k - 1) = 0) :
    ∃ b : Basis (Fin 2 × Fin k) K (JLSpace K k), ⇑b = string K k z := by
  obtain ⟨hli, hspan, -⟩ := jordan_strings hz hk hB
  exact ⟨Basis.mk hli hspan.ge, Basis.coe_mk _ _⟩

/-! ### The lemma of §4 -/

/-- **Lemma `Jordan` of `jl-monodromy.tex`.** Let `K` have characteristic zero,
`k ≥ 3`, `ζ^k = 1`, `ζ ≠ ±1` and `z = ((ζ-1)/(ζ+1))²`. Then on `(K[x]/(x^k))²`,
`N(p,q) = (xp + q, z x² p + x q)` satisfies:
* `N^k = 0`;
* `ker N = {(p, -xp) : x² p = 0}` is spanned by `(x^(k-2), -x^(k-1))` and
  `(x^(k-1), 0)`, so `dim ker N = 2`;
* `N^j e₁`, `N^j e₀` (`j < k`) form a basis, i.e. two strings of length `k`;
  `N^j e₁` is homogeneous of degree `j` and `N^j e₀` of degree `j + 1`. -/
theorem graded_jordan [CharZero K] (hk : 3 ≤ k) {ζ z : K} (hζ : ζ ^ k = 1) (h1 : ζ ≠ 1)
    (hm : ζ ≠ -1) (hz : z = ((ζ - 1) / (ζ + 1)) ^ 2) :
    jlN K k z ^ k = 0 ∧
      (∀ v, v ∈ LinearMap.ker (jlN K k z) ↔
        v.2 = -shift K k v.1 ∧ (shift K k ^ 2) v.1 = 0) ∧
      LinearMap.ker (jlN K k z) = Submodule.span K (Set.range ![kerVec₀ K k, kerVec₁ K k]) ∧
      Module.finrank K (LinearMap.ker (jlN K k z)) = 2 ∧
      (∃ b : Basis (Fin 2 × Fin k) K (JLSpace K k), ⇑b = string K k z) ∧
      (∀ i, (jlN K k z ^ k) (startVec K k i) = 0 ∧
        (jlN K k z ^ (k - 1)) (startVec K k i) ≠ 0) ∧
      ∀ p : Fin 2 × Fin k, IsHomog ((p.1 : ℕ) + p.2) (string K k z p) := by
  subst hz
  obtain ⟨hz1, hB⟩ := root_admissible (by omega) hζ h1 hm
  obtain ⟨-, -, hk0, hk1, hdeg⟩ := jordan_strings hz1 (by omega) hB
  exact ⟨(jlN_pow_self_eq_zero_iff _ (by omega)).2 hB, mem_ker_jlN_of_ne_one hz1,
    ker_jlN_eq_span hz1 (by omega), finrank_ker_jlN hz1 (by omega),
    exists_jordan_basis hz1 (by omega) hB, fun i => ⟨hk0 i, hk1 i⟩, hdeg⟩

end ReductiveReciprocity.JLJordan
