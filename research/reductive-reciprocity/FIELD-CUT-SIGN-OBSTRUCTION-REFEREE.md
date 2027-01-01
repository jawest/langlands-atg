# A sign obstruction at every level for definite unitary groups

## Referee verdict

The mixed exclusions in [Sign Synthesis, §§1–5, revision 66a473c](https://github.com/jawest/langlands-atg/blob/66a473c12a9ed3490ca9607e5c380b75cd78468d/research/reductive-reciprocity/FIELD-CUT-SIGN-SYNTHESIS.md) survive. They require appreciably less than a local classification. **One product of two global reflections** has trivial localization at every finite place and positive compact value, but global epsilon value $-1$. This rules out even a representation ramified at an arbitrary finite set, including places above two. No assertion about which finite packet characters are attained enters the contradiction.

For the specific family I also give a separate proof of the positive assertions. It uses two globally different parameters with identical nonsplit finite data and a change of pure space at a single finite place compensated at infinity. This determines the two possible local members on the given space up to a harmless reference label. A short induction proves that the second member has ordinary rank one. The argument needs neither the general nongeneric theta comparison of Chen–Zou nor the general derivative calculations of AGIKMS. It uses additional quasi-split results including Liu–Lo–Shahidi for the positive assertions. All spectral conclusions are relative to the precise source inputs below, including their endoscopic foundations. No arithmetic reciprocity conjecture is used.

### Statement

Let $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $G=U(I_n)$, $n=2m+1$, $m\ge1$. Use stable untwisted standard base change. In the two embeddings sending $\zeta_{12}$ to itself and its fifth power, choose independently for $1\le j\le m$ the angular integer pairs
$$
 U_j=(19+24j,1+24j),\qquad V_j=(-5-24j,1+24j).
$$
Write $\chi_j$ for the corresponding everywhere finite-unramified characters constructed below. Fix the weak support
$$
        \psi=1[1]\boxplus\boxplus_{j=1}^m\chi_j[2].
$$
Thus the required standard list almost everywhere is $1$ and the pairs $\chi_j|\cdot|_E^{\pm1/2}$. Brackets mean Arthur strings. An ordinary rank is the rank of monodromy in the ordinary standard Weil–Deligne parameter over $E_w$.

* Any mixture of the two choices has empty discrete spectrum at this support, starting at rank five.
* For all $U$ the ordinary rank-one places form an arbitrary finite **odd** subset of the inert places. For all $V$ they form an arbitrary finite **even** subset. At all remaining places the rank is zero. Each such subset gives one tensor, occurring once. Here and below multiplicity refers to copies of the adelic representation. The dimension of vectors at a specified open compact is a separate question.

In particular the uniform words have the same finite nonsplit local possibilities. The difference between the two global tests is a root number. Changing a level cannot repair an inconsistent word.

## 1. Arithmetic checks

The three quadratic discriminants are $12,-4,-3$, so $|d_E|=144=d_F^2$. The finite relative different is trivial. The places over 2 and 3 both ramify in $F/\mathbf Q$ and stay inert in $E/F$. At 2 the square classes of $-1,3$ over $\mathbf Q_2$ differ since $-3\equiv5\bmod8$. At 3 use the residue field $\mathbf F_3$. Each of these primes has just one place in $E$. The different of $E/\mathbf Q$ is $(2\sqrt3)\mathcal O_E$ by transitivity.

The Minkowski bounds $18/\pi^2$ and $\sqrt{12}/2$ are below two. In $F$ the fundamental positive unit $2+\sqrt3$ generates the totally positive units (the negative Pell equation fails modulo three). In $E$ it is the norm of $1+\zeta_{12}$. The kernel on units consists of roots of unity by Kronecker, here $\mu_{12}$ by the cyclotomic degree and ramification tests. Thus the two units $\zeta_{12},1+\zeta_{12}$ suffice. Their angles give just the test
$$
                          A+5B\equiv0\pmod{24}
$$
for an angular pair $(A,B)$. For $U_j,V_j$ the sums are $24+144j$ and $96j$. On fractional ideals define the character by the inverse angular value of a generator. The unit test proves independence. Both integers are odd, so restriction to base ideles agrees at infinity with $\omega=\omega_{E/F}$ and agrees on finite units. The ratio factors through the trivial ordinary ideal class group of $F$. This proves the required global restriction, including on uniformizers. At every inert place all the $\chi_j$ equal the unique unramified line $\lambda$ with $\lambda(\varpi)=-1$. At split places no such equality is claimed.

At a real place the expanded coordinates are $0$ and $(A_j\pm1)/2$ or $(B_j\pm1)/2$. They are distinct integers. Each double occupies consecutive positions in decreasing order, and zero is in odd position. Subtracting $\rho_n(t)=(n+1)/2-t$ gives the only possible highest weight. Regularity here concerns infinitesimal character. In particular each pair gives repeated adjacent highest-weight entries.

### The different is visible

Use the trace additive character from $\mathbf Q$. For a complex angular character of integer degree $k$ the local phase is $(-i)^{|k|}$ in the negative Fourier convention. Joint inversion of both complex phases gives the same product. At a finite place the unramified multiplicative character has root number one for conductor-zero additive data. Rescaling the additive character multiplies the central value by the multiplicative character of the scale. See [Poonen, Thm. 4.18 and proof of Lemma 4.20, pp. 19–23](https://math.mit.edu/~poonen/786/notes.pdf#page=21). For the unramified case left as an exercise there, take the unit-ball indicator with conductor-zero self-dual measure. Its transform is the same indicator, giving the two Euler factors without a phase. The change of variables in Fourier transform supplies the scale character.

For the rational trace the finite product is the value on the different or its inverse. In the present example either gives $-1$. Indeed $2\sqrt3$ has opposite signs at the two real embeddings. Independently, the different exponents at the inert places above 2 and 3 are respectively 2 and 1, so the product is $(-1)^2(-1)$. Thus
$$
 \epsilon(1/2,\chi_j)=(-1)^{1+(|A|+|B|)/2}
 =\begin{cases}-1&U_j,\quad |A|+|B|=20+48j,\\
                 +1&V_j,\quad |A|+|B|=6+48j.\end{cases}
$$
One may instead divide the global base additive character by $2\sqrt3$. This makes its finite conductors zero and reverses exactly one real additive sign, contributing the same missing minus at the odd complex degree. Omitting the finite different alone reverses both parity laws, though it leaves the mixed contradiction unchanged.

## 2. The minimum obstruction

Write $\mathcal S$ for component groups before quotienting by the dual scalar unless explicitly reduced. Let $e_j$ flip the $j$th double and $e_0$ the singleton. We need only these three facts about any putative occurrence.

1. A product of local characters on these global elements equals the global epsilon character.
2. At each finite place the character factors through localization of the component group, with trivial component group at split places.
3. At each real place the value on $e_i+e_j$ for two doubles is $+1$.

For the first two facts one can use [Chen–Zou, JEMS 27, §§5.3, 7, pp. 4793–95, 4819–23](https://ems.press/content/serial-article-files/51452?nt=1#page=25), in particular Prop. 5.4, Lemma 5.6, the definition of the local theta multiset, [Assumption 7.2 and Thm. 7.7](https://ems.press/content/serial-article-files/51452?nt=1#page=55). The global Witt index is zero and each nontrivial string has cuspidal degree $1>0$. The labels used here are pullbacks from the large quasi-split group, whether or not one can identify their lower ordinary representations. Alternatively only the upward direction of [CZ Thm. 3.1 and §§3.4, 4](https://ems.press/content/serial-article-files/51452?nt=1#page=15) is needed. A discrete lower copy lifts discretely, its good transfer determines the enlarged parameter, and [Mok Thm. 2.5.2](https://arxiv.org/pdf/1206.0882#page=35) imposes the upper character equation. Uniqueness of the weak support follows by [Jacquet–Shalika II, §4.2](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31), stripping the largest shift for each unitary cusp. In this example the two half shifts and zero recover the doubles and singleton uniquely.

Take a stable auxiliary skew space of even dimension $M=2r+2$, $r>n$, and $L=M-n$ odd, $L>n$. With splitting characters $\chi_V|_{\mathbf A_F^\times}=\omega^n$, $\chi_W|_{\mathbf A_F^\times}=\omega^M$, the upper parameter is
$$
               \Psi=(\psi\chi_W^{-1}\chi_V)\boxplus\chi_V[L].
$$
The last generator occurs once in the scalar relation, so the full old group maps isomorphically to the reduced upper group at nonsplit places. The old twists are common. The upper new string contributes even exponent to a double in the epsilon formula. Thus one can even check on $e_i+e_j$ without using the full equality of Lemma 5.6. Fix $\chi_V$ to one of the unramified $U$ characters and $\chi_W$ to a sufficiently large even power of it. This separates all old intervals from the new interval at both real places for all words under consideration. Use $r+1$ hyperbolic pairs for dimension $2r+2$ in the even split Whittaker template of [CZ §3.5](https://ems.press/content/serial-article-files/51452?nt=1#page=18).

At each inert place the $m$ old doubles form one orthogonal multiplicity space. Each global flip has determinant $-1$ in that same space. The product of two flips belongs to $SO_m(\mathbf C)$, including $SO_2$ when $m=2$, and is invisible to every character of the component group. This argument is over the dual field $\mathbf C$ even at residue characteristic two. It requires no dyadic packet identification, no assumption that the representation is unramified and no parity rule on the old scalar. At a split place the centralizer factors are connected general linear groups.

The root character on $e_j$ is $\epsilon(1/2,\chi_j)$ since other doubles have even minimum length and the singleton has minimum one. Global inversion preserves these root numbers by conjugation and the functional equation. The third fact, proved below, now contradicts the product equation on a $U,V$ pair. This proves the all-level exclusion.

**Scope of the reduction.** This uses the published global full-unitary results or the indicated part of their proof, plus real comparison. It does not use [Chen–Zou, local comparison Thm. 2.8](https://arxiv.org/pdf/2104.12354#page=13), AGIKMS, Liu–Lo–Shahidi, the existence of a single prescribed finite enhancement, or the Jacquet calculation. The global theorems have the quasi-split trace formula dependencies explicitly discussed by [CZ p. 4771](https://ems.press/content/serial-article-files/51452?nt=1#page=3). This is a reduction of the input list, not an independent verification of those foundations.

## 3. Real signatures, including a useful noncompact test

Use signs in the plus convention. For a definite lower space the ordinary tempered real labels on sorted singleton positions are $(-1)^{t-1+c}$ with $c=0$ for positive and $1$ for negative. More generally take the discrete series with the coordinates assigned to the two signature sides, writing $c_t=1$ on the negative side. Its labels are $(-1)^{t-1+c_t}$ by [Ichino §§5.2–5.3.1](https://arxiv.org/pdf/2002.09148#page=12) and [Atobe Thm. A.4](https://arxiv.org/pdf/1610.07794#page=45). The lower odd group has one Whittaker class.

For any assignment putting each old interval wholly on one side, the old sign exponent for an interval of length $d$ starting at $t$ is
$$
                       d(t-1)+\sum_{k=t}^{t+d-1}c_k+\binom d2 .       \tag{1}
$$
This holds both on the quasi-split real lower packet for such a discrete series and on its upper lift. Here are details of the second assertion, which is necessary for the compact test.

Refine the lower parameter into the distinct ordinary angular singletons. Apply [CZ Thms. 6.2–3, diagram (6.2)](https://ems.press/content/serial-article-files/51452?nt=1#page=28) only to this **tempered** parameter. Its real lift has the given old singleton labels on the enlarged parameter. In dimension $M$ the real formula of [Mœglin–Renard, (1.3)–(1.4), Thm. 1.1](https://arxiv.org/pdf/1804.06121#page=4) gives the sign exponent $dj+q+\binom d2$ for $j$ preceding positions and $q$ positions on the negative side. For center $a$ the inducing determinant exponent is $a+(d-M)/2+j$ by subtracting $\rho_M$ at the first expanded entry. Use the correction to (4-2) recorded by [Ichino §5.3.2, p. 14](https://arxiv.org/pdf/2002.09148#page=14). The minus before $j$ in the uncorrected expression fails even on two consecutive singleton entries. Choose upper coordinates transporting the actual datum to the plus convention. A simultaneous side reversal changes a length-$d$ exponent by $d\bmod2$ and does not affect the computation on a double.

The two refined old signs within a double alternate. Their positions are consecutive even in the enlarged list, so the upper block formula forces a common side. The inducing exponents coincide. Compact Borel–Weil on the two-dimensional definite Levi and cohomological induction in stages merge the pair without changing the representation. Disjoint expanded intervals on the common lattice give good range. The merged sign is exactly the product of its refined signs. The same merging calculation in lower quasi-split rank proves the first assertion. Conversely a hypothetical compact member lifts from its own ordinary tempered parameter, and comparison of upper infinitesimal characters cancels the same long interval as a multiset. Undoing the old shift forces the stated compact type. The regular upper formula gives multiplicity one.

Every homogeneous double has sign minus regardless of position or side. The old singleton in our family has odd position and contributes $(-1)^{c_t}$. On $I_n$ the real product over the two embeddings is therefore positive on all generators. For a quasi-split global comparison use
$$
                    V_+=\mathbb H^m\oplus\langle1\rangle
$$
of signature $(m+1,m)$ at each real place and signed determinant one. Put $\lfloor m/2\rfloor$ whole doubles on the negative side and the singleton there just when $m$ is odd. This gives precisely $m$ negative coordinates and a product of real characters trivial over the two places. If the form is scaled by a negative number at just one real place, the same group representation has both sides interchanged there. Only the old singleton sign changes. This last comparison uses the ordinary tempered diagram before merging, so it does not require an assertion about the nongeneric theta labels on the scaled space.

## 4. Positive cases without a general nongeneric theta comparison

The following argument is specific to the collision pattern in the statement. Its purpose is to test the positive assertions by a different route, and to make precise what is being used at 2.

### Additional inputs

Use quasi-split anti-tempered packets with **one distinct irreducible per reduced character** for both the lower and enlarged local parameters. Both have bounded Weil part and trivial Deligne factor before swapping. For this assertion take [Liu–Lo–Shahidi, IMRN rnag256](https://doi.org/10.1093/imrn/rnag256), [author text Thms. 5.3, 5.9 and (5.2)](https://arxiv.org/pdf/2405.17407#page=15). Use only quasi-split groups. The positive Aubert duals of the tempered swap are distinct, and the correction permutes labels. In comparing to Mok take the same normalized twisted stable transfer and endoscopic character identities [Mok Thm. 3.2.1](https://arxiv.org/pdf/1206.0882#page=48) for the group and its endoscopic data. These give the same transforms on every component element, and Fourier inversion with the same $s_\psi$ shift in the character identity identifies the labelled distributions. This compatibility is part of the spectral input. No assumption that the uncorrected Aubert labels agree is needed. For the evaluated inclusion take [Mok Prop. 8.4.1](https://arxiv.org/pdf/1206.0882#page=240) with its hypothesis on Thm. 3.2.1. At split places the packet is a singleton and the stable type-II lift inserts the long list and takes contragredient in opposite coordinates, with splitting twists, by [Mínguez Thm. 1(2), Cor. 6.3](https://arxiv.org/pdf/0709.4384#page=3) and CZ Remark 6.4(2).

Use nonvanishing, unitarity and disjointness of the stable local lifts as in [CZ §§3.2–3.3](https://ems.press/content/serial-article-files/51452?nt=1#page=14) and [J.-S. Li Thms. 4.7–4.8](https://www.numdam.org/item/CM_1989__71_1_29_0.pdf#page=18). The local ground field has characteristic zero. The odd **residue** restriction in Li Cor. 5.5 concerns a full-rank symplectic assertion, not this low-rank unitary case. In the global argument we need only
$$
                m_{\rm disc}(\pi)\le m_{\rm disc}(\theta^{\rm abs}\pi)
$$
for discrete lower tensors, followed by the good-place transfer of [CZ (4.2)–(4.3)](https://ems.press/content/serial-article-files/51452?nt=1#page=21). We never infer discreteness on a quasi-split lower group from the reverse inequality involving all automorphic forms.

### Four labels from four actual lifts

Fix $m$, the splitting and additive data of §2, and any one inert place $v$. At **all** inert places the lower quasi-split parameter is
$$
                            m\lambda[2]+1[1].
$$
Its full component group has two coordinates, with scalar $(m\bmod2,1)$. Hence its two quasi-split characters in bits are $0$ and $h=(1,m\bmod2)$. Denote the members by $\tau^0,\tau^1$. The ordinary evaluated parameter has paired nonzero exponents and the sole singleton, so its reduced component group is trivial. Thus $\tau^0$ is the evaluated member. Use it almost everywhere. The upper parameter has three distinct types, of lengths $2,1,L$, with scalar $(m\bmod2,1,1)$. All are good, and repetitions are exactly $m,1,1$. Reduced upper characters are thus freely indexed by the two old bits. This count by itself does not assign the lower spaces.

For $V_+$ construct two actual quasi-split discrete tensors using Mok:

* For all $V$ take $\tau^0$ everywhere inert.
* For all $U$ take $\tau^1$ just at $v$ and $\tau^0$ elsewhere inert.

At split places use the corresponding GL members. At infinity take the homogeneous quasi-split choices of §3. Their two-place product is trivial. The first global epsilon vector is zero, the second has every double bit one and singleton bit $m\bmod2$. The specified tensors satisfy exactly these equations. All use the same local lower group at $v$. Their upper lifts occur by the inequality above. Although the global parameters differ, the upper parameters at **every inert place** are identical, since the old characters and splitting data coincide there. The upper representations coincide at every other inert place, and split places supply no component. At infinity the products on the old flips are identical by §3. Subtracting the two upper character equations proves
$$
             B_v(+,\tau^1)-B_v(+,\tau^0)=h,                       \tag{2}
$$
where $B_v$ records the two old upper bits. In particular this sign change was measured on genuine automorphic representations. No lower finite theta label has been identified by assumption.

Choose $a\in F^\times$ nonnorm precisely at $v$ and at one real place. Such a choice follows from the quadratic norm residue sequence, or here explicitly from class number one. Take a generator of the prime at $v$. All finite extensions are split or unramified, so only $v$ contributes a negative sign. Reciprocity forces opposite real signs, and multiplying by $-1$ can interchange them. Now replace $V_+$ by $aV_+$ for each of the two tensors. The rational group is unchanged, so these are still discrete. At each other finite place a scalar isometry exists and identifies the representations without conjugating by an outer automorphism. Keep the same splitting characters. At the changed real place the same representation has its signature sides interchanged. By §3 the old upper real product changes exactly on the singleton. The global upper epsilon is unchanged for each word. Thus
$$
             B_v(-,\tau^i)-B_v(+,\tau^i)=(0,1),\qquad i=0,1.       \tag{3}
$$
Here $-$ means the opposite pure space, with the representation transported by the literal equality of groups in this scaling. Isometries do not introduce an ambiguity. The four lifts have pairwise different labels because $h$ and $(0,1)$ are independent for every $m$. They exhaust the upper packet by the additional input. Low-rank disjointness and local Howe uniqueness give precisely $\tau^0,\tau^1$ as inverse images on the distinguished space. This includes the unique place over 2. In particular (3) would be lost by identifying the two pure presentations just because the abstract groups are isomorphic.

The finite space of $I_n$ is distinguished since its signed determinant $(-1)^m$ is a unit everywhere finite. In passing from scalar rescalings to a fixed model, any local similitude in odd dimension has norm multiplier by determinants, so after a scalar it is an isometry. Hence the choice of transports does not permute the two members.

### The reference offset cancels

Equations (2)–(3) do not by themselves compute $B_v(+,\tau^0)$ absolutely. The all-$V$ lift shows that the sum of those offsets over **all** inert places vanishes in both coordinates. The labels are trivial almost everywhere by unramified normalization. For every word the nonsplit data are unchanged. Returning to $I_n$, the compact real product is trivial by §3. The CZ theta formula therefore imposes precisely
$$
       \sum_{v\ {\rm inert}} x_v=\mathbf1_{\{\chi_j\ {\rm from}\ U_j\}}
                    \quad(1\le j\le m),\qquad
       m\sum_v x_v=\#\{j:\chi_j\ {\rm from}\ U_j\}\pmod2,           \tag{4}
$$
where $x_v=i$ for $\tau^i$. The second equation follows from the first. Local multiplicity one follows from the four distinct lifts and the upper multiplicity-free assertion, the split singleton and the real calculation. CZ Thm. 7.7 gives equality, including sufficiency. This bypasses an absolute nongeneric local theta comparison for the family. It does not prove the general local comparison in unrelated parameters.

## 5. The ordinary rank by peeling two copies

Here is a verification for this family independent of a formula for the highest derivative in an arbitrary packet. Write $\nu=|\cdot|_{E_w}$ and $\Delta=\mathrm{St}_2\otimes(\lambda\circ\det)$. The tempered swap has $m$ copies of $\lambda\boxtimes S_{2,D}$ and one singleton. Use [Chen–Zou, Representation Theory 25, Thms. 2.5.1(7)–(8), 2.5.3](https://arxiv.org/pdf/2008.01771#page=6) for tempered induction and Langlands realization, [Aubert Thm. 1.7](https://doi.org/10.1090/S0002-9947-1995-1285969-0) for induction and opposite Jacquet compatibility, and [Dat–Helm–Kurinczuk–Moss](https://doi.org/10.1515/crelle-2026-0034), [author text Prop. 7.9](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=35) for evaluated semisimple support. Aubert duality preserves cuspidal support by its alternating induction formula and the geometric lemma. In particular the ordinary possibilities have $r$ joined pairs and $m-r$ unjoined ones. Only $\lambda\nu^{\pm1/2}$ are linkable. The singleton differs on base units or uniformizers from the double type and has exponent zero. The only rank-zero member is $\tau^0$ by ordinary LLC and evaluated inclusion.

Let $l(\pi)$ be the maximum number of consecutive negative lines $\lambda\nu^{-1/2}$ in successive normalized standard Jacquet modules (semisimplified). Then $l(\pi)=m-r$. Indeed the negative Langlands embedding into the induction of $m-r$ such lines with a tempered residual gives the lower bound by Frobenius reciprocity. In the full induction each first negative line must be removed from one of those outer factors by the geometric lemma. Reflection gives positive exponent and a tempered residual has no first negative exponent. This proves the upper bound inductively.

For $m=1$ the second member must have rank one. For $m=2$ both tempered swap members embed in $\Delta\rtimes 1_{U(1)}$ by the tempered induction formula. Since $\Delta$ embeds into $\lambda\nu^{1/2}\times\lambda\nu^{-1/2}$, each has a nonzero first positive Jacquet derivative. Aubert carries it to a nonzero first negative derivative of its positive dual. There is no cancellation since on residual irreducibles the involution is a signed permutation. Thus $l\ge1$ and the second member has rank one.

For $m\ge3$ the inclusion of tempered component groups on adding two copies is an isomorphism, including on scalar quotients. Thus each tempered induction from $\Delta$ and a swap member at $m-2$ is irreducible, and these give the entire swap packet. Positive duality and induction give irreducible representations
$$
                    (\lambda\circ\det_{GL_2})\rtimes\pi'
$$
with $\pi'$ in the smaller anti-tempered packet. Indeed the equality in the Grothendieck group is up to overall sign and the induction is nonzero of finite length. The positive sign is forced. No matching of individual labels under duality is used.

The Jacquet filtration supplies **two** successive negative lines from this single $GL_2$ character. In its normalized Borel Jacquet module the entries are $(\lambda\nu^{-1/2},\lambda\nu^{1/2})$. Extract the first directly and reflect the remaining second line to conjugate inverse. Equivalently the signed shuffle sends the two original coordinates to $e_1,-e_2$, preserving positivity of $e_1-e_2$ in the Levi. The residual is $\pi'$. Hence $l(\pi)\ge2+l(\pi')\ge m-1$. This proves rank at most one, and uniqueness of rank zero finishes the induction. In particular even multiplicity never produces a rank-two switch here. For the switched ordinary parameter the single joined double and the singleton have equal reflection signs by the scalar condition. The numerical refinement of which sign they share is unnecessary for (4).

## 6. The general binary reduction and its limits

For arbitrary mixed character strings as in the [pinned statement §§1–3](https://github.com/jawest/langlands-atg/blob/66a473c12a9ed3490ca9607e5c380b75cd78468d/research/reductive-reciprocity/FIELD-CUT-SIGN-SYNTHESIS.md#3-elimination-of-all-auxiliary-primes), retain its distinctness, parity, boundedness, compact regularity and coherent datum requirements. Write $D,S$ for the double and singleton index sets of sizes $m,s$. At nonsplit places form classes of equal local character **and** length. Let $M_v$ have one indicator row per class, $z_v=M_v\mathbf1$. Equality must include ramified unit characters. Localizing the flip of one global copy gives determinant minus on that class, even if the total multiplicity is even. Localizing the product of **all** the flips gives $z_v$.

The right side $b$ is the sum in bits of (1) over the real places for each index, plus each mixed root bit at both endpoints. This follows from the minimum-length exponent, [Mok Thm. 2.5.4(b)](https://arxiv.org/pdf/1206.0882#page=36) for singleton pairs and the norm-identity parity of the characters. In particular summing the coordinates of $b$ cancels all mixed edges. At a real definite place summing (1) gives $\binom n2+nc_v$, the sign of the signed determinant. For odd $n$, scaling globally by the signed determinant makes the new signed determinant its $(n+1)$st power, hence a norm. This preserves the rational group but requires recomputing all real signatures. For even $n$ the finite discriminant cannot be changed this way. In the specific example no finite scaling was needed for $I_n$. The sign of $(-1)^m$ at infinity is already included in the sum of the compact labels.

On the distinguished finite spaces with the labelled comparison, the local contribution space is
$$
                      U_v=M_v^t(z_v^\perp).
$$
Outside the finite exceptional set $B$ delete absent coordinates and take
$$
 T=\{(x,y):mx+sy=0\},\qquad J(x,y)=x\mathbf1_D+y\mathbf1_S .
$$
The reason is the single unramified character per length at an inert place, as determined by base restriction, and the unique common uniformizer value. It is the **available** space of changes from the spherical compatible reference. Any sum is in $J(T)$ and one fresh inert prime realizes any such sum. Hence the precise unconstrained test is $b\in J(T)+\sum_{v\in B} U_v$. If all remaining double ranks must be zero, replace $T$ by $T\cap\{x=0\}$. If only finitely many are specified put those places in $B$ instead. With finite exceptions fixed one subtracts their actual contributions first. The possible good spaces for $(m,s)$ mod two equal respectively the full plane, the $x$-axis, the $y$-axis and the diagonal for $(0,0),(0,1),(1,0),(1,1)$ when both lengths occur. They are not always two independent bits. The argument counts tensors, and says nothing about principal invariants.

**Dual certificate.** Equivalently for the unconstrained problem require $a\cdot b=0$ for all $a$ satisfying
$$
       M_v a\in\langle z_v\rangle\quad(v\in B),\qquad
       \left(\sum_D a_i,\sum_S a_i\right)\in\langle(m,s)\rangle .   \tag{5}
$$
This follows by taking orthogonals, and still holds for zero scalar vector if its span means the zero subspace. A certificate satisfying the **stronger** equalities $M_va=0$ everywhere nonsplit proves nonexistence already by the minimal argument of §2, regardless of which finite pure spaces or corresponding labels are available. This includes sums of more than two global flips. It provides a test even if all that is known at some places is localization, with no scalar test. For example, for the unramified odd family take $a=e_i+e_j$. Conversely, a nonzero localization proportional to the scalar can be ruled out only after the scalar action has been established. Simply passing to the full old component group in the upper formula does not prove this. In particular the old scalar equals the added flip modulo the upper scalar, which need not be trivial individually.

For the unrestricted general rank and enhancement formulas I retain the labelled theta comparison and ordinary derivative inputs of [String Rank Referee §§2–4](https://github.com/jawest/langlands-atg/blob/66a473c12a9ed3490ca9607e5c380b75cd78468d/research/reductive-reciprocity/FIELD-CUT-STRING-RANK-REFEREE.md). [AGIKMS Cor. 4.4.5](https://arxiv.org/pdf/2410.13504#page=91) gives correction one on even lengths. [Thms. C.4.3–4](https://arxiv.org/pdf/2410.13504#page=174) give top positive derivative order $k$ or $k-1$ for a double of multiplicity $k$, under their tempered endoscopic hypotheses. In the even negative case the last residual quotient is non-tempered. After opposite Jacquet this leaves a further positive derivative on the joined tempered residual, forcing sign plus there. In the odd negative case the retained minimal double has negative sign after stripping pairs and using the supercuspidal criterion. In our one-singleton family the surviving singleton must then share the joined sign $(-1)^m$. This enhancement refinement remains a separate input-dependent assertion. Neither an anti-tempered cardinality nor (4) determines this ordinary sign by itself. For even nondistinguished finite spaces retain actual theta tables and their labels. The special argument of §4 uses odd scaling and does not compute such tables.

## 7. Falsification tests

* Dropping the different interchanges all-$U$ and all-$V$. In rank three it even changes whether the empty set is admitted.
* Dividing the old local group by the scalar **before** proving the space condition would discard two of the four upper labels. Equation (3) gives explicit tests for those discarded labels on the opposite space.
* Collapsing a repeated row of even size to zero confuses one reflection with the product of all reflections. In rank five this would incorrectly permit independently chosen double signs or remove the simultaneous change. Above 2 the two independent columns in (2)–(3) are $(1,0),(0,1)$.
* The word $U_1,V_2$ has incompatible signs. The word $U_1,U_2$ admits the singleton support above 2, with rank one. For $V_1,V_2$ a pair of inert places, including 2 and 3, is permitted. Changing a singleton position by a complete double has no effect.

The following standard-library checks use the direct component localization, all upper offsets and a separate enumeration of the annihilator in (5). They test identities used in the proofs, not the input theorems.

~~~python
from itertools import product
from collections import Counter

def pair(j,u):
    return (19+24*j if u else -5-24*j, 1+24*j)

def dot(a,b):
    return sum(i*j for i,j in zip(a,b)) % 2

def add(a,b):
    return tuple(x^y for x,y in zip(a,b))

assert (-3)%8 == 5 and 2**2 % 3 == 1
assert (-1)**(2+1) == -1
words = 0
for m in range(1,11):
    admitted = []
    h = (1,m%2)
    for offset in product(range(2),repeat=2):
        assert len({add(offset,(x,(m*x+y)%2))
                    for x,y in product(range(2),repeat=2)}) == 4
    for word in product(range(2), repeat=m):
        words += 1
        pairs = [pair(j,u) for j,u in enumerate(word,1)]
        eps = []
        for a,b in pairs:
            assert (a+5*b)%24 == 0
            eps.append((1+(abs(a)+abs(b))//2)%2)
        assert tuple(eps) == word
        for v in (0,1):
            H = [0]+[(p[v]+i)//2 for p in pairs for i in (-1,1)]
            assert len(set(H)) == 2*m+1
            assert sorted(H,reverse=True).index(0)%2 == 0
        target = word+(sum(eps)%2,)
        cols = [(x,)*m+((x*m)%2,) for x in (0,1)]
        if target in cols:
            admitted.append(word)
        assert (target in cols) == all(dot(target,a)==0 for a in
            (tuple(int(k in (0,j)) for k in range(m+1))
             for j in range(1,m)))
    assert admitted == [(0,)*m,(1,)*m]

sizes = Counter()
for m,s in product(range(5),repeat=2):
    if not m+s:
        continue
    T = [(x,)*m+(y,)*s for x,y in product(range(2),repeat=2)
         if (m or not x) and (s or not y) and (m*x+s*y)%2 == 0]
    C = Counter(add(add(x,y),z) for x,y,z in product(T,repeat=3))
    assert set(C) == set(T) and set(C.values()) == {len(T)**2}
    for a in product(range(2),repeat=m+s):
        totals = (sum(a[:m])%2,sum(a[m:])%2)
        assert all(dot(a,t)==0 for t in T) == (
            totals in {(0,0),(m%2,s%2)})
    sizes[len(T)] += 1
print(words, "words checked, good-space sizes", sorted(sizes.items()))
~~~

The all-level obstruction is thus insensitive to finite packet surjectivity and to the absolute local normalization of the spherical reference. The positive count uses both genuine global lifts and an exhaustive upper packet theorem. The ordinary rank uses still different local information.
