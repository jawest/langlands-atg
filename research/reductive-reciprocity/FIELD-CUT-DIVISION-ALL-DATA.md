# All arithmetic data for a definite division unitary group of degree five

> **Candidate for independent review.** The scope is the specified division form, with the explicit GL hypothesis for the general inverse. This is not a blanket theorem about rank-five unitary groups or an integrated Lean proof.

## A two-way classification over the Gaussian pair

We fix a single group, all levels, all algebraic compact types and every coefficient prime. The answer consists of regular irreducible geometric representations passing one local test, with finite local choices, and a separate rank-one input for reduced-norm characters. The latter admits an explicit simultaneous ordinary local realization by a fourth symmetric power. In an infinite monomial family the same semisimple arithmetic input has **exactly sixteen** different automorphic tensors, each occurring once.

Only the inverse for general irreducible arithmetic inputs requires the GL reciprocity hypothesis below. The spectral comparison is proved here by a compact trace argument using established inputs. It is a deduction with the quasi-split foundations of Chen–Zou, without assuming an Arthur classification or a general local correspondence for nonsplit central simple algebras with involution. No December manuscript is used.

The starting points at revision 1dc266e are [PRIME-LOCAL-FORM §§1–5](https://github.com/jawest/langlands-atg/blob/1dc266e078e71f1707c4ed63116f004a38e9a739/research/reductive-reciprocity/FIELD-CUT-PRIME-LOCAL-FORM.md), [FLAG-LOGARITHM](https://github.com/jawest/langlands-atg/blob/1dc266e078e71f1707c4ed63116f004a38e9a739/research/reductive-reciprocity/FIELD-CUT-FLAG-LOGARITHM.md) and the [local](https://github.com/jawest/langlands-atg/blob/1dc266e078e71f1707c4ed63116f004a38e9a739/research/reductive-reciprocity/FIELD-CUT-DIVISION-LOCAL-REFEREE.md), [global](https://github.com/jawest/langlands-atg/blob/1dc266e078e71f1707c4ed63116f004a38e9a739/research/reductive-reciprocity/FIELD-CUT-DIVISION-GLOBAL-REFEREE.md) and [spectral](https://github.com/jawest/langlands-atg/blob/1dc266e078e71f1707c4ed63116f004a38e9a739/research/reductive-reciprocity/FIELD-CUT-DIVISION-SPECTRAL-REFEREE.md) audits. Sections 3–4 supply the comparison used here so that the project notes are not additional conjectural inputs.

## 1. Group, coefficients and precise GL hypothesis

Let $E=\mathbf Q(i)$, $M=\mathbf Q(\zeta_{11})^+$, $L=ME$, $\pi=2+i$, $w=(\pi)$. Take $\sigma$ over $E$ induced by the fifth-power automorphism on eleventh roots. Define
$$
 D=(L/E,\sigma,\pi/\bar\pi),\qquad ux=\sigma(x)u,\quad
 u^5=\pi/\bar\pi,\qquad x^*=\bar x,\quad u^*=u^{-1},
 \qquad G=U(D,*).
$$
The order of 5 modulo 11 is five, so both Gaussian primes over 5 are inert in $L/E$. The valuations $1,-1$ obstruct local norms. At 11 the residue of the parameter lies in the norm-one group of order 12, so is a fifth power and lifts by Hensel. Elsewhere unramified units are norms. Thus $D$ is division with precisely those two nonzero invariants. Conjugation commutes with $\sigma$ and inverts the parameter, giving the displayed involution. The diagonal complex model and cyclic shift with unit-modulus wrap give positive adjoint. Fix $H=U(I_5)$ and $T=U_{E/\mathbf Q}(1)$. Identify $G,H$ away from 5 by algebra-with-involution isomorphisms, integral almost everywhere. Indeed at nonsplit finite places the algebra is split and odd Hermitian forms are similar by determinant classification, including at 2. At 5 project to $w$, giving $D_w^\times$ versus $GL_5(\mathbf Q_5)$. Choose one projection also at each other split place. Use the displayed positive real model and an embedding of $E$.

Fix any prime $\ell$ and $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$. Use continuous representations defined over finite coefficient extensions up to scalar extension, and geometric isomorphism classes. Geometric means unramified outside finitely many places and de Rham above $\ell$. Write $e=\epsilon_\ell$ for the cyclotomic character corresponding to $\nu=|\cdot|$ under geometric Frobenius, and $p_\tau=-\mathrm{HT}_\tau$ with $\mathrm{HT}(e)=-1$. Match embeddings so the labelled exponents of the avatar of $z^a\bar z^b$ are $a,b$. This fixes orientations even when $\ell$ is inert or ramified. Use Frobenius-semisimplified WD **with** its operator $N$, transported by $\iota$. We use the unitary normalization $B$ on $G_E$ and also give the standard $C$-coordinates $R=B e^{-2}$.

**GL hypothesis (only where indicated).** For an absolutely irreducible geometric five-dimensional $B$ over $E$ satisfying the arithmetic tests in §2, assume existence of a cuspidal $GL_5(\mathbf A_E)$ representation with matching cofinite standard polynomials in the $B$ normalization and algebraic infinity with the specified labelled exponents. Equivalently for this application one may require just regular algebraic cuspidal existence with the cofinite match, since the precise weights then follow from the forward comparison and uniqueness. This is the conventional object-level input. Compare [the GL interface, lines 23711–23731](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23711-L23731), in particular the distinction between Matching, cuspidal and the transported weight comparison in models. We do not identify a formal interface with a proved conventional theorem. Cofinite matching with an unspecified isobaric object alone would leave cuspidality and infinity to prove. We need neither a prescribed bad-place match in the hypothesis nor a GL conjecture over $\mathbf Q$.

## 2. The classification

**Row A.** Take $B$ as above, absolutely irreducible, with $B^c\simeq B^\vee$ for complex conjugation $c$, and distinct integral exponents $a_1>\cdots>a_5$ at the chosen embedding. The other list is the negative reverse. Require that $\mathrm{WD}_w(B)^{F\text{-ss}}$ be indecomposable. Explicitly allow exactly

* an irreducible five-dimensional Weil representation with $N=0$, or
* a character times $S_{5,\mathrm{Del}}$, a single Deligne string with $\mathrm{rank}N=4$.

The second notation uses centered exponents $2,1,0,-1,-2$. These alternatives are exhaustive by the product of the irreducible Weil dimension and string length. Conjugate duality tests the other projection automatically.

Take the compact representation with highest weight
$$
             \lambda=(a_1-2,a_2-1,a_3,a_4+1,a_5+2).
$$
The unitary cusp at infinity has characters $(z/\bar z)^{a_j}$. In algebraic modular forms the coefficient pairing to extract this compact type uses its dual, of weight $(-\lambda_5,\ldots,-\lambda_1)$. Explicitly a compact projector extracts the type itself, while taking invariants after tensoring with its dual extracts the multiplicity space. Strict dominance of $\lambda$ is unnecessary. The contragredient convention for cohomology likewise uses the dual algebraic coefficient for the chosen infinitesimal list and its conjugate counterpart.

At each split finite place take the GL representation of the chosen WD parameter. Replace it at 5 by its ordinary discrete Jacquet–Langlands image on $D_w^\times$. At every nonsplit finite place take **any one** member of the tempered packet on $H_v$, transported by the fixed identification. For explicit labels fix compatible Whittaker data. Decompose the full tempered parameter on $W_{E_v}\times SL_2$ into irreducibles with multiplicities. For each distinct conjugate-orthogonal type $U$ of total sign plus, including its Deligne sign, let $b_U$ be the multiplicity. Choose a bit $x_U$ per such type subject only to
$$
                         \sum_U b_U x_U=0\pmod2 .                  \tag{1}
$$
Indeed the good multiplicity spaces are orthogonal, the others symplectic or paired general linear, and the scalar has determinant $(-1)^{b_U}$. Signed determinant of $I_5$ is one. The underlying unitary parameter is determined by the restriction: compatible forms on each multiplicity space are unique up to basis over algebraically closed coefficients. At least one good multiplicity is odd by dimension. With $t_v$ distinct good types the local count is $2^{t_v-1}$. At good inert places the only possible good unramified line has value $+1$ on residue Frobenius, and there are no other good types. Thus the number of tensors for this $B$ is the **finite** product $\prod_{v\ \mathrm{nonsplit,\ finite}}2^{t_v-1}$. The member is spherical almost everywhere. No extra product of signs is imposed.

**Row B.** Take a geometric line $y$ on $G_E$ with $y^c=y^{-1}$. Write its Hecke character as $Y$, its infinity as $(z/\bar z)^a$. It descends uniquely as $Y(x)=\eta(x/\bar x)$ for an automorphic character of $T$. Take $\eta\circ\mathrm{Nrd}$, of compact weight $(a,a,a,a,a)$. Its unitary semisimple support and $C$-restriction are respectively
$$
 B_0=\bigoplus_{j=-2}^{2} y e^j,\qquad R_0=\bigoplus_{j=0}^4 y e^{-j}.
$$
There is one tensor. At 5 ordinary inverse JL gives $Y_w\otimes S_{5,\mathrm{Del}}$, while $B_0$ has zero monodromy. Section 6 resolves this disparity if geometric extensions are allowed.

**Conclusion.** These disjoint rows exhaust the automorphic spectrum, with multiplicity one per tensor, subject to the GL hypothesis for arbitrary inverse inputs and the established spectral inputs below. There is no quotient by twisting or by permutation of the places. A support forgets the bits. A tensor count does not count vectors at a chosen level. All representations here are discrete and cuspidal in the constant-term sense by anisotropy. A one-dimensional local component at 5 cannot alone distinguish the rows, since ordinary JL sends a Steinberg twist to a division character.

## 3. Proof of the compact comparison

Here is the actual trace argument, necessary for the quantifier “any one” in Row A. A published descent assertion such as [Clozel–Harris–Taylor, Proposition 3.3.2(2)–(4), pp. 95–102](https://www.numdam.org/article/PMIHES_2008__108__1_0.pdf#page=100) supplies support information in the compositum setting. It does not by itself compute the multiplicity of each prescribed nonsplit tensor.

### Local tests at 5

Give maximal compact subgroups mass one. For arbitrary smooth compactly supported $b$ on $D_w^\times$ take a matrix test $f$ matching regular elliptic orbital integrals with common field-torus measures and vanishing at every other noncentral semisimple orbit. To justify this even near the center, use [Cohen, Definition 8.1, Propositions 8.6, 8.9 and 8.11–12](https://doi.org/10.4153/CJM-2017-017-5). His Euler–Poincaré test matches $1_{\mathcal O_D^\times}/5$. The equivalent unit transfer on $GL_5(\mathbf Z_5)$, extended by zero, is the inflation of
$$
          \sum_{\alpha\vDash5}\frac{5(-1)^{h-1}}h V_\alpha,\qquad h=\ell(\alpha),
$$
where $V_\alpha$ counts fixed flags of composition $\alpha$. The rank sign is positive. For clarity, averaging the normalized parahoric indicator by compact conjugation counts its fixed cosets. At a regular matching orbit both centralizers are the same field torus. No scalar normalization is needed in this argument.

For the stronger vanishing on a semisimple element with two coprime primary parts, the finite unipotent-radical average is identically zero. Indeed in a two-block decomposition the radical orbits on flags are the intersection and image flags: a shear kills the upper components of lifts chosen on first appearance. Each step may increase one flag or both. Thus in the two graded parabolic induction rings, writing $Z,W$ for the positive series of trivial characters, restriction of the divided flag sum to a mixed bidegree is that component of $\log(1+Z+W+ZW)=\log(1+Z)+\log(1+W)$. It vanishes. For the inflated function the local constant term vanishes by reduction of the integral radical, with zero contribution unless the diagonal blocks lie in their maximal compacts. Conjugation by the maximal compact preserves the function. By Iwasawa decomposition in the orbital integral, the radical change of variables is the invertible linear map given by the difference of the two block actions, since the polynomials are coprime. Thus the orbital integral vanishes also with repeated eigenvalues inside a block. Prime degree ensures that every noncentral nonelliptic semisimple case has such a decomposition.

The characteristic polynomial map on the division side has compact fixed-valuation slices and the fiber of $(X-z)^5$ is just $z$. Hence around every supported scalar choose a compact open polynomial neighborhood with entire preimage in a region of constancy, within the same valuation slice. A finite disjoint refinement and central translates of the unit transfer give these pieces on both sides, cutting by the common polynomial. The rest is regular since noncentral division elements generate quintic fields. Use [Badulescu §4.6, p. 26](https://arxiv.org/pdf/0704.2920#page=26) on that remainder and cut the matrix transfer to a compact open neighborhood of the residual polynomial image inside the separable irreducible locus. These cuts preserve all required orbital equalities. This step permits arbitrary division idempotents even though the residue characteristic equals the degree.

### The rational classes

For compact quotients the geometric trace is the ordinary sum over rational classes, weighted by centralizer quotient volumes. All rational elements are semisimple by compactness at infinity. The only noncentral matching polynomials define a single degree-five field $P/E$: an irreducible quintic at $w$ forces global irreducibility. Involution sends the marked generator to its inverse and acts as conjugation on $E$, giving a CM field $P$ with real fixed field $P_0$. Indeed every complex eigenvalue has absolute value one. The field embeds in both algebras since the local degrees at the division projections kill their invariants and a degree-five splitting field embeds as a maximal subfield.

We detail the rational comparison to avoid replacing rational conjugacy by stable conjugacy. In either algebra $A$ with involution $\dagger$, a symmetric invertible $b$ is $g^\dagger g$ precisely for positive $b$ with reduced norm in $N_{E/\mathbf Q}E^\times$. Fix $s\bar s=\mathrm{Nrd}(b)$ and also impose $\mathrm{Nrd}(g)=s$. This is a torsor under the simply connected special unitary group. Locally Hermitian classification, positivity and surjectivity of reduced norm on the split-base division projection give points. At nonsplit places adjust a determinant by a norm-one scalar on one diagonal line. At split places choose the first component with prescribed norm and solve for the second. The simply connected Hasse principle applies, as in [Prasad–Rapinchuk, Lemma 4.3](https://arxiv.org/pdf/0806.0596#page=16).

Starting with an algebra embedding, Skolem–Noether gives $y^\dagger b=b\bar y$ on $P$. Since $b^\dagger=b u$ with $u\bar u=1$ in $P$, multiply by $z$ with $u=z/\bar z$ to make $b$ symmetric. Adjust the signs on its orthogonal embedding lines by weak approximation in $P_0$. For $t=\mathrm{Nrd}(b)$ the positive intertwiner $bt$ has norm $t^6$, a norm from $E$. The preceding torsor supplies a conjugated involution-preserving embedding.

Relative to such an embedding, conjugators have $g^\dagger g\in P_0^\times$. The rational orbits with marked generator are precisely positive classes modulo $N_{P/P_0}P^\times$ whose norm to $\mathbf Q$ is a norm from $E$. There is no further automorphism quotient since the generator is fixed. Their localization is bijective onto all finite-support arrays of local norm bits, one per nonsplit factor above each finite rational place, with **even sum at each place**. The sum is the determinant bit by norm functoriality. Conversely those bits and zero real bits have total invariant zero. Brauer–Hasse–Noether gives a unique Brauer class killed by $P$, hence a unique relative norm class by cyclic algebra theory. Its base norm passes the quadratic Hasse norm test. This proof works because $P_0$ is a field.

Consequently the local orbit lists can be aligned simultaneously away from 5 by shifting one reference by the array of local differences. This array has finite support since away from finitely many places the embeddings generate maximal étale orders on unimodular lattices. More explicitly the stable lattices are fractional ideals, and ratios of two self-dual ones have opposite valuations on exchanged factors and zero on fixed factors, realized by the norm-one torus. At 5 there is one local orbit for the irreducible polynomial. Both marked centralizers are the same $\mathrm{Res}_{P_0/\mathbf Q}U_{P/P_0}(1)$ with the same product measure, hence identical centralizer volumes. With common tests off 5 all noncentral terms therefore agree.

### Scalars and extraction

Fix the remaining tests, taking compact real finite types, and vary a fresh split unramified factor $u$ over spherical functions $h$ supported on determinant valuation zero. Only scalar units can contribute there and all have value $h(1)$. Thus the trace difference is $C h(1)$ with $C$ independent of $h$. Both operators factor through finite-dimensional spaces at the fixed other levels, real types and spherical level at $u$. The indicated spherical algebra is infinite dimensional by diagonal double cosets with exponents $(j,0,0,0,-j)$. Choose nonzero $h$ annihilating both spaces. Its adjoint convolution square still annihilates them and has value $\|h\|_2^2$ at one. Hence $C=0$. Returning to the unit proves trace equality without a guess about quotient volumes.

By [Badulescu, Theorems 2.2, 2.7 and §2.8](https://arxiv.org/pdf/0704.2920#page=7) and the GL unitary dual classification, the surviving matrix tests on irreducible unitary representations see just discrete series and determinant characters. Proper parabolic inductions vanish on regular elliptic classes. A single complementary pair has even degree, and a single Speh has degree factoring as bare degree times length, forcing one factor to be one. Ordinary discrete JL has sign $(-1)^4=1$ and determinant characters transfer by reduced norm. Weyl integration gives these trace identities with no singular spectral terms.

A determinant component at a split matrix place forces a global character on $H$. Every smooth automorphic vector is invariant under the local derived group. Apply strong approximation for the simply connected derived group off that isotropic place to $h\mapsto f(hg)$ for each $g$, using normality at the omitted place. The vector factors through determinant, which has a diagonal section. Thus this row consists of the torus characters once each. The two rows are distinguished at a fresh split place even though a Steinberg twist and a determinant character transfer there at 5 to the same local division character.

Within each row replacement is injective. For fixed compact real type and finite level on $G$, transfer their projectors once. Every candidate having these invariants contributes a positive trace equal to its antecedent's trace on that fixed transfer. Only finitely many antecedents can contribute by compactness at the transferred level. The trace identity on arbitrary tests cut by the original projectors now separates coefficients by independence of the characters of distinct simple Hecke modules on this finite list (equivalently use the semisimple image of the star algebra). Exhausting types and levels proves equality of multiplicities including zeros. This establishes the compact comparison independently of any division packet classification.

## 4. Which matrix tensors survive?

Apply [Chen–Zou, JEMS 27 (CZ), Theorems 2.1 and 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=7) only to $H$. We retain their stated quasi-split endoscopic dependencies, including the qualifications on pp. 4771–72. We explain why a discrete matrix component at 5 forces simple generic support. Merely knowing the almost-everywhere parameter would not justify using the ramified place.

For an elliptic support $\psi=\boxplus_i\Pi_i[d_i]$, let $\mathcal D_i$ denote the full GL Langlands multiset at $w$, each entry an essentially square-integrable representation with its Deligne factor. The actual split member has list
$$
                   \mathcal E=\coprod_{i,j}\mathcal D_i\nu^{(d_i-1)/2-j}.
$$
To see it, take $r=6>5$ in [CZ §§3–4](https://ems.press/content/serial-article-files/51452?nt=1#page=13), upper dimension 14, added length 9, $\alpha=\chi_W^{-1}\chi_V$, $\beta=\chi_V$. Their Theorem 3.1 and §4 place the actual abstract lift discretely in the upper class $(\psi\alpha)\boxplus\beta[9]$. By CZ Theorems 3.3–4 and the split GL singleton convention the local upper list is $\alpha_w\mathcal E$ together with $\beta_w\nu^j$, $-4\le j\le4$. This is evaluation on full Langlands data, including the standard-module extension for nonbounded bare localizations. Equivalently, generic unitary GL bare factors consist of unitary discrete entries and complementary pairs with shifts strictly between zero and $1/2$ in absolute value. Evaluation produces unitary Speh factors or their complementary pairs. Their product is irreducible by the GL unitary product theorem and has the union of their lists by the triangular standard-module ordering ([Zelevinsky §§4, 7, 9](https://www.numdam.org/item/ASENS_1980_4_13_2_165_0/)). Indeed adjoining common entries preserves the elementary multisegment order.

Independently [Mínguez, Corollary 6.3(2), p. 19](https://arxiv.org/pdf/0709.4384#page=19), [published text](https://numdam.org/item/ASENS_2008_4_41_5_717_0/), gives the type-II lift of an arbitrary irreducible as a Langlands quotient, adjoining a fixed list to the dual old entries in matrix coordinates. Switching split projection accounts for duality, and changing oscillator splittings multiplies by fixed determinant characters. Calibrate this convention using [CZ Remark 6.4(2)](https://ems.press/content/serial-article-files/51452?nt=1#page=29) on tempered principal series of five copies of a varying unitary unramified character $z$. The moving entries are $\alpha_w z$ for every $z$, forcing the indicated twist and orientation, and the remaining list is exactly the nine fixed entries above. Cancelling these nine as a multiset gives $\mathcal E$ even with collisions. This argument avoids assuming the small nongeneric theta comparison.

A discrete series has a single essentially discrete entry. Hence $\sum_i d_i|\mathcal D_i|=1$, forcing a single cusp $\Pi[1]$. The compact tempered parameter gives precisely the distinct angular list in §2. Conversely those infinity characters give the stated cohomological weight by Weyl subtraction and have plus parity: distinct conjugate-orthogonal lines cannot carry a conjugate-alternating structure. See [Mok §§2.4–2.5](https://arxiv.org/pdf/1206.0882#page=28) and [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13). At finite places temperedness follows from [Caraiani I, Theorem 1.2](https://arxiv.org/pdf/1010.2188#page=2). CZ Theorem 2.6 gives multiplicity one and independent local choices since the unique global generator is killed by the scalar. The finite nonsplit parametrization is [Chen–Zou, Theorems 2.5.1, 2.5.3 and 2.5.5](https://arxiv.org/pdf/2008.01771#page=5). This uses genericity of the global parameter, allowing nongeneric individual members. No extra finite hypotheses are imposed at 2.

## 5. Arithmetic equivalence and the base group

For a surviving cusp take $R=r_{\ell,\iota}(\Pi)$ in geometric normalization. [BLGGT Theorem 2.1.1, pp. 33–34](https://arxiv.org/pdf/1010.2561#page=33) gives the semisimple polarized representation and weights. [Caraiani I, Theorem 1.1](https://arxiv.org/pdf/1010.2188#page=1) and [II, Theorem 1.1](https://arxiv.org/pdf/1202.4683#page=1) give at every finite $w'$ including above $\ell$
$$
 \iota\,\mathrm{WD}_{w'}(R)^{F\text{-ss}}
       =\mathrm{rec}(\Pi_{w'})\nu_{w'}^{-2},\qquad
 B=R e^2,\qquad p_\tau(R)=\{a_j-2\},\quad p_\tau(B)=\{a_j\}.
$$
Indeed the dual coefficient in BLGGT's weight convention has components $-\lambda_{6-j}$, so the Hodge–Tate numbers are $-\lambda_{6-j}+5-j=2-a_{6-j}$. The twist removes the common shift. Since a global direct sum would give a nontrivial direct sum of WD objects at 5, indecomposability forces absolute irreducibility of the known semisimple $R$, including for $\ell=5$. This proof would fail upon discarding $N$. It also shows that asking for a semisimple geometric input with the local indecomposability already implies irreducibility.

Conversely apply the stipulated GL existence. The good polynomials and strong multiplicity one imply $\Pi^c=\Pi^\vee$, also forcing its real unitarizing norm shift to be zero. For a regular algebraic unitary generic archimedean factor the inducing characters have the form $(z/|z|)^l|z|_{\mathbf C}^s$ with $|\Re s|<1/2$. Integral holomorphic and antiholomorphic exponents force $s=0$ and $l$ even. This gives cohomologicality. Construct the forward representation again and use Chebotarev and Brauer–Nesbitt on the cofinite match. This recovers the exact infinity list by the weight formula and proves compatibility even at 5. Cofinite data above split base places already determine a semisimple Galois representation, since omitted inert places upstairs have Dirichlet density zero. The arithmetic equivalence without any GL inverse hypothesis holds on the subcollection admitting this regular algebraic cofinite cuspidal match.

**Does one need to mark an extension over $\mathbf Q$?** No further global sign choice survives geometric conjugation. This is a unitary section, not an assertion that $B$ extends as an ordinary linear representation. Choose $c^2=1$ and a symmetric pinning matrix $\Phi$. For $R=B e^{-2}$ the required matrix satisfies
$$
 R(g)^t A R(cgc)=e(g)^{-4}A,\qquad A^t=A .
$$
In Row A a nondegenerate pairing exists by conjugate duality. Its transpose is proportional by Schur, hence the proportionality is $+1$ by odd dimension. In Row B use the antidiagonal pairing on opposite twists. In connected coordinates $(X,d)=(g_0 z^{-4},z^2)$ the outside action is $(d^{-4}\Phi X^{-t}\Phi^{-1},d)$. Send $g\in G_E$ to $(R(g),e(g))$ and $c$ to $(A^{-1}\Phi^{-1},-1)c$. Direct multiplication gives the required conjugation and square one. Compare [Berger–Weiss, Proposition 2.15](https://arxiv.org/pdf/2009.13980#page=11). For another pairing $A'$, the operator $A^{-1}A'$ commutes with $R$ and is self-adjoint for $A$. A polynomial square root exists by truncated binomial expansions on the generalized eigenspaces over algebraically closed coefficients. It carries $A$ to $A'$ by congruence and centralizes $R$, proving uniqueness. The same reasoning applies to the mixed representation below. This does not imply uniqueness over a smaller coefficient field or select the bits (1).

## 6. Reduced norm and actual ordinary monodromy

By rank-one reciprocity ([Patrikis, §2.3.2, Theorem 2.3.13](https://people.math.osu.edu/patrikis.1/variationsrevision.pdf#page=37)) the line in Row B gives algebraic $Y$. Inversion under $c$ forces opposite integral infinity powers and triviality on norms of idèles. Its base restriction is therefore either trivial or $\omega_{E/\mathbf Q}$ by class field theory. It is trivial on $\mathbf R^\times$, excluding the latter. Conversely Hilbert 90 locally and rationally identifies the quotient via $x/\bar x$ and gives $\eta$ uniquely. Every automorphic character of the compact torus quotient is of this type: the connected circle gives an integral power and the finite compact open kernel gives a finite character on the remaining finite class quotient. There is no further choice of extension on the base.

Away from 5 the ordinary standard base change of the character is the evaluated sum of lines $Y\nu^j$, $-2\le j\le2$, $N=0$. At nonsplit places this follows by twisting the trivial Langlands quotient by determinant. The normalized Borel data have positive exponents $2,1$ with the central $U(1)$ character and conjugate inverses, also in the ramified quadratic case. At the split division place the ordinary discrete inverse of $Y_w\circ\mathrm{Nrd}$ is $\mathrm{St}_5\otimes Y_w$ by the discrete character identity. Hence no globally semisimple representation matching almost everywhere can give all ordinary parameters in this row: uniqueness forces $B_0$, which is split.

**Mixed repair.** Let $K_\ell(5)$ on $G_{\mathbf Q}$ be the Kummer extension of $1$ by $e$ from the rational number 5. Put
$$
 W=\mathrm{Sym}^4 K_\ell(5)\otimes e^{-2},\qquad
 \widetilde B=y\otimes W|_{G_E},\qquad \widetilde R=\widetilde B e^{-2}.
$$
These are geometric. The Kummer WD arrow is proportional to valuation with nonzero constant, by tame inertia off $\ell$ and [Brinon–Conrad Lemma 8.3.9, p. 125](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125) at $\ell$ (the crystalline hyperplane is the unit subspace). Restriction preserves the vanishing test. On a monomial basis the fourth symmetric power has successive coefficients $1,2,3,4$ times the original arrow. Thus both places over 5 have one full Jordan block and all others have $N=0$, while the semisimplification is $B_0$. This includes $\ell=2,5$ because coefficients have characteristic zero. Tensor compatibility gives the asserted ordinary data including inertia.

The determinant pairing of $K_\ell(5)$ induces a nondegenerate symmetric invariant form $P$ on $W$ because $\det K_\ell(5)=e$ and the fourth power is even. For conjugate duality use $A=P W(c)^{-1}$. The involutory isometry $W(c)$ makes it symmetric, and $y y^c=1$ gives precisely the relation in §5 after the last twist. This supplies an all-place polarized realization chosen uniformly from 5. We assert neither uniqueness of geometric extensions nor origin in automorphic cohomology. A nonzero crystalline extension at a coefficient place away from 5 is compatible with $N=0$.

## 7. Exact controls on the fixed group

For each integer $t\ge1$, on $U_{L/M}(1)$ prescribe the five circle exponents $(2t,t,0,-t,-2t)$. At the single $M$-place above 5 the torus is split. Prescribe on the first factor's units either a residue character of order
$$
                      (5^5-1)/(5-1)=781
$$
trivial on $\mathbf F_5^\times$, or the trivial one. At 23, which splits completely in $M$ and is inert in $E$, prescribe on the five residue norm-one circles the exponents $0,4,8,12,16$ modulo 24 under common identifications. Elsewhere kill finite maximal compacts.

These prescriptions kill the rational norm-one units. They are roots of unity by absolute values at infinity, and $\mu(L)=\mu_4$ since $L/\mathbf Q$ is cyclic of degree ten with unique quadratic field $\mathbf Q(i)$ and has no eighth roots. The circle exponents sum to zero, the first residue prescription kills the rational fourth roots in $\mathbf Q_5$, and all five exponents at 23 are divisible by four. The quotient after removing rational points, the infinite group and finite maximal compacts is finite: split valuation divisors arise from $I/\bar I$ for fractional ideals of $L$, and principal ideals map to principal norm-one divisors. Extend characters across this finite quotient by taking roots. Pull back by $x/\bar x$ to obtain algebraic Hecke characters $\theta_\pm$ over $L$.

Their degree-five cyclic inductions to $E$ are cuspidal by distinct infinity conjugates, and conjugate self-dual by the defining good factors. Use [Arthur–Clozel, Chapter 3, Theorems 4.2, 5.1, 6.2](https://www.math.toronto.edu/arthur/pdf/30.pdf#page=218) for cyclic induction and the split archimedean list. For the bad local calculation one need not assume arbitrary ramified compatibility of that theorem. The induction of the geometric avatar of $\theta_\pm$ is irreducible by the same infinity distinction and has the prescribed good polynomials. The established forward comparison in §5 identifies it in the unitary convention by Chebotarev. WD commutes with finite induction, by computing on the cosets over a common splitting field and retaining the descent action, also at coefficient places. Rank-one locally algebraic comparison follows by separating finite inertia and applying [Conrad, Proposition B.4](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=35).

* At 5 in the positive case the order of 5 modulo 781 is five, giving five distinct inertia characters cyclically permuted by Frobenius. This is irreducible Weil support, $N=0$. In the negative case the unramified inducing character extends by a fifth root of its Frobenius value, giving five unramified lines, also $N=0$. Only the first is admitted. Both global inputs are irreducible, with identical labelled weights and compact highest weight $(2t-2,t-1,0,1-t,2-2t)$.
* At 23 the split induction gives five distinct conjugate-orthogonal lines, since each kills the local base and residue Hilbert 90 pulls the prescribed characters back injectively. Thus (1) permits sixteen labels.
* At 2 and 11 there is one prime of $M$ in each case, since 2 has order five modulo 11 up to sign and 11 is totally ramified. The nonsplit norm-one torus there is compact, so the inducing character is trivial locally. Over $E$ the local extension has degree five by coprimality with the quadratic local degree. The induced list is the regular character list of a cyclic quotient of order five. Conjugation acts trivially on the quotient by commutativity. Only the trivial line is self-dual, and the others form inverse pairs. Hence both packets have just one member. At all other nonsplit primes the list is unramified and the uniqueness observation following (1) applies.

There are therefore exactly sixteen positive tensors and no negative tensor for each $t$. At $t=1$ even the compact representation is trivial. This family needs no inverse GL hypothesis. As a separate sign check use the rank-one input $Y_\infty=(z/\bar z)^2$ from the Gaussian principal-ideal rule $(x)\mapsto(x/\bar x)^{-2}$. Its $B_0$ exponents are $4,3,2,1,0$ and its $R_0$ exponents are $2,1,0,-1,-2$ at the chosen embedding. It gives compact weight $(2,2,2,2,2)$. Reversing the Tate normalization would fail this check.

~~~python
from itertools import product
from math import gcd, prod
R=(5**5-1)//4
assert R==781 and pow(5,5,R)==1
assert len({pow(5,j,R) for j in range(5)})==5
assert all(next(j for j in range(1,11) if pow(p,j,11) in (1,10))==5
           for p in (2,5))
assert gcd(5,12)==1 and 23%11==1 and 23%4==3
assert len({4*j%24 for j in range(5)})==5
assert sum(sum(x)%2==0 for x in product(range(2),repeat=5))==16
assert [j for j in range(5) if 2*j%5==0]==[0]
assert prod(range(1,5))==24  # fourth power of the induced nilpotent
for t in range(1,21):
    a=[t*j for j in (2,1,0,-1,-2)]
    lam=[v-2+j for j,v in enumerate(a)]
    assert lam==[2*t-2,t-1,0,1-t,2-2*t]
    assert sorted(lam[4-j]-(4-j) for j in range(5))==sorted(v-2 for v in a)
print("local orbits, label count, weights and Jordan chain passed")
~~~

The computations check the arithmetic and combinatorial inputs. The assertions about actual copies rely on the compact comparison and the matrix-form multiplicity theorem. If one retains only support descent, the existence of the positive support survives but the sixteen separate multiplicity-one assertions do not follow from that weaker premise.
