# Lean formalization of reductive reciprocity

This directory accompanies the [conditional arithmetic reciprocity note](../../research/reductive-reciprocity/README.md). Like the individual Lean developments in [tor-lifting](https://github.com/jawest/tor-lifting/tree/main/lean), it is organized by self-contained, reproducible milestones.

**Checked milestone** — [fixed-multiplier comparison with monodromy](COMPARISON.md). In finite dimension over an algebraically closed field of characteristic zero, Lean constructs the comparison automorphism and its polynomial square root from the forms. The resulting isometry commutes with the action and monodromy. The pinned build and axiom audit passed. Arithmetic descent and global reciprocity remain outside this theorem.

**Exterior square** — [The multiplier line](EXTERIOR.md) is a checked direct summand in nonzero finite dimension over fields of characteristic zero. The contraction and its section have the same pointwise multiplier law.

**Orthogonal regression** — [A rational four-dimensional example](ORTHOGONAL.md) distinguishes conjugacy by an isometry from conjugacy by a proper similitude when monodromy is retained.

**Odd orthogonal comparison** — [Determinant correction](ORIENTATION.md) makes a given isometric intertwiner proper without changing its action or monodromy equations. The rank-seven regression retains a nonzero operator; the rank-four control shows why this correction alone fails in even dimension.

**Exceptional torus check** — [G₂’s exterior-cube character](G2_CHARACTER.md) equals the standard character plus the symmetric-square character, for the supplied seven lattice weights. The identity is a checked multiset statement, not an automorphic result. The [reciprocal cubic converse](G2_CUBIC.md) recovers torus coordinates from the coefficient test, including repeated roots.

**F₄ weight check** — [The squared-weight obstruction](F4_MOMENT.md) rules out the two 13-dimensional block patterns in the finite weight calculation. The Weyl dimension replay is separate from the Lean proof.

**E₆ weight check** — [Zero-sum triples](E6_TRIPLES.md) separate its 27-weight minuscule character from the (A_2^3) tensor character. The finite count is checked in Lean; the group recognition uses separate mathematics.

**E₈ spectrum check** — [The order-five collision](E8_COLLISION.md) certifies the 240 roots, two distinct alcove representatives, and their equal adjoint residue multiplicities. The root-datum interpretation remains external to Lean.

**E₇ weight and root check** — [The 56 weights and 126 roots](E7_WEIGHTS.md) are checked by their finite coordinate models, including the shortest-difference characterization and reflection closure. The group-recognition and arithmetic arguments are separate.

**Split SO₆ collision** — [Finite group certificate](SO6_COLLISION.md) checks all 256 elements, the local sign counts and global twist obstruction; independent pinned build, 12 tests and 30 theorem axiom audits passed. The number-field and exact automorphic multiplicity arguments are paper proofs.

**Orthogonal blocks** — [Orientation on distinct irreducible orthogonal blocks](BLOCK_ORIENTATION.md) detects an orientation-reversing commuting isometry exactly when some block has odd dimension. Both Weil/action and block-preserving monodromy comparisons are retained. This is not an automorphic orientation theorem.

## 30 December: additional checked pieces

- [Period transport](PERIOD_TRANSPORT.md): 73 new named declarations and 74 additional audit reports, conditional on the supplied period equations, keeping monodromy and multiplier. No arithmetic instantiation is formalized.
- [Split SL prime-power](SHARP_MINIMUM.md): eight modules, 239 audited declarations, 33 tests on Lean 4.19 / Mathlib c44e0c8. Sharp finite common lifting minimum, not the global number-field realization. The note gives replay commands.
- [G₂ short-root rank certificates](../../research/reductive-reciprocity/g2-short-root/lean/README.md): independent kernel checks of three rank profiles in the supplementary directory, not global comparison.
- [Mixed unitary](ReductiveReciprocity/MixedUnitary.lean), [all-length arithmetic](unitary-all-lengths-scope.md), [three-row partitions](UnitaryThreeRow.lean) and [Weil exponents](UnitaryThreeRowWeights.lean): checked finite parameter arithmetic with packet formulas as inputs. None verifies the local representation-theoretic packet theorem or global multiplicity.
- [Nonsplit SO₄](ReductiveReciprocity/SO4Nonsplit.lean), [subgroup census](ReductiveReciprocity/SO4SubgroupCensus.lean) and [order-16 parity](SO4Order16.lean): check the finite group model and obstructions; the arithmetic proof is separate.
- [Odd GSpin](ReductiveReciprocity/OddGSpin.lean), [adjacent-pair stabilizer](GSpinAdjacent.lean), [HPS matrix calculation](HPSKummer.lean), [Soudry residue identity](SoudryResidue.lean): small checked pieces with their arithmetic and automorphic deductions outside Lean.

These milestone files were individually checked against the pinned toolchain by their authors or reviewers. No integrated end-to-end Lean build of all newly added files is claimed.

| Milestone | Target |
|---|---|
| Symplectic linear algebra | Fixed-multiplier alternating forms; comparison with the spin representation, including a commuting monodromy operator. |
| Exterior-square constituent | Checked equivariant contraction, canonical section and invariant kernel. |
| Conditional descent | State the automorphic transfer, normalizations, pole criterion and descent inputs explicitly; assemble them without treating them as proved in this directory. |

Each published code milestone should give its exact Lean and dependency pins, the replay command, the declaration names and their transitive axiom audit. The external arithmetic GL(n) formalization and the classical descent inputs are separate from any declarations checked here.
