# PGL induced twist: status of the Lean implementation

**Status note** for §§1–2 of [PGL-INDUCED-QUOTIENT-TWISTS.md](https://github.com/jawest/langlands-atg/blob/88aad274941a8625b55b89fd9a5943be0445bb6b/research/reductive-reciprocity/PGL-INDUCED-QUOTIENT-TWISTS.md) (`88aad27`, branch `review/dot-pgl-central-bridge`, read without merging).

The branch `review/opus-pgl-induced-twist` starts at `57b0cf5` (`review/opus-pgl-arch-twist`). The code is in `lean/pgl-decorated`:
- `PGLDecorated/InducedTwist.lean`;
- `PGLDecorated/InducedTwistControls.lean`.

The pin is unchanged: gln `9924a35`, Lean `v4.34.1`, mathlib `d13f23b`. There is no `sorry`, no new axiom, no placeholder, and no assumption of the target. Each block uses its own `T_s`, not `T_{m_i s}`.

## Main theorems

```lean
theorem det_of_hasLeviBlocks {p : GL (Fin (∑ i, m i)) A} {y : ∀ i, GL (Fin (m i)) A}
    (h : HasLeviBlocks p y) : (↑p).det = ∏ i, (↑(y i)).det
theorem twistFactor_levi (s : ℝ) {p : G F (∑ i, m i)} {y} (h : HasLeviBlocks p y) :
    twistFactor s p = ∏ i, twistFactor s (y i)
theorem twistFactor_amc (s : ℝ) {k : G F n} (hk : k ∈ AdelicMaximalCompact) : twistFactor s k = 1
theorem inInd_twist_iff {σ : ∀ i, Rep F (m i)} {f} (s : ℝ) :
    InInd σ f ↔ InInd (fun i => twistRep (σ i) s) (twist s f)
theorem irrSub_map_twist {V₀ V₁} (h : IrrSub V₀ V₁) (hs : ∀ f ∈ V₁, SmFin f) (s : ℝ) :
    IrrSub (V₀.map (twistL s)) (V₁.map (twistL s))
theorem isoTo_twist (P : Rep F n) {V₀ V₁} (h : P.IsoTo V₀ V₁) (hs : ∀ f ∈ V₁, SmFin f) (s : ℝ) :
    (twistRep P s).IsoTo (V₀.map (twistL s)) (V₁.map (twistL s))
theorem constituent_twist_iff (P : Rep F (∑ i, m i)) (σ : ∀ i, Rep F (m i)) (s : ℝ) :
    P.Constituent σ ↔ (twistRep P s).Constituent fun i => twistRep (σ i) s
theorem quotient_twist_iff (P : Rep F (∑ i, m i)) (σ : ∀ i, Rep F (m i)) (s : ℝ) :
    P.Quotient σ ↔ (twistRep P s).Quotient fun i => twistRep (σ i) s
theorem cuspidal_twistRep_iff (P : Rep F n) (s : ℝ) : P.Cuspidal ↔ (twistRep P s).Cuspidal
theorem hasCentralExponent₃_twistRep_iff (P : Rep F n) (x s : ℝ) :
    P.HasCentralExponent₃ x ↔ (twistRep P s).HasCentralExponent₃ (x + s)
```

## How each step is done

1. **Levi determinant.** `Matrix.BlockTriangular.det_fintype` covers empty fibres too.
   - Each fibre `{a // (finSigmaFinEquiv.symm a).1 = i}` is identified with `Fin (m i)` by `c ↦ finSigmaFinEquiv ⟨i, c⟩`, made into an equivalence with `Equiv.ofBijective`.
   - `Matrix.det_submatrix_equiv_self` and the second clause of `HasLeviBlocks` give `det (toSquareBlock) = det y_i`.
   - The `adelicAbs` of a finite product of units is the product (`adelicAbs_prod_units`), and the real power law on positive numbers then gives `twistFactor_levi`.
   - `twistFactor_amc` is `1` on the pinned maximal compact. The archimedean factor uses `detAbs_jArch_unitary`. The finite factor uses `detAbs_fai` and `finNorm_det_of_mem`, which need determinant integrality of both `h` and `h⁻¹`; this comes from entrywise integrality via `det_mem_subring` at each place.
2. **`InInd`.**
   - `SmFin` is assembled from `level_twist`, `smooth_twist` and `compactFinite_twist` (`smFin_twist`). No `IsAut` is assumed on the inducing space.
   - The witness `Φ` becomes `blockTwistL s Φ = (∏_i D_s(y_i)) Φ`, a linear map. It sends each generator `∏ φ_i(y_i)` to `∏ (T_s φ_i)(y_i)`, so `prods` maps into `prods` (`Submodule.span_le`).
   - The factor with exponents `rho m i` is untouched.
   - The converse applies the same argument at `−s`, with `twistRep_neg`.
3. **`IrrSub`, `IsoTo`, `Constituent`, `Quotient`.**
   - `irrSub_map_twist` transports stability in both directions; elements of an intermediate subspace are `SmFin` because they lie in `T_s V₁`.
   - `isoTo_twist` uses `A' = T_s ∘ A ∘ T_{−s}`. The image equation is `(V₁.map T_s).map A' ⊔ T_s W = (V₁.map A ⊔ W).map T_s = T_s V`. The kernel clause follows from injectivity. In the Lie defect, `A f ∈ V` (from the image equation) is smooth, and the two shifts cancel. The unitary defect is `T_s` of the old one. The finite defect is `D_s(h) · T_s` of the old one, so `W ≠ 0` is allowed.
   - `quotient_twist` matches the **full** inducing space: a newly induced `f'` is pulled back by `T_{−s}` and placed by the old membership equivalence.
4. **`Cuspidal`.** `uni x` is upper triangular with unit diagonal, so `det = 1` and `D_s(uni x · g) = D_s(g)` leaves every constant-term integral. **`HasCentralExponent₃`.** The witness `c` becomes `c · |z|^{ns}`, with modulus `|z|^{n(x+s)}`. So `x ↦ x + s`, not `x + ns`.

## Tests (compiled)

- **Mixed blocks `(1, 2)`.** The `Quotient` and `Constituent` equivalences at `s = 1/2`, and the Levi determinant `det p = det y₀ · det y₁`.
- **Modular exponents.** `rho_one_two`: `rho (1, 2) = (1, −1/2)`, unchanged by the twist.
- **Central exponents.** `central_exponent_shift_controls`: the displayed exponents shift by `(1/2, 1/2)`, while the scalar central powers shift by `(1/2, 1)`. Also `hasCentralExponent₃_twistRep` at ranks 1 and 2.
- **`W ≠ ⊥` and inverse.** `quotient_inverse_nonzero_W`: the twisted denominator is nonzero, `T_{−s} T_s P = P`, and the `Quotient` equivalence holds.
- **`s = 0`.** No change.

## Build and audit evidence (this machine, 2026-12-31)

The `.lake` was **moved** (not copied, to save 69G of disk) from the superseded `review/opus-pgl-real-twist` worktree. The five newer project modules were rebuilt there; that worktree now has no build directory. No heavy job was run or touched.
- `lake build`: **9,356 jobs, 0 errors**.
- `lake build PGLDecoratedAxioms`: **352 theorems** (323 old + 29 new). Each depends on a subset of `propext`, `Classical.choice`, `Quot.sound`. The first 323 lines of `AXIOMS.txt` are unchanged.
- `python3 -I scripts/check_mirror.py .lake/packages/gln PGLDecorated/Mirror.lean`: 29/29 declarations match, exit 0.

## Remaining obstruction

No obstruction was met for §§1–2 or for `Cuspidal` and `HasCentralExponent₃`.

The remaining Lemma 3.9 item is the label pass (§§3–4 of the note), kept separate as requested:
- transport of `WD.IsSum` by `j_i' = B j_i B_i⁻¹`, with `B` taken old-to-new;
- `Fam.Sum`, assembled with the `Rec` transport of the previous branch;
- `Model.Isobaric (ψ, S) ⟺ Model.Isobaric (ψ_s, S + s)`.

Its first missing statement is the WD sum transport:

```lean
theorem isSum_twist (V : ∀ i, WD x (d i)) (U : WD x n) (V' : ∀ i, WD x (d i)) (U' : WD x n)
    (hV : ∀ i, (V i).IsNormTwist (V' i) s) (hU : U.IsNormTwist U' s) (h : WD.IsSum V c U) :
    WD.IsSum V' c U'
```

The heavy-import replay is also separate.
