import ReductiveReciprocity.JLPeriodicEight
open ReductiveReciprocity.JLPeriodicFive ReductiveReciprocity.JLPeriodicEight

example : defect cert4_38 4 = (0,38) := by decide +kernel
example : defect cert8_36 8 = (0,74) := by decide +kernel
example : defect cert8_37 8 = (0,37) := by decide +kernel

-- Wrong inverse, logarithmic derivative, root, inverse determinant and output.
example : checkRow 38 {cert4_38 with ib := [1,0,2,0,1]} 2 = false := by decide +kernel
example : checkRow 36 {cert8_36 with h := [0,1,2,1,74,36,1,37,38]} 2 = false :=
  by decide +kernel
example : checkRow 37 cert8_36 1 = false := by decide +kernel
example : lower {cert4_38 with invDet := [0,0,2,38,0]} 1 = false := by decide +kernel
example : valid 38 4 cert4_38 (0,73) = false := by decide +kernel

example : RawCertified 38 4 := fourRaw _ (by rw [roots_four]; decide)
example : RawCertified 36 8 := eightRaw _ (by rw [roots_eight]; decide)
example : RawCertified z 5 := fiveRaw _ (by rw [roots_five]; decide)
example : RawCertified (neg z) 10 := tenRaw _ (by rw [roots_ten]; decide)

#print axioms ReductiveReciprocity.JLPeriodicEight.rowReduction
#print axioms ReductiveReciprocity.JLPeriodicEight.fourRaw
#print axioms ReductiveReciprocity.JLPeriodicEight.fiveRaw
#print axioms ReductiveReciprocity.JLPeriodicEight.eightRaw
#print axioms ReductiveReciprocity.JLPeriodicEight.tenRaw
