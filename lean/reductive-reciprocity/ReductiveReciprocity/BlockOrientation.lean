import ReductiveReciprocity.Orientation
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.ToLin

/-! Determinants of simultaneous orthogonal centralizers on a finite sum of
inequivalent irreducible blocks. The operator N is included in the commutant.
This file makes no assertion about automorphic packets. -/

namespace ReductiveReciprocity.BlockOrientation

open Matrix Orientation

variable {K I : Type*} [Field K] {m n : ℕ}
abbrev Mat (K : Type*) (n : ℕ) := Matrix (Fin n) (Fin n) K

/-- Irreducibility for the displayed operators on a coordinate block. -/
def Irred (r : I → Mat K n) : Prop :=
  0 < n ∧ ∀ U : Submodule K (Fin n → K),
    (∀ g x, x ∈ U → (r g) *ᵥ x ∈ U) → U = ⊥ ∨ U = ⊤

/-- Equivalence uses a single map for the entire family. -/
def Equivalent (s : I → Mat K m) (r : I → Mat K n) : Prop :=
  ∃ e : (Fin m → K) ≃ₗ[K] (Fin n → K), ∀ g x, e (s g *ᵥ x) = r g *ᵥ e x

theorem bijective_of_ne_zero {s : I → Mat K m} {r : I → Mat K n}
    (hs : Irred s) (hr : Irred r) {T : Matrix (Fin n) (Fin m) K}
    (ht : ∀ g, T * s g = r g * T) (hne : T ≠ 0) :
    Function.Bijective (toLin' T) := by
  have h : ∀ g x, toLin' T (s g *ᵥ x) = r g *ᵥ toLin' T x := by
    intro g x
    rw [toLin'_apply, toLin'_apply, mulVec_mulVec, ht, mulVec_mulVec]
  have hn : toLin' T ≠ 0 := by
    intro hz
    exact hne (toLin'.injective (hz.trans (map_zero toLin').symm))
  have hk := (hs.2 (LinearMap.ker (toLin' T)) (by
    intro g x hx
    rw [LinearMap.mem_ker, h, LinearMap.mem_ker.mp hx, mulVec_zero])).resolve_right
      (fun htop => hn (LinearMap.ker_eq_top.mp htop))
  have hi := (hr.2 (LinearMap.range (toLin' T)) (by
    rintro g _ ⟨x, rfl⟩
    exact ⟨s g *ᵥ x, h g x⟩)).resolve_left
      (fun hbot => hn (LinearMap.range_eq_bot.mp hbot))
  exact ⟨LinearMap.ker_eq_bot.mp hk, LinearMap.range_eq_top.mp hi⟩

/-- Schur's scalar assertion, using a characteristic polynomial root. -/
theorem scalar_of_commutes [IsAlgClosed K] {r : I → Mat K n} (hr : Irred r)
    {T : Mat K n} (ht : ∀ g, T * r g = r g * T) :
    ∃ c : K, T = c • (1 : Mat K n) := by
  have hd : T.charpoly.degree ≠ 0 := by
    intro h
    have : T.charpoly.natDegree = 0 := by rw [Polynomial.natDegree, h]; rfl
    rw [charpoly_natDegree_eq_dim, Fintype.card_fin] at this
    exact hr.1.ne' this
  obtain ⟨c, hc⟩ := IsAlgClosed.exists_root T.charpoly hd
  have he : (c • (1 : Mat K n) - T).det = 0 := by
    change Polynomial.eval c T.charmatrix.det = 0 at hc
    rw [Matrix.eval_det, matPolyEquiv_charmatrix, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at hc
    simpa [Matrix.scalar_apply, Matrix.smul_one_eq_diagonal] using hc
  refine ⟨c, Eq.symm (sub_eq_zero.mp ?_)⟩
  by_contra h
  have hb := bijective_of_ne_zero hr hr (T := c • (1 : Mat K n) - T) (by
    intro g
    rw [sub_mul, mul_sub, Matrix.smul_mul, Matrix.mul_smul, one_mul, mul_one, ht]) h
  have hu : IsUnit (c • (1 : Mat K n) - T) := mulVec_injective_iff_isUnit.mp hb.1
  exact (isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det _).mp hu)) he


variable {B : Type*} {d : B → ℕ} [Fintype B] [DecidableEq B]

abbrev Index (d : B → ℕ) := Σ i, Fin (d i)
abbrev Total (K : Type*) (d : B → ℕ) := Matrix (Index d) (Index d) K

/-- Diagonal scalars on the blocks of a finite direct sum. -/
def scales (d : B → ℕ) (c : B → K) : Total K d :=
  diagonal fun p => c p.1

def block (X : Total K d) (i j : B) : Matrix (Fin (d i)) (Fin (d j)) K :=
  X.submatrix (fun a => ⟨i, a⟩) (fun b => ⟨j, b⟩)

theorem block_commutes {X : Total K d} {A : ∀ i, Mat K (d i)}
    (h : X * blockDiagonal' A = blockDiagonal' A * X) (i j : B) :
    block X i j * A j = A i * block X i j := by
  ext a b
  have h' := congrArg (fun Y : Total K d => Y ⟨i, a⟩ ⟨j, b⟩) h
  simp only [mul_apply, Fintype.sum_sigma] at h'
  rw [Fintype.sum_eq_single j, Fintype.sum_eq_single i] at h'
  · simpa only [blockDiagonal'_apply_eq, block, submatrix_apply, mul_apply] using h'
  · intro k hk
    exact Finset.sum_eq_zero fun x _ => by rw [blockDiagonal'_apply_ne _ _ _ hk.symm, zero_mul]
  · intro k hk
    exact Finset.sum_eq_zero fun x _ => by rw [blockDiagonal'_apply_ne _ _ _ hk, mul_zero]

variable {r : ∀ i, I → Mat K (d i)}

theorem scales_of_commutes [IsAlgClosed K]
    (irr : ∀ i, Irred (r i))
    (distinct : ∀ i j, i ≠ j → ¬ Equivalent (r j) (r i))
    {X : Total K d} (comm : ∀ g, X * blockDiagonal' (fun i => r i g) =
      blockDiagonal' (fun i => r i g) * X) :
    ∃ c : B → K, X = scales d c := by
  have diag := fun i => scalar_of_commutes (irr i) (T := block X i i)
    (fun g => block_commutes (comm g) i i)
  choose c hc using diag
  refine ⟨c, ?_⟩
  ext ⟨i, a⟩ ⟨j, b⟩
  by_cases e : i = j
  · subst j
    have hh := congrArg (fun Y : Mat K (d i) => Y a b) (hc i)
    simpa [block, scales, diagonal_apply, Matrix.one_apply, Matrix.smul_one_eq_diagonal] using hh
  · have hz : block X i j = 0 := by
      by_contra hn
      have hb := bijective_of_ne_zero (irr j) (irr i) (T := block X i j)
        (fun g => block_commutes (comm g) i j) hn
      refine distinct i j e ⟨LinearEquiv.ofBijective (toLin' (block X i j)) hb, ?_⟩
      intro g x
      change block X i j *ᵥ r j g *ᵥ x = r i g *ᵥ block X i j *ᵥ x
      rw [mulVec_mulVec, block_commutes (comm g), mulVec_mulVec]
    rw [scales, diagonal_apply_ne _ (fun h => e (congrArg Sigma.fst h))]
    exact congrArg (fun Y : Matrix (Fin (d i)) (Fin (d j)) K => Y a b) hz

theorem det_scales (d : B → ℕ) (c : B → K) :
    (scales d c).det = ∏ i, c i ^ d i := by
  rw [scales, det_diagonal, Fintype.prod_sigma]
  simp

variable {J N : ∀ i, Mat K (d i)}

/-- The existing intertwining predicate for an automorphism of the given data. -/
abbrev Centralizes (J : ∀ i, Mat K (d i)) (r : ∀ i, I → Mat K (d i))
    (N : ∀ i, Mat K (d i)) (X : Total K d) : Prop :=
  Intertwines (blockDiagonal' J) (fun g => blockDiagonal' (fun i => r i g))
    (fun g => blockDiagonal' (fun i => r i g)) (blockDiagonal' N) (blockDiagonal' N) X

theorem scales_commute (A : ∀ i, Mat K (d i)) (c : B → K) :
    scales d c * blockDiagonal' A = blockDiagonal' A * scales d c := by
  ext ⟨i, a⟩ ⟨j, b⟩
  rw [scales, diagonal_mul, mul_diagonal]
  by_cases h : i = j
  · subst j
    exact mul_comm _ _
  · rw [blockDiagonal'_apply_ne _ _ _ h, mul_zero, zero_mul]

theorem centralizes_scales (J : ∀ i, Mat K (d i)) (r : ∀ i, I → Mat K (d i))
    (N : ∀ i, Mat K (d i)) {c : B → K} (hc : ∀ i, c i * c i = 1) :
    Centralizes J r N (scales d c) := by
  refine ⟨?_, fun g => scales_commute _ _, scales_commute _ _⟩
  have inv : scales d c * scales d c = 1 := by
    rw [scales, diagonal_mul_diagonal]
    simp only [hc, diagonal_one]
  rw [show (scales d c)ᵀ = scales d c from diagonal_transpose _,
    scales_commute, Matrix.mul_assoc, inv, mul_one]

theorem sign_of_isometry {c : B → K} (hJ : ∀ i, J i ≠ 0)
    (form : (scales d c)ᵀ * blockDiagonal' J * scales d c = blockDiagonal' J) :
    ∀ i, c i * c i = 1 := by
  intro i
  by_contra h
  apply hJ i
  ext a b
  have e := congrArg (fun X : Total K d => X ⟨i,a⟩ ⟨i,b⟩) form
  simp only [scales, diagonal_transpose, mul_diagonal, diagonal_mul,
    blockDiagonal'_apply_eq] at e
  have eq : (c i * c i - 1) * (J i) a b = 0 := by
    rw [sub_mul, one_mul, mul_assoc, mul_comm (c i) ((J i) a b), ← mul_assoc, e, sub_self]
  exact (mul_eq_zero.mp eq).resolve_left (sub_ne_zero.mpr h)

/-- Over an algebraically closed field the full simultaneous centralizer
consists exactly of independent block signs. The action alone is assumed
irreducible on each summand. Monodromy can be any block preserving operator. -/
theorem centralizes_iff [IsAlgClosed K] (hJ : ∀ i, J i ≠ 0)
    (irr : ∀ i, Irred (r i))
    (distinct : ∀ i j, i ≠ j → ¬ Equivalent (r j) (r i)) {X : Total K d} :
    Centralizes J r N X ↔
      ∃ c : B → K, (∀ i, c i * c i = 1) ∧ X = scales d c := by
  constructor
  · intro h
    obtain ⟨c, rfl⟩ := scales_of_commutes irr distinct h.action
    exact ⟨c, sign_of_isometry hJ h.form, rfl⟩
  · rintro ⟨c, hc, rfl⟩
    exact centralizes_scales _ _ _ hc

theorem det_one_of_even {c : B → K} (hc : ∀ i, c i * c i = 1)
    (even : ∀ i, Even (d i)) : (scales d c).det = 1 := by
  rw [det_scales]
  apply Finset.prod_eq_one
  intro i _
  rcases mul_self_eq_one_iff.mp (hc i) with hi | hi
  · rw [hi, one_pow]
  · rw [hi, (even i).neg_one_pow]

/-- Changing the sign of one odd block is a witness, even with N present. -/
theorem reverse_of_odd (J : ∀ i, Mat K (d i)) (r : ∀ i, I → Mat K (d i))
    (N : ∀ i, Mat K (d i)) {j : B} (hj : Odd (d j)) :
    ∃ X, Centralizes J r N X ∧ X.det = -1 := by
  let c : B → K := fun i => if i = j then -1 else 1
  refine ⟨scales d c, centralizes_scales _ _ _ ?_, ?_⟩
  · intro i
    unfold c
    split <;> simp
  · rw [det_scales, Fintype.prod_eq_single j]
    · simp [c, hj.neg_one_pow]
    · intro i h
      simp [c, h]

/-- Even total dimension alone does not force the determinant to be positive.
What matters is the dimension of each irreducible orthogonal summand. -/
theorem reversing_iff_odd [IsAlgClosed K] [CharZero K] (hJ : ∀ i, J i ≠ 0)
    (irr : ∀ i, Irred (r i))
    (distinct : ∀ i j, i ≠ j → ¬ Equivalent (r j) (r i)) (N : ∀ i, Mat K (d i)) :
    (∃ X, Centralizes J r N X ∧ X.det = -1) ↔ ∃ j, Odd (d j) := by
  constructor
  · rintro ⟨X, hx, hd⟩
    obtain ⟨c, hc, rfl⟩ := (centralizes_iff hJ irr distinct).mp hx
    by_contra hn
    have even : ∀ i, Even (d i) :=
      fun i => Nat.not_odd_iff_even.mp (fun hi => hn ⟨i, hi⟩)
    exact ((neg_ne_self K K).mpr one_ne_zero) (hd.symm.trans (det_one_of_even hc even))
  · rintro ⟨j, hj⟩
    exact reverse_of_odd _ _ _ hj

section Composition

variable {D : Type*} [Fintype D] [DecidableEq D]
    {A T : Matrix D D K} {P Q : I → Matrix D D K} {L M : Matrix D D K}

/-- An improper intertwiner can be replaced by a proper one precisely when
its source admits an improper commuting isometry. -/
theorem proper_iff_centralizer (hT : Intertwines A P Q L M T) (dt : T.det = -1) :
    (∃ Y, Intertwines A P Q L M Y ∧ Y.det = 1) ↔
      ∃ Z, Intertwines A P P L L Z ∧ Z.det = -1 := by
  constructor
  · rintro ⟨Y, hy, dy⟩
    have unit : IsUnit Y.det := dy.symm ▸ isUnit_one
    let Z := Y⁻¹ * T
    have yz : Y * Z = T := Matrix.mul_nonsing_inv_cancel_left Y T unit
    have eq (R S : Matrix D D K) (a : T * R = S * T) (b : Y * R = S * Y) :
        Z * R = R * Z := by
      have h : Y * (Z * R) = Y * (R * Z) := by
        rw [← Matrix.mul_assoc, yz, a, ← Matrix.mul_assoc, b, Matrix.mul_assoc, yz]
      simpa only [Matrix.nonsing_inv_mul_cancel_left _ _ unit] using
        congrArg (fun W => Y⁻¹ * W) h
    refine ⟨Z, ⟨?_, fun g => eq _ _ (hT.action g) (hy.action g),
      eq _ _ hT.monodromy hy.monodromy⟩, ?_⟩
    · calc
        Zᵀ * A * Z = Zᵀ * (Yᵀ * A * Y) * Z := by rw [hy.form]
        _ = (Y * Z)ᵀ * A * (Y * Z) := by simp only [transpose_mul, Matrix.mul_assoc]
        _ = A := by rw [yz, hT.form]
    · have e := congrArg Matrix.det yz
      rwa [det_mul, dy, one_mul, dt] at e
  · rintro ⟨Z, hz, dz⟩
    refine ⟨T * Z, ⟨?_, ?_, ?_⟩, by rw [det_mul, dt, dz, neg_mul_neg, one_mul]⟩
    · calc
        (T * Z)ᵀ * A * (T * Z) = Zᵀ * (Tᵀ * A * T) * Z := by
          simp only [transpose_mul, Matrix.mul_assoc]
        _ = A := by rw [hT.form, hz.form]
    · intro g
      rw [Matrix.mul_assoc, hz.action, ← Matrix.mul_assoc, hT.action, Matrix.mul_assoc]
    · rw [Matrix.mul_assoc, hz.monodromy, ← Matrix.mul_assoc, hT.monodromy, Matrix.mul_assoc]
end Composition

/-- The two determinant classes of intertwiners coincide modulo the source
centralizer exactly when an odd summand is present. -/
theorem proper_iff_odd [IsAlgClosed K] [CharZero K] (hJ : ∀ i, J i ≠ 0)
    (irr : ∀ i, Irred (r i))
    (distinct : ∀ i j, i ≠ j → ¬ Equivalent (r j) (r i))
    {s : I → Total K d} {M T : Total K d}
    (ht : Intertwines (blockDiagonal' J) (fun g => blockDiagonal' (fun i => r i g))
      s (blockDiagonal' N) M T) (dt : T.det = -1) :
    (∃ Y, Intertwines (blockDiagonal' J) (fun g => blockDiagonal' (fun i => r i g))
      s (blockDiagonal' N) M Y ∧ Y.det = 1) ↔ ∃ i, Odd (d i) :=
  (proper_iff_centralizer ht dt).trans (reversing_iff_odd hJ irr distinct N)

end ReductiveReciprocity.BlockOrientation
