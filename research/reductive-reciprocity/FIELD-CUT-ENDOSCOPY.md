# Native endoscopic Hecke systems over a real quadratic field

**Research draft for review.** The conclusions below concern good places and the named intermediate groups, not occurrence on the exceptional target. The common-determinant and mixed-weight arguments in particular should be checked independently.

**Result.** Let $F=\mathbf Q(\sqrt5)$. The native frame construction admits an unconditional cuspidal realization of its **full unramified Satake classes on the split group of type $A_1^8$ with the code quotient**, and on its inner form compact at both real places and split at every finite place. The dual group embeds in $E_8$. There is also a globally generic cuspidal realization on split $SO_{16}$ of the **standard** classes attached to a lift to $\mathrm{Spin}_{16}$. These are actual Hecke matches at almost all places. The two statements have different targets and different precision.

One may prescribe the two $E_8$ infinitesimal orbits $(m\rho,\rho)$ for **any** integer $m>1$, including the multiples required in the compact weight calculation. This uses a variant with a common determinant. The original even-weight systems work without any change. The 256 geometric classes survive, and the systems cannot come from $\mathbf Q$. We also obtain isobaric automorphy after every linear representation of the dual $E_8$. None of this proves occurrence on $E_8$ or on its half-spin endoscopic group. We give explicit tests showing why these inferences would require more input.

We use published results only. In particular neither general linear reciprocity nor a conjectural stable multiplicity formula enters. The project starting points are [Native, §§1–6](https://github.com/jawest/langlands-atg/blob/325c884cfc145e8c7dcd27535829f77fa91a57e7/research/reductive-reciprocity/FIELD-CUT-NATIVE.md), [Compact weights, §2](https://github.com/jawest/langlands-atg/blob/325c884cfc145e8c7dcd27535829f77fa91a57e7/research/reductive-reciprocity/FIELD-CUT-COMPACT-WEIGHTS.md), and [Principal frame, §§1–2](https://github.com/jawest/langlands-atg/blob/325c884cfc145e8c7dcd27535829f77fa91a57e7/research/reductive-reciprocity/E8-PRINCIPAL-FRAME.md).

## 1. Groups, lattices and the particular endoscopic chain

In the root frame $(e_i,e_j)=2\delta_{ij}$, $0\le i<8$, use bit $i$ for axis $i$. Take
$$
 C=\langle255,170,204,240\rangle_{\mathbf F_2},\qquad
 \Lambda=\mathbf Z^8+\tfrac12 C.
$$
The doubly even self-dual code gives the even unimodular $E_8$ lattice. Its roots are the signed axes and the signed half-sums on the fourteen weight-four words. The commuting root groups give the subgroup
$$
 \widehat H=SL_2^8/C\subset E_8(\mathbf C)
$$
since a tuple of central signs dies exactly when its half-word belongs to $\Lambda$. Here and below use the binary subgroups also for the corresponding split subgroups of $\mu_2^8$. The dual of the split group $H=SL_2^8/C$ has the stated form because duality replaces $C$ by $C^\perp=C$. A quotient by the diagonal sign alone would give a different Satake problem.

Pair the axes as $(0,1),(2,3),(4,5),(6,7)$. Let $U$ be the span of the four pair masks and $C_0=U\cap C=\langle15,51,255\rangle$, the even unions of pairs. The axes and the half-roots on unions of two pairs form $D_8$. Indeed in each pair $(i,l)$ put $f=(e_i+e_l)/2$, $f'=(e_i-e_l)/2$. These eight orthonormal vectors put the displayed roots in the form $\pm f_s\pm f_t$. Their lattice is $\mathbf Z^8+\frac12 C_0$ in frame coordinates. Thus we have
$$
 SL_2^8/C_0\subset\mathrm{Spin}_{16},\qquad
 SL_2^8/U\subset SO_{16},\qquad
 SL_2^8/C\subset \mathrm{HSpin}_{16}\subset E_8.
$$
The vector on a pair is the tensor product of the two defining representations, so $U$ is its joint kernel. The other index-two lattice enlargement to $\Lambda$ includes a spin weight, not a vector weight. Its unimodularity makes the resulting half-spin group self-dual. In particular $SO_{16}$ does **not** map to $E_8$ by this $D_8$ inclusion.

These are iterated split elliptic endoscopic inclusions on the dual side. A sign represented by $x/2$ acts trivially on axes and by $(-1)^{|x\cap A|}$ on the half-roots over $A$. Take $x=3$ to obtain precisely the displayed $D_8$ centralizer. The seven binary pair differences from axis zero give the seven $D_8$ choices. Taking two independent differences and then three independent differences (for example $3,5,17$) successively retains the planes constant along those directions in $\mathbf F_2^3$. This gives $D_4^2$ and then $A_1^8$ as connected centralizers. At each step the full-rank subsystem has finite center, the split action gives the untwisted $L$-embedding, and the datum is elliptic. The final frame is not asserted to be the centralizer of a single involution of $E_8$.

## 2. Native parameters with an actual common determinant

Choose $q\equiv7\bmod8$ prime, then primes $p_r\equiv1$ modulo $8q$ times all previous $p$'s, avoiding 5 throughout. Set $B=F(\sqrt{-q},\sqrt{p_1},\sqrt{p_2},\sqrt{p_3})$. The four flips have masks
$$
 D=\langle j=255,a=177,b=210,c=116\rangle .
$$
Independence holds by ramification. At 2 all radicands are squares. At a ramified rational prime all other radicands are squares by the congruences and reciprocity. Elsewhere unramified decomposition is cyclic and infinity gives inversion. Passing to $F$ preserves cyclicity of these local images. The eight distinct columns cut out CM quadratic extensions $E_i/F$ inside $B$, with quadratic characters $\epsilon_i$.

Write $W_F$ for the global Weil group, using a fixed reciprocity convention. The key input will be eight bounded monomial representations $R_i$ of dimension two, swapping lines by $\epsilon_i$ and with the **same** determinant $\mu$. Let $\mathcal D$ denote the group of eight two-by-two invertible matrices with equal determinants. There is an algebraic map
$$
 \mathcal D\longrightarrow SL_2^8/\langle j\rangle
 \longrightarrow SL_2^8/C_0\longrightarrow\mathrm{Spin}_{16}.
$$
Divide all matrices by a single square root of the determinant. The ambiguity is $j$, which belongs to $C_0$. Algebraicity follows by descent from the central isogeny $\mathbf G_m\times SL_2^8\to\mathcal D$. Projection to $\widehat H$ followed by inclusion gives the desired $E_8$ map. Nothing here takes eight independent square roots.

**The original native weights.** In the notation of the construction, $\delta$ is the additive quadratic character of $-q$, $\eta_r$ the additive quartic cyclotomic characters of $p_r$, and $f_i$ the ratio crossed character obtained by inducing the unitary CM character of axis $i$ and taking the ratio of its two diagonal multipliers before the permutation. For $n$ with rows $(0,1),(-1,0)$ use
$$
 R_i(w)=\mathrm{diag}(f_i(w),f_i(w)^{-1})
 (\sqrt{-1}\,n)^{\delta(w)}
 n^{a_i\eta_1(w)+b_i\eta_2(w)+c_i\eta_3(w)} .
$$
Here $a_i,b_i,c_i$ are bits. The involution $\sqrt{-1}\,n$ commutes with $n$, and the crossed character rule proves multiplicativity. The determinant is $(-1)^\delta$ for every $i$. Removing the common scalar reproduces exactly the finite lift and torus factors of Native (3) on the Weil side. This also works with the finite markers there. The infinite orbits in that construction are $4h d_v\rho$. Increasing $h$ preserves the unit condition and makes the first scale divisible by any given stabilizer exponent. This alone does not give the second scale one.

**Exact compact-weight variant.** Set $k=(1,5,5,5,5,7,19,27)$ and $m_v=m,1$ in order. Choose a quadratic or trivial Hecke character $\mu$ with $\mu_v(-1)=(-1)^{m_v+1}$ at infinity. Weak approximation on signs of a radicand suffices. For each $i$ choose a unitary Hecke character $\theta_i$ of $E_i$ satisfying
$$
 \theta_i|_{\mathbf A_F^\times}=\mu\epsilon_i,\qquad
 \theta_{i,v}(z)=(z/|z|)^{m_v k_i}.
$$
Here is a proof including the units. Inside the idèle class group of $E_i$, the image of the class group of $F$ is closed and embedded: the norm-one subgroup is compact and the positive norm coordinate maps by squaring. The archimedean phase torus is compact. Their intersection consists of the real signs, since a principal correcting element with finite components in the base field at every place is fixed by the involution. On this intersection the prescriptions agree by the sign of $\epsilon_i$ and oddness of $k_i$. Their product defines a continuous character on the closed product subgroup (the compact factor makes the product map closed). Extend by the character extension theorem for locally compact abelian groups, equivalently exactness of Pontryagin duality. The positive archimedean radii already lie in the base and have trivial character. Continuity gives finite conductor on finite units. This argument permits finite ramification and imposes all global unit relations at once.

Now $R_i=\mathrm{Ind}_{W_{E_i}}^{W_F}\theta_i$ has determinant $\epsilon_i\theta_i|_{\mathbf A_F^\times}=\mu$ by transfer. Its two infinity labels are distinct. The normalized cocharacter at $v$ is Weyl equivalent to $\frac{m_v}{2}\sum_i k_i e_i=m_v\rho$ up to choice of chamber. In fact the half-vector is integral by $j\in C$, regular, with exactly eight roots of value one, necessarily simple in its chamber. See §7. When $m$ is even, a determinant-one lift into **each** $SL_2$ preserving these angular data would fail at the first real place: the Weyl representative squares to $-I$ whereas the angular character takes $-1$ to $+1$. The common determinant corrects precisely this defect.

For the compact $E_8$ form choose $m$ divisible by the stabilizer exponents at the chosen level as in Compact weights. The resulting highest weights are $((m-1)\rho,0)$. On the compact frame the corresponding highest weights in usual $SU_2$ units are $m_v k_i-1$. Their parity vectors are zero or $j$ and annihilate $C$. This coordinates the weights and makes no prediction of hyperspecial invariants at the ramified places.

## 3. Why the mixed variant still tests the geometric fibre

Here are details since an individual mixed-parity $GL_2$ input need not admit the usual common algebraic Tate normalization. Let $Q$ denote the projected Weil map into $E_8$. Use the finite homomorphism $N$ of §2 obtained by putting all $f_i=1$ in the original construction and projecting. Then $t=QN^{-1}$ is a crossed homomorphism to $T$ for the $D$-action. On $W_B$ it is toral and factors through the idèle classes $C_B$. Every character of this torus gives an algebraic unitary Hecke character there. Indeed at a complex place the angular exponent is twice the pairing with the integral cocharacter $m_v\sum k_i e_i/2$ up to signs. Thus the local monomial is $(z/\bar z)^n$ with integral $n$. Its finite values are in a fixed number field by taking powers modulo the ray class group, using the principal monomials and finitely many class representatives. It suffices to do this on a lattice basis.

We spell out an assembly argument to avoid assuming functorial Galois avatars for a disconnected nonabelian group. At each coefficient place fix a coefficient identification. For $i=1,\ldots,7$ use the four-dimensional orthogonal Weil representations
$$
 S_i=R_0\otimes R_i\otimes\mu^{-1}.
$$
They are monomial inductions from $E_0E_i$, since the two independent flips act transitively on four lines. The inducing characters are algebraic: the sums and differences of the two angular exponents are even at each embedding. Use their ordinary geometric avatars and induce. Use likewise the three-dimensional $\mathrm{Ad}^0 R_i$ for all eight indices, consisting of the flip character and the induction of the quotient of the two line characters. The quotient is algebraic. The rank-one comparisons are [Johansson, Theorem 9 and Corollary 10](https://arxiv.org/pdf/1307.6478#page=7) and [Taylor–Yoshida, §1, pp. 8–9](https://virtualmath1.stanford.edu/~rltaylor/monod2.pdf#page=8).

On $G_B$ all characters just described are the avatars of their labelled restrictions by norm compatibility. The torus they see has dimension eight: the eight axis quotients have nonzero labelled weights and transform by eight distinct signs under $D$. Any rational relation stable under $D$ splits into coordinate relations, impossible for a nonzero weight. In particular the four lines of each $S_i$ are distinct and the corresponding representation is irreducible by transitivity. The Galois $S_i$ is self-dual with determinant one by good-place comparison and Chebotarev. Its form is symmetric: the Weil exterior square is $\mathrm{Ad}^0 R_0\oplus\mathrm{Ad}^0 R_i$ by the tensor identity, and this equality passes to the Galois side by traces and semisimplicity (all modules split into characters after finite restriction). Neither summand has invariants, excluding alternating type. Each adjoint triple splits as a line plus an irreducible plane. The two triples have **disjoint** constituents, since their flips differ and their axis characters differ. The two canonical three-dimensional ideals of $\mathfrak{so}_4$ must give these triples up to interchange: each contains one pair of opposite nonzero torus weights and its bracket line, on which the swap acts by the corresponding sign. Choose the orientation giving the prescribed order. Identify the first $SO_3$ maps across all seven pairs by orthogonal conjugacy (scale the invariant forms on the inequivalent constituents, then correct determinant by $-I$). Independent conjugations in the two $SO_3$ factors lift over algebraically closed coefficients.

The fibre product of seven $SO_4$'s over this common first $PGL_2$ is $SL_2^8/\langle j\rangle$: lift the common first coordinate once, determining each remaining lift uniquely. This constructs the Galois map, with no choice of continuous square roots, and gives the $E_8$ projection. All constructions are algebraic on the indicated subgroups. On $G_B$ it is exactly the toral avatar in the matched frame. To check the signs, order each axis by its quotient character on $G_B$. The four tensor characters on each pair have squares the four distinct products of signed axis quotients. Consequently matching the unordered list of actual characters also matches each labelled character, including any quadratic factor. The seven pairs are jointly faithful on the fibre product. De Rhamness follows after finite restriction and descent. The construction uses a finite coefficient extension at each place, and a uniform finite ramification set.

For good Frobenius in a nonidentity mask $d$, compare the two lifts in $T N_d$ where $N_d$ is any fixed representative. Conjugacy by $T$ is tested by the characters in $\Lambda^d$, the annihilator of $(1-d)T$. This lattice is generated by the unflipped axes: for a weight-four mask its complement contains no code plane, and inversion has none. On an unflipped axis the ratio is exactly the labelled character on $G_{E_i}$ from the corresponding triple, matching the Weil character by rank-one reciprocity. The labelling is forced by restriction to $G_B$ where the two opposite weights are distinct. The fixed representative contributes the same constant on both sides. For $d=0$ use the full toral comparison above. Thus the good-place comparison holds up to $E_8$ conjugacy, not merely in a linear representation. The same argument works on the local Weil groups away from $\ell$ with the quotient characters read on the stabilizers. We need only good-place comparison for the automorphic assertions.

For clarity, the fibre count uses only full torus, inversion and local cyclicity. Put $P=(\frac12\mathbf Z^8)/\Lambda$. For any $d\ne0,j$ we have $(1-d)T[2]=P=\ker(1-d\mid T[2])$, since projection of $C$ onto that mask is bijective and no codeword is supported there. Normalize a torus cocycle on $j$ to one by divisibility. Commutation with $j$ puts all values in $T[2]$, then the order-two relation puts them in $P$. Residual $T[2]$ conjugation kills the value on $a$ and its remaining kernel $P$ acts trivially. The free values on $b,c$ give $16^2$ possibilities. All restrict to coboundaries on cyclic subgroups, so one conjugator works on each entire decomposition group, even above $\ell$. The conjugators are in the common torus of $\widehat H$. These twists lift through the common determinant construction as quadratic sign characters on the eight matrices by choosing a linear section of $\mathbf F_2^8\to P$.

Here is the exhaustion check. Equal good adjoint traces give equal linear semisimplifications by Chebotarev and Brauer–Nesbitt. Passing to the associated graded of the competitor's adjoint space maps its algebraic image onto the reference closure with unipotent kernel. The identity component is solvable with maximal torus mapping isomorphically to the reference torus. Adjust a lift of inversion by the identity component to normalize that maximal torus. It inverts it, so any root space of the kernel would bring the opposite root space and their toral bracket, impossible. There is no zero component of its Lie algebra as the torus is maximal in $E_8$. Thus the kernel vanishes. The resulting torus identification preserves the adjoint weights and is Weyl by the trivial diagram group. Aligning by this Weyl element gives pointwise equality on $G_B$ and the same action on $T$. The remaining differences are precisely torus cocycles modulo torus conjugacy, as the centralizer of the dense toral subgroup is $T$. This proves exactness at every coefficient place. The distinct cocharacter norms exclude descent to $\mathbf Q$ by restriction of labelled de Rham weights. This argument does not require any identification of global Weil and Galois fibres as categories.

## 4. An actual cusp on the exact frame quotient

Every $R_i$ is induced from a character of $E_i$ by its two transitive lines. Its infinity exponents are nonzero and opposite, so this character cannot factor through the norm. [Jacquet–Langlands, Proposition 12.1, p. 207](https://publications.ias.edu/sites/default/files/automorphic-forms-on-gl2_rpl_9.pdf#page=213) gives a cuspidal $\pi_i$ of $GL_2$ with these local parameters, central character $\mu$ and discrete series at both real places. Alternatively take the quaternion algebra $A/F$ ramified at precisely the two real places, possible by ramification parity. [Badulescu–Renard, Theorem 18.1(a), p. 44](https://imag.umontpellier.fr/~ioan-badulescu/Files/br_jl.pdf#page=44) gives automorphic representations on $A^\times$ with the same finite components and the real Jacquet–Langlands partners. These partners on norm one have highest weights $m_v k_i-1$ in the mixed construction. Below $A$ can also mean $M_2(F)$.

Merely restricting to norm one loses central information. Instead take
$$
 \widetilde H_A=(SL_1(A)^8\times\mathbf G_m^8)/C,\qquad
 (s,t)\mapsto (t_i s_i)_i\in (A^\times)^8,
$$
with $C$ acting by paired signs on both factors. The kernel of projection to $H_A=SL_1(A)^8/C$ is the split torus $\mathbf G_m^8$. Hence projection is onto on rational and adelic points by Hilbert 90 and the integral version at almost all places. The map to the eight units has finite kernel and is a central isogeny. Since all words have even weight, $\kappa(s,t)=\prod_i t_i$ is a rational character of $\widetilde H_A$.

Pull a product of automorphic vectors back by the displayed isogeny and multiply by $\mu^{-1}\circ\kappa$. This is rationally invariant and trivial on the full adelic kernel of projection to $H_A$ because every central character is $\mu$. It therefore defines an automorphic form on $H_A$. Choose vectors nonzero at the identity by right translation. In the split case the isogeny identifies the unipotent radicals, so integration along a proper parabolic includes a vanishing cuspidal constant term in some factor. In the compact case there are no proper rational parabolics. The vectors can be taken smooth, finite under the real maximal compact and spherical outside finitely many places. At infinity the Lie algebras differ from the products only by central directions, so infinitesimal finiteness is retained.

Here is a check of the **whole** spherical Hecke character. Pull back the normalized unramified principal series characters to the covering torus and include the $\kappa$ twist. The moduli agree since the root subgroups agree. The spherical line has the pulled-back character by the principal series model (or restriction on the open image of the central isogeny). More explicitly the original unitary spherical representations embed in their unitary principal series, and restriction of the function model is nonzero on the spherical vector by evaluation at one. To apply this locally to the global restriction, the spherical vector also generates only this eigencharacter under the smaller Hecke algebra: the original hyperspecial on the cover maps into the larger hyperspecial, and on each coset of the image the same principal series restriction applies. Indeed the larger local group is its Borel times the image because the unipotents and Weyl representatives lift. Evaluation on the image therefore detects the spherical convolution identity on the full function model. 

Write the two Satake numbers as $A_i,B_i$, with $A_iB_i=\mu_v(\varpi)=u$. On the cocharacter $e_i$ one gets $A_i/B_i$. For a word $w\in C$ lift $\sum_{i\in w}e_i/2$ by also taking $t_i$ with half-exponent on that word. The matrices have cocharacters $(1,0)$ on its support, and the twist gives
$$
 u^{-|w|/2}\prod_{i\in w}A_i .
$$
These values generate the full lattice test, exactly evaluation on the common-determinant projection of §2. In particular, forgetting the twist can change a half-lattice value for general determinants. In our quadratic examples the code weights are divisible by four, but the twist still cancels the central action on arbitrary scalar idèles. The nonzero cusp thus has the desired spherical eigenvalues and some irreducible cuspidal constituent has them by discrete cuspidal decomposition. No multiplicity-one assertion on the quotient is used. Repeating the construction for 256 twists gives the **same** Hecke test there, not 256 independent automorphic vectors.

## 5. A larger classical transfer and its exact precision

For each of the four pairs $(i,l)$ define
$$
 V_{il}=R_i\otimes R_l\otimes\mu^{-1}.
$$
The sum is the vector projection of the spin lift. Each block has determinant one and a symmetric form from the two exterior pairings. It is induced from a character of $E_iE_l$ with four distinct conjugates: on $W_B$ the four weights are the signed sums of two independent coordinates. Different pairs have disjoint weights. Independence here follows also on the Weil side by projecting the infinity labels onto the eight distinct sign characters of $D$. Repeated numerical entries of $k$ cause no collision.

By cyclic automorphic induction twice, each block gives a unitary cuspidal $\Pi_{il}$ on $GL_4$. We use [Arthur–Clozel, *Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, III, Theorem 6.2, p. 215](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=231) and [Corollary 6.5, p. 218](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=234). At each quadratic step invariance would equate two disjoint packets of inducing characters after base change to the top field, impossible by uniqueness of isobaric support. The same comparison separates the four blocks. Self-duality and determinant follow from the good factors and strong multiplicity one.

For the symmetric-square pole one can avoid any positivity conjecture. The symmetric square contains the invariant form once by irreducibility. The remaining Weil module is a sum of inductions of nontrivial unitary Hecke characters. Indeed tensoring the monomial basis permutes the unordered pairs of lines, and on each orbit the stabilizer acts on the selected line by a character. If the inducing character is trivial, its permutation module contains one invariant. In that case the extension is elementary abelian, so split off the invariant and the other quadratic characters. Artin formalism for induction of Hecke characters and nonvanishing on the line one now give a simple pole of the partial symmetric square at one. Removing finitely many bounded local factors cannot change its order.

The converse sentence in [Cogdell–Kim–Piatetski-Shapiro–Shahidi, *Functoriality for the classical groups*, Theorem 7.2, p. 195](https://www.numdam.org/article/PMIHES_2004__99__163_0.pdf#page=33) therefore applies to the four distinct orthogonal blocks with trivial total central character. It gives a globally generic cuspidal representation of **split $SO_{16}$** with standard lift $\boxplus\Pi_{il}$. This uses the global descent result stated there, not the even-case main theorem of [Hundley–Sayag, p. 5](https://arxiv.org/pdf/1110.6788#page=5), whose nonsquare similitude hypothesis would fail for $\omega=1$. The conclusion is a prescribed standard Hecke match. The $GL_{16}$ support is forced by strong multiplicity one. Neither a choice between the two possible $SO$ orientations nor a half-spin central lift is specified by that test.

**Every linear image.** More generally the Weil image lies in $T\cdot\mathrm{im}N$, with the finite lift abelian. For any algebraic representation of $E_8$, on each torus weight space the subgroup stabilizing its weight acts through scalars times commuting finite matrices. Simultaneously diagonalize that finite subgroup and transport the resulting lines along the orbit. Each line orbit gives induction from a Hecke character of a subfield of $B$ over $F$. Its distinct weights give distinct characters on $W_B$ by density. Successive quadratic induction as above gives cuspidal blocks (allowing repetitions across orbits). Their isobaric sum has all the required good factors. For the adjoint this gives eight flip characters on the Cartan, eight $GL_2$ blocks from axes, and fourteen $GL_{16}$ blocks since $D$ projects bijectively onto each code plane. The dimension check is $8+16+224=248$. This is a collection of genuine linear automorphic lifts of the input data. No inverse functoriality from this collection is used.

## 6. What remains between these cusps and $E_8$

**A local failure of the vector test.** In $\mathrm{Spin}_{16}$ let $z$ be the nontrivial kernel of the vector map. For a torus element $s$, $s$ and $zs$ have the same oriented vector class. In $E_8$ the restriction of its adjoint representation is the sum of the 120-dimensional adjoint of $D_8$ and one 128-dimensional half-spin representation. This follows directly from the $D_8$ roots and the complementary spin coset of $\Lambda$. The latter has $z$ acting by minus one. Thus the two $E_8$ traces differ by $2\chi_{\rm spin}(s)$, nonzero on a nonempty open set (at identity they are 248 and $-8$). This defect occurs even on the connected torus sampled by the example. Frobenius elements over primes split in $B/F$ are dense for the torus test by Chebotarev and full connected monodromy, using the union of conjugates of an open set if necessary. More precisely one can avoid the zero sets for all finitely many frame translates at once. Independently, a single inversion of one orthogonal coordinate is invisible in the standard $GL$ class and need not be in the even signed Weyl orbit. Therefore the descent theorem cannot by itself supply the required half-spin Satake class. The explicit spin lift on the parameter side does not convert a cusp on $SO$ into a cusp with those lifted eigenvalues.

**Ellipticity does not isolate a contribution.** Full torus forces the centralizer of $Q$ into $T$, and inversion followed by the kernel calculation of §3, gives $T^D=P$ of order 16. There is no positive-dimensional centralizer as would be forced by containment in a proper Levi. More explicitly, good classes of a map through a fixed proper Levi cannot be ruled out by this sentence alone. If a competing characteristic-zero $E_8$ Galois map has those good traces, §3 does exclude this case by exhaustion. This argument does not classify the possible automorphic spectrum.

Of the fifteen nonzero signs in $P$, eight singleton syndromes have connected centralizer of type $E_7 A_1$ (128 roots) and seven pair syndromes have type $D_8$ (112 roots). These follow by the sign test in §1 and the full-rank simply laced root counts. Thus even at the level of this one arithmetic map the proper elliptic alternatives include both types, with no reason to discard the first. Conjugacy of abstract data and automorphism factors must be taken into account before counting terms. Also the 256 Galois classes give just one local test. Neither 15 nor 256 is an automorphic coefficient derived by the argument.

**The spectral gap.** No assertion that general invariant trace formula stabilization is unavailable is needed. For the distinction between stabilization and a parameter classification see [Arthur, *A stable trace formula III*, Global Theorems 1–2, pp. 776 ff.](https://annals.math.princeton.edu/wp-content/uploads/annals-v158-n3-p02.pdf#page=8). An equality expressing an invariant distribution through stable distributions on several groups is not a positivity theorem for one prescribed Hecke system. One would need, for example, a spectral transfer result for these elliptic frame parameters through the indicated quotients, with nonzero total coefficient on an actual $E_8$ packet after the other terms are included. A stable trace on a smaller group by itself supplies neither that coefficient nor a multiplicity on the chosen compact form. At fixed finite level and infinity type the compact space is finite dimensional. If the target character is absent, a finite product of spherical operators can vanish on every occurring eigencharacter while evaluating to one at the target: for each occurring character choose an operator distinguishing it from the target and subtract its occurring value, then normalize. Thus a positive dimension formula provides no lower bound on this particular character. Conversely, to prove existence by finite Hecke tests one needs a certificate valid against the actual finite spectrum, not a count at the identity.

The unconditional endpoints here are the exact quotient cusps on $H_A$, the standard cuspidal match on $SO_{16}$ and all linear good-place images. Occurrence on the half-spin or $E_8$ group remains open in this argument.

## 7. Reproducible lattice tests

Python 3, standard library. The calculations test the particular pairing, both projections of the codes, centralizer alternatives and the repeated angular labels.

~~~python
from itertools import product
from collections import Counter
def span(B):
    s=[0]
    for b in B: s += [x^b for x in s]
    return set(s)
C=span([255,170,204,240])
D=span([255,177,210,116])
U=span([3,12,48,192])
assert C&U==span([15,51,255]) and len(C&U)==8
assert len(D)==16
planes=C-{0,255}
for m in D-{0,255}:
    assert m.bit_count()==4 and m not in C and len({m&u for u in C})==16
assert all(len({m&u for m in D})==16 for u in planes)
def survives(u,x):
    return (u&x).bit_count()%2==0
assert [sum(all(survives(u,x) for x in [3,5,17][:d])
            for u in planes) for d in range(4)]==[14,6,2,0]
reps=[1<<i for i in range(8)]+[1^(1<<i) for i in range(1,8)]
assert len({min(x^u for u in C) for x in reps+[0]})==16
assert Counter(16+16*sum(survives(u,x) for u in planes)
               for x in reps)=={128:8,112:7}
k=[1,5,5,5,5,7,19,27]
v=k+[-x for x in k]
for u in planes:
    w=[k[i] for i in range(8) if u>>i&1]
    for s in product([-1,1],repeat=4):
        t=sum(x*y for x,y in zip(w,s))
        assert t and t%2==0
        v.append(t//2)
assert len(v)==240 and v.count(1)==8
~~~
