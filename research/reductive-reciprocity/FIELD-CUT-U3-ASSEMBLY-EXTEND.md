# Projective inversion for definite special unitary groups of cubic division algebras

## Result

Let $E=\mathbf Q(i)$, let $D/E$ be a central division algebra of degree three with positive unitary involution $*$, and put
$$
 G=U(D,*),\qquad H=SU(D,*),\qquad T=U_{E/\mathbf Q}(1),\qquad d=\mathrm{Nrd}:G\to T .
$$
Let $S$ be the nonempty set of rational primes where a division projection occurs. They are split in $E$, since at an invariant place the Brauer invariant equals its negative and has order dividing three. Choose one projection $w$ over each split place. Use the compact real form and the identifications with the matrix group $U(-I_3)$ off $S$ by similarity, integral almost everywhere. All groups here are isometry groups.

**Conditional classification.** Under the inputs of §1, the projective inverse of [All shapes][All] extends to every such $H$, at all levels and compact types. Only the irreducible cubic row with a discrete test at every division prime and the triple character row survive. The first always has an occurring tensor when the tests pass. For an individual tensor selected as in §2 the exact multiplicity on the cubic row is
$$
                         3^{k+d_9}.
$$
Here $k$ counts nonsplit finite places where three different upstairs packet members restrict to the specified local constituent, and $d_9$ counts **division** places whose standard WD parameter admits nine self-twists. The latter depends only on the support. The trivial tensor on the triple row occurs once. Every other answer is zero. All multiplicities are in the full discrete spectrum, which is cuspidal by anisotropy.

At $S=\{5\}$ necessarily $d_9=0$. Three local constituents can occur at 5, each once. They do not multiply the answer for one specified tensor. At 37 there can instead be one constituent occurring three times, even with trivial compact type globally. Section 6 realizes all powers $3^k$ on one fixed group at 5 and the extra factor on another group, using cyclic induction. The example needs no inverse Galois-to-cusp hypothesis.

## 1. Inputs and the full-unitary reduction

The following separates the imported results from the restriction calculation. No arithmetic tensor curve manuscript is used.

**Full-unitary interface.** Use the following precise spectral assertion. Apart from $T$-characters through $d$, the $G$ spectrum has simple regular cohomological conjugate-self-dual cuspidal support $\Pi$ on $\mathrm{GL}_3/E$, discrete at the indicated $w$ for every prime in $S$. At these places take ordinary local Jacquet–Langlands to $D_w^\times$. At other split places take the actual $\Pi_w$, at nonsplit finite places the relevant ordinary tempered packet, and at infinity the compact representation of the given infinitesimal character. All relevant choices, spherical almost everywhere, occur independently, each once.

Here are the dependencies of this assertion.

* [Ludwig, *Math. Res. Lett.* 21 (2014), pp. 142–143, Proposition 2.1, Lemma 2.2, Theorem 2.3 and following paragraph][Lu] applies to definite inner forms over an imaginary quadratic field with a division source. It records Rogawski's stable packet image with the one-dimensional exception and discreteness at the division primes and infinity, individual multiplicity one and the componentwise transfer to the matrix group. The forward theorem alone does not imply the converse. The image statement concerns stable packets in Rogawski's terminology. It is important to justify the identification with the modern simple support.
* One way to certify the support independently is [Clozel–Harris–Taylor, §3.3, Proposition 3.3.2(2)–(4), pp. 100–102][CHT] and [Badulescu, Theorems 2.2, 2.7 and 5.1][Ba], as in [Prime local form, §3][Prime]. The totally real field is $\mathbf Q$, the imaginary auxiliary field $E$, the degree odd, and the division set nonempty. One can choose the auxiliary coefficient prime split, greater than three and outside $S$. In the forward direction take the full level limit and trivial auxiliary types, with the dual compact coefficient in the Hom identification. Base change to the multiplicative group of $D$ and global JL give a discrete GL representation with actual split comparison off $S$. Prime degree leaves a cusp or a determinant character by the GL discrete spectrum theorem of [Mœglin–Waldspurger](https://www.numdam.org/item/ASENS_1989_4_22_4_605_0/). In the character case strong approximation for $H$ off a fresh split matrix place forces a global character. Indeed a vector on any translated derived quotient is invariant by that local derived group and hence constant. Surjectivity of $d$ is proved in §3. On the cusp row conjugate duality follows by strong multiplicity one. Temperedness excludes proper induction at a division projection by vanishing of induced characters on the elliptic set and the nonzero extended JL requirement. Thus ordinary discrete JL applies. The descent in CHT is a support statement and by itself would not prescribe every nonsplit member.
* For the all-choices assertion use the **matrix** generic classification [Chen–Zou, Theorems 2.1 and 2.6, Case U1][CZ], including its quasi-split foundations as qualified on pp. 4771–72. A simple conjugate-self-dual cusp of the indicated infinity type has plus parity because the distinct integral angular lines cannot carry an alternating pairing there. Its reduced global component group is trivial. Weak support after the forward transfer is determined by the split comparisons (equivalently use standard base change at good places and uniqueness from the degree-one primes as discussed below). Conversely the matrix simple packet has the required split discrete factors. To avoid any dictionary assumption between packet conventions one may use the compact trace comparison just below to transfer these actual tensors back. For local packet and twisting conventions use [Chen–Zou, Theorems 2.5.1(2),(5),(9), 2.5.3 and 2.5.5][CZl]. The global matrix classification is not applied directly to $D$.

More explicitly, ordinary GL strong multiplicity one by itself does not allow arbitrary omissions at inert primes. For a transferred noncharacter the matrix weak support has the regular arithmetic realization of [All shapes, §§2–3][All] and [Assembly referee, §§2–3][As]. Compare it with the cusp obtained above at both split projections. The omitted places of $E$ have norm $p^2$ and density zero, so Chebotarev identifies the semisimple arithmetic representations. Irreducibility of the latter cusp follows below from discreteness. This excludes every proper sum. Full good comparison now gives the same GL cusp by usual strong multiplicity one. This argument uses only the forward construction for the other shapes, without an inverse in degree two. Alternatively retain the full-unitary interface directly as the spectral input.

**A route to tensor comparison without packet translation.** The compact comparison of [Gaussian trace audit, §§1–4][Trace] specializes to three, with the following changes. At a division prime $p$ use the flag test $3V_3-\frac32(V_{12}+V_{21})+V_{111}$ for division units. Its elliptic integral with centralizer units of mass one is $3/e_P$ for field ramification index $e_P$, by the pointed-chain sum. The proper parabolic average vanishes by the mixed coefficients of $\log((1+X)(1+Y))$. Single-primary semisimple degree three leaves only scalar and elliptic. For arbitrary division tests partition off scalar neighborhoods by common characteristic polynomial cuts on scalar translates of the unit test. This works because each reduced valuation slice is compact and the fibre of $(X-z)^3$ in a division algebra is just $z$. Transfer the remaining compact regular part by [Badulescu, §4.6, p. 26][Ba], cutting to the irreducible polynomial locus. Do this at **every** division prime.

Every surviving nonscalar rational polynomial gives a marked cubic field over $E$ irreducible at every exceptional projection, splitting $D$. Its real fixed field is totally real by compact infinity. The Gram-matrix proof of [Trace, §2][Trace] uses $t^4$ for the norm after scalar adjustment in degree three. The reference discrepancies have even local sum at each base place and zero bits at split division primes, so the same Brauer reciprocity argument aligns the rational classes. Centralizer tori and their measures match. Remaining scalar discrepancy for fixed tests is a constant times evaluation at one on the determinant-valuation-zero spherical algebra at a fresh split place. A nonzero simultaneous annihilator of both finite corners followed by its adjoint forces that constant to vanish. A fixed compact real type projector instead of the constant projector leaves this argument unchanged. The local character calculation retains discrete JL with sign $(-1)^2=1$ or determinant characters by unitary classification in prime degree. A determinant component at even one split place forces the global character row by strong approximation. For arbitrary local tests the equality of traces on finite Hecke corners separates simple modules by finite-dimensional star algebra theory, as in [Spectral audit, §4][Sp]. Finiteness of the list of surviving antecedents on a corner follows by transferring its projector, whose individual surviving traces are nonnegative dimensions. This gives the same individual comparison, with no claim that the transfer preserves products.

**Arithmetic inputs.** Fix geometric Frobenius, a coefficient comparison $\overline{\mathbf Q}_\ell\simeq\mathbf C$, one complex embedding, $e=\chi_\ell$ corresponding to $|\cdot|_E$ and $P=-\mathrm{HT}$ with $P(e)=1$. Use [BLGGT, Theorem 2.1.1][BL] with polarizer $\omega_{E/\mathbf Q}$ and [Caraiani I, Theorems 1.1–1.2][Ca1], [II, Theorem 1.1][Ca2]. The normalized representation is
$$
 R=r_{\ell,\iota}(\Pi)\otimes e,\qquad
 \iota\mathrm{WD}_u(R)^{F\text{-ss}}=\mathrm{rec}(\Pi_u).
$$
The standard uncorrected comparison has twist $|\det|^{-1}$. The multiplier on $\Gamma_E$ before correction is $e^{-2}$. With decreasing angular list $a$ and $\lambda=a-(1,0,-1)$ the dual coefficient has $\mu_j=-\lambda_{4-j}$, so $\mathrm{HT}_j(r)=\mu_j+3-j=1-a_{4-j}$ as a list. The correction restores $a$. Discreteness at **one** division projection forces absolute irreducibility at every coefficient prime, since a direct sum would decompose the Frobenius-semisimplified WD object including its monodromy, also at $\ell$. This dispenses with a general all-prime irreducibility argument. Odd dimension forces the nonsingular conjugate-dual form to be symmetric by Schur's lemma and transposition.

For the inverse on arbitrary input assume only that a regular irreducible geometric conjugate-self-dual three-space passing the division tests has a unitary cuspidal match with the stated good polynomials and integral angular list $(z/\bar z)^{a_j}$. This is the extra GL hypothesis. With a supplied cusp it is unnecessary. Full bad-place comparison follows by identifying the attached semisimple representation at good places, then applying the compatibility above.

## 2. Algorithm on a projective input

Use a continuous section of $PGL_3(\overline{\mathbf Q}_\ell)\rtimes\mathrm{Gal}(E/\mathbf Q)$ over the quadratic quotient with inverse transpose action, modulo a single projective conjugation. Assume finite coefficients after enlargement, finite ramification, reductive closure on $\Gamma_E$, de Rham adjoint and three distinct labelled projective entries. Use the geometric free-determinant lift of [Free-lift referee, §§1–4][Lift] as in [Period referee][Per]. The outside square condition permits only a symmetric matrix in odd dimension. No determinant-one or fixed-conductor lift is required. If the lifting lemma is not taken as input, the theorem applies verbatim to sections supplied with a geometric unitary lift. Denote its restriction by $R$. It is semisimple since any connected unipotent radical of its algebraic closure would project trivially and a scalar torus has no nontrivial unipotents.

1. If up to common anticyclotomic geometric twist $R=e\oplus1\oplus e^{-1}$, return the trivial representation once. Every reduced-norm character gives this same projective support at good split places. There is a distinction at a division projection between this semisimple evaluated sum and the discrete inverse JL of the character, which has one length-three Deligne string. For instance the symmetric square of the Kummer extension of $1$ by $e$ for $\prod_{p\in S}p$, twisted by $e^{-1}$, realizes that Jordan block at all division primes and no monodromy at other finite places. The Kummer valuation criterion at $\ell$ uses semistable comparison. This is an optional mixed model, with no extra copy attached to its extension class.
2. Otherwise require $R$ irreducible and at every $w$ above $S$ require either an irreducible three-dimensional Weil representation or a character times the three-dimensional irreducible Deligne representation. Use the entire Frobenius-semisimplified WD pair. All failures return the empty set. In particular the endoscopic and double rows of the matrix problem disappear. The surviving noncharacter row is tempered.
3. At infinity return Dynkin labels $(a_1-a_2-1,a_2-a_3-1)$. At a split matrix place use local GL LLC, at a division place inverse ordinary JL from the discrete GL representation. Choose an actual constituent on the derived group in each case. Use the spherical constituent almost everywhere. Local counts are in §4.
4. At a nonsplit finite place take the distinct conjugate-orthogonal simple types in the WD parameter with multiplicities $m_j$. Use binary labels $u$ with $\sum m_j u_j=0\bmod2$, for the signed-determinant-one presentation $-I_3$. On a simple type the plus condition for an outside lift $s_0$ is the existence of a nonsingular form with $A(g)^t B A(s_0gs_0^{-1})=B$ and $B^t=B A(s_0^2)$, with the Deligne group unchanged. Include this square even for unramified characters. Use label orbits under parameter-preserving determinant twists. In each orbit take a member and choose an actual constituent of its restriction. The orbit is counted once as a set of choices of derived tensors. Its size contributes to the multiplicity of each such tensor. The nontrivial orbit sizes are three, counted by $k$.

These instructions label the fibre by local representations, without requiring a canonical numbering of the derived constituents. Section 5 explains why the arithmetic input can be recovered from the full projective split spectra and why a different lift changes no outputs.

## 3. Restriction without a determinant section

The matrix section $\mathrm{diag}(t,1,1)$ is unavailable. This adapts [Central U3, §§2–3][Cent] and the determinant integral in [Spectral referee, §5][Rig]. Replace it by the following weaker fact. The morphism $d$ is onto on rational points, on local points and on adeles. Over an algebraic closure a fibre is a torsor for the simply connected group $H$. At infinity use a unitary diagonal element, at split division places use the reduced norm (unramified maximal subfield for units and a division uniformizer for valuation one), elsewhere use a matrix coordinate in an orthogonal basis. The simply connected Hasse principle gives rational surjectivity. Equivalently given $t\in T(\mathbf Q)$ choose $h\in D^\times$ of norm $t$ by Hasse–Schilling–Maass. The positive $h^{-*}h^{-1}$ has reduced norm one, so equals $k^*k$ with reduced norm of $k$ one by [Prasad–Rapinchuk, Lemma 4.3][PR]. Then $kh$ works. Local lifts preserve the standard compact units almost everywhere. This proves adelic surjectivity and the map is open by the local submersion theorem and restricted products.

Write $[U]=U(\mathbf Q)\backslash U(\mathbf A)$ and use invariant probability measures. The identity fibre of $[G]\to[T]$ is exactly $[H]$ by rational surjectivity. For smooth finite-level and compact-type $f,g$ define
$$
 F(t)=\int_{[H]} f(hx)\overline{g(hx)}\,dh,\qquad d(x)=t
$$
with an adelic representative for $t$. A change of lift is absorbed by right translation on $[H]$. A rational change of representative can be lifted rationally and induces a probability-preserving conjugation of $[H]$. These conditional measures integrated against Haar on $[T]$ give the invariant probability on $[G]$ by right invariance. The function has finite Fourier expansion by the common open finite level and compact real types. Fourier inversion gives
$$
 \langle f|_{[H]},g|_{[H]}\rangle
 =\sum_{\eta\in\widehat{[T]}}\langle f,(\eta\circ d)g\rangle .
$$
No global choice of homomorphic lifts was used. The closed fibre is compact. Continuous extension, finite-level averaging and compact real Peter–Weyl approximation show density of restrictions of the algebraic spectral sum. One should not restrict arbitrary $L^2$ functions to this fibre.

There are no nontrivial global automorphic determinant stabilizers. On a character this is immediate. Otherwise the central scalar forces $\eta^3=1$. The pullback via $q(x)=x/\bar x$ gives an anticyclotomic cubic self-twist of $R$ by split comparison and Chebotarev. A nontrivial such twist would make $R$ induced from a geometric line on a cyclic cubic extension $L'/E$. Indeed normalize a self-intertwiner to cube one. The three eigenspaces are permuted transitively and are lines. Anticyclotomicity makes $L'/\mathbf Q$ an $S_3$ extension with complex conjugation a transposition. For the algebraic infinity exponents $a_g$ of that line, the monomial on a finite-index unit subgroup is one. Apply every field automorphism to this algebraic equality before taking absolute logarithms. Dirichlet's unit theorem gives $a_g+a_{\tau g}$ constant for every transposition $\tau$, with the same constant by summing. Products force invariance under $A_3$, contradicting regularity over a single label of $E$. Surjectivity of $q$ then kills $\eta$. Ordinary cubic self-twists fixed by conjugation are quite possible, as §6 illustrates.

Consequently each individual upstairs copy restricts isometrically as an abstract $H(\mathbf A)$ representation. Distinct global twist orbits give orthogonal images, and automorphic determinant twists give identical restricted functions. This argument also works for orthogonal copies on the same representation. Density proves exhaustion by the resulting Hilbert sum. This part needs only the forward support and the character description. Even without independent local packet selection, the multiplicity is the sum over **actually occurring** upstairs determinant orbits of upstairs multiplicity times local restriction multiplicities, with zero for nonoverlap.

## 4. Clifford theory and the division correction

For irreducible unitary $\pi_v$ write $X_v$ for its self-twists by characters of $T_v$ via $d$. At a finite place $G_v/(Z_v H_v)=T_v/T_v^3$ is finite. The bounded commutant for $H_v$ equals that for $Z_vH_v$, and Fourier decomposition for this quotient gives one intertwining line per self-twist by Schur. Hence
$$
 \dim\mathrm{End}_{H_v}\pi_v=|X_v|=r_v m_v^2,
$$
where $r_v$ is the number of distinct constituents and $m_v$ their common multiplicity. The finite-dimensional star algebra gives the decomposition and transitivity follows by irreducibility upstairs. Two restrictions overlap exactly for determinant translates. Indeed the ratio of central characters kills $T_v[3]$, descends through cubing and extends from $T_v^3$. After alignment, a nonzero restricted intertwiner has a nonzero Fourier component intertwining a determinant twist. At infinity the center times the derived group is the whole group.

* At a split matrix place $\pi_v$ is tempered generic on the cubic row. Normalize every self-intertwiner to preserve one Whittaker functional. Uniqueness gives the group law, so the commutant is commutative even for nine twists. Thus $r_v=|X_v|$, $m_v=1$.
* For nonsplit finite $v$ the cubic quotient is cyclic or trivial. At 2 the norm-one group is pro-two, at 3 the unramified principal norm-one units have a rank-one $\mathbf Z_3$ logarithm and residue quotient of order four, and elsewhere use cyclic residue units and a pro-$p$ kernel. A cyclic intertwiner can be normalized to have finite order. Again $m_v=1$. Use the subgroup fixing the **label** for $X_v$. A nontrivial cubic twist preserving the parameter either preserves an irreducible Weil three-space, with a unique allowed label, or cycles three distinct lines. Indeed a line has orbit length three, and a character times a Deligne triple has trivial stabilizer. In the cycling case conjugate duality commutes with the translation, so acts trivially as an involution of this three-cycle. All lines are plus by relevance and multiplicity one. The labels are $000,110,101,011$. The first is fixed, giving three constituents once each. The other three are transitive with trivial individual stabilizer. Their common restriction is irreducible. They account for one unit of $k$ because **three distinct global words** are available on a simple support.
* At $p\in S$ use the WD self-twist group by standard LLC and JL twisting. A Deligne triple has $X_p=1$. For an irreducible Weil three-space it is elementary abelian of size $1,3,9$ by the determinant and the nine-dimensional endomorphism representation. At 5 the unit group $\mathbf Z_5^\times$ has no cubic quotient. Thus $X_5$ is at most the cubic valuation group. A nontrivial stabilizer is equivalent to induction of a line from the unramified cubic field by the eigenspace argument of §3 and the converse by twisting. **Only** $(r_5,m_5)=(1,1),(3,1)$ occur. The cyclic proof uses no Whittaker model on the division group. With an unramified self-twist the three constituents are permuted transitively by a division uniformizer.

For general $p\in S$ with nine twists the conclusion changes. Let $\phi$ be the irreducible Weil lift. The centralizer of its projectivization in $PGL_3$ is exactly $X_p$ by Schur. Its preimage in $SL_3$ is a central extension of order 27 by $\mu_3$. The commutator form on $X_p$ is nonzero. Otherwise all nine lifts commute and are simultaneously diagonalizable, whereas they lie on nine linearly independent eigenlines in $\mathrm{End}(\phi)$ under conjugation. Thus the alternating form is nondegenerate. For either nontrivial central character there is one irreducible of dimension three. For instance induce an extension of the central character from the preimage of a line, whose three conjugates are distinct, then count dimensions. By [Aubert–Baum–Plymen–Solleveld, Theorem 3.3(a),(b), revised author version p. 15][AB] ([published article][ABj], [earlier numbering 3.2][ABe]), the division inner character is primitive on $\mu_3$ and the restriction multiplicity is the enhancement dimension. Hence
$$
                 |X_p|=9\quad\Longrightarrow\quad(r_p,m_p)=(1,3).
$$
The inverse division invariant exchanges primitive central characters and gives the same numbers. For the split group the trivial central character gives nine lines. This is the precise obstruction to carrying over the matrix multiplicity-free assertion.

At almost all primes the reference spherical vector lies in one constituent. At good split places a nontrivial determinant-unit action on derived hyperspecial invariants would give a ramified determinant twist with spherical vectors, impossible by inertia. At good inert places the same follows from unramified Hilbert 90 on units. The trivial action gives the unique spherical line. Expanding finite deviations from this tail gives the orthogonal sum of restricted tensors, with each local multiplicity multiplied only at the finitely many exceptional places. This avoids counting an infinite product of choices as a multiplicity.

## 5. Why this is the full fibre

For clarity, the projective rigidity needed here has a short proof. Compare semisimple three-spaces $R,R'$ of the admitted shapes with equal projective Frobenius classes at almost all split primes, using both projections or conjugate duality. Chebotarev gives the characteristic-polynomial condition on the entire joint algebraic monodromy group. It is closed by adjoining a cube root of the determinant ratio and projecting the closed equality on that finite cover. The identity component is reductive. On its maximal torus a single permutation matches the weight lists up to a translation by irreducibility of the torus and the finite closed cover. Translation is unique by torsion-freeness, hence Weyl invariant and a character of the connected group. Highest weights align the projective restrictions there. Repeated connected summands would repeat labelled weights over the finite extension cutting out the components.

For these shapes the connected restriction is either irreducible or three distinct lines, since an irreducible whole representation permutes connected isotypic summands transitively. In the first case the projective centralizer is trivial by uniqueness of translation and Schur. In the second the discrepancy is a cocycle on the components with values in the three-coordinate torus modulo scalars, permuted by the component action. On a coset fixing the lines vary the connected torus. A fixed permutation must work throughout, and the weight differences force identity permutation and scalar discrepancy. The cocycle thus descends to a subgroup of $S_3$. For an order-two generator normalize the fixed entry to one and the other two become reciprocal, a coboundary. For a three-cycle normalize to product one and solve the cyclic ratios. For $S_3$ restriction and corestriction kill the class by both indices two and three. This proves simultaneous projective conjugacy, including disconnected induction examples.

The scalar ratio $\chi$ on $\Gamma_E$ is geometric as a line in the Hom space. Conjugate duality makes $\xi=\chi\chi^c$ a self-twist with $\xi^3=1$ and $\xi^c=\xi$. Replacing $\chi$ by $\chi\xi$ preserves the isomorphism and gives conjugate product one. The geometric character is an algebraic Hecke character trivial on base ideles since it kills norms and its integral opposite exponents exclude the quadratic character at infinity. Thus it factors through $q$. After alignment any two symmetric outside forms differ by congruence in the commutant, using a polynomial square root of the ratio, which is self-adjoint for the first form. This identifies the full projective sections. See [Spectral referee, §§1,4–5][Rig] for the broader matrix argument.

Any overlapping upstairs competitor must therefore, after one automorphic determinant twist, have the same arithmetic support. Good comparison and GL strong multiplicity one now identify the cusp. Conversely a further automorphic twist within this aligned list would be a forbidden anticyclotomic self-twist. On a simple support the global component constraint is empty, so the allowed nonsplit words containing the prescribed tensor number exactly $3^k$. Each contributes $3^{d_9}$ by §4. This proves the formula. It also proves independence of all choices of geometric lift and shows why projective support without local labels cannot name one tensor.

## 6. Two actual families and a negative control

Let $M=\mathbf Q(\zeta_7)^+$, $L=ME$. Take $S=\{5\}$ or $\{5,37\}$, with $\pi_5=2+i,\ \pi_{37}=6+i$. Use the algebra
$$
 D=(L/E,\sigma,\prod_{p\in S}\pi_p/\bar\pi_p)
$$
where $\sigma$ is fifth powering on the real cyclotomic field, and the involution conjugates $L$ over $M$ and inverts the cyclic generator. Both primes have order three modulo seven up to sign. Valuations $\pm1$ give division at the two projections of each prime. At 7 the residue ratio has order dividing eight and is a cube by Hensel. Elsewhere unramified units are norms. The archimedean shift matrix has a wrap of absolute value one, so the involution is positive. This is a two-place variant of [Prime local form, §5][Prime].

Choose any $b\ge0$ distinct rational primes $r\equiv83\bmod84$, for instance from $83,167,251,419,503,587,839,1091$ or further by Dirichlet. They split completely in $M$, are inert in $E$, and satisfy $3\mid r+1$. Prescribe a character of $U_{L/M}(1)$ as follows.

* At the three real places take powers $1,0,-1$.
* At the unique place of $M$ over 5, using the split $L/M$ projection, take on units a character of exact order 31 on $\mathbf F_{5^3}^\times$.
* When 37 is in $S$, prescribe likewise a character of exact order 27 on $\mathbf F_{37^3}^\times$.
* At the three places over each $r$ prescribe $1,\lambda_r,\lambda_r^2$ on the entire compact local torus, where $\lambda_r$ is a residue character of order three. Give every other finite maximal compact trivial character.

The norm-one integral units are precisely $\mu_4$ by Kronecker and the cyclic sextic field's unique quadratic subfield (the cyclotomic fields of degree six do not have quadratic subfield $\mathbf Q(i)$). The finite characters have odd order and the real exponents sum to zero. Thus these data extend across rational points, then across the remaining finite class quotient by circle divisibility. Finiteness follows also from the ideal map $I\mapsto I/\bar I$ on split valuation data. Pull back by $x/\bar x$ to a unitary algebraic character $\theta$ of $L$, trivial on $M$ ideles. Its three conjugates are distinct by infinity. Cyclic automorphic induction [Arthur–Clozel, Chapter 3, Theorems 4.2(e), 5.1, 6.2, pp. 202, 212, 215–217][AC] gives a conjugate-self-dual cusp on $\mathrm{GL}_3/E$, cohomological with trivial compact type. The induced arithmetic character representation is irreducible by the same conjugacy test. Its good polynomials identify it with the normalized $R$ by Chebotarev, so the full local calculations follow by Caraiani even if induction is initially compared only at good places. Equivalently compute the monomial WD objects at each place using another coefficient prime to avoid coefficient-place issues.

At a selected division prime $p$ the three inertia characters have exponents $a,pa,p^2a$ modulo $N=p^3-1$, where $a=N/m$ and $m=31,27$ respectively, up to common generator choice. They are distinct and permuted transitively by Frobenius, giving irreducible Weil type. In both cases the order-three unramified twists preserve induction. At 37 the Frobenius ratio on units has order $27/\gcd(27,36)=3$ and comes by norm from the residue field of the base. Extend that base character trivially on a uniformizer. Its restriction by norm to the unramified cubic field agrees with the Frobenius ratio on the uniformizer too, since Frobenius fixes it. Hence there is a second independent cubic self-twist. This forces nine by dimension.

Here is an independent local check in the elementary depth-zero model. Induce the residue character, extended over scalar uniformizer powers, from the product of units and the center in the division algebra. The orbit has length three so induction is irreducible. The norm-one group reduces onto the kernel of the finite field norm (use Teichmüller lifts). Restriction gives the three exponents modulo $N/(p-1)$, up to Frobenius orientation. They are $4,20,7$ at 5, but $469,469,469$ at 37. This calculation exhibits both Clifford patterns without invoking a formula for the rectifying character of tame JL. The assertion for the actual transferred representation uses the WD self-twists and [ABPS][AB] above.

At each $r$ the three distinct plus characters are precisely one cubic orbit. Choose the nonzero even label orbit at $j$ of the $b$ primes and the zero label at the others. Outside this list there are no other moving nonsplit places. At 7 the norm-one residue group has order eight, at 2 the torus is pro-two, and at the remaining inert places the unramified parameter cannot have a ramified self-twist. This includes 3 when unramified. Thus the selected tensor has multiplicity $3^j$ on the first group and $3^{j+1}$ on the second. No global sign equation was dropped, since the cusp is simple. The ordinary induction self-twist from $L/E$ is fixed by complex conjugation, explaining why it contributes no global determinant divisor.

More quantitatively, freeze one restricted constituent at each place outside the $b$ primes and 5, spherical wherever possible. Vary all constituents at 5 and the $b$ primes. For $\delta=0$ or $1$ according as 37 is absent or present, the resulting slice has
$$
 \#\{\text{distinct tensors of multiplicity }3^{j+\delta}\}
       =3\binom bj 3^{b-j}.
$$
Indeed the stationary choice gives three constituents and the moving one gives one. This is $3\cdot4^b$ tensors and $3^{1+\delta}6^b$ copies. It is not the total fibre cardinality. Infinitely many split matrix primes inert in $L/E$ give an unramified cubic self-twist, hence three local constituents. Finite departures from the spherical tail there give countably infinitely many tensors in each attained multiplicity stratum. Such primes exist by Chebotarev for $L/\mathbf Q$.

**Failure test.** Replace only the order-31 unit prescription by the trivial one before extending globally. All conjugates are still distinct at infinity. Locally at 5 an unramified character of the cubic field extends by taking a cube root of its Frobenius value. The induction splits into three unramified lines with zero monodromy. This equally regular irreducible global input has empty division fibre. Allowing a projective scalar twist cannot make that local direct sum discrete.

**Reproducible finite controls** (Python 3, standard library).

~~~python
from math import gcd, comb, isqrt
for p,m,expected in [(5,31,[4,20,7]),(37,27,[469]*3)]:
    assert p%4==1 and p%7 not in (1,6) and pow(p,3,7) in (1,6)
    N=p**3-1
    assert N%m==0
    a=N//m
    ex=[a*pow(p,i,N)%N for i in range(3)]
    assert len(set(ex))==3
    assert [x%(N//(p-1)) for x in ex]==expected
    assert m//gcd(m,p-1)==(31 if p==5 else 3)
for r in [83,167,251,419,503,587,839,1091]:
    assert all(r%i for i in range(2,isqrt(r)+1))
    assert r%84==83 and (r+1)%3==0
for b in range(9):
    counts=[3*comb(b,j)*3**(b-j) for j in range(b+1)]
    assert sum(counts)==3*4**b
    for delta in [0,1]:
        assert sum(n*3**(j+delta) for j,n in enumerate(counts))==3**(1+delta)*6**b
~~~

**Scope.** The determinant-fibre argument and the local correction explain the additional work for division forms. At 5 no local multiplicity defect remains. At 37 a projected parameter with nine self-twists genuinely requires the inner central character. The arithmetic inverse still needs the stated GL match for arbitrary inputs, and the closed word count uses full-unitary packet occurrence. Neither is inferred from the number of available local labels. The cyclic families supply their own GL match.

[Cent]: https://github.com/jawest/langlands-atg/blob/5dc615f0aadc1e93d692549c1e8b2d7e4c79d180/research/reductive-reciprocity/FIELD-CUT-CENTRAL-U3.md
[All]: https://github.com/jawest/langlands-atg/blob/5dc615f0aadc1e93d692549c1e8b2d7e4c79d180/research/reductive-reciprocity/FIELD-CUT-SU3-ALL-SHAPES.md
[As]: https://github.com/jawest/langlands-atg/blob/5dc615f0aadc1e93d692549c1e8b2d7e4c79d180/research/reductive-reciprocity/FIELD-CUT-SU3-ASSEMBLY-REFEREE.md
[Rig]: https://github.com/jawest/langlands-atg/blob/5dc615f0aadc1e93d692549c1e8b2d7e4c79d180/research/reductive-reciprocity/FIELD-CUT-SU3-SPECTRAL-REFEREE.md
[Lift]: https://github.com/jawest/langlands-atg/blob/5dc615f0aadc1e93d692549c1e8b2d7e4c79d180/research/reductive-reciprocity/FIELD-CUT-FREE-LIFT-REFEREE.md
[Per]: https://github.com/jawest/langlands-atg/blob/5dc615f0aadc1e93d692549c1e8b2d7e4c79d180/research/reductive-reciprocity/FIELD-CUT-SU3-PERIOD-REFEREE.md
[Prime]: https://github.com/jawest/langlands-atg/blob/5dc615f0aadc1e93d692549c1e8b2d7e4c79d180/research/reductive-reciprocity/FIELD-CUT-PRIME-LOCAL-FORM.md
[Trace]: https://github.com/jawest/langlands-atg/blob/5dc615f0aadc1e93d692549c1e8b2d7e4c79d180/research/reductive-reciprocity/FIELD-CUT-U5-403-TRANSFER.md
[Sp]: https://github.com/jawest/langlands-atg/blob/5dc615f0aadc1e93d692549c1e8b2d7e4c79d180/research/reductive-reciprocity/FIELD-CUT-U5-SPECTRAL-REFEREE.md
[Lu]: https://arxiv.org/pdf/1208.1252#page=2
[CHT]: https://www.numdam.org/article/PMIHES_2008__108__1_0.pdf#page=100
[Ba]: https://arxiv.org/pdf/0704.2920#page=29
[CZ]: https://ems.press/content/serial-article-files/51452?nt=1#page=12
[CZl]: https://arxiv.org/pdf/2008.01771#page=7
[BL]: https://arxiv.org/pdf/1010.2561v4#page=33
[Ca1]: https://arxiv.org/pdf/1010.2188#page=1
[Ca2]: https://arxiv.org/pdf/1202.4683#page=1
[PR]: https://arxiv.org/pdf/0806.0596#page=16
[AB]: https://www.math.ru.nl/~solleveld/innerFormsSLn.pdf#page=15
[ABe]: https://arxiv.org/pdf/1305.2638#page=12
[ABj]: https://doi.org/10.1186/s40687-016-0079-4
[AC]: https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218
