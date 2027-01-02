import ReductiveReciprocity.JLPeriodicFive

open ReductiveReciprocity.JLPeriodicFive

-- Check the coordinate convention and the two distinguished defects.
example : add (add (add (add 1 z) (mul z z)) (mul (mul z z) z))
    (mul (mul z z) (mul z z)) = 0 := by decide +kernel

example : defect cert5_1 5 = (sub (mul z z) (mul (mul z z) z), pack 2 1 0 1) :=
  by decide +kernel

example : defect cert10_1 10 =
    (add (add (neg 1) z) (mul z z), sub (mul z z) (mul (mul z z) z)) :=
  by decide +kernel

-- Altering an inverse witness must fail before the last step.
example : checkRow z { cert5_1 with ia := [1,0,1,38,0,73] } 1 = false :=
  by decide +kernel

example : Certified z 5 := orderFive z (by rw [roots_five]; decide)
example : Certified (neg z) 10 := orderTen (neg z) (by rw [roots_ten]; decide)

example : ∀ x y, ¬ Compatible cert10_1 10 x y :=
  impossible (by decide) (sound check10_1)

#print axioms ReductiveReciprocity.JLPeriodicFive.orderFive
#print axioms ReductiveReciprocity.JLPeriodicFive.orderTen
#print axioms ReductiveReciprocity.JLPeriodicFive.sound
#print axioms ReductiveReciprocity.JLPeriodicFive.impossible
