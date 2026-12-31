# A mixed-signature test for split E₈: what survives a quadratic tower?

**Conditional research note.** Assume the results cited below from [OpenAI, The arithmetic tensor curve, XXVI.A](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.pdf). No independent verification of that manuscript is claimed. The finite-group deduction below is separate from its inputs. We use the paper’s pinned Whittaker member and its **discrete** multiplicity, not an unspecified representation with the same good Satake classes.

## A restriction that leaves some room

Start over a totally real field $F$ with a Zariski-dense geometric Galois representation into split dual $E_8$, with regular Hodge–Tate cocharacters at every embedding, in the conventions of [§33, Full companions](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38812-L38846). Fix a comparison and the corresponding full bounded ordinary position $b$ with regular root-integral exponents. Write $m_L$ for the pinned multiplicity of its restriction to $L$.

Let $K/F$ be **any totally real finite extension**, including nonnormal ones. Let $E/K$ have normal closure a finite $p$-group for a prime $p$. Then, under the manuscript inputs,
$$
 m_E=1+p a,\qquad a\in\mathbf Z_{\ge0}.
$$
In particular the pinned member occurs. For odd $p$ the new statement is redundant: complex conjugations have trivial image in the odd-order group, so $E$ is totally real and $m_E=1$ by the cited proposition. The interesting case is $p=2$, including mixed signature. No assertion is made for an arbitrary parameter first defined over $E$.

## Proof and the exact remaining obstruction

1. By [Proposition 33.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38909-L38928), $m_K=1$. This step uses total reality of $K$, not solvability of its normal closure. The companion comparison respects finite extension. Fullness persists: the closure of a finite-index subgroup in a connected algebraic group with dense original image has finite index and hence is the whole group. Thus the uniqueness and trivial centralizer in Lemma 33.2 hold at every subsequent step.
2. Refine $K\subset E$ to a tower of cyclic extensions of degree $p$. Indeed any proper subgroup of a finite $p$-group is properly contained in its normalizer. Enlarge it there by a subgroup of order $p$ in the quotient and iterate, then reverse the chain.
3. For one such step $P'/P$, use [Cyclic return with trivial centralizer](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10941-L10982). With the pinned normalization the deck generator on the upper multiplicity space has trace $m_P$. For a genuine order-dividing-$p$ action let the multiplicities of $1,\zeta_p,\ldots,\zeta_p^{p-1}$ be $a_j$. The integer trace implies that $\sum_j a_j X^j-m_P$ is an integer multiple of $1+X+\cdots+X^{p-1}$. Hence the upper module is the sum of $m_P$ trivial lines and $a_1$ regular modules, and $m_{P'}=m_P+p a_1$. Summing proves the assertion.

For a quadratic step from a multiplicity-one base, the first possible extra term is $1\oplus\mathbf C[C_2]$, of dimension three and trace one. In particular **the deck trace alone cannot prove multiplicity one**. One needs to rule out the negative eigenspace. An upper bound of two, or proving that every vector is invariant, would suffice. A nonzero invariant vector is not enough. In auditing the input, check that the pinned normalization gives an honest cyclic action, not a generator specified only up to scalar.

## A reproducible field

Let $f(X)=X^5-X^4-5X^3+2X^2+3X-1$ and $K=\mathbf Q(\alpha)$ for a root.

* At $-2,-1,0,1/2,1,3$ the values are $-7,1,-1,11/32,-1,53$. There are five real roots, two negative and three positive.
* Modulo two the reduction has no linear factor and has nonzero remainder modulo $X^2+X+1$, so is irreducible. Thus 2 is inert and the Galois group contains a 5-cycle.
* Modulo three the factorization is $(X^2+2X+2)(X^3+2X+1)$, both irreducible. The cube of the corresponding Frobenius is a transposition. Conjugating by the 5-cycle gives the transpositions of a connected graph on five vertices, so the group is $S_5$.
* Therefore $K/\mathbf Q$ is primitive nonnormal. The field $E=K(\sqrt\alpha)$ is quadratic over $K$ (negative real images forbid a square), of signature $(6,2)$, neither totally real nor CM. Its normal closure has an $S_5$ quotient.

From a full regular parameter over $\mathbf Q$ as above this gives the sequence $1,1,1+2a$ over $\mathbf Q,K,E$. This tests a restricted instance of [the E₈ field-change question in XXIV](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIV/paper.tex#L219-L244), not the entire test. In particular the degree-ten extension itself has an intermediate field. The next mathematical question is whether the additional regular modules can occur for this prescribed mixed-signature extension.