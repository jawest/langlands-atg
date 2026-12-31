import PGLDecorated.ScalarQuotient

/-!
# The adjoint height and moderate growth on the scalar quotient (§6, "Charts and growth")

This is a genuine analytic statement, proved rather than defined by pullback.

**The height.** For `h ∈ GL_n(ℝ^{r₁} × ℂ^{r₂})` (the archimedean group of `jArch`) and each
archimedean coordinate `c`, put
* `A_c(h) = ∑_{a,b} |h_{ab,c}|`;
* `B_c(h) = ∑_{a,b} |(h⁻¹)_{ab,c}|`;
* `adjHeight h = 1 + ∑_c A_c(h) B_c(h)`.

This is §6's `H_ad`, with sums in place of maxima, which is equivalent up to constants.

**Results.**
* `adjHeight_scalar`: `adjHeight (m·h) = adjHeight h` for every archimedean scalar `m`. So
  `adjHeight` is a function on `GL_n(F_∞)/F_∞^×`; this is §6's independence of the lift.
* `adjHeight_le`: `adjHeight h ≤ 1 + #c · height h²`. Here `height` is the pinned
  `AutomorphicRepresentation.height`.
* `exists_rescale`: for `0 < n`, some scalar `m` has `height (m·h) ≤ 1 + n²(1 + adjHeight h)`.
  This is §6's choice `z_v = a_v⁻¹`, with sums in place of maxima.
* `growth_iff`: for a scalar-invariant `φ`, the pinned growth condition of `IsAut`, namely
  `∀ g, ∃ C N, ∀ h, ‖φ (g · jArch h)‖ ≤ C · height h ^ N`, is equivalent to the same bound with
  `adjHeight`. The latter is invariant under archimedean scalars, hence intrinsic to the quotient.

**Applied to actual cusps.** `autPt_adjGrowth`: every function of every `AutPt` (hence of every
cusp of `embeddedEquiv`) satisfies the adjoint-height bound.

**Not done.** The smoothness, `K`-finiteness and Capelli conditions of §6 are not treated here.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField Matrix
open AutomorphicRepresentation RamanujanSelberg

variable {F : Type} [Field F] [NumberField F] {n : ℕ}

/-- The archimedean coordinates: real and complex places. -/
abbrev ArchCoord (F : Type) [Field F] := {w : InfinitePlace F // w.IsReal} ⊕ {w : InfinitePlace F // w.IsComplex}

/-- The absolute value of the `c`-coordinate. -/
def cabs (m : mixedEmbedding.mixedSpace F) : ArchCoord F → ℝ
  | .inl w => ‖m.1 w‖
  | .inr w => ‖m.2 w‖

omit [NumberField F] in
lemma cabs_nonneg (m : mixedEmbedding.mixedSpace F) (c : ArchCoord F) : 0 ≤ cabs m c := by
  cases c <;> exact norm_nonneg _

lemma cabs_le_norm (m : mixedEmbedding.mixedSpace F) (c : ArchCoord F) : cabs m c ≤ ‖m‖ := by
  cases c with
  | inl w => exact (norm_le_pi_norm m.1 w).trans (norm_fst_le m)
  | inr w => exact (norm_le_pi_norm m.2 w).trans (norm_snd_le m)

omit [NumberField F] in
lemma cabs_mul (m x : mixedEmbedding.mixedSpace F) (c : ArchCoord F) : cabs (m * x) c = cabs m c * cabs x c := by
  cases c <;> simp [cabs, norm_mul]

lemma norm_le_of_cabs (x : mixedEmbedding.mixedSpace F) {r : ℝ} (hr : 0 ≤ r) (h : ∀ c, cabs x c ≤ r) : ‖x‖ ≤ r :=
  norm_prod_le_iff.2 ⟨(pi_norm_le_iff_of_nonneg hr).2 fun w => h (.inl w),
    (pi_norm_le_iff_of_nonneg hr).2 fun w => h (.inr w)⟩

omit [NumberField F] in
lemma cabs_unit_mul_inv (m : (mixedEmbedding.mixedSpace F)ˣ) (c : ArchCoord F) :
    cabs (m : mixedEmbedding.mixedSpace F) c * cabs ((m⁻¹ : (mixedEmbedding.mixedSpace F)ˣ) : mixedEmbedding.mixedSpace F) c = 1 := by
  rw [← cabs_mul, Units.mul_inv]; cases c <;> simp [cabs]

/-- `A_c(h)`. -/
def colA (h : GL (Fin n) (InfiniteAdeleSpace F)) (c : ArchCoord F) : ℝ := ∑ a, ∑ b, cabs (h.val a b) c

/-- **The adjoint height** `1 + ∑_c A_c(h) A_c(h⁻¹)`. -/
def adjHeight (h : GL (Fin n) (InfiniteAdeleSpace F)) : ℝ := 1 + ∑ c, colA h c * colA h⁻¹ c

omit [NumberField F] in
lemma colA_nonneg (h : GL (Fin n) (InfiniteAdeleSpace F)) (c : ArchCoord F) : 0 ≤ colA h c :=
  Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => cabs_nonneg _ _

lemma one_le_adjHeight (h : GL (Fin n) (InfiniteAdeleSpace F)) : 1 ≤ adjHeight h :=
  le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => mul_nonneg (colA_nonneg _ _) (colA_nonneg _ _))

omit [NumberField F] in
lemma colA_scalar (m : (mixedEmbedding.mixedSpace F)ˣ) (h : GL (Fin n) (InfiniteAdeleSpace F)) (c : ArchCoord F) :
    colA (blockScalarDiagonal n m * h) c = cabs (m : mixedEmbedding.mixedSpace F) c * colA h c := by
  simp only [colA, Finset.mul_sum, Units.val_mul, blockScalarDiagonal_eq_scalar]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [Matrix.scalar_apply, Matrix.diagonal_mul, cabs_mul]

omit [NumberField F] in
lemma colA_inv_scalar (m : (mixedEmbedding.mixedSpace F)ˣ) (h : GL (Fin n) (InfiniteAdeleSpace F)) (c : ArchCoord F) :
    colA (blockScalarDiagonal n m * h)⁻¹ c =
      cabs ((m⁻¹ : (mixedEmbedding.mixedSpace F)ˣ) : mixedEmbedding.mixedSpace F) c * colA h⁻¹ c := by
  have : (blockScalarDiagonal n m * h)⁻¹ = h⁻¹ * blockScalarDiagonal n m⁻¹ := by
    have e : (blockScalarDiagonal n m⁻¹ : GL (Fin n) (InfiniteAdeleSpace F)) = (blockScalarDiagonal n m)⁻¹ :=
      eq_inv_of_mul_eq_one_left (by rw [← blockScalarDiagonal_mul, inv_mul_cancel, blockScalarDiagonal_one])
    rw [_root_.mul_inv_rev, e]
  rw [this]
  simp only [colA, Finset.mul_sum, Units.val_mul, blockScalarDiagonal_eq_scalar]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [Matrix.scalar_apply, Matrix.mul_diagonal, cabs_mul, mul_comm]

/-- **Independence of the lift.** -/
theorem adjHeight_scalar (m : (mixedEmbedding.mixedSpace F)ˣ) (h : GL (Fin n) (InfiniteAdeleSpace F)) :
    adjHeight (blockScalarDiagonal n m * h) = adjHeight h := by
  unfold adjHeight
  congr 1
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [colA_scalar, colA_inv_scalar]
  have := cabs_unit_mul_inv m c
  calc cabs (m : mixedEmbedding.mixedSpace F) c * colA h c *
        (cabs ((m⁻¹ : (mixedEmbedding.mixedSpace F)ˣ) : mixedEmbedding.mixedSpace F) c * colA h⁻¹ c)
      = (cabs (m : mixedEmbedding.mixedSpace F) c *
          cabs ((m⁻¹ : (mixedEmbedding.mixedSpace F)ˣ) : mixedEmbedding.mixedSpace F) c) * (colA h c * colA h⁻¹ c) := by ring
    _ = _ := by rw [this, one_mul]

lemma colA_le_height (h : GL (Fin n) (InfiniteAdeleSpace F)) (c : ArchCoord F) : colA h c ≤ height h := by
  unfold colA height
  refine le_add_of_le_of_nonneg ?_ zero_le_one |>.trans_eq (add_comm _ _) |>.trans (le_refl _)
  refine Finset.sum_le_sum fun a _ => Finset.sum_le_sum fun b _ => ?_
  exact (cabs_le_norm _ c).trans (le_add_of_nonneg_right (norm_nonneg _))

lemma colA_inv_le_height (h : GL (Fin n) (InfiniteAdeleSpace F)) (c : ArchCoord F) : colA h⁻¹ c ≤ height h := by
  unfold colA height
  refine le_add_of_le_of_nonneg ?_ zero_le_one |>.trans_eq (add_comm _ _) |>.trans (le_refl _)
  refine Finset.sum_le_sum fun a _ => Finset.sum_le_sum fun b _ => ?_
  exact (cabs_le_norm _ c).trans (le_add_of_nonneg_left (norm_nonneg _))

/-- **`H_ad ≪ H²`.** -/
theorem adjHeight_le (h : GL (Fin n) (InfiniteAdeleSpace F)) :
    adjHeight h ≤ 1 + Fintype.card (ArchCoord F) * height h ^ 2 := by
  unfold adjHeight
  gcongr
  calc ∑ c, colA h c * colA h⁻¹ c ≤ ∑ _c : ArchCoord F, height h ^ 2 :=
        Finset.sum_le_sum fun c _ => by
          rw [sq]; exact mul_le_mul (colA_le_height h c) (colA_inv_le_height h c) (colA_nonneg _ _)
            ((colA_nonneg h c).trans (colA_le_height h c))
    _ = _ := by simp

/-! ### Rescaling and the growth equivalence -/

lemma one_le_height (h : GL (Fin n) (InfiniteAdeleSpace F)) : 1 ≤ height h :=
  le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ =>
    add_nonneg (norm_nonneg _) (norm_nonneg _))

omit [NumberField F] in
lemma scalar_mul_entry (m : (mixedEmbedding.mixedSpace F)ˣ) (h : GL (Fin n) (InfiniteAdeleSpace F)) (a b : Fin n) :
    (blockScalarDiagonal n m * h).val a b = (m : mixedEmbedding.mixedSpace F) * h.val a b := by
  rw [Units.val_mul, blockScalarDiagonal_eq_scalar, Matrix.scalar_apply, Matrix.diagonal_mul]

omit [NumberField F] in
lemma scalar_mul_inv_entry (m : (mixedEmbedding.mixedSpace F)ˣ) (h : GL (Fin n) (InfiniteAdeleSpace F)) (a b : Fin n) :
    ((blockScalarDiagonal n m * h)⁻¹).val a b = h⁻¹.val a b * ((m⁻¹ : (mixedEmbedding.mixedSpace F)ˣ) : mixedEmbedding.mixedSpace F) := by
  have e : (blockScalarDiagonal n m⁻¹ : GL (Fin n) (InfiniteAdeleSpace F)) = (blockScalarDiagonal n m)⁻¹ :=
    eq_inv_of_mul_eq_one_left (by rw [← blockScalarDiagonal_mul, inv_mul_cancel, blockScalarDiagonal_one])
  rw [_root_.mul_inv_rev, ← e, Units.val_mul, blockScalarDiagonal_eq_scalar, Matrix.scalar_apply, Matrix.mul_diagonal]

omit [NumberField F] in
lemma cabs_le_colA (h : GL (Fin n) (InfiniteAdeleSpace F)) (a b : Fin n) (c : ArchCoord F) :
    cabs (h.val a b) c ≤ colA h c := by
  unfold colA
  refine (Finset.single_le_sum (f := fun b => cabs (h.val a b) c) (fun b _ => cabs_nonneg _ _) (Finset.mem_univ b)).trans ?_
  exact Finset.single_le_sum (f := fun a => ∑ b, cabs (h.val a b) c)
    (fun a _ => Finset.sum_nonneg fun b _ => cabs_nonneg _ _) (Finset.mem_univ a)

omit [NumberField F] in
/-- At each coordinate an invertible matrix has a nonzero entry. -/
lemma colA_pos (hn : 0 < n) (h : GL (Fin n) (InfiniteAdeleSpace F)) (c : ArchCoord F) : 0 < colA h c := by
  refine lt_of_le_of_ne (colA_nonneg h c) fun h0 => ?_
  have hz : ∀ a b, cabs (h.val a b) c = 0 := fun a b =>
    le_antisymm ((cabs_le_colA h a b c).trans h0.symm.le) (cabs_nonneg _ _)
  have hdet : IsUnit h.val.det := (Matrix.isUnit_iff_isUnit_det _).1 h.isUnit
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  cases c with
  | inl w =>
    let π : InfiniteAdeleSpace F →+* ℝ := (Pi.evalRingHom (fun _ => ℝ) w).comp (RingHom.fst _ _)
    have hm : π.mapMatrix h.val = 0 := by
      ext a b; simpa [π, cabs] using hz a b
    have := (hdet.map π)
    rw [RingHom.map_det, hm, Matrix.det_zero] at this
    exact not_isUnit_zero this
  | inr w =>
    let π : InfiniteAdeleSpace F →+* ℂ := (Pi.evalRingHom (fun _ => ℂ) w).comp (RingHom.snd _ _)
    have hm : π.mapMatrix h.val = 0 := by
      ext a b; simpa [π, cabs] using hz a b
    have := (hdet.map π)
    rw [RingHom.map_det, hm, Matrix.det_zero] at this
    exact not_isUnit_zero this

/-- The rescaling scalar `m_c = A_c(h)⁻¹` (§6's `z_v = a_v⁻¹`, with sums). -/
def rescale (hn : 0 < n) (h : GL (Fin n) (InfiniteAdeleSpace F)) : (mixedEmbedding.mixedSpace F)ˣ where
  val := (fun w => (colA h (.inl w))⁻¹, fun w => ((colA h (.inr w) : ℂ))⁻¹)
  inv := (fun w => colA h (.inl w), fun w => (colA h (.inr w) : ℂ))
  val_inv := Prod.ext (funext fun w => by simp [inv_mul_cancel₀ (colA_pos hn h (.inl w)).ne'])
    (funext fun w => by simp [inv_mul_cancel₀ (Complex.ofReal_ne_zero.2 (colA_pos hn h (.inr w)).ne')])
  inv_val := Prod.ext (funext fun w => by simp [mul_inv_cancel₀ (colA_pos hn h (.inl w)).ne'])
    (funext fun w => by simp [mul_inv_cancel₀ (Complex.ofReal_ne_zero.2 (colA_pos hn h (.inr w)).ne')])

omit [NumberField F] in
lemma cabs_rescale (hn : 0 < n) (h : GL (Fin n) (InfiniteAdeleSpace F)) (c : ArchCoord F) :
    cabs ((rescale hn h : (mixedEmbedding.mixedSpace F)ˣ) : mixedEmbedding.mixedSpace F) c = (colA h c)⁻¹ := by
  cases c with
  | inl w => simp [cabs, rescale, abs_of_pos (colA_pos hn h _)]
  | inr w => simp [cabs, rescale, abs_of_pos (colA_pos hn h _)]

omit [NumberField F] in
lemma cabs_rescale_inv (hn : 0 < n) (h : GL (Fin n) (InfiniteAdeleSpace F)) (c : ArchCoord F) :
    cabs (((rescale hn h)⁻¹ : (mixedEmbedding.mixedSpace F)ˣ) : mixedEmbedding.mixedSpace F) c = colA h c := by
  cases c with
  | inl w => simp [cabs, rescale, abs_of_pos (colA_pos hn h _)]
  | inr w => simp [cabs, rescale, abs_of_pos (colA_pos hn h _)]

/-- **`H(z h) ≪ H_ad(h)`** for the rescaling scalar `z`. -/
theorem height_rescale_le (hn : 0 < n) (h : GL (Fin n) (InfiniteAdeleSpace F)) :
    height (blockScalarDiagonal n (rescale hn h) * h) ≤ 1 + (n : ℝ) ^ 2 * (1 + adjHeight h) := by
  have hent : ∀ a b, ‖(blockScalarDiagonal n (rescale hn h) * h).val a b‖ ≤ 1 := fun a b => by
    refine norm_le_of_cabs _ zero_le_one fun c => ?_
    rw [scalar_mul_entry, cabs_mul, cabs_rescale]
    exact inv_mul_le_one_of_le₀ (cabs_le_colA h a b c) (colA_nonneg h c)
  have hinv : ∀ a b, ‖((blockScalarDiagonal n (rescale hn h) * h)⁻¹).val a b‖ ≤ adjHeight h := fun a b => by
    refine norm_le_of_cabs _ (zero_le_one.trans (one_le_adjHeight h)) fun c => ?_
    rw [scalar_mul_inv_entry, cabs_mul, cabs_rescale_inv]
    calc cabs (h⁻¹.val a b) c * colA h c ≤ colA h⁻¹ c * colA h c :=
          mul_le_mul_of_nonneg_right (cabs_le_colA h⁻¹ a b c) (colA_nonneg h c)
      _ = colA h c * colA h⁻¹ c := mul_comm _ _
      _ ≤ ∑ c, colA h c * colA h⁻¹ c :=
          Finset.single_le_sum (f := fun c => colA h c * colA h⁻¹ c)
            (fun c _ => mul_nonneg (colA_nonneg _ _) (colA_nonneg _ _)) (Finset.mem_univ c)
      _ ≤ adjHeight h := le_add_of_nonneg_left zero_le_one
  have hsum : ∑ a, ∑ b, (‖(blockScalarDiagonal n (rescale hn h) * h).val a b‖ +
        ‖((blockScalarDiagonal n (rescale hn h) * h)⁻¹).val a b‖)
      ≤ ∑ _a : Fin n, ∑ _b : Fin n, (1 + adjHeight h) :=
    Finset.sum_le_sum fun a _ => Finset.sum_le_sum fun b _ => add_le_add (hent a b) (hinv a b)
  have hconst : ∑ _a : Fin n, ∑ _b : Fin n, (1 + adjHeight h) = (n : ℝ) ^ 2 * (1 + adjHeight h) := by
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; ring
  show 1 + _ ≤ _
  linarith

/-- The pinned growth condition of `IsAut` (verbatim shape). -/
def PinnedGrowth (φ : AdelicFunction F n) : Prop :=
  ∀ g, ∃ (C : ℝ) (N : ℕ), ∀ h, ‖φ (g * jArch h)‖ ≤ C * height h ^ N

/-- Growth measured by the adjoint height, a condition on the scalar quotient. -/
def AdjGrowth (φ : AdelicFunction F n) : Prop :=
  ∀ g, ∃ (C : ℝ) (N : ℕ), ∀ h, ‖φ (g * jArch h)‖ ≤ C * adjHeight h ^ N

/-- Scalar invariance under the archimedean scalars, in the `jArch` coordinate. -/
lemma scalarInv_jArch {φ : AdelicFunction F n} (hφ : ScalarInv φ) (g : G F n) (m : (mixedEmbedding.mixedSpace F)ˣ)
    (h : GL (Fin n) (InfiniteAdeleSpace F)) :
    φ (g * jArch (blockScalarDiagonal n m * h)) = φ (g * jArch h) := by
  rw [map_mul, jArch_scalar]
  have e : g * (blockScalarDiagonal n (infUnit (mixedUnit m)) * jArch h) =
      g * jArch h * blockScalarDiagonal n (infUnit (mixedUnit m)) := by
    rw [mul_assoc g (jArch h), ← blockScalarDiagonal_comm]
  rw [e]
  exact congrFun (hφ (infUnit (mixedUnit m))) (g * jArch h)

/-- **Moderate growth descends.** For scalar-invariant `φ` and `0 < n`, the pinned growth bound
holds iff the same bound holds with the adjoint height. -/
theorem growth_iff (hn : 0 < n) {φ : AdelicFunction F n} (hφ : ScalarInv φ) :
    PinnedGrowth φ ↔ AdjGrowth φ := by
  constructor
  · intro H g
    obtain ⟨C, N, hC⟩ := H g
    refine ⟨|C| * (1 + 2 * (n : ℝ) ^ 2) ^ N, N, fun h => ?_⟩
    have h1 := hC (blockScalarDiagonal n (rescale hn h) * h)
    rw [scalarInv_jArch hφ] at h1
    have hX : height (blockScalarDiagonal n (rescale hn h) * h) ≤ (1 + 2 * (n : ℝ) ^ 2) * adjHeight h := by
      have := height_rescale_le hn h
      have ha := one_le_adjHeight h
      nlinarith [sq_nonneg (n : ℝ)]
    calc ‖φ (g * jArch h)‖ ≤ C * height (blockScalarDiagonal n (rescale hn h) * h) ^ N := h1
      _ ≤ |C| * height (blockScalarDiagonal n (rescale hn h) * h) ^ N :=
          mul_le_mul_of_nonneg_right (le_abs_self C) (pow_nonneg ((zero_le_one).trans (one_le_height _)) N)
      _ ≤ |C| * ((1 + 2 * (n : ℝ) ^ 2) * adjHeight h) ^ N :=
          mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ((zero_le_one).trans (one_le_height _)) hX N) (abs_nonneg C)
      _ = _ := by rw [mul_pow]; ring
  · intro H g
    obtain ⟨C, N, hC⟩ := H g
    refine ⟨|C| * (1 + Fintype.card (ArchCoord F)) ^ N, 2 * N, fun h => ?_⟩
    have hX : adjHeight h ≤ (1 + Fintype.card (ArchCoord F)) * height h ^ 2 := by
      have := adjHeight_le h
      have hh := one_le_height h
      nlinarith [sq_nonneg (height h), (Nat.cast_nonneg (Fintype.card (ArchCoord F)) : (0 : ℝ) ≤ _)]
    calc ‖φ (g * jArch h)‖ ≤ C * adjHeight h ^ N := hC h
      _ ≤ |C| * adjHeight h ^ N :=
          mul_le_mul_of_nonneg_right (le_abs_self C) (pow_nonneg ((zero_le_one).trans (one_le_adjHeight _)) N)
      _ ≤ |C| * ((1 + Fintype.card (ArchCoord F)) * height h ^ 2) ^ N :=
          mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ((zero_le_one).trans (one_le_adjHeight _)) hX N) (abs_nonneg C)
      _ = _ := by rw [mul_pow, ← pow_mul]; ring

/-- **The actual embedded cusps have moderate growth on the scalar quotient.** Every function of
an `AutPt` satisfies the adjoint-height growth bound (from the pinned `IsAut.growth`). -/
theorem autPt_adjGrowth {rec : LocalCorrespondence.Rec} (P : AutPt F n rec) {φ : AdelicFunction F n}
    (hφ : φ ∈ P.1.V) : AdjGrowth φ :=
  (growth_iff P.2.1.1 (scalarInv_of_trivCC P.2.1.2.1 P.2.2.1 hφ)).1 fun g => (P.1.aut φ hφ).growth g

end PGLDecorated

end
