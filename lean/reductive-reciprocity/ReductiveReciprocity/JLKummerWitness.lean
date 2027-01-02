import ReductiveReciprocity.JLTwoElements
import Mathlib.Algebra.Group.Subgroup.Ker
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Kummer witnesses on the kernel of the parity action

The group-theoretic step of `INNER-SPEH-PAIR-PROBABILITY.md`, §3. Let `T : G →* H` be
a group homomorphism, `ε : G →* Rˣ` a character, and `X : G → R × R` a crossed
homomorphism, `X(gh) = X(g) + ε(g) X(h)`. Suppose `q` has `ε(q) = -1` and `T(q)`
commutes with `T(G)`. Then for `ε(p) = 1`:
* `X([q, p]) = -2 X(p)`, where `[q, p] = q p q⁻¹ p⁻¹`;
* `[q, p] ∈ ker T ⊓ ker ε`.

If `2` is invertible and `X` is surjective on a subgroup `S ≤ ker ε`, then `X` is
surjective on `ker T ⊓ ker ε`. This gives both standard-basis witnesses there. They
feed `JLTwoElements.family_eq`: a single invertible intertwiner between the matrix
families `V_t` and `V_{t'}` forces `t = t'`.

Kept explicit as hypotheses, not proved here:
* the existence of `q`, which comes from the residual seed field and compactness;
* the starting surjectivity on `S`, which comes from Kummer independence.
-/

namespace ReductiveReciprocity.JLKummerWitness

open ReductiveReciprocity.JLTwoElements

variable {G H R : Type*} [Group G] [Group H] [CommRing R]

/-- `X` is a crossed homomorphism for the character `ε`. -/
def IsCrossed (ε : G →* Rˣ) (X : G → R × R) : Prop :=
  ∀ g h, X (g * h) = X g + (ε g : R) • X h

/-- The commutator `[q, p] = q p q⁻¹ p⁻¹`. -/
def comm (q p : G) : G := q * p * q⁻¹ * p⁻¹

variable {ε : G →* Rˣ} {X : G → R × R}

theorem IsCrossed.map_one (hX : IsCrossed ε X) : X 1 = 0 := by
  have h := hX 1 1
  have he : ((ε 1 : Rˣ) : R) = 1 := by rw [ε.map_one, Units.val_one]
  rw [mul_one] at h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, he,
    one_mul] at h1 h2
  ext
  · rw [Prod.fst_zero]; linear_combination -h1
  · rw [Prod.snd_zero]; linear_combination -h2

theorem IsCrossed.map_inv (hX : IsCrossed ε X) (g : G) :
    X g⁻¹ = -(((ε g⁻¹ : Rˣ) : R) • X g) := by
  have h := hX g⁻¹ g
  rw [inv_mul_cancel, hX.map_one] at h
  exact eq_neg_iff_add_eq_zero.2 h.symm

/-- **The commutator identity.** `X([q, p]) = -2 X(p)` when `ε(q) = -1` and
`ε(p) = 1`. No invertibility of `2` is needed here. -/
theorem X_comm (hX : IsCrossed ε X) {q p : G} (hq : ε q = -1) (hp : ε p = 1) :
    X (comm q p) = (-2 : R) • X p := by
  have hqi : ((ε q⁻¹ : Rˣ) : R) = -1 := by rw [map_inv, hq]; simp
  have hpi : ((ε p⁻¹ : Rˣ) : R) = 1 := by rw [map_inv, hp]; simp
  have hq' : ((ε q : Rˣ) : R) = -1 := by rw [hq]; simp
  have hp' : ((ε p : Rˣ) : R) = 1 := by rw [hp]; simp
  have e : comm q p = q * (p * (q⁻¹ * p⁻¹)) := by simp only [comm, mul_assoc]
  rw [e, hX, hX, hX, hX.map_inv, hX.map_inv, hqi, hpi, hq', hp']
  ext <;> simp <;> ring

/-- The commutator lies in `ker ε`, since `Rˣ` is commutative. -/
theorem comm_mem_ker_eps (q p : G) : comm q p ∈ ε.ker := by
  rw [MonoidHom.mem_ker, comm, map_mul, map_mul, map_mul, map_inv, map_inv]
  rw [mul_comm (ε q) (ε p), mul_assoc, mul_assoc, mul_inv_cancel_left, mul_inv_cancel]

/-- **The commutator lies in `ker T`** if `T(q)` centralizes `T(G)`. -/
theorem comm_mem_ker_T {T : G →* H} {q : G} (hcent : ∀ g, T q * T g = T g * T q) (p : G) :
    comm q p ∈ T.ker := by
  rw [MonoidHom.mem_ker, comm, map_mul, map_mul, map_mul, map_inv, map_inv, hcent p,
    mul_assoc (T p), mul_inv_cancel, mul_one, mul_inv_cancel]

/-- **Surjectivity on the kernel of the parity action.** If `2` is invertible, `q` is as
above and `X` fills the plane on `S ≤ ker ε`, then it fills the plane on
`ker T ⊓ ker ε`. The witness for `v` is `[q, p]` with `X(p) = -⅟2 v`. -/
theorem surj_ker [Invertible (2 : R)] (hX : IsCrossed ε X) {T : G →* H} {q : G}
    (hq : ε q = -1) (hcent : ∀ g, T q * T g = T g * T q) {S : Subgroup G} (hS : S ≤ ε.ker)
    (hsurj : ∀ v : R × R, ∃ p ∈ S, X p = v) (v : R × R) :
    ∃ n ∈ T.ker ⊓ ε.ker, X n = v := by
  obtain ⟨p, hpS, hp⟩ := hsurj ((-(⅟2 : R)) • v)
  refine ⟨comm q p, ⟨comm_mem_ker_T hcent p, comm_mem_ker_eps q p⟩, ?_⟩
  rw [X_comm hX hq (hS hpS), hp]
  ext <;> simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;>
    rw [← mul_assoc, neg_mul_neg, mul_invOf_self, one_mul]

/-- The same, starting from surjectivity on all of `ker ε`. -/
theorem surj_ker_of_ker_eps [Invertible (2 : R)] (hX : IsCrossed ε X) {T : G →* H} {q : G}
    (hq : ε q = -1) (hcent : ∀ g, T q * T g = T g * T q)
    (hsurj : ∀ v : R × R, ∃ p ∈ ε.ker, X p = v) (v : R × R) :
    ∃ n ∈ T.ker ⊓ ε.ker, X n = v :=
  surj_ker hX hq hcent le_rfl hsurj v

/-- **Both standard-basis witnesses** in `ker T`. -/
theorem witnesses [Invertible (2 : R)] (hX : IsCrossed ε X) {T : G →* H} {q : G}
    (hq : ε q = -1) (hcent : ∀ g, T q * T g = T g * T q) {S : Subgroup G} (hS : S ≤ ε.ker)
    (hsurj : ∀ v : R × R, ∃ p ∈ S, X p = v) :
    ∃ n₁ n₂ : G, n₁ ∈ T.ker ∧ n₂ ∈ T.ker ∧ X n₁ = (1, 0) ∧ X n₂ = (0, 1) := by
  obtain ⟨n₁, hn₁, h₁⟩ := surj_ker hX hq hcent hS hsurj (1, 0)
  obtain ⟨n₂, hn₂, h₂⟩ := surj_ker hX hq hcent hS hsurj (0, 1)
  exact ⟨n₁, n₂, hn₁.1, hn₂.1, h₁, h₂⟩

/-- **The two-element test with constructed witnesses.** Let `Tmat : G → M_ι(R)` be a
matrix family equal to `1` on `ker T`, and `V_t(g) = (1 + (x(g) + t y(g)) A) Tmat(g)`
with `(x, y) = X`. If a single invertible `P` intertwines `V_t` with `V_{t'}`, then
`t = t'`. The elements used are the commutator witnesses above, not assumed ones. -/
theorem family_eq_of_kummer [Invertible (2 : R)] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (hX : IsCrossed ε X) {T : G →* H} {q : G} (hq : ε q = -1)
    (hcent : ∀ g, T q * T g = T g * T q) {S : Subgroup G} (hS : S ≤ ε.ker)
    (hsurj : ∀ v : R × R, ∃ p ∈ S, X p = v) {A : Matrix ι ι R} {i j : ι} (hA : IsUnit (A i j))
    {Tmat : G → Matrix ι ι R} (hTmat : ∀ n ∈ T.ker, Tmat n = 1) {P : Matrix ι ι R}
    (hP : IsUnit P) {t t' : R}
    (hI : ∀ g, P * V A Tmat (fun g => (X g).1 + t * (X g).2) g =
      V A Tmat (fun g => (X g).1 + t' * (X g).2) g * P) : t = t' := by
  obtain ⟨n₁, n₂, hn₁, hn₂, h₁, h₂⟩ := witnesses hX hq hcent hS hsurj
  exact family_eq (x := fun g => (X g).1) (y := fun g => (X g).2) hA (hTmat n₁ hn₁)
    (hTmat n₂ hn₂) (by simp [h₁]) (by simp [h₁]) (by simp [h₂]) (by simp [h₂]) hP hI

/-- The case of an honest matrix representation `T : G →* GL_ι(R)`. -/
theorem family_eq_of_kummer_units [Invertible (2 : R)] {ι : Type*} [Fintype ι]
    [DecidableEq ι] (hX : IsCrossed ε X) {T : G →* (Matrix ι ι R)ˣ} {q : G} (hq : ε q = -1)
    (hcent : ∀ g, T q * T g = T g * T q) {S : Subgroup G} (hS : S ≤ ε.ker)
    (hsurj : ∀ v : R × R, ∃ p ∈ S, X p = v) {A : Matrix ι ι R} {i j : ι} (hA : IsUnit (A i j))
    {P : Matrix ι ι R} (hP : IsUnit P) {t t' : R}
    (hI : ∀ g, P * V A (fun g => (T g : Matrix ι ι R)) (fun g => (X g).1 + t * (X g).2) g =
      V A (fun g => (T g : Matrix ι ι R)) (fun g => (X g).1 + t' * (X g).2) g * P) :
    t = t' :=
  family_eq_of_kummer hX hq hcent hS hsurj hA
    (fun n hn => by rw [MonoidHom.mem_ker.1 hn, Units.val_one]) hP hI

end ReductiveReciprocity.JLKummerWitness
