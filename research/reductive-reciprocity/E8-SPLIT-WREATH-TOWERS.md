# One E₈ source, a tower with the full iterated wreath group

**The choice of field removes the local specialization problem.** Start over a totally imaginary number field $F$ with a full bounded ordinary arithmetic position $q$ for split $E_8$ of positive pinned discrete multiplicity. There is an infinite nested sequence
$$
 F=F_0\subset F_1\subset F_2\subset\cdots
$$
such that at each finite stage:

* $F_{r+1}/F_r$ is a nonnormal cubic;
* the normal closure $M_r/F$ of $F_r/F$ has the full automorphism group of the rooted ternary tree of height $r$, of order $6^{(3^r-1)/2}$;
* the restriction of this **same** $q$ to $F_r$ has positive pinned discrete multiplicity.

The field construction is unconditional. The last assertion is conditional on the pinned December comparison results and the fixed-cut deduction below. We neither produce $q$ from arbitrary Galois data nor assert multiplicity one or a result over an infinite field. This is a restricted-field corollary of the [cubic tower proposal](https://github.com/jawest/langlands-atg/blob/6f9b7316c527e3cdac4908ea850976e4c72b15fe/research/reductive-reciprocity/E8-NATIVE-CUBIC-TOWERS.md), not a verification of all its local claims.

## 1. Keep the hard places split from the outset

Fix **any** finite set $S$ of finite places of $F$ containing those at which the Deligne map of $q$ is nontrivial. One may include all finite ramification of $q$. We will split every place of $S$ completely even in $M_r$ for every $r$. No splitting at new ramification of the tower is required.

Suppose $F_r$ and its closure $M_r$ are given, with $M_0=F$. Pick two fresh places $a,b$ of $F$ of residue characteristic greater than three splitting completely in $M_r$ and outside $S$, by Chebotarev. Over $F_r$ choose a monic cubic by weak approximation on its three lower coefficients:

1. At every place above $S$, require three distinct local roots.
2. At one chosen place above $a$, require a linear factor and a ramified quadratic, by approximating $(X-1)(X^2-\varpi)$ with a local uniformizer $\varpi$. At **every other** place above $a$ require three distinct local roots.
3. At one place above $b$ impose Eisenstein, for example by approximating $X^3-\varpi_b$.

These are open conditions. For the first, approximate three distinct elements in the local field; they need not be distinct modulo the residue characteristic. For the second the simple root near one persists, and the discriminant of the remaining quadratic has valuation one. Thus the cubic is irreducible and its splitting group over $F_r$ contains a transposition, hence is $S_3$. Take $F_{r+1}$ to be a root field. Its normal closure over $F$ is obtained over $M_r$ by splitting the conjugate cubics indexed by the $d=3^r$ embeddings of $F_r$ over $F$. This preserves the splitting at $S$.

## 2. One inertia element acts in just one branch

The kernel of restriction from $\mathrm{Gal}(M_{r+1}/F)$ to $\mathrm{Gal}(M_r/F)$ embeds in $S_3^d$. Fix a place of $M_r$ above $a$. Because $a$ splits completely, the $d$ embeddings read **different** places of $F_r$ there. Exactly one conjugate cubic has a ramified quadratic factor, the rest split. Inertia therefore gives a transposition in one coordinate and the identity everywhere else.

The kernel projects onto the full $S_3$ in that coordinate. Indeed, its projection is normal in the splitting group of that cubic over its conjugate base field, since $M_r$ is Galois over that field, and contains a transposition. Conjugating the single transposition inside the kernel gives the entire single $S_3$ factor. Transitivity on the $d$ embeddings gives all the other factors. Hence the kernel is $S_3^d$.

The group acts faithfully on the tree of embeddings by restriction; it has order $6^d$ times the previous order, the maximum possible. This proves the wreath assertion without assuming a splitting of an abstract extension. For example the second stage has degree nine and normal closure of order $6^4=1296$, in contrast to 54 in the radical example of the [report](https://github.com/jawest/langlands-atg/blob/6f9b7316c527e3cdac4908ea850976e4c72b15fe/research/reductive-reciprocity/E8-NATIVE-CUBIC-TOWERS.md). No later step is obtained by pulling a cubic up from $F$: for such a pullback the new relative normal closure over $M_r$ would have order at most six.

## 3. Occurrence without the disputed local extension

Use [XXVI.A §35](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39117-L39212) for the two distinct reflections over $F_r$ and the repeat over $F_{r+1}$. All infinite places are complex. On each cross polygon:

* At a place over $S$, all sheets split. The [split computation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39399-L39424) allows arbitrary bounded ordinary local parameters.
* At every remaining finite place the Deligne map is trivial. Restriction preserves that condition even at primes newly ramified in the field tower. Thus [the printed normalization proposition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39381-L39397) applies directly at every nonsplit place.

Use the nonzero normalized factors and usable pins to choose a nonzero cross response on regular tests. At finite places use the **infinitesimal fibre**, not just packet matrices, by [XXII, Lemma 245.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130095-L130111). At complex places the split calculation uses **relative packet evaluations**, so the matrix assertion of the same lemma suffices there. Do not apply its finite-place Bernstein assertion at infinity. Use one sufficiently large cut on the ground and all places above it.

Fullness persists by finite index in a connected group. [Uniqueness at the edge](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38846-L38872) and the trivial centralizer exclude competing markings and descents. The ground primitive mass is positive by induction. If the count over the next field were zero, the repeat would vanish identically by the identity coefficient. The [common-edge selection check](E8-NATIVE-SOURCE-REVIEW.md) and [sum of squares](E8-FIXED-CUT-VANISHING.md) would then force the cross response to vanish, a contradiction.

In particular this argument uses **neither** nonzero-monodromy transport from another field **nor** continuity at a reducible induction. It requires no choice of a new cusp at each stage. The nonnormal steps are maximally independent in the precise tree sense above, but the claim is not that the resulting fields exhaust solvable extensions.

## 4. Two boundaries

* For an already prescribed arbitrary cubic, one cannot impose the splitting conditions retroactively. The [general proposal](https://github.com/jawest/langlands-atg/blob/6f9b7316c527e3cdac4908ea850976e4c72b15fe/research/reductive-reciprocity/E8-NATIVE-CUBIC-TOWERS.md) uses extra arguments at nonsplit places with nonzero monodromy. Its nondiscrete case needs the uniform nonzero normalized scalar on a dense family, not continuity alone.
* There is a genuine restriction on fields. For example an $A_4$ quartic cannot even be a subfield of these normal closures: every homomorphism from the iterated wreath group to $C_3$ is trivial, by induction since each bottom $S_3$ factor has no such quotient. A normal overfield containing the quartic would contain its cyclic cubic resolvent.
