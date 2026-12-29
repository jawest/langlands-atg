# A rank-seven test for the 56

Lean 4.19.0 and Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b`.
In `lean/reductive-reciprocity` with the pinned dependencies installed, run

```sh
lake build ReductiveReciprocity.E7Roots
lake env lean TestE7Weights.lean
lake env lean TestE7RootsAudit.lean
python3 -I -B e7_weights.py
```

No aggregate import is needed. The finite Lean certificates use kernel
reduction. The Python program needs Python 3.10+ and no external packages.

## Scope and sources

Assume a semisimple Lie algebra of rank seven in characteristic zero over
an algebraically closed field and an irreducible 56-dimensional module
nontrivial on every simple factor. Compare weights with multiplicity in
the rational weight space, allowing additive coordinate changes. Under
the standard classification and highest-weight theory, the finite tests
below leave only the E₇ minuscule representation. The classification,
Weyl dimension formula and representation-to-weight identifications are
mathematical inputs. Lean proves the indicated list comparisons. Python
performs the separate dimension search and verifies the coordinate models.
There is no inference here about components, isogeny class, descent or
recognition without irreducibility.

* R. M. Green, [Representations of Lie algebras arising from polytopes](https://arxiv.org/pdf/0704.2254),
  Definition 4.1, Lemma 4.2 and Proposition 4.3(ii), gives the 56 vectors
  ±(4(eᵢ+eⱼ)−1) for unordered pairs of distinct indices in eight slots.
  Here 1 denotes the all-ones vector. We use indices 0 through 7 throughout.
  Sections 5 and 6 give the spin and signed-axis models.
* P. Etingof, [Lie Groups and Lie Algebras I](https://math.mit.edu/~etingof/lnlg.pdf),
  §28.1, gives the Weyl dimension formula. For type A the centered defining
  weights are n eᵢ−1 for SL(n). Take sums on distinct indices for exterior
  powers and weakly increasing indices for symmetric powers. Negation
  gives the dual. B₃ has three signed axes and the zero weight.

## Lean certificates

`slots`, `e7_simple`, `centered` and `basis_differences` give 56 distinct
weights in the sum-zero hyperplane with differences containing 4(eᵢ−e₇)
for 0 ≤ i < 7. These seven independent vectors span that hyperplane over
the rationals. `radii` gives squared norm 24. Each point u uniquely
maximizes the functional v ↦ u·v since 2u·v = 48 − ‖u−v‖². Thus all are
vertices. Lean uses the weaker additive consequence `sphere` that x+y=2z
on this sphere forces x=y. The norm is used only in the original model.

`opposite` supplies all antipodes. The A₇ exterior cube has three entries
5 and five entries −3, so its negative is missing (`missing`).
`exclude_cubes` treats it and its dual. `exclude_midpoint` and
`exclude_tensor` propagate a nonconstant progression through arbitrary
nonempty tensor factors. The specializations are `exclude_vector7`,
`exclude_sym2` (first two doubled weights distinct) and `exclude_sym7`.
Each conclusion excludes list permutation after injective additive
transport into a common group. A rational isomorphism of weight spans
can always be tested this way by placing unused ambient complements in
separate direct summands and restricting to the integer coordinates.

## Exact computation

The program generates the coroots by simple reflections for A₁–A₇,
B₃–B₇, C₂–C₇, D₄–D₇, E₆, E₇, F₄ and G₂, using low-rank isomorphisms.
For labels m and positive coroot coefficients c the dimension is the
product of (Σ cᵢ + c·m)/(Σ cᵢ). Increasing any label increases the
simple-coroot factor and decreases none. Recursion in nondecreasing
index order stops above 56. Only nontrivial dimensions dividing 56 can
occur. Unordered products with repetition must have rank sum seven
and dimension product 56. The E diagram is a chain of length n−1 with
node n attached to node 3. Thus E7.0000010 names the long-arm endpoint.

| Models including dual choices | Cases | Antipodal | Unordered endpoint pairs with midpoint in list |
|---|---:|---|---:|
| E₇ | 1 | yes | 0 |
| A₇ exterior cube or dual | 2 | no | 0 |
| A₁ defining × A₆ symmetric square or dual | 2 | no | 42 |
| A₁ seventh symmetric power × A₆ defining or dual | 2 | no | 84 |
| A₁ defining × A₃ defining or dual × B₃ vector | 2 | no | 24 |
| B₃ vector × C₄ defining or one of three D₄ eights | 4 | yes | 24 |

Every row is checked for 56 distinct weights, rank seven and zero
barycenter. Independently, among 240 doubled E₈ roots, 126 have coordinate
sum zero. Reflections in them generate exactly Green's list. Around every
weight the scalar products 24, 8, −8, −24 occur 1, 27, 27, 1 times.
A reversed shear changes lengths and preserves the two additive tests.
The A₇ restriction Λ² ⊕ (Λ²)∨ reproduces the same list up to scale,
so the reducible case genuinely cannot be discarded by these tests.

## Recovering the roots

[The companion module](ReductiveReciprocity/E7Roots.lean) checks that the 126 shortest nonzero differences are exactly the roots, of squared norm 32 in the integer scaling. It checks closure of the 56 weights under their reflections, involutivity, coroot pairings in `{-1,0,1}`, and a weight of pairing one with its translated weight for every root. These are finite weight-set statements, not a group-recognition theorem or an automorphic descent.

The pinned focused build, both Lean audits (28 declarations), and the Python replay passed in an independent checkout. The audits use only standard Lean axioms: `propext`, `Classical.choice`, and `Quot.sound`.
