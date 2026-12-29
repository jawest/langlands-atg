# Split G₂ torus character check

[The standalone Lean module](ReductiveReciprocity/G2Character.lean) takes
the seven standard weights in the free lattice ℤ² with basis a and b.
They are 0, ±a, ±b and ±(a+b). Its namespace is
`ReductiveReciprocity.G2Character`.

`mem_pairs` and `mem_triples` characterize the slot lists by i ≤ j and
i < j < k, respectively. The three `_nodup` lemmas check that the
enumerations have no repeated slot tuples. Slots are indexed by Fin 7.
Summing weights can create repetitions, which are retained in the multisets.

`dimensions` checks 7, 28 and 35. `character_identity` proves

    exteriorCube = standard + symmetricSquare

by a kernel-checked decision of list permutation. `multiplicity` gives the
count for every weight. `specialize` transports the identity under any map,
including noninjective specializations of the lattice.

This proves the formal character calculation for the supplied torus weights.
Identifying the weights of an abstract G₂ action, constructing an intertwiner
of representations, and automorphic transfer or descent are outside its scope.

## Replay

With the existing Lean v4.19.0 toolchain and Mathlib
c44e0c8ee63ca166450922a373c7409c5d26b00b, run from this directory.

```sh
lake build ReductiveReciprocity.G2Character
lake env lean TestG2Character.lean
```

The [tests](TestG2Character.lean) check the zero weight with multiplicities
1, 4 and 5, the weights a and 2a, the seven diagonal pairs, and the zero
multiplicity 7 after restricting to a = b. They print the transitive axioms
of all nine theorems. No existing project files need to change.
