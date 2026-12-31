# Inner GLₘ(D): verified Speh-string core and pinned-gln interfaces

This directory formalizes the finite combinatorial core of the reviewed [inner GL closure dossier](../../research/reductive-reciprocity/INNER-GL-FULL-CLOSURE.md) and its [referee report](../../research/reductive-reciprocity/INNER-GL-FULL-CLOSURE-REFEREE.md). It also states the inner-form interfaces needed to attach that core to the pinned `constantterm/gln` package.

It is a separate Lake project from the Lean 4.19 library in [`../reductive-reciprocity`](../reductive-reciprocity), which is unchanged, and from the PGL integration lanes. Everything lives in the namespace `InnerGL`.

| Pin | Value |
|---|---|
| Lean | `leanprover/lean4:v4.34.1` |
| gln | `constantterm/gln` at `9924a353b78b2920c20fdf585ae0e302d6206451` (audited in PGL-FULL-CLOSURE §2) |
| Mathlib | `d13f23b723b8a846827a245b89c10fc7d3f11612`, inherited from the gln manifest |
| gln modules imported | `Reciprocity.RegularWeight.PadicGroups.LocalLanglands.Statement` and `Functoriality.Statements.Statements.AutomorphicRepresentations.Functoriality` (for `Fam`, `Rep.Rec`). Their closure is exactly 8 gln modules, all built here. `Challenge.lean` and the heavy `AdicStatement`/`WeilDeligne`/`NonSemisimple` closures (about 68k modules) are **not** imported. |

**Replay.** Run `./check.sh` from this directory. It requires the pinned packages under `.lake/packages`; `lake update` fetches them, and Mathlib's `lake exe cache get` avoids rebuilding Mathlib.

The script:
1. rejects any `sorry`, `admit`, `native_decide` or `axiom` in the sources;
2. builds `InnerGLCore`, `InnerGLInterface` and `InnerGLTest`, which runs the kernel regressions;
3. checks `#print axioms` for the 90 declarations listed in `InnerGLTest/Axioms.lean`. It **fails** if any of them is missing or renamed (the count of axiom lines must equal the count of `#print axioms` lines and the output must contain no error), on `sorryAx`, and on any axiom outside `propext`, `Classical.choice`, `Quot.sound`.

Last replay: 90/90 audited; 80 depend on `[propext, Classical.choice, Quot.sound]`, 6 on `[propext, Quot.sound]`, 4 on `[propext]`. A clean rebuild of the three libraries takes about 3½ minutes with prebuilt Mathlib, plus about 5 minutes once for the light gln closure.

## 1. Verified combinatorial core (`InnerGLCore`, Mathlib only)

All statements are about finitely supported multiplicity functions `ℤ →₀ ℤ`. None mentions automorphic representations.

| Dossier statement | Lean |
|---|---|
| String operator `B_K`, (1) `M_U = B_K Q_U`, `Q_U ≥ 0` | `strMul`, `Admissible` (`StringDivision`); literal Laurent form `admissible_iff_laurent`, `toLaurent_strMul` (`LaurentBridge`) |
| Uniqueness of the quotient (referee §3.1 step 6) | `strMul_injective`, `quotient_unique`; second proof via the domain `ℤ[T,T⁻¹]`: `quotient_unique_laurent` |
| Exact finite test; "fail as soon as a coefficient is negative" | `admissible_iff_fq`: formal division by `(1−T^K)/(1−T)` with nonnegativity on `[0, N−K]` and vanishing on `(N−K, N+K)`. Executable `admissibleB`, proved equal: `admissibleB_iff` |
| Change of orbit representative translates `M_U, Q_U` | `admissible_shift`, `quotient_shift`; all orbits at once: `famAdmissible_reindex`, `admissibleP_twist` |
| Supports ↔ admissible polynomials, no grouping of overlapping strings | `expand_injective`, `admissible_iff_expand`, `startsEquiv`, `startsMultisetEquiv`; multi-orbit `famEquiv`; multiset form `expandP_injective`, `admissibleP_iff` (`MultisetForm`) |
| Inner ranks sum to `m` iff `dim R = md` | `dim_eq_rank_sum`, `sum_map_fst_expandP` |
| Local rule for `K` ([BR10] 15.1, 15.3, 15.4), `K = lcm K_v`, minimality, rank `K·dim U/d` integral | `compatible_iff`, `compatible_all_iff`, `compatible_everywhere_iff`, `globalLen_minimal`, `rank_integral` (with `d = lcm d_v` as a hypothesis), `real_char`, `real_two` (`LocalLength`) |
| Arbitrary centered-interval decoder (§6): integral or half-integral centre `c2/2`, any `K` | `cblock`, `CDecomp`, closed-form decoder `dec` (successive differences at the weights `(L−1)/2` and `(L+1)/2`) (`CenteredDecoder`) |
| Uniqueness of the centered decomposition | `decomp_eq_dec`, `decomp_unique`, `decomp_decoded` |
| Decode-or-reject, and exactly which inputs are rejected | `accepts_iff`; `rejects_iff`: asymmetry, a negative difference, or a length not divisible by `K`. Executable `decodeB`, proved equal: `decodeB_iff` |
| Decoded blocks agree with Theorem A (`L/K` starts spaced by `K`) | `strMul_spaced`, `decomp_strMul`, `decomp_admissible`, `decomp_quotient_eq`, `discrete_quotient` |
| The `(K−1)/2` normalization: `C(ρ,x) = 𝐆⁻¹(MW(ρ,K) ν^{x+(K−1)/2})` has exponents `x,…,x+K−1`; integrality iff the start is integral; `h` spaced strings are the exponents of `MW(ρ,hK) ν^{x+(hK−1)/2}` | `mwExps_start`, `integral_startExps_iff`, `spaced_startExps`, `discrete_centre`; the quaternion test `start_reading_K2`, `centre_reading_K2` (`Normalization`) |
| Tate invariance of the decoder (exponents and centre move together) | `dec_shift`, `decomp_shift`, `accepts_shift` |

The dossier's farthest-point greedy subtraction is not formalized as an algorithm. It returns the unique decomposition, so it agrees with `decoded` by `decomp_unique`. The regressions compare the executable closed form with brute force.

## 2. Regression (`InnerGLTest`)

`Regression.lean` contains three kinds of kernel-checked tests (`decide`, no `native_decide`):
- **Dossier examples.** I2 and I4, overlapping strings, negative-quotient rejection, the discrete datum, and centered examples with integral and half-integral centres.
- **Division cross-check.** All 1,074 nonvacuous windows in `{0,1,2}^N`, `1 ≤ N ≤ 5`, `K ≤ min(3,N)`, compared against brute-force nonnegative quotients.
- **Centered cross-check.** All 5,103 cases (243 windows × 3 values of `K` × 7 centres), compared against brute-force centered decompositions.

This is the Lean analogue of `checks/check_inner_gl_centered.js`.

`SplitGL2Fibre.lean` is the regression for the [discrete-interface review](../../research/reductive-reciprocity/INNER-GL-DISCRETE-INTERFACE-REVIEW.md) (on `review/dot-pgl-central-bridge`). It is a **standalone finite model** of the support-level data for split `GL₂` over `ℚ` (`d = 1`, `K = 1`, support `{1, ν}`): the constant point `π₀ = ν^{1/2}∘det` and, for every prime `p`, the switch `π_p` with `St₂ ⊗ ν_p^{1/2}∘det` at `p`. They have the same support and the same exponents at infinity, and different monodromy rank at `p`.
- `old_interface_unsatisfiable`: no predicate satisfies the former `support_iff` + `unique`.
- `new_interface_holds`: the repaired `BRDiscrete` holds.
- `witness_is_const`, `steinberg_not_disc`: the selected witness over `{1, ν}` is `π₀`, and every switch is non-discrete.
- `quaternion_normalization`, `discrete_transfer_K2`: the review's `K = 2` start-versus-centre test.
- `decide` checks of `globalLen` on place lists for the place-tied `K`. That script and `check_inner_gl_support.js` still pass: 1,299,078 and 5,832 tests.

`Axioms.lean` is the axiom audit.

## 3. Interfaces to pinned gln (`InnerGLInterface`)

Pinned gln has no inner forms. Every inner-form object is therefore **data plus a `Prop` hypothesis structure** whose fields cite the published theorem they record. Nothing is an `axiom`, and every theorem below takes the hypotheses explicitly.

| Structure (file) | Field | Exact input |
|---|---|---|
| `Relevant` (`Local`) | — | [ABPS §2 (9)–(13)]: Langlands sum of essentially discrete gln `WD` blocks of degree divisible by `d_v` |
| `InnerLocalData` | `Irr'`, `recD`, `indMult`, `blocks`, `CompatibleSpeh` | Representations of `GL_r(D_v)`, inner LLC, induction coefficients `c_v` of (3), blocks `τ ⊠ S_b`, compatible Speh blocks |
| `InnerLLC` | `inj`, `image`, `split` | [ABPS §2] inner LLC: injective, image = relevant; equals the pinned `LocalCorrespondence.Rec` (`IsLocalLanglandsCorrespondence`) when `d_v = 1` |
| `BRCompatibility` | `compatible_iff` | [BR10 Prop. 15.1, 15.3], linked to the verified rule by `compatibleSpeh_iff_localLen` and `dv_dvd_localLen_mul` |
| `InductionRing` | `iso_invariant`, `perm_invariant`, `finite`, `langlandsSum`, `u0` | Tadić and [Mínguez–Sécherre] for the ring; [Bad08 Prop. 2.1] and [BR10 §7.2 U(4)] for the Langlands sum; [Sécherre] and [BR10 Thm. 1.1] for U(0). Consequence: `unique_refinement_of_unitary` |
| `InnerGLData` (`Global`) | `splitRep`, `splitRec`, `ramFin`, `ramReal`, `archBlocks` | Split cusps are pinned gln `AutomorphicRepresentation.Rep F p`, with the pinned local Langlands datum `splitRec`. `ramFin` and `ramReal` are the actual nonsplit finite places and quaternionic real embeddings, and `archBlocks` gives the blocks of an archimedean parameter. `antecedent` uses the **start** convention `C(ρ,x) = 𝐆⁻¹(MW(ρ,k_ρ)ν^{x+(k_ρ−1)/2})` (`splitExps_eq_mw`) |
| `BadulescuRenard` | `antecedent_bijective` | [BR10 Prop. 18.2(b)] extending [Bad08 App. Cor. A.8], and [BR10 Thm. 18.1(a)] |
| | `rank`, `rec_exists`, `split_off`, `ramReal_real`, `minLen_eq` | [BR10 Prop. 18.2(a), 15.1–15.4]. `minLen_eq` is now `k_ρ = globalLen (placeData φ)` for **every** pinned family `φ` of `ρ` (`Rep.Rec splitRec φ`). The places are the actual `ramFin` (index `d_v`, blocks of `φ.fin v`) and `ramReal` (index 2, blocks of `φ.inf τ`), so a synthetic place can no longer be inserted. `rec_exists` records the gln family of a cusp (stated, not imported). `minLen_pos` is now a theorem |
| | `lalg_class`, `lalg_iff` | Referee §3.1 steps 3–5, [BR10 Lemma 13.1] |
| | `support_rank`, `support_exists` | [Bad08 Prop. 5.7(b,c)], [BR10 §18, last paragraph], [Lan79 Lemma 1, Prop. 2] |
| `Seeds` | `seed`, `seed_lalg`, `seed_inj`, `seed_surj` | The pinned `Model.AdicReciprocity` for irreducible seeds (`galois`, `automorphic`, `cuspidal`, `form_unique`, `representation_unique`) with `ε_ℓ ↔ ν`. `seed_surj` is restricted to split dimension `≤ md`, the range of the geometric orbits (`splitDim_le` supplies the bound for every cusp of a support). **Stated, not imported**: that gln module needs the heavy closure |
| `BRDiscrete` (`Spectral`, over the gln-free `SupportData`) | `string_of_disc`, `disc_exists`, `unique` | [BR10 Thm. 18.1(b), Prop. 18.2(c)]: necessity for a discrete member, existence of a **discrete witness** over every rank-`m` string, uniqueness among discrete members. **Replaces** the former `support_iff`, which declared every point over a string discrete and is refuted by `old_interface_unsatisfiable` |
| `BRCompatibility` domain | `compatible_iff` | Now asserted only for `0 < k`, `δ.Generic` and `UnitaryGL δ` (the domain of [BR10 §15]); `InnerLocalData.UnitaryGL` is new |

**Proved from these hypotheses together with the core:**
- **Theorem A, Galois → automorphic.** `theoremA_exists`: every admissible `R` of dimension `md` has an L-algebraic `π` with the decoded support.
- **Theorem A, automorphic → Galois.** `theoremA_param`: every L-algebraic `π` has an admissible parameter of dimension `md`, and two of them coincide exactly when the supports coincide.
- **Supporting results.** `supportOf_injective`, `exists_starts`, `rank_sum`.
- **The §6 discrete criterion.**
  - `discrete_param` (necessity only): a discrete member is `T^j B_{hK}` on one orbit.
  - `discrete_exists`: such a member exists, as the discrete witness of `disc_exists`, and is unique among discrete members of its support.
  - At the support level: `BRDiscrete.disc_support_iff`, `existsUnique_witness`, `not_disc_of_ne`.
- **Place-tied minimal length.** `minLen_dvd_iff`, `minLen_dvd_iff_all` (split places impose nothing), `minLen_minimal`, `minLen_pos`; with `compatibleSpeh_iff_localLen_of_iso` this reads `K_v` from the BR §15 compatibility of the local component.

## 4. Standalone checks versus upstream integration

| Kind | What it is | Status |
|---|---|---|
| **Standalone, verified** | `InnerGLCore` (Mathlib only) and the regressions, including the split `GL₂` fibre model | Proved; no hypotheses |
| **Conditional, verified** | `InnerGLInterface` theorems: proved from the explicit hypothesis structures `InnerLocalData`, `InnerLLC`, `BRCompatibility`, `InductionRing`, `BadulescuRenard`, `Seeds`, `BRDiscrete` | Proved relative to those structures |
| **Upstream types actually used** | gln `LocalCorrespondence.{LF, WD, Irr, Rec}`, `AutomorphicRepresentation.{Rep, Fam, Rep.Rec, Rep.Cuspidal, Rep.Unitary}` and `Irr.Generic`, compiled from the pinned 8-module closure | Integrated **as types and predicates only** |
| **Not integrated** | No gln *theorem* is invoked. `Seeds` restates `Model.AdicReciprocity` and `rec_exists` restates the family clause instead of importing them; no hypothesis structure has been instantiated from gln or from a published theorem | Open |

## 5. What is not formalized

- **Global occurrence.** Existence of any automorphic representation of `GL_m(D)`: the Badulescu–Renard transfer, Langlands's constituent theorem, and multiplicity one. These are hypotheses, not theorems.
- **Local representation theory.** The inner LLC, local Jacquet–Langlands, the induction ring with its finiteness, U(0), formulas (5)–(7a) and the real quaternionic replacement are interface fields only.
- **gln reciprocity.** `Seeds` is not instantiated from `Model.AdicReciprocity`, and Theorem B fibres, Theorem A′, Propositions S and N, and the §7 C-group are not formalized.
- **Spectral analysis.** The continuous-spectrum and measure-zero statements are not formalized. The unitary decoder is verified only as finite combinatorics.

## 6. Porting note

`InnerGLCore` uses only `Finsupp`, `Finset` and `Multiset` API, apart from `LaurentBridge`. That file uses the 4.34-era `AddMonoidAlgebra` structure with field `coeff`. The rest of the core should port to the 4.19 library with routine lemma renames (for example `finsetSum_apply`). No such port was attempted, and the 4.19 library was not modified.
