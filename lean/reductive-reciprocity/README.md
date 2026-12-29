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

**Orthogonal blocks** — [Orientation on distinct irreducible orthogonal blocks](BLOCK_ORIENTATION.md) detects an orientation-reversing commuting isometry exactly when some block has odd dimension. Both Weil/action and block-preserving monodromy comparisons are retained. This is not an automorphic orientation theorem.

**Split SO₆ collision group** — [The order-256 group certificate](SO6_COLLISION.md) verifies the local $\pm$ characteristic-polynomial comparison on all 256 elements of $(\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$, the `26 / 26 / 204` sign-class split, and the global twist obstruction from the three test elements summing to $(2,2,2)$ in exact $\mathbb{Z}[i]$ arithmetic. The number-field and automorphic arguments are external to Lean.

| Milestone | Target |
|---|---|
| Symplectic linear algebra | Fixed-multiplier alternating forms; comparison with the spin representation, including a commuting monodromy operator. |
| Exterior-square constituent | Checked equivariant contraction, canonical section and invariant kernel. |
| Conditional descent | State the automorphic transfer, normalizations, pole criterion and descent inputs explicitly; assemble them without treating them as proved in this directory. |

Each published code milestone should give its exact Lean and dependency pins, the replay command, the declaration names and their transitive axiom audit. The external arithmetic GL(n) formalization and the classical descent inputs are separate from any declarations checked here.
