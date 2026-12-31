/-
The discrete criterion of INNER-GL-FULL-CLOSURE.md §6, conditional on
[BR10, Thm. 18.1(b), Prop. 18.2(c)] (stated as `BRDiscrete`).

**Repair (INNER-GL-DISCRETE-INTERFACE-REVIEW).**  The earlier field
`support_iff : ∀ π, Disc π ↔ (support π is a minimal-spaced string)` asserted
that *every* point over a string is discrete.  Together with `unique` it made
the whole automorphic fibre over a string a single point, which is false
already for split `GL₂`: over the support `{1, ν}` the essentially discrete
point and its one-place Steinberg switch are two distinct constituents (the
regression `InnerGL.Test.SplitGL2`).  The correct equivalence is at the level
of **supports** (`disc_support_iff`):

  `S` is a minimal-spaced string of total rank `m`  ⟺  `∃! π, Disc π ∧ support π = S`,

encoded by three fields: necessity for a given discrete member
(`string_of_disc`), existence of a **discrete witness** over every rank-correct
string (`disc_exists`), and uniqueness among discrete members of one support
(`unique`).

* `discrete_param`: an L-algebraic discrete member has a parameter supported
  on one Tate orbit, equal there to `T^j B_{hK}` (uses necessity only);
* `discrete_exists`: conversely every such parameter of dimension `md` is the
  parameter of an L-algebraic discrete member, unique among discrete members;
  the member is the discrete witness of `disc_exists`, not an arbitrary point
  of the fibre.

The support-level part is stated over `SupportData`, which contains no gln
object, so that the regression can instantiate it.  The unitary
continuous-spectrum decoder is the verified core `InnerGL.accepts_iff` /
`decomp_quotient_eq`; its analytic input ([BR10, Thm. 1.1, §7.2], [Sécherre]
U(0)) is recorded only locally, in `InductionRing.u0`.
-/
import InnerGLInterface.Global

namespace InnerGL.Interface

open InnerGL

/-- The support-level data used by the discrete criterion.  No gln object
occurs, so it can be instantiated by a finite model (see the regression). -/
structure SupportData where
  /-- irreducible automorphic representations (constituent sense), up to isomorphism -/
  AutRep : Type
  /-- essentially cuspidal inner representations -/
  Cusp : Type
  /-- unitary split cusps `ρ` -/
  SplitCusp : Type
  /-- the rank `m` -/
  m : ℕ
  cuspRank : Cusp → ℕ
  support : AutRep → Multiset Cusp
  /-- the minimal compatible length `k_ρ` -/
  minLen : SplitCusp → ℕ
  /-- `C(ρ, x)`, start convention -/
  antecedent : SplitCusp → ℝ → Cusp

/-- The support-level projection of the global data. -/
abbrev InnerGLData.toSupportData {F : Type} [Field F] [NumberField F] (D : InnerGLData F) :
    SupportData :=
  ⟨D.AutRep, D.Cusp, D.SplitCusp, D.m, D.cuspRank, D.support, D.minLen, D.antecedent⟩

namespace SupportData

variable (S : SupportData)

/-- The minimal-spaced string of `h` inner cusps of `ρ` starting at `x`:
`C(ρ, x), C(ρ, x + k_ρ), …, C(ρ, x + (h−1)k_ρ)`. -/
noncomputable def string (ρ : S.SplitCusp) (x : ℝ) (h : ℕ) : Multiset S.Cusp :=
  (Multiset.range h).map fun i : ℕ => S.antecedent ρ (x + i * S.minLen ρ)

/-- `P(S)`: the support is a minimal-spaced string of positive length. -/
def IsString (T : Multiset S.Cusp) : Prop :=
  ∃ ρ x h, 0 < h ∧ T = S.string ρ x h

/-- Total rank of a support. -/
def rank (T : Multiset S.Cusp) : ℕ := (T.map S.cuspRank).sum

end SupportData

/-- [BR10, Thm. 18.1(b), Prop. 18.2(c)], stated at the level of supports.
`Disc π` means essentially discrete (discrete after a real norm twist).
* `string_of_disc`: the support of a discrete member is `h > 0` minimal
  cusps of one `ρ`, spaced by `k_ρ` (Prop. 18.2(c): `MW'(ρ', h)` is a
  constituent of the induction from that string);
* `disc_exists`: over every such string of total rank `m` there is a discrete
  member, namely the twisted `MW'(ρ', h)` (Prop. 18.2(c), Thm. 18.1(a));
* `unique`: a discrete member is determined by its support (multiplicity one
  and strong multiplicity one, Thm. 18.1(b)).
Nothing here says that the *other* constituents over a string are discrete. -/
structure BRDiscrete (S : SupportData) (Disc : S.AutRep → Prop) : Prop where
  string_of_disc : ∀ π, Disc π → S.IsString (S.support π)
  disc_exists : ∀ ρ x h, 0 < h → S.rank (S.string ρ x h) = S.m →
    ∃ π, Disc π ∧ S.support π = S.string ρ x h
  unique : ∀ π π', Disc π → Disc π' → S.support π = S.support π' → π = π'

namespace BRDiscrete

variable {S : SupportData} {Disc : S.AutRep → Prop}

/-- **The corrected equivalence (review §2), at the level of supports.**  Given
that every support has total rank `m`, a support carries a discrete member iff
it is a string of rank `m`, and then the discrete member is unique. -/
theorem disc_support_iff (hD : BRDiscrete S Disc) (hrk : ∀ π, S.rank (S.support π) = S.m)
    (T : Multiset S.Cusp) :
    (∃ π, Disc π ∧ S.support π = T) ↔ S.IsString T ∧ S.rank T = S.m := by
  constructor
  · rintro ⟨π, hd, rfl⟩
    exact ⟨hD.string_of_disc π hd, hrk π⟩
  · rintro ⟨⟨ρ, x, h, hh, rfl⟩, hr⟩
    exact hD.disc_exists ρ x h hh hr

/-- Over a rank-`m` string the discrete witness exists and is unique. -/
theorem existsUnique_witness (hD : BRDiscrete S Disc) (ρ : S.SplitCusp) (x : ℝ) (h : ℕ) (hh : 0 < h)
    (hr : S.rank (S.string ρ x h) = S.m) :
    ∃ π, (Disc π ∧ S.support π = S.string ρ x h) ∧
      ∀ π', Disc π' ∧ S.support π' = S.string ρ x h → π' = π := by
  obtain ⟨π, hd, hs⟩ := hD.disc_exists ρ x h hh hr
  exact ⟨π, ⟨hd, hs⟩, fun π' ⟨hd', hs'⟩ => hD.unique π' π hd' hd (hs'.trans hs.symm)⟩

/-- Every point of the fibre over a string other than the discrete witness is
**not** discrete.  (The earlier interface asserted the opposite.) -/
theorem not_disc_of_ne (hD : BRDiscrete S Disc) {π₀ π : S.AutRep} (h₀ : Disc π₀)
    (hs : S.support π = S.support π₀) (hne : π ≠ π₀) : ¬ Disc π :=
  fun hd => hne (hD.unique π π₀ hd h₀ hs)

end BRDiscrete

variable {F : Type} [Field F] [NumberField F] {D : InnerGLData F}

/-- Every support of the global data has total rank `m`. -/
theorem BadulescuRenard.rank_support (hBR : BadulescuRenard D) (π : D.AutRep) :
    D.toSupportData.rank (D.toSupportData.support π) = D.toSupportData.m :=
  hBR.support_rank π

variable {G : Seeds D}

private theorem spaced_support (o : G.Orbit) (j : ℤ) (h : ℕ) :
    G.supportOf ((Multiset.range h).map fun i : ℕ => (o, j + i * (G.K o : ℤ))) =
      D.toSupportData.string (G.seed o).1 ((G.seed o).2 + j) h := by
  rw [Seeds.supportOf, Multiset.map_map, SupportData.string]
  refine Multiset.map_congr rfl fun i _ => ?_
  simp only [Function.comp_apply, Seeds.cusp, Seeds.K]
  congr 1; push_cast; ring

/-- A discrete L-algebraic member has parameter `T^j B_{hK}` on one orbit.
Uses only the necessity field `string_of_disc`. -/
theorem discrete_param (hBR : BadulescuRenard D) {Disc : D.AutRep → Prop}
    (hD : BRDiscrete D.toSupportData Disc)
    (π : D.AutRep) (hπ : D.LAlg π) (hd : Disc π) :
    ∃ o j h, 0 < h ∧ slice (G.param hBR π hπ) o = interval j (h * G.K o) ∧
      ∀ o', o' ≠ o → slice (G.param hBR π hπ) o' = 0 := by
  obtain ⟨ρ, x, h, hh, hsupp⟩ := hD.string_of_disc π hd
  change D.support π = D.toSupportData.string ρ x h at hsupp
  -- the first cusp `C(ρ, x)` is L-algebraic, so `ρ ν^x` is a twist of a seed
  have hmem : D.antecedent ρ x ∈ D.support π := by
    rw [hsupp]; exact Multiset.mem_map.mpr ⟨0, Multiset.mem_range.mpr hh, by simp⟩
  obtain ⟨ρ', x', he, hx'⟩ := (hBR.lalg_iff π).mp hπ _ hmem
  have hpair : (ρ, x) = (ρ', x') := hBR.antecedent_bijective.1 he
  simp only [Prod.mk.injEq] at hpair
  obtain ⟨rfl, rfl⟩ := hpair
  obtain ⟨o, ho, j, hj⟩ := G.seed_surj ρ x (hBR.splitDim_le hmem) hx'
  set P0 := (Multiset.range h).map fun i : ℕ => (o, j + i * (G.K o : ℤ))
  have hP0 : G.supportOf P0 = D.support π := by
    rw [spaced_support, hsupp, ← hj, ho]
  have hP := Classical.choose_spec (G.exists_starts hBR π hπ)
  have heq : Classical.choose (G.exists_starts hBR π hπ) = P0 :=
    G.supportOf_injective hBR (hP.trans hP0.symm)
  refine ⟨o, j, h, hh, ?_, fun o' ho' => ?_⟩
  · rw [Seeds.param, heq, slice_expandP, slice_spacedStarts]
    exact strMul_spaced (G.K o) j h
  · rw [Seeds.param, heq, slice_expandP, slice_spacedStarts_ne _ ho']
    ext t; simp [strMul_apply]

/-- Conversely, `T^j B_{hK}` on one orbit, of dimension `md`, is the parameter
of an L-algebraic discrete member, unique among discrete members of that
support.  The member is the **discrete witness** supplied by `disc_exists`
over the string, not an arbitrary constituent of the fibre. -/
theorem discrete_exists (hBR : BadulescuRenard D) {Disc : D.AutRep → Prop}
    (hD : BRDiscrete D.toSupportData Disc)
    (o : G.Orbit) (j : ℤ) (h : ℕ) (hh : 0 < h) (hd : 0 < D.d)
    (hdim : h * G.K o * G.dimU o = D.d * D.m) :
    ∃ π, Disc π ∧ D.LAlg π ∧
      D.support π = G.supportOf ((Multiset.range h).map fun i : ℕ => (o, j + i * (G.K o : ℤ))) ∧
      ∀ π', Disc π' → D.support π' = D.support π → π' = π := by
  set P0 := (Multiset.range h).map fun i : ℕ => (o, j + i * (G.K o : ℤ))
  have hrank : ((G.supportOf P0).map D.cuspRank).sum = D.m := by
    have h1 := G.rank_sum hBR P0
    have h2 : ((expandP G.K P0).map fun p => G.dimU p.1).sum = h * G.K o * G.dimU o := by
      rw [sum_map_fst_expandP]
      simp [P0, Multiset.map_map, Multiset.map_const', Multiset.sum_replicate]
      ring
    rw [h2, hdim] at h1
    exact Nat.eq_of_mul_eq_mul_left hd h1
  -- the proposed support is the string starting at the seed start `a_o + j`
  have hstr : G.supportOf P0 = D.toSupportData.string (G.seed o).1 ((G.seed o).2 + j) h :=
    spaced_support o j h
  have hr : D.toSupportData.rank (D.toSupportData.string (G.seed o).1 ((G.seed o).2 + j) h) =
      D.toSupportData.m := by
    rw [← hstr]; exact hrank
  -- the discrete witness over that string
  obtain ⟨π, hdisc, hπ⟩ := hD.disc_exists (G.seed o).1 ((G.seed o).2 + j) h hh hr
  have hπ' : D.support π = G.supportOf P0 := hπ.trans hstr.symm
  exact ⟨π, hdisc, G.supportOf_lalg hBR P0 π hπ', hπ',
    fun π' hd' hs => hD.unique π' π hd' hdisc hs⟩

end InnerGL.Interface
