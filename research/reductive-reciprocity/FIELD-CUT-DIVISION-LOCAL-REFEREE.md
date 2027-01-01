# Division transfer by flags, including singular classes and every valuation

## Verdict and scope

The local argument of [FLAG-LOGARITHM §§1–2, revision 6ff79e0](https://github.com/jawest/langlands-atg/blob/6ff79e005c2c03e9ac73498e687cf2717f307ef2/research/reductive-reciprocity/FIELD-CUT-FLAG-LOGARITHM.md) passes for the stated prime-degree ordinary noncentral orbital integrals. Repeated eigenvalues within either of two coprime blocks cause no failure. The pointing denominator is correct. The regular-transfer citation needs a support argument, supplied below. Scalar values are forced once the displayed construction is chosen.

**Prior art is exact.** Jonathan Cohen already gives the same finite flag character, with the same coefficients, and its unrestricted-residue-characteristic division-unit transfer. The formal logarithm offers a short proof of a constant-term identity. It should be presented as an alternative argument for a known function.

Here is a further local formulation for review with a constructive proof. It uses rotated lattice chains and a polynomial cut after averaging on the compact conjugation group. It handles arbitrary test functions even in composite degree, with an explicit singular factor. No global comparison, arithmetic correspondence, or assertion of priority for the extension is intended.

### Theorem

Let $k$ be a finite extension of $\mathbf Q_p$, residue size $q$, uniformizer $\pi$. Put $G=GL_n(k)$, $K=GL_n(\mathcal O_k)$, and let $D/k$ be any central division algebra of degree $n$. Give $K$ and $\mathcal O_D^\times$ mass one. In this theorem **also give maximal compacts of both centralizers mass one**, independently. Use ordinary orbital integrals
$$
 O_x(f)=\int_{G_x\backslash G} f(g^{-1}xg)\,d\dot g
$$
and similarly on $D^\times$, without discriminant factors. For every $b\in C_c^\infty(D^\times)$ there is an explicit $f\in C_c^\infty(G)$ satisfying the following for all semisimple $x$.

* If the characteristic polynomial has at least two distinct irreducible factors, $O_x(f)=0$.
* If it is $P^m$ for monic irreducible $P$ of degree $d$, write $L=k[X]/P$, $Q=|\kappa_L|$, $e=e(L/k)$, so $n=dm$. For the unique corresponding conjugacy class $y$ in $D^\times$,
$$
 \boxed{\quad O_x(f)=\prod_{j=1}^{m-1}(1-Q^j)\ O_y(b).\quad}                 \tag{1}
$$

Thus ordinary equality holds at regular matching classes. At singular matching classes the factor is essential. With transferred centralizer differentials instead, keeping the ambient measures fixed, the factor becomes just $(-1)^{m-1}$. For odd $n$ this last sign is always positive. With the original unit-mass conventions $f(zI)=\prod_{j=1}^{n-1}(1-q^j)b(z)$ for every scalar $z$. Throughout, “elliptic” for singular elements refers to the split center of the centralizer. The centralizer itself need not be compact modulo scalars.

## 1. Exact source comparison

* [J. Cohen, *Transfer of Representations and Orbital Integrals for Inner Forms of GLₙ*, Canadian J. Math., §8, pp. 615–622](https://doi.org/10.4153/CJM-2017-017-5). [Definition 8.1 and the preceding measure convention](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/701F58A4E45B1986A4CF2EC8DF09097F/S0008414X00055346a.pdf/transfer-of-representations-and-orbital-integrals-for-inner-forms-of-gln.pdf#page=21) use transferred **centralizer** measures, a rank sign and separately normalized ambient measures. [Proposition 8.6 and Remark 8.7](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/701F58A4E45B1986A4CF2EC8DF09097F/S0008414X00055346a.pdf/transfer-of-representations-and-orbital-integrals-for-inner-forms-of-gln.pdf#page=24) match the Euler–Poincaré function with $1_{\mathcal O_D^\times}/n$. [Propositions 8.9, 8.11 (8.1), 8.12 and proof of 8.9](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/701F58A4E45B1986A4CF2EC8DF09097F/S0008414X00055346a.pdf/transfer-of-representations-and-orbital-integrals-for-inner-forms-of-gln.pdf#page=25) identify $n$ times its orbital integrals with those of the Coxeter Deligne–Lusztig function $R_{(1\cdots n)}(1)$. In (8.1) put $h=n-|I|$. The standard parabolic corresponding to $I$ has flag character $V_a$, and the coefficient is exactly $n(-1)^{h-1}/h$. This is equality of finite class functions. The passage from parahoric idempotents to finite characters uses conjugation averaging. Cohen explicitly removes the residue restriction of the special case in his Theorem 8.8.
* Cohen locates the earlier inputs in [Kottwitz, *Tamagawa numbers*, Theorem 2](https://doi.org/10.2307/2007007) and [Laumon, *Cohomology of Drinfeld Modular Varieties* I, §5, Theorem 5.1.3 and Lemma 5.2.2](https://www.cambridge.org/core/books/abs/cohomology-of-drinfeld-modular-varieties/very-cuspidal-eulerpoincare-functions/8E482E58B8EA050A42F67D4B4E6A8F04). See also [Laumon §8](https://www.cambridge.org/core/books/abs/cohomology-of-drinfeld-modular-varieties/eulerpoincare-functions-as-pseudocoefficients-of-the-steinberg-representation/31B9C259B46C64EA0E1C5125582BE1C2) on the Steinberg interpretation. These older theorem pointers are via Cohen. The direct textual verification above is in Cohen. A pseudocoefficient trace property alone would not compute a singular orbital integral.
* The logarithm has a classical explanation. In the trivial degree-one factor of the [Zelevinsky Hopf algebra](https://doi.org/10.1007/BFb0090287), trivial $GL_j$ representations are the complete functions $h_j$ in the corresponding choice of generators. Thus the expression is the power sum $p_n$. See [Gruson–Serganova, *Landmarks*, Exercise 7.1 and Proposition 7.2](https://math.berkeley.edu/~serganov/251/Landmarks.pdf#page=135), [Theorem 9.1 and pp. 149–151](https://math.berkeley.edu/~serganov/251/Landmarks.pdf#page=148). For the basic-character framework see [Green (1955)](https://doi.org/10.2307/1992997) and [Macdonald IV §6, Example 1](https://math.berkeley.edu/~corteel/MATH249/macdonald.pdf#page=297). Formula (2) below fixes the signs directly, independently of conventions for characteristic maps.
* [Badulescu, §4.6, p. 26](https://arxiv.org/pdf/0704.2920#page=26) states transfer for functions **supported on the regular semisimple set**. His definition there also requires both functions to have regular support. One cannot cite that paragraph alone for a division test meeting a scalar or an intermediate field. We give a support repair in §4 and an independent construction in §§5–7.

## 2. Refereeing the logarithm

For $a=(a_1,\ldots,a_h)$ a positive composition of $n$, let $V_a$ be the finite permutation representation of flags with those successive dimensions. Denote by $F_n$ the sum of the characters with coefficients $n(-1)^{h-1}/h$, inflated to $K$ and zero elsewhere. For the associated chain stabilizer $J_a\subset K$, averaging $1_{J_a}/\mathrm{vol}(J_a)$ over $K$ by conjugation counts fixed cosets in $K/J_a$. This proves the pointwise assertion, including the normalization.

In a decomposition $S\oplus T$ over the residue field the radical $U=\mathrm{Hom}(T,S)$ acts by shears. The flag intersections with $S$ and images in $T$ determine the orbit. Indeed lift a basis adapted to the image filtration at each vector's first appearance and prescribe a single linear shear killing the $S$ component of each chosen lift. At every step the lifts and the intersection then span the step. This handles simultaneous jumps. Each pair of resulting flags contributes one orbit with its natural Levi action. The $U$-invariant vectors are functions on the orbit set. Thus their character is the sum of products of the two flag characters, splitting each $a_i=b_i+c_i$ and deleting zeros separately.

In the completed graded induction rings let $Z,W$ be the positive series of trivial characters in the separate factors. The restriction just computed for $F_n/n$ is the mixed component of $\log(1+Z+W+ZW)$. The two factors commute and the logarithm is $\log(1+Z)+\log(1+W)$. No commutativity internal to either factor is needed here. Consequently the average of $F_n(mu)$ over $U$ vanishes for **every** finite Levi element $m$, by the projection onto invariants.

There is a useful independent pointwise check. For a finite invertible matrix $g$, let $M$ be its residue polynomial module. If primary of irreducible degree $d$, let $r$ be the number of its cyclic primary summands. Then
$$
 F_n(g)=
 \begin{cases}
 d\prod_{j=1}^{r-1}(1-q^{dj})& M\text{ primary},\\
 0&\text{otherwise}.
 \end{cases}                                                        \tag{2}
$$
Indeed the homogeneous trivial characters commute under induction, since complementary invariant-subspace counts agree by duality and similarity to the transpose. Differentiating the logarithm in the degree variable and multiplying back by the series including the constant term gives
$$
 \dim M=\sum_{0\ne W\le M}F_{\dim W}(g|W)
$$
over submodules. Möbius inversion weights each $\dim W$ by $\mu(W,M)$. This vanishes unless $M/W$ is semisimple. To see it, for any nonsemisimple quotient the semisimple submodules all lie in its nonzero proper socle, so the Möbius recursion sums to zero by induction. In the semisimple case the lattice is a product of subspace lattices, with factor $(-1)^j Q^{\binom j2}$ in dimension $j$ over a field of size $Q$, by the finite binomial theorem. Hence
$$
 \sum_W\mu(W,M)t^{\dim(M/W)}
   =\prod_P\prod_{i=0}^{r_P-1}(1-q^{i\deg P}t^{\deg P}),
$$
where $r_P$ counts top multiplicity. The negative derivative at one gives (2). In particular even the value at a scalar has a nontrivial volume factor.

### Two spectral normalization checks

The trivial representation has trace one on $F_n$. Each flag character averages to one, and the weighted sum is $n[t^n]\log(1+t/(1-t))=1$. In contrast the usual Steinberg representation has trace $(-1)^{n-1}$. One can see the normalization without a pseudocoefficient theorem. In its realization by locally constant functions on full flags modulo the sum pulled back from proper partial flags, taking first congruence invariants gives the analogous finite quotient by Iwasawa decomposition and exactness of compact invariants. Its Iwahori invariants are the finite Weyl-chamber functions modulo the spans of sums of pairs of adjacent chambers, by Bruhat decomposition. This is a line, with the alternating functional as dual. For a larger standard parahoric, its invariant functions on the full flags are constant on left cosets of a nontrivial standard Weyl subgroup in that chamber description. Alternation annihilates them. Thus only the length-$n$ composition contributes. Averaging over $K$ leaves traces unchanged. In particular in even degree changing the sign to give Steinberg trace one would reverse the positive regular elliptic match.

### Passage to the local orbit

For a standard two-block parabolic with Levi $M_0$ and radical $N$, $mu\in K$ forces the diagonal blocks to be integral with unit determinants, and then $u$ integral. The local constant term therefore reduces to the finite one. For $x=\mathrm{diag}(A,B)$ with coprime characteristic polynomials the whole centralizer $H$ is in $M_0$. In the order $g=m u k_0$ one uses $dm\,du\,dk_0$ with integral subgroups of mass one. This is left Haar on the parabolic in that order, since left translation changes the radical coordinate by a translation for each fixed $m$. Iwasawa integration follows also by counting cosets modulo $K$. Disintegrating on the left by $H$ replaces $dm$ by $d\dot m$ on $H\backslash M_0$. The orbital integral converges absolutely for semisimple $x$ by properness of its orbit parametrization, explained in §5.

After Levi conjugation write the blocks again as $A,B$. Radical conjugation gives off-diagonal entry $AX-XB$. In the **right radical coordinate** of $\mathrm{diag}(A,B)u(Y)$ this is $Y=X-A^{-1}XB$. The map is invertible by coprimality, even with repeated roots inside each block. Its absolute Jacobian is a nonzero constant and can be far from one. The $K$ conjugation drops out and the inner integral is zero. Reduction of the two characteristic polynomials need not preserve coprimality. In particular this proof does not extend the conclusion to a single repeated primary factor by splitting off equal blocks.

## 3. Pointed flags and valuation zero

Vertices in the reduced building are lattice classes up to homothety. A simplex through $[\Lambda]$ gives a unique chain between $\Lambda$ and $\pi\Lambda$ after marking that vertex as start. Subspaces of $\Lambda/\pi\Lambda$ give the same chains, using increasing or decreasing flags consistently. The determinant valuation translates vertex types modulo $n$. At valuation zero a stabilized simplex is fixed pointwise and each stabilized lattice class has a stabilized representative, since a homothety multiplier must be a unit.

For regular elliptic $x$ of valuation zero let $L=k[x]$ and $Z_0=\pi^{\mathbf Z}I$ with counting measure. Integrating on $Z_0\backslash G$ counts each stable lattice class with weight one since $K$ has mass one and the intersection with $Z_0$ is trivial. There are finitely many. The order $\mathcal O_k[x,x^{-1}]$ contains $\pi^a\mathcal O_L$ for some $a$, so after saturation to a fractional ideal a stable lattice lies between that ideal and its $\pi^a$ multiple. Fractional ideals up to $Z_0$ have $e$ choices. The fixed complex contains an ideal vertex and is convex, hence contractible. For the building and nonpositive curvature see [Rémy–Thuillier–Werner, §1.1, p. 11 and Theorem 1.22](https://arxiv.org/pdf/1110.1362#page=11).

A fixed simplex of $h$ vertices has $h$ pointings, including when its composition is periodic. The sum counts actual lattice classes before dividing by the centralizer. Thus the alternating sum gives $n$ times Euler characteristic one. Dividing by $\mathrm{vol}(L^\times/Z_0)=e$ yields $n/e$. On the other side reduced valuation gives $n$ cosets of units modulo $Z_0$, hence the same answer. For a ramified quadratic maximal field in degree two the answer is one, and for an unramified quadratic it is two. Dividing by $n$ in place of $e$ would fail this test.

## 4. Scalar neighborhoods and the prime-degree shortcut

For degree $n$ prime, every noncentral division element generates a degree-$n$ field. In all degrees the reduced characteristic polynomial map $c_D$ has compact slices at each fixed valuation of its constant coefficient, because reduced valuation has compact kernel. Its fiber at $(X-z)^n$ is just $z$, since a division algebra has no nonzero nilpotents. Given a division test, for each scalar in its support choose a compact open neighborhood of the polynomial on which the entire division preimage lies in one region of constancy. This follows by projecting the compact complement of that region in the slice. Take a finite subcover of the supported scalars and disjointify the polynomial sets within valuation slices. A central translate of the unit indicator, cut by such a set, is its division preimage indicator. Subtract these terms with the prescribed constants. The remainder vanishes near every scalar, including ones outside the original support. Trace divided by $n$ is continuous in characteristic zero even for $p\mid n$, but this construction dispenses with it.

For prime degree the remaining support is regular. The regular correspondence in Badulescu suffices after multiplying a transferred function by the pullback of a compact open polynomial neighborhood of the residual division image contained in the separable irreducible locus. Separability is open by discriminant and irreducibility is open, for instance by Krasner's lemma, or by compactness of possible integral factor coefficients after rescaling roots. The cut retains all required regular integrals, including the required zeros. The translated unit terms match by §§2–3 on noncentral semisimple classes and have scalar value as in (1). Thus the draft's prime-degree proof is complete with this detail. The argument works also for $n=2$.

In composite degree a residual support can still meet a noncentral singular class. Instead of iterating singular descent one can use the following construction.

## 5. A chain formula in every determinant slice

Write $\bar G=G/Z_0$ with quotient measure and $B$ for the reduced building. For each integer $s$ define a compactly supported function $E_s$ on $G$. For a composition $a$ use a standard periodic descending lattice chain with index jumps $a_i$, repeated by $\Lambda_{j+h}=\pi\Lambda_j$. The partial sums before the final step form a set $S\subset\mathbf Z/n$ containing zero. Use only $S$ with $S+s=S$. Let $\epsilon_s(S)$ be the sign of this permutation. Let $J_{a,s}$ consist of elements of determinant valuation $s$ stabilizing the corresponding simplex setwise. This is one coset of $J_a=J_{a,0}$. Indeed the action on types is forced, the cyclic gaps agree, and a basis adapted to the chain maps it to its prescribed rotation including the necessary powers of $\pi$. At valuation zero the kernel fixes the actual lattices. Put
$$
 E_s=\sum_{a:S+s=S}
 \frac{n}{h}(-1)^{h-1}\epsilon_s(S)
 \int_K\frac{1_{J_{a,s}}(k_0^{-1}(\cdot) k_0)}
                {\mathrm{vol}(J_a)}\,dk_0.                      \tag{3}
$$
Then $E_0=F_n$ and $E_{s+n}$ is the central translate by $\pi$ of $E_s$. When $\gcd(s,n)=1$ only the full chamber occurs and the orientation cancels the alternating sign. Omitting orientation would give the wrong sign already for a quadratic ramified uniformizer.

Here is the normalization for periodic flags. Simplex orbits under $\bar G$ correspond to translation orbits of nonempty type sets, by adapted bases. If the type set has translation stabilizer of size $u$, the full simplex stabilizer in $\bar G$ has volume $u\mathrm{vol}(J_a)$ since its kernel on types is the valuation-zero stabilizer after quotienting. Exactly $h/u$ distinct translates contain zero. Hence after taking orbital integrals the total coefficient per orbit in (3), apart from the signs, is $n/\mathrm{vol}(\bar G_\sigma)$ on the specified slice. Indeed the stabilizer in $\bar G$ restricted to the class $s\bmod n$ lifts uniquely at valuation $s$. This is also the usual oriented Euler–Poincaré construction sliced by determinant.

Let $x$ be semisimple of valuation $s$, $H=G_x$, $\bar H=H/Z_0$. A double coset in $\bar H\backslash\bar G/\bar G_\sigma$ has quotient volume $\mathrm{vol}(\bar G_\sigma)/\mathrm{vol}(\bar H\cap g\bar G_\sigma g^{-1})$. Consequently
$$
 O_x(E_s)=n\sum_{[\tau]\in\bar H\backslash\{\tau:x\tau=\tau\}}
 \frac{(-1)^{\dim\tau}\mathrm{sgn}(x|\mathrm{Vert}\tau)}
      {\mathrm{vol}(\bar H_\tau)}.                              \tag{4}
$$
We quotient by the actual centralizer, even if discussing the action modulo $Z_0$. For fixed determinant a scalar discrepancy $\pi^j$ in conjugacy would require $nj=0$.

For finiteness, the orbit map $H\backslash G\to G$ is a homeomorphism onto a closed set. The characteristic polynomial and annihilation by the separable minimal polynomial cut out exactly this orbit by rational canonical form. Local conjugators varying continuously exist by solving $xg=gx'$ on the orbit. The linear system has constant rank there, so near any given solution one can hold free entries fixed and solve by a nonvanishing minor, retaining invertibility. Thus the preimage of compact support is compact. For every simplex type only finitely many double cosets contribute, as right stabilizers are open. This proves the asserted convergence also in §2.

## 6. Measuring the fixed complex

A stabilized simplex with $c$ cycles on vertices has fixed slice of dimension $c-1$, with vertices the cycle barycenters. Its relative interior accounts for exactly the fixed points in the original relative interior. The sign in (4) is $(-1)^{c-1}$. Its stabilizer in $\bar H$ equals the stabilizer of that fixed cell by uniqueness of the original open simplex. Thus the sum is the alternating sum of inverse stabilizer volumes for the cell complex $B^x$.

If the root valuations differ, there are no stabilized simplices. Stabilization would make a power modulo scalars preserve a lattice. Otherwise, writing the common valuation as $s/n$, $x^n/\pi^s$ has unit eigenvalues and preserves a lattice by integrality of it and its inverse. Hence $x$ has a bounded building orbit. The complete CAT(0) fixed-point theorem gives a nonempty convex contractible $B^x$. This does not require finite order.

We give details that allow replacement of this possibly thick fixed complex by a simpler centralizer complex. Compare [Flicker, *Euler-Poincaré functions and local systems*, §7, pp. 12–14](https://www.ariel.ac.il/wp/yuval-flicker/wp-content/uploads/sites/316/2024/04/EP.pdf#page=12) for the stabilizer sum and Serre measure in the finite-order application. Here compact stabilizers can act on orientations and arbitrary slopes modulo one occur.

**Euler comparison.** For a unimodular totally disconnected group acting cellularly on a contractible finite-dimensional locally finite polyhedral complex with compact open cell stabilizers and finitely many cell orbits, the alternating sum of inverse setwise stabilizer volumes depends only on the group and Haar measure. Indeed the augmented cellular chains over $\mathbf C$ resolve the trivial module. Each orbit gives compact induction of its stabilizer's orientation character, projective by averaging over the compact open subgroup. To see invariance explicitly, on any finite sum of these modules take the sum of the diagonal coefficients of an equivariant endomorphism at one representative cell per orbit, each divided by its stabilizer volume. This trace is cyclic even for maps between two such sums. In the two matrix products group pairs of cells into diagonal orbits. A pair with stabilizer $U$ occurs $[U_1:U]$ times over its first cell with stabilizer $U_1$, hence with total weight $1/\mathrm{vol}(U)$, and the same holds over its second. Orientation changes cancel in the product. The sums are finite by finite column supports and finitely many orbits. The identity has precisely the asserted weight. Comparison chain maps between projective resolutions lift the identity and compose to maps homotopic to the identities. Alternating traces kill homotopies by cyclicity, proving the claim.

Apply this to $\bar H$, unimodular as a quotient of a product of general linear groups by a discrete central subgroup. Stabilizers in the fixed complex are compact open by the same fact for $\bar G$ on $B$, and finiteness was proved after (4).

If $x$ has $b$ distinct primary factors, write $H=\prod_i GL_{m_i}(L_i)$. Use the product of the reduced buildings of these groups with
$$
 \mathbf R^b/\mathbf R(m_i e_i)_i,\qquad e_i=e(L_i/k),
$$
acting on this last space by the projected determinant valuation vectors. This descends to $\bar H$. Those translations form a full lattice since the discarded line is rational. Use unit cubes in a lattice basis. Stabilizers are compact open since the residual scalar translations along the discarded line are finite modulo $Z_0$ after fixing building cells. There are finitely many orbits since the factors have finitely many building cell types and scalar centers translate by a finite-index sublattice. If $b>1$ the sum vanishes. Over any fixed product of building cells its stabilizer translates the flat by a finite-index sublattice, with the same kernel for every cube. The numbers of cube orbits in dimension $j$ are a common index times $\binom{b-1}{j}$. Their alternating sum is zero. This proves the nonmatching vanishing in every slice.

For $b=1$ the comparison complex is the reduced building of $GL_m(L)$. It has one vertex orbit with stabilizer volume $e$ modulo $Z_0$, from the scalar uniformizer powers of $L$ modulo those of $k$. Count pointed simplices with weight $1/h$ per pointing. On a setwise stabilizer orbit this gives exactly the unpointed weight by orbit-stabilizer, even with rotations. At a chosen vertex the flags are those of $\kappa_L^m$. Thus the sum is
$$
 \frac{1}{e}\sum_{a\models m}\frac{(-1)^{h-1}}h
     |\mathrm{Flag}_a(\kappa_L^m)|
   =\frac{1}{em}\prod_{j=1}^{m-1}(1-Q^j)
$$
by (2) at the identity in rank $m$. In particular
$$
 O_x(E_s)=\frac{n}{em}\prod_{j=1}^{m-1}(1-Q^j).                     \tag{5}
$$
This explains why treating a singular fixed complex as a finite unweighted contractible complex would fail.

## 7. Arbitrary functions, including singular support

For clarity, a degree-$d$ field $L/k$ with $d\mid n$ embeds in $D$. Over $L$ the Brauer invariant is multiplied by $d$, so the index is $m=n/d$. Equivalently $L\otimes_k D^{\mathrm{op}}$ is a $d$-by-$d$ matrix algebra over a division algebra of degree $m$. Its simple module has $k$-dimension $d^2m^2=n^2$, hence is rank one over $D$ on the right, giving the embedding on the left. These are the local invariant and central simple algebra facts of [Milne, *Class Field Theory*, III §§1–2, especially Proposition 1.8](https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=109) and [IV §§2–4, especially Theorem 3.1](https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=141). Conversely a field generated by an element of $D$ has degree dividing $n$ by splitting the reduced characteristic polynomial, whose roots are conjugate with equal multiplicities. Conjugacy for a fixed polynomial follows from Skolem–Noether. The centralizer $D_y^\times$ is the multiplicative group of a division algebra of degree $m$ over $L$. Its maximal compact consists of the valuation-zero units.

Reduced valuations on $D^\times$ and this centralizer give compact quotient volumes $n$ and $em$ respectively modulo $Z_0$, since $\pi$ has those valuations. One can see surjectivity of reduced valuation in the unramified cyclic presentation with a uniformizer generator of reduced valuation one, choosing the generator of the cyclic Galois group to encode the invariant. Let $b^\natural$ be the average of $b$ under conjugation by $D^\times/Z_0$ with probability Haar measure. Then
$$
                  O_y(b)=\frac n{em}\, b^\natural(y).
$$
Indeed integration over the compact quotient first integrates over the centralizer modulo $Z_0$. The average is smooth and compactly supported by compactness of the acting group (a common open level follows also from normality of division principal units).

On the finitely many valuation slices involved, $b^\natural$ is the pullback of a locally constant function on the image of $c_D$ since the compact fibers are exactly conjugacy orbits and a continuous surjection from compact to Hausdorff is quotient. There are finitely many values with disjoint compact image sets. Separate them by disjoint compact open polynomial neighborhoods within those slices, including separation from the zero set. Extend by zero to obtain a locally constant compactly supported coefficient function $\Phi$. Then with $c_G$ the ordinary characteristic polynomial map take
$$
                   f(g)=\Phi(c_G(g))\sum_s E_s(g)
$$
using just the finitely many required valuations. The coefficient is constant along orbits, so (4)–(5) prove (1). This extension does not require that the original function be conjugation invariant. Compactness and disjointness are applied **after** averaging. It also permits support arbitrarily close to a scalar with no regularity cutoff there. The extension off the division image is immaterial to semisimple orbital integrals.

### Check of transferred measures

For transferred invariant top forms the split-to-division maximal compact volume ratio in rank $m$ over $L$ is $\prod_{j=1}^{m-1}(Q^j-1)$, as in Cohen before Definition 8.1. Here is a direct verification. Transport additive measures using the reduced trace pairing, which becomes matrix trace after splitting. The matrix order has unimodular pairing. In the division presentation with unramified maximal subfield $T/L$ and uniformizer $\Pi$, $\Pi^m=\pi_L$ up to a unit, the maximal order is the sum of $\mathcal O_T\Pi^i$ for $0\le i<m$. Its trace pairing matches $i=0$ unimodularly and pairs the other $i$ with $m-i$ by $\pi_L$ times unimodular trace forms. The lattice volume relative to matrices is $Q^{-m(m-1)/2}$ by the square root of the discriminant. Equivalently the top exterior determinant of a splitting isometry has exactly this absolute value. Left-invariant group forms multiply the additive forms by $|\mathrm{Nrd}|_L^{-m}$, which is one on units. The split unit fraction is $\prod_{j=1}^{m}(1-Q^{-j})$, the division fraction $1-Q^{-m}$ by reduction modulo $\Pi$. Their volume ratio, including the lattice factor, gives the displayed product. Restriction of scalars introduces the same base-field factor on both sides. Dividing (1) by this ratio gives precisely the rank sign $(-1)^{m-1}$. This is distinct from any spectral Jacquet–Langlands sign.

## 8. Falsification tests

1. Over $\mathbf Q_2$, take $\mathrm{diag}(I_2,3I_2)$. Both blocks reduce to the same scalar. At the matrix itself the flag value is $-21$, but the full orbital integral vanishes by §2. The radical average has one value $-21$, nine values $3$ and six values $-1$. A test using only the reduced diagonal fails.
2. In degree four take $L/\mathbf Q_2$ unramified quadratic and let $x$ be two copies of multiplication by a primitive cube root of unity. Here $m=2,e=1,Q=4$. The division unit integral equals $2$, while $O_x(F_4)=-6$. This is a noncentral semisimple class. With transferred differentials the sign is negative. Prime-degree regular equality cannot simply be imposed on every singular class.
3. For $L=\mathbf Q_2(\sqrt2)$ take two copies of multiplication by $\sqrt2$. Here $s=2$, $m=e=2$, $Q=2$. Formula (5) gives $-1$ against division valuation-slice integral $1$. Central translates of the unit test never see this valuation. In (3) only compositions $(2,2)$ and $(1,1,1,1)$ contribute, with coefficients $2,-1$ including the signs. For $n=2,s=1$ a swapped edge instead gives coefficient $+1$, a quick orientation check.
4. The following check counts invariant flags directly, without (2), and verifies the periodic pointing weights through rank nine. In the irreducible repeated-block test, four of the sixteen shears give the semisimple value $-6$, while twelve give $2$. It is the radical **average** that vanishes.

~~~python
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import product

# All subspaces of F_2^4, represented as sets of four-bit vectors
zero = frozenset([0])
full = frozenset(range(16))
subs = {zero}
for _ in range(4):
    subs |= {W | frozenset(x ^ a for x in W) for W in subs for a in full}
assert len(subs) == 67

# Matrix rows expressed by bit masks
def action(rows, x):
    return sum(((r & x).bit_count() % 2) << i for i,r in enumerate(rows))

def flags(rows):
    stable = [W for W in subs if all(action(rows,x) in W for x in W)]
    @lru_cache(None)
    def paths(W,h):
        if W == full:
            return Fraction(4*(-1)**(h-1),h)
        return sum(paths(V,h+1) for V in stable if W < V)
    return paths(zero,0)

def radical(A,B):
    return Counter(flags((A[0]+4*u,A[1]+4*v,4*B[0],4*B[1]))
                   for u,v in product(range(4),repeat=2))

I = (1,2)
R = (2,3)  # X^2+X+1
assert radical(I,I) == {-21:1,3:9,-1:6}
assert radical(R,R) == {-6:4,2:12}
assert radical(I,R) == {0:16}
for A,B in product((I,R),repeat=2):
    assert sum(x*c for x,c in radical(A,B).items()) == 0

# Independently check the pointing and rotation multiplicities
for n in range(1,10):
    for r in range(n):
        def shift(S,j):
            return tuple(sorted((s+j)%n for s in S))
        seen = Counter()
        for bits in range(1,1<<n,2):  # contains type zero
            S = tuple(i for i in range(n) if bits >> i & 1)
            if shift(S,r) != S:
                continue
            orbit = {shift(S,j) for j in range(n)}
            seen[min(orbit)] += Fraction(n,len(S))
        for S,c in seen.items():
            assert c * sum(shift(S,j)==S for j in range(n)) == n
~~~

The proof applies to all finite extensions of $\mathbf Q_p$ without restrictions on $p$, including $p\mid n$. It concerns semisimple orbital integrals. No formula for unipotent germs, no transfer for an intermediate matrix algebra over a smaller division algebra, and no composite-degree global spectral sieve is inferred.
