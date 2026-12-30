import Std

/-!
# Three-row unitary partitions
Lean 4.19.0, Std only. The partition table is input. This file proves arithmetic
of block lengths and the Jordan rank formula, with no claim about the local
correspondence, Jacquet functors, enhancements, or transfer.
-/

namespace ReductiveReciprocity.UnitaryLengths.ThreeRow

/-- A block of size n contributes max(n-k,0) to the rank of the k-th power. -/
def power (xs : List Nat) (k : Nat) : Nat :=
  (xs.map (fun n => n - k)).sum

def evaluated (b : Nat) := List.replicate b 3
def oddP (b : Nat) := 5 :: (List.replicate (b-2) 3 ++ [1])
def plusP (b : Nat) := 6 :: 4 :: (List.replicate (b-4) 3 ++ [2])
def minusP (b : Nat) := 4 :: (List.replicate (b-2) 3 ++ [2])
def minusQ (b : Nat) := [4] ++ List.replicate (b-2) 3 ++ [2]

private theorem copies (n x : Nat) (ys : List Nat) :
    (List.replicate n x ++ ys).sum = n * x + ys.sum := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, List.cons_append, List.sum_cons, ih, Nat.succ_mul]
    omega

theorem evaluated_power (b k : Nat) : power (evaluated b) k = b * (3-k) := by
  simp [power, evaluated]

/-- All dimensions are 3b. The lower bounds suffice even without parity. -/
theorem dimensions (b : Nat) (h : 3 ≤ b) :
    (evaluated b).sum = 3*b ∧ (oddP b).sum = 3*b ∧
    (minusP b).sum = 3*b ∧ (minusQ b).sum = 3*b ∧
    (4 ≤ b → (plusP b).sum = 3*b) := by
  have e : (evaluated b).sum = b * 3 := by
    simp [evaluated]
  simp only [e, oddP, plusP, minusP, minusQ, List.cons_append, List.nil_append,
    List.sum_cons, copies, List.sum_nil]
  omega

/-- The two negative-form inputs give the identical partition at every b. -/
theorem minus_equal (b : Nat) :
    minusP b = minusQ b ∧ ∀ k, power (minusP b) k = power (minusQ b) k :=
  ⟨rfl, fun _ => rfl⟩

/-- Exact excess over the evaluated ranks, starting with power zero. -/
def oddGap : Nat → Nat
  | 2 | 4 => 1
  | 3 => 2
  | _ => 0

def plusGap : Nat → Nat
  | 1 | 5 => 1
  | 2 | 4 => 2
  | 3 => 4
  | _ => 0

def minusGap : Nat → Nat
  | 3 => 1
  | _ => 0

theorem all_powers (b k : Nat) (h : 3 ≤ b) :
    power (oddP b) k = power (evaluated b) k + oddGap k ∧
    power (minusP b) k = power (evaluated b) k + minusGap k ∧
    (4 ≤ b → power (plusP b) k = power (evaluated b) k + plusGap k) := by
  simp only [evaluated_power]
  simp only [oddP, plusP, minusP, power, List.map_cons,
    List.map_append, List.map_replicate, List.map_nil, List.sum_cons, copies, List.sum_nil]
  match k with
  | 0 | 1 | 2 | 3 | 4 | 5 =>
    simp [oddGap, plusGap, minusGap] <;> omega
  | k + 6 =>
    have e : 3 - (k+6) = 0 := by omega
    simp [oddGap, plusGap, minusGap, e] <;> omega

/-- Odd and even positive first differ from their Q branch at powers 2 and 1.
Both even negative branches differ from the evaluation only at power 3. -/
theorem distinctions (b : Nat) (h : 3 ≤ b) :
    power (oddP b) 1 = power (evaluated b) 1 ∧
    power (oddP b) 2 > power (evaluated b) 2 ∧
    (4 ≤ b → power (plusP b) 1 > power (evaluated b) 1) ∧
    (∀ k, power (minusQ b) k ≠ power (evaluated b) k ↔ k = 3) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [(all_powers b 1 h).1, oddGap]
  · simp [(all_powers b 2 h).1, oddGap]
  · intro hb
    simp [(all_powers b 1 h).2.2 hb, plusGap]
  · intro k
    rw [← (minus_equal b).1, (all_powers b k h).2.1]
    by_cases hk : k = 3
    · simp [hk, minusGap]
    · have hz : minusGap k = 0 := by unfold minusGap; split <;> simp_all
      simp [hk, hz]

def firstSix (xs : List Nat) := [1,2,3,4,5,6].map (power xs)

theorem examples :
    firstSix (oddP 3) = [6,4,2,1,0,0] ∧ firstSix (evaluated 3) = [6,3,0,0,0,0] ∧
    firstSix (plusP 4) = [9,6,4,2,1,0] ∧ firstSix (evaluated 4) = [8,4,0,0,0,0] ∧
    firstSix (minusP 4) = [8,4,1,0,0,0] ∧ firstSix (minusQ 4) = [8,4,1,0,0,0] ∧
    firstSix (oddP 5) = [10,6,2,1,0,0] ∧ firstSix (evaluated 5) = [10,5,0,0,0,0] :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩

#print axioms distinctions
#print axioms examples
#print axioms evaluated_power
#print axioms dimensions
#print axioms minus_equal
#print axioms all_powers
end ReductiveReciprocity.UnitaryLengths.ThreeRow
