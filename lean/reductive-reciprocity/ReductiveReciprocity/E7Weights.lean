import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.List.Perm.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-! The 56 weights in Green's coordinates and two obstructions to matching them. -/
namespace ReductiveReciprocity.E7Weights

abbrev W := Fin 8 → ℤ
def normSq (x : W) : ℤ := ∑ i, x i ^ 2

/-- A sphere has no nonconstant three-term arithmetic progression. -/
theorem sphere (x y z : W) (hx : normSq x = 24) (hy : normSq y = 24)
    (hz : normSq z = 24) (h : x + y = z + z) : x = y := by
  have key : (∑ i, (x i - y i)^2) = 2 * normSq x + 2 * normSq y - 4 * normSq z := by
    unfold normSq
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    have e : x i + y i = z i + z i := congrFun h i
    linear_combination -(x i + y i + 2 * z i) * e
  rw [hx, hy, hz] at key
  have k : (∑ i, (x i - y i)^2) = 0 := key.trans (by decide)
  funext i
  have t := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg (x j - y j))).mp k i
    (Finset.mem_univ _)
  exact sub_eq_zero.mp (sq_eq_zero_iff.mp t)

def indices := List.finRange 8

def positive : List W :=
  indices.flatMap fun i => (indices.filter (i < ·)).map fun j k =>
    if k = i ∨ k = j then 3 else -1

def e7 : List W := positive ++ positive.map Neg.neg

def cube : List W :=
  indices.flatMap fun i => (indices.filter (i < ·)).flatMap fun j =>
    (indices.filter (j < ·)).map fun k l => if l = i ∨ l = j ∨ l = k then 5 else -3

def dual : List W := cube.map Neg.neg

set_option maxRecDepth 8192
set_option maxHeartbeats 3000000

theorem slots : e7.length = 56 ∧ cube.length = 56 ∧ dual.length = 56 := by decide
theorem radii : ∀ x ∈ e7, normSq x = 24 := by decide
theorem e7_simple : e7.Nodup := by decide
theorem cube_simple : cube.Nodup := by decide

theorem centered : ∀ x ∈ e7, ∑ i, x i = 0 := by decide

def pair (i j : Fin 8) : W := fun k => if k = i ∨ k = j then 3 else -1

/-- Witnesses for four times each standard basis difference in the hyperplane. -/
theorem basis_differences (i : Fin 7) :
    ∃ u ∈ e7, ∃ v ∈ e7, u - v =
      (fun j => if j = i.castSucc then (4 : ℤ) else if j = 7 then -4 else 0) := by
  let k : Fin 8 := if i = 0 then 1 else 0
  refine ⟨pair i.castSucc k, ?_, pair 7 k, ?_, ?_⟩ <;>
    unfold k <;> fin_cases i <;> decide

theorem opposite {x : W} (hx : x ∈ e7) : -x ∈ e7 := by
  simp only [e7, List.mem_append, List.mem_map] at *
  rcases hx with h | ⟨y, hy, rfl⟩
  · exact Or.inr ⟨x, h, rfl⟩
  · exact Or.inl (by simpa using hy)

theorem missing : ∃ x ∈ cube, -x ∉ cube := by
  exact ⟨fun i => if i.val < 3 then 5 else -3, by decide, by decide⟩

/- A factor with a three-term progression obstructs a match even after
injective changes of coordinates into an arbitrary common group. -/
variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]

theorem exclude_midpoint (f : W →+ B) (g : A →+ B)
    (hf : Function.Injective f) (hg : Function.Injective g)
    (l : List A) {x y z : A} (hx : x ∈ l) (hy : y ∈ l) (hz : z ∈ l)
    (hne : x ≠ y) (he : x + y = z + z) : ¬ (e7.map f).Perm (l.map g) := by
  intro p
  have hit (u : A) (hu : u ∈ l) : ∃ v ∈ e7, f v = g u :=
    List.mem_map.mp (p.mem_iff.mpr (List.mem_map_of_mem hu))
  obtain ⟨a, ha, ea⟩ := hit x hx
  obtain ⟨b, hb, eb⟩ := hit y hy
  obtain ⟨c, hc, ec⟩ := hit z hz
  have h : a + b = c + c := by
    apply hf
    rw [map_add, map_add, ea, eb, ec, ← map_add, ← map_add, he]
  have ab := sphere a b c (radii a ha) (radii b hb) (radii c hc) h
  exact hne (hg (ea.symm.trans ((congrArg f ab).trans eb)))

theorem exclude_unpaired (f : W →+ B) (g : A →+ B) (hg : Function.Injective g)
    (l : List A) (h : ∃ x ∈ l, -x ∉ l) : ¬ (e7.map f).Perm (l.map g) := by
  intro p
  obtain ⟨x, hx, hn⟩ := h
  obtain ⟨a, ha, ea⟩ := List.mem_map.mp (p.mem_iff.mpr (List.mem_map_of_mem hx))
  have hm : g (-x) ∈ e7.map f := List.mem_map.mpr
    ⟨-a, opposite ha, by rw [map_neg, ea, map_neg]⟩
  obtain ⟨y, hy, ey⟩ := List.mem_map.mp (p.mem_iff.mp hm)
  exact hn (hg ey ▸ hy)

theorem exclude_cubes (f g : W →+ B) (hg : Function.Injective g) :
    ¬ (e7.map f).Perm (cube.map g) ∧ ¬ (e7.map f).Perm (dual.map g) := by
  refine ⟨exclude_unpaired f g hg cube missing, exclude_unpaired f g hg dual ?_⟩
  obtain ⟨x, hx, hn⟩ := missing
  refine ⟨-x, List.mem_map_of_mem hx, ?_⟩
  intro h
  obtain ⟨y, hy, he⟩ := List.mem_map.mp h
  exact hn (neg_injective he ▸ hy)

variable {C : Type*} [AddCommGroup C]

def tensor (s : List C) (t : List A) := s.flatMap fun i => t.map fun a => (i,a)

theorem exclude_tensor (f : W →+ B) (g : C × A →+ B)
    (hf : Function.Injective f) (hg : Function.Injective g)
    (s : List C) (t : List A) {a : A} (ha : a ∈ t)
    {x y z : C} (hx : x ∈ s) (hy : y ∈ s) (hz : z ∈ s)
    (hne : x ≠ y) (he : x + y = z + z) :
    ¬ (e7.map f).Perm ((tensor s t).map g) := by
  have hit (i : C) (hi : i ∈ s) : (i,a) ∈ tensor s t :=
    List.mem_flatMap.mpr ⟨i, hi, List.mem_map_of_mem ha⟩
  exact exclude_midpoint f g hf hg _ (hit _ hx) (hit _ hy) (hit _ hz)
    (fun h => hne (congrArg Prod.fst h)) (Prod.ext he rfl)

def sym7 : List ℤ := [7,5,3,1,-1,-3,-5,-7]

theorem exclude_sym7 (f : W →+ B) (g : ℤ × A →+ B)
    (hf : Function.Injective f) (hg : Function.Injective g)
    (t : List A) {a : A} (ha : a ∈ t) :
    ¬ (e7.map f).Perm ((tensor sym7 t).map g) :=
  exclude_tensor f g hf hg sym7 t ha (x := 7) (y := 3) (z := 5)
    (by decide) (by decide) (by decide) (by decide) (by decide)

def sym2 : List C → List C
  | [] => []
  | x :: xs => ((x :: xs).map (x + ·)) ++ sym2 xs

theorem exclude_sym2 (f : W →+ B) (g : C × A →+ B)
    (hf : Function.Injective f) (hg : Function.Injective g)
    (x y : C) (xs : List C) (hne : x+x ≠ y+y) (t : List A) {a : A} (ha : a ∈ t) :
    ¬ (e7.map f).Perm ((tensor (sym2 (x :: y :: xs)) t).map g) := by
  apply exclude_tensor f g hf hg _ t ha (x := x+x) (y := y+y) (z := x+y)
  · simp [sym2]
  · simp [sym2]
  · simp [sym2]
  · exact hne
  · simp only [add_comm, add_assoc, add_left_comm]

/-- The B₃ defining representation has weights 0 and the signed unit vectors. -/
abbrev U := ℤ × ℤ × ℤ
def vector7 : List U :=
  [(0,0,0), (1,0,0), (-1,0,0), (0,1,0), (0,-1,0), (0,0,1), (0,0,-1)]

theorem exclude_vector7 (f : W →+ B) (g : U × A →+ B)
    (hf : Function.Injective f) (hg : Function.Injective g)
    (t : List A) {a : A} (ha : a ∈ t) :
    ¬ (e7.map f).Perm ((tensor vector7 t).map g) := by
  exact exclude_tensor f g hf hg vector7 t ha (x := (1,0,0)) (y := (-1,0,0)) (z := (0,0,0))
    (by decide) (by decide) (by decide) (by decide) (by decide)

end ReductiveReciprocity.E7Weights
