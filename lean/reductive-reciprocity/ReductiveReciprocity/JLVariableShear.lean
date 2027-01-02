import ReductiveReciprocity.JLShear
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! The two variable-coefficient chain calculations of
`research/reductive-reciprocity/INNER-SPEH-LOCAL-SPLITTING.md`.

Two chains `u_j, v_j` (`0 ≤ j < k`) form a basis, missing vectors are zero, and
`J` shifts both. Let `c : ℕ → K`; in the note `k = 2m` and `c j = a_{⌊j/2⌋}`.
Write `psum c j = c_0 + ⋯ + c_{j-1}`.

* Odd to even, `A v_j = c_j u_{j+2}`, `A u_j = 0`. The shear
  `v_j ↦ v_j + psum c j • u_{j+1}` always conjugates `J + A` to `J` and preserves
  Frobenius degrees. There is no endpoint condition.
* Even to odd, `A u_j = c_j v_j`, `A v_j = 0`. Then
  `(J + A)^k u_0 = psum c k • v_{k-1}`. So `psum c k = 0` if `J + A` is conjugate
  to `J` by any linear automorphism. Conversely, if `psum c k = 0`, the shear
  `u_j ↦ u_j + psum c j • v_{j-1}` works and preserves Frobenius degrees. For
  `c j = a_{⌊j/2⌋}` we have `psum c (2m) = 2 ∑ a_i`. -/

namespace ReductiveReciprocity.JLVariableShear

open JLShear Finset

variable {K M : Type*} [CommRing K] [AddCommGroup M] [Module K M] {k : ℕ}

/-- `J` shifts both chains, with overflow zero. -/
structure Shift (b : Basis (Fin k ⊕ Fin k) K M) (J : Module.End K M) : Prop where
  Ju : ∀ j, j < k → J (u b j) = u b (j + 1)
  Jv : ∀ j, j < k → J (v b j) = v b (j + 1)

/-- Added arrows from odd slots to even ones: `A v_j = c_j u_{j+2}`, `A u_j = 0`. -/
structure OddToEven (b : Basis (Fin k ⊕ Fin k) K M) (c : ℕ → K)
    (A : Module.End K M) : Prop where
  Au : ∀ j, j < k → A (u b j) = 0
  Av : ∀ j, j < k → A (v b j) = c j • u b (j + 2)

/-- Added arrows from even slots to odd ones: `A u_j = c_j v_j`, `A v_j = 0`. -/
structure EvenToOdd (b : Basis (Fin k ⊕ Fin k) K M) (c : ℕ → K)
    (A : Module.End K M) : Prop where
  Au : ∀ j, j < k → A (u b j) = c j • v b j
  Av : ∀ j, j < k → A (v b j) = 0

/-- Partial sums `psum c j = c_0 + ⋯ + c_{j-1}`: `b_0 = 0`, `b_{j+1} = b_j + c_j`. -/
def psum (c : ℕ → K) (j : ℕ) : K := ∑ i ∈ range j, c i

/-- The coefficients of the note, `c_j = a_{⌊j/2⌋}`. -/
def pairList (a : ℕ → K) (j : ℕ) : K := a (j / 2)

theorem psum_zero (c : ℕ → K) : psum c 0 = 0 := sum_range_zero c

theorem psum_succ (c : ℕ → K) (j : ℕ) : psum c (j + 1) = psum c j + c j := sum_range_succ c j

theorem psum_pairList (a : ℕ → K) (m : ℕ) :
    psum (pairList a) (2 * m) = 2 * ∑ i ∈ range m, a i := by
  induction m with
  | zero => rw [Nat.mul_zero, psum_zero, sum_range_zero, mul_zero]
  | succ m ih =>
    rw [show 2 * (m + 1) = 2 * m + 1 + 1 by ring, psum_succ, psum_succ, ih, sum_range_succ,
      pairList, pairList, show 2 * m / 2 = m by omega, show (2 * m + 1) / 2 = m by omega]
    ring

section basic

variable {b : Basis (Fin k ⊕ Fin k) K M} {J A : Module.End K M} {c : ℕ → K}

theorem Shift.Ju' (h : Shift b J) (j : ℕ) : J (u b j) = u b (j + 1) := by
  by_cases hj : j < k
  · exact h.Ju j hj
  · rw [u_of_ge b (Nat.not_lt.1 hj), u_of_ge b (by omega), map_zero]

theorem Shift.Jv' (h : Shift b J) (j : ℕ) : J (v b j) = v b (j + 1) := by
  by_cases hj : j < k
  · exact h.Jv j hj
  · rw [v_of_ge b (Nat.not_lt.1 hj), v_of_ge b (by omega), map_zero]

theorem OddToEven.Au' (h : OddToEven b c A) (j : ℕ) : A (u b j) = 0 := by
  by_cases hj : j < k
  · exact h.Au j hj
  · rw [u_of_ge b (Nat.not_lt.1 hj), map_zero]

theorem OddToEven.Av' (h : OddToEven b c A) (j : ℕ) : A (v b j) = c j • u b (j + 2) := by
  by_cases hj : j < k
  · exact h.Av j hj
  · rw [v_of_ge b (Nat.not_lt.1 hj), u_of_ge b (by omega), map_zero, smul_zero]

theorem EvenToOdd.Au' (h : EvenToOdd b c A) (j : ℕ) : A (u b j) = c j • v b j := by
  by_cases hj : j < k
  · exact h.Au j hj
  · rw [u_of_ge b (Nat.not_lt.1 hj), v_of_ge b (Nat.not_lt.1 hj), map_zero, smul_zero]

theorem EvenToOdd.Av' (h : EvenToOdd b c A) (j : ℕ) : A (v b j) = 0 := by
  by_cases hj : j < k
  · exact h.Av j hj
  · rw [v_of_ge b (Nat.not_lt.1 hj), map_zero]

theorem Shift.pow_u (h : Shift b J) (n j : ℕ) : (J ^ n) (u b j) = u b (j + n) := by
  induction n with
  | zero => rw [pow_zero, Module.End.one_apply, Nat.add_zero]
  | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, h.Ju', Nat.add_assoc]

theorem Shift.pow_v (h : Shift b J) (n j : ℕ) : (J ^ n) (v b j) = v b (j + n) := by
  induction n with
  | zero => rw [pow_zero, Module.End.one_apply, Nat.add_zero]
  | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, h.Jv', Nat.add_assoc]

/-- The unperturbed logarithm has `J^k = 0`. -/
theorem Shift.pow_length (h : Shift b J) : J ^ k = 0 := by
  refine b.ext fun i => ?_
  rcases i with j | j
  · rw [← u_fin, h.pow_u, u_of_ge b (by omega), LinearMap.zero_apply]
  · rw [← v_fin, h.pow_v, v_of_ge b (by omega), LinearMap.zero_apply]

theorem smul_v_eq_zero_iff [Nontrivial K] {x : K} {j : ℕ} (hj : j < k) :
    x • v b j = 0 ↔ x = 0 := by
  constructor
  · intro e
    have := congrArg (fun y => b.repr y (Sum.inr ⟨j, hj⟩)) e
    simpa [v, hj] using this
  · rintro rfl
    rw [zero_smul]

theorem pow_intertwine {N S T : Module.End K M} (h : N * S = S * T) (n : ℕ) :
    N ^ n * S = S * T ^ n :=
  ((SemiconjBy.pow_right (a := S) (x := T) (y := N) h.symm) n).symm

end basic

/-! ## Odd to even -/

section oddToEven

variable (b : Basis (Fin k ⊕ Fin k) K M)

/-- The shear `u_j ↦ u_j`, `v_j ↦ v_j + β_j u_{j+1}`. -/
noncomputable def shearOE (β : ℕ → K) : Module.End K M :=
  b.constr K fun i => Sum.elim (fun j : Fin k => u b j)
    (fun j : Fin k => v b j + β j • u b ((j : ℕ) + 1)) i

theorem shearOE_u (β : ℕ → K) (j : ℕ) : shearOE b β (u b j) = u b j := by
  by_cases hj : j < k
  · rw [show u b j = b (Sum.inl ⟨j, hj⟩) from dif_pos hj, shearOE, Basis.constr_basis]
    exact dif_pos hj
  · rw [u_of_ge b (Nat.not_lt.1 hj), map_zero]

theorem shearOE_v (β : ℕ → K) (j : ℕ) :
    shearOE b β (v b j) = v b j + β j • u b (j + 1) := by
  by_cases hj : j < k
  · rw [show v b j = b (Sum.inr ⟨j, hj⟩) from dif_pos hj, shearOE, Basis.constr_basis]
    simp only [Sum.elim_inr]
    rw [← show v b j = b (Sum.inr ⟨j, hj⟩) from dif_pos hj]
  · rw [v_of_ge b (Nat.not_lt.1 hj), u_of_ge b (by omega), map_zero, smul_zero, add_zero]

theorem shearOE_mul (β γ : ℕ → K) : shearOE b β * shearOE b γ = shearOE b (β + γ) := by
  refine b.ext fun i => ?_
  rcases i with j | j
  · rw [← u_fin, Module.End.mul_apply, shearOE_u, shearOE_u, shearOE_u]
  · rw [← v_fin, Module.End.mul_apply, shearOE_v, map_add, map_smul, shearOE_v, shearOE_u,
      shearOE_v, add_assoc, ← add_smul, Pi.add_apply, add_comm (β _)]

theorem shearOE_zero : shearOE b (0 : ℕ → K) = 1 := by
  refine b.ext fun i => ?_
  rcases i with j | j
  · rw [← u_fin, shearOE_u, Module.End.one_apply]
  · rw [← v_fin, shearOE_v, Pi.zero_apply, zero_smul, add_zero, Module.End.one_apply]

/-- The odd-to-even shear as an automorphism, with inverse the shear by `-β`. -/
noncomputable def shearOEEquiv (β : ℕ → K) : M ≃ₗ[K] M where
  toLinearMap := shearOE b β
  invFun := shearOE b (-β)
  left_inv x := by
    change shearOE b (-β) (shearOE b β x) = x
    rw [← Module.End.mul_apply, shearOE_mul, neg_add_cancel, shearOE_zero, Module.End.one_apply]
  right_inv x := by
    change shearOE b β (shearOE b (-β) x) = x
    rw [← Module.End.mul_apply, shearOE_mul, add_neg_cancel, shearOE_zero, Module.End.one_apply]

theorem shearOEEquiv_symm_v (β : ℕ → K) (j : ℕ) :
    (shearOEEquiv b β).symm (v b j) = v b j - β j • u b (j + 1) := by
  change shearOE b (-β) (v b j) = _
  rw [shearOE_v, Pi.neg_apply, neg_smul, sub_eq_add_neg]

variable {b}
variable {J A : Module.End K M} {c : ℕ → K}

/-- `(J + A) S = S J` as soon as `β_{j+1} = β_j + c_j`. -/
theorem intertwineOE (hJ : Shift b J) (hA : OddToEven b c A) {β : ℕ → K}
    (hβ : ∀ j, β (j + 1) = β j + c j) : (J + A) * shearOE b β = shearOE b β * J := by
  refine b.ext fun i => ?_
  rcases i with j | j
  · rw [← u_fin]
    simp only [Module.End.mul_apply, LinearMap.add_apply, shearOE_u, hJ.Ju', hA.Au', add_zero]
  · rw [← v_fin]
    simp only [Module.End.mul_apply, LinearMap.add_apply, shearOE_v, map_add, map_smul,
      hJ.Jv', hA.Av', hJ.Ju', hA.Au', smul_zero, add_zero]
    rw [show (j : ℕ) + 1 + 1 = (j : ℕ) + 2 by ring, add_assoc, ← add_smul, hβ, add_comm (c _)]

/-- Every odd-to-even shear preserves the Frobenius degrees. -/
theorem frobeniusOE {φ : ℕ → K} {F : Module.End K M} (hF : DiagonalFrobenius b φ F)
    (β : ℕ → K) : shearOE b β * F = F * shearOE b β := by
  refine b.ext fun i => ?_
  rcases i with j | j
  · rw [← u_fin]
    simp only [Module.End.mul_apply, shearOE_u, hF.Fu', map_smul]
  · rw [← v_fin]
    simp only [Module.End.mul_apply, shearOE_v, hF.Fv', hF.Fu', map_add, map_smul, smul_add]
    rw [smul_comm (φ _)]

/-- **Odd to even.** For every coefficient sequence the partial-sum shear gives a
Frobenius-preserving complementary chain `v_j + psum c j • u_{j+1}`. -/
theorem oddToEven_complementary (hJ : Shift b J) (hA : OddToEven b c A) :
    ∃ S : M ≃ₗ[K] M,
      (∀ j, S (u b j) = u b j) ∧
      (∀ j, S (v b j) = v b j + psum c j • u b (j + 1)) ∧
      (∀ j, S.symm (u b j) = u b j) ∧
      (∀ j, S.symm (v b j) = v b j - psum c j • u b (j + 1)) ∧
      (J + A) * S.toLinearMap = S.toLinearMap * J ∧
      (∀ (φ : ℕ → K) (F : Module.End K M), DiagonalFrobenius b φ F →
        S.toLinearMap * F = F * S.toLinearMap) ∧
      (∀ n, ((J + A) ^ n) (v b 0) = v b n + psum c n • u b (n + 1)) := by
  have hint := intertwineOE hJ hA (psum_succ c)
  refine ⟨shearOEEquiv b (psum c), shearOE_u b _, shearOE_v b _, shearOE_u b _,
    shearOEEquiv_symm_v b _, hint, fun φ F hF => frobeniusOE hF _, fun n => ?_⟩
  have h0 : shearOE b (psum c) (v b 0) = v b 0 := by
    rw [shearOE_v, psum_zero, zero_smul, add_zero]
  rw [← h0, ← Module.End.mul_apply, pow_intertwine hint, Module.End.mul_apply, hJ.pow_v,
    Nat.zero_add, shearOE_v]

theorem oddToEven_chain_stop (hJ : Shift b J) (hA : OddToEven b c A) :
    ((J + A) ^ k) (v b 0) = 0 := by
  obtain ⟨-, -, -, -, -, -, -, h⟩ := oddToEven_complementary hJ hA
  rw [h, v_of_ge b le_rfl, u_of_ge b (Nat.le_succ k), smul_zero, add_zero]

/-- The Theorem 20 shear is the constant-coefficient case: `psum (fun _ => d) j = j d`. -/
theorem shear_eq_shearOE (d : K) : shear b d = shearOE b (psum fun _ => d) := by
  refine b.ext fun i => ?_
  rcases i with j | j
  · rw [← u_fin, shear_u, shearOE_u]
  · rw [← v_fin, shear_v, shearOE_v, psum, sum_const, card_range, nsmul_eq_mul]

theorem Chains.oddToEven (h : Chains b J A) (d : K) :
    Shift b J ∧ OddToEven b (fun _ => d) (d • A) :=
  ⟨⟨h.Ju, h.Jv⟩, ⟨fun j hj => by rw [LinearMap.smul_apply, h.Au j hj, smul_zero],
    fun j hj => by rw [LinearMap.smul_apply, h.Av j hj]⟩⟩

end oddToEven

/-! ## Even to odd -/

section evenToOdd

variable (b : Basis (Fin k ⊕ Fin k) K M)

/-- The shear `u_j ↦ u_j + β_j v_{j-1}`, `v_j ↦ v_j`. (At `j = 0` natural subtraction
gives `v_0`; it is used only with `β_0 = 0`.) -/
noncomputable def shearEO (β : ℕ → K) : Module.End K M :=
  b.constr K fun i => Sum.elim (fun j : Fin k => u b j + β j • v b ((j : ℕ) - 1))
    (fun j : Fin k => v b j) i

theorem shearEO_u (β : ℕ → K) {j : ℕ} (hj : j < k) :
    shearEO b β (u b j) = u b j + β j • v b (j - 1) := by
  rw [show u b j = b (Sum.inl ⟨j, hj⟩) from dif_pos hj, shearEO, Basis.constr_basis]
  simp only [Sum.elim_inl]
  rw [← show u b j = b (Sum.inl ⟨j, hj⟩) from dif_pos hj]

theorem shearEO_u_of_ge (β : ℕ → K) {j : ℕ} (hj : k ≤ j) : shearEO b β (u b j) = 0 := by
  rw [u_of_ge b hj, map_zero]

theorem shearEO_v (β : ℕ → K) (j : ℕ) : shearEO b β (v b j) = v b j := by
  by_cases hj : j < k
  · rw [show v b j = b (Sum.inr ⟨j, hj⟩) from dif_pos hj, shearEO, Basis.constr_basis]
    exact dif_pos hj
  · rw [v_of_ge b (Nat.not_lt.1 hj), map_zero]

theorem shearEO_mul (β γ : ℕ → K) : shearEO b β * shearEO b γ = shearEO b (β + γ) := by
  refine b.ext fun i => ?_
  rcases i with j | j
  · rw [← u_fin, Module.End.mul_apply, shearEO_u b _ j.2, map_add, map_smul,
      shearEO_u b _ j.2, shearEO_v, shearEO_u b _ j.2, add_assoc, ← add_smul, Pi.add_apply,
      add_comm (β _)]
  · rw [← v_fin, Module.End.mul_apply, shearEO_v, shearEO_v, shearEO_v]

theorem shearEO_zero : shearEO b (0 : ℕ → K) = 1 := by
  refine b.ext fun i => ?_
  rcases i with j | j
  · rw [← u_fin, shearEO_u b _ j.2, Pi.zero_apply, zero_smul, add_zero, Module.End.one_apply]
  · rw [← v_fin, shearEO_v, Module.End.one_apply]

/-- The even-to-odd shear as an automorphism, with inverse the shear by `-β`. -/
noncomputable def shearEOEquiv (β : ℕ → K) : M ≃ₗ[K] M where
  toLinearMap := shearEO b β
  invFun := shearEO b (-β)
  left_inv x := by
    change shearEO b (-β) (shearEO b β x) = x
    rw [← Module.End.mul_apply, shearEO_mul, neg_add_cancel, shearEO_zero, Module.End.one_apply]
  right_inv x := by
    change shearEO b β (shearEO b (-β) x) = x
    rw [← Module.End.mul_apply, shearEO_mul, add_neg_cancel, shearEO_zero, Module.End.one_apply]

theorem shearEOEquiv_symm_u (β : ℕ → K) {j : ℕ} (hj : j < k) :
    (shearEOEquiv b β).symm (u b j) = u b j - β j • v b (j - 1) := by
  change shearEO b (-β) (u b j) = _
  rw [shearEO_u b _ hj, Pi.neg_apply, neg_smul, sub_eq_add_neg]

variable {b}
variable {J A : Module.End K M} {c : ℕ → K}

/-- The iterate on the first quotient vector:
`(J + A)^(n+1) u_0 = u_{n+1} + psum c (n+1) • v_n`. -/
theorem evenToOdd_pow_succ (hJ : Shift b J) (hA : EvenToOdd b c A) (n : ℕ) :
    ((J + A) ^ (n + 1)) (u b 0) = u b (n + 1) + psum c (n + 1) • v b n := by
  induction n with
  | zero =>
    rw [zero_add, pow_one, LinearMap.add_apply, hJ.Ju', hA.Au', psum_succ, psum_zero, zero_add,
      zero_add]
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, ih]
    simp only [LinearMap.add_apply, map_add, map_smul, hJ.Ju', hJ.Jv', hA.Au', hA.Av',
      smul_zero, add_zero]
    rw [add_assoc, add_comm (c (n + 1) • _), ← add_smul, ← psum_succ]

/-- **The obstruction.** `(J + A)^k u_0 = psum c k • v_{k-1}`. -/
theorem evenToOdd_pow_length (hJ : Shift b J) (hA : EvenToOdd b c A) (hk : 1 ≤ k) :
    ((J + A) ^ k) (u b 0) = psum c k • v b (k - 1) := by
  obtain ⟨n, rfl⟩ : ∃ n, k = n + 1 := ⟨k - 1, by omega⟩
  rw [evenToOdd_pow_succ hJ hA, u_of_ge b le_rfl, zero_add, Nat.add_sub_cancel]

/-- **Necessity.** If `J + A` is conjugate to `J` by any linear automorphism,
then `psum c k = 0`. No shape is imposed on the conjugating map. -/
theorem evenToOdd_obstruction [Nontrivial K] (hJ : Shift b J) (hA : EvenToOdd b c A)
    (hk : 1 ≤ k) (h : ∃ S : M ≃ₗ[K] M, (J + A) * S.toLinearMap = S.toLinearMap * J) :
    psum c k = 0 := by
  obtain ⟨S, hS⟩ := h
  have hN : ((J + A) ^ k) (u b 0) = 0 := by
    have := congrArg (fun T : Module.End K M => T (S.symm (u b 0))) (pow_intertwine hS k)
    simp only [Module.End.mul_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply,
      hJ.pow_length, LinearMap.zero_apply, map_zero] at this
    exact this
  rw [evenToOdd_pow_length hJ hA hk] at hN
  exact (smul_v_eq_zero_iff (by omega)).1 hN

/-- `(J + A) S = S J` when `β_0 = 0`, `β_{j+1} = β_j + c_j` and `β_k = 0`. -/
theorem intertwineEO (hJ : Shift b J) (hA : EvenToOdd b c A) {β : ℕ → K}
    (h0 : β 0 = 0) (hβ : ∀ j, β (j + 1) = β j + c j) (hk : β k = 0) :
    (J + A) * shearEO b β = shearEO b β * J := by
  refine b.ext fun i => ?_
  rcases i with ⟨j, hj⟩ | j
  · rw [← u_fin]
    simp only [Module.End.mul_apply, LinearMap.add_apply, shearEO_u b _ hj, map_add, map_smul,
      hJ.Ju', hA.Au', hA.Av', smul_zero, add_zero]
    have hlow : β j • J (v b (j - 1)) = β j • v b j := by
      rcases j with _ | j
      · rw [h0, zero_smul, zero_smul]
      · rw [Nat.add_sub_cancel, hJ.Jv']
    rw [hlow]
    rw [add_assoc, add_comm (c j • _), ← add_smul, ← hβ]
    by_cases hj1 : j + 1 < k
    · rw [shearEO_u b _ hj1, Nat.add_sub_cancel]
    · rw [show j + 1 = k by omega, hk, zero_smul, add_zero, u_of_ge b le_rfl, map_zero]
  · rw [← v_fin]
    simp only [Module.End.mul_apply, LinearMap.add_apply, shearEO_v, hJ.Jv', hA.Av', add_zero]

/-- The even-to-odd shear preserves the Frobenius degrees when `β_0 = 0`. -/
theorem frobeniusEO {φ : ℕ → K} {F : Module.End K M} (hF : DiagonalFrobenius b φ F)
    {β : ℕ → K} (h0 : β 0 = 0) : shearEO b β * F = F * shearEO b β := by
  refine b.ext fun i => ?_
  rcases i with ⟨j, hj⟩ | j
  · rw [← u_fin]
    simp only [Module.End.mul_apply, hF.Fu', map_smul, shearEO_u b _ hj, map_add, smul_add]
    rcases j with _ | j
    · simp [h0]
    · rw [Nat.add_sub_cancel, hF.Fv', smul_comm (φ _)]
  · rw [← v_fin]
    simp only [Module.End.mul_apply, shearEO_v, hF.Fv', map_smul]

/-- **Sufficiency.** If `psum c k = 0`, the partial-sum shear gives a
Frobenius-preserving complementary chain `u_j + psum c j • v_{j-1}`. -/
theorem evenToOdd_complementary (hJ : Shift b J) (hA : EvenToOdd b c A) (hsum : psum c k = 0) :
    ∃ S : M ≃ₗ[K] M,
      (∀ j, j < k → S (u b j) = u b j + psum c j • v b (j - 1)) ∧
      (∀ j, S (v b j) = v b j) ∧
      (∀ j, j < k → S.symm (u b j) = u b j - psum c j • v b (j - 1)) ∧
      (J + A) * S.toLinearMap = S.toLinearMap * J ∧
      ∀ (φ : ℕ → K) (F : Module.End K M), DiagonalFrobenius b φ F →
        S.toLinearMap * F = F * S.toLinearMap :=
  ⟨shearEOEquiv b (psum c), fun _ hj => shearEO_u b _ hj, shearEO_v b _,
    fun _ hj => shearEOEquiv_symm_u b _ hj,
    intertwineEO hJ hA (psum_zero c) (psum_succ c) hsum,
    fun _ _ hF => frobeniusEO hF (psum_zero c)⟩

end evenToOdd

/-! ## The lists of the note: length `2m`, `c_j = a_{⌊j/2⌋}` -/

section lists

variable {K M : Type*} [Field K] [CharZero K] [AddCommGroup M] [Module K M] {m : ℕ}
variable {b : Basis (Fin (2 * m) ⊕ Fin (2 * m)) K M} {J A : Module.End K M}

omit [CharZero K] in
/-- **Odd to even, lists.** Adding `v_j ↦ a_{⌊j/2⌋} u_{j+2}` always admits the
Frobenius-preserving complementary chain, with `b_0 = 0`, `b_{j+1} = b_j + a_{⌊j/2⌋}`. -/
theorem inner_speh_odd_to_even (a : ℕ → K) (hJ : Shift b J)
    (hA : OddToEven b (pairList a) A) :
    ∃ S : M ≃ₗ[K] M,
      (∀ j, S (u b j) = u b j) ∧
      (∀ j, S (v b j) = v b j + psum (pairList a) j • u b (j + 1)) ∧
      (J + A) * S.toLinearMap = S.toLinearMap * J ∧
      ∀ (φ : ℕ → K) (F : Module.End K M), DiagonalFrobenius b φ F →
        S.toLinearMap * F = F * S.toLinearMap := by
  obtain ⟨S, h1, h2, -, -, h5, h6, -⟩ := oddToEven_complementary hJ hA
  exact ⟨S, h1, h2, h5, h6⟩

omit [CharZero K] in
/-- The `2m`-th power on `u_0`: `(J + A)^(2m) u_0 = (2 ∑ a_i) v_{2m-1}`. -/
theorem inner_speh_even_to_odd_pow (a : ℕ → K) (hm : 1 ≤ m) (hJ : Shift b J)
    (hA : EvenToOdd b (pairList a) A) :
    ((J + A) ^ (2 * m)) (u b 0) = (2 * ∑ i ∈ range m, a i) • v b (2 * m - 1) := by
  rw [evenToOdd_pow_length hJ hA (by omega), psum_pairList]

/-- **Even to odd, lists.** In characteristic zero, for `m ≥ 1`, the following are
equivalent: `∑ a_i = 0`; a Frobenius-preserving complementary chain
`u_j + b_j v_{j-1}` exists; `J + A` is conjugate to `J` by some linear
automorphism; `(J + A)^(2m) u_0 = 0`. -/
theorem inner_speh_even_to_odd (a : ℕ → K) (hm : 1 ≤ m) (hJ : Shift b J)
    (hA : EvenToOdd b (pairList a) A) :
    ((∑ i ∈ range m, a i = 0) ↔
      ∃ S : M ≃ₗ[K] M,
        (∀ j, j < 2 * m → S (u b j) = u b j + psum (pairList a) j • v b (j - 1)) ∧
        (∀ j, S (v b j) = v b j) ∧
        (J + A) * S.toLinearMap = S.toLinearMap * J ∧
        ∀ (φ : ℕ → K) (F : Module.End K M), DiagonalFrobenius b φ F →
          S.toLinearMap * F = F * S.toLinearMap) ∧
    ((∑ i ∈ range m, a i = 0) ↔
      ∃ S : M ≃ₗ[K] M, (J + A) * S.toLinearMap = S.toLinearMap * J) ∧
    ((∑ i ∈ range m, a i = 0) ↔ ((J + A) ^ (2 * m)) (u b 0) = 0) := by
  have two : (2 : K) ≠ 0 := by simp
  have key : ∑ i ∈ range m, a i = 0 ↔ psum (pairList a) (2 * m) = 0 := by
    rw [psum_pairList, mul_eq_zero, or_iff_right two]
  have suff : ∑ i ∈ range m, a i = 0 → ∃ S : M ≃ₗ[K] M,
      (∀ j, j < 2 * m → S (u b j) = u b j + psum (pairList a) j • v b (j - 1)) ∧
      (∀ j, S (v b j) = v b j) ∧
      (J + A) * S.toLinearMap = S.toLinearMap * J ∧
      ∀ (φ : ℕ → K) (F : Module.End K M), DiagonalFrobenius b φ F →
        S.toLinearMap * F = F * S.toLinearMap := fun hs => by
    obtain ⟨S, h1, h2, -, h4, h5⟩ := evenToOdd_complementary hJ hA (key.1 hs)
    exact ⟨S, h1, h2, h4, h5⟩
  have nec : (∃ S : M ≃ₗ[K] M, (J + A) * S.toLinearMap = S.toLinearMap * J) →
      ∑ i ∈ range m, a i = 0 := fun h =>
    key.2 (evenToOdd_obstruction hJ hA (by omega) h)
  refine ⟨⟨suff, fun ⟨S, _, _, hS, _⟩ => nec ⟨S, hS⟩⟩,
    ⟨fun hs => (suff hs).imp fun S hS => hS.2.2.1, nec⟩, ?_⟩
  rw [evenToOdd_pow_length hJ hA (by omega), smul_v_eq_zero_iff (by omega)]
  exact key

end lists

end ReductiveReciprocity.JLVariableShear
