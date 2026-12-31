import Mathlib

/-!
# The C-group of `PGL_n` and its determinant normalization

Dossier reference: `PGL-FULL-CLOSURE.md`, Theorem (D-iii), proof in §7.

Buzzard–Gee [BG14, Prop. 5.3.3 and the example following it] give the identity
component of the C-group of `PGL_n` as the quotient

  `ᶜPGL_n⁰ = (SL_n × GL_1) / ⟨(e, -1)⟩`,  `e = (-1)^{n-1} ∈ Z(SL_n)`.

Here `e = χ(-1)` with `χ` the sum of the positive roots. Nothing from [BG14] is
assumed in this file. That reference *defines* the group, and the file then
proves the stated properties of the explicit map

  `Φ : SL_n × GL_1 → GL_n × GL_1`,  `(g, μ) ↦ (μ^{n-1} g, μ^2)`.

The properties proved are:
* `ker Φ = {1, (e, -1)}` over any field (`cmap_eq_one_iff`);
* the range of `Φ` is `{(h, s) | det h = s^{k_n}}` with `k_n = n(n-1)/2`, whenever every
  element has a square root, e.g. over an algebraically closed field (`range_cmap`);
* hence `(SL_n × GL_1)/ker Φ ≃* {(h, s) | det h = s^{k_n}}` (`cGroupEquiv`);
* the second coordinate `d` satisfies `d ∘ Φ = μ ↦ μ^2`. Moreover `Φ(1, μ)` is the scalar
  `μ^{n-1}`, and for real `μ = x^{1/2}` this is `x^{(n-1)/2}` (`cmap_one_left`,
  `rpow_normalization`). This is the `|·|^{t_n}` twist of (D-ii);
* conjugacy by `GL_n` coincides with conjugacy by the image of `SL_n × GL_1`, over an
  algebraically closed field (`exists_SL_conj`, `cmap_conj`);
* the parity facts behind (D-iv): for even `n`, `k_n` is not an integer multiple of `n`
  (`not_dvd_kn_of_even`); for odd `n`, `k_n = n · (n-1)/2` (`kn_eq_of_odd`).
-/

namespace PGLDecorated.CGroup

open Matrix

/-- `k_n = n(n-1)/2`. -/
def kn (n : ℕ) : ℕ := n * (n - 1) / 2

lemma two_mul_kn (n : ℕ) : 2 * kn n = n * (n - 1) := by
  unfold kn
  exact Nat.two_mul_div_two_of_even (Nat.even_mul_pred_self n)

variable (K : Type*) [Field K] (n : ℕ)

/-- Scalar matrices as a homomorphism `Kˣ →* GL_n(K)`. -/
def scal : Kˣ →* GL (Fin n) K := Units.map (Matrix.scalar (Fin n) : K →+* Matrix (Fin n) (Fin n) K).toMonoidHom

variable {K n}

@[simp] lemma scal_val (μ : Kˣ) : (scal K n μ).val = Matrix.scalar (Fin n) (μ : K) := rfl

lemma scal_comm (μ : Kˣ) (g : GL (Fin n) K) : scal K n μ * g = g * scal K n μ := by
  ext : 1
  simp only [Units.val_mul, scal_val]
  exact (Matrix.scalar_commute (μ : K) (fun r => Commute.all _ r) g.val)

lemma det_scalar' (r : K) : (Matrix.scalar (Fin n) r).det = r ^ n := by
  simp [Matrix.scalar_apply, Matrix.det_diagonal]

lemma det_scal (μ : Kˣ) : (scal K n μ).val.det = (μ : K) ^ n := by
  simp

variable (K n)

/-- The map `Φ(g, μ) = (μ^{n-1} g, μ^2)` of [BG14, Prop. 5.3.3], for `PGL_n`. -/
def cmap : SpecialLinearGroup (Fin n) K × Kˣ →* GL (Fin n) K × Kˣ where
  toFun p := (scal K n (p.2 ^ (n - 1)) * Matrix.SpecialLinearGroup.toGL p.1, p.2 ^ 2)
  map_one' := by simp
  map_mul' p q := by
    ext1
    · show scal K n ((p.2 * q.2) ^ (n - 1)) * Matrix.SpecialLinearGroup.toGL (p.1 * q.1) =
        (scal K n (p.2 ^ (n - 1)) * Matrix.SpecialLinearGroup.toGL p.1) *
          (scal K n (q.2 ^ (n - 1)) * Matrix.SpecialLinearGroup.toGL q.1)
      rw [mul_pow, map_mul, map_mul, mul_assoc, mul_assoc, ← mul_assoc (Matrix.SpecialLinearGroup.toGL p.1),
        ← scal_comm (q.2 ^ (n - 1)) (Matrix.SpecialLinearGroup.toGL p.1)]
      group
    · show (p.2 * q.2) ^ 2 = p.2 ^ 2 * q.2 ^ 2
      rw [mul_pow]

variable {K n}

@[simp] lemma cmap_apply (g : SpecialLinearGroup (Fin n) K) (μ : Kˣ) :
    cmap K n (g, μ) = (scal K n (μ ^ (n - 1)) * Matrix.SpecialLinearGroup.toGL g, μ ^ 2) := rfl

/-- The central element `e = (-1)^{n-1}` of `SL_n`. -/
def e : SpecialLinearGroup (Fin n) K :=
  ⟨Matrix.scalar (Fin n) ((-1 : K) ^ (n - 1)), by
    rw [det_scalar', ← pow_mul, mul_comm]
    exact (Nat.even_mul_pred_self n).neg_one_pow⟩

lemma det_cmap_fst (g : SpecialLinearGroup (Fin n) K) (μ : Kˣ) :
    (cmap K n (g, μ)).1.val.det = ((cmap K n (g, μ)).2 : K) ^ kn n := by
  simp only [cmap_apply, Units.val_mul, det_mul, det_scal, Units.val_pow_eq_pow_val,
    Matrix.SpecialLinearGroup.coe_GL_coe_matrix, Matrix.SpecialLinearGroup.det_coe, mul_one]
  rw [← pow_mul, ← pow_mul, two_mul_kn, mul_comm]

/-- **Kernel.** `Φ(g, μ) = 1` iff `(g, μ) = (1, 1)` or `(g, μ) = (e, -1)`. -/
theorem cmap_eq_one_iff (g : SpecialLinearGroup (Fin n) K) (μ : Kˣ) :
    cmap K n (g, μ) = 1 ↔ (g = 1 ∧ μ = 1) ∨ (g = e ∧ μ = -1) := by
  constructor
  · intro h
    have h1 : scal K n (μ ^ (n - 1)) * Matrix.SpecialLinearGroup.toGL g = 1 := congrArg Prod.fst h
    have h2 : μ ^ 2 = 1 := congrArg Prod.snd h
    have hg : (g : Matrix (Fin n) (Fin n) K) = Matrix.scalar (Fin n) ((μ⁻¹ : Kˣ) ^ (n - 1) : K) := by
      have := congrArg Units.val (eq_inv_mul_of_mul_eq h1)
      simp only [mul_one, Matrix.SpecialLinearGroup.coe_GL_coe_matrix, ← map_inv, scal_val] at this
      rw [this]; simp
    have hμ : μ = 1 ∨ μ = -1 := by
      have : ((μ : K) - 1) * ((μ : K) + 1) = 0 := by
        have := congrArg Units.val h2; push_cast at this; linear_combination this
      rcases mul_eq_zero.1 this with h | h
      · left; ext; simpa [sub_eq_zero] using h
      · right; ext; simpa [add_eq_zero_iff_eq_neg] using h
    rcases hμ with rfl | rfl
    · left; refine ⟨?_, rfl⟩; ext i j; rw [hg]; simp [Matrix.one_apply]
    · right; refine ⟨?_, rfl⟩; ext i j; rw [hg]; simp [e]
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · simp
    · ext1
      · apply Units.ext
        show Matrix.scalar (Fin n) (((-1 : Kˣ) ^ (n - 1) : Kˣ) : K) * Matrix.scalar (Fin n) ((-1 : K) ^ (n - 1)) = 1
        rw [← map_mul]
        simp [← mul_pow]
      · show (-1 : Kˣ) ^ 2 = 1
        simp

/-- **Image.** If every element of `K` has a square root, `Φ` is onto `{det h = s^{k_n}}`. -/
theorem mem_range_cmap_iff (hsq : ∀ s : K, ∃ μ : K, μ ^ 2 = s) (h : GL (Fin n) K) (s : Kˣ) :
    (h, s) ∈ (cmap K n).range ↔ h.val.det = (s : K) ^ kn n := by
  constructor
  · rintro ⟨⟨g, μ⟩, hgμ⟩
    have := det_cmap_fst g μ
    rw [hgμ] at this; exact this
  · intro hdet
    obtain ⟨μ₀, hμ₀⟩ := hsq s
    have hμ₀ne : μ₀ ≠ 0 := by rintro rfl; simp at hμ₀; exact s.ne_zero hμ₀.symm
    set μ : Kˣ := Units.mk0 μ₀ hμ₀ne
    have hμ2 : μ ^ 2 = s := by ext; simp [μ, hμ₀]
    set g' : GL (Fin n) K := scal K n (μ ^ (n - 1))⁻¹ * h
    have hdet' : g'.val.det = 1 := by
      have hs : (s : K) ^ kn n = (μ : K) ^ (n * (n - 1)) := by
        rw [← hμ2, Units.val_pow_eq_pow_val, ← pow_mul, two_mul_kn]
      have hμne : (μ : K) ≠ 0 := μ.ne_zero
      simp only [g', Units.val_mul, det_mul, det_scal, hdet, hs, Units.val_inv_eq_inv_val,
        Units.val_pow_eq_pow_val, inv_pow, ← pow_mul]
      rw [mul_comm (n - 1) n]
      exact inv_mul_cancel₀ (pow_ne_zero _ hμne)
    obtain ⟨g, hg⟩ : ∃ g : SpecialLinearGroup (Fin n) K, Matrix.SpecialLinearGroup.toGL g = g' :=
      ⟨⟨g'.val, hdet'⟩, Units.ext rfl⟩
    refine ⟨(g, μ), ?_⟩
    rw [cmap_apply, hμ2, hg]
    simp [g']

/-- The subgroup `{(h, s) | det h = s^{k_n}}` of `GL_n × GL_1`. -/
def CSub : Subgroup (GL (Fin n) K × Kˣ) where
  carrier := {p | p.1.val.det = (p.2 : K) ^ kn n}
  one_mem' := by simp
  mul_mem' {a b} ha hb := by
    simp only [Set.mem_ofPred_eq, Prod.fst_mul, Units.val_mul, det_mul, Prod.snd_mul] at *
    rw [ha, hb, mul_pow]
  inv_mem' {a} ha := by
    simp only [Set.mem_ofPred_eq, Prod.fst_inv, Prod.snd_inv] at *
    rw [Matrix.coe_units_inv, det_nonsing_inv, Ring.inverse_eq_inv', ha, Units.val_inv_eq_inv_val,
      inv_pow]

theorem range_cmap (hsq : ∀ s : K, ∃ μ : K, μ ^ 2 = s) : (cmap K n).range = CSub := by
  ext ⟨h, s⟩
  rw [mem_range_cmap_iff hsq]
  rfl

/-- **The C-group as a determinant subgroup.** Over a field with square roots,
`(SL_n × GL_1)/⟨(e,-1)⟩ ≃* {(h, s) ∈ GL_n × GL_1 | det h = s^{k_n}}`. The kernel is
identified by `cmap_eq_one_iff`. -/
noncomputable def cGroupEquiv (hsq : ∀ s : K, ∃ μ : K, μ ^ 2 = s) :
    (SpecialLinearGroup (Fin n) K × Kˣ) ⧸ (cmap K n).ker ≃* CSub (K := K) (n := n) :=
  (QuotientGroup.quotientKerEquivRange (cmap K n)).trans (MulEquiv.subgroupCongr (range_cmap hsq))

lemma mem_ker_cmap_iff (p : SpecialLinearGroup (Fin n) K × Kˣ) :
    p ∈ (cmap K n).ker ↔ p = 1 ∨ p = (e, -1) := by
  rcases p with ⟨g, μ⟩
  rw [MonoidHom.mem_ker, cmap_eq_one_iff]
  simp [Prod.ext_iff]

/-- **The map `d` and the Frobenius normalization.** `d ∘ Φ (g, μ) = μ²`, and `Φ(1, μ)` is the
scalar `μ^{n-1}`. With `μ = |w|^{1/2}` this is the element `(|w|^{t_n}, |w|)`, `t_n = (n-1)/2`. -/
lemma cmap_one_left (μ : Kˣ) : cmap K n (1, μ) = (scal K n (μ ^ (n - 1)), μ ^ 2) := by simp

lemma rpow_normalization (x : ℝ) (hx : 0 < x) (hn : n ≠ 0) :
    (x ^ (1 / 2 : ℝ)) ^ (n - 1) = x ^ (((n : ℝ) - 1) / 2) := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul hx.le, Nat.cast_sub (Nat.one_le_iff_ne_zero.2 hn)]
  congr 1; push_cast; ring

/-- **C-parameters (D-iii).** For any group `G` and character `χ : G → Kˣ` (for Galois groups,
`χ = ε`), homomorphisms `ρ̃ : G → {det h = s^{k_n}}` with `d ∘ ρ̃ = χ` correspond bijectively to
homomorphisms `ρ : G → GL_n(K)` with `det ρ = χ^{k_n}`. -/
def cParamEquiv (G : Type*) [Group G] (χ : G →* Kˣ) :
    {ρ' : G →* CSub (K := K) (n := n) // ∀ g, (ρ' g).1.2 = χ g} ≃
      {ρ : G →* GL (Fin n) K // ∀ g, (ρ g).val.det = (χ g : K) ^ kn n} where
  toFun ρ' := ⟨(MonoidHom.fst _ _).comp ((CSub (K := K) (n := n)).subtype.comp ρ'.1), fun g => by
    have : (((ρ'.1 g : CSub (K := K) (n := n)) : GL (Fin n) K × Kˣ).1).val.det =
        (((ρ'.1 g : CSub (K := K) (n := n)) : GL (Fin n) K × Kˣ).2 : K) ^ kn n := (ρ'.1 g).2
    show (((ρ'.1 g : CSub (K := K) (n := n)) : GL (Fin n) K × Kˣ).1).val.det = (χ g : K) ^ kn n
    rw [this, ρ'.2 g]⟩
  invFun ρ := ⟨((ρ.1.prod χ).codRestrict (CSub (K := K) (n := n)) fun g => ρ.2 g), fun _ => rfl⟩
  left_inv ρ' := by
    exact Subtype.ext (MonoidHom.ext fun g => Subtype.ext (Prod.ext rfl (ρ'.2 g).symm))
  right_inv ρ := rfl

/-- **Conjugacy.** Over an algebraically closed field, conjugation by any element of `GL_n` is
conjugation by an element of `SL_n` (`n ≥ 1`). -/
theorem exists_SL_conj [IsAlgClosed K] (hn : n ≠ 0) (A : GL (Fin n) K) :
    ∃ g : SpecialLinearGroup (Fin n) K, ∀ h : GL (Fin n) K,
      A * h * A⁻¹ = Matrix.SpecialLinearGroup.toGL g * h * (Matrix.SpecialLinearGroup.toGL g)⁻¹ := by
  obtain ⟨c₀, hc₀⟩ := IsAlgClosed.exists_pow_nat_eq ((A.val.det)⁻¹) (Nat.pos_of_ne_zero hn)
  have hdetA : A.val.det ≠ 0 := (Matrix.isUnit_iff_isUnit_det _).1 A.isUnit |>.ne_zero
  have hc₀ne : c₀ ≠ 0 := by
    rintro rfl; rw [zero_pow hn] at hc₀; exact (inv_ne_zero hdetA) hc₀.symm
  set c : Kˣ := Units.mk0 c₀ hc₀ne
  have hdet : (scal K n c * A).val.det = 1 := by
    simp [c, hc₀, hdetA]
  refine ⟨⟨(scal K n c * A).val, hdet⟩, fun h => ?_⟩
  have hgl : Matrix.SpecialLinearGroup.toGL (⟨(scal K n c * A).val, hdet⟩ : SpecialLinearGroup (Fin n) K)
      = scal K n c * A := Units.ext rfl
  rw [hgl]
  have h1 := scal_comm (n := n) c (A * h * A⁻¹)
  calc A * h * A⁻¹ = A * h * A⁻¹ * scal K n c * (scal K n c)⁻¹ := by group
    _ = scal K n c * (A * h * A⁻¹) * (scal K n c)⁻¹ := by rw [h1]
    _ = scal K n c * A * h * (scal K n c * A)⁻¹ := by group

/-- Conjugating a point of `GL_n × GL_1` by `Φ(g, μ)` conjugates the first coordinate by `g` and
leaves `s` fixed. Together with `exists_SL_conj`, `\hat{\tilde G}`-conjugacy of C-parameters
is `GL_n`-conjugacy. -/
lemma cmap_conj (g : SpecialLinearGroup (Fin n) K) (μ : Kˣ) (p : GL (Fin n) K × Kˣ) :
    cmap K n (g, μ) * p * (cmap K n (g, μ))⁻¹ =
      (Matrix.SpecialLinearGroup.toGL g * p.1 * (Matrix.SpecialLinearGroup.toGL g)⁻¹, p.2) := by
  ext1
  · simp only [cmap_apply, Prod.fst_mul, Prod.fst_inv, _root_.mul_inv_rev]
    have h1 := scal_comm (n := n) (μ ^ (n - 1)) (Matrix.SpecialLinearGroup.toGL g * p.1 *
      (Matrix.SpecialLinearGroup.toGL g)⁻¹)
    calc scal K n (μ ^ (n - 1)) * Matrix.SpecialLinearGroup.toGL g * p.1 *
          ((Matrix.SpecialLinearGroup.toGL g)⁻¹ * (scal K n (μ ^ (n - 1)))⁻¹)
        = scal K n (μ ^ (n - 1)) * (Matrix.SpecialLinearGroup.toGL g * p.1 *
            (Matrix.SpecialLinearGroup.toGL g)⁻¹) * (scal K n (μ ^ (n - 1)))⁻¹ := by group
      _ = _ := by rw [h1]; group
  · simp only [cmap_apply, Prod.snd_mul, Prod.snd_inv]
    rw [mul_comm (μ ^ 2) p.2, mul_inv_cancel_right]

/-! ### Parity facts for (D-iv) -/

/-- For even `n ≥ 2`, `n ∤ k_n`. This is the arithmetic behind (D-iv): a C-parameter of
determinant `ε^{k_n}` is a twist of an `SL_n`-parameter by a character `χ` only if
`n · HT(χ) = k_n · HT(ε)`. -/
theorem not_dvd_kn_of_even (hn : Even n) (hn0 : n ≠ 0) : ¬ (n : ℤ) ∣ (kn n : ℤ) := by
  rintro ⟨m, hm⟩
  obtain ⟨j, rfl⟩ := hn
  have hj : 1 ≤ j := by omega
  have h2 : (2 : ℤ) * kn (j + j) = ((j : ℤ) + j) * ((j : ℤ) + j - 1) := by
    have := two_mul_kn (j + j)
    zify [show 1 ≤ j + j by omega] at this
    exact this
  rw [hm] at h2
  push_cast at h2
  have hj' : (0 : ℤ) < j := by exact_mod_cast hj
  have h3 : ((j : ℤ) + j) * (2 * m - ((j : ℤ) + j - 1)) = 0 := by linear_combination h2
  rcases mul_eq_zero.1 h3 with h | h
  · linarith
  · omega

theorem kn_eq_of_odd (hn : Odd n) : kn n = n * ((n - 1) / 2) := by
  obtain ⟨j, rfl⟩ := hn
  unfold kn
  simp only [Nat.add_sub_cancel]
  rw [show 2 * j / 2 = j by omega, show (2 * j + 1) * (2 * j) = 2 * ((2 * j + 1) * j) by ring]
  omega

end PGLDecorated.CGroup
