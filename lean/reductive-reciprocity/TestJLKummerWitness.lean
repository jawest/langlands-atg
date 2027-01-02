import ReductiveReciprocity.JLKummerWitness
import Mathlib.Algebra.Group.MinimalAxioms
import Mathlib.Algebra.Group.Prod
import Mathlib.Data.ZMod.Defs
import Mathlib.Data.Matrix.Notation
import Mathlib.Tactic.FinCases

open ReductiveReciprocity.JLKummerWitness ReductiveReciprocity.JLTwoElements Matrix

/-! Regression for `ReductiveReciprocity.JLKummerWitness`. -/

/-! ## A model over `ZMod 9`: Kummer plane ⋊ cyclotomic units, times an extra factor -/

/-- `(v, s)` with product `(v, s)(w, t) = (v + s w, s t)`: the Kummer plane twisted by
the cyclotomic value. -/
@[ext] structure Aff where
  v : ZMod 9 × ZMod 9
  s : (ZMod 9)ˣ
deriving DecidableEq

instance : Mul Aff := ⟨fun a b => ⟨a.v + (a.s : ZMod 9) • b.v, a.s * b.s⟩⟩
instance : One Aff := ⟨⟨0, 1⟩⟩
instance : Inv Aff := ⟨fun a => ⟨-(((a.s⁻¹ : (ZMod 9)ˣ) : ZMod 9) • a.v), a.s⁻¹⟩⟩

@[simp] theorem Aff.mul_v (a b : Aff) : (a * b).v = a.v + (a.s : ZMod 9) • b.v := rfl
@[simp] theorem Aff.mul_s (a b : Aff) : (a * b).s = a.s * b.s := rfl
@[simp] theorem Aff.one_v : (1 : Aff).v = 0 := rfl
@[simp] theorem Aff.one_s : (1 : Aff).s = 1 := rfl
@[simp] theorem Aff.inv_v (a : Aff) : a⁻¹.v = -(((a.s⁻¹ : (ZMod 9)ˣ) : ZMod 9) • a.v) := rfl
@[simp] theorem Aff.inv_s (a : Aff) : a⁻¹.s = a.s⁻¹ := rfl

instance : Group Aff := Group.ofLeftAxioms
  (fun a b c => by
    ext
    · simp only [Aff.mul_v, Aff.mul_s, Units.val_mul, smul_add, smul_smul, add_assoc]
    · simp only [Aff.mul_v, Aff.mul_s, Units.val_mul, smul_add, smul_smul, add_assoc]
    · simp only [Aff.mul_s, mul_assoc])
  (fun a => by ext <;> simp)
  (fun a => by
    ext
    · simp only [Aff.mul_v, Aff.inv_v, Aff.inv_s, Aff.one_v, neg_add_cancel]
    · simp only [Aff.mul_v, Aff.inv_v, Aff.inv_s, Aff.one_v, neg_add_cancel]
    · simp)

abbrev G := Aff × (ZMod 9)ˣ

def sHom : Aff →* (ZMod 9)ˣ where
  toFun := Aff.s
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The cyclotomic character. -/
def eps : G →* (ZMod 9)ˣ := sHom.comp (MonoidHom.fst _ _)

/-- The parity action: the sign and an extra unit. It is not trivial on `ker eps`. -/
def Tpar : G →* (ZMod 9)ˣ × (ZMod 9)ˣ := (sHom.comp (MonoidHom.fst _ _)).prod (MonoidHom.snd _ _)

/-- The Kummer pair. -/
def Xk : G → ZMod 9 × ZMod 9 := fun g => g.1.v

theorem Xk_crossed : IsCrossed eps Xk := fun _ _ => rfl

/-- `q` has cyclotomic value `-1`; its parity image is central. -/
def q : G := (⟨0, -1⟩, 1)

theorem hq : eps q = -1 := rfl

theorem hcent (g : G) : Tpar q * Tpar g = Tpar g * Tpar q := mul_comm _ _

/-- Starting surjectivity on `ker eps`, with witnesses deliberately outside `ker Tpar`. -/
def start (v : ZMod 9 × ZMod 9) : G := (⟨v, 1⟩, -1)

theorem start_mem (v : ZMod 9 × ZMod 9) : start v ∈ eps.ker := MonoidHom.mem_ker.2 rfl

theorem start_not_ker (v : ZMod 9 × ZMod 9) : start v ∉ Tpar.ker := by
  rw [MonoidHom.mem_ker]; intro h
  have e : Tpar (start v) = (1, -1) := rfl
  rw [e] at h
  revert h; decide

theorem hsurj (v : ZMod 9 × ZMod 9) : ∃ p ∈ eps.ker, Xk p = v := ⟨start v, start_mem v, rfl⟩

instance : Invertible (2 : ZMod 9) := ⟨5, by decide, by decide⟩

/-- The commutator identity on an arbitrary element of `ker eps`. -/
example (p : G) (hp : eps p = 1) : Xk (comm q p) = (-2 : ZMod 9) • Xk p :=
  X_comm Xk_crossed hq hp

/-- The explicit witness for `(1, 0)`: `X(p) = -⅟2 (1, 0) = (4, 0)`, and `[q, p]` lies in
`ker Tpar` with Kummer pair `(1, 0)`. -/
example : Xk (comm q (start (4, 0))) = (1, 0) ∧ Tpar (comm q (start (4, 0))) = 1 := by
  decide

example : Xk (comm q (start (0, 4))) = (0, 1) ∧ Tpar (comm q (start (0, 4))) = 1 := by
  decide

example (v : ZMod 9 × ZMod 9) : ∃ n ∈ Tpar.ker ⊓ eps.ker, Xk n = v :=
  surj_ker_of_ker_eps Xk_crossed hq hcent hsurj v

example : ∃ n₁ n₂ : G, n₁ ∈ Tpar.ker ∧ n₂ ∈ Tpar.ker ∧ Xk n₁ = (1, 0) ∧ Xk n₂ = (0, 1) :=
  witnesses Xk_crossed hq hcent le_rfl hsurj

/-! ### The matrix family on `Fin 3` -/

abbrev M3 := Matrix (Fin 3) (Fin 3) (ZMod 9)

/-- The arrow from the odd slot to the even one. -/
def A3 : M3 := !![0, 1, 0; 0, 0, 0; 0, 0, 0]

/-- The parity action as actual diagonal matrices. -/
def Tmat (g : G) : M3 := diagonal ![1, ((Tpar g).1 : ZMod 9), ((Tpar g).2 : ZMod 9)]

theorem Tmat_ker (n : G) (hn : n ∈ Tpar.ker) : Tmat n = 1 := by
  rw [Tmat, MonoidHom.mem_ker.1 hn, ← diagonal_one]
  funext i; fin_cases i <;> rfl

/-- `q` acts by the parity sign matrix. -/
example : Tmat q = diagonal ![1, -1, 1] := by decide

/-- **No single invertible change of basis intertwines `V_2` with `V_5`.** The two
elements used are the commutator witnesses, built from `q` and surjectivity on
`ker eps`. -/
example : ¬ ∃ P : M3, IsUnit P ∧ ∀ g : G,
    P * V A3 Tmat (fun g => (Xk g).1 + 2 * (Xk g).2) g =
      V A3 Tmat (fun g => (Xk g).1 + 5 * (Xk g).2) g * P := by
  rintro ⟨P, hP, hI⟩
  have := family_eq_of_kummer (i := 0) (j := 1) Xk_crossed hq hcent le_rfl hsurj isUnit_one
    Tmat_ker hP hI
  revert this; decide

/-- The zero-divisor gap `t' - t = 3` is also detected. -/
example : ¬ ∃ P : M3, IsUnit P ∧ ∀ g : G,
    P * V A3 Tmat (fun g => (Xk g).1 + 1 * (Xk g).2) g =
      V A3 Tmat (fun g => (Xk g).1 + 4 * (Xk g).2) g * P := by
  rintro ⟨P, hP, hI⟩
  have := family_eq_of_kummer (i := 0) (j := 1) Xk_crossed hq hcent le_rfl hsurj isUnit_one
    Tmat_ker hP hI
  revert this; decide

/-! ## Characteristic-two failure control

Over `ZMod 2` we have `-1 = 1`, so every `q` has `ε(q) = -1`, and `-2 = 0`. Take
`G₂ = (ℤ/2)³` with trivial `ε`, `T(a, b, s) = s` and `X(a, b, s) = (s, b)`. Then `X` is
a homomorphism, surjective on `ker ε = G₂`, and `T(G₂)` is abelian. The commutator
identity holds but only gives `0`, and `(1, 0)` is not attained on `ker T`. -/

abbrev G₂ := Multiplicative (ZMod 2 × ZMod 2 × ZMod 2)

def T₂ : G₂ →* Multiplicative (ZMod 2) where
  toFun g := Multiplicative.ofAdd (Multiplicative.toAdd g).2.2
  map_one' := rfl
  map_mul' _ _ := rfl

def eps₂ : G₂ →* (ZMod 2)ˣ := 1

def X₂ : G₂ → ZMod 2 × ZMod 2 := fun g => ((Multiplicative.toAdd g).2.2, (Multiplicative.toAdd g).2.1)

theorem X₂_crossed : IsCrossed eps₂ X₂ := by
  intro g h
  have he : ((eps₂ g : (ZMod 2)ˣ) : ZMod 2) = 1 := rfl
  ext <;> simp only [X₂, toAdd_mul, Prod.snd_add, Prod.fst_add, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul, he, one_mul]

theorem hq₂ : eps₂ 1 = -1 := Units.ext (by decide)

theorem hcent₂ (g : G₂) : T₂ 1 * T₂ g = T₂ g * T₂ 1 := mul_comm _ _

theorem hsurj₂ (v : ZMod 2 × ZMod 2) : ∃ p ∈ eps₂.ker, X₂ p = v :=
  ⟨Multiplicative.ofAdd (0, v.2, v.1), MonoidHom.mem_ker.2 rfl, rfl⟩

/-- `2` is not invertible. -/
example : ¬ IsUnit (2 : ZMod 2) := by
  rintro ⟨u, hu⟩
  have h := u.val_inv
  rw [hu, show (2 : ZMod 2) = 0 by decide, zero_mul] at h
  exact absurd h (by decide)

/-- The commutator identity holds, but with `-2 = 0` it only produces `0`. -/
example (p : G₂) : X₂ (comm 1 p) = 0 := by
  rw [X_comm X₂_crossed hq₂ rfl]
  ext <;> simp [show (-2 : ZMod 2) = 0 by decide]

/-- **Failure.** `(1, 0)` is not the Kummer pair of any element of `ker T`. -/
example : ¬ ∃ n ∈ T₂.ker, X₂ n = (1, 0) := by
  rintro ⟨n, hn, hX⟩
  have h1 : (Multiplicative.toAdd n).2.2 = 0 := congrArg Multiplicative.toAdd (MonoidHom.mem_ker.1 hn)
  have h2 := congrArg Prod.fst hX
  simp only [X₂, h1] at h2
  revert h2; decide

#print axioms ReductiveReciprocity.JLKummerWitness.IsCrossed.map_one
#print axioms ReductiveReciprocity.JLKummerWitness.IsCrossed.map_inv
#print axioms ReductiveReciprocity.JLKummerWitness.X_comm
#print axioms ReductiveReciprocity.JLKummerWitness.comm_mem_ker_eps
#print axioms ReductiveReciprocity.JLKummerWitness.comm_mem_ker_T
#print axioms ReductiveReciprocity.JLKummerWitness.surj_ker
#print axioms ReductiveReciprocity.JLKummerWitness.surj_ker_of_ker_eps
#print axioms ReductiveReciprocity.JLKummerWitness.witnesses
#print axioms ReductiveReciprocity.JLKummerWitness.family_eq_of_kummer
#print axioms ReductiveReciprocity.JLKummerWitness.family_eq_of_kummer_units
#print axioms Xk_crossed
#print axioms Tmat_ker
#print axioms start_not_ker
#print axioms X₂_crossed
#print axioms hq₂
