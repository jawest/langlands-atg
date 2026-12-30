import Std

/-!
# Two rectangular unitary examples

Finite calculations only. A string consists of a length and twice the real
exponent of its centre. It contributes one monodromy block. The common
Weil character is suppressed. Representation-theoretic identifications
and the entries in the comparison tables are external inputs.
-/

namespace ReductiveReciprocity.UnitaryLengths

abbrev StringData := Nat × Int
abbrev Blocks := List StringData

/-- Twice the Weil exponents of a single Deligne string. -/
def line (d : StringData) : List Int :=
  (List.range d.1).map (fun (i : Nat) => d.2 + (d.1 : Int) - 1 - 2 * (i : Int))

def weights (s : Blocks) : List Int := s.flatMap line

def lengths (s : Blocks) : List Nat := s.map Prod.fst

/-- Ranks of N⁰, N¹, ..., N^dim. -/
def profile (s : Blocks) : List Nat :=
  (List.range ((lengths s).sum + 1)).map fun k =>
    ((lengths s).map fun n => n - k).sum

/-- Evaluate S_a on the Deligne factor and S_b on the Arthur factor. -/
def evaluation (a b : Nat) : Blocks :=
  (line (b, 0)).map fun t => (a, t)

private def ins (x : Int) : List Int → List Int
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins x ys

def ordered : List Int → List Int
  | [] => []
  | x :: xs => ins x (ordered xs)

private theorem ins_perm (x : Int) (xs : List Int) :
    (ins x xs).Perm (x :: xs) := by
  induction xs with
  | nil => exact List.Perm.refl _
  | cons y ys ih =>
    rw [ins]
    split
    · exact List.Perm.refl _
    · exact (List.Perm.cons y ih).trans (List.Perm.swap x y ys)

theorem ordered_perm (xs : List Int) : (ordered xs).Perm xs := by
  induction xs with
  | nil => exact List.Perm.nil
  | cons x xs ih =>
    exact (ins_perm x (ordered xs)).trans (.cons x ih)

theorem same_weights {s t : Blocks} (h : ordered (weights s) = ordered (weights t)) :
    (weights s).Perm (weights t) :=
  (ordered_perm (weights s)).symm.trans (h.symm ▸ ordered_perm (weights t))

/-- The proposed ordinary parameters, in the order of the supplied strings. -/
def ordinary3 : Blocks := [(4,0), (2,0)]
def ordinary4 : Blocks := [(2,3), (3,0), (1,0), (2,-3)]

theorem partitions :
    (lengths (evaluation 2 3)).Perm [2,2,2] ∧ (lengths ordinary3).Perm [4,2] ∧
    (lengths (evaluation 2 4)).Perm [2,2,2,2] ∧ (lengths ordinary4).Perm [3,2,2,1] :=
  ⟨.refl _, .refl _, .refl _,
    (List.Perm.swap 3 2 [1,2]).trans (.cons 3 (.cons 2 (.swap 2 1 [])))⟩

theorem powers3 :
    evaluation 2 3 = [(2,2), (2,0), (2,-2)] ∧
    lengths (evaluation 2 3) = [2,2,2] ∧ lengths ordinary3 = [4,2] ∧
    profile (evaluation 2 3) = [6,3,0,0,0,0,0] ∧
    profile ordinary3 = [6,4,2,1,0,0,0] ∧
    profile (evaluation 2 3) ≠ profile ordinary3 := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, by decide⟩

theorem powers4 :
    evaluation 2 4 = [(2,3), (2,1), (2,-1), (2,-3)] ∧
    lengths (evaluation 2 4) = [2,2,2,2] ∧ lengths ordinary4 = [2,3,1,2] ∧
    profile (evaluation 2 4) = [8,4,0,0,0,0,0,0,0] ∧
    profile ordinary4 = [8,4,1,0,0,0,0,0,0] ∧
    profile (evaluation 2 4) ≠ profile ordinary4 := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, by decide⟩

theorem exponents3 :
    ordered (weights (evaluation 2 3)) = [-3,-1,-1,1,1,3] ∧
    ordered (weights ordinary3) = [-3,-1,-1,1,1,3] ∧
    (weights (evaluation 2 3)).Perm (weights ordinary3) :=
  ⟨rfl, rfl, same_weights rfl⟩

theorem exponents4 :
    ordered (weights (evaluation 2 4)) = [-4,-2,-2,0,0,2,2,4] ∧
    ordered (weights ordinary4) = [-4,-2,-2,0,0,2,2,4] ∧
    (weights (evaluation 2 4)).Perm (weights ordinary4) :=
  ⟨rfl, rfl, same_weights rfl⟩

abbrev Row := List Int
abbrev Table := List Row

def coeff3 : Row := [1,-1,-1,1]
def coeff4 : Row := [1,-1,-1,1,1,-1]

def rows3 : Table :=
  [[1,1,1,1],
   [0,1,0,1],
   [0,0,1,1],
   [0,0,0,1]]

/-- The two entries in the fourth column have common trace t. -/
def rows4 (t : Int) : Table :=
  [[1,1,1,t,1,1],
   [0,1,0,t,1,1],
   [0,0,1,1,1,1],
   [0,0,0,1,0,1],
   [0,0,0,0,1,1],
   [0,0,0,0,0,1]]

def square (c : Row) (m : Table) : Prop :=
  m.length = c.length ∧ m.map List.length = List.replicate c.length c.length

/-- Left product c M. All assertions below check the dimensions as well. -/
def product (c : Row) (m : Table) : Row :=
  (c.zip m).foldl (fun acc cr =>
    List.zipWith (fun x y => x + cr.1 * y) acc cr.2) (List.replicate c.length 0)

theorem fixed3 (m : Table) (h : m = rows3) :
    square coeff3 m ∧ product coeff3 m = [1,0,0,0] := by
  subst m
  exact ⟨⟨rfl, rfl⟩, rfl⟩

theorem fixed4 (m : Table) (h : m = rows4 2) :
    square coeff4 m ∧ product coeff4 m = [1,0,0,0,0,0] := by
  subst m
  exact ⟨⟨rfl, rfl⟩, rfl⟩

/- Integer cancellation by constructors keeps the certificate axiom-free. -/
private theorem pair (t : Int) : 0 + 1 * t + (-1) * t = 0 := by
  have za : 0 + t = t := by
    cases t with
    | ofNat n => exact congrArg Int.ofNat (Nat.zero_add n)
    | negSucc n => rfl
  have nm : -1 * t = -t := by
    cases t with
    | ofNat n => exact congrArg Int.negOfNat (Nat.one_mul n)
    | negSucc n => exact congrArg Int.ofNat (Nat.one_mul (n+1))
  rw [Int.one_mul, za, nm]
  cases t with
  | ofNat n => cases n with
    | zero => rfl
    | succ n => exact Int.subNatNat_self (n+1)
  | negSucc n => exact Int.subNatNat_self (n+1)

theorem sharedTrace (t : Int) (m : Table) (h : m = rows4 t) :
    square coeff4 m ∧ product coeff4 m = [1,0,0,0,0,0] := by
  subst m
  refine ⟨⟨rfl, rfl⟩, ?_⟩
  change [1,0,0, 0 + 1*t + (-1)*t + (-1)*1 + 1*1 + 1*0 + (-1)*0,0,0] =
    [1,0,0,0,0,0]
  rw [pair t]
  rfl

end ReductiveReciprocity.UnitaryLengths

open ReductiveReciprocity.UnitaryLengths
#print axioms partitions
#print axioms powers3
#print axioms powers4
#print axioms exponents3
#print axioms exponents4
#print axioms fixed3
#print axioms fixed4
#print axioms sharedTrace
