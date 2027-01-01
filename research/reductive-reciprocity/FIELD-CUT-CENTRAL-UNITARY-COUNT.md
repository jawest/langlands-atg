# The central defect and individual multiplicities for definite special unitary groups

## Verdict and extension

The [classification and SU(8) construction, revision 993371b](https://github.com/jawest/langlands-atg/blob/993371b4efc380cf8b34f5b7bb37229479f49fc5/research/reductive-reciprocity/FIELD-CUT-UNITARY-DEFECT-CLASSIFICATION.md) survive, with the spectral conclusion understood on the full-unitary inputs in §4 below. One untwisted pole replaces the count of 56 off-diagonal poles. The extension to other fields requires some care. A quadratic ideal detector already fails for discriminant $-164$, and above a general totally real field the split local restriction need not be irreducible.

Let $E/F$ be CM, $F$ totally real, $T=U(1)$, $q(x)=x/\bar x$, $B=T(F)\backslash T(\mathbb A_F)$ and
$$
 C_0=\mathrm{im} T[n](\mathbb A_F),\qquad D_n=B[n]/C_0 .
$$
Put $G=U(I_n)$, $H=SU(I_n)$, $[J]=J(F)\backslash J(\mathbb A_F)$ and use invariant probabilities. By trivial center downstairs we mean invariance under **all** $T[n](\mathbb A_F)$. Upstairs we mean all scalar $T(\mathbb A_F)$.

**Result.** The following are equivalent without packet theory.

* $D_n\ne1$.
* Restrictions of continuous automorphic forms with trivial upstairs center miss a nonzero closed summand of the trivial-center space downstairs, even at trivial archimedean type.

In that case $D_n$ has order two and the omitted space is exactly the negative space for its action. It is infinite dimensional at trivial archimedean type. Under the packet inputs in §4, for **every such CM pair and exponent** there are infinitely many inequivalent everywhere tempered irreducible tensors there, trivial at infinity, each of multiplicity exactly one in the entire automorphic spectrum. For the construction with $s_0\ge1$ separated finite nonsplit places, fixing the lines, all other members and the specified split constituents, exactly
$$
                         2^{(s_0-1)(n-1)}
$$
different tensors occur as the even local words vary. Every other even word for these data has multiplicity zero. For the pinned example $s_0=2$, giving 128 distinct occurring tensors, each once. Its stated word is one of them. No assertion here describes every representation in the omitted space.

## 1. Arithmetic audit

The map $[z]\mapsto z^n\bmod T(F)^n$ identifies $D_n$ with the kernel of localization on $T(F)/T(F)^n$. A system of local roots is automatically adelic by valuations. Kummer identifies the prime-power part at $a=p^r$ with $\Sha^1(F,T[a])$ since $\Sha^1(F,T)=0$ by the quadratic Hasse norm theorem. Here $\Sha$ tests **every** completion. Coprime factors separate by Bézout. On $M=\mathbf Z/a$ the action is $\omega_{E/F}\kappa_a$ with $\kappa_a$ cyclotomic. The sign accounts for interchanging the two geometric coordinates.

Write $A$ for the action image and $A_v$ for the local images. A locally trivial cocycle on a finite quotient carrying the cocycle and action is a coboundary on every cyclic subgroup by Chebotarev. It vanishes on the action kernel, so descends to $A$. Conversely a class on $A$ passes a local test precisely if its restriction to $A_v$ is a coboundary, by the same scalar equation. In particular cyclic $A$ gives zero, covering odd primes and $a=2,4$.

For $a=2^r$, $r\ge3$, a noncyclic subgroup of $\langle-1\rangle\times\langle5\rangle$ must contain $-1$ by projecting onto the second factor. Write it as $\langle-1\rangle\times\langle u\rangle$ with $u\equiv1\bmod4$. Normalize the value on $-1$ to zero by a coboundary. Commutation forces $2f(u)=0$ and the residual normalizing coboundaries vanish. The sole nonzero possibility $f(u)=2^{r-1}$ is a cocycle. For each $g\ne1$, $(g-1)M$ contains $M[2]$, and on a proper noncyclic subgroup the positive factor is contained in $\langle u^2\rangle$. Hence this class dies on **every proper subgroup**, including noncyclic ones.

Consequently $|D_n|=2$ precisely if $r=v_2(n)\ge3$, $A$ is noncyclic and no $A_v=A$. Only dyadic and ramified finite places can intervene. For $\eta_j=\zeta_{2^j}+\zeta_{2^j}^{-1}$ with compatible roots and $s=\max\{j\ge2:\eta_j\in F\}$ the ordinary image contains $-1$ by total reality. Its positive factor is cyclic and, when $s<r$, equals $1+2^s\mathbf Z/2^r$ by the stabilizers of $\eta_j$. Otherwise the image is cyclic. When $E\subset F(\mu_{2^r})$, twisting kills $-1$ and leaves cyclic image. In the other case the two characters are independent. Thus the noncyclic test is precisely $s<r$ and $E\not\subset F(\mu_{2^r})$. Reduction modulo $2^{s+1}$ kills exactly the squares in the noncyclic image. Surjectivity there implies surjectivity by the finite two-group quotient argument. All quadratic subfields are also visible there. This proves stability as $r$ increases past $s$.

For an explicit generator let $\beta=\eta_{s+1}$, $\delta=\beta^2=2+\eta_s$. The Galois discrepancy of $(\beta,\beta)$ in the restriction of scalars is the sign character just constructed, since $\beta$ ignores inversion and changes sign on the positive generator. Local coboundaries correct the pair by $(\xi,\xi^{-1})$, $\xi^{2^r}=1$, producing local elements of norm $\delta$ and $n$th power $\delta^{n/2}$. The quadratic norm theorem gives $N\alpha=\delta$. Dividing by $\alpha$ yields local torus roots of $\delta^{n/2}/\alpha^n$, with no global root since $T[2^r]$ is a summand of $T[n]$.

For $E=\mathbf Q(\sqrt{-d})$ with $d>0$ squarefree this gives exactly
$$
 8\mid n,\quad d\notin\{1,2\},\quad
 p\mid d,\ p\text{ odd}\ \Longrightarrow\ p\equiv\pm1\bmod8,\quad
 d/2^{v_2(d)}\equiv1\bmod8 .
$$
Indeed $s=2$. Odd ramified inertia supplies $-1$ and Frobenius supplies $\pm p$. At two the split and independent cases give full image. In the cyclotomic quadratic cases the map $x\mapsto\omega(x)x$ on the units mod 8 has nontrivial kernel exactly for $\omega(-1)=-1$, leaving $\mathbf Q_2(i)$ and $\mathbf Q_2(\sqrt{-2})$. The field $\mathbf Q_2(\sqrt2)$ gives norm $-2$ on the obvious root, and the full-image test excludes every repair. The global cyclotomic exceptions are $d=1,2$.

**Prior scope.** [Dvornicich–Zannier, §2, Prop. 2.1 and Example 2.4, pp. 321–323](https://smf.emath.fr/system/files/2017-08/smf_bull_129_317-338.pdf#page=5) already give the cyclic restriction method and the order-two example of eighth roots of 16 for the split torus with almost-all-place tests. [Local–global divisibility on algebraic tori, Thm. 1.2](https://doi.org/10.1112/blms.12966) covers dimension one at odd primes. The twisted module and the test at the exceptional places are essential here. The cyclic norm theorem used above is the classical one in [Neukirch, Algebraic Number Theory, Ch. VI](https://doi.org/10.1007/978-3-662-03983-0). No priority claim is intended.

## 2. What exactly is missing

Write $d(x)=\mathrm{diag}(x,1,\ldots,1)$. For $[z]\in B[n]$ put $a=z^n\in T(F)$, and let
$$
                 u_z=d(a)^{-1}zI_n\in H(\mathbb A_F).
$$
Its conjugation is rational, so left translation of the argument by $u_z$ acts on $[H]$ and commutes with right translation. Replacing $z$ by a rational multiple changes $u_z$ by a rational factor. On center-invariant functions this factors through $D_n$. For any upstairs form with scalar character $\Omega$, its restriction transforms by $\Omega([z])$, using rational left invariance. This fixes the direction of the sign without a choice of dual action.

Map $[H]$ into $[G]/T(\mathbb A_F)$ by inclusion followed by the scalar quotient. Two images agree precisely when the arguments differ by rational left multiplication and a left $u_z$. Indeed taking determinants in $h'=\gamma h zI_n$ forces $\det\gamma=a^{-1}$, hence $\gamma d(a)\in H(F)$. The image is closed by compactness. Continuous invariant functions therefore extend by Tietze, and averaging at finite levels and compact real types gives the corresponding density for automorphic forms. This proves exact coverage of the positive space, including after real averaging. The finite-level real-type spaces are finite dimensional by compactness and Peter–Weyl.

The nonidentity involution acts freely even on
$$
                 [H]/(H(F_\infty)T[n](\mathbb A_F)).
$$
At a fixed point the finite coordinates would give $d(a)\gamma$ scalar at every finite place for some rational $\gamma\in H(F)$, since the extra finite factor is central. Hence it is rational scalar, making $a$ an $n$th power in $T(F)$. The quotient is infinite for $n\ge2$ since varying one split finite coordinate modulo its finite center gives uncountably many choices before rational identifications by a countable group. It is compact Hausdorff with full-support measure. Arbitrarily many disjoint pairs of neighborhoods exchanged by the involution give independent odd functions by subtraction. This establishes the unconditional assertion, without an eigenvector-to-multiplicity inference.

## 3. Detecting the class and constructing the lines

### A detector for every CM field

The image of $T(F_\infty)$ in $B$ is a torus embedded injectively since a rational point trivial at finite places is one. Its intersection with $B[n]$ lies in $C_0$. Hence the exceptional class survives in $B/(C_0 T(F_\infty))$, a profinite group. Indeed the finite adelic norm-one group has compact open subgroups and the quotient is compact Hausdorff. Separate the element in a finite quotient and choose a character taking value $-1$ on it. Inflate to $\Omega$ on $B$. Thus $\Omega$ has finite order, trivial infinity and kills $C_0$. Put $\nu=\Omega\circ q$. Local and global Hilbert 90 make $q$ surjective on ideles and onto $B$ modulo principal ideles. Unit preimages suffice almost everywhere since in the unramified field case one can adjust valuations by base uniformizers. In particular $\nu$ has the same order and is trivial on base ideles.

### Explicit ideal construction for all exceptional imaginary quadratics

Let $\mathfrak l$ be the ramified prime over two. The ideal of a norm-one idele lies in $\mathrm{Cl}(E)^2$ by pairing split valuations. Every square class is attained via $q$. In §1 take $\delta=2$. For local norm-two roots $x_v$ of $16$ of exponent eight the finite ideal of $(x_v)$ is $\mathfrak l$, by valuations. One can take a base $\sqrt2$ at nonsplit odd places of residue $\pm1\bmod8$, $1+i$ at inert $3\bmod8$, $\sqrt{-2}$ at inert $5\bmod8$, and $1+i$ or $\sqrt{-2}$ at the respective dyadic fields. At split odd places take $(x,2/x)$ using a base root among $\sqrt2,\sqrt{-2},1+i$, one of which exists by the square classes. These choices also work for $8\mid n$. Thus $z=x/\alpha$ maps to $[\mathfrak l]$, a nontrivial element of order two since $\mathcal O_E=\mathbf Z[\sqrt{-d}]$ here and $a^2+db^2=2$ is impossible. **Any** character of the square subgroup detecting $[\mathfrak l]$ works. Its pullback $\nu$ is an unramified ideal character trivial at nonsplit places.

For $d=41$ the reduced forms of discriminant $-164$ have $(a,b)$ equal to $(1,0),(2,2),(3,\pm2),(5,\pm4),(6,\pm2)$. Only the first two are self-inverse, so the class group is cyclic of order eight. Its square subgroup is cyclic of order four, and every character of order at most two on that subgroup misses $[\mathfrak l]$. An order-four detector works. The value on the exceptional element has order two regardless of the order of the global character.

### A simultaneous choice of a phase and local separation

Choose a CM type, writing $a_\infty(x)=\prod_{\tau\in\Phi}\tau(x)/|\tau(x)|$ at infinity. There is a unitary Hecke character $\gamma$ with this phase and restriction $\omega_{E/F}$ to the base. Here are details ensuring rational compatibility. Inside the idele class group of $E$ take the image of the base idele classes and the compact archimedean circles. Prescribe $\omega_{E/F}$ and the phase respectively. On the intersection they agree since a principal factor with all finite coordinates in the base must itself lie in $F^\times$, and the real restrictions are signs. The subgroup is closed and the prescription continuous by compactness on norm-one classes and properness on the positive norm coordinate (the norm squares on base classes). Extend by the character extension theorem for locally compact abelian groups. Positive real radii already lie in the base. The identity $\gamma(x)\gamma(\bar x)=\omega_{E/F}(Nx)=1$ gives conjugate self-duality.

Choose a finite nonempty set $S$ of nonsplit finite places containing all nonsplit ramification of the fields and characters and all exceptions to unramified datum and lattice choices. Enlarge separately by a finite split set $P$ containing all split character ramification. We can ensure that at every place of $S\cup P$ the restriction of $\lambda=\gamma^{-2}$ to local units has order **greater than $n$ modulo the subgroup generated by the unit restriction of $\nu$**. At a split place use one coordinate. Indeed on the maximal compact of $T_v$ there are characters of arbitrarily high order on any fixed open subgroup by the local logarithm lattice. Choose them trivial on the local image of $\mu(E)$ by passing to the quotient by this finite group. Pullback by $q$ on units has open image by the differential, also at ramified dyadic places. Squaring and multiplying by fixed characters cannot bound the resulting orders. Prescribe these torus twists simultaneously on the selected compacts and one on all other maximal compacts and at infinity. Their intersection condition with rational points is just $\mu(E)$ by Kronecker. The resulting character extends over $B$ by finite-index extension since the image of that open product is open in compact $B$. Twist $\gamma$ by its pullback. This preserves base restriction, infinity and the required unramified places. At nonsplit unramified places outside $S$ the uniformizer is rational, so $\nu=1$ and all odd powers of $\gamma$ coincide.

Use the $n$ lines
$$
 L_j=\gamma^{n-1-2j}\nu^{[j=0]},\qquad 0\le j<n .
$$
They are distinct by infinity, unitary, have product $\nu$, and restrict to $\omega_{E/F}$ as $8\mid n$. Thus each has conjugate-symplectic parity, equivalently its negative Asai character is trivial by the rank-one Asai formula. At separated places the projected interval $0,\ldots,n-1$ in the cyclic group generated by the projected unit ratio has trivial translation stabilizer. It has a unique start preceded by a gap. A translation stabilizing the original list must therefore preserve each individual index and be trivial as a full local character. Outside $S$ at nonsplit places the equal list has the same trivial stabilizer. Split places outside $P$ need different treatment below.

## 4. Packet inputs and the local word

Here is the exact dependency of the individual count.

1. Use [Chen–Zou, JEMS 27, Case U0, §§2.1–2.3, pp. 4775–4780](https://ems.press/content/serial-article-files/51452?nt=1#page=7). Theorem 2.1 supplies a weak elliptic parameter for every competitor. For a generic elliptic parameter, Theorem 2.6 supplies the entire near-equivalence space, once per ordinary packet tensor with trivial product label. Use (2.5), Remark 2.5 with compatible unramified data, and [§3.5, pp. 4786–88](https://ems.press/content/serial-article-files/51452?nt=1#page=18). Generic here allows a sum of distinct lines and refers to trivial Arthur strings. No genericity of the compact representation is intended.
2. Use [Chen–Zou, Representation Theory 25, Thm. 2.5.1(2),(5),(9), pp. 5–7 of the preprint](https://arxiv.org/pdf/2008.01771#page=5) and [Prop. 7.2.3](https://arxiv.org/pdf/2008.01771#page=30). At nonarchimedean nonsplit places this gives temperedness, relevance via the central element and twisting by $\xi\circ\det$ through $\widetilde\xi(x)=\xi(x/\bar x)$, with labels transported. The theorem states the Hermitian version too, avoiding a silent change of discriminant by switching types of space. It applies in characteristic zero including residue characteristic two. Use ordinary GL correspondence at split places.
3. At infinity use [Ichino §§5.2–5.3.1, pp. 12–13](https://arxiv.org/pdf/2002.09148v1#page=12). Choose the additive character of the base from the rational one with real component $e^{-2\pi i x}$ by trace, and the half trace against a trace-zero element positive imaginary in each chosen embedding (weak approximation in its $F$-line). Positive real rescaling is a norm. The decreasing half-exponents $(n-1-2j)/2$ are the compact half-sum, and the positive compact trivial member has label $b_j=j\bmod2$. At the good places use the hyperspecial class compatible with the datum. In even degree an unspecified choice between two hyperspecial classes is unsafe.
4. These are inputs at the level of the stated theorems. [Chen–Zou p. 4771](https://ems.press/content/serial-article-files/51452?nt=1#page=3) explain the quasi-split dependencies, explicitly discussing the twisted weighted fundamental lemma and the local intertwining relation. See also the [trace formula survey, pp. 83, 87](https://www.math.uni-bonn.de/people/kaletha/stfclg.pdf#page=83). No independent proof of those foundations is claimed. The argument needs neither a general special-unitary packet theorem nor identification of nongeneric theta packets with ordinary packets. In particular the use of theta here is through the quoted full-unitary results, with their dependencies.

Since $(-1)^{n/2}\det I_n=1$, the finite spaces are quasi-split. At each $v\in S$ the $n$ distinct correct-parity local lines give independent reflection coordinates. The central element is the sum of the $n$ generators, so relevance is exactly even weight. Elsewhere use spherical members at nonsplit places and the unique GL member at split places. At a good inert place the scalar parameter has orthogonal multiplicity space of even dimension. The central element has trivial component there, so relevance alone would **not** force the spherical label. We choose the compatible spherical member. With these conventions the occurrence condition upstairs is
$$
       \sum_{v\in S} b_v=[F:\mathbf Q]\, b \quad\text{in }\mathbf F_2^n .
$$
The right side is even since $4\mid n$. All but one word may be chosen freely in the even hyperplane. This gives the announced number upstairs.

The scalar character of any occurring tensor is $\Omega$. Indeed at good split places its pullback by $q$ agrees with the determinant $\prod L_j=\nu$ in the chosen coordinate. A Hecke character trivial there is trivial globally. Its $L$-function would otherwise be regular at one, whereas the split factors give the zeta pole since the omitted inert factors have norms squared and converge absolutely and nonvanishingly near one. Hilbert 90 concludes. This verification works even when $\nu$ has order greater than two, provided the same split coordinate is used for $q$ and the standard parameter. Exchanging the two coordinates inverts both. The central restriction downstairs is trivial since $\Omega|_{C_0}=1$.

## 5. Restriction without a counting assumption

At every place the quotient of $G_v$ by $Z_vH_v$ is $T_v/T_v^n$, finite by local unit filtrations and valuations, and trivial at infinity. For irreducible unitary $\pi_v$ decompose its bounded $H_v$-commutant by conjugation under this quotient. Every component is a determinant self-intertwining space of dimension at most one. Thus the commutant is finite dimensional, giving a finite sum of irreducibles with finite multiplicities. Where the parameter has no translations, (9) of the local theorem and surjectivity of $q$ leave just scalars. The restriction is irreducible there.

More generally local overlap implies a determinant twist. The ratio of central characters kills $T_v[n]$, hence gives a character on $T_v^n$ by $x^n\mapsto\text{ratio}(x)$. Powering induces the quotient topology there. Extend this character to $T_v$ by finite index, and twist in the direction aligning the centers. The space of bounded intertwiners on $H_v$ now carries the finite quotient action. Any nonzero eigencomponent supplies the remaining determinant twist. This proof requires no local packet count on $H_v$.

At a split place outside $P$, select the constituent containing the $SL_n(\mathcal O_v)$-fixed vector. It is unique and occurs once. Indeed the GL member is a normalized unramified unitary principal series, and
$$
 GL_n(F_v)=B_{\rm up}(F_v) SL_n(\mathcal O_v)
$$
by Iwasawa and absorbing a unit determinant in the diagonal. Evaluation at one bounds the invariant dimension by one and the spherical vector attains it. This works also for coincident inducing characters. A self-translation can split the restriction, but cannot create a second copy of the selected constituent. All selected local components are tempered by restriction to the finite-index scalar saturation and removal of the scalar factor, equivalently by the tempered coefficient criterion modulo center.

The tensor of the selected constituents is irreducible and occurs once inside the restricted upstairs tensor. To see both assertions, use the spherical reference vectors at almost all places. On the chosen product a commuting operator compresses against every reference tail to a scalar on the finite block, with the same scalar on nested blocks. For multiplicity, an intertwiner into the whole restriction must land in each chosen local isotypic subspace by slicing against the other factors. Their intersection is the chosen restricted product by approximation with finite tensors. This step does not multiply the multiplicity by the number of possible split constituents.

### Passage to the actual spectrum

We give the argument to specify which twists count, following the compact reasoning in the [restriction test §1](https://github.com/jawest/langlands-atg/blob/993371b4efc380cf8b34f5b7bb37229479f49fc5/research/reductive-reciprocity/FIELD-CUT-SU-RESTRICTION-TEST.md) and the [other-fields discussion](https://github.com/jawest/langlands-atg/blob/993371b4efc380cf8b34f5b7bb37229479f49fc5/research/reductive-reciprocity/FIELD-CUT-SU-OTHER-FIELDS.md). For continuous finite-level compact-type vectors set
$$
 P(x)=\int_{[H]} f(hd(x))\overline{g(hd(x))}\,dh .
$$
Rational conjugation makes this a function on $B$. Its Fourier coefficient at $\xi$ is $\langle f,(\xi\circ\det)g\rangle$ by invariant disintegration. On a single upstairs copy only automorphic self-twists can contribute. They are finite by [Labesse–Schwermer, Lemma 5.1.1, p. 10](https://arxiv.org/pdf/1812.03033v2#page=10), since central characters force triviality on the scalar saturation. Thus evaluation at one gives bounded restriction on each copy, isometric in the absence of self-twists. No bounded restriction on the whole Hilbert space is being asserted.

Our constructed upstairs tensors have no automorphic self-twist. At almost every place twisting preserves their line list. Uniqueness of the global multiset follows by testing each character against the partial Hecke product at one. Distinct angular exponents force a stabilizing translation to have zero angular shift and then to fix each line. Hilbert 90 makes the original character trivial. Alternatively, the nonzero pole argument uses only the good split factors as in §4.

Restrictions of the algebraic spectral sum are dense downstairs by extending continuous functions from the closed identity fibre and averaging at finite levels and real types as in §2. If another copy occurs, project onto an irreducible summand orthogonal to the known one. Some upstairs restriction must have nonzero projection. Local slicing gives overlap everywhere, so the preceding local twist argument applies. The same argument starts from any proposed occurrence for a word failing the global equation. Only **automorphic** determinant twists have identical restriction images automatically. Arbitrary unrelated local twists still have to be eliminated.

## 6. A single pole and a faithful split place

Let an upstairs competitor have the local overlaps just described. By Theorem 2.1 its good standard lists agree with the prescribed ones up to local translation. A longer Arthur string gives two different absolute values from the same Satake eigenvalue at a good split place, impossible for the unitary translated list. The competitor therefore has generic support $\Sigma=\boxplus_{i=1}^b\Pi_i$ with distinct unitary cuspidal blocks of total degree $n$. Scalar cancellation outside a finite set $D$ gives
$$
 \prod_{i,j}L^D(s,\Pi_i\times\Pi_j^\vee)
                  =\prod_{j,k} L^D(s,L_j/L_k).
$$
The right side has pole order $n$. Off-diagonal characters have nonzero angular shift, hence neither they nor their squares are trivial. Nonvanishing at one follows even from the Euler inequality for $\zeta_E^D(s)^3|L^D(s,\rho)|^4|L^D(s,\rho^2)|$ using $3+4\cos x+\cos 2x\ge0$ for real $s>1$. On the left only the $b$ diagonal terms can contribute, each at most one by [Cogdell, Lecture 4, Thm. 4.2, p. 48](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48). Deleting factors cannot raise the order since reciprocal local factors are holomorphic at one. Hence $n\le b\le n$. This proves the reduction to lines without any higher-rank nonvanishing or bound involving the order of $\nu$.

Testing the ratio equality now by any inverse character gives equality of the two global ratio multisets by the Hecke pole and nonvanishing theorem. For a nontrivial quadratic test factor the same nonvanishing follows from the quadratic zeta quotient. Divide the competing lines by one of them. They lie in $\langle\lambda\rangle\times\langle\nu\rangle$, with each pair separated in the infinite exponent since no off-diagonal model ratio is torsion. Their diameter is at most $n-1$. After a common translation they are
$$
                   \lambda^j\nu^{t_j},\qquad 0\le j<n.
$$
Ratio multisets alone can lose orientation. Choose a good prime $\mathfrak p$ of $E$ of absolute degree one with $\nu(\mathfrak p)$ generating the image. Such primes exist by Chebotarev over $E$, since primes of higher absolute degree have density zero. Exclude ramified rational primes in a normal closure. The prime splits over $F$.

Here $\lambda(\mathfrak p)$ has infinite order. Raise the uniformizer idele to a principal ideal power $(x)=\mathfrak p^h$. Its $\lambda$-value to that power equals a root of unity times $\prod_{\tau\in\Phi}\tau(x)/\overline{\tau(x)}$ by the phase prescription and finiteness on finite units. In a normal closure at a prime over the rational prime exactly one embedding of $E$ pulls that prime back to $\mathfrak p$ since the local degree is one. Thus the product has valuation $\pm h$. This proof deliberately uses degree one. At higher degrees contributions of opposite embeddings can cancel.

Local translation at that split prime must now align the exponent intervals in order. Faithfulness on $\langle\nu\rangle$ forces $t_j-[j=0]$ constant modulo its order. The original lists therefore agree up to one global Hecke character. This character is base-trivial because all the lines have the same required parity. It descends along $q$ to an automorphic character of $B$ by Hilbert 90, with continuity from the open local quotient maps and unit surjectivity almost everywhere. Undo its determinant twist. The competitor now has the original support. At nonsplit places absence of translations forces exactly the original members, and at split places GL gives uniqueness. Theorem 2.6 gives one upstairs copy for an admitted word and none otherwise. Automorphic determinant twisting preserves the restriction image, so no competitor supplies a second copy. Distinct words differ at a separated nonsplit place and cannot overlap by the same argument.

This proves the count and the asserted negative sign by §2. Infinitely many inequivalent examples follow by separating successively at a fresh good inert place outside all earlier exceptional sets. Each earlier parameter there was scalar and the new one has distinct lines, incompatible even up to translation.

## 7. The pinned tensor revisited

Take $w=\sqrt{-17}$ positive imaginary. The reduced forms of discriminant $-68$ have $(a,b)=(1,0),(2,2),(3,\pm2)$. The split prime $\mathfrak p=(3,w-1)$ generates the cyclic group of order four since norm nine forces $\pm3$, which do not generate $\mathfrak p^2$. The norm and residue tests give $(8+w)=\mathfrak p^4$. The detector on the square subgroup is unique. The norm of $(1+w)/3$ is two and the two valuations at three are $-1,1$, since $1+w$ is nonzero at $\mathfrak p$ and has norm 18. Thus the sign is negative both by direct valuation and by §3.

For clarity the following checks use precisely the [given local prescriptions, §§3.1–3.3](https://github.com/jawest/langlands-atg/blob/993371b4efc380cf8b34f5b7bb37229479f49fc5/research/reductive-reciprocity/FIELD-CUT-UNITARY-DEFECT-CLASSIFICATION.md#32-eight-hecke-lines-with-no-local-translation-symmetry). Write $e(t)=\exp(2\pi i t)$.

* At 17 the unit value on $a+bw$ is $(a/17)e((b/a\bmod17)/17)$, using the Legendre symbol. The nilpotent reduction $w^2=0$ makes the second coordinate additive, and $1+w$ detects order 17. Squaring preserves that order.
* At two take $i=w/\sqrt{17}$ with the specified root $1\bmod4$. The four powers of $i$ are distinct modulo $(1+i)^3$ and exhaust the unit quotient of order four. For $i^ju$ with $u\equiv1\bmod(1+i)^3$, the value $i^je((\mathrm{Im}_i\log u\bmod128)/128)$ is multiplicative since $v_2((1+i)^3)=3/2>1$. The value on $\exp(4i)$ has order 32, so the ratio has order at least 16. Rational odd units contribute their sign modulo four. The rational logarithm remaining after removing that sign contributes zero imaginary part.
* These restrictions give the two unit factors of the quadratic base character of discriminant $-68$. Together they cancel the phase on $\{\pm1\}$. Consequently on finite ideles $y$ of principal ideal $(x)$ the rule $(x/|x|)^{-1}\vartheta(y/x)$ is independent of generator. Assigning the specified fourth root on the idele $t$ with entry 3 at $\mathfrak p$ extends the character, since $t^4$ has the principal ideal just computed. Its restriction on rational ideles follows by rational principality and the real sign. The half-open argument interval chooses exactly one root. Any alternative differs by an unramified class character, which preserves the proof but need not preserve the tensor.
* At every split prime the infinite-order test of §6 applies since the field is imaginary quadratic. Thus here **the whole restriction is irreducible**, with no choice of split constituent. The determinant of the eight lines is $\nu$, and the signed determinant of the form is $+1$. The two ramified words are $0$ and $(0,1,0,1,0,1,0,1)$ at 2 and 17 respectively. The latter cancels the real word under the specified global datum. Their weights are even. Interchanging only the real sign convention without transporting finite labels would change the equation. The tensor occurs once and has zero contribution from trivial upstairs center.

## 8. Reproducible controls

The finite script independently enumerates all candidate subgroups for several **nonminimal** positive-image depths, tests local coboundaries by solving simultaneously, checks the form counts and the two word counts, and distinguishes the detector orders. The analytic and global arguments are separate from these checks.

~~~python
from math import gcd, isqrt
from collections import Counter

tests = 0
for r in range(3, 9):
    m = 2**r
    for s in range(2, r):
        H = {x for x in range(m) if x % (2**s) in (1, 2**s-1)}
        def powers(x):
            P = set()
            a = 1
            while a not in P:
                P.add(a)
                a = a*x % m
            return P
        cyclic = {frozenset(powers(x)) for x in H}
        subs = {frozenset(x*y % m for x in A for y in B)
                for A in cyclic for B in cyclic}
        def f(x):
            return 0 if x % (2**(s+1)) in (1, 2**(s+1)-1) else m//2
        for U in subs:
            sol = any(all((x-1)*a % m == f(x) for x in U)
                      for a in range(m))
            assert sol == (U != H)
            assert (len({x % (2**(s+1)) for x in U}) == 4) == (U == H)
            tests += 1

def forms(d):
    for a in range(1, isqrt(4*d//3)+1):
        for b in range(-a+1, a+1):
            c, rem = divmod(b*b+4*d, 4*a)
            if rem or a > c or (a == c and b < 0) or gcd(a,b,c) > 1:
                continue
            yield a,b,c
for d,h in [(17,4),(41,8)]:
    R = list(forms(d))
    assert len(R) == h
    assert sum(b == 0 or b == a or a == c for a,b,c in R) == 2
    # Characters indexed by t on the cyclic square subgroup of order h/2
    orders = {(h//2)//gcd(t,h//2) for t in range(1,h//2,2)}
    assert orders == {h//2}
assert 8**2 + 17 == 3**4 and (8+1) % 3 == 0 and (8-1) % 3 != 0
assert 1 + 17 == 2*3**2
even = [i for i in range(256) if i.bit_count() % 2 == 0]
counts = Counter(a ^ b for a in even for b in even)
assert counts[0xaa] == 128 and counts[1] == 0
assert counts[0xaa]**2 == 2**14  # three places, first two free
for m in (16,17):
    I = set(range(8))
    assert [a for a in range(m) if {(j+a)%m for j in I} == I] == [0]
print(tests, "subgroup tests passed, 128 admitted pairs")
~~~

The central defect is a power obstruction on rational norm-one points. The negative action is a geometric fact about the compact quotient. The individual count further uses support, packet multiplicity, local twisting and analytic rigidity. Keeping those statements separate allows the first two to be used independently of the last.
