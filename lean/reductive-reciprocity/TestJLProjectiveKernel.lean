import ReductiveReciprocity.JLProjectiveKernel

open Matrix ReductiveReciprocity.JLProjectiveKernel

/-! Pointwise criterion over `ℚ`. -/

example (c u : ℚ) (z w : M2 ℚ) (hw : trace w = 0) :
    blockFormula (sumZero 1 1) c z w u = 0 ↔ c = 0 ∧ z = 0 ∧ (3 : ℚ) • w = 0 ∧ 3 * u = 0 := by
  rw [vanishing_iff 1 1 c u z w hw (Or.inl one_ne_zero) _ rfl]; norm_num

-- trace/trace-free separation
example : (2 : ℚ) • !![1, 0; 0, -1] + (0 : ℚ) • (1 : M2 ℚ) ≠ 0 := by
  intro h
  have := ((tracefree_add_scalar (by norm_num) 2 0 !![1, 0; 0, -1]
    (by simp [trace, Fin.sum_univ_two])).1 h).1
  have := congrFun (congrFun this 0) 0
  norm_num at this

-- without trace-freeness the separation fails: `w = -I`, `α = μ = 1`
example : (1 : ℚ) • (-1 : M2 ℚ) + (1 : ℚ) • (1 : M2 ℚ) = 0 := by simp

-- classification is exclusive
example : ¬ ((0 : ℚ) = 0 ∧ 2 * 1 + (0 : ℚ) = 0) := exceptional_disjoint 1 0 (Or.inl one_ne_zero)

/-! A toy coordinate model `N = ℚ × M₂(ℚ) × ℚ × ℚ` (no Galois content) in which the
coordinates are independent by construction; it shows the exceptional kernels can be strictly
larger than the generic one, as the formula allows. -/

abbrev N := ℚ × M2 ℚ × ℚ × ℚ

def cT (g : N) : ℚ := g.1
def zT (g : N) : M2 ℚ := g.2.1
def wT (g : N) : M2 ℚ := g.2.2.1 • !![1, 0; 0, -1]
def uT (g : N) : ℚ := g.2.2.2
def HT (a b : ℚ) (g : N) : Fin 3 → Fin 3 → M2 ℚ :=
  blockFormula (sumZero a b) (cT g) (zT g) (wT g) (uT g)

theorem hT (a b : ℚ) : EntryFormula cT uT zT wT a b (HT a b) :=
  ⟨fun _ => rfl, fun g => by simp [wT, trace, Fin.sum_univ_two]⟩

-- `[1:1]` and `[1:2]`: nonproportional, identical kernels
example : kernel (HT 1 1) = kernel (HT 1 2) ∧ ¬ ∃ t : ℚ, sumZero (1 : ℚ) 2 = t • sumZero 1 1 :=
  one_one_one_two cT uT zT wT _ _ (hT 1 1) (hT 1 2)

example : kernel (HT 1 1) = {g | cT g = 0 ∧ zT g = 0 ∧ wT g = 0 ∧ uT g = 0} :=
  kernel_generic cT uT zT wT 1 1 one_ne_zero (by norm_num) _ (hT 1 1)

-- controls `[1:0]` and `[1:-2]`
example : kernel (HT 1 0) = {g | cT g = 0 ∧ zT g = 0 ∧ wT g = 0} :=
  kernel_b_zero cT uT zT wT 1 one_ne_zero _ (hT 1 0)

example : kernel (HT 1 (-2)) = {g | cT g = 0 ∧ zT g = 0 ∧ uT g = 0} := by
  have := kernel_minus_two cT uT zT wT 1 one_ne_zero _ (by simpa using hT 1 (-2))
  simpa using this

def pu : N := (0, 0, 0, 1)
def pw : N := (0, 0, 1, 0)

-- the `u`-direction lies in the `[1:0]` kernel but not the generic one
example : pu ∈ kernel (HT 1 0) ∧ pu ∉ kernel (HT 1 1) := by
  rw [kernel_b_zero cT uT zT wT 1 one_ne_zero _ (hT 1 0),
    kernel_generic cT uT zT wT 1 1 one_ne_zero (by norm_num) _ (hT 1 1)]
  have hw : wT pu = 0 := by simp only [wT, pu, zero_smul]
  simp only [pu] at hw ⊢
  simp [cT, zT, uT, hw]

-- the `w`-direction lies in the `[1:-2]` kernel but not the generic one
example : pw ∈ kernel (HT 1 (-2)) ∧ pw ∉ kernel (HT 1 2) := by
  have h := kernel_minus_two cT uT zT wT 1 one_ne_zero (HT 1 (-2 * 1)) (hT 1 (-2 * 1))
  rw [show (-2 * 1 : ℚ) = -2 by norm_num] at h
  rw [h, kernel_generic cT uT zT wT 1 2 two_ne_zero (by norm_num) _ (hT 1 2)]
  refine ⟨by simp [pw, cT, zT, uT], ?_⟩
  intro hm
  have := congrFun (congrFun hm.2.2.1 0) 0
  simp [pw, wT] at this

-- the two exceptional kernels intersect in the generic kernel
example : kernel (HT 1 1) = kernel (HT 1 0) ∩ kernel (HT 1 (-2 * 1)) :=
  exceptional_inter cT uT zT wT 1 1 1 one_ne_zero one_ne_zero one_ne_zero (by norm_num)
    _ _ _ (hT 1 1) (hT 1 0) (hT 1 (-2 * 1))

#print axioms ReductiveReciprocity.JLProjectiveKernel.blockFormula
#print axioms ReductiveReciprocity.JLProjectiveKernel.smul_one_eq_zero
#print axioms ReductiveReciprocity.JLProjectiveKernel.tracefree_add_scalar
#print axioms ReductiveReciprocity.JLProjectiveKernel.corner_sumZero
#print axioms ReductiveReciprocity.JLProjectiveKernel.vanishing_iff
#print axioms ReductiveReciprocity.JLProjectiveKernel.exceptional_disjoint
#print axioms ReductiveReciprocity.JLProjectiveKernel.kernel_eq
#print axioms ReductiveReciprocity.JLProjectiveKernel.kernel_generic
#print axioms ReductiveReciprocity.JLProjectiveKernel.kernel_b_zero
#print axioms ReductiveReciprocity.JLProjectiveKernel.kernel_minus_two
#print axioms ReductiveReciprocity.JLProjectiveKernel.exceptional_inter
#print axioms ReductiveReciprocity.JLProjectiveKernel.generic_same_kernel
#print axioms ReductiveReciprocity.JLProjectiveKernel.one_one_one_two
