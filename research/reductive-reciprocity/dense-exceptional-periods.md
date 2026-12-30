# What the two GL periods actually produce on split F₄

**Main result (§§2–5).** A simultaneous restriction of the degree 26 and 52 companions, with one auxiliary character integral, produces a nonzero vector in the **cuspidal Hilbert space** of split $F_4$. At one fixed finite level a single smooth such vector has nonzero projections onto cuspidal eigensystems Zariski dense at **every finite set** of good places. This is a relative period nonvanishing theorem. There is a cost. On the input side the entire spherical orbit has norm uniformly comparable with the regular representation. On the output side every nonzero individual cuspidal period is unbounded even with any fixed amount of archimedean differentiation on the input. We quantify this failure for the arithmetic amplifier.

This gives actual cuspidal spectrum, without identifying the requested point in it. Neither density nor the auxiliary type justifies that identification. §6 proves a separate obstruction to importing the pinned GL occurrence proof. For a family where an individual prescribed system **is** obtained by another method, see [Seven elliptic forms on split E₇](split-e7-seven-forms.md).

## 1. Arithmetic input and the G₂ control experiment

Let $F$ be a number field, $G/F$ split of type $F_4$, $D=\widehat G$, $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$ fixed, and $\rho:\Gamma_F\to D(\overline{\mathbf Q}_\ell)$ continuous with full Zariski closure, unramified almost everywhere and de Rham above $\ell$ in every algebraic representation. Assume regular Hodge cocharacters. No distinct-weight condition on the GL representations is needed. Write $t_v=\iota\rho({\rm Frob}_v)^{ss}$ using geometric Frobenius and normalized Satake. Use $V,A$ for the irreducible 26 and adjoint 52, with subscripts on the group understood. On **the automorphic side** we use the analogous two representations of the split group itself. No identification of a primal group with a subgroup of its dual is implicit.

Here and below GL assertions are conditional on the indicated classical reading at [9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451).

* [Matching, AdicReciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23713-L23730) and [Matches](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19499-L19502) in their weak use give cuspidals $\Pi_B$ for each nontrivial irreducible $B$ of $D$, matching cofinitely, since $B\rho$ is irreducible. Determinants are trivial, hence central characters are trivial by rank one. Use [Ramanujan](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23632) for good-place temperedness. For §§2–5 it suffices to have actual unitary cuspidals with unramified tempered components almost everywhere.
* For clarity the strong [Lifts, Operations, Squares, Commutes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean) and [Pairs, Local, Transfers, Attached](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean) give isobaric tensor, square and algebraic operations with the exponent rules, compatibility on arithmetic subquotients, composition, induction and restriction and transfers between the specified **GL families**. [Weil–Deligne](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean) and [IsobaricReciprocityFor](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22476) include all finite places, Grothendieck away from $\ell$, Fontaine above it, simultaneous Weil and monodromy comparison for the semisimple global inputs with Frobenius semisimplicity, plus independence for partners of the same family. They do not give a map of spaces of forms to $G$.
* In particular $S^2V=1+V+324$, $\wedge^2V=A+273$, $\wedge^2 A=A+1274$ and $S^3V$ contains the unit once. See the [exact character calculation](check_dense_exceptional.py) and [proof](dense-exceptional-descent.md). Thus $S^2V,S^3V,S^2V\otimes V^\vee,\wedge^2V\otimes A^\vee,\wedge^2 A\otimes A^\vee$ all give simple poles at one for the partial products. Apply weak matching to **all** their constituents, factor out one partial zeta and use [Jacquet–Shalika II §3](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf) on the remaining unitary cuspidals. The cubic and form give the trace-free Albert product, the alternating tensors give the infinitesimal action and bracket. These facts motivate the simultaneous restriction.

**How the pole is used for $G_2$.** For dense $G_2$ the seven-dimensional companion $\pi$ is cuspidal and satisfies both hypotheses of [Hundley–Liu, Theorem 1.0.2](https://ems.press/content/serial-article-files/32966?nt=1). Indeed $\wedge^3 7=1+7+27$ (the invariant three-form, contraction with its dual four-form, and the traceless symmetric tensors acting on the three-form, whose Lie stabilizer is $\mathfrak g_2$), so the same partial-product argument works. The second hypothesis is containment of the local classes almost everywhere. The theorem gives a globally generic cusp form with matching seven-dimensional classes. These determine the $G_2$ classes since $\wedge^2 7=7+14$ recovers both fundamental characters.

Here are the extra steps which make the argument work. In their §§4.1–4.2 the $A_6$ Levi of $\mathrm{GE}_7$ permits induction from the actual GL data. The constant term of the Eisenstein series is $f_s+M(w_0,s)f_s$. Its intertwiner has the exterior-cube ratio at $s,s+1$ and a standard ratio at $2s,2s+1$ harmless at one. Propositions 4.2.3 and 4.2.12 give a nonzero square-integrable residue $E_\pi$. For the $A_5''$ choice in §6 the descent takes the form

$$
 g\longmapsto \int_{[U]} E_\pi(ug)\overline{\psi_{f_0}(u)}\,du,\qquad g\in G_2(\mathbf A),
$$

where $[U]=U(F)\backslash U(\mathbf A)$ and the split stabilizer acts on the coefficient. Taking the generic integral over $[N_{G_2}]$ combines the two characters on the semidirect product. The root exchanges and Fourier expansions of §§7.1.1–7.1.16 relate this to coefficients in orbit $A_6$, available from the inducing Whittaker coefficient. Specifically Lemmas 7.1.12 and 7.1.14 carry the six root vectors to the simple roots of the inducing Levi and take the nondegenerate Whittaker integral of the $A_6$ constant term. Lemma 7.1.15 changes the grading, and Corollary 7.1.16 reverses the exchanges to give the composite coefficient. Theorem 7.1.17 gives nonvanishing. At a suitable finite place the local model of §7.3 bounds the allowed orbits. The two constant term calculations use this bound and vanishing for nonassociate parabolics (Theorem 7.4.32). Crucially the local twisted Jacquet calculation identifies the induced $G_2$ module with the required inducing character (Theorem 7.5.6 and Remark 7.5.7). Even on this same residue the other choice $A_2+3A_1$ has nonzero proper constant terms (§8).

For $F_4$ the [local exceptional dual pairs](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/dual-pair-mathrm-autctimes-f4-padic-case/130BCA61FCAB3C8D57AE880774728B01), [real split theta calculation](https://arxiv.org/abs/2611.36739) and [Shan's compact calculation](https://arxiv.org/abs/2407.05859) do not take these GL inputs. Even the $E_8$ construction discussed in Hundley–Liu's introduction would require an exceptional $E_6$-type input. No exceptional simple ambient group has a Levi containing $\mathrm{SL}_{26}$ by rank. We instead test a relative integral which uses both actual cusp spaces directly.

## 2. A joint cuspidal period

Write $M=\mathrm{GL}_{26}\times\mathrm{GL}_{52}$, $i=(V,A):G\to M$ over $F$, and $\Pi=\Pi_V\boxtimes\Pi_A$. The first factor alone also works. Choose one sufficiently large good finite place $u$ where the representations and weight bases are integral and both local cuspidal components are unramified tempered. In $G(F_u)$ take a pro-unipotent Iwahori radical $J$ with affine generic character $\xi$, trivial on the next subgroup and nontrivial on each of the five simple affine lines. For a cusp tensor $\Phi$ on $M$ set

$$
 R_\xi\Phi(g)=\int_J\overline{\xi(j)}\Phi(i(g)i(j))\,dj,\qquad
 P_\sigma(\Phi,\varphi)=\int_{[G]}R_\xi\Phi(g)\overline{\varphi(g)}\,dg ,
\tag{5}
$$

with $J$ of mass one and $\varphi$ a cusp vector of $\sigma$. We allow finite linear combinations and smooth compactly supported averaging of archimedean translates. Equivalently put the character projection into the finite vector of $\Pi$ and then simply restrict. This is the period along the diagonal copy defined by the Albert representation and the bracket representation.

**Theorem 1.** There is a fixed finite vector $e_f$ in $\Pi_f$, of type $\xi$ at $u$, spherical off a finite set $S$, such that for a single smooth archimedean vector $b$ the restriction $U=R_\xi(e_f\otimes b)$ is cuspidal and

$$
 \|hU\|^2=\sum_{\sigma}|\widehat h(c_\sigma)|^2
       \sum_{\varphi\in\mathcal B_\sigma}|P_\sigma(e_f\otimes b,\varphi)|^2>0
\tag{6}
$$

for **every nonzero** finite spherical Hecke test $h$ outside $S$. Here $\mathcal B_\sigma$ is an orthonormal basis including multiplicities at the fixed finite level, $c_\sigma$ the actual unramified system, and all actions are by integrated right translation. In particular the joint periods are nonzero for infinitely many cuspidal systems and these separate the spherical algebra at every finite set of good places.

**Local nonvanishing at $u$.** We first prove that $G$ acts with trivial stabilizer on an open set of complete flags of $V$. Work over an algebraic closure of characteristic zero. Every nonidentity element has eigenspaces of dimension at most 23. For a semisimple element use the weights $\pm e_i$, the sixteen signed halves and two zero slots. An eigenvalue other than one of multiplicity at least 24 forces all nonzero weights to agree. Comparing halves differing in one sign then forces all $e_i$ to take value one, impossible. Multiplicity at least 24 for one allows at most one missing opposite pair. If all $e_i$ are trivial then all halves have the same value, necessarily one. Otherwise all halves are trivial, again forcing all $e_i$ trivial. Use faithfulness. For a nontrivial unipotent use the logarithm. The projective orbit closure of any nonzero Lie algebra line contains the highest root line by the Borel fixed point theorem and irreducibility of the adjoint representation. Its operator has rank at least six. For $e_1+e_2$ use the strings starting at $-e_1,-e_2$ and the four halves with both first signs negative. Rank cannot increase on specialization. For mixed elements use the semisimple bound on generalized eigenspaces.

For an operator with Jordan column lengths $c_j$ taken separately at each eigenvalue, the variety of fixed flags has dimension at most $\sum_j\binom{c_j}{2}$. Indeed stratify its first invariant line by eigenvalue and the shortest Jordan block length $j$ occurring in its eigenvector. Such lines have dimension at most $c_j-1$ for that eigenvalue. Changing Jordan basis puts the vector at the bottom of one such block (add bottom vectors from longer blocks). Quotienting decreases that column by one and induction proves the bound. Thus the codimension is at least $23\cdot3=69$ by convexity, exceeding $\dim G=52$. The incidence variety over nonidentity elements cannot dominate the flags. The good open has an $F_u$-point by the big cell.

By the principal-series irreducibility criterion [Zelevinsky, Induced representations II, Theorem 4.2](https://www.numdam.org/item/ASENS_1980_4_13_2_165_0.pdf#page=22) the unramified tempered GL component is the full normalized induction from its unitary characters. In its compact flag model take a small clopen neighborhood of a flag with trivial stabilizer. The orbit map on $J$ is a homeomorphism onto its compact image. Shrink the neighborhood so its return set from that flag is contained in $\ker\xi$. The compact model is scalar on flags because the inducing characters are unramified. The $\xi$-average of the indicator evaluated at the flag is the positive measure of this open return set. Tensor with the spherical vector of the second factor. This proves the required local nonvanishing.

**Global nonvanishing and cuspidality.** Take this finite component at $u$ in a nonzero pure automorphic tensor, $K_\infty$-finite at infinity. It is nonzero somewhere with $u$-coordinate one. Indeed move any nonzero value by $M(F)$ on the left to put its $u$-coordinate inside the right stabilizer by weak approximation, then remove that coordinate. Translate elsewhere to make the value at the identity nonzero. One may keep a $K_\infty$-finite vector by compact-type approximation in the smooth topology, or take a nonzero compact Fourier component of the translated function evaluated there. Fix this finite vector $e_f$ and initial archimedean vector $b_0$. Enlarge $S$ to include all exceptional primes, $u$, and the small primes omitted in §3.

The restrictions are bounded on $[G]$ since cuspidal GL forms are bounded modulo center by rapid decay, also uniformly for translates in compact sets. This applies to all right derivatives used here, hence to the averages, by [Miller–Schmid](https://arxiv.org/abs/1106.2149) or ordinary rapid decay on each finite-level component. The quotient has finite volume. At $u$ the $G(F_u)$-span of the restricted vector is a quotient of $\mathrm{c\text{-}Ind}_J^{G(F_u)}\xi$, irreducible supercuspidal by [Gross–Reeder, affine generic characters, Proposition 8.3 in this version](https://abel.math.harvard.edu/~gross/preprints/adjointgamma3.pdf#page=40). Here the center is trivial. For any proper rational parabolic with radical $N$, evaluation of its constant term at identity is an $N(F_u)$-invariant functional, hence zero by vanishing of the Jacquet module. Apply also to all translates away from $u$ and to the whole local span. All proper constant terms vanish. This proves actual cuspidality. The equality in (6) is now the discrete cuspidal spectral expansion by Parseval at fixed level. Its strict positivity for a common $b$ requires more work.

## 3. A uniform norm estimate before restriction

Take unit spherical input vectors $e_v$ for $v\notin S$. Write $K_v=G(\mathcal O_v)$ of volume one and $m_v(g)=\langle\Pi_v(i(g))e_v,e_v\rangle$. We prove, uniformly in the unitary Satake data,

$$
 \|m_v-1_{K_v}\|_1\ll q_v^{-2}.
\tag{7}
$$

In Cartan coordinates $\mu=(x_1,\ldots,x_4)$ of $G$ put $L=\sum|x_i|$. The $x_i$ are integral since $e_i$ are weights. Write $y_1,\ldots,y_{26}$ for the evaluations of the 26 weights, including both zeros. The dominant GL rearrangement satisfies

$$
 \rho_{26}(y^+)=\tfrac14\sum_{i,j}|y_i-y_j|
 \ \ge\ \tfrac{26}4\sum_i |y_i|\ \ge\ 13L.
$$

The first inequality uses $\sum y_i=0$ and the second just the eight axis weights. In the standard chamber of $F_4$, $2\rho_G=(11,5,3,1)$, so $2\rho_G(\mu)\le11L$. The Cartan volume is at most $|W|q_v^{2\rho_G(\mu)}$ by the double coset formula. The second component of $m_v$ has modulus at most one.

For the first component Macdonald's spherical formula gives the bound $C(1+L)^{325} q_v^{-\rho_{26}(y^+)}$. Here is why the constant is uniform even at singular classes. In the Weyl symmetrization of the monomial of weight $y^+$ times $\prod_{\gamma>0}(1-q_v^{-1}e^{-\gamma})/(1-e^{-\gamma})$, clear the Weyl denominator. Expansion gives at most $2^{325}$ alternating numerators with shifts $\rho_{26}-\sum_{\gamma\in I}\gamma$. Each quotient is zero or a signed Weyl character by permutation of the shifted weight. Its absolute value on the compact torus is at most its dimension, bounded as claimed by the dimension formula. The normalizing Weyl polynomial in $q_v^{-1}$ is at least one. See Macdonald, *Spherical functions on a group of p-adic type*, Chapters III–IV and [Parkinson §§1–2](https://extern.maths.usyd.edu.au/u/jamesp/2.pdf). Summing over $O((1+L)^4)$ vectors per shell $L\ge1$ proves (7).

For $T$ any finite set outside $S$, let $h$ be bi-$K_T$ compactly supported on $G_T=\prod_{v\in T}G(F_v)$. Denote by $i(h)$ integration along $i$ and put $e_T=\otimes_{v\in T}e_v$. Enlarging $S$ once gives

$$
 \tfrac12\|h\|_{L^2(G_T)}^2
 \le \|\Pi_T(i(h))e_T\|^2
 \le \tfrac32\|h\|_{L^2(G_T)}^2.
\tag{8}
$$

Indeed $\|\prod_T m_v-1_{K_T}\|_1\le\prod_T(1+Cq_v^{-2})-1\le1/2$ by summability. Expand the squared norm as the double integral with kernel $\prod m_v(g'^{-1}g)$. The unit gives exactly $\|h\|_2^2$ and Young's inequality bounds the error. This estimate works simultaneously over arbitrarily many primes.

## 4. Passing nonvanishing to the actual quotient

Here the arithmetic of the embedding matters. A nonzero vector in (8) could a priori restrict to zero. Fix $T,h\ne0$ and write $v_T=\Pi_T(i(h))e_T$. With all other finite components fixed and infinity initially $b_0$, denote evaluation of the resulting automorphic form on $M$ by $F_{v_T}$. Suppose $F_{v_T}(1_f,x)=0$ for all $x$ in the identity component of $M_\infty$.

Put $M'=\mathrm{SL}_{26}\times\mathrm{SL}_{52}$. Strong approximation here is elementary. In each special linear group, elementary matrices generate the local group by row reduction. Entries can be approximated simultaneously at $T$ by elements integral elsewhere by the fractional-ideal Chinese remainder theorem. At finitely many other primes impose congruence to zero deep enough to lie in the fixed right stabilizer there. Using elementary factors separately in each local component, with zeros in the others, approximates any element of $M'_T$ by rational elements fixing the away-from-$T$ finite vector. Their archimedean components are in the identity component. Left rational invariance and local constancy now give $F_{v_T}(g_T,1^T_f,1_\infty)=0$ for all $g_T\in M'_T$.

Thus evaluation at one annihilates the linear span of $M'_T v_T$. Yet this span contains $e_T$. In fact $v_T$ lies in the span of $M'_T e_T$ since $i(G_T)\subset M'_T$ and these smooth compact integrals are finite sums. By (8) some translate of $v_T$ pairs nontrivially with $e_T$. Average that translate over the product of the integral special linear groups. Their fixed space is one-dimensional in the unitary unramified principal series by Iwasawa decomposition, since the integral diagonal in the Borel absorbs any unit determinant. This recovers a nonzero multiple of $e_T$, contradicting the initial value at one. This argument needs no assumption on local self-twists.

Finally $x\mapsto F_{v_T}(1_f,x)$ is real analytic, by $K_\infty$-finiteness and the infinitesimal character (elliptic regularity for the Casimir corrected by the compact Casimir). Hence it cannot vanish throughout any fixed small identity neighborhood. Fix a compact neighborhood $C$ there with nonempty interior. For $f\in C_C^\infty(M_\infty)$ set $b_f=\Pi_\infty(f)b_0$ and $U_f=R_\xi(e_f\otimes b_f)$. The preceding argument, integrated against an appropriate $f$, gives $(hU_f)(1)\ne0$ for **some** $f$ for each $h\ne0$. The map $f\mapsto U_f$ is continuous to $L^2$ by boundedness and finite volume. In a countable cuspidal eigenbasis retain every coordinate functional nonzero on this family. Each has closed nowhere dense kernel in the Fréchet space $C_C^\infty$. By Baire choose $f$ outside their union. Every $h$ surviving on any family member survives on this one by diagonal action. This proves (6), including for tests with arbitrary complex coefficients. Satake identifies the finite-place algebra with the coordinate ring of the product of semisimple class varieties, giving the asserted Zariski density.

This is stronger than producing a nonzero restriction or approximating the spectrum by functions with escaping mass. For example one may exclude **simultaneously** finitely many proper closed conditions at prescribed finite sets of places, by multiplying nonzero polynomials vanishing on them. The argument uses irreducibility of the product of torus quotients. It gives no right to impose even one equality of eigenvalues.

## 5. Where a descent would need a different integral

There are two precise failures of continuity. Normalize the finite input vector. On the cyclic spherical span with fixed archimedean $b$ every norm using finitely many archimedean derivatives on $\Pi$ is bounded by $C_b\|h\|_2$ by (8), since these derivatives commute with the finite action.

1. Fix any actual nonzero period in (6) and just **one** good place. If this period after restriction were bounded by such a norm, evaluation $h\mapsto\widehat h(c_{\sigma,v})$ would be bounded on the spherical $L^2$ algebra. Its Riesz vector would be a nonzero common eigenvector for the adjoints of convolution, by multiplicativity on the dense test algebra. Spherical Plancherel is nonatomic [Parkinson, Theorem 5.2 and Corollary 5.5](https://extern.maths.usyd.edu.au/u/jamesp/2.pdf#page=23). The generators separate points on the compact dual torus modulo Weyl, so no such vector exists, even if the putative evaluation were off that torus.
2. For the precise fixed tests of [§5 of the preceding note](dense-exceptional-descent.md), the loss is at least exponential in the number of primes if the target period is nonzero. In that construction $0\le p_v\le1$ on unitary spectra, $p_v(t_v)=1$, $a=\int\widehat p_v^m\,d\mu_{\rm Pl}\le1/4$ and $h_{v,m}=(p_v^{*m}-a1_K)/(1-a)$. Plancherel gives $\|h_{v,m}\|_2^2\le (a-a^2)/(1-a)^2\le1/3$. Hence the product $H_n$ over the first $n$ places has **input** norm $O_b(3^{-n/2})$ by (8), also with any fixed archimedean derivatives. Its target eigenvalue stays one. Even equipping the input with a fixed positive archimedean Sobolev norm cannot justify passing such a projection through restriction.

In fact the restriction on this spherical span is **not closable**, even at one prime. Fix a place outside $S$ and any local character $c$ with nonzero projection of $U$. Use the four generators $T_i$ there and set $p=1-B/(1+\|B\|_1)$ in the unital Hecke algebra, where $B=\sum(T_i-c(T_i)1)^*(T_i-c(T_i)1)$. Its transform on the unitary spectrum is in $[0,1]$ and equals one precisely at $c$. Then $p^{*m}$ tends to zero in regular $L^2$ by nonatomic Plancherel, hence gives inputs tending to zero by (8), with every fixed archimedean derivative. But $p^{*m}U$ converges in the cusp space to that nonzero projection by (6) and dominated convergence. Moreover the closure of the graph contains the entire vertical copy of the closed local cyclic output space. Indeed all such projected vectors span it by the discrete expansion. Thus even a closed extension with the original GL norm is impossible.

**Using the arithmetic correlations.** In the spherical algebra put $X_{B,v}$ equal under Satake to $\chi_B$ for $B=V,A$, center it by subtracting its Plancherel mean times the unit, and denote the result by $Y_{B,v}$. Put $\lambda_{B,v}=\mathrm{tr}\,s(\Pi_{B,v})=\chi_B(t_v)$, meaning the trace of the normalized parameter. Form

$$
 D_X=\sum_{q_v\le X,\ v\notin S}\frac{\log q_v}{q_v}
     \sum_{B=V,A}\overline{\lambda_{B,v}}Y_{B,v}.
$$

Then $D_X$ converges in regular $L^2$, and on the GL input with all fixed archimedean derivatives, whereas

$$
 \widehat D_X(t)=(2+o(1))\log X.
\tag{9}
$$

Indeed the centered summands for different $v$ are orthogonal, local norms and traces are bounded by dimensions, and $\sum(\log q_v/q_v)^2<\infty$. The error in centering at the target is bounded in the sum since the Plancherel means are $O(q_v^{-1})$. The Macdonald density relative to Weyl integration for compact Haar is $1+O(q_v^{-1})$ uniformly by its finite product formula, and both characters have Haar mean zero. For the two square means use [SatoTate, Sums and Distribution](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/SatoTate/Statement.lean#L45-L106) with [the pinned weighting](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L25347-L25349). The two cuspidal coordinates are irreducible on the common compact image, so each mean is one by Schur orthogonality. This proves (9). In particular a target period would send a Cauchy sequence of genuine companion vectors to an unbounded scalar sequence. In fact $D_X/\log X$ tends to zero on the input while its target multiplier tends to two. This supplies an explicit obstruction for the arithmetic data themselves, independent of fake Satake sequences.

**The missing selection.** A sufficient integral identity would be, for a nonzero cusp output $U'$ of a modified kernel, at every good $v$ and for the four fundamental $B$,

$$
 \int_{[G]} (X_{B,v}U')(g)\overline{U'(g)}\,dg
    =\chi_B(t_v)\|U'\|^2,\qquad
 \|X_{B,v}U'\|^2=|\chi_B(t_v)|^2\|U'\|^2.
$$

Expanding the norm of the difference then gives an eigenvector and Parseval gives an actual matching constituent. The other two characters are $\chi_{\wedge^2 V}-\chi_A$ and $\chi_{\wedge^2 A}-\chi_A$ by §1. For (5) the local analogue of Hundley–Liu's Jacquet-module assertion is **false** by (8), and (6) disproves the identities for the common vector constructed here. No general integral identity of this kind follows in this argument from the poles. The auxiliary type forces ramification at $u$ and could itself exclude the desired representation. No genericity or ramified packet comparison follows.

## 6. The occurrence argument inside gln and a failed substitution

There is a genuinely different mechanism in the pin. Here we audit the **pure rational branch** under its own `Borrowed` inputs. This is not a claim that arbitrary number-field inputs literally pass through this file. All links in this section are relative to the pinned [Automorphy directory](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy). The conclusion of [ConverseTheorem](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/ConverseTheorem.lean) is an actual GL cusp form. The split [InSpectrum](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L37463-L37467) statement is not used as an occurrence principle in that proof.

**Where the estimates enter.**

1. [Main, IsRational.isCuspidal](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Main.lean#L17-L35) passes to auxiliary abelian CM fields preserving irreducibility and uses the descent reduction. [Completion/Bound](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Completion/Bound.lean#L57) produces the specific [TwistBound](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Twists/Hypothesis.lean#L28-L45). For $r>n$ these tests are conjugate self-dual unitary cuspidals of rank $2r+1$ with specified regular infinity, fixed local data over $M$ including a supercuspidal component, and conductor bounded by $c$ over $p$. The common factor $\Gamma$ is nonzero at 2. The completed incomplete tensor products are entire with bounds $C p^{\nu c A}\exp((\Im s)^2/2)$ on $|\Re s|\le A$, $\nu=4n[E:\mathbf Q]$. Merely knowing a separate functional equation for each companion would miss this uniformity.
2. [Twists/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Twists/Main.lean#L10-L42) goes through small Poincaré and rough series to obtain one $\theta>0$ with $n\theta<1$ and `SmallSeries` in **all** ranks $j$. The low ranks with $j\theta<1$ use eventual emptiness of the slope region. [Defs](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Defs.lean#L83-L110) allows the Whittaker seed to vary with the scale. The savings are $\exp(-B\deg h)$ in long determinant slabs with a slope cutoff. In [Adeles](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Adeles.lean#L111-L131) the series is
   $$
   \sum_{\gamma\in U_j(E)\backslash{\rm GL}_j(E)}
   W(\gamma h)\psi(\mathrm{row}_j(\gamma h)\cdot u),
   $$
   with $W$ obtained by the weighted integral-matrix lowering operations. The expression uses inverse representatives if written with right cosets.
3. [Kirillov/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Kirillov/Main.lean#L78) converts these bounds to small Whittaker pairings. [Poles/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Poles/Main.lean#L72) uses auxiliary cuspidals separating local power sums, higher-rank small sums and small double sums. **Assuming no GL cusp form with the given system**, it obtains `SmallSums` simultaneously in ranks $1$ through any fixed $P$ after omitting divisors of $N p(N)$ with a polynomial-size prime $p(N)$. This implication uses [Poles/Cuspidality](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Poles/Cuspidality.lean#L154), where persistence of a pole forces a unitary shift, equality of ranks by the irreducible trace bounds and recovery of the GL system by comparison with the twist of the test cusp form.
4. [Spectral/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Spectral/Main.lean#L148-L230) inducts on rank through the two GL blocks of proper parabolics and weighted bounds to deduce small lowering operators. [MeanSquare/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/MeanSquare/Main.lean#L26-L103) contradicts this for a finite range $1,\ldots,6P_0+1$ with $P_0\ge\max(1,\theta^{-1})$. [Integrals, le_energy](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/MeanSquare/Integrals.lean#L111-L131) bounds energy in a slab below by seed energy times $\sum_v|\sum_i a_{v,i}|^2$ over interior primes. The single-prime fibers are disjoint by determinant valuations. The upper estimate uses the series in the slope region and [Pointwise](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/MeanSquare/Pointwise.lean#L124) on unstable lattices, including a low-part alternative and energy tail bounds. This contradiction, with the auxiliary forms and both irreducibility conditions in [Defs](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Defs.lean#L57-L83), is the source of occurrence. It does not involve compactness of a sequence of approximate cusp forms.

**Proposition 2 (the pole excluded in step 3 is present).** For $B=V$ or $A$, fill in arbitrarily the finitely many missing slots of the unitary GL array $a=B(t)$ with unitary numbers. For every function $p(N)$ of positive integer values the conclusion `SmallSums (fun N => off (N * p N) a) (dim B)` is false in the classical interpretation, regardless of whether the exceptional system occurs. The assertion holds over any field where this GL partner is given. The ranks in step 4 necessarily include the offending rank when the argument is run with the corresponding $n$ and $n\theta<1$.

**Proof.** Use the contragredient of $\Pi_B$ as the single fixed test $\beta$. For $c=1$ in `SmallSums` it satisfies `HasComplexity N m` for each fixed $m$ and all sufficiently large divisible $N$. Indeed take a nonzero smooth $K_\infty$-finite cusp eigenform, scale its sup norm to at most one, and choose a point giving the lower bound $1/N$. Its finite level divides sufficiently divisible $N$. Its right derivatives of each fixed order are bounded by rapid decay. For the recursive [HasOscillation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Adeles.lean#L57-L70), finite near-translates act trivially. For archimedean increments $u_1,\ldots,u_j$ integrate the mixed derivative of the function evaluated at $g\prod_i\exp(t_i\log u_i)$ over the unit cube. Conjugations by the remaining factors range over a compact set, so the iterated difference is bounded by $C_m\prod_i\|u_i-1\|$ for $1\le j\le m$. Absorb $C_m$ in $N^j$. This checks the complexity quantifier even when the proposed savings choose $m$ first.

Take a nonnegative nonzero smooth compactly supported $\alpha$ on $\mathbf R$ and saving exponent one. Fix one sufficiently divisible large $N$, removing all bad places. Write $b(\mathfrak a)$ for the coefficients of the partial Rankin–Selberg product of $\Pi_B$ with its dual outside $N p(N)$. They are exactly the coefficients in [smoothSum](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Defs.lean#L45-L54) by expansion of the unramified factors. The asserted estimate would give

$$
 F_N(x)=\sum_{\mathfrak a} b(\mathfrak a)\alpha(x-\log {\rm N}\mathfrak a)
       =O(e^{-x})\quad(x\ge c_0\log N).
$$

It vanishes far to the left. Its bilateral Laplace transform would therefore be holomorphic for $\Re s>-1$. But for $\Re s>1$ absolute convergence gives

$$
 \int_{\mathbf R}F_N(x)e^{-sx}\,dx
 =\left(\int_{\mathbf R}\alpha(y)e^{-sy}\,dy\right)
 L^{N p(N)}(s,\Pi_B\times\Pi_B^\vee).
$$

The first factor is positive at one. The second has a simple pole there, also directly by decomposing $B\otimes B^\vee$ and applying §1 with Schur's lemma. Additional good Euler factors removed are finite and nonzero at one. This contradiction needs no uniform lower bound on the residue. $\square$

The failure persists if one tries to discard the known pole **inside the GL spectral estimate** while retaining the unmodified test space. The contragredient is an actual member of that space at bounded complexity at every sufficiently divisible scale. Removing its contribution changes the operator estimate and the use of the full automorphic spectrum in step 4. Even the determinant separation has no literal analogue under $i$, since both determinants are identically one. The last-row orbit of $\mathrm{GL}_j$ is all nonzero rows, while on the 26 the quadratic and cubic invariants are constant along each $G$-orbit. Thus neither substituting exceptional nonoccurrence in step 3 nor restricting the determinant dissection in step 4 is valid. This does not exclude a differently projected converse theorem.

## 7. Dependency and verification record

Theorem 1 and (7)–(8) use classical analysis for actual GL cuspidals tempered at almost all places. The pinned weak and Ramanujan clauses supply them for the arithmetic question. Formula (9) additionally uses the joint mean. Proposition 2 uses weak matching for the tensor constituents and the stated unitary normalization. No assertions about dense exceptional packets, local Langlands for $F_4$, or reverse theta transfer enter. The first unresolved issue for this approach is isolating a matching quotient with a globally nonzero period. The auxiliary ramification and unbounded restriction prevent interpreting (6) as that step. The [E₇ theorem](split-e7-seven-forms.md) has its own separate stabilization and classical classification assumptions.

Reproduce the finite checks from this directory with `python3 check_dense_exceptional.py` for the tensor identities and `python3 check_e7_period.py` for all the real transfers in the companion note. These checks do not certify analytic estimates or stabilization.
