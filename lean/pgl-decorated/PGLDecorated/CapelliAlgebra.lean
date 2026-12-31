import Mathlib

/-!
# Capelli coefficient extraction, abstractly (N3, N3′ of `PGL-SUBQUOTIENT-CENTRAL-AUDIT.md`)

Mathlib only. Let `A` be a `ℂ`-algebra, not necessarily commutative, and let `E : Fin n → Fin n → A`.
These are the operators `elementaryLieDerivative j a b` restricted to a stable subspace. The
**Capelli operator** is

  `capOp E u = ∑_σ sign σ · ∏_b (E (σ b) b + [σ b = b] (u + (n-1)/2 - b))`,

an ordered product, exactly the pinned `capelli` foldr.

* **N3 (`capOp_eq_sum`, `capPoly_coeff_pred`).** `capOp E u = ∑_{k ≤ n} u^k c_k`, where the `c_k ∈ A`
  are the coefficients of a polynomial in `A[X]`, and `c_{n-1} = ∑_b E b b`.
  - Only `σ = 1` contributes to `u^{n-1}`: a nonidentity permutation moves at least two indices
    (`two_le_card_support_of_ne_one`).
  - The shifts `(n-1)/2 - b` sum to zero.
  - No commutativity of the `E`'s is used.
* **N3′ (`mem_of_forall_sum_mem`).** If `∑_{k<N} u^k c_k ∈ U` for every `u : ℂ`, then every
  `c_k ∈ U`. The proof applies every functional on `M ⧸ U` and uses `Polynomial.funext`.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open Polynomial

/-- **N3′.** Coefficients of a module-valued polynomial taking values in `U` lie in `U`. -/
theorem mem_of_forall_sum_mem {M : Type*} [AddCommGroup M] [Module ℂ M] (U : Submodule ℂ M) (N : ℕ)
    (c : ℕ → M) (h : ∀ u : ℂ, ∑ k ∈ Finset.range N, u ^ k • c k ∈ U) : ∀ k < N, c k ∈ U := by
  intro k hk
  rw [← Submodule.Quotient.mk_eq_zero]
  refine (Module.forall_dual_apply_eq_zero_iff ℂ _).1 fun ℓ => ?_
  set q : ℂ[X] := ∑ i ∈ Finset.range N, C (ℓ (U.mkQ (c i))) * X ^ i
  have hq : q = 0 := Polynomial.funext fun u => by
    have h0 : ℓ (U.mkQ (∑ i ∈ Finset.range N, u ^ i • c i)) = 0 := by
      rw [Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero U).2 (h u), map_zero]
    simp only [map_sum, map_smul, smul_eq_mul] at h0
    simp only [q, eval_finsetSum, eval_mul, eval_C, eval_pow, eval_X, eval_zero]
    rw [← h0]
    exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  have := congrArg (coeff · k) hq
  simpa [q, finsetSum_coeff, coeff_C_mul_X_pow, Finset.mem_range.2 hk] using this

variable {A : Type*} [Ring A] [Algebra ℂ A] {n : ℕ}

/-- The shift `(n-1)/2 - b` of the pinned Capelli element. -/
def capShift (n : ℕ) (b : Fin n) : ℂ := ((n : ℂ) - 1) / 2 - (b.val : ℂ)

lemma sum_capShift (n : ℕ) : ∑ b : Fin n, capShift n b = 0 := by
  simp only [capShift, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul]
  rw [Fin.sum_univ_eq_sum_range (fun i => (i : ℂ)) n, ← Nat.cast_sum]
  rcases n with _ | m
  · simp
  · have h2 := Finset.sum_range_id_mul_two (m + 1)
    have : ((∑ i ∈ Finset.range (m + 1), i : ℕ) : ℂ) = ((m + 1 : ℕ) : ℂ) * (m : ℂ) / 2 := by
      rw [eq_div_iff two_ne_zero]; exact_mod_cast (by simpa using h2)
    rw [this]; push_cast; ring

/-- The Capelli operator on `A`, mirroring the pinned `capelli` foldr. -/
def capOp (E : Fin n → Fin n → A) (u : ℂ) : A :=
  ∑ σ : Equiv.Perm (Fin n), ((σ.sign : ℤ) : A) *
    ((List.finRange n).map fun b => E (σ b) b + if σ b = b then algebraMap ℂ A (u + capShift n b) else 0).prod

/-- The `σ`-term as a polynomial in `A[X]`. -/
def capPolyσ (E : Fin n → Fin n → A) (σ : Equiv.Perm (Fin n)) : A[X] :=
  ((List.finRange n).map fun b => C (E (σ b) b) + if σ b = b then X + C (algebraMap ℂ A (capShift n b)) else 0).prod

/-- The Capelli polynomial in `A[X]`. -/
def capPoly (E : Fin n → Fin n → A) : A[X] :=
  ∑ σ : Equiv.Perm (Fin n), C ((σ.sign : ℤ) : A) * capPolyσ E σ

lemma capPoly_eval (E : Fin n → Fin n → A) (u : ℂ) : (capPoly E).eval (algebraMap ℂ A u) = capOp E u := by
  simp only [capPoly, capOp, eval_finsetSum, eval_C_mul]
  refine Finset.sum_congr rfl fun σ _ => ?_
  congr 1
  rw [capPolyσ, eval]
  erw [eval₂_list_prod_noncomm (f := RingHom.id A) (x := algebraMap ℂ A u) _
    (fun p _ k => (Algebra.commutes u _).symm)]
  rw [List.map_map]
  congr 1
  refine List.map_congr_left fun b _ => ?_
  simp only [Function.comp_apply]
  split_ifs <;> simp [eval₂_add, map_add]

omit [Algebra ℂ A] in
lemma natDegree_capFactor_le (E : A) (p : Prop) [Decidable p] (a : A) :
    (C E + if p then X + C a else 0 : A[X]).natDegree ≤ if p then 1 else 0 := by
  split_ifs
  · rw [← add_assoc, add_comm (C E), add_assoc, ← C_add]
    exact (natDegree_add_le _ _).trans (by simpa using natDegree_X_le)
  · simp

lemma natDegree_capPolyσ_le (E : Fin n → Fin n → A) (σ : Equiv.Perm (Fin n)) :
    (capPolyσ E σ).natDegree ≤ ∑ b : Fin n, if σ b = b then 1 else 0 := by
  refine (natDegree_list_prod_le _).trans ?_
  rw [Fin.sum_univ_def, List.map_map]
  exact List.sum_le_sum fun b _ => natDegree_capFactor_le _ _ _

lemma card_fixed_le (σ : Equiv.Perm (Fin n)) (hσ : σ ≠ 1) :
    (∑ b : Fin n, if σ b = b then 1 else 0) + 2 ≤ n := by
  have h2 := Equiv.Perm.two_le_card_support_of_ne_one hσ
  rw [Finset.sum_boole, Nat.cast_id]
  have := Finset.card_filter_add_card_filter_not (s := Finset.univ) (fun b : Fin n => σ b = b)
  simp only [Finset.card_univ, Fintype.card_fin] at this
  have hs : σ.support = Finset.univ.filter fun b => ¬ σ b = b := by ext; simp
  rw [hs] at h2
  omega

lemma natDegree_capPoly_le (E : Fin n → Fin n → A) : (capPoly E).natDegree ≤ n := by
  refine natDegree_sum_le_of_forall_le _ _ fun σ _ => (natDegree_C_mul_le _ _).trans <|
    (natDegree_capPolyσ_le E σ).trans ?_
  calc (∑ b : Fin n, if σ b = b then 1 else 0) ≤ ∑ _b : Fin n, 1 :=
        Finset.sum_le_sum fun b _ => by split_ifs <;> simp
    _ = n := by simp

/-- **N3 (polynomial form).** -/
theorem capOp_eq_sum (E : Fin n → Fin n → A) (u : ℂ) :
    capOp E u = ∑ k ∈ Finset.range (n + 1), u ^ k • (capPoly E).coeff k := by
  rw [← capPoly_eval, eval_eq_sum_range' (Nat.lt_succ_of_le (natDegree_capPoly_le E))]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [← map_pow, Algebra.smul_def, Algebra.commutes]

omit [Algebra ℂ A] in
lemma prod_X_add_C_coeff (l : List A) :
    ((l.map fun y => X + C y).prod).coeff l.length = 1 ∧
    (∀ k, l.length < k → ((l.map fun y => X + C y).prod).coeff k = 0) ∧
    (l ≠ [] → ((l.map fun y => X + C y).prod).coeff (l.length - 1) = l.sum) := by
  induction l with
  | nil => exact ⟨by simp, fun k hk => by simp [coeff_one, Nat.pos_iff_ne_zero.1 hk], fun h => (h rfl).elim⟩
  | cons y l ih =>
    obtain ⟨h1, h2, h3⟩ := ih
    simp only [List.map_cons, List.prod_cons, List.length_cons, add_mul, coeff_add, coeff_C_mul]
    refine ⟨?_, fun k hk => ?_, fun _ => ?_⟩
    · rw [coeff_X_mul, h1, h2 _ (Nat.lt_succ_self _), mul_zero, add_zero]
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hk
      rw [show l.length + 1 + k + 1 = (l.length + k + 1) + 1 by ring, coeff_X_mul, h2 _ (by omega),
        h2 _ (by omega), mul_zero, add_zero]
    · rw [Nat.add_sub_cancel, List.sum_cons]
      rcases l with _ | ⟨z, l⟩
      · simp
      · rw [List.length_cons, coeff_X_mul, h1, mul_one, Nat.add_sub_cancel] at *
        rw [h3 (List.cons_ne_nil _ _), add_comm]

/-- **N3 (the `u^{n-1}` coefficient).** -/
theorem capPoly_coeff_pred (E : Fin n → Fin n → A) (hn : 0 < n) :
    (capPoly E).coeff (n - 1) = ∑ b, E b b := by
  rw [capPoly, finsetSum_coeff, Finset.sum_eq_single (1 : Equiv.Perm (Fin n))]
  · rw [coeff_C_mul, Equiv.Perm.sign_one, Units.val_one, Int.cast_one, one_mul, capPolyσ]
    have hfac : ((List.finRange n).map fun b => C (E ((1 : Equiv.Perm (Fin n)) b) b) +
        if (1 : Equiv.Perm (Fin n)) b = b then X + C (algebraMap ℂ A (capShift n b)) else 0) =
        ((List.finRange n).map fun b => E b b + algebraMap ℂ A (capShift n b)).map fun y => X + C y := by
      rw [List.map_map]
      refine List.map_congr_left fun b _ => ?_
      simp only [Equiv.Perm.one_apply, ite_true, Function.comp_apply, C_add]
      abel
    have hne : ((List.finRange n).map fun b => E b b + algebraMap ℂ A (capShift n b)) ≠ [] := by
      simpa [List.map_eq_nil_iff, List.finRange_eq_nil_iff] using hn.ne'
    have := (prod_X_add_C_coeff ((List.finRange n).map fun b => E b b + algebraMap ℂ A (capShift n b))).2.2 hne
    rw [List.length_map, List.length_finRange] at this
    rw [hfac, this, ← Fin.sum_univ_def, Finset.sum_add_distrib, ← map_sum, sum_capShift, map_zero, add_zero]
  · intro σ _ hσ
    rw [coeff_C_mul, coeff_eq_zero_of_natDegree_lt, mul_zero]
    have := card_fixed_le σ hσ
    have := natDegree_capPolyσ_le E σ
    omega
  · simp

end PGLDecorated
