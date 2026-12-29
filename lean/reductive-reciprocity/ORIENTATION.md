# Correcting the determinant in odd dimension

[Orientation.lean](ReductiveReciprocity/Orientation.lean) proves a matrix
lemma in the namespace `ReductiveReciprocity.Orientation`. For matrices over
a field indexed by a finite type, `Intertwines J r s N M X` records

    Xᵀ J X = J,      X rᵢ = sᵢ X for all i,      X N = M X.

The form may be any nonsingular bilinear form. For a symmetric Gram matrix
this gives the orthogonal case. No restriction on the operators is needed,
so a nonzero monodromy operator is allowed.

Taking determinants and cancelling det J gives det X = ±1 (`det_sign`).
Both signs of X preserve all three equations (`Intertwines.neg`).
In odd dimension `correct_negative` sends an improper X to −X, equivalently
(−Id)X. The theorem `proper` treats both signs at once. It proves that
(det X)X satisfies the same equations and has determinant one. This
representative is unchanged by switching X to −X (`proper_sign_independent`).
In even dimension `even_obstruction` shows that negation preserves the
determinant. This last statement alone does not exclude other intertwiners.

The rank-seven result corrects orientation inside the orthogonal group.
It gives no preservation theorem for a G₂ three-form, no construction of
the initial isometry and no automorphic descent.

## Replay

With Lean v4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b
from the existing manifest, run from this directory.

```sh
lake build ReductiveReciprocity.Orientation
lake env lean TestOrientation.lean
```

[The tests](TestOrientation.lean) use rational diagonal reflections. In
rank seven the sign-corrected reflection still intertwines the nonzero
square-zero matrix E₁₂ with −E₁₂. This tests the operator equation alone,
without asserting that E₁₂ is skew for the identity form. In rank four
the negated reflection still has determinant −1. The file prints transitive
axiom dependencies of all six theorems.
