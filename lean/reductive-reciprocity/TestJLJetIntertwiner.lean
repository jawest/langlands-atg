import ReductiveReciprocity.JLJetIntertwiner

open ReductiveReciprocity.JLJetIntertwiner

variable {K : Type*} [Field K] {a b : ℕ → K}

-- At the first possible corner there is no gap condition.
example {P : Matrix (Fin 3) (Fin 3) K}
    (ha : a 1 ≠ 0) (e : P * jet 3 a = jet 3 b * P) :
    ((b 1 / a 1) ^ 2 * a 2 - b 2) * P 0 0 =
      b 1 * P 1 0 - P 2 1 * a 1 := by
  exact discrepancy ha e (z := 0) (u := 1) (v := 1) (m := 2)
    rfl rfl rfl (by decide) (by intro n h h'; change n < 2 at h'; omega)

-- Degree four in length six allows an arbitrary fifth coefficient.
example {P : Matrix (Fin 6) (Fin 6) K}
    (ha : a 1 ≠ 0) (e : P * jet 6 a = jet 6 b * P)
    (h₂ : a 2 = 0 ∧ b 2 = 0) (h₃ : a 3 = 0 ∧ b 3 = 0) :
    P 4 1 * a 1 + P 4 4 * a 4 = b 1 * P 3 0 + b 4 * P 0 0 := by
  refine corner ha e (z := 0) (u := 1) (v := 3) (m := 4)
    rfl rfl rfl (by decide) ?_
  intro n hn hn'
  change n < 4 at hn'
  rcases (by omega : n = 2 ∨ n = 3) with rfl | rfl
  · exact h₂
  · exact h₃

-- Reject a proposed intertwiner with a forbidden upper entry.
example {P : Matrix (Fin 5) (Fin 5) K}
    (ha : a 1 ≠ 0) (h : P 2 3 ≠ 0) : P * jet 5 a ≠ jet 5 b * P :=
  fun e => h (lower ha e 2 3 (by decide))

-- Invertibility plus the jet equation forces a nonzero pivot.
example {P Q : Matrix (Fin 4) (Fin 4) K}
    (ha : a 1 ≠ 0) (e : P * jet 4 a = jet 4 b * P) (inv : P * Q = 1) :
    P 0 0 ≠ 0 := by
  intro h
  have eq := pivot inv (z := 0) rfl (lower ha e)
  simp [h] at eq

#print axioms ReductiveReciprocity.JLJetIntertwiner.lower
#print axioms ReductiveReciprocity.JLJetIntertwiner.diagonal_step
#print axioms ReductiveReciprocity.JLJetIntertwiner.diagonal
#print axioms ReductiveReciprocity.JLJetIntertwiner.corner
#print axioms ReductiveReciprocity.JLJetIntertwiner.discrepancy
#print axioms ReductiveReciprocity.JLJetIntertwiner.pivot
