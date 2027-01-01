# One bit per real place: the two-block test on definite U(3)

**Scope.** Work over $F=\mathbf Q(\sqrt3)$ with $E=F(i)$ and the definite isometry group of the standard Hermitian three-space. The following is a calculation **given the classical binary endoscopic source**, not a proof that every conjugate-self-dual cuspidal GL block supplies it. It isolates exactly what remains to remove the sufficient weight-pairing condition in [the two-block draft](FIELD-CUT-ALTERNATIVES.md). It is different from [the three-line calculation](FIELD-CUT-THREE-LINES.md): a cuspidal binary GL block cannot be split into two global characters.

## 1. Source and conclusion

Choose the complex embeddings fixing $i$ and write all the target exponents in units of $z/\bar z$. Let $P$ be a cuspidal unitary conjugate-self-dual representation of $\mathrm{GL}_2(\mathbf A_E)$ with distinct integral angular labels $u_v>w_v$ at each of the two real places of $F$. Let $\chi$ be a Hecke character trivial on $\mathbf A_F^\times$, of exponents $a_v$ different from both entries. Use $P\boxplus\chi$. Assume common scalar inertia and zero monodromy at every inert finite place. Prescribe the split members and the determinant twists of spherical members as in the two-block draft, and the compact representations of the given infinitesimal characters.

First divide the entire parameter by $\chi$, twisting on the unitary group by the inverse determinant character furnished by Hilbert 90. This is global, so does not affect multiplicity. The singleton is now trivial, and the binary transfer unramified at the inert places. Alternatively keep a nontrivial singleton if all data are already unramified there. We assume:

1. The binary factor with the inverse auxiliary twist for the $2+1$ embedding is the ordinary base change of a cuspidal quasi-split binary unitary packet. Its endoscopic transfer with the singleton defines a regular-at-infinity discrete quasi-split packet in the setting of Blasius–Rogawski §§1.9–1.10, with these finite prescriptions. Here the binary factor means the current one after any common twisting. In particular the comparison is with the *specified* base-change normalization, not merely one of two lifts.
2. Use the cuspidal-source multiplicity formula in those sections. Finite signs are trivial at the prescribed places: the split packets are singletons and the inert members after untwisting are spherical. Any required auxiliary character is taken unramified at the inert places as in [the three-line draft, §3](FIELD-CUT-THREE-LINES.md).

Under these assumptions the multiplicity of this **particular definite tensor** is exactly
$$
 m=\mathbf1_{\beta_1=\beta_2},\qquad
 \beta_v=\mathbf1_{w_v<a_v<u_v}.
$$
Thus the singleton can move from top to bottom, but cannot cross just one of the other entries at exactly one real place. Weight gaps do not enter. This is an assertion about a prescribed inner form and prescribed tensor, not about the absence of a weak transfer.

**Derivation.** There is just one singleton cut. Indeed the base-change support contains only one degree-one constituent. Any other source of the same endoscopic kind would give a degree-one constituent in this same support by GL strong multiplicity one. It must be the same singleton, and the remaining cuspidal binary transfer determines the same binary packet by the rank-two packet correspondence (include this uniqueness in the source hypothesis). The three-cut alternative would require three lines. With one cut the divisor is two. In the [compact sign display, Blasius–Rogawski p. 63](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=70) the middle singleton is the source of sign $+1$, the two extremes have sign $-1$. The half-shift from the auxiliary binary character is already accounted for in that display. The inner multiplicity is therefore
$$
 \frac{1+(2\beta_1-1)(2\beta_2-1)}2 .
$$
Reversing either column or translating the entire column has no effect. In particular, relative pairing of the labelled blocks implies the positive test; the converse is false for these signs.

For comparison, [Thorne, proof of Theorem 4.5 after Proposition 4.7, p. 22](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=22) gives a half-sum with a product of archimedean signs, proving positivity in the repeated-data case. The **statement** of Theorem 4.5 alone gives no converse. No identification of separately normalized local signs between papers is being assumed in this calculation.

## 2. A finite-level experiment, varying only the singleton

Suppose the original binary source is fixed, unramified at inert places, and its target labels are $(4M,2M)$ at both real places. Take $M=12d$, $d>0$. The dihedral block in [§6 of the two-block draft](FIELD-CUT-ALTERNATIVES.md) is a candidate when its unit divisibility condition holds. That Galois induction alone is **not** the binary packet hypothesis above.

Run through the singleton exponents $(a_1,a_2)=(12s,12t)$ where
$$
 s,t\in\{0,\ldots,6d\}\setminus\{2d,4d\}.
$$
Every such pair gives exactly one everywhere-finite-unramified norm-one character by [the level-one unit calculation](FIELD-CUT-THREE-LINES.md): the class number is one and $a_1+5a_2$ is divisible by twelve. Each resulting GL character is trivial at inert places, since it kills units and a uniformizer from $F$. Hence the finite *ramification* of the system is unchanged, though split eigenvalues can vary. The labels at the two real places distinguish the global singleton. Provided the source hypotheses hold for these transfers, there are
$$
 \begin{array}{c|c}
 \text{prescribed systems} &(6d-1)^2\\
 \text{occurring} &(2d-1)^2+(4d)^2\\
 \text{rejected} &2(2d-1)(4d)
 \end{array}
$$
since either column has $2d-1$ middle and $4d$ extreme choices. The limiting proportions are $5/9$ and $4/9$ **for this box**, not a density on automorphic representations. For $d=1$ the test predicts 17 of 25, whereas relative pairing certifies only the five diagonal choices. With a fixed binary list, a common translation preserving that list must be zero. For example $(0,6M)$ is accepted, $(0,3M)$ rejected.

The off-diagonal accepted pairs cannot be invariant under the nontrivial automorphism of $E/\mathbf Q(i)$: it swaps the two embeddings and must preserve the unique rank-one summand. This excludes that base-change origin without excluding all possible functorial origins.

## 3. Gate for an arithmetic theorem

Verify the binary source hypothesis from the precise published stable/unstable dichotomy, with **the correct** auxiliary twist, for the cuspidal GL block in the example and then for arbitrary regular binary input. Check that the descended packet has the claimed split and spherical localizations and that the inner multiplicity formula applies to every singleton in the grid. Only then use the elementary count as an occurrence theorem for that GL family. The separate one-block and three-line cases have different source sets. This calculation does not address nonzero inert monodromy, a nonscalar inert parameter or a nontrivial Arthur string.
