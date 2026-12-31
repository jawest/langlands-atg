# PGL real determinant twist: status of the Lean implementation

**Status note** for two notes on branch `review/dot-pgl-central-bridge`, both at `18efacea`, read without merging:
- [PGL-TWIST-COLUMN-DERIVATIVE.md](https://github.com/jawest/langlands-atg/blob/18efacea74b34c423a3a6b1824f5d3c230a76fad/research/reductive-reciprocity/PGL-TWIST-COLUMN-DERIVATIVE.md);
- §5 of [PGL-PINNED-CENTRAL-BRIDGE.md](https://github.com/jawest/langlands-atg/blob/18efacea74b34c423a3a6b1824f5d3c230a76fad/research/reductive-reciprocity/PGL-PINNED-CENTRAL-BRIDGE.md).

The branch `review/opus-pgl-real-twist` starts at `3b06d37` (`review/opus-pgl-cyclotomic`). The code is in `lean/pgl-decorated`:
- `PGLDecorated/TwistCore.lean`;
- `PGLDecorated/TwistRep.lean`;
- `PGLDecorated/TwistControls.lean`.

The pin is unchanged: gln `9924a35`, Lean `v4.34.1`, mathlib `d13f23b`. There is no `sorry`, no new axiom, no mock structure, and no hypothesis restating the target.

## The result

For every pinned `Rep` `P` with arbitrary `W` and every **real** `s`, `twistRep P s : Rep F n` is a genuine pinned `Rep`. Its spaces are `T_s V` and `T_s W`, where `T_s f(g) = |det g|_𝔸^s f(g)`.

```lean
theorem isAut_twist (P : Rep F n) {f : AdelicFunction F n} (hf : f ∈ P.V) (s : ℝ) : IsAut (twist s f)
theorem irrSub_twist (P : Rep F n) (s : ℝ) : IrrSub (P.W.map (twistL s)) (P.V.map (twistL s))
def twistRep (P : Rep F n) (s : ℝ) : Rep F n
theorem twistRep_neg (P : Rep F n) (s : ℝ) : twistRep (twistRep P s) (-s) = P
theorem centralBy_twistRep (P : Rep F n) {Ω : (Ad F)ˣ → ℂ} (hP : CentralBy P Ω) (s : ℝ) :
    CentralBy (twistRep P s) fun z => Ω z * ((adelicAbs (z : Ad F) ^ ((n : ℝ) * s) : ℝ) : ℂ)
theorem centralNormPow_twistRep_half (P : Rep F 2) (hP : TrivCC P) :
    CentralNormPow (twistRep P (1 / 2)) 1
```

## Analytic core (`TwistCore.lean`)

```lean
theorem hasDerivAt_det_exp (X : Matrix (Fin n) (Fin n) 𝕜) :
    HasDerivAt (fun t : ℝ => (NormedSpace.exp ((t : 𝕜) • X)).det) X.trace 0
theorem hasDerivAt_norm_det_exp_rpow (X : Matrix (Fin n) (Fin n) 𝕜) (p : ℝ) :
    HasDerivAt (fun t : ℝ => ‖(NormedSpace.exp ((t : 𝕜) • X)).det‖ ^ p) (p * RCLike.re X.trace) 0
theorem lie_twist (he : ChartIso w e) (s : ℝ) {f} (hf : SmFin f) (X : Matrix (Fin n) (Fin n) 𝕜) :
    lie (infinitePlaceEmbedding w e) X (twist s f) =
      twist s (lie (infinitePlaceEmbedding w e) X f + (((finrank ℝ 𝕜 : ℝ) * s * RCLike.re X.trace : ℝ) : ℂ) • f)
theorem eld_twist (he : ChartIso w e) (s : ℝ) {f} (hf : SmFin f) (a b : Fin n) :
    elementaryLieDerivative (infinitePlaceEmbedding w e) a b (twist s f) =
      twist s (elementaryLieDerivative (infinitePlaceEmbedding w e) a b f + (if a = b then (s : ℂ) else 0) • f)
theorem capelli_twist (he : ChartIso w e) (s : ℝ) {V} (hVs : ∀ φ ∈ V, SmFin φ)
    (hV : LieStable (infinitePlaceEmbedding w e) V) (u : ℂ) {f} (hf : f ∈ V) :
    capelli (infinitePlaceEmbedding w e) u (twist s f) = twist s (capelli (infinitePlaceEmbedding w e) (u + s) f)
```

- **One column at `I`.** `det(1 + t X_b) = 1 + t X_bb` via `Matrix.det_updateCol_sum` (`det_one_add_colPart`).
  - `det` is smooth by the Leibniz formula (`contDiff_det`). So its differential `D` at `1` satisfies `D X_b = X_bb` (uniqueness of derivatives), hence `D X = tr X`.
  - Composition with `hasDerivAt_exp_real_smul` uses the same `linftyOp` matrix norm.
  - No `det(exp X)` identity is used.
- **Norm power.** Write `‖z‖^p = (re² + im²)^{p/2}`, then apply `HasDerivAt.rpow_const` at base `1`. This holds for every real `p`.
- **Adelic factor.** `D_s(g) = |det g|_𝔸^s` (`twistFactor`):
  - it is positive and multiplicative;
  - `D_{s+t} = D_s D_t`;
  - rational invariance follows from `adelicAbs_principal`;
  - `R(h) T_s = D_s(h) · T_s R(h)` (`rt_twist`).
- **Allowed charts** (`ChartIso`):
  - every real chart is canonical, by `Real.RingHom.unique`;
  - every continuous complex chart is canonical up to conjugation, by `Complex.ringHom_eq_id_or_conj_of_continuous`;
  - so `‖e⁻¹ x‖ = ‖x‖` and `mult w = [𝕜 : ℝ]`;
  - `D_s(g · j h) = D_s(g) · ‖det h‖^{d s}` (`detAbs_ipe`, `twistFactor_ipe`).
- **Lie shift** comes from the product rule with `exists_lie_linear`. The **elementary shift** is `s δ_ab` at both kinds of place: at a complex place the real direction gives `2s`, the imaginary direction `0`, and the divisor is `2`.
- **Capelli conjugation** is by fold induction (`foldr_capStep_twist`), carrying the joint assertion "the untwisted tail at `u + s` lies in `V`, and its twist is the twisted tail at `u`".

## `IsAut`, stability, irreducibility (`TwistRep.lean`)

- **`level`.** The stabilizer of `T_s f` contains `stab(f) ∩ intDetSet`.
  - `intDetSet` is the set of `k` whose determinant and inverse determinant are integral at every place. It is open by `RestrictedProduct.isOpen_forall_mem`.
  - There `‖det k‖_f = 1`.
  - `Subgroup.isOpen_of_mem_nhds` finishes.
- **`smooth`.** The chart is `D_s(g) · N_∞(det x)^s · Φ(x)`.
  - `N_∞(y)^s = ∏_w (normAtPlace w y²)^{mult · s/2}` (`mixedNorm_rpow`). Each base is a smooth squared modulus (`contDiff_norm_sq`).
  - `det` over `ℝ^{r₁} × ℂ^{r₂}` is smooth (`contDiff_det_pi`).
- **`compactFinite`.** Unitary determinants have modulus one at every place (`detAbs_jArch_unitary`).
- **`inv`.** By the product formula.
- **`centreFinite`.** The witness is `T_s(U ⊓ V)`, not `T_s U`. It is stable by `capelli_twist` and `capelli_mem`, at every real chart and every continuous complex chart.
- **`growth`.** `N_∞(det h)^s ≤ (n!)^{d|s|} H^{⌈n d |s|⌉}` (`mixedNorm_det_rpow_le`).
  - The proof bounds `normAtPlace` of the determinant by `n! H^n` (`norm_det_le`), for `h` and for `h⁻¹`.
  - The second matrix is used when `s < 0`.
- **`Stable`** transports along `T_s` for any subspace of smooth functions (`stable_map_twist`).
- **`IrrSub`** applies this in both directions (`T_s`, `T_{-s}`) before using irreducibility.

## Tests (compiled)

- **Central exponents.** Rank two, `s = 1/2`: `TrivCC P ⇒ CentralNormPow (T_{1/2} P) 1`. With `s = -1/2` the exponent is `-1`.
  - Integer weights in general: `centralNormPow_twistRep` (`k ↦ k + m` when `ns = m`).
- **Directions with no shift.** A strictly off-diagonal direction (`lie_twist_offdiag`) and the complex imaginary diagonal direction (`lie_twist_complex_imag`).
- **Diagonal shifts.** The complex real diagonal direction shifts by `2s` (`lie_twist_complex_real`); the real diagonal direction by `s` (`lie_twist_real_diag`).
- **`n = 1` over `ℂ`, `s = 1/2`.** Real radial derivative `1` (`lie_twist_one_half_radial`), elementary shift `1/2` (`eld_twist_one_half`), imaginary radial `0` (`lie_twist_one_half_imag`). For `s = -1/2`: elementary shift `-1/2` and radial `-1` (`twist_neg_half_checks`).
- **Inverse on a nonzero denominator.** `twistRep_neg_nonzero_W`.

## Build and audit evidence (this machine, 2026-12-31)

The `.lake` was copied (`cp -a`) from the `review/opus-pgl-cyclotomic` worktree. No heavy build was run, and no running job was touched.
- `lake build`: **9,350 jobs, 0 errors**.
- `lake build PGLDecoratedAxioms`: **240 theorems** (185 old + 55 new). Each depends on a subset of `propext`, `Classical.choice`, `Quot.sound`. The first 185 lines of `AXIOMS.txt` are unchanged.
- `python3 -I scripts/check_mirror.py .lake/packages/gln PGLDecorated/Mirror.lean`: 29/29 declarations match, exit 0.

## Gaps

Family and spectral transport are kept separate and are **not** done:
- `Rep.Rec` of `T_s P`: the finite-place twist by `|det|_v^s` via `IsDetCharacterTwist`/`tw`, and `Loc` postcomposed with `T_s`;
- `RecAt`: archimedean `u_a ↦ u_a + s`, with `Receives` witnesses `T_s L T_{-s,v}`;
- `InInd`/`Quotient`: twisting the induced spaces blockwise;
- `IsoTo` witnesses `T_s L T_{-s}`;
- `Fam.Sum`/`Model.Isobaric`: the exponent set `B ↦ B + s`;
- spectral labels and the heavy-import replay (G-heavy, G-heavy+, G-main).

The first missing declaration on the family path is the local norm twist of a pinned `Irr`, and the transport of `Loc` along it:

```lean
def Irr.normTwist {x : LF} (σ : Irr x n) (s : ℝ) : Irr x n
  -- π' g = (‖det g‖^s : ℂ) • σ.π g; needs `smooth` (open norm kernel) and `irr` (same invariant subspaces)
theorem loc_twistRep (P : Rep F n) (s : ℝ) (v : Pl F) (σ : Irr (lf v) n) (hσ : P.Loc v σ.π) :
    (twistRep P s).Loc v (σ.normTwist s).π
```

After these, the pinned `tw` field of `IsLocalLanglandsCorrespondence` would identify `rec (σ.normTwist s)` with the norm-twisted parameter. None of this is stated or compiled here.
