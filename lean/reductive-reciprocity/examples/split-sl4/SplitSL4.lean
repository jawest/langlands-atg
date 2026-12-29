import Std

namespace ReductiveReciprocity.SplitSL4

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000

-- Low to high bits encode 12,13,14,23,24,34.
def bit (n i : Nat) := n.testBit i

def oddPf (n : Nat) : Bool :=
  Bool.xor (bit n 0 && bit n 5)
    (Bool.xor (bit n 1 && bit n 4) (bit n 2 && bit n 3))

def forms := (List.range 64).filter oddPf

theorem count : forms.Nodup ∧ forms.length = 28 := by decide +kernel

theorem mem (x : Nat) : x ∈ forms ↔ x < 64 ∧ oddPf x = true := by
  rw [forms, List.mem_filter, List.mem_range]

theorem cover :
    ∀ d ∈ List.range 64, ∃ x ∈ forms, (x ^^^ d) ∈ forms := by decide +kernel

theorem differences (d : Nat) :
    (∃ x ∈ forms, ∃ y ∈ forms, x ^^^ y = d) ↔ d < 64 := by
  constructor
  · rintro ⟨x, hx, y, hy, rfl⟩
    exact Nat.xor_lt_two_pow (n := 6) ((mem x).mp hx).1 ((mem y).mp hy).1
  · intro hd
    obtain ⟨x, hx, h⟩ := cover d (List.mem_range.mpr hd)
    exact ⟨x, hx, x ^^^ d, h, by rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]⟩

-- Four entries of the alternating matrix times the column v.
def tri (x y z : Bool) := Bool.xor x (Bool.xor y z)

def radical (n v : Nat) : Bool :=
  let a := bit n 0
  let b := bit n 1
  let c := bit n 2
  let d := bit n 3
  let e := bit n 4
  let f := bit n 5
  let p := bit v 0
  let q := bit v 1
  let r := bit v 2
  let s := bit v 3
  !(tri (a && q) (b && r) (c && s) ||
    tri (a && p) (d && r) (e && s) ||
    tri (b && p) (d && q) (f && s) ||
    tri (c && p) (e && q) (f && r))

theorem criterion : ∀ n ∈ List.range 64,
    (oddPf n = true ↔ ∀ v ∈ List.range 16, radical n v = true → v = 0) := by
  decide +kernel

private theorem pigeon {n m : Nat} (f : Nat → Nat)
    (bound : ∀ i, i < n → f i < m)
    (inj : ∀ i j, i < n → j < n → f i = f j → i = j) : n ≤ m := by
  induction n generalizing f m with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    have bn := bound n (Nat.lt_succ_self n)
    cases m with
    | zero => omega
    | succ m =>
      let g := fun i => if f i = m then f n else f i
      apply Nat.succ_le_succ
      apply ih g
      · intro i hi
        have bi := bound i (by omega)
        have hne : f i ≠ f n := fun e => (Nat.ne_of_lt hi) (inj i n (by omega) (by omega) e)
        unfold g
        split <;> omega
      · intro i j hi hj he
        have h1 : f i ≠ f n := fun e => (Nat.ne_of_lt hi) (inj i n (by omega) (by omega) e)
        have h2 : f j ≠ f n := fun e => (Nat.ne_of_lt hj) (inj j n (by omega) (by omega) e)
        apply inj i j (by omega) (by omega)
        unfold g at he
        split at he <;> split at he <;> omega

private theorem cancel {x y : Nat} (h : x ^^^ y = 0) : x = y := by
  have t := congrArg (fun z => x ^^^ z) h
  change x ^^^ (x ^^^ y) = x ^^^ 0 at t
  rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor, Nat.xor_zero] at t
  exact t.symm

theorem noFive (f : Nat → Nat)
    (bound : ∀ i, i < 64 → f i < 32)
    (add : ∀ i j, i < 64 → j < 64 → f (i ^^^ j) = f i ^^^ f j) :
    ¬ (∀ x ∈ forms, ∀ y ∈ forms, f x = f y → x = y) := by
  intro inj
  apply (by decide : ¬ (64 ≤ 32))
  apply pigeon f bound
  intro i j hi hj h
  obtain ⟨x, hx, y, hy, e⟩ := (differences (i ^^^ j)).mpr
    (Nat.xor_lt_two_pow (n := 6) hi hj)
  have z : f x ^^^ f y = 0 := by
    rw [← add x y ((mem x).mp hx).1 ((mem y).mp hy).1, e, add i j hi hj, h, Nat.xor_self]
  apply cancel
  rw [← e, inj x hx y hy (cancel z), Nat.xor_self]

def root (p q x : Nat) : Prop := x*x % p = q % p ∧ (2*x) % p ≠ 0

instance (p q x : Nat) : Decidable (root p q x) := by unfold root; infer_instance

theorem residues :
    root 13 17 2 ∧ root 13 53 1 ∧ root 13 433 2 ∧
    root 17 13 8 ∧ root 17 53 6 ∧ root 17 433 5 ∧
    root 53 13 15 ∧ root 53 17 21 ∧ root 53 433 3 ∧
    root 433 13 130 ∧ root 433 17 59 ∧ root 433 53 160 := by decide +kernel

theorem trial :
    ∀ p ∈ [13,17,53,433], p % 4 = 1 ∧ 1 < p ∧ p < 21*21 ∧
      ∀ d ∈ List.range 21, 2 ≤ d → p % d ≠ 0 ∨ d*d > p := by decide +kernel

-- Row and column order 00,01,10,11. Generators XI, ZI, IX, IZ.
abbrev M := Fin 4 → Fin 4 → Int

def eye : M := fun i j => if i = j then 1 else 0

def mul (a b : M) : M := fun i j =>
  a i 0 * b 0 j + a i 1 * b 1 j + a i 2 * b 2 j + a i 3 * b 3 j

def tr (a : M) := a 0 0 + a 1 1 + a 2 2 + a 3 3

def gen (k : Fin 4) : M := fun i j =>
  match k.val with
  | 0 => if i.val ^^^ j.val = 2 then 1 else 0
  | 1 => if bit i.val 1 then -eye i j else eye i j
  | 2 => if i.val ^^^ j.val = 1 then 1 else 0
  | _ => if bit i.val 0 then -eye i j else eye i j

theorem squares : ∀ k i j : Fin 4, mul (gen k) (gen k) i j = eye i j := by
  decide +kernel

theorem signs : ∀ k l i j : Fin 4,
    mul (gen k) (gen l) i j =
    (if k.val ^^^ l.val = 1 then -1 else 1) * mul (gen l) (gen k) i j := by
  decide +kernel

def pick (v : Nat) (k : Fin 4) := if bit v k.val then gen k else eye

def word (v : Nat) : M :=
  mul (mul (pick v 0) (pick v 1)) (mul (pick v 2) (pick v 3))

def factor (v w : Nat) : Int :=
  if Bool.xor (bit v 1 && bit w 0) (bit v 3 && bit w 2) then -1 else 1

theorem products : ∀ v ∈ List.range 16, ∀ w ∈ List.range 16, ∀ i j : Fin 4,
    mul (word v) (word w) i j = factor v w * word (v ^^^ w) i j := by
  decide +kernel

theorem wordSquares : ∀ v ∈ List.range 16, ∀ i j : Fin 4,
    mul (word v) (word v) i j = factor v v * eye i j := by decide +kernel

theorem traces : ∀ v ∈ List.range 16,
    tr (word v) = if v = 0 then 4 else 0 := by decide +kernel

theorem traceGram : ∀ v ∈ List.range 16, ∀ w ∈ List.range 16,
    tr (mul (word v) (word w)) = if v = w then 4 * factor v v else 0 := by
  decide +kernel

#print axioms count
#print axioms mem
#print axioms cover
#print axioms differences
#print axioms criterion
#print axioms pigeon
#print axioms cancel
#print axioms noFive
#print axioms residues
#print axioms trial
#print axioms squares
#print axioms signs
#print axioms products
#print axioms wordSquares
#print axioms traces
#print axioms traceGram

end ReductiveReciprocity.SplitSL4
