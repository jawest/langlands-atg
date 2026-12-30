import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Tactic.Ring

/-!
# Trace reconstruction for prime-power split special linear packets

Finite algebra behind Propositions 2.1 and 2.2 of
*Alternating commutator forms and cuspidal multiplicities for split SL*.
The count section verifies the product recurrence and its numerical values.
All coefficient fields with nonzero matrix size in the field are allowed.
-/

namespace ReductiveReciprocity.PrimePower

section Pairing

variable {K M I : Type*} [Field K] [AddCommGroup M] [Module K M] [Fintype I]
variable (a : I → M) (e : I → M →ₗ[K] K) {d : K}

/-- Evaluation of a linear combination against a diagonal family of functionals. -/
theorem eval_sum (diag : ∀ i, e i (a i) = d)
    (off : ∀ i j, i ≠ j → e j (a i) = 0) (c : I → K) (j : I) :
    e j (∑ i, c i • a i) = c j * d := by
  rw [map_sum, Finset.sum_eq_single_of_mem j (Finset.mem_univ j)]
  · rw [map_smul, diag, smul_eq_mul]
  · intro i _ hij
    rw [map_smul, off i j hij, smul_zero]

/-- Orthogonality against the functionals already gives linear independence. -/
theorem independent_of_pairing (hd : d ≠ 0) (diag : ∀ i, e i (a i) = d)
    (off : ∀ i j, i ≠ j → e j (a i) = 0) : LinearIndependent K a := by
  apply Fintype.linearIndependent_iff.mpr
  intro c hc j
  have h := eval_sum a e diag off c j
  rw [hc, map_zero] at h
  exact (mul_eq_zero.mp h.symm).resolve_right hd

/-- The size hypothesis upgrades independence to a basis. -/
theorem basis_of_pairing [Nonempty I] (hd : d ≠ 0)
    (diag : ∀ i, e i (a i) = d) (off : ∀ i j, i ≠ j → e j (a i) = 0)
    (size : Fintype.card I = Module.finrank K M) :
    ∃ b : Basis I K M, ⇑b = a := by
  refine ⟨basisOfLinearIndependentOfCardEqFinrank
    (independent_of_pairing a e hd diag off) size, ?_⟩
  exact coe_basisOfLinearIndependentOfCardEqFinrank _ _

/-- Reconstruction from scaled dual coordinates. No basis is assumed as input. -/
theorem reconstruct [Nonempty I] (hd : d ≠ 0)
    (diag : ∀ i, e i (a i) = d) (off : ∀ i j, i ≠ j → e j (a i) = 0)
    (size : Fintype.card I = Module.finrank K M) (x : M) :
    x = ∑ i, (e i x / d) • a i := by
  obtain ⟨b, hb⟩ := basis_of_pairing a e hd diag off size
  have hsum := b.sum_repr x
  rw [hb] at hsum
  refine hsum.symm.trans (Finset.sum_congr rfl ?_)
  intro j _
  have h := eval_sum a e diag off (fun i => b.repr x i) j
  rw [hsum] at h
  rw [h, mul_div_cancel_right₀ _ hd]

end Pairing

section Matrices

variable {K N I : Type*} [Field K] [Fintype N] [DecidableEq N] [Fintype I]
variable (A : I → (Matrix N N K)ˣ)

/-- The right-hand trace pairing with an inverse, as a linear functional. -/
def traceTest (U : (Matrix N N K)ˣ) : Matrix N N K →ₗ[K] K :=
  (Matrix.traceLinearMap N K K).comp (LinearMap.mulRight K (↑(U⁻¹) : Matrix N N K))

theorem traceTest_apply (U : (Matrix N N K)ˣ) (X : Matrix N N K) :
    traceTest U X = Matrix.trace (X * (↑(U⁻¹) : Matrix N N K)) := rfl

theorem traceTest_diag (U : (Matrix N N K)ˣ) :
    traceTest U U.val = (Fintype.card N : K) := by
  rw [traceTest_apply, Units.mul_inv, Matrix.trace_one]

/-- Off-diagonal orthogonality of a family of invertible matrices. -/
def OrthogonalTraces : Prop :=
  ∀ i j, i ≠ j → Matrix.trace ((A i).val * ((A j)⁻¹).val) = 0

theorem matrix_basis [Nonempty I] (hn : (Fintype.card N : K) ≠ 0)
    (size : Fintype.card I = Fintype.card N ^ 2) (off : OrthogonalTraces A) :
    ∃ b : Basis I K (Matrix N N K), ⇑b = fun i => (A i).val := by
  apply basis_of_pairing (fun i => (A i).val) (fun j => traceTest (A j)) hn
    (fun i => traceTest_diag (A i)) off
  rw [Module.finrank_matrix, Module.finrank_self, mul_one, size, sq]

/-- Full trace-dual expansion, with no independence or spanning hypothesis. -/
theorem matrix_reconstruct [Nonempty I] (hn : (Fintype.card N : K) ≠ 0)
    (size : Fintype.card I = Fintype.card N ^ 2) (off : OrthogonalTraces A)
    (X : Matrix N N K) :
    X = ∑ i, (Matrix.trace (X * ((A i)⁻¹).val) / (Fintype.card N : K)) • (A i).val := by
  apply reconstruct (fun i => (A i).val) (fun j => traceTest (A j)) hn
    (fun i => traceTest_diag (A i)) off _ X
  rw [Module.finrank_matrix, Module.finrank_self, mul_one, size, sq]

/-- Only the identity coordinate can survive the stated zero tests. -/
theorem matrix_scalar (hn : (Fintype.card N : K) ≠ 0)
    (size : Fintype.card I = Fintype.card N ^ 2) (off : OrthogonalTraces A)
    (o : I) (h₀ : A o = 1) (X : Matrix N N K)
    (vanish : ∀ i, i ≠ o → Matrix.trace (X * ((A i)⁻¹).val) = 0) :
    X = (Matrix.trace X / (Fintype.card N : K)) • (1 : Matrix N N K) := by
  letI : Nonempty I := ⟨o⟩
  refine (matrix_reconstruct A hn size off X).trans ?_
  rw [Finset.sum_eq_single_of_mem o (Finset.mem_univ o)]
  · simp [h₀]
  · intro i _ hi
    rw [vanish i hi, zero_div, zero_smul]

end Matrices

section Projective

variable (N K : Type*) [Fintype N] [DecidableEq N] [Field K]

/-- The invertible scalar matrices, with a nonzero scalar witness. -/
def scalarUnits : Subgroup (Matrix N N K)ˣ where
  carrier := {X | ∃ c : K, c ≠ 0 ∧ X.val = c • (1 : Matrix N N K)}
  one_mem' := ⟨1, one_ne_zero, (one_smul K _).symm⟩
  mul_mem' := by
    rintro X Y ⟨a, ha, hX⟩ ⟨b, hb, hY⟩
    refine ⟨a * b, mul_ne_zero ha hb, ?_⟩
    rw [Units.val_mul, hX, hY, Matrix.smul_mul, one_mul, mul_smul]
  inv_mem' := by
    rintro X ⟨a, ha, hX⟩
    refine ⟨a⁻¹, inv_ne_zero ha, ?_⟩
    have hx := X.mul_inv
    rw [hX, Matrix.smul_mul, one_mul] at hx
    exact (inv_smul_smul₀ ha (X⁻¹).val).symm.trans (congrArg (a⁻¹ • ·) hx)

instance scalarUnits_normal : (scalarUnits N K).Normal where
  conj_mem := by
    rintro X ⟨a, ha, hX⟩ Y
    refine ⟨a, ha, ?_⟩
    rw [Units.val_mul, Units.val_mul, hX, Matrix.mul_smul, mul_one,
      Matrix.smul_mul, Units.mul_inv]

/-- The projective group is the quotient of matrix units by invertible scalars. -/
abbrev Projective := (Matrix N N K)ˣ ⧸ scalarUnits N K

/-- The actual quotient map, with no linear lifting assumption on representations. -/
def project : (Matrix N N K)ˣ →* Projective N K :=
  QuotientGroup.mk' (scalarUnits N K)

variable {N K}

theorem project_surjective : Function.Surjective (project N K) :=
  QuotientGroup.mk'_surjective _

/-- Trace vanishing is independent of the chosen matrix representative. -/
theorem trace_zero_of_project_eq {X Y : (Matrix N N K)ˣ}
    (heq : project N K X = project N K Y) (hY : Matrix.trace Y.val = 0) :
    Matrix.trace X.val = 0 := by
  have hmem : X / Y ∈ scalarUnits N K := QuotientGroup.eq_iff_div_mem.mp heq
  obtain ⟨a, _, ha⟩ := hmem
  have h := congrArg Units.val (div_mul_cancel X Y)
  rw [Units.val_mul, ha, Matrix.smul_mul, one_mul] at h
  rw [← h, Matrix.trace_smul, hY, smul_zero]

/-- Every invertible scalar matrix has trivial projective image. -/
theorem project_scalar [Nonempty N] {X : (Matrix N N K)ˣ} {a : K}
    (h : X.val = a • (1 : Matrix N N K)) : project N K X = 1 := by
  apply (QuotientGroup.eq_one_iff (N := scalarUnits N K) X).mpr
  refine ⟨a, ?_, h⟩
  intro ha
  exact X.ne_zero (by rw [h, ha, zero_smul])

end Projective

section Factorization

variable {K N Γ P : Type*} [Field K] [Fintype N] [DecidableEq N]
  [Group Γ] [Group P]
variable (q : Γ →* P) (V : Subgroup P) (ρ : Γ →* Projective N K)

/-- Only one trace-zero representative is required for each relevant group element. -/
def TranslationTraceZero : Prop :=
  ∀ g : Γ, q g ∈ V → q g ≠ 1 →
    ∃ X : (Matrix N N K)ˣ, project N K X = ρ g ∧ Matrix.trace X.val = 0

/-- Pull the single-representative assumption back to a ratio of arbitrary lifts. -/
theorem trace_ratio (hz : TranslationTraceZero q V ρ)
    {g h : Γ} (hg : q g ∈ V) (hh : q h ∈ V) (hne : q g ≠ q h)
    {X Y : (Matrix N N K)ˣ} (hx : project N K X = ρ g) (hy : project N K Y = ρ h) :
    Matrix.trace (X.val * (Y⁻¹).val) = 0 := by
  have hmem : q (g * h⁻¹) ∈ V := by
    rw [map_mul, map_inv]
    exact V.mul_mem hg (V.inv_mem hh)
  have hnot : q (g * h⁻¹) ≠ 1 := by
    rw [map_mul, map_inv, Ne, mul_inv_eq_one]
    exact hne
  obtain ⟨Z, hZ, htr⟩ := hz _ hmem hnot
  apply trace_zero_of_project_eq (X := X * Y⁻¹) _ htr
  rw [map_mul, map_inv, hx, hy, hZ, map_mul, map_inv]

/-- Choose a set-theoretic system of representatives normalized at the identity. -/
theorem normalized_lifts (hq : Function.Surjective q) :
    ∃ (g : V → Γ) (A : V → (Matrix N N K)ˣ),
      (∀ i : V, q (g i) = i.val) ∧ (∀ i : V, project N K (A i) = ρ (g i)) ∧ A 1 = 1 := by
  classical
  have h : ∀ i : V, ∃ (g : Γ) (A : (Matrix N N K)ˣ),
      q g = i.val ∧ project N K A = ρ g ∧ (i = 1 → A = 1) := by
    intro i
    by_cases hi : i = 1
    · subst i
      exact ⟨1, 1, map_one q, by rw [map_one, map_one], fun _ => rfl⟩
    obtain ⟨g, hg⟩ := hq i.val
    obtain ⟨A, hA⟩ := project_surjective (ρ g)
    exact ⟨g, A, hg, hA, fun h1 => (hi h1).elim⟩
  choose g A hg hA h1 using h
  exact ⟨g, A, hg, hA, h1 1 rfl⟩

/-- Proposition 2.2, kernel step. The ambient groups and quotient can be infinite.
Only the subgroup V has a prescribed finite order. -/
theorem ker_le_of_trace_zero [Fintype V] [Nonempty N] (hq : Function.Surjective q)
    (hn : (Fintype.card N : K) ≠ 0) (size : Fintype.card V = Fintype.card N ^ 2)
    (hz : TranslationTraceZero q V ρ) : q.ker ≤ ρ.ker := by
  obtain ⟨g, A, hg, hA, h1⟩ := normalized_lifts q V ρ hq
  have hv (i : V) : q (g i) ∈ V := (hg i).symm ▸ i.property
  have off : OrthogonalTraces A := by
    intro i j hij
    exact trace_ratio q V ρ hz (hv i) (hv j)
      (fun h => hij (Subtype.ext ((hg i).symm.trans (h.trans (hg j))))) (hA i) (hA j)
  intro x hx
  have hqx := MonoidHom.mem_ker.mp hx
  obtain ⟨X, hX⟩ := project_surjective (ρ x)
  have vanish : ∀ i : V, i ≠ 1 → Matrix.trace (X.val * ((A i)⁻¹).val) = 0 := by
    intro i hi
    have hxv : q x ∈ V := by rw [hqx]; exact V.one_mem
    apply trace_ratio q V ρ hz hxv (hv i) _ hX (hA i)
    intro he
    apply hi
    exact Subtype.ext ((hg i).symm.trans (he.symm.trans hqx))
  exact MonoidHom.mem_ker.mpr (hX.symm.trans
    (project_scalar (matrix_scalar A hn size off 1 h1 X.val vanish)))

/-- Unique factorization of the projective representation through the prescribed quotient. -/
theorem factor_of_trace_zero [Fintype V] [Nonempty N] (hq : Function.Surjective q)
    (hn : (Fintype.card N : K) ≠ 0) (size : Fintype.card V = Fintype.card N ^ 2)
    (hz : TranslationTraceZero q V ρ) :
    ∃! τ : P →* Projective N K, τ.comp q = ρ := by
  let hker := ker_le_of_trace_zero q V ρ hq hn size hz
  let τ := q.liftOfSurjective hq ⟨ρ, hker⟩
  have hτ : τ.comp q = ρ :=
    q.liftOfRightInverse_comp (Function.surjInv hq) (Function.rightInverse_surjInv hq)
      ⟨ρ, hker⟩
  exact ⟨τ, hτ, fun σ hσ => (MonoidHom.cancel_right hq).mp (hσ.trans hτ.symm)⟩

/-- A nonidentity translation cannot have trivial projective image. -/
theorem ker_on_translations (hn : (Fintype.card N : K) ≠ 0)
    (hz : TranslationTraceZero q V ρ) {x : Γ} (hv : q x ∈ V) (hx : ρ x = 1) :
    q x = 1 := by
  by_contra hne
  obtain ⟨X, hX, htr⟩ := hz x hv hne
  have hproj : project N K 1 = project N K X :=
    (map_one _).trans (hX.trans hx).symm
  have hz1 := trace_zero_of_project_eq hproj htr
  rw [Units.val_one, Matrix.trace_one] at hz1
  exact hn hz1

/-- In the inversion extension it suffices to exhibit one non-involutory translation inverted by
every element outside V. The kernel is exactly the prescribed kernel. -/
theorem ker_eq_of_inversion [Fintype V] [Nonempty N] (hq : Function.Surjective q)
    (hn : (Fintype.card N : K) ≠ 0) (size : Fintype.card V = Fintype.card N ^ 2)
    (hz : TranslationTraceZero q V ρ) (v : P) (hv : v ∈ V) (hmoved : v⁻¹ ≠ v)
    (hinv : ∀ y : P, y ∉ V → y * v * y⁻¹ = v⁻¹) :
    ρ.ker = q.ker := by
  refine le_antisymm ?_ (ker_le_of_trace_zero q V ρ hq hn size hz)
  intro x hx
  have hx1 := MonoidHom.mem_ker.mp hx
  apply MonoidHom.mem_ker.mpr
  by_cases h : q x ∈ V
  · exact ker_on_translations q V ρ hn hz h hx1
  obtain ⟨u, hu⟩ := hq v
  have hqcomm : q (x * u * x⁻¹ * u⁻¹) = v⁻¹ * v⁻¹ := by
    simp only [map_mul, map_inv, hu, hinv (q x) h]
  have hrcomm : ρ (x * u * x⁻¹ * u⁻¹) = 1 := by
    simp [hx1]
  have hmem : q (x * u * x⁻¹ * u⁻¹) ∈ V := by
    rw [hqcomm]
    exact V.mul_mem (V.inv_mem hv) (V.inv_mem hv)
  have hone := ker_on_translations q V ρ hn hz hmem hrcomm
  rw [hqcomm, mul_inv_eq_one] at hone
  exact (hmoved hone).elim

end Factorization

section PrimePowers

/-- The indexing subgroup has exactly the size needed for trace reconstruction. -/
theorem translation_size (p r : ℕ) :
    Fintype.card (Fin (2 * r) → Fin p) = Fintype.card (Fin (p ^ r)) ^ 2 := by
  rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_fin, Fintype.card_fin,
    ← pow_mul, Nat.mul_comm 2 r]

/-- In characteristic zero, an identification of the translation slots with the
underlying vectors is sufficient. The proof needs only their cardinality. -/
theorem factor_primePower {K Γ P : Type*} [Field K] [CharZero K]
    [Group Γ] [Group P] {p r : ℕ} (hp : 0 < p)
    (q : Γ →* P) (V : Subgroup P) (slots : V ≃ (Fin (2 * r) → Fin p))
    (ρ : Γ →* Projective (Fin (p ^ r)) K) (hq : Function.Surjective q)
    (hz : TranslationTraceZero q V ρ) :
    ∃! τ : P →* Projective (Fin (p ^ r)) K, τ.comp q = ρ := by
  letI : Fintype V := Fintype.ofEquiv _ slots.symm
  letI : Nonempty (Fin (p ^ r)) := ⟨⟨0, pow_pos hp r⟩⟩
  apply factor_of_trace_zero q V ρ hq _ _ hz
  · rw [Fintype.card_fin]
    exact Nat.cast_ne_zero.mpr (pow_pos hp r).ne'
  · exact (Fintype.card_congr slots).trans (translation_size p r)

/-- Numerical product in (1), indexed from zero. -/
def altCount (p r : ℕ) : ℕ :=
  p ^ (r * (r - 1)) * ∏ i ∈ Finset.range r, (p ^ (2 * i + 1) - 1)

theorem altCount_zero (p : ℕ) : altCount p 0 = 1 := by simp [altCount]

/-- The recurrence (7) for the product. This is an identity of natural numbers. -/
theorem altCount_succ (p r : ℕ) :
    altCount p (r + 1) =
      p ^ (2 * r) * (p ^ (2 * r + 1) - 1) * altCount p r := by
  have h : (r + 1) * (r + 1 - 1) = 2 * r + r * (r - 1) := by
    cases r with
    | zero => rfl
    | succ k =>
      simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel]
      ring
  unfold altCount
  rw [h, pow_add, Finset.prod_range_succ]
  ac_rfl

/-- Any independently enumerated sequence with this base and step equals the product. -/
theorem count_eq_product {p : ℕ} (C : ℕ → ℕ) (base : C 0 = 1)
    (step : ∀ r, C (r + 1) = p ^ (2 * r) * (p ^ (2 * r + 1) - 1) * C r)
    (r : ℕ) : C r = altCount p r := by
  induction r with
  | zero => exact base.trans (altCount_zero p).symm
  | succ k ih => rw [step, ih, altCount_succ]

theorem count_degree_three : altCount 3 1 = 2 := by
  rw [altCount_succ 3 0, altCount_zero]
  rfl

theorem count_degree_nine : altCount 3 2 = 468 := by
  rw [altCount_succ 3 1, count_degree_three]
  rfl

theorem count_degree_twenty_seven : altCount 3 3 = 9173736 := by
  rw [altCount_succ 3 2, count_degree_nine]
  rfl

end PrimePowers

end ReductiveReciprocity.PrimePower
