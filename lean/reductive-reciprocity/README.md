# Lean formalization of reductive reciprocity

This directory accompanies the [conditional arithmetic reciprocity note](../../research/reductive-reciprocity/README.md). Like the individual Lean developments in [tor-lifting](https://github.com/jawest/tor-lifting/tree/main/lean), it is organized by self-contained, reproducible milestones.

**Checked milestone** — [fixed-multiplier comparison with monodromy](COMPARISON.md). In finite dimension over an algebraically closed field of characteristic zero, Lean constructs the comparison automorphism and its polynomial square root from the forms. The resulting isometry commutes with the action and monodromy. The pinned build and axiom audit passed. Arithmetic descent and global reciprocity remain outside this theorem.

| Milestone | Target |
|---|---|
| Symplectic linear algebra | Fixed-multiplier alternating forms; comparison with the spin representation, including a commuting monodromy operator. |
| Exterior-square constituent | An equivariant alternating contraction and the specified character summand. |
| Conditional descent | State the automorphic transfer, normalizations, pole criterion and descent inputs explicitly; assemble them without treating them as proved in this directory. |

Each published code milestone should give its exact Lean and dependency pins, the replay command, the declaration names and their transitive axiom audit. The external arithmetic GL(n) formalization and the classical descent inputs are separate from any declarations checked here.
