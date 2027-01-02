import ReductiveReciprocity.JLPeriodicFive

/-!
Kernel certificates for §8 of INNER-SPEH-PERIODIC-TESTS.md, orders 4 and 8.
For orders 4, 5, 8 and 10 we also derive the solved step from the two
affine equations (13). The input is triangular dependence at the first
changed coefficient. Its derivation from power series and the Galois
reduction lie outside these finite certificates.
-/

namespace ReductiveReciprocity.JLPeriodicEight
open ReductiveReciprocity.JLPeriodicFive

/-- One base-three coordinate of (13), with the common multiplier
already applied to the offsets u,v. Move negative terms across the
equality to use natural numbers throughout. -/
def equations (d A B u v : Nat) : Prop :=
  A % 3 = ((d+1)*u + d*v) % 3 ∧
  (B + d*v) % 3 = (d*u + v) % 3

def digit (q x : Nat) := x / q % 3

def Matrix13 (i : Nat) (e : K × K) (u v : K) : Prop :=
  ∀ q ∈ [1,3,9,27], equations (i%3)
    (digit q e.1) (digit q e.2) (digit q u) (digit q v)

private theorem solveDigit (d A B u v : Fin 3) :
    equations d.val A.val B.val u.val v.val →
    (u.val,v.val) = if d.val == 0 then (A.val%3,B.val%3)
      else if d.val == 1 then (B.val%3,(A.val+B.val)%3)
      else ((A.val+2*B.val)%3,(2*A.val)%3) := by
  revert d A B u v
  unfold equations
  decide +kernel

private theorem extDigits {x y : Nat} (hx : x < 81) (hy : y < 81)
    (h : ∀ q ∈ [1,3,9,27], digit q x = digit q y) : x = y := by
  simp [digit] at h
  omega

private theorem readPack (a b c d : Nat) :
    digit 1 (pack a b c d) = a%3 ∧ digit 3 (pack a b c d) = b%3 ∧
    digit 9 (pack a b c d) = c%3 ∧ digit 27 (pack a b c d) = d%3 := by
  have aux : ∀ i j k l : Fin 3,
      let v := i.val + 3*j.val + 9*k.val + 27*l.val
      digit 1 v = i.val ∧ digit 3 v = j.val ∧
      digit 9 v = k.val ∧ digit 27 v = l.val := by
    unfold digit
    decide +kernel
  exact aux (⟨a%3, Nat.mod_lt _ (by decide)⟩) (⟨b%3, Nat.mod_lt _ (by decide)⟩) (⟨c%3, Nat.mod_lt _ (by decide)⟩) (⟨d%3, Nat.mod_lt _ (by decide)⟩)

private theorem digitAdd {q : Nat} (hq : q ∈ [1,3,9,27]) (x y : K) :
    digit q (add x y) = (digit q x + digit q y)%3 := by
  have h := readPack (x+y) (x/3+y/3) (x/9+y/9) (x/27+y/27)
  simp at hq
  rcases hq with rfl | rfl | rfl | rfl
  · simpa [digit] using h.1.trans (Nat.add_mod x y 3)
  · exact h.2.1.trans (Nat.add_mod _ _ 3)
  · exact h.2.2.1.trans (Nat.add_mod _ _ 3)
  · exact h.2.2.2.trans (Nat.add_mod _ _ 3)

private theorem digitNeg {q : Nat} (hq : q ∈ [1,3,9,27]) (x : K) :
    digit q (neg x) = (2*digit q x)%3 := by
  have h := readPack (2*x) (2*(x/3)) (2*(x/9)) (2*(x/27))
  simp at hq
  rcases hq with rfl | rfl | rfl | rfl
  · simpa [digit] using h.1.trans (Nat.mul_mod 2 x 3)
  · exact h.2.1.trans (Nat.mul_mod 2 _ 3)
  · exact h.2.2.1.trans (Nat.mul_mod 2 _ 3)
  · exact h.2.2.2.trans (Nat.mul_mod 2 _ 3)

private theorem digitRhs (i : Nat) (e : K × K) (q : Nat) (hq : q ∈ [1,3,9,27]) :
    (digit q (rhs i e).1, digit q (rhs i e).2) =
      (if i%3 == 0 then (digit q e.1 % 3,digit q e.2 % 3)
       else if i%3 == 1 then (digit q e.2 % 3,(digit q e.1 + digit q e.2)%3)
       else ((digit q e.1 + 2*digit q e.2)%3,(2*digit q e.1)%3)) := by
  unfold rhs
  split
  · simp [digit]
  · split
    · simp [digitAdd hq, Nat.mod_mod, show ∀ x, digit q x % 3 = digit q x from
        fun _ => Nat.mod_mod _ _]
    · simp only [sub, digitAdd hq, digitNeg hq, Prod.mk.injEq]
      exact ⟨Nat.add_mod_mod _ _ _, trivial⟩

private theorem packBound (a b c d : Nat) : pack a b c d < 81 := by
  have h (x : Nat) := Nat.mod_lt x (show 0 < 3 by decide)
  have ha := h a
  have hb := h b
  have hc := h c
  have hd := h d
  change a%3 + 3*(b%3) + 9*(c%3) + 27*(d%3) < 81
  omega

private theorem rhsBound (i : Nat) (t : Table) :
    (rhs i (defect t i)).1 < 81 ∧ (rhs i (defect t i)).2 < 81 := by
  unfold rhs
  split
  · exact ⟨packBound _ _ _ _, packBound _ _ _ _⟩
  · split <;> exact ⟨packBound _ _ _ _, packBound _ _ _ _⟩

theorem rowReduction {i : Nat} {t : Table} {x y : Fin 81}
    (h : Matrix13 i (defect t i) (scaleAt t i x.val) (scaleAt t i y.val)) :
    step t i x y := by
  have eqs (q : Nat) (hq : q ∈ [1,3,9,27]) :
      (digit q (scaleAt t i x.val), digit q (scaleAt t i y.val)) =
      (digit q (rhs i (defect t i)).1, digit q (rhs i (defect t i)).2) := by
    rw [digitRhs i _ q hq]
    let coord (a : K) : Fin 3 := ⟨digit q a, Nat.mod_lt _ (by decide)⟩
    exact solveDigit ⟨i%3, Nat.mod_lt _ (by decide)⟩
      (coord (defect t i).1) (coord (defect t i).2)
      (coord (scaleAt t i x.val)) (coord (scaleAt t i y.val)) (h q hq)
  apply Prod.ext
  · exact extDigits (packBound _ _ _ _) (rhsBound i t).1
      (fun q hq => congrArg Prod.fst (eqs q hq))
  · exact extDigits (packBound _ _ _ _) (rhsBound i t).2
      (fun q hq => congrArg Prod.snd (eqs q hq))

def roots48 (n : Nat) : List K :=
  (List.range 81).filter fun r =>
    let r2 := mul r r
    let r4 := mul r2 r2
    if n == 4 then r4 == 1 && r2 != 1
    else n == 8 && mul r4 r4 == 1 && r4 != 1

set_option maxRecDepth 4096
set_option maxHeartbeats 1000000

theorem roots_four : roots48 4 = [38,73] := by decide +kernel
theorem roots_eight : roots48 8 = [36,37,72,74] := by decide +kernel

def cert4_38 : Table := ⟨
  [1,2,0,2,0],
  [1,0,2,0,0],
  [1,1,1,2,0],
  [1,0,1,0,1],
  [0,1,1,1,2],
  [0,0,2,0,2],
  [0,74,1,36,0],
  [0,74,2,36,0],
  [0,37,1,72,0],
  [0,74,1,36,0],
  [2,0,0,0,1],
  [2,36,0,74,0],
  [2,72,0,37,0],
  [1,38,2,73,1],
  [0,38,2,38,0],
  [0,0,38,0,0]⟩

theorem check4_38 : valid 38 4 cert4_38 (0, 38) = true := by decide +kernel

def cert4_73 : Table := ⟨
  [1,2,0,2,0],
  [1,0,2,0,0],
  [1,1,1,2,0],
  [1,0,1,0,1],
  [0,1,1,1,2],
  [0,0,2,0,2],
  [0,36,1,74,0],
  [0,36,2,74,0],
  [0,72,1,37,0],
  [0,36,1,74,0],
  [2,0,0,0,1],
  [2,74,0,36,0],
  [2,37,0,72,0],
  [1,73,2,38,1],
  [0,73,2,73,0],
  [0,0,73,0,0]⟩

theorem check4_73 : valid 73 4 cert4_73 (0, 73) = true := by decide +kernel

def cert8_36 : Table := ⟨
  [1,2,0,2,36,38,74,2,0],
  [1,0,2,74,36,72,37,73,0],
  [1,1,1,2,72,2,72,72,1],
  [1,0,1,37,73,2,38,0,2],
  [0,1,1,1,74,74,1,36,0],
  [0,0,2,0,74,38,2,2,1],
  [0,73,72,38,74,73,1,74,0],
  [0,73,36,38,37,73,74,38,0],
  [0,38,72,1,1,74,36,74,0],
  [0,73,72,74,38,38,2,0,0],
  [2,0,74,0,0,38,74,36,36],
  [2,37,37,73,0,36,73,0,0],
  [2,74,37,37,0,38,37,2,0],
  [1,36,73,74,2,72,38,37,1],
  [0,1,73,2,2,38,73,73,0],
  [0,0,2,0,37,37,1,0,73]⟩

theorem check8_36 : valid 36 8 cert8_36 (0, 74) = true := by decide +kernel

def cert8_37 : Table := ⟨
  [1,2,0,2,36,38,74,2,0],
  [1,0,2,74,36,72,37,73,0],
  [1,1,1,2,72,2,72,72,1],
  [1,0,1,37,73,2,38,0,2],
  [0,1,1,1,74,74,1,36,0],
  [0,0,2,0,74,38,2,2,1],
  [0,72,37,37,74,36,38,1,0],
  [0,72,74,37,37,36,36,74,0],
  [0,36,37,36,1,73,37,1,0],
  [0,72,37,2,38,72,73,0,0],
  [2,0,36,0,0,36,72,73,36],
  [2,38,72,37,0,2,2,0,0],
  [2,73,72,2,0,36,36,72,0],
  [1,37,38,72,2,74,73,36,1],
  [0,73,38,73,2,1,38,1,0],
  [0,0,73,0,74,73,73,0,73]⟩

theorem check8_37 : valid 37 8 cert8_37 (0, 37) = true := by decide +kernel

def cert8_72 : Table := ⟨
  [1,2,0,2,74,73,36,2,0],
  [1,0,2,36,74,37,72,38,0],
  [1,1,1,2,37,2,37,37,1],
  [1,0,1,72,38,2,73,0,2],
  [0,1,1,1,36,36,1,74,0],
  [0,0,2,0,36,73,2,2,1],
  [0,37,72,72,36,74,73,1,0],
  [0,37,36,72,72,74,74,36,0],
  [0,74,72,74,1,38,72,1,0],
  [0,37,72,2,73,37,38,0,0],
  [2,0,74,0,0,74,37,38,74],
  [2,73,37,72,0,2,2,0,0],
  [2,38,37,2,0,74,74,37,0],
  [1,72,73,37,2,36,38,74,1],
  [0,38,73,38,2,1,73,1,0],
  [0,0,38,0,36,38,38,0,38]⟩

theorem check8_72 : valid 72 8 cert8_72 (0, 72) = true := by decide +kernel

def cert8_74 : Table := ⟨
  [1,2,0,2,74,73,36,2,0],
  [1,0,2,36,74,37,72,38,0],
  [1,1,1,2,37,2,37,37,1],
  [1,0,1,72,38,2,73,0,2],
  [0,1,1,1,36,36,1,74,0],
  [0,0,2,0,36,73,2,2,1],
  [0,38,37,73,36,38,1,36,0],
  [0,38,74,73,72,38,36,73,0],
  [0,73,37,1,1,36,74,36,0],
  [0,38,37,36,73,73,2,0,0],
  [2,0,36,0,0,73,36,74,74],
  [2,72,72,38,0,74,38,0,0],
  [2,36,72,72,0,73,72,2,0],
  [1,74,38,36,2,37,73,72,1],
  [0,1,38,2,2,73,38,38,0],
  [0,0,2,0,72,72,1,0,38]⟩

theorem check8_74 : valid 74 8 cert8_74 (0, 36) = true := by decide +kernel

private theorem certify {t : Table} {r n : Nat} {out : K × K} (hn : 0 < n)
    (ok : valid r n t out = true) : Certified r n :=
  ⟨t, out, ok, sound ok, impossible hn (sound ok)⟩

theorem orderFour (r : K) (hr : r ∈ roots48 4) : Certified r 4 := by
  simp [roots_four] at hr
  rcases hr with h | h <;> subst r
  · exact certify (by decide) check4_38
  · exact certify (by decide) check4_73

theorem orderEight (r : K) (hr : r ∈ roots48 8) : Certified r 8 := by
  simp [roots_eight] at hr
  rcases hr with h | h | h | h <;> subst r
  · exact certify (by decide) check8_36
  · exact certify (by decide) check8_37
  · exact certify (by decide) check8_72
  · exact certify (by decide) check8_74

/-- Equation (13) is used only at the first possible differing
coefficient. No invertibility or row-reduced equations are assumed. -/
def RawCompatible (t : Table) (n : Nat) (x y : Nat → Fin 81) : Prop :=
  ∀ i, 0 < i → i ≤ n →
    (∀ j, 0 < j → j < i → x j = 0 ∧ y j = 0) →
      Matrix13 i (defect t i) (scaleAt t i (x i).val) (scaleAt t i (y i).val)

theorem toCompatible {t : Table} {n : Nat} {x y : Nat → Fin 81}
    (h : RawCompatible t n x y) : Compatible t n x y :=
  fun i hi hn prev => rowReduction (h i hi hn prev)

def RawCertified (r n : Nat) : Prop :=
  ∃ t out, valid r n t out = true ∧ Exclusion t n ∧
    ∀ x y, ¬ RawCompatible t n x y

theorem rawCertified {r n : Nat} (h : Certified r n) : RawCertified r n := by
  obtain ⟨t, out, ok, forced, no⟩ := h
  exact ⟨t, out, ok, forced, fun x y hx => no x y (toCompatible hx)⟩

theorem fourRaw (r : K) (hr : r ∈ roots48 4) : RawCertified r 4 :=
  rawCertified (orderFour r hr)
theorem fiveRaw (r : K) (hr : r ∈ roots 5) : RawCertified r 5 :=
  rawCertified (orderFive r hr)
theorem eightRaw (r : K) (hr : r ∈ roots48 8) : RawCertified r 8 :=
  rawCertified (orderEight r hr)
theorem tenRaw (r : K) (hr : r ∈ roots 10) : RawCertified r 10 :=
  rawCertified (orderTen r hr)
end ReductiveReciprocity.JLPeriodicEight
