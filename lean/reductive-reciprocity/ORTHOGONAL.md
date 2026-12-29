# A component obstruction for orthogonal monodromy

[Orthogonal.lean](ReductiveReciprocity/Orthogonal.lean) works over ℚ with
the symmetric antidiagonal matrix J, R = diag(1/5, 1, 1, 5), and the
permutation matrix H swapping the second and third coordinates. In one-based
indexing N = E₂₁ − E₄₃ and N′ = E₃₁ − E₄₂. Lean uses indices 0 through 3.

R and H preserve J. The determinant of R is 1 and that of H is −1.
For M equal to either N or N′ the checked equations are

- M² = 0 and MᵗJ + JM = 0
- RM = 5MR

The second equation fixes the Frobenius convention. Inverting R would
invert the scale. H commutes with R and satisfies HN = N′H, with N ≠ N′.

## Why the determinant sign is forced

The declarations are in `ReductiveReciprocity.Orthogonal`.
By `centralizer_shape`, commuting with R and N forces X to have the form

```text
a 0 0 0
0 a b 0
0 0 d 0
0 0 0 d
```

If XᵗJX = μJ, entries (1,4) and (3,3) give ad = μ and 2bd = 0.
Thus det X = μ² even without an invertibility hypothesis
(`centralizer_det`). When μ ≠ 0, the shear b also vanishes
(`centralizer_shear`).

If Y commutes with R, satisfies YN = N′Y and has multiplier μ, then HY
centralizes R and N with the same multiplier. Consequently det Y = −μ²
(`intertwiner_det`). For μ ≠ 0, `no_proper_intertwiner` excludes det Y = μ².
This example concerns the local matrix equations. No global realization,
density assertion or classification of packets is used.

## Replay

Use Lean v4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b
from the committed manifest. Run from this directory.

```sh
lake build
lake env lean Test.lean
```

The new tests check both nonzero operators, the conjugation by H, and
the obstruction specialized to μ = 1. Test.lean prints the transitive axiom
dependencies of all 21 new theorems in addition to the 30 prior audits.
Only propext, Classical.choice and Quot.sound are permitted.
