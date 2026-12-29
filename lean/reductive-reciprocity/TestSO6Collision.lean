import ReductiveReciprocity.SO6Collision

open ReductiveReciprocity.SO6Collision

-- Targeted smoke tests on individual elements and counts
example : allGamma.length = 256 := card_allGamma
example : signClass ((0, 0, 0), 0) = (true, false) := by decide
example : signClass ((1, 1, 0), 0) = (false, true) := by decide
example : signClass ((0, 0, 0), 1) = (true, true) := by decide
example : charpoly (rep a1) = ⟨⟨1, 0⟩, ⟨0, 2⟩, ⟨-2, 0⟩, ⟨0, -2⟩, ⟨1, 0⟩⟩ := by decide
example : charpolyDet (repDual a1) = charpolyDet (matNeg (rep a1)) := by
  rw [charpolyDet_eq_charpoly, charpolyDet_eq_charpoly]; decide
example : charpolyDet (repDual a1) ≠ charpolyDet (rep a1) := by
  rw [charpolyDet_eq_charpoly, charpolyDet_eq_charpoly]; decide
example : charpoly (rep z222) = ⟨⟨1, 0⟩, ⟨4, 0⟩, ⟨6, 0⟩, ⟨4, 0⟩, ⟨1, 0⟩⟩ := by decide
example : charpolyDet (repDual z222) = charpolyDet (rep z222) := by
  rw [charpolyDet_eq_charpoly, charpolyDet_eq_charpoly]; decide
example : signCountsTriple = (26, 26, 204) := sign_counts
example : 26 + 26 + 204 = 256 := by decide

-- Concrete instantiation of `no_global_twist` over `ℤ[i]` itself
example (ψ : Gamma → ZI) (hψ : ∀ g h, ψ (mulG g h) = ψ g * ψ h)
    (htwist : ∀ g, tr (repDual g) = ψ g * tr (rep g)) : False :=
  no_global_twist (RingHom.id ZI) (by decide)
    (fun ⟨a, b⟩ h => by
      have hr : a + a = 0 := congrArg Zsqrtd.re h
      have hi : b + b = 0 := congrArg Zsqrtd.im h
      have ha : a = 0 := by omega
      have hb : b = 0 := by omega
      subst ha; subst hb; rfl)
    ψ hψ htwist

#print axioms ReductiveReciprocity.SO6Collision.card_allGamma
#print axioms ReductiveReciprocity.SO6Collision.nodup_allGamma
#print axioms ReductiveReciprocity.SO6Collision.mem_allGamma
#print axioms ReductiveReciprocity.SO6Collision.rep_one
#print axioms ReductiveReciprocity.SO6Collision.rep_mul
#print axioms ReductiveReciprocity.SO6Collision.rep_det_one
#print axioms ReductiveReciprocity.SO6Collision.rep_unitary
#print axioms ReductiveReciprocity.SO6Collision.charpolyDet_eq_charpoly
#print axioms ReductiveReciprocity.SO6Collision.local_charpoly_sign
#print axioms ReductiveReciprocity.SO6Collision.sign_counts
#print axioms ReductiveReciprocity.SO6Collision.rep_irred_norm
#print axioms ReductiveReciprocity.SO6Collision.test_sum
#print axioms ReductiveReciprocity.SO6Collision.test_traces
#print axioms ReductiveReciprocity.SO6Collision.test_dual_traces
#print axioms ReductiveReciprocity.SO6Collision.no_global_twist
