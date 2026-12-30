/-
Finite count used in the manuscript SO4-NONSPLIT-MULTIPLICITY.md.
The manuscript reduces the group problem to subspaces and complements.
These checks evaluate the resulting finite sums.
-/
import Std

namespace ReductiveReciprocity.SO4SubgroupCensus

/-- A subspace record lists its rank and its binary-encoded vectors. -/
abbrev Row := Nat × List Nat

/-- The dot product modulo 2 of two three-bit vectors. -/
def dot (x y : Nat) : Nat :=
  (x % 2 * (y % 2) + x / 2 % 2 * (y / 2 % 2) + x / 4 % 2 * (y / 4 % 2)) % 2

/-- Zero, the seven lines, the seven planes, and the full three-space.
Each plane is given by its unique nonzero linear equation. -/
def quotients : List Row :=
  let vectors : List Nat := [0,1,2,3,4,5,6,7]
  let nonzero : List Nat := [1,2,3,4,5,6,7]
  [(0,[0])] ++ nonzero.map (fun t => (1,[0,t])) ++
    nonzero.map (fun t => (2,vectors.filter (fun x => dot t x == 0))) ++
    [(3,vectors)]

/-- All subspaces of the central two-space. -/
def centers : List Row :=
  [(0,[0]), (1,[0,1]), (1,[0,2]), (1,[0,3]), (2,[0,1,2,3])]

/-- Bits 0,1,2 encode a,b,c. Central bits of the square are
a(1+b) and c(1+a) in F₂. -/
def square (x : Nat) : Nat :=
  let a := x % 2
  let b := x / 2 % 2
  let c := x / 4 % 2
  a * (1-b) + 2*c*(1-a)

/-- Each plane projection contains a quarter-turn.
The two turns may come from different group elements. -/
def obstructed (u : Row) : Bool :=
  (u.2.any fun x => square x == 1) && (u.2.any fun x => square x == 2)

/-- Number of complements with image u and central intersection w. -/
def weight (u w : Row) : Nat :=
  if u.2.all (fun x => w.2.contains (square x))
  then 2 ^ (u.1 * (2 - w.1))
  else 0

/-- Counts at orders 1, 2, 4, 8, 16 and 32. -/
def census (failOnly : Bool) : List Nat :=
  ([0,1,2,3,4,5] : List Nat).map fun k =>
    quotients.foldl (fun n u =>
      if failOnly && !obstructed u then n else
        centers.foldl (fun m w =>
          if u.1 + w.1 == k then m + weight u w else m) n) 0

theorem quotientRows : quotients.length = 16 ∧ centers.length = 5 := by decide +kernel

theorem squareTable : (List.range 8).map square = [0,1,0,0,2,1,2,0] := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem subgroupCounts : census false = [1,15,27,23,7,1] := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem obstructedCounts : census true = [0,0,0,0,3,1] := by decide +kernel

theorem totalCounts : (census false).sum = 74 ∧ (census true).sum = 4 := by
  rw [subgroupCounts, obstructedCounts]
  decide

/-- The parity constraint c=b picks out one obstructed plane. -/
theorem parityControl :
    quotients.contains (2, [0,1,6,7]) = true ∧
    obstructed (2, [0,1,6,7]) = true ∧
    weight (2, [0,1,6,7]) (2, [0,1,2,3]) = 1 := by decide +kernel

end ReductiveReciprocity.SO4SubgroupCensus
