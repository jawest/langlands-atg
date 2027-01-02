import ReductiveReciprocity.JLCompanionCount
import ReductiveReciprocity.JLTwoElements

/-!
This connects the matrix criterion with the finite fibre count. No hypothesis
identifying conjugacy classes with parameter reductions is needed. The two
marked elements and the reduction data remain arithmetic inputs.
-/
namespace ReductiveReciprocity.JLCompanionClasses

open JLTwoElements JLCompanionCount

variable {ι R Ω G : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

/-- Simultaneous intertwining by one unit, not one unit per element. -/
def Sim (A : Matrix ι ι R) (T : G → Matrix ι ι R) (x y : G → R) (red : Ω → R)
    (s t : Ω) : Prop :=
  ∃ P : Matrix ι ι R, IsUnit P ∧ ∀ g,
    P * V A T (fun h => x h + red s * y h) g =
      V A T (fun h => x h + red t * y h) g * P

variable {A : Matrix ι ι R} {T : G → Matrix ι ι R} {x y : G → R}
  {i j : ι} {g₁ g₂ : G}

theorem sim_iff (hu : IsUnit (A i j)) (ht₁ : T g₁ = 1) (ht₂ : T g₂ = 1)
    (hx₁ : x g₁ = 1) (hy₁ : y g₁ = 0) (hx₂ : x g₂ = 0) (hy₂ : y g₂ = 1)
    (red : Ω → R) (s t : Ω) :
    Sim A T x y red s t ↔ red s = red t := by
  constructor
  · rintro ⟨P,hP,h⟩
    exact family_eq hu ht₁ ht₂ hx₁ hy₁ hx₂ hy₂ hP h
  · intro h
    exact ⟨1, isUnit_one, fun g => by simp only [h, one_mul, mul_one]⟩

/-- A setoid with exactly the simultaneous intertwining relation. -/
def simSetoid (hu : IsUnit (A i j)) (ht₁ : T g₁ = 1) (ht₂ : T g₂ = 1)
    (hx₁ : x g₁ = 1) (hy₁ : y g₁ = 0) (hx₂ : x g₂ = 0) (hy₂ : y g₂ = 1)
    (red : Ω → R) : Setoid Ω where
  r := Sim A T x y red
  iseqv := by
    have h := sim_iff hu ht₁ ht₂ hx₁ hy₁ hx₂ hy₂ red
    exact ⟨fun s => (h s s).2 rfl,
      fun {s t} e => (h t s).2 ((h s t).1 e).symm,
      fun {s t u} e f => (h s u).2 (((h s t).1 e).trans ((h t u).1 f))⟩

/-- Count matrix classes at positive depth in the prescribed shear family.
This does not count additional lifts with a different diagonal action. -/
theorem class_count [Fintype R] {k : Type*} [Fintype k] [DecidableEq k]
    (hu : IsUnit (A i j)) (ht₁ : T g₁ = 1) (ht₂ : T g₂ = 1)
    (hx₁ : x g₁ = 1) (hy₁ : y g₁ = 0) (hx₂ : x g₂ = 0) (hy₂ : y g₂ = 1)
    (inc : Fin 3 ↪ k) (π : R → k) (red : Ω → R) (first : Ω → k)
    (hp : Parametrization inc π red first) (d : ℕ)
    (hf : ∀ a : k, (Finset.univ.filter (fun t => π t = a)).card = Fintype.card k ^ d) :
    Nat.card (Quotient (simSetoid hu ht₁ ht₂ hx₁ hy₁ hx₂ hy₂ red)) =
      (Fintype.card k - 3) * Fintype.card k ^ d := by
  exact quotient_card inc π red first hp _ (d+1) rfl hf _
    (sim_iff hu ht₁ ht₂ hx₁ hy₁ hx₂ hy₂ red)

end ReductiveReciprocity.JLCompanionClasses
