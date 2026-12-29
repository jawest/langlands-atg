# Fixed-multiplier comparison

`ReductiveReciprocity.fixedMultiplierIsometry` works on a finite-dimensional
vector space over an algebraically closed field of characteristic zero.
Let B and D be nondegenerate alternating forms. Suppose an indexed family
of automorphisms acts by the same multipliers on the two forms and N is
skew-adjoint for both. There is a linear automorphism S commuting with
each action and with N such that B(Sx,Sy) = D(x,y).

No semisimplicity or vanishing of N is assumed. A Weil action is one possible
indexed family. This result compares forms on a common linear realization.
It does not construct an arithmetic parameter or select a packet member.

## Proof

1. `relativeMap` applies the left duality map of D followed by the inverse
   of that of B. `relativeMap_apply` gives B(Ax,y) = D(x,y), and
   `relativeMap_unique` proves pointwise uniqueness. `finiteIsometry`
   reduces the general-field problem to finding a polynomial square root.
2. `sqrtMod` constructs a square root of X modulo any polynomial P with
   P(0) nonzero. Write P = (X − a)f. Given q² − X = fg, replace q by
   q + cf. Choose c to make g + 2cq + c²f vanish at a. For a repeated
   root, f(a) = 0 and 2q(a) is nonzero. Otherwise choose a square root
   of a and solve for c.
3. `polynomialSquareRoot` applies this to the minimal polynomial of an
   automorphism. A zero root would allow cancellation of the automorphism
   to produce an annihilator of strictly smaller degree.
4. `Comparison.isometry` uses self-adjointness and commutation to turn the
   polynomial square root into the required isometry. This earlier theorem
   remains available over any field given A and its polynomial square root.

## Replay

Use Lean v4.19.0 and the committed Lake manifest (Mathlib v4.19.0,
c44e0c8ee63ca166450922a373c7409c5d26b00b). Run from this directory.

```sh
lake exe cache get Mathlib.LinearAlgebra.BilinearForm.Properties Mathlib.Algebra.Polynomial.AlgebraMap Mathlib.FieldTheory.IsAlgClosed.Basic Mathlib.FieldTheory.Minpoly.Field Mathlib.Tactic.Ring Mathlib.Tactic.FieldSimp
lake build
lake env lean Test.lean
```

The first command is optional when dependencies are already built.
The tests cover the scalar square-root reduction, the orientation A = 4I
for D = 4B, and the repeated factor (X − 1)⁴. All thirteen public
declarations audited in Test.lean depend only on propext, Classical.choice
and Quot.sound.
