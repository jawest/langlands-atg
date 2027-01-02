import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Setoid.Basic
import Mathlib.SetTheory.Cardinal.Finite

/-! The finite counting part of Theorem 1(2) of
`research/reductive-reciprocity/jl-integral-companions/jl-integral-companions.tex`.

Abstractly: `k` is a finite residue set of size `q` with an injection `ι : Fin 3 ↪ k` (the
image of `𝔽₃`), `R` is a finite set of depth-`r` residues (standing for `𝒪/ϖʳ`), and
`π : R → k` is the reduction to depth one, with every fibre of size `q^(r-1)`. Then exactly
`(q - 3) q^(r-1)` elements of `R` reduce outside `ι`.

A parametrization is a type `Ω` with a depth-`r` reduction `redr : Ω → R` and a *separate*
depth-one reduction `red1 : Ω → k`, compatible (`red1 = π ∘ redr`), with every parameter
allowed (`red1 t ∉ ι`) and every allowed depth-`r` residue realized. For any equivalence
relation on `Ω` which is exactly equality of depth-`r` reductions, the quotient has
`(q - 3) q^(r-1)` classes.

Concrete models: depth-`r` residues as a leading digit paired with `r - 1` further digits, and
parameters as infinite digit sequences. This does not construct a discrete valuation ring, and
the isomorphism criterion of Theorem 1 (that classes are exactly equality modulo `ϖʳ`) is an
input, not proved here. -/

namespace ReductiveReciprocity.JLCompanionCount

open Finset

section Abstract

variable {R k : Type*} [Fintype R] [Fintype k] [DecidableEq k]

/-- The image of `𝔽₃` in `k`. -/
def primeImage (ι : Fin 3 ↪ k) : Finset k := univ.map ι

/-- Depth-`r` residues whose depth-one reduction lies outside `𝔽₃`. -/
def outside (ι : Fin 3 ↪ k) (π : R → k) : Finset R := univ.filter (fun x => π x ∉ primeImage ι)

omit [Fintype k] [DecidableEq k] in
theorem card_primeImage [Fintype k] [DecidableEq k] (ι : Fin 3 ↪ k) :
    (primeImage ι).card = 3 := by
  simp [primeImage]

omit [Fintype k] in
/-- Constant nonempty fibres force surjectivity (so it need not be assumed separately). -/
theorem surjective_of_fibres (π : R → k) (q r : ℕ) (hq : 0 < q)
    (hfib : ∀ a : k, (univ.filter (fun x => π x = a)).card = q ^ (r - 1)) :
    Function.Surjective π := by
  intro a
  have h : 0 < (univ.filter (fun x => π x = a)).card := by
    rw [hfib]; exact Nat.pow_pos hq
  obtain ⟨x, hx⟩ := Finset.card_pos.mp h
  exact ⟨x, (mem_filter.mp hx).2⟩

/-- **The count.** With `|k| = q` and all fibres of size `q^(r-1)`, exactly `(q - 3) q^(r-1)`
depth-`r` residues reduce outside the image of `𝔽₃`. -/
theorem card_outside (ι : Fin 3 ↪ k) (π : R → k) (q r : ℕ) (hq : Fintype.card k = q)
    (hfib : ∀ a : k, (univ.filter (fun x => π x = a)).card = q ^ (r - 1)) :
    (outside ι π).card = (q - 3) * q ^ (r - 1) := by
  have hmaps : (outside ι π : Set R).MapsTo π (univ \ primeImage ι : Finset k) := by
    intro x hx
    simp only [outside, coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at hx
    simpa using hx
  rw [card_eq_sum_card_fiberwise hmaps]
  have hfibre : ∀ b ∈ univ \ primeImage ι,
      ((outside ι π).filter (fun x => π x = b)).card = q ^ (r - 1) := by
    intro b hb
    rw [← hfib b]
    congr 1
    ext x
    simp only [outside, mem_filter, mem_univ, true_and]
    constructor
    · exact fun h => h.2
    · intro h
      refine ⟨?_, h⟩
      rw [h]; exact (mem_sdiff.mp hb).2
  rw [sum_congr rfl hfibre, sum_const, smul_eq_mul, card_sdiff (subset_univ _), card_univ, hq,
    card_primeImage]

variable {Ω : Type*}

/-- A parametrization with separate depth-`r` and depth-one reductions. -/
structure Parametrization (ι : Fin 3 ↪ k) (π : R → k) (redr : Ω → R) (red1 : Ω → k) : Prop where
  compat : ∀ t, red1 t = π (redr t)
  allowed : ∀ t, red1 t ∉ primeImage ι
  realized : ∀ x, π x ∉ primeImage ι → ∃ t, redr t = x

omit [Fintype k] in
theorem range_eq_outside (ι : Fin 3 ↪ k) (π : R → k) (redr : Ω → R) (red1 : Ω → k)
    (hp : Parametrization ι π redr red1) : Set.range redr = (outside ι π : Set R) := by
  ext x
  simp only [Set.mem_range, outside, coe_filter, mem_univ, true_and, Set.mem_setOf_eq]
  constructor
  · rintro ⟨t, rfl⟩
    rw [← hp.compat]; exact hp.allowed t
  · exact hp.realized x

/-- **Quotient count.** If the equivalence relation on parameters is exactly equality of
depth-`r` reductions, there are `(q - 3) q^(r-1)` classes. -/
theorem quotient_card (ι : Fin 3 ↪ k) (π : R → k) (redr : Ω → R) (red1 : Ω → k)
    (hp : Parametrization ι π redr red1) (q r : ℕ) (hq : Fintype.card k = q)
    (hfib : ∀ a : k, (univ.filter (fun x => π x = a)).card = q ^ (r - 1))
    (s : Setoid Ω) (hs : ∀ t t', s t t' ↔ redr t = redr t') :
    Nat.card (Quotient s) = (q - 3) * q ^ (r - 1) := by
  have hsk : s = Setoid.ker redr := Setoid.ext fun t t' => (hs t t').trans Iff.rfl
  subst hsk
  rw [Nat.card_congr (Setoid.quotientKerEquivRange redr), range_eq_outside ι π redr red1 hp,
    Finset.coe_sort_coe, Nat.card_eq_finsetCard, card_outside ι π q r hq hfib]

end Abstract

/-! ### Concrete digit models. -/

section Digits

variable (k : Type*) [Fintype k] [DecidableEq k]

/-- Depth-`r` residues: a leading digit together with `r - 1` further digits. -/
abbrev Digits (r : ℕ) := k × (Fin (r - 1) → k)

/-- Reduction to depth one: the leading digit. -/
def lead {r : ℕ} (x : Digits k r) : k := x.1

theorem digits_fibre (r : ℕ) (a : k) :
    (univ.filter (fun x : Digits k r => lead k x = a)).card = Fintype.card k ^ (r - 1) := by
  have : univ.filter (fun x : Digits k r => lead k x = a) = {a} ×ˢ univ := by
    ext ⟨b, d⟩; simp [lead, eq_comm]
  rw [this, card_product, card_singleton, one_mul, card_univ, Fintype.card_fun,
    Fintype.card_fin]

theorem digits_count (ι : Fin 3 ↪ k) (r : ℕ) :
    (outside ι (lead k (r := r))).card = (Fintype.card k - 3) * Fintype.card k ^ (r - 1) :=
  card_outside ι _ _ r rfl (digits_fibre k r)

/-- Parameters: infinite digit sequences whose leading digit is outside `𝔽₃` (a digit model,
not a ring). -/
def Params (ι : Fin 3 ↪ k) := {f : ℕ → k // f 0 ∉ primeImage ι}

variable {k}

/-- Reduction of a parameter to depth `r` (first `r` digits) and to depth one. -/
def paramRed (ι : Fin 3 ↪ k) (r : ℕ) (f : Params k ι) : Digits k r :=
  (f.1 0, fun i => f.1 (i.1 + 1))

def paramRed1 (ι : Fin 3 ↪ k) (f : Params k ι) : k := f.1 0

omit [Fintype k] [DecidableEq k] in
theorem params_parametrization (ι : Fin 3 ↪ k) (r : ℕ) :
    Parametrization ι (lead k) (paramRed ι r) (paramRed1 ι) where
  compat _ := rfl
  allowed f := f.2
  realized x hx := by
    refine ⟨⟨fun n => if h : n = 0 then x.1 else
      if h' : n - 1 < r - 1 then x.2 ⟨n - 1, h'⟩ else x.1, by simpa [lead] using hx⟩, ?_⟩
    ext
    · simp [paramRed]
    · simp [paramRed]

/-- Equality of depth-`r` reductions on the digit-sequence parameters. -/
def depthSetoid (ι : Fin 3 ↪ k) (r : ℕ) : Setoid (Params k ι) := Setoid.ker (paramRed ι r)

theorem params_quotient_card (ι : Fin 3 ↪ k) (r : ℕ) :
    Nat.card (Quotient (depthSetoid ι r)) = (Fintype.card k - 3) * Fintype.card k ^ (r - 1) :=
  quotient_card ι (lead k) (paramRed ι r) (paramRed1 ι) (params_parametrization ι r) _ r rfl
    (digits_fibre k r) _ (fun _ _ => Iff.rfl)

end Digits

/-! ### `q = 9` and `q = 3`. -/

/-- `𝔽₃ ⊂ 𝔽₉` modelled by `Fin 3 ↪ Fin 9`. -/
def ι9 : Fin 3 ↪ Fin 9 := Fin.castLEEmb (by decide)

theorem count_q9 :
    (outside ι9 (lead (Fin 9) (r := 1))).card = 6 ∧
    (outside ι9 (lead (Fin 9) (r := 2))).card = 54 ∧
    (outside ι9 (lead (Fin 9) (r := 3))).card = 486 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [digits_count] <;> simp

theorem quotient_q9 :
    Nat.card (Quotient (depthSetoid ι9 1)) = 6 ∧
    Nat.card (Quotient (depthSetoid ι9 2)) = 54 ∧
    Nat.card (Quotient (depthSetoid ι9 3)) = 486 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [params_quotient_card] <;> simp

/-- With `q = 3` every residue lies in `𝔽₃`: there are no parameters at any depth. -/
theorem count_q3 (r : ℕ) : (outside (Function.Embedding.refl (Fin 3)) (lead (Fin 3) (r := r))).card = 0 := by
  rw [digits_count]; simp

theorem quotient_q3 (r : ℕ) :
    Nat.card (Quotient (depthSetoid (Function.Embedding.refl (Fin 3)) r)) = 0 := by
  rw [params_quotient_card]; simp

end ReductiveReciprocity.JLCompanionCount
