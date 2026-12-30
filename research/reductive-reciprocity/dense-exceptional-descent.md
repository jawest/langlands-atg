# Dense exceptional parameters, small GL probes and the cost of approximate descent

**Result.** For a dense split $F_4$ parameter I obtain a zero-density obstruction to endoscopic realization and a fixed-level approximation theorem with an exact criterion for upgrading it to occurrence. The latter leaves one analytic lemma open. I do **not** obtain dense descent. Both arguments work for the other exceptional types. The first uses the joint compact-group theorem in the pinned GL package. The second examines the approximation mechanism in its split-group proof.

Two distinctions matter. A proper maximal-rank subgroup can meet **every** semisimple class. The obstruction below allows the Weyl conjugation to change at every prime and requires no Galois representation for the proposed source. Also, even normalized joint approximate eigenvectors with Haar-distributed mass can miss every fixed smooth test. I construct such vectors for **every** tempered sequence, with the level held fixed. This puts a restriction on which positivity estimates could possibly prove descent.

## 1. Inputs and normalization

Let $F$ be a number field, $G$ split of type $F_4$, $D=\widehat G$, and fix $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$. Let $\rho:\Gamma_F\to D(\overline{\mathbf Q}_\ell)$ be continuous with Zariski closure $D$, unramified almost everywhere and de Rham above $\ell$ in every algebraic representation. Assume regular Hodge cocharacters (no root pairing zero). In fact the proofs below need no regularity. Regularity in $D$ does not imply distinct weights in degree 26 or 52. Use geometric Frobenius, normalized induction and normalized Satake, and write $t_v=\iota\rho(\mathrm{Frob}_v)^{ss}$ up to conjugacy at good places. The assertions about occurrence concern the cofinite sequence, with no specification at the omitted places or infinity.

Here is precisely the **portion used** of the classical reading of [constantterm/gln at 9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451). References to the challenge are to interfaces, not a verification of their proofs.

* **W (weak).** Geometric semisimple GL representations correspond to $L$-algebraic isobaric sums, uniquely on both sides, with irreducible corresponding to cuspidal, matching eigenvalue multisets off a **finite** set. Use the rank-one normalization of class field theory. See [Matching and AdicReciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23713-L23730) and [Matches](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19499-L19502). We separate the stronger clauses even where packaged in one theorem.
* **R.** Unitary GL cuspidals are tempered, including at good finite places ([Ramanujan](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23632)). For every irreducible algebraic $B$ of $D$, $B\rho$ is irreducible by density and has trivial determinant by semisimplicity of $D$. W gives $\Pi_B$ with trivial central character (rank one and uniqueness), hence unitary. Distinct $B$ give distinct partners by density. R for the faithful 26 makes $t_v$ compact up to conjugacy, since its weights span the character lattice. For any fixed finite set of companions enlarge the exceptional set simultaneously.
* **T.** [Lifts, Operations, Squares and Commutes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean) and [Pairs, Local, Transfers and Attached](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean) give isobaric algebraic lifts, direct sums, duals, tensor products, the common-exponent law ($x\mapsto dx$ for a homogeneous degree $d$ lift, addition for products), square signs, and on the indicated arithmetic pairs compatibility with compositions and subquotients. They include holomorphic representations of the indicated L-groups, restriction/induction and transfer along L-homomorphisms **between products of restrictions of scalars of GL**, with composition and a cofinite characterization on isobaric families. The target quantifier in Transfers runs over other GL families. An inclusion $D\hookrightarrow GL_{26}$ has no reverse map in this assertion. Even a hypothetical algebraic retraction would induce a nonzero map $\mathfrak{sl}_{26}\to\mathfrak f_4$, impossible by simplicity and dimension.
* **WD.** [Compatibility, IsCompatible and Independence](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean) and [IsobaricReciprocityFor](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22476) give all finite places, including Grothendieck away from $\ell$ and Fontaine above it. For our globally semisimple inputs the statement is stronger than equality of Weil characters. IsoAfter with $u=1$ intertwines the Weil operators and $N$ simultaneously, and Frobenius semisimplicity is asserted. In particular one has the usual Frobenius-semisimplified comparison retaining $N$. Independence refers to partners of the same family. There are also Hodge–Tate and real conjugation comparisons. For example on a tensor product the operator is $N_1\otimes1+1\otimes N_2$. These are GL comparisons. They do not select an exceptional packet member or supply a global period.
* **J (joint law).** Use [SatoTate, Parameters, Sums and Distribution](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/SatoTate/Statement.lean#L45-L106), [its result](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L37664-L37670) and [the precise mean](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L25347-L25349). For a finite family of exponent-zero isobaric GL sums take unitary parameters of one common group. Their joint image is compact, a cuspidal coordinate acts irreducibly, and Frobenius images supply their simultaneous spectra cofinitely. Continuous class functions have Haar mean for
  $$M_X(f)=\frac1{\log X}\sum_{q_v\le X}\frac{\log q_v}{q_v}f(v).$$
  This is the weighting throughout. In the Untwisted case one also has natural equidistribution. A sufficient condition in Sums.joint is IsNormalised for every family, i.e. each constituent has trivial action of simultaneous positive real scalar matrices at infinity. Arbitrary unitary twists need not satisfy this. We use neither an independence assumption nor a rate in J.

The [split-group clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L37463-L37479) is discussed separately in §4. No conclusion here uses reverse exceptional functoriality.

## 2. What the invariant tensors buy

Put $V=V_{26}$ and $A=\mathrm{Ad}=V_{52}$. Subscripts below specify the constituents in these products. With Bourbaki numbering the degree 1053 here has label $(1,0,0,1)$. The identities are

$$
\begin{aligned}
S^2 V&=1+V+V_{324},&\quad \Lambda^2 V&=A+V_{273},\\
S^3 V&=1+V+V_{324}+V_{273}+V_{2652},&
\Lambda^2 A&=A+V_{1274},\\
V\otimes A&=V+V_{273}+V_{1053}.
\end{aligned}
$$

For a reproducible proof run [check_dense_exceptional.py](check_dense_exceptional.py) with Python 3. The short-root orbit and two zero slots give $V$ (the quasi-minuscule character, also [Shan §4](https://arxiv.org/pdf/2407.05859#page=28)). Use all roots and four zeros for $A$. For each dominant weight $\lambda$ in the resulting slot sums with multiplicity function $m$, the code extracts $\sum_w\det(w)m(\lambda+\rho_D-w\rho_D)$ by the Weyl character formula. The orbit of the strictly dominant Weyl vector has 1152 elements. This checks multiplicities as well as dimensions.

For each displayed construction $P$, W alone identifies the **partial** Euler product with the product of the standard $L^S(s,\Pi_B)$ with the displayed multiplicities, by the local polynomial identities. The trivial factor is $\zeta_F^S$. This supplies meromorphic continuation. For unitary cuspidals the nontrivial standard factors are holomorphic and nonzero at 1 ([Jacquet–Shalika II, §3](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf)). Thus both symmetric powers have simple poles. So do the products for $S^2V\otimes V^\vee$, $\Lambda^2 V\otimes A^\vee$, and $\Lambda^2 A\otimes A^\vee$, by taking the multiplicity of the unit and using W on the finitely many further constituents. T identifies the corresponding GL lifts, and with the local clauses one can use the completed standard functions of the constituent families with their usual GL functional equations. No analytic property of an exceptional automorphic representation is used here.

The cubic gives the product by raising one index with the quadratic form. The orthogonal stabilizer Lie algebra is $A$ since it contains $A$, the complement is irreducible, and $-I$ in the connected special orthogonal group negates the cubic. This explains the reduction. The symmetric square gives the known orthogonal route ([orthogonal shadow](f4-orthogonal-shadow.md)). Neither the multiplicity of the product tensor nor the order of a GL pole is a multiplicity on $[G]$.

One precise limitation on copying the $G_2$ method is worth recording. There is no single ordinary parabolic of a finite-dimensional reductive group with a simple Levi factor of type $A_{25}$ acting by $S^3$ of its standard on a subquotient of the nilradical. Work over $\mathbf C$ and project to the ambient simple factor containing that Dynkin component. Its rank excludes exceptional types. In the classical matrix models the natural space restricts to copies of the standard, dual and trivial modules (isotropic flag blocks in types B,C,D, ordinary blocks in A). The adjoint lies in its endomorphisms. On the coroot $\mathrm{diag}(z,z^{-1},1,\ldots)$ the largest exponent there is at most two, whereas the cube contains exponent three. This excludes that particular Langlands–Shahidi input even with auxiliary Levi blocks. It says nothing against more elaborate iterated integrals.

## 3. Independence and the failure of a positive endoscopic source

Here allow any exceptional simple dual $D$ with dense parameter as in §1. Let $r$ be its rank, $N=\dim D$, $A$ its adjoint, and $b$ the smallest nontrivial complex representation dimension of its Lie algebra. Only W for $A$ and the other summand $B$ of $\Lambda^2 A$, and J for these and the probes, are required in Theorem 1. One can use R to see compactness directly. Equivalently the adjoint multiset is unitary at good places by J, forcing the root values to have modulus one.

| Type | $r$ | $N$ | $b$ | $\dim B$ |
|---|---:|---:|---:|---:|
| $G_2$ | 2 | 14 | 7 | 77 |
| $F_4$ | 4 | 52 | 26 | 1274 |
| $E_6$ | 6 | 78 | 27 | 2925 |
| $E_7$ | 7 | 133 | 56 | 8645 |
| $E_8$ | 8 | 248 | 248 | 30380 |

Indeed for highest root $\theta$ there is a unique simple $\alpha_i$ with positive coroot pairing. The wedge of root vectors for $\theta$ and $\theta-\alpha_i$ is highest (raising the second either gives zero or a repeated vector). The script computes the dimension at $2\theta-\alpha_i$ as $N(N-3)/2$. Together with the surjective Lie bracket this exhausts $\Lambda^2 A$. The minimum follows by monotonicity of the Weyl dimension formula from the computed fundamental dimensions.

**Theorem 1.** Fix any finite list of exponent-zero isobaric GL representations $\tau_j$ of individual degrees $d_j<b$, with no algebraicity or Galois assumption. For the mean $M_X$, the limiting joint law of the adjoint multiset and all probe multisets is the **product** of the compact adjoint $D$ law and the joint probe law. In particular, write $\Phi$ for the roots and remove the $r$ constant unit slots from the adjoint multiset. For $0\le\epsilon\le\pi$ the upper weighted density of places where some remaining eigenvalue is within angular distance $\epsilon$ of some probe eigenvalue is at most

$$
\min\left(1,2|\Phi|\left(\sum_j d_j\right)\frac{\epsilon}{\pi}\right).
$$

In particular **exact coincidence has density zero**. The assertions hold for natural density if the joint family is Untwisted. Probe degrees need not sum to less than $b$.

**Proof.** Apply J, and call the compact projection on the $A$ coordinate $K\subset U(N)$, acting on $U$. A continuous class relation true at almost all Frobenius elements holds throughout the joint image by Haar full support (integrate its absolute square, or distance to the closed set). Thus $U$ is self-dual and $\Lambda^2 U=U\oplus U_B$ as joint representations by the character identity. Both summands are irreducible by J and cuspidality. No alternating invariant occurs, so $U$ is orthogonal. Moreover $U_B$ factors through $K$ by this decomposition. The group $K$ is infinite, since a finite spectrum list would give finitely many adjoint traces of Frobenius, impossible by Chebotarev, continuity before $\iota$, and Zariski density.

Here are details identifying $K$ without assuming a joint identification of compact and arithmetic groups. Its diagonal spectra lie in the finite union of permutations of the adjoint torus of $D$ by closedness and J. Diagonalize a maximal torus of $K^\circ$. Its complexification is irreducible and lies in the same union, hence in a single translate by permutation. Therefore its rank is at most $r$. By the classification of compact Lie algebras, including abelian factors, the largest dimensions at ranks one through eight are
$3,14,21,52,55,78,133,248$.
These follow by taking the maximum of $s(s+2),s(2s+1),s(2s-1)$ and available exceptional dimensions at rank $s$, and checking sums over partitions (a torus contributes its rank). In each displayed exceptional rank a decomposable algebra has strictly smaller dimension than $N$.

Now $0\ne\mathfrak k_{\mathbf C}\subset\mathfrak{so}(U)=\Lambda^2U$ is $K$-stable, and $\dim B>N$. Consequently $\mathfrak k_{\mathbf C}\simeq U$, $\dim K=N$, the rank is $r$ and the algebra is simple. The two tori above agree after permutation by dimension. Their adjoint nonzero weights are therefore the same root system, also resolving the dimension tie at rank six. More explicitly the character lattice identification takes roots to roots, and the root strings determine the Cartan integers. The faithful action is the adjoint action by the isomorphism $\mathfrak k_{\mathbf C}\simeq U$. Thus $K$ lies in the automorphism group of this compact algebra and $K^\circ$ is the inner group.

Only type $E_6$ admits a diagram automorphism. If the outer component were present, it would contain $t\sigma$ for every compact torus element $t$ and the pinned diagram involution $\sigma$. On the Cartan the fixed dimension is strictly less than $r$. On each orbit of roots the action cycles the lines with product a fixed scalar times the sum-of-roots character evaluated at $t$. This character is nonconstant since the roots have the same sign. Generic $t$ therefore gives no further fixed vector, contradicting the $r$ constant unit slots. This proves connectedness.

Let $L$ be the joint compact image projected to $K$ and the probe coordinates, and $P$ the probe projection. In the compact Lie algebra of $L$, the orthogonal complement of the kernel of projection to $\mathfrak k$ for an invariant inner product is an ideal mapping isomorphically to $\mathfrak k$. Its maps to all $\mathfrak u(d_j)$ vanish by minimal dimension. Thus $K\times1\subset L$ by connectedness, whence $L=K\times P$ even if $P$ is disconnected. This proves independence without asserting any independence among probes.

Condition on the probe elements. We give the sharper marginal estimate used in the bound. On the compact torus with Weyl probability density $|\sum_w\det(w)e^{w\rho_D}|^2/|W|$, a fixed root $\alpha$ has angular density relative to uniform circle measure
$$
1-\frac{2}{|W\alpha|}\sum_{\beta\in W\alpha,\ \beta>0}
\cos(\langle\rho_D,\beta^\vee\rangle\theta).
$$
One may work on the simply connected cover to write the numerator. Indeed for $n>0$ a Fourier contribution requires $w\rho_D-w'\rho_D=n\alpha$. Equality of lengths forces $n=\langle w\rho_D,\alpha^\vee\rangle$ and $w'=s_\alpha w$ by regularity. Its sign is negative. Now $w^{-1}\alpha$ runs uniformly over its orbit, proving the formula. The density is at most two, and even vanishes quadratically at the identity. The union bound gives the claimed estimate. The event is closed on the support (delete the constant slots by polynomial division), so weak convergence gives the upper bound, including at zero. $\square$

**Applications to the two real transfers.** In the [level-one calculation](split-f4-endoscopic-existence.md) the $B_4$ torus has standard nine weights $0,\pm e_i$. All eight nonzero weights are $F_4$ roots. Hence any fixed pushed sequence with an isobaric standard GL₉ companion agrees with the dense classes on a set of weighted density zero. This applies directly to the explicit $1+4+4$ source. Real norm exponents in an isobaric probe cause no loophole under R. On writing its constituents as real norm twists of unitary cuspidals, any nonzero exponent makes a full match to this compact weight list impossible at all good primes.

In the [real-generic calculation](split-f4-real-generic.md) the isolated $A_1$ in $(\mathrm{Sp}_6\times\mathrm{SL}_2)/\Delta\mu_2$ has adjoint weights $0,\pm2u_4$. Here $2u_4=e_1+e_2$ is an ambient root in those coordinates. The adjoint kills the central quotient. The same conclusion holds given this GL₃ companion, also for the terminal subgroup retaining that factor. No assumption that a global lift to the simply connected cover exists is implicit. More generally a single nonzero ambient root among the weights of any such probe suffices.

For the trace identities in those notes, **if** every counted source in the indicated sums has the corresponding probe, all $N_i(c),U_w(c),V_{w,2}(c)$ vanish at a dense sequence $c$. Under their separate trace hypotheses this gives
$$M_1(c)=M_{\beta_{12}}(c)=M_{\beta_{23}}(c)=4m_{\rm gen}(c).$$
The equalities allow all zeros. The positive source terms for those identities are unavailable even with place-dependent choices of Weyl conjugator. This is a conditional application of identities from those notes, not a use of stabilization in Theorem 1. The argument also excludes a finite union of such sources by subadditivity. It makes no assertion for a changing source at each prime.

A second consequence uses no classical source transfer. For a **fixed** nonzero ambient torus character $\lambda$ of the adjoint group the same zero-density conclusion holds for its Weyl orbit against GL₁ in type $F_4$. Indeed the adjoint spectrum determines the torus point up to root automorphisms off a finite union of lower-dimensional subtori or their translates. To see this, intersect the diagonal torus image with each permutation translate. Proper intersections have Haar measure zero. A permutation preserving the image induces an automorphism of the character lattice preserving roots, hence a Weyl element for $F_4$. Equivalently for the upper bound one can take the closed image of the matching condition from the compact torus and discard these null intersections. This handles any fixed unitary central character candidate in a proper Levi, even on positive density. For mere cofinite cuspidality the [finite companion criterion](finite-gl-cuspidality.md) already suffices with weaker inputs.


## 4. A simultaneous version of the split-group construction

At [Challenge lines 37463–37467](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L37463-L37467), InSpectrum has one place $v$, a local plane wave and, for each finite set and error, a possibly different unit vector on the adelic quotient. The proof in [PrincipalSeriesSpectrum](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/SplitGroups/PrincipalSeriesSpectrum.lean) uses deep translates of cells, a free-action counting bound and an operator norm criterion. This inspires the following strengthening and obstruction. We prove it independently, without assuming the split-group assertion.

Let $G$ now be any split connected semisimple group of positive rank over $F$. Fix a compact open finite level $K=\prod K_v$ hyperspecial off a finite set $S$ of finite places. Give
$X=G(F)\backslash G(\mathbf A)/K$
invariant quotient probability (meaning the pushforward from the finite-volume adelic quotient). Normalize finite Haar by $\mathrm{vol}(K)=1$. Let $H_v$ be the spherical algebra at each $v\notin S$, acting by right convolution. Fix **arbitrary** compact Satake classes $t_v$ there, and write $\chi_v$ for evaluation. A quasimode sequence means unit vectors with
$$\|(R(h)-\chi_v(h))f_n\|_2\longrightarrow0\qquad(v\notin S,\ h\in H_v).$$

**Theorem 2.** There are smooth compactly supported quasimodes at this fixed level such that

1. $|f_n|^2dx$ tends weakly to probability $dx$ (in particular it is tight),
2. the support volumes tend to zero at any prescribed speed, and
3. $f_n\rightharpoonup0$ in $L^2$. For any fixed compact operator $C$ on this space, $\|Cf_n\|\to0$.

Thus even simultaneous approximation with spatial equidistribution is insensitive to arithmetic compatibility.

**Proof.** Exhaust the countable double-coset bases and use error $1/n$. For one finite stage let $P$ be its set of primes, $H=\prod_{v\in P}G(F_v)$ and $J=\prod_{v\in P}K_v$. On $\ell^2(H/J)$ with counting measure the commuting right Hecke operators have simultaneous approximate unit eigenvectors at the specified character, of finite support. Indeed the left $J$-invariant subspace has spherical Plancherel measure of full compact-torus support by Macdonald's formula ([Shin–Templier, Proposition 3.3](https://arxiv.org/pdf/1208.1945#page=27)). Even singular points are in the support since the density is positive on the regular locus. Take a normalized indicator of a small transform neighborhood, invert, truncate and renormalize. The finitely many operators are bounded by their $L^1$ norms. Denote the resulting vector by $a$, with all defects less than $1/n$.

Choose a finite set $B\subset H/J$ containing its support, all vertices with a neighbor in that support for the tested operators, and the neighbors of these vertices needed for those tests. Here neighbors of $hJ$ for a double coset $JdJ$ are the $hd_iJ$ for the right-coset decomposition. For $x$ on the adelic quotient before dividing by $K$, the points $xhK$ indexed by $B$ are distinct. Indeed an identification requires a rational element with archimedean coordinate one, necessarily the identity. Archimedean stabilizers can be nontrivial discrete groups.

Local injectivity of $g\mapsto xhgK$ on a sufficiently small identity neighborhood in $G_\infty$ follows from discreteness of the rational lattice and compactness of $K$. All these charts have the same constant multiple of archimedean Haar as volume, by unfolding with the same $K$. Make the charts disjoint by shrinking. Copy one normalized smooth bump into the charts with coefficients $a(hJ)$ and extend by zero. The result has norm one and its defects have exactly the finite-model norms. Indeed finite translations commute with $g$, the double-coset sum acts by the stated adjacency rule, and inverse double cosets account for every possible point mapping into a support chart.

To arrange equidistribution, fix the first $n$ tests from a countable uniformly dense set in $C_0(X)$. For each test $b$, the expectation over Haar probability in $x$ of
$$\sum_{hJ}|a(hJ)|^2 b(xhK)$$
equals $\int b\,dx$ by right invariance before passage to $K$. Average finitely many independent samples to within $1/n$ for all these tests (by the variance bound). One may require all their finite patches to be mutually disjoint since the quotient measure is nonatomic. Shrink the common bump again so that the total chart volume is below the prescribed bound and the tests vary by less than $1/n$ on each chart. Sum the copied vectors divided by the square root of the number of samples. The error norms are unchanged by disjointness. Convergence on $C_0$ to a probability implies tightness and weak convergence. Finally
$|\langle f_n,u\rangle|\le\|1_{\mathrm{supp}(f_n)}u\|_2\to0$
by absolute continuity for each $u\in L^2$. Compactness gives the last claim. $\square$

There are uncountably many pairwise inequivalent even modulo finite changes tempered sequences (for example encode each bit on a disjoint infinite set of primes). Only countably many joint characters occur as eigenvectors at all levels and finite exceptional sets, by orthogonality, separability and a countable cofinal family of levels. Thus Theorem 2 includes genuinely absent systems. For a sharper control, sparsely change a given tempered sequence on an infinite set with $\sum_v(\log q_v)/q_v<\infty$. The same cardinality argument gives absent systems with **all** its continuous compact prime means, even jointly with any fixed compact data. These alterations need not preserve GL automorphy.

## 5. A geometric test without a diagonal contribution

Here is an alternative to continuing the [height-regulated series](f4-height-mellin.md). It involves finite sums only at each stage and does not presuppose global genericity.

Enumerate the good places $v_1,v_2,\ldots$. At each take finitely many Hecke generators $T_{vi}$ given by characters generating the complex Satake ring. For $F_4$ take the four fundamental characters, read from $\Pi_{26},\Pi_{52}$ and the two exterior squares in §2 by subtraction. This works even at singular semisimple classes. It follows from the highest weight triangular basis and separation of Weyl orbits by invariants. In the next formulas the algebra unit is $1_K$ (locally $1_{K_v}$). Put
$$
B_v=\sum_i (T_{vi}-\chi_v(T_{vi})1)^*(T_{vi}-\chi_v(T_{vi})1),
\qquad p_v=1-B_v/(1+\|B_v\|_1).
$$
On every unitary spectrum $0\le p_v\le1$, with value one precisely at $t_v$. Set
$$
a_{v,m}=p_v^{*m}(e),\qquad
h_{v,m}=\frac{p_v^{*m}-a_{v,m}1}{1-a_{v,m}}.
$$
Here the exponent denotes convolution power. Macdonald inversion and dominated convergence give $a_{v,m}\downarrow0$ since the local Plancherel measure has no atoms. For each $j$ take the first $m_j\ge1$ giving $a_{v_j,m_j}\le1/4$. Write
$$
H_n=\bigotimes_{j=1}^n h_{v_j,m_j+n}
$$
with units elsewhere. This prescription uses only local operations, including the identity coefficient. In particular it does not require the list of competing global characters.

**Theorem 3.** $R(H_n)$ are self-adjoint contractions, of norm exactly one on $L^2(X)$, converging strongly to the orthogonal projection $E_t$ onto the exact joint eigenspace. For every relatively compact measurable $\Omega\subset X$ of positive measure, with $P_\Omega$ multiplication by its indicator, one has
$$
\|P_\Omega R(H_n)P_\Omega\|\ \ge\ 1-2\sqrt{1-\mathrm{vol}(\Omega)}
$$
for every $n$, whether or not the target occurs. For a compact operator $C$, in contrast,
$$
\|C^*R(H_n)C-C^*E_t C\|\longrightarrow0.
$$

**Proof.** Each local transform lies in $[-1/3,1]$ on the unitary spectrum. The product is one at the target and converges to zero at any other character, by keeping one differing coordinate fixed. Apply the joint spectral theorem for the countable commuting normal algebra, with dominated convergence. Norm one follows by testing any fixed $H_n$ on the quasimodes in Theorem 2 and telescoping a fixed finite product. Their mass in an open relatively compact $\Omega$ has liminf at least its volume. Cutting both sides of the matrix coefficient costs at most twice the square root of the lost mass by contractivity. For measurable $\Omega$ use the very same sampling proof with the additional test $1_\Omega$, picking chart centers at Lebesgue points and using a rescaled fixed smooth bump. Almost every center works simultaneously for the finite list of translates, by invariance. Finally strong convergence of uniformly bounded operators is uniform on the relatively compact image by $C$ of the unit ball. $\square$


Take a countable dense collection $(u_i)$ in the unit sphere of $L^2(X)$ of normalized smooth compactly supported functions, constructed, for instance, from rational linear combinations of bumps in a countable atlas. Define
$$
D_n(i)=\sum_{\gamma\in G(F)}
 \int_{\mathcal F}\int_{\mathcal F}
 \overline{u_i(x)}u_i(y)\,k_n(x^{-1}\gamma y)\,dy\,dx .
\tag{1}
$$
Here one must interpret $k_n=\delta_{1,\infty}\otimes H_n$ as a **measure**. More precisely, use adelic Haar with finite $K$ volume one and quotient volume one. Take relatively compact lifts of the support, using a finite measurable partition into injective charts times $K$. The symbol $\mathcal F$ denotes this section on the support, retaining whole $K$ fibres. In the inner integral set $y_\infty=\gamma_\infty^{-1}x_\infty$ and integrate the finite variables with density $H_n(x_f^{-1}\gamma_f y_f)$, retaining the section indicators. The section can be chosen Borel by successively subtracting earlier charts. Only finitely many rational elements meet the resulting compact support at each $n$ because $G(F)$ is discrete in $G(\mathbf A)$. Unfolding the $y$ variable gives exactly
$D_n(i)=\langle u_i,R(H_n)u_i\rangle$
with the first argument conjugated. Changing sections has no effect on the total.

For all sufficiently large $j$, the finite lifts at $v_j$ lie in $K_{v_j}$ by compactness. Each contributing $\gamma$ must then be **outside** $K_{v_j}$ for every such $j\le n$, because $h_{v_j,m}(e)=0$ and the test is bi-invariant. In particular every fixed finite set of rational elements eventually contributes zero. There is also an elementary lower bound on the number of rational elements required for nonvanishing. For each retained place,
$$
\sup_g |h_{v,m}(g)|\le\|h_{v,m}\|_2
\le \frac{\sqrt{a_{v,2m}}}{1-a_{v,m}}\le\frac23.
$$
The first inequality uses right cosets of volume one, the second orthogonal subtraction of the unit in local $L^2$. Thus each summand has size $\le C_i(2/3)^n$ by the compact sections and bounded integrands. A positive limit requires at least a constant times $(3/2)^n$ contributing elements. This bound is only necessary. It does not control cancellation.

**Single missing lemma (fixed-test lower bound).** For a dense regular input of §1 there exist $S,K,i$ as above and $c>0$ such that for arbitrarily large $n$ the real part of the finite geometric sum (1) is at least $c$.

This version has neither an unknown competing spectrum in the test nor an unspecified summation procedure. The part proved in Theorems 2–3 allows the test to vary with $n$, even in a fixed large compact set. For example if the compact set has volume $>99/100$, the proof gives positive coefficients $>0.79$ after cutting and normalizing, with smooth approximations in an arbitrarily small open enlargement. One cannot simply extract a fixed test from those estimates.

**Exact upgrade.** The missing lemma is equivalent to weak occurrence under the indicated GL inputs. In fact $D_n(i)\to\|E_t u_i\|^2$. Density proves the converse if any exact eigenspace is nonzero. Equivalently it suffices to bound $D_n$ below on varying unit tests supported in one compact set with a uniform positive-order local Sobolev bound, by Rellich compactness, a convergent subsequence and the uniform contraction bound. This only requires one nonvanishing low frequency contribution.

Here is why the projection really gives a cuspidal representation. The joint eigenspace is invariant under archimedean translations. Smooth a nonzero vector there by a compact approximate identity, choosing a nonzero result. It is continuous by local convolution in charts, finite-level, and satisfies the Hecke equations pointwise. For completeness, suppose a proper maximal constant term survives. Right translate to make it nonzero on the Levi, losing only finitely many good places, and normalize by $\delta_P^{-1/2}$. Choose a noncentral rational cocharacter $\lambda$ of the split Levi center. On this constant term $T_v$, translation by $\lambda(\varpi_v)$, satisfies
$$
\prod_{\mu\in W\lambda}(T_v-\mu(t_v))=0.
$$
Indeed normalized constant term intertwines spherical convolution with the normalized parabolic Satake map (Iwasawa decomposition and translation in the unipotent integral). Its transform is inclusion of Weyl invariants into Levi Weyl invariants. The monomial $e^\lambda$ satisfies precisely this orbit polynomial before specialization.

Project the nonzero continuous constant term to a nonzero character component of the compact norm-one idele classes acting by $\lambda$, using Fourier uniqueness. Translates by the uniformizers at two good places over different rational primes span a finite-dimensional space, including inverse powers by the nonzero constant coefficients. This space is invariant under all idele classes by continuity in the compact-open topology and density of the two logarithms' integer span in $\mathbf R$. A common eigenline gives a continuous Hecke character $\eta$ satisfying the displayed root condition everywhere good. It is unitary since all the roots have modulus one and the norm-one subgroup is compact. For $F_4$ this contradicts §3. Alternatively use just W for finitely many companions as follows, in any split semisimple type.

Expand
$$
Q(t,z)=\prod_{\mu\in W\lambda}(1-\mu(t)/z)(1-\mu(t)^{-1}z)
=\sum_{B,j}c_{B,j}\operatorname{tr} B(t)z^j .
$$
At $(t_v^a,\eta_v(\varpi_v)^a)$ it vanishes for every positive integer $a$. By [Jacquet–Shalika II, §4.2](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31) applied to the twisted companions, the sum of the coefficients of degree-one cuspidals vanishes. Only $B=1$ has degree one, so $\sum_j c_{1,j}=0$. Yet this is the compact Haar integral of $Q(t,1)$, strictly positive since it is a square modulus nonzero off finitely many proper torus kernels. This is the [finite companion argument](finite-gl-cuspidality.md) specialized to dense monodromy.

The smooth vector is therefore in cuspidal $L^2$. By the discrete decomposition of the cuspidal spectrum, some irreducible projection is nonzero and retains every good Hecke eigenvalue. Conversely a cuspidal occurrence gives an exact vector after choosing a level. Neither residual nor continuous multiplicity is being inferred from a positive norm of a finite-stage operator.

**Comparison after occurrence.** The two exterior-square identities and the 26 and 52 characters recover all four fundamental values, hence the actual $F_4$ class. If another semisimple arithmetic parameter has these weak classes, its 26 is conjugate to the original by Chebotarev and Brauer–Nesbitt. Its image closure then has dimension 52 and is the whole connected $F_4$. The conjugator normalizes the image group and acts by an inner automorphism since the diagram is rigid. This proves uniqueness of the dense arithmetic input. It does not prove multiplicity one on $G$, nor does it manufacture an arithmetic parameter for an arbitrary automorphic form. See [tensor data](tensor-data.md) and [finite companions](f4-finite-companions.md) for the more general comparison issues.

## 6. Optional simplification of the geometric sum

There is an interesting saving if one **additionally** reads the pinned split-group Arthur bound classically. It is not needed for any preceding result. Assume every local joint spectral point on this quotient is compact or has a root equal to $q_v$. This is the implication of [HasArthurForm](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L37369-L37376) in the usual dual root coordinates. Indeed if $h\ne0$ the raising vector $e\ne0$ has $h$-weight two and is fixed by the compact torus automorphism $s$. The latter is toral by its specified action on Chevalley generators. Any nonzero root component of $e$ therefore gives root value $q_v$. If $h=0$ all root values are unitary. We distinguish this extra split assertion from GL reciprocity.

One can then arrange **bounded Satake degree at every newly introduced prime** while keeping exact deletion of the unit and strong convergence. Here are the details. On the compact torus write
$$
D_q(x)=\prod_{\alpha\in\Phi}(1-q^{-1}\alpha(x)),\quad
L_q(x)=D_q(x)(2-D_q(x)),\quad
p_t(x)=1-c_0\sum_i|\chi_i(x)-\chi_i(t)|^2
$$
for fundamental character generators in type $F_4$. Use contragredient characters for conjugates to define Laurent polynomials. Fix $c_0>0$ small enough to have $1/2\le p_t\le1$ on the compact torus. There $1-O(q^{-2})\le L_q\le1$ uniformly by pairing opposite roots and completing the square. Off the compact locus of the assumed spectrum $L_q=0$.

Let $\nu_q$ denote probability spherical Plancherel measure. For large $q$ and $m\ge m_0$ use
$$
b=\frac{\int L_q p_t^m\,d\nu_q}{\int L_q\,d\nu_q},
\qquad
u_{q,t,m}=\frac{L_q(x)(p_t(x)^m-b)}{L_q(t)(1-b)}.
$$
One fixed $m_0$ ensures $0\le b\le1/4$ uniformly. Indeed the Macdonald densities on torus Haar are uniformly bounded for large $q$ by the product formula. The integrals of $p_t^m$ against torus Haar tend uniformly to zero by compactness and monotone continuous convergence in $t$, since equality to one occurs only on a finite orbit. Thus the inverse transform vanishes at the identity, the multiplier equals one at $t$ and its spectral norm is at most $1+O(q^{-2})$, uniformly in $m$. For the finitely many small primes retain §5's factors.

Use $m=m_0+\lfloor n/j\rfloor$ at the $j$-th large prime for $j\le n$. The products are uniformly bounded since $\sum_v q_v^{-2}<\infty$. At every fixed wrong coordinate the factor tends to zero. Hence the same strong limit and the same fixed-test lemma result, now with fixed degree on the entire newest half of the primes. No global trace formula or cancellation estimate is concealed in this improvement.

## 7. A positive control and remaining assumptions

For split $G_2$ start with dense geometric input and use W for the standard 7 and the degree 27 constituent. The standard is orthogonal of trivial determinant. The weights are zero and the six short roots. Taking triples of distinct slots gives $\Lambda^3 7=7+S^2 7=7+1+27$ (equivalently [Harris–Khare–Thorne, equation (8)](https://arxiv.org/pdf/1909.05933#page=17)). Hence the partial exterior cube has a simple pole at one. The other hypothesis of [Hundley–Liu, Theorem 1.0.2](https://ems.press/content/serial-article-files/32966?nt=1#page=5) holds by the input itself. Their Fourier-coefficient construction in $E_7$ gives a globally generic cusp with the standard weak transfer.

For clarity the standard spectrum separates these compact $G_2$ classes. On the long-root $A_2$ torus the seven entries are $1,x,y,z,x^{-1},y^{-1},z^{-1}$ with $xyz=1$. Remove one unit and pair by inversion, pairing self-inverse entries in twos. Any two choices of a product-one triple differ by permutation and inversion of a subset whose product squares to one. A single inverted entry is then unchanged, and two inversions are equivalent to total inversion since the remaining entry squares to one. These operations are Weyl. This argument also works without compactness. Thus for the descended representation the exact $G_2$ projection is nonzero for some level and exceptional set, proving the fixed-test lower bound there. Theorem 1 still excludes small-root probes in that example. The pole-to-coefficient theorem is the additional positive input.

In summary, §2 uses W and standard GL analysis, with T and WD only for the upgrades indicated. Theorem 1 adds J. Theorems 2 and 3 are classical harmonic analysis for arbitrary compact targets. For dense arithmetic targets W and R give the input to the projection argument, and W suffices for automatic cuspidality. The optional bounded-degree variant uses the separate assumption in §6. **The fixed-test lower bound in §5 remains unproved for dense $F_4$.** None of the arguments requires a conjectural exceptional transfer, predicts a level, or proves a ramified exceptional comparison.
