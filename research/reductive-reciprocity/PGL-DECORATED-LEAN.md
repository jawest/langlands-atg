# Split PGLₙ: decorated closure in Lean against pinned gln (lane B)

*Branch `review/opus-pgl-decorated-closure`, based on `398a39a`, rev. 2 of
[PGL-FULL-CLOSURE.md](PGL-FULL-CLOSURE.md). Lean project: [`lean/pgl-decorated/`](../../lean/pgl-decorated/README.md).
Dependency table and gates: [`lean/pgl-decorated/DEPENDENCIES.md`](../../lean/pgl-decorated/DEPENDENCIES.md).*

*Status: partial formalization. **Not** full Lean, and no README meter changes. The dossier is not
modified.*

## Scope and relation to lane A

Lane A (`review/opus-pgl-pinned-interface`) owns the semisimple core (A) and the §11 interface.
This lane formalizes the *decorations* of §§3–10:
* the central-character/determinant bridge;
* the exact constituent fibre;
* the nonsemisimple `own` equivalence;
* the C-group determinant normalization;
* spectral multiplicity, where the pinned types permit.

The files are disjoint from A's and the namespace is `PGLDecorated`. Conventions are shared:
`TrivCC` has the exact §11 shape, and "SL-valued" means `det = 1`.

## What compiles at the pin

The pin is gln `9924a35`, Lean `v4.34.1`, mathlib `d13f23b`. `#print axioms` shows only `propext`,
`Classical.choice` and `Quot.sound`.

1. **Global → local central character (Lemma 3.2(5)), with no hypotheses.** Suppose a pinned `Rep`
   has adelic central character `Ω`, modulo `W`. Then every finite local component `σ` (pinned
   `Rep.Loc`) satisfies `σ(z) = Ω(z_v)`. The proof uses only irreducibility of `σ` and stability of
   `W`. The finite-adelic part `FinTrivCC` is invariant under the pinned `IsoTo`.
2. **Determinant bridge at every finite place (Lemma 3.3, local 3.4, (D-i)).** With the pinned LLC
   field `cc`:
   * `TrivCC P` gives `det φ.fin v = 1` at **every** finite `v` (not just almost every `v`);
   * central character `|·|^k` gives `det φ.fin v = nrm k`;
   * locally, `det rec σ = 1 ⟺ ω = 1` and `det rec σ = nrm k ⟺ ω = ‖·‖^k`.
3. **Galois side, `k = 0` (Lemma 3.4 ⇐).** `FinTrivCC P` together with `Matching ι ρ φ` gives
   `det ρ = 1` on all of `Gal(F̄/F)`. The inputs are `cc`, the pinned `LocalDataNonempty` and
   Chebotarev density.
4. **Exact fibre (B1–B2).** `Matching ι ρ φ` holds iff `P` is a constituent of a representation
   induced from a cuspidal datum of `ψ` (pinned `constituents`). The decorated `PGL` fibre theorem
   combines:
   * `SL`-valued local parameters and `det ρ = 1`;
   * equal Weil-group traces;
   * `P ≅ Q ⟺ ψ ≅ φ` (Flath);
   * at each place, local isomorphism iff WD isomorphism (pinned `inj`).
5. **`own` (B3) and Prop. 8.1.**
   * Existence and uniqueness up to `IsoTo`.
   * `π_ρ ≅ π_{ρ'}` iff the Frobenius-semisimplified WD representations agree at every finite
     place. The archimedean agreement is *derived*, via Frobenius eigenvalues and uniqueness of the
     isobaric family.
   * `π_ρ ≅ Π_{ρ^ss}` iff the ranks of `N^k` agree at every place.
6. **C-group (D-iii, D-iv), mathlib only.**
   * The kernel of `(g, μ) ↦ (μ^{n-1} g, μ²)` is `{1, (e, -1)}`.
   * Over a field with square roots, the quotient is isomorphic to `{det h = s^{k_n}}`.
   * C-parameters with `d ∘ ρ̃ = χ` are the same as `ρ` with `det ρ = χ^{k_n}`.
   * `Ĝ`-conjugacy equals `GL_n`-conjugacy.
   * Even `n` gives `n ∤ k_n`.
7. **Spectral.**
   * Cuspidal `Rep`s with isomorphic families have the same space of cusp forms (Flath plus
     [Sha74]/[PS79]).
   * Lemma 3.7: the number of centred strings of length `m` is `count(m-1) − count(m+1)`, so the
     decomposition is unique.
8. **Lemma 3.5** (SL-conjugacy of WD data) and **negative controls** NC1–NC5:
   * square roots are needed;
   * the quotient is needed;
   * F4 parity;
   * local conjugacy everywhere does not give global conjugacy (the D2 mechanism);
   * length-0 strings are invisible.

## How the pinned package enters

* **Light upstream modules are imported.** The union of their closures is 392 gln modules.
* **Five heavy pinned statement modules are mirrored verbatim.** Each pulls in about 67.8k modules,
  because the statement files import proofs. The mirrors cover `Matching`, `Isobaric`, `Algebraic`,
  the `Place` WD notions, five fields of `Gs.IsAutomorphic`, and the first conjunct of
  `Field.GeometricRepresentations`. `scripts/check_mirror.py` checks 23/23 declarations textually
  against the pin. `PGLDecoratedConformance.lean` would check them by `rfl` and instantiate
  Prop. 8.1 with every pinned hypothesis discharged by `Results.words` /
  `Results.galois_to_automorphic`, but it is **not compiled** (gate G-heavy).
* **Published theorems are explicit typed hypotheses.** They are `FrobeniusDense` (Chebotarev) and
  `CuspidalMultiplicityOne` ([Sha74], [PS79]).
* **Frobenius existence is not assumed.** It is *proved* from the pinned
  `ArtinSatoTate.FrobeniusExistsAtEveryPlace` (a conjunct of `Results.words`).

## Findings for the dossier and for lane A

1. **`TrivCC` is not visibly `IsoTo`-invariant (G-arch).** The pinned `IsoTo` intertwines only
   `(𝔤,K) × G(𝔸_f)`, while `TrivCC` quantifies `rt` over archimedean scalars too. Its finite-adelic
   part is invariant, and every finite-place conclusion here uses only that part. Lane A
   independently avoids moving `TrivCC` along `IsoTo`.
2. **Lemma 3.3 holds at every finite place.** It follows from the definitions plus `cc`, with no
   Schur-lemma input, because the central character is supplied globally.
3. **The pin supplies Frobenius elements.** The non-vacuity of the pinned `Eigenvalues` needs
   Frobenius elements, and `FrobeniusExistsAtEveryPlace` provides them. Prop. 8.1's archimedean
   step therefore needs no external input.
4. **Dossier §8.1 is complete.** Its proof sketch ("the archimedean parts agree") is fully formal
   given `own`, `Field.GeometricRepresentations`, Flath and `LocalDataNonempty`.

## Remaining gates

G-heavy, G-arch, G-cc⇒, G-WDdet, G-ε, G-twist, G-arch-Hodge, G-Lan79, G-L2, G-S1, G-Selmer. Each is
stated precisely in `DEPENDENCIES.md` §4.

## Second pass (2026-12-31): review repairs and the forms dictionary

Responding to [PGL-DECORATED-INTERFACE-REVIEW.md](https://github.com/jawest/langlands-atg/blob/review/dot-pgl-central-bridge/research/reductive-reciprocity/PGL-DECORATED-INTERFACE-REVIEW.md) and
[PGL-PINNED-CENTRAL-BRIDGE.md](https://github.com/jawest/langlands-atg/blob/review/dot-pgl-central-bridge/research/reductive-reciprocity/PGL-PINNED-CENTRAL-BRIDGE.md)
on `review/dot-pgl-central-bridge`.

1. **The `ae63b9d` conformance claim was false.** It asserted
   `Place.IsWeilDeligneAt ρ v V ↔ Mirror.Place.IsWeilDeligneAt ρ v (toMirror V)` by `Iff.rfl`. That
   fails because the two `IsLocalGaloisReading` structures are distinct inductive propositions.
   * This is now confirmed in Lean, not only predicted. The generated shadow test
     `PGLDecoratedTest/ShadowTransport.lean` is compiled with light imports. In it,
     `fail_if_success exact Iff.rfl` succeeds for both the reading predicate and `IsWeilDeligneAt`.
   * The repair proves fieldwise equivalences in both directions: `reading_iff → isFontaine_iff →
     isWeilDeligne_iff → isWeilDeligneAt_iff`, keeping the same restriction witness.
   * The downstream uses (`isFamilyOfRep_iff`, the `monodromy` projection) now go through these.
   * The real-import version is `PGLDecoratedPinned/Transport.lean`. The test runs its proof block
     verbatim against a nominally distinct copy of the upstream source.
2. **Clause-level and pinned forms.**
   * `own_equiv_clauses` and `pgl_fibre_clauses` have statements in upstream types only, with the
     pinned clauses (`LLC`, `FlathDecomposition.Result`, `FrobeniusExistsAtEveryPlace`,
     `Field.GeometricRepresentations`, `Gs.Automorphy`) as hypotheses.
   * `own_equiv_pinned`, `pgl_fibre_pinned` and `cuspidal_record_eq_pinned` discharge those
     hypotheses through `Results.words` / `Results.galois_to_automorphic`.
3. **Embedded cusp equality from the forms dictionary** (`PGLDecoratedPinned/CuspEq.lean`).
   * `cuspidal_record_eq`: two actual pinned cuspidal `Rep`s with isomorphic families are *equal
     records*. It uses `Forms.bijection` in both directions, `OneRepresentation.parameters`,
     `Forms.unique`, and injectivity of the rank-tagged cusp.
   * `cuspidal_support_eq`: the multiset of embedded cuspidal inducing records of an isobaric sum
     is determined, with multiplicity. It uses `Forms.sums`.
   * `cuspidalMultiplicityOne_of_dictionary` turns the former published hypothesis
     `CuspidalMultiplicityOne` into a consequence of pinned clauses.
4. **Build status.**
   * `PGLDecoratedPinned` needs the real statement modules, about 68k gln modules. That build was
     started on this machine at about 20 modules/min, i.e. an estimated 2–3 days.
   * `PGLDecoratedInstantiate` needs `Results.Main`, 125,229 modules, and was not started.
   * Until these compile, items 2–3 are **source**, not checked Lean. `BUILD.md` has the exact
     steps, including the smallest real-import probe (`PGLDecoratedPinned.Probe`, 67,869 modules).

## Third pass: `det ρ = 1 ⇒` trivial scalar action for an actual embedded cusp

Following `PGL-PINNED-CENTRAL-BRIDGE.md` §§2, 3A and 7A, at weight zero (`PGLDecorated/CuspCentral.lean`, compiled):
* **A.** `det ρ = 1` and `Matching ι ρ φ` give `SL_n`-valued `φ.fin v` at almost every `v`.
* **B.** The pinned `Existence.central.2.2` supplies continuous local central characters `ω_v` at
  **every** finite place. `cc` and `IsArt` make them trivial off a finite `S`.
* **C. Finite product formula** for **any** pinned `Rep`, via Flath `IsProduct.finite` applied to
  the whole finite scalar idèle. Bad places are included, with no spherical hypothesis:
  `R(b) f ≡ ∏_{v∈S} ω_v(b_v) f (mod W)`.
* **D. Principal invariance**, exact: `R(a) f = f` for `a ∈ F^×`.
* **E.** For `W = ⊥`: `∏_{v∈S} ω_v(a) · R(a_∞) f = f`.
* **F. Elimination.** Joint weak approximation at `∞ ∪ S` makes the continuous function
  `(m, t) ↦ H(m) ∏ ω_v(t_v)` constant. Here `H` is continuous on archimedean units, by the pinned
  `SmFin.smooth` through `jArch`. Evaluating at `(1, x)` kills every `ω_v`. Weak approximation at
  `∞` then forces triviality at infinity.

Result: `trivCC_of_det_one_cuspidal`, so `TrivCC P` for every actual pinned cusp matched to a
`ρ` with `det ρ = 1`. There is no global central character, and phases are never replaced by
absolute values.
* **Negative control NC6.** The sign character of `ℝ^×` is quadratic, nontrivial and of absolute
  value 1.
* **Isolated input.** The one non-pinned input is `WeakApproximation F` (Artin–Whaples; the
  abstract form is in mathlib, but its transport to the pin's completion types is not done).
* **Pinned forms.** `trivCC_of_det_one_cuspidal_clauses` (`PGLDecoratedCentral`, 73,549-module
  closure) and `trivCC_of_det_one_cuspidal_pinned` (`Results.Main`) are written. They are unbuilt.

## Fourth pass: weak approximation proved

`PGLDecorated/WeakApprox.lean` proves `WeakApproximation F` for every number field
(`weakApproximation`, compiled, standard axioms only).
* **One joint density result.** `AbsoluteValue.denseRange_algebraMap_pi` is applied once to
  `InfinitePlace F ⊕ S`. Inequivalence: `eq_iff_isEquiv` for two infinite places; the test
  element `2` for an infinite against a finite place; an integer in one prime but not the other
  for two finite places.
* **Maps out of `WithAbs`.** The finite factors map into `adicCompletion` by
  `WithAbs.equiv ≫ algebraMap`, an isometry with dense range. The infinite factors go through
  `w.Completion` and then `ringEquiv_mixedSpace`.
* **Assembly.** The finite coordinates are kept throughout. No equivalence of completed fields is
  used, and joint density is never inferred from separate densities.

The hypothesis `hWA` is removed from `trivCC_of_det_one_embedded`/`_cuspidal` and from both pinned
wrappers. The weight-zero embedded-cusp implication `det ρ = 1 ⇒ TrivCC` now needs only pinned
clauses.

## Fifth pass: the embedded two-way statement (§7A)

`PGLDecorated/Embedded7A.lean` (compiled) contains `embedded_two_way`. The two sides are:
* geometric irreducible `ρ` with `det ρ = 1`;
* actual pinned cuspidal records `P` with `TrivCC` and an algebraic family.

They are related by `∃ φ, P.Rec rec φ ∧ Matching ι ρ φ`. The theorem gives existence in both
directions, uniqueness of `ρ` up to `SL_n(\bar ℚ_ℓ)`-conjugacy, uniqueness of `P` up to `IsoTo`,
and conjugation invariance of the relation.
* **`det ρ = 1` from `TrivCC`, without Chebotarev.** The bridge's §1 rank-one route
  (`det_one_of_finTrivCC_rankOne`) runs through the trivial family `oneFam`, the Strong Artin
  isobaricity projection, and `representation_unique` in rank one.
* **Inputs.**
  - Pinned: the five mirrored `AdicReciprocity` fields (textually checked, 29/29 mirror
    declarations) and the `StrongArtin` projection.
  - `CuspFamiliesIsobaric`, derived from `Forms` in the heavy layer.
  - The pinned light clauses.
* **Record equality.** `embedded_two_way_clauses` (`PGLDecoratedCentral`, unbuilt) has exact
  pinned clause types and upgrades uniqueness of `P` to record equality via `cuspidal_record_eq`.
  `embedded_two_way_pinned` (`Results.Main`, unbuilt) discharges every clause through
  `Results.words`, `automorphic_to_galois` and `base_change_induction_strong_artin`.

## Sixth pass: Chebotarev eliminated

The published hypothesis `FrobeniusDense` is deleted.
* `det_eq_one_of_finTrivCC` (`GaloisBridge.lean`) now runs the rank-one route:
  - the good-place step `frob_det_one_ae` is the old `hgood`, factored out;
  - `δ = det ρ` in `GL₁` and the trivial character both match `oneFam` via `{1}`, keeping the
    inverse Frobenius;
  - Strong Artin is applied to the trivial complex representation, with `{0}` enlarged to `univ`;
  - `representation_unique` is used in rank one.
* `pgl_fibre`, `pgl_fibre_clauses` and `pgl_fibre_pinned` take the rank-one `AdicReciprocity` and
  `StrongArtin` instead.
* The projections `adicReciprocity_of_pinned` and `strongArtinIsobaric_of_pinned` live in
  `PGLDecoratedPinned/Transport.lean`.

The only published hypothesis left in the lane is `CuspidalMultiplicityOne` (of
`cuspidal_space_unique`), which `cuspidalMultiplicityOne_of_dictionary` discharges from pinned
clauses.

## Seventh pass: §7A as an equivalence

`PGLDecorated/EmbeddedEquiv.lean` (compiled) upgrades `embedded_two_way` to an equivalence
`embeddedEquiv : SLClass F ℓ n ≃ AutPt F n rec`.
* **The two types.**
  - `SLClass` is the quotient of `GalPt = {ρ // GalSide ρ}` by `SL_n(\bar ℚ_ℓ)`-conjugacy. The
    relation is proved to be an equivalence (`slConj_equivalence`).
  - `AutPt` is `{P : Rep F n // AutSide rec P}`: actual embedded algebraic cusps with `TrivCC`.
* **The laws proved.**
  - The inverse laws `embeddedEquiv_symm_apply_apply` and `embeddedEquiv_apply_symm_apply`.
  - The graph statements `embeddedEquiv ⟦ρ⟧ = P ↔ Rel rec ι ρ P` (`embeddedEquiv_mk_eq_iff`)
    and `embeddedEquiv.symm P = ⟦ρ⟧ ↔ Rel rec ι ρ P`.
* **The construction** is generic (`equivOfGraph`). A relation that respects a setoid, is total
  and onto, is single-valued on the nose and is injective up to the setoid is the graph of an
  equivalence out of the quotient.
* **Record equality, separated from `IsoTo`.** Single-valuedness is `rel_record_eq`: `form_unique`
  gives `φ ≅ φ'`, then the exact cuspidal uniqueness input `CuspidalRecordUnique` applies
  (cuspidal records with isomorphic families are equal). This is the statement of
  `Pinned.cuspidal_record_eq`, and it is discharged by `cuspidalRecordUnique_of_dictionary`
  (heavy, pinned `Forms`). Neither `IsoTo` nor Flath enters; the `IsoTo` clause (3) of
  `embedded_two_way` is not used. `cuspidalMultiplicityOne_of_recordUnique` derives the `IsoTo`
  form with Flath, in that direction only.
* **Negative controls.**
  - NC7: single-valued only up to an equivalence does not give an equivalence (`Unit`, `Bool`,
    full relation).
  - NC8: `[[1,1],[0,1]]` and `[[1,2],[0,1]]` are `GL₂(ℚ)`- but not `SL₂(ℚ)`-conjugate, so the
    `SL_n` rescaling in (4) genuinely uses `IsAlgClosed`.
* **Pinned wrappers (unbuilt).** `embeddedEquiv_clauses` and its graph lemma live in
  `PGLDecoratedCentral`. `embeddedEquiv_pinned` and its graph lemma live in
  `PGLDecoratedInstantiate`, with the `Results.words` conjuncts extracted by `Prop`-level
  destructuring, so the `def` contains no `And` elimination.

## Seventh pass: the scalar quotient on actual functions (§6 of the central bridge)

`PGLDecorated/ScalarQuotient.lean` and `PGLDecorated/AdjHeight.lean` are compiled, using light
imports only.
* **The group.** `PGLAd F n = GL_n(𝔸_F)/𝔸_F^×` is built from the pinned `G F n` and the pinned
  idèle scalars `blockScalarDiagonal n`.
  - It is the scalar quotient, not the restricted product of local `PGL_n(F_v)`.
  - Each local `GL_n(F_v)/F_v^×` embeds injectively via `finitePlaceEmbedding`. The
    restricted-product identification is gate G-RP.
* **Descent.** Pullback and descent of complex functions satisfy both inverse laws: always
  `descL ∘ pbL = id`, and `pbL ∘ descL = id` iff the function is scalar invariant. This gives
  `scalarInvSubmodule ≃ₗ (PGLAd → ℂ)`.
* **Transport.** The following carry over to `PGLAd`:
  - rational left invariance (`IsAut.inv`);
  - right translations;
  - the pinned unipotent constant-term test, along projected unipotent radicals. These are
    faithful: a unipotent radical meets the scalars trivially.
* **Actual cusps.** For every cusp of `embeddedEquiv`, `V ≃ₗ descSpace` and pullback recovers `V`
  exactly. The descended space is left `GL_n(F)`-invariant, stable under projected finite and
  archimedean-compact translations, and satisfies the transported cusp test.
* **Rank one.** `PGLAd F 1` is trivial, and scalar-invariant functions on `GL_1(𝔸)` are constant.
* **Analytic condition.** §6's adjoint height `H_ad` is proved, not defined by pullback:
  - it is invariant under archimedean scalars;
  - `H_ad ≤ 1 + #c · height²`;
  - after rescaling, `height(zh) ≤ 1 + n²(1 + H_ad(h))`.
  Hence pinned `IsAut` growth ⟺ `H_ad`-growth for scalar-invariant functions. In particular every
  actual cusp has `H_ad`-moderate growth (`autPt_adjGrowth`).
* **Gaps.** Intrinsic smoothness, `K`-finiteness and Capelli centre-finiteness on `PGLAd` (gate
  G-smooth), and the restricted-product identification (gate G-RP).

## Eighth pass: `TrivCC` for arbitrary subquotients (audit N1, N5–N9)

Following [PGL-SUBQUOTIENT-CENTRAL-AUDIT.md](https://github.com/jawest/langlands-atg/blob/2996682ca72aaa6c1fee01bb6af32eccd533b7cb/research/reductive-reciprocity/PGL-SUBQUOTIENT-CENTRAL-AUDIT.md).

* **N8/N9 (`SubquotientCentral.lean`).** `TrivCC P` holds for an arbitrary pinned `Rep` with
  Flath data and the cofinite determinant test, given `hArch`, the finite-dimensionality of the
  archimedean scalar spans.
  - The one limit is taken in the closed finite slice `W ⊓ (R(z_f) archSpan f + ℂ f)`.
  - `W` is never assumed closed.
* **N1/N5/N6 (`LinearODE.lean`, `ArchSlice.lean`).** `hArch` is discharged from
  `RadialSlice P`: every `f ∈ V` lies in a finite-dimensional `U' ≤ V` stable under the radial
  derivatives.
  - Radial curves are differentiable, via the pinned `SmFin.smooth` chart.
  - The radial flow acts on `U'` by `exp(tM)`, exactly as functions (linear ODE uniqueness).
  - The unitary part is absorbed by the pinned `SmFin.compactFinite`.
* **Jordan-block regression.** For `M = !![0,1;0,0]`, `exp(tM)` acts unipotently: `R(e^t)L = L + t`
  (audit E2), and the flow is not trivial.
* **Strongest compiled statement:** `trivCC_of_det_one_radial`.
* **Remaining hypothesis:** `RadialSlice P`. This is N2–N4: Capelli coefficient extraction from
  `IsAut.centreFinite` on `U_f ⊓ V`, and the identification of `radD` with the pinned `lie j 1`.

## Ninth pass: the Capelli argument (audit N2–N4); `RadialSlice` proved

* **N3, N3′ (`CapelliAlgebra.lean`, mathlib only).**
  - The pinned `capelli` foldr is modelled as `capOp E u` in any (noncommutative) `ℂ`-algebra. It
    equals `∑_{k≤n} u^k c_k`, the coefficients of a polynomial in `A[X]`, with
    `c_{n-1} = ∑_b E_bb`.
  - Only the identity permutation reaches degree `n-1`, and the shifts sum to zero.
  - Coefficient extraction: apply every functional on `M ⧸ U` and use `Polynomial.funext`.
* **N1/N2 (`CapelliSlice.lean`).**
  - `infinitePlaceEmbedding w e = jArch ∘ emb (placeι w e)`.
  - Through the pinned `SmFin.smooth` chart, `lie j X ψ g = L X` with `L` real-linear in `X`.
  - So `lie j X` is `ℂ`-linear on `SmFin` functions.
  - `lie j_{ē} X = lie j_e X̄` via `map_exp`.
* **N3 on `V`, N4.**
  - The `elementaryLieDerivative`s are `ℂ`-linear endomorphisms of the pinned `V`, which is stable
    by `IrrSub`. The pinned `capelli` is `capOp` of them.
  - For the pinned `centreFinite` witness `U`, `∑_b E_bb ψ ∈ U` on `U ⊓ V`.
  - At a real place this sum is `lie j 1 ψ`. At a complex place, the sums for `e` and `ē` (both
    continuous, both covered by `AtInf`) add to `lie j_e 1 ψ`.
  - Finally `radD c = lie j_c 1` for the canonical identification.
* **Result.**
  - `radialSlice : RadialSlice P` for every pinned `Rep`.
  - Hence `archSpan_finiteDimensional` (audit N6, unconditional).
  - Hence **`trivCC_of_det_one_subquotient`**: `TrivCC P` for every pinned subquotient with Flath data
    and determinant one at almost all places. Its inputs are the named pinned clauses, as in
    `trivCC_of_det_one`.
  - There is no `hArch` and no `RadialSlice` hypothesis.
* **Still open.** Weight `k ≠ 0`, and G-arch along `IsoTo` (N10–N11).
