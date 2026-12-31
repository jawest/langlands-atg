# `pgl-decorated`: Lean for `PGL-FULL-CLOSURE.md` §§3–10 against pinned gln

This is a Lake project requiring [`constantterm/gln`](https://github.com/constantterm/gln) at
`9924a353b78b2920c20fdf585ae0e302d6206451`, with Lean `v4.34.1` and mathlib `d13f23b`
(the pin's own manifest). It formalizes the **decorated** layer of the split `PGL_n` closure dossier:
* the central-character/determinant bridge;
* the exact constituent fibre;
* the nonsemisimple `own` equivalence;
* the C-group determinant normalization;
* spectral multiplicity, where the pinned types allow it.

The semisimple core (A) and the dossier's §11 interface belong to lane A
(`review/opus-pgl-pinned-interface`). This project uses disjoint files and the namespace
`PGLDecorated`. It shares A's conventions: `TrivCC` has the §11 shape, and `SL`-valued means
`det = 1`.

**Status: not "full Lean".** Every module in the default target compiles at the pin, and
`#print axioms` shows only `propext`, `Classical.choice` and `Quot.sound` (`AXIOMS.txt`). Pinned
clauses and published theorems enter only as explicit, typed hypotheses. Several contract gates
remain open; see `DEPENDENCIES.md` and `BUILD.md`. Two layers are **not compiled**: the
real-import layers `PGLDecoratedPinned` (67,874-module closure, gate G-heavy; its build is in
progress) and `PGLDecoratedCentral` (73,549, G-heavy+), and the `Results.Main` instantiation
`PGLDecoratedInstantiate.lean` (125,229, G-main). Exact counts are in `BUILD.md`.

## Build

```sh
cd lean/pgl-decorated
lake build                      # default target PGLDecorated (all compiled modules)
lake build PGLDecoratedAxioms   # prints #print axioms for every main theorem
python3 -I scripts/check_mirror.py .lake/packages/gln PGLDecorated/Mirror.lean
```

Dependencies resolve through `lake-manifest.json`, which pins gln and gln's own manifest. Lake
fetches and builds only the import closure of the light upstream modules listed in
`DEPENDENCIES.md` §1, about 9.3k modules including mathlib. Never import `Challenge.lean`: its
auxiliaries are `sorry`-valued.

## Files

| File | Content |
|---|---|
| `PGLDecorated/CGroup.lean` | (D-iii)/(D-iv): `ᶜPGL_n⁰ = (SL_n × GL_1)/⟨(e,−1)⟩ ≃ {det h = s^{k_n}}`, `d`, Frobenius normalization, conjugacy, parity |
| `PGLDecorated/LocalBridge.lean` | Lemma 3.3 / local 3.4: `det rec σ = 1 ⟺ ω = 1`; `det rec σ = nrm k ⟺ ω = ‖·‖^k` |
| `PGLDecorated/CentralCharacter.lean` | Lemma 3.2(5), 3.3, (D-i) at finite places: adelic central character ⇒ local central characters ⇒ `det φ.fin v` |
| `PGLDecorated/Flath.lean` | Flath: `P' ≅ P ⟺ φ ≅ φ'`; local fibre criterion via LLC `inj`; Lemma 3.5 |
| `PGLDecorated/Hypotheses.lean` | published theorems as typed hypotheses; pinned discharge of Frobenius existence |
| `PGLDecorated/Mirror.lean` | verbatim mirrors of heavy-closure pinned definitions (checked by `scripts/check_mirror.py`) |
| `PGLDecorated/Own.lean` | (B3) existence/uniqueness; **Prop. 8.1**; `π_ρ ≅ Π ⟺` monodromy ranks agree |
| `PGLDecorated/GaloisBridge.lean` | Lemma 3.4 (`k = 0`, ⇐): `FinTrivCC` + `Matching` ⇒ `det ρ = 1` (rank-one `AdicReciprocity` + Strong Artin; no Chebotarev); rank-one uniqueness for `det ρ / χ` (`det_eq_char_of_frob`) |
| `PGLDecorated/Fibre.lean` | (B1)–(B2): exact fibre = constituents of a cuspidal datum of `ψ`; decorated `PGL` fibre |
| `PGLDecorated/Spectral.lean` | cuspidal multiplicity one in pinned terms; Lemma 3.7 (centred strings) |
| `PGLDecorated/WeakApprox.lean` | joint weak approximation at `∞ ∪ S`, proved from mathlib (`weakApproximation`) |
| `PGLDecorated/CuspCentral.lean` | `det ρ = 1 ⇒ TrivCC` for an embedded cusp (weight 0): finite product formula, principal invariance, weak-approximation elimination (no hypothesis beyond the pinned clauses) |
| `PGLDecorated/Embedded7A.lean` | §7A: irreducible `det = 1` Galois reps ↔ embedded cusps with trivial central action (both directions, uniqueness up to `SL_n`/`IsoTo`); rank-one `det ρ = 1` without Chebotarev |
| `PGLDecorated/EmbeddedEquiv.lean` | §7A as an equivalence `SLClass ≃ AutPt` (`SL_n`-conjugacy classes ≃ embedded algebraic cusps with `TrivCC`), inverse laws, graph `= Rel`; record equality from `CuspidalRecordUnique`, separate from `IsoTo` |
| `PGLDecorated/ScalarQuotient.lean` | `PGLAd = GL_n(𝔸)/𝔸^×` from pinned objects; descent/pullback with inverse laws; rational invariance, right translation and constant-term transport; local embeddings; descent of the cusps of `embeddedEquiv`; rank-one regression |
| `PGLDecorated/AdjHeight.lean` | §6 adjoint height: lift-independence, comparison with the pinned `height` both ways, growth equivalence, applied to actual cusps |
| `PGLDecorated/SubquotientCentral.lean` | N7–N9: `TrivCC` for arbitrary subquotients, given `hArch` (finite archimedean spans) |
| `PGLDecorated/LinearODE.lean` | linear ODE uniqueness via the matrix exponential; Jordan-block regression |
| `PGLDecorated/ArchSlice.lean` | N1, N5, N6: radial flows, `hArch` from `RadialSlice`, `trivCC_of_det_one_radial` |
| `PGLDecorated/CapelliAlgebra.lean` | N3, N3′ abstractly (mathlib only): Capelli polynomial, `u^{n-1}` coefficient, coefficient extraction |
| `PGLDecorated/CapelliSlice.lean` | N1/N2 for all Lie directions, N3 on `V`, N4; `radialSlice`, `trivCC_of_det_one_subquotient` |
| `PGLDecorated/ScalarTransport.lean` | finite scalar interpolation: `FinTrivCC ↔ TrivCC`, `TrivCC.of_isoTo`, `CentralBy.of_isoTo` for an arbitrary `Ω` |
| `PGLDecorated/WeightedCentral.lean` | `PGL-ANCHOR-CHARACTER.md` §2: cofinite `WDDetNrm k` ⇒ `CentralNormPow P k` for every `k : ℤ` and any `W`; pinned principal product formula; upgrade to every finite place |
| `PGLDecorated/OwnCentral.lean` | (B3) central part: `IsOwnRep.matching → good_places_WDSL → trivCC_of_det_one_subquotient → trivCC_fin_WDSL` (no G-WDdet) |
| `PGLDecorated/Cyclotomic.lean` | `det ρ = ε_ℓ^k ⟺ CentralNormPow P k` for continuous `ρ` matching `φ`, every `k : ℤ`; mathlib `cyclotomicCharacter`; Frobenius congruence by cancelling before reducing |
| `PGLDecorated/TwistCore.lean` | real twist `T_s`, analytic core: one-column derivative of `det` at `1`, `\|det\|_𝔸^s`, allowed charts, Lie and elementary shifts, ordered Capelli conjugation |
| `PGLDecorated/TwistRep.lean` | `IsAut`, `Stable`, `IrrSub` transport; `twistRep P s` (pinned `Rep`, inverse `T_{-s}`); central action `Ω · \|·\|^{ns}` |
| `PGLDecorated/TwistControls.lean` | twist regressions: off-diagonal, complex imaginary, `n = 1` at `s = ±1/2`, nonzero denominator |
| `PGLDecorated/FiniteTwist.lean` | finite places: `Irr.normTwist`, `Loc` transport, `RecFin` transport (both directions, existence, uniqueness up to iso), Satake parameters `× q^{-s}` |
| `PGLDecorated/FiniteTwistControls.lean` | finite-twist regressions: `s = 0`, `±1/2`, degree `-1`, central `i = n`, inverse with `W ≠ ⊥` |
| `PGLDecorated/ArchTwist.lean` | infinity: local twist `D_s`, `Receives` transport by `T_s ∘ A ∘ D_{-s}`, principal series and block rotations, `RecAt` both directions, all-place family and `Rec` equivalence |
| `PGLDecorated/ArchTwistControls.lean` | archimedean-twist regressions: `±1/2`, complex raw-derivative control, real block, `s = 0`, `W ≠ ⊥` |
| `PGLDecorated/InducedTwist.lean` | induced spaces: Levi determinant, `InInd` equivalence, `IrrSub`/`IsoTo` for `SmFin` numerators, `Constituent` and `Quotient` equivalences, `Cuspidal`, `HasCentralExponent₃` (`x ↦ x + s`) |
| `PGLDecorated/InducedTwistControls.lean` | induced-twist regressions: blocks `(1, 2)`, `rho`, central exponents, `W ≠ ⊥`, inverse, `s = 0` |
| `PGLDecorated/NegativeControls.lean` | NC1–NC8 (NC6: nontrivial quadratic character passing the absolute-value test; NC7: single-valued-up-to-equivalence is not a graph of an equivalence, so §7A needs record equality; NC8: `GL_2(ℚ)`- but not `SL_2(ℚ)`-conjugate unipotents) |
| `PGLDecoratedCentral/CuspCentralPinned.lean` | the same with exact pinned types (`Existence`, `Model.Matching`, …) (**G-heavy+**) |
| `PGLDecoratedAxioms.lean` | axiom audit |
| `PGLDecoratedTest/ShadowTransport.lean` | generated shadow regression test of the transport proofs, with `Iff.rfl` negative controls (compiled) |
| `PGLDecoratedPinned/Probe.lean` | smallest real heavy-import test (**G-heavy**) |
| `PGLDecoratedPinned/Transport.lean` | mirror ↔ pinned transport (fieldwise, through `IsWeilDeligneAt`); `own_equiv_clauses`, `pgl_fibre_clauses` (**G-heavy**) |
| `PGLDecoratedPinned/CuspEq.lean` | forms dictionary: `cuspidal_record_eq`, `cuspidal_support_eq`, `cuspidalMultiplicityOne_of_dictionary` (**G-heavy**) |
| `PGLDecoratedPinnedAxioms.lean` | axiom audit of the heavy layer (**G-heavy**) |
| `PGLDecoratedInstantiate.lean` | `own_equiv_pinned`, `pgl_fibre_pinned`, `cuspidal_record_eq_pinned` through `Results.words` (**G-main**) |
| `BUILD.md` | reproducible build steps, closure sizes, measured rates |
