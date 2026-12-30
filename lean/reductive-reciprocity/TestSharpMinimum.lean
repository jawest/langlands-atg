import ReductiveReciprocity.SharpMinimum

open Module ReductiveReciprocity.PrimePower
open ReductiveReciprocity.PrimePower.Alternating ReductiveReciprocity.PrimePower.Sharp

example : Nat.card (Sharp.forget (ZMod 3) 4).ker = 729 := prime_kernel_card 3 2

example : Nat.card (Sharp.forget (ZMod 3) 6).ker = 14348907 := prime_kernel_card 3 3

example : Nat.card (Base (ZMod 3) 4) = 162 := base_card 3 4

example : Nat.card (Cover (ZMod 3) 4) = 118098 := cover_card 3 4

example : Fintype.card (Vec (ZMod 3) 2) = 9 := degree 3 2

example (B : Forms (ZMod 3) (Vec (ZMod 3) 4)) :
    Function.Surjective (pushMap B) := push_onto B (by decide) (by decide)

local instance : Fact (Nat.Prime 7) := ⟨by decide⟩

/-- Concrete coefficient field. The unit 2 has order 3 in F₇. -/
example : Realizes 2 (Units.mk0 (2 : ZMod 7) (by decide)) (Sharp.forget (ZMod 3) 4) := by
  let ζ := Units.mk0 (2 : ZMod 7) (by decide)
  have hz : orderOf ζ = 3 := by
    apply orderOf_eq_prime
    · apply Units.ext
      rw [Units.val_pow_eq_pow_val]
      change (2 : ZMod 7) ^ 3 = 1
      decide
    · intro h
      exact (by decide : (2 : ZMod 7) ≠ 1) (congrArg Units.val h)
  exact (sharp.{0,0} (p:=3) (by decide) 2 ζ hz).2.2.2.1

example {K T : Type*} [Field K] [Group T] (ζ : Kˣ) (hζ : orderOf ζ = 3)
    (q : T →* Base (ZMod 3) 4) [Finite q.ker]
    (hq : Function.Surjective q) (h : Realizes 2 ζ q) : 729 ≤ Nat.card q.ker := by
  have bound := (sharp (p:=3) (by decide) 2 ζ hζ).2.2.2.2 T q hq h
  rw [prime_kernel_card] at bound
  exact bound

#print axioms ReductiveReciprocity.PrimePower.Sharp.Vec
#print axioms ReductiveReciprocity.PrimePower.Sharp.Wedge
#print axioms ReductiveReciprocity.PrimePower.Sharp.half
#print axioms ReductiveReciprocity.PrimePower.Sharp.turn
#print axioms ReductiveReciprocity.PrimePower.Sharp.Base
#print axioms ReductiveReciprocity.PrimePower.Sharp.Cover
#print axioms ReductiveReciprocity.PrimePower.Sharp.baseMul
#print axioms ReductiveReciprocity.PrimePower.Sharp.baseOne
#print axioms ReductiveReciprocity.PrimePower.Sharp.baseInv
#print axioms ReductiveReciprocity.PrimePower.Sharp.base_mul
#print axioms ReductiveReciprocity.PrimePower.Sharp.base_one
#print axioms ReductiveReciprocity.PrimePower.Sharp.base_inv
#print axioms ReductiveReciprocity.PrimePower.Sharp.baseGroup
#print axioms ReductiveReciprocity.PrimePower.Sharp.cocycle
#print axioms ReductiveReciprocity.PrimePower.Sharp.cocycle_law
#print axioms ReductiveReciprocity.PrimePower.Sharp.cocycle_left
#print axioms ReductiveReciprocity.PrimePower.Sharp.cocycle_right
#print axioms ReductiveReciprocity.PrimePower.Sharp.cocycle_inv
#print axioms ReductiveReciprocity.PrimePower.Sharp.coverMul
#print axioms ReductiveReciprocity.PrimePower.Sharp.coverOne
#print axioms ReductiveReciprocity.PrimePower.Sharp.coverInv
#print axioms ReductiveReciprocity.PrimePower.Sharp.cover_mul
#print axioms ReductiveReciprocity.PrimePower.Sharp.cover_one
#print axioms ReductiveReciprocity.PrimePower.Sharp.cover_inv
#print axioms ReductiveReciprocity.PrimePower.Sharp.coverGroup
#print axioms ReductiveReciprocity.PrimePower.Sharp.translation
#print axioms ReductiveReciprocity.PrimePower.Sharp.reflection
#print axioms ReductiveReciprocity.PrimePower.Sharp.reflection_sq
#print axioms ReductiveReciprocity.PrimePower.Sharp.inversion
#print axioms ReductiveReciprocity.PrimePower.Sharp.forget
#print axioms ReductiveReciprocity.PrimePower.Sharp.section0
#print axioms ReductiveReciprocity.PrimePower.Sharp.onto
#print axioms ReductiveReciprocity.PrimePower.Sharp.ker_iff
#print axioms ReductiveReciprocity.PrimePower.Sharp.central
#print axioms ReductiveReciprocity.PrimePower.Sharp.kernelEquiv
#print axioms ReductiveReciprocity.PrimePower.Sharp.baseFinite
#print axioms ReductiveReciprocity.PrimePower.Sharp.coverFinite
#print axioms ReductiveReciprocity.PrimePower.Sharp.kernel_card
#print axioms ReductiveReciprocity.PrimePower.Sharp.prime_kernel_card
#print axioms ReductiveReciprocity.PrimePower.Sharp.alternatingCoords
#print axioms ReductiveReciprocity.PrimePower.Sharp.half_difference
#print axioms ReductiveReciprocity.PrimePower.Sharp.liftVec
#print axioms ReductiveReciprocity.PrimePower.Sharp.lift_product
#print axioms ReductiveReciprocity.PrimePower.Sharp.commutator
#print axioms ReductiveReciprocity.PrimePower.Sharp.kernel_minimal
#print axioms ReductiveReciprocity.PrimePower.Sharp.entry
#print axioms ReductiveReciprocity.PrimePower.Sharp.entry_add
#print axioms ReductiveReciprocity.PrimePower.Sharp.entry_half
#print axioms ReductiveReciprocity.PrimePower.Sharp.pairing
#print axioms ReductiveReciprocity.PrimePower.Sharp.pairing_add
#print axioms ReductiveReciprocity.PrimePower.Sharp.pairing_zero
#print axioms ReductiveReciprocity.PrimePower.Sharp.basis_expansion
#print axioms ReductiveReciprocity.PrimePower.Sharp.pairing_half
#print axioms ReductiveReciprocity.PrimePower.Sharp.pairing_wedge
#print axioms ReductiveReciprocity.PrimePower.Sharp.dot
#print axioms ReductiveReciprocity.PrimePower.Sharp.dot_left
#print axioms ReductiveReciprocity.PrimePower.Sharp.dot_right
#print axioms ReductiveReciprocity.PrimePower.Sharp.dot_symm
#print axioms ReductiveReciprocity.PrimePower.Sharp.prepend
#print axioms ReductiveReciprocity.PrimePower.Sharp.dot_prepend
#print axioms ReductiveReciprocity.PrimePower.Sharp.Polarized
#print axioms ReductiveReciprocity.PrimePower.Sharp.polar_border
#print axioms ReductiveReciprocity.PrimePower.Sharp.polar_transport
#print axioms ReductiveReciprocity.PrimePower.Sharp.polar_exists
#print axioms ReductiveReciprocity.PrimePower.Sharp.turn_add
#print axioms ReductiveReciprocity.PrimePower.Sharp.turn_turn
#print axioms ReductiveReciprocity.PrimePower.Sharp.map_turn
#print axioms ReductiveReciprocity.PrimePower.Sharp.dot_turn
#print axioms ReductiveReciprocity.PrimePower.Sharp.wave
#print axioms ReductiveReciprocity.PrimePower.Sharp.wave_turn
#print axioms ReductiveReciprocity.PrimePower.Sharp.wave_mul
#print axioms ReductiveReciprocity.PrimePower.Sharp.move
#print axioms ReductiveReciprocity.PrimePower.Sharp.exponent
#print axioms ReductiveReciprocity.PrimePower.Sharp.move_one
#print axioms ReductiveReciprocity.PrimePower.Sharp.move_mul
#print axioms ReductiveReciprocity.PrimePower.Sharp.exponent_one
#print axioms ReductiveReciprocity.PrimePower.Sharp.exponent_mul
#print axioms ReductiveReciprocity.PrimePower.Sharp.waveMatrix
#print axioms ReductiveReciprocity.PrimePower.Sharp.waveMatrix_one
#print axioms ReductiveReciprocity.PrimePower.Sharp.waveMatrix_mul
#print axioms ReductiveReciprocity.PrimePower.Sharp.waveMatrix_center
#print axioms ReductiveReciprocity.PrimePower.Sharp.linear_lift
#print axioms ReductiveReciprocity.PrimePower.Sharp.scalar_descent
#print axioms ReductiveReciprocity.PrimePower.Sharp.labelled_lift
#print axioms ReductiveReciprocity.PrimePower.Sharp.two_ne
#print axioms ReductiveReciprocity.PrimePower.Sharp.rootPhase
#print axioms ReductiveReciprocity.PrimePower.Sharp.rootPhase_zero
#print axioms ReductiveReciprocity.PrimePower.Sharp.rootPhase_add
#print axioms ReductiveReciprocity.PrimePower.Sharp.rootPhase_injective
#print axioms ReductiveReciprocity.PrimePower.Sharp.degree
#print axioms ReductiveReciprocity.PrimePower.Sharp.translation_injective
#print axioms ReductiveReciprocity.PrimePower.Sharp.base_card
#print axioms ReductiveReciprocity.PrimePower.Sharp.cover_card
#print axioms ReductiveReciprocity.PrimePower.Sharp.compare_quotient
#print axioms ReductiveReciprocity.PrimePower.Sharp.Realizes
#print axioms ReductiveReciprocity.PrimePower.Sharp.simultaneous
#print axioms ReductiveReciprocity.PrimePower.Sharp.sharp
#print axioms ReductiveReciprocity.PrimePower.Sharp.transport_lift
#print axioms ReductiveReciprocity.PrimePower.Sharp.Push
#print axioms ReductiveReciprocity.PrimePower.Sharp.pushMul
#print axioms ReductiveReciprocity.PrimePower.Sharp.pushOne
#print axioms ReductiveReciprocity.PrimePower.Sharp.pushInv
#print axioms ReductiveReciprocity.PrimePower.Sharp.push_mul
#print axioms ReductiveReciprocity.PrimePower.Sharp.push_one
#print axioms ReductiveReciprocity.PrimePower.Sharp.push_inv
#print axioms ReductiveReciprocity.PrimePower.Sharp.pushGroup
#print axioms ReductiveReciprocity.PrimePower.Sharp.push_law
#print axioms ReductiveReciprocity.PrimePower.Sharp.pushMap
#print axioms ReductiveReciprocity.PrimePower.Sharp.push_kernel
#print axioms ReductiveReciprocity.PrimePower.Sharp.push_onto
#print axioms ReductiveReciprocity.PrimePower.Sharp.pushEquiv
#print axioms ReductiveReciprocity.PrimePower.Sharp.push_factor
#print axioms ReductiveReciprocity.PrimePower.Sharp.simultaneous_pushouts
