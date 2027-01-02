import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.CharP.Basic
import Mathlib.Tactic.Ring

/-! First variation of the two defects in INNER-SPEH-PERIODIC-TESTS, §8.
All series are coefficient functions. Inverse witnesses need only satisfy
the convolution identity strictly below the degree in question. -/

namespace ReductiveReciprocity.JLPeriodicTriangular
open Finset
variable {R : Type*} [CommRing R]

abbrev Series (R : Type*) := ℕ → R

def conv (f g : Series R) (n : ℕ) : R :=
  ∑ j ∈ range (n+1), f j * g (n-j)

def shift (f : Series R) : Series R
  | 0 => 0
  | n+1 => f n

def D (f : Series R) (n : ℕ) := (n : R) * f n
def delta (r : R) (f : Series R) (n : ℕ) := (1 - r^n) * f n
def sigma (r : R) (f : Series R) (n : ℕ) := (1 + r^n) * f n

def Below (d : ℕ) (f g : Series R) := ∀ n < d, f n = g n

def Inverse (d : ℕ) (f u : Series R) :=
  ∀ n < d, conv f u n = if n = 0 then 1 else 0

variable {d : ℕ} {f g u v : Series R}

theorem Below.convEq (h : Below d f g) (k : Below d u v) :
    Below d (conv f u) (conv g v) := by
  intro n hn
  apply sum_congr rfl
  intro j hj
  rw [mem_range] at hj
  rw [h j (by omega), k (n-j) (by omega)]

private theorem split (f u : Series R) (n : ℕ) :
    conv f u (n+1) = f 0 * u (n+1) +
      (∑ j ∈ range n, f (j+1) * u (n-j)) + f (n+1) * u 0 := by
  unfold conv
  rw [sum_range_succ, sum_range_succ']
  simp [add_comm]

theorem inverseBelow (h : Below d f g) (hf : f 0 = 1)
    (hu : Inverse d f u) (hv : Inverse d g v) : Below d u v := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn
    have e := (hu n hn).trans (hv n hn).symm
    have hg := (h 0 (by omega)).symm.trans hf
    cases n with
    | zero => simpa [conv, hf, hg] using e
    | succ m =>
      have mid : (∑ j ∈ range m, f (j+1) * u (m-j)) =
          ∑ j ∈ range m, g (j+1) * v (m-j) := by
        apply sum_congr rfl
        intro j hj
        rw [mem_range] at hj
        rw [h (j+1) (by omega), ih (m-j) (by omega) (by omega)]
      rw [split, split, mid, hf, hg, h (m+1) hn, ih 0 (by omega) (by omega)] at e
      simpa using e

/-- Common constant, agreement below d, and change (second minus first) at d. -/
structure Jet (d : ℕ) (f g : Series R) (c x : R) : Prop where
  base : f 0 = c
  lower : Below d f g
  change : g d - f d = x

variable {c e x y : R}

theorem Jet.plus (h : Jet d f g c x) (k : Jet d u v e y) :
    Jet d (f+u) (g+v) (c+e) (x+y) := by
  refine ⟨congrArg₂ (· + ·) h.base k.base,
    fun n hn => congrArg₂ (· + ·) (h.lower n hn) (k.lower n hn), ?_⟩
  simp only [Pi.add_apply, ← h.change, ← k.change]
  ring

theorem Jet.minus (h : Jet d f g c x) (k : Jet d u v e y) :
    Jet d (f-u) (g-v) (c-e) (x-y) := by
  refine ⟨congrArg₂ (· - ·) h.base k.base,
    fun n hn => congrArg₂ (· - ·) (h.lower n hn) (k.lower n hn), ?_⟩
  simp only [Pi.sub_apply, ← h.change, ← k.change]
  ring

theorem Jet.negative (h : Jet d f g c x) : Jet d (-f) (-g) (-c) (-x) := by
  refine ⟨congrArg Neg.neg h.base, fun n hn => congrArg Neg.neg (h.lower n hn), ?_⟩
  simp only [Pi.neg_apply, ← h.change]
  ring

theorem Jet.prod (h : Jet d f g c x) (k : Jet d u v e y) (hd : 0 < d) :
    Jet d (conv f u) (conv g v) (c*e) (c*y+x*e) := by
  refine ⟨by simp [conv, h.base, k.base], h.lower.convEq k.lower, ?_⟩
  cases d with
  | zero => omega
  | succ n =>
    have mid : (∑ j ∈ range n, f (j+1) * u (n-j)) =
        ∑ j ∈ range n, g (j+1) * v (n-j) := by
      apply sum_congr rfl
      intro j hj
      rw [mem_range] at hj
      rw [h.lower (j+1) (by omega), k.lower (n-j) (by omega)]
    rw [split, split, mid, ← h.lower 0 hd, ← k.lower 0 hd,
      h.base, k.base, ← h.change, ← k.change]
    ring

theorem Jet.euler (h : Jet d f g c x) : Jet d (D f) (D g) 0 (d*x) := by
  refine ⟨by simp [D], fun n hn => by simp [D, h.lower n hn], ?_⟩
  rw [← h.change, mul_sub]
  rfl

theorem Jet.diff (h : Jet d f g c x) (r : R) :
    Jet d (delta r f) (delta r g) 0 ((1-r^d)*x) := by
  refine ⟨by simp [delta], fun n hn => by simp [delta, h.lower n hn], ?_⟩
  rw [← h.change, mul_sub]
  rfl

theorem Jet.both (h : Jet d f g c x) (r : R) :
    Jet d (sigma r f) (sigma r g) (2*c) ((1+r^d)*x) := by
  refine ⟨by simp [sigma, h.base, one_add_one_eq_two],
    fun n hn => by simp [sigma, h.lower n hn], ?_⟩
  rw [← h.change, mul_sub]
  rfl

structure Input (d : ℕ) (f g u v : Series R) (x : R) : Prop where
  coeff : Jet d f g 1 x
  oldInv : Inverse d f u
  newInv : Inverse d g v

def lo (f u : Series R) := f - shift u
def hi (f u : Series R) := f + shift u
def logTerm (f u : Series R) := -conv (D f) u

theorem Input.data (h : Input d f g u v x) (hd : 0 < d) :
    Jet d (lo f u) (lo g v) 1 x ∧ Jet d (hi f u) (hi g v) 1 x ∧
    Jet d (logTerm f u) (logTerm g v) 0 (-(d*x)) := by
  have low := inverseBelow h.coeff.lower h.coeff.base h.oldInv h.newInv
  have j : Jet d (shift u) (shift v) 0 0 := by
    refine ⟨rfl, ?_, ?_⟩
    · intro n hn
      cases n with
      | zero => rfl
      | succ n => exact low n (by omega)
    · cases d with
      | zero => omega
      | succ n => simp [shift, low n (by omega)]
  have ju : Jet d u v 1 (v d - u d) :=
    ⟨by simpa [conv, h.coeff.base] using h.oldInv 0 hd, low, rfl⟩
  exact ⟨by simpa [lo] using h.coeff.minus j,
    by simpa [hi] using h.coeff.plus j,
    by simpa [logTerm] using (h.coeff.euler.prod ju hd).negative⟩

/-- Arguments a, b and their respective inverse witnesses u, v. -/
def correction (r : R) (a b u v : Series R) :=
  conv (delta r (lo b v)) (delta r (lo a u)) -
  conv (delta r (hi b v)) (delta r (logTerm a u))

def E17 (r : R) (a b u v : Series R) :=
  delta r (logTerm b v) + conv (sigma r (hi b v)) (delta r (lo a u)) -
  conv (sigma r (lo b v)) (delta r (logTerm a u))

def E5 (r : R) (a b u v : Series R) :=
  D (delta r (hi b v)) + conv (correction r a b u v) (delta r (hi b v)) +
  delta r (logTerm a u) + conv (sigma r (hi a u)) (delta r (lo b v))

variable [CharP R 3] {a b a' b' u' v' : Series R}

/-- Equation (13) in row order 17, 5. Both defects also agree below d.
No condition on the multiplier, the residue of d, or the lower defects. -/
theorem triangular (r : R) (hd : 0 < d)
    (ha : Input d a a' u u' x) (hb : Input d b b' v v' y) :
    Jet d (E17 r a b u v) (E17 r a' b' u' v') 0
      ((1-r^d) * ((-((d : R)+1))*x - d*y)) ∧
    Jet d (E5 r a b u v) (E5 r a' b' u' v') 0
      ((1-r^d) * (-(d*x) + ((d : R)-1)*y)) := by
  obtain ⟨m, n, h⟩ := ha.data hd
  obtain ⟨l, k, j⟩ := hb.data hd
  have f := ((l.diff r).prod (m.diff r) hd).minus ((k.diff r).prod (h.diff r) hd)
  have p := ((j.diff r).plus ((k.both r).prod (m.diff r) hd)).minus
    ((l.both r).prod (h.diff r) hd)
  have q := (((k.diff r).euler.plus (f.prod (k.diff r) hd)).plus (h.diff r)).plus
    ((n.both r).prod (l.diff r) hd)
  have two : (2 : R) = -1 := by
    apply eq_neg_of_add_eq_zero_left
    calc
      (2 : R) + 1 = ((3 : ℕ) : R) := by
        simp
        ring
      _ = 0 := CharP.cast_eq_zero R 3
  simp only [zero_mul, mul_zero, add_zero, zero_add, sub_zero, mul_one, two] at p q
  constructor
  · unfold E17
    convert p using 1
    ring
  · unfold E5 correction
    convert q using 1
    ring

/-- Rearrangement used by JLPeriodicEight.Matrix13 when the new pair solves
both rows. X and Y absorb the common multiplier without cancellation. -/
theorem requiredRows (r : R) (hd : 0 < d)
    (ha : Input d a a' u u' x) (hb : Input d b b' v v' y)
    (p : E17 r a' b' u' v' d = 0) (q : E5 r a' b' u' v' d = 0) :
    let X := (1-r^d)*x
    let Y := (1-r^d)*y
    E17 r a b u v d = ((d : R)+1)*X + d*Y ∧
    E5 r a b u v d + d*Y = d*X + Y := by
  have hp := (triangular r hd ha hb).1.change
  have hq := (triangular r hd ha hb).2.change
  rw [p, zero_sub, neg_eq_iff_eq_neg] at hp
  rw [q, zero_sub, neg_eq_iff_eq_neg] at hq
  dsimp only
  rw [hp, hq]
  constructor <;> ring

end ReductiveReciprocity.JLPeriodicTriangular
