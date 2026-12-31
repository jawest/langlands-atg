import PGLDecorated.CGroup
import PGLDecorated.Spectral

/-!
# Negative controls

Each control is a proved Lean statement. It shows that a hypothesis or restriction used elsewhere
is necessary, or it is the formal core of one of the dossier's false formulations (§9).

* **NC1 (square roots are needed in (D-iii)).** Over `ℝ`, the map `Φ` is *not* onto
  `{det h = s^{k_n}}`: `(1, -1)` lies in that subgroup for `n = 1`, but not in the range.
* **NC2 (the quotient by `⟨(e,-1)⟩` is needed).** `Φ` is not injective: `(e, -1) ≠ 1` but
  `Φ(e, -1) = 1`, for `n = 2` over `ℚ`. So `SL_n × GL_1` is not itself the C-group.
* **NC3 (F4 / D-iv).** For `n = 2` there is no integer `m` with `2m = k_2 = 1`. A character `χ`
  with `χ^2 = ε^{k_2}` would need Hodge–Tate weight `-1/2`. So the trivial representation of `PGL_2`
  (C-algebraic, determinant `ε`) is not a twist of an `SL_2`-parameter.
* **NC4 (F2: local conjugacy everywhere does not give global conjugacy).** Two representations
  `ℤ² → GL_2(ℚ)` have conjugate restrictions to each factor `ℤ` (the analogue of the decomposition
  groups at `p` and `q` in D2), yet they are not conjugate. This is the linear-algebra mechanism
  behind D2, and it is why Prop. 8.1's equivalence is strictly coarser than conjugacy.
* **NC6 (phase, not absolute value).** The sign character `χ` of `ℝ^×` is a nontrivial quadratic
  character with `‖χ‖ = 1`. So the absolute-value form of the weight-zero central test, i.e. the
  shape of the pinned `Rep.HasCentralExponent₃ 0` and `Rep.Unitary` (`∃ c, ‖c‖ = 1 ∧ …`), does
  not force a trivial central character. This is why `CuspCentral.lean` works with exact
  characters throughout (`TrivCC`, `IsCentralCharacter`). It is the archimedean shape of the
  correction that `trivCC_of_embedded` eliminates.
* **NC5 (Lemma 3.7 needs `m ≥ 1`).** Strings of length `0` are empty, so `k 0` is invisible:
  `strings (single 0 1) = strings 0`.
-/

set_option autoImplicit false

namespace PGLDecorated.NegativeControls

open Matrix PGLDecorated.CGroup

/-! ### NC1 -/

theorem nc1_not_onto_over_reals :
    ((1 : GL (Fin 1) ℝ), (-1 : ℝˣ)) ∈ CSub (K := ℝ) (n := 1) ∧
      ((1 : GL (Fin 1) ℝ), (-1 : ℝˣ)) ∉ (cmap ℝ 1).range := by
  refine ⟨by simp [CSub, kn], ?_⟩
  rintro ⟨⟨g, μ⟩, h⟩
  have h2 : μ ^ 2 = -1 := congrArg Prod.snd h
  have h3 := congrArg Units.val h2
  push_cast at h3
  nlinarith [sq_nonneg (μ : ℝ)]

/-! ### NC2 -/

theorem nc2_not_injective :
    (e (K := ℚ) (n := 2), (-1 : ℚˣ)) ≠ 1 ∧ cmap ℚ 2 (e, -1) = 1 := by
  refine ⟨fun h => ?_, (cmap_eq_one_iff _ _).2 (Or.inr ⟨rfl, rfl⟩)⟩
  have := congrArg (fun p => ((p.2 : ℚˣ) : ℚ)) h
  norm_num at this

/-! ### NC3 -/

theorem nc3_no_half_twist : ¬ ∃ m : ℤ, 2 * m = (kn 2 : ℤ) := by
  rintro ⟨m, hm⟩
  have : kn 2 = 1 := by decide
  rw [this] at hm
  omega

theorem nc3_even_general (n : ℕ) (hn : Even n) (hn0 : n ≠ 0) : ¬ ∃ m : ℤ, n * m = (kn n : ℤ) := by
  rintro ⟨m, hm⟩
  exact not_dvd_kn_of_even hn hn0 ⟨m, hm.symm⟩

/-! ### NC4 -/

/-- The unipotent matrix `u(c)`. -/
def u (c : ℚ) : Matrix (Fin 2) (Fin 2) ℚ := !![1, c; 0, 1]

lemma u_add (c d : ℚ) : u (c + d) = u c * u d := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [u, Matrix.mul_apply, Fin.sum_univ_two]; ring

/-- `ρ_{x,y}(a, b) = u(x a + y b)`: an additive-to-multiplicative homomorphism `ℤ² → GL_2(ℚ)`
(`u_add`). It is the extension class `x κ_p + y κ_q` of D2 in a two-generator model. -/
def rho (x y : ℚ) (g : ℤ × ℤ) : Matrix (Fin 2) (Fin 2) ℚ := u (x * g.1 + y * g.2)

lemma rho_add (x y : ℚ) (g h : ℤ × ℤ) : rho x y (g + h) = rho x y g * rho x y h := by
  simp only [rho, Prod.fst_add, Prod.snd_add, Int.cast_add, ← u_add]; congr 1; ring

/-- Restrictions to the first factor agree. -/
theorem nc4_local_first : ∀ a : ℤ, rho 1 1 (a, 0) = rho 1 2 (a, 0) := by
  intro a; simp [rho]

/-- Restrictions to the second factor are conjugate, by `diag(2, 1)`. -/
theorem nc4_local_second : ∃ T : Matrix (Fin 2) (Fin 2) ℚ, IsUnit T.det ∧
    ∀ b : ℤ, T * rho 1 1 (0, b) = rho 1 2 (0, b) * T := by
  refine ⟨!![2, 0; 0, 1], by simp [Matrix.det_fin_two], fun b => ?_⟩
  ext i j; fin_cases i <;> fin_cases j <;> simp [rho, u, Matrix.mul_apply, Fin.sum_univ_two]

/-- The two representations are not conjugate. -/
theorem nc4_not_global : ¬ ∃ T : Matrix (Fin 2) (Fin 2) ℚ, IsUnit T.det ∧
    ∀ g : ℤ × ℤ, T * rho 1 1 g = rho 1 2 g * T := by
  rintro ⟨T, hT, h⟩
  have h1 := h (1, 0)
  have h2 := h (0, 1)
  have : rho 1 1 (1, 0) = rho 1 1 (0, 1) := by simp [rho]
  rw [this, h2] at h1
  -- `u(2) T = u(1) T` with `T` invertible forces `u(2) = u(1)`
  have hinv : Invertible T := T.invertibleOfIsUnitDet hT
  have h3 : rho 1 2 (0, 1) = rho 1 2 (1, 0) := by
    have := congrArg (· * ⅟T) h1
    simpa [Matrix.mul_assoc] using this
  have := congrFun (congrFun h3 0) 1
  simp [rho, u] at this

/-! ### NC5 -/

theorem nc5_length_zero_invisible :
    strings (Finsupp.single 0 1) = strings 0 ∧ (Finsupp.single 0 1 : ℕ →₀ ℕ) ≠ 0 := by
  refine ⟨?_, by simp⟩
  simp [strings, str, Finsupp.sum_single_index]


/-! ### NC6 -/

/-- The sign character of `ℝ^×`, a nontrivial quadratic character of absolute value one. -/
noncomputable def signChar : ℝˣ →* ℂˣ where
  toFun z := if 0 < (z : ℝ) then 1 else -1
  map_one' := by simp
  map_mul' a b := by
    have ha := a.ne_zero
    have hb := b.ne_zero
    rcases lt_or_gt_of_ne ha with ha' | ha' <;> rcases lt_or_gt_of_ne hb with hb' | hb'
    · simp [Units.val_mul, mul_pos_of_neg_of_neg ha' hb', not_lt.2 ha'.le, not_lt.2 hb'.le]
    · simp [Units.val_mul, not_lt.2 (mul_neg_of_neg_of_pos ha' hb').le, not_lt.2 ha'.le, hb']
    · simp [Units.val_mul, not_lt.2 (mul_neg_of_pos_of_neg ha' hb').le, ha', not_lt.2 hb'.le]
    · simp [Units.val_mul, mul_pos ha' hb', ha', hb']

theorem nc6_abs_one (z : ℝˣ) : ‖((signChar z : ℂˣ) : ℂ)‖ = 1 := by
  simp only [signChar, MonoidHom.coe_mk, OneHom.coe_mk]
  split_ifs <;> simp

theorem nc6_quadratic (z : ℝˣ) : signChar z ^ 2 = 1 := by
  simp only [signChar, MonoidHom.coe_mk, OneHom.coe_mk]
  split_ifs <;> simp

theorem nc6_nontrivial : signChar ≠ 1 := by
  intro h
  have := congrArg (fun χ : ℝˣ →* ℂˣ => ((χ (-1) : ℂˣ) : ℂ)) h
  simp [signChar] at this

/-- The absolute-value test does not determine the phase: there is a nontrivial character of
`ℝ^×` passing it. -/
theorem nc6_abs_test_insufficient :
    ¬ ∀ χ : ℝˣ →* ℂˣ, (∀ z, ‖((χ z : ℂˣ) : ℂ)‖ = 1) → χ = 1 :=
  fun h => nc6_nontrivial (h signChar nc6_abs_one)

end PGLDecorated.NegativeControls
