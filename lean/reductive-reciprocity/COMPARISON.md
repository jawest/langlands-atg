# Fixed-multiplier comparison

The theorem `ReductiveReciprocity.Comparison.isometry` takes alternating forms
B and D with B nondegenerate and D(x,y) = B(Ax,y) for an automorphism A.
The same indexed family of automorphisms acts by the same multipliers on
both forms, and the same endomorphism N is skew-adjoint for both.

Over any field, if a polynomial p satisfies p(A)² = A, then p(A) is
an automorphism commuting with every indexed action and N, and
B(p(A)x,p(A)y) = D(x,y). This includes characteristic zero. The construction
of A and the existence of the polynomial square root are separate inputs.
No semisimplicity or vanishing of N is assumed.

## Replay

Use Lean v4.19.0 and the committed Lake manifest (Mathlib v4.19.0,
c44e0c8ee63ca166450922a373c7409c5d26b00b). Run from this directory.

```sh
lake exe cache get Mathlib.LinearAlgebra.BilinearForm.Properties Mathlib.Algebra.Polynomial.AlgebraMap
lake build
lake env lean Test.lean
```

The first command is optional when dependencies are already built.
The test specializes to a scalar comparison and prints the axioms of all six
lemmas and theorems. The expected dependencies are propext, Classical.choice
and Quot.sound.
