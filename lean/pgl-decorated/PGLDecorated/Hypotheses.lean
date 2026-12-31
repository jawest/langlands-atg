import Functoriality.Statements.Statements.AutomorphicRepresentations.LanglandsConverse
import Functoriality.SmallRank.Statements.ArtinConjecture.Statement
import Results.Clauses.NumberFields.ReciprocityModels.AdicDefs

/-!
# External published theorems, as sharply typed hypotheses

Every hypothesis here is stated with the pinned upstream types and names one published theorem,
with its source and its own hypotheses. None of them is, or contains, a conclusion proved in this
lane. Each is used only where its name appears explicitly in a theorem's arguments.
`#print axioms` (see `Axioms.lean`) shows that no hypothesis is ever turned into an axiom.

Hypotheses that the upstream package already defines as `Prop`s are re-exported under their
upstream names, rather than redefined:
* `AutomorphicRepresentation.Langlands` (`Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean`),
  [Lan79, Prop. 2] (the Eisenstein-series direction) together with Satake additivity;
* `AutomorphicRepresentation.LanglandsConv` (`.../LanglandsConverse.lean`), [Lan79, Prop. 2]
  (the direction without Eisenstein series) and [BJ79, §4].

References are as in `PGL-FULL-CLOSURE.md` §13, plus:
* [Neu99] J. Neukirch, *Algebraic Number Theory*, Grundlehren 322 (1999). Ch. I, Prop. 9.4:
  surjectivity of the decomposition group onto the residue Galois group, for finite Galois
  extensions. Ch. IV, §1–2: Galois theory of infinite extensions, i.e. passage to `F̄/F` by
  compactness.
* [AM69] M. Atiyah, I. Macdonald, *Introduction to Commutative Algebra* (1969). Thm. 5.10
  (lying over) and Cor. 5.8 (maximality over maximal ideals).
* Chebotarev density: [Neu99, Ch. VII, Thm. 13.4], for finite Galois extensions.
-/

set_option autoImplicit false

open NumberField IsDedekindDomain

namespace PGLDecorated

/-- **Existence of Frobenius elements.** [Neu99, Ch. I, Prop. 9.4] for finite Galois `L/F`, passed
to `F̄/F` by compactness of `Gal(F̄/F)` [Neu99, Ch. IV, §1]; prime ideals above `𝔭` exist by
[AM69, Thm. 5.10, Cor. 5.8].

*Statement:* for every nonzero prime `𝔭 = v.asIdeal` of `𝓞_F`, there are a maximal ideal `𝔓` of
`𝓞_{F̄}` over `𝔭` and some `g ∈ Gal(F̄/F)` with `g x ≡ x^{N𝔭} (mod 𝔓)` for all `x`. The
congruence is copied verbatim from the pinned `Model.Eigenvalues`, so that hypothesis is the
exact non-vacuity condition for `Eigenvalues`.

*Hypotheses of the theorem:* `F` a number field (`[NumberField F]`). No others.

**Discharged by the pin.** `frobeniusElementsExist_of_pinned` derives this from
`ArtinSatoTate.FrobeniusExistsAtEveryPlace`, the last conjunct of `Results.words`, whose module
(`Functoriality/SmallRank/Statements/ArtinConjecture/Statement.lean`) imports only Mathlib. The
derivation uses mathlib's going-up (`Ideal.IsMaximal.of_liesOver_isMaximal`). So this is *not* an
external hypothesis of the lane. -/
def FrobeniusElementsExist (F : Type) [Field F] [NumberField F] : Prop :=
  ∀ v : HeightOneSpectrum (𝓞 F), ∃ 𝔓 : Ideal (𝓞 (AlgebraicClosure F)), 𝔓.IsMaximal ∧ 𝔓.LiesOver v.asIdeal ∧
    ∃ g : Gal(AlgebraicClosure F/F), ∀ x : 𝓞 (AlgebraicClosure F), g • x - x ^ Ideal.absNorm v.asIdeal ∈ 𝔓

/-- The pinned clause `ArtinSatoTate.FrobeniusExistsAtEveryPlace` (applied to `L = F̄`) gives
`FrobeniusElementsExist F`. -/
theorem frobeniusElementsExist_of_pinned (h : ArtinSatoTate.FrobeniusExistsAtEveryPlace)
    (F : Type) [Field F] [NumberField F] : FrobeniusElementsExist F := by
  intro v
  obtain ⟨Φ⟩ := h F (AlgebraicClosure F) v
  have := Φ.prime
  have := Φ.lies
  have : v.asIdeal.IsMaximal := v.isMaximal
  exact ⟨Φ.P, Ideal.IsMaximal.of_liesOver_isMaximal Φ.P v.asIdeal, Φ.lies, Φ.σ, Φ.frob⟩

/-- **Chebotarev density, profinite form.** [Neu99, Ch. VII, Thm. 13.4] gives, for every finite
Galois `L/F`, every element of `Gal(L/F)` as a Frobenius at infinitely many (indeed a positive
density of) unramified primes. Passing to `F̄/F` [Neu99, Ch. IV, §1–2], with basic open sets the
cosets of `Gal(F̄/L)`, gives the statement below.

*Statement:* for every finite set `S` of finite places, the Frobenius elements at places outside
`S` are dense in `Gal(F̄/F)` for the Krull topology (the instance used by the pinned
`Model.Geometric.continuous`). The congruence is the verbatim one of the pinned `Model.Eigenvalues`.

*Hypotheses of the theorem:* `F` a number field. -/
def FrobeniusDense (F : Type) [Field F] [NumberField F] : Prop :=
  ∀ S : Set (HeightOneSpectrum (𝓞 F)), S.Finite →
    Dense {g : Gal(AlgebraicClosure F/F) | ∃ v ∉ S, ∃ 𝔓 : Ideal (𝓞 (AlgebraicClosure F)), 𝔓.IsMaximal ∧
      𝔓.LiesOver v.asIdeal ∧ ∀ x : 𝓞 (AlgebraicClosure F), g • x - x ^ Ideal.absNorm v.asIdeal ∈ 𝔓}

open AutomorphicRepresentation in
/-- **Multiplicity one for cuspidal automorphic representations of `GL_n`.**
[Sha74] (the multiplicity one theorem) and [PS79]. Their hypothesis is that the two representations be irreducible
cuspidal automorphic representations of `GL_n(𝔸_F)` with the same central character, realized in
the space of cusp forms. Here the upstream `Rep.Cuspidal` (`W = ⊥` and vanishing constant terms)
and the upstream isomorphism `IsoTo` express the statement.

*Statement:* isomorphic cuspidal `Rep`s have the same underlying space of cusp forms. Isomorphic
representations have the same central character. A non-unitary central character `ω` is first
twisted by `|det|^{-x}` with `|ω| = |·|^{nx}`, which preserves cuspidality and isomorphism.

*Hypotheses of the theorem:* `F` a number field; `n ≥ 1` (included in `Rep.Cuspidal`).

**Dischargeable by the pin.** `PGLDecorated.Pinned.cuspidalMultiplicityOne_of_dictionary`
(`PGLDecoratedPinned/CuspEq.lean`, heavy import, not yet compiled) derives it from
`Model.Extensions`, `Model.AutomorphicFormDictionary` and Flath uniqueness. -/
def CuspidalMultiplicityOne (F : Type) [Field F] [NumberField F] (n : ℕ) : Prop :=
  ∀ P P' : Rep F n, P.Cuspidal → P'.Cuspidal → P'.IsoTo P.W P.V → P'.V = P.V


/-- **Weak approximation (Artin–Whaples), at `∞ ∪ S`.** [Neu99, Ch. II, (3.4)]: finitely many
pairwise inequivalent nontrivial absolute values have jointly dense diagonal image. Here they are
the archimedean places, realized in `mixedEmbedding.mixedSpace F` (the target of `jArch` in the
pinned `SmFin.smooth`), together with the finite places `v ∈ S` in their `adicCompletion`s.

*Statement:* for every finite set `S` of finite places,
`F → (ℝ^{r₁} × ℂ^{r₂}) × ∏_{v ∈ S} F_v`, `a ↦ (mixedEmbedding a, (a)_v)`, has dense range.

*Hypotheses of the theorem:* `F` a number field.

**Status: isolated, not derived.** Mathlib (`d13f23b`) has the abstract form
`AbsoluteValue.denseRange_algebraMap_pi` (on `WithAbs` types) and the archimedean case
`NumberField.InfinitePlace.denseRange_algebraMap_pi` / `InfiniteAdeleRing.denseRange_algebraMap`.
The unformalized step is transporting the abstract form to the pin's completion types: matching
`WithAbs` completions with `adicCompletion` and with `mixedSpace`. This is the one unproved input
of `PGLDecorated.trivCC_of_det_one_embedded`. -/
def WeakApproximation (F : Type) [Field F] [NumberField F] : Prop :=
  ∀ S : Finset (HeightOneSpectrum (𝓞 F)),
    DenseRange fun a : F => (mixedEmbedding F a, fun v : S => algebraMap F (v.1.adicCompletion F) a)

end PGLDecorated
