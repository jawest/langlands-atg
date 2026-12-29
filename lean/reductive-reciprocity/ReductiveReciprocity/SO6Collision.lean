import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring

/-!
Finite certificate for the split SO₆ all-place collision group
`Γ = (ℤ/4ℤ)³ ⋊ V₄` (order 256) and its monomial representation `ρ̃ : Γ → SL₄(ℤ[i])`.

This file certifies only the finite group-theoretic and exact matrix-algebraic claims:
1. `Γ` has 256 distinct elements (`allGamma`), and `rep : Γ → M₄(ℤ[i])` is a unitary,
   determinant-one group homomorphism with `∑_{g ∈ Γ} |tr(rep g)|² = 256` (irreducibility).
2. `charpoly M` is proved equal to the exact polynomial determinant `det(X I₄ - M) ∈ ℤ[i][X]`
   for every `4 × 4` matrix `M` over `ℤ[i]` (`charpolyDet_eq_charpoly`).
3. Local `±` characteristic-polynomial comparison on all 256 elements: for every `g : Γ`,
   `charpolyDet (repDual g) = charpolyDet (rep g) ∨ charpolyDet (repDual g) = charpolyDet (matNeg (rep g))`,
   where `repDual g = matConj (rep g)` equals `(rep g)⁻¹ᵀ` by unitarity.
4. Regression counts: among the 256 elements, exactly 26 match `+` only, 26 match `-` only,
   and 204 match both `±`.
5. Global twist obstruction: from the three test elements `a₁ = (1,1,0)`, `a₂ = (1,0,1)`,
   `a₃ = (0,1,1)` summing to `z = (2,2,2)`, no multiplicative character `ψ : Γ → R` into
   any commutative ring `R` with `1 ≠ 0` and `2`-torsion-free (in particular any field of
   characteristic ≠ 2, such as `ℂ` or `ℚ̄_ℓ`) satisfies
   `φ (tr (repDual g)) = ψ g * φ (tr (rep g))` for all `g : Γ`.

Number-field construction (Shafarevich, weak approximation, Krasner) and automorphic
arguments (Arthur–Clozel, Jacquet–Shalika, Shalika, Labesse–Schwermer) remain external
to this Lean certificate.
-/

namespace ReductiveReciprocity.SO6Collision

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

abbrev ZI := GaussianInt

def iPow (k : ZMod 4) : ZI :=
  match k.val with
  | 0 => ⟨1, 0⟩
  | 1 => ⟨0, 1⟩
  | 2 => ⟨-1, 0⟩
  | _ => ⟨0, -1⟩

theorem iPow_add (a b : ZMod 4) : iPow a * iPow b = iPow (a + b) := by
  revert a b; decide

/-- The abelian normal subgroup `A = (ℤ/4ℤ)³` (order 64). -/
abbrev A := ZMod 4 × ZMod 4 × ZMod 4

/-- The Klein four-group `V₄ = {id, (01)(23), (02)(13), (03)(12)}`. -/
abbrev V4 := Fin 4

/-- The order-256 semidirect product `Γ = A ⋊ V₄`. -/
abbrev Gamma := A × V4

def perm (h : V4) (j : Fin 4) : Fin 4 :=
  match h.val, j.val with
  | 0, 0 => 0 | 0, 1 => 1 | 0, 2 => 2 | 0, 3 => 3
  | 1, 0 => 1 | 1, 1 => 0 | 1, 2 => 3 | 1, 3 => 2
  | 2, 0 => 2 | 2, 1 => 3 | 2, 2 => 0 | 2, 3 => 1
  | _, 0 => 3 | _, 1 => 2 | _, 2 => 1 | _, _ => 0

def mulV4 (h₁ h₂ : V4) : V4 :=
  match h₁.val, h₂.val with
  | 0, _ => h₂
  | _, 0 => h₁
  | 1, 1 => 0 | 1, 2 => 3 | 1, 3 => 2
  | 2, 1 => 3 | 2, 2 => 0 | 2, 3 => 1
  | 3, 1 => 2 | 3, 2 => 1 | _, _ => 0

def evalC (idx : Fin 4) (a : A) : ZMod 4 :=
  match idx.val with
  | 0 => a.1
  | 1 => a.2.1
  | 2 => a.2.2
  | _ => -(a.1 + a.2.1 + a.2.2)

def addA (a b : A) : A := (a.1 + b.1, a.2.1 + b.2.1, a.2.2 + b.2.2)

def actA (h : V4) (a : A) : A :=
  (evalC (perm h 0) a, evalC (perm h 1) a, evalC (perm h 2) a)

def mulG (g₁ g₂ : Gamma) : Gamma :=
  (addA g₁.1 (actA g₁.2 g₂.1), mulV4 g₁.2 g₂.2)

def oneG : Gamma := ((0, 0, 0), 0)

theorem perm_mulV4 (h₁ h₂ : V4) (j : Fin 4) :
    perm (mulV4 h₁ h₂) j = perm h₁ (perm h₂ j) := by
  revert h₁ h₂ j; decide

theorem perm_invol (h : V4) (j : Fin 4) : perm h (perm h j) = j := by
  revert h j; decide

theorem evalC_addA (idx : Fin 4) (a b : A) :
    evalC idx (addA a b) = evalC idx a + evalC idx b := by
  rcases a with ⟨a0, a1, a2⟩
  rcases b with ⟨b0, b1, b2⟩
  match idx with
  | ⟨0, _⟩ | ⟨1, _⟩ | ⟨2, _⟩ => rfl
  | ⟨3, _⟩ => simp only [evalC, addA]; ring

theorem evalC_actA (idx : Fin 4) (h : V4) (a : A) :
    evalC idx (actA h a) = evalC (perm h idx) a := by
  rcases a with ⟨a0, a1, a2⟩
  match h, idx with
  | ⟨0, _⟩, ⟨0, _⟩ | ⟨0, _⟩, ⟨1, _⟩ | ⟨0, _⟩, ⟨2, _⟩ | ⟨0, _⟩, ⟨3, _⟩ => rfl
  | ⟨1, _⟩, ⟨0, _⟩ | ⟨1, _⟩, ⟨1, _⟩ | ⟨1, _⟩, ⟨2, _⟩ => rfl
  | ⟨1, _⟩, ⟨3, _⟩ => simp only [evalC, actA, perm]; ring
  | ⟨2, _⟩, ⟨0, _⟩ | ⟨2, _⟩, ⟨1, _⟩ | ⟨2, _⟩, ⟨2, _⟩ => rfl
  | ⟨2, _⟩, ⟨3, _⟩ => simp only [evalC, actA, perm]; ring
  | ⟨3, _⟩, ⟨0, _⟩ | ⟨3, _⟩, ⟨1, _⟩ | ⟨3, _⟩, ⟨2, _⟩ => rfl
  | ⟨3, _⟩, ⟨3, _⟩ => simp only [evalC, actA, perm]; ring

/-- Explicit enumeration of all 256 elements of `Γ`. -/
def zmod4List : List (ZMod 4) := [0, 1, 2, 3]
def fin4List : List (Fin 4) := [0, 1, 2, 3]

def allGamma : List Gamma :=
  zmod4List.flatMap fun a0 =>
    zmod4List.flatMap fun a1 =>
      zmod4List.flatMap fun a2 =>
        fin4List.map fun h => ((a0, a1, a2), h)

theorem mem_zmod4List (x : ZMod 4) : x ∈ zmod4List := by
  revert x; decide

theorem mem_fin4List (x : Fin 4) : x ∈ fin4List := by
  revert x; decide

theorem mem_allGamma (g : Gamma) : g ∈ allGamma := by
  rcases g with ⟨⟨a0, a1, a2⟩, h⟩
  simp only [allGamma, List.mem_flatMap, List.mem_map]
  exact ⟨a0, mem_zmod4List a0, a1, mem_zmod4List a1, a2, mem_zmod4List a2, h, mem_fin4List h, rfl⟩

theorem card_allGamma : allGamma.length = 256 := by decide

theorem nodup_zmod4List : zmod4List.Nodup := by decide
theorem nodup_fin4List : fin4List.Nodup := by decide

private theorem nodup_flatMap_injective {α β : Type} {l : List α} {f : α → List β}
    (hl : l.Nodup) (hf : ∀ a ∈ l, (f a).Nodup)
    (hdisj : ∀ a₁ a₂, a₁ ≠ a₂ → ∀ x, x ∈ f a₁ → x ∉ f a₂) :
    (l.flatMap f).Nodup := by
  induction l with
  | nil => exact List.nodup_nil
  | cons a t ih =>
    rw [List.nodup_cons] at hl
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨hf a (List.Mem.head _), ih hl.2 (fun b hb => hf b (List.Mem.tail _ hb)), ?_⟩
    intro x hx hy
    rw [List.mem_flatMap] at hy
    rcases hy with ⟨b, hb, hxb⟩
    exact hdisj a b (fun hab => hl.1 (hab ▸ hb)) x hx hxb

theorem nodup_allGamma : allGamma.Nodup := by
  unfold allGamma
  refine nodup_flatMap_injective nodup_zmod4List (fun a0 _ => ?_) (fun a0 a0' hne x hx hx' => ?_)
  · refine nodup_flatMap_injective nodup_zmod4List (fun a1 _ => ?_) (fun a1 a1' hne x hx hx' => ?_)
    · refine nodup_flatMap_injective nodup_zmod4List (fun a2 _ => ?_) (fun a2 a2' hne x hx hx' => ?_)
      · exact nodup_fin4List.map (fun _ _ h => by injection h)
      · simp only [List.mem_map] at hx hx'
        rcases hx with ⟨h, _, rfl⟩; rcases hx' with ⟨h', _, heq⟩
        exact hne (by injection heq with h1; injection h1 with _ h2; injection h2 with _ h3; exact h3.symm)
    · simp only [List.mem_flatMap, List.mem_map] at hx hx'
      rcases hx with ⟨_, _, _, _, rfl⟩; rcases hx' with ⟨_, _, _, _, heq⟩
      exact hne (by injection heq with h1; injection h1 with _ h2; injection h2 with h3; exact h3.symm)
  · simp only [List.mem_flatMap, List.mem_map] at hx hx'
    rcases hx with ⟨_, _, _, _, _, _, rfl⟩; rcases hx' with ⟨_, _, _, _, _, _, heq⟩
    exact hne (by injection heq with h1; injection h1 with h2; exact h2.symm)

/-- Exact `4 × 4` matrices over `ℤ[i]`. -/
abbrev Mat4 := Fin 4 → Fin 4 → ZI

def matEqBool (M N : Mat4) : Bool :=
  fin4List.all fun i => fin4List.all fun j => decide (M i j = N i j)

theorem matEqBool_iff (M N : Mat4) : matEqBool M N = true ↔ M = N := by
  constructor
  · intro h
    funext i j
    simp only [matEqBool, List.all_eq_true, decide_eq_true_eq] at h
    exact h i (mem_fin4List i) j (mem_fin4List j)
  · intro h
    subst h
    simp [matEqBool]

def matOne : Mat4 := fun i j => if i = j then 1 else 0
def matNeg (M : Mat4) : Mat4 := fun i j => -(M i j)
def matConj (M : Mat4) : Mat4 := fun i j => star (M i j)
def conjTranspose (M : Mat4) : Mat4 := fun i j => star (M j i)

def matMul (M N : Mat4) : Mat4 := fun i j =>
  (M i 0 * N 0 j + M i 1 * N 1 j) + (M i 2 * N 2 j + M i 3 * N 3 j)

def tr (M : Mat4) : ZI := (M 0 0 + M 1 1) + (M 2 2 + M 3 3)

/-- The monomial representation `ρ̃ : Γ → SL₄(ℤ[i])`,
`ρ̃(a, h) e_j = c_{h(j)}(a) e_{h(j)}`. -/
def rep (g : Gamma) : Mat4 := fun i j =>
  if i = perm g.2 j then iPow (evalC i g.1) else 0

/-- Entrywise conjugate representation `ρ̃^∨` (equal to `(ρ̃ g)⁻¹ᵀ` by `rep_unitary`). -/
def repDual (g : Gamma) : Mat4 := matConj (rep g)

theorem rep_one : rep oneG = matOne := by
  rw [← matEqBool_iff]; decide

theorem rep_mul (g₁ g₂ : Gamma) : matMul (rep g₁) (rep g₂) = rep (mulG g₁ g₂) := by
  funext i j
  rcases g₁ with ⟨a₁, h₁⟩
  rcases g₂ with ⟨a₂, h₂⟩
  have hmul :
      ∀ k : Fin 4,
        rep (a₁, h₁) i k * rep (a₂, h₂) k j =
          if k = perm h₂ j ∧ i = perm h₁ (perm h₂ j) then
            iPow (evalC i (addA a₁ (actA h₁ a₂)))
          else 0 := by
    intro k
    by_cases hk : k = perm h₂ j
    · subst hk
      by_cases hi : i = perm h₁ (perm h₂ j)
      · simp only [rep, hi, ↓reduceIte, and_self]
        rw [iPow_add, evalC_addA, evalC_actA, perm_invol]
      · simp [rep, hi]
    · simp [rep, hk]
  change ((rep (a₁, h₁) i 0 * rep (a₂, h₂) 0 j + rep (a₁, h₁) i 1 * rep (a₂, h₂) 1 j) +
          (rep (a₁, h₁) i 2 * rep (a₂, h₂) 2 j + rep (a₁, h₁) i 3 * rep (a₂, h₂) 3 j)) =
    rep (mulG (a₁, h₁) (a₂, h₂)) i j
  rw [hmul 0, hmul 1, hmul 2, hmul 3]
  simp only [rep, mulG, perm_mulV4]
  match perm h₂ j with
  | ⟨0, _⟩ => by_cases hi : i = perm h₁ 0 <;> simp [hi]
  | ⟨1, _⟩ => by_cases hi : i = perm h₁ 1 <;> simp [hi]
  | ⟨2, _⟩ => by_cases hi : i = perm h₁ 2 <;> simp [hi]
  | ⟨3, _⟩ => by_cases hi : i = perm h₁ 3 <;> simp [hi]

/-- Polynomials of degree ≤ 4 over `ℤ[i]`: `(c₀, c₁, c₂, c₃, c₄)` represents
`c₀ + c₁ X + c₂ X² + c₃ X³ + c₄ X⁴`. -/
structure Poly4 where
  c0 : ZI
  c1 : ZI
  c2 : ZI
  c3 : ZI
  c4 : ZI
  deriving DecidableEq, Repr

namespace Poly4

def const (a : ZI) : Poly4 := ⟨a, 0, 0, 0, 0⟩
def X : Poly4 := ⟨0, 1, 0, 0, 0⟩

def add (p q : Poly4) : Poly4 :=
  ⟨p.c0 + q.c0, p.c1 + q.c1, p.c2 + q.c2, p.c3 + q.c3, p.c4 + q.c4⟩

def sub (p q : Poly4) : Poly4 :=
  ⟨p.c0 - q.c0, p.c1 - q.c1, p.c2 - q.c2, p.c3 - q.c3, p.c4 - q.c4⟩

/-- Exact product through degree 4 (exact for products of total degree ≤ 4). -/
def mul (p q : Poly4) : Poly4 :=
  ⟨ p.c0 * q.c0,
    p.c0 * q.c1 + p.c1 * q.c0,
    p.c0 * q.c2 + p.c1 * q.c1 + p.c2 * q.c0,
    p.c0 * q.c3 + p.c1 * q.c2 + p.c2 * q.c1 + p.c3 * q.c0,
    p.c0 * q.c4 + p.c1 * q.c3 + p.c2 * q.c2 + p.c3 * q.c1 + p.c4 * q.c0 ⟩

end Poly4

/-- Exact `2 × 2`, `3 × 3`, `4 × 4` determinants over `ℤ[i]` and over `Poly4`. -/
def det2ZI (a b c d : ZI) : ZI := a * d - b * c

def det3ZI (a00 a01 a02 a10 a11 a12 a20 a21 a22 : ZI) : ZI :=
  a00 * det2ZI a11 a12 a21 a22 - a01 * det2ZI a10 a12 a20 a22 + a02 * det2ZI a10 a11 a20 a21

def det4 (M : Mat4) : ZI :=
  M 0 0 * det3ZI (M 1 1) (M 1 2) (M 1 3) (M 2 1) (M 2 2) (M 2 3) (M 3 1) (M 3 2) (M 3 3)
  - M 0 1 * det3ZI (M 1 0) (M 1 2) (M 1 3) (M 2 0) (M 2 2) (M 2 3) (M 3 0) (M 3 2) (M 3 3)
  + M 0 2 * det3ZI (M 1 0) (M 1 1) (M 1 3) (M 2 0) (M 2 1) (M 2 3) (M 3 0) (M 3 1) (M 3 3)
  - M 0 3 * det3ZI (M 1 0) (M 1 1) (M 1 2) (M 2 0) (M 2 1) (M 2 2) (M 3 0) (M 3 1) (M 3 2)

def det2Poly (a b c d : Poly4) : Poly4 := Poly4.sub (Poly4.mul a d) (Poly4.mul b c)

def det3Poly (a00 a01 a02 a10 a11 a12 a20 a21 a22 : Poly4) : Poly4 :=
  Poly4.add
    (Poly4.sub (Poly4.mul a00 (det2Poly a11 a12 a21 a22)) (Poly4.mul a01 (det2Poly a10 a12 a20 a22)))
    (Poly4.mul a02 (det2Poly a10 a11 a20 a21))

/-- Direct polynomial determinant `det(X I₄ - M) ∈ ℤ[i][X]`. -/
def charpolyDet (M : Mat4) : Poly4 :=
  let d (i : Fin 4) := Poly4.sub Poly4.X (Poly4.const (M i i))
  let o (i j : Fin 4) := Poly4.const (-(M i j))
  Poly4.sub
    (Poly4.add
      (Poly4.sub
        (Poly4.mul (d 0)   (det3Poly (d 1)   (o 1 2) (o 1 3) (o 2 1) (d 2)   (o 2 3) (o 3 1) (o 3 2) (d 3)))
        (Poly4.mul (o 0 1) (det3Poly (o 1 0) (o 1 2) (o 1 3) (o 2 0) (d 2)   (o 2 3) (o 3 0) (o 3 2) (d 3))))
      (Poly4.mul (o 0 2) (det3Poly (o 1 0) (d 1)   (o 1 3) (o 2 0) (o 2 1) (o 2 3) (o 3 0) (o 3 1) (d 3))))
    (Poly4.mul (o 0 3) (det3Poly (o 1 0) (d 1)   (o 1 2) (o 2 0) (o 2 1) (d 2)   (o 3 0) (o 3 1) (o 3 2)))

/-- Principal-minor form of `det(X I₄ - M) = X⁴ - c₁ X³ + c₂ X² - c₃ X + c₄`. -/
def charpoly (M : Mat4) : Poly4 :=
  let e1 := tr M
  let e2 :=
    det2ZI (M 0 0) (M 0 1) (M 1 0) (M 1 1)
    + det2ZI (M 0 0) (M 0 2) (M 2 0) (M 2 2)
    + det2ZI (M 0 0) (M 0 3) (M 3 0) (M 3 3)
    + det2ZI (M 1 1) (M 1 2) (M 2 1) (M 2 2)
    + det2ZI (M 1 1) (M 1 3) (M 3 1) (M 3 3)
    + det2ZI (M 2 2) (M 2 3) (M 3 2) (M 3 3)
  let e3 :=
    det3ZI (M 0 0) (M 0 1) (M 0 2) (M 1 0) (M 1 1) (M 1 2) (M 2 0) (M 2 1) (M 2 2)
    + det3ZI (M 0 0) (M 0 1) (M 0 3) (M 1 0) (M 1 1) (M 1 3) (M 3 0) (M 3 1) (M 3 3)
    + det3ZI (M 0 0) (M 0 2) (M 0 3) (M 2 0) (M 2 2) (M 2 3) (M 3 0) (M 3 2) (M 3 3)
    + det3ZI (M 1 1) (M 1 2) (M 1 3) (M 2 1) (M 2 2) (M 2 3) (M 3 1) (M 3 2) (M 3 3)
  let e4 := det4 M
  ⟨e4, -e3, e2, -e1, 1⟩

/-- For every `4 × 4` matrix `M` over `ℤ[i]`, `charpoly M` equals `det(X I₄ - M)`. -/
theorem charpolyDet_eq_charpoly (M : Mat4) : charpolyDet M = charpoly M := by
  simp only [charpolyDet, charpoly, det3Poly, det2Poly, det4, det3ZI, det2ZI, tr,
    Poly4.sub, Poly4.add, Poly4.mul, Poly4.const, Poly4.X,
    zero_mul, mul_zero, add_zero, zero_add, one_mul, mul_one, sub_zero, zero_sub, neg_zero,
    Poly4.mk.injEq]
  refine ⟨by ring, by ring, by ring, by ring, trivial⟩

/-- For a matrix `M`, the characteristic polynomial of `-M` flips the odd-degree signs. -/
def flipOdd (p : Poly4) : Poly4 := ⟨p.c0, -p.c1, p.c2, -p.c3, p.c4⟩

theorem charpoly_matNeg (M : Mat4) : charpoly (matNeg M) = flipOdd (charpoly M) := by
  simp only [charpoly, flipOdd, matNeg, det4, det3ZI, det2ZI, tr, Poly4.mk.injEq]
  refine ⟨by ring, by ring, by ring, by ring, trivial⟩

/-- Entrywise conjugation of polynomial coefficients. -/
def conjPoly (p : Poly4) : Poly4 :=
  ⟨star p.c0, star p.c1, star p.c2, star p.c3, star p.c4⟩

theorem charpoly_matConj (M : Mat4) : charpoly (matConj M) = conjPoly (charpoly M) := by
  simp only [charpoly, conjPoly, matConj, det4, det3ZI, det2ZI, tr,
    star_add, star_sub, star_neg, star_mul', star_one, Poly4.mk.injEq]

/-! ### Exhaustive finite checks across all 256 elements of `Γ` -/

theorem rep_det_one_all : allGamma.all (fun g => decide (det4 (rep g) = 1)) = true := by
  decide +kernel

theorem rep_det_one (g : Gamma) : det4 (rep g) = 1 := by
  have h := List.all_eq_true.mp rep_det_one_all g (mem_allGamma g)
  exact of_decide_eq_true h

theorem rep_unitary_all :
    allGamma.all (fun g => matEqBool (matMul (conjTranspose (rep g)) (rep g)) matOne) = true := by
  decide +kernel

theorem rep_unitary (g : Gamma) : matMul (conjTranspose (rep g)) (rep g) = matOne := by
  have h := List.all_eq_true.mp rep_unitary_all g (mem_allGamma g)
  exact (matEqBool_iff _ _).mp h

def signClass (g : Gamma) : Bool × Bool :=
  let p := charpoly (rep g)
  let pd := conjPoly p
  (decide (pd = p), decide (pd = flipOdd p))

theorem local_charpoly_sign_all :
    allGamma.all (fun g => let c := signClass g; c.1 || c.2) = true := by
  decide +kernel

/-- Local `±` characteristic-polynomial comparison on all 256 elements of `Γ`,
stated directly in terms of `charpolyDet` (`det(X I₄ - M)`). -/
theorem local_charpoly_sign (g : Gamma) :
    charpolyDet (repDual g) = charpolyDet (rep g) ∨
    charpolyDet (repDual g) = charpolyDet (matNeg (rep g)) := by
  rw [charpolyDet_eq_charpoly, charpolyDet_eq_charpoly, charpolyDet_eq_charpoly]
  rw [repDual, charpoly_matConj, charpoly_matNeg]
  have h := List.all_eq_true.mp local_charpoly_sign_all g (mem_allGamma g)
  dsimp only [signClass] at h
  cases hp : decide (conjPoly (charpoly (rep g)) = charpoly (rep g))
  · rw [hp, Bool.false_or] at h
    exact Or.inr (of_decide_eq_true h)
  · exact Or.inl (of_decide_eq_true hp)

/-! ### Regression counts (26 / 26 / 204) and irreducibility norm -/

def signCountsTriple : Nat × Nat × Nat :=
  allGamma.foldl
    (fun (acc : Nat × Nat × Nat) g =>
      let (pOnly, mOnly, both) := acc
      match signClass g with
      | (true, false) => (pOnly + 1, mOnly, both)
      | (false, true) => (pOnly, mOnly + 1, both)
      | (true, true)  => (pOnly, mOnly, both + 1)
      | (false, false) => (pOnly, mOnly, both))
    (0, 0, 0)

theorem sign_counts : signCountsTriple = (26, 26, 204) := by
  decide +kernel

def sumNormSqTr : Int :=
  (allGamma.map fun g => (tr (rep g)).re * (tr (rep g)).re + (tr (rep g)).im * (tr (rep g)).im).foldl
    (· + ·) 0

/-- Exact character-norm check `∑_{g ∈ Γ} |tr(ρ̃(g))|² = 256 = |Γ|` (irreducibility of `ρ̃`). -/
theorem rep_irred_norm : sumNormSqTr = 256 := by decide +kernel

/-! ### Global twist obstruction from the three test elements summing to `(2, 2, 2)` -/

def a1 : Gamma := ((1, 1, 0), 0)
def a2 : Gamma := ((1, 0, 1), 0)
def a3 : Gamma := ((0, 1, 1), 0)
def z222 : Gamma := ((2, 2, 2), 0)

theorem test_sum : mulG (mulG a1 a2) a3 = z222 := by decide

theorem test_traces :
    tr (rep a1) = ⟨0, 2⟩ ∧
    tr (rep a2) = ⟨0, 2⟩ ∧
    tr (rep a3) = ⟨0, 2⟩ ∧
    tr (rep z222) = ⟨-4, 0⟩ := by
  decide

theorem test_dual_traces :
    tr (repDual a1) = ⟨0, -2⟩ ∧
    tr (repDual a2) = ⟨0, -2⟩ ∧
    tr (repDual a3) = ⟨0, -2⟩ ∧
    tr (repDual z222) = ⟨-4, 0⟩ := by
  decide

/-- Global twist obstruction: for any commutative ring `R` with `1 ≠ 0` and `2`-torsion-free
(in particular any field of characteristic ≠ 2, such as `ℂ` or `ℚ̄_ℓ`) and any ring homomorphism
`φ : ℤ[i] →+* R`, there is no multiplicative character `ψ : Γ → R` satisfying
`φ (tr (repDual g)) = ψ g * φ (tr (rep g))` for all `g : Γ`. -/
theorem no_global_twist {R : Type*} [CommRing R] (φ : ZI →+* R)
    (h1 : (1 : R) ≠ 0) (h2 : ∀ x : R, x + x = 0 → x = 0)
    (ψ : Gamma → R) (hψ : ∀ g h, ψ (mulG g h) = ψ g * ψ h)
    (htwist : ∀ g, φ (tr (repDual g)) = ψ g * φ (tr (rep g))) : False := by
  have hforce : ∀ x : R, φ ⟨0, -2⟩ = x * φ ⟨0, 2⟩ → x = -1 := by
    intro x hx
    have h2i : (⟨0, 2⟩ : ZI) = (⟨0, 1⟩ : ZI) + ⟨0, 1⟩ := rfl
    have hm2i : (⟨0, -2⟩ : ZI) = -((⟨0, 1⟩ : ZI) + ⟨0, 1⟩) := rfl
    have hII : (⟨0, 1⟩ : ZI) * ⟨0, -1⟩ = 1 := rfl
    have hphiI : φ ⟨0, 1⟩ * φ ⟨0, -1⟩ = 1 := by
      rw [← map_mul, hII, map_one]
    have hmul : φ ⟨0, -2⟩ * φ ⟨0, -1⟩ = x * φ ⟨0, 2⟩ * φ ⟨0, -1⟩ :=
      congrArg (· * φ ⟨0, -1⟩) hx
    rw [hm2i, h2i, map_neg, map_add] at hmul
    have hL : -(φ ⟨0, 1⟩ + φ ⟨0, 1⟩) * φ ⟨0, -1⟩ = -(1 + 1 : R) := by
      rw [neg_mul, add_mul, hphiI]
    have hR : x * (φ ⟨0, 1⟩ + φ ⟨0, 1⟩) * φ ⟨0, -1⟩ = x + x := by
      rw [mul_assoc, add_mul, hphiI, mul_add, mul_one]
    rw [hL, hR] at hmul
    have hsum : (x + 1) + (x + 1) = 0 := by
      calc (x + 1) + (x + 1) = (x + x) + (1 + 1) := by ring
        _ = -(1 + 1) + (1 + 1) := by rw [← hmul]
        _ = 0 := neg_add_cancel _
    have hx1 : x + 1 = 0 := h2 _ hsum
    calc x = (x + 1) - 1 := by ring
      _ = 0 - 1 := by rw [hx1]
      _ = -1 := by ring
  have ha1 : ψ a1 = -1 := hforce _ (by have := htwist a1; rw [test_dual_traces.1, test_traces.1] at this; exact this)
  have ha2 : ψ a2 = -1 := hforce _ (by have := htwist a2; rw [test_dual_traces.2.1, test_traces.2.1] at this; exact this)
  have ha3 : ψ a3 = -1 := hforce _ (by have := htwist a3; rw [test_dual_traces.2.2.1, test_traces.2.2.1] at this; exact this)
  have hz_psi : ψ z222 = -1 := by
    rw [← test_sum, hψ, hψ, ha1, ha2, ha3]; ring
  have hz_tr : φ ⟨-4, 0⟩ = (-1 : R) * φ ⟨-4, 0⟩ := by
    have := htwist z222
    rw [test_dual_traces.2.2.2, test_traces.2.2.2, hz_psi] at this
    exact this
  have hm4 : (⟨-4, 0⟩ : ZI) = -(((1 : ZI) + 1) + (1 + 1)) := rfl
  rw [hm4, map_neg, map_add, map_add, map_one] at hz_tr
  have h8 : (((1 : R) + 1) + (1 + 1)) + (((1 : R) + 1) + (1 + 1)) = 0 := by
    calc (((1 : R) + 1) + (1 + 1)) + (((1 : R) + 1) + (1 + 1))
        = (-1 : R) * -(((1 : R) + 1) + (1 + 1)) + (((1 : R) + 1) + (1 + 1)) := by ring
      _ = -(((1 : R) + 1) + (1 + 1)) + (((1 : R) + 1) + (1 + 1)) := by rw [← hz_tr]
      _ = 0 := by ring
  exact h1 (h2 1 (h2 (1 + 1) (h2 (((1 : R) + 1) + (1 + 1)) h8)))

end ReductiveReciprocity.SO6Collision
