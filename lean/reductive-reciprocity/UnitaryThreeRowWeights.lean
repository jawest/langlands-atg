import UnitaryAllLengths

/-!
# Doubled Weil exponents of the three-row unitary strings (Lean 4.19.0)

Arithmetic only. Each pair (length, twice the centre) has the meaning given in
UnitaryLengths. The ordinary strings of the two branches are inputs. The proof
computes five residual permutations, then adds the outer pair by induction.
Signs refer to the pure forms, including both odd-dimensional pure data.
There are no assertions here about parameter identification or transfer.
-/

namespace ReductiveReciprocity.UnitaryLengths.ThreeRowWeights

def residual : Nat → Blocks
  | 0 => []
  | 1 => [(3,0)]
  | 2 => [(4,0),(2,0)]
  | t+3 => [(t+5,0),(t+3,0),(t+1,0)]

/-- Increasing b to b+2 adds two length-three strings with doubled centres ±(b+1). -/
def wrap (b : Nat) (xs : Blocks) : Blocks :=
  (3, (b : Int)+1) :: (xs ++ [(3, -((b : Int)+1))])

def shell (t : Nat) : Nat → Blocks
  | 0 => residual t
  | r+1 => wrap (t+2*r) (shell t r)

theorem eval_step (b : Nat) : evaluation 3 (b+2) = wrap b (evaluation 3 b) := by
  simp only [evaluation, AllLengths.line_step, List.map_cons, List.map_append,
    List.map_nil, wrap]

theorem shell_perm (t r : Nat) (ht : t ≤ 4) :
    (weights (shell t r)).Perm (weights (evaluation 3 (t+2*r))) := by
  induction r with
  | zero =>
    have five : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 := by omega
    rcases five with h | h | h | h | h <;> subst t <;> decide
  | succ r ih =>
    rw [shell, show t+2*(r+1) = t+2*r+2 by omega, eval_step]
    simp only [weights, wrap, List.flatMap_cons, List.flatMap_append, List.flatMap_nil]
    exact (ih.append_right _).append_left _


/-- Odd b = 3+2r on either pure form. The two conjuncts are P and Q. -/
theorem odd (r : Nat) :
    (weights (shell 3 r)).Perm (weights (evaluation 3 (3+2*r))) ∧
    (weights (shell 1 (r+1))).Perm (weights (evaluation 3 (3+2*r))) := by
  refine ⟨shell_perm 3 r (by decide), ?_⟩
  rw [show 3+2*r = 1+2*(r+1) by omega]
  exact shell_perm 1 (r+1) (by decide)

/-- Even b = 4+2r. Positive P and Q, followed by the shared negative parameter. -/
theorem even (r : Nat) :
    (weights (shell 4 r)).Perm (weights (evaluation 3 (4+2*r))) ∧
    (weights (shell 0 (r+2))).Perm (weights (evaluation 3 (4+2*r))) ∧
    (weights (shell 2 (r+1))).Perm (weights (evaluation 3 (4+2*r))) := by
  refine ⟨shell_perm 4 r (by decide), ?_, ?_⟩
  · rw [show 4+2*r = 0+2*(r+2) by omega]
    exact shell_perm 0 (r+2) (by decide)
  · rw [show 4+2*r = 2+2*(r+1) by omega]
    exact shell_perm 2 (r+1) (by decide)

/-- Compare any two allowed terminals at the same b, across branches and forms. -/
theorem across_forms (t u r s : Nat) (ht : t ≤ 4) (hu : u ≤ 4)
    (h : t+2*r = u+2*s) :
    (weights (shell t r)).Perm (weights (shell u s)) := by
  have p := shell_perm t r ht
  rw [h] at p
  exact p.trans (shell_perm u s hu).symm

theorem counts (t r : Nat) (ht : t ≤ 4) (z : Int) :
    (weights (shell t r)).count z = (weights (evaluation 3 (t+2*r))).count z :=
  (shell_perm t r ht).count_eq z

#print axioms eval_step
#print axioms shell_perm
#print axioms odd
#print axioms even
#print axioms across_forms
#print axioms counts
end ReductiveReciprocity.UnitaryLengths.ThreeRowWeights
