/-
Local interfaces for the inner form `GL_r(D_v)` at a finite place, stated
over the pinned gln local types (`LocalCorrespondence.LF`, `WD`, `Irr`,
`Rec`) from `Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement`
(gln 9924a35, a three-module closure).

Pinned gln has no inner forms.  Everything below is therefore an *interface*:
data plus `Prop`-valued hypothesis structures citing the exact published
theorem each field records.  No field is an `axiom`, and nothing here is
proved about representations of `GL_r(D_v)`.  Downstream theorems take these
structures as explicit hypotheses.
-/
import Reciprocity.RegularWeight.PadicGroups.LocalLanglands.Statement
import InnerGLCore

namespace InnerGL.Interface

open LocalCorrespondence

/-- Relevance for `GL_r(D_v)` [ABPS, §2 (9)–(13)]: the split parameter is a
Langlands sum of essentially discrete parameters, each of degree divisible by
the local index `dv`. -/
def Relevant (dv : ℕ) {x : LF} {n : ℕ} (V : WD x n) : Prop :=
  ∃ (k : ℕ) (dims : Fin k → ℕ) (Vs : ∀ i, WD x (dims i)) (t : Fin k → ℝ),
    (∀ i, (Vs i).IsEssentiallyDiscreteParameter (t i) ∧ dv ∣ dims i) ∧ WD.IsSum Vs 0 V

/-- Representation-theoretic data of `GL_r(D_v)`, `r` varying, at the finite place `x`. -/
structure InnerLocalData (x : LF) where
  /-- local index `d_v` of `D_v` -/
  dv : ℕ
  dv_pos : 0 < dv
  /-- irreducible smooth representations of `GL_r(D_v)` -/
  Irr' : ℕ → Type
  Iso' : ∀ {r : ℕ}, Irr' r → Irr' r → Prop
  Unitary' : ∀ {r : ℕ}, Irr' r → Prop
  /-- the inner local Langlands correspondence, landing in `WD x n` with `n = r dv` -/
  recD : ∀ {r n : ℕ}, r * dv = n → Irr' r → WD x n
  /-- composition multiplicity of `τ` in the normalized induction `σ_1 × ⋯ × σ_k`:
  the coefficient `c_v` of (3) -/
  indMult : ∀ {k : ℕ} {r : Fin k → ℕ} {s : ℕ}, (∀ i, Irr' (r i)) → Irr' s → ℕ
  /-- the indecomposable blocks `τ ⊠ S_b` of a split parameter (dimension, length) -/
  blocks : ∀ {n : ℕ}, WD x n → List Block
  /-- the Speh representation `u(δ, k)` of `GL_{nk}` has an inner antecedent ([BR10] §15) -/
  CompatibleSpeh : ∀ {n : ℕ}, Irr x n → ℕ → Prop
  /-- unitarizability of a split irreducible (gln has `Irr.Generic` but no unitarity
  predicate); with `Generic` it delimits the domain of [BR10, §15] -/
  UnitaryGL : ∀ {n : ℕ}, Irr x n → Prop

variable {x : LF}

/-- Inner local Langlands [ABPS, §2]: injective, image exactly the relevant
parameters, and equal to the pinned split `rec` when `D_v` is split. -/
structure InnerLLC (D : InnerLocalData x) (rec : Rec) : Prop where
  inj : ∀ {r n : ℕ} (h : r * D.dv = n) (σ τ : D.Irr' r), D.Iso' σ τ ↔ (D.recD h σ).Iso (D.recD h τ)
  image : ∀ {r n : ℕ} (h : r * D.dv = n) (V : WD x n), (∃ σ, (D.recD h σ).Iso V) ↔ Relevant D.dv V
  split : ∀ hdv : D.dv = 1, ∃ e : ∀ n, Irr x n ≃ D.Irr' n,
    ∀ n (σ : Irr x n), (D.recD (by rw [hdv, Nat.mul_one]) (e n σ)).Iso (rec x n σ)

/-- [BR10, Prop. 15.1, 15.3, 15.4]: compatibility of `u(δ, k)` is read off the
blocks of `rec δ` by the arithmetic rule `InnerGL.Compatible`.  **Domain**: the
statements of [BR10, §15] concern Speh lengths `k ≥ 1` and the generic unitary
`δ` that occur as local components of unitary cuspidal representations; the
field is not asserted for length zero or arbitrary irreducibles. -/
structure BRCompatibility (D : InnerLocalData x) (rec : Rec) : Prop where
  blocks_dim : ∀ {n : ℕ} (V : WD x n), dim (D.blocks V) = n
  blocks_iso : ∀ {n : ℕ} (V V' : WD x n), V.Iso V' → D.blocks V = D.blocks V'
  compatible_iff : ∀ {n : ℕ} (δ : Irr x n) (k : ℕ), 0 < k → δ.Generic → D.UnitaryGL δ →
    (D.CompatibleSpeh δ k ↔ ∀ B ∈ D.blocks (rec x n δ), Compatible D.dv B k)

/-- Under [BR10, 15.1/15.3] the minimal compatible Speh length at `x` is the
core `localLen`, and compatibility of length `k` is `localLen ∣ k`. -/
theorem compatibleSpeh_iff_localLen {D : InnerLocalData x} {rec : Rec} (h : BRCompatibility D rec)
    {n : ℕ} (δ : Irr x n) (k : ℕ) (hk : 0 < k) (hg : δ.Generic) (hu : D.UnitaryGL δ) :
    D.CompatibleSpeh δ k ↔ localLen D.dv (D.blocks (rec x n δ)) ∣ k := by
  rw [h.compatible_iff δ k hk hg hu, compatible_all_iff D.dv_pos]

/-- The same, read on any parameter isomorphic to `rec δ` (for instance the
`φ.fin v` of a global family). -/
theorem compatibleSpeh_iff_localLen_of_iso {D : InnerLocalData x} {rec : Rec} (h : BRCompatibility D rec)
    {n : ℕ} (δ : Irr x n) (V : WD x n) (hV : (rec x n δ).Iso V) (k : ℕ) (hk : 0 < k)
    (hg : δ.Generic) (hu : D.UnitaryGL δ) :
    D.CompatibleSpeh δ k ↔ localLen D.dv (D.blocks V) ∣ k := by
  rw [compatibleSpeh_iff_localLen h δ k hk hg hu, h.blocks_iso _ _ hV]

/-- The local rank bookkeeping: `d_v` divides `K_v · n` for every seed. -/
theorem dv_dvd_localLen_mul {D : InnerLocalData x} {rec : Rec} (h : BRCompatibility D rec)
    {n : ℕ} (δ : Irr x n) : D.dv ∣ localLen D.dv (D.blocks (rec x n δ)) * n := by
  have := dvd_localLen_mul_dim D.dv_pos (D.blocks (rec x n δ))
  rwa [h.blocks_dim] at this

/-- The local induction ring (Tadić; [Mínguez–Sécherre]; [Bad08, Prop. 2.1];
[BR10, §7.2 U(4)]; [Sécherre] U(0)).  `IsSum` is the pinned gln Langlands sum. -/
structure InductionRing (D : InnerLocalData x) : Prop where
  iso_invariant : ∀ {k : ℕ} {r : Fin k → ℕ} {s : ℕ} (σ : ∀ i, D.Irr' (r i)) (τ τ' : D.Irr' s),
    D.Iso' τ τ' → D.indMult σ τ = D.indMult σ τ'
  perm_invariant : ∀ {k : ℕ} {r : Fin k → ℕ} {s : ℕ} (e : Equiv.Perm (Fin k)) (σ : ∀ i, D.Irr' (r i))
    (τ : D.Irr' s), D.indMult (r := r ∘ e) (fun i => σ (e i)) τ = D.indMult σ τ
  finite : ∀ {k : ℕ} {r : Fin k → ℕ} {s : ℕ} (σ : ∀ i, D.Irr' (r i)),
    ∃ L : List (D.Irr' s), ∀ τ, D.indMult σ τ ≠ 0 → ∃ τ' ∈ L, D.Iso' τ τ'
  /-- the Langlands sum occurs, with multiplicity one at finite places -/
  langlandsSum : ∀ {k : ℕ} {r : Fin k → ℕ} {s : ℕ} (σ : ∀ i, D.Irr' (r i)) (_ : ∑ i, r i = s),
    ∃ τ : D.Irr' s, D.indMult σ τ = 1 ∧
      WD.IsSum (fun i => D.recD (rfl : r i * D.dv = r i * D.dv) (σ i)) 0
        (D.recD (rfl : s * D.dv = s * D.dv) τ)
  /-- U(0): unitary induction is irreducible -/
  u0 : ∀ {k : ℕ} {r : Fin k → ℕ} {s : ℕ} (σ : ∀ i, D.Irr' (r i)), (∀ i, D.Unitary' (σ i)) →
    ∀ τ τ' : D.Irr' s, D.indMult σ τ ≠ 0 → D.indMult σ τ' ≠ 0 → D.Iso' τ τ' ∧ D.indMult σ τ = 1

/-- Admissible local refinements of a decorated support: positive coefficient in (3). -/
def AdmissibleRefinement (D : InnerLocalData x) {k : ℕ} {r : Fin k → ℕ} {s : ℕ}
    (σ : ∀ i, D.Irr' (r i)) (τ : D.Irr' s) : Prop := 0 < D.indMult σ τ

/-- Under U(0) a unitary support has a single admissible refinement up to
isomorphism: the "unique decoration" of the unitary spectral decoder (§6). -/
theorem unique_refinement_of_unitary {D : InnerLocalData x} (h : InductionRing D) {k : ℕ}
    {r : Fin k → ℕ} {s : ℕ} (σ : ∀ i, D.Irr' (r i)) (hu : ∀ i, D.Unitary' (σ i)) (τ τ' : D.Irr' s)
    (hτ : AdmissibleRefinement D σ τ) (hτ' : AdmissibleRefinement D σ τ') : D.Iso' τ τ' :=
  (h.u0 σ hu τ τ' (Nat.pos_iff_ne_zero.mp hτ) (Nat.pos_iff_ne_zero.mp hτ')).1

end InnerGL.Interface
