# PGL cyclotomic determinant: status of the Lean implementation

**Status note** for these two notes on branch `review/dot-pgl-central-bridge`, both at `010a51b`, read without merging:
- [PGL-CYCLOTOMIC-FROBENIUS.md](https://github.com/jawest/langlands-atg/blob/010a51b0aab3348bf0df96c92f12c907bdd43259/research/reductive-reciprocity/PGL-CYCLOTOMIC-FROBENIUS.md);
- [PGL-OWN-DETERMINANT.md](https://github.com/jawest/langlands-atg/blob/010a51b0aab3348bf0df96c92f12c907bdd43259/research/reductive-reciprocity/PGL-OWN-DETERMINANT.md) §1.

The branch `review/opus-pgl-cyclotomic` starts at `049ac91` (`review/opus-pgl-weighted-central`). The code is in `lean/pgl-decorated`:
- `PGLDecorated/OwnCentral.lean` (new);
- `PGLDecorated/Cyclotomic.lean` (new);
- the rank-one lemma, factored out in `PGLDecorated/GaloisBridge.lean`.

The pin is unchanged: gln `9924a35`, Lean `v4.34.1`, mathlib `d13f23b`. There is no `sorry`, no new axiom and no new kind of hypothesis.

## 1. B3, central part (compiled first)

```lean
theorem IsOwnRep.trivCC (hGs : GsClauses rec F) (hLD : LocalDataNonempty) (hFr : FrobeniusElementsExist F)
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    (hρ : Geometric ρ) (hdet : ∀ g, (ρ g).val.det = 1) (hOwn : IsOwnRep rec ι ρ P) : TrivCC P
theorem IsOwnRep.fin_WDSL … (φ : Fam F n) (hφ : P.RecFin rec φ) (v) : WDSL (φ.fin v)
```

The proof is exactly `IsOwnRep.matching → good_places_WDSL → trivCC_of_det_one_subquotient → trivCC_fin_WDSL`. The family of `P` itself is matched; it is never replaced by the isobaric reference family.

**Dependency correction.** The B3 row of `DEPENDENCIES.md` is corrected: this step needs neither a local Fontaine determinant theorem nor a global-to-local Galois surjection. G-WDdet is not an input. The G-WDdet row is restated as a comparison of local WD constructions. At `v ∣ ℓ` its right-hand side is the rank-one WD character, not the raw restriction.

The conclusion concerns the action on `V/W`. It gives neither pointwise invariance on `V` nor descent of function spaces.

## 2. Main theorem

For every `k : ℤ`, every pinned `Rep` `P` with arbitrary `W` and family `φ`, and every continuous `ρ` matching `φ`:

```lean
theorem det_eq_cycPow_iff_centralNormPow (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec)
    (hLD : LocalDataNonempty) (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    (hSA : StrongArtinIsobaric rec F) (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR1 : AdicReciprocity rec F 1 ι)
    (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (hρ : Continuous ρ)
    (hm : Matching ι ρ φ) (k : ℤ) :
    (∀ g, (ρ g).val.det = ((cycPow F ℓ k g : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ)) ↔ CentralNormPow P k
```

Companions:
- `det_eq_cycPow_iff_WDDetNrm`: the same with cofinite, or everywhere, `WDDetNrm (φ.fin v) k`.
- `IsOwnRep.det_eq_cycPow_iff`: the same for `π_ρ` of a geometric `ρ`.

### How the proof goes

- **The character.** `cycChar F ℓ` is mathlib's `cyclotomicCharacter (AlgebraicClosure F) ℓ`, composed with `MulSemiringAction.toRingAut` and embedded by `ℤ_ℓ → ℚ_ℓ → \bar ℚ_ℓ`. `cycPow F ℓ k = (zpowGroupHom k) ∘ cycChar`. Continuity is `cyclotomicCharacter.continuous`, with the coefficients kept on the ℓ-adic side.
- **Frobenius congruence, value proved.** `frob_pow_root_of_unity`: for `g x ≡ x^q (mod 𝔓)` on `𝓞 F̄` and `N ∉ 𝔓`, the element `u = g(ζ) ζ^{-q}` is integral with `u^N = 1` and `u ≡ 1`.
  - If `u ≠ 1`, cancel `u − 1` in the domain `𝓞 F̄`, giving `∑_{i<N} u^i = 0`. Only then reduce: the image is `N`, so `N ∈ 𝔓`, which is impossible.
  - Then `cyclotomicCharacter_frob`: at each level `ℓ^j`, including `j = 0`, apply `modularCyclotomicCharacter.unique` with `c = q`. Powers agree by `pow_eq_pow_mod`. Then `PadicInt.ext_of_toZModPow` gives `ε_ℓ(g) = q` in `ℤ_ℓ`.
  - Roots of unity come from mathlib's `AlgebraicClosure.hasEnoughRootsOfUnity_pow`.
  - Arithmetic versus geometric: `cycChar_frob` gives `q`; `cycChar_frob_inv` gives `q⁻¹`, the argument used by the pinned `Eigenvalues`.
- **Forward** (`cofinite_WDDetNrm_of_det_cycPow`). It uses `Matching` only, never a raw restriction at `ℓ`.
  - Restrict to `v` outside both matching clauses with `ℓ ∉ v` (`cofinite_not_mem_ell`, `not_mem_of_liesOver`).
  - Take one global lift (`hFr`) and one local `Φ` of degree −1 (`hLD`). Then `frob_det_ae` gives `det φ_v(Φ) = ι det ρ(g⁻¹) = q^{-k}`.
  - `wdDetNrm_of_unr` turns this into `det φ_v(w) = q^{k deg w}`: units first, then `Complex.cpow_intCast`.
  - Finish with `centralNormPow_of_WDDetNrm`.
- **Converse** (`det_eq_cycPow_of_WDDetNrm`).
  - `normPow_fin_WDDetNrm` gives `WDDetNrm` at every place.
  - For **arbitrary** `𝔓, g` in the Eigenvalues predicate: `ι det ρ(g⁻¹) = det φ_v(Φ) = q^{-k} = ι(ε_ℓ(g⁻¹)^k)`. Injectivity of `ι` finishes this step.
  - Then `det_eq_char_of_frob` with `χ = ε_ℓ^k`. The global existence of a lift is not used in this direction.
- **Rank-one uniqueness** (GaloisBridge, factored).
  - `rankOne_eq_one`: a continuous rank-one `η` with Frobenius multiset `{1}` cofinitely is trivial. It uses `oneFam`, Strong Artin isobaricity and `representation_unique`.
  - `det_eq_char_of_frob` applies this to `η = ratioRep ρ χ = det ρ · χ⁻¹`, as `1 × 1` scalars.
  - `det_eq_one_of_finTrivCC` is now its case `χ = 1`; its statement is unchanged.

### Regressions (compiled)

- `k = 0`: `det_eq_one_iff_trivCC`, i.e. `det ρ = 1 ⟺ TrivCC P`.
- `k = 1`: `det ρ = ε_ℓ ⟺ CentralBy P |·|_𝔸`.
- `k = −1`: `det ρ = ε_ℓ⁻¹ ⟺ CentralBy P |·|_𝔸⁻¹`.
- Sign: `geom_ne_arith` shows `q^{-k} ≠ q^k` for `q ≥ 2` and `k ≠ 0`. The note's witness `2⁻¹ = 3` in `ZMod 5` is an `example`.

## Build and audit evidence (this machine, 2026-12-31)

The `.lake` was copied (`cp -a`) from the `review/opus-pgl-weighted-central` worktree. No heavy job was run or touched.
- `lake build`: **9,347 jobs, 0 errors**.
- `lake build PGLDecoratedAxioms`: **185 theorems** (162 old + 23 new). Each depends on a subset of `propext`, `Classical.choice`, `Quot.sound`. The first 162 lines of `AXIOMS.txt` are unchanged, including `det_eq_one_of_finTrivCC` after its re-proof.
- `python3 -I scripts/check_mirror.py .lake/packages/gln PGLDecorated/Mirror.lean`: 29/29 declarations match, exit 0.

**Not run:** `PGLDecoratedPinned` (G-heavy), `PGLDecoratedCentral` (G-heavy+) and `PGLDecoratedInstantiate` (G-main).

## Remaining assumptions

- **Typed hypotheses:**
  - `IsArt`, `IsLocalLanglandsCorrespondence`, `LocalDataNonempty`;
  - `FrobeniusElementsExist`, discharged by `frobeniusElementsExist_of_pinned` from a light pinned clause;
  - `LocalCentralCharacters`;
  - Flath `Factorisation` and `Uniqueness`;
  - `AdicReciprocity rec F 1 ι` (verbatim mirror) and `StrongArtinIsobaric rec F` (projection mirror).

  Their discharge from the real pinned statements is G-heavy, G-heavy+ and G-main.
- **Mirrors.** `Matching`, `AdicReciprocity`, `StrongArtinIsobaric`, `GsClauses` and `IsOwnRep` are mirror-level. They are textually checked (29/29), but not yet by `rfl` against the heavy imports.
- **Not done:**
  - the global automorphic twist `f ↦ |det|^s f` (G-twist);
  - the comparison of local WD constructions (G-WDdet, `PGL-OWN-DETERMINANT.md` §§2–3);
  - identification of `cycChar` with any heavy-closure cyclotomic character;
  - descent of function spaces to `PGLAd` (G-RP, G-smooth);
  - the heavy-import replay.
