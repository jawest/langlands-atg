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
| Lemma 3.4 (`k = 0`, ⇐) global | `frob_det_one_ae`, `frob_det_ae`, `rankOne_eq_one`, `det_eq_char_of_frob` (rank-one uniqueness for `det ρ / χ`), `det_eq_one_of_finTrivCC` (its case `χ = 1`) | compiled* | `cc`, `LocalDataNonempty`, rank-one `AdicReciprocity` (mirror), `StrongArtinIsobaric` — **no Chebotarev** |
| Lemma 3.4 (⇒), `k = 0`, **actual embedded cusp** (`W = ⊥`): `det ρ = 1 ⇒ TrivCC` | `good_places_WDSL`, `exists_bad_finset`, `finite_scalar_formula`, `rt_principal`, `rt_infPart_principal`, `arch_continuous`, `localChars_trivial`, `trivCC_of_embedded`, `trivCC_of_det_one_embedded`, `trivCC_of_det_one_cuspidal` | compiled* | `cc`, `IsArt`, `LocalDataNonempty`, Frobenius (pinned), `LocalCentralCharacters` (= pinned `Existence.central.2.2`), Flath `Factorisation`/`Uniqueness` (weak approximation proved: `weakApproximation`) |
| §7A embedded two-way statement (`GalSide` ↔ `AutSide` under `Rel`; `det ρ = 1` by the rank-one route, **no Chebotarev**) | `det_eq_one_of_finTrivCC`, `matching_conj`, `embedded_two_way` | compiled* | `AdicReciprocity` (mirror), `StrongArtinIsobaric`, `CuspFamiliesIsobaric`, LLC, Flath, `LocalCentralCharacters`, Frobenius (all pinned) |
| §7A as an **equivalence** `SLClass F ℓ n ≃ AutPt F n rec` (geometric irreducible `det ρ = 1` modulo `SL_n`-conjugacy ≃ embedded algebraic cusps with `TrivCC`); both inverse laws; graph `= Rel` | `equivOfGraph`, `slConj_equivalence`, `rel_record_eq`, `rel_isQuotientGraph`, `embeddedEquiv`, `embeddedEquiv_mk_eq_iff`, `embeddedEquiv_symm_eq_iff`, `embeddedEquiv_symm_apply_apply`, `embeddedEquiv_apply_symm_apply` | compiled* | as for `embedded_two_way` plus `CuspidalRecordUnique`; record equality uses `form_unique` + `CuspidalRecordUnique` only (not `IsoTo`, not Flath); `IsoTo` statement (3) unused |
| same, pinned clauses | `embeddedEquiv_clauses`, `embeddedEquiv_clauses_mk_eq_iff` (`PGLDecoratedCentral`), `embeddedEquiv_pinned`, `embeddedEquiv_pinned_mk_eq_iff` (`PGLDecoratedInstantiate`) | **G-heavy+ / G-main** | real clauses; `cuspidalRecordUnique_of_dictionary` |
| §7A with exact pinned clauses, record equality for fixed `ρ` | `embedded_two_way_clauses` (`PGLDecoratedCentral`), `embedded_two_way_pinned` (`PGLDecoratedInstantiate`) | **G-heavy+ / G-main** | as above, real clauses; `cuspidal_record_eq` |
| same, with pinned types | `trivCC_of_det_one_cuspidal_clauses` (`PGLDecoratedCentral`), `trivCC_of_det_one_cuspidal_pinned` (`PGLDecoratedInstantiate`) | **G-heavy+ / G-main** | as above, real `Existence` |
| Lemma 3.4 (⇒), general subquotient (any `W`), `k = 0`: cofinite `WDSL` ⇒ `TrivCC` | `trivCC_of_det_one_subquotient`, `trivCC_of_det_one_weighted` | compiled | pinned LLC, `LocalCentralCharacters`, Flath |
| Lemma 3.4 (⇒), general subquotient (any `W`), **every `k ∈ ℤ`**: cofinite `WDDetNrm (φ.fin v) k` ⇒ `CentralNormPow P k` ⇒ `WDDetNrm` at every finite place | `centralNormPow_of_WDDetNrm`, `WDDetNrm_of_cofinite`, `centralNormPow_iff_WDDetNrm` (`WeightedCentral.lean`) | compiled | pinned LLC (`IsArt`, `IsLocalLanglandsCorrespondence`), `LocalCentralCharacters`, Flath `Factorisation`/`Uniqueness`; no global `Ω`, no Schur lemma, `W` not closed |
| **Lemma 3.4, every `k ∈ ℤ`**: for continuous `ρ` matching the family `φ` of `P`, `det ρ = ε_ℓ^k ⟺ CentralNormPow P k ⟺` cofinite / everywhere `WDDetNrm (φ.fin v) k` | `det_eq_cycPow_iff_centralNormPow`, `det_eq_cycPow_iff_WDDetNrm`, `cofinite_WDDetNrm_of_det_cycPow`, `det_eq_cycPow_of_WDDetNrm`, `det_eq_one_iff_trivCC` (`Cyclotomic.lean`) | compiled* | mathlib `cyclotomicCharacter`; pinned LLC, `LocalDataNonempty`, Frobenius existence (pinned), `LocalCentralCharacters`, Flath, rank-one `AdicReciprocity` (mirror), `StrongArtinIsobaric`. **No G-WDdet**: only `Matching`, never a raw restriction at `ℓ` |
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
| (B3) central part: `π_ρ` of a geometric `ρ` with `det ρ = 1` has `TrivCC`, and every family of `π_ρ` has `det φ_v = 1` at **every** finite place; with weight, `det ρ = ε_ℓ^k ⟺ CentralNormPow π_ρ k` | `IsOwnRep.trivCC`, `IsOwnRep.fin_WDSL` (`OwnCentral.lean`), `IsOwnRep.det_eq_cycPow_iff` | compiled* | `GsClauses`, `LocalDataNonempty`, Frobenius (pinned), LLC, `LocalCentralCharacters`, Flath (weighted form: plus rank-one clauses). Needs **neither** a local Fontaine determinant theorem **nor** a global-to-local Galois surjection (not G-WDdet). Trivial action on `V/W` is not pointwise invariance on `V`; descent of function spaces is G-RP/G-smooth |
| (C1) cuspidal multiplicity one | `cuspidal_space_unique` | compiled | Flath, `CuspidalMultiplicityOne` |
| (C1) residual spectrum, (C3) continuous spectrum | — | **gate G-L2** | |
| (C3) `π_ψ` determines `ψ`, combinatorial core (Lemma 3.7) | `strings_mult`, `strings_injective` | compiled | none |
| (C4) / Lemma 3.6 `S = 1` | — | **gate G-S1** | |
| (D-iii) C-group | `cmap_eq_one_iff`, `mem_ker_cmap_iff`, `range_cmap`, `cGroupEquiv`, `cParamEquiv`, `cmap_one_left`, `rpow_normalization` | compiled | none |
| (D-iii) conjugacy | `exists_SL_conj`, `cmap_conj` | compiled | none |
| (D-iv) parity | `not_dvd_kn_of_even`, `kn_eq_of_odd` | compiled | none |
| (D-i)/(D-ii) global twist `T_s` on pinned `Rep`s, `s` real (Lemma 3.9, representation part): `T_s V`, `T_s W` form a pinned `Rep`, inverse `T_{-s}`, central action `Ω · \|·\|^{ns}` | `twistRep`, `isAut_twist`, `irrSub_twist`, `twistRep_neg`, `centralBy_twistRep`, `centralNormPow_twistRep` (`TwistRep.lean`) | compiled | none beyond `Rep` |
| Lemma 3.9, finite places: `P.RecFin rec φ ⟹ (T_s P).RecFin rec ψ` for any `ψ` with `ψ.fin v` the norm twist of `φ.fin v` (same `N`, Weil action `× q^{s deg w}`), and the converse via `-s`; existence with `ψ.fin v = rec(σ_v.normTwist s)`; independence up to WD isomorphism; Satake parameters `× q^{-s}` | `recFin_twistRep_of_isNormTwist`, `recFin_of_twistRep`, `exists_recFin_twistRep`, `twistFam_iso`, `hasSatakeParameters_twistRep` (`FiniteTwist.lean`) | compiled | pinned `IsArt` (norm equation), LLC `tw`; any `W`, ramified places and nonzero monodromy allowed |
| Lemma 3.9, infinity: `P.RecAt τ ρ ⟺ (T_s P).RecAt τ (tw s ρ)` (pinned quaternionic `tw`, every pinned chart, any `W`); `Rec` equivalence for any family with `WD.IsNormTwist` at finite places and literal `tw` at infinity; existence with the all-place family `twistFamAll` | `receives_twistRep`, `recAt_twistRep`, `recAt_of_twistRep`, `rec_twistRep_iff`, `exists_rec_twistRep` (`ArchTwist.lean`) | compiled | pinned `IsArt`, LLC `tw` (finite part only) |
| Lemma 3.9, induced part: `InInd σ f ⟺ InInd (T_s σ) (T_s f)` (each block twisted by its own `T_s`, `rho` unchanged); `IrrSub` for a `SmFin` numerator; `IsoTo` by `T_s ∘ A ∘ T_{-s}`; `Constituent` and `Quotient` equivalences (full inducing space); `Cuspidal`; `HasCentralExponent₃` with `x ↦ x + s` | `det_of_hasLeviBlocks`, `twistFactor_levi`, `twistFactor_amc`, `inInd_twist_iff`, `irrSub_map_twist`, `isoTo_twist`, `constituent_twist_iff`, `quotient_twist_iff`, `cuspidal_twistRep_iff`, `hasCentralExponent₃_twistRep_iff` (`InducedTwist.lean`) | compiled | none beyond the pinned definitions |
| Lemma 3.9, spectral labels: `WD.IsSum` transport by `j_i' = B j_i B_i⁻¹`, `Fam.Sum`, `Model.Isobaric` exponent sets `B ↦ B + s` | — | **gate G-twist** (labels) | not attempted; kept separate |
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

Not done there: a central character from finite determinant data. For a **prescribed** weight
`|·|^k` this is done in the next table. §1 of `PGL-ANCHOR-CHARACTER.md`, a character of unspecified
weight built from one anchor vector, is not formalized.

### Prescribed weighted central action (`PGL-ANCHOR-CHARACTER.md` §2, `b7cf8fb`), compiled

Read from `review/dot-pgl-central-bridge` without merging. File `PGLDecorated/WeightedCentral.lean`,
plus `finite_scalar_formula_pt` in `CuspCentral.lean`.

| Item | Lean | Inputs |
|---|---|---|
| finite product formula with premise `ω_v(b_v) = 1` off `T`, for the given `b` (old statement kept as a corollary) | `finite_scalar_formula_pt`, `finite_scalar_formula` | Flath `IsProduct`, local central characters |
| pinned norms: `\|z\|_𝔸 = N_∞(z_∞) ‖z_f‖_f`, `N_∞ = mixedEmbedding.norm` with multiplicity two at complex places; `‖·‖_f` multiplicative, equal to mathlib's finite-adele norm | `adelicAbs_idele`, `mixedNorm_ringEquiv`, `finNorm_eq_norm`, `finNorm_mul`, `finNorm_inv` | none (mathlib) |
| **principal product formula** in the pinned `adelicAbs` convention; inverse principal shift `‖a_f⁻¹ z_f‖_f = N_∞(a) ‖z_f‖_f` | `adelicAbs_principal`, `finNorm_principalFin`, `finNorm_principal_shift`, `finNorm_principalFin_inv` | none (mathlib `coe_norm_eq_abs_norm`, `coe_norm_eq_inv_abs_norm`, `norm_eq_norm`) |
| weighted finite formula: `ω_v = ‖·‖^k` off `S` ⇒ `R(b) f ≡ ‖b‖_f^k ∏_{v∈S} δ_v(b_v) f`, via `T = S ∪ {‖b_v‖ ≠ 1}` (`hasFiniteMulSupport_norm`) | `finite_scalar_formula_normPow`, `corr`, `char_eq_normPow_mul_corr`, `corr_eq_one` | Flath `IsProduct`, local central characters |
| limit: `CentralNormPow P k` for any `W`; coefficient `N_∞(m)^k ‖z_f‖_f^k ∏_S δ_v(z_v/t_v)`, continuous on the unit locus for every `k`; only `S` in weak approximation | `centralNormPow_of_finite_formula`, `corrExt_continuousOn` | as above + continuous `ω_v`; `archSpan_finiteDimensional`, `weakApproximation`, `rt_principalInf_shift` |
| assembly; upgrade cofinite ⇒ every finite place | `centralNormPow_of_WDDetNrm`, `WDDetNrm_of_cofinite`, `centralNormPow_iff_WDDetNrm` | pinned LLC, `LocalCentralCharacters`, Flath `Factorisation`/`Uniqueness` |
| regressions: `k = 0` (= `TrivCC`, recovers N9); `k = -1`; complex-place multiplicity `‖t‖²`; `‖2_f⁻¹‖_f = 2` over `ℚ`; an idèle at one place `v ∉ S` acts by `‖t‖_v^k`, not `1` | `WDDetNrm_zero_iff`, `centralNormPow_zero_iff`, `trivCC_of_det_one_weighted`, an `example`, `adelicAbs_infPlace`, `adelicAbs_complexPlace`, an `example`, `rt_local_normPow` | none / as above |

Not done in this table: the cyclotomic character and the passage between `det ρ = ε^k` and cofinite
`WDDetNrm`. Both are now compiled, without G-WDdet (next table). Still not done: the automorphic
twist `f ↦ |det|^s f` on families (G-twist, family part) and the heavy-import replay (G-heavy+). The
representation part of the twist is compiled (next tables but one).

### Cyclotomic determinant and B3 central part (`PGL-CYCLOTOMIC-FROBENIUS.md`, `PGL-OWN-DETERMINANT.md` §1, `010a51b`), compiled

Read from `review/dot-pgl-central-bridge` without merging. Files `PGLDecorated/Cyclotomic.lean`,
`PGLDecorated/OwnCentral.lean`, and the rank-one lemma in `PGLDecorated/GaloisBridge.lean`.

| Item | Lean | Inputs |
|---|---|---|
| B3 composition `IsOwnRep.matching → good_places_WDSL → trivCC_of_det_one_subquotient → trivCC_fin_WDSL` | `IsOwnRep.trivCC`, `IsOwnRep.fin_WDSL` | `GsClauses` (mirror), `LocalDataNonempty`, Frobenius, LLC, `LocalCentralCharacters`, Flath; no G-WDdet |
| `ε_ℓ`: mathlib `cyclotomicCharacter (AlgebraicClosure F) ℓ` ∘ ring action, embedded by `ℤ_ℓ → ℚ_ℓ → \bar ℚ_ℓ`; continuity from `cyclotomicCharacter.continuous` | `cycChar`, `cycPow`, `cycChar_continuous`, `cycPow_continuous` | none (mathlib) |
| Frobenius congruence: `g ζ = ζ^q` for `ℓ^j`-th roots of unity, by cancelling the geometric sum in `𝓞 F̄` before reducing mod `𝔓`; `ε_ℓ(g) = q` in `ℤ_ℓ` (levels `ℓ^j`, `j = 0` included); arithmetic `q`, geometric `q⁻¹` | `frob_pow_root_of_unity`, `cyclotomicCharacter_frob`, `cycChar_frob`, `cycChar_frob_inv`, `cycPow_frob_inv` | the pinned congruence `g x - x^q ∈ 𝔓` and `ℓ ∉ 𝔓` only (value proved, not assumed) |
| primes over `v ∤ ℓ` avoid `ℓ`; finitely many `v ∣ ℓ` | `not_mem_of_liesOver`, `cofinite_not_mem_ell` | none (mathlib) |
| one geometric `Φ` with `det = q^{-k}` ⇒ `WDDetNrm V k` | `wdDetNrm_of_unr` | `V` unramified |
| one shared multiset: `ι det ρ(g⁻¹) = det φ_v(Φ)` for every lift `g` and every `Φ` | `frob_det_ae` | `Matching` |
| rank-one uniqueness for `det ρ / χ` (any continuous `χ`), `η = det ρ · χ⁻¹` as `1 × 1` scalars | `rankOne_eq_one`, `ratioRep`, `ratioRep_continuous`, `det_eq_char_of_frob` | rank-one `AdicReciprocity` (mirror), `StrongArtinIsobaric` |
| forward / converse / equivalence | `cofinite_WDDetNrm_of_det_cycPow`, `det_eq_cycPow_of_WDDetNrm`, `det_eq_cycPow_iff_centralNormPow`, `det_eq_cycPow_iff_WDDetNrm`, `IsOwnRep.det_eq_cycPow_iff` | as in §3 row "Lemma 3.4, every `k`" |
| regressions: `k = 0` (`det ρ = 1 ⟺ TrivCC`), `k = 1`, `k = -1`; arithmetic vs geometric (`q^{-k} ≠ q^k` for `q ≥ 2`, `k ≠ 0`); `2⁻¹ = 3` in `ZMod 5` | `cycPow_zero`, `det_eq_one_iff_trivCC`, two `example`s, `geom_ne_arith`, an `example` | none / as above |

### Real determinant twist `T_s f(g) = |det g|_𝔸^s f(g)` (`PGL-TWIST-COLUMN-DERIVATIVE.md`, `PGL-PINNED-CENTRAL-BRIDGE.md` §5, `18efacea`), compiled

Read from `review/dot-pgl-central-bridge` without merging. Files `PGLDecorated/TwistCore.lean`,
`PGLDecorated/TwistRep.lean`, `PGLDecorated/TwistControls.lean`. `s` is real throughout.

| Item | Lean | Inputs |
|---|---|---|
| one updated column: `det(1 + t X_b) = 1 + t X_bb` (`det_updateCol_sum`); `det` smooth; `d/dt det(exp tX)\|₀ = tr X` from the differential on single columns (no `det(exp X)` formula) | `det_one_add_colPart`, `contDiff_det`, `hasDerivAt_det_exp` | none (mathlib) |
| local norm power: `d/dt ‖det exp(tX)‖^p\|₀ = p Re tr X`, every real `p` (base `re² + im²`, positive near `1`) | `hasDerivAt_norm_det_exp_rpow` | none (mathlib) |
| `D_s = \|det\|_𝔸^s`: positive, multiplicative, `D_{s+t} = D_s D_t`, rational invariance (product formula); `R(h) T_s = D_s(h) T_s R(h)`; `T_s` a linear equivalence with inverse `T_{-s}` | `twistFactor_pos`, `twistFactor_mul`, `twistFactor_add`, `detAbs_rat`, `rt_twist`, `twistEquiv` | `adelicAbs_principal` |
| determinants of `infinitePlaceEmbedding` and `jArch`: `\|det j(h)\|_𝔸 = ‖e⁻¹ det h‖^{mult w}`, `\|det jArch k\|_𝔸 = N_∞(det k)` | `detAbs_ipe`, `detAbs_jArch`, `det_emb_of_comp` | none |
| allowed charts: every real chart, every continuous complex chart preserves `‖·‖`, `mult w = [𝕜 : ℝ]` | `chartIso_real`, `chartIso_complex`, `ChartIso.archFactor`, `twistFactor_ipe` | none (`Real.RingHom.unique`, `Complex.ringHom_eq_id_or_conj_of_continuous`) |
| Lie shift `lie_X T_s = T_s(lie_X + d s Re tr X)`; elementary shift `E_ab T_s = T_s(E_ab + s δ_ab)` at real **and** complex places | `lie_twist`, `eld_twist` | pinned `SmFin` (product rule via `exists_lie_linear`) |
| ordered Capelli conjugation `capelli(u) T_s = T_s capelli(u + s)`, by fold induction carrying tail membership in `V` | `foldr_capStep_twist`, `capelli_twist`, `capelli_mem` | Lie-stable `V` of `SmFin` functions |
| `IsAut (T_s f)` field by field: level (`stab f ∩ intDetSet`, open by `RestrictedProduct.isOpen_forall_mem`), smooth chart (`D_s(g) N_∞(det x)^s Φ(x)`), compact finiteness (unitary determinants have modulus one), rational invariance, centre witness **`T_s(U ⊓ V)`**, growth (`N_∞(det h)^s ≤ (n!)^{d\|s\|} H^{⌈n d \|s\|⌉}`, using `h` and `h⁻¹`) | `level_twist`, `smooth_twist`, `compactFinite_twist`, `inv_twist`, `centreFinite_twist`, `growth_twist`, `isAut_twist` | pinned `IsAut`, `Stable V` |
| `Stable` transports along `T_s` (any subspace of smooth functions); `IrrSub` via both directions | `stable_map_twist`, `irrSub_twist` | none beyond `Rep` |
| the twisted `Rep`, composition, inverse (any `W`) | `twistRep`, `twistRep_twistRep`, `twistRep_neg` | none |
| central action `Ω ↦ Ω · \|·\|^{ns}`; integer weights `k ↦ k + m` if `ns = m` | `twistFactor_scalar`, `centralBy_twistRep`, `centralNormPow_twistRep` | none |
| regressions: rank two `s = ±1/2` gives central exponent `±1`; off-diagonal and complex-imaginary directions unshifted; complex real diagonal shift `2s`, real diagonal `s`; `n = 1`, `ℂ`, `s = 1/2`: radial `1`, elementary `1/2`, imaginary `0`; `s = -1/2`; inverse with `W ≠ ⊥` | `centralNormPow_twistRep_half`, `centralNormPow_twistRep_neg_half`, `lie_twist_offdiag`, `lie_twist_complex_imag`, `lie_twist_complex_real`, `lie_twist_real_diag`, `lie_twist_one_half_radial`, `eld_twist_one_half`, `lie_twist_one_half_imag`, `twist_neg_half_checks`, `twistRep_neg_nonzero_W` | as above |

Not done in this table: family transport. The finite-place part (`RecFin`, `Loc`, Satake) and the
archimedean part (`Receives`, `RecAt`, `Rec`) are compiled in the next two tables. Still not done:
induction (`InInd`, `Quotient`), `IsoTo` witnesses, isobaric exponent sets and spectral labels
(G-twist, induced part).

### Finite-place twist (`PGL-FINITE-SECTION-HECKE.md` §3, `e400d6a`), compiled

Read from `review/dot-pgl-central-bridge` without merging. Files `PGLDecorated/FiniteTwist.lean`,
`PGLDecorated/FiniteTwistControls.lean`.

| Item | Lean | Inputs |
|---|---|---|
| twisting a representation by a character on the same space: identical invariant subspaces (order isomorphism), smoothness from an open neighbourhood where the character is `1` | `twistRepr`, `subrepTwist`, `isIrreducible_twistRepr`, `isOpen_twistStab` | none (mathlib) |
| `‖·‖^s` on `F_v^×`, continuous; open set `det, det⁻¹` integral where `‖det‖ = 1` | `normRpowChar`, `continuous_normRpowChar`, `intDetLoc`, `isOpen_intDetLoc`, `norm_det_of_mem_intDetLoc` | none (mathlib) |
| **`Irr.normTwist`** on the same space, `IsDetCharacterTwist σ ‖·‖^s σ_s` with the identity | `LocalCorrespondence.Irr.normTwist`, `Irr.isDetCharacterTwist_normTwist` | pinned `Irr` |
| finite-place inclusion factor `\|det ι_v(g)\|_𝔸 = ‖det g‖_v`; **`Loc` transport** by `twistL s ∘ T` (nonzero class modulo `W` preserved) | `detAbs_fpe`, `twistFactor_fpe`, `loc_twistRep` | pinned `Rep.Loc`; any `W` |
| intertwiners up to a scalar: composition, inverse, `IsNormTwist` (zero, inverse by `-s`, uniqueness up to iso, change of source/target) | `WD.Intw`, `WD.IsNormTwist`, `Intw.trans`, `Intw.symm`, `isNormTwist_zero`, `IsNormTwist.symm`, `IsNormTwist.unique`, `IsNormTwist.of_iso`, `IsNormTwist.iso_right` | none |
| `‖a(w)‖^s = q^{s deg w}`; `rec(σ_s)` is the norm twist of `rec σ` (monodromy preserved) | `normRpowChar_art`, `isNormTwist_rec` | pinned `IsArt`, LLC `tw` |
| **`RecFin` transport**, converse via `-s`, existence (`twistFam`, no claim at infinity), independence up to iso; the isomorphism is `Z Y X⁻¹` | `recFin_twistRep_of_isNormTwist`, `recFin_of_twistRep`, `twistFam`, `twistFam_isNormTwist`, `exists_recFin_twistRep`, `twistFam_iso` | `IsArt`, LLC `tw` |
| **Satake parameters `× q^{-s}`** on the pinned orbit sum: all orbit representatives have the norm of `det t`; `KO` determinants are units; `‖ϖ‖ = q^{-1}`; `esymm` homogeneity | `norm_det_KO`, `norm_det_out_of_mem_orbit`, `hecke_twist`, `norm_uniformizer`, `norm_det_bsd`, `esymm_map_mul`, `hasSatakeParameters_twistRep` | pinned `KO`, `hecke`, `Unif`, `HasSatakeParameters` |
| regressions: `s = 0` (`T_0 P = P`, same family, Satake unchanged); `s = ±1/2`; degree `-1` (Weil action and determinant `× q^{-s}`, `× q^{-ns}`); central `i = n` (product `× q^{-ns}`, square-root factor `1`); inverse with `W ≠ ⊥` | `twistRep_zero`, `recFin_twistRep_zero`, `satake_twist_zero`, two `example`s, `nrm_deg_neg_one`, `WD.IsNormTwist.frob`, `WD.IsNormTwist.det`, `WD.IsNormTwist.det_frob`, `esymm_top_twist`, `recFin_inverse_nonzero_W` | as above |

### Archimedean twist (`PGL-ARCHIMEDEAN-RECEIVES.md`, `4815d3e`), compiled

Read from `review/dot-pgl-central-bridge` without merging. Files `PGLDecorated/ArchTwist.lean`,
`PGLDecorated/ArchTwistControls.lean`.

| Item | Lean | Inputs |
|---|---|---|
| local twist `D_s f(h) = ‖det h‖^{ds} f(h)`, `d = [𝕜:ℝ]`: linear equivalence of the whole space, inverse `D_{-s}`, unitary invariance, preserves `SmoothAt`; `lie_X D_s f = D_s(lie_X f + d s Re tr X f)` for smooth `f` | `locFactor`, `locTwist`, `locTwistL`, `rt_locTwist_unitary`, `smoothAt_locTwist`, `hasDerivAt_lie_id`, `lie_locTwist` | pinned `SmoothAt`, `lie` |
| **`Receives` transport**: witness `T_s ∘ A ∘ D_{-s}` on the whole space; product rules only for smooth `f` and `A f`; the two `d s Re tr X` shifts cancel; only `D_s M ⊆ M'`, `D_{-s} M' ⊆ M` (no Lie-stability of `M`, no monotonicity) | `receives_twistRep` | `ChartIso`, `lie_twist` |
| principal series: `χ' = χ ‖·‖^{ds}` on nonzero diagonal entries; real blocks: rotations orthogonal (`P² = P`, `J² = -P`, `PJ = JP = J`), `\|det\| = 1`, constant out of each Fourier integral | `locTwist_mem_principalSeries`, `complexQuasiCharacter_add`, `realQuasiCharacter_add`, `rotation_transpose_mul`, `abs_det_rotation`, `dsbc_locTwist` | pinned `principalSeries`, `DiscreteSeriesBlockCondition` |
| Weil side: same basis and `l`, `u ↦ u + s`; quaternion `j` has norm one (signs, pairings, parity unchanged); `tw` composes and `tw 0 = id` | `isOrderedWeightBasis_tw`, `norm_coeComplex`, `norm_quatJ`, `tw_tw`, `tw_zero` | pinned `tw`, `IsOrderedWeightBasis` |
| parameters and `RecAt`, both directions, every real chart and every continuous complex chart extending `τ` | `isComplexParameterOf_twist`, `isRealParameterOf_twist`, `recAt_twistRep`, `recAt_of_twistRep`, `recAt_twistRep_iff` | `chartIso_real`, `chartIso_complex` |
| `Rec`: new all-place family (finite parts of `twistFam`, `inf τ := tw s (φ.inf τ)`), any supplied family, equivalence and existence | `twistFamAll`, `rec_twistRep_of`, `rec_of_twistRep`, `rec_twistRep_iff`, `exists_rec_twistRep` | `IsArt`, LLC `tw` |
| regressions: `s = ±1/2`; complex raw-derivative control (`s = 1/2`, `X = E_bb`: both shifts `1`, defect shift `0`; local exponent `s` would leave `-1/2`); real block `l = (1,-1)`, `s = -1/2`; `s = 0`; inverse with `W ≠ ⊥` | an `example`, `lie_locTwist_complex_half`, `raw_derivative_control`, `spurious_half`, `real_block_shift`, `recAt_twistRep_zero`, `rec_inverse_nonzero_W` | as above |

### Induced twist (`PGL-INDUCED-QUOTIENT-TWISTS.md` §§1–2, `88aad27`), compiled

Read from `review/dot-pgl-central-bridge` without merging. Files `PGLDecorated/InducedTwist.lean`,
`PGLDecorated/InducedTwistControls.lean`.

| Item | Lean | Inputs |
|---|---|---|
| `det p = ∏_i det y_i` for actual `HasLeviBlocks` (`BlockTriangular.det_fintype`, empty fibres included; fibres identified by `c ↦ finSigmaFinEquiv ⟨i, c⟩`, `det_submatrix_equiv_self`) | `det_of_hasLeviBlocks` | none (mathlib) |
| `D_s(p) = ∏_i D_s(y_i)`; `D_s = 1` on the pinned `AdelicMaximalCompact` (unitary part; finite part with `h` and `h⁻¹` integral, `finNorm_det_of_mem`) | `twistFactor_levi`, `adelicAbs_prod_units`, `twistFactor_amc`, `det_apply_mem_of_entries` | `detAbs_jArch_unitary`, `detAbs_fai` |
| `SmFin` along `T_s` (assembled, no `IsAut` on the inducing space); `prods` carried by `Φ ↦ (∏ D_s(y_i)) Φ` (span induction) | `smFin_twist`, `blockTwistL`, `blockTwist_mem_prods` | `level_twist`, `smooth_twist`, `compactFinite_twist` |
| **`InInd` equivalence** (`rho m i` unchanged) | `inInd_twist`, `inInd_twist_iff` | as above |
| **`IrrSub` for a `SmFin` numerator**; **`IsoTo`** by `T_s ∘ A ∘ T_{-s}` (image equation, kernel, Lie/unitary/finite defects, any `W`) | `irrSub_map_twist`, `isoTo_twist`, `twist_mem_map_iff` | `stable_map_twist`, `lie_twist` |
| **`Constituent`, `Quotient`** equivalences under the simultaneous twist of target and blocks; `Quotient` matches the full inducing space via the `InInd` equivalence at `-s` | `constituent_twist`, `constituent_twist_iff`, `quotient_twist`, `quotient_twist_iff` | as above |
| `Cuspidal` (unipotent determinants are one; `D_s(g)` leaves each constant term); `HasCentralExponent₃` with `x ↦ x + s` | `det_uni`, `twistFactor_uni`, `hasVanishingConstantTerms_twist`, `cuspidal_twistRep_iff`, `hasCentralExponent₃_twistRep_iff` | none |
| regressions: mixed blocks `(1, 2)` (`Quotient`, `Constituent`, Levi determinant); `rho (1, 2) = (1, -1/2)`; displayed exponents shift by `(1/2, 1/2)` while scalar powers shift by `(1/2, 1)`; `W ≠ ⊥` and inverse; `s = 0` | `rho_one_two`, `central_exponent_shift_controls`, `quotient_inverse_nonzero_W`, `example`s | as above |

## 4. Open gates (precise)

| Gate | What is missing | Why it is not closed here |
|---|---|---|
| **G-heavy** | Compile `PGLDecoratedPinned` (real statement modules; closure 67,874 gln modules / 11.35M lines): mirror ↔ pinned transport, clause-level Prop. 8.1 and fibre, forms-dictionary cusp theorems. Smallest real test: `PGLDecoratedPinned.Probe` (67,869) | That closure is being built now (started 2026-12-31T07:54Z). The 367-module medium closure took 50m46s wall (226 CPU-min) under shared load, so linear extrapolation by lines (×100) gives ~375 CPU-hours, i.e. ~1.5–3 days wall at 6–12 threads |
| **G-heavy+** | Compile `PGLDecoratedCentral` (`Existence.Objects`; 73,549 modules with the above) | 5,675 modules beyond the running build |
| **G-main** | Compile `PGLDecoratedInstantiate.lean` (imports `Results.Main`, 125,229-module closure): discharge through `Results.words` and audit upstream `#print axioms` | not started; see `BUILD.md` |
| **G-RP** | `PGLAd ≅ ∏' PGL_n(F_v)` (restricted product of local projective groups) | only injectivity of each local factor is proved (`localToAd_injective`); surjectivity needs Hilbert 90 and integral lifting a.e. (Lemma 3.1) |
| **G-smooth** | intrinsic smoothness, `K`-finiteness and Capelli centre-finiteness on `PGLAd` (§6 "Charts", "Capelli") | not defined by pullback; requires charts on `PGL_n(F_∞)` and the Capelli generation argument |
| **G-cc⇒** | `det ρ = 1 ⇒ TrivCC P` for a general subquotient: **closed** for every pinned subquotient with Flath data and the cofinite determinant test (`trivCC_of_det_one_subquotient`); the archimedean slice (`RadialSlice`) is now a theorem (`radialSlice`). G-arch along `IsoTo` is closed (`TrivCC.of_isoTo`, and `CentralBy.of_isoTo` for any prescribed `Ω`). Weight `k ≠ 0` is **closed for the prescribed character `\|·\|^k`**: cofinite `WDDetNrm (φ.fin v) k` gives `CentralNormPow P k` for every pinned subquotient (`centralNormPow_of_WDDetNrm`), with no global `Ω`, no Schur lemma and no closedness of `W`. Open: only a character of **unspecified** weight from finite data (`PGL-ANCHOR-CHARACTER.md` §1), which the `PGL_n` route does not need | the Galois side is now compiled for a matching family: `det ρ = ε_ℓ^k ⟺ CentralNormPow P k` (`det_eq_cycPow_iff_centralNormPow`), without G-WDdet; the twist is G-twist |
| **G-WDdet** | comparison of local WD constructions: `det V_v(ρ)` for a WD object `V_v` satisfying the pinned local predicate, against the rank-one WD character of `det ρ`. **Not** an input to the B3 central part (`IsOwnRep.trivCC`) or to `det ρ = ε_ℓ^k ⟺ CentralNormPow P k` for a matching family (`det_eq_cycPow_iff_centralNormPow`) | at `v ∣ ℓ` the right-hand side must be the rank-one **WD** character, not the raw restriction `det ρ\|_{W_v}` (for `ℚ_ℓ(1)` inertia acts through an infinite group, so it is not smooth). At `v ∤ ℓ`, `IsRestriction` needs no global-to-local surjection (`j(F̄)` is the algebraic part of the local closure, stable under `s`). Not formalized (`PGL-OWN-DETERMINANT.md` §§2–3) |
| ~~**G-ε**~~ | **closed**: `cycChar` is mathlib's `cyclotomicCharacter` (continuous), and its Frobenius value `ε_ℓ(g) = q` is proved (`cyclotomicCharacter_frob`) | no gln definition is used; if the heavy closure has its own cyclotomic character, identifying it with `cycChar` is part of G-heavy |
| **G-twist** (labels) | Lemma 3.9: families (finite `RecFin`, `Loc`, Satake; infinity `Receives`, `RecAt`; hence `Rec`) and induced spaces (`InInd`, `IsoTo`, `Constituent`, `Quotient`, `Cuspidal`, `HasCentralExponent₃`) are **closed**; `InInd`, `Quotient`, `IsoTo`; isobaric exponent sets `B ↦ B + s`. The **representation part is closed**: `twistRep P s` is a pinned `Rep` for every real `s` (`IsAut` field by field, `Stable`, `IrrSub`), with inverse `T_{-s}` and central action `Ω · \|·\|^{ns}` | compiled: `rec_twistRep_iff`, `quotient_twist_iff`, `constituent_twist_iff`; open: the WD sum transport (`WD.IsSum`, `j_i' = B j_i B_i⁻¹`), `Fam.Sum` and `Model.Isobaric` exponent sets `B ↦ B + s` |
| **G-arch-Hodge** | Lemma 3.8 and the archimedean rules of (A3)/(B2) | the upstream archimedean parameter API (`ArchimedeanLanglandsParameter`) is not developed here |
| **G-Lan79** | (B2) fibre as all `⊗′π_v` with `π_v` a local constituent | needs Flath `Factorisation` together with upstream `Langlands`/`LanglandsConv`, and local induced constituents |
| **G-L2** | (C1) `L²_disc` = Speh with multiplicity one; (C3) direct integral | no `L²(G(F)\G(𝔸)¹)` model upstream; [MW89], [Lan76] would be typed against it |
| **G-S1** | Lemma 3.6 | no component-group API for centralizers in `SL_n(ℂ)` |
| **G-Selmer** | §8.2–8.4 | Poitou–Tate is absent from Mathlib; outside the closure target |

**No claim of full Lean is made.** It would require closing every gate above, compiling the
conformance module, and auditing the upstream `#print axioms` of `Results.words` /
`galois_to_automorphic` / `automorphic_to_galois` at the pin.
