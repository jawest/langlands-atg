# An order-five collision in the E₈ adjoint spectrum

This is a finite certificate for the [published spectral example](../../research/reductive-reciprocity/split-e8.md).
Lean 4.19.0, Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b`.
Run from `lean/reductive-reciprocity` with pinned dependencies installed.

```sh
lake build ReductiveReciprocity.E8Collision
lake env lean TestE8Collision.lean
```

## What Lean proves

Coordinates are ordered by the E₈ edges 13, 34, 24, 45, 56, 67, 78.
The program uses zero-based indices. In simple-root coordinates the
reflection at i sends b to b − (rowᵢ(A)·b)eᵢ. The list starts with
the eight simple roots. For reproducibility, scan it in order and append
each unseen reflection in increasing node order. Record the starting
node and prepend each new reflection to the parent's word. The target
table records the zero-based index of each reflected vector.

* `generated` checks every word. `checked` and `closed` check all
  reflected images. An out-of-range lookup defaults to the first simple
  root, which also belongs to the list. The equality check is on actual
  vectors. `orbit` proves that membership is equivalent to reachability
  by a finite word from a simple root. `root_count` and `distinct_roots`
  certify exactly 240 distinct entries.
* `highest` checks that θ = (2,3,4,6,5,4,3,2) belongs to the list and
  dominates every entry coordinatewise. A point x/5 has numerator x in
  fundamental coweight coordinates. `representatives` checks distinctness,
  nonnegativity and θ·x ≤ 5 for u = e₃ and v = e₂ + e₈. The two
  θ-pairings are 4 and 5. `order_five` tests all simple labels for
  annihilation by each of 1,2,3,4,5 modulo five.
* For each root b, count b·x modulo five and add eight copies of zero for
  the Cartan subalgebra. `spectrum_u`, `spectrum_v` and `collision`
  give identical counts **52,49,49,49,49** in residue order. The tests
  check 44 zero residues before adding eight, the identity spectrum,
  and the different spectrum **92,64,14,14,64** at e₁/5.
* Finite walls act on label numerators by x ↦ x − xᵢ rowᵢ(A).
  Wall 8 acts by x ↦ x + (5 − θ·x)Aθ. `affine_normal` verifies
  Aθ = e₈ and θ·Aθ = 2. `fold_double` evaluates the 21 steps in
  `path` from left to right starting at 2u and ending at v. The tests
  check the first affine step and that stopping one step early fails.

## External interpretation

For the root and affine Weyl theory see Bourbaki, *Lie Groups and Lie
Algebras*, Chapters IV–VI, Ch. VI §2 and Plate VII (E₈). The group
interpretation uses the standard E₈ root datum, equality of the coroot
and cocharacter lattices, the closed fundamental alcove theorem and the
adjoint weight decomposition. These inputs are external to the Lean file.

Over an algebraically closed field of characteristic zero choose a
primitive fifth root ζ. The two points specify distinct conjugacy
classes by the alcove theorem. The path identifies the second with the
class of the square of the first. By the residue counts, both adjoint
characteristic polynomials are (X−1)^52 (X⁴+X³+X²+X+1)^49.
This is a single-element spectral collision. It gives no conclusion
about global parameters or descent.

## Axiom audit

The pinned build and all nine regression checks passed in an independent replay.
`TestE8Collision.lean` audits 14 declarations. `collision` depends on no
axioms. The remaining declarations use at most `propext`,
`Classical.choice`, and `Quot.sound`.
