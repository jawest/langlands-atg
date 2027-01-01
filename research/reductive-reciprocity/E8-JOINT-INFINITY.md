# One toral reference for all infinite places

**Improvement to the [tower argument](E8-RESTRICTION-TOWERS.md).** One can prescribe the entire archimedean block at once, even for nonparallel weights. This removes the need to splice different archimedean sector choices or to factor a joint archimedean distribution into individual places. We still need the finite-versus-infinite factorization. This is a conditional research note, not a second independent review.

## The reference lemma

Let $F_0$ be totally real and let $q_0$ be a full bounded ordinary split E₈ position over it, regular integral on the roots, in the equipped tower. Let $L/F/F_0$ be finite, with no signature restriction on F or L. Under the angular lifting and toral-copy lemmas of XXVI.A, there is one bounded Weil position b over $F_0$ such that:

1. At every infinite place of $F_0$ its whole Weil parameter is conjugate to that of $q_0$.
2. For **every** intermediate $F_0\subseteq T\subseteq L$, the restriction of b has unique class at its exterior, trivial centralizer, and pinned multiplicity and primitive mass one.

In particular the same b works on the ground, both vertices and the edge of a polygon over F. It is a reference, not an assertion that $q_0$ factors through Weil.

**Argument.** Choose a rational prime $h\equiv31\bmod60$ unramified in the normal closure of L over the rationals. Let M be the degree-30 subfield of the h-th cyclotomic field. Total ramification at h makes M disjoint from that normal closure. In particular $MF_0/F_0$ is cyclic of degree 30 and stays so after base change to every T. The kernel of the degree-30 quotient on the cyclotomic side has odd order, so complex conjugation survives at every real place.

Send a generator to a Coxeter element a. By the [Coxeter calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11057-L11081) the involution $a^{15}$ is inversion and $a^5$ has characteristic polynomial $\Phi_6^4$. Now apply [the angular lift over the totally real base](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10304-L10342), **not** the one-place lemma over the rationals. At one prolongation of each real embedding prescribe its own cocharacter $\lambda_v$ in the convention $\lambda_v(z/\bar z)$. The factor of two in the circle calculation is exactly the winding of this expression. The hypothesis is simultaneous: in the proof the character on one circle is chosen trivial on the remaining circles before corestriction. Thus there is no parallel-weight restriction.

The regular angular circle at even one place has centralizer a maximal torus. It belongs to the identity component of the compact closure, which lies in that torus since the lift is torus-normalizing. Its connected centralizer condition therefore holds. At each real place the switch acts by inversion by regularity; lifts of inversion are conjugate by the surjective square map on the complex torus. This gives the full local map up to one conjugation at that place. Restriction gives the corresponding complex map at a complex prolongation. These arguments do not require the local conjugators to agree across different places.

Apply [toral copy](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10984-L11006) with the normal chain from $\langle a^5\rangle$ to $\langle a\rangle$, of quotient order five. The Weyl image is retained over every T. This proves both assertions under the cited inputs.

## Use in the six-edge argument

Suppose $L/F$ has group $S_3$ and we seek occurrence on a cubic vertex for $q=q_0|_F$, given positive pinned multiplicity over F. Use b on this very polygon. By [the reference-period calculation](E8-REAL-SLOT-REFERENCE.md), subject to the selected identity and regular access, a successful global cross comparison on b supplies one **joint** infinite test, with its two vertex sectors already globalized. All finite sectors are neutral. Keep the entire infinite input and charts intact on the q comparison. Do not transfer a selector, a global automorphic representation, or an assertion that the two sets of period vectors have the same norm.

Two points in XXII make this more than a notational convenience:

* [Local matching](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L125137-L125147) permits a joint infinite test, with total Taylor order in one variable. [Weighted transfer](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L128583-L128601) treats products of archimedean polygons. Thus real places that split and real places that become complex can coexist.
* [The merged formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130769-L130790) permits joint evaluation by linearity, and the [response](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130686-L130705) allows a joint transform at infinity. In the bare E₈ identity calculation there is no auxiliary quotient integral, and the full spectral character on the added split centre is fixed. Retain the nonzero block as one factor. A numerical formula for each separate infinite phase is unnecessary.

The finite input is still supplied by the [totally real twin over the specified base](E8-RESTRICTION-TOWERS.md). If F itself is totally real and $f=X^3+aX^2+bX+c$ is an integral defining polynomial of the nonnormal cubic, there is a simpler construction: take a positive rational integer M with sufficiently large valuations at all prescribed primes of F and at two unramified witness primes of cycle types 3 and 2. The [single-coefficient argument](E8-ALL-RATIONAL-CUBICS.md) works verbatim with normalized prime-ideal valuations. The leading term of the discriminant of $f-nMX$ is positive at every real embedding for n sufficiently large. If F is not totally real this last shortcut cannot make an extension containing F totally real.

## Two field checks with different real behavior

Take $F_0=F=\mathbf Q(\sqrt2)$ and $f_m=X^3-(m+2\sqrt2)X-2$ for $m=0,4$. At the prime over 2 normalize $v(\sqrt2)=1$. The constant coefficient has valuation two and the linear coefficient valuation three in both cases. The single Newton slope is $-2/3$, so there can be no root in F and the cubic is irreducible.

| m | Two discriminant values | Real behavior of cubic | Absolute signature |
|---|---|---|---|
| 0 | $-108\pm64\sqrt2$ | Both places mixed | $(2,2)$ |
| 4 | $532\pm448\sqrt2$ | One split, one mixed | $(4,1)$ |

In both rows a negative real discriminant prevents a square in F, so the normal closure over F has group $S_3$. These are field tests, not constructed automorphic examples. They distinguish two reversing slots from one reversing and one split slot. They are precisely where using a single rational angular label at every place would needlessly impose parallel weights.

**Boundary.** The generalization still uses a totally real **origin** for the target. At a genuinely native complex place there may be no angular extension of the required type. That is the separate [native-source experiment](E8-NATIVE-ADAPTIVE-CUBICS.md). The independent review of the rational mixed cubic is not a review of the many-place application.