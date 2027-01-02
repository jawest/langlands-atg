import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Tactic.Ring

/-! The local change of basis in the proof of Theorem 20 (`paritytwins`) of
`jl-monodromy.tex`, §10. Two chains `u_j, v_j` (`0 ≤ j < k`) form a basis;
missing vectors are zero. The logarithm `J` shifts both chains, `A v_j = u_{j+2}`
and `A u_j = 0`. The shear `S u_j = u_j`, `S v_j = v_j + j d u_{j+1}` satisfies
`(J + d A) S = S J`, has inverse the shear with `-d`, and commutes with every
diagonal Frobenius of weight `j` on `u_j` and `j + 1` on `v_j`.

The identities hold over any commutative ring. Only the nontriviality
statements use a field of characteristic zero. -/

namespace ReductiveReciprocity.JLShear

variable {K M : Type*} [CommRing K] [AddCommGroup M] [Module K M] {k : ℕ}

/-- The even chain `u_j`, extended by zero for `j ≥ k`. -/
noncomputable def u (b : Basis (Fin k ⊕ Fin k) K M) (j : ℕ) : M :=
  if h : j < k then b (Sum.inl ⟨j, h⟩) else 0

/-- The odd chain `v_j`, extended by zero for `j ≥ k`. -/
noncomputable def v (b : Basis (Fin k ⊕ Fin k) K M) (j : ℕ) : M :=
  if h : j < k then b (Sum.inr ⟨j, h⟩) else 0

/-- The data of the proof: `J` shifts both chains, `A v_j = u_{j+2}`, `A u_j = 0`,
all with overflow zero. -/
structure Chains (b : Basis (Fin k ⊕ Fin k) K M) (J A : Module.End K M) : Prop where
  Ju : ∀ j, j < k → J (u b j) = u b (j + 1)
  Jv : ∀ j, j < k → J (v b j) = v b (j + 1)
  Au : ∀ j, j < k → A (u b j) = 0
  Av : ∀ j, j < k → A (v b j) = u b (j + 2)

/-- A Frobenius which is diagonal with weight `φ j` on `u_j` and `φ (j + 1)` on `v_j`. -/
structure DiagonalFrobenius (b : Basis (Fin k ⊕ Fin k) K M) (φ : ℕ → K)
    (F : Module.End K M) : Prop where
  Fu : ∀ j, j < k → F (u b j) = φ j • u b j
  Fv : ∀ j, j < k → F (v b j) = φ (j + 1) • v b j

section basic

variable (b : Basis (Fin k ⊕ Fin k) K M)

theorem u_of_ge {j : ℕ} (h : k ≤ j) : u b j = 0 := dif_neg (Nat.not_lt.2 h)

theorem v_of_ge {j : ℕ} (h : k ≤ j) : v b j = 0 := dif_neg (Nat.not_lt.2 h)

theorem u_fin (j : Fin k) : u b j = b (Sum.inl j) := dif_pos j.2

theorem v_fin (j : Fin k) : v b j = b (Sum.inr j) := dif_pos j.2

/-- The chain relations hold for every index, not only `j < k`. -/
theorem Chains.Ju' {b : Basis (Fin k ⊕ Fin k) K M} {J A : Module.End K M}
    (h : Chains b J A) (j : ℕ) : J (u b j) = u b (j + 1) := by
  by_cases hj : j < k
  · exact h.Ju j hj
  · rw [u_of_ge b (Nat.not_lt.1 hj), u_of_ge b (by omega), map_zero]

theorem Chains.Jv' {b : Basis (Fin k ⊕ Fin k) K M} {J A : Module.End K M}
    (h : Chains b J A) (j : ℕ) : J (v b j) = v b (j + 1) := by
  by_cases hj : j < k
  · exact h.Jv j hj
  · rw [v_of_ge b (Nat.not_lt.1 hj), v_of_ge b (by omega), map_zero]

theorem Chains.Au' {b : Basis (Fin k ⊕ Fin k) K M} {J A : Module.End K M}
    (h : Chains b J A) (j : ℕ) : A (u b j) = 0 := by
  by_cases hj : j < k
  · exact h.Au j hj
  · rw [u_of_ge b (Nat.not_lt.1 hj), map_zero]

theorem Chains.Av' {b : Basis (Fin k ⊕ Fin k) K M} {J A : Module.End K M}
    (h : Chains b J A) (j : ℕ) : A (v b j) = u b (j + 2) := by
  by_cases hj : j < k
  · exact h.Av j hj
  · rw [v_of_ge b (Nat.not_lt.1 hj), u_of_ge b (by omega), map_zero]

theorem DiagonalFrobenius.Fu' {b : Basis (Fin k ⊕ Fin k) K M} {φ : ℕ → K}
    {F : Module.End K M} (h : DiagonalFrobenius b φ F) (j : ℕ) :
    F (u b j) = φ j • u b j := by
  by_cases hj : j < k
  · exact h.Fu j hj
  · rw [u_of_ge b (Nat.not_lt.1 hj), map_zero, smul_zero]

theorem DiagonalFrobenius.Fv' {b : Basis (Fin k ⊕ Fin k) K M} {φ : ℕ → K}
    {F : Module.End K M} (h : DiagonalFrobenius b φ F) (j : ℕ) :
    F (v b j) = φ (j + 1) • v b j := by
  by_cases hj : j < k
  · exact h.Fv j hj
  · rw [v_of_ge b (Nat.not_lt.1 hj), map_zero, smul_zero]

end basic

section shear

variable (b : Basis (Fin k ⊕ Fin k) K M)

/-- The shear `S u_j = u_j`, `S v_j = v_j + j d u_{j+1}`. -/
noncomputable def shear (d : K) : Module.End K M :=
  b.constr K fun i => Sum.elim (fun j : Fin k => u b j)
    (fun j : Fin k => v b j + ((j : ℕ) * d) • u b ((j : ℕ) + 1)) i

theorem shear_u (d : K) (j : ℕ) : shear b d (u b j) = u b j := by
  by_cases hj : j < k
  · rw [show u b j = b (Sum.inl ⟨j, hj⟩) from dif_pos hj, shear, Basis.constr_basis]
    exact dif_pos hj
  · rw [u_of_ge b (Nat.not_lt.1 hj), map_zero]

theorem shear_v (d : K) (j : ℕ) :
    shear b d (v b j) = v b j + ((j : K) * d) • u b (j + 1) := by
  by_cases hj : j < k
  · rw [show v b j = b (Sum.inr ⟨j, hj⟩) from dif_pos hj, shear, Basis.constr_basis]
    simp only [Sum.elim_inr]
    rw [← show v b j = b (Sum.inr ⟨j, hj⟩) from dif_pos hj]
  · rw [v_of_ge b (Nat.not_lt.1 hj), u_of_ge b (by omega), map_zero, smul_zero, add_zero]

/-- Shears compose additively in the parameter. -/
theorem shear_mul (d e : K) : shear b d * shear b e = shear b (d + e) := by
  refine b.ext fun i => ?_
  rcases i with j | j
  · rw [← u_fin, Module.End.mul_apply, shear_u, shear_u, shear_u]
  · rw [← v_fin, Module.End.mul_apply, shear_v, map_add, map_smul, shear_v, shear_u,
      shear_v, add_assoc, ← add_smul]
    congr 2
    ring

theorem shear_zero : shear b (0 : K) = 1 := by
  refine b.ext fun i => ?_
  rcases i with j | j
  · rw [← u_fin, shear_u, Module.End.one_apply]
  · rw [← v_fin, shear_v, mul_zero, zero_smul, add_zero, Module.End.one_apply]

/-- The shear as a linear automorphism; the inverse is the shear with `-d`. -/
noncomputable def shearEquiv (d : K) : M ≃ₗ[K] M where
  toLinearMap := shear b d
  invFun := shear b (-d)
  left_inv x := by
    change shear b (-d) (shear b d x) = x
    rw [← Module.End.mul_apply, shear_mul, neg_add_cancel, shear_zero, Module.End.one_apply]
  right_inv x := by
    change shear b d (shear b (-d) x) = x
    rw [← Module.End.mul_apply, shear_mul, add_neg_cancel, shear_zero, Module.End.one_apply]

@[simp] theorem shearEquiv_apply (d : K) (x : M) : shearEquiv b d x = shear b d x := rfl

theorem shearEquiv_symm_apply (d : K) (x : M) :
    (shearEquiv b d).symm x = shear b (-d) x := rfl

theorem shearEquiv_symm_u (d : K) (j : ℕ) : (shearEquiv b d).symm (u b j) = u b j :=
  shear_u b (-d) j

theorem shearEquiv_symm_v (d : K) (j : ℕ) :
    (shearEquiv b d).symm (v b j) = v b j - ((j : K) * d) • u b (j + 1) := by
  rw [shearEquiv_symm_apply, shear_v, mul_neg, neg_smul, sub_eq_add_neg]

variable {b}
variable {J A : Module.End K M}

/-- The intertwining identity `(J + d A) S = S J`. -/
theorem intertwine (h : Chains b J A) (d : K) :
    (J + d • A) * shear b d = shear b d * J := by
  refine b.ext fun i => ?_
  rcases i with j | j
  · rw [← u_fin]
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, shear_u,
      h.Ju', h.Au', smul_zero, add_zero]
  · rw [← v_fin]
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, shear_v,
      map_add, map_smul, h.Jv', h.Av', h.Ju', h.Au', smul_zero, add_zero]
    rw [show (j : ℕ) + 1 + 1 = (j : ℕ) + 2 by ring, add_assoc, ← add_smul, Nat.cast_succ]
    congr 2
    ring

/-- Equivalently, `J + d A = S J S⁻¹`. -/
theorem conj_eq (h : Chains b J A) (d : K) :
    J + d • A = (shearEquiv b d).conj J := by
  ext x
  rw [LinearEquiv.conj_apply_apply]
  change (J + d • A) x = shear b d (J (shear b (-d) x))
  rw [← Module.End.mul_apply (shear b d) J, ← intertwine h, Module.End.mul_apply,
    ← Module.End.mul_apply (shear b d), shear_mul, add_neg_cancel, shear_zero,
    Module.End.one_apply]

theorem intertwine_pow (h : Chains b J A) (d : K) (n : ℕ) :
    (J + d • A) ^ n * shear b d = shear b d * J ^ n := by
  induction n with
  | zero => rw [pow_zero, pow_zero, one_mul, mul_one]
  | succ n ih => rw [pow_succ, mul_assoc, intertwine h, ← mul_assoc, ih, mul_assoc, ← pow_succ]

theorem J_pow_v (h : Chains b J A) (n : ℕ) : (J ^ n) (v b 0) = v b n := by
  induction n with
  | zero => rw [pow_zero, Module.End.one_apply]
  | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, h.Jv']

/-- The complementary chain: the vectors `v_j + j d u_{j+1}` are obtained from
`v_0` by applying `J + d A`, and the chain stops after `k` steps. -/
theorem chain (h : Chains b J A) (d : K) (n : ℕ) :
    ((J + d • A) ^ n) (v b 0) = v b n + ((n : K) * d) • u b (n + 1) := by
  have h0 : shear b d (v b 0) = v b 0 := by
    rw [shear_v, Nat.cast_zero, zero_mul, zero_smul, add_zero]
  rw [← h0, ← Module.End.mul_apply, intertwine_pow h, Module.End.mul_apply, J_pow_v h, shear_v]

theorem chain_stop (h : Chains b J A) (d : K) : ((J + d • A) ^ k) (v b 0) = 0 := by
  rw [chain h, v_of_ge b le_rfl, u_of_ge b (Nat.le_succ k), smul_zero, add_zero]

/-- The Frobenius degrees are respected: `S F = F S` for every diagonal Frobenius
of weight `j` on `u_j` and `j + 1` on `v_j`. -/
theorem shear_frobenius {φ : ℕ → K} {F : Module.End K M} (hF : DiagonalFrobenius b φ F)
    (d : K) : shear b d * F = F * shear b d := by
  refine b.ext fun i => ?_
  rcases i with j | j
  · rw [← u_fin]
    simp only [Module.End.mul_apply, shear_u, hF.Fu', map_smul]
  · rw [← v_fin]
    simp only [Module.End.mul_apply, shear_v, hF.Fv', hF.Fu', map_add, map_smul, smul_add]
    rw [smul_comm (φ _)]

/-! Boundary indices `j = k - 1` and `j = k - 2`. -/

theorem shear_v_top (d : K) : shear b d (v b (k - 1)) = v b (k - 1) := by
  rw [shear_v, u_of_ge b (by omega), smul_zero, add_zero]

theorem shear_v_top_kernel (h : Chains b J A) (d : K) :
    (J + d • A) (shear b d (v b (k - 1))) = 0 := by
  rw [← Module.End.mul_apply, intertwine h, Module.End.mul_apply, h.Jv', v_of_ge b (by omega),
    map_zero]

theorem shear_v_second (hk : 2 ≤ k) (d : K) :
    shear b d (v b (k - 2)) = v b (k - 2) + (((k - 2 : ℕ) : K) * d) • u b (k - 1) := by
  rw [shear_v, show k - 2 + 1 = k - 1 by omega]

theorem shear_v_second_next (h : Chains b J A) (hk : 2 ≤ k) (d : K) :
    (J + d • A) (shear b d (v b (k - 2))) = shear b d (v b (k - 1)) := by
  rw [← Module.End.mul_apply, intertwine h, Module.End.mul_apply, h.Jv',
    show k - 2 + 1 = k - 1 by omega]

theorem A_v_second (h : Chains b J A) (hk : 2 ≤ k) : A (v b (k - 2)) = 0 := by
  rw [h.Av', u_of_ge b (by omega)]

theorem A_v_top (h : Chains b J A) : A (v b (k - 1)) = 0 := by
  rw [h.Av', u_of_ge b (by omega)]

/-! The hypotheses determine `J` and `A`, and they are satisfiable. -/

variable (b) in
/-- The standard shift on both chains. -/
noncomputable def stdJ : Module.End K M :=
  b.constr K fun i => Sum.elim (fun j : Fin k => u b ((j : ℕ) + 1))
    (fun j : Fin k => v b ((j : ℕ) + 1)) i

variable (b) in
/-- The standard `A`, with `A v_j = u_{j+2}` and `A u_j = 0`. -/
noncomputable def stdA : Module.End K M :=
  b.constr K fun i => Sum.elim (fun _ : Fin k => (0 : M))
    (fun j : Fin k => u b ((j : ℕ) + 2)) i

variable (b) in
theorem std_chains : Chains b (stdJ b) (stdA b) where
  Ju j hj := by
    rw [show u b j = b (Sum.inl ⟨j, hj⟩) from dif_pos hj, stdJ, Basis.constr_basis]; rfl
  Jv j hj := by
    rw [show v b j = b (Sum.inr ⟨j, hj⟩) from dif_pos hj, stdJ, Basis.constr_basis]; rfl
  Au j hj := by
    rw [show u b j = b (Sum.inl ⟨j, hj⟩) from dif_pos hj, stdA, Basis.constr_basis]; rfl
  Av j hj := by
    rw [show v b j = b (Sum.inr ⟨j, hj⟩) from dif_pos hj, stdA, Basis.constr_basis]; rfl

theorem Chains.eq_std (h : Chains b J A) : J = stdJ b ∧ A = stdA b := by
  constructor
  · refine b.ext fun i => ?_
    rcases i with j | j
    · rw [← u_fin, h.Ju', (std_chains b).Ju']
    · rw [← v_fin, h.Jv', (std_chains b).Jv']
  · refine b.ext fun i => ?_
    rcases i with j | j
    · rw [← u_fin, h.Au', (std_chains b).Au']
    · rw [← v_fin, h.Av', (std_chains b).Av']

variable (b) in
/-- The standard diagonal Frobenius with weights `φ j` on `u_j` and `φ (j + 1)` on `v_j`. -/
noncomputable def stdFrob (φ : ℕ → K) : Module.End K M :=
  b.constr K fun i => Sum.elim (fun j : Fin k => φ j • b (Sum.inl j))
    (fun j : Fin k => φ ((j : ℕ) + 1) • b (Sum.inr j)) i

variable (b) in
theorem std_frobenius (φ : ℕ → K) : DiagonalFrobenius b φ (stdFrob b φ) where
  Fu j hj := by
    rw [show u b j = b (Sum.inl ⟨j, hj⟩) from dif_pos hj, stdFrob, Basis.constr_basis]; rfl
  Fv j hj := by
    rw [show v b j = b (Sum.inr ⟨j, hj⟩) from dif_pos hj, stdFrob, Basis.constr_basis]; rfl

/-! Nontriviality. -/

theorem smul_u_eq_zero_iff [Nontrivial K] {c : K} {j : ℕ} (hj : j < k) :
    c • u b j = 0 ↔ c = 0 := by
  constructor
  · intro e
    have := congrArg (fun x => b.repr x (Sum.inl ⟨j, hj⟩)) e
    simpa [u, hj] using this
  · rintro rfl
    rw [zero_smul]

theorem A_ne_zero [Nontrivial K] (h : Chains b J A) (hk : 3 ≤ k) : A ≠ 0 := by
  intro e
  have h1 := h.Av' 0
  rw [e, LinearMap.zero_apply, zero_add] at h1
  have := (smul_u_eq_zero_iff (b := b) (c := 1) (j := 2) (by omega)).1
    (by rw [one_smul]; exact h1.symm)
  exact one_ne_zero this

end shear

section field

variable {K M : Type*} [Field K] [CharZero K] [AddCommGroup M] [Module K M] {k : ℕ}
variable {b : Basis (Fin k ⊕ Fin k) K M} {J A : Module.End K M}

/-- In characteristic zero the correction is nonzero at every interior index
`1 ≤ j ≤ k - 2` when `d ≠ 0`. -/
theorem shear_v_ne (d : K) (hd : d ≠ 0) {j : ℕ} (hj : 1 ≤ j) (hjk : j + 1 < k) :
    shear b d (v b j) ≠ v b j := by
  rw [shear_v, Ne, add_eq_left, smul_u_eq_zero_iff hjk]
  exact mul_ne_zero (Nat.cast_ne_zero.2 (by omega)) hd

/-- **Theorem 20, local change of basis.** For `k ≥ 3` over a field of
characteristic zero, the shear `S` is a linear automorphism with
`S u_j = u_j`, `S v_j = v_j + j d u_{j+1}`, inverse `v_j ↦ v_j - j d u_{j+1}`,
`(J + d A) S = S J`, and `S` commutes with every diagonal Frobenius of
weight `j` on `u_j` and `j + 1` on `v_j`. The perturbation `A` is nonzero,
and `S ≠ 1` exactly when `d ≠ 0`. -/
theorem theorem20_local_shear (h : Chains b J A) (hk : 3 ≤ k) (d : K) :
    ∃ S : M ≃ₗ[K] M,
      (∀ j, S (u b j) = u b j) ∧
      (∀ j, S (v b j) = v b j + ((j : K) * d) • u b (j + 1)) ∧
      (∀ j, S.symm (u b j) = u b j) ∧
      (∀ j, S.symm (v b j) = v b j - ((j : K) * d) • u b (j + 1)) ∧
      (J + d • A) * S.toLinearMap = S.toLinearMap * J ∧
      (∀ (φ : ℕ → K) (F : Module.End K M), DiagonalFrobenius b φ F →
        S.toLinearMap * F = F * S.toLinearMap) ∧
      A ≠ 0 ∧
      (S = LinearEquiv.refl K M ↔ d = 0) := by
  refine ⟨shearEquiv b d, shear_u b d, shear_v b d, shearEquiv_symm_u b d,
    shearEquiv_symm_v b d, intertwine h d, fun φ F hF => shear_frobenius hF d,
    A_ne_zero h hk, ⟨fun e => ?_, fun e => ?_⟩⟩
  · by_contra hd
    apply shear_v_ne (b := b) d hd le_rfl (by omega : 1 + 1 < k)
    exact LinearEquiv.congr_fun e (v b 1)
  · subst e
    ext x
    change shear b 0 x = x
    rw [shear_zero, Module.End.one_apply]

end field

end ReductiveReciprocity.JLShear
