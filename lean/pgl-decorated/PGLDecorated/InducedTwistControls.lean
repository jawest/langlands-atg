import PGLDecorated.InducedTwist

/-!
# Regression checks for the induced twist

* mixed block sizes `m = (1, 2)`: `Quotient` and `Constituent` equivalences at `s = 1/2`;
* the modular exponents `rho (1, 2) = (1, -1/2)`, which the twist does not touch;
* central exponents: the displayed exponents of the blocks shift by `(1/2, 1/2)`, while the powers of
  the scalar central actions shift by `(m_i s) = (1/2, 1)`;
* nonzero denominators and the inverse transport.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Matrix
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence

variable {F : Type} [Field F] [NumberField F]

/-- Mixed block sizes `(1, 2)`, `s = 1/2`. -/
example (P : Rep F (∑ i, ![1, 2] i)) (σ : ∀ i, Rep F (![1, 2] i)) :
    (P.Quotient σ ↔ (twistRep P (1 / 2)).Quotient fun i => twistRep (σ i) (1 / 2)) ∧
      (P.Constituent σ ↔ (twistRep P (1 / 2)).Constituent fun i => twistRep (σ i) (1 / 2)) :=
  ⟨quotient_twist_iff P σ (1 / 2), constituent_twist_iff P σ (1 / 2)⟩

/-- The Levi determinant identity at block sizes `(1, 2)`. -/
example {A : Type} [CommRing A] (p : GL (Fin (∑ i, ![1, 2] i)) A) (y : ∀ i, GL (Fin (![1, 2] i)) A)
    (h : HasLeviBlocks p y) :
    (p : Matrix (Fin (∑ i, ![1, 2] i)) (Fin (∑ i, ![1, 2] i)) A).det =
      ((y 0 : GL (Fin (![1, 2] 0)) A) : Matrix (Fin (![1, 2] 0)) (Fin (![1, 2] 0)) A).det *
        ((y 1 : GL (Fin (![1, 2] 1)) A) : Matrix (Fin (![1, 2] 1)) (Fin (![1, 2] 1)) A).det := by
  rw [det_of_hasLeviBlocks h, Fin.prod_univ_two]

/-- **Modular exponents for blocks `(1, 2)`:** `rho = (1, -1/2)`, the same before and after the twist
(the twist never changes `rho m i`). -/
theorem rho_one_two : rho ![1, 2] 0 = 1 ∧ rho ![1, 2] 1 = -1 / 2 := by
  constructor <;> simp [rho, Finset.sum_filter, Fin.sum_univ_two]

/-- **Displayed block exponents shift by `s` in every rank**, while the modulus of the scalar central
witness changes by `|z|^{m_i s}`: for `s = 1/2` and block sizes `1, 2` the latter are `1/2` and `1`. -/
theorem central_exponent_shift_controls (x : ℝ) :
    ((1 : ℕ) : ℝ) * (x + 1 / 2) - ((1 : ℕ) : ℝ) * x = 1 / 2 ∧
      ((2 : ℕ) : ℝ) * (x + 1 / 2) - ((2 : ℕ) : ℝ) * x = 1 := by
  constructor <;> push_cast <;> ring

/-- `HasCentralExponent₃` at the two block sizes with the same `s = 1/2`: both displayed exponents
move to `x + 1/2`. -/
example (σ₁ : Rep F 1) (σ₂ : Rep F 2) (x₁ x₂ : ℝ) (h₁ : σ₁.HasCentralExponent₃ x₁)
    (h₂ : σ₂.HasCentralExponent₃ x₂) :
    (twistRep σ₁ (1 / 2)).HasCentralExponent₃ (x₁ + 1 / 2) ∧
      (twistRep σ₂ (1 / 2)).HasCentralExponent₃ (x₂ + 1 / 2) :=
  ⟨hasCentralExponent₃_twistRep h₁ _, hasCentralExponent₃_twistRep h₂ _⟩

/-- **Nonzero denominators and the inverse.** With `P.W ≠ ⊥`, the twisted denominator is nonzero and
`T_{-s}` returns exactly `P`; the `Quotient` equivalence holds in both directions. -/
theorem quotient_inverse_nonzero_W {r : ℕ} {m : Fin r → ℕ} (P : Rep F (∑ i, m i)) (hW : P.W ≠ ⊥)
    (σ : ∀ i, Rep F (m i)) (s : ℝ) :
    (twistRep P s).W ≠ ⊥ ∧ twistRep (twistRep P s) (-s) = P ∧
      (P.Quotient σ ↔ (twistRep P s).Quotient fun i => twistRep (σ i) s) :=
  ⟨(twistRep_neg_nonzero_W P hW s).1, twistRep_neg P s, quotient_twist_iff P σ s⟩

/-- `s = 0` changes nothing. -/
example {r : ℕ} {m : Fin r → ℕ} (P : Rep F (∑ i, m i)) (σ : ∀ i, Rep F (m i)) :
    (twistRep P 0).Quotient (fun i => twistRep (σ i) 0) ↔ P.Quotient σ := by
  simp only [twistRep_zero]

end PGLDecorated

end
