import ReductiveReciprocity.JLDihedralProjection
import Mathlib.Data.ZMod.Defs
import Mathlib.LinearAlgebra.Span.Defs
import Mathlib.Algebra.Group.Even
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

open ReductiveReciprocity.JLDihedral Matrix

/-! Regression for `ReductiveReciprocity.JLDihedralProjection`. -/

instance : Invertible (8 : ZMod 27) := ⟨17, by decide, by decide⟩

noncomputable instance : Invertible (8 : ℚ) := invertibleOfNonzero (by norm_num)

/-! ## The eight conjugates and the half trace -/

example (i : Fin 8) : dihedral i * dihedralInv i = (1 : Mat ℤ) := dihedral_mul_inv i

/-- Over `ℤ`, without inverting anything: the eight conjugates sum to `4 tr M`. -/
example : ∑ i, conjD i (!![1, 2; 3, 4] : Mat ℤ) = !![20, 0; 0, 20] := by
  rw [sum_conjD]; decide

/-- Over `ZMod 27` the average is the half trace: `tr = 5` and `½ = 14`, so `16 · 1`. -/
example : avgMat (ZMod 27) (!![1, 2; 3, 4] : Mat (ZMod 27)) = !![16, 0; 0, 16] := by
  rw [avgMat_eq]; decide

example : half (E := ZMod 27) (ZMod 27) = 14 := by decide

/-- Trace-free matrices average to zero; scalars are fixed. -/
example : avgMat (ZMod 27) (!![2, 7; 5, 25] : Mat (ZMod 27)) = 0 :=
  avgMat_of_trace_eq_zero (by decide)

example (a : ℚ) : avgMat ℚ (a • (1 : Mat ℚ)) = a • 1 := avgMat_scalar a

/-! ## A positive, non-saturated example over `ZMod 27`

`Λ = {(c, 0, diag(x, -x), u) : c ≡ u mod 3}`. It contains `(3, 0, 0, 0)` but not
`(1, 0, 0, 0)`, so it is not saturated, and it is not a product of coordinate
projections. -/

def diagW {E : Type*} [CommRing E] (v : Coord E) : Prop :=
  v.2.1 = 0 ∧ v.2.2.1 0 1 = 0 ∧ v.2.2.1 1 0 = 0 ∧ v.2.2.1 1 1 = -v.2.2.1 0 0

def lat27 : AddSubgroup (Coord (ZMod 27)) where
  carrier := {v | diagW v ∧ ∃ k, v.1 - v.2.2.2 = 3 * k}
  add_mem' := by
    rintro a b ⟨⟨ha1, ha2, ha3, ha4⟩, ka, hka⟩ ⟨⟨hb1, hb2, hb3, hb4⟩, kb, hkb⟩
    refine ⟨⟨?_, ?_, ?_, ?_⟩, ka + kb, ?_⟩
    · simp [ha1, hb1]
    · simp [ha2, hb2]
    · simp [ha3, hb3]
    · simp [ha4, hb4]; ring
    · simp only [Prod.fst_add, Prod.snd_add]; linear_combination hka + hkb
  zero_mem' := ⟨⟨rfl, rfl, rfl, by simp⟩, 0, by simp⟩
  neg_mem' := by
    rintro a ⟨⟨h1, h2, h3, h4⟩, k, hk⟩
    refine ⟨⟨?_, ?_, ?_, ?_⟩, -k, ?_⟩
    · simp [h1]
    · simp [h2]
    · simp [h3]
    · simp [h4]
    · simp only [Prod.fst_neg, Prod.snd_neg]; linear_combination -hk

theorem lat27_traceFree : TraceFree lat27 := by
  rintro v ⟨⟨h1, -, -, h4⟩, -⟩
  refine ⟨by rw [h1, trace_zero], ?_⟩
  rw [trace_fin_two, h4, add_neg_cancel]

theorem lat27_stable : ConjStable lat27 := by
  constructor
  all_goals
    rintro v ⟨⟨h1, h2, h3, h4⟩, k, hk⟩
    refine ⟨⟨?_, ?_, ?_, ?_⟩, k, hk⟩ <;>
      simp [actD, conjD_formula, rform, sform, h1, h2, h3, h4]
    all_goals ext i j; fin_cases i <;> fin_cases j <;> rfl

theorem lat27_scal8 : Scal8 (ZMod 27) lat27 := by
  rintro v ⟨⟨h1, h2, h3, h4⟩, k, hk⟩
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⅟8 * k, ?_⟩
  · simp [h1]
  · simp [h2]
  · simp [h3]
  · simp [h4]
  · simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    linear_combination (⅟8 : ZMod 27) * hk

/-- `s = diag(1, -1)`. -/
def sDiag : Mat (ZMod 27) := !![1, 0; 0, -1]

theorem mem_v : ((3 : ZMod 27), (0 : Mat (ZMod 27)), sDiag, (0 : ZMod 27)) ∈ lat27 :=
  ⟨⟨rfl, rfl, rfl, rfl⟩, 1, by decide⟩

/-- The projection splits this element inside `Λ`. -/
example : ((3 : ZMod 27), (0 : Mat (ZMod 27)), (0 : Mat (ZMod 27)), (0 : ZMod 27)) ∈ lat27 :=
  proj_mem lat27_traceFree lat27_stable lat27_scal8 mem_v

example : ((0 : ZMod 27), (0 : Mat (ZMod 27)), sDiag, (0 : ZMod 27)) ∈ lat27 :=
  compl_mem lat27_traceFree lat27_stable lat27_scal8 mem_v

/-- Non-saturation: `3 • (1, 0, 0, 0) ∈ Λ` but `(1, 0, 0, 0) ∉ Λ`. -/
example : ((1 : ZMod 27), (0 : Mat (ZMod 27)), (0 : Mat (ZMod 27)), (0 : ZMod 27)) ∉ lat27 := by
  rintro ⟨-, k, hk⟩
  revert hk
  simp only [sub_zero]
  revert k
  decide

example : lat27 ⊓ (projCZ (E := ZMod 27)).ker =
    (lat27 ⊓ (projCZU (E := ZMod 27)).ker) ⊔ (lat27 ⊓ (projCZW (E := ZMod 27)).ker) :=
  kernels_sup lat27_traceFree lat27_stable lat27_scal8

noncomputable example : lat27 ≃+ fibProd lat27 := fibEquiv lat27_traceFree lat27_stable lat27_scal8

/-! ## Negative control 1: without stability the splitting fails

Over `ℚ`, the line `Λ = ℚ · (0, 0, s, 1)` is trace-free and closed under `⅟8`. It is
not stable under `r`, which sends `s` to `-s`. Its element `(0, 0, s, 1)` does not
split, and the two exceptional kernels are zero. -/

def sQ : Mat ℚ := !![1, 0; 0, -1]

def v₀ : Coord ℚ := (0, 0, sQ, 1)

def lineQ : AddSubgroup (Coord ℚ) := (Submodule.span ℚ {v₀}).toAddSubgroup

theorem mem_lineQ {x : Coord ℚ} : x ∈ lineQ ↔ ∃ a : ℚ, a • v₀ = x :=
  Submodule.mem_span_singleton

example : TraceFree lineQ := by
  intro _ hx
  obtain ⟨a, rfl⟩ := mem_lineQ.1 hx
  refine ⟨by simp [v₀], ?_⟩
  simp [v₀, sQ, trace_fin_two]

example : Scal8 ℚ lineQ := fun _ hx => (Submodule.span ℚ {v₀}).smul_mem _ hx

theorem v₀_mem : v₀ ∈ lineQ := mem_lineQ.2 ⟨1, one_smul _ _⟩

theorem lineQ_not_stable : actD 2 v₀ ∉ lineQ := by
  intro h
  obtain ⟨a, ha⟩ := mem_lineQ.1 h
  have h00 := congrArg (fun x : Coord ℚ => x.2.2.1 0 0) ha
  have hu := congrArg (fun x : Coord ℚ => x.2.2.2) ha
  simp [v₀, sQ, actD, conjD_formula, rform] at h00 hu
  rw [hu] at h00
  norm_num at h00

/-- The projection `(0, 0, 0, 1)` is missing. -/
theorem lineQ_no_proj : ((0 : ℚ), (0 : Mat ℚ), (0 : Mat ℚ), (1 : ℚ)) ∉ lineQ := by
  intro h
  obtain ⟨a, ha⟩ := mem_lineQ.1 h
  have h00 := congrArg (fun x : Coord ℚ => x.2.2.1 0 0) ha
  have hu := congrArg (fun x : Coord ℚ => x.2.2.2) ha
  simp [v₀, sQ] at h00 hu
  rw [h00] at hu
  norm_num at hu

/-- The kernel of `(c, z)` is not the sum of the two exceptional kernels. -/
example : lineQ ⊓ (projCZ (E := ℚ)).ker ≠
    (lineQ ⊓ (projCZU (E := ℚ)).ker) ⊔ (lineQ ⊓ (projCZW (E := ℚ)).ker) := by
  intro h
  have hU : lineQ ⊓ (projCZU (E := ℚ)).ker = ⊥ := by
    rw [eq_bot_iff]
    intro x hx
    obtain ⟨hxΛ, hxk⟩ := hx
    obtain ⟨a, rfl⟩ := mem_lineQ.1 hxΛ
    have hk := (mem_ker_projCZU.1 hxk).2.2
    simp [v₀] at hk
    simp [hk]
  have hW : lineQ ⊓ (projCZW (E := ℚ)).ker = ⊥ := by
    rw [eq_bot_iff]
    intro x hx
    obtain ⟨hxΛ, hxk⟩ := hx
    obtain ⟨a, rfl⟩ := mem_lineQ.1 hxΛ
    have hk := congrArg (fun M : Mat ℚ => M 0 0) (mem_ker_projCZW.1 hxk).2.2
    simp [v₀, sQ] at hk
    simp [hk]
  have hv : v₀ ∈ lineQ ⊓ (projCZ (E := ℚ)).ker :=
    ⟨v₀_mem, mem_ker_projCZ.2 ⟨rfl, rfl⟩⟩
  rw [h, hU, hW, bot_sup_eq, AddSubgroup.mem_bot] at hv
  have := congrArg (fun x : Coord ℚ => x.2.2.2) hv
  simp [v₀] at this

/-! ## Negative control 2: stability without `⅟8` is not enough

Over `ℤ`, `Λ = {(0, 0, diag(x, -x), u) : x + u even}` is trace-free and stable under
`r` and `s`. It contains `(0, 0, s, 1)` but not `(0, 0, 0, 1)`: the average needs
division by `2`. -/

def evenLat : AddSubgroup (Coord ℤ) where
  carrier := {v | v.1 = 0 ∧ diagW v ∧ Even (v.2.2.1 0 0 + v.2.2.2)}
  add_mem' := by
    rintro a b ⟨ha0, ⟨ha1, ha2, ha3, ha4⟩, hae⟩ ⟨hb0, ⟨hb1, hb2, hb3, hb4⟩, hbe⟩
    refine ⟨by simp [ha0, hb0], ⟨?_, ?_, ?_, ?_⟩, ?_⟩
    · simp [ha1, hb1]
    · simp [ha2, hb2]
    · simp [ha3, hb3]
    · simp [ha4, hb4]; ring
    · have := hae.add hbe
      simp only [Prod.snd_add, Prod.fst_add, Matrix.add_apply]
      convert this using 1; ring
  zero_mem' := ⟨rfl, ⟨rfl, rfl, rfl, by simp⟩, by simp⟩
  neg_mem' := by
    rintro a ⟨h0, ⟨h1, h2, h3, h4⟩, he⟩
    refine ⟨by simp [h0], ⟨?_, ?_, ?_, ?_⟩, ?_⟩
    · simp [h1]
    · simp [h2]
    · simp [h3]
    · simp [h4]
    · simp only [Prod.snd_neg, Prod.fst_neg, Matrix.neg_apply]
      convert he.neg using 1; ring

example : TraceFree evenLat := by
  rintro v ⟨-, ⟨h1, -, -, h4⟩, -⟩
  refine ⟨by rw [h1, trace_zero], ?_⟩
  rw [trace_fin_two, h4, add_neg_cancel]

theorem evenLat_stable : ConjStable evenLat := by
  constructor
  · rintro v ⟨h0, ⟨h1, h2, h3, h4⟩, he⟩
    refine ⟨h0, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
    · simp [actD, conjD, h1]
    · simp [actD, conjD_formula, rform, h3]
    · simp [actD, conjD_formula, rform, h2]
    · simp [actD, conjD_formula, rform, h4]
    · have key : (conjD 2 v.2.2.1) 0 0 = -v.2.2.1 0 0 := by simp [conjD_formula, rform, h4]
      change Even ((conjD 2 v.2.2.1) 0 0 + v.2.2.2)
      rw [key]
      have : (-v.2.2.1 0 0) * 2 + (v.2.2.1 0 0 + v.2.2.2) = -v.2.2.1 0 0 + v.2.2.2 := by ring
      rw [← this]
      exact (even_two.mul_left _).add he
  · rintro v ⟨h0, ⟨h1, h2, h3, h4⟩, he⟩
    refine ⟨h0, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
    · simp [actD, conjD, h1]
    · simp [actD, conjD_formula, sform, h2]
    · simp [actD, conjD_formula, sform, h3]
    · simp [actD, conjD_formula, sform, h4]
    · simpa [actD, conjD_formula, sform] using he

example : ((0 : ℤ), (0 : Mat ℤ), (!![1, 0; 0, -1] : Mat ℤ), (1 : ℤ)) ∈ evenLat :=
  ⟨rfl, ⟨rfl, rfl, rfl, rfl⟩, ⟨1, by decide⟩⟩

example : ((0 : ℤ), (0 : Mat ℤ), (0 : Mat ℤ), (1 : ℤ)) ∉ evenLat := by
  rintro ⟨-, -, he⟩
  simp at he

#print axioms ReductiveReciprocity.JLDihedral.dihedral_mul_inv
#print axioms ReductiveReciprocity.JLDihedral.sum_conjD
#print axioms ReductiveReciprocity.JLDihedral.conjD_cases
#print axioms ReductiveReciprocity.JLDihedral.avgMat_eq
#print axioms ReductiveReciprocity.JLDihedral.ConjStable.all
#print axioms ReductiveReciprocity.JLDihedral.avg_eq
#print axioms ReductiveReciprocity.JLDihedral.proj_mem
#print axioms ReductiveReciprocity.JLDihedral.compl_mem
#print axioms ReductiveReciprocity.JLDihedral.kernels_inf
#print axioms ReductiveReciprocity.JLDihedral.kernels_sup
#print axioms ReductiveReciprocity.JLDihedral.split_mem
#print axioms ReductiveReciprocity.JLDihedral.toFib_injective
#print axioms ReductiveReciprocity.JLDihedral.toFib_surjective
#print axioms ReductiveReciprocity.JLDihedral.fibEquiv
#print axioms lineQ_not_stable
#print axioms lineQ_no_proj
#print axioms evenLat_stable
