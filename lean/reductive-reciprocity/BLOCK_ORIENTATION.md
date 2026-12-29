# Orientation on a multiplicity-free orthogonal sum

[BlockOrientation.lean](ReductiveReciprocity/BlockOrientation.lean) uses
[Orientation.Intertwines](ReductiveReciprocity/Orientation.lean) for a finite family
of coordinate spaces of positive dimensions dᵢ over an algebraically closed field
of characteristic zero. The index set for the action operators can be infinite.

## Statement

Give each summand an irreducible action rᵢ, with distinct summands inequivalent,
a nonzero Gram matrix Jᵢ and an operator Nᵢ. Let J, r and N be the corresponding
block sums. For orthogonal representations one takes Jᵢ symmetric and nonsingular.
The proof only needs Jᵢ nonzero. It allows any block-preserving N.

* `centralizes_iff` classifies every X satisfying Xᵀ J X = J, X r(g) = r(g) X
  for every g, and X N = N X. These are precisely the block scalars cᵢ with
  cᵢ² = 1. The proof derives the scalar and off-diagonal assertions from
  invariant-subspace irreducibility and absence of an intertwining linear
  equivalence. It does not assume that X is block diagonal.
* `det_scales` computes det X = ∏ᵢ cᵢ^dᵢ. By `reversing_iff_odd` there exists
  a determinant −1 commuting isometry exactly when some dᵢ is odd.
* `proper_iff_odd` starts with any determinant −1 isometric intertwiner to a
  second family with operator M. A determinant +1 isometric intertwiner to
  that same family exists exactly when some dᵢ is odd. Both equations, including
  the one for N and M, hold for the replacement.

Thus for a nonsingular symmetric form in positive even dimension the two choices
of determinant for conjugators lead to one SO orbit if an odd block occurs, and
two otherwise. The formal statement is the intertwiner criterion, with the
given improper intertwiner as input. It requires irreducibility of the action
on each block and block-preserving monodromy. It does not classify general
Weil–Deligne indecomposables, which may be reducible as Weil representations.

## Checks

[TestBlockOrientation.lean](TestBlockOrientation.lean) proves irreducibility,
orthogonality and inequivalence for two explicit planes whose third generators
are opposite scalars. Every commuting isometry of the sum has determinant +1.
It also checks arbitrary signs in ranks 2+4 and a reversal in ranks 1+3 with
nonzero skew nilpotent monodromy.

Use Lean v4.19.0, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b and the
existing project manifest. From this directory a focused replay is

```sh
lake build ReductiveReciprocity.BlockOrientation
lake env lean TestBlockOrientation.lean
```

The tests print the transitive axiom lists for the proof and control theorems.
Only `propext`, `Classical.choice` and `Quot.sound` are used.

## Boundary

This is a finite-dimensional algebraic result. The separate automorphic
multiplicity formula is [Atobe–Gan, Theorem 6.8 and the discussion following
Lemma 6.11](https://arxiv.org/pdf/1602.01297#page=39), applied to one allowed
product of local outer classes at a time. No global parameter is constructed
here, and no oriented automorphic reciprocity is asserted.

An independent replay of the scoped patch also passed the pinned build and all 22 axiom queries.
