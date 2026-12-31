# Three conjugate blocks: a shear or a sign

**Research draft for independent review.** On the strongly irreducible Galois locus the [seven representation comparisons](SEVEN-TESTS-INTERMEDIATE-ORBIT.md) admit a smaller structural answer. First ask whether a conjugate of **one** block is a finite character twist. If not, only the starting sector can occur. If so, there are just two ways for a nonzero sector to pass at almost all places. One makes both extra sectors pass together. The other picks out exactly one.

## 1. Setup and statement

Use the [intermediate orbit of §5](https://github.com/jawest/langlands-atg/blob/4c855bd27a7635156515399b830062d262ac37d0/research/reductive-reciprocity/BIQUADRATIC-NORM-PACKETS.md): $K/F$ locally cyclic with group $C_3^2$, intermediate cubic $L$, $\eta$ of order three cutting out $K/L$. Take the three conjugate avatars $R_i=R^{\theta^i}$ over $L$ of one unitary cuspidal block, with the same comparison convention as in the seven-test note. Here $\theta$ acts by a lift of a generator of $\mathrm{Gal}(L/F)$; $\theta^3$ acts by an inner automorphism and $\eta^\theta=\eta$. Index the blocks in the order in test (7). Assume:

* $R$ remains absolutely irreducible over every finite extension of $L$;
* the three restrictions to $G_K$ are pairwise inequivalent.

The block dimension is three in rank nine. The proof works unchanged for intermediate orbits of block dimension $3r$ in rank $9r$. Use **additive notation for characters**, writing $R\otimes u$ for the twist. A sector $b\in\mathbf F_3$ compares
$$
                V=\bigoplus_i R_i,\qquad
                V_b=\bigoplus_i R_i\otimes(-ib\eta).
$$
A pass means that at almost every good Frobenius their multisets differ by a common power of the local $\eta$, with the exponent allowed to depend on the place. As in the seven-test note, this is precisely the almost-everywhere part of (7).

**Proposed classification.** If $R^\theta$ is not $R\otimes u$ for a finite character $u$, only $b=0$ passes. Otherwise $u$ is unique. For $b\ne0$ the following alternatives are necessary and sufficient:

| Relation | Sectors passing almost everywhere |
|---|---|
| **Shear:** $u^\theta-u=c\eta$ with $c=1$ or $2$ | All three |
| **Sign:** $2u=b\eta$ | Just $0,b$ |
| Neither | Only $0$ |

The sign row is not the shear row: $u$ there has nonzero quadratic part. These are criteria on an existing block, **not** assertions that each pattern is realized by a strongly irreducible automorphic example. The last section explains the remaining local tests.

## 2. A nonzero sector forces a finite twist

By Chebotarev the equality up to a power of $\eta$ extends from good Frobenius elements to characteristic polynomials at every element of $G_L$. Indeed this is a conjugation-invariant finite union of closed conditions, made over the original coefficient field. Take the algebraic envelope of the joint image of the three representations and $\eta$ over the algebraic closure of the coefficient field. The same polynomial conditions hold on the envelope.

On one connected component with $\eta$ a primitive cube root $\zeta$, one and the same exponent $j$ works identically: the component is an irreducible variety. Taking traces there gives
$$
        \sum_i(\zeta^{-ib}-\zeta^j)\,\mathrm{tr}\,R_i(gh)=0
$$
for a fixed representative $g$ and $h$ varying over the identity component. Exactly one coefficient is zero, so two nonzero matrix coefficients are proportional. The restrictions to the identity component are irreducible by hypothesis, since its preimage has finite index. For inequivalent irreducibles the matrix coefficients are linearly independent across the two coefficient spaces: the group algebra maps onto the product of the two endomorphism algebras by density and the Chinese remainder theorem. The individual trace functions are nonzero since $R_i(g)$ is invertible and the trace pairing is nondegenerate. Thus two restrictions are equivalent.

Take a common finite-index normal subgroup of $G_F$ inside that preimage, by taking the core. Conjugating the equivalence and using transitivity on the three unordered pairs gives $R^\theta\simeq R$ on that subgroup. The line of intertwiners carries a character of the finite quotient of $G_L$, giving $R^\theta\simeq R\otimes u$. There are no nontrivial finite self-twists: on the kernel of such a twist an intertwiner is scalar by strong irreducibility. In particular
$$
          u+u^\theta+u^{\theta^2}=0,\qquad u|_{G_K}\ne0.
$$
For related background on detecting finite twists by connected monodromy see [Rajan, *Recovering l-adic representations*](https://arxiv.org/abs/math/0207308). Here only one component and the matrix-coefficient argument above are needed.

## 3. The two alternatives from the endomorphism representation

Write $u_i=u^{\theta^i}$ and $(\lambda_0,\lambda_1,\lambda_2)=(0,u_0,u_0+u_1)$. The three blocks are $R\otimes\lambda_i$. The cyclic successive differences of these labels are $u_0,u_1,u_2$.

A pass implies that $\mathrm{End}(V_b)$ and $\mathrm{End}(V)$ have the same character since the common scalar cancels. These representations are semisimple: the faithful joint envelope of a direct sum of irreducibles has trivial unipotent radical in characteristic zero, and the twists here are finite. Thus they are isomorphic by Brauer–Nesbitt. In each ordered $\mathrm{Hom}$ block the only finite character summand is the label difference, once, by Schur and the absence of finite self-twists. The three diagonal copies of the trivial character cancel. The rest of the finite character list gives the multiset identity
$$
       \{\,\pm(u_i-b\eta):i=0,1,2\,\}
             =\{\,\pm u_i:i=0,1,2\,\}.
$$
The wrap-around difference uses $3\eta=0$. In particular $u-b\eta=\pm u_j$ for some $j$.

* For the plus sign, $j=0$ is impossible. Either other $j$ gives a nonzero shear by conjugating.
* For the minus sign with $j\ne0$, the remaining $u_k$ would equal $-b\eta$, contradicting nontrivial restriction to $G_K$. Thus $j=0$, which gives the sign relation.

These necessary conditions turn out to suffice; equality of endomorphism characters alone is not being treated as a general conjugacy criterion.

## 4. Explicit sufficiency

**Shear.** We have $u_i=u+ic\eta$, hence $3u=0$ by the sum relation. For $t=-b/c$ in $\mathbf F_3$,
$$
                 \lambda_i-ib\eta=\lambda_{i+t}-\lambda_t .
$$
So the new triple is a cyclic permutation followed by a common twist by $-\lambda_t$. At any good place where $\eta$ is nontrivial this twist has value in the group generated by the local value of $\eta$; elsewhere the original two triples already agree. Both nonzero sectors pass.

**Sign.** Write $u=d\eta+\epsilon$ with $2d=b$ in $\mathbf F_3$ and $2\epsilon=0$. The quadratic part is nonzero by restriction to $G_K$. The labels have the form $\lambda_i=id\eta+\epsilon_i$ with $2\epsilon_i=0$. At an element with $\eta$-value $\zeta$, the scalar labels before and after the sector change are
$$
                 s_i\zeta^{id}\qquad\text{and}\qquad s_i\zeta^{-id},
                 \qquad s_i=\epsilon_i(g)\in\{1,-1\}.
$$
Every colouring of three points by two signs has a reflection symmetry: fix the singleton colour if there is one. Thus $s_i=s_{a-i}$ for some $a$. Reindexing the first list by that reflection gives the second up to the factor $\zeta^{ad}$. This proves the pass. The other nonzero sector cannot pass: a shear would imply $3u=0$, and $2u$ determines $b$ uniquely.

## 5. From good places to actual copies

Assume the global twists are transported to the automorphic blocks by class field theory, GL strong multiplicity one and local twist compatibility. In the shear case the same reindexing works with full local parameters. At a place of type $U=\mathrm{Gal}(K/L)$, using one completion above it, let $P$ be the untwisted sum and let $X(P)$ be its group of local character self-twists. Either nonzero $b$ passes exactly when
$$
                       u_w\in X(P)+\langle\eta_w\rangle.
$$
Indeed $\lambda_t=tu+\binom{t}{2}c\eta$, and $t$ is invertible modulo three. One local failure therefore excludes **both** nonzero sectors. In the sign case the reflection can depend on the Frobenius element and need not work for the whole local parameter: retain (7) for its one candidate at exceptional places. Under the companion occurrence calculation, multiplicity two in this strongly irreducible intermediate locus requires the sign pattern, not a shear.

## 6. Finite controls

For a pencil-and-paper check of the scalar part, encode sixth roots as exponents modulo six. For successive differences $x,y$ use labels $(0,x,x+y)$ and compare the shifted list $(0,x-bz,x+y-2bz)$ with the original translated by $jz$ for $j=0,1,2$. Here $z\in\{0,2,4\}$ is the exponent of $\eta$. Exhausting these small sets gives:

* $x$ even, $y=x+az$, $a=1,2$: both nonzero sectors pass for every input.
* $x=az+s$, $y=az+t$, $s,t\in\{0,3\}$: precisely the nonzero sector $2a\bmod3$ passes for every input.
* Independent even $x,y$: neither nonzero sector passes for every input.

All comparisons are of multisets, with repetitions. The sign reflection is specific to three points; these checks do not assert that a higher-prime version has the same dichotomy.