import ReductiveReciprocity.SharpCoordinates

/-!
# Schrödinger matrices on the common half-wedge extension
The column indexed by j is sent to one row, with the prescribed phase.
-/

namespace ReductiveReciprocity.PrimePower.Sharp

noncomputable section

open Module Alternating Lifting

variable {F : Type} [Field F] {r d : ℕ}

theorem turn_add (b : Bool) (x y : Vec F r) :
    turn b (x+y) = turn b x + turn b y := by
  cases b <;> simp [turn, add_comm]

theorem turn_turn (b c : Bool) (j : Vec F r) :
    turn b (turn c j) = turn (b ^^ c) j := by
  cases b <;> cases c <;> simp [turn]

theorem map_turn (u : Vec F d →ₗ[F] Vec F r) (b : Bool) (x : Vec F d) :
    u (turn b x) = turn b (u x) := by
  cases b <;> simp [turn]

theorem dot_turn (b : Bool) (x y : Vec F r) :
    dot (turn b x) (turn b y) = dot x y := by
  cases b <;> simp [turn, dot]

/-- The phase on a translation before adding the central coordinate. -/
def wave (u v j : Vec F r) : F := -((2 : F)⁻¹ * dot u v) - dot v j

theorem wave_turn (b : Bool) (x y j : Vec F r) :
    wave (turn b x) (turn b y) (turn b j) = wave x y j := by
  rw [wave, dot_turn, dot_turn, wave]

theorem wave_mul (h2 : (2 : F) ≠ 0) (u v x y j : Vec F r) :
    (2 : F)⁻¹ * (dot u y - dot v x) + wave (u+x) (v+y) j =
      wave u v (x+j) + wave x y j := by
  simp only [wave, dot_left, dot_right, dot_symm x v]
  have he : (2 : F)⁻¹ * (2 * dot v x) = dot v x := inv_mul_cancel_left₀ h2 _
  calc
    _ = -((2 : F)⁻¹ * dot u v) - ((2 : F)⁻¹ * (2 * dot v x) + dot v j) +
        (-((2 : F)⁻¹ * dot x y) - dot y j) := by ring
    _ = _ := by rw [he]

variable (B : Forms F (Vec F d)) (u v : Vec F d →ₗ[F] Vec F r)

def move (a : Cover F d) (j : Vec F r) := u a.g.x + turn a.g.b j

def exponent (a : Cover F d) (j : Vec F r) :=
  pairing B a.z + wave (u a.g.x) (v a.g.x) (turn a.g.b j)

theorem move_one (j : Vec F r) : move u 1 j = j := by
  simp [move, cover_one, base_one, turn]

theorem move_mul (a b : Cover F d) (j : Vec F r) :
    move u (a*b) j = move u a (move u b j) := by
  simp only [move, cover_mul, base_mul, map_add, map_turn, turn_add, turn_turn, add_assoc]

theorem exponent_one (j : Vec F r) : exponent B u v 1 j = 0 := by
  simp [exponent, cover_one, base_one, pairing_zero, wave, dot]

theorem exponent_mul (h2 : (2 : F) ≠ 0)
    (pol : ∀ x y, B.val x y = dot (u x) (v y) - dot (v x) (u y))
    (a b : Cover F d) (j : Vec F r) :
    exponent B u v (a*b) j = exponent B u v a (move u b j) + exponent B u v b j := by
  simp only [exponent, move, cover_mul, base_mul, cocycle, pairing_add,
    pairing_half h2, pol, map_add, map_turn, turn_add]
  rw [← turn_turn, add_assoc (pairing B a.z + pairing B b.z), wave_mul h2, wave_turn]
  abel

variable {K : Type*} [Field K] [Fintype F] [DecidableEq F] (phase : F → Kˣ)

/-- One weighted nonzero entry per column. -/
def waveMatrix (a : Cover F d) : Matrix (Vec F r) (Vec F r) K :=
  Matrix.of fun i j =>
    if i = move u a j then (phase (exponent B u v a j)).val else 0

omit [Fintype F] in
theorem waveMatrix_one (hz : phase 0 = 1) :
    waveMatrix B u v phase 1 = 1 := by
  ext i j
  simp [waveMatrix, move_one, exponent_one, hz, Matrix.one_apply]

theorem waveMatrix_mul (h2 : (2 : F) ≠ 0)
    (pol : ∀ x y, B.val x y = dot (u x) (v y) - dot (v x) (u y))
    (ha : ∀ x y, phase (x + y) = phase x * phase y) (a b : Cover F d) :
    waveMatrix B u v phase (a*b) = waveMatrix B u v phase a * waveMatrix B u v phase b := by
  ext i j
  rw [Matrix.mul_apply, Finset.sum_eq_single (move u b j)]
  · simp only [waveMatrix, Matrix.of_apply, move_mul, if_true,
      exponent_mul B u v h2 pol, ha, Units.val_mul, ite_mul, zero_mul]
  · intro k _ hk
    simp [waveMatrix, hk]
  · simp

omit [Fintype F] in
theorem waveMatrix_center (z : Wedge F d) :
    waveMatrix B u v phase ⟨1,z⟩ =
      (phase (pairing B z)).val • (1 : Matrix (Vec F r) (Vec F r) K) := by
  ext i j
  simp [waveMatrix, move, base_one, exponent, wave, dot, turn, Matrix.one_apply, mul_ite]

/-- Multiplicativity gives invertible matrices since the source is a group. -/
theorem linear_lift (h2 : (2 : F) ≠ 0)
    (pol : ∀ x y, B.val x y = dot (u x) (v y) - dot (v x) (u y))
    (hz : phase 0 = 1) (ha : ∀ x y, phase (x + y) = phase x * phase y) :
    ∃ R : Cover F d →* (Matrix (Vec F r) (Vec F r) K)ˣ,
      ∀ z : Wedge F d, (R ⟨1,z⟩).val =
        (phase (pairing B z)).val • (1 : Matrix (Vec F r) (Vec F r) K) := by
  let L : Cover F d →* Matrix (Vec F r) (Vec F r) K :=
    ⟨⟨waveMatrix B u v phase, waveMatrix_one B u v phase hz⟩,
      waveMatrix_mul B u v phase h2 pol ha⟩
  exact ⟨L.toHomUnits, waveMatrix_center B u v phase⟩

omit [Fintype F] [DecidableEq F] in
/-- Projectivization factors through the quotient, literally. -/
theorem scalar_descent {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
    (R : Cover F d →* (Matrix I I K)ˣ)
    (hR : ∀ z : Wedge F d, (R ⟨1,z⟩).val = (phase (pairing B z)).val • (1 : Matrix I I K)) :
    ∃ ρ : Base F d →* Projective I K, ∀ a, project I K (R a) = ρ (forget F d a) := by
  let q := forget F d
  let π := (project I K).comp R
  have h : q.ker ≤ π.ker := by
    rintro ⟨g,z⟩ hg
    change g = 1 at hg
    subst g
    exact MonoidHom.mem_ker.mpr (project_scalar (hR z))
  have hq : Function.Surjective q := onto
  let ρ := q.liftOfSurjective hq ⟨π,h⟩
  have he : ρ.comp q = π :=
    q.liftOfRightInverse_comp (Function.surjInv hq) (Function.rightInverse_surjInv hq) ⟨π,h⟩
  exact ⟨ρ, fun a => DFunLike.congr_fun he.symm a⟩

section Labels

variable {p : ℕ} [Fact p.Prime]

/-- A full linear lift and its labelled projective factor for a chosen form. -/
theorem labelled_lift (phase : ZMod p → Kˣ) (hz : phase 0 = 1)
    (ha : ∀ x y, phase (x + y) = phase x * phase y) (h2 : (2 : ZMod p) ≠ 0)
    (r : ℕ) (B : Forms (ZMod p) (Vec (ZMod p) (2*r))) :
    ∃ (ρ : Base (ZMod p) (2*r) →* Projective (Vec (ZMod p) r) K)
      (R : Cover (ZMod p) (2*r) →* (Matrix (Vec (ZMod p) r) (Vec (ZMod p) r) K)ˣ),
      HasForm (translation _ _) phase ρ B ∧ Lifts (forget _ _) ρ R ∧
      ∀ z, (R ⟨1,z⟩).val = (phase (pairing B z)).val • 1 := by
  obtain ⟨u,v,pol⟩ := polar_exists r _ (by simp [Vec]) B
  obtain ⟨R,hR⟩ := linear_lift B u v phase h2 pol hz ha
  obtain ⟨ρ,hρ⟩ := scalar_descent B phase R hR
  refine ⟨ρ,R,?_,⟨1,fun a => by simp [hρ a]⟩,hR⟩
  intro x y
  refine ⟨R (liftVec x),R (liftVec y),hρ _,hρ _,?_⟩
  rw [weyl_iff_commutator, ← map_inv, ← map_inv, ← map_mul R,
    ← map_mul R, ← map_mul R, commutator h2, hR, pairing_wedge h2]

end Labels

end

end ReductiveReciprocity.PrimePower.Sharp
