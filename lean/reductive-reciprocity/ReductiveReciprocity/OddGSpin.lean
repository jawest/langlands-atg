import Mathlib.Data.Multiset.AddSub
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fin.Tuple.Basic

namespace ReductiveReciprocity.OddGSpin

theorem doubled {α : Type*} {A B J : Multiset α}
    (ha : A.Nodup) (hb : B.Nodup) (h : A + B = J + J) :
    A = J ∧ B = J := by
  classical
  have step (x : α) : A.count x = J.count x ∧ B.count x = J.count x := by
    have e := congrArg (Multiset.count x) h
    simp only [Multiset.count_add] at e
    have a := Multiset.nodup_iff_count_le_one.mp ha x
    have b := Multiset.nodup_iff_count_le_one.mp hb x
    omega
  exact ⟨Multiset.ext.mpr fun x => (step x).1, Multiset.ext.mpr fun x => (step x).2⟩

theorem residual {α : Type*} [DecidableEq α] (S J : Multiset α)
    (paired : α → ℕ) (hj : J.Nodup) (x : α)
    (h : S.count x = 2 * paired x + J.count x) :
    S.count x % 2 = J.count x ∧ S.count x / 2 = paired x := by
  have := Multiset.nodup_iff_count_le_one.mp hj x
  omega

def code {r : ℕ} (x : Fin (r + 1) → Bool) (i : Fin r) : Bool :=
  Bool.xor (x 0) (x i.succ)

def liftCode {r : ℕ} (b : Fin r → Bool) : Fin (r + 1) → Bool :=
  Fin.cases false b

theorem code_surjective (r : ℕ) : Function.Surjective (@code r) := by
  intro b
  refine ⟨liftCode b, ?_⟩
  funext i
  simp [code, liftCode]

theorem code_eq_iff {r : ℕ} (x y : Fin (r + 1) → Bool) :
    code x = code y ↔ x = y ∨ x = (fun i => !(y i)) := by
  constructor
  · intro h
    have all (i : Fin (r + 1)) :
        Bool.xor (x 0) (x i) = Bool.xor (y 0) (y i) := by
      cases i using Fin.cases with
      | zero => simp
      | succ j => exact congrFun h j
    by_cases h0 : x 0 = y 0
    · left
      funext i
      have a := all i
      rw [h0] at a
      cases e : y 0 <;> simp [e] at a <;> exact a
    · right
      funext i
      have a := all i
      cases ex : x 0 <;> cases ey : y 0 <;>
        simp [ex, ey] at h0 a <;> simp_all
  · rintro (rfl | rfl)
    · rfl
    · funext i
      simp [code]

def Cuts (r : ℕ) := Quotient (Setoid.ker (@code r))

noncomputable def cutsEquiv (r : ℕ) : Cuts r ≃ (Fin r → Bool) :=
  Setoid.quotientKerEquivOfSurjective _ (code_surjective r)

noncomputable instance (r : ℕ) : Fintype (Cuts r) :=
  Fintype.ofEquiv _ (cutsEquiv r).symm

theorem count_cuts (r : ℕ) : Fintype.card (Cuts r) = 2 ^ r := by
  rw [Fintype.card_congr (cutsEquiv r)]
  simp [Fintype.card_fun]

example : Fintype.card (Cuts 2) = 4 := by rw [count_cuts]; rfl

end ReductiveReciprocity.OddGSpin
