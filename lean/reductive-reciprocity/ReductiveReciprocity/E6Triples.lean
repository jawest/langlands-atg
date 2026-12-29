import Mathlib.Data.List.Count
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Algebra.Group.Prod
import Mathlib.Data.List.Perm.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.FinCases

/-! Exact slot counts on two rank-six lists. The input for E₆ is the
Weyl orbit of the first fundamental weight, in Dynkin labels. -/
namespace ReductiveReciprocity.E6Triples

section Counting
variable {A : Type*} [AddCommGroup A] [DecidableEq A]

/-- Count later slots z satisfying x+y+z=0. -/
def hits (x y : A) (zs : List A) : ℕ := zs.count (-(x+y))

/-- Fix the first slot x and choose y,z in order from the tail. -/
def pairs (x : A) : List A → ℕ
  | [] => 0
  | y :: ys => hits x y ys + pairs x ys

/-- Choose three strictly increasing slots, once each. Equal values are allowed. -/
def triples : List A → ℕ
  | [] => 0
  | x :: xs => pairs x xs + triples xs

theorem pairs_perm (x : A) {l m : List A} (p : l.Perm m) : pairs x l = pairs x m := by
  induction p with
  | nil => rfl
  | cons a p ih => simp only [pairs, hits, p.count_eq, ih]
  | swap a b l =>
    have e : a = -(x+b) ↔ b = -(x+a) := by
      rw [eq_neg_iff_add_eq_zero, eq_neg_iff_add_eq_zero]
      simp only [add_comm, add_left_comm, add_assoc]
    simp only [pairs, hits, List.count_cons, beq_iff_eq, e]
    omega
  | trans _ _ h k => exact h.trans k

theorem triples_perm {l m : List A} (p : l.Perm m) : triples l = triples m := by
  induction p with
  | nil => rfl
  | cons a p ih => simp only [triples, pairs_perm a p, ih]
  | swap a b l =>
    simp only [triples, pairs, hits, add_comm b a]
    omega
  | trans _ _ h k => exact h.trans k

variable {B : Type*} [AddCommGroup B] [DecidableEq B]
variable (f : A →+ B) (hf : Function.Injective f)
include hf

theorem pairs_map (x : A) (l : List A) : pairs (f x) (l.map f) = pairs x l := by
  induction l with
  | nil => rfl
  | cons y l ih =>
    simp only [List.map_cons, pairs, hits, ih, ← map_add, ← map_neg,
      List.count_map_of_injective l f hf]

theorem triples_map (l : List A) : triples (l.map f) = triples l := by
  induction l with
  | nil => rfl
  | cons x l ih => simp only [List.map_cons, triples, pairs_map f hf, ih]
end Counting

abbrev Weight := ℤ × ℤ × ℤ × ℤ × ℤ × ℤ
abbrev Node := Fin 6

def highest : Weight := (1,0,0,0,0,0)

/-- Bourbaki numbering 1--3--4--5--6 with 2 attached to 4.
Node indices in the program start at zero. -/
def reflect (i : Node) (w : Weight) : Weight :=
  let (a,b,c,d,e,f) := w
  match i.val with
  | 0 => (-a,b,c+a,d,e,f)
  | 1 => (a,-b,c,d+b,e,f)
  | 2 => (a+c,b,-c,d+c,e,f)
  | 3 => (a,b+d,c+d,-d,e+d,f)
  | 4 => (a,b,c,d+e,-e,f+e)
  | _ => (a,b,c,d,e+f,-f)

def walk : List Node → Weight
  | [] => highest
  | i :: rest => reflect i (walk rest)

/-- Breadth-first certificate. The last reflection is written first. -/
def paths : List (List Node) :=
  [[],
   [0],
   [2,0],
   [3,2,0],
   [1,3,2,0],
   [4,3,2,0],
   [4,1,3,2,0],
   [5,4,3,2,0],
   [3,4,1,3,2,0],
   [5,4,1,3,2,0],
   [2,3,4,1,3,2,0],
   [5,3,4,1,3,2,0],
   [0,2,3,4,1,3,2,0],
   [5,2,3,4,1,3,2,0],
   [4,5,3,4,1,3,2,0],
   [5,0,2,3,4,1,3,2,0],
   [4,5,2,3,4,1,3,2,0],
   [4,5,0,2,3,4,1,3,2,0],
   [3,4,5,2,3,4,1,3,2,0],
   [3,4,5,0,2,3,4,1,3,2,0],
   [1,3,4,5,2,3,4,1,3,2,0],
   [1,3,4,5,0,2,3,4,1,3,2,0],
   [2,3,4,5,0,2,3,4,1,3,2,0],
   [2,1,3,4,5,0,2,3,4,1,3,2,0],
   [3,2,1,3,4,5,0,2,3,4,1,3,2,0],
   [4,3,2,1,3,4,5,0,2,3,4,1,3,2,0],
   [5,4,3,2,1,3,4,5,0,2,3,4,1,3,2,0]]

def e6 : List Weight :=
  [(1,0,0,0,0,0),
   (-1,0,1,0,0,0),
   (0,0,-1,1,0,0),
   (0,1,0,-1,1,0),
   (0,-1,0,0,1,0),
   (0,1,0,0,-1,1),
   (0,-1,0,1,-1,1),
   (0,1,0,0,0,-1),
   (0,0,1,-1,0,1),
   (0,-1,0,1,0,-1),
   (1,0,-1,0,0,1),
   (0,0,1,-1,1,-1),
   (-1,0,0,0,0,1),
   (1,0,-1,0,1,-1),
   (0,0,1,0,-1,0),
   (-1,0,0,0,1,-1),
   (1,0,-1,1,-1,0),
   (-1,0,0,1,-1,0),
   (1,1,0,-1,0,0),
   (-1,1,1,-1,0,0),
   (1,-1,0,0,0,0),
   (-1,-1,1,0,0,0),
   (0,1,-1,0,0,0),
   (0,-1,-1,1,0,0),
   (0,0,0,-1,1,0),
   (0,0,0,0,-1,1),
   (0,0,0,0,0,-1)]

def standard : List (ℤ × ℤ) := [(1,0),(-1,1),(0,-1)]

def tensor : List Weight :=
  standard.flatMap fun a => standard.flatMap fun b => standard.map fun c =>
    (a.1,a.2,b.1,b.2,c.1,c.2)

set_option maxRecDepth 8192
set_option maxHeartbeats 2000000

theorem generated : paths.map walk = e6 := by decide

theorem closed (i : Node) : (e6.map (reflect i)).Perm e6 := by
  fin_cases i <;> decide

theorem orbit (v : Weight) : v ∈ e6 ↔ ∃ p, walk p = v := by
  constructor
  · rw [← generated]
    intro h
    obtain ⟨p, _, hp⟩ := List.mem_map.mp h
    exact ⟨p, hp⟩
  · rintro ⟨p, rfl⟩
    induction p with
    | nil => decide
    | cons i p ih => exact (closed i).mem_iff.mp (List.mem_map_of_mem ih)

theorem e6_slots : e6.length = 27 ∧ e6.Nodup := by decide
theorem tensor_slots : tensor.length = 27 ∧ tensor.Nodup := by decide

theorem e6_count : triples e6 = 45 := by decide
theorem tensor_count : triples tensor = 36 := by decide

/-- Even after injective transport into a common lattice, the two lists differ. -/
theorem distinct {B : Type*} [AddCommGroup B] [DecidableEq B]
    (f g : Weight →+ B) (hf : Function.Injective f) (hg : Function.Injective g) :
    ¬ (e6.map f).Perm (tensor.map g) := by
  intro p
  have h := triples_perm p
  rw [triples_map f hf, triples_map g hg, e6_count, tensor_count] at h
  contradiction

end ReductiveReciprocity.E6Triples
