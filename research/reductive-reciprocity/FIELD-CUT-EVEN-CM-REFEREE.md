# Even special unitary multiplicities over CM pairs — referee report

**Decision.** Accept the main theorem of [Even Fields, revision 8356225](https://github.com/jawest/langlands-atg/blob/8356225a54070c44b0d7ae9a360d8f72e2a8069f/research/reductive-reciprocity/FIELD-CUT-SU-EVEN-FIELDS.md) on its stated unitary packet inputs, with clarifications below. I find no field, class-number, residual-characteristic or Hermitian discriminant exception to that conditional theorem. The endoscopic dependencies should remain visible. The scope is Hermitian spaces and individual adelic representations. An arbitrary division-algebra inner form, prescribed arbitrary local representations, and a claim of equal dimensions at every level are outside it.

There are two useful tests beyond the count in the manuscript. In rank four the exact answer for arbitrary mixtures of the two nonsingleton rotation orbits follows from a four-element subgroup. In rank six the prime 379 gives actual split torsion, even for a fixed pair of selected primes. The same example gives infinitely many such split places. Ignoring the distinction between the local stabilizer and the automorphic stabilizer would give wrong conclusions.

## 1. Result being certified and its inputs

Let $E/F$ be any CM quadratic pair, $d=[F:\mathbf Q]$, $n=2h\ge4$, $V$ an $n$-dimensional Hermitian space definite at every real place. Write $G=U(V)$, $H=SU(V)$, $T=U(1)$, $\omega=\omega_{E/F}$ and $Q(x)=x/x^c$. For any finite set of protected finite places the construction gives fixed data there and at auxiliary places and a positive-density supply of inert places. For every set of $k\ge2$ distinct selected places in the supply, a single tempered irreducible representation of $H(\mathbb A_F)$ with trivial center and trivial real type has cuspidal multiplicity
$$
 \begin{cases}
 C_n(k,0)&k\ \mathrm{even},\\
 d_n C_n(k-1,2)&k\ \mathrm{odd},
 \end{cases}
 \qquad d_4=2,\quad d_n=n\ (n\ge6),
$$
where
$$
 C_n(l,r)=l![z^l]\big((\sinh z)^r(\cosh z)^{n-r}
                  +(\sinh z)^{n-r}(\cosh z)^r\big).
$$
The tensor is spherical off the selected and a fixed finite set. The selected representations vary. There is a second rule fixing every previously selected representation along a nested sequence, with multiplicity $2^k$ at four and asymptotic $n^k/2^{n-2}$ at larger even ranks. Both groups are anisotropic over $F$ by definiteness, so the automorphic quotients are compact and the full discrete spectrum is cuspidal.

Here is the precise interface with the literature.

* [Chen–Zou, JEMS 27 (2025), §§2.1–2.3, especially (2.2), (2.5), Remark 2.5 and Theorems 2.1, 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=7), abbreviated CZ, supply weak elliptic support for every competitor and a multiplicity-free decomposition with trivial global character for a **generic elliptic parameter**. Case U0 is even-dimensional. Generic means that every Arthur length is one. The compact representation need not have a Whittaker model. Nothing here applies their generic decomposition to a competitor before excluding longer strings, and no invocation of their nongeneric Theorem 7.7 is needed.
* Use the finite correspondence normalized as in CZ and [Chen–Zou, Representation Theory 25, §§2.1–2.5, Theorem 2.5.1(2),(5),(9), Propositions 7.2.3 and 7.3.1](https://arxiv.org/pdf/2008.01771#page=30). It is for characteristic-zero local fields, including residue characteristic two. Proposition 7.2.3 retains the enhancement under the natural transport of summands for a determinant twist on either space. Proposition 7.3.1 changes it by $(-1)^{\dim\phi^a}$ on the component $a$ under the other Whittaker datum. Use one coherent datum as in CZ §3.5 and compatible spherical subgroups almost everywhere. At a split place use ordinary GL correspondence. For the real labels see [Ichino §§5.2–5.3.1](https://arxiv.org/pdf/2002.09148#page=13).
* These are theorem-level inputs, including their upstream dependencies. [CZ pp. 4771–72](https://ems.press/content/serial-article-files/51452?nt=1#page=3) explicitly discuss the local intertwining relation and twisted weighted fundamental lemma missing from the original quasi-split arguments. Compare the stated scopes of [Atobe et al.](https://arxiv.org/abs/2410.13504) and the [non-split weighted fundamental lemma preprint](https://arxiv.org/abs/2611.26750). I do not use the latter as an independently verified closure of every dependency. No December manuscript enters. The lower bound needs upstairs admission and the local rules. Exhaustion additionally needs weak support for competitors, the upper multiplicity bound and Rankin–Selberg theory.

## 2. Checking the global characters

Put $\Delta=(-1)^h\det V$. Include in $R$ every finite nonsplit ramified or negative place, every nonsplit place over $2n$, the protected nonsplit places and exceptional nonsplit places of the spherical normalization. At $v\in R$ extend $\omega_v$ to a unitary character of $E_v^\times$ by character extension from a closed subgroup. Its square factors through the profinite $T_v$, hence has finite image. Characters of arbitrarily large order exist on $T_v$ by the logarithm on a sufficiently small open subgroup and character extension. Thus the square can be made of order greater than $n$, including at dyadic places. At other inert places use the unramified character with uniformizer value $-1$. At split places impose triviality on both unit groups and the diagonal base. At infinity prescribe $z/|z|$ at each chosen CM embedding.

The subgroup of the idèles on which these prescriptions are defined is open. Its rational intersection modulo $F^\times$ maps by $Q$ isomorphically onto $\mu(E)$. Indeed equal paired valuations give a unit of absolute value one at every embedding and Hilbert 90 gives surjectivity, since a preimage of a root of unity automatically has equal paired valuations. The product kills $F^\times$ by reciprocity. This quotient check handles also the possible unit index two.

At a sufficiently large fresh inert prime $a$, reduction embeds $\mu(E)$ in the cyclic norm-one group of size $q_a+1$ and maps $T_a$ onto that group. Choose an inverse to the defect there of order greater than $2n$. There are $(q_a+1)/|\mu(E)|$ extensions and only boundedly many characters of order at most $2n$. Multiply through $Q$ at $a$. The corrected character extends trivially on $E^\times$ and then to the idèles since the remaining quotient is a quotient of the ideal class group and circle roots exist. This gives $\gamma_0$ restricting to $\omega$ and unramified at all split places. The square at $a$ has order greater than $n$.

To protect split uniformizers as well as units choose a finite split set $B$ containing the protected split places such that
$$
 U_B=T_\infty\prod_{v\in B}T_v\prod_{v<\infty,\ v\notin B}K_v,\qquad
 T(\mathbb A_F)=T(F)U_B ,
$$
with $K_v$ maximal compact. The initial quotient is compact discrete by anisotropy and is generated by split valuation coordinates. The group $D_B=T(F)\cap U_B$ is finitely generated, by its finitely many valuations and finite unit kernel. The extension
$$
              E(\mu_{2n},D_B^{1/(2n)})/F
$$
is finite Galois since conjugation inverts $D_B$. Chebotarev for the class of complex conjugation gives positive density after deleting all bad places. Choose a prime upstairs with that exact Frobenius. Each chosen root has modulus one, so reduction satisfies $y^q=y^{-1}$. Thus $2n\mid q+1$ and $D_B$ reduces to $2n$th powers **inside the norm-one group**. Any residue character of exact order $2n$ at this place, trivial on the other factors of $U_B$, therefore extends by one on $T(F)$ to $\xi_p$ of order $2n$. This uses the full group at every other nonsplit place. On split groups outside $B$ only units are guaranteed fixed.

Set
$$
 \gamma=\gamma_0\prod_{p\in S}(\xi_p\circ Q),\qquad
 \lambda=\gamma^{-2},\qquad L_j=\gamma^{n-1-2j}=L_0\lambda^j
 \quad(0\le j<n).
$$
The character $\lambda$ has infinite order globally by infinity, order $n$ at selected places, order greater than $n$ at $R\cup\{a\}$, and is trivial at all other nonsplit finite places. Each $L_j$ restricts to $\omega$, so is conjugate-symplectic as required by CZ (2.2). Their product is one. This verifies the central normalization at the level of standard data.

## 3. Relevance and the target

Write $(-1)^{s_v}=\omega_v(\Delta)$. The real sign is $(-1)^h$ for either definite signature, and the finite signs sum in bits to $dh$ modulo two. At a nonsplit finite place each distinct line gives one orthogonal multiplicity space. On restriction of an enhancement to the global generators, its determinant bit repeats on each position of that line. The scalar evaluates by the sum of these position bits, including repetitions. Precisely the vectors with sum $s_v$ are relevant, subject to these equalities. In particular the scalar parameter of even multiplicity is **impossible** on the negative space. This explains the need for distinct auxiliary lines there. At an unselected good inert place the two local labels of the scalar parameter both have positive relevance. Use the spherical zero label for the coherent datum.

At infinity the descending half-exponents are $\rho_n$. The compact member is trivial and its label has $h$ minus positions by the alternating real rule. The actual sum $t_\infty$ can be used without assuming all real normalizations agree. Choose labels $b_v$ of parity $s_v$ at $R$. For any desired even bit vector $u$ the auxiliary place $a$ can carry
$$
                  b_a=u+t_\infty+\sum_{v\in R} b_v .
$$
It has even parity. This gives a fixed auxiliary representation, since all later increments vanish there. A datum change complements all bits at a distinct-line place, and changes the one local bit at a repeated scalar place, whose pullback then changes every position. Numerical labels must be transported. No permutation sign occurs for a determinant twist with the datum fixed.

Let $O_p$ be a rotation orbit of even vectors at each selected place. By CZ the number of admitted *upstairs* tensors for those local choices is
$$
                     M=\#\{(x_p)\in\prod O_p:\ \sum x_p=u\}.       \tag{1}
$$
The scalar condition is already built in. Testing the trivial character tests every global generator, not equality modulo a simultaneous complement of the label vector.

An occurring tensor has trivial scalar action. Its central character pulled back by $Q$ agrees with $\prod L_j$ at almost all split places by GL and at good inert places by sphericity. Hecke character uniqueness and idèlic Hilbert 90 finish the proof. For an unadmitted local choice one may add a fresh selected place carrying the compensating even vector. This preserves every previous nonsplit component, while the split central claim follows directly from the local product. In particular absence in (1) is meaningful even for a centrally trivial candidate.

An independent failure test is the tame orbit at $q=3,n=4$. For a length-$n$ orbit $D\lambda^j$ on units with $\lambda=\mu\circ Q$ and $\mu$ of order $n$ prime to the residue characteristic, the first line descends on units through $Q$ at an unramified inert place. Its $n$th power kills $T_v[n]$. The central contribution there is $\mu^{n(n-1)/2}=\mu^{n/2}$. For $n\mid q+1$ this quadratic character kills the order-$n$ subgroup exactly when $2n\mid q+1$. At $q=3$ it does not. A Chebotarev choice enforcing only divisibility by $n$ would be insufficient.

## 4. From words to individual automorphic copies

Here is a proof using the full scalar spectrum. This avoids any local-global principle for even powers.

**Local restriction.** The quotient $G_v/(Z_G(F_v)H_v)=T_v/T_v^n$ is finite by local units and trivial at real places. The bounded commutant of the restriction decomposes under this abelian quotient into twist intertwining spaces, each one-dimensional for a self-twist and zero otherwise by Schur. For cyclic self-twists of order $r$ the powers of a generator, normalized to have $r$th power one, span it. Thus restriction has $r$ inequivalent constituents of multiplicity one. If two restrictions overlap, agreement on $T_v[n]$ lets one align scalar characters by factoring the ratio through $T_v^n$ and extending to $T_v$. The same finite-quotient decomposition on the resulting intertwiner space forces local determinant equivalence.

Every preserving translation of the standard list is a power of its ratio by following the first line. An interval shorter than the order of the ratio has a unique first point with predecessor outside it. Thus at $R\cup\{a\}$ the stabilizer is trivial, as it is for a scalar list. At selected places the list stabilizer is cyclic of order $n$, acting by label rotation. A **member** has stabilizer $n/|O_p|$. Hence every member of an orbit has exactly the same restricted representation and each chosen constituent occurs once. At a split place of ratio order $l<\infty$, the multiset consists of full cycles and a remainder of length $n\bmod l$. Its stabilizer has order $l$ if $l\mid n$, otherwise one. Infinite order gives one. In every case the group is cyclic. This proof does not extend arbitrary wild restriction theorems beyond their hypotheses. Compare [Adler–Prasad, Theorem 9(b)](https://arxiv.org/pdf/1806.03635v3#page=8), whose general sufficient conditions include residue characteristic prime to $n$ or the base $\mathbf Q_p$ for odd $p$.

At split places the unique standard spherical constituent is well defined. The $SL_n(\mathcal O_v)$-fixed space decomposes under determinant units. A nontrivial character there would give a spherical ramified twist of an unramified GL representation, impossible by the standard inertia parameter. The trivial character space is the single GL spherical line. Even with infinitely many split stabilizers the restricted tensor product therefore decomposes by picking one constituent at every place, with the standard tail. Indeed finite deviations of elementary tensors span densely, different choices are orthogonal, and the commutant on each chosen product is scalar by compression to finite blocks. Every such tensor occurs abstractly once. Temperedness passes by finite-index restriction to scalar times derived group and the finite central covering by $T_v\times H_v$, using bounded local parameters.

**Automorphic restriction.** Write $[J]=J(F)\backslash J(\mathbb A_F)$ with probability measure. Orthogonal coordinates give the rational determinant section $s(z)=\mathrm{diag}(z,1,\ldots,1)$. For continuous finite-level and real-type-finite vectors $f,g$ upstairs, integrate $f(xs(z))\overline{g(xs(z))}$ over $[H]$. This gives a function on $[T]$ by rational conjugation. Its mean is the upstairs inner product by right invariance under the kernel and section. Its Fourier series is finite by the fixed finite level and compact real types. Inversion at one, with $R$ denoting restriction, gives
$$
 \langle Rf,Rg\rangle
       =\sum_{\eta\in\widehat{[T]}}\langle f,(\eta\circ\det)g\rangle .
                                                        \tag{2}
$$
For two counted words, a nonzero term requires agreement of their global standard lists up to $\eta\circ Q$ by unramified comparison and isobaric uniqueness. For character lists this also follows by twisting to isolate one character and testing the pole at one. A translation preserving our finite interval of powers of an infinite-order character is trivial. Hence $\eta=1$. Equation (2) is isometric on each admitted copy and gives orthogonality between distinct words. In general, on a full isotypic summand the squared restriction operator is the size of the automorphic self-twist group times the projection onto its actual multiplier invariants. The proof here kills that group, even when many local self-twists exist.

For exhaustion the fibre $[H]$ is compact and embedded. Tietze extension followed by finite-level and compact real Peter–Weyl approximation gives density of restrictions of algebraic spectral sums, as each fixed level and finite real type range has finite dimension. On each upstairs copy restriction extends boundedly by (2) and finiteness of its automorphic self-twists [Labesse–Schwermer, Lemma 5.1.1](https://arxiv.org/pdf/1812.03033v2#page=10). A further orthogonal copy would have nonzero projection from some such restriction. Slicing the resulting nonzero bounded intertwiner on complementary factors gives local overlap everywhere.

**Competitor test.** Apply CZ Theorem 2.1. At good places the standard Satake lists over $E$ agree up to a common local scalar by local determinant equivalence. At inert good places a twist taking one spherical member to another is unramified by spherical cuspidal support, since the hyperbolic diagonal torus maps units onto $T_v$ by unit Hilbert 90. At split places this is immediate from inertia. A longer Arthur string is impossible even at one good split place, since two successive twists of any of its Satake eigenvalues would differ in absolute value while the whole given list is unitary. The competitor therefore has distinct unitary cusps $\Pi_i$, $1\le i\le r$, and the generic formula now applies.

Remove a common finite set $D$ of places of $E$. Cancelling the local scalars yields
$$
 \prod_{i,j} L^D(s,\Pi_i\times(\Pi_j^\vee\otimes\lambda^{-1}))
   =\prod_{a,b=0}^{n-1}L^D(s,\lambda^{a-b-1}).
$$
The right pole has order $n-1$ by Hecke nonvanishing and infinite order at infinity. Each left factor has at most a simple pole, requiring $\Pi_i=\Pi_j\otimes\lambda$ by the Rankin–Selberg pole theorem [Jacquet–Piatetski-Shapiro–Shalika, introduction](https://www.math.columbia.edu/~hj/Rankin%20Selberg%20convolutions.pdf#page=3), [Cogdell, Lecture 4, Theorem 4.2](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48). Removing factors cannot create poles. These arrows have in- and out-degree at most one and no cycles by central characters. Thus $n-1\le r-1\le n-1$, forcing one path of $n$ characters $M_0\lambda^j$. Conjugate-symplectic parity makes $M_0/L_0$ base-trivial, hence an automorphic character pulled back by $Q$. Untwist by it. Restrictions as functions do not change. The aligned support and the local orbit test now leave exactly the counted words. Multiplicity one upstairs and inside each abstract restriction finish the proof, including $M=0$.

**Fixed-center warning.** This last step is stronger than a bare assertion that the trivial upstairs center covers trivial downstream center. For $B'=[T]$, the extra obstruction is
$$
 B'[n]/\mathrm{im}T[n](\mathbb A_F)
       \simeq (T(F)\cap T(\mathbb A_F)^n)/T(F)^n,
$$
by taking the $n$th power of a representative. For instance, for $E=\mathbf Q(\sqrt{-17})$, $n=8$, $\alpha=(1+\sqrt{-17})/3$, the norm-one element $16/\alpha^8$ is everywhere locally but not globally an eighth power in $T$. Seek a root of 16 of norm two and divide by $\alpha$. At 2 use $1+i$ since $17$ is a dyadic square. At odd inert primes use $\sqrt2$ for $p\equiv1,7\bmod8$, $1+i$ for $3$, and $\sqrt{-2}$ for $5$. At the ramified prime 17 use $\sqrt2$, at infinity likewise, and at split primes take $(r,2/r)$ for a base eighth root of 16, available since one of $2,-1,-2$ is square. Globally none of $\sqrt2\,\mu_8$ lies in $E$. Thus a general fixed-center shortcut is unsafe. In this family the exhaustion proof starts with every center and proves each relevant orbit has a trivial-center representative. This is why the defect does not change (1).

For context [Labesse–Schwermer §§5.1–5.5](https://arxiv.org/pdf/1812.03033v2#page=10) treat central morphisms by induction in stages and distinguish automorphic from merely local twists. Their Theorem 5.4.1 assumes quasi-split groups and generic cuspidal representations, which cannot be used directly at compact infinity here. Their occurrence results alone do not calculate (1). The argument above makes no claim of priority.

## 5. Counting and stabilization

Use $u=0$, edges $E_j=e_j+e_{j+1}$ and distance-two letters $D_j=e_j+e_{j+2}$, indices cyclic. The edge boundary kernel has just the empty and full cycles. Given a preimage of weight $r$, complementary parity prescriptions for the edge usages give $C_n(l,r)$ by the exponential generating function. For even $k$ take edges only. For odd $k$ choose one distance-two slot. Each distinct letter in that slot is the sum of two successive edges, giving $d_n C_n(k-1,2)$. Equal pairs and one three-letter relation prove positivity for every allowed length. In particular there are only two distinct distance-two choices in rank four. Each of the two restricted constituents there has the stated multiplicity. One must neither count four rotations with repetition nor divide the answer between the constituents.

On matching parity the two extreme exponential terms give $n^l/2^{n-2}$ and all non-extreme terms are bounded in total by $O_n((n-4)^l)$ for $l>0$, since odd numbers of negative exponents cancel. This yields the claimed factor of two between the rank-four leading constants. To fix old selected members use two initial edges and then only distance-two letters. The latter span the dimension $n-2$ subspace $W$ of even sums separately on each index parity. With $\mathcal D$ the distinct distance-two set, binary character orthogonality gives
$$
 2^{2-n}\sum_{\chi\in\widehat W}
    \left(\sum_j\chi(E_j+E_0)\right)^2
    \left(\sum_{D\in\mathcal D}\chi(D)\right)^{k-2}.
$$
Only the trivial character gives $+d_n$ in the last sum. At $-d_n$ the edge signs alternate and the first sum vanishes. All other absolute bases are at most $d_n-2$. For odd length choose neighboring initial edges and their sum, then doubled letters. For even length choose equal initial edges then doubled letters.

**Sharper check at four.** The even vectors have just four rotation orbits, the singletons $0,\mathbf1$, the four edges, and the two diagonals. The edges fill the coset $E_0+W$ and $W$ has four elements. Absorb singleton shifts into the target $u'$. With $e\ge1$ edge slots and $b$ diagonal slots the exact answer is
$$
       \mathbf1_{\{u'\in eE_0+W\}}\,4^{e-1}2^b .
$$
Indeed all but one edge can be chosen freely and then the missing edge is uniquely determined. If $e=0,b>0$, write the target in the two diagonal basis vectors of $W$. It must belong to $W$ and the sum of those coefficients must be $b\bmod2$. Then the count is $2^{b-1}$, otherwise zero. With no varying letters use the indicator of $u'=0$. The nested two-edge rule gives $2^k$. Since the odd-index sum is constant on each orbit, adding one new slot without changing any old orbit or the target forces that sum to be zero for the new slot whenever both successive counts are positive. Hence eventually only orbits of size at most two can be added. This optimality is confined to the fixed-target single-addition model.

To stabilize every individual split place in a nested sequence, enlarge $B$ at stage $j$ by the first $j$ split places in an enumeration, imposing the corresponding larger radical field only on the new increments. The earlier characters remain unchanged. The prime supply at each stage lies inside the initial supply. This establishes pointwise eventual stability, without a density claim for the diagonal sequence or an automorphic infinite-level limit.

## 6. Split torsion and actual levels

In the manuscript's example $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $V=I_6$, the discriminants give trivial relative different. All finite signs are positive and the two aligned compact real patterns cancel. With both embeddings over the same $i$, the angles of $1+\zeta_{12}$ are $\pi/12,5\pi/12$. Its norm is one in absolute rational norm, $Q(1+\zeta_{12})=\zeta_{12}$, and the product of its phases is $i$. Thus the ninth power of the indicated faithful character of the order-48 torus at 47 corrects the defect by $-i$. It has order 16 and the ratio order is eight. The Minkowski bound is less than two, so split protection may be empty. At 431 and 719 the order-twelve characters kill $\mu_{12}$ since $144\mid p+1$. Use one place over each. Two disjoint triangles give the six nonzero letters in the two separate binary planes, so the complete distance-two count is $(6^k+6\cdot2^k+9(-2)^k)/16$. For this pair of places it equals six.

**Additional falsification test.** Put $K=\mathbf Q(\sqrt{-3})$ and $x=4+11\sqrt{-3}$. Its norm is $379$, prime and $7\bmod12$. This prime splits in $K$, stays inert in $F$ and in $\mathbf Q(i)$, and the place of $F$ splits in $E/F$. The ideal $(x)$ in $E$ is one prime of the pair, since the prime of $K$ above 379 is inert upon adjoining $i$. The two chosen infinite embeddings restrict oppositely on $K$, so the phase product of $x$ is one. On residue units the orders of $x/x^c$ at $47,431,719$ are respectively $12,36,60$. The order-16 correction at 47 takes order four on that element, while the order-twelve increments at 431 and 719 kill it, since the cyclic kernels have orders 36 and 60. These order calculations are unchanged by conjugating the residue embeddings.

Evaluating the principal idèle $x$ therefore shows that the unramified $\gamma$ on the chosen split factor has uniformizer value of order four. The inverse from the principal-idèle relation has the same order. Thus the local ratio has order two, and the local GL list consists of each of two distinct values repeated three times. There are two inequivalent local restricted constituents. **Each receives multiplicity six** with the other choices fixed, by (1)–(2). The proof applies to either choice at this single split place, even though the manuscript selects the standard spherical one.

There are infinitely many such places for this fixed tensor upstairs. In $K$ take prime ideals in the ray class of $(x)$ modulo $4\cdot47\cdot431\cdot719$. By ray class Chebotarev infinitely many have degree one, since higher-degree primes have density zero. A generator $x'$ can be chosen congruent to $x$ at the modulus by the ray condition. Its prime norm is $3\bmod4$ and $1\bmod3$ by splitting in $K$, so the same argument applies. Arbitrary finite deviations from the spherical choices remain allowed. Infinitely many simultaneous nonspherical deviations do not specify an ordinary smooth restricted product for the fixed integral structure.

**Level interpretation.** For any compact open $J\subset H(\mathbb A_{F,f})$ the contribution from a single such tensor $\sigma$ to trivial-real-type level dimension is $M\dim\sigma_f^J$. For the collection of all constituents of the same abstract restriction it is $M\dim(\pi_f|_{H(\mathbb A_{F,f})})^J$ for a representative upstairs word $\pi$, by multiplicity-free abstract restriction and the common orbit count. This includes arbitrary finite changes of split constituent. The fixed dimensions are finite by local admissibility and the unique spherical tail. It is not a formula for other packets at that level.

At 379 only one constituent has a standard hyperspecial fixed vector. The other has one at a conjugate hyperspecial obtained by $g=\mathrm{diag}(\varpi,1,\ldots,1)$: the normalized order-two unramified self-intertwiner fixes the standard line and negates its translate by $g$. Both are visible at the first principal level since that subgroup is contained in both hyperspecial groups. More generally the sum of their fixed dimensions at principal depth $r\ge1$ is
$$
 Q_0^{15(r-1)}\prod_{j=1}^6\frac{Q_0^j-1}{Q_0-1},
                   \qquad Q_0=379^2 .
$$
Indeed the GL representation is a unitary unramified principal series, irreducible by the unlinked singleton criterion [Zelevinsky §4](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf#page=20). Its restriction is the corresponding full $SL_6$ induction by determinant surjectivity on the Borel. The compact model counts full flags over the length-$r$ residue ring, with 15 free lower triangular coordinates per further lift. This last dimension is an aggregate. Individual dimensions at higher levels need separate intertwiner traces. At a selected inert place all restricted constituents have equal dimensions for principal levels normalized by the integral unitary group, since its determinant surjects onto the compact torus and conjugation permutes them transitively.

## 7. Independent checks

The supplied recursion passed. A separate Fourier check gives the following pairs of counts for the parity-dependent and fixed-old-member rules respectively.

| rank | $k=2$ | $k=3$ | $k=4$ | $k=5$ |
|---|---|---|---|---|
| 4 | 4, 4 | 8, 8 | 64, 16 | 128, 32 |
| 6 | 6, 6 | 12, 12 | 96, 96 | 480, 480 |
| 8 | 8, 8 | 16, 16 | 176, 96 | 640, 640 |

~~~python
def check(n,k):
    def orbit(s):
        return {(1<<i) ^ (1<<((i+s)%n)) for i in range(n)}
    def tr(O,t):
        return sum((-1)**((b&t).bit_count()) for b in O)
    E,D=orbit(1),orbit(2)
    A=[(tr(E,t),tr(D,t)) for t in range(1<<n)]
    return (sum(x**(k-k%2)*y**(k%2) for x,y in A)//(1<<n),
            sum(x**2*y**(k-2) for x,y in A)//(1<<n))

for n in (4,6,8):
    print(n,[check(n,k) for k in range(2,6)])

# (x/x^c)^m=1 iff x^m lies in the prime field
def order(q):
    a,b=1,0
    for m in range(1,q+2):
        a,b=(4*a-33*b)%q,(11*a+4*b)%q
        if b==0:
            return m
assert [order(q) for q in (47,431,719)]==[12,36,60]
assert 4**2+3*11**2==379 and all(379%j for j in range(2,20))
~~~

The numerical tests check arithmetic and counting only. The representation-theoretic conclusion rests on the explicit inputs in §1. The most important editorial clarifications are to retain the full-center exhaustion argument, specify the spherical tail at split places, and distinguish the two stabilization rules at four.
