# Lean formalization of reductive reciprocity

This directory accompanies the [conditional arithmetic reciprocity note](../../research/reductive-reciprocity/README.md). Like the individual Lean developments in [tor-lifting](https://github.com/jawest/tor-lifting/tree/main/lean), it is organized by self-contained, reproducible milestones.

**Status:** this index starts the formalization. No Lean theorem for the descent or for global reciprocity is claimed here yet.

| Milestone | Target |
|---|---|
| Symplectic linear algebra | Fixed-multiplier alternating forms; comparison with the spin representation, including a commuting monodromy operator. |
| Exterior-square constituent | An equivariant alternating contraction and the specified character summand. |
| Conditional descent | State the automorphic transfer, normalizations, pole criterion and descent inputs explicitly; assemble them without treating them as proved in this directory. |

Each published code milestone should give its exact Lean and dependency pins, the replay command, the declaration names and their transitive axiom audit. The external arithmetic GL(n) formalization and the classical descent inputs are separate from any declarations checked here.
