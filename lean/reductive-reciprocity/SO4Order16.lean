import ReductiveReciprocity.SO4Nonsplit

/-!
The parity carries on the order-16 group and the quartic lift of its determinant.
Each theorem is a finite equality or a conjunction of finite equalities. The
interpretation in Galois cohomology and the arithmetic realization are external.
-/

namespace ReductiveReciprocity.SO4Order16

open ReductiveReciprocity.SO4Nonsplit

def high (z : D) : Fin 2 := residue 1 (z.1.val / 2)
def delta (g : Pair) : Fin 2 := add2 g.1.2 g.2.2
def cup (a b : Fin 2) : Fin 2 := residue 1 (a.val * b.val)
def cob (f : Pair → Fin 2) (g h : Pair) : Fin 2 :=
  add2 (add2 (f g) (f h)) (f (mul g h))

-- Rewrite J^a P^b in the basis J, J^k P.
def rebase (k : Fin 4) (z : D) : D :=
  (residue 3 (z.1.val + (4 - k.val) * z.2.val), z.2)

set_option maxHeartbeats 2500000 in
theorem reflection_change : ∀ (k a c : Fin 4) (b d : Fin 2),
    rebase k (mulD (a,b) (c,d)) = mulD (rebase k (a,b)) (rebase k (c,d)) ∧
    par (rebase k (a,b)) = add2 (par (a,b)) (cup (residue 1 k.val) b) := by decide

-- This carry law holds before choosing the normalizing reflections.
theorem arbitrary_carry : ∀ (a c : Fin 4) (b d : Fin 2),
    add2 (add2 (high (a,b)) (high (c,d))) (high (mulD (a,b) (c,d))) =
      cup (add2 (par (a,b)) b) (par (c,d)) := by decide

def sumHigh (g : Pair) : Fin 2 := add2 (high g.1) (high g.2)
def lift4 (g : Pair) : Fin 4 :=
  residue 3 (g.1.1.val + g.2.1.val + 2 * g.1.1.val * g.2.1.val)

set_option maxHeartbeats 5000000 in
theorem normalized_carries : ∀ (i j : Fin 16),
    let g := enum16 i
    let h := enum16 j
    cob (fun z => high z.1) g h = cup (delta g) h.2.2 ∧
    cob (fun z => high z.2) g h = cup (delta g) h.1.2 ∧
    cob sumHigh g h = cup (delta g) (delta h) := by decide

set_option maxHeartbeats 3000000 in
theorem quartic_lift : ∀ (i j : Fin 16),
    let g := enum16 i
    let h := enum16 j
    residue 1 (lift4 g).val = delta g ∧
    lift4 (mul g h) = residue 3 ((lift4 g).val + (lift4 h).val) := by decide

theorem central_squares :
    mul (J,P) (J,P) = (mulD J J,I) ∧
    mul (P,J) (P,J) = (I,mulD J J) := by decide

end ReductiveReciprocity.SO4Order16

#print axioms ReductiveReciprocity.SO4Order16.reflection_change
#print axioms ReductiveReciprocity.SO4Order16.arbitrary_carry
#print axioms ReductiveReciprocity.SO4Order16.normalized_carries
#print axioms ReductiveReciprocity.SO4Order16.quartic_lift
#print axioms ReductiveReciprocity.SO4Order16.central_squares
