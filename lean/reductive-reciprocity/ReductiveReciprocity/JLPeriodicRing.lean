import ReductiveReciprocity.JLPeriodicEight
import ReductiveReciprocity.JLPeriodicTriangular
import Mathlib.Data.ZMod.Basic

namespace ReductiveReciprocity.JLPeriodicRing
open JLPeriodicFive JLPeriodicEight JLPeriodicTriangular

abbrev F := ZMod 3

/-- Coordinates on the power basis 1, Z, Z², Z³. -/
@[ext] structure R where
  a : F
  b : F
  c : F
  d : F
  deriving DecidableEq

instance : Zero R := ⟨⟨0,0,0,0⟩⟩
instance : One R := ⟨⟨1,0,0,0⟩⟩
instance : Add R := ⟨fun x y => ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d⟩⟩
instance : Neg R := ⟨fun x => ⟨-x.a,-x.b,-x.c,-x.d⟩⟩
instance : Mul R := ⟨fun x y =>
  let t := x.b*y.d + x.c*y.c + x.d*y.b
  ⟨x.a*y.a+x.c*y.d+x.d*y.c-t,
   x.a*y.b+x.b*y.a+x.d*y.d-t,
   x.a*y.c+x.b*y.b+x.c*y.a-t,
   x.a*y.d+x.b*y.c+x.c*y.b+x.d*y.a-t⟩⟩

private theorem addR (x y : R) : x+y = ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d⟩ := rfl
private theorem negR (x : R) : -x = ⟨-x.a,-x.b,-x.c,-x.d⟩ := rfl
private theorem zeroR : (0:R) = ⟨0,0,0,0⟩ := rfl
private theorem oneR : (1:R) = ⟨1,0,0,0⟩ := rfl
private theorem mulR (x y : R) : x*y =
  let t := x.b*y.d + x.c*y.c + x.d*y.b
  ⟨x.a*y.a+x.c*y.d+x.d*y.c-t,
   x.a*y.b+x.b*y.a+x.d*y.d-t,
   x.a*y.c+x.b*y.b+x.c*y.a-t,
   x.a*y.d+x.b*y.c+x.c*y.b+x.d*y.a-t⟩ := rfl

set_option maxHeartbeats 3000000 in
instance : CommRing R where
  nsmul := nsmulRec
  zsmul := zsmulRec
  add_assoc := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring
  add_comm := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring
  zero_add := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring
  add_zero := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring
  neg_add_cancel := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring
  mul_assoc := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring
  mul_comm := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring
  one_mul := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring
  mul_one := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring
  zero_mul := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring
  mul_zero := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring
  left_distrib := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring
  right_distrib := by intros; ext <;> simp only [addR, negR, zeroR, oneR, mulR] <;> ring

instance : Nontrivial R := ⟨0,1,by decide⟩
theorem natR (n : ℕ) : (n:R) = ⟨n,0,0,0⟩ := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.cast_succ, ih, addR, oneR]; simp

instance : CharP R 3 where
  cast_eq_zero_iff n := by
    rw [natR, zeroR, R.mk.injEq]
    simp [CharP.cast_eq_zero_iff F 3]


def read (x : K) : R := ⟨x,(x/3 : ℕ),(x/9 : ℕ),(x/27 : ℕ)⟩

def code (x : R) := pack x.a.val x.b.val x.c.val x.d.val

theorem code_read (x : K) (hx : x < 81) : code (read x) = x := by
  have h : ∀ a : Fin 81, code (read a.val) = a.val := by decide +kernel
  exact h ⟨x,hx⟩

theorem injective {x y : K} (hx : x < 81) (hy : y < 81) (h : read x = read y) :
    x = y := (code_read x hx).symm.trans ((congrArg code h).trans (code_read y hy))

private theorem modF (x : ℕ) : ((x%3 : ℕ) : F) = x := (CharP.cast_eq_mod F 3 x).symm

theorem read_pack (a b c d : ℕ) : read (pack a b c d) = ⟨a,b,c,d⟩ := by
  have h : ∀ i j k l : Fin 3,
      read (i.val+3*j.val+9*k.val+27*l.val) = ⟨i.val,j.val,k.val,l.val⟩ := by
    decide +kernel
  simpa only [pack, modF] using h ⟨a%3,by omega⟩ ⟨b%3,by omega⟩
    ⟨c%3,by omega⟩ ⟨d%3,by omega⟩

theorem read_code (x : R) : read (code x) = x := by
  simp [code, read_pack]

theorem phi : 1 + read z + read z ^ 2 + read z ^ 3 + read z ^ 4 = 0 := by decide +kernel

@[simp] theorem read_zero : read 0 = 0 := rfl
@[simp] theorem read_one : read 1 = 1 := rfl

@[simp] theorem read_mod (n : ℕ) : read (n%3) = n := by
  have h : ∀ x : Fin 3, read x.val = (x.val : R) := by decide +kernel
  exact (h ⟨n%3, by omega⟩).trans (CharP.cast_eq_mod R 3 n).symm

@[simp] theorem read_add (x y : K) : read (add x y) = read x + read y := by
  rw [add, read_pack, addR]
  simp [read]

@[simp] theorem read_neg (x : K) : read (neg x) = -read x := by
  rw [neg, read_pack, negR]
  simp [read, show (2:F) = -1 by decide]

@[simp] theorem read_sub (x y : K) : read (sub x y) = read x - read y := by
  simp [sub, sub_eq_add_neg]

@[simp] theorem read_mul (x y : K) : read (mul x y) = read x * read y := by
  unfold mul
  rw [read_pack, mulR]
  simp [read, modF, show (2:F) = -1 by decide, sub_eq_add_neg]

def encode (x : R) : Fin 81 := ⟨code x, by unfold code pack; omega⟩

theorem decode (x : R) : read (encode x).val = x := read_code x

/-- An explicit witness table. Each nonzero product is checked by the kernel. -/
private def reciprocal : Row :=
  [0,1,2,80,60,46,40,65,30,27,24,44,20,28,43,59,52,
   71,54,76,12,34,49,68,10,77,56,9,13,75,8,78,45,51,
   21,69,37,36,73,62,6,47,55,14,11,32,5,41,58,22,53,
   33,16,50,18,42,26,66,48,15,4,63,39,61,79,7,57,70,
   23,35,67,17,74,38,72,29,19,25,31,64,3]

theorem hasInverse (x : R) (hx : x ≠ 0) : ∃ y : R, x * y = 1 := by
  have table : ∀ k : Fin 81, k.val = 0 ∨ mul k.val (atD reciprocal k.val) = 1 := by
    decide +kernel
  obtain h | h := table (encode x)
  · exact False.elim (hx ((decode x).symm.trans ((congrArg read h).trans read_zero)))
  · refine ⟨read (atD reciprocal (encode x).val), ?_⟩
    simpa only [read_mul, decode, read_one] using congrArg read h

theorem basis (a b c d : ℕ) : read (pack a b c d) =
    (a:R) + b * read z + c * read z ^ 2 + d * read z ^ 3 := by
  have hz : read z = ⟨0,1,0,0⟩ := by decide +kernel
  have hz2 : read z ^ 2 = ⟨0,0,1,0⟩ := by decide +kernel
  have hz3 : read z ^ 3 = ⟨0,0,0,1⟩ := by decide +kernel
  rw [read_pack, hz3, hz2, hz]
  simp only [natR, addR, mulR, zero_mul, mul_zero, mul_one, zero_add, add_zero, sub_zero]

/-- Table rows denote zero-padded series. -/
def row (f : Row) (i : ℕ) := read (atD f i)

theorem read_sum (f : ℕ → K) (n : ℕ) :
    read (JLPeriodicFive.sum f n) = ∑ i ∈ Finset.range n, read (f i) := by
  induction n with
  | zero => simp [JLPeriodicFive.sum]
  | succ n ih => rw [JLPeriodicFive.sum, read_add, ih, Finset.sum_range_succ]

@[simp] theorem read_conv (f g : Row) (n : ℕ) :
    read (JLPeriodicFive.conv f g n) = JLPeriodicTriangular.conv (row f) (row g) n := by
  simp [JLPeriodicFive.conv, read_sum, JLPeriodicTriangular.conv, row]

@[simp] theorem read_dconv (f g : Row) (n : ℕ) :
    read (dconv f g n) = JLPeriodicTriangular.conv (D (row f)) (row g) n := by
  simp [dconv, read_sum, JLPeriodicTriangular.conv, D, row]

@[simp] theorem read_shift (f : Row) (n : ℕ) :
    read (JLPeriodicFive.shift f n) = JLPeriodicTriangular.shift (row f) n := by
  cases n <;> simp [JLPeriodicFive.shift, JLPeriodicTriangular.shift, row]

/-- Partial products need only the input rows through this index. -/
private theorem changeConv {f g : Row} {a b : Series R} {i : ℕ}
    (ha : ∀ j ≤ i, row f j = a j) (hb : ∀ j ≤ i, row g j = b j) :
    read (JLPeriodicFive.conv f g i) = JLPeriodicTriangular.conv a b i := by
  rw [read_conv]
  apply Finset.sum_congr rfl
  intro j hj
  rw [Finset.mem_range] at hj
  rw [ha j (by omega), hb (i-j) (by omega)]

variable {t : Table} {r n : K} {out : K × K}

private theorem checked (ok : valid r n t out = true) (i : ℕ) (hi : i ≤ n) :
    checkRow r t i = true := by
  simp only [valid, Bool.and_eq_true] at ok
  exact List.all_eq_true.mp ok.1.1.1.1.1.1.1.2 i (List.mem_range.mpr (by omega))

theorem power (ok : valid r n t out = true) (i : ℕ) (hi : i ≤ n) :
    read (atD t.powers i) = read r ^ i := by
  have h := checked ok i hi
  simp only [checkRow, Bool.and_eq_true, beq_iff_eq] at h
  have p := h.1.1.1.1.1.1.1.1.1.1.1.1
  clear h
  cases i with
  | zero => simp at p; simp [p]
  | succ i =>
    simp at p
    rw [p, read_mul, power ok i (by omega), pow_succ']
termination_by i

private structure Correct (r : R) (t : Table) (i : ℕ) : Prop where
  ia : JLPeriodicTriangular.conv (row t.a) (row t.ia) i = if i = 0 then 1 else 0
  ib : JLPeriodicTriangular.conv (row t.b) (row t.ib) i = if i = 0 then 1 else 0
  j : row t.j i = logTerm (row t.b) (row t.ib) i
  dm : row t.dm i = delta r (lo (row t.a) (row t.ia)) i
  dh : row t.dh i = delta r (logTerm (row t.a) (row t.ia)) i
  dl : row t.dl i = delta r (lo (row t.b) (row t.ib)) i
  dk : row t.dk i = delta r (hi (row t.b) (row t.ib)) i
  sn : row t.sn i = sigma r (hi (row t.a) (row t.ia)) i
  sk : row t.sk i = sigma r (hi (row t.b) (row t.ib)) i
  sl : row t.sl i = sigma r (lo (row t.b) (row t.ib)) i
  f : row t.f i = JLPeriodicTriangular.conv (row t.dl) (row t.dm) i -
    JLPeriodicTriangular.conv (row t.dk) (row t.dh) i

private theorem correct (ok : valid r n t out = true) (i : ℕ) (hi' : i ≤ n) :
    Correct (read r) t i := by
  have h := checked ok i hi'
  simp only [checkRow, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨_,ia⟩,ib⟩,hh⟩,jj⟩,dm⟩,dh⟩,dl⟩,dk⟩,sn⟩,sk⟩,sl⟩,ff⟩ := h
  constructor
  · rw [← read_conv, ia]; split <;> rfl
  · rw [← read_conv, ib]; split <;> rfl
  all_goals
    simp only [row, jj, dm, dh, hh, dl, dk, sn, sk, sl, ff, power ok i hi',
      read_neg, read_sub, read_add, read_mul, read_one, read_conv, read_dconv,
      read_shift, logTerm, Pi.neg_apply, lo, hi, Pi.add_apply, Pi.sub_apply, delta, sigma]

theorem interpret (ok : valid r n t out = true) (i : ℕ) (hi : i ≤ n) :
    read (defect t i).1 = E17 (read r) (row t.a) (row t.b) (row t.ia) (row t.ib) i ∧
    read (defect t i).2 = E5 (read r) (row t.a) (row t.b) (row t.ia) (row t.ib) i := by
  have co (j : ℕ) (hj : j ≤ i) := correct ok j (hj.trans hi)
  have cf (j : ℕ) (hj : j ≤ i) :
      row t.f j = correction (read r) (row t.a) (row t.b) (row t.ia) (row t.ib) j := by
    rw [(co j hj).f, ← read_conv, ← read_conv]
    exact congrArg₂ (· - ·)
      (changeConv (fun k hk => (co k (hk.trans hj)).dl) (fun k hk => (co k (hk.trans hj)).dm))
      (changeConv (fun k hk => (co k (hk.trans hj)).dk) (fun k hk => (co k (hk.trans hj)).dh))
  have c := co i le_rfl
  have hdk := c.dk
  have hdh := c.dh
  unfold delta at hdk hdh
  simp only [defect, read_add, read_sub, read_mul, read_one, power ok i hi, read_mod,
    E17, E5, Pi.add_apply, Pi.sub_apply, delta, D]
  rw [changeConv (fun j hj => (co j hj).sk) (fun j hj => (co j hj).dm),
      changeConv (fun j hj => (co j hj).sl) (fun j hj => (co j hj).dh),
      changeConv cf (fun j hj => (co j hj).dk),
      changeConv (fun j hj => (co j hj).sn) (fun j hj => (co j hj).dl),
      ← c.j, ← hdk, ← hdh, add_assoc _ (row t.dh i)]
  exact ⟨rfl,rfl⟩

private theorem digitRows (d A B x y : ℕ)
    (p : (A:F) = (d+1 : F)*x + d*y) (q : (B:F) + d*y = (d:F)*x + y) :
    equations (d%3) (A%3) (B%3) (x%3) (y%3) := by
  have eq (u v : ℕ) (h : (u:F) = (v:F)) : u%3 = v%3 := by
    simpa only [ZMod.val_natCast] using congrArg ZMod.val h
  constructor <;> apply eq <;> simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_one, modF]
  · exact p
  · exact q

theorem matrix {d A B x y : ℕ}
    (p : read A = ((d:R)+1)*read x + d*read y)
    (q : read B + d*read y = (d:R)*read x + read y) :
    Matrix13 d (A,B) x y := by
  rw [← Nat.cast_succ] at p
  simp only [natR, read, oneR, addR, mulR, zero_mul, sub_zero, add_zero, Nat.cast_succ,
    R.mk.injEq] at p q
  intro j hj
  simp at hj
  rcases hj with rfl | rfl | rfl | rfl
  · simp only [digit, Nat.div_one]; exact digitRows _ _ _ _ _ p.1 q.1
  · exact digitRows _ _ _ _ _ p.2.1 q.2.1
  · exact digitRows _ _ _ _ _ p.2.2.1 q.2.2.1
  · exact digitRows _ _ _ _ _ p.2.2.2 q.2.2.2

private theorem same {x y : R} (h : encode (x-y) = 0) : y = x := by
  have e := decode (x-y)
  rw [h] at e
  exact (sub_eq_zero.mp (e.symm.trans read_zero)).symm

/-- No normalized pair with inverse identities below n solves the two
actual coefficient equations in all positive degrees through n. -/
def NoSolution (r : R) (n : ℕ) : Prop :=
  ∀ a b u v : Series R, a 0 = 1 → b 0 = 1 → Inverse n a u → Inverse n b v →
    (∀ i, 0 < i → i ≤ n → E17 r a b u v i = 0 ∧ E5 r a b u v i = 0) → False

theorem bridge (h : RawCertified r n) : NoSolution (read r) n := by
  obtain ⟨t,out,ok,_,no⟩ := h
  intro a b u v ha hb hu hv solve
  have base : row t.a 0 = 1 ∧ row t.b 0 = 1 := by
    have f := ok
    simp only [valid, Bool.and_eq_true, beq_iff_eq] at f
    have g := f.1.1.1.1.1.1.1.1.1.1
    simp only [row, g.1.2, g.2, read_one, and_self]
  apply no (fun i => encode (a i - row t.a i)) (fun i => encode (b i - row t.b i))
  intro i hi hin prev
  have low (j : ℕ) (hj : j < i) : row t.a j = a j ∧ row t.b j = b j := by
    by_cases hz : j = 0
    · rw [hz, base.1, base.2, ha, hb]; exact ⟨rfl,rfl⟩
    exact ⟨same (prev j (by omega) hj).1, same (prev j (by omega) hj).2⟩
  have ia : Input i (row t.a) a (row t.ia) u (a i - row t.a i) :=
    ⟨⟨base.1, fun j hj => (low j hj).1, rfl⟩,
      fun j hj => (correct ok j (by omega)).ia, fun j hj => hu j (by omega)⟩
  have ib : Input i (row t.b) b (row t.ib) v (b i - row t.b i) :=
    ⟨⟨base.2, fun j hj => (low j hj).2, rfl⟩,
      fun j hj => (correct ok j (by omega)).ib, fun j hj => hv j (by omega)⟩
  obtain ⟨p,q⟩ := solve i hi hin
  have rows := requiredRows (read r) hi ia ib p q
  apply matrix (A := (defect t i).1) (B := (defect t i).2)
  · simp only [scaleAt, read_mul, read_sub, read_one, power ok i hin, decode,
      (interpret ok i hin).1]
    exact rows.1
  · simp only [scaleAt, read_mul, read_sub, read_one, power ok i hin, decode,
      (interpret ok i hin).2]
    exact rows.2

theorem four (hr : r ∈ roots48 4) : NoSolution (read r) 4 := bridge (fourRaw r hr)
theorem five (hr : r ∈ roots 5) : NoSolution (read r) 5 := bridge (fiveRaw r hr)
theorem eight (hr : r ∈ roots48 8) : NoSolution (read r) 8 := bridge (eightRaw r hr)
theorem ten (hr : r ∈ roots 10) : NoSolution (read r) 10 := bridge (tenRaw r hr)

end ReductiveReciprocity.JLPeriodicRing
