# Spectral closure for definite SU(3) over the Gaussian pair

## Referee report, a smaller GL hypothesis and an all-prime irreducibility argument

This is an independent audit of [SU3-SPECTRAL-CLOSURE §§3–7, revision e7687be](https://github.com/jawest/langlands-atg/blob/e7687be29c7336c9f4e557b9ecef3d13f38b40f9/research/reductive-reciprocity/FIELD-CUT-SU3-SPECTRAL-CLOSURE.md). The geometric lifting and prescribed determinant questions of §§1–2 of that paper are assumed where needed. No period descent is proved here.

**Verdict.** The projective rigidity, exclusion of anticyclotomic self-twists and all three multiplicity formulas survive. The actual spectral assertion is stronger than the stated GL-conditional range. For *every* regular length-one automorphic list the counts in the whole special unitary spectrum require no conjectural GL inverse and no assumed forward irreducibility. For the latter point we give two arguments of different strength. The spectral proof only needs semisimple compatible realizations. For the identification of irreducible arithmetic blocks we prove irreducibility in degrees two and three by a separate deduction in §3. Only the passage from arbitrary geometric blocks to cusps remains a GL reciprocity hypothesis here. We retain the quasi-split classification dependencies of the published unitary results.

### Setting and theorem

Let $E=\mathbf Q(i)$, $G=U(-I_3)$, $H=SU(-I_3)$, $T=U_{E/\mathbf Q}(1)$ and $q(x)=x/\bar x$. Use the negative definite pure presentation, of signed determinant one, and compatible local Whittaker data. Write $[J]=J(\mathbf Q)\backslash J(\mathbf A)$. Use geometric Frobenius, $e=\epsilon_\ell$ corresponding to $\nu=|\cdot|$, and labelled exponents $P=-\mathrm{HT}$ with $P(e)=1$. Fix $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$ and the corresponding infinity orientation. Coefficients are algebraically closed of characteristic zero with continuous representations defined over finite extensions. For the projective inverse use $\ell=3$ as in the source. The linear and spectral arguments allow any $\ell$.

Take an unordered list of distinct unitary conjugate-self-dual (CSD) cusps $\Pi_i$ over $E$ of total degree three, including characters. Require infinity characters $(z/\bar z)^a$ with all three integers distinct. Identify lists under common twists by unitary Hecke characters trivial on base idèles. Each such list gives a parameter with all Arthur lengths one. It can have empty spectrum on this particular group.

* The local decorations and count in §§4–6 classify the irreducible $H(\mathbf A)$ tensors from these lists in the **whole** automorphic spectrum. Distinct list classes do not share a tensor. The union of the occurring tensors is exactly the everywhere tempered spectrum.
* Their projective arithmetic supports are distinct section classes. To run the inverse on an arbitrary regular projective section as in the source, assume a semisimple geometric linear unitary lift, with inverse-transpose outer action. Keep exactly those **parameter lists** whose lift has individually CSD irreducible constituents. In addition to rank-one reciprocity assume that each such irreducible of degree two or three has a cuspidal good-place match over $E$ with the stated integral angular list at infinity in the unitary normalization. The angular condition can be replaced by regular cohomologicality after the specified correction in §2, together with the unitary/CSD comparison. The exact labelled weights and all finite WD then follow from the forward theorem. A bare assertion of matching some isobaric Euler polynomials would not suffice.
* Occurrence of a chosen tensor is the positive-count test below. A geometric lift, an admissible list, a local orbit and an actual automorphic copy are four different data. We do not classify the non-tempered spectrum.

## 1. Projective agreement with components

Let $R,S$ be semisimple geometric representations of $\Gamma_E$ of dimension three with three distinct weights at one label. Suppose the semisimple projective Frobenius classes agree at almost all places above split rational primes. Use both projections, or one and CSD to supply the other. Then $S\simeq R\chi$ for a geometric line $\chi$.

Here are details testing the disconnected case. The joint Zariski closure $J$ has reductive identity component since its faithful sum is semisimple. The Frobenius test holds throughout $J$ by Chebotarev: the omitted inert places upstairs have norm $p^2$ and density zero. The condition is closed by adjoining a cube root of the determinant ratio on a finite cover, comparing the characteristic coefficients after rescaling and taking the finite image. There is no assertion of simultaneous diagonalization on a disconnected coset.

On a maximal torus of $J^0$ there are finitely many potential permutations matching weights up to translation. Each matching locus is closed by comparing ratios, so one works identically. The translating lattice character is unique by torsion-freeness. Weyl invariance makes it trivial on coroot tori, so it descends to the connected abelian quotient and extends over $J^0$. Highest-weight theory now aligns the two projective maps on $J^0$. The connected restriction is multiplicity-free: on the finite extension cutting out the components every repeated summand would repeat a labelled weight at every extension of the chosen label.

For $k$ distinct connected summands, the projective centralizer is $Z=(\mathbf G_m)^k/\mathbf G_m$. Indeed a projective intertwiner would induce a self-translation, already trivial. The discrepancy $[S(g)][R(g)]^{-1}$ centralizes the connected image and gives a cocycle on the component group, acting on $Z$ by permutations. One must check the kernel of the permutation action **before** computing permutation cohomology.

* For $k=1$ there is no discrepancy. For $k=3$, on a coset preserving the three lines, vary the connected torus. The two lists are the same distinct characters times possibly different constants and a common scalar function. A fixed permutation works identically by irreducibility. Comparing exponent differences forces zero translation and the identity permutation. Thus the constants differ only by a scalar.
* For $k=2$ dimensions force preservation. The connected derived image on the irreducible two-space is $SL_2$, since its nonzero semisimple Lie algebra in $\mathfrak{sl}_2$ must be all of it. It acts trivially on the line. Normalize the line on a fixed coset to one. Right multiplication by the derived group varies the two-block through every matrix of its fixed determinant $D$. In particular compare $\{1,x,D/x\}$ with $\{1,bx,bD/x\}$ projectively. The exponent set $\{0,1,-1\}$ has no translation symmetry, forcing $b=1$.

The cocycle thus descends to $P\le S_3$ in the only remaining case. For a transposition normalize by the fixed coordinate. The two entries are reciprocal and form a coboundary. For a three-cycle scale the representative to product one, then solve successively for its cyclic ratios. For $S_3$ restriction and corestriction kill the class by both indices two and three. Hence one conjugation aligns all projective matrices. Their scalar ratio is a continuous character and is geometric as a subrepresentation of $\mathrm{Hom}(R,S)$. This proof needs no connectedness or primitivity hypothesis.

For CSD representations put $\xi=\chi\chi^c$. Comparing conjugate duals makes $\xi$ a self-twist and $\xi^3=1$ by determinants. Since $\xi^c=\xi$, replacement by $\chi\xi$ gives conjugate product $\xi^3=1$ and the same representation. Geometric rank-one reciprocity gives an algebraic Hecke character. Its restriction to base idèles kills norms, hence is trivial or $\omega_{E/\mathbf Q}$. Opposite integral infinity exponents make the real restriction trivial, ruling out $\omega$. Thus it is the pullback of an automorphic character of $T$ by local and global Hilbert 90.

For a linear section, the image of complex conjugation is $(A^{-1},c)$ with $A^t=A$ and $R(g)^t A R(cgc)=A$. If $A'$ is another such form, $A^{-1}A'$ is self-adjoint for $A$ and commutes with $R$. A polynomial square root exists by truncated binomial series at its nonzero eigenvalues and Chinese remaindering. It carries $A$ to $A'$ by congruence and centralizes $R$. Hence aligning the linear restrictions after the common anticyclotomic twist aligns the full projective sections. This includes exchanged summands and asserts geometric conjugacy only. With the pinned symmetric matrix $\Phi$, converting from bare inversion transpose uses $(\Phi^{-1},c)$ for the bare generator in pinned coordinates.

**Failure without regularity.** In dimension three take the finite Heisenberg group generated by a three-cycle permutation $X$ and $Z=\mathrm{diag}(1,\zeta_3,\zeta_3^2)$. Its defining representation and dual have the same projective classes elementwise. Every nonscalar has trace zero and cube one, hence spectrum the three cube roots. Yet their central characters are inverse and distinct on the commutator $[X,Z]$, unchanged by any linear twist. This is a finite-group counterexample to dropping the connected multiplicity condition from the group argument. Even among geometric lines an anticyclotomic cubic $\gamma$ gives $1\oplus\gamma\oplus\gamma^{-1}$ with a self-twist when regularity fails.

## 2. The binary normalization and published forward construction

For degree $d=3$ take $\tau=1$. For $d=2$ let $\tau_\infty=z/|z|$, with unit character at $(1+i)$ modulo $(1+i)^3$ sending $i$ to $-i$, and trivial unit characters elsewhere. The quotient has four elements represented by the Gaussian units (the difference of $1,-1$ has valuation two). The product cancels on global units. Class number one gives the extension by principal cancellation. On rational units at two this is the character modulo four and at infinity the sign, hence the base restriction is $\omega_{E/\mathbf Q}$ by rational class number one. Consequently $\tau^c=\tau^{-1}$. Its infinity phase is essential.

The cusp $\Pi_i\tau$ is regular algebraic cohomological and CSD. Write
$$
 R_i=r_{\ell,\iota}(\Pi_i\tau)\otimes
        r_{\ell,\iota}\big(\tau^{-1}\nu^{(d-1)/2}\big).
$$
Use [BLGGT Theorem 2.1.1, pp. 33–34](https://arxiv.org/pdf/1010.2561#page=33), [Caraiani I Theorem 1.1 and Corollary 5.9](https://arxiv.org/pdf/1010.2188#page=1) and [Caraiani II Theorem 1.1](https://arxiv.org/pdf/1202.4683#page=1). They give semisimplicity, de Rham comparison, finite temperedness and $\iota\mathrm{WD}(R_i)^{F\text{-ss}}=\mathrm{rec}(\Pi_i)$ everywhere finite, retaining $N$ also at 3. For rank one use algebraic class field theory, including [Conrad, Proposition B.4](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=35) for locally algebraic factors.

In the binary case the shifted infinity pair at the chosen and conjugate labels for one inducing character is $(a+1/2,-a-1/2)$. Geometric normalization subtracts $1/2$ at both labels, giving $(a,-a-1)$. The correcting character has infinity $\bar z$, exponents $(0,1)$, restoring $(a,-a)$. Its conjugate product is $e$, cancelling the $e^{-1}$ in the CSD pairing of the geometric rank-two representation. The rank-three correction is $e$ with conjugate product $e^2$. In either case the pairing on the corrected block is symmetric with trivial multiplier on $\Gamma_E$ by the polarized sign in BLGGT (or [Bellaïche–Chenevier, Theorem 1.2](https://gaetan.chenevier.perso.math.cnrs.fr/articles/sign.pdf#page=2) on irreducible constituents). A separate half-Tate Galois character would have nonintegral weight. The tempting replacement $\tau\nu^{1/2}$ for the correction gives exponents $(a+1,-a-1)$ and changes finite twists.

## 3. Removing forward irreducibility as an assumption

**Lemma.** Every corrected block in §2 is absolutely irreducible for every coefficient prime.

In degree two a splitting gives two geometric lines, thus two algebraic Hecke characters by [Patrikis §2.3.2, Theorem 2.3.13](https://people.math.osu.edu/patrikis.1/variationsrevision.pdf#page=37). They are unitary since the normalized good roots have absolute value one. Isobaric uniqueness contradicts cuspidality. The same argument excludes three lines in degree three.

Suppose in degree three that there is a decomposition of dimensions $1+2$ at some prime. The unique line is CSD by uniqueness in its dimension. Call its unitary algebraic Hecke character $Y$. Twist the original cusp by $Y^{-1}$ to get $\Sigma$, again regular algebraic CSD. Every good polynomial in the unitary convention has 1 among its roots. This is an identity of complex Satake polynomials and is independent of the chosen coefficient prime.

Choose an auxiliary prime at which the representation attached to $\Sigma$ is irreducible by [BLGGT, Theorem 5.5.2, p. 81](https://arxiv.org/pdf/1010.2561#page=81). The extremely regular condition of [§2.1, p. 32](https://arxiv.org/pdf/1010.2561#page=32) is automatic here: among three distinct numbers equal-size subsets of equal sum are equal, by taking complements for pairs. The CSD polarization is the one used in §2. Denote the corrected auxiliary representation by $V$. Chebotarev gives $\det(1-V(g))=0$ for every $g$. The exterior-power identity and character independence give
$$
              \mathbf1\oplus\wedge^2 V \simeq V\oplus\det V .
$$
Indeed $\wedge^2 V=V^\vee\otimes\det V$ is irreducible, so both sides are semisimple. Comparing dimensions of irreducible constituents gives $\det V=1$ and $V^\vee\simeq V$. This step uses an auxiliary irreducible, not an inference that a common eigenvalue gives a common fixed vector.

Strong multiplicity one and character uniqueness now give $\Sigma^\vee=\Sigma$, trivial central character and $\Sigma^c=\Sigma$. Apply cyclic base change descent and the description of its fibers ([Arthur–Clozel, Chapter 3, Theorem 4.2](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218), also [Clozel–Rajan, Theorem 3 and following remark](https://arxiv.org/pdf/1806.02513#page=3)). There is a cuspidal $\pi$ on $GL_3/\mathbf Q$ descending $\Sigma$. Its central character factors through $\mathrm{Gal}(E/\mathbf Q)$ since its pullback by norm is trivial. Its dual must equal $\pi$ or $\pi\omega_{E/\mathbf Q}$. The latter changes its quadratic-or-trivial central character by $\omega^3=\omega$, impossible. Thus $\pi$ is self-dual. At infinity restriction from $W_{\mathbf R}$ to $\mathbf C^\times$ gives the three distinct integral angular entries of $\Sigma$, necessarily $\{a,0,-a\}$ with $a\ge1$. This gives regular algebraic infinitesimal character for $GL_3/\mathbf Q$ since $\rho_3=(1,0,-1)$. Hence $(\pi,1)$ is RAESDC in [Calegari–Gee §2.1](https://www.math.uchicago.edu/~fcale/papers/Irr.pdf#page=4).

Apply [Calegari–Gee, Theorem 4.1, p. 11](https://www.math.uchicago.edu/~fcale/papers/Irr.pdf#page=11) **over the totally real base**. Its irreducible three-space stays irreducible on the index-two subgroup. Indeed Clifford theory gives an orbit of length one or two, the latter impossible by odd dimension. In the isotypic case any multiplicity action is projective for a cyclic quotient and splits into lines after rescaling its generator. Equivalently Frobenius reciprocity computes the endomorphism dimension on restriction as one plus the dimension of the quadratic self-intertwining space, zero in the second term by determinants. Restricted good polynomials agree with those of $\Sigma$ in the same normalization, already at split primes. At the original coefficient prime Chebotarev therefore contradicts the splitting. This proves the lemma.

The argument uses only one auxiliary prime and the cyclic descent of a **self-dual twist**. Applying the totally real theorem directly over $E$ would be invalid. For the copy count alone this lemma can be omitted: semisimple total realizations with distinct weights suffice for §1, and strong multiplicity one aligns the *automorphic* lists.

## 4. Stabilizers and the unitary spectrum

**No nontrivial anticyclotomic self-twist.** For a regular semisimple geometric three-space the determinant makes a self-twist cubic. In dimension pattern $2+1$ the singleton must be fixed. For three lines a finite twist preserves each distinct labelled weight, hence fixes each line. Both force triviality.

For an irreducible three-space with a cubic self-twist $\epsilon$, a nonzero intertwiner can be rescaled to cube one by Schur's lemma. Its three eigenspaces are permuted transitively and are lines. Over the cyclic field $M/E$ cut out by $\epsilon$ they are conjugates of a geometric character. If $\epsilon^c=\epsilon^{-1}$ then $M/\mathbf Q$ is Galois with group $S_3$, and complex conjugation is a transposition. Write $a_g$ for the algebraic infinity exponents on its six embeddings indexed by this group. A finite-index unit subgroup satisfies the monomial identity $\prod_g g(u)^{a_g}=1$. Absolute values and Dirichlet's unit theorem imply that $a_g+a_{cg}$ is constant. First apply each field automorphism to the algebraic identity and then take absolute values. This gives the analogous relation for all transpositions with the same constant, fixed by the sum of exponents. Products of transpositions give invariance under $A_3$. Thus all three weights over a fixed label of $E$ coincide, a contradiction.

Ordinary cubic twists really can survive. For example take $M'=E\mathbf Q(\zeta_7)^+$, with cyclic cubic quotient over $E$ fixed by $c$. On $U_{M'/\mathbf Q(\zeta_7)^+}(1)$ prescribe infinity powers $(1,0,-1)$ and trivial finite compact restrictions. Norm-one integral units are the fourth roots of unity by Kronecker and the unique quadratic subfield of the cyclic sextic. The powers sum to zero. The residual quotient is finite by taking ideals modulo principal ideals and mapping $I$ to $I/\bar I$, so the prescription extends. Pull back by $q$ and induce its geometric avatar to $E$. Distinct weights give irreducibility and induction supplies a cubic self-twist fixed by $c$, not inverted. It cannot contribute a determinant stabilizer on $[T]$.

**Upstairs.** Use [Chen–Zou, JEMS 27 (CZ), Theorems 2.1, 2.6, (2.5) and Remark 2.5](https://ems.press/content/serial-article-files/51452?nt=1#page=7), with their foundational qualifications on pp. 4771–72, and [Mok, Theorems 2.4.10, 2.5.1 and 2.5.4](https://arxiv.org/pdf/1206.0882#page=28). Generic here means Arthur length one. Each bare block has plus sign: at the real place each distinct integral angular line has plus sign and cannot have an alternating multiplicity form in multiplicity one. The converse for compact generic members follows from ordinary tempered real LLC. More explicitly, the stable GL restriction at infinity is exactly the decreasing regular Harish-Chandra list. Even if one starts with generic cuspidal GL constituents of the form $(z/|z|)^l|z|_{\mathbf C}^s$, the generic unitary strict bound $|\Re s|<1/2$ and integral infinitesimal entries force $s=0$, $l$ even. Distinctness excludes repetitions. The generic global epsilon character is trivial by [CZ Remark 5.5](https://ems.press/content/serial-article-files/51452?nt=1#page=25). Each admitted tensor occurs once on $G$.

For an arbitrary upstairs competitor, CZ weak exhaustion gives its evaluated standard support at good split places. A length greater than one gives, within a string at any such place, two roots of different modulus. A scalar cannot make them both unitary. A tempered special unitary constituent at that split place forces temperedness upstairs for a unitary central character: the product of center and derived group has finite index, and the tempered matrix coefficient criterion modulo center passes both ways by finite coset decomposition. Thus longer strings do not overlap our tensors. This excludes them also in an everywhere tempered inverse, without requiring a nongeneric local theta formula.

## 5. Local choices and actual multiplicities

The compact highest weight of $G$ is the decreasing exponent list minus $(1,0,-1)$. For $H$ retain its successive differences. In [Ichino §5.3.1, pp. 12–13](https://arxiv.org/pdf/2002.09148#page=12) the negative positions have signs $(-1)^j$ in one-based order. Hence $-I_3$ gives $101$ in minus-sign bits. Sum within the $t$ global blocks to obtain $b_\infty\in\mathbf F_2^t$. The positive presentation's $010$ cannot be substituted while leaving all other pure data fixed.

At a nonsplit finite $v$, form $D_i=\iota\,\mathrm{WD}(R_i)^{F\text{-ss}}$ locally, including Deligne $SL_2$. For each distinct irreducible conjugate-orthogonal type $A$ write
$$
       M_v(A,i)=[D_i:A]\bmod 2,\qquad z_v=M_v\mathbf1 .
$$
For an outside lift $s_0$ the plus test on the full type uses $A(g)^t B A(s_0 g s_0^{-1})=B$ and $B^t=B A(s_0^2)$. The second identity follows by taking the square of the outside operator in the inverse-transpose model, and includes the square of the chosen lift. Suppressing that square would make an unramified line of value $-1$ pass incorrectly. Only plus types have orthogonal multiplicity spaces. The block map is $M_v$ by taking determinants, and the scalar is $z_v$. The signed determinant of $-I_3$ is one, so the permitted labels are $u_v\in z_v^\perp$. Use [Chen–Zou, Theorem 2.5.1(9) together with Theorem 2.5.5](https://arxiv.org/pdf/2008.01771#page=6) for twisting **in odd rank**. This is a more direct reference than citing their Proposition 7.2.3 on its own in the even-rank proof. At good inert places the only possible good type is the unramified $+1$ line with odd multiplicity, so the bit space is zero.

Let $D_v^{\rm tw}$ consist of the characters of $T_v$ whose pullbacks by $q$ preserve $\oplus_i D_i$. Take one orbit $O_v$ of distinct labels for this action. Choose an actual irreducible constituent on $H_v$ of the restriction of one member. At split places choose a constituent of the single GL representation too, always taking the spherical one almost everywhere. This choice is essential even when no Arthur bit is available.

**Local restriction check.** The bounded commutant for $H_v$ on an irreducible unitary upstairs space equals the one for $Z(G_v)H_v$. The conjugation action on it factors through $T_v/T_v^3$, finite at finite places. Fourier decomposition and Schur give one intertwining line per actual determinant self-twist. This stabilizer is the subgroup preserving the chosen label, whereas $D_v^{\rm tw}$ need only preserve the parameter. At 2 the norm-one group is pro-two. At inert $p\ne3$ its pro-$p$ kernel and cyclic residue group give at most one cubic direction. At 3 the residue order is four and the logarithm identifies principal norm-one units with the trace-zero $\mathbf Z_3$-line in the unramified quadratic ring. Thus nonsplit stabilizers are cyclic of order one or three. Rescaling one generator removes the multiplication cocycle.

At split places the stabilizer can be noncyclic. Tempered GL is generic. Fix one smooth Whittaker functional. Normalize the self-intertwiners to preserve it, possible by uniqueness since determinant twists are trivial on the unipotent group. This gives the group law. Unitary equivalences supply bounded intertwiners and finite order after normalization forces norm one. The resulting commutative finite-dimensional commutant proves multiplicity-free restriction: minimal projections give irreducible, pairwise inequivalent summands. At infinity the connected center times $H_\infty$ is all of $G_\infty$.

Two irreducibles sharing a restricted constituent are twists. Their ratio of central characters kills the order-three kernel of cubing. It therefore descends to $T_v^3$ and extends continuously to $T_v$. Twist to align centers. A nonzero bounded restricted intertwiner now commutes also with the center. A nonzero finite Fourier projection gives a determinant intertwiner upstairs. This proves both directions of the orbit test. For example in a moving orbit of size three the parameter group acts freely on the three labels, so the actual self-twist group there is trivial. Counting three **local restriction copies** would give a false explanation of the global factor three.

At good split places $SL_3(\mathbf Z_p)$-invariants carry a determinant-unit action. A nontrivial character there would give a ramified twist with a hyperspecial fixed vector, contradicting the unramified parameter by inertia. The trivial character gives the unique spherical line. At good nonsplit places the analogous assertion follows since any such twist stabilizing unramified inertia has trivial pullback on units, which surject onto the norm-one group by unramified Hilbert 90. Alternatively the nonsplit parameter has no nontrivial self-twist there. Thus the local spherical vector belongs to a unique constituent almost everywhere. The incomplete tensor product restricts as the orthogonal sum indexed by finite changes of these constituents. This follows by expanding elementary tensors with the common spherical tail. Each summand is irreducible by compressing an intertwiner to finite products against that tail and passing to the dense union. There is no infinite product of local branching multiplicities.

### The determinant fiber and exclusion of extra copies

Use probability measures. For smooth finite-level, compact-type $f,g$ on $[G]$ put
$$
   F(x)=\int_{[H]} f(hd(x))\overline{g(hd(x))}\,dh,\qquad
   d(x)=\mathrm{diag}(x,1,1).
$$
Rational translation descends this function to $[T]$ by conjugating the integration variable, a probability-preserving map. The determinant section and Haar disintegration give its Fourier coefficients as pairings against determinant twists on $[G]$. It has a finite Fourier expansion by level and compact type. Evaluation at one is the restricted inner product. This is the compact argument of [SU-RESTRICTION-TEST §1](https://github.com/jawest/langlands-atg/blob/e7687be29c7336c9f4e557b9ecef3d13f38b40f9/research/reductive-reciprocity/FIELD-CUT-SU-RESTRICTION-TEST.md).

Within a single aligned list only the constant Fourier term can occur. A twist between two admitted words would preserve the weak standard list. The pullback character at good split places scales the GL roots. A character of $[T]$ is algebraic after pullback, since the real component is a circle power and the finite restriction has open kernel. By Chebotarev the resulting arithmetic line self-twists the total three-space. It is anticyclotomic, so §4 kills it and surjectivity of $q$ kills the original character. This proves isometry on each admitted word and orthogonality across distinct words.

For exhaustion, smooth finite-level compact-type restrictions are dense on $[H]$. Indeed the determinant fiber is closed and is $[H]$ by the rational section. Extend continuous functions from it and approximate uniformly by finite-level averaging and compact-group finite types. Each such space lies in a finite spectral sum by compactness. For any one irreducible upstairs summand the same Fourier identity bounds the squared restriction norm by its finite automorphic self-twist count times the squared upstairs norm ([Labesse–Schwermer, Lemma 5.1.1](https://arxiv.org/pdf/1812.03033v2#page=10)). This is a bound per summand, not a globally bounded restriction operator on $L^2$.

Any additional copy would thus require a locally overlapping upstairs tensor. Section 4 excludes longer strings. Apply the forward construction to the competitor's generic list. Local overlap supplies projective agreement at good split places, hence §1 supplies a **single** base-trivial algebraic twist. GL isobaric strong multiplicity one identifies the twisted list, including its grouping. Removal of the corresponding determinant twist does not change restricted functions. The upstairs packet rule and local orbit argument now account for every possible image. The same density argument applied to any everywhere tempered occurrence produces a generic lift. Conversely temperedness passes to the local constituents by the same finite-index criterion. Both groups are anisotropic over the base, so no continuous or proper parabolic contribution is hidden here.

## 6. Exact counts and controls

For a fixed decorated tensor the result is
$$
 m_H=\#\{(u_v)\in\prod_{v\ \mathrm{finite\ nonsplit}}O_v:
                       \ \sum_v M_v^t u_v=b_\infty\}.
$$
All nonstationary orbits require a transitive cubic permutation of three distinct good lines, exhausting dimension. The nonstationary orbit is exactly the three weight-two vectors. Let $k$ count such places and add all stationary contributions to $b_\infty$ to get $b$. It belongs to the even subspace $B$ of $\mathbf F_2^t$ by the scalar equations. Put $d=|B|=2^{t-1}$. The three choices at any moving place push to zero three times for one block, to $0,11,11$ for two, and to the three nonzero even vectors for three. Every nontrivial Fourier coefficient is therefore $-1$ and the trivial one is 3. Inverting gives
$$
              m_H=\frac{3^k+(d\,\mathbf1_{b=0}-1)(-1)^k}{d}.
$$
In particular the three rows of the source are correct, including $k=0$. A zero count is an actual absence. Different choices of a restricted constituent with the same orbit data have the same count, although they need not be equivalent.

**Gaussian line test.** Take $k$ distinct primes $p\equiv11\bmod12$. Give $\lambda$ phase $z/\bar z$, the dyadic unit character $u\mapsto u/\bar u\bmod4$ interpreted in $\mu_4$, and a nontrivial cubic residue quotient character at each chosen $p$. The reduction is well-defined since a norm-one Gaussian dyadic unit has one coordinate odd and the other divisible by four, by reduction modulo eight. At $i$ the dyadic value $-1$ cancels the phase. Cubic characters kill both $i$ and $1+i$ since their powers of order dividing four are rational modulo the prime. Principal cancellation now gives $\lambda_2(1+i)=-i$. The base restriction is trivial. Thus at 2 the lines $\lambda,1,\lambda^{-1}$ are distinct with no cubic twist, and the zero bit is legitimate. At selected inert primes $\lambda$ has order three (the base uniformizer has value one), giving the moving orbit. The compact weight is trivial with target $101$. Taking the moving orbit everywhere selected gives $(3^k-(-1)^k)/4$, beginning $0,1,2,7,20,61$. Taking stationary zero everywhere instead gives zero.

For an independent check on the line case one can dispense even with higher-rank forward Galois realizations. Good local scalar twists cancel in the self Rankin product. At good inert places any twist preserving sphericity is trivial by the unit argument in §5. The model has pole order three by Hecke nonvanishing. A competing length-one list has order at most its number of cusps by [Cogdell Lecture 4, Theorem 4.2](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48) and distinctness. Removing finitely many Euler factors cannot raise pole order. Thus all its blocks are lines. Rank-one comparison and §1 suffice.

**Boundary checks.** $1\oplus e\oplus e^{-1}$ with symmetric cross-pairing is regular and CSD, but its two extreme lines are exchanged under conjugate duality. No common anticyclotomic shift changes that fact. The determinant-character string is excluded from the length-one theorem. Also a diagonal class with powers $\{0,1,3\}$ and its inverse have identical adjoint eigenvalue multisets but are not projectively conjugate for a scalar generator of infinite order: the reflected sorted gaps differ. Thus the projective Frobenius hypothesis cannot be replaced by adjoint polynomials in the proof.

~~~python
from itertools import product
from collections import Counter
for blocks in ((0,0,0),(0,0,1),(0,1,2)):
    d=1<<max(blocks)
    moves=[(1<<blocks[i])^(1<<blocks[j]) for i,j in [(0,1),(0,2),(1,2)]]
    for k in range(9):
        counts=Counter()
        for choices in product(moves,repeat=k):
            b=0
            for x in choices:
                b ^= x
            counts[b]+=1
        for b in range(2*d):
            if b.bit_count()%2==0:
                assert d*counts[b]==3**k+(d*(b==0)-1)*(-1)**k
assert [(3**k-(-1)**k)//4 for k in range(6)]==[0,1,2,7,20,61]
for x,y in product(range(8),repeat=2):
    if (x*x+y*y)%8==1:
        assert x%4==0 or y%4==0
for a in range(-5,6):
    assert (a,-a-1+1)==(a,-a)
~~~

The checks test only finite arithmetic. The global closure uses the published unitary classification with its dependencies and the stated transfer and duality results. The unproved reverse GL input concerns arbitrary geometric supports. The assumed lifting and determinant tests remain separate from this report.
