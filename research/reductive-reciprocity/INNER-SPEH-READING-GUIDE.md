# Realizing monodromy after Jacquet–Langlands transfer: a reading guide

[Paper (PDF)](jl-monodromy/jl-monodromy.pdf) · [TeX](jl-monodromy/jl-monodromy.tex) · [Lean source](../../lean/reductive-reciprocity/ReductiveReciprocity/)

**The question.** If we already know the global constituents, can we glue them together so that the local monodromy is right everywhere? And if this is possible, can someone who sees every local representation recover the global gluing?

At 5 and 17 imagine $k$ parallel chains, each two dots long. The local target instead has two chains, each $k$ dots long. Both pictures use the same $2k$ dots with the same graded dimensions. Reading off the Frobenius eigenvalues alone cannot tell which arrows connect them. The challenge is to change the arrows with **one global representation**, not to draw a different picture separately at each prime.

## The answer for this seed, in every length

[The parity criterion (five-page PDF)](jl-parity-criterion/jl-parity-criterion.pdf) · [TeX](jl-parity-criterion/jl-parity-criterion.tex). This is the shortest route to the classification. Keep the paper's fixed modular seed, prescribed local parameters, and arithmetic inputs in §1. Compare the good Frobenius matrices integrally on a **single pair of stable lattices**, allowing the conjugator to change with the prime.

* **Odd length $k$ (dimension $2k$):** agreement on a density-one set forces a global characteristic-zero isomorphism.
* **Even length:** the only possible ambiguity comes from one scalar Kummer class repeated on $1\to2,3\to4,\ldots,k-3\to k-2$. Both parity blocks must be the same on the two sides in suitable bases, and the Kummer norms must agree up to scale. Either there is no globally distinct companion or there are uncountably many.
* **Local versus global:** agreement at good primes as above yields an integral isomorphism on each whole decomposition group, possibly on different fixed lattices. Yet in the exceptional case even finite base extension does not erase the global difference.

For the idea, read **Lemma 3** on p. 2 and **Lemma 4** on p. 3. Let the shorter arrows decay faster to see all distances through one change of basis. Then three consecutive steps suffice to force a change to repeat every other step. The final page gives the explicit norm test over the unramified quadratic field and explains how two elements compared together recover what every place misses. This is a paper proof; the Lean checks below cover individual steps.

**What would recover the missing information?** [Three marked Frobenius lifts](INNER-SPEH-MARKED-TRIPLES.md) give an affine-line test. Even three lifts at 11 can suffice: each pair admits a simultaneous integral change of basis on the same fixed lattices, but the whole triple can fail even over an algebraic closure. This requires relative markings, not just ordinary Frobenius classes.

**How often do two elements suffice?** [The half-trace test](INNER-SPEH-PAIR-PROBABILITY.md) shows why even a pair that works over the field can fail over the integers. For the slopes $j,-j$ with $j^2=-1$ and the indicated split lattice, the failure probability is $9/52$ for independent Haar elements. This is lattice dependent, not a density of unmarked prime pairs. Includes a finite check and an exact first detecting precision.

## A two-page starting point

[One kernel at every precision (PDF)](jl-integral-companions/jl-integral-companions.pdf) · [TeX](jl-integral-companions/jl-integral-companions.tex). Two group elements separately admit changes of basis, but comparing both in one basis recovers the parameter. This gives an exact count of globally distinct scalar shears with the same congruence kernels and integrally isomorphic local restrictions. With residue field of size nine the first three counts are **6, 54, 486**. The application uses the even construction and Kummer independence below, not the signed higher corrections. Local isomorphism to one another is not local splitting against a fixed reference.

[One matrix group, many local identifications](INNER-SPEH-COMMON-IMAGE.md) strengthens this over the unramified quadratic coefficient field. The images are identical as matrix subgroups at every precision. Fixing the diagonal blocks gives an exact classification. Conjugacy in the ambient matrix group is crucial: conjugacy inside the common image is a different relation.

**The general obstruction.** [Integral Frobenius rigidity of full chains (three-page PDF)](jl-full-chains/jl-full-chains.pdf) · [TeX](jl-full-chains/jl-full-chains.tex). If two realizations for the fixed seed are globally distinct yet integrally conjugate at almost all good primes, **each must have a split adjacent step**, in every length at least three. The proof uses a reflection to see a matrix entry, commutators to recover the order of the arrows, and the two long strings to exclude the scalar exception. The abstract theorem and its sharpness criterion come before the application.

**What can escape detection in dimension eight?** [When a single arrow escapes detection (three-page PDF)](jl-four-slots/jl-four-slots.pdf) · [TeX](jl-four-slots/jl-four-slots.tex). For the fixed four-slot seed and the prescribed strings there is an exact converse to the example above. Up to isomorphism only the middle Kummer arrow can vary, and only when the other odd-distance arrows vanish. After matching the two distance-two classes up to scalars, compare the Kummer norms up to one constant. The statement concerns existence of suitable fixed lattices, not an arbitrary prescribed pair. Lemma 2 uses different powers of three to compare all three distances with a single change of basis.

**A special case with a quantitative estimate.** In the [full exponential construction](INNER-SPEH-INTEGRAL-RIGIDITY.md) of §§4–7, a different argument applies. For fixed lattices, integral conjugacy of good Frobenius matrices on a density-one set forces a global characteristic-zero isomorphism. The proof varies the Kummer coefficient towards zero without changing the matrix correction. The full Jordan chain remembers its filtration along this limit; the parity shear lacks that chain. This does not rule out rational local isomorphism everywhere.

**What changes in small dimensions?** In [dimension six](INNER-SPEH-SIX-DIMENSIONAL-RIGIDITY.md), the rigidity conclusion holds for **every** realization under the main paper’s fixed-seed hypotheses. A chain test recovers a product and a commutator recovers a difference. In [dimension eight at precision one](INNER-SPEH-RESIDUAL-24.md), the specified signed example over $\mathbf F_9$ has **24** global classes with the same image, kernel and local restrictions. These are four diagonal types with six choices apiece, not 24 characteristic-zero lifts. The restriction to a fixed diagonal really matters. [Exactly six of the 24 classes lift modulo nine](INNER-SPEH-LIFT-TO-NINE.md) with the same image, kernel and local conjugacy. Once traces recover the seed matrix, one square distinguishes the three excluded types. With the diagonal fixed, those six have 54 lifts in total. Allowing the diagonal to vary gives [exactly 4,374 classes modulo nine](INNER-SPEH-FULL-MOD-NINE.md), or 729 over each surviving class. This uses the signed image and the specific lattice, not arbitrary residual data.

**The pattern at every precision.** [Last-digit freedom](INNER-SPEH-LAST-DIGIT.md) explains why so many lifts are temporary. Each liftable class has 729 children, but only nine of them lift again. Every class that lifts once admits a compatible tower to all levels. At depth $r\ge2$, exactly one class in 81 survives. This is for the same fixed signed lattice, image, kernel and local comparison throughout.

## Where to look in the main paper

The draft studies a specified modular seed over $\mathbf Q$, division algebras of degree $k\ge3$ with full index at 5 and 17 and split elsewhere, and a specified transfer to $\mathrm{GL}_2(D)$. This is not a theorem for arbitrary inner forms or arbitrary automorphic input.

* **See the local move:** §4, then the example in §8. In the sparse variant only one extra arrow has to be tuned. The last unwanted iterate has coefficient $k+(k-2)c$: there are $k$ paths of weight one and $k-2$ of weight $c$. This explains the choice $c=-k/(k-2)$.
* **See what makes it global:** §§3–5 and 9. The adjoint cohomology calculation is what allows prescribed local changes to be made together. The fixed-field construction in §9 does **not** need the later claim that all higher rational obstruction groups vanish.
* **See why uniqueness fails:** §10. A change of basis can split an extension at every place without any one global change of basis splitting it. In one direction the chain correction is a partial sum with no final condition. In the other direction the sum has to return to zero.

## One application that needs only the first two corrections

Start with [a projective line of twelve-dimensional representations](INNER-SPEH-SAME-FIELD.md). The points are locally isomorphic everywhere and remain globally distinct after every finite restriction. Yet outside two exceptional points they have exactly the same kernel. The [three-field calculation](INNER-SPEH-THREE-FIELDS.md) gives ranks 5, 7 and 8 over the field of the split sum, conditionally on the signed hypotheses. It uses only the first two relative cup tests, not the long periodic argument. The key identity is $[A,[A,[A,B]]]=4x[A,B]$ when $A^2=xI$.

For [arbitrary fixed maximal blocks](INNER-SPEH-KERNEL-FIELDS.md#7-exact-field-counts-and-fibres), count both nonsplit extension directions together. At block indices 2 and 3 there are respectively two and five kernel fields; **at every index from 4 on there are exactly seven**. The short proof in §7 only assumes a given maximal tower and the structural image inputs. Showing which towers exist is a different question. For integral intersections see [the repeated-root bound](INNER-SPEH-INTERSECTION-BOUND.md). At $t=-1$ and length four, the two exceptional fields have [an extra intersection of degree nine](INNER-SPEH-INTERSECTION-NINE.md) over the common-coordinate field. Ranks alone cannot detect that finite layer. [With five entries](INNER-SPEH-INTERSECTION-FIVE.md) the intersection is exactly the common-coordinate field again: two conjugations produce a pure last scalar coordinate. The two exceptional directions change with the length, so there is no nesting paradox. [Six entries](INNER-SPEH-INTERSECTION-SIX.md) also give equality, this time by subtraction of two signed rows. This rules out simply alternating the length-four and length-five answers. At seven entries the derivative test loses a factor of three.

## Two follow-up questions, logically separate

### How many independent globally different gluings can be invisible locally?

For fixed parity blocks, the [local splitting calculation](INNER-SPEH-LOCAL-SPLITTING.md) records extension classes by scalar lists $C_n$. This counts **dimensions of extension spaces**, not automorphic multiplicities or isomorphism classes. The [relative cup calculation](INNER-SPEH-RELATIVE-RANK.md) explains the exceptional choices: a global primitive is of no use if it cannot be made trivial at three.

The [bound of three](INNER-SPEH-THREE-BOUND.md) turns on one missing list, $(0,1,-1,0)$. Its endpoints agree, so adjusting the newest correction cannot rescue it. The corrected obstruction is at **five**, not seventeen. The [maximal tower calculation](INNER-SPEH-MAXIMAL-TOWERS.md) turns that one missing direction into the four-term recurrence
$$
 t(s_i-s_{i+3})=s_{i+1}-s_{i+2}.
$$
At $t=1/3$ these are quadratic lists. At $t=1$ the next obstruction cannot be adjusted. The [order-four argument](INNER-SPEH-ORDER-FOUR.md) gives the conditional dimension sequence $1,2,3,3,2,1,1,\ldots$ using [the third correction](INNER-SPEH-THIRD-CORRECTION.md) and [a scalar cancellation](INNER-SPEH-SCALAR-POLE.md). The [periodic tests](INNER-SPEH-PERIODIC-TESTS.md) and [integral transport argument](INNER-SPEH-PERIODIC-GAUGES.md) give a conditional exclusion for the other seven parameters too. One point requires care: the order-six defect vanishes in the residue field. Keeping the full ring modulo three retains a nonzero nilpotent and detects the failure. This gives an exact list-space classification under the signed arithmetic hypotheses, not a proof for arbitrary modular seeds.

If maximality is lost early, [the full list-space classification](INNER-SPEH-ALL-WINDOWS.md) explains why a drop from three dimensions to two usually leaves only constants one step later.

### Do the rational obstruction groups themselves vanish?

For the [signed seed](INNER-SPEH-EXPLICIT-SIGN.md), follow the [first-digit reduction](INNER-SPEH-ONE-TWIST.md), the [unit calculation](INNER-SPEH-UNIT-DEPTH.md) and the [nonunit calculation](INNER-SPEH-NONUNIT-DEPTH.md). The proposed conclusion under the stated inputs is rational vanishing in twists $m\ge3$. It is **not** integral vanishing, and absolute vanishing would not settle the relative problem above.

There are two ways to perform the final comparison. The [single weight-twenty calculation](jl-monodromy/nonunit729/REPLAY.md) needs precision 729. The [weights six and eight alternative](INNER-SPEH-TWO-WEIGHTS.md) cancels two quadratic errors instead and needs precision only 27 and 243 respectively. These are different inputs, not two precision bounds for the same test.

## What the Lean checks mean

Each row links to proof modules; some import earlier results in this table. Its matching test file is one directory up, with `Test` prefixed to the file name. The paper's modularity, class field theory, Galois cohomology, and transfer arguments are not collectively verified by these checks.

| Proof module | Scope |
|---|---|
| [JLOddString](../../lean/reductive-reciprocity/ReductiveReciprocity/JLOddString.lean) | Computes the extreme entry of the actual block operator in odd length. Nonzero defects and the vanishing power force both parities. |
| [JLLocalPropagation](../../lean/reductive-reciprocity/ReductiveReciprocity/JLLocalPropagation.lean) | Combines the operator and graph proofs. Neither activity on both parities nor exclusion of full variation is assumed; the graph laws and links from steps to local coefficients remain inputs. |
| [JLAdjacentComparison](../../lean/reductive-reciprocity/ReductiveReciprocity/JLAdjacentComparison.lean) | Shifted products and the signed commutator recover the ordered readings. This supplies the consecutive ratio law and links it to the local operator. The Galois comparison data, descent, higher labels and distance-three law are inputs. |
| [JLHalfTrace](../../lean/reductive-reciprocity/ReductiveReciprocity/JLHalfTrace.lean) | From the adjacent matrix equation, derive the scalar relation and eliminated two- and three-element determinants. The spectral, lattice and Haar arguments are on paper. |
| [JLParityPropagation](../../lean/reductive-reciprocity/ReductiveReciprocity/JLParityPropagation.lean) | Three explicit graph laws imply propagation, the support rule and conditional odd exclusion. The construction of the labels and the geometric hypotheses are separate. |
| [JLCommutingShift](../../lean/reductive-reciprocity/ReductiveReciprocity/JLCommutingShift.lean) | Power formula for commuting shifts, obstruction for a full matching with the stated nilpotency index and a truncated control. |
| [JLNilpotentReading](../../lean/reductive-reciprocity/ReductiveReciprocity/JLNilpotentReading.lean) | Determinant and trace identities for two-sided nilpotent changes of basis, four-arrow relation and middle scaling. The perturbation and compactness argument supplying these matrices is not formalized here. |
| [JLFilteredLimit](../../lean/reductive-reciprocity/ReductiveReciprocity/JLFilteredLimit.lean) | Lemma 3: derive the product identity by taking limits with bounded intertwiners and inverses. The construction of the sequences from Galois data is external. |
| [JLBlockTrace](../../lean/reductive-reciprocity/ReductiveReciprocity/JLBlockTrace.lean) and [JLSingularArrow](../../lean/reductive-reciprocity/ReductiveReciprocity/JLSingularArrow.lean) | The two last-digit tests: Cayley–Hamilton on the paired blocks, and a three-by-three minor of the singular arrow. No block shape is imposed on the conjugator. |
| [JLFilteredIntertwiner](../../lean/reductive-reciprocity/ReductiveReciprocity/JLFilteredIntertwiner.lean) | General full-chain calculation: triangularity, products over arbitrary intervals with unequal adjacent entries, and the exact intermediate sum in Lemma 3. |
| [JLJetIntertwiner](../../lean/reductive-reciprocity/ReductiveReciprocity/JLJetIntertwiner.lean) | Full-chain rigidity: lower triangularity, diagonal recursion, exact discrepancy and inverse pivot in arbitrary length. Does not assume an intertwiner preserves the filtration. |
| [JLDihedralProjection](../../lean/reductive-reciprocity/ReductiveReciprocity/JLDihedralProjection.lean) | Averaging eight matrices proves the integral projection and fibre-product identity under explicit image stability, trace and scalar-closure hypotheses. |
| [JLProjectiveKernel](../../lean/reductive-reciprocity/ReductiveReciprocity/JLProjectiveKernel.lean) | From the length-three block formula and trace-freeness, the two exceptional kernel tests and their intersection. Distinct fields and their ranks require the separate arithmetic argument. |
| [JLJordan](../../lean/reductive-reciprocity/ReductiveReciprocity/JLJordan.lean) and [JLSparse](../../lean/reductive-reciprocity/ReductiveReciprocity/JLSparse.lean) | Graded Jordan and sparse chain calculations |
| [JLShear](../../lean/reductive-reciprocity/ReductiveReciprocity/JLShear.lean) and [JLVariableShear](../../lean/reductive-reciprocity/ReductiveReciprocity/JLVariableShear.lean) | Local basis changes and the reverse sum criterion |
| [JLListRigidity](../../lean/reductive-reciprocity/ReductiveReciprocity/JLListRigidity.lean) and [JLMaximalWindows](../../lean/reductive-reciprocity/ReductiveReciprocity/JLMaximalWindows.lean) | Linear consequences of a window relation and the maximal-space classification |
| [JLResidual](../../lean/reductive-reciprocity/ReductiveReciprocity/JLResidual.lean) | Finite ring calculations for the signed seed |
| [JLUnitDepth](../../lean/reductive-reciprocity/ReductiveReciprocity/JLUnitDepth.lean) and [JLNonunitDigits](../../lean/reductive-reciprocity/ReductiveReciprocity/JLNonunitDigits.lean) | Finite contradictions given the Hecke readings and matching conditions |
| [JLMixedFive](../../lean/reductive-reciprocity/ReductiveReciprocity/JLMixedFive.lean) | Factor of two in the gauge, mixed projection at five from its local inputs, and the coboundary test |
| [JLPeriodicFive](../../lean/reductive-reciprocity/ReductiveReciprocity/JLPeriodicFive.lean) and [JLPeriodicEight](../../lean/reductive-reciprocity/ReductiveReciprocity/JLPeriodicEight.lean) | Orders 4, 5, 8 and 10: finite defects under the two first-difference equations |
| [JLPeriodicTriangular](../../lean/reductive-reciprocity/ReductiveReciprocity/JLPeriodicTriangular.lean) and [JLPeriodicRing](../../lean/reductive-reciprocity/ReductiveReciprocity/JLPeriodicRing.lean) | First-difference law and its interpretation in the 81-element ring. No normalized series solution for the enumerated roots of orders 4, 5, 8 and 10. |
| [JLPeriodicExtension](../../lean/reductive-reciprocity/ReductiveReciprocity/JLPeriodicExtension.lean) | For orders 4, 5, 8 and 10 the excluded solutions can have coefficients in **any** characteristic-three field containing the ratio. The finite model supplies witnesses, not a restriction on the candidates. |
| [JLPeriodicSix](../../lean/reductive-reciprocity/ReductiveReciprocity/JLPeriodicSix.lean) | Over dual numbers, the lower equations force a nonzero degree-six defect for base-valued coefficients. The defect disappears on reduction to the residue field. |
| [JLTwoWeightDigits](../../lean/reductive-reciprocity/ReductiveReciprocity/JLTwoWeightDigits.lean) and [JLQuadraticCancellation](../../lean/reductive-reciprocity/ReductiveReciprocity/JLQuadraticCancellation.lean) | Lower-weight digit comparison, quadratic cancellation and changes of basis under explicit inputs |
| [JLScalarPole](../../lean/reductive-reciprocity/ReductiveReciprocity/JLScalarPole.lean) | Denominator-cleared cancellation from the normalized congruence, not the Kummer argument supplying it |

For example, from `lean/reductive-reciprocity` with the pinned dependencies:

~~~sh
lake build ReductiveReciprocity.JLMaximalWindows
lake env lean TestJLMaximalWindows.lean
~~~

The key input to inspect in that example is `Maximal`: the dimension, palindrome and excluded-vector assumptions are hypotheses. The recurrence and its unique parameter are conclusions.
