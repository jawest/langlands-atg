# Two independent checks: localizing a packet and counting its columns

These tests are logically separate. The first shortens a local step in the [fixed-Deligne proposal](E8-PHASE-THROUGH-PACKET-JUMPS.md). The second gives a necessary condition for the [numerical period argument](E8-DISCRETE-PHASE.md), even without identifying a deck action on the columns. Neither is needed as evidence for the other.

## 1. Choose the square-integrable support before approximating

Let $\pi$ be the pinned tempered target on $G=E_8(k)$ at the distinguished finite place. Choose a discrete pair $(D,\delta)$ whose normalized induction contains $\pi$, absorbing the target twist into $\delta$. We want actual local constituents with this same discrete datum and twists tending to 1, not merely nearby infinitesimal characters.

Use the Harish-Chandra decomposition of the **reduced** group algebra, as in [Solleveld, Theorems 1.32 and 1.34, (1.27), citing Plymen](https://www.math.ru.nl/~solleveld/groupAlgebras.pdf#page=20). The summand for the discrete pair is an algebra of equivariant continuous compact-operator fields on the compact unitary unramified twist torus $X$, with a finite symmetry group $W$. This is a tempered block, not just supercuspidal support in the Bernstein decomposition.

* For a neighborhood $U$ of 1 in $X$, choose a continuous function on $X/W$ equal to one at the target orbit and supported in the image of $U$. Multiply a section detected by $\pi$ by this scalar and put zero in all other blocks. A detecting section exists because the representation is nonzero on its block. The scalar acts as a multiplier; an identity compact operator on an infinite-dimensional fibre is not required.
* Lift the resulting element to $C^*(G)$. Tensor it with the Coxeter supercuspidal cut and real isolating elements of [the shrinking-level construction](E8-NATIVE-FIXED-LEVEL.md#1-isolating-targets-by-shrinking-one-compact-open). The regular weak-containment argument applies to this tensor by norm completion. Since it acts nontrivially on the target, some automorphic summand detects it. The **other** finite place cuts out the cuspidal spectrum first; [XXI, Theorem 1.3](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L302-L319) then makes every survivor tempered everywhere. Hence the action at our place depends only on the reduced image. This order is essential: the lift alone need not exclude any specified nontempered representation.
* The surviving constituent has the chosen discrete support with twist orbit in the image of $U$. Pick a representative in $U$, using the unitary intertwining identifications of the induced families. Shrink $U$. We get $\chi_n\to1$ with local constituents of $I_D^G(\delta\otimes\chi_n)$. We have **not** required the constituents themselves to converge to $\pi$ or to occupy a continuous subbundle.

Under the manuscript's [tempered induction compatibility](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L49771-L49805), all constituents for each twist have the same whole parameter up to conjugation. After aligning the untwisted induction with the desired map, the changes are central twists in the dual Levi and alter only Frobenius. Their connected torus lies in the connected centralizer of the limiting map. Conjugate it into the prescribed maximal torus there, as in [§2 of the family argument](E8-PHASE-THROUGH-PACKET-JUMPS.md#2-density-with-the-deligne-map-held-fixed). This obtains density inside the Deligne family without enumerating nilpotent orbits. The classical algebra decomposition does not prove either the packet dictionary or the global comparison.

## 2. Positivity is not the only Gram test

Take $p$ reflection columns in a common pinned multiplicity space of dimension $M$, with base count $f$ and reflection count $h$. Suppose the proposed Gram identities hold:
$$
   \|w\|^2=M,\qquad w^*v_i=\|v_i\|^2=h,\qquad v_i^*v_j=f\quad(i\ne j).
$$
In the coefficient space, split off the sum-zero subspace on the last $p$ coordinates. It has eigenvalue $h-f$ with multiplicity $p-1$. On the remaining two coordinates the matrix is
$$
 \begin{pmatrix}M&\sqrt p\,h\\ \sqrt p\,h&h+(p-1)f\end{pmatrix},
 \qquad \Delta=M(h+(p-1)f)-p h^2 .
$$
For $h>f\ge0$, positivity and dimension therefore require
$$
                 \Delta\ge0,\qquad M\ge p+\mathbf 1_{\Delta>0}.
$$
For $h=f$ the difference space collapses, so the dimension bound must not be applied. In particular **if $M<p$, the proposed identities force $h=f$**. No equivariance of the columns is needed.

| $p$ | $(f,h,M)$ | $\Delta$ | Required rank | What fails |
|---|---|---:|---:|---|
| 5 | (1,2,4) | 4 | 6 | Dimension; this also fails other trace tests |
| 11 | (1,3,9) | 18 | 12 | Dimension, even with the elementary cyclic trace tests below |

For the second control let $R$ be the count at the intermediate quadratic field and put $R=9$. On the top space take six trivial and three reflection-sign representations of the dihedral group. Rotations have trace 9, reflections trace 3. On the quadratic space take five trivial and four sign lines, giving trace 1 to the base. These meet the individual cyclic generator-trace data, including parity, as well as the displayed positivity inequality. We are not asserting compatibility with additional maps between the two spaces, let alone existence of an automorphic example.

## 3. A still stronger test if columns transport

Assume in addition that a generator of the rotation subgroup transports the normalized columns to their cyclic translates, and acts on the **same space** with [Whittaker-normalized trace](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10965-L10982) $R$. For $h>f$ the $p$ columns are independent and span a permutation module: its nontrivial characters each occur once. Since the trace $R$ at a generator is an integer, the multiplicities of all nontrivial characters agree (the only rational relation among the $p$th roots of unity is their sum). Each multiplicity is $(M-R)/p$. Consequently
$$
                     h>f\quad\Longrightarrow\quad M\ge R+p .
$$
Equivalently if $M-R<p$ then $h=f$. This last test depends on the deck normalization and column transport, not just the abstract Gram data. For instance $(p,f,h,M,R)=(7,1,3,7,7)$ has $\Delta=0$ and rank 7, with the indicated cyclic traces possible separately. It cannot have the asserted transport: a unitary rotation of trace 7 in dimension 7 acts trivially. Distinguish these three tests in any numerical audit: positivity, rank, then equivariance.