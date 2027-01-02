import ReductiveReciprocity.JLAdjacentComparison
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.NormNum

open ReductiveReciprocity ReductiveReciprocity.JLAdjacentComparison
  ReductiveReciprocity.JLParityPropagation

#print axioms shifted_comparison
#print axioms Comparison
#print axioms consecutive
#print axioms second_zero
#print axioms JLAdjacentComparison.odd_rigidity

-- An exceptional set containing both obvious test shifts.
example (x y : ℚ) (prod : ∀ n : ℤ, n ∉ ({0,1,7} : Finset ℤ) →
    (n + x) * (n + y) = (n + (2 : ℚ)) * (n + (5 : ℚ)))
    (d : y - x = 5 - 2) : x = 2 ∧ y = 5 :=
  shifted_comparison {0,1,7} prod d

-- Swapping the readings passes every product test but fails the commutator.
example : (∀ n : ℤ, (n + (2 : ℚ)) * (n + (5 : ℚ)) = (n + (5 : ℚ)) * (n + (2 : ℚ))) ∧
    (5 : ℚ) - 2 ≠ 2 - 5 := by
  exact ⟨fun _ => mul_comm _ _, by norm_num⟩

-- A missing arrow can support two equal nonconstant ratios.
example :
    let f : Bool → ℚˣ := fun p => if p then -1 else 1
    let r : ℕ → Bool → ℚˣ := fun i => if i = 1 then f else 1
    ratio r 0 = ratio r 1 ∧ ratio r 0 ≠ 1 := by
  intro f r
  have cmp : Comparison 3 (fun _ => True) (fun _ => False) r
      (fun _ _ => (1 : ℚ)) (fun _ p => ↑(f p)) := by
    constructor
    · intro i hi _ p
      have cases' : i = 0 ∨ i = 1 := by omega
      rcases cases' with rfl | rfl <;> cases p <;> simp [ratio, r, f, div_eq_mul_inv]
    · intro i _ _ _ p
      simp
  refine ⟨(consecutive cmp (i := 0) (by decide) trivial trivial).1, ?_⟩
  intro he
  have hh := congrArg Units.val (congrFun he true)
  norm_num [ratio, r, f] at hh
