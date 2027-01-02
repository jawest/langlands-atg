import ReductiveReciprocity.JLParameterIdeal

open ReductiveReciprocity.JLParameterIdeal
open Ideal

private theorem modThree :
    Finite (ℤ ⧸ span {(3 : ℤ)}) ∧ Nat.card (ℤ ⧸ span {(3 : ℤ)}) ≤ 3 := by
  let f : Fin 3 → ℤ ⧸ span {(3 : ℤ)} :=
    fun i => Ideal.Quotient.mk _ (i.val : ℤ)
  have hs : Function.Surjective f := by
    intro y
    obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective y
    refine ⟨⟨(x % 3).toNat, by omega⟩, ?_⟩
    unfold f
    apply Ideal.Quotient.eq.mpr
    apply mem_span_singleton.mpr
    exact ⟨-(x / 3), by dsimp; omega⟩
  exact ⟨Finite.of_surjective f hs, by simpa using Nat.card_le_card_of_surjective f hs⟩

private def sample (i : Fin 3) : ℤ := 3 * (i.val : ℤ)

private theorem sample_same (i j : Fin 3)
    (h : sample i - sample j ∈ span {(9 : ℤ)}) : i = j := by
  obtain ⟨k, hk⟩ := mem_span_singleton.mp h
  unfold sample at hk
  apply Fin.ext
  omega

private theorem sample_allowed (i : Fin 3) :
    3 * sample i ∈ span {(9 : ℤ)} := by
  apply mem_span_singleton.mpr
  exact ⟨i.val, by unfold sample; omega⟩

/-- The classes of 0, 3, 6 modulo 9 attain the bound for L = 3. -/
theorem three_classes :
    Nat.card {z : ℤ ⧸ span {(9 : ℤ)} //
      Ideal.Quotient.mk (span {(9 : ℤ)}) 3 * z = 0} = 3 := by
  letI := modThree.1
  obtain ⟨hf, hu⟩ := parameter_count (span {(9 : ℤ)}) ⟨9, rfl⟩
    (L := 3) (by decide)
  letI := hf
  let I := span {(9 : ℤ)}
  let f : Fin 3 → {z : ℤ ⧸ I // Ideal.Quotient.mk I 3 * z = 0} :=
    fun i => ⟨Ideal.Quotient.mk I (sample i), by
      rw [← map_mul]
      exact Ideal.Quotient.eq_zero_iff_mem.mpr (sample_allowed i)⟩
  have hinj : Function.Injective f := by
    intro i j h
    exact sample_same i j (Ideal.Quotient.eq.mp (congrArg Subtype.val h))
  exact le_antisymm (hu.trans modThree.2) (by simpa using Nat.card_le_card_of_injective f hinj)

/-- Infinitely many integer indices with repeated representatives. -/
theorem repeated_classes :
    let classOf := fun i : ℤ => Ideal.Quotient.mk (span {(9 : ℤ)}) (3*i)
    Finite (Set.range classOf) ∧ Nat.card (Set.range classOf) ≤ 3 := by
  letI := modThree.1
  have h := class_count (g := (9 : ℤ)) (L := 3) (by decide)
    (fun i : ℤ => 3*i) (fun i => Ideal.Quotient.mk (span {(9 : ℤ)}) (3*i))
    (fun i => mem_span_singleton.mpr ⟨i, by dsimp; omega⟩)
    (fun _ _ hij => Ideal.Quotient.eq.mpr hij)
  exact ⟨h.1, h.2.trans modThree.2⟩

/-- An excluded parameter cannot be used as a fourth class. -/
example : 3 * (1 : ℤ) ∉ span {(9 : ℤ)} := by
  rw [mem_span_singleton]
  decide

#print axioms factor_collision
#print axioms family_embedding
#print axioms class_count
#print axioms parameter_count
#print axioms three_classes
#print axioms repeated_classes
