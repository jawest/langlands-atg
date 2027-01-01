# Definite SU(3) over an arbitrary CM pair

*Review draft. This proposed extension is conditional on the precise inputs below. The [independent review](FIELD-CUT-SU3-ALL-CM-REFEREE.md) corrects the adjoint calculation below. This is not a Lean verification.*

## Result and dependencies

The Gaussian restriction in [All shapes][base] can be removed for Hermitian spaces. The main changes are an archimedean sum over the real places, a field-independent proof excluding global determinant self-twists, and a local argument that works even when the norm-one torus has several independent cubic characters. The last two points have different proofs. The number of local cubic characters alone gives the wrong bound.

Let $E/F$ be CM with $F$ totally real of degree $r$, let $c$ denote conjugation, and write $\omega=\omega_{E/F}$. Use $G=U(-I_3)$, $H=SU(-I_3)$, $T=U(1)$ and $q(x)=x/x^c$. The same result applies to any definite ternary Hermitian space after scaling and transport. Indeed scale a form of determinant $d$ by $-d$. The determinant becomes $-d^4$, its signatures are all negative, and the Hermitian local classification and local-global theorem identify it with $-I_3$. Scaling does not change the group. This does not include a division algebra with involution. Write $[B]=B(F)\backslash B(\mathbb A_F)$.

Fix a coefficient prime $\ell$, a comparison with $\mathbf C$, geometric Frobenius, $e=\chi_\ell$ corresponding to $\nu=|\cdot|_E$ and $P=-\mathrm{HT}$ with $P(e)=1$. Choose one embedding above each real place and one projection at each split place, used consistently on both sides. Consider continuous sections
$$
 s:\Gamma_F\longrightarrow PGL_3(\overline{\mathbf Q}_\ell)\rtimes\mathrm{Gal}(E/F)
$$
over the indicated quotient, with inverse-transpose action, up to one projective conjugation. Require finite coefficients after extension, finite ramification, reductive monodromy on $\Gamma_E$, de Rham adjoint at $\ell$ and three distinct labelled weights modulo translation at every embedding. The comparison is the **full semisimple projective class at almost all split places**, in evaluated standard normalization.

**Conditional theorem.** Each occurring irreducible adelic $H$-representation determines one such section. Sections 3–5 give its entire fibre and the multiplicity of each tensor, at arbitrary finite ramification and every compact highest weight. An empty fibre is allowed. The count is in $L^2([H])$ without fixing an upstairs central character. Both quotients are compact and the spectrum is cuspidal. The generic Arthur rows give exactly the everywhere tempered part. Non-tempered rows record semisimple support, with the ordinary local Deligne operator specified separately.

Here are the inputs and the exact conditionality.

* For weak exhaustion use [Chen–Zou, Theorem 2.1][cz]. For generic elliptic parameters use their Theorem 2.6 with trivial character, their local conventions and [Mok, §§2.4–2.5][mok]. Retain the foundational dependencies listed by Chen–Zou on pp. 4771–72, including their discussion of the twisted weighted fundamental lemma and local intertwining relations. Their Theorem 7.7 uses theta packets. It is unnecessary to identify these with every nongeneric packet here.
* Assume **exhaustion** of the entire compact double weak class by the stated packet members, not just the multiplicity of a member already in that list. For the precise input and limits of the accessible sources see [the review, §5](FIELD-CUT-SU3-ALL-CM-REFEREE.md#5-the-nongeneric-boundary). Use the rank-three compact double-packet theorem of Rogawski, *The multiplicity formula for A-packets*, §1, Theorem 1.2, in the form reported by [Bellaïche–Chenevier, Appendix A.9–10, pp. 228–231 of the linked version][bc]. I checked the latter account, including its CM convention, signs and exclusion of half-weights. Its local description uses $\mathbf Q_l$ notation. For general nonsplit local fields take the ordinary identification of the two members as part of the rank-three input, with [Haan, Theorem 3.2 and (3-1)–(3-3), pp. 78–80][haan] for the local theta distinction. The residue characteristic qualification is explicit in footnote 1. I do not derive the compact multiplicity theorem from generic endoscopy or claim a new proof of Rogawski's chapter.
* The forward GL input is regular algebraic conjugate-self-dual cuspidal Galois realization, including labelled comparison, sign, temperedness and Frobenius-semisimplified WD with monodromy. The normalization and the all-prime irreducibility argument are in §3. **Inverse hypothesis only:** for an arbitrary individually conjugate-self-dual irreducible geometric block of degree two or three in §4, assume existence of a unitary cusp over $E$ with the required good polynomials and integral angular exponents $(z/\bar z)^a$ for the labelled $P$-entries. Equivalently require this after the cohomological correction of §3. A mere isobaric match or a match without the labelled condition is insufficient. Without this hypothesis the criterion remains exact with existence of those cusps included in the test. The forward map and all character-only rows need no such inverse.

No arithmetic tensor curve input is used.

## 1. Free determinant and orientation

Here is the odd-rank lifting argument, included to specify exactly what is available at $\ell=3$. Compare [Free lift][lift] and [its referee report][lr]. A continuous determinant-one cochain lift exists by local sections of the finite isogeny and a finite clopen partition of the compact image. The defect belongs to $H^2(F,\mu_3^-)$ with *coefficient* roots and sign action. Its image with discrete $\mathbf Q/\mathbf Z^-$ coefficients restricts to zero over $E$ by Tate vanishing ([Newton–Thorne, proof of Lemma 5.8][nt]). Corestriction kills it by two and its order divides three. Correct by a finite-image cochain to give a genuine linear section $R_0$ with finite determinant on $\Gamma_E$. Scalar inertia off the projective bad set lies in a fixed finite group and is detected in one finite quotient. The corrected lift is finitely ramified. All outside real squares are compatible since a nonsingular alternating form in odd dimension is impossible.

For clarity about the de Rham correction, work in each labelled period factor after finite local extension killing the determinant and splitting the invariant algebra of $\mathrm{End} R_0=1+\mathrm{Ad}$. It is central simple by de Rham comparison. Matrix units and Skolem–Noether give
$$
 R_0(g)g(X)=a_g X,\qquad a_g^3=g(D)/D,\quad D=\det X.
$$
The residue $d_\tau=v_t(D)\bmod3$ is independent of the units chosen for this matrix algebra, since changing bases multiplies the determinant by a constant and a cube. Transport of coefficient embeddings over a fixed label preserves the residue. Dualizing replaces $X$ by $X^{-t}$, so $d_{\bar\tau}=-d_\tau$ also at nonsplit coefficient places by conjugation transport. Choose opposite integers $k_\tau\equiv-d_\tau\bmod3$.

On sufficiently deep norm-one units at $\ell$ prescribe $\exp(\log f/3)$ for the torus monomial $f$ of exponents $k_\tau$ on the chosen half of the embeddings. Its pullback by $q$ has the full opposite list. Outside $\ell$ prescribe triviality on finite maximal compacts and at infinity. Shrink to avoid nontrivial diagonal roots of unity. The intersection with $T(F)$ is trivial by Kronecker and the remaining quotient is finite by the ideal class group (take valuations at oriented split primes modulo those of $x/x^c$). Extend by taking finitely many roots. Class field theory gives $\beta^c=\beta^{-1}$ with $\beta^3$ locally algebraic of those weights. Only the cube has been required de Rham.

For its period $y$ with $\beta^3(g)g(y)=y$ one has $v_t(y)=-k_\tau$. Then $D/y=u^3$ by the valuation and Hensel in $B_{\rm dR}^+$, whose residue field has characteristic zero. Now $X/u$ is invariant for $\beta R_0$ up to a cubic character. This character is continuous by dividing the matrix by the minimum entry power of $t$, reducing and reading a nonzero entry in $\mathbf C_\ell$ with its usual topology, including the cyclotomic factor from $t$. Kill it on an open subgroup and descend de Rhamness. The twist extends by value one on a chosen complex conjugation. Reductive projective monodromy makes the linear restriction $R$ semisimple since a connected unipotent radical would be scalar.

Two aligned lifts differ on $\Gamma_E$ by a geometric line $y$ with $yy^c=1$. By [rank-one reciprocity][pat] it gives an algebraic Hecke character. On base idèles it kills norms, hence is $1$ or $\omega$. Integral opposite infinity exponents give trivial real restriction, excluding $\omega$. Local and global Hilbert 90 now give an automorphic character of $[T]$ pulling back to it. Conversely such twists are invisible on $H$. A prescribed determinant would require an additional cube-root test.

For a decreasing list $a_1>a_2>a_3$ at an oriented embedding the compact Dynkin labels are
$$
                       (a_1-a_2-1,\ a_2-a_3-1).
$$
Reversing the embedding replaces the ordered list by its reversed negative and interchanges the labels, with the corresponding contragredient identification of the compact group. The middle **block** is unchanged. Switching a split projection also dualizes the standard data. Arbitrarily inverting classes at some primes without changing the comparison is not the equivalence used here.

## 2. Rigidity including disconnected images

Suppose two linear restrictions $R,S$ as above agree projectively at almost all split places. The other projection follows by conjugate duality. Primes upstairs from inert places have norm squared and density zero. By Chebotarev the projective characteristic polynomial comparison holds on the joint Zariski closure $J$. This is a closed condition by adjoining a cube root of the determinant ratio, comparing coefficients and projecting by a finite morphism. Semisimplicity makes $J^\circ$ reductive.

On a maximal torus of $J^\circ$ a single permutation matches the two lists up to translation, by the finite closed cover by ratio equalities. The translating character is unique by torsion-freeness and Weyl invariant, hence trivial on the coroot tori. It extends to $J^\circ$. Highest-weight theory aligns the projective maps there. On the finite extension cutting out components, repeated irreducibles would repeat labelled weights, so the connected restriction is multiplicity-free. Its projective centralizer is the block scalar torus modulo scalars, since a connected self-translation is trivial. Discrepancies form a component cocycle there.

For one summand this torus vanishes. For a two-space and line normalize the line to one. The derived connected image on the irreducible two-space contains $SL_2$. Vary on any coset to compare $\{1,x,D/x\}$ with $\{1,bx,bD/x\}$ for fixed determinant $D$ of the original two-block. The exponents $0,1,-1$ admit no translation so $b=1$. For three lines first restrict to any coset fixing the lines. Varying the connected torus forces the same permutation identically, and its translation is zero, hence the constants agree up to scalar. Thus the cocycle factors through a subgroup of $S_3$. For a transposition normalize the fixed coordinate to one and solve the reciprocal ratios. For a three-cycle rescale to product one and solve successive ratios. For $S_3$ restriction-corestriction kills the class by both two and three. This proves projective conjugacy on all components. Dropping regularity would allow the Heisenberg example of §4.

Consequently $S\simeq R\chi$ with $\chi$ geometric inside $\mathrm{Hom}(R,S)$. Then $\xi=\chi\chi^c$ is a self-twist with $\xi^3=1$. Replace $\chi$ by $\chi\xi$ to obtain conjugate product one. After this twist the symmetric conjugate pairings are congruent under the commutant: the ratio of their matrices is self-adjoint for the first form and has a polynomial square root by Jordan decomposition. This aligns the outside matrices as well, hence the full sections. One global twist suffices.

**No global determinant stabilizer.** Such a twist would be anticyclotomic cubic by determinants. In the reducible case a singleton is fixed by dimension or by distinct labelled weights. In the irreducible case normalize an intertwiner to cube one. A nontrivial twist permutes its eigenspaces transitively, so they are three lines over a cyclic cubic $M/E$. They are conjugates of one geometric character. Anticyclotomicity gives $\mathrm{Gal}(M/F)=S_3$ with every complex conjugation a transposition.

Here $M/\mathbf Q$ need not be normal. Pull the algebraic character back by norm to a normal closure $N/\mathbf Q$. Its exponents $a_\sigma$ repeat by restriction of embeddings. Apply every field automorphism to the monomial identity on a finite-index unit group and then take absolute logarithms. Dirichlet gives $a_\sigma+a_{j\sigma}$ constant for each complex conjugation $j$, the same constant by summation. Thus products of conjugations preserve the exponents. For a chosen embedding of $E$, apply this to the conjugate copy of $M/F$ above it. Conjugating one real involution by lifts of its $S_3$ produces all transpositions on that copy, so the products act transitively on the three prolongations. Their weights coincide, impossible. This proof excludes determinant twists, not cubic twists fixed by $c$.

## 3. GL normalization and the five shapes

Chen–Zou Theorem 2.1 partitions the upstairs spectrum by elliptic standard lists. In dimension three the possible partitions are three generic lists of bare dimensions $3$, $2+1$, $1+1+1$, a double on a line plus a singleton, and a triple on a line. At a generic compact place the ordered regular integral infinitesimal entries are the angular exponents. Indeed the generic unitary strict bound on real norm exponents is $<1/2$, so integral infinitesimal entries force zero norm shift and even angular powers. Distinct angular lines of even parity force plus sign on each block. Here generic refers to Arthur length one, not a Whittaker condition on the compact member.

For a binary block choose $\tau$ on $E$ restricting to $\omega$ with infinity $z/|z|$ at each oriented place. In the module-one class group the embedded base module-one group meets the product of infinite circles in the signs: a principal element equating representatives must be fixed by $c$ at every finite place. Both compact subgroups carry agreeing characters there. Extend from their closed product by compact duality, then trivially on a positive radial splitting from the base. Thus $\tau\tau^c=1$. Allow finite ramification. For a cubic put $\tau=1$. For degree $n=2,3$ use
$$
 R_i=r_{\ell,\iota}(\Pi_i\tau)\otimes
                 r_{\ell,\iota}(\tau^{-1}\nu^{(n-1)/2}).
$$
The first cusp is cohomological and CSD. The correction for $n=2$ has infinity $\bar z$, restoring $(a,-a)$ from $(a,-a-1)$. In both degrees the correcting line cancels the multiplier $e^{1-n}$ on $\Gamma_E$, giving symmetric conjugate pairing by [BLGGT, Theorem 2.1.1][blg]. Use [Caraiani I, Theorems 1.1–1.2][ca1] and [II, Theorem 1.1][ca2] for finite temperedness and WD compatibility, including above $\ell$. The correction is algebraic as a whole. No half-Tate Galois character is used.

For completeness the all-prime irreducibility reduction in [Spectral referee][sr] works over this $F$. A sum of lines contradicts cuspidality by rank-one reciprocity and GL isobaric uniqueness. A cubic splitting $1+2$ has a unique CSD line. Twist the cusp by its inverse. Every good polynomial now has root one. Choose an irreducible auxiliary prime by [BLGGT, Theorem 5.5.2][aux], since distinct three-entry weights are extremely regular by complements. Its corrected representation $V$ satisfies $1+\wedge^2 V=V+\det V$ in the representation ring by Chebotarev. Irreducibility forces $\det V=1$ and $V=V^\vee$. Strong multiplicity one gives a self-dual cusp of trivial central character invariant under $c$. By [cyclic descent][ac] descend it to a cusp on $GL_3/F$. Its central character is trivial or $\omega$, so the dual cannot be the quadratic twist by determinants. Its real lists are $\{a,0,-a\}$ with $a\ge1$, hence regular algebraic self-dual. Apply [Calegari–Gee, Theorem 4.1][cg] over the totally real base. Restriction remains irreducible since its endomorphism dimension is one plus the dimension of quadratic self-intertwiners, zero for the second term by determinants. Split good places identify this restriction with the twisted representation at the original prime, a contradiction.

**Decision on $R$.** If all irreducibles are individually CSD use the generic row with the indicated cuspidal matches. The inverse hypothesis then suffices by Chebotarev and finite compatibility. Otherwise the nonfixed conjugate-dual pair must be lines. Divide by the unique fixed line, a legitimate determinant twist. Require either
$$
 \{x,1,xe^{-1}\},\quad xx^c=e,\quad |2P_j(x)-1|\ge3\quad\text{at every }j,
 \qquad\text{or}\qquad \{e,1,e^{-1}\}.
$$
These are equalities of characters. Every other shape gives zero. In particular $\{e^2,1,e^{-2}\}$ fails despite regularity. At good split places the three absolute-exponent ranges are respectively zero for generic lists, one for the double and two for the triple. Projective scaling preserves the range.

## 4. Generic labels and the wild local issue

Let $R=\bigoplus_{i=1}^tR_i$. At finite nonsplit $v$ use the Frobenius-semisimplified WD modules $D_i$ with their Deligne operators. Each distinct irreducible conjugate-orthogonal simple type gives a row of $M_v$ whose column $i$ is its multiplicity in $D_i$ modulo two. For outside lift $s_0$ the bilinear plus test for a type $A$ includes
$$
 A(g)^t B A(s_0 g s_0^{-1})=B,\qquad B^t=B A(s_0^2).
$$
The square matters even for unramified lines. The orthogonal multiplicity spaces supply exactly the determinant bits. Other multiplicity groups are connected. The pure signed determinant of $-I_3$ is one. Thus allowed bits are $u_v\in(M_v\mathbf1)^\perp$ and the global block sign is $M_v^t u_v$. At good inert places the only possible plus type is the unramified $+1$ line with odd multiplicity and there is no choice. At infinity [Ichino §5.3.1][ic] gives signs $(-1)^j$ for negative positions in one-based order. Put $\mathbf n=(\dim R_i\bmod2)_i$ and let $b_j$ be the block in the middle at embedding $j$. The total is
$$
 b_\infty=r\mathbf n+\sum_j e_{b_j}.
$$
Here $e_i$ denotes a bit vector. Thus by Chen–Zou Theorem 2.6 some tensor occurs exactly when $b_\infty\in\sum_v M_v^t((M_v\mathbf1)^\perp)$. The sum is finite. For three lines this is the span of edges joining each coincident pair at a two-plus-one place, all pairs at a distinct place, and none at a scalar place. Check zero parity of the target in each connected component, not a fixed choice of endpoints from one embedding.

**Local stabilizer lemma.** At a nonsplit place even above 3 the determinant translations preserving $D=\bigoplus_iD_i$ have order one or three. Pull back characters along $q$, which is onto. A preserving character $\alpha$ satisfies $\alpha^3=1$ by determinant and $\alpha^c=\alpha^{-1}$. For a reducible $D$ any nontrivial translation must act freely on its line constituents, forcing a single cycle of three distinct lines. The group acts freely on the set of three, hence has order three. A cycle of a plus line consists of plus lines since the translating character is trivial on base units and uniformizers. There must be a plus line in odd dimension.

For irreducible $D$, take intertwiners $A_\alpha$ with $A_\alpha D(g)A_\alpha^{-1}=\alpha(g)D(g)$, unique up to scalar. Define $A^*=B^{-1}A^tB$ for the conjugate pairing. Since $D(g)^*=D(s_0gs_0^{-1})^{-1}$, applying the transpose adjoint gives $A_\alpha^* D(s_0gs_0^{-1})=\alpha(g)D(s_0gs_0^{-1})A_\alpha^*$. Thus $A_\alpha^*$ intertwines for $\alpha^c=\alpha^{-1}$ and is proportional to $A_\alpha^{-1}$, not in general to $A_\alpha$. If $AC=hCA$ for two intertwiners, adjunction gives $C^{-1}A^{-1}=h A^{-1}C^{-1}$, while inversion gives the same equation with $h^{-1}$. Hence $h^2=1$; determinants give $h^3=1$, so $h=1$. Rescale generators to cube one. They commute and diagonalize, and the joint eigenspaces are permuted by evaluation of the translating characters on the source. These evaluations fill the dual of the finite character group by separation. Hence its order divides three. This proof does not require $B$ symmetric or the available cubic characters cyclic.

By [Chen–Zou, local Theorems 2.5.1(9), 2.5.5][ll], twisting transports the same label along the type permutation. Thus only the three-line cycle can move labels. It fixes zero and acts transitively on the three nonzero even words. The subgroup fixing the label is the **representation** stabilizer, trivial in that moving orbit. For the zero word it has order three.

At split places use the unique tempered GL representation and select an actual restricted constituent. A parameter stabilizer of order nine is possible. For example at $\mathbf Q_7$, on tame inertia take $\mathrm{diag}(\zeta_9,\zeta_9^7,\zeta_9^4)$ and take arithmetic Frobenius cycling the lines in the direction implementing the seventh power. This is irreducible and admits both unramified cubic translation and translation multiplying inertia by $\zeta_3$. The latter cyclically permutes the roots. These generate nine, the upper bound from linearly independent eigenoperators in $\mathrm{End}(\mathbf C^3)$. Intertwiners on this **parameter** need not commute. Indeed for the finite Heisenberg group generated by a cycle and $\mathrm{diag}(1,\zeta_3,\zeta_3^2)$ the defining representation and its dual agree projectively element by element but are inequivalent up to twist by their inverse central characters on the commutator. This also tests the regularity proviso in §2.

**Local restriction.** In the bounded commutant of $H_v$ on an irreducible unitary $G_v$ member, conjugation factors through $T_v/T_v^3$, finite at finite places. The character decomposition has one line per actual self-twist by Schur. At nonsplit places the cyclic stabilizer gives a commutative algebra. At split generic places normalize intertwining operators to preserve one Whittaker functional. Uniqueness gives the group law and finite order gives unitarity after normalization. Thus this commutant too is commutative. Minimal projections give pairwise distinct irreducible constituents, one per character of the stabilizer after normalization. At real places restriction is irreducible since the center times $H_v$ is all of $G_v$.

Conversely two upstairs members with a common restricted constituent are determinant twists. The central-character ratio kills the scalar cube roots, so descends to $T_v^3$ and extends to $T_v$ by character extension. After aligning the centers a nonzero restricted intertwiner has a nonzero finite Fourier projection giving a determinant intertwiner upstairs. Thus for a fixed restricted constituent the allowable upstairs labels form one orbit. At good split places an $SL_3(\mathcal O_v)$-fixed vector transforms in determinant-unit characters under the hyperspecial group. A nontrivial such character would make a ramified twist spherical, impossible on inertia. The trivial one gives the unique spherical line. At good nonsplit places unramified Hilbert 90 on units excludes nontrivial translations. Restricted products therefore branch with finite changes from a unique spherical tail and with multiplicity one, by expanding elementary tensors.

## 5. Counting actual tensors

Fix a restricted tensor with these local requirements, spherical almost everywhere. Count the moving nonsplit orbits by $k$ and put $b=b_\infty+\sum_{\rm stationary} M_v^t u_v$. Each moving orbit contributes three zeros in the one-block case, one zero and two copies of $11$ in the binary case, or the three nonzero even vectors in the three-line case. The number of choices summing to $b$ is

| Blocks | $b=0$ | $b\ne0$ |
|---|---:|---:|
| $3$ | $3^k$ | impossible |
| $2+1$ | $(3^k+(-1)^k)/2$ | $(3^k-(-1)^k)/2$ |
| $1+1+1$ | $(3^k+3(-1)^k)/4$ | $(3^k-(-1)^k)/4$ |

Indeed Fourier transform on the even block vectors has value three at the trivial character and minus one at every other character in the last two cases. A tensor outside the specified local restrictions has multiplicity zero.

**Double.** Write $X$ for the Hecke character of $x$ and $\xi=X\nu^{-1/2}$. This is unitary by the algebraic CM infinity type and $xx^c=e$. It restricts to $\omega$ by the norm identity and odd angular powers. The normalized singleton is one. Use the split Langlands quotient. At nonsplit finite places take the non-tempered quotient Q except on a finite set $S$ where one takes the supercuspidal T in the rank-three packet. This is not the square-integrable submodule of the same principal series. On ordinary restriction Q has the evaluated three lines and T has $1+\xi\boxtimes S_{2,\mathrm D}$. The global test is
$$
                         (-1)^{|S|}=(-1)^r W(\xi).
$$
Use the global root number with all local factors. Each compact place contributes minus, as does exactly T at finite places [in the compact account][bc]. Half-weights $\pm1/2$ at even one embedding give no compact member. For regular data a fresh inert place realizes either parity. Every admitted tensor restricts irreducibly and occurs once. Distinct absolute shifts exclude translations for Q and at split places, and the unique singleton fixes any translation of T. Q and T cannot be twists. No root of the singleton character was needed to normalize this case. The split quotient need not be generic, so the Whittaker argument of §4 is deliberately avoided.

An optional ordinary realization uses an element $a\in F^\times$ generating a positive power of $\prod_{v\in S}\mathfrak p_v$, possible by class group finiteness. Use $1\oplus xe^{-1}V_a|_{\Gamma_E}$ with $V_a$ the Kummer extension of $1$ by $e$. Valuations remain nonzero exactly above $S$ after restriction. This is the usual valuation test for Kummer monodromy, including at $\ell$ by the semistable Tate curve for positive valuation and the crystalline unit subgroup. It supplies ordinary WD data up to Frobenius semisimplification. It is not part of the semisimple section or of the automorphic count.

**Triple.** Upstairs the determinant character gives this support. At a good split place its spherical quotient is already trivial on the derived group. Strong approximation for simply connected $H$ off this isotropic place forces global derived invariance of each copy, by applying density to its right translates. Thus downstairs there are only the constants, once.

**Why these are full multiplicities.** Use probability measures and the diagonal determinant section $d$. For finite-level compact-type functions $f,g$ on $[G]$ take
$$
            L(x)=\int_{[H]} f(hd(x))\,\overline{g(hd(x))}\,dh .
$$
It descends to $[T]$ by rational conjugation and has finite Fourier expansion by level and compact type. Its coefficients are inner products against determinant translates by Haar disintegration. Evaluation at one gives the restricted inner product. A determinant translate between any two words of a single aligned list gives an anticyclotomic self-twist of the arithmetic sum by split good classes and Chebotarev. Indeed a continuous character of $[T]$ pulls back to an algebraic character by integral circle powers. Section 2 forces triviality. Hence restriction is isometric on each word and orthogonal across distinct admitted words. This calculation uses the full compact torus quotient, with no finiteness assumption on its cube quotient.

The determinant-one fibre is closed and equals $[H]$ by the rational section. Continuous functions on it extend to $[G]$. Uniform approximation by finite levels and finite compact types gives dense restrictions of finite spectral sums, since the adelic quotient is compact. The argument applies on each summand, without assuming bounded restriction on the full Hilbert space. Any further copy must overlap a restricted upstairs tensor. Such overlap gives the same split projective classes. By §2 the linear data then differ by a single base-trivial twist. Remove the corresponding automorphic determinant twist, which leaves restricted functions unchanged. GL strong multiplicity one aligns generic lists, and the character tests and absolute ranges align the other rows. This proves exhaustion and the individual multiplicity assertions. A character twist changing the upstairs central character is allowed here. Counting inside one preassigned central channel would require a separate check.

## 6. A wild and a tame orbit on one section

Take $F=\mathbf Q(\sqrt5)$ and $E=F(\sqrt{-(4+\sqrt5)})$. The radicand is totally negative. Three is inert in $F$ and its residue norm of the radicand is $11\equiv2\bmod3$, so the quadratic extension is unramified inert there. The norm-one principal units have logarithm the trace-zero lattice of rank two over $\mathbf Z_3$, hence nine cubic characters including the trivial one. At $v=(29,\sqrt5-11)$ the radicand is $14\bmod29$, a nonsquare, and the residue norm-one group has order 30. Choose one nontrivial cubic character at each of these two places. The first is wild and the second can be tame.

Prescribe three global torus characters with finite restrictions $1,\alpha,\alpha^2$ at both places using the respective choices of $\alpha$. At the two real circles use the powers $(2,1,0)$ in the same global order. Take trivial compact restrictions elsewhere except at one auxiliary split prime of residue characteristic prime to $|\mu(E)|$ where reduction embeds $\mu(E)$. Cancel the product on torsion separately for each character by extending its inverse on this subgroup of residue units. These prescriptions extend to $[T]$ by the finite quotient argument of §1, since the intersection with rational points is exactly the integral norm-one units. Thus all remaining nonsplit places are scalar, including ramified ones. Pullback by $q$ gives three individually orthogonal lines.

Take the nonzero even orbit at each marked finite place. The compact target is zero because the two $101$ contributions cancel. Exactly three pairs of identical nonzero words solve the global equation. Each local moving label has trivial actual stabilizer. Consequently with any consistent split choices and spherical tail the fixed restricted tensor occurs **three times**. Changing the second real order to $(2,0,1)$ and redoing the torsion extension makes the target nonzero and gives **two**. With only one moving orbit and the other fixed at zero, the original zero target gives no copy. These examples test the difference between a parameter translation, an actual restriction and a global multiplicity.

~~~python
from itertools import product
from collections import Counter
assert (11**2-5)%29 == 0 and pow(14,14,29)==28
assert (4**2-5)%3==2 and (29+1)%3==0
for k in range(7):
    for choices, group in [([0,3,3],[0,3]), ([3,5,6],[0,3,5,6])]:
        C=Counter()
        for w in product(choices,repeat=k):
            x=0
            for y in w: x ^= y
            C[x]+=1
        for b in group:
            assert len(group)*C[b]==3**k+(-1)**k*((len(group)-1) if b==0 else -1)
~~~

The generalization concerns discrete multiplicities and full projective support for this definite Hermitian group. It supplies neither the arbitrary inverse GL theorem nor a canonical global extension realizing every ordinary local choice.

[base]: https://github.com/jawest/langlands-atg/blob/cd7a52f863ed3dc83b3bcc01a0208af843a199a9/research/reductive-reciprocity/FIELD-CUT-SU3-ALL-SHAPES.md
[cz]: https://ems.press/content/serial-article-files/51452?nt=1#page=9
[mok]: https://arxiv.org/pdf/1206.0882#page=28
[bc]: https://arxiv.org/pdf/math/0602340#page=229
[haan]: https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=12
[lift]: https://github.com/jawest/langlands-atg/blob/cd7a52f863ed3dc83b3bcc01a0208af843a199a9/research/reductive-reciprocity/FIELD-CUT-UNITARY-FREE-LIFT.md
[lr]: https://github.com/jawest/langlands-atg/blob/cd7a52f863ed3dc83b3bcc01a0208af843a199a9/research/reductive-reciprocity/FIELD-CUT-FREE-LIFT-REFEREE.md
[nt]: https://arxiv.org/pdf/1912.11265#page=42
[pat]: https://arxiv.org/pdf/1207.6724#page=34
[blg]: https://arxiv.org/pdf/1010.2561#page=33
[ca1]: https://arxiv.org/pdf/1010.2188#page=1
[ca2]: https://arxiv.org/pdf/1202.4683#page=1
[sr]: https://github.com/jawest/langlands-atg/blob/cd7a52f863ed3dc83b3bcc01a0208af843a199a9/research/reductive-reciprocity/FIELD-CUT-SU3-SPECTRAL-REFEREE.md
[aux]: https://arxiv.org/pdf/1010.2561#page=81
[ac]: https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218
[cg]: https://arxiv.org/pdf/1104.4827#page=7
[ic]: https://arxiv.org/pdf/2002.09148#page=13
[ll]: https://arxiv.org/pdf/2008.01771#page=6
