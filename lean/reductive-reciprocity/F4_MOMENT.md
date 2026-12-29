# F₄ short-root obstruction

[Lean module](ReductiveReciprocity/F4Moment.lean) · [Regression tests](TestF4Moment.lean) · [Research note](../../research/reductive-reciprocity/f4-orthogonal-shadow.md)

In `ReductiveReciprocity.F4Moment`, `signs` builds all sixteen signed sums of
four integers a,b,c,d. Each step retains both signs even when values coincide.
The evaluated short-root list consists of ±a, ±b, ±c, ±d, the sixteen
half-sums and two additional zero slots.

* `integral_iff` proves that all half-sums are integral exactly when
  a+b+c+d is even. The list `weights` requires this proof before dividing.
* `signs_moment` gives 16 times the sum of coordinate squares for the
  numerators. `doubled_moment` gives 24 times that sum for the doubled
  full spectrum, valid even for odd total.
* `halve`, `length_weights` and `weights_moment` prove exact halving, length
  26 and squared-weight sum 6(a²+b²+c²+d²) on the integral lattice.
* `block_sizes`, `block_moment`, `one_moment` and `two_moment` count the
  13 slots −12,−10,…,12 and a trivial 13-slot block. The two candidate
  spectra have moments 728 and 1456, congruent to 2 and 4 modulo 6.
* `exclude_blocks` rules out equality up to permutation with either list.
  Zero counts alone would miss the first obstruction. For coordinates
  (1,1,0,0), both the short-root list and the one-active-block candidate
  have fourteen zeros.

## Separate finite computation

[Python audit](f4_weyl_audit.py) assumes the Weyl dimension formula for the
listed finite Cartan matrices. In simple-coroot coordinates it generates
coroots by reflection using Aᵢⱼ = ⟨αᵢ,αⱼ∨⟩, checking positive-root counts
and negation symmetry. It enumerates labels 0 through 25 in ranks one
through four. The simple-coroot factors alone contribute ∏(mᵢ+1), and
all other factors are at least one. This bounds the labels and safely
skips products above 26. The remaining 3,214 dimensions are evaluated by
exact integer division, including both B₂ and C₂ conventions.

For dimensions 2, 13 and 26 the only hits are A₁ labels 1, 12, 25 and F₄
label 0001 of dimension 26 (long roots first). This calculation is separate
from the Lean proof. Neither check classifies arbitrary algebraic groups
or establishes the spectral reconstruction theorem.

## Replay

Lean v4.19.0, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b.
Run from this directory with the existing Lake manifest.

```sh
lake build ReductiveReciprocity.F4Moment
lake env lean TestF4Moment.lean
python3 -I -B f4_weyl_audit.py
```

The test file prints transitive axiom dependencies for all twelve theorems.
The Python audit requires no third-party packages.
