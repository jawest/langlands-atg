import ReductiveReciprocity.JLPeriodicRing
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.Algebra.Field.ZMod

/-!
The prime-to-three periodic exclusions over any characteristic-three field.
Both pairs are compared in an algebraic closure of the candidate field.
Only the certified pair is required to originate in the four-digit model.
The final degree is handled by vanishing of the common multiplier.
-/

namespace ReductiveReciprocity.JLPeriodicExtension
open JLPeriodicRing JLPeriodicTriangular JLPeriodicFive JLPeriodicEight

noncomputable section

local instance : Field R :=
  IsField.toField (show IsField R from ⟨⟨0,1,zero_ne_one⟩, mul_comm, fun {x} => hasInverse x⟩)

local instance : Finite R := Finite.of_injective encode (Function.LeftInverse.injective (g := fun k : Fin 81 => read k.val) decode)

variable {k L : Type*} [Field k] [Field L]

local instance : Fact (Nat.Prime 3) := ⟨by decide⟩
local instance base (k : Type*) [Field k] [CharP k 3] : Algebra (ZMod 3) k :=
  (ZMod.castHom (dvd_refl 3) k).toAlgebra

def embed (k : Type*) [Field k] [CharP k 3] : R →+* AlgebraicClosure k :=
  (IsAlgClosed.lift : R →ₐ[ZMod 3] AlgebraicClosure k).toRingHom

/-- A finite list covering every nth root in every overfield of R. -/
private theorem cover {n : ℕ} (hn : 0 < n) (e : R →+* L)
    (s : List ℕ) (hs : (s.map read).Nodup) (len : s.length = n)
    (powers : ∀ j ∈ s, read j ^ n = 1) {r : L} (hr : r ^ n = 1) :
    ∃ j ∈ s, e (read j) = r := by
  classical
  let a := (s.map read).toFinset.image e
  have sub : a ⊆ Polynomial.nthRootsFinset n (1:L) := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨j,hj,rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hy)
    rw [Polynomial.mem_nthRootsFinset hn, ← map_pow, powers j hj, map_one]
  have size : a.card = n := by
    unfold a
    rw [Finset.card_image_of_injective _ e.injective,
      List.toFinset_card_of_nodup hs, List.length_map, len]
  have eq := Finset.eq_of_subset_of_card_le sub (by
    rw [size]
    exact (Multiset.toFinset_card_le _).trans (Polynomial.card_nthRoots n _))
  have hx : r ∈ a := by rw [eq, Polynomial.mem_nthRootsFinset hn]; exact hr
  obtain ⟨y,hy,he⟩ := Finset.mem_image.mp hx
  obtain ⟨j,hj,rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hy)
  exact ⟨j,hj,he⟩

private theorem pick {n : ℕ} (hn : 0 < n) (e : R →+* L) {r : L} (hr : orderOf r = n)
    (s bad : List ℕ) (hs : ((s ++ bad).map read).Nodup) (len : (s ++ bad).length = n)
    (powers : ∀ j ∈ s ++ bad, read j ^ n = 1)
    (reject : ∀ j ∈ bad, ∃ d : Fin n, d.val ≠ 0 ∧ read j ^ d.val = 1) :
    ∃ j ∈ s, e (read j) = r := by
  obtain ⟨j,hj,h⟩ := cover hn e _ hs len powers (r := r) (hr ▸ pow_orderOf_eq_one r)
  rcases List.mem_append.mp hj with ok | no
  · exact ⟨j,ok,h⟩
  obtain ⟨d,hd,hpow⟩ := reject j no
  apply False.elim
  apply pow_ne_one_of_lt_orderOf hd (hr.symm ▸ d.isLt : d.val < orderOf r)
  rw [← h, ← map_pow, hpow, map_one]

set_option maxHeartbeats 2000000 in
private theorem getCert (e : R →+* L) {r : L} {n : ℕ} (hr : orderOf r = n)
    (hn : n = 4 ∨ n = 5 ∨ n = 8 ∨ n = 10) :
    ∃ j, e (read j) = r ∧ RawCertified j n := by
  rcases hn with rfl | rfl | rfl | rfl
  · have pick' : ∃ j ∈ roots48 4, e (read j) = r := by
      rw [roots_four]
      apply pick (by decide : 0 < 4) e hr _ [1,2]
      all_goals simp only [List.cons_append, List.nil_append, List.forall_mem_cons,
        List.not_mem_nil, false_implies, implies_true, and_true]
      all_goals decide +kernel
    obtain ⟨j,hj,h⟩ := pick'
    exact ⟨j,h,fourRaw j hj⟩
  · have pick' : ∃ j ∈ roots 5, e (read j) = r := by
      rw [roots_five]
      apply pick (by decide : 0 < 5) e hr _ [1]
      all_goals simp only [List.cons_append, List.nil_append, List.forall_mem_cons,
        List.not_mem_nil, false_implies, implies_true, and_true]
      all_goals decide +kernel
    obtain ⟨j,hj,h⟩ := pick'
    exact ⟨j,h,fiveRaw j hj⟩
  · have pick' : ∃ j ∈ roots48 8, e (read j) = r := by
      rw [roots_eight]
      apply pick (by decide : 0 < 8) e hr _ [1,2,38,73]
      all_goals simp only [List.cons_append, List.nil_append, List.forall_mem_cons,
        List.not_mem_nil, false_implies, implies_true, and_true]
      all_goals decide +kernel
    obtain ⟨j,hj,h⟩ := pick'
    exact ⟨j,h,eightRaw j hj⟩
  · have pick' : ∃ j ∈ roots 10, e (read j) = r := by
      rw [roots_ten]
      apply pick (by decide : 0 < 10) e hr _ [1,2,3,9,27,80]
      all_goals simp only [List.cons_append, List.nil_append, List.forall_mem_cons,
        List.not_mem_nil, false_implies, implies_true, and_true]
      all_goals decide +kernel
    obtain ⟨j,hj,h⟩ := pick'
    exact ⟨j,h,tenRaw j hj⟩

def push (e : k →+* L) (a : Series k) : Series L := fun j => e (a j)

private theorem convMap (e : k →+* L) (a b : Series k) :
    push e (JLPeriodicTriangular.conv a b) =
      JLPeriodicTriangular.conv (push e a) (push e b) := by
  funext i
  simp [push, JLPeriodicTriangular.conv, map_sum]

private theorem invMap (e : k →+* L) {a b : Series k} {n : ℕ} (h : Inverse n a b) :
    Inverse n (push e a) (push e b) := by
  intro j hj
  rw [← convMap, push, h j hj]
  split <;> simp

private theorem natural (e : k →+* L) (r : k) (a b u v : Series k) :
    push e (E17 r a b u v) = E17 (e r) (push e a) (push e b) (push e u) (push e v) ∧
    push e (E5 r a b u v) = E5 (e r) (push e a) (push e b) (push e u) (push e v) := by
  have add (f g : Series k) : push e (f+g) = push e f + push e g := by
    funext i; simp [push]
  have sub (f g : Series k) : push e (f-g) = push e f - push e g := by
    funext i; simp [push]
  have neg (f : Series k) : push e (-f) = -push e f := by
    funext i; simp [push]
  have sh (f : Series k) : push e (JLPeriodicTriangular.shift f) =
      JLPeriodicTriangular.shift (push e f) := by
    funext i; cases i <;> simp [push, JLPeriodicTriangular.shift]
  have Dm (f : Series k) : push e (D f) = D (push e f) := by
    funext i; simp [push,D]
  have dm (f : Series k) : push e (delta r f) = delta (e r) (push e f) := by
    funext i; simp [push,delta]
  have sm (f : Series k) : push e (sigma r f) = sigma (e r) (push e f) := by
    funext i; simp [push,sigma]
  simp only [E17,E5,correction,lo,hi,logTerm,add,sub,neg,sh,Dm,dm,sm,convMap,and_self]

structure Pair (k : Type*) where
  a : Series k
  b : Series k
  u : Series k
  v : Series k

def Good (w : Pair k) (n : ℕ) : Prop :=
  w.a 0 = 1 ∧ w.b 0 = 1 ∧ Inverse n w.a w.u ∧ Inverse n w.b w.v

def ZeroAt (w : Pair k) (r : k) (i : ℕ) : Prop :=
  E17 r w.a w.b w.u w.v i = 0 ∧ E5 r w.a w.b w.u w.v i = 0

def move (e : k →+* L) (w : Pair k) : Pair L :=
  ⟨push e w.a, push e w.b, push e w.u, push e w.v⟩

theorem moveGood (e : k →+* L) {w : Pair k} {n : ℕ} (h : Good w n) :
    Good (move e w) n :=
  ⟨by simp [move,push,h.1], by simp [move,push,h.2.1],
    invMap e h.2.2.1, invMap e h.2.2.2⟩

theorem moveZero (e : k →+* L) (w : Pair k) (r : k) (i : ℕ) :
    ZeroAt (move e w) (e r) i ↔ ZeroAt w r i := by
  obtain ⟨p,q⟩ := natural e r w.a w.b w.u w.v
  simp only [ZeroAt, move, ← p, ← q, push, map_eq_zero_iff e e.injective]

private theorem witness {j n : ℕ} (h : RawCertified j n) :
    ∃ w : Pair R, Good w n ∧ (∀ i, 0 < i → i < n → ZeroAt w (read j) i) ∧
      ¬ ZeroAt w (read j) n := by
  have no := bridge h
  obtain ⟨t,out,ok,_⟩ := h
  let w : Pair R := ⟨row t.a,row t.b,row t.ia,row t.ib⟩
  have f := ok
  simp only [valid, Bool.and_eq_true, beq_iff_eq] at f
  have g := f.1.1.1.1.1.1.1.1.1.1
  have inv (i : ℕ) (hi : i < n) :
      JLPeriodicTriangular.conv w.a w.u i = (if i = 0 then 1 else 0) ∧
      JLPeriodicTriangular.conv w.b w.v i = (if i = 0 then 1 else 0) := by
    have c := List.all_eq_true.mp f.1.1.1.1.1.1.1.2 i (List.mem_range.mpr (by omega))
    simp only [checkRow, Bool.and_eq_true, beq_iff_eq] at c
    have p := c.1.1.1.1.1.1.1.1.1.1
    simp only [w, ← read_conv, p.1.2, p.2]
    split <;> exact ⟨rfl,rfl⟩
  have hw : Good w n :=
    ⟨by simp [w,row,g.1.2], by simp [w,row,g.2],
      fun i hi => (inv i hi).1, fun i hi => (inv i hi).2⟩
  have low (i : ℕ) (hi : 0 < i) (lt : i < n) : ZeroAt w (read j) i := by
    have l := List.all_eq_true.mp f.1.2 i (List.mem_range.mpr lt)
    simp only [Bool.or_eq_true, beq_iff_eq, hi.ne', false_or, lower, Bool.and_eq_true] at l
    obtain ⟨p,q⟩ := interpret ok i lt.le
    simp only [ZeroAt, w, ← p, ← q, l.1.1.1, read_zero, and_self]
  refine ⟨w,hw,low,?_⟩
  intro last
  apply no w.a w.b w.u w.v hw.1 hw.2.1 hw.2.2.1 hw.2.2.2
  intro i hi le
  rcases le.eq_or_lt with rfl | lt
  · exact last
  · exact low i hi lt

variable [CharP k 3]

private theorem nonsingular (d : ℕ) (x y : k)
    (p : -((d:k)+1)*x - d*y = 0) (q : -(d*x) + ((d:k)-1)*y = 0) :
    x = 0 ∧ y = 0 := by
  have nz : (1 + (d:k)^2) ≠ 0 := by
    have nz' : (1 + (d:ZMod 3)^2) ≠ 0 := by
      rw [CharP.cast_eq_mod (ZMod 3) 3 d]
      have h : ∀ a : Fin 3, (1 + (a.val:ZMod 3)^2) ≠ 0 := by decide
      exact h ⟨d%3,by omega⟩
    have ne := (not_congr (map_eq_zero_iff (algebraMap (ZMod 3) k)
      (algebraMap (ZMod 3) k).injective)).mpr nz'
    simpa using ne
  have z : (3:k) = 0 := by simpa using CharP.cast_eq_zero k 3
  constructor
  · apply (mul_eq_zero.mp (show (1 + (d:k)^2)*x = 0 from ?_)).resolve_left nz
    calc
      _ = ((d:k)-1)*(-((d:k)+1)*x - d*y) + d*(-(d*x) + ((d:k)-1)*y) +
          (3:k)*(d:k)^2*x := by ring
      _ = 0 := by rw [p,q,z]; simp
  · apply (mul_eq_zero.mp (show (1 + (d:k)^2)*y = 0 from ?_)).resolve_left nz
    calc
      _ = d*(-((d:k)+1)*x - d*y) - ((d:k)+1)*(-(d*x) + ((d:k)-1)*y) +
          (3:k)*(d:k)^2*y := by ring
      _ = 0 := by rw [p,q,z]; simp

/-- The lower coefficients are forced even over a larger field. At the first
resonance the last defect is independent of the candidate's last pair. -/
theorem obstruction {w w' : Pair k} {n : ℕ} {r : k} (hr : orderOf r = n)
    (hn : 0 < n) (hw : Good w n) (hw' : Good w' n)
    (low : ∀ i, 0 < i → i < n → ZeroAt w r i) (last : ¬ ZeroAt w r n)
    (sol : ∀ i, 0 < i → i ≤ n → ZeroAt w' r i) : False := by
  let step (i : ℕ) (hi : 0 < i) (le : i ≤ n)
      (prev : ∀ j < i, w.a j = w'.a j ∧ w.b j = w'.b j) := by
    have a : Input i w.a w'.a w.u w'.u (w'.a i - w.a i) :=
      ⟨⟨hw.1, fun j hj => (prev j hj).1,rfl⟩,
        fun j hj => hw.2.2.1 j (hj.trans_le le),fun j hj => hw'.2.2.1 j (hj.trans_le le)⟩
    have b : Input i w.b w'.b w.v w'.v (w'.b i - w.b i) :=
      ⟨⟨hw.2.1, fun j hj => (prev j hj).2,rfl⟩,
        fun j hj => hw.2.2.2 j (hj.trans_le le),fun j hj => hw'.2.2.2 j (hj.trans_le le)⟩
    exact And.intro (triangular r hi a b).1.change (triangular r hi a b).2.change
  have agree : ∀ i < n, w.a i = w'.a i ∧ w.b i = w'.b i := by
    intro i
    induction i using Nat.strong_induction_on with
    | h i ih =>
      intro lt
      by_cases hz : i = 0
      · exact hz.symm ▸ And.intro (hw.1.trans hw'.1.symm) (hw.2.1.trans hw'.2.1.symm)
      have hi : 0 < i := Nat.pos_of_ne_zero hz
      obtain ⟨p,q⟩ := step i hi lt.le (fun j hj => ih j hj (hj.trans lt))
      obtain ⟨p₀,q₀⟩ := low i hi lt
      obtain ⟨p₁,q₁⟩ := sol i hi lt.le
      rw [p₁,p₀,sub_zero] at p
      rw [q₁,q₀,sub_zero] at q
      have u : 1-r^i ≠ 0 := sub_ne_zero.mpr
        (pow_ne_one_of_lt_orderOf hz (lt.trans_eq hr.symm)).symm
      obtain ⟨x,y⟩ := nonsingular i (w'.a i-w.a i) (w'.b i-w.b i)
        ((mul_eq_zero.mp p.symm).resolve_left u) ((mul_eq_zero.mp q.symm).resolve_left u)
      exact ⟨(sub_eq_zero.mp x).symm,(sub_eq_zero.mp y).symm⟩
  obtain ⟨p,q⟩ := step n hn le_rfl agree
  have one : r ^ n = 1 := hr ▸ pow_orderOf_eq_one r
  simp only [one, sub_self, zero_mul, sub_eq_zero] at p q
  exact last ⟨p.symm.trans (sol n hn le_rfl).1,q.symm.trans (sol n hn le_rfl).2⟩

/-- The candidate series range over the entire field, with no finiteness,
embedding, or descent assumption on their coefficients. -/
theorem noSolution {r : k} {n : ℕ} (hr : orderOf r = n)
    (hn : n = 4 ∨ n = 5 ∨ n = 8 ∨ n = 10)
    (a b u v : Series k) (ha : a 0 = 1) (hb : b 0 = 1)
    (hu : Inverse n a u) (hv : Inverse n b v)
    (sol : ∀ i, 0 < i → i ≤ n → E17 r a b u v i = 0 ∧ E5 r a b u v i = 0) :
    False := by
  let f := algebraMap k (AlgebraicClosure k)
  let e := embed k
  have ord : orderOf (f r) = n := (orderOf_injective f.toMonoidHom f.injective r).trans hr
  obtain ⟨j,hj,cert⟩ := getCert e ord hn
  obtain ⟨w,hw,low,last⟩ := witness cert
  let w' : Pair k := ⟨a,b,u,v⟩
  have hw' : Good w' n := ⟨ha,hb,hu,hv⟩
  apply obstruction ord (by omega) (moveGood e hw) (moveGood f hw')
  · intro i hi lt
    rw [← hj, moveZero]
    exact low i hi lt
  · rw [← hj, moveZero]
    exact last
  · intro i hi le
    rw [moveZero]
    exact sol i hi le

end
end ReductiveReciprocity.JLPeriodicExtension
