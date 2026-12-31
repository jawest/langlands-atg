/-
Bridge to the Laurent polynomial statement of (1): `strMul K` is
multiplication by `B_K(T) = 1 + T + ⋯ + T^(K-1)` in `ℤ[T,T⁻¹]`, so
admissibility is literally `M_U(T) = B_K(T) Q_U(T)` with `Q_U ≥ 0`, and the
quotient is unique because `ℤ[T,T⁻¹]` is a domain (a second proof of
`strMul_injective`).

This file is tied to the Mathlib pinned by gln 9924a35 (Lean 4.34.1), where
`AddMonoidAlgebra` is a structure with field `coeff`.
-/
import InnerGLCore.StringDivision

namespace InnerGL

open Finset LaurentPolynomial

/-- `M ↦ ∑_j M(j) T^j`. -/
def toLaurent (Q : Mult) : LaurentPolynomial ℤ := AddMonoidAlgebra.ofCoeff Q

/-- The minimal string polynomial `B_K = 1 + T + ⋯ + T^(K-1)`. -/
noncomputable def stringPoly (K : ℕ) : LaurentPolynomial ℤ := ∑ i ∈ range K, T (i : ℤ)

theorem toLaurent_coeff (Q : Mult) (j : ℤ) : (toLaurent Q).coeff j = Q j := rfl

theorem toLaurent_injective : Function.Injective toLaurent :=
  fun _ _ h => AddMonoidAlgebra.ofCoeff_injective h

theorem coeff_T_mul (i j : ℤ) (p : LaurentPolynomial ℤ) : (T i * p).coeff j = p.coeff (j - i) := by
  rw [T, AddMonoidAlgebra.coeff_single_mul_apply, one_mul]
  congr 1; ring

theorem toLaurent_strMul (K : ℕ) (Q : Mult) : toLaurent (strMul K Q) = stringPoly K * toLaurent Q := by
  apply LaurentPolynomial.ext; intro j
  rw [toLaurent_coeff, strMul_apply, stringPoly, Finset.sum_mul, AddMonoidAlgebra.coeff_sum,
    Finsupp.finsetSum_apply]
  exact sum_congr rfl fun i _ => by rw [coeff_T_mul]; rfl

theorem stringPoly_ne_zero {K : ℕ} (hK : 0 < K) : stringPoly K ≠ 0 := by
  intro h
  have h1 := toLaurent_strMul K (Finsupp.single 0 1)
  rw [h, zero_mul] at h1
  have h0 : strMul K 0 = 0 := by ext j; simp [strMul_apply]
  have h2 : strMul K (Finsupp.single 0 1) = strMul K 0 := by
    apply toLaurent_injective; rw [h1, h0]; rfl
  have h3 := congrArg (fun F : Mult => F 0) (strMul_injective hK h2)
  simp at h3

/-- (1) in its literal Laurent form. -/
theorem admissible_iff_laurent (K : ℕ) (M : Mult) :
    Admissible K M ↔ ∃ Q : Mult, Nonneg Q ∧ toLaurent M = stringPoly K * toLaurent Q := by
  constructor
  · rintro ⟨Q, hQ, h⟩; exact ⟨Q, hQ, by rw [← h, toLaurent_strMul]⟩
  · rintro ⟨Q, hQ, h⟩
    exact ⟨Q, hQ, toLaurent_injective (by rw [toLaurent_strMul, h])⟩

/-- Uniqueness of the quotient via the domain property of `ℤ[T,T⁻¹]`. -/
theorem quotient_unique_laurent {K : ℕ} (hK : 0 < K) {Q Q' : Mult}
    (h : stringPoly K * toLaurent Q = stringPoly K * toLaurent Q') : Q = Q' :=
  toLaurent_injective (mul_left_cancel₀ (stringPoly_ne_zero hK) h)

end InnerGL
