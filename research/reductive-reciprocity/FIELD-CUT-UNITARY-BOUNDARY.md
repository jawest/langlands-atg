# The division-algebra boundary of the definite U(3) inverse

A comparison with [the Hermitian-space criterion](https://github.com/jawest/langlands-atg/blob/24cb1089ae2bceb6685bdb5ad17d1318ca60a194/research/reductive-reciprocity/FIELD-CUT-FIELD-REFEREE.md).

**Research draft for review.** The trace comparison in §§3–4 needs independent review; the conclusions below depend on it as well as the named inputs. For a genuine degree-three division algebra the list shortens to a simple cubic block, discrete at every division place, and reduced-norm characters. The simple block has *all* its positive-form local tempered choices independently, with multiplicity one. A character of a local division group alone cannot distinguish the two global rows. Its classical local Jacquet–Langlands image is a Steinberg twist even when it belongs to a global character whose evaluated support has zero monodromy.

Below I give a direct comparison of compact quotients. This is an argument for the field extension of the result, not an attribution of an arbitrary-field division theorem to a paper about Hermitian spaces. It also avoids equating the packet conventions of two endoscopic classifications.

## 1. The statement

Let $F$ be totally real, $E/F$ CM quadratic, and $D/E$ a central division algebra of degree three with an involution $*$ of the second kind, definite at every real place. Put
$$
 G=U(D,*),\qquad H=U_{E/F}(-I_3).
$$
We consider the full unitary groups. Write $S$ for the nonempty set of finite places of $F$ where $D$ is nonsplit upstairs. At a place fixed by complex conjugation the local Brauer invariant is its own negative and is killed by 3, hence zero. Thus $S$ consists of split places with opposite invariants $\pm1/3$ upstairs. Fix one projection $w$ at each. Then $G_v=D_w^\times$ and $H_v=GL_3(F_v)$. Elsewhere fix group identifications from algebra isomorphisms and similarity of forms, integral almost everywhere. At a nonsplit finite place odd-dimensional Hermitian spaces become isometric after scaling to equal determinant class. At infinity definiteness gives the same assertion. These identifications preserve the standard center and determinant. There is no restriction on finite ramification of $E/F$, class numbers, parity of $[F:\mathbf Q]$, or residue characteristic.

Use the two-way GL hypothesis of [the geometric criterion §2](https://github.com/jawest/langlands-atg/blob/24cb1089ae2bceb6685bdb5ad17d1318ca60a194/research/reductive-reciprocity/FIELD-CUT-U3-COMPLETENESS.md#2-the-precise-gl-input-and-the-sign-of-the-weights) in degree **three** over $E$: geometric irreducibles and L-algebraic cusps have irreducible/cuspidal counterparts with cofinite standard matching and the labelled archimedean comparison. Only the conjugate-self-dual instances are needed. Rank one uses class field theory. This is the conventional mathematical hypothesis, not a formalization claim. In particular $\mathrm{HT}(e)=-1$ for cyclotomic $e$, corresponding to $|\cdot|_E$ in geometric reciprocity. No GL2 inverse is needed on this branch.

**Arithmetic criterion.** For a semisimple geometric three-space $R$ over $\Gamma_E$, classify by cofinite evaluated standard support, with the untwisted convention. There are exactly the following possibilities.

1. $R$ irreducible, $R^c\simeq R^\vee$, the three labelled $P_j=-\mathrm{HT}_j$ distinct at each complex embedding, and at every chosen $w$ over $S$ the Frobenius-semisimplified WD with its Deligne factor is discrete. Explicitly it is either an irreducible three-dimensional Weil representation with zero monodromy, or $\chi\boxtimes S_3$ with $\chi$ a character and $S_3$ the three-dimensional Deligne representation. Use the potentially semistable comparison also above the coefficient prime. At $S$ take the inverse local JL of the corresponding $GL_3$ discrete series. Elsewhere take the unique split member or any nonsplit positive-form tempered packet member. At infinity order $P_j$ decreasingly and subtract $(1,0,-1)$ for the compact highest weight. Every such tensor occurs exactly once.
2. $R=ye\oplus y\oplus ye^{-1}$ with $yy^c=1$. If $Y$ is the Hecke character of $y$, write $Y(a)=\nu(a/a^c)$. The sole member is $\nu\circ\mathrm{Nrd}$, of multiplicity one.

Every other input has empty fibre. Conversely every discrete tensor on $G$ arises in this list with unique semisimple $R$. The split choice of $w$ may be reversed using the dual projection. At finite nonsplit places for row 1, take the distinct conjugate-orthogonal simple types of the local parameter, with multiplicities $m_i$. The allowed character bits are precisely $\sum m_i u_i=0\bmod2$. They are forced at almost all places. There is no global relation between different places in this row.

For an arbitrary compact-at-infinity rank-three unitary group of this algebra-with-involution kind the algebra is either split or division, by primality. In the split case use the Hermitian criterion, which retains the other shapes and requires its own inputs. A definite group at all archimedean places forces a totally real base and nonsplit archimedean extension, since complex or split places would have noncompact general linear groups.

## 2. Which results actually address division forms?

[Rogawski, *Automorphic Representations of Unitary Groups in Three Variables*, Chapter 14, pp. 232–245](https://www.jstor.org/stable/j.ctt1bd6jtv.17) announces the inner-form packet comparison in its opening and starts with rational conjugacy. I checked the [original chapter preview](https://www.jstor.org/stable/j.ctt1bd6jtv), but could not inspect the complete text of §14.6. The precise numbered attributions below are checked against published quotations.

* [Judith Ludwig, Math. Res. Lett. 21 (2014), §2 pp. 142–143](https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806603658349408257-1806603658349408257-e827324c026543d0f469c7a8a26ddbf1.pdf#page=2) cites Rogawski Theorem 14.6.3 for stability on division forms, Proposition 14.6.2 for the packet bijection, and equation (14.6.2) for multiplicity. Her Proposition 2.1 imposes discreteness at the division places and infinity, with the one-dimensional exception. Lemma 2.2 gives multiplicity one. Theorem 2.3 transfers noncharacters and the next paragraph treats norm characters separately. Her setup is **imaginary quadratic over $\mathbf Q$**. Theorem 2.3 in isolation is a forward implication. The packet image is essential for an inverse.
* [Chen–Zou, JEMS 27, §2, Theorems 2.1 and 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=7) concern classical spaces in Case U. They apply to $H$. A split local pure Hermitian form cannot yield $D_w^\times$, as $H^1(F_v,GL_3)=1$. [Kaletha–Mínguez–Shin–White, §0.3 and Theorem 1.7.1](https://arxiv.org/pdf/1409.3731) discuss more general inner twists. No appeal to the general preprint classification or to a nongeneric extension of its generic theorem is required below.
* [Badulescu, local Theorem 2.2 and §4.6](https://arxiv.org/pdf/0704.2920#page=7) records the Deligne–Kazhdan–Vignéras character identity and regular-support transfers. His global Theorem 5.1 is for inner general linear groups. Moreover §4.6 imposes regular support. Throwing away all tests near the center and then using linear independence on an infinite automorphic sum would leave a gap. We fill that gap explicitly.

## 3. A comparison of the two compact quotients

We prove the following identity for arbitrary factorizable smooth tests on $G$, finite under the compact real groups. Use the same tests on $H$ away from $S$. At $v\in S$ transfer a test $f_D$ to $f_*$ on $GL_3$ with equal orbital integrals on corresponding regular elliptic classes, zero orbital integrals on all noncentral semisimple classes not corresponding. Match centralizer measures by the characteristic polynomial on fields. Then
$$
                 \mathrm{tr}R_G(f)=\mathrm{tr}R_H(f_*).        \tag{8}
$$
Here $R$ denotes the full right regular action on the automorphic quotient. We do not impose a comparison at scalar elements. The ordinary compact trace formula is enough: periodize the convolution kernel, integrate on the diagonal and group by rational conjugacy classes. Both quotients are compact by anisotropy. For compact support only finitely many rational elements occur against a compact fundamental set. Every rational element is semisimple by definiteness. No comparison of continuous or unipotent spectra is involved.

### 3.1. Local test construction including central neighborhoods

Write $k=F_v$, $A=D_w$, $P=GL_3(k)$, $Z_0=\langle\varpi I\rangle$ for a base uniformizer. In $A^\times$ every noncentral element generates a separable cubic field by the centralizer theorem and primality. Every separable cubic field embeds, by multiplication of local Brauer invariants. Regular support away from the center transfers by [Badulescu §4.6, p. 26](https://arxiv.org/pdf/0704.2920#page=26). To cover all tests it remains to handle one normalized test near the center and its central translates, cut down by locally constant functions of the characteristic polynomial.

Take $\mathbf1_{\mathcal O_A^\times}/\mathrm{vol}(\mathcal O_A^\times)$. On $P$ take the alternating sum
$$
              \sum_{\emptyset\ne I\subset\{0,1,2\}}
               (-1)^{|I|-1}\mathbf1_{P_I}/\mathrm{vol}(P_I),
$$
where $P_I$ fixes the vertices of types $I$ of a standard chamber pointwise and has determinant valuation zero. This is the lattice-chain Euler characteristic test. Here are details of the orbital verification.

Both tests vanish unless the determinant valuation is zero. A semisimple $\gamma$ preserving a lattice then has only unit eigenvalues. Write $C=P_\gamma$. The fixed subcomplex $X^\gamma$ in the reduced building is contractible by convexity, with no inversions since the action preserves types. For a discrete torsion-free cocompact subgroup $\Lambda$ of $C/Z_0$ acting freely on it, the orbital integral of the alternating test is
$$
                      3\,\chi(\Lambda\backslash X^\gamma)/
                      \mathrm{vol}(\Lambda\backslash C/Z_0).          \tag{9}
$$
Indeed first integrate over $\Lambda\backslash P/Z_0$ using the inverse image of $\Lambda$ in $P$. Right cosets by the images of $P_I$ count fixed simplices with that marking, since the action of $\Lambda$ is free. Each face occurs three times in the total over $I$: the determinant valuation modulo three shifts its type set cyclically, once per residue, including the three markings of a chamber. This follows directly by choosing a basis adapted to a lattice chain. Disintegrating over $C$ gives (9), using counting measure on $Z_0$. The quotient complex is finite because the following lattice argument applies. A fixed lattice is a module for the order $\mathcal O_k[\gamma,\gamma^{-1}]$ in $k[\gamma]$. Saturating under the maximal order changes it by bounded index since the order contains a fixed power of $\varpi$ times the maximal order. Saturated lattices are transitive under $C$, proving finiteness modulo $C$, and compactness gives finiteness modulo $\Lambda$.

For an elliptic cubic take $\Lambda=1$. The result is $3/\mathrm{vol}(C/Z_0)$, also the division orbital integral since $\mathcal O_A^\times$ has three translates modulo $Z_0$ in $A^\times$ by reduced valuation. For a reducible regular polynomial the centralizer modulo $Z_0$ has a free abelian uniform lattice of positive rank by valuations. Its Euler characteristic is zero. This covers also the case of no fixed lattice by zero contribution.

For a noncentral singular semisimple element the only remaining centralizer is $GL_2(k)\times k^\times$. Modulo $Z_0$ this is $GL_2(k)\times\mathcal O_k^\times$ by removing the valuation of the last factor. A uniform lattice is a product of a free group with an infinite scalar cyclic group. To see this in the $GL_2$ tree, take an edge $[v,w]$, pair the other $q$ edges at $v$ with those at $w$, and for each pair choose a determinant-valuation-zero element sending the oriented edge from the other neighbor of $w$ to $w$ onto the edge from $v$ to the paired neighbor of $v$. Such elements exist by transitivity on edges of fixed type. These are side pairings of the two-vertex domain: the translates of the central edge cover by following successive outgoing edges, and a reduced word sends it away from itself because the paired outer half-trees are disjoint. Thus the generated free group acts freely with finite quotient, and adjoining scalar $\varpi I_2$ accounts for the remaining valuation direction. The product has Euler characteristic zero. Formula (9) therefore handles the repeated-eigenvalue classes as well.

Finally the coefficient map on the scalar set is a homeomorphism onto its image (use the trace divided by three in characteristic zero). On a compact unit slice in $A^\times$, choose finitely many disjoint compact open coefficient neighborhoods of scalar values on which the test is constant upstairs. This is possible by compactness since a scalar polynomial has only its scalar preimage in a division algebra. Use the finitely many relevant central valuation translates of the unit test, rescaled and cut by these same neighborhoods on both sides. Their subtraction leaves compact regular support. This proves existence for every test, including residue characteristic three.

By Weyl integration, the trace on a discrete series of $P$ is the trace on its corresponding $A^\times$ representation by local JL, with sign $(-1)^{3-1}=+1$. The trace on a determinant character is the trace on the matching reduced-norm character, directly by equality of characteristic polynomials. A proper parabolic induction has trace zero because its character vanishes on regular elliptic elements. The measures here are quotient measures for common torus measures, so no group-volume factor occurs in the character comparison.

### 3.2. Matching rational classes, rather than just polynomials

Any contributing noncentral $G(F)$ element generates a cubic field $L/E$. Its involution sends the element to its inverse, so $L=L_0 E$ for the fixed field $L_0/F$ of degree three. The archimedean eigenvalues all have absolute value one, so the involution is complex conjugation at every embedding and $L_0$ is totally real. At every chosen division completion the cubic is a field. Conversely a noncentral contributing $H(F)$ element has an irreducible polynomial at every $S$ by §3.1, hence globally, and gives exactly this kind of datum. A locally scalar rational element is globally scalar.

Fix such a polynomial and the associated algebra with involution $(L,\bar{\ })$. We justify matching of the **individual** rational conjugacy classes. The standard algebraic inputs are the Brauer–Hasse–Noether exact sequence, Skolem–Noether, Hilbert 90 and the Hasse principle for simply connected semisimple groups (Kneser–Harder–Chernousov, see e.g. [the formulation in §5, Theorem 5.0.3](https://archive.mpim-bonn.mpg.de/id/eprint/1514/1/preprint_1989_90.pdf#page=67)). Here are the details to make the local-global issue explicit.

Work in either algebra $A=D$ or $M_3(E)$, with definite involution $\dagger$. The field $L$ splits $A$ by the local degree condition and the Brauer exact sequence. Thus it embeds as a maximal subfield (equivalently use a simple module of $A\otimes_E L$). For a fixed embedding, Skolem–Noether applied to the conjugate embedding gives $b$ with
$$
                     x^\dagger b=b\bar x\qquad(x\in L).
$$
Then $b^\dagger=b u$ with $u\in L^\times$, $u\bar u=1$, so right multiplication by a Hilbert-90 factor makes $b$ Hermitian. All Hermitian solutions are $b a$, $a\in L_0^\times$. At real places the three distinct embedding lines are orthogonal for this pairing, and their signs can be set positive independently by weak approximation on $L_0$. After this adjustment $t=\mathrm{Nrd}(b)\in F^\times$ is totally positive. Multiplying $b$ by $t$ gives reduced determinant $t^4$, a norm. It is then congruent to 1.

For clarity, the congruence assertion for any positive such matrix with norm determinant follows locally by ordinary Hermitian classification at nonsplit places and directly at split places (the involution exchanges opposite algebras). To globalize $g^\dagger g=b$, prescribe $\mathrm{Nrd}g$ to be a fixed preimage in $E^\times$ of $\mathrm{Nrd}b$. The discrepancy of any local solution belongs to the norm-one torus and can be corrected by the local unitary group: use a diagonal line in the matrix case and surjectivity of local reduced norm for division algebras at split places. The resulting isometry torsor under $SU(A,\dagger)$ has points everywhere, hence globally. Conjugating by $g$ now gives an involution-preserving embedding in each algebra.

For a fixed such reference embedding the parameters for rational classes are
$$
 a\in L_0^\times/N_{L/L_0}L^\times,\qquad
 a\text{ totally positive},\quad
 N_{L_0/F}a\in N_{E/F}E^\times.                                      \tag{10}
$$
Indeed another embedding is given by conjugation by $g$, with $g^\dagger g=a$ in the centralizer. Changing $g$ on the right by $L^\times$ multiplies $a$ by a norm, and left unitary multiplication gives the conjugacy orbit. The converse is the same congruence argument. The local statement holds with products of étale factors. At split places there is just one orbit.

At common nonsplit finite places compare the two reference embeddings under the fixed local identifications. Their differences are local classes of (10) and vanish almost everywhere. For the latter assertion, outside the discriminants and denominators the integral lattices are rank-one modules over the maximal étale order, hence free locally. An integral intertwiner has unit pairing ratio and these units are norms in the unramified factors. The sum of the local quadratic bits over the places of $L_0$ above each $v$ is zero, by the local determinant condition and the norm compatibility of quadratic characters. Set the archimedean and split differences zero. The global sum is therefore zero. These differences come from a unique class in $L_0^\times/NL^\times$: identify this quotient with the relative Brauer group by cyclic algebras and use the Brauer exact sequence (local invariants 0 or $1/2$, zero on split factors). The class is positive at infinity and its norm to $F$ is a norm from $E$ by the same local-global argument. Translating by it aligns all the reference orbits. Thus rational classes match at every place, without assuming elementwise matching implies a global conjugacy in general.

The centralizers on both sides are the same torus $\mathrm{Res}_{L_0/F}U_1(L/L_0)$. Local conjugacies identifying the specified element identify the whole torus via that element. Use the same adelic measure on it and common ambient measures outside $S$. The centralizer quotient volumes and the noncentral contributions agree term by term. No equality of the two ambient global volumes is being assumed.

### 3.3. Killing the scalar discrepancy

Fix the tests except at a fresh split finite place $u$ outside $S$ where the original test was the spherical unit. Vary there over the spherical algebra supported on determinant valuation zero, using a common hyperspecial $K_u$ of mass one. After noncentral cancellation the trace difference is $C h(1)$ for a fixed number $C$, since the only relevant scalar matrices there have unit scalar and all are in $K_u$.

On the spectral side only finitely many representations occur with the fixed levels and real types and with a $K_u$-vector. This follows from compactness and finite-dimensionality at fixed infinity type and level (a finite double coset space with compact stabilizers). Hence choose a nonzero $h$ in this infinite-dimensional subalgebra annihilating all these spherical lines on both sides, by linear algebra on the double cosets of $\mathrm{diag}(\varpi^j,1,\varpi^{-j})$, $j\ge0$. Then $h^\ast \star h$ still annihilates them and has strictly positive value at 1. Thus $C=0$. Returning to the spherical unit proves (8). This argument avoids a comparison of formal degrees or unstated singular transfer at the identity.

## 4. From traces to individual tensors

Apply the published Hermitian decomposition to $H$ alone. The precise inputs are [Chen–Zou, Theorems 2.1, 2.6 and 7.7, Remark 7.4](https://ems.press/content/serial-article-files/51452?nt=1#page=55), with their cited endoscopic dependencies, and the quasi-split results of [Mok, §§2.4–2.5](https://arxiv.org/pdf/1206.0882#page=28). The Witt index of $H$ is zero. The following split calculation makes the short nongeneric sign formula unnecessary here.

At a split place even a nongeneric member in the Hermitian decomposition has the evaluated general linear parameter. Indeed in the stable range of Chen–Zou §3 take range index 4, so the upper split group has dimension ten. The lift has the old parameter twisted by the splitting ratio plus the fixed length-seven segment. For the actual local representation this follows from [Mínguez, Théorème 1(2), Corollaire 6.3](https://www.numdam.org/item/ASENS_2008_4_41_5_717_0/), with the dual split projection if using his matrix convention. For the global class the same assertion follows from Chen–Zou (4.2), Corollary 7.6 and the singleton upper split packet, see also Remark 6.4(2). Cancel the common multiset of Langlands data and the ratio. This uses no nonsplit theta-label assertion.

* A generic multi-block parameter is a proper tempered induction at a split place. For the needed temperedness, compact infinity forces distinct integral unitary angular exponents by ordinary real LLC. A binary cusp can be shifted by a conjugate-symplectic odd angular character to become cohomological; the cubic needs no shift. Such a character exists over any CM pair: prescribe $\omega$ on the module-one base idèle classes and odd powers on the infinite circles. Their intersection consists of sign tuples (the principal identifying factor must be fixed at every finite coordinate). Extend on the compact product by character duality and trivially on the positive radial base splitting. Apply [Caraiani, Theorems 1.1–1.2](https://arxiv.org/pdf/1010.2188) and undo this unitary twist. The split proper induction is irreducible by tempered GL theory. Its elliptic trace vanishes.
* The double string at a split place is the irreducible induction of a unitary determinant character of $GL_2$ and a unitary line. Indeed the first two exponents are $\pm1/2$ and the remaining one has real exponent zero. The two cuspidal supports lie on disjoint integer-shift lines, so the GL irreducibility criterion applies (equivalently use unitarity of parabolic products for GL). Again the elliptic trace vanishes. Thus no global compact double-packet multiplicity sign is needed.
* The triple string gives the determinant character. Any competitor agrees at a good split place and is trivial there on the derived group. Strong approximation off that isotropic place for simply connected $SU_3$ gives derived invariance, by applying density on each right translate. The determinant has a diagonal section. This gives precisely the norm-one torus characters once each.
* A single cubic cusp at a split place is tempered. Its elliptic trace vanishes unless it is square-integrable modulo center, by the GL tempered classification. In the discrete case transfer gives the corresponding division representation with positive sign. Since the global scalar quotient for a simple block is trivial, Chen–Zou 2.6 places no further condition on the choices of positive-form local members. At real places the compact member is unique. The positive finite marks have the determinant constraint of §1 by [Mok 2.5.1](https://arxiv.org/pdf/1206.0882#page=32).

Consequently the right side of (8) equals the sum of characters of the claimed $G$ tensors, with their actual Hermitian multiplicities. This is a locally finite identity: for each fixed level and real type transfer its projector. Every surviving tensor with nonzero projector trace comes from an $H$ representation with nonzero trace of the transferred test, hence from a finite list. On those finite spaces independence of irreducible Hecke characters identifies the multiplicities (equivalently separate the finitely many inequivalent simple modules in their finite-dimensional image algebra). Distinct surviving cubic tensors remain distinct by inverse local JL and identical factors elsewhere. A global character cannot collide with a cubic tensor since at a good split place their exponents have different real parts. This proves both directions including exclusion and multiplicities.

Finally, for a geometric irreducible as in §1 the GL match is conjugate-self-dual by strong multiplicity one. Its central real twist vanishes by duality. Its distinct integral real angular lines force positive parity by Mok 2.4.10–11 and 2.5.4: an alternating multiplicity pairing on each line is impossible. Conversely the compact real ordinary parameter of a surviving cusp gives exactly this L-algebraic regularity. The geometric normalization for the cubic introduces the twist $|\det|^{-1}$, undone by $e$ on the Galois side. [Caraiani away from the coefficient prime](https://arxiv.org/pdf/1010.2188#page=1) and [at it, Theorem 1.1](https://arxiv.org/pdf/1202.4683#page=1) now give WD compatibility by good comparison and Chebotarev. There is no loss of the Deligne operator in the local test. On irreducible odd-dimensional blocks the conjugate pairing is symmetric by Schur's lemma. In the character row the outside lines pair hyperbolically. Cofinite uniqueness of semisimple $R$ follows already from split primes, as primes upstairs over inert places have norm squared and density zero.

## 5. A local test and an actual global pair of opposite outcomes

For degree three the local JL condition is particularly short. A discrete WD parameter for $GL_3$ is irreducible as a representation of $W_k\times SL_2$. The dimensions of its two simple factors multiply to 3. Thus either the Weil factor has dimension three or the Deligne factor does. In the second case the corresponding division representation is $\chi\circ\mathrm{Nrd}$: on elliptic elements the Steinberg character is $(-1)^2=1$ by its alternating parabolic formula. A three-line Weil semisimplification with the Steinberg exponents but zero monodromy fails this simple-block test. That same evaluated list is allowed in the separate **global** character row. This is a concrete reason to avoid applying local discrete JL indiscriminately to the cofinite arithmetic evaluation.

Take
$$
 F=\mathbf Q,\qquad E=\mathbf Q(i),\qquad
 M=\mathbf Q(\zeta_7+\zeta_7^{-1}),\qquad L=ME.
$$
Then $L/E$ is cyclic cubic, with generator $\sigma$ induced by $5\bmod7$ modulo sign. Set $a=(2+i)/(2-i)$ and form
$$
 D=(L/E,\sigma,a),\qquad u^3=a,\quad ux=\sigma(x)u,\quad
 x^*=\bar x,\quad u^*=u^{-1}.
$$
The relations are preserved because $a\bar a=1$ and $\sigma$ commutes with conjugation. In the complex matrix realization $L$ acts diagonally and $u$ is a cyclic permutation with unitary wrap factor. Thus the involution is definite. At 5 both primes of $E$ are unramified inert in $L/E$ since 5 has order three modulo sign mod 7. The valuations $1,-1$ of $a$ obstruct being a norm there, so $D$ is division. At unramified places away from 5 the unit is a norm. At 7 it is a cube: the residue lies in the order-eight norm-one subgroup of $\mathbf F_{49}^\times$, cubing is invertible there, and Hensel lifts the root. Thus $S=\{5\}$.

Here is a geometric input without a conjectural choice of cusp. On the norm-one torus of $L/M$ prescribe circle powers $(-1,0,1)$ at the embeddings above the fixed embedding of $E$, and at the place over 5 prescribe on the first split coordinate a character of $\mathbf F_{125}^\times$ of order 31. Take trivial units at all other finite places. These prescriptions agree on rational norm-one units: such units are roots of unity, here $\mu_4$ since $L$ has unique quadratic field $\mathbf Q(i)$, degree six and real cubic subfield $M$. The powers sum to zero and the order-31 character kills $\mu_4$. Hence the compact prescriptions extend to the torus class group: the remaining quotient is finite by the ideal class description (split valuation ideals map into the ideal class group, or represent them by $I/\bar I$ and raise $I$ to the class number). More explicitly the split valuation quotient is an image of the ideal class group of $L$ by $I\mapsto I/\bar I$. Extend by taking roots in the circle. Pull back by $x/\bar x$ to get a conjugate-inverse algebraic Hecke character $\eta$ of $L$. For any coefficient prime, for instance 11, take its avatar and put
$$
                         R=\mathrm{Ind}_{\Gamma_L}^{\Gamma_E}\eta_\ell .
$$
This is geometric by finite induction, is conjugate self-dual, and has the three distinct indicated weights. At the chosen prime of $E$ above 5 the induction is from the unramified cubic. Its inertia characters have exponents $1,5,25$ modulo 31 up to a common unit and ordering, a single Frobenius orbit of length three. This proves local and global irreducibility. The simple-block test therefore gives occurrence, with trivial compact highest weight and a noncharacter division representation at 5.

Even the GL existence assumption for this example can be replaced by cyclic automorphic induction ([Arthur–Clozel, *Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, §6 on automorphic induction, Theorem 6.2, pp. 215–216](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=231)). The three conjugates are distinct, giving cuspidality. Equivalently recover the real types by cyclic base change back to $L$ where the three constituents are the conjugates, and use that the archimedean places of $E$ split there. Good agreement with the induced character and the regular cohomological comparison above then suffice.

For a negative control keep $R$ and change the division set to $\{13\}$. Such an algebra exists by assigning invariants $1/3,-1/3$ at the two primes over 13 and zero elsewhere. Corestriction vanishes, so the unitary involution criterion applies (Albert–Riehm–Scharlau, [*The Book of Involutions*, Theorem 3.1](https://doi.org/10.1090/coll/044)). An involution may be made definite by conjugating with a symmetric invertible element chosen by weak approximation in the symmetric subspace: over the real completion take the matrix changing its Hermitian form to a definite one, an open condition. Since $13=-1\bmod7$, the cubic splits completely. At either prime above 13 the same induced representation is a sum of three lines. The division fibre is empty even though the group remains definite and the geometric space remains globally irreducible.

### Reproducible elementary checks

~~~python
def order_sign(p):
    return next(j for j in range(1,7) if pow(p,j,7) in (1,6))
assert order_sign(5)==3 and order_sign(13)==1
assert all(any((i*i+1)%p==0 for i in range(p)) for p in (5,13))
assert (5**3-1)==4*31
assert [pow(5,j,31) for j in range(4)]==[1,5,25,1]
def prod(x,y):
    a,b=x
    c,d=y
    return ((a*c-b*d)%7,(a*d+b*c)%7)
def power(x,n):
    z=(1,0)
    for _ in range(n):
        z=prod(z,x)
    return z
a=prod((2,1),power((2,6),47))
assert power(a,8)==(1,0) and power(power(a,3),3)==a
assert 2**2+1==5 and sum((-1,0,1))==0
print("division at 5, cubic orbit 3, split control 13, cube at 7")
~~~

**Limits.** The compact comparison above is a proof argument supplied here, not a claim to have read unseen pages of Rogawski. It uses the ordinary published local JL and Hermitian spectral theorems with their own structural inputs. The numerical checks verify the arithmetic of the example only. Nothing here proves a general geometric GL inverse, compares arbitrary noncompact inner forms, or identifies the ordinary local parameter of a norm character with the evaluated triple at division places.
