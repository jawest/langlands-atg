# Rank-nine multiplicity: why the matching pair matters

**Reading guide to the review drafts.** Three summands can agree in pairs at every prime without any one pair agreeing everywhere. In rank nine that distinction can change the multiplicity of an actual cuspidal representation. It is also the reason a very simple-looking exercise in distinguishing traces leads to an open analytic problem.

## From a second copy to a local question

Take a locally cyclic extension $K/F$ of number fields with group $C_3^2$, a subgroup $U$ of order three, and $L=K^U$. In the [norm-coupled group and packet of §5](https://github.com/jawest/langlands-atg/blob/4c855bd27a7635156515399b830062d262ac37d0/research/reductive-reciprocity/BIQUADRATIC-NORM-PACKETS.md#5-intermediate-orbits-and-a-finite-criterion-in-rank-four), consider the intermediate orbit: three distinct degree-three blocks after base change. Each possible extra copy has to pass local tests. One failure can remove it.

At a place with decomposition group $U$, the prime splits in $L$. Transport the three local blocks to the same local field and call them $P_0,P_1,P_2$. Write $T$ for the vertical cubic twist. The prospective sector indexed by $b=1$ or $2$ passes here if and only if for **some** cyclic index $i$,

$$
P_{i+1}\simeq T^{-b}P_i
\quad\text{or}\quad
TP_i\simeq P_i\ \text{ and }\ TP_{i+1}\simeq P_{i+1}.
$$

Why only these two options? After cancelling the unchanged block, one gets a twist-invariant difference in the free group on indecomposable local parameters. If the difference is nonzero, its positive and negative parts are themselves invariant. Each needs at least three dimensions, by the orbit length or the determinant of a fixed block. That uses up the whole rank on each side. [Full cancellation argument and conventions](https://github.com/jawest/langlands-atg/blob/9c5ed85a4685f1601d8192925cc297e73f6c93c3/research/reductive-reciprocity/UNRELATED-CUBIC-BLOCKS.md#2-exactly-two-local-alternatives).

Two examples are worth reading before the general argument:

* [One prime changes the answer](RANK-NINE-SIGN-AT-THIRTEEN.md). With the same seed, two different global constructions give multiplicities two and one. In the latter the sole failed local test for the second copy is at 13. For twist-related blocks, see the [six-twist test](SIX-TWIST-TEST.md) and [shear-or-sign argument](INTERMEDIATE-ORBIT-SHEAR-OR-SIGN.md).
* [The pair can move](https://github.com/jawest/langlands-atg/blob/9c5ed85a4685f1601d8192925cc297e73f6c93c3/research/reductive-reciprocity/UNRELATED-CUBIC-BLOCKS.md). An octahedral example has multiplicity two despite no nontrivial self-twist or twists between conjugates. It is induced from a nonnormal cubic field. Excluding cyclic induction alone is weaker than excluding all cubic induction.

## When the blocks are adjoints

Now specialize to $\sigma=\lambda\otimes\mathrm{Ad}(\pi)$ with $\pi$ a unitary $\mathrm{GL}_2/L$ cusp. Use the [precise hypotheses on unrelatedness, cuspidal base changes and symmetric powers](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md#1-statements). For an almost-everywhere pass the character must align: $\lambda^\theta/\lambda=\eta^{-b}$ for the generator $\theta$ of $L/F$ and vertical character $\eta$. This already removes both nontrivial sectors for the untwisted adjoint.

After alignment, good-prime failure simply means that the three adjoint traces $X_i$ are pairwise distinct. The reason is that the adjoint polynomial is $t^3-X_i t^2+X_i t-1$. A cubic-fixed block has trace zero, so the second local alternative is covered too.

**Where separation is proved in the drafts.** With all normalized even symmetric powers cuspidal, a [pairwise equidistribution argument](ALIGNED-ADJOINT-NATURAL-DENSITY.md) gives relative natural density one for distinction in each of the two nonidentity Frobenius classes of $U$. The absolute densities among primes of $F$ are $1/9$ each. This includes the specified non-CM Hilbert modular case by Newton–Thorne. Pairwise product laws suffice: the three equality events are null. No joint independence theorem is needed. A [finite alternative](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md#1-statements) gives positive lower Dirichlet density with cuspidal even powers through degree fourteen. See the [corrections to the earlier notes](SYMMETRIC-FOURTH-PRIME-TAIL.md#corrections-before-integration).

## One particularly stubborn obstruction

What if the three normalized fourths $B_i$ coincide? At good primes the underlying ratios then agree up to inversion, except for an order-five ambiguity. Hence either all traces agree or they take just the two roots of $X^2-X-1$. In either case some pair agrees. The rest of this guide concerns **excluding this coincidence**. Even success would not rule out all other ways for the pair to move.

The unexpected step is to measure the primes where **all** traces agree. Let $D$ be that event. The [degree-six cross-pairing](SYMMETRIC-FOURTH-PRIME-TAIL.md) forces the triple moment to vanish. Subtracting the order-five cases then determines
$$
E[\mathbf 1_D(1,X,X^2,X^3,X^4)]=(2,-1,1,0,6)/5 .
$$
Here $X$ is the common value on $D$ and the means are over the whole specified class. The first coordinate is $2/5$, not 1. On this small part of the distribution the fourth moment is too large to fit inside the tempered range.

| Consequence of coincidence | Why it matters |
|---|---|
| [Fourth-moment mass above 3 is at least 2/3 out of 3](SYMMETRIC-FOURTH-PRIME-TAIL.md) | A contribution to a moment, not a fraction of primes. |
| [Mean square of the normalized fifth trace is at least 4 in the limit inferior](UNBOUNDED-FORMAL-FIBRES.md) | This uses a polynomial at primes, not a fifth lift. The finite test alone allows arbitrarily many labels. |
| [Sharp trade-off](SHARP-PRIME-DENSITY-TRADEOFF.md) | Any finite upper bound on that fifth-trace mean forces positive lower exceptional density. Without it mass can escape to infinity. |
| [Global twist route](RANK-NINE-REFEREE-ADDENDUM.md) | Under the stated packet inputs a common cube up to twist, together with a weak fifth lift, excludes coincidence. [One cyclic normalization](CYCLIC-CUBE-DESCENT.md) preserves the orbit. This is a separate route. |

## What is actually missing?

The [degree-35 descent argument](https://github.com/jawest/langlands-atg/blob/48c3992f1074e3661231a8853488d550afbdf5e5/research/reductive-reciprocity/SYM4-TAIL-AND-DESCENT.md) does not require that global twist. Descend the common fourth to the determinant-one cusp $C$ on $\mathrm{GL}_5/F$. The character $H=ye-y-e$ uses the standard and exterior-square traces $y,e$ of $C$. At split primes $1+H$ is the squared fifth trace. Inert primes can contribute negatively, but the [cube constraint](CUBIC-INERT-SPECTRUM.md) bounds how much they can cancel. The resulting unrestricted lower prime mean exceeds $0.1327$. The current three inert moments cannot improve this appreciably.

Thus a holomorphic continuation of the good degree-35 product along the real segment from $39/32$ to $1$, agreeing with the initial product from the right, would contradict coincidence. [The referee report](https://github.com/jawest/langlands-atg/blob/440b265f32d7bd408e9ffd30813f7c91e660fa4e/research/reductive-reciprocity/DEGREE35-DESCENT-REFEREE.md) separates the pole argument from the unsolved continuation problem. Two variants:

* [Smaller Euler products](CUBIC-ORBIT-EULER-TESTS.md): eight roots over $F$ or two over $L$. Either requires a pole of order at least three under meromorphy with no higher real pole. Fewer roots do not give a functorial lift.
* [Fixed-window test](DEGREE-35-WINDOW-TEST.md): allow even a pole at 1, but keep meromorphy and no real pole above 1 on that segment. Coincidence then forces positive lower relative frequency of non-tempered primes in every fixed multiplicative window in each specified class. A sparsity theorem could contradict this.

The general Maass case is open here. The finite checks in the linked notes verify algebraic identities and examples; they do not verify analytic continuation or constitute an end-to-end Lean proof.
