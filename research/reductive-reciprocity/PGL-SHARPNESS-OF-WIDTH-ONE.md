# A sharp width-one test for the matching fibre

**Review draft.** This is a consequence of classical local and global representation theory, with the arithmetic interpretation conditional on the [pinned GL package](PGL-FULL-CLOSURE.md). No priority or Lean verification claim. Here the fibre means **isomorphism classes of irreducible automorphic subquotients with the same almost-everywhere spherical data**. It does not mean a single local packet, a discrete multiplicity or the image of the nonsemisimple attachment.

* Below width one, the entire fibre is a singleton under the temperedness hypothesis below. The argument also works with repeated factors.
* At width one, for **every** $n\ge2$ there is an $L$-algebraic example on split $\mathrm{PGL}_n$ over $\mathbf Q(i)$ whose fibre is indexed exactly by the finite subsets of primes $p\equiv3\bmod4$. Each selected place changes monodromy rank from zero to one; there are no other choices, even at infinity or over 2.

## 1. Reflect the inducing data, not the representation

Write $\nu=|\det|$ with normalized local absolute value. Let $\tau_i$ be irreducible tempered representations of split general linear groups over a characteristic-zero local field. Set $I=(\nu^{x_1}\tau_1)\times\cdots\times(\nu^{x_r}\tau_r)$ for **normalized** parabolic induction, with $x_i$ real. Suppose
$$
 \max_i x_i-\min_i x_i<1.
$$
Then $I$ is irreducible, in any order.

**Proof.** Twist everything by minus the midpoint of the two extremes. Expand each tempered factor by induction in stages into unitary square-integrable-modulo-centre blocks. The new factors are $\nu^{t_j}\delta_j$ with $|t_j|<1/2$. Form an auxiliary product $J$ of $\nu^{-t_j}\delta_j$. Keep the **same** $\delta_j$, not its contragredient.

In the Grothendieck ring the product of the centred induction and $J$ can be rearranged into the product of
$$
 \nu^{t_j}\delta_j\times\nu^{-t_j}\delta_j .
$$
Each pair is irreducible unitary: use the complementary series for $0<|t_j|<1/2$ and unitary induction at zero. Their product is irreducible unitary as well. Now return to actual modules. The class of the doubled induction has length one; if the original centred induction had a proper nonzero submodule, exactness and nonvanishing of induction with $J$ would give a proper nonzero submodule of the doubled one. This is impossible. Undo the twist. In particular the orders give isomorphic modules, since their classes agree and they are irreducible.

**Inputs.** [Badulescu–Renard](https://doi.org/10.1112/S0010437X10004707), Remark 2.3 and Proposition 2.4 (only classes commute), Theorem 3.1 (tempered factors), §7.2, U(0), U(2) and Theorem 7.2 (unitary products and complementary series with Speh length one). The split step is $\nu_\delta=\nu$: see Propositions 9.1 and 9.4 at complex and real places. At finite places [Zelevinsky, §§9.3, 9.7](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf) give this directly: two copies of the same discrete segment displaced by a positive real number first link at one. The finite-place width test also follows without doubling: linked segments must have both their left and their right endpoints strictly ordered in the same direction on one integral line, hence their centres differ by at least one.

The auxiliary product is purely local. No global unitary lift or additional automorphic representation is required.

## 2. From a local test to the whole arithmetic fibre

Write the cuspidal support as $\sigma_i=\nu^{x_i}\tau_i$ with $\tau_i$ unitary cuspidal. Assume each $\tau_{i,v}$ is tempered at **every** place. This is an explicit hypothesis, or follows under the classical interpretation of [`Results.ramanujan_selberg`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L127-L130) and [`Model.Ramanujan`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/AbstractNumberField/Statement.lean#L81). It is automatic for unitary characters.

By the uniqueness of cuspidal support from almost-everywhere data used in [the dossier, (B1)–(B2)](PGL-FULL-CLOSURE.md), a competing representation has the same support up to permutation. For a specified geometric input and an isobaric matching family, one may instead use [the pinned multiset argument in §7](PGL-PINNED-CENTRAL-BRIDGE.md#7-one-block-forces-the-whole-matching-fibre-to-be-cuspidal): the counting step there actually identifies the full multiset. The local test leaves one constituent at every place, so [Langlands, Lemma 1 and Proposition 2](https://publications.ias.edu/sites/default/files/on-the-notion-of-an-automorphic-representation_rpl.pdf) leave one global class. The isobaric representative supplies existence. With trivial total central character, the same holds on split PGL by inflation and descent.

In particular exponents $-w/2,-(w+1)/2$ are close enough. The [pinned `agree` clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L53-L56) identifies the prescribed attachment with the isobaric representative in this range. **The quantifiers differ:** the argument above rules out *any other matching representation* in that fibre. On the determinant-one locus the weighted mean $\sum_i n_i x_i/n$ is zero. If all exponents lie in $\frac12\mathbf Z$ and the width is strictly below one, this forces all $x_i=0$. The adjacent-weight extension is useful before imposing that central condition; it does not create a mixed-weight determinant-one family inside the strict bound.

## 3. Equality: a Gaussian example with every switch accounted for

Put $K=\mathbf Q(i)$, $\lambda=1+i$. For each fractional ideal $\mathfrak a$ prime to $\lambda$ choose its unique generator $\alpha\equiv1\bmod\lambda^3$ (congruence in the localization). Indeed the Gaussian integers are Euclidean and the four units map bijectively onto $(\mathbf Z[i]/\lambda^3)^\times$: that group has order four and no two units are congruent. The generators multiply. Define
$$
 \chi(\mathfrak a)=\alpha/|\alpha|.
$$
This is the ideal convention in which an unramified uniformizer has value $\chi(\mathfrak p)$. It defines a unitary idèle class character with infinity part $|z|/z$: for a principal generator congruent to one, these factors cancel. More explicitly, write an idèle as a principal factor times one whose $\lambda$-coordinate is $1\bmod\lambda^3$ by weak approximation. On that representative multiply the displayed ideal character of its finite ideal by the infinity part. The cancellation proves independence of the choice. The character is unramified away from $\lambda$; on the local unit $i$ at $\lambda$ it has value $i$ by triviality on principal $i$.

Take the normalized induction of the following $n$ characters:
$$
 \chi\nu^{1/2},\quad \chi^{-1}\nu^{-1/2},\quad
 \underbrace{1,\ldots,1}_{n-2}.
$$
Their product is one, their real exponents have width one, and at infinity the characters are $\bar z,\bar z^{-1},1,\ldots,1$. Thus the isobaric representative is $L$-algebraic with determinant-one parameter. Fix its almost-everywhere spherical data.

**Finite places.** In the multisegment description a link between singleton characters requires their ratio to be $\nu^{\pm1}$. The extra trivial characters cannot link to one another or to either extreme. The two extremes link exactly when $\chi_v^2=1$.

* At $\lambda$, $\chi_\lambda^2(i)=-1$, excluding a link.
* At an odd split prime, a primary generator of either prime ideal has norm $p$, so it cannot be real. Its phase is not $\pm1$.
* At $p\equiv3\bmod4$ the prime ideal is $(p)$ and $-p$ is primary, so $\chi_v$ is the unramified character with uniformizer value $-1$. There is a link.

At an inert place the pair has exactly two factors: $\chi_v\circ\det$ and its Steinberg counterpart $\mathrm{St}_2\otimes(\chi_v\circ\det)$. Here the first is spherical, the second is not. For $n>2$ the added singleton segments are on a separate line modulo integral norm twists. Equivalently, the only multisegments with this supercuspidal support either leave the pair separate or join it. Both occur: the induced product of the joined segment with the extra singletons is irreducible by [Zelevinsky, Theorem 9.7](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf), and the spherical factor exists by the unramified classification. There are no other isomorphism classes by the multisegment classification (§6). The local Weil eigenvalues have not changed; the nonzero monodromy on the joined pair distinguishes the two choices.

**Infinity.** Every subquotient has the same two infinitesimal multisets, one entirely zero and the other $\{1,-1,0,\ldots,0\}$. For complex GL the possible Weil characters are obtained by pairing these exponents (see [Badulescu–Renard, §§3, 9.1](https://doi.org/10.1112/S0010437X10004707) and the dossier’s Lemma 3.8). There is only one pairing up to permutation because the first list is constant. Thus there is only one possible class. We do not need to infer irreducibility just from equality of infinitesimal characters in general.

**Global conclusion.** For any finite set $S$ of inert rational primes, switch precisely those factors to the joined choice. The restricted tensor product is an automorphic subquotient by Langlands, Lemma 1 and Proposition 2. It has trivial scalar action, hence descends to split PGL. Conversely a member of this fibre must be spherical almost everywhere, so only finitely many switches are possible. The support uniqueness and local analysis above exhaust the possibilities. Different $S$ give inequivalent representations already at a single differing prime. There are exactly $2^m$ choices with switches confined to any specified $m$ inert primes, and countably infinitely many overall.

For the arithmetic reading, the pinned semisimple parameter matching the isobaric representative is common to the entire fibre. The automorphic argument alone does not give global geometric extensions. The [companion localization argument](PGL-CM-SINGULAR-LOCALIZATION.md), also under review, gives every finite switch pattern under `own` for odd coefficient primes. This does not make the switched constituents cuspidal or discrete.

**Small checks.** For $a+bi$, the primary test is $a-1\equiv b\equiv1-a\bmod4$. Exactly one associate passed for each of the 840 odd-norm pairs in $[-20,20]^2$. For odd rational primes below 10,000, testing the split primes by sums of two squares and the inert primes by associates of $p$ gave 609 split primes with non-real primary generators and 619 inert primes with real primary generator $-p$. These check the character convention, not automorphic occurrence.
