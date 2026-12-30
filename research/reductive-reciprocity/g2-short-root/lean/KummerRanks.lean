import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.Ring

/-!
# Seven-dimensional nilpotent rank calculation

The first plane has nilpotent bE and the second has E, where E sends the
second basis vector to the first. In the trace-zero basis E,H,F and tensor
basis 00,01,10,11 the two diagonal blocks of N are

    [0 -2b 0]    [0 1 b 0]
    [0   0 b]    [0 0 0 b]
    [0   0 0]    [0 0 0 1]
                 [0 0 0 0]

The certificate uses these coordinates directly. It concerns linear algebra only.
-/

noncomputable section
namespace ReductiveReciprocity.G2Kummer

variable {K : Type*} [Field K]

abbrev V (K : Type*) := K × K × K × K × K × K × K

def N (b : K) : Module.End K (V K) where
  toFun v := (-2*b*v.2.1, b*v.2.2.1, 0, v.2.2.2.2.1 + b*v.2.2.2.2.2.1,
              b*v.2.2.2.2.2.2, v.2.2.2.2.2.2, 0)
  map_add' v w := by ext <;> simp [mul_add]; ring
  map_smul' a v := by ext <;> simp <;> ring

theorem action (b x y z p q r s : K) :
    N b (x,y,z,p,q,r,s) = (-2*b*y,b*z,0,q+b*r,b*s,s,0) := rfl

/-- Row-major 2 by 2 matrix multiplication. -/
def mm (A B : K × K × K × K) : K × K × K × K :=
  (A.1*B.1 + A.2.1*B.2.2.1, A.1*B.2.1 + A.2.1*B.2.2.2,
   A.2.2.1*B.1 + A.2.2.2*B.2.2.1, A.2.2.1*B.2.1 + A.2.2.2*B.2.2.2)

def trZero (v : V K) : K × K × K × K := (v.2.1,v.1,v.2.2.1,-v.2.1)

theorem adjoint_block (b : K) (v : V K) :
    trZero (N b v) = mm (0,b,0,0) (trZero v) - mm (trZero v) (0,b,0,0) := by
  ext <;> simp [trZero, N, mm] <;> ring

def pureVec (u v : K × K) : V K :=
  (0,0,0,u.1*v.1,u.1*v.2,u.2*v.1,u.2*v.2)

theorem tensor_block (b : K) (u v : K × K) :
    N b (pureVec u v) = pureVec (b*u.2,0) v + pureVec u (v.2,0) := by
  ext <;> simp [pureVec, N] <;> ring

theorem square (b x y z p q r s : K) :
    (N b ^ 2) (x,y,z,p,q,r,s) = (-2*b^2*z,0,0,2*b*s,0,0,0) := by
  rw [pow_two, Module.End.mul_apply, action, action]
  ext <;> ring

theorem cube (b : K) : N b ^ 3 = 0 := by
  apply LinearMap.ext
  rintro ⟨x,y,z,p,q,r,s⟩
  rw [pow_succ', Module.End.mul_apply, square, action]
  simp

theorem square_zero : N (0 : K) ^ 2 = 0 := by
  apply LinearMap.ext
  rintro ⟨x,y,z,p,q,r,s⟩
  rw [square]
  simp

def rk {M : Type*} [AddCommGroup M] [Module K M] (f : Module.End K M) :=
  Module.finrank K (LinearMap.range f)

theorem rank_by_image {M U : Type*} [AddCommGroup M] [Module K M] [AddCommGroup U]
    [Module K U] (f : Module.End K M) (g : U →ₗ[K] M) (inj : Function.Injective g)
    (upper : ∀ x, ∃ u, g u = f x) (lower : ∀ u, ∃ x, f x = g u) :
    rk f = Module.finrank K U := by
  have eq : LinearMap.range f = LinearMap.range g := by
    ext y
    constructor
    · rintro ⟨x,rfl⟩
      exact upper x
    · rintro ⟨u,rfl⟩
      exact lower u
  rw [rk, eq, LinearMap.finrank_range_of_inj inj]

def plane (b : K) : Module.End K (K × K) where
  toFun u := (b*u.2, 0)
  map_add' _ _ := by simp [mul_add]
  map_smul' _ _ := by simp [mul_left_comm]

theorem plane_square (b : K) : plane b ^ 2 = 0 := by
  apply LinearMap.ext
  intro v
  simp [pow_two, Module.End.mul_apply, plane]

theorem plane_rank {b : K} (hb : b ≠ 0) : rk (plane b) = 1 := by
  let g : K →ₗ[K] K × K :=
    { toFun := fun t => (t,0)
      map_add' := by intros; simp
      map_smul' := by intros; simp }
  rw [rank_by_image (plane b) g, Module.finrank_self]
  · exact fun _ _ h => congrArg Prod.fst h
  · exact fun x => ⟨b*x.2,rfl⟩
  · exact fun u => ⟨(0,u/b),by simp [plane,g,mul_div_cancel₀ _ hb]⟩

theorem rank_zero_case : rk (N (0 : K)) = 2 := by
  let g : K × K →ₗ[K] V K :=
    { toFun := fun u => (0,0,0,u.1,0,u.2,0)
      map_add' := by intros; simp
      map_smul' := by intros; simp }
  rw [rank_by_image (N (0 : K)) g]
  · simp [Module.finrank_prod]
  · exact fun _ _ h => congrArg (fun v : V K => (v.2.2.2.1,v.2.2.2.2.2.1)) h
  · rintro ⟨x,y,z,p,q,r,s⟩
    exact ⟨(q,s),by simp [action,g]⟩
  · rintro ⟨p,r⟩
    exact ⟨(0,0,0,0,p,0,r),by simp [action,g]⟩

variable [NeZero (2 : K)]

theorem rank_nonzero {b : K} (hb : b ≠ 0) : rk (N b) = 4 := by
  let g : K × K × K × K →ₗ[K] V K :=
    { toFun := fun u => (u.1,u.2.1,0,u.2.2.1,b*u.2.2.2,u.2.2.2,0)
      map_add' := by intros; simp [mul_add]
      map_smul' := by intros; simp [mul_left_comm] }
  have hn : -2*b ≠ 0 := mul_ne_zero (neg_ne_zero.mpr two_ne_zero) hb
  rw [rank_by_image (N b) g]
  · simp [Module.finrank_prod]
  · exact fun _ _ h => congrArg (fun v : V K => (v.1,v.2.1,v.2.2.2.1,v.2.2.2.2.2.1)) h
  · rintro ⟨x,y,z,p,q,r,s⟩
    exact ⟨(-2*b*y,b*z,q+b*r,s),rfl⟩
  · rintro ⟨x,y,p,r⟩
    exact ⟨(0,x/(-2*b),y/b,0,p,0,r),by
      rw [action,mul_div_cancel₀ _ hn,mul_div_cancel₀ _ hb]
      simp [g]⟩

theorem rank_square_nonzero {b : K} (hb : b ≠ 0) : rk (N b ^ 2) = 2 := by
  let g : K × K →ₗ[K] V K :=
    { toFun := fun u => (u.1,0,0,u.2,0,0,0)
      map_add' := by intros; simp
      map_smul' := by intros; simp }
  have hn : -2*b^2 ≠ 0 := mul_ne_zero (neg_ne_zero.mpr two_ne_zero) (pow_ne_zero 2 hb)
  have hp : 2*b ≠ 0 := mul_ne_zero two_ne_zero hb
  rw [rank_by_image (N b ^ 2) g]
  · simp [Module.finrank_prod]
  · exact fun _ _ h => congrArg (fun v : V K => (v.1,v.2.2.2.1)) h
  · rintro ⟨x,y,z,p,q,r,s⟩
    exact ⟨(-2*b^2*z,2*b*s), (square b x y z p q r s).symm⟩
  · rintro ⟨x,p⟩
    exact ⟨(0,0,x/(-2*b^2),0,0,0,p/(2*b)),by
      rw [square,mul_div_cancel₀ _ hn,mul_div_cancel₀ _ hp]
      rfl⟩

/-- Dimension followed by ranks of the first three powers. -/
def profile (b : K) : ℕ × ℕ × ℕ × ℕ :=
  (Module.finrank K (V K), rk (N b), rk (N b ^ 2), rk (N b ^ 3))

omit [NeZero (2 : K)] in
theorem profile_zero : profile (0 : K) = (7,2,0,0) := by
  rw [profile, rank_zero_case, square_zero, cube]
  simp [rk, V, Module.finrank_prod]

theorem profile_nonzero {b : K} (hb : b ≠ 0) : profile b = (7,4,2,0) := by
  rw [profile, rank_nonzero hb, rank_square_nonzero hb, cube]
  simp [rk, V, Module.finrank_prod]

/-- Contributions of i,j,k nilpotent Jordan blocks of sizes 1,2,3.
The cube calculation rules out larger blocks. -/
def blockProfile (i j k : ℕ) : ℕ × ℕ × ℕ × ℕ :=
  (i+2*j+3*k, j+2*k, k, 0)

omit [NeZero (2 : K)] in
theorem blocks_zero (i j k : ℕ) :
    profile (0 : K) = blockProfile i j k ↔ i = 3 ∧ j = 2 ∧ k = 0 := by
  rw [profile_zero]
  simp only [blockProfile, Prod.mk.injEq]
  constructor
  · rintro ⟨h₀,h₁,h₂,_⟩
    omega
  · rintro ⟨rfl,rfl,rfl⟩
    exact ⟨rfl,rfl,rfl,trivial⟩

theorem blocks_nonzero {b : K} (hb : b ≠ 0) (i j k : ℕ) :
    profile b = blockProfile i j k ↔ i = 1 ∧ j = 0 ∧ k = 2 := by
  rw [profile_nonzero hb]
  simp only [blockProfile, Prod.mk.injEq]
  constructor
  · rintro ⟨h₀,h₁,h₂,_⟩
    omega
  · rintro ⟨rfl,rfl,rfl⟩
    exact ⟨rfl,rfl,rfl,trivial⟩

end ReductiveReciprocity.G2Kummer
