import ReductiveReciprocity.JLKummerWitness
import ReductiveReciprocity.JLCompanionClasses

/-!
# Kummer witnesses across a change of coefficient ring

This connects `JLKummerWitness` to `JLCompanionClasses.class_count` when the crossed
coordinates and the matrices live over *different* rings. The crossed homomorphism
`X : G → B × B` takes values in a commutative ring `B` in which `2` is invertible (for
example `ℤ₃` or `𝒪`). The matrices live over a finite commutative ring `R` (for example
`𝒪/ϖʳ`). The link is a unital ring map `f : B →+* R`. Only the coordinate values are
transported, `x = f ∘ X.1` and `y = f ∘ X.2`. Neither surjectivity nor injectivity of `f`
is assumed.

Inputs, all explicit hypotheses:
* the sign element `q` (`ε(q) = -1`, with `T(q)` central in `T(G)`);
* surjectivity of `X` onto `B²` on a subgroup `S ≤ ker ε`;
* a matrix family `Tmat` over `R` equal to `1` on `ker T`, and `A` with a unit entry;
* the reduction data `Parametrization inc π red first` and the fibre sizes.

The two elements of `ker T` are built by `JLKummerWitness.witnesses`; they are not
assumed. Outputs:
* `sim_iff_scalar`: simultaneous intertwining ⟺ equal reductions;
* `scalar_class_count`: `(q - 3) q^(r-1)` classes.
-/

namespace ReductiveReciprocity.JLScalarExtension

open JLTwoElements JLKummerWitness JLCompanionClasses JLCompanionCount

variable {G H B R ι Ω : Type*} [Group G] [Group H] [CommRing B] [CommRing R]
  [Fintype ι] [DecidableEq ι]

/-- The transported first coordinate `f ∘ X.1`. -/
def xf (f : B →+* R) (X : G → B × B) (g : G) : R := f (X g).1

/-- The transported second coordinate `f ∘ X.2`. -/
def yf (f : B →+* R) (X : G → B × B) (g : G) : R := f (X g).2

omit [Group G] in
theorem xf_mem_range (f : B →+* R) (X : G → B × B) (g : G) : xf f X g ∈ Set.range f := ⟨_, rfl⟩

omit [Group G] in
theorem yf_mem_range (f : B →+* R) (X : G → B × B) (g : G) : yf f X g ∈ Set.range f := ⟨_, rfl⟩

variable [Invertible (2 : B)] {ε : G →* Bˣ} {X : G → B × B} {T : G →* H} {q : G}
  {S : Subgroup G} {A : Matrix ι ι R} {i j : ι} {Tmat : G → Matrix ι ι R}

/-- **Transported witnesses.** Two elements of `ker T` whose transported coordinates are
`(1, 0)` and `(0, 1)` in `R`. They are built from the commutator construction over `B`.
Only `f 1 = 1` and `f 0 = 0` are used. -/
theorem transported_witnesses (f : B →+* R) (hX : IsCrossed ε X) (hq : ε q = -1)
    (hcent : ∀ g, T q * T g = T g * T q) (hS : S ≤ ε.ker)
    (hsurj : ∀ v : B × B, ∃ p ∈ S, X p = v) :
    ∃ g₁ g₂ : G, g₁ ∈ T.ker ∧ g₂ ∈ T.ker ∧ xf f X g₁ = 1 ∧ yf f X g₁ = 0 ∧
      xf f X g₂ = 0 ∧ yf f X g₂ = 1 := by
  obtain ⟨g₁, g₂, h₁, h₂, e₁, e₂⟩ := witnesses hX hq hcent hS hsurj
  refine ⟨g₁, g₂, h₁, h₂, ?_, ?_, ?_, ?_⟩ <;> simp [xf, yf, e₁, e₂]

/-- **The simultaneous-intertwiner equivalence over `R`.** -/
theorem sim_iff_scalar (f : B →+* R) (hX : IsCrossed ε X) (hq : ε q = -1)
    (hcent : ∀ g, T q * T g = T g * T q) (hS : S ≤ ε.ker)
    (hsurj : ∀ v : B × B, ∃ p ∈ S, X p = v) (hu : IsUnit (A i j))
    (hTmat : ∀ n ∈ T.ker, Tmat n = 1) (red : Ω → R) (s t : Ω) :
    Sim A Tmat (xf f X) (yf f X) red s t ↔ red s = red t := by
  obtain ⟨g₁, g₂, h₁, h₂, hx₁, hy₁, hx₂, hy₂⟩ :=
    transported_witnesses f hX hq hcent hS hsurj
  exact sim_iff hu (hTmat g₁ h₁) (hTmat g₂ h₂) hx₁ hy₁ hx₂ hy₂ red s t

/-- The simultaneous-intertwining setoid for the transported family. The relation is
`Sim` itself; only its equivalence properties use the witnesses. -/
def scalarSetoid (f : B →+* R) (hX : IsCrossed ε X) (hq : ε q = -1)
    (hcent : ∀ g, T q * T g = T g * T q) (hS : S ≤ ε.ker)
    (hsurj : ∀ v : B × B, ∃ p ∈ S, X p = v) (hu : IsUnit (A i j))
    (hTmat : ∀ n ∈ T.ker, Tmat n = 1) (red : Ω → R) : Setoid Ω where
  r := Sim A Tmat (xf f X) (yf f X) red
  iseqv := by
    have h := sim_iff_scalar f hX hq hcent hS hsurj hu hTmat red
    exact ⟨fun s => (h s s).2 rfl,
      fun {s t} e => (h t s).2 ((h s t).1 e).symm,
      fun {s t u} e e' => (h s u).2 (((h s t).1 e).trans ((h t u).1 e'))⟩

/-- **The class count** `(q - 3) q^(r-1)`, obtained from `JLCompanionClasses.class_count`
at the constructed witnesses. -/
theorem scalar_class_count [Fintype R] {k : Type*} [Fintype k] [DecidableEq k]
    (f : B →+* R) (hX : IsCrossed ε X) (hq : ε q = -1)
    (hcent : ∀ g, T q * T g = T g * T q) (hS : S ≤ ε.ker)
    (hsurj : ∀ v : B × B, ∃ p ∈ S, X p = v) (hu : IsUnit (A i j))
    (hTmat : ∀ n ∈ T.ker, Tmat n = 1)
    (inc : Fin 3 ↪ k) (π : R → k) (red : Ω → R) (first : Ω → k)
    (hp : Parametrization inc π red first) (qk r : ℕ) (hqk : Fintype.card k = qk)
    (hfib : ∀ a : k, (Finset.univ.filter (fun t => π t = a)).card = qk ^ (r - 1)) :
    Nat.card (Quotient (scalarSetoid f hX hq hcent hS hsurj hu hTmat red)) =
      (qk - 3) * qk ^ (r - 1) := by
  obtain ⟨g₁, g₂, h₁, h₂, hx₁, hy₁, hx₂, hy₂⟩ :=
    transported_witnesses f hX hq hcent hS hsurj
  have e : scalarSetoid f hX hq hcent hS hsurj hu hTmat red =
      simSetoid hu (hTmat g₁ h₁) (hTmat g₂ h₂) hx₁ hy₁ hx₂ hy₂ red :=
    Setoid.ext fun _ _ => Iff.rfl
  rw [e, class_count hu (hTmat g₁ h₁) (hTmat g₂ h₂) hx₁ hy₁ hx₂ hy₂ inc π red first hp (r - 1)
    (by rw [hqk]; exact hfib), hqk]

end ReductiveReciprocity.JLScalarExtension
