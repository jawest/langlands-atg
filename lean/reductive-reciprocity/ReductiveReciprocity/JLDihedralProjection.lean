import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Group.Subgroup.Ker
import Mathlib.Algebra.Group.Submonoid.BigOperators
import Mathlib.Tactic.Abel
import Mathlib.Algebra.Group.Equiv.Basic
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Data.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Dihedral averaging and the integral intersection of the exceptional fields

The linear and integral argument of `INNER-SPEH-SAME-FIELD.md`
("The intersection is exact, even before computing ranks"), as used in
`INNER-SPEH-THREE-FIELDS.md`, §4. No Galois theory is formalized.

Let `O` be a commutative ring with `8` invertible (for example `ℤ₃`) and `E` an
`O`-algebra (for example `ℚ₃(i)`). Simultaneous coordinates are `(c, z, w, u)`, with
scalars `c, u ∈ E` and matrices `z, w ∈ M₂(E)`. The simultaneous image `Λ` is an
arbitrary additive subgroup. It is *not* assumed saturated or a product of its
projections. The hypotheses are explicit:
* the `z, w` coordinates of `Λ` are trace-free;
* `Λ` is closed under multiplication by `⅟8 ∈ O`;
* `Λ` is stable under simultaneous conjugation of `z, w` by the two dihedral
  generators `r = [[0,-1],[1,0]]` and `s = [[1,0],[0,-1]]`, fixing `c, u`.

Averaging conjugation by the eight explicit matrices `±1, ±r, ±s, ±rs` sends a
matrix to half its trace times `1`. Hence `(c, 0, 0, u) ∈ Λ` for every
`(c, z, w, u) ∈ Λ`. On the kernel of `(c, z)`, the kernels of the two exceptional
projections `(c, z, u)` and `(c, z, w)` sum to the whole kernel and meet
trivially. Equivalently, `Λ` is the fibre product of its two exceptional
projections over the common `(c, z)` quotient.
-/

namespace ReductiveReciprocity.JLDihedral

open Matrix

/-- `2 × 2` matrices. -/
abbrev Mat (E : Type*) [CommRing E] := Matrix (Fin 2) (Fin 2) E

section matrices

variable {E : Type*} [CommRing E]

/-- The eight elements `1, -1, r, -r, s, -s, rs, -rs` of the dihedral group. -/
def dihedral : Fin 8 → Mat E :=
  ![!![1, 0; 0, 1], !![-1, 0; 0, -1], !![0, -1; 1, 0], !![0, 1; -1, 0],
    !![1, 0; 0, -1], !![-1, 0; 0, 1], !![0, 1; 1, 0], !![0, -1; -1, 0]]

/-- Their inverses. -/
def dihedralInv : Fin 8 → Mat E :=
  ![!![1, 0; 0, 1], !![-1, 0; 0, -1], !![0, 1; -1, 0], !![0, -1; 1, 0],
    !![1, 0; 0, -1], !![-1, 0; 0, 1], !![0, 1; 1, 0], !![0, -1; -1, 0]]

theorem dihedral_mul_inv (i : Fin 8) : dihedral i * dihedralInv i = (1 : Mat E) := by
  rw [Matrix.one_fin_two]
  fin_cases i <;> simp [dihedral, dihedralInv, Matrix.mul_fin_two]

theorem dihedralInv_mul (i : Fin 8) : dihedralInv i * dihedral i = (1 : Mat E) := by
  rw [Matrix.one_fin_two]
  fin_cases i <;> simp [dihedral, dihedralInv, Matrix.mul_fin_two]

/-- The generators `r` and `s` (entries `2` and `4` of the list). -/
abbrev rMat : Mat E := dihedral 2
abbrev rInv : Mat E := dihedralInv 2
abbrev sMat : Mat E := dihedral 4

/-- Conjugation by the `i`-th dihedral matrix. -/
def conjD (i : Fin 8) (M : Mat E) : Mat E := dihedral i * M * dihedralInv i

/-- Conjugation by `r`, `s` and `rs` in coordinates. -/
def rform (M : Mat E) : Mat E := !![M 1 1, -M 1 0; -M 0 1, M 0 0]
def sform (M : Mat E) : Mat E := !![M 0 0, -M 0 1; -M 1 0, M 1 1]
def rsform (M : Mat E) : Mat E := !![M 1 1, M 1 0; M 0 1, M 0 0]

theorem conjD_formula (i : Fin 8) (M : Mat E) :
    conjD i M = ![M, M, rform M, rform M, sform M, sform M, rsform M, rsform M] i := by
  obtain ⟨a, b, c, d, rfl⟩ : ∃ a b c d : E, M = !![a, b; c, d] :=
    ⟨_, _, _, _, Matrix.eta_fin_two M⟩
  fin_cases i <;> simp [conjD, dihedral, dihedralInv, Matrix.mul_fin_two, rform, sform, rsform]

/-- **Half trace.** The eight conjugates sum to `4 tr M · 1`. -/
theorem sum_conjD (M : Mat E) : ∑ i, conjD i M = (4 * trace M) • (1 : Mat E) := by
  simp only [conjD_formula, Fin.sum_univ_eight]
  ext a b
  fin_cases a <;> fin_cases b <;> simp [rform, sform, rsform, trace_fin_two] <;> ring

theorem trace_conjD (i : Fin 8) (M : Mat E) : trace (conjD i M) = trace M := by
  rw [conjD, trace_mul_comm, ← mul_assoc, dihedralInv_mul, one_mul]

/-- Each conjugation is the identity, conjugation by `r`, by `s`, or by `r` after `s`. -/
theorem conjD_cases (i : Fin 8) :
    conjD i = (fun M : Mat E => M) ∨ conjD i = conjD (E := E) 2 ∨ conjD i = conjD (E := E) 4 ∨
      conjD i = (fun M : Mat E => conjD 2 (conjD 4 M)) := by
  fin_cases i
  · left; funext M; rw [conjD_formula]; rfl
  · left; funext M; rw [conjD_formula]; rfl
  · right; left; rfl
  · right; left; funext M; rw [conjD_formula, conjD_formula]; rfl
  · right; right; left; rfl
  · right; right; left; funext M; rw [conjD_formula, conjD_formula]; rfl
  all_goals
    right; right; right; funext M
    rw [conjD_formula, conjD_formula, conjD_formula]
    ext a b; fin_cases a <;> fin_cases b <;> simp [rform, sform, rsform]

end matrices

section averaging

variable {O E : Type*} [CommRing O] [CommRing E] [Algebra O E] [Invertible (8 : O)]

/-- The dihedral average `e(M) = ⅟8 ∑ γ M γ⁻¹`. -/
noncomputable def avgMat (O : Type*) [CommRing O] [Algebra O E] [Invertible (8 : O)]
    (M : Mat E) : Mat E :=
  (⅟8 : O) • ∑ i, conjD i M

/-- One half in `E`, coming from `⅟8 ∈ O`. -/
noncomputable def half (O : Type*) [CommRing O] [Algebra O E] [Invertible (8 : O)] : E :=
  algebraMap O E (4 * ⅟8)

theorem two_mul_half : 2 * half (E := E) O = 1 := by
  rw [half, show (2 : E) = algebraMap O E 2 from (map_ofNat _ 2).symm, ← map_mul,
    ← mul_assoc, show (2 : O) * 4 = 8 by norm_num, mul_invOf_self, map_one]

/-- **The average is the half-trace times the identity.** -/
theorem avgMat_eq (M : Mat E) : avgMat O M = (half O * trace M) • (1 : Mat E) := by
  rw [avgMat, sum_conjD, ← smul_assoc]
  congr 1
  rw [half, Algebra.smul_def, map_mul, show (algebraMap O E) 4 = 4 from map_ofNat _ 4]
  ring

theorem avgMat_of_trace_eq_zero {M : Mat E} (h : trace M = 0) : avgMat O M = 0 := by
  rw [avgMat_eq, h, mul_zero, zero_smul]

theorem avgMat_scalar (a : E) : avgMat O (a • (1 : Mat E)) = a • 1 := by
  rw [avgMat_eq, trace_smul, trace_one, Fintype.card_fin, smul_eq_mul]
  simp only [Nat.cast_ofNat]
  rw [show half O * (a * 2) = a * (2 * half O) by ring, two_mul_half, mul_one]

end averaging

/-! ## Simultaneous coordinates -/

section coordinates

variable {E : Type*} [CommRing E]

/-- Simultaneous coordinates `(c, z, w, u)`. -/
abbrev Coord (E : Type*) [CommRing E] := E × Mat E × Mat E × E

/-- Simultaneous conjugation of the two matrix coordinates by the `i`-th dihedral
matrix, fixing the scalar coordinates. -/
def actD (i : Fin 8) (v : Coord E) : Coord E :=
  (v.1, conjD i v.2.1, conjD i v.2.2.1, v.2.2.2)

/-- `actD 2` is conjugation by `r = [[0,-1],[1,0]]` and `actD 4` by `s = [[1,0],[0,-1]]`. -/
theorem actD_two (v : Coord E) :
    actD 2 v = (v.1, !![0, -1; 1, 0] * v.2.1 * !![0, 1; -1, 0],
      !![0, -1; 1, 0] * v.2.2.1 * !![0, 1; -1, 0], v.2.2.2) := rfl

theorem actD_four (v : Coord E) :
    actD 4 v = (v.1, !![1, 0; 0, -1] * v.2.1 * !![1, 0; 0, -1],
      !![1, 0; 0, -1] * v.2.2.1 * !![1, 0; 0, -1], v.2.2.2) := rfl

/-- The matrix coordinates are trace-free. -/
def TraceFree (Λ : AddSubgroup (Coord E)) : Prop :=
  ∀ v ∈ Λ, trace v.2.1 = 0 ∧ trace v.2.2.1 = 0

/-- Stability under the two dihedral generators `r` and `s`. -/
structure ConjStable (Λ : AddSubgroup (Coord E)) : Prop where
  r : ∀ v ∈ Λ, actD 2 v ∈ Λ
  s : ∀ v ∈ Λ, actD 4 v ∈ Λ

/-- Explicit closure under `⅟8`. -/
def Scal8 (O : Type*) [CommRing O] [Algebra O E] [Invertible (8 : O)]
    (Λ : AddSubgroup (Coord E)) : Prop :=
  ∀ v ∈ Λ, (⅟8 : O) • v ∈ Λ

/-- Stability under the generators gives stability under all eight matrices. -/
theorem ConjStable.all {Λ : AddSubgroup (Coord E)} (hΛ : ConjStable Λ) (i : Fin 8)
    {v : Coord E} (hv : v ∈ Λ) : actD i v ∈ Λ := by
  rcases conjD_cases (E := E) i with h | h | h | h
  · have : actD i v = v := by simp only [actD, h]
    rw [this]; exact hv
  · have : actD i v = actD 2 v := by simp only [actD, h]
    rw [this]; exact hΛ.r _ hv
  · have : actD i v = actD 4 v := by simp only [actD, h]
    rw [this]; exact hΛ.s _ hv
  · have : actD i v = actD 2 (actD 4 v) := by simp only [actD, h]
    rw [this]; exact hΛ.r _ (hΛ.s _ hv)

end coordinates

/-! ## The integral projection -/

section projection

variable {O E : Type*} [CommRing O] [CommRing E] [Algebra O E] [Invertible (8 : O)]
variable {Λ : AddSubgroup (Coord E)}

/-- The dihedral average on simultaneous coordinates. -/
noncomputable def avg (O : Type*) [CommRing O] [Algebra O E] [Invertible (8 : O)]
    (v : Coord E) : Coord E :=
  (⅟8 : O) • ∑ i, actD i v

theorem invOf_eight_smul_eight {X : Type*} [AddCommGroup X] [Module O X] (x : X) :
    (⅟8 : O) • (8 • x) = x := by
  rw [← Nat.cast_smul_eq_nsmul O, smul_smul, Nat.cast_ofNat, invOf_mul_self, one_smul]

/-- The average fixes the scalar coordinates and averages the matrices. -/
theorem avg_eq (v : Coord E) : avg O v = (v.1, avgMat O v.2.1, avgMat O v.2.2.1, v.2.2.2) := by
  rw [avg]
  refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_))
  · rw [Prod.smul_fst, Prod.fst_sum]
    simp only [actD, Finset.sum_const, Finset.card_univ, Fintype.card_fin]
    exact invOf_eight_smul_eight _
  · rw [Prod.smul_snd, Prod.smul_fst, Prod.snd_sum, Prod.fst_sum]
    rfl
  · rw [Prod.smul_snd, Prod.smul_snd, Prod.smul_fst, Prod.snd_sum, Prod.snd_sum, Prod.fst_sum]
    rfl
  · rw [Prod.smul_snd, Prod.smul_snd, Prod.smul_snd, Prod.snd_sum, Prod.snd_sum, Prod.snd_sum]
    simp only [actD, Finset.sum_const, Finset.card_univ, Fintype.card_fin]
    exact invOf_eight_smul_eight _

theorem avg_mem (hΛ : ConjStable Λ) (h8 : Scal8 O Λ) {v : Coord E} (hv : v ∈ Λ) :
    avg O v ∈ Λ :=
  h8 _ (sum_mem fun i _ => hΛ.all i hv)

/-- **Integral projection.** The stable simultaneous image contains `(c, 0, 0, u)`
for each of its elements `(c, z, w, u)`. -/
theorem proj_mem (htf : TraceFree Λ) (hΛ : ConjStable Λ) (h8 : Scal8 O Λ) {v : Coord E}
    (hv : v ∈ Λ) : (v.1, 0, 0, v.2.2.2) ∈ Λ := by
  have h := avg_mem hΛ h8 hv
  rwa [avg_eq, avgMat_of_trace_eq_zero (htf v hv).1,
    avgMat_of_trace_eq_zero (htf v hv).2] at h

/-- The complementary projection `(0, z, w, 0)` also lies in the image. -/
theorem compl_mem (htf : TraceFree Λ) (hΛ : ConjStable Λ) (h8 : Scal8 O Λ) {v : Coord E}
    (hv : v ∈ Λ) : (0, v.2.1, v.2.2.1, 0) ∈ Λ := by
  have h := Λ.sub_mem hv (proj_mem htf hΛ h8 hv)
  have e : v - (v.1, 0, 0, v.2.2.2) = (0, v.2.1, v.2.2.1, 0) := by
    ext <;> simp
  rwa [e] at h

end projection

/-! ## The two exceptional kernels -/

section kernels

variable {E : Type*} [CommRing E]

/-- The common quotient `(c, z)`. -/
def projCZ : Coord E →+ E × Mat E where
  toFun v := (v.1, v.2.1)
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The exceptional projection retaining `(c, z, u)`. -/
def projCZU : Coord E →+ E × Mat E × E where
  toFun v := (v.1, v.2.1, v.2.2.2)
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The exceptional projection retaining `(c, z, w)`. -/
def projCZW : Coord E →+ E × Mat E × Mat E where
  toFun v := (v.1, v.2.1, v.2.2.1)
  map_zero' := rfl
  map_add' _ _ := rfl

theorem mem_ker_projCZ {v : Coord E} : v ∈ (projCZ (E := E)).ker ↔ v.1 = 0 ∧ v.2.1 = 0 := by
  rw [AddMonoidHom.mem_ker]; exact Prod.mk_eq_zero

theorem mem_ker_projCZU {v : Coord E} :
    v ∈ (projCZU (E := E)).ker ↔ v.1 = 0 ∧ v.2.1 = 0 ∧ v.2.2.2 = 0 := by
  rw [AddMonoidHom.mem_ker]
  change (v.1, v.2.1, v.2.2.2) = 0 ↔ _
  simp [Prod.mk_eq_zero]

theorem mem_ker_projCZW {v : Coord E} :
    v ∈ (projCZW (E := E)).ker ↔ v.1 = 0 ∧ v.2.1 = 0 ∧ v.2.2.1 = 0 := by
  rw [AddMonoidHom.mem_ker]
  change (v.1, v.2.1, v.2.2.1) = 0 ↔ _
  simp [Prod.mk_eq_zero]

/-- The two exceptional kernels meet trivially. No hypothesis is needed. -/
theorem kernels_inf (Λ : AddSubgroup (Coord E)) :
    (Λ ⊓ (projCZU (E := E)).ker) ⊓ (Λ ⊓ (projCZW (E := E)).ker) = ⊥ := by
  rw [eq_bot_iff]
  intro v hv
  obtain ⟨⟨-, hu⟩, ⟨-, hw⟩⟩ := hv
  have hu := mem_ker_projCZU.1 hu
  have hw := mem_ker_projCZW.1 hw
  rw [AddSubgroup.mem_bot]
  ext <;> simp [hu.1, hu.2.1, hu.2.2, hw.2.2]

variable {O : Type*} [CommRing O] [Algebra O E] [Invertible (8 : O)]
variable {Λ : AddSubgroup (Coord E)}

/-- **The exceptional kernels sum to the kernel of `(c, z)`**, inside `Λ` itself. -/
theorem kernels_sup (htf : TraceFree Λ) (hΛ : ConjStable Λ) (h8 : Scal8 O Λ) :
    Λ ⊓ (projCZ (E := E)).ker = (Λ ⊓ (projCZU (E := E)).ker) ⊔ (Λ ⊓ (projCZW (E := E)).ker) := by
  apply le_antisymm
  · intro v hvk
    obtain ⟨hv, hk⟩ := hvk
    have hk := mem_ker_projCZ.1 hk
    have e : v = (0, 0, v.2.2.1, 0) + (0, 0, 0, v.2.2.2) := by
      ext <;> simp [hk.1, hk.2]
    rw [e]
    apply AddSubgroup.add_mem_sup
    · refine ⟨?_, mem_ker_projCZU.2 ⟨rfl, rfl, rfl⟩⟩
      have := compl_mem htf hΛ h8 hv
      rwa [hk.2] at this
    · refine ⟨?_, mem_ker_projCZW.2 ⟨rfl, rfl, rfl⟩⟩
      have := proj_mem htf hΛ h8 hv
      rwa [hk.1] at this
  · refine sup_le (inf_le_inf_left _ fun v hv => ?_) (inf_le_inf_left _ fun v hv => ?_)
    · rw [mem_ker_projCZU] at hv; exact mem_ker_projCZ.2 ⟨hv.1, hv.2.1⟩
    · rw [mem_ker_projCZW] at hv; exact mem_ker_projCZ.2 ⟨hv.1, hv.2.1⟩

/-- Pointwise form: an element `(0, 0, w, u)` of `Λ` splits as
`(0, 0, w, 0) + (0, 0, 0, u)` with both summands in `Λ`. -/
theorem split_mem (htf : TraceFree Λ) (hΛ : ConjStable Λ) (h8 : Scal8 O Λ) {w : Mat E} {u : E}
    (h : ((0 : E), (0 : Mat E), w, u) ∈ Λ) :
    ((0 : E), (0 : Mat E), w, (0 : E)) ∈ Λ ∧ ((0 : E), (0 : Mat E), (0 : Mat E), u) ∈ Λ :=
  ⟨compl_mem htf hΛ h8 h, proj_mem htf hΛ h8 h⟩

end kernels

/-! ## The fibre product -/

section fibre

variable {E : Type*} [CommRing E]

/-- The difference of the common `(c, z)` readings. -/
def diffCZ : (E × Mat E × E) × (E × Mat E × Mat E) →+ E × Mat E where
  toFun p := (p.1.1 - p.2.1, p.1.2.1 - p.2.2.1)
  map_zero' := by simp
  map_add' p q := by ext <;> simp <;> abel

/-- The fibre product of the two exceptional images over the common quotient. -/
def fibProd (Λ : AddSubgroup (Coord E)) :
    AddSubgroup ((E × Mat E × E) × (E × Mat E × Mat E)) :=
  ((Λ.map projCZU).prod (Λ.map projCZW)) ⊓ (diffCZ (E := E)).ker

/-- The map from `Λ` to the fibre product. -/
def toFib (Λ : AddSubgroup (Coord E)) : Λ →+ fibProd Λ where
  toFun v := ⟨(projCZU v.1, projCZW v.1), ⟨⟨⟨v.1, v.2, rfl⟩, ⟨v.1, v.2, rfl⟩⟩,
    AddMonoidHom.mem_ker.2 (Prod.ext (sub_self v.1.1) (sub_self v.1.2.1))⟩⟩
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The map to the fibre product is injective, with no hypothesis. -/
theorem toFib_injective (Λ : AddSubgroup (Coord E)) : Function.Injective (toFib Λ) := by
  intro v v' h
  have h1 := congrArg (fun p => p.1.1) h
  have h2 := congrArg (fun p => p.1.2) h
  simp only [toFib, AddMonoidHom.coe_mk, ZeroHom.coe_mk, projCZU, projCZW,
    Prod.mk.injEq] at h1 h2
  exact Subtype.ext (Prod.ext h1.1 (Prod.ext h1.2.1 (Prod.ext h2.2.2 h1.2.2)))

variable {O : Type*} [CommRing O] [Algebra O E] [Invertible (8 : O)]
variable {Λ : AddSubgroup (Coord E)}

/-- **Surjectivity.** Two exceptional readings agreeing on `(c, z)` come from one
element of `Λ`. -/
theorem toFib_surjective (htf : TraceFree Λ) (hΛ : ConjStable Λ) (h8 : Scal8 O Λ) :
    Function.Surjective (toFib Λ) := by
  rintro ⟨⟨a, b⟩, hab⟩
  obtain ⟨hprod, hd⟩ := hab
  obtain ⟨⟨v₁, hv₁, rfl⟩, ⟨v₂, hv₂, rfl⟩⟩ := AddSubgroup.mem_prod.1 hprod
  have hd := AddMonoidHom.mem_ker.1 hd
  change (v₁.1 - v₂.1, v₁.2.1 - v₂.2.1) = (0 : E × Mat E) at hd
  simp only [Prod.mk_eq_zero, sub_eq_zero] at hd
  have hk : ((0 : E), (0 : Mat E), v₁.2.2.1 - v₂.2.2.1, (0 : E)) ∈ Λ := by
    have h := compl_mem htf hΛ h8 (Λ.sub_mem hv₁ hv₂)
    have e : (v₁ - v₂).2.1 = 0 := by rw [Prod.snd_sub, Prod.fst_sub, hd.2, sub_self]
    rwa [e] at h
  refine ⟨⟨v₁ - (0, 0, v₁.2.2.1 - v₂.2.2.1, 0), Λ.sub_mem hv₁ hk⟩, ?_⟩
  apply Subtype.ext
  refine Prod.ext ?_ ?_
  · change (v₁.1 - 0, v₁.2.1 - 0, v₁.2.2.2 - 0) = (v₁.1, v₁.2.1, v₁.2.2.2)
    simp only [sub_zero]
  · change (v₁.1 - 0, v₁.2.1 - 0, v₁.2.2.1 - (v₁.2.2.1 - v₂.2.2.1)) = (v₂.1, v₂.2.1, v₂.2.2.1)
    rw [sub_zero, sub_zero, sub_sub_cancel, hd.1, hd.2]

/-- **Fibre product.** Under the stability hypotheses `Λ` is isomorphic to the fibre
product of its two exceptional images over the `(c, z)` quotient. -/
noncomputable def fibEquiv (htf : TraceFree Λ) (hΛ : ConjStable Λ) (h8 : Scal8 O Λ) :
    Λ ≃+ fibProd Λ :=
  AddEquiv.ofBijective (toFib Λ) ⟨toFib_injective Λ, toFib_surjective htf hΛ h8⟩

end fibre

end ReductiveReciprocity.JLDihedral
