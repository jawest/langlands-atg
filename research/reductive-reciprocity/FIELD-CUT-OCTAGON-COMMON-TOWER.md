# All sixteen patterns inside one solvable extension

Keep the [same eight maps](FIELD-CUT-OCTAGON-BASE-CHANGE.md) over $K=\mathbf Q(\alpha)$, $\alpha^4-\alpha+1=0$, with the $\sqrt\alpha$ twist and odd coefficient prime. Here $\alpha^4-\alpha+1=0$ and $L=K(\zeta_{32})$. Vary only the intermediate field. We use the dyadic conjugacy rule of that note, also checked by an [independent adjoint calculation](https://github.com/jawest/langlands-atg/blob/3b24677a07b82de09142203843926370e8ca3ce1/research/reductive-reciprocity/E8-OCTAGON-BASE-CHANGE-REFEREE.md). No automorphy input is needed.

**Theorem.** There is one solvable Galois extension $N/K$ of degree **384** containing a cyclic cubic $E/K$ such that, as $F$ ranges over its intermediate fields quadratic over $E$, every subset of the four Frobenius pairs occurs as the set distinguished by whole local restrictions. The degree 384 is minimal **with this common cyclic cubic and quadratic-over-cubic requirement**. We can keep $N$ disjoint from any given finite Galois extension $A/K$ containing $L=K(\zeta_{32})$.

Even if we require **exactly three places above 2, each of relative local degree two**, this works with sharp degree **768** instead. In this version all fifteen nonempty patterns can be obtained with the same full Weyl image at each of the three places. The weak approximation and Hasse obstruction groups of the associated torus then agree across all fifteen examples.

In particular the two degrees are optima for packing fields in a common extension, not for one field in isolation. For the latter see [the separate normal-closure result](FIELD-CUT-OCTAGON-NORMAL-CLOSURE.md).

## The local alphabet

At the unique dyadic completion $k=K_2$ use additive notation for square classes. Put
$$
 U=\langle[-1],[2]\rangle,\qquad a=[\alpha],\qquad B=U\oplus\langle a\rangle.
$$
The four labels are the affine plane $a+U$, identified with the pairs by the graph rule. For a local quadratic algebra defined by a square class $x$:

| $x$ | Contribution |
|---|---|
| $0$ (split algebra) | all four |
| $U\setminus\{0\}$ | none |
| $a+U$ | precisely the label $x$ |
| outside $B$ | all four |

Indeed $B$ is the full quadratic character space of $k(\zeta_{32},\sqrt\alpha)/k$. Outside it the quadratic field is disjoint from this local extension. The contributions combine by union. In particular counting three distinct labels forces three separate quadratic branches. Even without stipulating that 2 split in $E$, a sextic field realizing three labels forces this: its three local degrees are all two, and the cyclic cubic cannot be inert or ramified at 2.

## Realization

Choose $E/K$ cyclic cubic with 2 split and $E\cap A=K$ as in the [two-step construction](FIELD-CUT-OCTAGON-NORMAL-CLOSURE.md#construction-by-two-small-steps). Label the three dyadic places cyclically. First realize the following seven-dimensional space of triples:
$$
        W=U^3+\langle(a,a,a)\rangle\subset (k^\times/k^{\times2})^3.
$$

By weak approximation choose two elements of $E^\times$ with triples $([-1],0,0)$ and $([2],0,0)$, respectively, and take all three conjugates of each. Choose a seventh element in $K^\times$ with dyadic class $a$. To ensure independence even over $AE$, use three distinct fresh odd primes of $K$ split completely in $AE$, one per initial element. At its own prime each of the two elements of $E$ has valuation one at a single place and zero at its conjugates. The element of $K$ has valuation one at its own prime. Require valuation zero at all other marker primes in each case. The seven resulting parity vectors are independent.

Adjoin all seven square roots to $E$. Conjugation preserves their span, so the field $N$ is Galois over $K$ with elementary abelian kernel of order $128$ over $E$. Hence it is solvable, has degree $384$, and is disjoint from $A$ by the same independence over $AE$. Localization identifies the global span with $W$.

Each nonzero triple defines one quadratic subfield over $E$. The 64 triples in $(a+U)^3$ give every nonempty subset of size at most three, by repetition. In $U^3$ a triple with no zero gives none, while a nonzero triple with some zero gives all. Counting the **embedded** fields, not isomorphism classes:

| Distinguished pairs | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| Fields | 27 | 4 | 36 | 24 | 36 |

For the second assertion, add an eighth element from $K^\times$ with local class $h$ outside $B$ and its own fresh marker. Such $h$ exists; for instance the unramified quadratic character works because the cyclotomic extension is totally ramified and the scalar is independent on inertia by the [local square test](FIELD-CUT-STRICT-EIGHT-REFEREE.md#5-which-scalar-changes-are-possible). Use $(h,h,h)$ for all four instead of split branches. This doubles the degree and gives the required uniform local degrees.

## Why seven generators are forced

Now let $N/K$ be any Galois extension satisfying the first requirement. Consider the square classes of $E$ with square roots in $N$. Localize at the three dyadic places to obtain a rotation-stable binary space $V$. Necessarily $[N:E]\ge 2^{\dim V}$ by Kummer theory.

In $V$ take the subspace $V_0$ generated by triples realizing two or three labels and their rotations. These triples all lie in $B^3$, since one entry outside $B$ or one zero would give four labels. Write $R$ for rotation. The projector $1+R+R^2$ takes a triple to the diagonal of its sum.

* For three labels the three entries must be distinct points of $a+U$. Their sum is the missing point. All four omissions occur, so the diagonal part contains all of $B$, of dimension three.
* The kernel of the projector on $V_0$ has even binary dimension: $R$ satisfies the irreducible polynomial $X^2+X+1$ there. A triple of distinct labels gives a nonzero vector in this kernel after subtracting its diagonal sum. Its three entries are precisely the three nonzero elements of $U$.
* If the kernel had dimension two, every nonzero vector in it would be a rotation of that vector. Every triple in $V_0$ would therefore be constant, or a translate of three distinct points of $U$ by one common element of $B$. Neither can give exactly two labels: the translate lies wholly in $U$ or wholly in $a+U$. This contradicts the required two-label case.

Thus $\dim V_0\ge 3+4=7$. With exactly three quadratic field completions, the all-four pattern cannot use a split algebra or four separate graphs. It needs an entry outside $B$, giving one more independent vector in $V$. This proves both lower bounds without assuming $N/E$ itself abelian.

## What the torus forgets

For the fifteen nonempty patterns in the second construction, the decomposition images in $\Omega=\mathrm{Gal}(LF/F)$ are all full at the three dyadic places and cyclic elsewhere. For the torus $S/F$ with character lattice the octagon lattice $\Lambda$, the kernel of cyclic restriction in $H^2(\Omega,\Lambda)$ has order two: this is the invisible cocycle in the [audit](FIELD-CUT-STRICT-EIGHT-REFEREE.md), using the exponential sequence and the self-dual lattice.

Every everywhere locally trivial class in $H^2(F,\Lambda)$ inflates from $\Omega$ by [Bayer-Fluckiger–Parimala, Lemma 2.2](https://arxiv.org/pdf/2004.08850#page=6). At any full dyadic place inflation is injective, since continuous homomorphisms from the absolute group of the local splitting field to a lattice vanish. Thus the everywhere locally trivial group is zero. By global duality for tori and [the Voskresenskiĭ sequence, Proposition 2.4](https://arxiv.org/pdf/2004.08850#page=7), the Hasse obstruction for torsors is zero and the weak approximation defect is $C_2$ throughout.

The same invisible difference is nonzero in toral cohomology at **each** of the three places. What changes is whether a conjugator outside the torus identifies the two maps. The comparison concerns these obstruction groups and projection images, not an identification of the local fields or all their Galois data.
