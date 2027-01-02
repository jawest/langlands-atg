import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.CharZero.Defs

/-! A commuting square-zero shift and the obstruction for full parity matching.
Multiplication of endomorphisms is composition, with the right factor applied first. -/

namespace ReductiveReciprocity.JLCommutingShift

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
variable {N J : Module.End K V} {a : K} {k : ℕ}

/-- The binomial expansion has only two surviving terms. -/
theorem shift_power (hk : 1 ≤ k) (hj : J ^ 2 = 0) (hc : N * J = J * N) (a : K) :
    (N + a • J) ^ k = N ^ k + ((k : K) * a) • (J * N ^ (k - 1)) := by
  induction k, hk using Nat.le_induction with
  | base => simp
  | succ n hn ih =>
    have h₁ : N * (J * N ^ (n - 1)) = J * N ^ n := by
      rw [← mul_assoc, hc, mul_assoc, ← pow_succ', Nat.sub_add_cancel hn]
    have h₂ : J * (J * N ^ (n - 1)) = 0 := by
      rw [← mul_assoc, ← sq, hj, zero_mul]
    rw [pow_succ', ih, add_mul, mul_add, mul_add, mul_smul_comm, h₁,
      mul_smul_comm, smul_mul_assoc, smul_mul_assoc, h₂, smul_zero, smul_zero,
      add_zero, ← pow_succ', Nat.add_sub_cancel, Nat.cast_succ, add_mul,
      one_mul, add_smul, add_assoc]

/-- In characteristic zero, the last nonzero layer obstructs length k. -/
theorem shifted_ne_zero [CharZero K] (hk : 1 ≤ k) (hn : N ^ k = 0) (hj : J ^ 2 = 0)
    (hc : N * J = J * N) (hl : J * N ^ (k - 1) ≠ 0) (ha : a ≠ 0) :
    (N + a • J) ^ k ≠ 0 := by
  rw [shift_power hk hj hc, hn, zero_add]
  have hka : (k : K) * a ≠ 0 := mul_ne_zero (Nat.cast_ne_zero.mpr (Nat.ne_of_gt hk)) ha
  intro he
  apply hl
  rw [← inv_smul_smul₀ hka (J * N ^ (k - 1)), he, smul_zero]

variable {W : Type*} [AddCommGroup W] [Module K W]

/-- The two parity operators on the direct product. -/
def diagonal (A : Module.End K V) (B : Module.End K W) : Module.End K (V × W) where
  toFun v := (A v.1, B v.2)
  map_add' _ _ := by simp
  map_smul' _ _ := by simp

/-- Transfer the first parity to the second via a linear map f. -/
def shift (f : V →ₗ[K] W) : Module.End K (V × W) where
  toFun v := (0, f v.1)
  map_add' _ _ := by simp
  map_smul' _ _ := by simp

variable {A : Module.End K V} {B : Module.End K W} {f : V →ₗ[K] W}

theorem diagonal_power (A : Module.End K V) (B : Module.End K W) (n : ℕ)
    (p : V × W) : (diagonal A B ^ n) p = ((A ^ n) p.1, (B ^ n) p.2) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, ih, pow_succ', pow_succ']
    rfl

theorem diagonal_zero (ha : A ^ k = 0) (hb : B ^ k = 0) : diagonal A B ^ k = 0 := by
  apply LinearMap.ext
  intro p
  rw [diagonal_power, ha, hb]
  rfl

theorem shift_square (f : V →ₗ[K] W) : shift f ^ 2 = 0 := by
  apply LinearMap.ext
  intro p
  change ((0 : V), f 0) = (0 : V × W)
  rw [map_zero]
  rfl

theorem diagonal_commutes (hf : ∀ v, B (f v) = f (A v)) :
    diagonal A B * shift f = shift f * diagonal A B := by
  apply LinearMap.ext
  intro p
  change (A 0, B (f p.1)) = ((0 : V), f (A p.1))
  rw [map_zero, hf]

/-- An injective matching cannot kill the last surviving source layer. -/
theorem last_layer (hf : Function.Injective f) (hl : A ^ (k - 1) ≠ 0)
    (B : Module.End K W) : shift f * diagonal A B ^ (k - 1) ≠ 0 := by
  intro he
  apply hl
  apply LinearMap.ext
  intro x
  apply hf
  have h := congrArg (fun H : Module.End K (V × W) => (H (x, 0)).2) he
  change (shift f ((diagonal A B ^ (k - 1)) (x, 0))).2 = 0 at h
  rw [diagonal_power] at h
  rw [LinearMap.zero_apply, map_zero]
  exact h

/-- Full matching, allowing different spaces and any injective intertwiner. -/
theorem full_matching [CharZero K] (hk : 1 ≤ k) (ha : a ≠ 0)
    (hA : A ^ k = 0) (hB : B ^ k = 0) (hl : A ^ (k - 1) ≠ 0)
    (hf : Function.Injective f) (hc : ∀ v, B (f v) = f (A v)) :
    (diagonal A B + a • shift f) ^ k ≠ 0 :=
  shifted_ne_zero hk (diagonal_zero hA hB) (shift_square f)
    (diagonal_commutes hc) (last_layer hf hl B) ha

/-- Two identical copies, with every source slot matched to its twin. -/
theorem two_copies [CharZero K] (hk : 1 ≤ k) (ha : a ≠ 0)
    (hA : A ^ k = 0) (hl : A ^ (k - 1) ≠ 0) :
    (diagonal A A + a • shift (LinearMap.id : V →ₗ[K] V)) ^ k ≠ 0 :=
  full_matching hk ha hA hA hl (fun _ _ h => h) (fun _ => rfl)

end ReductiveReciprocity.JLCommutingShift
