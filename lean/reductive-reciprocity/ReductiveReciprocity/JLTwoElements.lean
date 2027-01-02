import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Abel

/-!
# Two elements that must be compared together

The matrix algebra behind the two-element test of `jl-integral-companions.tex`, §1.
Work over an arbitrary commutative ring `R`, zero divisors allowed (for example
`O/ϖ^r`), with square matrices on a finite index type. Fix `A` with a unit entry.

* `two_element`: an intertwiner `P` with a left inverse satisfying
  `P (1 + A) = (1 + A) P` and `P (1 + tA) = (1 + t'A) P` forces `t = t'`. Nothing is
  assumed about the shape of `P`.
* `two_element_mul`: with a common multiplier `m`, the equations
  `P (1 + mA) = (1 + mA) P` and `P (1 + mtA) = (1 + mt'A) P` force `m (t - t') = 0`.
  When `A² = 0`, the same holds for the `m`-th powers of `1 + A` and `1 + tA`.
* `centralizer_eq`: for `V(g) = (1 + c(g) A) T(g)` with `A² = 0` and some `g₁` with
  `V(g₁) = 1 + A`, the matrices commuting with every `V(g)` are exactly those commuting
  with `A` and with every `T(g)`.

The Galois input (Kummer coordinates, `(x, y)(N) = ℤ₃²`) is not formalized. It
enters only through hypotheses such as `V(g₁) = 1 + A` and `V(g₂) = 1 + tA`.
-/

namespace ReductiveReciprocity.JLTwoElements

open Matrix

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

omit [Fintype ι] [DecidableEq ι] in
/-- A unit entry detects scalars: `s • A = 0` forces `s = 0`. -/
theorem eq_zero_of_smul_eq_zero {A : Matrix ι ι R} {i j : ι} (hA : IsUnit (A i j)) {s : R}
    (h : s • A = 0) : s = 0 := by
  have hij := congrFun (congrFun h i) j
  rw [smul_apply, smul_eq_mul, zero_apply] at hij
  exact hA.mul_left_eq_zero.1 hij

/-- Commuting with `1 + A` is commuting with `A`. -/
theorem commute_of_one_add {P A : Matrix ι ι R} (h : P * (1 + A) = (1 + A) * P) :
    P * A = A * P := by
  rw [mul_add, add_mul, mul_one, one_mul] at h
  exact add_left_cancel h

/-- Cancel an intertwiner with a left inverse. -/
theorem smul_eq_zero_of_left_inv {A P Q : Matrix ι ι R} (hQ : Q * P = 1) {s : R}
    (h : s • (P * A) = 0) : s • A = 0 := by
  have := congrArg (Q * ·) h
  simp only [mul_smul_comm, ← mul_assoc, hQ, one_mul, mul_zero] at this
  exact this

/-- **The two-element test.** A single intertwiner with a left inverse between
`(1 + A, 1 + tA)` and `(1 + A, 1 + t'A)` forces `t = t'`. -/
theorem two_element {A P Q : Matrix ι ι R} {i j : ι} (hA : IsUnit (A i j)) (hQ : Q * P = 1)
    {t t' : R} (h₁ : P * (1 + A) = (1 + A) * P) (h₂ : P * (1 + t • A) = (1 + t' • A) * P) :
    t = t' := by
  have hc := commute_of_one_add h₁
  rw [mul_add, add_mul, mul_one, one_mul, mul_smul_comm, smul_mul_assoc, ← hc] at h₂
  have h : (t - t') • (P * A) = 0 := by
    rw [sub_smul, add_left_cancel h₂, sub_self]
  exact sub_eq_zero.1 (eq_zero_of_smul_eq_zero hA (smul_eq_zero_of_left_inv hQ h))

/-- The same for an invertible intertwiner. -/
theorem two_element_of_isUnit {A P : Matrix ι ι R} {i j : ι} (hA : IsUnit (A i j))
    (hP : IsUnit P) {t t' : R} (h₁ : P * (1 + A) = (1 + A) * P)
    (h₂ : P * (1 + t • A) = (1 + t' • A) * P) : t = t' := by
  obtain ⟨Q, hQ⟩ := hP.exists_left_inv
  exact two_element hA hQ h₁ h₂

/-- **Common multiplier.** If the intertwining is only known after multiplying the
arrow by `m`, then `m (t - t') = 0`. -/
theorem two_element_mul {A P Q : Matrix ι ι R} {i j : ι} (hA : IsUnit (A i j))
    (hQ : Q * P = 1) (m : R) {t t' : R} (h₁ : P * (1 + m • A) = (1 + m • A) * P)
    (h₂ : P * (1 + (m * t) • A) = (1 + (m * t') • A) * P) : m * (t - t') = 0 := by
  rw [mul_add, add_mul, mul_one, one_mul, mul_smul_comm, smul_mul_assoc] at h₁
  have hc : m • (A * P) = m • (P * A) := (add_left_cancel h₁).symm
  rw [mul_add, add_mul, mul_one, one_mul, mul_smul_comm, smul_mul_assoc] at h₂
  have e := add_left_cancel h₂
  have e' : (m * t') • (A * P) = (m * t') • (P * A) := by
    rw [mul_comm m t', ← smul_smul, hc, smul_smul]
  have h : (m * (t - t')) • (P * A) = 0 := by
    rw [mul_sub, sub_smul, e, e', sub_self]
  exact eq_zero_of_smul_eq_zero hA (smul_eq_zero_of_left_inv hQ h)

/-- With `A² = 0`, `(1 + sA)^m = 1 + (m s) A`. -/
theorem one_add_smul_pow {A : Matrix ι ι R} (hA2 : A * A = 0) (s : R) (m : ℕ) :
    (1 + s • A) ^ m = 1 + ((m : R) * s) • A := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ, ih, add_mul, one_mul, mul_add, mul_one, smul_mul_smul_comm, hA2, smul_zero,
      add_zero, Nat.cast_succ, add_mul, one_mul, add_smul]
    abel

/-- **Powers.** If one intertwiner relates the `m`-th powers of the two pairs, then
`m (t - t') = 0`. This is the finite-restriction statement: the integer `m` cannot
be cancelled in general. -/
theorem two_element_pow {A P Q : Matrix ι ι R} {i j : ι} (hA : IsUnit (A i j))
    (hA2 : A * A = 0) (hQ : Q * P = 1) (m : ℕ) {t t' : R}
    (h₁ : P * (1 + A) ^ m = (1 + A) ^ m * P)
    (h₂ : P * (1 + t • A) ^ m = (1 + t' • A) ^ m * P) : (m : R) * (t - t') = 0 := by
  have e : (1 + A) = 1 + (1 : R) • A := by rw [one_smul]
  rw [e, one_add_smul_pow hA2, mul_one] at h₁
  rw [one_add_smul_pow hA2, one_add_smul_pow hA2] at h₂
  exact two_element_mul hA hQ (m : R) h₁ h₂

/-- If `m` is a unit (for example in characteristic zero after inverting `m`), the
powers already force `t = t'`. -/
theorem two_element_pow_of_isUnit {A P Q : Matrix ι ι R} {i j : ι} (hA : IsUnit (A i j))
    (hA2 : A * A = 0) (hQ : Q * P = 1) {m : ℕ} (hm : IsUnit (m : R)) {t t' : R}
    (h₁ : P * (1 + A) ^ m = (1 + A) ^ m * P)
    (h₂ : P * (1 + t • A) ^ m = (1 + t' • A) ^ m * P) : t = t' := by
  have h := two_element_pow hA hA2 hQ m h₁ h₂
  exact sub_eq_zero.1 ((hm.mul_right_eq_zero).1 h)

/-! ## The shear family and its centralizer -/

variable {G : Type*}

/-- `V(g) = (1 + c(g) A) T(g)`. -/
def V (A : Matrix ι ι R) (T : G → Matrix ι ι R) (c : G → R) (g : G) : Matrix ι ι R :=
  (1 + c g • A) * T g

/-- `1 - sA` inverts `1 + sA` when `A² = 0`. -/
theorem one_sub_mul_one_add {A : Matrix ι ι R} (hA2 : A * A = 0) (s : R) :
    (1 - s • A) * (1 + s • A) = 1 := by
  rw [sub_mul, one_mul, mul_add, mul_one, smul_mul_smul_comm, hA2, smul_zero, add_zero]
  abel

/-- **Centralizer identity.** If `A² = 0` and `V(g₁) = 1 + A` for some `g₁`, then
the centralizer of all `V(g)` is the common centralizer of `A` and all `T(g)`. -/
theorem centralizer_eq {A : Matrix ι ι R} (hA2 : A * A = 0) (T : G → Matrix ι ι R)
    (c : G → R) {g₁ : G} (hg₁ : V A T c g₁ = 1 + A) :
    {P : Matrix ι ι R | ∀ g, P * V A T c g = V A T c g * P} =
      {P | P * A = A * P ∧ ∀ g, P * T g = T g * P} := by
  ext P
  constructor
  · intro hP
    have hA : P * A = A * P := commute_of_one_add (hg₁ ▸ hP g₁)
    have hs : ∀ s : R, P * (1 + s • A) = (1 + s • A) * P := fun s => by
      rw [mul_add, add_mul, mul_one, one_mul, mul_smul_comm, smul_mul_assoc, hA]
    refine ⟨hA, fun g => ?_⟩
    have h := hP g
    simp only [V] at h
    rw [← mul_assoc, hs, mul_assoc, mul_assoc] at h
    have := congrArg ((1 - c g • A) * ·) h
    simp only [← mul_assoc, one_sub_mul_one_add hA2, one_mul] at this
    exact this
  · rintro ⟨hA, hT⟩ g
    have hs : P * (1 + c g • A) = (1 + c g • A) * P := by
      rw [mul_add, add_mul, mul_one, one_mul, mul_smul_comm, smul_mul_assoc, hA]
    simp only [V]
    rw [← mul_assoc, hs, mul_assoc, hT, mul_assoc]

/-- **Representation law.** If `T` is multiplicative, `T(g) A = ε(g) A T(g)`, `c` is an
`ε`-cocycle and `A² = 0`, then `V` is multiplicative. -/
theorem V_mul [Mul G] {A : Matrix ι ι R} (hA2 : A * A = 0) {T : G → Matrix ι ι R}
    {c ε : G → R} (hT : ∀ g h, T (g * h) = T g * T h)
    (hTA : ∀ g, T g * A = ε g • (A * T g)) (hc : ∀ g h, c (g * h) = c g + ε g * c h)
    (g h : G) : V A T c (g * h) = V A T c g * V A T c h := by
  have key : T g * (1 + c h • A) = (1 + (ε g * c h) • A) * T g := by
    rw [mul_add, mul_one, mul_smul_comm, hTA, smul_smul, add_mul, one_mul, smul_mul_assoc,
      mul_comm (c h)]
  have prod : (1 + c g • A) * (1 + (ε g * c h) • A) = 1 + (c g + ε g * c h) • A := by
    rw [mul_add, mul_one, add_mul, one_mul, smul_mul_smul_comm, hA2, smul_zero, add_zero,
      add_smul]
    abel
  simp only [V]
  rw [hT, hc, ← prod]
  calc _ = (1 + c g • A) * ((1 + (ε g * c h) • A) * T g) * T h := by simp only [mul_assoc]
    _ = (1 + c g • A) * (T g * (1 + c h • A)) * T h := by rw [key]
    _ = _ := by simp only [mul_assoc]

/-- **The test for the family `c_t = x + t y`.** Suppose `g₁, g₂` act trivially through
`T` with Kummer pairs `(1, 0)` and `(0, 1)`. Then a single invertible intertwiner from
`V_t` to `V_{t'}` forces `t = t'`. -/
theorem family_eq {A : Matrix ι ι R} {i j : ι} (hA : IsUnit (A i j)) {T : G → Matrix ι ι R}
    {x y : G → R} {g₁ g₂ : G} (hT₁ : T g₁ = 1) (hT₂ : T g₂ = 1) (hx₁ : x g₁ = 1)
    (hy₁ : y g₁ = 0) (hx₂ : x g₂ = 0) (hy₂ : y g₂ = 1) {P : Matrix ι ι R} (hP : IsUnit P)
    {t t' : R}
    (hI : ∀ g, P * V A T (fun g => x g + t * y g) g = V A T (fun g => x g + t' * y g) g * P) :
    t = t' := by
  have h₁ := hI g₁
  have h₂ := hI g₂
  simp only [V, hT₁, hT₂, hx₁, hy₁, hx₂, hy₂, mul_zero, add_zero, mul_one, zero_add,
    one_smul] at h₁ h₂
  exact two_element_of_isUnit hA hP h₁ h₂

end ReductiveReciprocity.JLTwoElements
