import Init

/-!
Finite calculation for §8 of INNER-SPEH-PERIODIC-TESTS.md.
This module starts at the coefficient recurrence. It makes no claim about
Galois representations, or the derivation of the recurrence from them.
-/
namespace ReductiveReciprocity.JLPeriodicFive

/- Four digits in base 3 represent 1, z, z², z³ coordinates.
All arithmetic constructors produce canonical digits. -/
abbrev K := Nat
def pack (a b c d : Nat) : K :=
  a%3 + 3*(b%3) + 9*(c%3) + 27*(d%3)
def z : K := 3
def add (x y : K) : K :=
  pack (x+y) (x/3+y/3) (x/9+y/9) (x/27+y/27)
def neg (x : K) : K :=
  pack (2*x) (2*(x/3)) (2*(x/9)) (2*(x/27))
def sub (x y : K) := add x (neg y)

/-- Cyclic convolution using z⁵ = 1. Subtract the fourth coefficient
from the other four using 1 + z + z² + z³ + z⁴ = 0. -/
def mul (x y : K) : K :=
  let a := x%3
  let b := x/3%3
  let c := x/9%3
  let d := x/27%3
  let e := y%3
  let f := y/3%3
  let g := y/9%3
  let h := y/27%3
  let t := 2*(b*h+c*g+d*f)
  pack (a*e+c*h+d*g+t) (a*f+b*e+d*h+t) (a*g+b*f+c*e+t) (a*h+b*g+c*f+d*e+t)

abbrev Row := List K
def atD (f : Row) (i : Nat) := f[i]?.getD 0

structure Table where
  a : Row
  b : Row
  ia : Row
  ib : Row
  h : Row
  j : Row
  dm : Row
  dh : Row
  dl : Row
  dk : Row
  sn : Row
  sk : Row
  sl : Row
  powers : Row
  invDet : Row
  f : Row

def sum (f : Nat → K) : Nat → K
  | 0 => 0
  | n+1 => add (sum f n) (f n)

def conv (f g : Row) (d : Nat) : K :=
  sum (fun i => mul (atD f i) (atD g (d-i))) (d+1)

def dconv (f g : Row) (d : Nat) : K :=
  sum (fun i => mul (mul (i%3) (atD f i)) (atD g (d-i))) (d+1)

def shift (f : Row) : Nat → K
  | 0 => 0
  | i+1 => atD f i

/-- Every intermediate series is a witness checked by its defining
coefficient identities. The two inverse products must equal one. -/
def checkRow (r : K) (t : Table) (i : Nat) : Bool :=
  let a := atD t.a i
  let b := atD t.b i
  let v := shift t.ia i
  let w := shift t.ib i
  let p := atD t.powers i
  let u := if i == 0 then 1 else 0
  let delta := sub 1 p
  let sigma := add 1 p
  p == (if i == 0 then 1 else mul r (atD t.powers (i-1))) &&
  conv t.a t.ia i == u && conv t.b t.ib i == u &&
  atD t.h i == neg (dconv t.a t.ia i) && atD t.j i == neg (dconv t.b t.ib i) &&
  atD t.dm i == mul delta (sub a v) && atD t.dh i == mul delta (atD t.h i) &&
  atD t.dl i == mul delta (sub b w) && atD t.dk i == mul delta (add b w) &&
  atD t.sn i == mul sigma (add a v) && atD t.sk i == mul sigma (add b w) &&
  atD t.sl i == mul sigma (sub b w) &&
  atD t.f i == sub (conv t.dl t.dm i) (conv t.dk t.dh i)

def defect (t : Table) (i : Nat) : K × K :=
  let dj := mul (sub 1 (atD t.powers i)) (atD t.j i)
  (sub (add dj (conv t.sk t.dm i)) (conv t.sl t.dh i),
   add (add (mul (i%3) (atD t.dk i)) (conv t.f t.dk i))
     (add (atD t.dh i) (conv t.sn t.dl i)))

def det (t : Table) (i : Nat) : K :=
  let s := sub 1 (atD t.powers i)
  let u := mul s (neg ((i+1)%3))
  let v := mul s (neg (i%3))
  let w := mul s ((i+2)%3)
  sub (mul u w) (mul v v)

/-- On the first degree of disagreement, (13) is a matrix over the
prime field times the common multiplier s = 1-r^i. The right side below
is obtained by solving just the prime-field matrix against minus the
computed defect (A,B). Its three cases impose respectively
  (u,v) = (A,B), (B,A+B), (A-B,-A)
on the scaled differences from the certificate. -/
def rhs (i : Nat) (e : K × K) : K × K :=
  if i%3 == 0 then e else
  if i%3 == 1 then (e.2, add e.1 e.2) else (sub e.1 e.2, neg e.1)

def scaleAt (t : Table) (i : Nat) (x : K) := mul (sub 1 (atD t.powers i)) x

/-- The two offsets are arbitrary (canonical base-three encodings).
The hypothesis from the paper is the triangular dependence (13), so
at a first change only this affine equation has to be checked. -/
def step (t : Table) (i : Nat) (x y : Fin 81) : Prop :=
  (scaleAt t i x.val, scaleAt t i y.val) = rhs i (defect t i)

def lower (t : Table) (i : Nat) : Bool :=
  defect t i == (0,0) && rhs i (defect t i) == (0,0) &&
  mul (det t i) (atD t.invDet i) == 1 &&
  (List.range 81).all (fun x => x == 0 || scaleAt t i x != 0)

def terminal (t : Table) (i : Nat) : Bool :=
  rhs i (defect t i) != (0,0) &&
  (List.range 81).all (fun x => scaleAt t i x == 0)

def canonical (t : Table) (n : Nat) : Bool :=
  [t.a,t.b,t.ia,t.ib,t.h,t.j,t.dm,t.dh,t.dl,t.dk,t.sn,t.sk,t.sl,
   t.powers,t.invDet,t.f].all fun row =>
    row.length == n+1 && row.all (fun v => decide (v < 81))

def valid (r : K) (n : Nat) (t : Table) (out : K × K) : Bool :=
  canonical t n && atD t.a 0 == 1 && atD t.b 0 == 1 &&
  atD t.a 1 == 2 && atD t.b 1 == 0 &&
  (List.range (n+1)).all (checkRow r t) &&
  defect t 0 == (0,0) &&
  atD t.powers n == 1 && det t n == 0 &&
  defect t n == out && out != (0,0) &&
  (List.range n).all (fun i => i == 0 || lower t i) && terminal t n

set_option maxRecDepth 4096
set_option maxHeartbeats 1000000

/-- All lower steps force the displayed coefficients. No last pair
of coefficients can kill the defect, even allowing arbitrary offsets. -/
def Exclusion (t : Table) (n : Nat) : Prop :=
  (∀ i, 0 < i → i < n → ∀ x y, step t i x y → x = 0 ∧ y = 0) ∧
  (∀ x y, ¬ step t n x y)

private theorem splitAnd {a b : Bool} (h : (a && b) = true) :
    a = true ∧ b = true := by simpa using h

private theorem splitOr {a b : Bool} (h : (a || b) = true) :
    a = true ∨ b = true := by simpa using h

theorem sound {t : Table} {r n : Nat} {out : K × K}
    (ok : valid r n t out = true) : Exclusion t n := by
  unfold valid at ok
  obtain ⟨h, last⟩ := splitAnd ok
  have all := (splitAnd h).2
  constructor
  · intro i hi hi' x y hs
    have low := List.all_eq_true.mp all i (List.mem_range.mpr hi')
    have hlow : lower t i = true := (splitOr low).resolve_left (by
      simp [Nat.ne_of_gt hi])
    unfold lower at hlow
    obtain ⟨h1,h2⟩ := splitAnd hlow
    have heq := eq_of_beq ((splitAnd (splitAnd h1).1).2)
    unfold step at hs
    rw [heq] at hs
    have inj (w : Fin 81) (e : scaleAt t i w.val = 0) : w = 0 := by
      have hw := List.all_eq_true.mp h2 w.val (List.mem_range.mpr w.isLt)
      apply Fin.ext
      simpa [e] using hw
    exact ⟨inj x (congrArg Prod.fst hs), inj y (congrArg Prod.snd hs)⟩
  · intro x y hs
    unfold terminal at last
    obtain ⟨ne, allZero⟩ := splitAnd last
    have hz (w : Fin 81) : scaleAt t n w.val = 0 :=
      eq_of_beq (List.all_eq_true.mp allZero w.val (List.mem_range.mpr w.isLt))
    unfold step at hs
    rw [hz, hz] at hs
    simp [← hs] at ne

/-- Necessary first-discrepancy equations. At a degree whose lower
offsets vanish, the paper's triangular law gives precisely step. -/
def Compatible (t : Table) (n : Nat) (x y : Nat → Fin 81) : Prop :=
  ∀ i, 0 < i → i ≤ n →
    (∀ j, 0 < j → j < i → x j = 0 ∧ y j = 0) → step t i (x i) (y i)

theorem impossible {t : Table} {n : Nat} (hn : 0 < n) (h : Exclusion t n)
    (x y : Nat → Fin 81) : ¬ Compatible t n x y := by
  intro c
  have agree : ∀ i, 0 < i → i < n → x i = 0 ∧ y i = 0 := by
    intro i
    induction i using Nat.strongRecOn with
    | ind i ih =>
      intro hi lt
      exact h.1 i hi lt _ _ (c i hi (Nat.le_of_lt lt)
        (fun j hj ji => ih j ji hj (Nat.lt_trans ji lt)))
  exact h.2 _ _ (c n hn (Nat.le_refl n) agree)

def Certified (r n : Nat) : Prop :=
  ∃ t out, valid r n t out = true ∧ Exclusion t n ∧
    ∀ x y, ¬ Compatible t n x y

private theorem certify {t : Table} {r n : Nat} {out : K × K} (hn : 0 < n)
    (ok : valid r n t out = true) : Certified r n :=
  ⟨t, out, ok, sound ok, impossible hn (sound ok)⟩

/-- The order tests only need the proper maximal divisors. -/
def roots (n : Nat) : List K :=
  (List.range 81).filter fun r =>
    let r2 := mul r r
    let r5 := mul (mul r2 r2) r
    if n == 5 then r5 == 1 && r != 1
    else n == 10 && mul r5 r5 == 1 && r5 != 1 && r2 != 1

theorem roots_five : roots 5 = [3,9,27,80] := by decide +kernel
theorem roots_ten : roots 10 = [6,18,40,54] := by decide +kernel

def cert5_1 : Table := ⟨
  [1,2,0,2,1,0],
  [1,0,2,73,1,0],
  [1,1,1,2,2,2],
  [1,0,1,38,0,73],
  [0,1,1,1,1,1],
  [0,0,2,0,1,73],
  [0,7,11,55,79,0],
  [0,7,19,55,41,0],
  [0,5,11,76,46,0],
  [0,7,11,21,33,0],
  [2,0,10,0,0,1],
  [2,4,20,52,48,0],
  [2,8,20,80,18,0],
  [1,3,9,27,80,1],
  [0,56,8,78,20,0],
  [0,0,13,0,9,1]⟩

theorem check5_1 : valid 3 5 cert5_1 (63, 32) = true := by decide +kernel

def cert5_2 : Table := ⟨
  [1,2,0,2,1,0],
  [1,0,2,38,1,0],
  [1,1,1,2,2,2],
  [1,0,1,73,0,38],
  [0,1,1,1,1,1],
  [0,0,2,0,1,38],
  [0,19,79,7,29,0],
  [0,19,41,7,55,0],
  [0,11,79,47,44,0],
  [0,19,79,49,21,0],
  [2,0,78,0,0,1],
  [2,10,39,35,52,0],
  [2,20,39,27,40,0],
  [1,9,80,3,27,1],
  [0,8,20,28,39,0],
  [0,0,60,0,80,1]⟩

theorem check5_2 : valid 9 5 cert5_2 (77, 14) = true := by decide +kernel

def cert5_3 : Table := ⟨
  [1,2,0,2,1,0],
  [1,0,2,38,1,0],
  [1,1,1,2,2,2],
  [1,0,1,73,0,38],
  [0,1,1,1,1,1],
  [0,0,2,0,1,38],
  [0,55,5,41,11,0],
  [0,55,7,41,19,0],
  [0,29,5,65,75,0],
  [0,55,5,33,53,0],
  [2,0,4,0,0,1],
  [2,28,8,48,23,0],
  [2,56,8,9,6,0],
  [1,27,3,80,9,1],
  [0,39,56,10,8,0],
  [0,0,31,0,3,1]⟩

theorem check5_3 : valid 27 5 cert5_3 (43, 25) = true := by decide +kernel

def cert5_4 : Table := ⟨
  [1,2,0,2,1,0],
  [1,0,2,73,1,0],
  [1,1,1,2,2,2],
  [1,0,1,38,0,73],
  [0,1,1,1,1,1],
  [0,0,2,0,1,73],
  [0,41,29,19,5,0],
  [0,41,55,19,7,0],
  [0,79,29,42,64,0],
  [0,41,29,53,49,0],
  [2,0,28,0,0,1],
  [2,78,56,23,35,0],
  [2,39,56,3,54,0],
  [1,80,27,9,3,1],
  [0,20,39,4,56,0],
  [0,0,24,0,27,1]⟩

theorem check5_4 : valid 80 5 cert5_4 (45, 61) = true := by decide +kernel

def cert10_1 : Table := ⟨
  [1,2,0,2,36,0,73,37,74,38,0],
  [1,0,2,72,36,74,36,38,36,73,0],
  [1,1,1,2,72,37,38,36,73,37,38],
  [1,0,1,36,73,1,74,1,73,38,0],
  [0,1,1,1,74,36,1,37,38,1,0],
  [0,0,2,0,74,38,2,73,1,0,1],
  [0,4,11,28,65,72,49,20,70,30,0],
  [0,4,19,28,46,72,7,16,70,78,0],
  [0,8,11,52,0,2,51,3,70,0,0],
  [0,4,11,24,57,72,47,10,15,60,0],
  [2,0,10,0,60,0,8,42,56,0,74],
  [2,7,20,50,69,0,27,19,68,22,73],
  [2,5,20,21,0,0,31,42,12,0,38],
  [1,6,9,54,80,2,3,18,27,40,1],
  [0,68,8,48,20,2,28,58,39,23,0],
  [0,0,16,0,39,61,27,34,68,0,0]⟩

theorem check10_1 : valid 6 10 cert10_1 (14, 63) = true := by decide +kernel

def cert10_2 : Table := ⟨
  [1,2,0,2,74,0,38,72,36,73,0],
  [1,0,2,37,74,36,74,73,74,38,0],
  [1,1,1,2,37,72,73,74,38,72,73],
  [1,0,1,74,38,1,36,1,38,73,0],
  [0,1,1,1,36,74,1,72,73,1,0],
  [0,0,2,0,36,73,2,38,1,0,1],
  [0,10,79,4,76,37,53,39,66,12,0],
  [0,10,41,4,44,37,19,69,66,28,0],
  [0,20,79,35,0,2,34,9,66,0,0],
  [0,10,79,31,15,37,42,78,71,24,0],
  [2,0,78,0,24,0,20,65,8,0,36],
  [2,19,39,51,68,0,3,41,58,50,38],
  [2,11,39,49,0,0,13,65,62,0,73],
  [1,18,80,6,27,2,9,40,3,54,1],
  [0,58,20,52,39,2,4,16,56,48,0],
  [0,0,69,0,56,25,3,22,58,0,0]⟩

theorem check10_2 : valid 18 10 cert10_2 (61, 77) = true := by decide +kernel

def cert10_3 : Table := ⟨
  [1,2,0,2,74,0,38,72,36,73,0],
  [1,0,2,37,74,36,74,73,74,38,0],
  [1,1,1,2,37,72,73,74,38,72,73],
  [1,0,1,74,38,1,36,1,38,73,0],
  [0,1,1,1,36,74,1,72,73,1,0],
  [0,0,2,0,36,73,2,38,1,0,1],
  [0,28,5,78,42,37,21,8,17,26,0],
  [0,28,7,78,75,37,55,58,17,10,0],
  [0,56,5,48,0,2,50,27,17,0,0],
  [0,28,5,60,67,37,76,4,57,13,0],
  [2,0,4,0,13,0,56,47,39,0,36],
  [2,55,8,22,16,0,80,7,69,34,38],
  [2,29,8,33,0,0,24,47,30,0,73],
  [1,54,3,40,9,2,27,6,80,18,1],
  [0,69,56,23,8,2,78,68,20,35,0],
  [0,0,58,0,20,14,80,51,69,0,0]⟩

theorem check10_3 : valid 54 10 cert10_3 (32, 43) = true := by decide +kernel

def cert10_4 : Table := ⟨
  [1,2,0,2,36,0,73,37,74,38,0],
  [1,0,2,72,36,74,36,38,36,73,0],
  [1,1,1,2,72,37,38,36,73,37,38],
  [1,0,1,36,73,1,74,1,73,38,0],
  [0,1,1,1,74,36,1,37,38,1,0],
  [0,0,2,0,74,38,2,73,1,0,1],
  [0,78,29,10,47,72,33,56,59,62,0],
  [0,78,55,10,64,72,41,68,59,4,0],
  [0,39,29,23,0,2,22,80,59,0,0],
  [0,78,29,13,71,72,65,28,67,31,0],
  [2,0,28,0,31,0,39,76,20,0,74],
  [2,41,56,34,58,0,9,55,16,51,73],
  [2,79,56,53,0,0,60,76,26,0,38],
  [1,40,27,18,3,2,80,54,9,6,1],
  [0,16,39,35,56,2,10,69,8,52,0],
  [0,0,68,0,8,32,9,50,16,0,0]⟩

theorem check10_4 : valid 40 10 cert10_4 (25, 45) = true := by decide +kernel

theorem orderFive (r : K) (hr : r ∈ roots 5) : Certified r 5 := by
  simp [roots_five] at hr
  rcases hr with h | h | h | h <;> subst r
  · exact certify (by decide) check5_1
  · exact certify (by decide) check5_2
  · exact certify (by decide) check5_3
  · exact certify (by decide) check5_4

theorem orderTen (r : K) (hr : r ∈ roots 10) : Certified r 10 := by
  simp [roots_ten] at hr
  rcases hr with h | h | h | h <;> subst r
  · exact certify (by decide) check10_1
  · exact certify (by decide) check10_2
  · exact certify (by decide) check10_4
  · exact certify (by decide) check10_3

end ReductiveReciprocity.JLPeriodicFive
