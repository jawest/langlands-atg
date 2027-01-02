import ReductiveReciprocity.JLCompanionCount

open ReductiveReciprocity.JLCompanionCount

/-! `q = 9`, depths 1, 2, 3. -/

example : (outside ι9 (lead (Fin 9) (r := 1))).card = 6 := count_q9.1
example : (outside ι9 (lead (Fin 9) (r := 2))).card = 54 := count_q9.2.1
example : (outside ι9 (lead (Fin 9) (r := 3))).card = 486 := count_q9.2.2
example : Nat.card (Quotient (depthSetoid ι9 3)) = 486 := quotient_q9.2.2

-- direct finite check at depth two, independent of the general theorem
example : (outside ι9 (lead (Fin 9) (r := 2))).card = 54 := by decide

-- `q = 3`: nothing survives at any depth
example : (outside (Function.Embedding.refl (Fin 3)) (lead (Fin 3) (r := 5))).card = 0 :=
  count_q3 5
example : Nat.card (Quotient (depthSetoid (Function.Embedding.refl (Fin 3)) 2)) = 0 :=
  quotient_q3 2

-- a residue field of size 4 (modelled by `Fin 4`): `1 · 4^(r-1)`
example : (outside (Fin.castLEEmb (by decide) : Fin 3 ↪ Fin 4) (lead (Fin 4) (r := 3))).card
    = 16 := by rw [digits_count]; simp

/-! Depth `r` is not depth one: at depth two, two parameters with the same leading digit but
different second digit are inequivalent, and equivalence modulo depth one would only give
`q - 3 = 6` classes instead of `54`. -/

def f1 : Params (Fin 9) ι9 := ⟨fun n => if n = 0 then 5 else 0, by decide⟩
def f2 : Params (Fin 9) ι9 := ⟨fun n => if n = 0 then 5 else 1, by decide⟩

example : paramRed1 ι9 f1 = paramRed1 ι9 f2 := rfl
example : paramRed ι9 2 f1 ≠ paramRed ι9 2 f2 := by
  intro h
  have := congrFun (congrArg Prod.snd h) 0
  simp [f1, f2, paramRed] at this
example : ¬ (depthSetoid ι9 2) f1 f2 := by
  intro h
  have := congrFun (congrArg Prod.snd (h : paramRed ι9 2 f1 = paramRed ι9 2 f2)) 0
  simp [f1, f2, paramRed] at this

-- the depth-one relation on the same parameters has `6` classes
example : Nat.card (Quotient (Setoid.ker (paramRed1 ι9))) = 6 := by
  have := quotient_card ι9 (lead (Fin 9) (r := 1)) (paramRed ι9 1) (paramRed1 ι9)
    (params_parametrization ι9 1) 9 1 rfl (digits_fibre (Fin 9) 1) (Setoid.ker (paramRed1 ι9))
    (fun t t' => by
      constructor
      · intro h; exact Prod.ext h (funext fun i => i.elim0)
      · intro h; exact congrArg Prod.fst h)
  simpa using this

-- a parameter with leading digit in `𝔽₃` is not allowed
example : ¬ ((fun n : ℕ => (if n = 0 then 1 else 0 : Fin 9)) 0 ∉ primeImage ι9) := by decide

-- constant fibres give surjectivity
example : Function.Surjective (lead (Fin 9) (r := 3)) :=
  surjective_of_fibres _ 9 3 (by decide) (digits_fibre (Fin 9) 3)

#print axioms ReductiveReciprocity.JLCompanionCount.card_primeImage
#print axioms ReductiveReciprocity.JLCompanionCount.surjective_of_fibres
#print axioms ReductiveReciprocity.JLCompanionCount.card_outside
#print axioms ReductiveReciprocity.JLCompanionCount.range_eq_outside
#print axioms ReductiveReciprocity.JLCompanionCount.quotient_card
#print axioms ReductiveReciprocity.JLCompanionCount.digits_fibre
#print axioms ReductiveReciprocity.JLCompanionCount.digits_count
#print axioms ReductiveReciprocity.JLCompanionCount.params_parametrization
#print axioms ReductiveReciprocity.JLCompanionCount.params_quotient_card
#print axioms ReductiveReciprocity.JLCompanionCount.count_q9
#print axioms ReductiveReciprocity.JLCompanionCount.quotient_q9
#print axioms ReductiveReciprocity.JLCompanionCount.count_q3
#print axioms ReductiveReciprocity.JLCompanionCount.quotient_q3
