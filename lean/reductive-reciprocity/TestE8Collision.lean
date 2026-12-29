import ReductiveReciprocity.E8Collision

open ReductiveReciprocity.E8Collision

set_option synthInstance.maxSize 4096
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

example : inAlcove (shift u 1 u) = false := by decide +kernel
example : inAlcove (shift zero (-1) u) = false := by decide +kernel
example : wall (shift u 1 u) 8 = (0,0,2,0,0,0,0,-3) := by decide +kernel
example : path.length = 21 := by decide +kernel
example : (path.take 20).foldl wall (shift u 1 u) ≠ v := by decide +kernel
example : (roots.map fun b => dot b u % 5).count 0 = 44 := by decide +kernel
example : spectrum (simple 0) = [92,64,14,14,64] := by decide +kernel
example : spectrum zero = [248,0,0,0,0] := by decide +kernel
example : spectrum v = spectrum u := collision.2.2.2.symm

#print axioms ReductiveReciprocity.E8Collision.root_count
#print axioms ReductiveReciprocity.E8Collision.distinct_roots
#print axioms ReductiveReciprocity.E8Collision.generated
#print axioms ReductiveReciprocity.E8Collision.checked
#print axioms ReductiveReciprocity.E8Collision.closed
#print axioms ReductiveReciprocity.E8Collision.orbit
#print axioms ReductiveReciprocity.E8Collision.highest
#print axioms ReductiveReciprocity.E8Collision.representatives
#print axioms ReductiveReciprocity.E8Collision.order_five
#print axioms ReductiveReciprocity.E8Collision.spectrum_u
#print axioms ReductiveReciprocity.E8Collision.spectrum_v
#print axioms ReductiveReciprocity.E8Collision.collision
#print axioms ReductiveReciprocity.E8Collision.affine_normal
#print axioms ReductiveReciprocity.E8Collision.fold_double
