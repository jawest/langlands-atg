# Keep the prime powers: a six-twist test without a Satake bound

**Research draft for independent review.** This strengthens [the analytic note, Theorem B](https://github.com/jawest/langlands-atg/blob/a3cfb42097cc48843fa2e027780983906cdd410a/research/reductive-reciprocity/RANK-NINE-ANALYTIC-CRITERIA.md#5-beyond-monomiality-twist-related-conjugates). In the intermediate cubic orbit, assume the conjugates of the block are Hecke twists of it. Then the [shear-or-sign criterion](INTERMEDIATE-ORBIT-SHEAR-OR-SIGN.md) works purely automorphically. There is **no** bound towards Ramanujan, algebraicity, order restriction on the twist or trivial-self-twist assumption. The argument works for blocks of any rank in this cubic orbit.

**Idea.** The whole Satake multiset agrees up to translation, not just its trace. So the comparison holds at every power of Frobenius. Instead of discarding prime powers in a Rankin–Selberg estimate, retain them. The absolute square of the sum of the three *scalar labels* supplies six cross terms. Multiply by one copy of the original block, not by its endomorphism representation. The resulting two lists are made of known cuspidal twists, and [Jacquet–Shalika II, Theorem (4.4), p. 809](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34) compares them directly.

## 1. Statement

Use the [intermediate orbit and test (7)](https://github.com/jawest/langlands-atg/blob/4c855bd27a7635156515399b830062d262ac37d0/research/reductive-reciprocity/BIQUADRATIC-NORM-PACKETS.md#5-intermediate-orbits-and-a-finite-criterion-in-rank-four) with $K/F$ locally cyclic, group $C_3^2$, $U=\mathrm{Gal}(K/L)$ of order three, $\theta$ generating $\mathrm{Gal}(L/F)$ and $\eta$ the character of $L$ cutting out $K/L$. Let $\sigma$ be a unitary GL cusp over $L$ whose three conjugates stay cuspidal and pairwise distinct on base change to $K$. Suppose $\sigma^\theta\simeq\sigma\otimes u$ with $u$ a unitary Hecke character. Use the ordering of (7).

Write characters additively and **compute in the group of unitary Hecke characters of $L$ modulo**
$$
             X=\{\chi:\sigma\otimes\chi\simeq\sigma\}.
$$
It is $\theta$-stable because $\sigma^\theta$ is a twist. The class $\eta$ has order three by upper cuspidality, $u\notin\langle\eta\rangle$ by distinctness, and $u+u^\theta+u^{\theta^2}=0$ in the quotient. For $b\in\{1,2\}$ the following are equivalent:

1. Test (7) holds at almost every place of type $U$ for sector change $b$.
2. In the quotient either $u^\theta-u=c\eta$ with $c=\pm1$ (**shear**), or $2u=b\eta$ (**sign**).
3. Test (7) holds at every good place of type $U$.

Here one can take good places away from ramification of the blocks, $\eta$, the chosen twists and the finite list of self-twists used in the relations. The finite exceptional set still needs a local test for actual occurrence. This is not a criterion for unrelated conjugates.

## 2. From the local test to six cusps

Take actual character representatives $\lambda_i$ for the twists of $\sigma$, with
$$
  (\lambda_0,\lambda_1,\lambda_2)=(0,u,u+u^\theta),\qquad
  \lambda'_i=\lambda_i-ib\eta.
$$
At an unramified place $w$ of $L$ write $P_w$ for the Satake multiset of $\sigma$. If $\eta_w$ is nontrivial, local cyclicity forces the decomposition group below to be $U$: it contains $U$ and cannot be larger. Thus the place below splits in $L$. Changing $w$ within its triple just cycles the list, changing the allowed translating factor by a power of $\eta_w$. If $\eta_w$ is trivial the two lists agree automatically. Consequently (1) gives the multiset identity at **all** but finitely many places of $L$:
$$
     \coprod_i \lambda'_i(w)P_w
           =z_w\coprod_i\lambda_i(w)P_w,\qquad z_w^3=1 .
$$
Here character values are written multiplicatively. For each $k\ge1$ put $T_k=\sum_{\alpha\in P_w}\alpha^k$, $A_k=\sum_i\lambda_i(w)^k$ and $A'_k=\sum_i\lambda'_i(w)^k$. Thus
$$
         T_k A'_k=z_w^k T_k A_k,\qquad
         T_k\big(|A'_k|^2-|A_k|^2\big)=0 .
$$
The second identity needs **no division when the block trace is zero**. Expand the squares, using unitarity only of the characters. The three diagonal terms cancel. What remains is equality of the $k$th power sums of the unramified parameters of
$$
 \boxplus_{i\ne j}\sigma\otimes(\lambda'_i-\lambda'_j)
       \quad\text{and}\quad
 \boxplus_{i\ne j}\sigma\otimes(\lambda_i-\lambda_j).
$$
Newton identities give equality of the aggregate Satake multisets. For a block of rank $m$, the first $6m$ powers already suffice. Jacquet–Shalika now identifies the two multisets of global cusps including multiplicities. Two twists of $\sigma$ agree precisely when the characters coincide modulo $X$.

## 3. Recovering the alternatives

Writing $u_i=u^{\theta^i}$, the six differences on each side are the three cyclic successive differences and their negatives, so
$$
       \{\,\pm(u_i-b\eta):0\le i<3\,\}
                  =\{\,\pm u_i:0\le i<3\,\}
                   \quad\bmod X .
$$
In particular $u-b\eta=\pm u_i$. With a plus sign $i$ is nonzero and conjugating gives a shear. With a minus sign and $i\ne0$ the remaining $u_j$ would lie in $\langle\eta\rangle$, impossible. The minus sign with $i=0$ gives the sign alternative. This proves necessity. In particular $3u=0$ in the shear case and $6u=0$ in the sign case, so no infinite-order $u$ survives (a self-twist has order dividing the rank by central characters).

For sufficiency, in the shear case $t=-b/c$ gives $\lambda'_i=\lambda_{i+t}-\lambda_t$ in the quotient. At a good place the common translate $-\lambda_t$ has order dividing three **modulo local self-twists**. More explicitly, in the group of unramified unitary characters modulo the unramified local self-twists, the image of $\eta_w$ either vanishes, in which case every test is automatic, or generates the order-three subgroup. This follows because the unramified unitary group is a circle and the self-twists are finite by the determinant. Thus a permitted translation works.

In the sign case choose $2d=b\bmod3$. Write $u=d\eta+\epsilon$ in the quotient, with $2\epsilon=0$. Locally the three labels are $id\eta+\epsilon_i$ with $2\epsilon_i=0$ modulo local self-twists. At a good place this same circle quotient has just two elements killed by two. A reflection $i\mapsto h-i$ fixes the resulting colouring of three points, replacing slope $d$ by $-d$ up to the common translate $hd\eta$. Thus (7) holds. Each equality modulo a local self-twist really preserves the corresponding local block. In particular no lift of a quotient character to a global character of the same order is required.

## 4. Scope and an example

[The two rank-nine sign examples](RANK-NINE-SIGN-AT-THIRTEEN.md) illustrate why the sign case and the exceptional set both matter. A quadratic factor combined with a cubic twist admits exactly one nonzero sector almost everywhere. In the second example the test at 13 still removes it. The argument here requires no Galois realization of the block, so it also applies when such ratios occur for nonalgebraic input.

The six-twist argument generalizes to any finite list of twists of a common unitary cusp: equality up to local unit scalar implies equality of the ordered off-diagonal difference multisets modulo global self-twists. The **converse** uses the special three-point symmetry above and is not asserted for arbitrary lists. The main unresolved step in the general nonmonomial case is exactly where this proof starts: without the common block, there is no common $T_k$ to factor out.