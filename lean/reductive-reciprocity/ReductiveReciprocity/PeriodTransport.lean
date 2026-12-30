import ReductiveReciprocity
import Mathlib.LinearAlgebra.Matrix.SesquilinearForm

set_option autoImplicit false
noncomputable section
open Matrix
namespace ReductiveReciprocity.Period
variable {K R n I : Type*} [Field K] [CommRing R] [Algebra K R]
variable [Fintype n] [DecidableEq n]

/-!
# Transport through a period matrix

This is the algebra after choosing periods for a representation and its
multiplier in a common chart. The two intertwining equations and the
constant-entry certificate are inputs. No period ring is constructed here.
-/

/-- Extension of coefficients in the convention of the period basis. -/
def up (R : Type*) [CommRing R] [Algebra K R] (A : Matrix n n K) : Matrix n n R :=
  A.map (algebraMap K R)

/-- Source period Z and inverse line period t. The first factor is the
inverse period of the twisted dual after dropping the singleton index. -/
def coeff (P : Matrix n n K) (Z : Matrix n n R) (t : R) : Matrix n n R :=
  (t • Zᵀ) * up R P * Z

/-- The matrix on the coefficient space. -/
def gram (v : R →ₗ[K] K) (P : Matrix n n K) (Z : Matrix n n R) (t : R) :=
  (coeff P Z t).map v

/-- The singleton-family instance of exists_eta. No cancellation by the
common scalar is assumed. -/
def OnConstants (v : R →ₗ[K] K) (C : Matrix n n R) : Prop :=
  ∃ η : R, v η = 1 ∧ η • C = η • up R (C.map v)

omit [DecidableEq n] in
theorem value_mul_up (v : R →ₗ[K] K) (A : Matrix n n R) (B : Matrix n n K) :
    (A * up R B).map v = A.map v * B := by
  ext i j
  simp only [map_apply, mul_apply, map_sum, up]
  exact Finset.sum_congr rfl fun k _ => by
    rw [mul_comm, ← Algebra.smul_def, map_smul, smul_eq_mul, mul_comm]

/-- An explicit two-sided inverse even when v fails to preserve arbitrary
products. Only C needs a constant-entry certificate. -/
theorem inverse_value (v : R →ₗ[K] K) {C L : Matrix n n R} (hL : L * C = 1)
    {η : R} (hη : v η = 1) (he : η • C = η • up R (C.map v)) :
    (η • L).map v * C.map v = 1 ∧ C.map v * (η • L).map v = 1 := by
  suffices h : (η • L).map v * C.map v = 1 from ⟨h, Matrix.mul_eq_one_comm.mp h⟩
  rw [← value_mul_up, Matrix.smul_mul, ← Matrix.mul_smul, ← he, Matrix.mul_smul, hL]
  ext i j
  by_cases h : i = j <;> simp [Matrix.one_apply, h, hη]

theorem coeff_left {P Q : Matrix n n K} {Z Z' : Matrix n n R} {y t : R}
    (hP : Q * P = 1) (hZ : Z * Z' = 1) (hy : y * t = 1) :
    Z' * up R Q * (y • Z'ᵀ) * coeff P Z t = 1 := by
  have hi : (y • Z'ᵀ) * (t • Zᵀ) = 1 := by
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, hy, one_smul,
      ← transpose_mul, hZ, transpose_one]
  have hu : up R Q * up R P = 1 := by
    unfold up
    rw [← Matrix.map_mul, hP, Matrix.map_one _ (map_zero _) (map_one _)]
  unfold coeff
  rw [Matrix.mul_assoc, ← Matrix.mul_assoc (y • Z'ᵀ), ← Matrix.mul_assoc (y • Z'ᵀ),
    hi, Matrix.one_mul, ← Matrix.mul_assoc, Matrix.mul_assoc Z', hu, Matrix.mul_one]
  exact Matrix.mul_eq_one_comm.mp hZ

omit [DecidableEq n] in
theorem gram_transpose (v : R →ₗ[K] K) {P : Matrix n n K} (hP : Pᵀ = -P)
    (Z : Matrix n n R) (t : R) : (gram v P Z t)ᵀ = -gram v P Z t := by
  have hu : (up R P)ᵀ = -up R P := by
    unfold up
    rw [← transpose_map, hP]
    ext i j
    simp
  have hc : (coeff P Z t)ᵀ = -coeff P Z t := by
    unfold coeff
    rw [transpose_mul, transpose_mul, transpose_smul, transpose_transpose, hu]
    simp only [Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_assoc, Matrix.neg_mul,
      Matrix.mul_neg, smul_neg]
  unfold gram
  rw [← transpose_map, hc]
  ext i j
  simp

theorem gram_perfect (v : R →ₗ[K] K) {P Q : Matrix n n K}
    {Z Z' : Matrix n n R} {y t : R}
    (hP : Q * P = 1) (hZ : Z * Z' = 1) (hy : y * t = 1)
    (hc : OnConstants v (coeff P Z t)) : IsUnit (gram v P Z t) := by
  obtain ⟨η, hη, he⟩ := hc
  obtain ⟨hl, hr⟩ := inverse_value v (coeff_left hP hZ hy) hη he
  exact ⟨⟨_, _, hr, hl⟩, rfl⟩

/-- The Gram matrix with both operators in the same basis. -/
structure Compatible (J : Matrix n n K) (r : I → Matrix n n K)
    (μ : I → K) (N : Matrix n n K) : Prop where
  perfect : IsUnit J
  alternating : Jᵀ = -J
  similitude : ∀ w, (r w)ᵀ * J * r w = μ w • J
  skew : Nᵀ * J + J * N = 0

/-- Convert a twisted-dual intertwining equation into a similitude. -/
theorem fromDual {A B J : Matrix n n K} {a : K} (inv : B * A = 1)
    (h : (a • Bᵀ) * J = J * A) : Aᵀ * J * A = a • J := by
  rw [Matrix.mul_assoc, ← h, ← Matrix.mul_assoc, Matrix.mul_smul,
    ← transpose_mul, inv, transpose_one, Matrix.smul_mul, Matrix.one_mul]

/-- Produce the Galois-side input to the twisted-dual hom lemma. -/
theorem toDual {A B P : Matrix n n K} {a : K} (inv : A * B = 1)
    (h : Aᵀ * P * A = a • P) : (a • Bᵀ) * P = P * A := by
  rw [Matrix.smul_mul, ← Matrix.mul_smul, ← h, ← Matrix.mul_assoc,
    ← Matrix.mul_assoc, ← transpose_mul, inv, transpose_one, Matrix.one_mul]

variable [Inv I]

/-- The last two arguments have the orientations of the two outputs of
Basis.hom applied to the twisted dual as target and V as source. -/
theorem transport (v : R →ₗ[K] K) {P Q : Matrix n n K} {Z Z' : Matrix n n R} {y t : R}
    {r : I → Matrix n n K} {μ : I → K} {N : Matrix n n K}
    (hP : Q * P = 1) (alt : Pᵀ = -P) (hZ : Z * Z' = 1) (hy : y * t = 1)
    (hr : ∀ w, r w⁻¹ * r w = 1) (hc : OnConstants v (coeff P Z t))
    (hn : (-Nᵀ) * gram v P Z t = gram v P Z t * N)
    (hw : ∀ w, (μ w • (r w⁻¹)ᵀ) * gram v P Z t = gram v P Z t * r w) :
    Compatible (gram v P Z t) r μ N := by
  refine ⟨gram_perfect v hP hZ hy hc, gram_transpose v alt Z t,
    fun w => fromDual (hr w) (hw w), ?_⟩
  rw [← hn, Matrix.neg_mul, add_neg_cancel]

/-- Point of attachment to a period implementation. Take `constants` to
be membership in its constant subalgebra. The family in `extract` is
indexed by Unit. The last argument matches the three conclusions of
the target-first hom lemma after tensoring and singleton reindexing. -/
theorem ofBasisHom (v : R →ₗ[K] K) (constants : R → Prop)
    (extract : ∀ C : Unit → Matrix n n R, (∀ i a b, constants (C i a b)) →
      ∃ η, v η = 1 ∧ ∀ i, η • C i = η • up R ((C i).map v))
    {P Q : Matrix n n K} {Z Z' : Matrix n n R} {y t : R}
    {r : I → Matrix n n K} {μ : I → K} {N : Matrix n n K}
    (hP : Q * P = 1) (alt : Pᵀ = -P) (hZ : Z * Z' = 1) (hy : y * t = 1)
    (hr : ∀ w, r w⁻¹ * r w = 1)
    (hom : (∀ a b, constants (coeff P Z t a b)) ∧
      (-Nᵀ) * (coeff P Z t).map v = (coeff P Z t).map v * N ∧
      ∀ w, (μ w • (r w⁻¹)ᵀ) * (coeff P Z t).map v = (coeff P Z t).map v * r w) :
    Compatible (gram v P Z t) r μ N := by
  obtain ⟨η, hη, he⟩ := extract (fun _ => coeff P Z t) (fun _ => hom.1)
  exact transport v hP alt hZ hy hr ⟨η, hη, he ()⟩ hom.2.1 hom.2.2

/-- Coordinate realization on column vectors. -/
def form (J : Matrix n n K) : LinearMap.BilinForm K (n → K) :=
  Matrix.toLinearMap₂' K J

theorem form_apply (J : Matrix n n K) (x y : n → K) :
    form J x y = x ⬝ᵥ (J *ᵥ y) := Matrix.toLinearMap₂'_apply' J x y

theorem form_alt [CharZero K] {J : Matrix n n K} (h : Jᵀ = -J) :
    (form J).IsAlt := by
  intro x
  rw [form_apply, ← add_self_eq_zero]
  have e : x ⬝ᵥ J *ᵥ x = -(x ⬝ᵥ J *ᵥ x) := by
    calc
      _ = (Jᵀ *ᵥ x) ⬝ᵥ x := by rw [mulVec_transpose, dotProduct_mulVec]
      _ = _ := by rw [h, neg_mulVec, neg_dotProduct, dotProduct_comm _ x]
  exact add_eq_zero_iff_eq_neg.mpr e

theorem form_perfect {J : Matrix n n K} (h : IsUnit J) :
    (form J).Nondegenerate :=
  (Matrix.nondegenerate_of_det_ne_zero
    ((Matrix.isUnit_iff_isUnit_det J).mp h).ne_zero).toLinearMap₂'

theorem form_left (A J : Matrix n n K) (x y : n → K) :
    form J (A *ᵥ x) y = form (Aᵀ * J) x y := by
  rw [form_apply, form_apply, ← mulVec_mulVec, dotProduct_mulVec x, vecMul_transpose]

theorem form_sim {A J : Matrix n n K} {a : K} (h : Aᵀ * J * A = a • J)
    (x y : n → K) : form J (A *ᵥ x) (A *ᵥ y) = a * form J x y := by
  rw [form_left, form_apply, mulVec_mulVec, h, ← form_apply]
  unfold form
  rw [map_smul]
  rfl

theorem form_skew {N J : Matrix n n K} (h : Nᵀ * J + J * N = 0)
    (x y : n → K) : form J (N *ᵥ x) y = -form J x (N *ᵥ y) := by
  rw [form_left, eq_neg_of_add_eq_zero_left h, form_apply, form_apply, neg_mulVec,
    dotProduct_neg, mulVec_mulVec]

/-- Turn the specified inverse matrices into linear equivalences. -/
def action (r : I → Matrix n n K) (hr : ∀ w, r w⁻¹ * r w = 1) (w : I) :
    (n → K) ≃ₗ[K] (n → K) :=
  LinearEquiv.ofLinear (r w).toLin' (r w⁻¹).toLin'
    (by rw [← toLin'_mul, Matrix.mul_eq_one_comm.mp (hr w), toLin'_one])
    (by rw [← toLin'_mul, hr w, toLin'_one])

variable {V : Type*} [AddCommGroup V] [Module K V] [IsAlgClosed K] [CharZero K]

/-- Correct an arbitrary simultaneous linear intertwiner X. The target may
be a different space. The same correction works for every Weil operator
and for monodromy, including when the representation has multiplicities. -/
theorem Compatible.correct {J N : Matrix n n K} {r : I → Matrix n n K} {μ : I → K}
    (h : Compatible J r μ N) (hr : ∀ w, r w⁻¹ * r w = 1)
    {D : LinearMap.BilinForm K V} (d : D.Nondegenerate) (a : D.IsAlt)
    {s : I → V ≃ₗ[K] V} {M : Module.End K V}
    (sim : ∀ w x y, D (s w x) (s w y) = μ w * D x y)
    (skew : ∀ x y, D (M x) y = -D x (M y))
    (X : (n → K) ≃ₗ[K] V)
    (Xr : ∀ w x, X (r w *ᵥ x) = s w (X x))
    (XN : ∀ x, X (N *ᵥ x) = M (X x)) :
    ∃ Y : (n → K) ≃ₗ[K] V, (∀ w x, Y (r w *ᵥ x) = s w (Y x)) ∧
      (∀ x, Y (N *ᵥ x) = M (Y x)) ∧ ∀ x y, D (Y x) (Y y) = form J x y := by
  let B := D.comp X.toLinearMap X.toLinearMap
  have b : B.Nondegenerate := by
    intro x hx
    apply X.injective
    rw [map_zero]
    apply d
    intro y
    obtain ⟨z, rfl⟩ := X.surjective y
    exact hx z
  have ba : B.IsAlt := fun x => a (X x)
  have bs (w : I) (x y : n → K) :
      B (action r hr w x) (action r hr w y) = μ w * B x y := by
    change D (X (r w *ᵥ x)) (X (r w *ᵥ y)) = μ w * D (X x) (X y)
    rw [Xr, Xr, sim]
  have bn (x y : n → K) : B (N.toLin' x) y = -B x (N.toLin' y) := by
    change D (X (N *ᵥ x)) (X y) = -D (X x) (X (N *ᵥ y))
    rw [XN, XN, skew]
  obtain ⟨S, Sr, SN, SD⟩ := fixedMultiplierIsometry
    (r := action r hr) (N := N.toLin') b (form_perfect h.perfect)
    ba (form_alt h.alternating) bs (fun w => form_sim (h.similitude w))
    bn (form_skew h.skew)
  refine ⟨S.trans X, fun w x => ?_, fun x => ?_, SD⟩
  · exact (congrArg X (Sr w x)).trans (Xr w (S x))
  · exact (congrArg X (SN x)).trans (XN (S x))

/-- End-to-end algebra starting at the constant-entry and twisted-dual
hom certificates. The period construction, the GL intertwiner and the
target pairing are external data. -/
theorem periodIsometry (v : R →ₗ[K] K) {P Q : Matrix n n K}
    {Z Z' : Matrix n n R} {y t : R}
    {r : I → Matrix n n K} {μ : I → K} {N : Matrix n n K}
    (hP : Q * P = 1) (alt : Pᵀ = -P) (hZ : Z * Z' = 1) (hy : y * t = 1)
    (hr : ∀ w, r w⁻¹ * r w = 1) (hc : OnConstants v (coeff P Z t))
    (hn : (-Nᵀ) * gram v P Z t = gram v P Z t * N)
    (hw : ∀ w, (μ w • (r w⁻¹)ᵀ) * gram v P Z t = gram v P Z t * r w)
    {D : LinearMap.BilinForm K V} (d : D.Nondegenerate) (a : D.IsAlt)
    {s : I → V ≃ₗ[K] V} {M : Module.End K V}
    (sim : ∀ w x y, D (s w x) (s w y) = μ w * D x y)
    (skew : ∀ x y, D (M x) y = -D x (M y))
    (X : (n → K) ≃ₗ[K] V)
    (Xr : ∀ w x, X (r w *ᵥ x) = s w (X x))
    (XN : ∀ x, X (N *ᵥ x) = M (X x)) :
    ∃ Y : (n → K) ≃ₗ[K] V, (∀ w x, Y (r w *ᵥ x) = s w (Y x)) ∧
      (∀ x, Y (N *ᵥ x) = M (Y x)) ∧
      ∀ x y, D (Y x) (Y y) = form (gram v P Z t) x y :=
  (transport v hP alt hZ hy hr hc hn hw).correct hr d a sim skew X Xr XN

end ReductiveReciprocity.Period
