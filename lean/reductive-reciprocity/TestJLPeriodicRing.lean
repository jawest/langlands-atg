import ReductiveReciprocity.JLPeriodicRing

namespace TestJLPeriodicRing
open ReductiveReciprocity.JLPeriodicFive ReductiveReciprocity.JLPeriodicEight
open ReductiveReciprocity.JLPeriodicRing

example : CharP R 3 := inferInstance
example (x : R) : read (encode x).val = x := decode x
example : read 27 * read z = read 80 := by decide +kernel
example : read 27 * read 9 = 1 := by decide +kernel
example : read 80 ≠ read 79 := by decide +kernel
example : NoSolution (read 38) 4 := four (by rw [roots_four]; decide)
example : NoSolution (read z) 5 := five (by rw [roots_five]; decide)
example : NoSolution (read 36) 8 := eight (by rw [roots_eight]; decide)
example : NoSolution (read (neg z)) 10 := ten (by rw [roots_ten]; decide)

#print axioms ReductiveReciprocity.JLPeriodicRing.basis
#print axioms ReductiveReciprocity.JLPeriodicRing.hasInverse
#print axioms ReductiveReciprocity.JLPeriodicRing.read_mul
#print axioms ReductiveReciprocity.JLPeriodicRing.injective
#print axioms ReductiveReciprocity.JLPeriodicRing.interpret
#print axioms ReductiveReciprocity.JLPeriodicRing.bridge
#print axioms ReductiveReciprocity.JLPeriodicRing.four
#print axioms ReductiveReciprocity.JLPeriodicRing.five
#print axioms ReductiveReciprocity.JLPeriodicRing.eight
#print axioms ReductiveReciprocity.JLPeriodicRing.ten

end TestJLPeriodicRing
