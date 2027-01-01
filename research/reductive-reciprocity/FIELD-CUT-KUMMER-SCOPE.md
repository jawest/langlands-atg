# Which Kummer monodromies occur in a definite orthogonal packet?

**Research draft for independent review.** The derivative calculations, particularly the repeated rows in §4, and the mixed Tate realization in §5 are proposed deductions. The linear tests at the end check the combinatorics only.

## Results

Work over $F=\mathbf Q(\sqrt3)$ with $E=F(i)=\mathbf Q(\zeta_{12})$. Use the compact real forms of odd special orthogonal groups split at every finite place. Write $[d]$ for the Arthur string of length $d$. The [length-two Kummer construction](https://github.com/jawest/langlands-atg/blob/2b05f268c208853945f1380bca9938987d3e5654/research/reductive-reciprocity/FIELD-CUT-ODD-KUMMER.md#L7-L47) joins two adjacent Tate layers at a chosen finite set of inert primes. Replacing its two-dimensional extension by the full symmetric power can give an impossible answer.

* For each $r\ge2$ there are infinitely many regular cuspidal global classes $T[2r]$ on $\mathrm{SO}_{4r+1}$. At an inert place their only ordinary monodromy partitions are $1^{4r}$ and $(2^2,1^{4r-4})$. Every finite set of second choices occurs. The standard geometric construction with $\mathrm{Sym}^{2r-1}$ instead gives $((2r)^2)$ wherever switched. Already $\mathrm{SO}_9$ at the dyadic prime supplies a counterexample.
* Add a separated short block $U[2]$ to obtain classes on $\mathrm{SO}_{4r+5}$. There are **eight** local members at each inert place. We compute every ordinary standard WD parameter, its packet sign and the global constraint. Now size-four Jordan blocks really occur, including at residue characteristic two. Even for $r=2$, switching the full length-four block alone gives an impossible partition.
* For this two-block family we determine exactly which occurring patterns can be realized by tensoring each arithmetic GL block with its own geometric Tate extension, with the prescribed graded pieces. All patterns symmetric in the two inert Weil characters are attainable simultaneously at every coefficient prime. This uses free mixed Tate Lie algebras to separate adjacent arrows. An asymmetric pair of local choices can occur automorphically while escaping this tensor construction.

The claims use published automorphic and local representation theory, mixed Tate theory and local comparison. No general GL reciprocity stipulation or arithmetic tensor curve manuscript is required. All monodromies below are for the **ordinary** local Langlands parameter in the standard dual representation. We give no classification of arbitrary global geometric extensions.

## 1. Global inputs

Write $\pi(a,b)$ for quadratic automorphic induction from $E$ of an everywhere finite-unramified unitary character with angular exponents $a,b$ at the complex extensions $\zeta\mapsto\zeta,\zeta^5$, where $\zeta=e^{2\pi i/12}$. Use
$$
 U=\pi(14,2),\qquad T=T_{r,h}=\pi(24(r+h+1),24r),
 \quad r\ge2,\quad h\ge0.
$$
Here are the existence and separation checks. The discriminants $144,12$ show $E/F$ unramified at finite places. The relative norm of $1+\zeta$ is $2+\sqrt3$, the generator of the totally positive units of $F$. Its phases are $\pi/12,5\pi/12$. A unit modulo powers of $1+\zeta$ has norm one and is a root of unity by Kronecker. Thus $a+5b\equiv0\bmod24$ kills the units, including $\mu_{12}$. The prescribed infinity character and trivial finite unit characters extend across the principal ideles and the finite class group by taking roots. Restriction to $F$ is trivial by even parity and class number one (Minkowski bound $\sqrt{12}/2<2$). Conjugation inverts the character and does not fix it. Cyclic automorphic induction gives a self-dual cusp with determinant $\omega_{E/F}$, hence orthogonal by the exterior square test. See [Arthur–Clozel, Ch. 3 §6](https://www.math.toronto.edu/arthur/pdf/30.pdf#page=14) or classical dihedral theta series. These even exponents also give algebraic characters directly. Denote their induced geometric avatars by $B_U,B_T$. Both are orthogonal with multiplier one, and their WD parameters are the unitary GL parameters at every finite place by class field theory and induction.

At an inert place both GL blocks have parameter $1\oplus\xi$ with $\xi$ the unramified quadratic character. Indeed a uniformizer from $F_v$ has value one upstairs. At a split place $v=ww^c$ neither block has a self-dual root. Choose $w^d=(x)$ and write $\sigma(\zeta)=\zeta^5$. The $d$th power of the local value is, up to inversion,
$$
 (x/cx)^{a/2}\sigma(x/cx)^{b/2}.
$$
Its $w$-valuation is $da/2$ plus $0$ or $\pm db/2$, nonzero since $a>b>0$. The dyadic place is inert because adjoining a primitive cube root over residue field $\mathbf F_2$ gives the unramified quadratic extension. The same holds above 3 by adjoining $i$ over $\mathbf F_3$.

In both global examples take the positive sum of squares. At odd places reduction and lifting give maximal Witt index, and after determinant normalization the two identical real Hasse ratios cancel, forcing the unique dyadic place split. Doubled positive coordinates of the long block at exponent $m$ are
$$
             m+2r-1,\ m+2r-3,\ \ldots,\ m-2r+1.
$$
These exceed all short coordinates, which are $15,13$ or $3,1$. All are distinct positive odd integers. The real compact member has highest weight $x-\rho_B$ for half this list $x$ and $\rho_{B,j}=n+1/2-j$ in rank $n$. All blocks have the required sign and no proper rational parabolic exists.

We use [Taïbi, Theorem 4.0.1 (9), Remark 4.0.2, pp. 27–30](https://arxiv.org/pdf/1510.08395#page=27), with all real places distinguished, and [the compact formula](https://github.com/jawest/langlands-atg/blob/2b05f268c208853945f1380bca9938987d3e5654/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L100-L139). Each block occupies the same positions at both real places, so the compact products are positive. In the two-block case the cross root number is squared, hence one by self-duality. Thus the product of finite labels on each global block must be positive. Every tensor passing this test occurs once. The local calculations below justify the use of individual members. Varying $h$ changes the highest weight.

## 2. Local tools and conventions

Put $\nu=|\cdot|$ with $\nu(\mathrm{Frob}_{\rm geom})=q^{-1}$. Write $S_j=\mathrm{Sym}^{j-1}\mathbf C^2$. All local Arthur parameters considered have bounded Weil part and trivial Deligne factor. Interchanging Deligne and Arthur factors produces a tempered parameter. We use the following published results, with page numbers of the linked open texts.

1. [Liu–Lo–Shahidi, IMRN 2026](https://doi.org/10.1093/imrn/rnag256), [Theorems 5.3 and 5.9, (5.2), pp. 13–15](https://arxiv.org/pdf/2405.17407#page=13), give the irreducible Aubert duals of the switched tempered members, one per component character trivial on the dual center for our split group. Their label correction is important in general. Here it is trivial. In [Lemma 5.7 and §6.2, (6.3)](https://arxiv.org/pdf/2405.17407#page=17) all good rows at an inert place are characters of even length. Evaluation has no zero exponent, so its minimal Levi is a torus, and likewise for every endoscopic sublist. In (6.3) the number of positive lines equals the rank, so the two rank signs cancel. Equivalently the beta products for the whole parameter and the two pieces agree by additivity. The split Kottwitz sign and the relative rank sign are one. This verifies the correction on each component generator.
2. A distinct symplectic type has one determinant coordinate on its orthogonal multiplicity space. The central vector records multiplicities modulo two. At split places all types occur in non-self-dual pairs with connected centralizer, so the packet is a singleton even for coincident pairs. The spherical member has trivial label by [Taïbi, Lemma 4.1.1, pp. 35–36](https://arxiv.org/pdf/1406.4247#page=35). Its ordinary parameter is the evaluated one, with zero nilpotent. At inert places there is one sign for each pair $(\rho,d)$ with $\rho=1,\xi$ and $d$ a listed length. Their product is one.
3. For computations write $J_{\rho,x}$ for semisimplified normalized Jacquet extraction of the GL₁ character $\rho\nu^x$, and $\widehat\pi$ for the unsigned irreducible Aubert dual. Use [Xu, Theorem 3.3, p. 9 and Lemma 7.3, pp. 23–24](https://arxiv.org/pdf/1504.08364#page=23), [Atobe, *Jacquet modules and local Langlands correspondence*, Theorem 4.2(2)–(3), pp. 12–13](https://arxiv.org/pdf/1812.06607#page=12), and [Atobe–Mínguez, (2.2), Propositions 3.3 and 3.9](https://arxiv.org/pdf/2008.05689#page=14) ([publication](https://www.cambridge.org/core/journals/compositio-mathematica/article/explicit-zelevinskyaubert-duality/87C60BAF8F4D654412C15E3ADE2BE661)). For a single top row $d=2x+1>2$ with no row $d-2$ of that character, $J_{\rho,x}$ lowers it by two preserving the sign. With a row $d-2$ present the lowering works when the signs agree. A single length two can be removed for sign $+$. An unbroken even chain with alternating signs beginning at $-$ for length two satisfies the supercuspidal criterion if this holds for every character. Aubert fixes supercuspidals.
4. The highest derivative of order $k$ is $J^k/k!$ when $J^{k+1}=0$. On the dual side one reconstructs by embedding into normalized induction of $k$ copies of $\rho\nu^{-x}$ against the dual of that derivative. This uses $x>0$, so the inducing character is not self-dual. See also [Atobe, *Construction of local A-packets*, pp. 8–9, Theorem 2.2](https://arxiv.org/pdf/2012.07232#page=8). In the subrepresentation convention, negative exponents in increasing order against a tempered representation give Langlands data. An inducing segment contributes its GL WD and its dual to the ordinary parameter.

These results apply to split odd SO over characteristic-zero nonarchimedean fields without an odd-residue restriction. We use no assertion that a general Arthur label determines a member outside this anti-tempered setting.

## 3. One long string

The switched tempered parameter is $S_{2r,D}\oplus\xi S_{2r,D}$. There are two labels $++$ and $--$. The former gives the spherical Arthur member. For the latter, lower both rows at $x=r-1/2$, then both at $r-3/2$, continuing through $3/2$. These are highest derivatives of order one because each removed top exponent is then absent on its character line. The remaining $S_{2,D}\oplus\xi S_{2,D}$ with both signs negative is supercuspidal. Inverting the steps gives negative singleton exponents already ordered for Langlands classification. Thus the nonspherical member has ordinary parameter
$$
 \bigoplus_{\rho=1,\xi}\rho\left(S_{2,D}\ \oplus\
                 \bigoplus_{j=2}^{r}(\nu^{j-1/2}\oplus\nu^{1/2-j})\right). \tag{1}
$$
Only the central two lines join on each character. The global generator maps to central minus, so every finite subset of inert places is allowed.

Write $t=\epsilon_\ell^{-1}$ and compare standard WD after twisting by $\nu^{-1/2}$. The required semisimplification is $B_T\otimes\bigoplus_{i=1-r}^{r}t^i$. Let $K(a)$ denote the Kummer extension of $t$ by $1$. For a prescribed finite set take $a$ with divisor supported exactly there, using the class number or a principal multiple. The correct realization is
$$
 B_T\otimes\left(K(a)\oplus\bigoplus_{j=2}^{r}(t^{1-j}\oplus t^j)\right).
$$
Pair complementary exponents into $t$, and use the alternating determinant on $K(a)$. In contrast
$$
 B_T\otimes t^{1-r}\mathrm{Sym}^{2r-1}K(a)
$$
has the very same graded pieces and alternating multiplier $t$, but nonzero Kummer monodromy becomes a single size-$2r$ Jordan block per character. Indeed the lowering coefficients in the symmetric power are $1,\ldots,2r-1$ in characteristic zero. At $r=2$, $h=0$, $T=\pi(72,48)$ and $a=2$, the two ordinary possibilities at the prime above 2 are $1^8$ and $(2,2,1,1,1,1)$. The proposed symmetric cube gives $(4,4)$, absent even locally. Section 6 checks the coefficient-place assertion.

## 4. Two strings and all eight local members

Take $\Psi=U[2]\boxplus T[2r]$. At an inert place write $(a_\rho,b_\rho)$ for signs on the short and long rows, respectively. The split constraint is
$$
                    a_1b_1=a_\xi b_\xi.
$$
First lower the long rows as above until they have length four. On the dual side this adds, for each $\rho$, the isolated lines $\rho\nu^{\pm(j-1/2)}$, $3\le j\le r$. Call these the tails. Their negative exponents precede all the Langlands data below. The following table gives the **remaining** six dimensions per $\rho$, with the common factor $\rho$ suppressed. In it $S_j$ acts on the Deligne factor and $\nu^{\pm x}$ denotes the sum of both lines.

| $(a_\rho,b_\rho)$ | Ordinary parameter without tails | Partition |
|---|---|---|
| $++$ | $\nu^{\pm3/2}\oplus 2\nu^{\pm1/2}$ | $1^6$ |
| $--$ | $\nu^{\pm3/2}\oplus\nu^{\pm1/2}\oplus S_2$ | $2,1^4$ |
| $-+$ | $S_4\oplus S_2$ | $4,2$ |
| $+-$ | $S_2\oplus\nu S_2\oplus\nu^{-1}S_2$ | $2,2,2$ |

Take one row for each Weil character subject to the split constraint. For the partition of the full answer concatenate the two partitions and add $4(r-2)$ ones. The first two rows can be combined with each other, as can the last two. This gives eight choices, six uncolored partitions. The ordering of the two Weil characters matters for ordinary WD.

### 4.1 Opposite signs on each character

If a character has $-+$, leave both rows. If it has $+-$, remove its positive length two at $x=1/2$ and lower its length four at $x=3/2$ to a negative length two. Each step is highest of order one. Indeed after the first removal there is no removable length two on that character, and after the second lowering the outside exponent is absent. The remaining parameter has unbroken alternating chains starting negative. Its character is central-trivial and the corresponding member is supercuspidal.

On each processed character the Aubert reconstruction embeds into
$$
              \rho\nu^{-1/2}\times\rho\nu^{-3/2}\rtimes\pi_0 .
$$
Here and below products are normalized, and factors on the other character may be placed inside $\pi_0$. The displayed GL pair must contribute its **segment submodule** $\rho\nu^{-1}\mathrm{St}_2$. Indeed the GL quotient is the character $(\rho\nu^{-1})\circ\det$. Its normalized upper Jacquet exponents begin at $-3/2$, not $-1/2$. In induction to SO the reflected terms from that quotient have positive exponents. The remaining supercuspidal has no proper Jacquet module and the other character cannot contribute $\rho\nu^{-1/2}$. Thus the geometric lemma gives zero $J_{\rho,-1/2}$ on the induction of the GL quotient, whereas this Jacquet module of the desired subrepresentation is nonzero. Its projection to the quotient vanishes. Applying this on both characters when needed is legitimate since the GL factors on distinct characters commute and induction is exact. Equivalently take the intersection of the two segment kernels before inducing. The resulting segments have exponent $-1$ against the residual supercuspidal, hence are in Langlands order. This proves the last two rows, including the two off-center size-two blocks.

### 4.2 Equal signs on each character

At $x=3/2$ lower each length four into the existing length two of the same sign. On each character this leaves two copies of $S_2$, with a single common sign. The step has order one. The dual restoration will add only $\nu^{\pm3/2}$. We give details for the repeated rows since replacing them by independently removable strings gives an erroneous answer.

For one such character $\rho$ write $I_\rho X=\rho\nu^{1/2}\rtimes X$ and let $X$ be the tempered representation on the remaining rows. Write $P_\rho X$ for appending **one** $S_2$ with positive sign at $\rho$ to the parameter of $X$. In all uses $X$ has no $\rho$ rows and its sign product is positive. By [Atobe Theorem 4.2(3)](https://arxiv.org/pdf/1812.06607#page=13), the first $J_{\rho,1/2}$ on the doubled row of sign $e$ is
$$
                              I_\rho X+e\,P_\rho X \tag{2}
$$
in the Grothendieck group. Of the two possible single rows in that formula only the positive one survives the central condition. Applying the same Jacquet extraction again gives $(1+e)X$ by the geometric lemma and Theorem 4.2(2). Thus for $+$ the highest derivative is of order two, removing the pair, and for $-$ it is of order one.

First remove all doubled positive pairs. With no negatives left the dual has only singleton lines. With one doubled negative pair left the derivative is $I_\rho 1-P_\rho 1$ in rank one. This is the corresponding twist of the trivial representation of split $\mathrm{SO}_3$, whose Aubert dual is $P_\rho 1$, the Steinberg twist. Restoring the derivative adds the singleton negative exponent $-1/2$ and its positive dual.

For clarity consider **both** doubled pairs negative. Write $u=1$, $v=\xi$ as character indices, $P_u,P_v$ for the two rank-one Steinberg twists, $P_{uv}$ for the tempered parameter with one positive row of each character and $1$ for the rank-zero representation in induction. Apply $J_{u,1/2}$ and $J_{v,1/2}$. Formula (2) gives
$$
 K=I_u I_v1-I_uP_v-I_vP_u+P_{uv}. \tag{3}
$$
The two extractions commute on these distinct character lines, by the geometric lemma or interchange of the distinct GL characters in the two-step Jacquet module. Each is highest of order one since its second iterate vanishes and (3) is nonzero, as checked next. Consequently $K$ is irreducible by the highest derivative theorem.

Indeed $J_{u,-1/2}K=I_v1-P_v$ by the geometric lemma. The last two terms contribute zero by the rank-one Steinberg Jacquet module and temperedness, respectively. Hence $J_{u,1/2}\widehat K=P_v$ by [Atobe–Mínguez (2.2)](https://arxiv.org/pdf/2008.05689#page=7). This is highest of order one. Thus $\widehat K$ is the irreducible socle of $I_uP_v$. The same socle is $P_{uv}$ by the positive-row Jacquet formula and uniqueness of the socle for non-self-dual inducing character. This identifies the tempered base on both characters. The restored singleton exponents $-1/2$ and, outside them, $-3/2$ give exactly the second row. This proof does not assume independent packet characters on two rank-one groups.

### 4.3 Global constraint and two counterexamples

The global generator for $U$ evaluates to $a_1a_\xi$, the one for $T$ to $b_1b_\xi$. They agree by the split constraint. Each is negative precisely when the two chosen rows are **different**. Consequently any finite collection of changes from the spherical row occurs just when the number of asymmetric places is even. The ordinary parameters distinguish all eight choices by the table. This assertion uses the character normalization in §2 and the global compact signs in §1.

At $r=2$ switching a symmetric cube for $T$ and leaving $U$ split would give $(4,4,1,1,1,1)$. The table excludes it. Switching **both** fully gives $(4,4,2,2)$, the supercuspidal row on both characters. Thus the same size-four operator can be admissible or inadmissible depending on the adjacent string. At $r>2$ even the largest allowed block is still only four.

In another direction, choose $++$ on the trivial character and $--$ on $\xi$ at both the dyadic place and the prime over 3, spherical elsewhere. This is an actual multiplicity-one tensor. Its local monodromy has rank one at each of these places. It cannot be obtained by a separate Tate tensor on each GL block, as proved below.

## 5. Exact scope of separate Tate tensors

Consider only global representations of the form
$$
                  (B_U\otimes M_2)\oplus(B_T\otimes M_{2r})
$$
with $M_{2s}$ geometric successive extensions of the lines $t^{1-s},\ldots,t^s$, one each. We require ordinary standard WD after $\nu^{-1/2}$ at every finite place. We can impose the alternating multiplier $t$ as well.

**Claim.** An occurring tensor in §4 admits such a realization if and only if it uses identical rows for $1$ and $\xi$ at every inert place. In the affirmative case one choice of mixed Tate objects for the two $M$'s works for all $\ell$.

Necessity follows because both $B$'s at an inert place have WD $1\oplus\xi$ with zero nilpotent. The Tate factors have only the positive real Frobenius eigenvalues $q^i$ on their semisimplified Weil parts. Tensoring duplicates their WD data on the two character lines, including every monodromy arrow. The four rows are pairwise distinct. Thus even the ordinary parameter, before choosing an enhancement, rules out all asymmetric cases in this construction.

For sufficiency the long string needs only its four central layers $t^{-1},1,t,t^2$, with outside layers paired and split. Index an arrow by its source $i$ in $t^i\to t^{i-1}$. Use the table below for the common row at each inert place. At split places use the first line.

| Common row | Short $1\to0$ | Long outer $0\to-1$ and $2\to1$ | Long middle $1\to0$ |
|---|---:|---:|---:|
| $++$ | 0 | 0 | 0 |
| $--$ | 1 | 0 | 0 |
| $-+$ | 1 | 1 | 1 |
| $+-$ | 1 | 1 | 0 |

Here $1$ means nonzero. The last line produces three size-two segments with respective layer intervals $[-1,0],[0,1],[1,2]$. This matches the **positions** as well as the partition of §4. For the third line alone one could take $t^{-1}\mathrm{Sym}^3 K(a)$ in the central four layers. For the last alone one could use $t^{-1}K(a)\oplus tK(a)$ there, with the two pieces paired. Neither prescription by itself implements arbitrary simultaneous mixtures.

### Building the two independent long arrows

Let $S$ contain the finite support of the switches. Choose $S$-units $a,b,c$ with valuation support equal to the first, second and third active columns respectively. This is possible by a positive principal multiple of each divisor. The empty support may use $1$. Use $M_2=K(a)$. For the long middle four take the following object of $\mathrm{MT}(\mathcal O_{F,S})$.

We use [Deligne–Goncharov, *Groupes fondamentaux motiviques de Tate mixte*, Ann. Sci. ENS 38 (2005)](https://doi.org/10.1016/j.ansens.2004.11.001), [§2.1 and Propositions 2.2–2.3, pp. 15–16](https://arxiv.org/pdf/math/0302267#page=15). In the graded fiber functor the positive-degree Lie algebra is free on homogeneous lifts of the dual extension spaces. Its degree-one part is the dual of $\mathcal O_{F,S}^\times\otimes\mathbf Q$. One may choose the higher lifts, with no claim of canonicity. Use vectors $e_i$ of degree $-i$ corresponding to $\mathbf Q(-i)$ for $-1\le i\le2$. Let a degree-one generator $\lambda$ act by
$$
 e_2\mapsto\lambda(b)e_1,\qquad e_1\mapsto\lambda(c)e_0,\qquad
 e_0\mapsto\lambda(b)e_{-1},\qquad e_{-1}\mapsto0 .
$$
Send chosen higher **generators** to zero. Freeness then supplies all brackets, which need not vanish. This last step avoids pretending that independent upper-diagonal Kummer cocycles already form a representation. Pair $e_i$ with $e_{1-i}$ by $(-1)^i$ into $\mathbf Q(-1)$ and all other pairs by zero. The two equal outer coefficients make every generator infinitesimally symplectic, and the middle coefficient is free. Hence the form is motivic. Add the remaining complementary Tate pairs $t^{1-j},t^j$ for $3\le j\le r$. Tensor with the symmetric forms on the CM blocks. The resulting alternating multiplier is $t$.

By [Deligne–Goncharov, Proposition 1.7 and its proof, pp. 12–13](https://arxiv.org/pdf/math/0302267#page=12), the adjacent two-layer subquotients realize precisely the indicated Kummer classes up to the choice of basis and Tate twist, and the realizations are unramified away from $S$ and $\ell$. The following comparison proves that no further WD constraints arise from the higher brackets.

## 6. All coefficient primes

At $v\nmid\ell$ the rational Kummer class of a unit vanishes and that of a uniformizer has nonzero tame monodromy. At $v\mid\ell$ Kummer extensions of $1$ by $\mathbf Q_\ell(1)$ are semistable and the crystalline classes are exactly the rational unit classes, including for $\ell=2$. See [Brinon–Conrad, Lemma 8.3.9, p. 125](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125) and [Berger, §II.4.4](https://arxiv.org/pdf/math/0210184#page=18). Thus on an adjacent two-layer subquotient the WD arrow is nonzero precisely at nonzero valuation.

For the longer object one must also check de Rham admissibility. Filter in increasing $i$, so each added quotient $t^i$ has earlier terms $t^j$, $j<i$. After dividing by the new quotient the earlier graded pieces are $\mathbf Q_\ell(i-j)$ with $i-j>0$. Every such extension of $1$ by the earlier representation is de Rham by induction. Indeed after tensoring the earlier representation with $B_{\rm dR}^+$ the continuous first cohomology vanishes: for a single twist $k>0$ lift coboundaries successively modulo powers of the period using $H^1(G_{F_v},\mathbf C_\ell(k+m))=0$ for $m\ge0$, then use the finite filtration. The lifts converge by completeness. This proves splitting over $B_{\rm dR}$ at each step. See [Brinon–Conrad, Tate–Sen Theorem 2.2.7, p. 15](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=15) and [Berger, p. 35](https://arxiv.org/pdf/math/0210184#page=35). The monodromy theorem gives potential semistability. Exactness of potentially semistable WD makes its finite inertial image unipotent on a Tate filtration, hence trivial, so these Tate factors are semistable.

Now WD Frobenius semisimplification gives the distinct one-dimensional eigenlines $q^i$ on each Tate factor. The relation $FNF^{-1}=q^{-1}N$ allows only the adjacent arrows. Their projections on the two-layer subquotients therefore determine the entire vanishing pattern, with no hidden longer arrow from a higher bracket. Nonzero scalar choices on a chain are isomorphic by diagonal rescaling. With the alternating form one can scale paired lines inversely and solve the middle square-root equation over algebraically closed coefficients. Equivalently use uniqueness of the alternating multiplicity forms on the corresponding Weil-times-Deligne representation. Tensor compatibility with the CM blocks finishes the WD comparison even when a switched place lies above $\ell$.

## 7. Reproducible controls

The script independently compares the segment intervals of §4 with the arithmetic arrows, enumerates central constraints and tests the prohibited full switches. Integers in an interval are exponents of $t$ after the common half twist. The checks are finite controls, not proofs of the packet identities.

~~~python
from itertools import product

def chains(lo, hi, active):
    start=lo
    out=[]
    for i in range(lo+1,hi+1):
        if i not in active:
            out.append((start,i-1))
            start=i
    return out+[(start,hi)]

rows={
    "++":[(-1,-1),(0,0),(0,0),(1,1),(1,1),(2,2)],
    "--":[(-1,-1),(0,0),(0,1),(1,1),(2,2)],
    "-+":[(-1,2),(0,1)],
    "+-":[(-1,0),(0,1),(1,2)]
}
bits={"++":(0,0,0),"--":(1,0,0),"-+":(1,1,1),"+-":(1,1,0)}
def partition(intervals):
    return tuple(sorted((y-x+1 for x,y in intervals),reverse=True))

pairs=[(x,y) for x,y in product(rows,repeat=2)
       if (x+y).count("-")%2==0]
assert len(pairs)==8
assert all((x[0]!=y[0])==(x[1]!=y[1])==(x!=y) for x,y in pairs)
assert sum((x!=y)==(u!=v) for x,y in pairs for u,v in pairs)==32
for r in range(2,41):
    tail=[(i,i) for i in range(1-r,r+1) if i not in range(-1,3)]
    for x,(s,o,m) in bits.items():
        arrows=({0,2} if o else set()) | ({1} if m else set())
        got=chains(0,1,{1} if s else set())+chains(1-r,r,arrows)
        assert sorted(got)==sorted(rows[x]+tail)
    shapes={partition(rows[x]+rows[y]+2*tail) for x,y in pairs}
    assert len(shapes)==6
    assert (2*r,2*r,1,1,1,1) not in shapes
    assert ((2*r,2*r,2,2) in shapes)==(r==2)
    assert 2*(2*r-1)>2
    assert 24*r-2*r+1>15
    assert (24*(r+1)+5*24*r)%24==0
print("all controls passed")
~~~

**Scope.** These examples separate three tests. The infinitesimal parameter fixes the available layers. Ordinary packet theory selects allowed segment decompositions, and the global signs further constrain their locations. Even among actual automorphic tensors, the separate Tate tensor construction sees exactly the symmetric ones in §4. No obstruction to all conceivable geometric representations is inferred from that last restriction.

