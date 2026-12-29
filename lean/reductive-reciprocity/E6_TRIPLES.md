# Two rank-six formal characters

Base `c13e99c40c877aff154e48c9f2f01d68cb48c740` of jawest/langlands-atg.
Lean 4.19.0, Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b`.
From `lean/reductive-reciprocity` with the pinned dependencies installed, run

```sh
lake build ReductiveReciprocity.E6Triples
lake env lean TestE6Triples.lean
python3 -I -B e6_triples.py
```

The module is independent of the aggregate import. The test prints the axioms
of all twelve named results. The finite proofs use kernel reduction via
`decide`. Python is an independent check and supplies no input to Lean.

## Coordinates and provenance

Use the E₆ diagram 1–3–4–5–6 with 2 adjacent to 4, as in the
[Sage thematic tutorials, p. 187](https://doc.sagemath.org/pdf/en/thematic_tutorials/thematic_tutorials.pdf#page=187).
For the minuscule 27 and its dual see
[§4.1.4, p. 23](https://singer.math.ncsu.edu/papers/CMS1.pdf#page=23).
We choose ω₁. Coordinates are pairings with the ordered simple coroots.
Reflection at i subtracts the i-th coordinate times row i of the Cartan
matrix. The code numbers nodes from zero. For each A₂ factor, the defining
weights in Dynkin labels are (1,0), (−1,1), (0,−1), obtained successively
by the first and second reflections. The external tensor product concatenates
three independent choices.

## What the checks establish

* `generated` certifies reflection words for every listed entry. `closed`
  checks all six generators. `orbit` proves membership equivalent to
  reachability by an arbitrary finite word. `e6_slots` and `tensor_slots`
  prove length 27 and no duplicates in both lists.
* `triples` takes a first slot, a second in its tail, then counts occurrences
  of the required negative sum strictly later. This counts each unordered
  triple of distinct slots once, preserving multiplicities even when values
  coincide. Tests include four zero slots (4), two zero slots (0), repeated
  nonzero values (2) and reversed lists.
* `e6_count` gives 45 and `tensor_count` gives 36. `triples_perm` and
  `triples_map` prove invariance under arbitrary reordering and injective
  additive transport. Hence `distinct` excludes equality up to permutation
  even after separate injective maps to a common decidable additive
  commutative group. This includes changes of lattice basis and dualization.
* Python generates all 72 roots from the simple rows, independently closes
  the ω₁ orbit, compares it to the Lean literal, computes both ranks over
  the rationals and enumerates all 2925 index triples per list. Each slot
  occurs five times for E₆ or four for A₂³. Allowing repeated indices adds
  no solutions for these two lists. Rank, root count and incidence are
  computational controls only.

The representation-theoretic inputs are the minuscule orbit description,
multiplicity one and the external tensor product weight rule. The Lean
theorems concern explicit lists. Zero sums count the zero weight of the
third exterior power for the torus. They do not compute invariants of the
full group, recognize an arbitrary group or establish automorphic descent.
