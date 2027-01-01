# From definite U(3) to SU(3) over CM pairs

## 1. Result

Let $E/F$ be any CM quadratic extension of a totally real field. Write
$$
 G=U(-I_3),\qquad H=SU(-I_3),\qquad T=U(1),\qquad q(a)=a/a^c .
$$
Use $T$ both for the scalar center and for the determinant quotient of $G$. These maps compose to **cubing**. Put $C=T[3]=Z_H$. Use the negative pure space, so the finite nonsplit groups have positive sign. All multiplicities are for representations in the discrete spectrum, before taking vectors at a level.

**Research draft for independent review.** The lower bound at the end only needs the selected three-line packet and the restriction argument. Exact equality also needs exclusion of competitors. No claim of priority is made.

**Conclusion under the inputs below.** Every automorphic $H$-representation lifts to an occurring $G$-tensor. Every occurring $G$-tensor restricts to a multiplicity-free sum of actual automorphic $H$-tensors. Different $G$-tensors can give the **same** $H$-tensor. Up to global automorphic determinant twist they have exactly one common evaluated standard support, but can have several different packet markings. The multiplicity on $H$ is the number of these markings in the same local determinant-twist orbits satisfying the global packet condition. Local splitting provides choices of tensors, not a further factor in the multiplicity of one tensor.

In particular:

* Every admitted double string gives a single irreducible $H$-tensor of multiplicity one. The invariant of the pair of characters is their normalized ratio, together with the actual switch set.
* In the three-line generic family, at a nonsplit place with a cubic orbit of three distinct local lines, the three nontrivial determinant labels rotate and restrict to **one** irreducible $H$-representation. By contrast the trivial label there restricts to **three** distinct ones. This distinction leads over $\mathbf Q(i)/\mathbf Q$ to multiplicities
$$
                           (3^k-(-1)^k)/4,\qquad k\ge1.              \tag{1}
$$
In particular the multiplicities for this fixed definite group are unbounded, subject only to the spectral inputs specified below. The test $k=2$ already gives two. We make no claim of priority.

### Inputs and meaning of the inverse

Use the five-row theorem with the hypotheses of [*Definite U(3) over CM pairs*, §§1–4](https://github.com/jawest/langlands-atg/blob/08db5dedab1f71329869666c177af5c17c204f8a/research/reductive-reciprocity/FIELD-CUT-FIELD-REFEREE.md). Here is exactly the input used.

1. The definite spectrum is exhausted by regular elliptic parameters of the three generic partitions and the double and triple strings, with the indicated local data, cofinite evaluated standard comparison and multiplicity one for admitted tensors. Use [Chen–Zou, Theorems 2.6, 7.7 and Remark 7.8](https://ems.press/content/serial-article-files/51452?nt=1), with their hypotheses, and the rank-three double-string formula of Rogawski as recorded by [Bellaïche–Chenevier, Appendix A.10](https://arxiv.org/pdf/math/0602340#page=229) in its number-field application. The general theta-packet theorem alone is not the explicit double-string sign test. For the finite LLC and determinant twists use [Chen–Zou, Theorems 2.5.1(5)–(9), 2.5.3](https://arxiv.org/pdf/2008.01771#page=6), and for the switched ordinary parameter [Haan, Theorem 3.2](https://arxiv.org/pdf/1503.03399#page=8).
2. For the general arithmetic statement assume the indicated forward GL matches by semisimple geometric $\ell$-adic representations $R$ of $\Gamma_E$, with labelled distinct Hodge–Tate weights, conjugate duality $R^c\simeq R^\vee$ and the stated compatibility. Use the inverse GL assumptions there only when starting from arithmetic candidates for cuspidal blocks of degrees two and three. Rank one uses algebraic class field theory. Section 7 explains how to remove those higher-rank arithmetic assumptions for the line families using classical Rankin–Selberg theory.
3. By a projective arithmetic input we mean the class of a **liftable** regular linear input over $E$, with one lift supplied or constructed. We do not posit a global lift of an arbitrary projective Galois homomorphism. The existence of linear lifts on the automorphic side is proved below. The distinction is important even though the dual of $SU(3)$ is $PGL_3$.

The argument for the adelic restriction is related to [Labesse–Schwermer, Theorems 5.2.1–2, 5.3.4](https://arxiv.org/pdf/1812.03033#page=11) and [the compact restriction audit, §§2–4](https://github.com/jawest/langlands-atg/blob/08db5dedab1f71329869666c177af5c17c204f8a/research/reductive-reciprocity/FIELD-CUT-FRAME-MULTIPLICITY-AUDIT.md). We give the measure and stabilizer arguments because existence of lifts alone gives no equality of multiplicities.

## 2. Central extension and the actual restriction space

Use $G_a=G(\mathbb A_F)$ and similarly for other groups. The determinant has the section $\mathrm{diag}(t,1,1)$ over $F$ and locally. Set $K=T_a H_a=\det^{-1}(T_a^3)$. It need not be open. We have
$$
 T(F)\cap T_a^3=T(F)^3,\qquad G(F)\cap K=T(F)H(F).
$$
Indeed a rational norm-one element locally cubical everywhere is a cube in $E$. Otherwise $X^3-a$ is irreducible and a 3-cycle in its splitting group gives a prime with no local root by Chebotarev. The norm of a cube root lies in $\mu_3(F)=1$. This proves the assertions. Locally cubical idèles have idèlic cube roots by integrality at good places.

Let $B=T(F)\backslash T_a$, a compact abelian group by anisotropy. The image of $C_a$ is closed with kernel $C(F)$. Every automorphic central character of $H$ extends to a character $\Omega$ of $B$ by character extension for compact abelian groups. Any two extensions differ by a cube of a character of $B$. Indeed $B[3]$ is exactly the image of $C_a$ by the rational cube test, so a character trivial there descends along $B\to B^3$ and extends from $B^3$ to $B$. This argument does not assume that every central character has a cube root.

Fix $\Omega$. The space on $(G(F)\cap K)\backslash K$ with scalar character $\Omega$ is exactly the $H(F)\backslash H_a$ space of character $\Omega|_{C_a}$ via $f(zh)=\Omega(z)f(h)$. The kernel of scalar multiplication is the antidiagonal $C_a$, and the rational equality above handles left invariance. These identifications are topological (continuous surjective group maps here are open onto the indicated locally compact images). The base of determinant fibres is
$$
                  Y=G_a/(G(F)K)=B/B^3.
$$
It is compact of exponent three, generally infinite. The identity fibre in the compact space $G(F)\backslash G_a/T_a$ is closed. Normalize invariant quotient measures to probability.

Write $R_0$ for restriction of continuous finite-level, archimedean type-finite automorphic vectors of character $\Omega$, and $M_\eta$ for multiplication by $\eta\circ\det$, $\eta\in\widehat Y$. Then
$$
 \langle R_0 f,R_0 g\rangle=\sum_{\eta\in\widehat Y}
                         \langle f,M_\eta g\rangle .               \tag{2}
$$
Average $f\bar g$ on the identity fibre translated on the right by a lift of $y$. The average is independent of lift by invariance and rational conjugation preserving the fibre measure. Integrating over $Y$ gives Haar quotient integration. The function on $Y$ factors through a finite quotient since a common open compact finite stabilizer and the entire infinity group have open image jointly and infinity maps trivially. Fourier inversion at the identity gives (2), a finite sum for these vectors. No restriction operator on arbitrary $L^2$ vectors on a null fibre is assumed.

The restrictions are dense. Before dividing out the center the fibre is a compact closed subspace, using compactness by definiteness. Extend continuous functions by Tietze, project to $\Omega$ by averaging over $B$, and approximate uniformly by finite-level averaging and compact real Peter–Weyl approximation. At fixed level and finitely many real types this is a finite-dimensional automorphic space by the finite double coset decomposition. Hence the restrictions of the algebraic spectral sum are dense.

Distinct $\widehat Y$-orbits restrict orthogonally by (2). Twisting in an orbit gives identical restrictions. On one multiplicity-one summand $\Pi$ with finite stabilizer $S_\Pi$, (2) gives
$$
 R_0^*R_0=\sum_{\eta\in S_\Pi}M_\eta
        =|S_\Pi|\,\mathrm{proj}_{\Pi^{S_\Pi}} .              \tag{3}
$$
The operators are actual multiplications, including their scalar normalizations. This proves bounded extension on that summand. Below we prove $S_\Pi=1$ here. Thus each orbit contributes precisely its abstract restriction isometrically. Changing $\Omega$ just changes representatives by automorphic determinant twist. Omitting the fixed-space issue before proving triviality would be unjustified.

## 3. Local splitting, including nontrivial stabilizers

Write $X_v(\Pi_v)$ for the characters $\eta_v$ of $T(F_v)$ such that $\Pi_v\otimes(\eta_v\circ\det)\simeq\Pi_v$. They are cubic by the center, and the group is finite since $T(F_v)/T(F_v)^3$ is finite, also over 3. At infinity cubing is onto and restriction is irreducible. At finite places:
$$
 \boxed{\Pi_v|_{H_v}\text{ is multiplicity-free with }|X_v(\Pi_v)|
                \text{ distinct constituents}.}                  \tag{4}
$$
Two local restrictions overlap exactly when the original representations differ by a local determinant character. To prove this, first align their central characters. Agreement on $C_v$ gives the necessary cube root by character extension along local cubing. The subgroup $T_vH_v$ has finite abelian quotient. Finite-index Clifford theory or the decomposition of its intertwining space under that quotient gives the overlap assertion and
$\dim\mathrm{End}_{H_v}\Pi_v=|X_v|$. Each twist space has dimension one. The restriction is a finite semisimple sum with conjugate constituents of common multiplicity. For example, in the unitary realization the commutant is a finite dimensional star algebra, with minimal projections giving the summands. Smooth vectors agree upon adjoining the center. For generic $\Pi_v$ the multiplicity is one by existence and uniqueness of the Whittaker functional on the same maximal unipotent subgroup, which lies in $H_v$ (the classical local Whittaker uniqueness theorem of Gelfand–Kazhdan, Rodier and Shalika, in its quasi-split form, compare [Flicker, §1](https://arxiv.org/pdf/math/0606266#page=2) for the $U(3)$ setting). Equivalently the intertwiners normalized to fix the functional form a genuine commuting group.

Here this genericity argument is needed only where self-twists can occur. Pull $\eta_v$ back by $q$ at a field place, or identify the split torus with $F_v^\times$ via one projection. The character is recovered from its pullback by Hilbert 90. Compute the stabilizer of the ordinary WD representation **and its label** by twisting, using Chen–Zou (9). At a split place use ordinary GL LLC.

* A nonidentity cubic twist fixing a three-dimensional semisimple WD parameter either preserves an irreducible three-dimensional type or cycles three distinct character lines. Indeed the orbit of a one-dimensional constituent must have length three. A Deligne block of dimension three on a character cannot be fixed. In the irreducible Weil case the ordinary component group after the scalar condition is trivial. The parameter is tempered here (a bounded twist of a unitary irreducible Weil representation, with exponent forced zero by unitarity of the central character). The quasi-split member is generic.
* Three lines in one cubic orbit are unitary by the same central character argument. At nonsplit places conjugate duality permutes the orbit by a translation, since the cubic character is conjugate-inverse. This involution of three points is trivial. All three lines have the same sign and must be conjugate-orthogonal by relevance. The allowed label vectors are $000,110,101,011$. The cubic group fixes only $000$, the generic member by the Whittaker normalization, cycling the other three. The stabilizer of the **parameter** is precisely that cubic group since the image of one line determines the twist. At split places the tempered GL representation is generic.
* Double quotients and triples have distinct real exponents, and switched members have an isolated singleton alongside a Deligne double. None has a nonidentity self-twist. This also covers their split evaluated members.

Thus the nongeneric cases not already covered have trivial stabilizer, proving (4). For an irreducible Weil type the character stabilizer can be computed by testing cubic characters on the WD representation, or by finding the corresponding lines in its endomorphism representation. Its order is at most nine by dimension. No cyclicity assumption is necessary. When the stabilizer is cyclic the commutant is generated by one intertwiner, so multiplicity one also follows without Whittaker theory.

At almost all places take the unique constituent containing the chosen hyperspecial $H_v$-fixed line. More precisely a spherical $G_v$ vector generates just one such constituent. For good nonsplit places the unramified character of $T_v$ is trivial and a ramified twist cannot preserve the unramified parameter. At split places the spherical Satake class restricts to the projective class by the Satake isomorphism, with a unique spherical irreducible for that class. Equivalently use the unramified principal series restricted by Iwasawa decomposition to $SL_3$, whose hyperspecial invariants have dimension one. Hence the abstract restricted product decomposes as the orthogonal sum of tensors of constituents with the reference choice almost everywhere, each once. This follows first on finite deviations from spherical vectors and then by density. Infinitely many split local self-twists pose no product-of-cardinalities problem.

## 4. The global rigidity needed for exhaustion

Here are two separate arguments. The first gives a global twist, and the second eliminates the potentially dangerous automorphic stabilizer. All algebraic groups in the linear argument are over $\overline{\mathbf Q}_\ell$.

**Lemma 1 (three-dimensional projective rigidity).** Suppose two semisimple geometric representations $R,R'$ of $\Gamma_E$ of dimension three have distinct labelled Hodge–Tate weights at some embedding for $R$. Suppose their Frobenius eigenvalue multisets agree up to a common scalar at almost every prime, allowing different scalars at different primes. Then $R'\simeq\chi R$ for one geometric character.

**Proof.** In the joint Zariski closure $D$ of their image the spectral condition holds everywhere by Chebotarev. It is closed since the scalar satisfies $z^3=\det R'/\det R$ and the equations of characteristic polynomials project along a finite map. The closure is reductive on its identity component $D^0$ by semisimplicity. On $D^0$ the rational function $\alpha=\mathrm{tr}R'/\mathrm{tr}R$ has cube the determinant ratio, hence is a regular unit by normality. Its multiplicative defect on $D^0\times D^0$ lies in $\mu_3$ and is one by connectedness. Therefore $R'|_{D^0}\simeq\alpha R|_{D^0}$ by equality of characters. Align bases accordingly. The character $\alpha$ is invariant under $D$-conjugation since its cube is, and a connected group has no nontrivial algebraic character of order three.

The restriction of $R$ to $D^0$ has no repeated irreducible constituent. Otherwise passage to the finite extension cutting out the components gives repeated Hodge–Tate weights at an extension of the chosen embedding. Denote the distinct summands by $V_i$, $1\le i\le d\le3$. Conjugation by $R(g)$ permutes them by a group $P\le S_d$. The element $R'(g)R(g)^{-1}$ centralizes $R(D^0)$ by invariance of $\alpha$, hence is block scalar. Modulo common scalars these elements give a cocycle with values in $A=(\mathbf G_m)^d/\mathbf G_m$.

It vanishes on the kernel of the permutation. For such $g$, divide $R'(gh)$ by $\alpha(h)$ for $h\in D^0$. The three possible comparison scalars are now constant on this component as a set. By irreducibility one of them works identically. Comparing traces gives
$$
       \sum_i(c_i-z)\mathrm{tr}(R(g)|_{V_i}\,R_i(h))=0
$$
where $c_i$ are the block scalars. These matrix coefficients are independent since the irreducible representations are inequivalent and each coefficient matrix invertible (equivalently the span of the group algebra image is the product of the full matrix algebras). Thus all $c_i=z$.

Finally $H^1(P,A)=0$. Restrict to Sylow subgroups, cyclic of order two or three when nontrivial. For a transposition with a fixed coordinate normalize it to one, leaving inverse entries on the exchanged pair, a coboundary. For a transitive cycle of length two or three rescale a representative to have product one and solve by successive coordinate ratios. Restriction followed by corestriction multiplies by the index, so the Sylow tests suffice. A block scalar change of basis now leaves an actual scalar character $\chi$. It is continuous and geometric since its line occurs in $R'\otimes R^\vee$. This proves the lemma without connected monodromy or an absolute irreducibility assumption. $\square$

For our parameters $\chi$ can be made a determinant twist. Conjugate duality makes $\kappa=\chi\chi^c$ a self-twist of $R$, so $\kappa^3=1$ by determinants. Replace $\chi$ by $\chi\kappa$ to make $\chi\chi^c=1$. Its algebraic Hecke character restricts to $1$ or $\omega$ on the base. In fact the restriction is trivial since its cube is the ratio of the standard determinants and both determinants restrict trivially. One check of the latter is conjugate duality and the even angular powers of the determinant at the real places. In the double row the determinant is $\lambda^2\beta$. Hilbert 90 now gives a unique character $\eta$ of $B$ with $\chi$ corresponding to $\eta\circ q$ (using the corrected $\chi$). Indeed $q$ is onto on idèles by local Hilbert 90 and integral surjectivity at unramified places, with kernel the base idèles, and rational points lift. Conversely every such twist comes from $\eta\circ\det$ by local compatibility and cofinite matching. For fixed $\Omega$ the twist aligning two supports is cubic, since their standard determinants are identical. At split good places this follows from the common center, which suffices by density of these primes in $E$ (primes over inert base places have density zero).

**Lemma 2 (no global automorphic determinant stabilizer).** For these regular geometric conjugate-dual systems a self-twist by $\eta\circ q$ is trivial. This assertion concerns characters coming from $T$. An arbitrary self-twist over $E$ has not been excluded.

**Proof.** A nontrivial twist $\chi$ has order three and $\chi^c=\chi^{-1}$. An intertwiner $A$ satisfying $A R(g) A^{-1}=\chi(g)R(g)$ has eigenvalues stable under multiplication by a primitive cube root. They are nonzero, so there are exactly three distinct eigenlines. The kernel of $\chi$ preserves them and the quotient acts on them by a faithful 3-cycle. Restrict to a finite normal extension $M/\mathbf Q$ containing $E$ and the field of $\chi$. We obtain three geometric characters $\theta_i$ with distinct labelled weights at every embedding. Their permutation action by $\Gamma_E$ has kernel exactly $\ker\chi$.

We spell out the infinity argument because a cyclic induction over $E$ alone would not rule this out. Write $a_{i,\tau}$ for the labelled exponents of the algebraic Hecke character of $M$ corresponding to $\theta_i$, indexing embeddings by automorphisms of $M$ after fixing one inclusion into $\mathbf C$. For any fixed complex conjugation $c$ on $M$,
$$
                 a_{i,\tau}+a_{i,\tau c}=w_i
                        \quad\text{for every }\tau .               \tag{5}
$$
Indeed $\prod_\tau\tau(u)^{a_{i,\tau}}=1$ on a finite-index group of units. Apply every automorphism $s$ of $M$, take absolute logs and use Dirichlet's unit theorem. The sums on pairs $\tau,s^{-1}c_0s\tau$ are constant, where $c_0$ comes from the fixed inclusion. Their common value is twice the average exponent, independent of $s$. For each $\tau$ choose $s$ with $s^{-1}c_0s=\tau c\tau^{-1}$. This proves (5) even if $M$ is not CM.

Take $c$ over a real place of $F$ acting nontrivially on $E$. The three characters are transitively permuted by $\Gamma_E$, so their averages agree. Conjugate duality negates the set of averages, hence they are zero. By (5) the exponents of $\theta_i^c$ agree with those of $\theta_i^{-1}$. Conjugate duality of $R$ and distinctness force $\theta_i^c=\theta_i^{-1}$ as characters, without a residual finite permutation. It follows that $cgc^{-1}$ and $g$ induce the same permutation on the three lines for every $g\in\Gamma_E$, since inversion commutes with permutation. This contradicts $\chi^c=\chi^{-1}$ on a faithful cubic quotient. $\square$

Thus (3) is an isometry on every representative. Lemmas 1 and 2 give **existence and uniqueness of the automorphic determinant twist aligning supports**, not uniqueness of the aligned tensor. They also show that projective cofinite agreement and a global projective conjugacy of liftable $R$'s give the same equivalence in this setting.

## 5. Two-way rule, finite algorithm and lift obstruction

Start with a regular semisimple linear support in one of the following shapes. The exponent convention is $P=-\mathrm{HT}$ with cyclotomic $e$ corresponding to $h=|\cdot|_E$. At one embedding above each real place order the exponents decreasingly and subtract $(1,0,-1)$ for the compact highest weight. On restriction remember consecutive differences. Use the hypotheses of §1 for the arithmetic inverse.

* **Generic.** Write $R=\bigoplus_i R_i$ for the individually conjugate-dual irreducible blocks of dimensions $n_i$ in one of the partitions $3,2+1,1+1+1$. At each nonsplit finite place form the matrix $M_v$ whose rows correspond to distinct conjugate-orthogonal simple WD types and whose columns are the blocks, with entries their multiplicities mod two. Include Deligne action, and use potentially semistable WD over the coefficient prime. The column of local bits $u_v$ must satisfy $u_v^t M_v\mathbf1=0$. If $b_j$ is the index of the block with middle exponent at real label $j$, $r=[F:\mathbf Q]$, and $\mathbf n=(n_i\bmod 2)_i$, require
$$
                 \sum_v M_v^t u_v=\sum_j e_{b_j}+r\mathbf n          \tag{6}
$$
over $\mathbf F_2$, with $e_i$ a coordinate vector. Use the unique split member.
* **Double.** Write $R=x\oplus y\oplus xe^{-1}$, $xx^c=e$, $yy^c=1$, and $\xi=Xh^{-1/2}/Y$ for the Hecke characters corresponding to $x,y$. Require $|2P_j(x)-1-2P_j(y)|\ge3$. Use $T$ on a finite set $S$ of nonsplit finite places, the quotient elsewhere, and require $(-1)^{|S|}=(-1)^r W(\xi)$. Retain the actual root number at ramified places. The normalized invariant is $x/y$ or equivalently $\xi$. Equal ratios give a common twist since $Y'/Y$ is trivial on base idèles. The two outside lines are ordered by their norm shifts. Distinct switch sets cannot be identified by a local twist since Deligne monodromy distinguishes them.
* **Triple.** $R=ye\oplus y\oplus ye^{-1}$ with $yy^c=1$. The determinant characters give just the trivial representation on $H$, once.

For each admitted tensor choose constituents according to (4), spherical almost everywhere. To count the multiplicity of **one** such tensor, fix the global support as written. At each nonsplit generic place with a cubic orbit of three lines and a nonzero bit vector take the three cyclic translates of that vector as alternatives. Keep everything else fixed. Count the resulting lists passing (6). Explicitly, if $A_v$ denotes the allowed local orbit (a singleton elsewhere), the count is the coefficient of $[\sum_j e_{b_j}+r\mathbf n]$ in
$$
      \prod_v\left(\sum_{u\in A_v}[M_v^t u]\right)
        \quad\text{in }\mathbf Z[\mathbf F_2^{\#\mathrm{blocks}}].    \tag{7}
$$
Here $[a][b]=[a+b]$ and the product omits all trivial factors. Equal contributions of distinct markings are counted separately. In the double and triple cases there is no rotation and multiplicity is one for every admitted restricted tensor.

**Proof of exhaustion.** A common local constituent implies local determinant equivalence at every place by §3, hence projective agreement at good places of $E$. Lemmas 1–2 align the global supports by a unique automorphic twist. In a fixed support any remaining local twist permutes the ordinary types with their labels. At split places the member is unique, at infinity the three weights admit no nonzero common translation preserving the set. At nonsplit places the stabilizer of an ordinary parameter is cubic or a group of exponent three by determinants. The orbit analysis of §3 shows only the indicated rotations can change an actual member. Conversely any such rotations preserve every restricted constituent. There is no residual global twist identifying two distinct aligned tensors by Lemma 2. Equation (2) now proves the count, with density proving the converse for **every** occurring $H$-representation. In particular an orbit of choices passing the test gives all its constituents, and two different constituents of the same restriction must not be merged. One may label them using the characters of $X_v$ via the Whittaker-normalized intertwiners when $X_v\ne1$, fixing a local Whittaker datum. Comparisons across determinant twists can equivalently be made as isomorphisms of $H_v$-modules.

**Scope of the linear lift.** A continuous projective representation on $\Gamma_E$ with scalar lifts $A_g$ has obstruction represented by $A_gA_hA_{gh}^{-1}$ in continuous scalar cohomology, using continuous local sections and a clopen refinement on the profinite domain. A prescribed determinant replaces the obstruction by the corresponding $\mu_3$ obstruction after normalizing determinants locally. A coboundary gives the indicated linear lift by rescaling, with further geometricity, conjugate duality and packet tests still required. There is also a conjugation condition for a full unitary section over $F$. We make no assertion that an arbitrary projective homomorphism with local geometric lifts passes these tests. On the occurring side §2 and the forward input construct a linear support, and the two lemmas determine its exact ambiguity. Neither the cube-root issue on the center nor this projective lifting problem is settled merely by knowing the adjoint dual group.

## 6. Kummer ambiguity on the double row

Even with a specified switch set, the projective arithmetic **semisimplification** does not reconstruct a nonsplit geometric lift. In the separated shape
$$
                 y\oplus xe^{-1}V,\qquad 0\to e\to V\to1\to0,
$$
require a symmetric conjugate-dual pairing and ordinary monodromy precisely above $S$. The choices up to isomorphism are the lines of
$$
   \mathcal O_{F,S}^{\times}\otimes\overline{\mathbf Q}_\ell
       \quad\text{with }\mathrm{ord}_v\ne0\text{ for all }v\in S
$$
and also zero if $S$ is empty. Coefficients are taken over finite extensions before passage to the union. This is unchanged upon projectivizing. Indeed any projective identification gives a scalar twist of linear representations. After aligning the ratio and normalizing $y$ to one, the three distinct norm shifts force that twist to be trivial. The extension class is still defined up to its one scalar.

For the sign, the determinant form of $V$ is alternating. On the positive eigenspace of $H^1(E,\overline{\mathbf Q}_\ell(1))$ under complex conjugation, the conjugating matrix on an averaged triangular cocycle is $\mathrm{diag}(-1,1)$. Multiplying the alternating form by this matrix gives the required symmetric conjugate-dual form, the scalar twist cancelling its determinant. The negative eigenspace gives only an alternating form for a nonsplit extension since its endomorphisms are scalars. Thus inflation–restriction selects precisely classes from $F$. Local Kummer classes have nonzero monodromy exactly for nonzero valuation, including above $\ell$ by [Brinon–Conrad, Lemma 8.3.9](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125). The kernel of the other valuations is the stated rationalized completed unit space by the exact divisor sequence, since principal divisors away from $S$ are free of finite index in all divisors, and completed divisors inject into the product of coordinates. The dimension before projectivizing is $r-1+|S|$. These choices add **no** automorphic multiplicity in (7). They are extra arithmetic lifts, not extra packet members.

For example take $F=\mathbf Q(\sqrt3)$, $E=F(i)$, $Y=1$, and $\lambda=Xh^{-1/2}$ of angular powers $(23,5)$ at $\zeta_{12}\mapsto\zeta_{12},\zeta_{12}^5$, unramified at finite places. The Minkowski bound $18/\pi^2<2$ gives class number one, and inverse infinity evaluation on ideal generators is well defined because the units $\zeta_{12},1+\zeta_{12}$ have trivial prescribed phase ($23+5\cdot5=48$). They generate by the norm $2+\sqrt3$ and the root-of-unity kernel. The extension is unramified at finite places by discriminants $12,144$. The sign bit of $W$ is $r/2+2=1\bmod2$ by the trace-zero unit formula of [the field review, §4](https://github.com/jawest/langlands-atg/blob/08db5dedab1f71329869666c177af5c17c204f8a/research/reductive-reciprocity/FIELD-CUT-FIELD-REFEREE.md). Switching only the inert dyadic place therefore gives one irreducible restricted tensor, once. Its geometric separated lifts include the whole affine line $[1+\sqrt3]+z[2+\sqrt3]$ in additive Kummer notation, since the first has valuation one and the second is a nontorsion unit.

## 7. Independent exclusion of competitors for the line families

There is a shorter dependency list for the three-line, double and triple conclusions. Keep spectral exhaustion and its cofinite standard comparison, with the local and global packet rules, but drop both directions of higher-rank **arithmetic** GL reciprocity. We use the classical partial Rankin–Selberg pole theorem for unitary cusps (see [Jacquet–Shalika, *On Euler products and the classification of automorphic representations II*](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf) and [Jacquet–Piatetski-Shapiro–Shalika, *Rankin–Selberg convolutions*](https://www.math.columbia.edu/~hj/Rankin%20Selberg%20convolutions.pdf)). The needed facts are holomorphy for real $s>1$ and at most a simple pole at one, possible there only for contragredient pairs. For characters use also nonvanishing at one of nontrivial unitary Hecke $L$-functions.

For the evaluated cofinite support $\Sigma$ form the incomplete product $L^S(s,\Sigma\times\Sigma^\vee)$ by multiplying the block factors with their norm shifts outside a common finite bad set. This product is invariant under arbitrary place-dependent scalar changes of the Satake multiset. A common restricted tensor forces these changes at every good place, so gives the same meromorphic function by equality in a right half-plane.

* A regular three-line support has pole order three at one, the three diagonal zeta factors. The other generic shapes have order at most two because their cuspidal blocks are inequivalent.
* For a double the rightmost real pole is at two, from the unique extreme pair of shifts $1/2,-1/2$. Every other argument there has real part greater than one. For a triple the same reasoning gives three. These poles cannot occur in the generic shapes.

Consequently any competitor for one of these line families is itself of the same line shape. Use rank-one arithmetic alone in Lemmas 1–2 for these comparisons. In fact all the lines remain distinct on finite extension by the labelled weights, so neither a nontrivial permutation of the connected summands nor an order-three self-twist can arise. Equation (2) suffices for exhaustion of their restricted tensors even without applying Lemma 2 elsewhere. Indeed projections onto a fixed $H$-type commute with passage to the closed orbit images, and any other orbit contributing that type would first have to contain it in abstract restriction. Stabilizers in (3) are always finite here even before Lemma 2: they are cubic and unramified outside a fixed finite set since ramified twisting cannot preserve an unramified ordinary parameter. Their pullbacks to $E$ are finite in number by class field theory and finiteness of the local cubic quotients. Thus the closed-image argument applies to competitors as well.

## 8. Explicit unbounded multiplicities on one definite SU(3)

Let $F=\mathbf Q$, $E=\mathbf Q(i)$. Choose $k\ge1$ distinct primes $p\equiv11\bmod12$, for example $11,23,47,59,71$. They are inert and $3\mid p+1$. On $\mathbf F_{p^2}^\times/\mathbf F_p^\times$ choose a character of order three at each, and let $\theta$ be their product on finite units, trivial elsewhere. It kills $\mu_4$. Put $\lambda_\infty(z)=(z/|z|)^4$. For a finite idèle $a$ take $t$ generating its fractional ideal and put
$$
                 \lambda_f(a)=\lambda_\infty(t)^{-1}\theta(a/t).
$$
The Gaussian integers are principal and their units are killed by both factors. This gives a unitary algebraic Hecke character trivial on base idèles (use a rational generator there), so $\lambda^c=\lambda^{-1}$. At each selected prime the uniformizer $p$ has value one and the local character has order three. Take the generic support
$$
                          (\lambda,\ 1,\ \lambda^{-1}).
$$
The ordered exponents are $2,0,-2$ up to the harmless reversal of orientation, giving compact highest weight $(1,0,-1)$ and restricted differences $(1,1)$. Fix label zero everywhere finite nonsplit outside the selected primes, including the ramified prime 2. At every selected prime require one of the three nonzero even labels, and choose the common restricted constituent there. Elsewhere choose a constituent, spherical at the good places. At a good split prime the value of $\lambda$ on a Gaussian prime generator $\pi$ up to roots of unity is $(\pi/\bar\pi)^{\pm2}$, of nonzero valuation at $(\pi)$, so the three values do not form a cubic orbit. Any possible local splitting away from the selected primes would in any event allow a fixed common choice.

The global target in (6) is $e_2+(1,1,1)=(1,0,1)$, and each selected matrix is the identity in global line order. Thus the count is the number of sums of $k$ nonzero vectors in the two-dimensional even plane over $\mathbf F_2$ equal to one specified nonzero vector. The trivial Fourier character of this plane has sum three on the allowed set, and each nontrivial character has sum minus one. Inversion gives (1). No extra factor divides this answer. For a direct check, all alignments that preserve the three global lines up to a common twist must preserve their three distinct infinite exponents, so the twist has zero exponent and fixes the middle character, hence is trivial. The other local labels do not rotate a zero vector. At each selected prime the nonzero labels have trivial member stabilizer and are transitive under the cubic twists. They give identical irreducible restrictions. Thus each accepted list really contributes a new orthogonal copy. Conversely §7 and the local orbit argument exclude further copies.

For $k=2$ the ordered choices are $(110,011)$ and $(011,110)$. This is a direct counterexample to multiplicity one obtained by identifying restriction with a quotient by global twists only. A complementary test retains the same characters with $k=2$ but prescribes label $101$ at 11 and $000$ at 23. Then just one global list passes within these orbits. The restriction at 23 splits into three inequivalent constituents, each contributing once to its own global tensor. This tests nontrivial self-twists on an actual admitted member.

A reproducible check of the combinatorics follows. It does not use a packet enumeration as a substitute for the argument above.

```python
from itertools import product
from functools import reduce
from operator import xor
for p in (11,23,47,59,71):
    assert p%12 == 11 and all(p%d for d in range(2,int(p**0.5)+1))
for k in range(1,9):
    count = sum(reduce(xor,row)==5 for row in product((6,5,3),repeat=k))
    assert count == (3**k-(-1)**k)//4
    print(k,count)   # 1, 2, 7, 20, 61, 182, 547, 1640
```

**Minimal lower-bound dependency.** Even without the exclusion of competitors, the example gives a lower bound (1) from the admitted generic three-line tensors alone. It suffices to have those tensors in the spectrum, the local twist rule and the compact restriction argument. Their stabilizers vanish directly by distinct infinity types of the three global lines and rank-one matching. If only occurrence is known upstairs, choose one irreducible copy per list. In (2) every nonidentity twist then moves it to an inequivalent summand, and different lists remain orthogonal after restriction. Thus the unboundedness implication uses neither the double-string multiplicity formula nor higher-rank arithmetic reciprocity. Exact equality also uses exhaustion as in §7.

The mechanism is local rotation of different unitary-group members inside **one** global standard support. Neither inequivalent global projective Galois lifts nor an accumulation of geometric extension classes is needed. No assertion about general reductive groups, positive characteristic, noncompact real forms or a full projective lifting theorem is implicit.
