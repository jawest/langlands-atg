import ReductiveReciprocity.ProjectiveLifts

open Module ReductiveReciprocity.PrimePower
open ReductiveReciprocity.PrimePower.Alternating ReductiveReciprocity.PrimePower.Lifting

variable {T P K : Type*} [Group T] [Group P] [Field K]

/-- Literal equality is included in the target-conjugacy convention. -/
example {q : T →* P} {ρ : P →* Projective (Fin 9) K}
    {R : T →* (Matrix (Fin 9) (Fin 9) K)ˣ}
    (h : ∀ t, project (Fin 9) K (R t) = ρ (q t)) : Lifts q ρ R :=
  ⟨1, fun t => by simp [h t]⟩

/-- Restriction still makes sense for a non-surjective quotient map. -/
example {q : T →* P} {ρ : P →* Projective (Fin 3) K}
    {R : T →* (Matrix (Fin 3) (Fin 3) K)ˣ} (h : Lifts q ρ R) :
    ∃! χ : q.ker →* Kˣ, ∀ n : q.ker, (R n.val).val = (χ n).val • (1 : Matrix (Fin 3) (Fin 3) K) :=
  kernel_character h

/-- Degree nine over the translation space of dimension four. -/
example (q : T →* P) [Finite q.ker] (hq : Function.Surjective q)
    (v : Multiplicative (Fin 4 → ZMod 3) →* P) (phase : ZMod 3 → Kˣ)
    (hi : Function.Injective phase) (hzero : phase 0 = 1)
    (hadd : ∀ x y, phase (x + y) = phase x * phase y)
    (ρ : Forms (ZMod 3) (Fin 4 → ZMod 3) → P →* Projective (Fin 9) K)
    (forms : ∀ B, HasForm v phase (ρ B) B)
    (lifts : ∀ B, ∃ R : T →* (Matrix (Fin 9) (Fin 9) K)ˣ, Lifts q (ρ B) R) :
    729 ≤ Nat.card q.ker :=
  simultaneous_lower_bound (by decide) 2 (by simp) q hq v phase hi hzero hadd ρ forms lifts

/-- The full inversion extension has trivial projective centralizer in degree nine. -/
example [CharZero K] {v : Multiplicative (Fin 4 → ZMod 3) →* P}
    {phase : ZMod 3 → Kˣ} {ρ : P →* Projective (Fin 9) K}
    {B : Forms (ZMod 3) (Fin 4 → ZMod 3)}
    (form : HasForm v phase ρ B) (hi : Function.Injective phase) (hzero : phase 0 = 1)
    (t : P) (ht : ∀ x : Fin 4 → ZMod 3,
      t * v (Multiplicative.ofAdd x) * t⁻¹ = v (Multiplicative.ofAdd (-x)))
    (u : Projective (Fin 9) K) (hu : ∀ g, Commute u (ρ g)) : u = 1 :=
  full_centralizer (by decide) (by simp) (by simp [Fintype.card_fun, ZMod.card])
    form hi hzero t ht u hu

#print axioms ReductiveReciprocity.PrimePower.Lifting.trace_commutant
#print axioms ReductiveReciprocity.PrimePower.Lifting.scalar_ratio
#print axioms ReductiveReciprocity.PrimePower.Lifting.scalar_unique
#print axioms ReductiveReciprocity.PrimePower.Lifting.Lifts
#print axioms ReductiveReciprocity.PrimePower.Lifting.kernel_character
#print axioms ReductiveReciprocity.PrimePower.Lifting.character_invariant
#print axioms ReductiveReciprocity.PrimePower.Lifting.Weyl
#print axioms ReductiveReciprocity.PrimePower.Lifting.weyl_iff_commutator
#print axioms ReductiveReciprocity.PrimePower.Lifting.weyl_representatives
#print axioms ReductiveReciprocity.PrimePower.Lifting.weyl_conjugate
#print axioms ReductiveReciprocity.PrimePower.Lifting.ScalarPair
#print axioms ReductiveReciprocity.PrimePower.Lifting.lift_pair
#print axioms ReductiveReciprocity.PrimePower.Lifting.HasForm
#print axioms ReductiveReciprocity.PrimePower.Lifting.commutator_value
#print axioms ReductiveReciprocity.PrimePower.Lifting.extract_characters
#print axioms ReductiveReciprocity.PrimePower.Lifting.simultaneous_lower_bound
#print axioms ReductiveReciprocity.PrimePower.Lifting.commute_of_trace
#print axioms ReductiveReciprocity.PrimePower.Lifting.projective_centralizer
#print axioms ReductiveReciprocity.PrimePower.Lifting.inversion_centralizer
#print axioms ReductiveReciprocity.PrimePower.Lifting.trace_of_form
#print axioms ReductiveReciprocity.PrimePower.Lifting.orthogonal_of_form
#print axioms ReductiveReciprocity.PrimePower.Lifting.full_centralizer
