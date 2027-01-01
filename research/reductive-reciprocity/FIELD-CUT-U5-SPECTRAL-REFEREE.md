# Refereeing the quintic division comparison and counting the first level

## Verdict

The spectral conclusions of [*All arithmetic data for a definite division unitary group of degree five*, §§3–4, bc8beb5](https://github.com/jawest/langlands-atg/blob/bc8beb5655dbe608918aed87e232dab1c4cebb36/research/reductive-reciprocity/FIELD-CUT-DIVISION-ALL-DATA.md) survive my tests with the matrix-group inputs specified below. I also worked on the earlier spectral extraction report. Here I recheck the geometric comparison as well and give a separate test using actual lattice classes. The main editorial changes I recommend are to specify Mok's full induction at split places, distinguish the two scalar measures, and spell out the almost-everywhere conjugacy of integral embeddings.

There is a numerical consequence. Use the standard Gaussian lattice stabilizers on the matrix group, transport them away from 5, and use division units at 5. Then

* the matrix group has **two** classes, with mass $1/73728$,
* the division group has **403** classes, each with stabilizer $\mu_4$,
* at this finite level and trivial real type there is one character and, with the stated matrix packet inputs, **402 distinct noncharacter tensors**, each with a one-dimensional fixed space and multiplicity one. Their matrix antecedents at 5 are unramified twists of Steinberg.

The 402 count is for representations, not a count of distinct global base changes. The class numbers and the multiplicity-preserving comparison with the matrix group need no endoscopic classification. The identification of simple generic supports and multiplicity one uses the published Chen–Zou results with their quasi-split foundations. No inverse arithmetic GL hypothesis, December manuscript or division-side packet classification enters these spectral assertions.

## 1. Groups and comparison statement

Put $E=\mathbf Q(i)$, $M=\mathbf Q(\zeta_{11})^+$, $L=ME$, $p=2+i$, $w=(p)$. Let $\sigma$ act on $M$ by fifth powering on cyclotomic generators and fix $E$. Use
$$
 D=(L/E,\sigma,p/\bar p),\quad ux=\sigma(x)u,\quad u^5=p/\bar p,
 \qquad x^*=\bar x,\quad u^*=u^{-1}.
$$
Write $G=U(D,*)$, $H=U(I_5)$ and $T=U_{E/\mathbf Q}(1)$. The order of 5 modulo 11 is five, so the valuation obstruction at $w,\bar w$ gives division. At 11 the parameter reduces into the norm-one group of order 12, hence is a fifth power even locally by Hensel. Elsewhere unramified units are norms. In the archimedean diagonal and cyclic shift model the wrap has modulus one, giving compact infinity. Both quotients are compact by anisotropy, so there are no continuous spectral or proper constant-term contributions. Off 5 choose algebra-with-involution identifications, integral almost everywhere. At nonsplit finite places the Hermitian forms are similar by odd dimension and determinant classification, including over $\mathbf Q_2(i)$. At 5 use projection to $w$ on both sides, so $G_5=D_w^\times$, $H_5=\mathrm{GL}_5(\mathbf Q_5)$.

**Comparison.** Retain from $H$ every automorphic representation with actual component square integrable modulo center at 5 and every automorphic determinant character. Replace the former component by ordinary JL and the latter by the corresponding reduced-norm character. Keep all other components. This gives precisely the irreducible automorphic tensors on $G$, preserving multiplicity and without repetitions. No local choice off 5 is averaged. Sections 2–4 prove this assertion.

## 2. The transfer for arbitrary division tests

Use mass one for the two local maximal compacts at 5, and common Haar on corresponding regular field centralizers. For $b\in C_c^\infty(D_w^\times)$ we need a matrix test $f$ matching **ordinary** regular elliptic orbital integrals and killing every noncentral nonelliptic semisimple orbital integral, including singular ones. No equality of values at scalar matrices is imposed.

For division units the matrix test on $K=\mathrm{GL}_5(\mathbf Z_5)$, zero outside, is the inflated class function
$$
         f_0=\sum_{\alpha\vDash5} \frac{5(-1)^{h-1}}h V_\alpha,\qquad
                   h=\ell(\alpha),
$$
where $V_\alpha$ counts fixed flags with those successive dimensions. See [Cohen, Definition 8.1, Proposition 8.6, Remark 8.7, Propositions 8.9, 8.11–12, pp. 615–622](https://doi.org/10.4153/CJM-2017-017-5) and the [published proof](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/701F58A4E45B1986A4CF2EC8DF09097F/S0008414X00055346a.pdf/transfer-of-representations-and-orbital-integrals-for-inner-forms-of-gln.pdf#page=24). The Euler–Poincaré test there corresponds to **one fifth** of the division indicator. Multiplication by five, the positive rank sign and compact conjugation averaging of parahoric idempotents give the formula. The elliptic regular centralizers are identical tori, so transferred measures there present no extra ratio. We need no residue-characteristic bound.

Here is a direct normalization check independent of the singular measure convention. For an elliptic unit with field $P/\mathbf Q_5$ of ramification index $e$, give $\mathcal O_P^\times$ mass one. On the division side the orbital integral is $5/e$ by reduced valuation. On the matrix side a normalized parahoric counts invariant pointed periodic lattice chains weighted by inverse stabilizer volumes. More precisely, disintegrate over $P^\times\backslash H_5/J$ for the parahoric $J$. Modulo base homotheties the compact acting quotient $P^\times/\mathbf Q_5^\times$ has volume $e$ with base units of mass one. Its point stabilizer is the image of the actual lattice-chain stabilizer because a homothety can be removed. Thus the integral is the number of fixed pointed chains modulo base homotheties divided by $e$. There are $h$ pointings of each $(h-1)$-simplex over the compositions. The fixed subcomplex is finite since the order generated by the unit contains a conductor ideal and stable lattices lie between that ideal times their $\mathcal O_P$-span and the span. It is contractible by convexity of fixed points in the Euclidean building, with no type rotation since determinant valuation is zero. The alternating sum therefore gives $5/e$. Both sides vanish for nonunit determinant valuation. In particular the unramified and totally ramified fields give 5 and 1 respectively.

For singular vanishing, fix two diagonal blocks of positive size. The finite radical average of a flag character is the trace on radical invariants, hence counts fixed radical orbits. They correspond to flags of intersections and images: subtract the upper components of a successively adapted lifted basis by a single shear. Each step advances one flag or both. In the two finite parabolic induction rings the divided sum is therefore the mixed coefficient of
$$
         \log(1+Z+W+ZW)=\log(1+Z)+\log(1+W)
$$
for the two series of positive-degree trivial characters. This is zero. In the local integral only compact diagonal blocks and integral radical coordinates can contribute, by integrality and the determinant. Thus the constant term vanishes. For a semisimple matrix with coprime block polynomials the centralizer lies in that Levi. In Iwasawa coordinates the radical change in the orbital integral is the invertible linear difference of the two block actions, up to invertible block multiplication. The compact conjugations leave $f_0$ fixed. The vanishing applies even with repetitions inside a block. The only remaining single-primary semisimple possibilities are elliptic and scalar by primality of five.

To pass to arbitrary $b$, on the division side every fixed reduced valuation slice is compact. The reduced polynomial fibre over $(X-z)^5$ is the singleton $z$ because a division algebra has no nonzero nilpotent. Thus near each scalar in the support one can cut by a compact open polynomial neighborhood whose entire preimage lies in a region of constancy of $b$, within the same valuation slice. Use finitely many disjoint refined cuts, multiplying the appropriate scalar translates of $f_0$ by the same cuts and constants. What remains is compactly supported on the regular set. [Badulescu, §4.6, p. 26](https://arxiv.org/pdf/0704.2920#page=26) gives the required transfer **on this remainder**. Cut its matrix transfer to a compact open neighborhood of the residual polynomial image inside the separable irreducible locus. All orbital identities survive because the cuts are invariant and common. This proves the transfer even for tests seeing central neighborhoods.

## 3. Rational orbits, volumes and the scalar term

Every rational element is semisimple by compactness at infinity. A noncentral division element generates a degree-five field by the double centralizer theorem. Its polynomial stays irreducible at $w$ since it embeds in the local division algebra. Conversely only elliptic matrix terms at 5 can survive among nonscalars, so their polynomial is irreducible over $E$. For either group the marked field $P=E[\gamma]$ has an involution sending the generator to its inverse. Every complex eigenvalue has modulus one, so this involution is complex conjugation under every embedding, with totally real fixed field $P_0$. Both local degrees at the exceptional projections are five by conjugation. Hence $P$ splits $D$ by the invariant formula, and embeds by the maximal subfield criterion. The argument concerns this marked field, not only the splitting behaviour of an unmarked torus.

For either ambient algebra with adjoint $\dagger$, a positive symmetric invertible $b$ is $g^\dagger g$ if and only if $\mathrm{Nrd}(b)$ is a norm from $E$. In fact prescribe $\mathrm{Nrd}(g)=s$ for any $s\bar s=\mathrm{Nrd}(b)$. The simultaneous equations form a left torsor under the simply connected special unitary group, as seen over the exchanged matrix pair. At infinity take a positive square root and adjust determinant. At nonsplit finite primes the two Hermitian matrices have the same determinant class and dimension, and an orthogonal coordinate adjusts by any norm-one determinant. At split places choose the first component with prescribed reduced norm and solve for the other. Local division unit norms are onto from the maximal unramified subfield and a uniformizer gives valuation one. The simply connected Hasse principle gives a rational point. Compare [Prasad–Rapinchuk, Lemma 4.3 and proof](https://arxiv.org/pdf/0806.0596#page=16), which treats the reduced-norm-one step. This uses injectivity for the neutral fibre, not global vanishing of all real torsors.

Given an algebra embedding of $P$, Skolem–Noether gives $y^\dagger b=b\bar y$ on $P$. Then $b^\dagger=b u$ for $u\bar u=1$ in $P$. Take $u=z/\bar z$ and replace $b$ by $bz$. Adjust the signs of the resulting symmetric intertwiner on the five orthogonal complex eigenlines by weak approximation in $P_0$. If $t$ is its reduced norm then multiplication by $t$ gives positive norm $t^6=N_{E/\mathbf Q}(t^3)$. The congruence lemma thus gives an involution-preserving embedding in each algebra.

Starting from such a reference, $g\gamma g^{-1}$ is unitary exactly when $g^\dagger g\in P_0^\times$. Changing $g$ on the right by $P^\times$ multiplies this invariant by a relative norm. Equality modulo those norms is sufficient because equal Gram matrices differ on the left by a unitary element. Rational orbits are therefore the totally positive relative norm classes whose base norm is a norm from $E$. There is no further automorphism quotient with the generator marked.

In local bits, put one bit on each nonsplit factor of $P/P_0$ over each finite place. Their sum at a rational place is the determinant bit by local reciprocity applied to the norm to the base. In particular there is **no additional residue-degree multiplier**. Every finite-support array with even sum separately at each rational place occurs uniquely. Indeed adding zero real bits gives total Brauer invariant zero. The Brauer local-global exact sequence realizes these invariants $0,1/2$ uniquely over $P_0$. Restriction kills the class over $P$, so cyclic algebra theory supplies the relative norm class. Its base norm passes the quadratic Hasse norm theorem. This uses that $P_0$ is a field. At 5 the base extension is split and there is just one orbit.

To align references off 5, at almost all places both embeddings identify the same maximal étale order, since the polynomial discriminant and denominators exclude only finitely many primes. Identify the two rational local modules with the rank-one $P$-module. The forms are trace forms with coefficients in $P_0^\times$. In local generators of the two self-dual fractional ideals their coefficients are **units** because the trace different is trivial there. The ratio is a relative unit norm by unramified or split norm surjectivity. This produces an integral isometry intertwining the marked actions. It fills in the point that comparing valuations of ideals alone would otherwise presuppose a common trace form. The remaining reference discrepancies have finite support and even local sums and can be removed globally by the array calculation.

The marked centralizer is $\mathrm{Res}_{P_0/\mathbf Q} U_{P/P_0}(1)$ on both sides. Transport its product measure through these identifications, choosing common integral unit volumes almost everywhere. The rational quotient volumes are then identical. Unfolding the compact trace kernel gives the sum of rational orbital integrals with these quotient volumes. Only finitely many classes meet a fixed compact support up to conjugation, by a compact set of representatives and rational discreteness. Thus the noncentral sums agree term by term.

**Removing scalars.** For a given transfer pair and common remaining tests choose a fresh split place with unit spherical test. Vary that test over the spherical algebra of determinant valuation zero. A contributing scalar there must be a unit, hence has value $h(1)$. The trace difference is $C h(1)$ for fixed $C$. On the two quotients the relevant finite-level fixed real types are finite dimensional by compactness and compact Peter–Weyl. The infinite-dimensional spherical subalgebra, with distinct double cosets of exponents $(j,0,0,0,-j)$ for $j\ge0$, has a nonzero common kernel element on these two spaces. Its adjoint convolution square is still in the kernel but has value $\|h\|_2^2$ at 1. Hence $C=0$. Returning to the original unit proves equality. The fixed level here is only at the chosen tests. No uniform bound for all transfers was assumed.

For a quantitative check, with unit-mass local compacts and identical measures off 5 the scalar ratio is forced:
$$
 \frac{\mathrm{vol}[G]}{\mathrm{vol}[H]}
      = f_0(1)=\prod_{j=1}^4(5^j-1)=7428096 .
$$
Indeed take division units and $f_0$, with all other compact unit tests at the standard level and real constant one. The central rational units are precisely $\mu_4$ on both sides and each gives the same local scalar value as the identity. To compute it let $A_j=\prod_{i=1}^j(1-5^i)$, $A_0=1$, $B(X)=\sum X^j/A_j$. Count flags by $A_5/\prod A_{\alpha_i}$. Then $B(5X)=(1-X)B(X)$ and $5A_5[X^5]\log B=A_5/(1-5^5)$. Equal scalar values in this normalization would give the wrong class number.

## 4. Extracting irreducibles rather than supports

For irreducible unitary local representations use [Tadić, §7.1](https://www.numdam.org/item/10.24033/asens.1510.pdf#page=35), [Badulescu, Theorems 2.2, 2.7 and §2.8](https://arxiv.org/pdf/0704.2920#page=7) and the [unitary induction theorem](https://lmv.math.cnrs.fr/wp-content/uploads/2019/09/unitaires.pdf). With normalized induction and $\nu=|\det|$, the blocks are
$$
 u(\delta,d)=\mathrm{Lg}(\delta\nu^{(d-1)/2}\times\cdots\times\delta\nu^{-(d-1)/2}),
 \qquad
 u(\delta,d)\nu^t\times u(\delta,d)\nu^{-t},\quad 0<t<1/2,
$$
for unitary discrete $\delta$. In the second formula the **whole** Speh is shifted, correcting the dimensional shorthand in Badulescu's preprint. A product of two or more blocks has character zero on the regular elliptic set by the induced character formula. A lone complementary pair has even degree. For a lone Speh in degree five either $d=1$ or $\delta$ is a character and $d=5$, giving the determinant character. Ordinary JL has sign $(-1)^{5-1}=1$. Equality of the two determinants on matching classes handles the latter case directly. By Weyl integration, matching tori, Weyl groups and discriminants now give exactly the replacement trace for either survivor, and zero otherwise. Singular classes have measure zero in this local character calculation, unlike in the rational trace sum.

If a component of an automorphic representation of $H$ at a split place is a determinant character, the representation factors globally through determinant. For a smooth vector $A$ and any $g$, restrict $h\mapsto A(hg)$ to the derived adèles. It is rationally left invariant and invariant on the right under the local derived group by normality. Strong approximation off that place applies to the simply connected absolutely almost simple derived group, noncompact there (Platonov–Rapinchuk, *Algebraic Groups and Number Theory*, Theorem 7.12). The restriction is constant. The diagonal section now gives exactly the automorphic torus characters with multiplicity one. On $G$ their replacements are the actual reduced-norm characters. Injectivity in the discrete row follows by local JL. Although a Steinberg twist and a character have the same image at 5, coincidence globally would give a determinant character at another split place, contradicting the discrete row. Reduced norms are locally onto, so distinct characters stay distinct.

Fix a product compact open level and a real isotypic projector on $G$. Transfer that one test. Every replacement with nonzero projector has positive trace on it, equal to the trace of its antecedent on this fixed matrix transfer. The latter has a common finite level and real type, so only finitely many antecedents occur. Now on the original Hecke corner the trace identity is an identity of finite sums of irreducible characters for arbitrary tests. The compressed modules are simple and determine the original representation: averaging translates proves simplicity, and matrix coefficients of the compressed translates determine the cyclic representation. In the finite-dimensional joint star-algebra image, the projections onto inequivalent simple blocks separate their traces. This gives each multiplicity including zeros. Exhaust all corners. In particular the transfer need not preserve convolution or positivity as a function.

## 5. The matrix packet input and a shorter test at 5

For the remaining spectral identification take [Chen–Zou, JEMS 27 (2025), Theorems 2.1, 2.6, 3.1, 3.3–3.4, Proposition 4.1 and Remark 6.4(2)](https://ems.press/content/serial-article-files/51452?nt=1) at the scope stated there, with [Mok, §§2.2–2.5](https://arxiv.org/pdf/1206.0882#page=28). These are inputs for Hermitian spaces and the upper quasi-split group only. Chen–Zou pp. 4771–72 discuss dependencies of the quasi-split classification including twisted weighted fundamental lemma and local intertwining issues. This report does not independently close those foundations. A compact trace identity alone proves the comparison in §1, not a simple-parameter classification.

Let an actual matrix tensor have discrete component $\delta$ at 5, and weak support $\psi=\boxplus_i\Pi_i[d_i]$. Here $\sum_i d_i\deg\Pi_i=5$. In Case U1 take $r=6>5$. Equation (3.1) gives split skew-Hermitian dimension 14, and the added Arthur length is 9. Choose the splitting characters with base restrictions $\chi_V|_{\mathbb A_\mathbf Q^\times}=\omega_{E/\mathbf Q}$ and $\chi_W|_{\mathbb A_\mathbf Q^\times}=1$ as in §3.1. With $\alpha=\chi_W^{-1}\chi_V,\ \beta=\chi_V$, Theorem 3.1 gives discrete occurrence of the **abstract tensor of small theta lifts**. The proof of Proposition 4.1 identifies its upper class as
$$
                  (\psi\alpha)\boxplus\beta[9].
$$
The good-place comparison (4.2) identifies this class, not a ramified component. Theorems 3.3 and 3.4 together give actual membership of the upper local lift in this packet.

At the split place $w$, write $D_i$ for the complete multiset of essentially discrete Langlands entries of $\Pi_{i,w}$, retaining Deligne strings. The upper multiset is
$$
 \coprod_i\coprod_{j=0}^{d_i-1}
    \alpha_w D_i\nu^{(d_i-1)/2-j}
       \ \amalg\ \{\beta_w\nu^j:-4\le j\le4\}.                       \tag{3}
$$
Here is the qualification needed in using the word “singleton”. [Mok, pp. 28–29 and 33–34](https://arxiv.org/pdf/1206.0882#page=29) uses the evaluated irreducible for bounded data and **full induction** in general. The latter need not be irreducible for an arbitrary formal parameter. For these global localizations each bare cusp is unitary generic, by the GL Whittaker expansion. Its unitary classification therefore has only discrete entries and complementary pairs $\nu^{\pm t}\delta'$ with $0<t<1/2$: longer Spehs are nongeneric by the linked-segment criterion and heredity of Whittaker models. Applying length $d$ gives unitary Spehs and complementary pairs of those Spehs. Their product is irreducible by the unitary product theorem, using commutativity of normalized GL induction in the Grothendieck ring to regroup. Its Langlands list is the union: standard modules are triangular in multisegment order and any strict elementary lowering remains strict on adjoining a common multiset. Thus the union constituent occurs once and must be the product. See [Zelevinsky, §§4, 7, 9](https://www.numdam.org/item/ASENS_1980_4_13_2_165_0/) and Badulescu Proposition 2.3 in Langlands coordinates. This proves (3) without assuming Ramanujan for the discarded blocks.

**An orientation-independent exclusion.** By [Mínguez, Corollaire 6.3(2)](https://arxiv.org/pdf/0709.4384#page=19), [published version](https://numdam.org/item/ASENS_2008_4_41_5_717_0/), the split type-II lift from dimension 5 to 14 adds nine character entries with centered exponents $-4,\ldots,4$ to the dual old Langlands data in matrix coordinates. Changing a split projection dualizes and changing oscillator splittings twists by determinant characters, since the Heisenberg action is fixed and its intertwiners differ by scalars. **Regardless of those choices the upper list has an essentially discrete entry of degree five.** Nothing in the added nine can supply it. Equation (3) forces some $\deg\Pi_i\ge5$, hence precisely one $\Pi[1]$. This avoids even the need to calibrate a nongeneric small lift. Counting bare Weil characters instead would fail on the Steinberg test, whose single degree-five entry can give five different Weil exponents.

For the exact local convention one can now invoke Theorem 2.6 on the simple generic lower support. It gives the actual split factor $\Pi_w$ in the chosen projection. Independently, since $\delta$ itself is tempered, Chen–Zou Remark 6.4(2) applies already to it, giving old entry $\alpha_w\delta$ and the fixed nine. The draft's calibration on five equal moving unitary characters is sound: the inputs are irreducible tempered principal series and a fixed twist of $z^{-1}$ cannot equal $\alpha_w z$ for infinitely many $z$. The degree argument shows why even a convention error in that calibration could not produce extra supports.

At infinity the compact type $\lambda$ gives distinct integral half-angular exponents $\lambda+(2,1,0,-1,-2)$, by [Ichino, §5.3.1](https://arxiv.org/pdf/2002.09148#page=12). Conversely a conjugate-self-dual cusp with these angular characters and discrete $\Pi_w$ has the required plus parity by Mok's simple-parameter dichotomy and Theorem 2.4.10: distinct orthogonal lines at infinity cannot carry the opposite sign. The angular list is cohomological with the dual coefficient by the archimedean GL cohomological classification, without strict dominance of $\lambda$. [Caraiani, Theorem 1.2](https://arxiv.org/pdf/1010.2188#page=2) applies to this cohomological conjugate-self-dual cusp over the CM field and gives temperedness at every finite place. The simple global generator is the scalar, so the reduced global component group is trivial. Chen–Zou Theorem 2.6 gives multiplicity one for each independently chosen relevant tensor, including nongeneric members.

At nonsplit finite places [Chen–Zou, Theorem 2.5.1(2),(5), Theorems 2.5.3 and 2.5.5](https://arxiv.org/pdf/2008.01771#page=6) apply over characteristic-zero local fields including the ramified dyadic pair. Each distinct good conjugate-orthogonal type of multiplicity $b_U$ contributes one orthogonal determinant bit, and the scalar reads $\sum b_U x_U$ modulo two. The signed determinant is $+1$. At least one good multiplicity is odd since all other contributions have even dimension. Thus there are $2^{t_v-1}$ choices with $t_v$ good types, only one at almost every inert place since the sole possible good unramified character there has Frobenius value $+1$. No product constraint remains. For comparison, [Clozel–Harris–Taylor, Proposition 3.3.2(2)–(4)](https://www.numdam.org/article/PMIHES_2008__108__1_0.pdf#page=100) distinguishes the nonempty division set and imposed local types, and gives base change and descent results in its own setup. Existence of a descended representation with prescribed split support does not imply occurrence for every choice of nonsplit members here. No application of that proposition to the empty division set on the matrix side is needed.

## 6. Exact class numbers and individual tensors at standard finite level

Take $K_H$ stabilizing the standard Gaussian lattice at every finite prime. Use its transports for $K_G$ off 5 and $\mathcal O_{D_w}^\times$ at 5. Give these levels and the real compact groups mass one. These are specified levels, with no hyperspecial assertion at 2. For either group the quotient volume is the mass $\sum_x1/|\Gamma_x|$ of the finite double cosets, where $\Gamma_x$ is the rational stabilizer.

### 6.1. The matrix mass

The double cosets correspond to the isometry classes in the genus of $\mathbf Z[i]^5$ by intersecting the adelic lattices with the rational space. For a unimodular Gaussian lattice the real part of its Hermitian form is an integral unimodular lattice of rank ten with orthogonal $J^2=-1$ given by $i$. Indeed integrality of all real pairings forces that of imaginary pairings by $J$. The form is recovered from the real part and $J$.

Split off Gaussian norm-one lines until none remain. If the remaining integral rank $m>0$ is $2,4,6,8,10$, [Elkies, *Lattices and codes with long shadows*, Theorem 1(i)](https://arxiv.org/pdf/math/9906086#page=1) gives at least $2m(23-m)$ roots of norm two. They form a simply laced root system. By the ADE list the respective maxima are $6,24,72,240,246$ (at rank ten use $E_8+A_2$). Thus only $m=8$ survives, with $E_8$ roots, which span the whole remaining lattice by unimodularity. There are only the standard possibility and a Gaussian line plus a Gaussian $E_8$.

For detail on the latter, use the usual $D_8$ plus half-vector coset model of $E_8$. Fix a root $r$. For any $J$, the root $Jr$ is orthogonal to $r$. The Weyl group acts transitively on ordered orthogonal root pairs since the roots orthogonal to one form $E_7$. Take $r=e_1-e_2$, $Jr=e_1+e_2$. Then $Je_1=e_2$, $Je_2=-e_1$. On the perpendicular $D_6$ the automorphism is a signed permutation, hence three matched pairs with opposite signs in each. All $15\cdot 8$ choices extend since the total number of negative signs is even. They are conjugate by permutations of the last six coordinates, including swaps within pairs. The stabilizer of the ordered root pair consists of even signed permutations there, since an odd sign change would exchange the half-vector cosets. There are 126 choices for $Jr$, so
$$
 |\mathrm{Aut}(E_8)|=240\cdot126\cdot 2^5\,6!,\qquad
 |\mathrm{Aut}(E_8,J)|=
 \frac{240\cdot126\cdot 2^5\,6!}{126\cdot15\cdot8}=46080 .
$$
The standard paired rotation realizes this Gaussian $E_8$ inside the standard rational four-space. The norm-one line in the second rank-five lattice is intrinsic, so its unitary stabilizer has order $4\cdot46080$. For the first lattice it is $4^5\,5!$.

Both lattices are indeed in the specified genus. Away from 2 the $D_8$ model has the standard localization. At 2 an even unimodular Hermitian lattice over $\mathbf Z_2[i]$ is hyperbolic. To check this, choose a pair with unit pairing and normalize it to 1. If their norms are $2a,2b$, finding an isotropic first vector by adding $(r+si)$ times the second asks for
$$
                       a+r+b(r^2+s^2)=0.
$$
Choose $r,s$ modulo two to solve it, using $s$ if $b$ is odd. The derivative in $r$ is odd, so lift. The resulting primitive isotropic vector has a partner pairing to 1, made isotropic by subtracting half its even norm times the first. Split off and repeat. In the standard rank-five lattice the vector $(1,1,1,1,1)$ has norm $5=N(1+2i)$ and its orthogonal complement is even by reduction modulo $1+i$. This proves the dyadic match. Consequently
$$
                h_H=2,\qquad \mathrm{mass}_H=
                \frac1{122880}+\frac1{184320}=\frac1{73728}.
$$

### 6.2. Division stabilizers

Every rational stabilizer is finite by compactness and rational discreteness. A noncentral torsion element of $D^\times$ would generate $E(\zeta_m)$ of degree five over $E$. If $E\cap\mathbf Q(\zeta_m)=\mathbf Q$ this forces $\varphi(m)=5$, impossible. Otherwise $\varphi(m)=10$, forcing $m=11,22$, and the unique quadratic subfield is $\mathbf Q(\sqrt{-11})$, not $E$. Thus all stabilizers consist exactly of the four central units, present at every conjugate level. Section 3 gives
$$
                    h_G=4\cdot7428096/73728=\boxed{403}.
$$
This also explains why a class-number-one simplification would fail even on the matrix side.

### 6.3. The dyadic fixed line

Here is a direct Gelfand-pair test so that converting dimensions into tensors does not rely on a tame parahoric description. Let $\varpi=1+i$, $L_0$ the standard local lattice and $M_0=gL_0$. We show every double coset of its full stabilizer is invariant under inversion. Use a Hermitian form linear in the first variable.

More generally take two self-dual lattices $L',M'$ in the same odd-dimensional space as arise during orthogonal splitting. Their reductions modulo $\varpi$ are nondegenerate symmetric bilinear spaces over $\mathbf F_2$. Each has a characteristic vector $z$ with $b(x,z)=b(x,x)$, and $b(z,z)=1$: split off norm-one vectors until an alternating remainder is reached, so the number split is odd. Even-norm reductions form $z^\perp$.

If the lattices differ choose the least $a>0$ with $\varpi^a M'\subset L'$. By duality $\bar\varpi^a L'\subset M'$. On reductions these two maps are adjoint and nonzero. The image of the second is totally isotropic since $a>0$. Thus the first map cannot kill every even-norm vector: its adjoint image would lie in the anisotropic line spanned by the characteristic vector. Choose $x\in M'$ of even norm with $v=\varpi^a x$ primitive in $L'$.

There is an even-norm partner $w$ pairing to one with $v$ in $L'$. Indeed the reduction of $v$ is nonzero isotropic so differs from the characteristic vector, and its pairing on the even hyperplane is nonzero. Rescale by a unit. By the quadratic lifting calculation above add a multiple of $v$ to $w$ to make $w$ isotropic. Its pairing with $v$ remains a unit, so renormalize. Now $y=\bar\varpi^a w\in M'$ has pairing one with $x$. Replace $x$ by $x'=x-h(x,x)y/2$. This is isotropic and $v'=\varpi^a x'$ still pairs to one with $w$. Hence $L'$ splits off $(v',w)$ and $M'$ splits off $(\varpi^{-a}v',\bar\varpi^a w)$ in the same plane. Both complements are self-dual in the common orthogonal complement. Iterate until the remaining lattices agree (in dimension one this is automatic).

The diagonal map on the resulting planes carrying $L_0$ to $M_0$ represents the double coset of $g$. Swapping the two vectors in each plane gives its inverse up to diagonal units preserving the lattice. Thus inversion fixes all bi-invariant functions and reverses convolution, proving commutativity. The compact-open fixed module of any irreducible admissible representation, if nonzero, is simple, hence one-dimensional. At other primes this follows from ordinary spherical theory or, at the division prime, normality of the units with quotient $\mathbf Z$.

### 6.4. Counts

For a compact irreducible type $\tau$ of highest weight $\lambda$, each division class contributes $\dim(\tau^{\mu_4})$ to its multiplicity at $K_G$ by compact reciprocity. Thus
$$
 \dim\mathrm{Hom}_{G(\mathbf R)}
       (\tau,L^2([G])^{K_G})
       =403\,\dim\tau\ \mathbf1_{4\mid\sum\lambda_i}.
$$
With §5 this is also the number of distinct automorphic tensors of that type possessing level invariants, since all local invariant spaces are lines. At finite level $K_G$ the reduced norms fill the maximal compact of $T$ everywhere. Its finite torus class number is one: at split places remove valuations by $x/\bar x$ for a Gaussian generator of the prescribed fractional ideal. The rational stabilizer is $\mu_4$. Hence the character row contributes exactly one for $\lambda=(a,a,a,a,a)$ with $4\mid a$ and zero otherwise. A division representation fixed by the full local units factors through reduced valuation. In the noncharacter row its inverse JL is therefore an unramified Steinberg twist. For $\tau=1$ this leaves $403-1=402$ distinct tensors. Without §5 the same dimension formulas hold with automorphic multiplicities as weights.

Arithmetic check of the normalization and masses:

```python
from fractions import Fraction
from math import prod, factorial
c=prod(5**j-1 for j in range(1,5))
WE8=240*126*(2**5)*factorial(6)
J=126*15*8
a,b=4**5*factorial(5),4*(WE8//J)
mass=Fraction(1,a)+Fraction(1,b)
print(c,WE8,J,a,b,mass,4*c*mass)
assert 4*c*mass==403
```
