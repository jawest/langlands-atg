/-
The discrete criterion of INNER-GL-FULL-CLOSURE.md §6, conditional on
[BR10, Thm. 18.1(b), Prop. 18.2(c)] (stated as `BRDiscrete`):

* `discrete_param`: an L-algebraic discrete member has a parameter supported
  on one Tate orbit, equal there to `T^j B_{hK}` (every exponent once);
* `discrete_exists`: conversely every such parameter of dimension `md` is
  the parameter of an L-algebraic discrete member, which is unique.

The unitary continuous-spectrum decoder is the verified core
`InnerGL.accepts_iff` / `decomp_quotient_eq`.  Its analytic input (the
spectral decomposition, [BR10, Thm. 1.1, §7.2], [Sécherre] U(0)) is recorded
only locally, in `InductionRing.u0`.
-/
import InnerGLInterface.Global

namespace InnerGL.Interface

open InnerGL

variable {F : Type} [Field F] [NumberField F] {D : InnerGLData F}

/-- [BR10, Thm. 18.1(b), Prop. 18.2(c)]: the essentially discrete members are
the `MW'(ρ', h)`.  Their cuspidal support is `h` minimal-string cusps of one
`ρ`, spaced by `k_ρ`, and they are determined by their support (multiplicity
one and strong multiplicity one). -/
structure BRDiscrete (D : InnerGLData F) (Disc : D.AutRep → Prop) : Prop where
  support_iff : ∀ π, Disc π ↔ ∃ ρ x h, 0 < h ∧
    D.support π = (Multiset.range h).map fun i : ℕ => D.antecedent ρ (x + i * D.minLen ρ)
  unique : ∀ π π', Disc π → Disc π' → D.support π = D.support π' → π = π'

variable {G : Seeds D}

private theorem spaced_support (o : G.Orbit) (j : ℤ) (h : ℕ) :
    G.supportOf ((Multiset.range h).map fun i : ℕ => (o, j + i * (G.K o : ℤ))) =
      (Multiset.range h).map fun i : ℕ => D.antecedent (G.seed o).1 (((G.seed o).2 + j) + i * D.minLen (G.seed o).1) := by
  rw [Seeds.supportOf, Multiset.map_map]
  refine Multiset.map_congr rfl fun i _ => ?_
  simp only [Function.comp_apply, Seeds.cusp, Seeds.K]
  congr 1; push_cast; ring

/-- A discrete L-algebraic member has parameter `T^j B_{hK}` on one orbit. -/
theorem discrete_param (hBR : BadulescuRenard D) {Disc : D.AutRep → Prop} (hD : BRDiscrete D Disc)
    (π : D.AutRep) (hπ : D.LAlg π) (hd : Disc π) :
    ∃ o j h, 0 < h ∧ slice (G.param hBR π hπ) o = interval j (h * G.K o) ∧
      ∀ o', o' ≠ o → slice (G.param hBR π hπ) o' = 0 := by
  obtain ⟨ρ, x, h, hh, hsupp⟩ := (hD.support_iff π).mp hd
  -- the first cusp `C(ρ, x)` is L-algebraic, so `ρ ν^x` is a twist of a seed
  have hmem : D.antecedent ρ x ∈ D.support π := by
    rw [hsupp]; exact Multiset.mem_map.mpr ⟨0, Multiset.mem_range.mpr hh, by simp⟩
  obtain ⟨ρ', x', he, hx'⟩ := (hBR.lalg_iff π).mp hπ _ hmem
  have hpair : (ρ, x) = (ρ', x') := hBR.antecedent_bijective.1 he
  simp only [Prod.mk.injEq] at hpair
  obtain ⟨rfl, rfl⟩ := hpair
  obtain ⟨o, ho, j, hj⟩ := G.seed_surj ρ x hx'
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
of a unique L-algebraic discrete member. -/
theorem discrete_exists (hBR : BadulescuRenard D) {Disc : D.AutRep → Prop} (hD : BRDiscrete D Disc)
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
  obtain ⟨π, hπ⟩ := hBR.support_exists _ hrank
  have hdisc : Disc π := by
    rw [hD.support_iff]
    exact ⟨(G.seed o).1, (G.seed o).2 + j, h, hh, by rw [hπ, spaced_support]⟩
  exact ⟨π, hdisc, G.supportOf_lalg hBR P0 π hπ, hπ,
    fun π' hd' hs => hD.unique π' π hd' hdisc hs⟩

end InnerGL.Interface
