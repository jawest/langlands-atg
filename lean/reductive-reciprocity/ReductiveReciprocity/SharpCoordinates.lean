import ReductiveReciprocity.HalfWedge

/-!
# Alternating functionals on the kernel and symplectic coordinates
-/

namespace ReductiveReciprocity.PrimePower.Sharp

noncomputable section

open Module Alternating Lifting

variable {K : Type*} [Field K] {d : ℕ}

/-- Recover skew entries from increasing pairs, with zero diagonal. -/
def entry (z : Wedge K d) (i j : Fin d) : K :=
  if h : i < j then z ⟨(i,j),h⟩ else if h : j < i then -z ⟨(j,i),h⟩ else 0

theorem entry_add (z w : Wedge K d) (i j : Fin d) :
    entry (z + w) i j = entry z i j + entry w i j := by
  unfold entry
  split_ifs <;> simp
  abel

theorem entry_half (x y : Vec K d) (i j : Fin d) :
    entry (half x y) i j = (2 : K)⁻¹ * (x i * y j - y i * x j) := by
  unfold entry
  rcases lt_trichotomy i j with h | rfl | h
  · rw [dif_pos h]
    unfold half
    ring
  · simp [mul_comm]
  · rw [dif_neg (not_lt.mpr h.le), dif_pos h]
    unfold half
    ring

/-- The exterior-square functional of B. The half compensates for summing
both orders of a pair. -/
def pairing (B : Forms K (Vec K d)) (z : Wedge K d) : K :=
  (2 : K)⁻¹ * ∑ i, ∑ j, entry z i j *
    B.val (Pi.basisFun K (Fin d) i) (Pi.basisFun K (Fin d) j)

theorem pairing_add (B : Forms K (Vec K d)) (z w : Wedge K d) :
    pairing B (z + w) = pairing B z + pairing B w := by
  simp only [pairing, entry_add, add_mul, Finset.sum_add_distrib, mul_add]

theorem pairing_zero (B : Forms K (Vec K d)) : pairing B 0 = 0 :=
  (AddMonoidHom.mk' (pairing B) (pairing_add B)).map_zero

theorem basis_expansion (B : Forms K (Vec K d)) (x y : Vec K d) :
    ∑ i, ∑ j, x i * y j *
      B.val (Pi.basisFun K (Fin d) i) (Pi.basisFun K (Fin d) j) = B.val x y := by
  let b := Pi.basisFun K (Fin d)
  have he : (∑ i, x i • b i) = x := by simpa [b, Pi.basisFun_repr] using b.sum_repr x
  have hf : (∑ j, y j • b j) = y := by simpa [b, Pi.basisFun_repr] using b.sum_repr y
  have hm := congrArg₂ (fun u v => B.val u v) he hf
  rw [Finset.sum_comm]
  simpa only [b, map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply,
    smul_eq_mul, Finset.mul_sum, mul_assoc, mul_left_comm] using hm

theorem pairing_half (h2 : (2 : K) ≠ 0) (B : Forms K (Vec K d)) (x y : Vec K d) :
    pairing B (half x y) = (2 : K)⁻¹ * B.val x y := by
  unfold pairing
  congr 1
  simp only [entry_half, mul_assoc (2 : K)⁻¹, sub_mul, ← Finset.mul_sum,
    Finset.sum_sub_distrib, basis_expansion]
  rw [← B.property.1.neg x y, sub_neg_eq_add, ← two_mul, inv_mul_cancel_left₀ h2]

theorem pairing_wedge (h2 : (2 : K) ≠ 0) (B : Forms K (Vec K d)) (x y : Vec K d) :
    pairing B (alternatingCoords x y) = B.val x y := by
  have hs := pairing_add B (alternatingCoords x y) (half y x)
  rw [← half_difference h2, sub_add_cancel, pairing_half h2, pairing_half h2,
    ← B.property.1.neg x y] at hs
  rw [← half_difference h2, eq_sub_iff_add_eq.mpr hs.symm, ← mul_sub,
    sub_neg_eq_add, ← two_mul, inv_mul_cancel_left₀ h2]

section Polarization

variable {r : ℕ} {E : Type*} [AddCommGroup E] [Module K E]

def dot (x y : Vec K r) := ∑ i, x i * y i

theorem dot_left (x y z : Vec K r) : dot (x + y) z = dot x z + dot y z := by
  simp [dot, add_mul, Finset.sum_add_distrib]

theorem dot_right (x y z : Vec K r) : dot x (y + z) = dot x y + dot x z := by
  simp [dot, mul_add, Finset.sum_add_distrib]

theorem dot_symm (x y : Vec K r) : dot x y = dot y x := by
  simp [dot, mul_comm]

def prepend (f : Dual K E) (g : E →ₗ[K] Vec K r) : E →ₗ[K] Vec K (r+1) where
  toFun x := Fin.cons (f x) (g x)
  map_add' x y := by
    funext i
    cases i using Fin.cases <;> simp
  map_smul' c x := by
    funext i
    cases i using Fin.cases <;> simp

theorem dot_prepend (f f' : Dual K E) (g g' : E →ₗ[K] Vec K r) (x y : E) :
    dot (prepend f g x) (prepend f' g' y) = f x * f' y + dot (g x) (g' y) := by
  unfold dot
  rw [Fin.sum_univ_succ]
  simp [prepend]

/-- A pair of linear coordinate maps with the ordered symplectic form. -/
def Polarized (r : ℕ) (B : E →ₗ[K] E →ₗ[K] K) : Prop :=
  ∃ u v : E →ₗ[K] Vec K r, ∀ x y,
    B x y = dot (u x) (v y) - dot (v x) (u y)

theorem polar_border (b : Dual K E) (C : E →ₗ[K] E →ₗ[K] K) (h : Polarized r C) :
    Polarized (r+1) (border b C) := by
  obtain ⟨u,v,h⟩ := h
  let tail : K × K × E →ₗ[K] E :=
    (LinearMap.snd K K E).comp (LinearMap.snd K K (K × E))
  let f : Dual K (K × K × E) := LinearMap.fst K K (K × E) - b.comp tail
  let g : Dual K (K × K × E) :=
    (LinearMap.fst K K E).comp (LinearMap.snd K K (K × E))
  refine ⟨prepend f (u.comp tail), prepend g (v.comp tail), ?_⟩
  rintro ⟨a,t,x⟩ ⟨c,s,y⟩
  rw [dot_prepend, dot_prepend, border_apply, h]
  change _ = ((a - b x) * s + dot (u x) (v y)) - (t * (c - b y) + dot (v x) (u y))
  ring

theorem polar_transport {U : Type*} [AddCommGroup U] [Module K U]
    (e : E ≃ₗ[K] U) (B : Forms K U) (h : Polarized r (pull e B).val) :
    Polarized r B.val := by
  obtain ⟨u,v,h⟩ := h
  refine ⟨u.comp e.symm.toLinearMap, v.comp e.symm.toLinearMap, fun x y => ?_⟩
  simpa only [pull_apply, LinearEquiv.apply_symm_apply, LinearMap.comp_apply,
    LinearEquiv.coe_coe] using h (e.symm x) (e.symm y)

end Polarization

/-- Split off a normalized plane and recurse, in the same coordinates as
the finite cardinality proof. -/
theorem polar_exists {F : Type} [Field F] (r : ℕ) (E : Type) [AddCommGroup E]
    [Module F E] [FiniteDimensional F E] (hd : finrank F E = 2*r)
    (B : Forms F E) : Polarized r B.val := by
  induction r generalizing E with
  | zero =>
    have he : Subsingleton E := finrank_zero_iff.mp (by simpa using hd)
    refine ⟨0,0,fun x y => ?_⟩
    rw [he.elim x 0]
    simp
  | succ r ih =>
    let U := Vec F (2*r)
    let W := Vec F (2*r+1)
    have hd' : finrank F (F × W) = finrank F E := by
      rw [finrank_prod, finrank_self, hd]
      simp only [W, Vec, finrank_fin_fun]
      ring
    let e := LinearEquiv.ofFinrankEq (F × W) E hd'
    let D := pull e B
    let f := firstRow D
    have hw : finrank F W = 1 + finrank F U := by
      simp only [W, U, Vec, finrank_fin_fun]
      ring
    obtain ⟨a, ha⟩ := split_row hw f.val f.property
    let l := (LinearEquiv.refl F F).prodCongr a
    have hb : ∀ x : F × U, (pull l D).val (1,0,0) (0,x) = x.1 := by
      intro x
      change D.val (1,a 0) (0,a x) = x.1
      rw [map_zero]
      exact ha x
    let A : Normalized F U := ⟨pull l D,hb⟩
    have hc : Polarized r (tailForm A) :=
      ih U (by simp [U, Vec]) ⟨tailForm A,tail_alt A,tail_nondegenerate A⟩
    have hf := polar_border (crossTerm A) (tailForm A) hc
    rw [recover_border A] at hf
    exact polar_transport e B (polar_transport l D hf)


end

end ReductiveReciprocity.PrimePower.Sharp
