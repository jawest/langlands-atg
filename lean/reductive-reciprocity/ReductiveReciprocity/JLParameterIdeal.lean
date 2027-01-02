import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.SetTheory.Cardinal.Finite

/-! The parameter count in INNER-SPEH-SHARP-LATTICES §6.
The two denominator estimates enter only through L * δ ∈ I.
There is no valuation assumption and the family need not be finite. -/

namespace ReductiveReciprocity.JLParameterIdeal

open Ideal

variable {R : Type*} [CommRing R] [IsDomain R] {L g : R}

/-- Cancel L after comparing two factors modulo (L). -/
theorem factor_collision (hL : L ≠ 0) {x y u v : R}
    (hx : L * x = g * u) (hy : L * y = g * v)
    (huv : Ideal.Quotient.mk (span {L}) u = Ideal.Quotient.mk (span {L}) v) :
    x - y ∈ span {g} := by
  obtain ⟨z, hz⟩ := mem_span_singleton.mp (Ideal.Quotient.eq.mp huv)
  apply mem_span_singleton.mpr
  refine ⟨z, mul_left_cancel₀ hL ?_⟩
  rw [mul_sub, hx, hy, ← mul_sub, hz, mul_left_comm g L z]

/-- Embed a family of distinct classes by choosing a factor of L * δ for
each representative. Only the direction from congruence to equality is needed. -/
theorem family_embedding {C : Type*} (hL : L ≠ 0) (δ : C → R)
    (allowed : ∀ i, L * δ i ∈ span {g})
    (same : ∀ i j, δ i - δ j ∈ span {g} → i = j) :
    Nonempty (C ↪ R ⧸ span {L}) := by
  choose f hf using fun i => mem_span_singleton.mp (allowed i)
  exact ⟨⟨fun i => Ideal.Quotient.mk (span {L}) (f i),
    fun i j h => same i j (factor_collision hL (hf i) (hf j) h)⟩⟩

/-- The family can have repeated representatives and arbitrary index type.
Count its image in the type of global classes. -/
theorem class_count {ι C : Type*} (hL : L ≠ 0) [Finite (R ⧸ span {L})]
    (δ : ι → R) (classOf : ι → C)
    (allowed : ∀ i, L * δ i ∈ span {g})
    (same : ∀ i j, δ i - δ j ∈ span {g} → classOf i = classOf j) :
    Finite (Set.range classOf) ∧
      Nat.card (Set.range classOf) ≤ Nat.card (R ⧸ span {L}) := by
  choose rep hrep using fun c : Set.range classOf => c.property
  obtain ⟨f⟩ := family_embedding hL (fun c => δ (rep c)) (fun c => allowed (rep c))
    (fun i j hij => Subtype.ext ((hrep i).symm.trans
      ((same _ _ hij).trans (hrep j))))
  exact ⟨Finite.of_injective f f.injective, Nat.card_le_card_of_injective f f.injective⟩

/-- Representatives in R of the classes modulo I annihilated by L.
The nonzero-generator restriction is unnecessary for the upper bound. -/
theorem parameter_count (I : Ideal R) (principal : ∃ b : R, I = span {b})
    (hL : L ≠ 0) [Finite (R ⧸ span {L})] :
    Finite {x : R ⧸ I // Ideal.Quotient.mk I L * x = 0} ∧
      Nat.card {x : R ⧸ I // Ideal.Quotient.mk I L * x = 0} ≤
        Nat.card (R ⧸ span {L}) := by
  obtain ⟨b, rfl⟩ := principal
  let I : Ideal R := span {b}
  let C := {x : R ⧸ I // Ideal.Quotient.mk I L * x = 0}
  choose δ hδ using fun x : C => Ideal.Quotient.mk_surjective (I := I) x.val
  have allowed (i : C) : L * δ i ∈ I := by
    apply Ideal.Quotient.eq_zero_iff_mem.mp
    rw [map_mul, hδ]
    exact i.property
  have same (i j : C) (h : δ i - δ j ∈ I) : i = j := by
    apply Subtype.ext
    rw [← hδ i, ← hδ j]
    exact Ideal.Quotient.eq.mpr h
  obtain ⟨f⟩ := family_embedding (g := b) hL δ allowed same
  exact ⟨Finite.of_injective f f.injective, Nat.card_le_card_of_injective f f.injective⟩

end ReductiveReciprocity.JLParameterIdeal
