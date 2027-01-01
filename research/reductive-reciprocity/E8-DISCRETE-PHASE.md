# A discrete Deligne slot determines the whole phase

**Conditional research draft.** Assume the cited December manuscript results, with their fixed tower, pinning and local normalizations. This is a proposed extension of the *local normalization* in XXVI.A, not an invocation of its Weil-position ascent theorem. The [fixed-cubic note](E8-NATIVE-FIXED-LEVEL.md) sought only a nonzero scalar. The same construction appears to give its complex value, and thus a numerical test on all reflection fields together.

## 1. Proposed local lemma

Let $k$ be a nonarchimedean completion of a number field and take split $E_8$. Fix a labelled local polygon as in [XXVI.A](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39117-L39146), allowing the repeated pair. Write $z$ for a bounded ordinary local map with **nontrivial Deligne group and finite centralizer of the whole map**. Let $C^0$ denote the constant of the [normalization proposition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39381-L39398) for this polygon with zero monodromy.

Then the proposed conclusion is that the local regular response factors through relative packet evaluations, satisfies the product-pin identity on usable pairs, and has
$$
 C(z)=\alpha_z\,
 \frac{A_v(z_L)}{A_v(z_i)A_v(z_j)}
 \frac{r_v(z_i)r_v(z_j)}{r_v(z)r_v(z_L)}
 = C^0 .
$$
Here $A_v$ and $r_v$ include every sheet above the slot, with [the manuscript convention](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39143-L39162). In particular we are **not** asserting that the unnormalized scalar $\alpha_z$ is unchanged. The equality is local and does not assume that $z$ was already obtained from a global parameter.

### Produce one reference, not a sequence of local parameters

Realize $k$ as a completion $B_v$ of a totally real field by approximation of a defining polynomial at the rational prime and of a simple real-rooted polynomial at infinity. Place the [labelled polygon](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39345-L39378) over $B$ with all real places split. Call its top field $P$. Choose two other finite places $a,b$ completely split in $P$, with $a$ sufficiently large.

In the [shrinking-level argument](E8-NATIVE-FIXED-LEVEL.md#1-isolating-targets-by-shrinking-one-compact-open) prescribe the pinned discrete tempered member of $z$ at $v$, a Coxeter supercuspidal at $a$, and principal-exponent discrete series at every real place. Shrink only at $b$; leave the remaining finite places hyperspecial. Two details about simultaneous isolation matter here.

1. **The order of the cuts.** The periodizations recover every compactly supported regular matrix coefficient on the product at the prescribed places, uniformly on a fixed compact set, at sufficiently deep level. Thus the regular representation is weakly contained in the direct sum over levels. First restrict to the Bernstein block at $a$. It has one member, no unramified twists and no proper induced spectrum. All surviving summands are cuspidal and [tempered everywhere](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L302-L319). This is not an assumption of isolation of a real discrete series in the entire unitary dual.
2. **One summand for all places.** Take a test supported in that block and a tensor of local group $C^*$-algebra elements, one for each other prescribed place, supported on open sets isolating the targets in the tempered dual. These exist by the ideal description of open sets in the primitive spectrum, using admissibility; for the isolation argument compare [the limiting induction in XXVI.A](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39031-L39081). The target is nonzero on the tensor, so by weak containment the tensor acts nontrivially at some level. Its first factor already kills everything except the tempered cuspidal summands in question. One of those summands therefore works at **all** the other slots. Choosing a separate cusp for each open set would not suffice.

By [XXII, Corollary 221.3](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121779) the tuple supplies a bounded arithmetic position. Its connected compact image contains a nonabelian subgroup from the Deligne map at $v$. Hence the [Coxeter root calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39083-L39103) proves fullness without any ramification bound at $b$. This is why the nonzero hypothesis is helpful. The case $N=0$ already has its own proof in XXVI.A.

### Divide two global identities, not two potentially zero periods

Over $B,P$ and both vertex fields the reference has pinned count one by [Proposition 33.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38909-L38923). The full edge image gives a unique exterior realization up to conjugacy and trivial centralizer. The primitive masses are one by [XXII, recovery](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121822-L121883). Apply [the single-line calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39426-L39470) **before** the approximation step of that proof. Both mixed evaluations can be made nonzero on the same line. Varying one regular factor then gives relative factorization and the product-pin formula, and yields the product of the $C$'s equal to one. No division by the unknown local scalar has occurred.

Now fix a sufficiently large common cut. On this very same polygon the baseline constants have product one by [normalization](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39381-L39398). One can use the [toral reference](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39520-L39529) to arrange this; it is not necessary to globalize a change of just one local parameter. Outside $v$:

* at split places, including both auxiliary places and infinity, the value is one for arbitrary bounded parameters;
* at other nonsplit places the reference is spherical, hence already has its baseline value.

Every factor away from $v$ is therefore the same nonzero number in both products. Cancellation gives the displayed equality **including phase**, not just equality of moduli. This compares the same marked local data and measures; it transports no global Hecke selector. In the example at 5 one uses the identity of the local trace maps for the split prime of $\mathbf Q(i)$, not a degree-two rescaling.

## 2. A condition on the repeated polygons

Let $F$ be totally imaginary, $L/F$ dihedral of order $2p$ with $p$ an odd prime, and $K_i$ the $p$ reflection fields. Let $q$ be a full bounded ordinary arithmetic position over $F$. There is no assumed totally real origin. Require:

* on the cross polygon over $F$, every nonsplit finite slot with nonzero Deligne map is discrete;
* on **each two-edge polygon** $L/K_i$, the same holds for the restricted map over $K_i$.

The second condition is not redundant by definition: restricting a Weil image can enlarge a centralizer. Principal Deligne data satisfy both because the Deligne image alone has trivial centralizer and [survives restriction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L551-L560). A place completely split at the top stays split in the repeated comparison. This covers the proposed [native fixed cubic](E8-NATIVE-FIXED-LEVEL.md); it also covers the [adaptive family](E8-NATIVE-ADAPTIVE-CUBICS.md) with principal data. No claim about positive-dimensional centralizers at nonsplit nonzero-monodromy slots is needed.

## 3. Simultaneous numerical constraint

Write $M=m_L$, $h=m_{K_i}$ (independent of $i$ by conjugacy), and $f=m_F$ for pinned discrete counts. Under the above hypotheses the proposed inequalities are
$$
 0\le f\le h\le M,\qquad
              p h^2\le M\big(h+(p-1)f\big).
$$

Indeed the unique full class and trivial centralizer eliminate competing descents and nonidentity markings. On one common cut take **one** open test of pin one at every slot for each reflection, before choosing a pair. The sector at a finite or complex slot is neutral. Keep the same trace character, vectors outside the cut, and tests attached to that index when regrouping over $K_i$. The adelic edge space is always the one over $L$; the vertex embeddings are induced from $K_i\subset L$. Even if the cyclic ordering of the edge labels changes, the two vertex groups and the Haar integrals use these same embeddings. Only the regular representative of a contraction depends on the pair. Thus these pairings concern the same vectors, not separate realizations of two-column matrices.

The [principal coefficient](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39197-L39264), §1 at every exceptional nonsplit slot and baseline normalization elsewhere give phase product one for every pair, including the repetitions. In the [cut-square calculation](E8-PRODUCT-OF-DEFECTS.md) put $D_T=r(q_T)A^\Sigma(q_T)$. Multiply the Whittaker vector by $\sqrt{D_L}$ and the smoothed $i$-period by $D_{K_i}/\sqrt{D_L}$. The result is
$$
 \|w\|^2=M,\qquad w^*v_i=\|v_i\|^2=h,\qquad
 v_i^*v_j=f\quad(i\ne j).
$$
This repeats the [last calculation with one class](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39747-L39805), not the preceding Weil-only selection argument. It uses no division by a multiplicity. The squared norms of $w-v_i$ and $v_i-v_j$ give the order inequalities. Apply Cauchy to $w$ and $\sum_i v_i$: the squared inner product is $p^2h^2$, while the sum has squared norm $ph+p(p-1)f$. This proves the second inequality including the case of zero mass.

**Why all columns matter.** As a formal control, take $p=3$ and
$$
             (f,m_{L^{C_3}},h,M)=(1,3,5,9).
$$
The top character consisting of five trivial copies and two standard copies of $S_3$ has dimension 9 and traces 5 on reflections and 3 on nonidentity rotations. The quadratic intermediate count 3 is compatible with trace 1 downstairs (two trivial copies and one sign). Even the matrix on $w$ and any two reflection columns passes: $2\cdot25\le9(5+1)$. But all three together require $75\le63$. Thus cyclic character data and pairwise positivity alone miss a constraint. This is not an example of an automorphic packet.

**Referee boundary.** The discrete globalization and the comparison of exact local normalizations are proposals. The numerical conclusion additionally requires simultaneous test conventions across pairs. The weaker [support proof](E8-SUPPORT-WITHOUT-GRAM.md) only needs nonvanishing. Neither gives multiplicity one in general, nor handles a nonsplit real place for an odd polygon.
