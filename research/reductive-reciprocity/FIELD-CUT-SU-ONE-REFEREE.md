# Referee report on *One parameter, three outcomes on definite special unitary groups*

## Decision and precise scope

**Accept the main theorem on the stated full-unitary inputs, with clarifications.** I found no counterexample from the field, the even discriminant, dyadic places, composite dimension, torsion split parameters or the global central extension. The leading constants in the draft describe its particular letters. They need not describe the largest multiplicity even with the **same Hecke list**. Section 5 below gives sharp asymptotic constants for that optimization at every dimension, including an obstruction in even dimension. At $n=8,k=4$ one can replace 176 by 320 without moving any place or changing the parameter.

The reference is [the consolidated draft](https://github.com/jawest/langlands-atg/blob/0c8b23919c5c9e4531dd9ba7dc59359bdd318d50/research/reductive-reciprocity/FIELD-CUT-SU-ONE-PARAMETER.md). Use the following quantifiers.

* Fix a CM quadratic pair $E/F$, $F$ totally real, a Hermitian space $V$ definite at every real place, $n=\dim_E V\ge3$, $G=U(V)$ and $H=SU(V)$. Fix a finite set to protect. The group $H$ over $F$ is absolutely almost simple simply connected of type $A_{n-1}$. It is the **field and group together** that stay fixed. Restriction of scalars to $\mathbf Q$ need not be absolutely simple.
* Choose the auxiliary data and prime supply **before** choosing a finite $S$ from that supply. For each such $S$, $|S|=k\ge2$, fix one list and one set of local restricted constituents outside $S$. Then vary only the selected local choices. One obtains multiplicity zero, one and the displayed large number, with all local factors tempered, trivial infinity and trivial action of $Z_H(\mathbb A_F)$. A zero denotes an absent irreducible restricted tensor. Only positive counts give automorphic tensors.
* Across different $S$, all protected and auxiliary components can stay fixed. The parameter changes. In particular split components outside the protected set need not remain fixed. At fixed finite level and fixed compact type the double-coset space gives a finite bound. There is no unbounded multiplicity for a fixed parameter in this construction. The same-support assertion is stronger than near equivalence within an experiment, since it fixes the whole upstairs list and the outside restricted tensor. It does not assert a general special-unitary packet classification.

I recommend defining “same support” explicitly as this simultaneous construction. In particular the putative multiplicity-zero tensor need not be the restriction of a globally occurring tensor. It is assembled from genuine local restrictions under the same global parameter.

## 1. Character and sign audit

Write $T=U(1)$, $q(x)=x/x^c$, $\omega=\omega_{E/F}$. The list is $L_0\lambda^j$ for $0\le j<n$. Its product is one by opposite exponents. Odd rank uses powers $m-j$, $n=2m+1$, of a base-trivial character of phase $z/\bar z$ at each chosen embedding. Even rank uses powers $n-1-2j$ of a character $\gamma$ of phase $z/|z|$ extending $\omega$, so $\lambda=\gamma^{-2}$. The lines have the required conjugate-duality sign by base restriction. They are distinct at infinity, making the list elliptic and ruling out global self-translation. The standard compact weights are $\rho_n$, so the compact member is trivial.

Here is a check of the two globalization arguments in [Odd Fields §§2–3](https://github.com/jawest/langlands-atg/blob/0c8b23919c5c9e4531dd9ba7dc59359bdd318d50/research/reductive-reciprocity/FIELD-CUT-SU-FIELDS-REFEREE.md) and [Even Fields §§2–3](https://github.com/jawest/langlands-atg/blob/0c8b23919c5c9e4531dd9ba7dc59359bdd318d50/research/reductive-reciprocity/FIELD-CUT-SU-EVEN-FIELDS.md).

1. At exceptional nonsplit finite places one can arrange ratio order $>n$, including places of negative sign. Extend the required base character by locally compact abelian character extension. Its square factors through the compact profinite torus by Hilbert 90 and has finite image. A deep logarithm subgroup and character extension give twists of arbitrarily large order, also at dyadic places. At other nonsplit primes start unramified. At split places start trivial on units and the diagonal base.
2. On the open idèle subgroup given by those prescriptions and full infinite factors, the rational intersection consists of $x$ with equal paired split valuations. Then $q(x)$ is a unit of modulus one everywhere at infinity, hence a root of unity. Conversely rational Hilbert 90 realizes every such root. The defect factors through $\mu(E)$ since the prescribed base product kills $F^\times$. A large inert place $a$ outside the exceptions corrects that defect through $q$. Indeed reduction embeds $\mu(E)$ into the cyclic residue norm-one group of order $Q_a+1$ and the number of extensions of a prescribed character is $(Q_a+1)/|\mu(E)|$, while the number of characters of order $\le2n$ is bounded independently of $a$. The ratio still has order $>n$. Extension across the remaining finite class quotient is possible by divisibility of the circle. Testing only global units of $E$ instead of the rational intersection would leave a genuine logical gap.
3. Include in the protected split places $B$ generators of the finite torus valuation quotient. This quotient is finite by the ideal class group bound on split divisors and the principal map $q$. For $U_B$ consisting of full archimedean and $B$-factors and maximal compact subgroups elsewhere, $T(\mathbb A_F)=T(F)U_B$. The group $D_B=T(F)\cap U_B$ is finitely generated by valuations with kernel $\mu(E)$. With $N=n$ in odd rank and $2n$ in even rank, take the field $E(\mu_N,D_B^{1/N})$. It is Galois over $F$ since $c$ inverts $D_B$. Every radical and all its conjugates have absolute value one, so complex conjugation is central. Chebotarev gives positive density for this element after the finite exclusions. At each selected prime the radicals reduce into the norm-one group, so a residue character of exact order $N$ kills $D_B$ and extends trivially on all other factors of $U_B$. This protects the entire split groups including uniformizers. Use the product of the selected increments. The even unsquared order $2n$ gives exact order $n$ after squaring. Triviality of the product of the global lines is a separate consequence of symmetry of exponents.
4. In odd rank rescale the form by the inverse of its signed determinant. This leaves the matrix groups unchanged and gives positive pure sign everywhere. In even rank $n=2h$ retain $\Delta=(-1)^h\det V$. The scalar bit at a nonsplit place is given by $\omega_v(\Delta)$ in signs. Both compact signatures have scalar sign $(-1)^h$. The global product is one. Use coherent Whittaker data, transporting the compact bits into global line order. At $a$ the lines are distinct with trivial translation stabilizer. The sum of all other fixed bit vectors is an admissible bit vector there by the scalar product identity. Taking that vector makes the target zero for all $S$. Here every bit on a repeated type must be repeated on **each** global position of that type by the orthogonal determinant map. At a good inert scalar list take the spherical zero bit. In even dimension relevance alone would not force zero.

The needed sources are [Chen–Zou, JEMS 27, Cases U0/U1, Theorems 2.1 and 2.6, (2.5), Remark 2.5](https://ems.press/content/serial-article-files/51452?nt=1#page=7), [local Theorems 2.5.1(2),(5),(9), 2.5.5](https://arxiv.org/pdf/2008.01771#page=6), [Propositions 7.2.3 and 7.3.1](https://arxiv.org/pdf/2008.01771#page=30) and [Ichino §§5.2–5.3.1](https://arxiv.org/pdf/2002.09148#page=12). In particular the local twist assertion uses the actual identification of enhancements, including on the negative space. In the real positive ordering the minus bits alternate starting at zero, and the negative signature complements them. The generic theorem is for generic **parameters**, without a global Whittaker hypothesis on the compact member. I take the published statements with the quasi-split dependencies discussed on [p. 4771](https://ems.press/content/serial-article-files/51452?nt=1#page=3). This review does not independently establish stabilization. The result concerns Hermitian spaces, not division algebras with involution.

## 2. Local tests, including center and split torsion

At a selected inert prime $\lambda_v$ has exact order $n$ on units. All $n$ types are different and any translation must send the first type to one of them. Hence the translating group is exactly the cyclic order-$n$ group. The selected scalar condition gives the even words $W\subset\mathbf F_2^n$. Twisting rotates their bits. At the fixed exceptional nonsplit places a proper interval has no preserving translation. At a split prime with ratio order $l<\infty$ the list consists of complete cycles plus a consecutive remainder, so the stabilizer has order $l$ if $l\mid n$ and one otherwise. Infinite ratio order gives one. In particular **cyclic** does not mean trivial or nontrivial only finitely often. See the split-torsion example in [Even CM Referee §6](https://github.com/jawest/langlands-atg/blob/0c8b23919c5c9e4531dd9ba7dc59359bdd318d50/research/reductive-reciprocity/FIELD-CUT-EVEN-CM-REFEREE.md).

For an irreducible upstairs representation the bounded commutant of $H_v$ equals that of scalars times $H_v$. The quotient $T_v/T_v^n$ is finite by the local unit filtration, also for residue characteristic dividing $n$. Fourier decomposition of the commutant under this quotient gives a line per actual self-twist by Schur. A generating unitary intertwiner of a cyclic stabilizer can be rescaled to its group order. Its powers span, giving a commutative algebra of dimension the stabilizer order. Thus there are $n/l(O)$ inequivalent constituents for a selected orbit of size $l(O)$, each once. Two restrictions sharing a constituent differ upstairs by a determinant twist: first align the scalar characters by extending their quotient through powering, possible by agreement on $T_v[n]$, then take a nonzero Fourier component of an intertwiner. Distinct selected orbits are therefore disjoint. Temperedness follows by restriction to the open finite-index scalar times derived subgroup modulo center.

At good split primes the derived hyperspecial line is unique: a nontrivial determinant-unit eigencharacter on that invariant space would give a spherical ramified twist after cancellation, contrary to unramified standard inertia. The trivial eigenspace is already the usual one line. For the restricted tensor choose this spherical tail. The intersection of the local isotypic projections equals the desired tensor by approximation with vectors supported on finite blocks with the reference tail. Slicing an extra embedding against complementary vectors places its image in the same intersection, ruling out an extra copy. Compression to finite blocks shows irreducibility. This handles even infinitely many local splittings.

At a selected prime the analogous determinant argument would give a spherical upstairs twist from a downstairs hyperspecial vector, impossible since the inertia ratios persist under twisting. To make the word “spherical” unambiguous use the chosen integral hyperspecial. The argument also works with a different hyperspecial: on the unramified unitary space use its corresponding integral vertex, where the scalar product of the derived model and the unramified center extends the vertex to the full group. More explicitly the selected primes avoid $n$, so one can take the smooth reductive quotient of the hyperspecial derived model times the integral norm-one torus by their common finite étale central $n$-torsion. This is a reductive integral model of $G$, with derived model the given one and determinant quotient the integral torus. Surjectivity on integral points follows by Lang over the residue field and smooth lifting. Hence the determinant eigencharacter can be cancelled there as well.

**Center of absent tensors.** Here is a way to avoid inferring a global central character from a nonexistent eigenfunction. The all-zero selected word occurs upstairs by the product rule. Its global central character is trivial: at every split place the standard determinant is one and pullback by $q$ gives a Hecke character trivial at split places. The omitted inert Euler factors have squared norms and the ramified set is finite, so comparison with the Dedekind zeta pole forces triviality. For each selected local bit insert it at two different selected primes with identical global indexing, leaving the others zero. This word too occurs and has trivial central character by the same argument. Every individual local option, including every summand of a restriction, is thus covered **without changing the parameter**, since $k\ge2$. Nonsplit factors outside $S$ were already covered. This proves the adelic central assertion for all combinations.

## 3. Why the formula exhausts the full space

There are two dangers here. Restriction of arbitrary $L^2$ representatives to a measure-zero fibre is undefined. Also, the absence of a second global self-translation does not on its own exclude other supports.

**Actual embeddings.** Use continuous vectors of finite real type and finite level. With probability measures, integrate $f(hd(x))\overline{g(hd(x))}$ over $[H]$, where $d$ is the determinant section on an orthogonal coordinate and brackets denote rational left quotients. This is a continuous function on $[T]$ by rational conjugation. Its Fourier coefficients are the upstairs inner products against automorphic determinant twists by probability disintegration. There are only finitely many terms by finite level and compact real type. Between members of the fixed list a contributing character must preserve the list globally by good-place comparison and uniqueness of isobaric decomposition for characters. No nonidentity translation preserves the interval at infinity. More precisely any global translator is a ratio of two lines, hence a power of the infinite-order $\lambda$, and the interval forces that power to be zero. Hilbert 90 kills the determinant character. Evaluation at one therefore gives isometric embeddings with orthogonal images for different admitted words.

For an arbitrary upstairs irreducible the same Fourier argument gives bounded restriction by finiteness of automorphic self-twists ([Labesse–Schwermer, Lemma 5.1.1](https://arxiv.org/pdf/1812.03033v2#page=10)). Restrictions span densely: extend continuous functions from the closed fibre, approximate by compact-type and finite-level projections and use finite dimensionality there. Thus any missing orthogonal copy would receive a nonzero intertwiner from another upstairs restriction and force overlap locally everywhere. This uses the **whole** upstairs space. One central character cannot simply be stipulated in even rank, as shown in [Defect Classification §3](https://github.com/jawest/langlands-atg/blob/0c8b23919c5c9e4531dd9ba7dc59359bdd318d50/research/reductive-reciprocity/FIELD-CUT-UNITARY-DEFECT-CLASSIFICATION.md).

**Independent exhaustion check.** By Chen–Zou Theorem 2.1 a competitor has a weak support. At good split places its Satake list is the model up to a scalar by local overlap. Longer Arthur lengths force unequal absolute values and are impossible. Thus its support $\Sigma$ consists of distinct unitary cuspidal blocks. At good inert places the spherical-to-spherical determinant twist is trivial. Indeed a spherical representation is supported on unramified torus data, and twisting to another such representation preserves that property by uniqueness of cuspidal support. On one hyperbolic diagonal pair integral determinants already surject onto the unramified norm-one group by unit Hilbert 90.

Consequently the complete off-bad Euler factors of the ordinary product $L^D(s,\Sigma\times\Sigma^\vee)$ agree with those of the model. Hecke nonvanishing gives pole order $n$ at one. This is at most the number of blocks by [Cogdell, Lecture 4, Theorem 4.2, p. 48](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48), since deleting finitely many local factors cannot increase pole order. Thus all blocks are lines. Now use the paper's shifted product with $\lambda^{-1}$. Its order $n-1$ is the number of consecutive matches. The directed graph has indegree and outdegree at most one and no cycle, so is a single path. This two-product argument tests separately the block and translation implications. The paper's single shifted product also suffices by the same bound. Individual lines have the required base parity, so the common translation kills base idèles and descends via $q$. Removing this automorphic determinant twist leaves restricted functions unchanged. The generic product rule and local overlap now account for every copy. Both groups have compact quotients and no proper rational parabolics, so there is no residual correction.

**Arithmetic check.** Use the avatar $\chi$ of $\lambda$ at any coefficient prime. It is algebraic in the Hecke sense, anticyclotomic and infinite. A split prime giving a nontorsion value exists, for example an absolute degree-one prime outside the exceptional set: after passing to a principal ideal power exactly one embedding contributes a nonzero valuation to the angular monomial at a chosen realization. Do not demand nontorsion at every split place. On $\Gamma_E$ take $[\mathrm{diag}(\chi^j)]$ and send a complex conjugation to pure inverse transpose. This is a section in the unpinned coordinates. Cofinite split tests suffice by Chebotarev over $E$ since inert norms are squares. One projection suffices for sections. The adjoint composition factors of a competitor are characters, so the derived group acts in a common upper unitriangular group in the adjoint representation. Its closure is projectively unipotent. On successive fixed-space quotients for its unipotent lift the graded image commutes projectively, so a regular progression with no scalar symmetry forces diagonality. Refining and normalizing triangular lifts gives characters whose ratios are powers of $\chi$ by the adjoint factors. At the nontorsion test the full projective spectrum identifies one translated interval. The outside relation identifies the inverse characters in identical flag order, since a discrepancy character translating this interval must be trivial. Thus transported dual suffixes are complementary to preceding prefixes by their disjoint composition factors, splitting the flag. The remaining diagonal coset matrix is removed by diagonal squares. This is the singleton of [Opposite Flags §§1–2](https://github.com/jawest/langlands-atg/blob/0c8b23919c5c9e4531dd9ba7dc59359bdd318d50/research/reductive-reciprocity/FIELD-CUT-OPPOSITE-FLAGS.md), independent of the spectral calculation. It neither predicts the multiplicity from the naked section nor promotes an absent tensor to an automorphic object.

## 4. Counts under the same list

Let $T_0$ denote rotation on $W$, the even binary words of length $n$. For each fixed restricted tensor the proved count is
$$
 m(O_1,\ldots,O_k)=
 \#\{x_i\in O_i:\ \sum_i x_i=0\}.                                  \tag{1}
$$
The product of the numbers $n/|O_i|$ counts different tensors realizing that orbit tuple. It does not weight (1). Simultaneous rotation acts with orbit size $\mathrm{lcm}_i|O_i|$ on each solution. Hence multiplicity one requires all singleton orbits. Their parity condition gives exactly $n^k$ such tensors in odd dimension and $2^{k-1}n^k$ in even dimension. One adjacent-pair orbit and zeros gives absence. The bound $kn^{k-1}$ for the number absent is attained in dimension three.

For even lengths the all-edge count follows from the two constant vectors in the kernel of the cycle boundary. At odd lengths a distance-two pair imposes a two-edge preimage or its complement. In dimension four there are only two distinct such pairs, even though the period-two label has two local constituents. This gives exactly the paper's $M_n(k)$. At three the choices per slot have sizes $3$ (zero alternatives) and $1$ (edge alternative), the nonzero characters of the binary plane sum to $-1$ on edges, and the count with $s$ edge slots is $(3^s+3(-1)^s)/4$. For an odd prime the total-copy formula follows by Fourier transforming the weight function $1+(n-1)1_{\{0\}}$ on $W$. More generally the exact total for any $n$ is
$$
 \frac1{|W|}\sum_{\xi\in\widehat W}
 \left(\sum_{j=0}^{n-1}|\ker(T_0^j-1)|\,
              1_{\xi|_{\ker(T_0^j-1)}=1}\right)^k ,
$$
since a word has weight equal to the number of rotations fixing it. All kernels are inside $W$. This also explains why a prime-rank expression cannot be naively extrapolated.

## 5. Sharp leading constants with the parameter and outside tensor fixed

This section concerns the **same cyclic order and target zero** of (1). The comparison with [Maximum, §§3–4](https://github.com/jawest/langlands-atg/blob/0c8b23919c5c9e4531dd9ba7dc59359bdd318d50/research/reductive-reciprocity/FIELD-CUT-SU-MAXIMUM.md) matters: there one may change finite orders independently; its odd-rank concentration argument suggests examining the affine span here. The even-rank loss below concerns an actual constraint on the available letters.

Write $A_n(k)$ here for the largest individual multiplicity in (1) only. For each full orbit $O$ of length $n$ put
$$
 D(O)=\langle x+y:x,y\in O\rangle,\qquad
 r=\min_{|O|=n}\dim D(O).
$$
Call the minimum attained through zero if some minimizer satisfies $O\subset D(O)$. Then as $k$ tends to infinity on the indicated parity,
$$
 \frac{A_n(k)}{n^k} =
 2^{-r}
 \begin{cases}
  1 & k\text{ even or the minimum is attained through zero},\\
  1/2 & k\text{ odd otherwise}
 \end{cases}
 +O_n(\rho_n^k),\qquad 0<\rho_n<1.                                 \tag{2}
$$
At every even $k$ an exact maximizer is a repeated single orbit, though it need not be the same maximizer for all lengths. Indeed apply Hölder to the Fourier evaluation of (1) with absolute values. At even $k$ the resulting single-orbit absolute moments are exactly the return counts.

**Proof of (2).** A sum of $j$ independent uniform letters of the same orbit $O$, based at $b\in O$, is uniform up to exponentially small error on $jb+D(O)$. Fourier characters constant on $O$ give this uniform law and all others have normalized absolute average at most $1-2/|O|$. Thus repeating a minimizer gives the leading bound for even $k$ or a minimizer through zero. For an upper bound, normalize (1) by $n^k$: it is the return probability times $\prod_i |O_i|/n$. If at least half the slots are short, this is at most $2^{-k/2}$. Otherwise one full orbit repeats at least $k/(2h)$ times for the fixed number $h$ of full orbits. Condition on all other slots and use the uniform estimate. This gives the first upper bound and already saves half if the repeated dimension exceeds $r$ or any slot is short.

For the remaining odd case fix the repeated minimizer $O$, write $D=D(O)$, and assume every slot is full. If some orbit projects nontrivially in the sense of **more than one point** in $W/D$, its projected distribution is uniform on at least two points by rotation equivariance. The probability of hitting the required projected value is then at most $1/2$, as desired. Otherwise every slot projects to a fixed point of rotation. On $W/D$ this fixed space has dimension at most one: $W$ is the cyclic module generated by one adjacent pair, hence every quotient is cyclic over $\mathbf F_2[X]$, and the kernel of $X-1$ has dimension at most one. No full orbit lies in $D$, since such an orbit has difference space contained in $D$, hence equal by minimality, contradicting the assumed failure through zero. Therefore all projected points equal the same nonzero fixed point and their odd sum cannot vanish.

For attainment in this last case take $k-1$ copies of $O$ and the orbit of $u=(1+T_0)b$ in $D$. If $u$ has period $l$, then $(1+T_0^l)b$ is constant, hence $T_0^{2l}b=b$. Its period thus forces $n\mid 2l$, and $l<n$ by the preceding paragraph. So $l=n/2$. The last letter costs exactly half and the other sum tends exponentially to the uniform distribution on $D$. This proves (2). ∎

For $n=2^a\ge4$ the cyclic module $W$ is $\mathbf F_2[X]/(X+1)^{n-1}$. A vector of cyclic span dimension $d$ has period the least power of two at least $d$ by Frobenius. Its difference span has dimension $d-1$ and never contains the generator. Thus $r=n/2$ and the odd half loss is forced. At $n=8$ the leading constants are $1/16,1/32$ versus the draft's $1/64,1/64$. Already four copies of the orbit of $00001111$ give 320, whereas edges give 176. At $n=7$ the orbit of the mask 23 is the seven nonzero vectors of a three-space. Three such slots give 42 versus 14 in the displayed construction. These improvements change no Hecke character. They do not contradict the draft, which expressly disclaims optimality.

## 6. Prior results and a defensible comparison

I would not advertise this as the first unbounded multiplicity on simply connected groups, the first mechanism from enhancement dimensions or the first multiplicity formula in type A. Here are the closest direct checks I could make.

* [Gan, *Multiplicities of cusp forms*, Theorem 1.1, pp. 186–187](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1338-18.pdf#page=2) reports the joint Gan–Gurevich–Jiang construction for split $G_2$. For $s\ge2$ it gives residual multiplicity one and discrete multiplicity at least $(2^s+2(-1)^s)/6$. Subtraction already gives unbounded **cuspidal** multiplicity on one fixed simply connected absolute type with trivial center. The local representations are explicitly non-tempered. This theorem is a lower bound, not by itself an exact cuspidal count.
* [Takanashi, *Endoscopic description of the local Langlands correspondence for $G_2$*, v5, Introduction, Theorem 0.2 and §32 Theorem 32.1](https://arxiv.org/pdf/2609.19439v5) states an exact discrete invariant average on the split group for cuspidal $PGL_3$ input and explicitly reports unbounded multiplicity in tempered packets. Retain the assumption in the introduction on the twisted weighted fundamental lemma for the relevant twisted $PGSO_8$ Levi data. This is a preprint comparison. In the self-dual case $s>0$ standard $S_3$ factors and trivial remaining factors would give $(2^s+2(-1)^s)/6$ by the traces $2,0,-1$. That numerical test is not a globalization argument. In particular the paper defines $G_2$ to be split. At a real place a tempered parameter factoring through this $SL_3(\mathbf C)$ has positive-dimensional centralizer: a semisimple three-dimensional representation of $W_{\mathbf R}$ is reducible by the abelian index-two subgroup, and determinant-one block scalars give a torus. Thus this route does not simply furnish a discrete compact real member by changing the inner form.
* [Anandavardhanan–Matringe, §§9.1–9.2, Propositions 9.2–9.3](https://arxiv.org/pdf/2010.05678v2#page=27) give an exact type-A comparison. Their Heisenberg examples have exact multiplicity $\prod_i(p_i-1)$ under their stated extension hypotheses. It depends there on the rank data. A split $SL_n$ packet coming from a cuspidal $GL_n$ lift and multiple weak twist classes is a different situation. Here the standard transfer is an isobaric sum of characters and there is just one aligned support. A proposed bound on the number of inequivalent linear lifts would leave (1) unbounded.
* [Labesse–Schwermer, §§5.2–5.4](https://arxiv.org/pdf/1812.03033v2#page=11) already supply the central-morphism restriction framework. See in particular Theorems 5.2.1–2, Proposition 5.3.3, Theorem 5.3.4 and Remarks 5.3.5 on the distinction between automorphic and merely adelic twists. Their displayed final Theorem 5.4.1 assumes quasi-split groups and generic cuspidal representations, unavailable at compact infinity. It would be unsafe to cite it directly. The compact Fourier proof and full-unitary classification explain why a very similar count is available here. 
* [Kaletha, §§5.2–5.3, Conjecture H](https://www.math.uni-bonn.de/people/kaletha/llcnqs.pdf#page=33) predicts a sum of invariant dimensions over compatible generic parameters under the Hasse principle. Even one contribution need not equal one. For this experiment the global projective centralizer is $\{\pm1\}^n/\{\pm I\}$ by regularity and inverse transpose. On the sign cover a selected orbit has trace $\sum_{x\in O}\prod_j s_j^{x_j}$, obtained by extending a sign character to its rotation stabilizer and inducing. Fixed factors multiply to the trivial character by the chosen target. Averaging gives exactly (1), including zero. This is a consistency check, without a canonical identification of arbitrary refined local enhancements or an appeal to Conjecture H.

The narrow contribution supported by this review is an explicit simultaneous zero, one and exponentially large **exact** count for each of these definite special unitary groups over arbitrary CM pairs, with fixed trivial infinity and center, and a single regular line list for each experiment. The mechanism is already suggested by restriction theory and full-unitary packets. I did not find this conjunction of quantifiers stated in the sources checked. That is a limit of this comparison, not a priority determination. I have not independently established all endoscopic foundations or excluded other examples in the literature.

## 7. Reproducible finite tests

The following Python code enumerates orbits rather than counting rotations with repetition. It checks every tuple at rank three through four slots, verifies the dimension minima and compares different marks on the same parameter. The character sum uses one representative for each dual character of $W$.

~~~python
from collections import Counter
from itertools import product
from math import prod

def orbits(n):
    O=set()
    for x in range(1<<n):
        if x.bit_count()%2: continue
        O.add(tuple(sorted({((x<<j)|(x>>(n-j)))&((1<<n)-1) for j in range(n)})))
    return sorted(O)

def span(o):
    D={0}
    for x in o: D|={y^x^o[0] for y in D}
    return D

def stats(n):
    L=orbits(n)
    a,b,o=min((len(span(o)),int(o[0] not in span(o)),o)
              for o in L if len(o)==n)
    return sum(n//len(t) for t in L),a.bit_length()-1,b

def tr(o,u):
    return sum((-1)**((x&u).bit_count()) for x in o)

def multiplicity(n,oo):
    return sum(prod(tr(o,u) for o in oo) for u in range(1<<(n-1)))//(1<<(n-1))

for k,expected in [(2,(16,6,9,3,12)),(3,(64,27,27,6,60)),(4,(256,108,81,21,336))]:
    c=Counter()
    for oo in product(orbits(3),repeat=k):
        c[multiplicity(3,oo)]+=prod(3//len(o) for o in oo)
    assert (sum(c.values()),c[0],c[1],max(c),sum(x*y for x,y in c.items()))==expected

assert [stats(n) for n in range(3,9)]==[
    (4,2,0),(11,2,1),(8,4,0),(20,4,0),(16,3,0),(40,4,1)]
assert stats(12)==(224,4,1)
for n,w,k,expected in [(7,23,3,(14,42)),(8,15,4,(176,320)),(12,189,4,(408,1344))]:
    L=orbits(n)
    def letter(x): return next(o for o in L if x in o)
    basic=[letter(3)]*(k-1)+[letter(5 if k%2 else 3)]
    assert (multiplicity(n,basic),multiplicity(n,[letter(w)]*k))==expected
~~~

The tests are finite checks. Equation (2) is an asymptotic theorem for the full fixed-order experiment, and (1) is the spectral conclusion on the stated inputs.
