import ReductiveReciprocity.JLPeriodicTriangular
import Mathlib.Data.ZMod.Basic

open ReductiveReciprocity.JLPeriodicTriangular
namespace TestJLPeriodicTriangular

variable {R : Type*} [CommRing R] [CharP R 3]
  {a a' b b' u u' v v' : Series R} {x y r : R} {d : ℕ}

example (hd : 0 < d) (hr : r^d = 1)
    (ha : Input d a a' u u' x) (hb : Input d b b' v v' y) :
    E17 r a' b' u' v' d = E17 r a b u v d ∧
    E5 r a' b' u' v' d = E5 r a b u v d := by
  obtain ⟨p,q⟩ := triangular r hd ha hb
  exact ⟨sub_eq_zero.mp (by simpa [hr] using p.change),
    sub_eq_zero.mp (by simpa [hr] using q.change)⟩

example (ha : Input 3 a a' u u' x) (hb : Input 3 b b' v v' y) :
    E17 r a' b' u' v' 3 - E17 r a b u v 3 = (1-r^3)*(-x) ∧
    E5 r a' b' u' v' 3 - E5 r a b u v 3 = (1-r^3)*(-y) := by
  obtain ⟨p,q⟩ := triangular r (by decide : 0 < 3) ha hb
  have z := CharP.cast_eq_zero R 3
  simpa only [z, zero_add, zero_mul, sub_zero, neg_mul, one_mul, neg_zero,
    zero_sub] using And.intro p.change q.change

private def unitSeq : Series (ZMod 3) := fun n => if n = 0 then 1 else 0
private def perturb (x : ZMod 3) : Series (ZMod 3) :=
  fun n => if n = 1 then x else unitSeq n

private theorem sample (x : ZMod 3) :
    Input 1 unitSeq (perturb x) unitSeq unitSeq x := by
  refine ⟨⟨rfl, ?_, by simp [perturb, unitSeq]⟩, ?_, ?_⟩
  all_goals
    intro n hn
    have h : n = 0 := by omega
    simp [h, conv, perturb, unitSeq]

-- At d=1, r=-1, x=1, y=0 the two signed changes differ.
example :
    E17 (-1) (perturb 1) (perturb 0) unitSeq unitSeq 1 -
      E17 (-1) unitSeq unitSeq unitSeq unitSeq 1 = 2 ∧
    E5 (-1) (perturb 1) (perturb 0) unitSeq unitSeq 1 -
      E5 (-1) unitSeq unitSeq unitSeq unitSeq 1 = 1 := by
  obtain ⟨p,q⟩ := triangular (-1) (by decide : 0 < 1) (sample 1) (sample 0)
  rw [p.change, q.change]
  decide +kernel

#print axioms ReductiveReciprocity.JLPeriodicTriangular.triangular
#print axioms ReductiveReciprocity.JLPeriodicTriangular.requiredRows

end TestJLPeriodicTriangular
