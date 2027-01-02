import ReductiveReciprocity.JLPeriodicExtension

namespace TestJLPeriodicExtension
open ReductiveReciprocity.JLPeriodicExtension ReductiveReciprocity.JLPeriodicTriangular
variable {k : Type*} [Field k] [CharP k 3]

def Excluded (r : k) (n : ℕ) : Prop :=
  ∀ a b u v : Series k, a 0 = 1 → b 0 = 1 → Inverse n a u → Inverse n b v →
    (∀ i, 0 < i → i ≤ n → E17 r a b u v i = 0 ∧ E5 r a b u v i = 0) → False

example (r : k) (hr : orderOf r = 4) : Excluded r 4 :=
  noSolution hr (by decide)

example (r : k) (hr : orderOf r = 5) : Excluded r 5 :=
  noSolution hr (by decide)

example (r : k) (hr : orderOf r = 8) : Excluded r 8 :=
  noSolution hr (by decide)

example (r : k) (hr : orderOf r = 10) : Excluded r 10 :=
  noSolution hr (by decide)

-- The candidate series may live in the full algebraic closure.
example (r : k) (hr : orderOf r = 10) :
    Excluded (algebraMap k (AlgebraicClosure k) r) 10 := by
  let e := algebraMap k (AlgebraicClosure k)
  have h : orderOf (e r) = 10 := (orderOf_injective e.toMonoidHom e.injective r).trans hr
  exact noSolution h (by decide)

#print axioms ReductiveReciprocity.JLPeriodicExtension.moveZero
#print axioms ReductiveReciprocity.JLPeriodicExtension.obstruction
#print axioms ReductiveReciprocity.JLPeriodicExtension.noSolution
end TestJLPeriodicExtension
