# PGL scalar transport: status of the Lean implementation

**Status note** for [PGL-FINITE-SCALAR-INTERPOLATION.md](https://github.com/jawest/langlands-atg/blob/b92fc34322bed1b56d21ae898f595ef689286de5/research/reductive-reciprocity/PGL-FINITE-SCALAR-INTERPOLATION.md) (b92fc34). The branch `review/opus-pgl-scalar-transport` starts at ff19c76. The code is in `lean/pgl-decorated`:
- `PGLDecorated/ScalarTransport.lean`;
- `PGLDecorated/ScalarTransportControls.lean`.

The pin is unchanged: gln `9924a35`, Lean `v4.34.1`, mathlib `d13f23b`. No dependency changes, no `sorry`, no new axioms, no mock types. The statements use the actual pinned records `AutomorphicRepresentation.Rep` and `Rep.IsoTo` from the light upstream module. No mirror is involved.

## What is proved

1. **Simultaneous interpolation** (`scalar_interp`).
   - *Setting.* $f_1\in P_1.V$, $f_2\in P_2.V$, any $\mathbf C$-linear $L$ on $(A\times A)\times\mathbf C$, and any submodule $U$ of its target.
   - *Statement.* If $L(R(b)f_1,R(b)f_2,1)\in U$ for every finite idèle $b$, then the same holds for every idèle $z$.
   - *Proof.* The only closed set used is $L^{-1}(U)\cap(E_1\times E_2\times\mathbf C)$, where $E_i=R(z_f)\,\mathrm{archSpan}(f_i)$. These spans are finite-dimensional by `archSpan_finiteDimensional`, taken before any quotient.
   - *Inputs.* Principal points are handled by rational invariance (`rt_principalInf_shift`). Density comes from `weakApproximation` with the empty finite set (`denseRange_mixedEmbedding`), plus `arch_continuous` and `isOpen_isUnit_mixed`.
   - *Not assumed.* $T$ continuous, $W$ or $U$ closed, or a quotient topology.
2. **Item 1.**
   - `trivCC_of_finTrivCC` and `trivCC_iff_finTrivCC` hold for every pinned `Rep`, with arbitrary `W`.
   - **Gate G-arch:** `TrivCC.of_isoTo`, through `FinTrivCC.of_isoTo`.
   - Also proved: `rt_scalar_mem_W` and `rt_scalar_mem_V`.
3. **Item 2.**
   - `central_at_of_isoTo` treats one idèle and one scalar: two-vector interpolation on the graph relation $Tu-v\in W'$, then the `W`-clause of `IsoTo` on $R(z)f-cf\in W\subseteq V$.
   - Corollaries:
     - `CentralBy.of_isoTo` for an **arbitrary** $\Omega:\mathbf A^\times\to\mathbf C$;
     - `CentralNormPow.of_isoTo` for any $k$;
     - `unitary_of_isoTo` and `hasCentralExponent₃_of_isoTo`, the pinned `Rep.Unitary` and `Rep.HasCentralExponent₃`, transported witness by witness;
     - `TrivCC.of_isoTo'`.
   - No character is constructed.
4. **Connections to the existing public statements.**
   - `centralBy_of_fam_iso` and `trivCC_of_fam_iso`: with Flath `Uniqueness`, central actions depend only on the family up to isomorphism.
   - `pgl_fibre_trivCC`: the `FinTrivCC` hypothesis of `pgl_fibre` gives `TrivCC` for the member and for every `Rep` with an isomorphic family.
   - `scalarInv_of_finTrivCC`: the scalar-quotient descent of `ScalarQuotient.lean` now needs only `FinTrivCC`.
   - `DEPENDENCIES.md` closes G-arch, and the docstring of `CentralCharacter.lean` is updated.
5. **Regressions.**
   - `nc9_log_jordan`: the logarithmic Jordan action on $\mathrm{span}\{1,\log\}$. The translate by $\sqrt2$ is no single rational translate, but it is $\tfrac12R(1)+\tfrac12R(2)$ on both functions.
   - `nc10_nonclosed`: a non-closed submodule whose intersections with finite-dimensional subspaces are closed.
   - `example`s: transport of the non-unitary character $|\cdot|^3$ and of an arbitrary $\Omega$.

## Build and audit evidence (this machine, 2026-12-31)

The `.lake` was copied from the `review/opus-pgl-decorated-closure` worktree; that copy had been built at the same pin.
- `lake build`, the default targets `PGLDecorated` and `PGLDecoratedTest`: **9,344 jobs, 0 errors**.
- `lake build PGLDecoratedAxioms`: **141 theorems**, each depending on a subset of `propext`, `Classical.choice`, `Quot.sound` (`AXIOMS.txt`), including all 20 new entries.
- `python3 -I scripts/check_mirror.py .lake/packages/gln PGLDecorated/Mirror.lean`: 29/29 declarations match.

**Not run:** the heavy layers.
- `PGLDecoratedPinned` (G-heavy): 67,874-module closure.
- `PGLDecoratedCentral` (G-heavy+): 73,549.
- `PGLDecoratedInstantiate` (G-main): 125,229.

The new theorems depend on none of them. The **first untested lemma** on the path to an unconditional pinned statement is `PGLDecorated.Pinned.localCentralCharacters_of_existence` in `PGLDecoratedCentral/CuspCentralPinned.lean`, the projection `Existence.central.2.2`. Everything after it in that file is equally untested at the pin, including `trivCC_of_det_one_cuspidal_clauses`. Composing it with the compiled `TrivCC.of_isoTo` would be a one-line step, which was not added. No upstream verification is claimed from the mirrors.

## Remaining PGLₙ gap

- **Central bridge.** The transport question is settled. What remains on the central side is the **construction** of a central character $\Omega$ of nonzero weight on $P.V/P.W$ from finite determinant data (G-cc⇒ at $k\ne0$). That needs a Schur/Dixmier lemma for irreducible $(\mathfrak g,K)\times G(\mathbf A_f)$-modules. Once $\Omega$ exists, its local components (`normPow_fin_WDDetNrm`) and its transport (`CentralBy.of_isoTo`) are compiled.
- **Other contract gates.** These are unchanged from `DEPENDENCIES.md` §4: G-twist (Lemma 3.9), G-ε, G-WDdet, G-arch-Hodge, G-RP, G-smooth, G-Lan79, G-L2, G-S1. G-Selmer is outside the target.
- **Compile gates.** G-heavy, G-heavy+ and G-main remain, with the build sizes above.
