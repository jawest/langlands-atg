import ReductiveReciprocity.ProjectiveLifts

/-!
# The simultaneous half-wedge extension
The second coordinate uses one entry per increasing pair. The quotient
is the generalized dihedral group on the additive translation space.
-/

namespace ReductiveReciprocity.PrimePower.Sharp

noncomputable section

open Module Alternating Lifting

variable {K : Type*} [Field K] {d : ℕ}

abbrev Vec (K : Type*) (d : ℕ) := Fin d → K

abbrev Wedge (K : Type*) (d : ℕ) := Pairs (Fin d) → K

/-- Ordered coordinates of half the exterior product. -/
def half (x y : Vec K d) : Wedge K d :=
  fun ij => (2 : K)⁻¹ * (x ij.val.1 * y ij.val.2 - x ij.val.2 * y ij.val.1)

def turn {A : Type*} [Neg A] (b : Bool) (x : A) : A := if b then -x else x

structure Base (K : Type*) (d : ℕ) where
  x : Vec K d
  b : Bool

structure Cover (K : Type*) (d : ℕ) where
  g : Base K d
  z : Wedge K d

instance baseMul : Mul (Base K d) :=
  ⟨fun g h => ⟨g.x + turn g.b h.x, g.b ^^ h.b⟩⟩

instance baseOne : One (Base K d) := ⟨⟨0, false⟩⟩

instance baseInv : Inv (Base K d) := ⟨fun g => ⟨turn g.b (-g.x), g.b⟩⟩

theorem base_mul (g h : Base K d) :
    g * h = ⟨g.x + turn g.b h.x, g.b ^^ h.b⟩ := rfl

theorem base_one : (1 : Base K d) = ⟨0, false⟩ := rfl

theorem base_inv (g : Base K d) : g⁻¹ = ⟨turn g.b (-g.x), g.b⟩ := rfl

instance baseGroup : Group (Base K d) where
  mul_assoc := by
    rintro ⟨x,a⟩ ⟨y,b⟩ ⟨z,c⟩
    cases a <;> cases b <;> cases c <;> simp [base_mul, turn, add_assoc, add_comm, add_left_comm]
  one_mul := by rintro ⟨x,b⟩; simp [base_one, base_mul, turn]
  mul_one := by rintro ⟨x,b⟩; cases b <;> simp [base_one, base_mul, turn]
  inv_mul_cancel := by rintro ⟨x,b⟩; cases b <;> simp [base_one, base_mul, base_inv, turn]

/-- The inversion element acts trivially on the exterior square. -/
def cocycle (g h : Base K d) := half g.x (turn g.b h.x)

theorem cocycle_law (g h k : Base K d) :
    cocycle g h + cocycle (g * h) k = cocycle h k + cocycle g (h * k) := by
  rcases g with ⟨x,a⟩
  rcases h with ⟨y,b⟩
  funext ij
  cases a <;> cases b <;> simp [cocycle, half, base_mul, turn] <;> ring

theorem cocycle_left (g : Base K d) : cocycle 1 g = 0 := by
  funext ij
  simp [cocycle, base_one, half]

theorem cocycle_right (g : Base K d) : cocycle g 1 = 0 := by
  funext ij
  simp [cocycle, base_one, turn, half]

theorem cocycle_inv (g : Base K d) : cocycle g⁻¹ g = 0 := by
  rcases g with ⟨x,b⟩
  funext ij
  cases b <;> simp [cocycle, base_inv, half, turn, mul_comm]

instance coverMul : Mul (Cover K d) :=
  ⟨fun a b => ⟨a.g * b.g, a.z + b.z + cocycle a.g b.g⟩⟩

instance coverOne : One (Cover K d) := ⟨⟨1, 0⟩⟩

instance coverInv : Inv (Cover K d) := ⟨fun a => ⟨a.g⁻¹, -a.z⟩⟩

theorem cover_mul (a b : Cover K d) :
    a * b = ⟨a.g * b.g, a.z + b.z + cocycle a.g b.g⟩ := rfl

theorem cover_one : (1 : Cover K d) = ⟨1, 0⟩ := rfl

theorem cover_inv (a : Cover K d) : a⁻¹ = ⟨a.g⁻¹, -a.z⟩ := rfl

instance coverGroup : Group (Cover K d) where
  mul_assoc := by
    rintro ⟨g,x⟩ ⟨h,y⟩ ⟨k,z⟩
    simp only [cover_mul, mul_assoc, Cover.mk.injEq, true_and]
    have H := cocycle_law g h k
    rw [show x + y + cocycle g h + z + cocycle (g * h) k =
      x + y + z + (cocycle g h + cocycle (g * h) k) by abel, H]
    abel
  one_mul := by rintro ⟨g,x⟩; simp [cover_mul, cover_one, cocycle_left]
  mul_one := by rintro ⟨g,x⟩; simp [cover_mul, cover_one, cocycle_right]
  inv_mul_cancel := by rintro ⟨g,x⟩; simp [cover_mul, cover_one, cover_inv, cocycle_inv]

def translation (K : Type*) [Field K] (d : ℕ) : Multiplicative (Vec K d) →* Base K d where
  toFun x := ⟨x.toAdd, false⟩
  map_one' := rfl
  map_mul' _ _ := rfl

def reflection (K : Type*) [Field K] (d : ℕ) : Base K d := ⟨0, true⟩

theorem reflection_sq : reflection K d * reflection K d = 1 := by
  simp [reflection, base_mul, turn, base_one]

theorem inversion (x : Vec K d) :
    reflection K d * translation K d (Multiplicative.ofAdd x) * (reflection K d)⁻¹ =
      translation K d (Multiplicative.ofAdd (-x)) := by
  change reflection K d * (⟨x,false⟩ : Base K d) * (reflection K d)⁻¹ = ⟨-x,false⟩
  simp [reflection, base_mul, base_inv, turn]

def forget (K : Type*) [Field K] (d : ℕ) : Cover K d →* Base K d where
  toFun := Cover.g
  map_one' := rfl
  map_mul' _ _ := rfl

def section0 (g : Base K d) : Cover K d := ⟨g, 0⟩

theorem onto : Function.Surjective (forget K d) := fun g => ⟨section0 g, rfl⟩

theorem ker_iff (a : Cover K d) : a ∈ (forget K d).ker ↔ a.g = 1 :=
  MonoidHom.mem_ker

theorem central (a : Cover K d) (h : a ∈ (forget K d).ker) (b : Cover K d) :
    Commute a b := by
  show a * b = b * a
  simp [cover_mul, (ker_iff a).mp h, cocycle_left, cocycle_right, add_comm]

/-- Kernel identification as groups, with additive exterior coordinates. -/
def kernelEquiv (K : Type*) [Field K] (d : ℕ) :
    Multiplicative (Wedge K d) ≃* (forget K d).ker where
  toFun z := ⟨⟨1,z.toAdd⟩,rfl⟩
  invFun a := Multiplicative.ofAdd a.val.z
  left_inv _ := rfl
  right_inv := by
    rintro ⟨⟨g,z⟩,h⟩
    change g = 1 at h
    subst g
    rfl
  map_mul' := by
    intro a b
    apply Subtype.ext
    change (⟨1,a.toAdd + b.toAdd⟩ : Cover K d) =
      (⟨1,a.toAdd⟩ : Cover K d) * ⟨1,b.toAdd⟩
    simp [cover_mul, cocycle_left]

instance baseFinite [Finite K] : Finite (Base K d) := by
  apply Finite.of_injective (fun g : Base K d => (g.x,g.b))
  rintro ⟨x,b⟩ ⟨y,c⟩ h
  exact congrArg (fun t : Vec K d × Bool => Base.mk t.1 t.2) h

instance coverFinite [Finite K] : Finite (Cover K d) := by
  apply Finite.of_injective (fun a : Cover K d => (a.g,a.z))
  rintro ⟨g,x⟩ ⟨h,y⟩ he
  exact congrArg (fun t : Base K d × Wedge K d => Cover.mk t.1 t.2) he

theorem kernel_card (K : Type*) [Field K] (d : ℕ) :
    Nat.card (forget K d).ker = Nat.card K ^ d.choose 2 := by
  rw [← Nat.card_congr (kernelEquiv K d).toEquiv]
  change Nat.card (Pairs (Fin d) → K) = _
  rw [Nat.card_fun, pairs_card, Fintype.card_fin]

theorem prime_kernel_card (p r : ℕ) [Fact p.Prime] :
    Nat.card (forget (ZMod p) (2*r)).ker = p ^ (2*r).choose 2 := by
  rw [kernel_card, Nat.card_zmod]

def alternatingCoords (x y : Vec K d) : Wedge K d :=
  fun ij => x ij.val.1 * y ij.val.2 - x ij.val.2 * y ij.val.1

theorem half_difference (h2 : (2 : K) ≠ 0) (x y : Vec K d) :
    half x y - half y x = alternatingCoords x y := by
  funext ij
  simp only [Pi.sub_apply, half, alternatingCoords, ← mul_sub]
  conv_rhs => rw [← inv_mul_cancel_left₀ h2 (x ij.val.1 * y ij.val.2 - x ij.val.2 * y ij.val.1)]
  congr 1
  ring

def liftVec (x : Vec K d) : Cover K d := ⟨⟨x,false⟩,0⟩

theorem lift_product (x y : Vec K d) :
    liftVec x * liftVec y =
      (⟨⟨x + y,false⟩,half x y⟩ : Cover K d) := by
  simp [cover_mul, liftVec, base_mul, turn, cocycle]

/-- With [a,b] = aba⁻¹b⁻¹ the commutator of translations is the positive wedge. -/
theorem commutator (h2 : (2 : K) ≠ 0) (x y : Vec K d) :
    liftVec x * liftVec y * (liftVec x)⁻¹ * (liftVec y)⁻¹ =
      (⟨1, alternatingCoords x y⟩ : Cover K d) := by
  rw [mul_inv_eq_iff_eq_mul, mul_inv_eq_iff_eq_mul, mul_assoc _ (liftVec y) (liftVec x),
    lift_product, lift_product, cover_mul]
  simp only [one_mul, cocycle_left, add_zero, ← half_difference h2, sub_add_cancel]
  rw [add_comm x y]

/-- Comparison with every simultaneous lifting quotient in the preceding theorem. -/
theorem kernel_minimal {p : ℕ} [Fact p.Prime] (h2 : (2 : ZMod p) ≠ 0) (r : ℕ)
    {T I : Type*} [Group T] [Fintype I] [DecidableEq I] [Nonempty I]
    (q : T →* Base (ZMod p) (2*r)) [Finite q.ker] (hq : Function.Surjective q)
    (phase : ZMod p → Kˣ) (hi : Function.Injective phase)
    (hz : phase 0 = 1) (ha : ∀ a b, phase (a + b) = phase a * phase b)
    (ρ : Forms (ZMod p) (Vec (ZMod p) (2*r)) → Base (ZMod p) (2*r) →* Projective I K)
    (forms : ∀ B, HasForm (translation _ _) phase (ρ B) B)
    (lifts : ∀ B, ∃ R : T →* (Matrix I I K)ˣ, Lifts q (ρ B) R) :
    Nat.card (forget (ZMod p) (2*r)).ker ≤ Nat.card q.ker := by
  rw [prime_kernel_card]
  exact simultaneous_lower_bound h2 r (by simp [Vec]) q hq (translation _ _)
    phase hi hz ha ρ forms lifts


end

end ReductiveReciprocity.PrimePower.Sharp
