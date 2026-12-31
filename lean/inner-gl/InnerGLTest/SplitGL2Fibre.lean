/-
Regression for INNER-GL-DISCRETE-INTERFACE-REVIEW §1: split `GL₂` over `ℚ`
(`d = 1`, `m = 2`, `ρ = 1`, `K = 1`, `h = 2`), support `{1, ν}`, and a
one-place Steinberg switch.

This is a **standalone finite model** of the support-level data, not an
instantiation of the global interface from actual automorphic forms.  It
records exactly the facts the review uses:

* the points over the support `{ν^x, ν^{x+1}}` include the essentially discrete
  point `π₀ = ν^{x+1/2} ∘ det` and, for every prime `p`, the switch `π_p`
  equal to `π₀` except `St₂ ⊗ ν_p^{x+1/2} ∘ det` at `p` (both local choices are
  constituents of the reducible principal series at `p`; the products are
  automorphic by [Lan79, Lemma 1, Prop. 2]);
* `π₀` and `π_p` have the same support and the same infinitesimal exponents at
  infinity, and differ in the monodromy rank at `p` (`0` versus `1`);
* only `π₀` is essentially discrete ([BR10, Prop. 18.2(c)]).

Results:
* `old_interface_unsatisfiable`: **no** predicate `Disc` satisfies the earlier
  fields `support_iff` + `unique` on this model (they force the fibre to be a
  single point);
* `new_interface_holds`: the repaired `BRDiscrete` holds with `Disc` = "is the
  constant point";
* `witness_is_const`, `steinberg_not_disc`: the selected discrete witness over
  `{1, ν}` is `π₀`, and every Steinberg switch is non-discrete.

The second part checks the `(K−1)/2` normalization on the quaternion test of
review §3 and the place-tied minimal length.
-/
import InnerGLInterface
import InnerGLCore

namespace InnerGL.Test.SplitGL2

open InnerGL InnerGL.Interface

/-- Local choice of the restricted tensor product at the finite places. -/
inductive Choice where
  /-- the character `ν^{x+1/2} ∘ det` at every finite place -/
  | const
  /-- `St₂ ⊗ ν_p^{x+1/2} ∘ det` at the prime `p`, the character elsewhere -/
  | steinberg (p : ℕ)
  deriving DecidableEq

/-- A point of the fibre: the start `x` of the support `{ν^x, ν^{x+1}}` and the
local choice.  (`x = 0` is the support `{1, ν}`.) -/
abbrev Pt := ℝ × Choice

/-- The support-level model: inner = split `GL_1` cusps `ν^x` (`d = 1`, `K = 1`). -/
noncomputable abbrev model : SupportData where
  AutRep := Pt
  Cusp := ℝ
  SplitCusp := Unit
  m := 2
  cuspRank := fun _ => 1
  support := fun π => (Multiset.range 2).map fun i : ℕ => π.1 + i
  minLen := fun _ => 1
  antecedent := fun _ x => x

/-- Essentially discrete: the constant choice. -/
def Disc (π : Pt) : Prop := π.2 = Choice.const

/-- Monodromy rank of the local parameter at the prime `q`. -/
def monRank : Pt → ℕ → ℕ
  | (_, .const), _ => 0
  | (_, .steinberg p), q => if q = p then 1 else 0

/-- Infinitesimal exponents at infinity (common to the fibre). -/
noncomputable def infExps (π : Pt) : Multiset ℝ := (Multiset.range 2).map fun i : ℕ => π.1 + i

/-- The essentially discrete point over `{1, ν}` and its Steinberg switch at `p`. -/
def π₀ : Pt := (0, .const)
def πSt (p : ℕ) : Pt := (0, .steinberg p)

theorem support_eq_string (π : Pt) : model.support π = model.string () π.1 2 := by
  simp [model, SupportData.string]

theorem support_one_nu (p : ℕ) :
    model.support π₀ = {0, 1} ∧ model.support (πSt p) = model.support π₀ := by
  refine ⟨?_, rfl⟩
  simp [model, π₀, Multiset.range_succ]
  exact Multiset.cons_swap _ _ _

/-- Same infinitesimal exponents at infinity, different monodromy rank at `p`. -/
theorem same_infinity_different_at_p (p : ℕ) :
    infExps (πSt p) = infExps π₀ ∧ monRank (πSt p) p = 1 ∧ monRank π₀ p = 0 ∧ πSt p ≠ π₀ := by
  refine ⟨rfl, by simp [monRank, πSt], rfl, fun h => ?_⟩
  have := congrArg Prod.snd h
  simp [πSt, π₀] at this

/-- The **earlier** interface, kept here only to refute it. -/
structure OldBRDiscrete (S : SupportData) (D : S.AutRep → Prop) : Prop where
  support_iff : ∀ π, D π ↔ ∃ ρ x h, 0 < h ∧ S.support π = S.string ρ x h
  unique : ∀ π π', D π → D π' → S.support π = S.support π' → π = π'

/-- **The earlier interface is unsatisfiable on split `GL₂`**: whatever `Disc'`
is, its two fields force `π₀ = π_p`. -/
theorem old_interface_unsatisfiable (Disc' : Pt → Prop) : ¬ OldBRDiscrete model Disc' := by
  intro h
  have h0 : Disc' π₀ := (h.support_iff π₀).mpr ⟨(), 0, 2, two_pos, support_eq_string π₀⟩
  have h1 : Disc' (πSt 2) := (h.support_iff (πSt 2)).mpr ⟨(), 0, 2, two_pos, support_eq_string _⟩
  exact (same_infinity_different_at_p 2).2.2.2 (h.unique _ _ h1 h0 (support_one_nu 2).2)

private theorem pair_inj {a b : ℝ}
    (h : (Multiset.range 2).map (fun i : ℕ => a + i) = (Multiset.range 2).map (fun i : ℕ => b + i)) :
    a = b := by
  have ha : a ∈ (Multiset.range 2).map (fun i : ℕ => b + i) := by
    rw [← h]; exact Multiset.mem_map.mpr ⟨0, by simp, by simp⟩
  have hb : b ∈ (Multiset.range 2).map (fun i : ℕ => a + i) := by
    rw [h]; exact Multiset.mem_map.mpr ⟨0, by simp, by simp⟩
  obtain ⟨i, hi, hia⟩ := Multiset.mem_map.mp ha
  obtain ⟨k, hk, hkb⟩ := Multiset.mem_map.mp hb
  have hi2 : i < 2 := Multiset.mem_range.mp hi
  have hk2 : k < 2 := Multiset.mem_range.mp hk
  interval_cases i <;> interval_cases k <;> push_cast at hia hkb <;> linarith

/-- **The repaired interface holds on the model.** -/
theorem new_interface_holds : BRDiscrete model Disc where
  string_of_disc π _ := ⟨(), π.1, 2, two_pos, support_eq_string π⟩
  disc_exists ρ x h hh hr := by
    have hh2 : h = 2 := by
      simpa [SupportData.rank, SupportData.string, model] using hr
    subst hh2
    exact ⟨(x, .const), rfl, by simp [model, SupportData.string]⟩
  unique π π' hd hd' hs := by
    obtain ⟨a, c⟩ := π
    obtain ⟨b, c'⟩ := π'
    simp only [Disc] at hd hd'
    subst hd hd'
    have hab : a = b := pair_inj hs
    subst hab; rfl

/-- The discrete witness selected over `{1, ν}` (start `x = 0`) is `π₀`. -/
theorem witness_is_const :
    ∀ π, (Disc π ∧ model.support π = model.string () 0 2) → π = π₀ := by
  obtain ⟨w, hw, huniq⟩ := new_interface_holds.existsUnique_witness () 0 2 two_pos
    (by simp [SupportData.rank, SupportData.string, model])
  have h0 : π₀ = w := huniq π₀ ⟨rfl, support_eq_string π₀⟩
  intro π hπ
  rw [huniq π hπ, ← h0]

/-- Every Steinberg switch is non-discrete although it has the same support. -/
theorem steinberg_not_disc (p : ℕ) : ¬ Disc (πSt p) :=
  new_interface_holds.not_disc_of_ne (π₀ := π₀) (show Disc π₀ from rfl) (support_one_nu p).2
    (same_infinity_different_at_p p).2.2.2

/-! ### `(K−1)/2` normalization: the quaternion test (review §3) -/

/-- `D` quaternion, `K = 2`, `ρ = 1`, `x = 0`: the start reading gives the
L-algebraic exponents `0, 1` (transfer `MW(1, 2) ν^{1/2}`); the centre reading
`MW(1, 2) ν^0` gives `−1/2, 1/2`, which are not integral. -/
theorem quaternion_normalization :
    startExps 0 2 = {0, 1} ∧ startCentre 0 2 = 1 / 2 ∧
      mwExps (startCentre 0 2) 2 = startExps 0 2 ∧ ¬ IntegralExps (mwExps 0 2) :=
  ⟨start_reading_K2, startCentre_K2, mwExps_start 0 2, centre_reading_K2.2⟩

/-- The discrete member over `h = 2` strings with `K = 2` (start `0`) transfers to
`MW(1, 4) ν^{3/2}`, whose exponents are the two strings `0, 1` and `2, 3`. -/
theorem discrete_transfer_K2 :
    startCentre 0 (2 * 2) = 3 / 2 ∧
      mwExps (startCentre 0 (2 * 2)) (2 * 2) =
        ((Multiset.range 2).map fun i : ℕ => startExps (0 + i * 2) 2).join := by
  refine ⟨by norm_num [startCentre], discrete_centre 0 2 2⟩

/-! ### The minimal length is read at the actual places

`globalLen` of the list of actual nonsplit places (`InnerGLData.placeData`).
With a quaternion algebra ramified at one prime `p` and at no real place:
an unramified principal-series seed at `p` (two blocks `(1,1)`) needs `K = 2`;
a Steinberg seed at `p` (one block `(1,2)`) needs `K = 1`.  A synthetic extra
place can no longer be added: the list is determined by `ramFin`, `ramReal`
and the seed's family. -/

example : globalLen [(2, [⟨1, 1⟩, ⟨1, 1⟩])] = 2 := by decide
example : globalLen [(2, [⟨1, 2⟩])] = 1 := by decide
-- the same seed with `D` also ramified at a real place where it has a character: `K = 2`
example : globalLen [(2, [⟨1, 2⟩]), (2, [⟨1, 1⟩, ⟨1, 1⟩])] = 2 := by decide
-- index-3 algebra, seed `St₂` at the ramified prime: `s = 3 ∤ 2`, so `K = 3`
example : globalLen [(3, [⟨1, 2⟩])] = 3 := by decide

end InnerGL.Test.SplitGL2
