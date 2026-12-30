import ReductiveReciprocity.AlternatingSpan
import Mathlib.Data.Matrix.Basis

/-!
# Scalar characters of simultaneous projective lifts

The kernel of the common quotient may be noncentral. Only the
projectivizations of the linear lifts are prescribed, up to conjugacy.
The commutator convention is X * Y * X⁻¹ * Y⁻¹.
-/

namespace ReductiveReciprocity.PrimePower.Lifting

noncomputable section

open Module Alternating

variable {K I : Type*} [Field K] [Fintype I] [DecidableEq I]

/-- Schur's conclusion for the trace basis. A matrix commuting linearly with
every translation representative is scalar. No algebraic closure is needed. -/
theorem trace_commutant {J : Type*} [Fintype J] [Nonempty J]
    (A : J → (Matrix I I K)ˣ) (hn : (Fintype.card I : K) ≠ 0)
    (size : Fintype.card J = Fintype.card I ^ 2) (off : OrthogonalTraces A)
    (D : Matrix I I K) (hc : ∀ j, (A j).val * D = D * (A j).val) :
    ∃ a : K, D = a • (1 : Matrix I I K) := by
  have hall (X : Matrix I I K) : X * D = D * X := by
    rw [matrix_reconstruct A hn size off X, Matrix.sum_mul, Matrix.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by rw [Matrix.smul_mul, Matrix.mul_smul, hc j]
  obtain ⟨a, ha⟩ := Matrix.mem_range_scalar_of_commute_stdBasisMatrix
    (M := D) (fun i j _ => hall (Matrix.stdBasisMatrix i j 1))
  refine ⟨a, ?_⟩
  rw [← ha, Matrix.scalar_apply]
  ext i j
  by_cases h : i = j <;> simp [h, Matrix.one_apply]

/-- Two representatives of the same projective element differ by a scalar. -/
theorem scalar_ratio {X Y : (Matrix I I K)ˣ} (h : project I K X = project I K Y) :
    ∃ a : Kˣ, X.val = a.val • Y.val := by
  have hm : X / Y ∈ scalarUnits I K := QuotientGroup.eq_iff_div_mem.mp h
  obtain ⟨a, ha, he⟩ := hm
  refine ⟨Units.mk0 a ha, ?_⟩
  have eq := congrArg Units.val (div_mul_cancel X Y)
  rw [Units.val_mul, he, Matrix.smul_mul, one_mul] at eq
  exact eq.symm

omit [Fintype I] in
theorem scalar_unique [Nonempty I] {a b : Kˣ}
    (h : a.val • (1 : Matrix I I K) = b.val • (1 : Matrix I I K)) : a = b := by
  obtain ⟨i⟩ := ‹Nonempty I›
  apply Units.ext
  simpa using congrArg (fun X : Matrix I I K => X i i) h

section Restriction

variable {T P : Type*} [Group T] [Group P]

/-- A prescribed projectivization up to one simultaneous target conjugacy.
The quotient map and its domain are fixed. -/
def Lifts (q : T →* P) (ρ : P →* Projective I K)
    (R : T →* (Matrix I I K)ˣ) : Prop :=
  ∃ u : Projective I K, ∀ x, project I K (R x) = u * ρ (q x) * u⁻¹

/-- Restriction to the kernel is a unique scalar character, even when the
kernel is not central and the linear lift is reducible. -/
theorem kernel_character [Nonempty I] {q : T →* P} {ρ : P →* Projective I K}
    {R : T →* (Matrix I I K)ˣ} (h : Lifts q ρ R) :
    ∃! χ : q.ker →* Kˣ, ∀ n : q.ker,
      (R n.val).val = (χ n).val • (1 : Matrix I I K) := by
  obtain ⟨u, hu⟩ := h
  have hs (n : q.ker) : ∃ a : Kˣ, (R n.val).val = a.val • (1 : Matrix I I K) := by
    have ht : project I K (R n.val) = project I K 1 := by
      rw [hu, MonoidHom.mem_ker.mp n.property, map_one, mul_one, mul_inv_cancel, map_one]
    exact scalar_ratio ht
  choose c hc using hs
  have h1 : c 1 = 1 := by
    apply scalar_unique (I := I)
    rw [← hc]
    simp
  have hm (m n : q.ker) : c (m * n) = c m * c n := by
    apply scalar_unique (I := I)
    rw [← hc, Subgroup.coe_mul, map_mul, Units.val_mul, hc m, hc n,
      Matrix.smul_mul, one_mul, Units.val_mul, mul_smul]
  let χ : q.ker →* Kˣ := ⟨⟨c, h1⟩, hm⟩
  refine ⟨χ, hc, ?_⟩
  intro ψ hψ
  apply MonoidHom.ext
  intro n
  exact scalar_unique ((hψ n).symm.trans (hc n))

/-- Conjugation in T fixes the scalar character, without centrality of its domain. -/
theorem character_invariant {q : T →* P} {R : T →* (Matrix I I K)ˣ} [Nonempty I]
    (χ : q.ker →* Kˣ)
    (hχ : ∀ n : q.ker, (R n.val).val = (χ n).val • (1 : Matrix I I K))
    (x : T) (n m : q.ker) (hm : m.val = x * n.val * x⁻¹) : χ m = χ n := by
  apply scalar_unique (I := I)
  rw [← hχ, hm, map_mul, map_mul, map_inv, Units.val_mul, Units.val_mul, hχ n,
    Matrix.mul_smul, mul_one, Matrix.smul_mul, Units.mul_inv]

end Restriction

/-- Linear Weyl relation with the ordered commutator sign. -/
def Weyl (a : Kˣ) (X Y : (Matrix I I K)ˣ) : Prop :=
  X.val * Y.val = a.val • (Y.val * X.val)

theorem weyl_iff_commutator (a : Kˣ) (X Y : (Matrix I I K)ˣ) :
    Weyl a X Y ↔ (X * Y * X⁻¹ * Y⁻¹).val = a.val • (1 : Matrix I I K) := by
  constructor
  · intro h
    unfold Weyl at h
    rw [Units.val_mul, Units.val_mul, Units.val_mul, h, Matrix.smul_mul,
      Matrix.smul_mul, mul_assoc Y.val X.val, Units.mul_inv, mul_one, Units.mul_inv]
  · intro h
    have he := congrArg Units.val (show X * Y * X⁻¹ * Y⁻¹ * Y * X = X * Y by
      rw [inv_mul_cancel_right, inv_mul_cancel_right])
    rw [Units.val_mul, Units.val_mul, h, Matrix.smul_mul, one_mul,
      Matrix.smul_mul, Units.val_mul] at he
    exact he.symm

/-- Changing either matrix representative leaves the scalar commutator unchanged. -/
theorem weyl_representatives {a : Kˣ} {X Y U V : (Matrix I I K)ˣ}
    (h : Weyl a X Y) (hu : project I K U = project I K X)
    (hv : project I K V = project I K Y) : Weyl a U V := by
  obtain ⟨b, hb⟩ := scalar_ratio hu
  obtain ⟨c, hc⟩ := scalar_ratio hv
  unfold Weyl at h ⊢
  rw [hb, hc, Matrix.smul_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_smul,
    h, ← mul_smul, ← mul_smul, ← mul_smul, ← mul_smul]
  congr 1
  ring

theorem weyl_conjugate {a : Kˣ} {X Y : (Matrix I I K)ˣ}
    (h : Weyl a X Y) (g : (Matrix I I K)ˣ) :
    Weyl a (g * X * g⁻¹) (g * Y * g⁻¹) := by
  have he (U V : (Matrix I I K)ˣ) :
      (g * U * g⁻¹).val * (g * V * g⁻¹).val =
        g.val * (U.val * V.val) * (g⁻¹).val := by
    have hh : g * U * g⁻¹ * (g * V * g⁻¹) = g * (U * V) * g⁻¹ := by
      simp only [mul_assoc, inv_mul_cancel_left]
    exact congrArg Units.val hh
  unfold Weyl at h ⊢
  rw [he, he, h, Matrix.mul_smul, Matrix.smul_mul]

/-- Pairing defined by one choice of representatives downstairs. -/
def ScalarPair (a : Kˣ) (x y : Projective I K) : Prop :=
  ∃ X Y : (Matrix I I K)ˣ, project I K X = x ∧ project I K Y = y ∧ Weyl a X Y

theorem lift_pair {T P : Type*} [Group T] [Group P]
    {q : T →* P} {ρ : P →* Projective I K} {R : T →* (Matrix I I K)ˣ}
    (h : Lifts q ρ R) {a : Kˣ} (x y : T)
    (hp : ScalarPair a (ρ (q x)) (ρ (q y))) :
    (R (x * y * x⁻¹ * y⁻¹)).val = a.val • (1 : Matrix I I K) := by
  obtain ⟨X, Y, hx, hy, hw⟩ := hp
  obtain ⟨u, hu⟩ := h
  obtain ⟨g, rfl⟩ := project_surjective u
  rw [map_mul, map_mul, map_mul, map_inv, map_inv, ← weyl_iff_commutator]
  exact weyl_representatives (weyl_conjugate hw g)
    (by rw [hu, map_mul, map_mul, map_inv, hx])
    (by rw [hu, map_mul, map_mul, map_inv, hy])

section Simultaneous

variable {T P : Type*} [Group T] [Group P] [Nonempty I]
variable {p : ℕ} [Fact p.Prime] {E : Type*} [AddCommGroup E] [Module (ZMod p) E]

/-- The projective restriction has commutator form B on the fixed translation domain.
One may choose different matrix representatives for different pairs. -/
def HasForm (v : Multiplicative E →* P) (phase : ZMod p → Kˣ)
    (ρ : P →* Projective I K) (B : Forms (ZMod p) E) : Prop :=
  ∀ x y : E, ScalarPair (phase (B.val x y))
    (ρ (v (Multiplicative.ofAdd x))) (ρ (v (Multiplicative.ofAdd y)))

/-- Every lift of a pair of translations has the same commutator value under
the kernel character. The element of the kernel itself may change. -/
theorem commutator_value {q : T →* P} {v : Multiplicative E →* P}
    {phase : ZMod p → Kˣ} {ρ : P →* Projective I K} {B : Forms (ZMod p) E}
    (form : HasForm v phase ρ B) {R : T →* (Matrix I I K)ˣ} (lift : Lifts q ρ R)
    {χ : q.ker →* Kˣ}
    (hχ : ∀ n : q.ker, (R n.val).val = (χ n).val • (1 : Matrix I I K))
    (x y : E) (s t : T) (hs : q s = v (Multiplicative.ofAdd x))
    (ht : q t = v (Multiplicative.ofAdd y))
    (n : q.ker) (hn : n.val = s * t * s⁻¹ * t⁻¹) :
    χ n = phase (B.val x y) := by
  apply scalar_unique (I := I)
  rw [← hχ, hn]
  apply lift_pair lift
  rw [hs, ht]
  exact form x y

/-- Common witnesses in the kernel come from lifts of translations, independently
of B. The witnesses exist before a choice of basis is made. -/
theorem extract_characters (q : T →* P) (hq : Function.Surjective q)
    (v : Multiplicative E →* P) (phase : ZMod p → Kˣ)
    (ρ : Forms (ZMod p) E → P →* Projective I K)
    (forms : ∀ B, HasForm v phase (ρ B) B)
    (R : Forms (ZMod p) E → T →* (Matrix I I K)ˣ)
    (lifts : ∀ B, Lifts q (ρ B) (R B)) :
    ∃ χ : Forms (ZMod p) E → q.ker →* Kˣ,
      (∀ B (n : q.ker), (R B n.val).val = (χ B n).val • (1 : Matrix I I K)) ∧
      ∀ x y : E, ∃ n : q.ker, ∀ B, χ B n = phase (B.val x y) := by
  choose χ hχ using fun B => (kernel_character (lifts B)).exists
  refine ⟨χ, hχ, ?_⟩
  intro x y
  obtain ⟨s, hs⟩ := hq (v (Multiplicative.ofAdd x))
  obtain ⟨t, ht⟩ := hq (v (Multiplicative.ofAdd y))
  have hc : Commute (q s) (q t) := by
    show q s * q t = q t * q s
    rw [hs, ht, ← map_mul v, ← map_mul v, mul_comm]
  have hm : s * t * s⁻¹ * t⁻¹ ∈ q.ker := by
    rw [MonoidHom.mem_ker, map_mul, map_mul, map_mul, map_inv, map_inv,
      hc.mul_inv_cancel, mul_inv_cancel]
  exact ⟨⟨_, hm⟩, fun B =>
    commutator_value (forms B) (lifts B) (hχ B) x y s t hs ht _ rfl⟩

/-- Actual simultaneous projective lifts imply the finite kernel bound.
Only a common quotient and the prescribed projective commutator labels are needed.
In particular no kernel characters or simultaneous kernel witnesses are inputs. -/
theorem simultaneous_lower_bound [FiniteDimensional (ZMod p) E]
    (h2 : (2 : ZMod p) ≠ 0) (r : ℕ) (dim : finrank (ZMod p) E = 2 * r)
    (q : T →* P) [Finite q.ker] (hq : Function.Surjective q)
    (v : Multiplicative E →* P) (phase : ZMod p → Kˣ)
    (hi : Function.Injective phase) (hzero : phase 0 = 1)
    (hadd : ∀ a b, phase (a + b) = phase a * phase b)
    (ρ : Forms (ZMod p) E → P →* Projective I K)
    (forms : ∀ B, HasForm v phase (ρ B) B)
    (lifts : ∀ B, ∃ R : T →* (Matrix I I K)ˣ, Lifts q (ρ B) R) :
    p ^ (2 * r).choose 2 ≤ Nat.card q.ker := by
  choose R hR using lifts
  obtain ⟨χ, _, hχ⟩ := extract_characters q hq v phase ρ forms R hR
  exact kernel_lower_bound h2 r dim phase hi hzero hadd χ
    (fun i j _ => hχ (finBasis (ZMod p) E i) (finBasis (ZMod p) E j))

end Simultaneous

section Centralizers

/-- A nonzero trace forces any scalar discrepancy under conjugacy to vanish. -/
theorem commute_of_trace {X D : (Matrix I I K)ˣ}
    (hc : Commute (project I K X) (project I K D)) (ht : Matrix.trace D.val ≠ 0) :
    X.val * D.val = D.val * X.val := by
  have he : project I K (X * D * X⁻¹) = project I K D := by
    rw [map_mul, map_mul, map_inv, hc.mul_inv_cancel]
  obtain ⟨a, ha⟩ := scalar_ratio he
  have htr := congrArg Matrix.trace ha
  rw [Units.val_mul, Units.val_mul, Matrix.trace_mul_cycle, Units.inv_mul, one_mul,
    Matrix.trace_smul, smul_eq_mul] at htr
  have h1 : a.val = 1 :=
    mul_right_cancel₀ ht (htr.symm.trans (one_mul _).symm)
  rw [h1, one_smul] at ha
  exact congrArg Units.val (mul_inv_eq_iff_eq_mul.mp (Units.ext ha))

variable [Nonempty I]

/-- For a projectively commuting trace basis the projective centralizer
consists exactly of the represented translation classes. -/
theorem projective_centralizer {J : Type*} [Fintype J] [Nonempty J]
    (A : J → (Matrix I I K)ˣ) (hn : (Fintype.card I : K) ≠ 0)
    (size : Fintype.card J = Fintype.card I ^ 2) (off : OrthogonalTraces A)
    (ab : ∀ i j, Commute (project I K (A i)) (project I K (A j)))
    (u : Projective I K) :
    (∀ j, Commute u (project I K (A j))) ↔ ∃ i, u = project I K (A i) := by
  constructor
  · intro hu
    obtain ⟨U, rfl⟩ := project_surjective u
    have hex : ∃ i, Matrix.trace (U.val * ((A i)⁻¹).val) ≠ 0 := by
      by_contra! hall
      apply U.ne_zero
      exact (matrix_reconstruct A hn size off U.val).trans (by simp [hall])
    obtain ⟨i, hi⟩ := hex
    let D := U * (A i)⁻¹
    have hc (j : J) : (A j).val * D.val = D.val * (A j).val := by
      apply commute_of_trace _ hi
      change Commute (project I K (A j)) (project I K (U * (A i)⁻¹))
      rw [map_mul, map_inv]
      exact ((hu j).mul_left (ab i j).inv_left).symm
    obtain ⟨a, ha⟩ := trace_commutant A hn size off D.val hc
    have h := project_scalar (X := D) ha
    unfold D at h
    rw [map_mul, map_inv, mul_inv_eq_one] at h
    exact ⟨i, h⟩
  · rintro ⟨i, rfl⟩ j
    exact ab i j

/-- Inversion eliminates the remaining projective centralizer on the odd
translation space. The conclusion already holds on the displayed generators. -/
theorem inversion_centralizer {p : ℕ} [Fact p.Prime] (h2 : (2 : ZMod p) ≠ 0)
    {E : Type*} [AddCommGroup E] [Module (ZMod p) E] [Fintype E]
    (A : E → (Matrix I I K)ˣ) (hn : (Fintype.card I : K) ≠ 0)
    (size : Fintype.card E = Fintype.card I ^ 2) (off : OrthogonalTraces A)
    (ab : ∀ i j, Commute (project I K (A i)) (project I K (A j)))
    (h0 : project I K (A 0) = 1)
    (t : Projective I K)
    (ht : ∀ i, t * project I K (A i) * t⁻¹ = project I K (A (-i)))
    (u : Projective I K) (hu : ∀ i, Commute u (project I K (A i)))
    (hut : Commute u t) : u = 1 := by
  obtain ⟨i, rfl⟩ := (projective_centralizer A hn size off ab u).mp hu
  have he := hut.symm.mul_inv_cancel.symm.trans (ht i)
  have hi : i = -i := by
    by_contra hne
    have hr : project I K (A i * (A (-i))⁻¹) = project I K 1 := by
      rw [map_mul, map_inv, he, mul_inv_cancel, map_one]
    have htrace : Matrix.trace (A i * (A (-i))⁻¹).val = 0 := off i (-i) hne
    exact hn (by simpa [Matrix.trace_one] using trace_zero_of_project_eq hr.symm htrace)
  have hz : (2 : ZMod p) • i = 0 := by
    rw [two_smul]
    exact eq_neg_iff_add_eq_zero.mp hi
  rw [(smul_eq_zero.mp hz).resolve_left h2]
  exact h0

end Centralizers

section FormTrace

variable {p : ℕ} [Fact p.Prime] {E P : Type*} [AddCommGroup E] [Module (ZMod p) E]
  [Group P] {v : Multiplicative E →* P} {phase : ZMod p → Kˣ}
  {ρ : P →* Projective I K} {B : Forms (ZMod p) E}

/-- A nonzero vector has nonzero pairing with some vector, so the trace of
any corresponding translation representative vanishes. -/
theorem trace_of_form (form : HasForm v phase ρ B) (hi : Function.Injective phase)
    (hzero : phase 0 = 1) (x : E) (hx : x ≠ 0) (X : (Matrix I I K)ˣ)
    (hX : project I K X = ρ (v (Multiplicative.ofAdd x))) :
    Matrix.trace X.val = 0 := by
  obtain ⟨y, hy⟩ : ∃ y, B.val x y ≠ 0 := by
    by_contra! h
    exact hx (B.property.2.1 x h)
  obtain ⟨U, Y, hu, _, hw⟩ := form x y
  have hw' := weyl_representatives hw (hX.trans hu.symm) (V := Y) rfl
  have ha : (phase (B.val x y)).val ≠ 1 := by
    intro he
    apply hy
    apply hi
    rw [hzero]
    exact Units.ext he
  unfold Weyl at hw'
  have he := congrArg (fun D : Matrix I I K => Matrix.trace (D * (Y⁻¹).val)) hw'
  change Matrix.trace (X.val * Y.val * (Y⁻¹).val) =
    Matrix.trace (((phase (B.val x y)).val • (Y.val * X.val)) * (Y⁻¹).val) at he
  rw [mul_assoc, Units.mul_inv, mul_one, Matrix.smul_mul, Matrix.trace_smul,
    Matrix.trace_mul_cycle, Units.inv_mul, one_mul, smul_eq_mul] at he
  by_contra hn
  exact ha (mul_right_cancel₀ hn (he.symm.trans (one_mul _).symm))

theorem orthogonal_of_form (form : HasForm v phase ρ B) (hi : Function.Injective phase)
    (hzero : phase 0 = 1) (A : E → (Matrix I I K)ˣ)
    (hA : ∀ x, project I K (A x) = ρ (v (Multiplicative.ofAdd x))) :
    OrthogonalTraces A := by
  intro x y hxy
  apply trace_of_form form hi hzero (x - y) (sub_ne_zero.mpr hxy) (A x * (A y)⁻¹)
  have he : Multiplicative.ofAdd (x - y) =
      Multiplicative.ofAdd x * (Multiplicative.ofAdd y)⁻¹ := by
    rw [sub_eq_add_neg]
    rfl
  rw [he, map_mul, map_inv, hA, hA, map_mul v, map_inv v, map_mul ρ, map_inv ρ]

/-- Projective Schur conclusion for the fixed-domain inversion extension.
Neither a trace condition nor a choice of representatives is an input. -/
theorem full_centralizer [Nonempty I] [Fintype E]
    (h2 : (2 : ZMod p) ≠ 0) (hn : (Fintype.card I : K) ≠ 0)
    (size : Fintype.card E = Fintype.card I ^ 2)
    (form : HasForm v phase ρ B) (hi : Function.Injective phase)
    (hzero : phase 0 = 1) (t : P)
    (ht : ∀ x : E, t * v (Multiplicative.ofAdd x) * t⁻¹ =
      v (Multiplicative.ofAdd (-x)))
    (u : Projective I K) (hu : ∀ g : P, Commute u (ρ g)) : u = 1 := by
  choose A hA using fun x : E => project_surjective (ρ (v (Multiplicative.ofAdd x)))
  have off := orthogonal_of_form form hi hzero A hA
  have ab (x y : E) : Commute (project I K (A x)) (project I K (A y)) := by
    show _ * _ = _ * _
    rw [hA, hA, ← map_mul ρ, ← map_mul ρ, ← map_mul v, ← map_mul v, mul_comm]
  have h0 : project I K (A 0) = 1 := by
    rw [hA]
    change ρ (v 1) = 1
    rw [map_one, map_one]
  apply inversion_centralizer h2 A hn size off ab h0 (ρ t) _ u _ (hu t)
  · intro x
    rw [hA, hA, ← map_inv ρ, ← map_mul ρ, ← map_mul ρ, ht]
  · intro x
    rw [hA]
    exact hu _

end FormTrace

end

end ReductiveReciprocity.PrimePower.Lifting
