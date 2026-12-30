import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Matrix.Rank
import Mathlib.Data.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

/-!
# Finite calculations for mixed unitary Arthur parameters

Sign characters are specified by their values on generators over ZMod 2.
The input model sends an odd-rank generator to the coordinate of its
length and an even-rank generator to zero. No place or packet theorem
is assumed by the proofs or deduced from these finite statements.
-/

namespace ReductiveReciprocity.MixedUnitary

abbrev Bit := ZMod 2

section Completion

variable {I L : Type*}

/-- The generator formula for a label on the length coordinates.
Coordinates outside the odd-rank support are allowed and invisible. -/
def pull (n : I → ℕ) (d : I → L) (u : L → Bit) (i : I) : Bit :=
  if n i % 2 = 1 then u (d i) else 0

/-- The same formula using the multiplicity modulo two. -/
theorem pull_cast (n : I → ℕ) (d : I → L) (u : L → Bit) (i : I) :
    pull n d u i = (n i : Bit) * u (d i) := by
  have h : ((n i % 2 : ℕ) : Bit) = (n i : Bit) := by
    have two : (2 : Bit) = 0 := by decide
    simp [two]
  rw [← h]
  have hpar : n i % 2 = 0 ∨ n i % 2 = 1 := by omega
  rcases hpar with he | ho
  · simp [pull, he]
  · simp [pull, ho]

variable [Fintype I]

/-- Evaluation at the central vector, the sum of the global generators. -/
def central (x : I → Bit) : Bit := ∑ i, x i

/-- A central-compatible discrepancy is zero on even ranks and constant on
each class of odd-rank indices of the same length. -/
def Compatible (n : I → ℕ) (d : I → L) (x : I → Bit) : Prop :=
  central x = 0 ∧
  (∀ i, n i % 2 = 0 → x i = 0) ∧
  ∀ i j, n i % 2 = 1 → n j % 2 = 1 → d i = d j → x i = x j

/-- Exact image of the central-compatible local labels. No injectivity of
the length map or parity assumption on the ranks is needed. -/
theorem image_iff (n : I → ℕ) (d : I → L) (x : I → Bit) :
    (∃ u : L → Bit, central (pull n d u) = 0 ∧ pull n d u = x) ↔
      Compatible n d x := by
  classical
  constructor
  · rintro ⟨u, hc, rfl⟩
    refine ⟨hc, ?_, ?_⟩
    · intro i h
      simp [pull, h]
    · intro i j hi hj he
      simp [pull, hi, hj, he]
  · rintro ⟨hc, hzero, heq⟩
    let S (l : L) := ∃ i, n i % 2 = 1 ∧ d i = l
    let u (l : L) : Bit := if h : S l then x (Classical.choose h) else 0
    have hu : pull n d u = x := by
      funext i
      by_cases hi : n i % 2 = 1
      · have h : S (d i) := ⟨i, hi, rfl⟩
        have hw := Classical.choose_spec h
        simp only [pull, hi, if_true, u, dif_pos h]
        exact heq _ _ hw.1 hi hw.2
      · have h0 : n i % 2 = 0 := by omega
        simp [pull, hi, hzero i h0]
    exact ⟨u, hu ▸ hc, hu⟩

theorem compatible_add {n : I → ℕ} {d : I → L} {x y : I → Bit}
    (hx : Compatible n d x) (hy : Compatible n d y) :
    Compatible n d (x + y) := by
  refine ⟨?_, ?_, ?_⟩
  · change (∑ i, (x i + y i)) = 0
    rw [Finset.sum_add_distrib]
    exact (congrArg₂ (· + ·) hx.1 hy.1).trans (zero_add _)
  · intro i hi
    simp [hx.2.1 i hi, hy.2.1 i hi]
  · intro i j hi hj h
    simp only [Pi.add_apply, hx.2.2 i j hi hj h, hy.2.2 i j hi hj h]

/-- Any finite list of admissible corrections is equivalent to one.
The empty list and empty index types are permitted. -/
theorem many_iff_one (n : I → ℕ) (d : I → L) (x : I → Bit) :
    (∃ us : List (L → Bit), (∀ u ∈ us, central (pull n d u) = 0) ∧
      (us.map (pull n d)).sum = x) ↔
    (∃ u : L → Bit, central (pull n d u) = 0 ∧ pull n d u = x) := by
  constructor
  · rintro ⟨us, h, rfl⟩
    apply (image_iff _ _ _).mpr
    induction us with
    | nil => simp [Compatible, central]
    | cons u us ih =>
      rw [List.map_cons, List.sum_cons]
      apply compatible_add
      · exact (image_iff _ _ _).mp ⟨u, h u (by simp), rfl⟩
      · exact ih fun v hv => h v (by simp [hv])
  · rintro ⟨u, hc, rfl⟩
    exact ⟨[u], by simpa using hc, by simp⟩

/-- Choose actual vectors from arbitrary allowed sets at the exceptional
indices. A single additional correction suffices exactly under the stated
test on the discrepancy. No closure hypothesis is made on the sets. -/
theorem completion_iff {D : Type*} [Fintype D] (n : I → ℕ) (d : I → L)
    (allowed : D → Set (I → Bit)) (target : I → Bit) :
    (∃ pick : D → I → Bit, (∀ v, pick v ∈ allowed v) ∧
      ∃ u : L → Bit, central (pull n d u) = 0 ∧
        (∑ v, pick v) + pull n d u = target) ↔
    ∃ pick : D → I → Bit, (∀ v, pick v ∈ allowed v) ∧
      Compatible n d (target - ∑ v, pick v) := by
  constructor
  · rintro ⟨pick, hp, u, hc, ht⟩
    refine ⟨pick, hp, (image_iff _ _ _).mp ⟨u, hc, ?_⟩⟩
    rw [← ht, add_sub_cancel_left]
  · rintro ⟨pick, hp, h⟩
    obtain ⟨u, hc, hu⟩ := (image_iff _ _ _).mpr h
    exact ⟨pick, hp, u, hc, by rw [hu, add_sub_cancel]⟩

/-- Exactly when every central-compatible discrepancy is attainable.
The cardinality-at-most-one case includes the empty family. -/
theorem full_image_iff (n : I → ℕ) (d : I → L) :
    (∀ x : I → Bit, central x = 0 →
      ∃ u : L → Bit, central (pull n d u) = 0 ∧ pull n d u = x) ↔
    Fintype.card I ≤ 1 ∨
      ((∀ i, n i % 2 = 1) ∧ (Fintype.card I = 2 ∨ Function.Injective d)) := by
  classical
  simp only [image_iff]
  constructor
  · intro hall
    by_cases hs : Fintype.card I ≤ 1
    · exact Or.inl hs
    have witness (i j : I) :
        Compatible n d (fun k => (if i = k then 1 else 0) + (if j = k then 1 else 0)) := by
      apply hall
      simp only [central, Finset.sum_add_distrib, Fintype.sum_ite_eq]
      decide
    have ho : ∀ i, n i % 2 = 1 := by
      intro i
      obtain ⟨j, hj⟩ : ∃ j, j ≠ i := by
        by_contra! h
        exact hs (Fintype.card_le_one_iff.mpr fun a b => (h a).trans (h b).symm)
      by_contra bad
      have he := (witness i j).2.1 i (by omega)
      simp [hj] at he
    refine Or.inr ⟨ho, ?_⟩
    by_cases htwo : Fintype.card I = 2
    · exact Or.inl htwo
    right
    intro i j hd
    by_contra hij
    obtain ⟨k, hki, hkj⟩ : ∃ k, k ≠ i ∧ k ≠ j := by
      by_contra hn
      have sub : (Finset.univ : Finset I) ⊆ {i, j} := by
        intro k _
        by_contra h
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at h
        exact hn ⟨k, h⟩
      have hc := Finset.card_le_card sub
      rw [Finset.card_univ, Finset.card_pair hij] at hc
      omega
    have he := (witness i k).2.2 i j (ho i) (ho j) hd
    simp [hki, hkj, hij] at he
  · intro h x hc
    rcases h with hs | ⟨ho, h⟩
    · have he (i : I) : x i = 0 := by
        have hset : (Finset.univ : Finset I) = {i} := by
          ext j
          simp [Fintype.card_le_one_iff.mp hs j i]
        simpa [central, hset] using hc
      exact ⟨hc, fun i _ => he i, fun i j _ _ _ => (he i).trans (he j).symm⟩
    · refine ⟨hc, fun i hi => False.elim (by have := ho i; omega), ?_⟩
      intro i j _ _ hd
      rcases h with htwo | hdinj
      · by_cases hij : i = j
        · rw [hij]
        have hset : ({i, j} : Finset I) = Finset.univ :=
          Finset.eq_of_subset_of_card_le (Finset.subset_univ _)
            (by rw [Finset.card_univ, Finset.card_pair hij, htwo])
        rw [central, ← hset, Finset.sum_pair hij] at hc
        have bit : ∀ a b : Bit, a + b = 0 → a = b := by decide
        exact bit _ _ hc
      · exact congrArg x (hdinj hd)

/-- Evaluation retains only odd lengths, merged into one coordinate. -/
def evaluated (n d : I → ℕ) (b : Bit) (i : I) : Bit :=
  if n i % 2 = 1 ∧ d i % 2 = 1 then b else 0

theorem evaluated_image_iff (n d : I → ℕ) (x : I → Bit) :
    (∃ b, central (evaluated n d b) = 0 ∧ evaluated n d b = x) ↔
      central x = 0 ∧ (x = 0 ∨ x = evaluated n d 1) := by
  have hzero : evaluated n d 0 = 0 := by ext; simp [evaluated]
  constructor
  · rintro ⟨b, hc, rfl⟩
    have casesBit : ∀ a : Bit, a = 0 ∨ a = 1 := by decide
    rcases casesBit b with rfl | rfl
    · exact ⟨hc, Or.inl hzero⟩
    · exact ⟨hc, Or.inr rfl⟩
  · rintro ⟨hc, rfl | rfl⟩
    · exact ⟨0, by rw [hzero]; exact hc, hzero⟩
    · exact ⟨1, hc, rfl⟩

/-- The central sign of the evaluated generator is the parity of the total degree. -/
theorem evaluated_central (n d : I → ℕ) :
    central (evaluated n d 1) = ((∑ i, n i * d i : ℕ) : Bit) := by
  rw [central, Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro i _
  have h : evaluated n d 1 i =
      pull n d (fun l => if l % 2 = 1 then 1 else 0) i := by
    by_cases hi : n i % 2 = 1 <;> simp [evaluated, pull, hi]
  rw [h, pull_cast, Nat.cast_mul]
  have hd := pull_cast d d (fun _ => 1) i
  simp only [pull, mul_one] at hd
  rw [hd]

/-- In odd total degree no nonzero evaluated correction is available. -/
theorem evaluated_odd (n d : I → ℕ) (h : Odd (∑ i, n i * d i)) (x : I → Bit) :
    (∃ b, central (evaluated n d b) = 0 ∧ evaluated n d b = x) ↔ x = 0 := by
  have hn : central (evaluated n d 1) ≠ 0 := by
    obtain ⟨k, hk⟩ := h
    have two : (2 : Bit) = 0 := by decide
    rw [evaluated_central, hk]
    simp [two]
  rw [evaluated_image_iff]
  constructor
  · rintro ⟨hc, hx | rfl⟩
    · exact hx
    · exact (hn hc).elim
  · rintro rfl
    exact ⟨by simp [central], Or.inl rfl⟩

end Completion

section Partitions

/-- Numerical rank of the jth power for two Jordan lengths, each repeated h times. -/
def powerRank (h a b j : ℕ) : ℕ := h * ((a - j) + (b - j))

/-- The two rank sequences agree except at the ath power. -/
theorem powerRank_gap (h a j : ℕ) :
    powerRank h (a + 1) (a - 1) j =
      powerRank h a a j + if j = a then h else 0 := by
  by_cases hj : j = a
  · subst j
    simp [powerRank]
  · have he : a + 1 - j + (a - 1 - j) = a - j + (a - j) := by omega
    simp [powerRank, he, hj]

theorem first_rank_same (h a : ℕ) (ha : 2 ≤ a) :
    powerRank h (a + 1) (a - 1) 1 = powerRank h a a 1 := by
  rw [powerRank_gap, if_neg (show 1 ≠ a by omega), add_zero]

theorem distinguishing_power (h a : ℕ) :
    powerRank h a a a = 0 ∧ powerRank h (a + 1) (a - 1) a = h := by
  simp [powerRank]

end Partitions

section MixedFour

open Matrix

abbrev M4 := Matrix (Fin 4) (Fin 4) ℚ

/-- Geometric Frobenius in the common arithmetic normalization, q = 25. -/
def Φ : M4 := diagonal ![-1/5, -5, -5, -125]

/-- In one-based notation, E₁₂ + E₃₄. -/
def projected : M4 := !![0, 1, 0, 0;
                         0, 0, 0, 0;
                         0, 0, 0, 1;
                         0, 0, 0, 0]

/-- In one-based notation, E₁₂ + E₂₄. -/
def ordinary : M4 := !![0, 1, 0, 0;
                        0, 0, 0, 1;
                        0, 0, 0, 0;
                        0, 0, 0, 0]

theorem phi_mul_inverse :
    Φ * diagonal ![-5, -1/5, -1/5, -1/125] = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [Φ, Matrix.diagonal_apply, Matrix.one_apply]

theorem phi_unit : IsUnit Φ := Matrix.isUnit_of_right_inverse phi_mul_inverse

theorem conjugation :
    Φ * projected * Φ⁻¹ = (1 / 25 : ℚ) • projected ∧
    Φ * ordinary * Φ⁻¹ = (1 / 25 : ℚ) • ordinary := by
  rw [Matrix.inv_eq_right_inv phi_mul_inverse]
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [Φ, projected, ordinary, Matrix.diagonal_mul, Matrix.mul_diagonal]

/-- A common Gram matrix gives both ranks without relying on numerical row reduction. -/
theorem gram :
    projectedᵀ * projected = diagonal ![0, 1, 0, 1] ∧
    ordinaryᵀ * ordinary = diagonal ![0, 1, 0, 1] := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [projected, ordinary, Matrix.mul_apply, Matrix.diagonal_apply, Fin.sum_univ_succ]

theorem first_ranks : projected.rank = 2 ∧ ordinary.rank = 2 := by
  rw [← rank_transpose_mul_self projected, ← rank_transpose_mul_self ordinary,
    gram.1, gram.2, Matrix.rank_diagonal]
  decide

theorem projected_square : projected ^ 2 = 0 := by
  rw [pow_two]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [projected, Matrix.mul_apply, Fin.sum_univ_succ]

theorem ordinary_square :
    ordinary ^ 2 = !![0, 0, 0, 1;
                      0, 0, 0, 0;
                      0, 0, 0, 0;
                      0, 0, 0, 0] := by
  rw [pow_two]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [ordinary, Matrix.mul_apply, Fin.sum_univ_succ]

theorem square_ranks :
    (projected ^ 2).rank = 0 ∧ (ordinary ^ 2).rank = 1 := by
  have h : (ordinary ^ 2)ᵀ * ordinary ^ 2 = diagonal ![0, 0, 0, 1] := by
    rw [ordinary_square]
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [Matrix.mul_apply, Matrix.diagonal_apply, Fin.sum_univ_succ]
  rw [projected_square, rank_zero, ← rank_transpose_mul_self (ordinary ^ 2),
    h, Matrix.rank_diagonal]
  decide

theorem cubes : projected ^ 3 = 0 ∧ ordinary ^ 3 = 0 := by
  constructor
  · rw [pow_succ, projected_square, Matrix.zero_mul]
  · rw [pow_succ, ordinary_square]
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [ordinary, Matrix.mul_apply, Fin.sum_univ_succ]

/-- All positive powers of the actual rational matrices realize the two
numerical profiles for lengths (2,2) and (3,1). -/
theorem rank_profiles (j : ℕ) (hj : 0 < j) :
    (projected ^ j).rank = powerRank 1 2 2 j ∧
    (ordinary ^ j).rank = powerRank 1 3 1 j := by
  have h : j = 1 ∨ j = 2 ∨ 3 ≤ j := by omega
  rcases h with rfl | rfl | h3
  · simpa [powerRank] using first_ranks
  · simpa [powerRank] using square_ranks
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h3
    rw [pow_add, pow_add, cubes.1, cubes.2, Matrix.zero_mul, Matrix.zero_mul, rank_zero]
    simp only [powerRank]
    constructor <;> omega

/-- No invertible intertwiner exists even if one forgets Frobenius. -/
theorem no_conjugacy (S : M4) (hS : IsUnit S) :
    S * projected ≠ ordinary * S := by
  intro he
  have h : ordinary ^ 2 * S = 0 := by
    calc
      ordinary ^ 2 * S = ordinary * (ordinary * S) := by rw [pow_two, Matrix.mul_assoc]
      _ = S * projected ^ 2 := by
        rw [← he, ← Matrix.mul_assoc, ← he, Matrix.mul_assoc, pow_two]
      _ = 0 := by rw [projected_square, Matrix.mul_zero]
  have hz : ordinary ^ 2 = 0 := hS.mul_right_cancel (by rw [h, Matrix.zero_mul])
  have hr := square_ranks.2
  rw [hz, rank_zero] at hr
  contradiction

end MixedFour

end ReductiveReciprocity.MixedUnitary
