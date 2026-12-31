# Dependency table and remaining contract gates

The pin is gln `9924a353b78b2920c20fdf585ae0e302d6206451`, with Lean `v4.34.1` and mathlib `d13f23b`.
"Compiled" means: built by `lake build` in this project at the pin, with `#print axioms` showing
only `propext`, `Classical.choice` and `Quot.sound` (see `AXIOMS.txt`).

## 1. Upstream modules actually imported

The closure sizes count gln source imports (`scripts/closure.py`).

| Upstream module | gln closure | Constants used |
|---|---|---|
| `Reciprocity.RegularWeight.PadicGroups.LocalLanglands.Statement` | 3 | `LF`, `WD`, `Irr`, `Rec`, `IsArt`, `IsLocalLanglandsCorrespondence` (`cc`, `inj`), `LocalDataNonempty`, `lf` |
| `Functoriality.Statements.Statements.AutomorphicRepresentations.Functoriality` | 8 | `Rep`, `Fam`, `Rep.Rec`, `Rep.RecFin`, `Rep.Loc`, `Rep.IsoTo`, `Rep.Constituent`, `Fam.Sum`, `Automorphic`, `rt`, `finitePlaceEmbedding`, `finiteAdelicInclusion`, `blockScalarDiagonal`, `adelicAbs` |
| `Functoriality.Statements.Statements.AutomorphicRepresentations.LanglandsConverse` | 4 | `Langlands`, `LanglandsConv` (available, not used) |
| `Functoriality.SmallRank.Statements.ArtinConjecture.Statement` | 1 | `ArtinSatoTate.FrobeniusExistsAtEveryPlace` |
| `Results.AllFields.RestrictedTensorProducts.Statement` | 18 | `FlathDecomposition.Uniqueness`, `Fam.Iso` |
| `Results.Clauses.NumberFields.ReciprocityModels.AdicDefs` | 3 | `Model.Geometric`, `Model.Eigenvalues` |
| `Functoriality.Statements.Statements.CompletedLFunctions.PolesConductorsRootNumbers` | 18 | `HasFrobeniusEigenvalues` |
| `Functoriality.Statements.Statements.CompletedLFunctions.Statement` | 15 | `wt` |
| `Results.Clauses.PadicHodgeTheory.PeriodRings.Defs` | 367 | `Ring.IsFontaineWeilDeligne`, `PadicHodge.Γ`, `PadicCoeffField` |

The union of these closures is 392 gln modules (114,977 lines).

**Not imported (heavy; exact closures in `BUILD.md`, 67,845–67,874 modules each):** `ReciprocityModels.AdicStatement`,
`AutomorphicForms.AbstractNumberField.Statement`, `AllFields.WeilDeligne.Statement`,
`AllFields.NonSemisimple.Statement`, `NumberFields.HasseWeilTransport.Statement` and `Results.Main`.
Their definitions are mirrored verbatim in `PGLDecorated/Mirror.lean` (23/23 textual matches by
`scripts/check_mirror.py`). `Challenge.lean` is never imported.

## 2. Hypotheses (typed; none is an axiom; none states a conclusion)

| Hypothesis | Kind | Exact source | Discharged by |
|---|---|---|---|
| `IsLocalLanglandsCorrespondence a ε rec` | pinned | upstream type | `LLC` (in `Results.words`) |
| `IsArt a` | pinned | upstream type | `IsLocalLanglandsData` |
| `LocalDataNonempty` | pinned | upstream type | `LLC.2.1` |
| `FlathDecomposition.Uniqueness F rec` | pinned | upstream type | `FlathDecomposition.Result` (in `Results.words`) |
| `Mirror.Gs.GsClauses rec F` | pinned (mirror) | five fields of `Gs.IsAutomorphic`, via `Gs.Automorphy` | `Pinned.gsClauses_of_automorphy` (real `Gs.Automorphy`; **G-heavy**), then `Results.galois_to_automorphic` (**G-main**) |
| `Mirror.Field.GeometricRepresentationsIsobaric rec F` | pinned (mirror) | first conjunct of `Field.GeometricRepresentations` | `Pinned.geomRepsIsobaric_of_pinned` (**G-heavy**), then `Results.galois_to_automorphic` (**G-main**) |
| `FrobeniusElementsExist F` | pinned, derived | — | **proved** from `ArtinSatoTate.FrobeniusExistsAtEveryPlace` (`frobeniusElementsExist_of_pinned`, compiled) |
| `LocalCentralCharacters` | pinned (verbatim type) | `Existence.central.2.2` (`Results/AllFields/Existence/Objects.lean`) | `Pinned.localCentralCharacters_of_existence` (**G-heavy+**) |
| ~~`WeakApproximation F`~~ | **proved** | Artin–Whaples [Neu99, II.3.4] | `PGLDecorated.weakApproximation` (compiled): one application of mathlib's `AbsoluteValue.denseRange_algebraMap_pi` to `InfinitePlace F ⊕ S`; no longer a hypothesis anywhere |
| `Mirror.Model.AdicReciprocity rec F r ι` | pinned (mirror, verbatim five fields) | `Model.AdicReciprocity` (`AdicStatement.lean`) | `Pinned.adicReciprocity_of_pinned` (**G-heavy+**), then `Results.automorphic_to_galois` (**G-main**) |
| `Mirror.Model.StrongArtinIsobaric rec F` | pinned (projection) | `Model.StrongArtin` (`AbstractNumberField/Statement.lean`) | `Pinned.strongArtinIsobaric_of_pinned` (**G-heavy+**), then `Results.base_change_induction_strong_artin` (**G-main**) |
| `CuspFamiliesIsobaric rec F` | pinned consequence | `Forms.bijection`, `OneRepresentation.parameters`, `Forms.isobaric` | `Pinned.cuspFamiliesIsobaric_of_dictionary` (**G-heavy+**) |
| `CuspidalRecordUnique rec F` | pinned consequence (**exact** cuspidal uniqueness: cuspidal records with isomorphic families are equal; no `IsoTo`) | statement of `Pinned.cuspidal_record_eq` (`Forms.bijection`, `Forms.cuspidal`, `Forms.unique`) | `Pinned.cuspidalRecordUnique_of_dictionary` from pinned `Model.Extensions`, `Model.AutomorphicFormDictionary` (**G-heavy**; then `Results.words`, **G-main**) |
| `CuspidalMultiplicityOne F n` | published, **dischargeable** | [Sha74], [PS79] | `Pinned.cuspidalMultiplicityOne_of_dictionary` from pinned `Model.Extensions`, `Model.AutomorphicFormDictionary`, Flath (**G-heavy**; then `Results.words`, **G-main**) |

## 3. Dossier items → Lean

| Dossier | Lean declaration(s) | Status | Inputs |
|---|---|---|---|
| Lemma 3.2(5): local comps carry the local central character | `loc_central`, `loc_central_one`, `loc_central_one_of_fin`, `loc_central_normPow` | compiled | none (upstream definitions only) |
| Lemma 3.3 (finite places) | `rec_WDSL_iff`, `trivCC_fin_WDSL`, `finTrivCC_fin_WDSL` | compiled | `cc`, `IsArt` |
| Lemma 3.4 local / (D-i) finite places | `rec_WDDetNrm_iff`, `normPow_fin_WDDetNrm`, `WDDetNrm.det_frob` | compiled | `cc`, `IsArt` |
| Lemma 3.4 (`k = 0`, ⇐) global | `frob_det_one_ae`, `det_eq_one_of_finTrivCC` | compiled* | `cc`, `LocalDataNonempty`, rank-one `AdicReciprocity` (mirror), `StrongArtinIsobaric` — **no Chebotarev** |
| Lemma 3.4 (⇒), `k = 0`, **actual embedded cusp** (`W = ⊥`): `det ρ = 1 ⇒ TrivCC` | `good_places_WDSL`, `exists_bad_finset`, `finite_scalar_formula`, `rt_principal`, `rt_infPart_principal`, `arch_continuous`, `localChars_trivial`, `trivCC_of_embedded`, `trivCC_of_det_one_embedded`, `trivCC_of_det_one_cuspidal` | compiled* | `cc`, `IsArt`, `LocalDataNonempty`, Frobenius (pinned), `LocalCentralCharacters` (= pinned `Existence.central.2.2`), Flath `Factorisation`/`Uniqueness` (weak approximation proved: `weakApproximation`) |
| §7A embedded two-way statement (`GalSide` ↔ `AutSide` under `Rel`; `det ρ = 1` by the rank-one route, **no Chebotarev**) | `det_eq_one_of_finTrivCC`, `matching_conj`, `embedded_two_way` | compiled* | `AdicReciprocity` (mirror), `StrongArtinIsobaric`, `CuspFamiliesIsobaric`, LLC, Flath, `LocalCentralCharacters`, Frobenius (all pinned) |
| §7A as an **equivalence** `SLClass F ℓ n ≃ AutPt F n rec` (geometric irreducible `det ρ = 1` modulo `SL_n`-conjugacy ≃ embedded algebraic cusps with `TrivCC`); both inverse laws; graph `= Rel` | `equivOfGraph`, `slConj_equivalence`, `rel_record_eq`, `rel_isQuotientGraph`, `embeddedEquiv`, `embeddedEquiv_mk_eq_iff`, `embeddedEquiv_symm_eq_iff`, `embeddedEquiv_symm_apply_apply`, `embeddedEquiv_apply_symm_apply` | compiled* | as for `embedded_two_way` plus `CuspidalRecordUnique`; record equality uses `form_unique` + `CuspidalRecordUnique` only (not `IsoTo`, not Flath); `IsoTo` statement (3) unused |
| same, pinned clauses | `embeddedEquiv_clauses`, `embeddedEquiv_clauses_mk_eq_iff` (`PGLDecoratedCentral`), `embeddedEquiv_pinned`, `embeddedEquiv_pinned_mk_eq_iff` (`PGLDecoratedInstantiate`) | **G-heavy+ / G-main** | real clauses; `cuspidalRecordUnique_of_dictionary` |
| §7A with exact pinned clauses, record equality for fixed `ρ` | `embedded_two_way_clauses` (`PGLDecoratedCentral`), `embedded_two_way_pinned` (`PGLDecoratedInstantiate`) | **G-heavy+ / G-main** | as above, real clauses; `cuspidal_record_eq` |
| same, with pinned types | `trivCC_of_det_one_cuspidal_clauses` (`PGLDecoratedCentral`), `trivCC_of_det_one_cuspidal_pinned` (`PGLDecoratedInstantiate`) | **G-heavy+ / G-main** | as above, real `Existence` |
| Lemma 3.4 (⇒) for a general subquotient (`W ≠ ⊥`), and `k ≠ 0` | — | **gate G-cc⇒, G-ε** | the finite product formula holds for any `W`; the limit step needs §3's finite-dimensional slice |
| `TrivCC` invariance under `IsoTo` | `FinTrivCC.of_isoTo`, `trivCC_iff_finTrivCC`, `TrivCC.of_isoTo` (`ScalarTransport.lean`) | compiled (**G-arch closed**) | none beyond `Rep` |
| Lemma 3.5 | `WD.iso_SL` | compiled | none |
| Flath / §4 well-definedness | `isoTo_iff_fam_iso`, `fam_iso_of_rec`, `exists_rec` | compiled | Flath |
| (B1)–(B2) exact fibre | `fibre_iff_constituent` | compiled* | `GsClauses` |
| (B2) decorated `PGL` fibre (det, traces, constituent, iso criteria) | `pgl_fibre`, `loc_iso_iff`, `isoTo_iff_places` | compiled* | `cc`, `inj`, Flath, `GsClauses`, `LocalDataNonempty`, rank-one `AdicReciprocity`, `StrongArtinIsobaric` |
| (B2) archimedean rule (Hodge multisets), Lemma 3.8 | — | **gate G-arch-Hodge** | |
| (B2) fibre as `⊗′` of local constituents | — | **gate G-Lan79** | |
| (B3) existence / uniqueness of `π_ρ` | `own_exists`, `own_unique` | compiled* | `GsClauses`, `GeometricRepresentationsIsobaric`, Flath |
| (B3) `π_ρ ≅ Π_{ρ^ss}` iff monodromy ranks agree | `own_iso_isobaric_iff` | compiled* | `GsClauses`, Flath |
| **Prop. 8.1** | `own_equiv` | compiled* | `GsClauses`, `GeometricRepresentationsIsobaric`, Flath, `LocalDataNonempty`, Frobenius existence (pinned) |
| (B3) `π_ρ` is a `PGL` rep for `SL_n`-valued `ρ` | — | **gate G-WDdet** + G-cc⇒ | |
| (C1) cuspidal multiplicity one | `cuspidal_space_unique` | compiled | Flath, `CuspidalMultiplicityOne` |
| (C1) residual spectrum, (C3) continuous spectrum | — | **gate G-L2** | |
| (C3) `π_ψ` determines `ψ`, combinatorial core (Lemma 3.7) | `strings_mult`, `strings_injective` | compiled | none |
| (C4) / Lemma 3.6 `S = 1` | — | **gate G-S1** | |
| (D-iii) C-group | `cmap_eq_one_iff`, `mem_ker_cmap_iff`, `range_cmap`, `cGroupEquiv`, `cParamEquiv`, `cmap_one_left`, `rpow_normalization` | compiled | none |
| (D-iii) conjugacy | `exists_SL_conj`, `cmap_conj` | compiled | none |
| (D-iv) parity | `not_dvd_kn_of_even`, `kn_eq_of_odd` | compiled | none |
| (D-i)/(D-ii) global twist `T_{t_n}` (Lemma 3.9) | — | **gate G-twist** | |
| §8.2–8.4 image criterion | — | outside closure target (**G-Selmer**) | |
| (A) semisimple core, §11 interface | — | lane A | |
| §9 D2/F2 mechanism | `nc4_*` | compiled | none |
| §9 D4/F4 | `nc3_*` | compiled | none |

`*` marks theorems that compile against the **mirrors**. Their clause-level forms with real
upstream statement types are in `PGLDecoratedPinned/Transport.lean` (`own_equiv_clauses`,
`pgl_fibre_clauses`; **G-heavy**). Their full instantiation (`own_equiv_pinned`,
`pgl_fibre_pinned`) is in `PGLDecoratedInstantiate.lean` (**G-main**).

Added in the second pass. None of these is compiled yet; they are gated as marked.

| Item | Lean | Status | Inputs |
|---|---|---|---|
| mirror ↔ pinned `IsLocalGaloisReading`, `IsFontaine`, `IsWeilDeligne`, `IsWeilDeligneAt` (both directions, same `R`) | `reading_iff`, `isFontaine_iff`, `isWeilDeligne_iff`, `isWeilDeligneAt_iff`, `isWeilDeligneAt_ofMirror_iff` | **G-heavy**. Same proofs compiled against a shadow copy (`PGLDecoratedTest`) | none |
| `IsFamilyOfRep`, the five `IsAutomorphic` fields | `isFamilyOfRep_iff`, `clauses_of_isAutomorphic`, `gsClauses_of_automorphy` | **G-heavy** (shadow-tested) | none |
| embedded cuspidal records with `φ ≅ φ'` are equal | `cuspidal_record_eq`, `cuspidal_record_eq_of_isoTo` | **G-heavy** | `Forms.bijection`, `OneRepresentation.parameters`, `Forms.unique`; Flath |
| embedded cuspidal support of an isobaric sum (with multiplicity) | `cuspidal_support_eq` | **G-heavy** | `Forms.bijection`, `Forms.sums`, `Forms.unique` |
| (C1) cuspidal multiplicity one without published input | `cuspidalMultiplicityOne_of_dictionary` | **G-heavy** | `Model.Extensions`, `Model.AutomorphicFormDictionary`, Flath |
| pinned instantiations | `own_equiv_pinned`, `pgl_fibre_pinned`, `cuspidal_record_eq_pinned` | **G-main** | `Results.words`, `Results.galois_to_automorphic` |

### Scalar quotient `PGLAd = GL_n(𝔸)/𝔸^×` (§6 of the central bridge), compiled

| Item | Lean | Inputs |
|---|---|---|
| quotient group from the pinned `G F n` and pinned idèle scalars | `scalarSubgroup`, `PGLAd`, `proj`, `ratMap` | none |
| pullback / descent with both inverse laws | `descL_pbL`, `pbL_descL_iff`, `descEquiv` | none |
| rational left invariance; right translations | `leftRatInv_iff`, `pbL_rtQ`, `descL_rt` | none |
| unipotent radicals meet scalars trivially; constant-term test transports | `uni_eq_scalar`, `proj_uni_injective`, `hasVanishingConstantTerms_iff` | none |
| local `GL_n(F_v)/F_v^×` embeds in `PGLAd` (not the restricted product) | `localToAd`, `localToAd_injective` | none |
| actual cusps of `embeddedEquiv` descend | `descSpaceEquiv`, `map_pbL_descSpace`, `descSpace_props`, `embeddedEquiv_descSpace` | `embeddedEquiv` hypotheses |
| rank one regression | `pglAd_one_subsingleton`, `scalarInv_one_const`, `autPt_one_const` | none |
| adjoint height: lift-independence, `H_ad ≪ H²`, `H(zh) ≪ H_ad` | `adjHeight_scalar`, `adjHeight_le`, `height_rescale_le` | none |
| moderate growth: pinned ⟺ adjoint-height, for scalar-invariant functions; actual cusps | `growth_iff`, `autPt_adjGrowth` | none |

### Arbitrary subquotients (`PGL-SUBQUOTIENT-CENTRAL-AUDIT.md` N1, N5–N9), compiled

| Item | Lean | Inputs |
|---|---|---|
| N7: finite-dimensional function spaces are closed | `isClosed_of_finiteDimensional` | none |
| N8: `TrivCC` for any `W`, limit taken inside the closed slice `W ⊓ X` (`W` not assumed closed) | `trivCC_of_finite_formula` | Flath data, continuous `ω_v` trivial off `S`, `hArch` |
| N9: cofinite determinant test ⇒ `TrivCC`, any `W` | `trivCC_of_det_one`, `trivCC_of_det_one_matching` | pinned LLC, `LocalCentralCharacters`, Flath, `hArch` |
| ODE core; Jordan-block regression (E2) | `linear_ode_eq_exp`, `jordan_flow`, `jordan_flow_ne` | none (mathlib) |
| N1 (radial direction) from the pinned `SmFin.smooth` chart | `hasDerivAt_radial` | none |
| N5: radially stable finite slices are flow-stable, exactly | `rt_J_mem`, `rt_radProd_mem` | none |
| N6: `hArch` from radial slices (unitary part via pinned `compactFinite`) | `unit_decomp`, `unitPart_unitary`, `archSpan_finiteDimensional_of_radialSlice` | `RadialSlice P` |
| N9 with radial slices | `trivCC_of_det_one_radial` | pinned clauses + `RadialSlice P` |
| N3, N3′ (abstract): Capelli operator = `∑_{k≤n} u^k c_k`, `c_{n-1} = ∑_b E_bb`; coefficient extraction | `capOp_eq_sum`, `capPoly_coeff_pred`, `mem_of_forall_sum_mem` | none (mathlib) |
| place embeddings factor through `jArch` | `ipe_eq`, `archFactor_of_continuous_symm` | none |
| N1/N2: Lie derivative linear in the direction, `ℂ`-linear on `SmFin` functions; conjugation | `exists_lie_linear`, `lie_add`, `lie_smul`, `lie_conj` | pinned `SmFin.smooth` |
| N3 on `V`: pinned `capelli` = abstract Capelli operator; `∑_b E_bb ψ ∈ U` | `capelli_eq_capOp`, `sum_eld_mem` | pinned `Stable V` |
| N4: `lie j 1 (U ⊓ V) ⊆ U` at real and complex places; `radD = lie j 1` | `lie_one_mem_real`, `lie_one_mem_complex`, `radD_eq_lie_real`, `radD_eq_lie_complex` | pinned `centreFinite` (both `e`, `ē` at complex places) |
| **`RadialSlice P` for every pinned `Rep`** | `radialSlice`, `archSpan_finiteDimensional` | none beyond `Rep` |
| **N9, archimedean side unconditional** | `trivCC_of_det_one_subquotient` | pinned LLC, `LocalCentralCharacters`, Flath (as in `trivCC_of_det_one`) |

### Finite scalar interpolation (`PGL-FINITE-SCALAR-INTERPOLATION.md`, `b92fc34`), compiled

| Item | Lean | Inputs |
|---|---|---|
| density of `F` in `ℝ^{r₁} × ℂ^{r₂}`; principal shift `R(a_∞) R(z_f) f = R(a_f⁻¹ z_f) f` | `denseRange_mixedEmbedding`, `rt_principalInf_shift` | none |
| simultaneous interpolation, closed-intersection form (two vectors, two `Rep`s, any linear `L`, any target submodule `U`; closes only `L⁻¹(U) ⊓ (E₁ × E₂ × ℂ)` with `E_i` the finite archimedean slices) | `scalar_interp` | `archSpan_finiteDimensional` (before quotienting), `arch_continuous`, `weakApproximation`, `isOpen_isUnit_mixed` |
| `FinTrivCC ↔ TrivCC` for every pinned `Rep`; **G-arch** | `trivCC_of_finTrivCC`, `trivCC_iff_finTrivCC`, `TrivCC.of_isoTo` (via `FinTrivCC.of_isoTo`) | none beyond `Rep` |
| `P.W`, `P.V` stable under all scalar idèles | `rt_scalar_mem_W`, `rt_scalar_mem_V` | none |
| one idèle, one scalar: `R(z) - c` maps `V` into `W` transports along `IsoTo` (`T` not continuous, `W′` not closed, no quotient topology) | `central_at_of_isoTo` | none |
| `CentralBy P Ω` for **arbitrary** `Ω : 𝔸ˣ → ℂ`; `CentralNormPow` (any `k`); pinned `Rep.Unitary`, `Rep.HasCentralExponent₃` (witness by witness); `TrivCC` again | `CentralBy.of_isoTo`, `CentralNormPow.of_isoTo`, `unitary_of_isoTo`, `hasCentralExponent₃_of_isoTo`, `TrivCC.of_isoTo'` | none |
| central actions depend only on the family up to isomorphism; decorated fibre; scalar quotient under `FinTrivCC` | `centralBy_of_fam_iso`, `trivCC_of_fam_iso`, `pgl_fibre_trivCC`, `scalarInv_of_finTrivCC` | Flath `Uniqueness` (first three) |
| regressions: logarithmic Jordan action, one translate is not enough (`√2` irrational); a non-closed submodule whose finite-dimensional intersections are closed; a non-unitary `Ω = |·|^3` and an arbitrary `Ω` | `nc9_log_jordan`, `nc10_nonclosed`, three `example`s in `ScalarTransport.lean` | none (mathlib) |

Not done here: construction of a nonzero-weight central character from finite determinant data.

## 4. Open gates (precise)

| Gate | What is missing | Why it is not closed here |
|---|---|---|
| **G-heavy** | Compile `PGLDecoratedPinned` (real statement modules; closure 67,874 gln modules / 11.35M lines): mirror ↔ pinned transport, clause-level Prop. 8.1 and fibre, forms-dictionary cusp theorems. Smallest real test: `PGLDecoratedPinned.Probe` (67,869) | That closure is being built now (started 2026-12-31T07:54Z). The 367-module medium closure took 50m46s wall (226 CPU-min) under shared load, so linear extrapolation by lines (×100) gives ~375 CPU-hours, i.e. ~1.5–3 days wall at 6–12 threads |
| **G-heavy+** | Compile `PGLDecoratedCentral` (`Existence.Objects`; 73,549 modules with the above) | 5,675 modules beyond the running build |
| **G-main** | Compile `PGLDecoratedInstantiate.lean` (imports `Results.Main`, 125,229-module closure): discharge through `Results.words` and audit upstream `#print axioms` | not started; see `BUILD.md` |
| **G-RP** | `PGLAd ≅ ∏' PGL_n(F_v)` (restricted product of local projective groups) | only injectivity of each local factor is proved (`localToAd_injective`); surjectivity needs Hilbert 90 and integral lifting a.e. (Lemma 3.1) |
| **G-smooth** | intrinsic smoothness, `K`-finiteness and Capelli centre-finiteness on `PGLAd` (§6 "Charts", "Capelli") | not defined by pullback; requires charts on `PGL_n(F_∞)` and the Capelli generation argument |
| **G-cc⇒** | `det ρ = 1 ⇒ TrivCC P` for a general subquotient: **closed** for every pinned subquotient with Flath data and the cofinite determinant test (`trivCC_of_det_one_subquotient`); the archimedean slice (`RadialSlice`) is now a theorem (`radialSlice`). G-arch along `IsoTo` is closed (`TrivCC.of_isoTo`, and `CentralBy.of_isoTo` for any prescribed `Ω`). Weight `k ≠ 0` remains open: no central character `Ω` is **constructed** from finite determinant data | needs Schur's lemma for irreducible admissible `(𝔤, K) × G(𝔸_f)`-modules (existence of a central character `Ω` on `P.V/P.W`); given `Ω`, its transport and its local components are compiled |
| **G-WDdet** | `det WD_v(ρ)^{F-ss} = det ρ|_{W_v}` at every `v` | `v ∤ ℓ`: needs surjectivity of `Gal(F̄/F) → Gal(K̄_v/K_v)` against `IsRestriction`. `v ∣ ℓ`: needs `det ∘ D_pst = D_pst ∘ det` (Fontaine) |
| **G-ε** | the `ℓ`-adic cyclotomic character in pinned light types | no light-closure upstream definition; (D-ii) global statements use it |
| **G-twist** | Lemma 3.9: `f ↦ |det|^s f` maps pinned `Rep`s to `Rep`s, twisting families | requires `IsAut` preservation (smoothness, `𝔷`-finiteness, growth) for upstream `IsAut` |
| **G-arch-Hodge** | Lemma 3.8 and the archimedean rules of (A3)/(B2) | the upstream archimedean parameter API (`ArchimedeanLanglandsParameter`) is not developed here |
| **G-Lan79** | (B2) fibre as all `⊗′π_v` with `π_v` a local constituent | needs Flath `Factorisation` together with upstream `Langlands`/`LanglandsConv`, and local induced constituents |
| **G-L2** | (C1) `L²_disc` = Speh with multiplicity one; (C3) direct integral | no `L²(G(F)\G(𝔸)¹)` model upstream; [MW89], [Lan76] would be typed against it |
| **G-S1** | Lemma 3.6 | no component-group API for centralizers in `SL_n(ℂ)` |
| **G-Selmer** | §8.2–8.4 | Poitou–Tate is absent from Mathlib; outside the closure target |

**No claim of full Lean is made.** It would require closing every gate above, compiling the
conformance module, and auditing the upstream `#print axioms` of `Results.words` /
`galois_to_automorphic` / `automorphic_to_galois` at the pin.
