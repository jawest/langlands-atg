import Mathlib.Algebra.Group.Prod
import Mathlib.Data.List.FinRange
import Mathlib.Data.Multiset.AddSub
import Mathlib.Data.Multiset.Count
import Mathlib.Data.Multiset.MapFold

/-! A split G₂ torus calculation in the free lattice with basis a,b.
The character is a multiset, so coincident weights retain their multiplicities.
This checks the specified seven weights only. No group action is constructed. -/

namespace ReductiveReciprocity.G2Character

abbrev Weight := ℤ × ℤ
abbrev Slot := Fin 7

/-- The slots carry 0, a, -a, b, -b, a+b, -(a+b), in that order. -/
def weight (i : Slot) : Weight :=
  match i.val with
  | 0 => (0, 0)
  | 1 => (1, 0)
  | 2 => (-1, 0)
  | 3 => (0, 1)
  | 4 => (0, -1)
  | 5 => (1, 1)
  | _ => (-1, -1)

def slots := List.finRange 7

/-- One representative per unordered pair, including the diagonal. -/
def pairs : List (Slot × Slot) :=
  slots.flatMap fun i => (slots.filter fun j => i ≤ j).map fun j => (i, j)

/-- One representative per three-element subset of slots. -/
def triples : List (Slot × Slot × Slot) :=
  slots.flatMap fun i => (slots.filter fun j => i < j).flatMap fun j =>
    (slots.filter fun k => j < k).map fun k => (i, j, k)

theorem mem_pairs (i j : Slot) : (i, j) ∈ pairs ↔ i ≤ j := by
  simp [pairs, slots, List.mem_finRange]

theorem mem_triples (i j k : Slot) : (i, j, k) ∈ triples ↔ i < j ∧ j < k := by
  simp [triples, slots, List.mem_finRange]

theorem slots_nodup : slots.Nodup := List.nodup_finRange _
theorem pairs_nodup : pairs.Nodup := by decide
theorem triples_nodup : triples.Nodup := by decide

def standard : Multiset Weight := ↑(slots.map weight)
def symmetricSquare : Multiset Weight :=
  ↑(pairs.map fun p => weight p.1 + weight p.2)
def exteriorCube : Multiset Weight :=
  ↑(triples.map fun t => weight t.1 + weight t.2.1 + weight t.2.2)

theorem dimensions :
    standard.card = 7 ∧ symmetricSquare.card = 28 ∧ exteriorCube.card = 35 := by
  change (slots.map weight).length = 7 ∧
    (pairs.map fun p => weight p.1 + weight p.2).length = 28 ∧
    (triples.map fun t => weight t.1 + weight t.2.1 + weight t.2.2).length = 35
  decide

/-- Formal weight identity Λ³(7) = 7 + Sym²(7). The kernel checks a
permutation of the two enumerated lists. No deduplication occurs. -/
theorem character_identity : exteriorCube = standard + symmetricSquare := by
  unfold exteriorCube standard symmetricSquare
  rw [Multiset.coe_add, Multiset.coe_eq_coe]
  decide

theorem multiplicity (w : Weight) :
    exteriorCube.count w = standard.count w + symmetricSquare.count w := by
  rw [character_identity, Multiset.count_add]

/-- Evaluation keeps all multiplicities even when several weights coincide. -/
theorem specialize {α : Type*} (f : Weight → α) :
    exteriorCube.map f = standard.map f + symmetricSquare.map f := by
  rw [character_identity, Multiset.map_add]

end ReductiveReciprocity.G2Character
