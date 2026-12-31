import Results.Clauses.AutomorphicForms.AbstractNumberField.Statement
import PGLDecorated

/-!
# Embedded cuspidal records are determined by their families (pinned forms dictionary)

Reference: `PGL-DECORATED-INTERFACE-REVIEW.md` §1 (branch `review/dot-pgl-central-bridge`).

**Theorem (`cuspidal_record_eq`).** Fix a number-field model `σ : k ≃+* F` carrying the pinned
`Model.Forms rec σ`. Let `P, P'` be **actual** pinned `Rep`s, both `Cuspidal`, with families
`P.Rec rec φ`, `P'.Rec rec φ'` and `φ.Iso φ'`. Then `P = P'` as records.

Proof, using only the pinned fields named in the task:
1. `Forms.bijection` (second half) gives classical cusps `π, π'` carried by `P, P'`.
2. `Forms.cuspidal` with `OneRepresentation.parameters` gives `Has σ φ {cf π}` and `Has σ φ' {cf π'}`.
3. `Forms.unique` moves `{cf π}` to `φ'` along `φ ≅ φ'`, and then identifies it with `{cf π'}`.
   `Multiset.singleton_inj` and injectivity of the tag `cf` (a subtype of a dependent pair) give
   `π = π'`.
4. `Forms.bijection` (first half): exactly one `Rep` carries `π`, so `P = P'`.

Consequences:
* `cuspidalRecordUnique_of_dictionary`: the light input `CuspidalRecordUnique` of `embeddedEquiv`
  (`PGLDecorated/EmbeddedEquiv.lean`) is exactly this theorem, quantified over ranks.
* `cuspidal_record_eq_of_isoTo`: with pinned Flath uniqueness, `P' ≅ P` (`IsoTo`) gives `P = P'`.
* `cuspidalMultiplicityOne_of_dictionary`: the published hypothesis `CuspidalMultiplicityOne` of
  `PGLDecorated/Hypotheses.lean` follows from three pinned clauses: `Model.Extensions` (its
  `FieldModelsExist` conjunct), `Model.AutomorphicFormDictionary`, and Flath uniqueness.
  `[Sha74]/[PS79]` are therefore no longer needed for (C1, cuspidal part).

* `cuspidal_support_eq`: by `Forms.sums` and `Forms.unique`, the multiset of embedded cuspidal
  records `⟨m i, τ i⟩` of an isobaric sum is determined by the family up to `Fam.Iso`,
  repetitions included.

Scope: this concerns embedded cuspidal records only. It neither builds `L²`, nor treats residual
multiplicities, nor identifies arbitrary constituents (see the review's caveat).

Build: imports `AbstractNumberField.Statement` (closure about 67.8k gln modules); see `BUILD.md`.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated.Pinned

open NumberField
open MainClauses.ArithmeticGeometry
open AutomorphicRepresentation (Fam Rep)
open AutomorphicRepresentationsGL (Cusp)
open CharactersWithLocalConditions (Fld)

/-- The rank-tagged cusp `cf π h = ⟨⟨n, π⟩, h⟩` is injective in `π` at fixed rank. -/
theorem cf_injective {k : Fld} [NumberField k] {n : ℕ} {π π' : Cusp k (Fin n)} (h h' : 0 < n)
    (e : AutomorphicTensorProduct.cf π h = AutomorphicTensorProduct.cf π' h') : π = π' := by
  have e₁ : (⟨n, π⟩ : Σ m : ℕ, Cusp k (Fin m)) = ⟨n, π'⟩ := congrArg Subtype.val e
  exact eq_of_heq (Sigma.mk.inj e₁).2

variable {rec : LocalCorrespondence.Rec} {k : Fld} [NumberField k] {F : Type} [Field F] [NumberField F]

/-- **Embedded cuspidal records with isomorphic families are equal.** -/
theorem cuspidal_record_eq {σ : k ≃+* F} (hF : Model.Forms rec σ) {n : ℕ} {P P' : Rep F n}
    (hP : P.Cuspidal) (hP' : P'.Cuspidal) {φ φ' : Fam F n} (hφ : P.Rec rec φ) (hφ' : P'.Rec rec φ')
    (hiso : φ.Iso φ') : P = P' := by
  have hn : 0 < n := hP.1
  obtain ⟨π, hπ, -⟩ := (hF.bijection n).2 P hP
  obtain ⟨π', hπ', -⟩ := (hF.bijection n).2 P' hP'
  have h₁ : Model.Has σ φ {AutomorphicTensorProduct.cf π hn} :=
    ((hF.cuspidal n hn π P hπ).parameters φ).1 hφ
  have h₂ : Model.Has σ φ' {AutomorphicTensorProduct.cf π' hn} :=
    ((hF.cuspidal n hn π' P' hπ').parameters φ').1 hφ'
  have h₃ : Model.Has σ φ' {AutomorphicTensorProduct.cf π hn} :=
    ((hF.unique n φ _ h₁).2.1 φ').2 hiso
  have h₄ : ({AutomorphicTensorProduct.cf π hn} : AutomorphicTensorProduct.Isob k) =
      {AutomorphicTensorProduct.cf π' hn} :=
    (hF.unique n φ' _ h₂).2.2.1 _ h₃
  have h₅ : π = π' := cf_injective hn hn (Multiset.singleton_inj.1 h₄)
  subst h₅
  obtain ⟨Q, -, hQ⟩ := (hF.bijection n).1 hn π
  exact (hQ P hπ).trans (hQ P' hπ').symm

/-- With pinned Flath uniqueness: an `IsoTo` between embedded cuspidal records is an equality. -/
theorem cuspidal_record_eq_of_isoTo {σ : k ≃+* F} (hF : Model.Forms rec σ)
    (hU : FlathDecomposition.Uniqueness F rec) {n : ℕ} {P P' : Rep F n}
    (hP : P.Cuspidal) (hP' : P'.Cuspidal) (hiso : P'.IsoTo P.W P.V) : P = P' := by
  obtain ⟨φ, hφ⟩ := (hU n P).1
  have hφ' : P'.Rec rec φ := (((hU n P).2 φ hφ).2.2 P').2 hiso
  exact cuspidal_record_eq hF hP hP' hφ hφ' (Fam.iso_refl φ)

/-- **Discharge of `CuspidalRecordUnique` from pinned clauses** (`Model.Extensions` for a field
model, then `Forms` of the dictionary and `cuspidal_record_eq`). No `IsoTo`, no Flath. -/
theorem cuspidalRecordUnique_of_dictionary {ε : LocalCorrespondence.EpsilonFactorFunction}
    (hE : Model.Extensions) (hD : Model.AutomorphicFormDictionary ε rec) : CuspidalRecordUnique rec F := by
  obtain ⟨k', hk', ⟨σ⟩⟩ := hE.1.1 F
  intro m P P' φ φ' hP hP' hφ hφ' hiso
  exact cuspidal_record_eq (hD k' F σ).1 hP hP' hφ hφ' hiso

/-- **Discharge of `CuspidalMultiplicityOne` from pinned clauses.** -/
theorem cuspidalMultiplicityOne_of_dictionary {ε : LocalCorrespondence.EpsilonFactorFunction}
    (hE : Model.Extensions) (hD : Model.AutomorphicFormDictionary ε rec)
    (hU : FlathDecomposition.Uniqueness F rec) (n : ℕ) : CuspidalMultiplicityOne F n := by
  obtain ⟨k', hk', ⟨σ⟩⟩ := hE.1.1 F
  have hF : Model.Forms rec σ := (hD k' F σ).1
  intro P P' hP hP' hiso
  rw [cuspidal_record_eq_of_isoTo hF hU hP hP' hiso]


/-! ### The embedded cuspidal support of an isobaric family -/

lemma sum_singleton_eq_map {X ι : Type} [Fintype ι] (g : ι → X) :
    (∑ i, ({g i} : Multiset X)) = Finset.univ.val.map g := by
  rw [Finset.sum_eq_multiset_sum]
  have := Multiset.sum_map_singleton (Finset.univ.val.map g)
  rw [Multiset.map_map] at this
  exact this

/-- The unique pinned record carrying a rank-tagged cusp (`Forms.bijection`, first half). -/
def carrier {σ : k ≃+* F} (hF : Model.Forms rec σ) (c : AutomorphicTensorProduct.CF k) : Σ d : ℕ, Rep F d :=
  ⟨c.rk, Classical.choose ((hF.bijection c.rk).1 c.2 c.f).exists⟩

lemma carrier_cf {σ : k ≃+* F} (hF : Model.Forms rec σ) {d : ℕ} (h : 0 < d) (π : Cusp k (Fin d))
    (ρ : Rep F d) (hρ : Model.Carries σ π ρ) : carrier hF (AutomorphicTensorProduct.cf π h) = ⟨d, ρ⟩ := by
  have hex := (hF.bijection d).1 h π
  have hc := Classical.choose_spec ((hF.bijection (AutomorphicTensorProduct.cf π h).rk).1
    (AutomorphicTensorProduct.cf π h).2 (AutomorphicTensorProduct.cf π h).f).exists
  exact Sigma.ext rfl (heq_of_eq (hex.unique hc hρ))

/-- **Embedded cuspidal support.** Two isobaric sums `ψ.Sum rec τ` and `ψ'.Sum rec τ'` with
`ψ ≅ ψ'` have the same multiset of embedded cuspidal records `⟨m i, τ i⟩`, repetitions included.
Inputs are `Forms.bijection` (both halves), `Forms.sums` and `Forms.unique`. -/
theorem cuspidal_support_eq {σ : k ≃+* F} (hF : Model.Forms rec σ) {n r r' : ℕ}
    {m : Fin r → ℕ} {m' : Fin r' → ℕ} {τ : ∀ i, Rep F (m i)} {τ' : ∀ i, Rep F (m' i)} {ψ ψ' : Fam F n}
    (hS : ψ.Sum rec τ) (hS' : ψ'.Sum rec τ') (hiso : ψ.Iso ψ') :
    (Finset.univ.val.map fun i => (⟨m i, τ i⟩ : Σ d : ℕ, Rep F d)) =
      Finset.univ.val.map fun i => (⟨m' i, τ' i⟩ : Σ d : ℕ, Rep F d) := by
  have hcusp : ∀ i, (τ i).Cuspidal := fun i => (hS.choose_spec.1 i).1
  have hcusp' : ∀ i, (τ' i).Cuspidal := fun i => (hS'.choose_spec.1 i).1
  have hpos : ∀ i, 0 < m i := fun i => (hcusp i).1
  have hpos' : ∀ i, 0 < m' i := fun i => (hcusp' i).1
  choose π hπ using fun i => ((hF.bijection (m i)).2 (τ i) (hcusp i)).exists
  choose π' hπ' using fun i => ((hF.bijection (m' i)).2 (τ' i) (hcusp' i)).exists
  have hA : Model.Has σ ψ (∑ i, {AutomorphicTensorProduct.cf (π i) (hpos i)}) :=
    (hF.sums r m hpos π τ n ψ hπ).1 hS
  have hA' : Model.Has σ ψ' (∑ i, {AutomorphicTensorProduct.cf (π' i) (hpos' i)}) :=
    (hF.sums r' m' hpos' π' τ' n ψ' hπ').1 hS'
  have hAψ' : Model.Has σ ψ' (∑ i, {AutomorphicTensorProduct.cf (π i) (hpos i)}) :=
    ((hF.unique n ψ _ hA).2.1 ψ').2 hiso
  have hEq := (hF.unique n ψ' _ hA').2.2.1 _ hAψ'
  rw [sum_singleton_eq_map, sum_singleton_eq_map] at hEq
  have := congrArg (Multiset.map (carrier hF)) hEq
  rw [Multiset.map_map, Multiset.map_map] at this
  have e₁ : (carrier hF ∘ fun i => AutomorphicTensorProduct.cf (π i) (hpos i)) =
      fun i => (⟨m i, τ i⟩ : Σ d : ℕ, Rep F d) := funext fun i => carrier_cf hF (hpos i) (π i) (τ i) (hπ i)
  have e₂ : (carrier hF ∘ fun i => AutomorphicTensorProduct.cf (π' i) (hpos' i)) =
      fun i => (⟨m' i, τ' i⟩ : Σ d : ℕ, Rep F d) := funext fun i => carrier_cf hF (hpos' i) (π' i) (τ' i) (hπ' i)
  rw [e₁, e₂] at this
  exact this

end PGLDecorated.Pinned

end
