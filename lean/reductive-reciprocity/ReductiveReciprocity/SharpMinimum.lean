import ReductiveReciprocity.Schrodinger

/-!
# Exact finite kernel minimum for simultaneous labelled lifts

The projective family downstairs and its common linear lifts upstairs are
both outputs. A prescribed family may also be transported by a separate
target conjugacy for each label.
-/

namespace ReductiveReciprocity.PrimePower.Sharp

noncomputable section

open Module Alternating Lifting

variable {p : ℕ} [Fact p.Prime] {K : Type*} [Field K]

theorem two_ne (hp : 2 < p) : (2 : ZMod p) ≠ 0 := by
  intro h
  have hd : p ∣ 2 := (ZMod.natCast_zmod_eq_zero_iff_dvd 2 p).mp (by simpa using h)
  exact Nat.not_dvd_of_pos_of_lt (by decide) hp hd

def rootPhase (p : ℕ) [Fact p.Prime] (ζ : Kˣ) (a : ZMod p) := ζ ^ a.val

theorem rootPhase_zero (ζ : Kˣ) : rootPhase p ζ 0 = 1 := by
  simp [rootPhase]

theorem rootPhase_add (ζ : Kˣ) (hz : orderOf ζ = p) (a b : ZMod p) :
    rootPhase p ζ (a+b) = rootPhase p ζ a * rootPhase p ζ b := by
  unfold rootPhase
  rw [ZMod.val_add, ← pow_add]
  simpa only [hz] using pow_mod_orderOf ζ (a.val+b.val)

theorem rootPhase_injective (ζ : Kˣ) (hz : orderOf ζ = p) :
    Function.Injective (rootPhase p ζ) := by
  intro a b h
  apply ZMod.val_injective
  have ha : a.val < orderOf ζ := by rw [hz]; exact ZMod.val_lt a
  have hb : b.val < orderOf ζ := by rw [hz]; exact ZMod.val_lt b
  exact pow_injOn_Iio_orderOf ha hb h

theorem degree (p r : ℕ) [Fact p.Prime] :
    Fintype.card (Vec (ZMod p) r) = p ^ r := by
  rw [Fintype.card_fun, ZMod.card, Fintype.card_fin]

theorem translation_injective (p d : ℕ) [Fact p.Prime] :
    Function.Injective (translation (ZMod p) d) := by
  intro x y h
  exact congrArg Base.x h

theorem base_card (p d : ℕ) [Fact p.Prime] :
    Nat.card (Base (ZMod p) d) = p ^ d * 2 := by
  let e : Base (ZMod p) d ≃ Vec (ZMod p) d × Bool :=
    ⟨fun g => (g.x,g.b), fun t => ⟨t.1,t.2⟩, fun _ => rfl, fun _ => rfl⟩
  rw [Nat.card_congr e, Nat.card_prod, Nat.card_eq_fintype_card, degree,
    Nat.card_eq_fintype_card, Fintype.card_bool]

theorem cover_card (p d : ℕ) [Fact p.Prime] :
    Nat.card (Cover (ZMod p) d) = p ^ d * 2 * p ^ d.choose 2 := by
  let e : Cover (ZMod p) d ≃ Base (ZMod p) d × Wedge (ZMod p) d :=
    ⟨fun g => (g.g,g.z), fun t => ⟨t.1,t.2⟩, fun _ => rfl, fun _ => rfl⟩
  rw [Nat.card_congr e, Nat.card_prod, base_card]
  unfold Wedge
  rw [Nat.card_fun, Nat.card_zmod, pairs_card, Fintype.card_fin]

/-- Lower bound for any labelled competitor, even on another matrix index
type, compared with the actual constructed central extension. -/
theorem compare_quotient (hp : 2 < p) (r : ℕ) (ζ : Kˣ) (hζ : orderOf ζ = p)
    {T I : Type*} [Group T] [Fintype I] [DecidableEq I] [Nonempty I]
    (q : T →* Base (ZMod p) (2*r)) [Finite q.ker] (hq : Function.Surjective q)
    (ρ : Forms (ZMod p) (Vec (ZMod p) (2*r)) → Base (ZMod p) (2*r) →* Projective I K)
    (forms : ∀ B, HasForm (translation _ _) (rootPhase p ζ) (ρ B) B)
    (lifts : ∀ B, ∃ R : T →* (Matrix I I K)ˣ, Lifts q (ρ B) R) :
    Nat.card (forget (ZMod p) (2*r)).ker ≤ Nat.card q.ker :=
  kernel_minimal (two_ne hp) r q hq (rootPhase p ζ) (rootPhase_injective ζ hζ)
    (rootPhase_zero ζ) (rootPhase_add ζ hζ) ρ forms lifts

/-- A labelled family with target degree p^r is linearizable on q. -/
def Realizes (r : ℕ) (ζ : Kˣ) {T : Type*} [Group T]
    (q : T →* Base (ZMod p) (2*r)) : Prop :=
  ∃ ρ : Forms (ZMod p) (Vec (ZMod p) (2*r)) →
      Base (ZMod p) (2*r) →* Projective (Vec (ZMod p) r) K,
    (∀ B, HasForm (translation _ _) (rootPhase p ζ) (ρ B) B) ∧
    ∀ B, ∃ R : T →* (Matrix (Vec (ZMod p) r) (Vec (ZMod p) r) K)ˣ,
      Lifts q (ρ B) R

/-- One quotient, all labels at once, with each central character specified. -/
theorem simultaneous (hp : 2 < p) (r : ℕ) (ζ : Kˣ) (hζ : orderOf ζ = p) :
    ∃ (ρ : Forms (ZMod p) (Vec (ZMod p) (2*r)) →
          Base (ZMod p) (2*r) →* Projective (Vec (ZMod p) r) K)
      (R : Forms (ZMod p) (Vec (ZMod p) (2*r)) →
          Cover (ZMod p) (2*r) →* (Matrix (Vec (ZMod p) r) (Vec (ZMod p) r) K)ˣ),
      ∀ B, HasForm (translation _ _) (rootPhase p ζ) (ρ B) B ∧
        Lifts (forget _ _) (ρ B) (R B) ∧
        ∀ z, (R B ⟨1,z⟩).val = (rootPhase p ζ (pairing B z)).val • 1 := by
  choose ρ R h using labelled_lift (rootPhase p ζ) (rootPhase_zero ζ)
    (rootPhase_add ζ hζ) (two_ne hp) r
  exact ⟨ρ,R,h⟩

/-- Exact minimum. Competitors need only have finite kernel.
They may use a different labelled family, with the same fixed domain. -/
theorem sharp (hp : 2 < p) (r : ℕ) (ζ : Kˣ) (hζ : orderOf ζ = p) :
    Function.Surjective (forget (ZMod p) (2*r)) ∧
    (∀ a ∈ (forget (ZMod p) (2*r)).ker, ∀ b, Commute a b) ∧
    Nat.card (forget (ZMod p) (2*r)).ker = p ^ (2*r).choose 2 ∧
    Realizes r ζ (forget (ZMod p) (2*r)) ∧
    ∀ (T : Type*) [Group T] (q : T →* Base (ZMod p) (2*r)) [Finite q.ker],
      Function.Surjective q → Realizes r ζ q →
      Nat.card (forget (ZMod p) (2*r)).ker ≤ Nat.card q.ker := by
  refine ⟨onto, central, prime_kernel_card p r, ?_, ?_⟩
  · obtain ⟨ρ,R,h⟩ := simultaneous hp r ζ hζ
    exact ⟨ρ, fun B => (h B).1, fun B => ⟨R B,(h B).2.1⟩⟩
  · rintro T _ q _ hq ⟨ρ,forms,lifts⟩
    exact compare_quotient hp r ζ hζ q hq ρ forms lifts

/-- A target conjugacy for each form transports its actual linear lift.
The domain is unchanged. -/
theorem transport_lift {T P I : Type*} [Group T] [Group P] [Fintype I] [DecidableEq I]
    {q : T →* P} {ρ σ : P →* Projective I K} {R : T →* (Matrix I I K)ˣ}
    (hR : Lifts q ρ R)
    (h : ∃ u, ∀ x, ρ x = u * σ x * u⁻¹) : Lifts q σ R := by
  obtain ⟨u,hu⟩ := h
  obtain ⟨v,hv⟩ := hR
  exact ⟨v*u,fun t => by rw [hv, hu, mul_inv_rev]; simp only [mul_assoc]⟩

section Pushouts

variable {F : Type} [Field F] {d : ℕ} (B : Forms F (Vec F d))

/-- Push the kernel forward by its B-functional, retaining the involution. -/
structure Push (B : Forms F (Vec F d)) where
  g : Base F d
  z : F

instance pushMul : Mul (Push B) :=
  ⟨fun a b => ⟨a.g * b.g, a.z + b.z + pairing B (cocycle a.g b.g)⟩⟩

instance pushOne : One (Push B) := ⟨⟨1, 0⟩⟩

instance pushInv : Inv (Push B) := ⟨fun a => ⟨a.g⁻¹, -a.z⟩⟩

theorem push_mul (a b : Push B) :
    a*b = ⟨a.g*b.g,a.z + b.z + pairing B (cocycle a.g b.g)⟩ := rfl

theorem push_one : (1 : Push B) = ⟨1,0⟩ := rfl

theorem push_inv (a : Push B) : a⁻¹ = ⟨a.g⁻¹,-a.z⟩ := rfl

instance pushGroup : Group (Push B) where
  mul_assoc := by
    rintro ⟨g,x⟩ ⟨h,y⟩ ⟨k,z⟩
    simp only [push_mul, mul_assoc, Push.mk.injEq, true_and]
    have H := congrArg (pairing B) (cocycle_law g h k)
    rw [pairing_add, pairing_add] at H
    rw [show x + y + pairing B (cocycle g h) + z + pairing B (cocycle (g * h) k) =
      x + y + z + (pairing B (cocycle g h) + pairing B (cocycle (g * h) k)) by abel, H]
    abel
  one_mul := by rintro ⟨g,x⟩; simp [push_mul, push_one, cocycle_left, pairing_zero]
  mul_one := by rintro ⟨g,x⟩; simp [push_mul, push_one, cocycle_right, pairing_zero]
  inv_mul_cancel := by
    rintro ⟨g,x⟩
    simp [push_mul, push_one, push_inv, cocycle_inv, pairing_zero]

theorem push_law (h2 : (2 : F) ≠ 0) (a b : Push B) :
    a*b = ⟨a.g*b.g,a.z + b.z + (2 : F)⁻¹ * B.val a.g.x (turn a.g.b b.g.x)⟩ := by
  rw [push_mul, cocycle, pairing_half h2]

def pushMap : Cover F d →* Push B where
  toFun a := ⟨a.g, pairing B a.z⟩
  map_one' := by simp [cover_one, pairing_zero, push_one]
  map_mul' a b := by simp [cover_mul, pairing_add, push_mul]

theorem push_kernel (a : Cover F d) :
    a ∈ (pushMap B).ker ↔ a.g = 1 ∧ pairing B a.z = 0 := by
  rw [MonoidHom.mem_ker]
  change Push.mk a.g (pairing B a.z) = (⟨1,0⟩ : Push B) ↔ _
  rw [Push.mk.injEq]

theorem push_onto (h2 : (2 : F) ≠ 0) (hd : 0 < d) :
    Function.Surjective (pushMap B) := by
  let x : Vec F d := fun _ => 1
  have hx : x ≠ 0 := fun h => one_ne_zero (congrFun h ⟨0,hd⟩ : (1 : F) = 0)
  have hn : B.val x ≠ 0 := by
    intro h
    apply hx
    exact B.property.2.1 x (fun y => by rw [h]; rfl)
  obtain ⟨y,hy⟩ := exists_one (B.val x) hn
  rintro ⟨g,z⟩
  refine ⟨⟨g, alternatingCoords x (z • y)⟩,?_⟩
  change Push.mk g (pairing B (alternatingCoords x (z • y))) = (⟨g,z⟩ : Push B)
  rw [pairing_wedge h2, map_smul, hy, smul_eq_mul, mul_one]

/-- The scalar-coordinate group is the quotient by the central functional's kernel. -/
def pushEquiv (h2 : (2 : F) ≠ 0) (hd : 0 < d) :
    Cover F d ⧸ (pushMap B).ker ≃* Push B :=
  QuotientGroup.quotientKerEquivOfSurjective (pushMap B) (push_onto B h2 hd)

/-- The actual representation factors through the scalar Heisenberg quotient. -/
theorem push_factor (h2 : (2 : F) ≠ 0) (hd : 0 < d)
    {I : Type*} [Fintype I] [DecidableEq I] (phase : F → Kˣ) (hz : phase 0 = 1)
    (R : Cover F d →* (Matrix I I K)ˣ)
    (hR : ∀ z, (R ⟨1,z⟩).val = (phase (pairing B z)).val • (1 : Matrix I I K)) :
    ∃! S : Push B →* (Matrix I I K)ˣ, S.comp (pushMap B) = R := by
  have h : (pushMap B).ker ≤ R.ker := by
    rintro ⟨g,z⟩ hg
    obtain ⟨he,hu⟩ := (push_kernel B _).mp hg
    change g = 1 at he
    change pairing B z = 0 at hu
    subst g
    apply MonoidHom.mem_ker.mpr
    apply Units.ext
    rw [hR, hu, hz, Units.val_one, one_smul, Units.val_one]
  have hs := push_onto B h2 hd
  let S := (pushMap B).liftOfSurjective hs ⟨R,h⟩
  have hS : S.comp (pushMap B) = R :=
    (pushMap B).liftOfRightInverse_comp (Function.surjInv hs)
      (Function.rightInverse_surjInv hs) ⟨R,h⟩
  exact ⟨S,hS,fun A hA => (MonoidHom.cancel_right hs).mp (hA.trans hS.symm)⟩

end Pushouts

/-- The same family attains all labels and factors uniquely through each
scalar-coordinate quotient. The proof gives literal descent of the
projectivized matrices on the fixed domain. -/
theorem simultaneous_pushouts (hp : 2 < p) (r : ℕ) (hr : 0 < r)
    (ζ : Kˣ) (hζ : orderOf ζ = p) :
    ∃ (ρ : Forms (ZMod p) (Vec (ZMod p) (2*r)) →
          Base (ZMod p) (2*r) →* Projective (Vec (ZMod p) r) K)
      (R : Forms (ZMod p) (Vec (ZMod p) (2*r)) →
          Cover (ZMod p) (2*r) →* (Matrix (Vec (ZMod p) r) (Vec (ZMod p) r) K)ˣ),
      ∀ B, HasForm (translation _ _) (rootPhase p ζ) (ρ B) B ∧
        (∀ a, project _ K (R B a) = ρ B (forget _ _ a)) ∧
        (∀ z, (R B ⟨1,z⟩).val = (rootPhase p ζ (pairing B z)).val • 1) ∧
        ∃! S : Push B →* (Matrix (Vec (ZMod p) r) (Vec (ZMod p) r) K)ˣ,
          S.comp (pushMap B) = R B := by
  obtain ⟨_,R,h⟩ := simultaneous hp r ζ hζ
  choose ρ hρ using fun B => scalar_descent B (rootPhase p ζ) (R B) (h B).2.2
  refine ⟨ρ,R,fun B => ⟨?_,hρ B,(h B).2.2,?_⟩⟩
  · intro x y
    refine ⟨R B (liftVec x),R B (liftVec y),hρ B _,hρ B _,?_⟩
    rw [weyl_iff_commutator, ← map_inv, ← map_inv, ← map_mul (R B),
      ← map_mul (R B), ← map_mul (R B), commutator (two_ne hp), (h B).2.2,
      pairing_wedge (two_ne hp)]
  · exact push_factor B (two_ne hp) (Nat.mul_pos (by decide) hr)
      (rootPhase p ζ) (rootPhase_zero ζ) (R B) (h B).2.2

end

end ReductiveReciprocity.PrimePower.Sharp
