# A spare inert place and the first principal level

> **Research draft for review.** The all-residue twisted comparison in §2, including its transfer-factor conventions, is an additional argument here, not a consequence of the finite enumeration.

## A squarefree criterion for definite odd unitary groups

Let $F$ be totally real and $E/F$ CM quadratic, unramified at every finite place. Put $h=|\mu(E)|$. Fix a finite set $S$ of inert finite places, write $p_v,q_v$ for residue characteristic and cardinality, and use the standard lattice on $U(I_n)$. For **each** odd $n\ge3$ the following are equivalent.

1. Every matching of every collection of shifted compact weights occurs in a cuspidal tensor of character lines trivial on base idèles, spherical outside $S$, with vectors fixed by the first principal kernel at every $v\in S$.
2. One can delete a place of $S$ and still detect every root of unity by residue reduction. Explicitly,
$$
 \exists v\in S:\quad \mathrm{lcm}_{w\in S-\{v\}}
             h/p_w^{\mathrm{ord}_{p_w} h}=h. \tag{1}
$$

The empty lcm is 1. The statement allows conductors dividing the support. Even if no such bound is imposed on the lines, the vector condition forces it. At most three places suffice whenever the test passes. A single inert place **never** suffices. There is a different answer with conductor bounds alone.

This note checks [Level Six](https://github.com/jawest/langlands-atg/blob/45a0a6e4c3afb391c3fbcb35dd171776023bc304/research/reductive-reciprocity/FIELD-CUT-LEVEL-SIX.md), [Odd Residual Generic](https://github.com/jawest/langlands-atg/blob/45a0a6e4c3afb391c3fbcb35dd171776023bc304/research/reductive-reciprocity/FIELD-CUT-ODD-RESIDUAL-GENERIC.md) and the relevant conductor calculation in [Inert Budget](https://github.com/jawest/langlands-atg/blob/45a0a6e4c3afb391c3fbcb35dd171776023bc304/research/reductive-reciprocity/FIELD-CUT-INERT-BUDGET.md). The main new local argument extends the integral norm comparison of [Level Optimum §3](https://github.com/jawest/langlands-atg/blob/45a0a6e4c3afb391c3fbcb35dd171776023bc304/research/reductive-reciprocity/FIELD-CUT-LEVEL-OPTIMUM.md) to **all residue classes**. This gives a proof in arbitrary residue characteristic. All spectral claims use the published packet results specified below, with their classification dependencies. No general arithmetic reciprocity conjecture enters.

## 1. Global reduction

Write $n=2m+1$. Choose one embedding $\tau$ over each real place, and $\tau(\zeta_h)=\exp(2\pi i b_\tau/h)$. Add $(m,\ldots,-m)$ in steps of one to the highest weights. On line $i$ let $a_{\tau i}$ be its shifted entry and $p_\tau(i)$ its descending position. Work with
$$
 r_i=-\sum_\tau b_\tau a_{\tau i}\in X=\mathbf Z/h,\qquad
 d_i=\sum_\tau(p_\tau(i)-1)\in\mathbf F_2.
$$
The extension character evaluated at $-1$ gives even real degree, so $d$ has even weight. For any matching the $r_i$ are arbitrary by spacing the first list in prescribed progressions. A transposition of the first two positions at just one other place gives $d=(1,1,0,\ldots)$.

Pull characters of $D=U(1)$ back by $x/x^c$ with $c$ conjugation. Hilbert 90 gives exactly the required base restrictions. Prescribe powers $a_{\tau i}$ on the circles. Finite integral characters must restrict on $\mu(E)$ to $r_i$ in total. This suffices since integral rational points are precisely these roots by Kronecker, and a character extends across a finite abelian quotient by taking roots in the circle. That quotient is $\mathrm{Cl}(E)/\mathrm{im}\,\mathrm{Cl}(F)$ by taking ideal quotients $J/J^c$ (invariant ideals descend by finite unramifiedness). Write $h_D$ for its size. Each compatible line has $h_D$ extensions. At an inert place units determine the entire local line since a uniformizer lies in the base. The principal units map onto the torus reduction kernel by successive lifting using $x-\bar x$ onto trace zero, also at two.

The lines are distinct by their first weights and conjugate orthogonal. Use [Chen–Zou, JEMS, Thm. 2.6 and Rem. 5.5](https://ems.press/content/serial-article-files/51452?nt=1#page=12) for discrete generic parameters on pure inner forms, and [Atobe, Thm. A.4](https://arxiv.org/pdf/1610.07794#page=45) for the alternating real signs. Finite inert spaces are integrally quasi-split by unramified unit norms and integral trace. Odd rank has a single Whittaker orbit. A common initial real sign cancels across the real places. The global multiplicity character is trivial. At a finite inert place each distinct line or **color** has an orthogonal multiplicity space. A reflection on any copy gives its determinant generator. Thus label bits are constant on each color and have even total weight counting copies, from scalar $-1$. Split and spherical choices supply zero. The finite bits must sum to $d$, and each successful tensor occurs once. Definiteness implies cuspidality. Spherical parameters are unramified by spherical LLC, including the linear factors at split places.

## 2. The exact local test

Let $L/k$ be unramified quadratic in characteristic zero with residue fields $\mathbf F_{q^2}/\mathbf F_q$. Take quasi-split $U(j)$ with self-dual hyperspecial $K$ and reduction kernel $K_1$. Let the tempered restriction be a sum of unitary characters of $L^\times$ restricting to $\omega_{L/k}^{j-1}$, with zero monodromy. Label relative to the unramified datum (last simple conductor $\mathcal O_k$ in an integral trace-zero coordinate in even rank).

**Local proposition.** If any line is nontrivial on principal units, no member has $K_1$-vectors. Otherwise, for multiplicities $m_\alpha$,
$$
 \pi(u)^{K_1}\ne0\quad\Longleftrightarrow\quad
 u_\alpha=j-1\bmod 2\quad\text{whenever }m_\alpha\text{ is odd}. \tag{2}
$$
Even blocks have independent bits. Depth zero allows the pro-unipotent radical of a different parahoric. For example in odd residue characteristic the distinct three-color packet contains four depth-zero members, only one visible here.

We use [Mok, Thms. 2.5.1, 3.2.1, especially (3.2.8)–(3.2.11), and Cor. 9.2.4](https://arxiv.org/pdf/1206.0882#page=48), in particular the stable twisted identity for standard base change. The stable distribution on a tempered packet is the positive sum. For induction and Whittaker change see [Chen–Zou, Thm. 2.5.1(5)–(7), Thm. 2.5.5 and Prop. 7.3.1](https://arxiv.org/pdf/2008.01771#page=6) and [Atobe, Thm. 2.1](https://repository.kulib.kyoto-u.ac.jp/server/api/core/bitstreams/81c42aaa-2008-4c8b-a3f9-6e3fb6994eee/content#page=7).

### 2.1. Integral twisted transfer of finite class functions

Let $C=GL_j(\mathcal O_L)$ with reduction kernel $C_1$. Use the pinned inverse conjugate transpose $\theta(g)=g^{-*}$, with $*$ adjoint for the alternating-sign antidiagonal matrix. In even dimension scale the skew-Hermitian matrix by a trace-zero unit to get a Hermitian form without changing $*$. Such a unit exists by taking a unit difference of conjugates. Normalize both compact volumes to one.

For any class function $f$ on $\bar K=U_j(q)$ inflate to $K$ and extend by zero. On $C\theta$ take $f$ of the finite twisted norm class and extend by zero. These functions match up to one fixed scalar. The finite class of $\delta\theta$ is determined by the geometric conjugacy class of the reduction of
$\beta=\delta\delta^{-*}$ in $GL_j$. Indeed for unitary Frobenius $F_u$, $\theta=F_u$ on $GL_j^{F_u^2}$. Write $x=h_0^{-1}F_u(h_0)$ there by [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf). Then $F_u^2(h_0)h_0^{-1}=h_0 xF_u(x)h_0^{-1}$ belongs to $GL_j^{F_u}$. This gives a bijection of twisted and ordinary classes with isomorphic stabilizers by conjugation by $h_0$ (surjectivity uses Lang for $F_u^2$, and choices of $h_0$ differ on the left by fixed points for $F_u$). Geometric conjugacy suffices by connectedness of matrix centralizers, open unit groups of commuting algebras. This includes nonsemisimple reductions.

Here are details of the orbital comparison. For each integral unit characteristic polynomial of the norm arising on either compact choose a Laurent polynomial $P$ over $\mathcal O_L$ with
$$
 P(X)=X\bar P(X^{-1}),\qquad P(\beta)\in C
$$
for integral matrices with that polynomial. The reciprocal conjugate symmetry of the eigenvalue multiset follows from $\delta\beta^*=\beta^{-1}\delta$ or unitarity. On the reduced residue algebra modulo the distinct factors, set $\iota(X)=X^{-1}$ with coefficient conjugation. Choose $A$ so $A+X\iota(A)$ is a unit. On exchanged fields take $(1,0)$, and on a fixed field the map cannot vanish identically since $\iota$ acts nontrivially on constants. Lift $A$ and take this same symmetrization. Invertibility only tests the roots. This avoids an invalid uniform choice of a linear polynomial when the residue spectrum fills the norm-one group.

For $\delta\in C$ put $H=P(\beta)^{-1}\delta$. The relations $\delta=\beta\delta^*$ and $\delta\beta^*=\beta^{-1}\delta$ give $H=H^*$ and $\beta H\beta^*=H$. Write $H=hh^*$ with $h\in C$ by finite Hermitian equivalence and successive approximation, using $Y+Y^*$ onto Hermitian residue matrices by diagonal trace in an orthonormal basis. Thus $h^{-1}\delta h^{-*}=P(\gamma)$ with $\gamma=h^{-1}\beta h\in K$. Conversely $P(\gamma)P(\gamma)^{-*}=\gamma$. Between such representatives a twisted conjugator carries norms to norms and $H=1$ to $1$, so is unitary.

For fixed $P(\gamma)$ the cosets $gC$ carrying it into $C$ by twisted conjugacy are therefore exactly $uC$ for $uK$ carrying $\gamma$ into $K$, by correcting $g$ on the right as above. This is bijective since $U(j)\cap C=K$, equivariant for identical centralizers, and preserves the finite class used in $f$. Summing with inverse stabilizer volumes proves equality of the corresponding orbital integrals with compatible measures. Only rational classes meeting the supports enter, and they correspond within each matching stable class.

For the normalization see [Waldspurger, §§1.8–1.10, pp. 10–13](https://arxiv.org/pdf/0911.1615#page=11). Take $d^-=0$, $d^+=j$, $\mu^+=1$. In bilinear-form coordinates the base matrix is $\nu J$ for the pinned antidiagonal $J$. Taking $\nu/\bar\nu=(-1)^{j+1}$ makes this Hermitian and cancels the sign in §1.9. Equivalently the ratio for $\delta\nu J$ against its conjugate transpose is $\beta$. The negative product is empty and the remaining character trivial in §1.10. One may work on the very regular set and extend by local constancy on the strongly regular locus. Discriminant conventions cost a constant only. On the doubled Lie algebra the twisted action interchanges factors with square $\mathrm{Ad}(\beta)$ on the first. Block elimination off the centralizing torus gives the ordinary determinant, and the anti-diagonal torus contributes $|2|_k^j$. Whittaker normalization likewise costs a fixed scalar. A simultaneous inverse convention dualizes the finite test and preserves the conclusions below.

The scalar has modulus one by taking $f=1$ on the finite group and unramified lines. The unitary packet has one spherical line in total, and the normalized twisted operator acts unitarily on the linear spherical line. The linear normalized principal series is irreducible by [Zelevinsky, Thm. 4.2](https://www.numdam.org/item/ASENS_1980_4_13_2_165_0.pdf#page=21) for unitary singleton segments. Its Whittaker-normalized intertwiner is unitary since it is scalar times unitary and squares to one. For deep lines its $C_1$-space vanishes by Iwasawa and diagonal principal units. Taking $f=1$ now proves the conductor assertion by positivity.

### 2.2. Distinct tame colors

For $j$ distinct colors the linear $C_1$-space is the finite principal series $V$ of $GL_j(q^2)$ by reduction. It is irreducible by Bruhat and Mackey since the residue characters are distinct (their uniformizer values are prescribed). Write $A$ for the induced unitary intertwiner. By §2.1 and equality of finite class masses, the sum of the finite characters of $\pi^{K_1}$ equals up to phase the function corresponding to
$$
 x\longmapsto \mathrm{tr}(V(x)A).
$$
Indeed test against every class function with uniform counting probability on each finite group. The twisted function has norm one by matrix coefficient orthogonality since $A$ is unitary. Thus **exactly one** member contributes, and its finite representation $\sigma$ is irreducible.

Two additional tests identify this member. For an $F_u$-stable connected unipotent radical $R$ the identical Lang argument inside $R$ identifies averages over $R^{F_u^2}$ with averages over $R^{F_u}$ for the corresponding functions. Take the radical of the parabolic of block sizes $(a,j-2a,a)$ with $1\le a\le j/2$, dropping a zero middle block. On the linear side the average is the trace of $A$ on $V^{R^{F_u^2}}$. By finite Bruhat decomposition this Jacquet space is a direct sum of Levi principal series indexed by ordered partitions of the colors of those sizes. Indeed each parabolic orbit on full flags gives the flags on its successive quotients after taking radical orbits, with the corresponding diagonal characters. These Levi modules are pairwise inequivalent by distinctness. $A$ interchanges the outside sets since each color is inverse conjugate to itself. No partition is fixed. Thus $\dim\sigma^{R^{F_u}}=0$ at every maximal proper parabolic, proving finite cuspidality.

Next take the full upper unipotent $N$ and a nondegenerate finite Whittaker character $\psi$ on $N^{F_u}$ given on the simple entries. Its pullback along the twisted norm is $\psi((1+F_u)x_{\rm simp})$ in additive coordinates by the Lang formula. This is nondegenerate on the linear side. On exchanged coordinates one coordinate alone maps onto the fixed pair, and on a fixed middle coordinate it is a surjective field trace after choice of basis. Finite simple coordinates lift to the unipotent group by Lang on the connected higher-root kernel. The weighted average with inverse character is now the trace on the linear Whittaker space of dimension one. Only the longest Bruhat cell contributes, as every shorter cell has a simple root in the stabilizer on which the inducing character is trivial. The trace has modulus one. Hence $\sigma$ is finite generic.

Inflating and compactly inducing $\sigma$ gives the visible member. Indeed outside $K$ a nontrivial Cartan translation contracts the radical of a proper parabolic into $K_1$ in one direction, excluding intertwining by cuspidality. The center is compact and there is no lattice translation by a scalar of nonzero valuation. Equivalently use [Moy–Prasad, §6, Props. 6.6, 6.8](https://www.e-periodica.ch/cntmng?pid=com-001%3A1996%3A71%3A%3A10#page=20) and Frobenius reciprocity. Extend the finite simple characters to local additive characters, trivial on principal entries. Integrating a finite Whittaker functional on sections against the inverse extension over $(K\cap N(k))\backslash N(k)$ gives a nonzero functional by a section supported on $K$. Thus the visible member is generic for the **residue** datum. In even rank the last conductor changes from $\mathcal O_k$ to $\mathfrak p_k$, a change by odd valuation modulo norms. The cited Whittaker-change formula adds the dimension modulo two on each generator, hence flips every line. Odd rank has no change. This proves (2) for the core.

### 2.3. Restoration and independent checks

Strip equal pairs, starting at rank zero with the trivial object if necessary. Restore by tempered induction from $GL_1(L)\times U(j-2)$. The restriction rule preserves all existing bits and allows both bits on a fresh pair. The middle Witt block inherits the same unramified convention. By Iwasawa the induced $K_1$-space is finite parabolic induction of the residue character times the old fixed space. Zero persists. If the latter space is nonzero the induction is generated by its fixed vectors. Indeed use the section constant with a nonzero fixed value on the integral opposite radical in the big cell, extended by zero. The chart there is the preimage of the finite open cell, so this section is fixed. Levi translates give spanning values on conjugate compact open subgroups. A contracting central Levi element shrinks each such subgroup cofinally and changes the value only by a scalar. Subdivision and translation yield arbitrary locally constant compactly supported sections on the chart, and translated charts cover the compact flag variety. Every irreducible quotient therefore contributes. Tempered induction splits, proving (2).

For odd residue characteristic the alternative proof in Odd Residual Generic §§2–5 also passes the reducibility test. In [Lust–Stevens §§7.7–8, pp. 23–25, with (5.1)](https://arxiv.org/pdf/1611.08421#page=23) a root occurring once across the two unitary quotients gives triangular indices $(1,0)$ up to order. The two real points are $1,1/2$, neither zero, including roots $\pm1$. Absence of that very one-dimensional summand would force two extensions on adding its pair, contradicting irreducibility at zero. This does not use their later packet assumption. In the regular elliptic construction the dual eigenvalues use the pulled-back residue characters. At $q=11,j=12$, $X^{12}-1$ is separable, with centralizer a torus in $GL_{12}$. No further color is needed to test induction to rank 14. The degree from [Deligne–Lusztig, Thms. 6.8, 7.1 and Prop. 7.4](https://annals.math.princeton.edu/1976/103-1/p03) is
$$
 D_j=\prod_{i=1}^j(q^i-(-1)^i)/(q+1)^j
$$
where the denominator divides the entire product. The only visible label at this endpoint is all ones. Calling it unramified-datum generic would reverse the answer.

An independent degree check also works at two. In the finite linear flag model implement $A$ by dual reversal followed by reversal of the inducing characters via adjacent intertwiners. For a simple swap sum over the $q^2$ other completions of the partial flag, using monomial swap and root translations with character phases. The operator is unitary after division by $q$ since its adjoint product is scalar by irreducibility and each row has squared norm $q^2$. A reduced reversal has length $l=j(j-1)/2$. Its paths end at opposite flags and there is one path of that type to each opposite flag by Bruhat multiplication in increasing length. Diagonal trace terms thus require a flag opposite its orthogonal reversal, equivalently every subspace nondegenerate. Each term has modulus $q^{-l}$ and the phases agree since the unitary group acts transitively on these flags by orthogonal bases and the twisted operator commutes with that group. Their number is $|U_j(q)|/(q+1)^j$. This recovers $D_j$ by the finite unitary order formula.

## 3. Fibers, parity and quantifiers

The tame character group $Y_v$ of the residue norm-one torus has order $q_v+1$. Restriction to the roots has image $H_v\subset X$ of order $h_v=h/p_v^{\mathrm{ord}_{p_v} h}$, because reduction kills precisely the primary part at $p_v$. There are $k_v=(q_v+1)/h_v$ lifts of each image. The following gives a sharp test even for an individual matching.

Choose $z_{vi}\in H_v$ summing over $v$ to $r_i$. For every nonempty fiber $B=\{i:z_{vi}=z\}$ form a binary subspace supported there,
$$
 L_v(B)=
 \begin{cases}
 \{x:\sum_{i\in B}x_i=0\} & k_v\ge2,\\
 \langle 1_B\rangle & k_v=1,\ |B|\text{ even},\\
 0 & k_v=1,\ |B|\text{ odd}.
 \end{cases}
$$
Then require $d\in\sum_{v,B}L_v(B)$ for **some** choice of projections. This is binary linear algebra for fixed projections. Indeed negative bits must occupy whole exact colors of even size by (2). With two available lifts separate negatives from positives. With one lift the bit must be constant. If exact colors themselves are prescribed, take just the span of the indicators of even exact blocks.

Thus parity of the negative count alone fails for prescribed projections, even on a universal support. Over $\mathbf Q(\sqrt3)$ with $E=\mathbf Q(\zeta_{12})$ take the places of norms 2 and 11. At 2 prescribe zero projection for all three lines, at 11 prescribe $(0,1,2)$ modulo 12, and take $d=110$. Both lift counts are one. The relaxed test puts two negatives at 2, yet a scalar and three singletons allow only zero. The matching exists by §1. Replacing the norm-11 place by a second full place and varying the projections is unnecessary. Already on the original support one can put two equal negative colors and a different positive color at 2, compensating at 11. For a comparison with **identical projected images**, take one place over 11 as the scalar row and the other as the distinct row. Replace the first by a place over 23 (3 is square and $-1$ nonsquare there). Both images remain full but the first lift count becomes two, and the fixed rows now work. Beyond one versus at least two, the parity of the lift count itself has no role.

**Proof of (1).** If a place can be spared, assign there two distinct colors according to $d$ and use label $d$. Its negative block has even size. At all other places choose arbitrary lifts supplying the missing residues, possible by the lcm test, with zero labels. Equation (2) proves visibility regardless of collisions.

Conversely the images must generate $X$. If every place is essential, take $r_2=1$ and all other residues zero with $d=110\ldots0$. Modulo the sum of all other images, the second line differs from every other line at each place, since the generator survives every proper quotient. Thus it is a singleton everywhere, forcing its bit to vanish everywhere. This is impossible. Finally a generating set contains either a full image or two images missing different primary parts, proving the three-place bound. Equivalently two places suffice with one full image, and without a full image one needs at least three places and at least two residue characteristics. For $n=1$ only generation is required.

This proves that for universal supports with freely chosen projections even the sizes of the lift fibers disappear. For comparison, without vectors the exact universal test is generation and a nontrivial kernel of $\prod_vY_v\to X$. Necessity follows from all $r_i=0$ and nonzero $d$ when the kernel is trivial. For sufficiency a spare place works as before. In an essential cover with some $k_v>1$ separate the two bits in each projected fiber there, since only total even parity is required. The remaining possibility is two essential images with nontrivial intersection and unique lifts. Choose a nonzero common element $a$. Choose the first summand by representatives modulo the intersection. On negative lines alone add $a$ to that summand and subtract it from the second. The first place now carries all bits consistently. A single prime with surplus lifts can therefore solve the conductor problem while failing (1).

## 4. Referee checks

**Norm six.** For $h=2$, dyadic projections are zero and every odd projection is full. Thus any odd inert place plus any second inert place works. With inert norms 2 and 3 the minimum is six. Below six a split prime cannot contribute a sign, any all-dyadic support misses $-1$, and a lone odd inert prime fails the singleton obstruction. At norm three the conductor-only assignment of exponent $r_i+2d_i$ modulo four works, giving the sharp conductor minimum. The original argument requiring at most three even colors is valid but unnecessary.

In the proposed tower the coprime discriminants $-19,-91$ multiply to 1729 and the biquadratic discriminant is its square. Both imaginary discriminants are 5 modulo 24, giving the asserted local behavior. Adjoining independent square roots of primes $1\bmod24$ preserves it and finite étaleness. The multiquadratic Galois exponent and absence of $i,\sqrt{-3}$ force $h=2$. At the bottom let $Q$ be the CM unit index. The capitulation kernel has size $2/Q$ by sending a generator to its ratio with its conjugate and using Hilbert 90 and descent of invariant ideals. The regulator ratio is $2/Q$ with doubled complex logs. Taking residues in the biquadratic zeta identity gives $h_D=h(-19)h(-91)=2$ by the [analytic class number formula](https://math.mit.edu/classes/18.785/2015fa/LectureNotes18.pdf). The reduced forms are $(1,1,5)$ and $(1,1,23),(5,3,5)$ respectively.

For the transposed lists $(4,1,0),(4,2,0)$ at norm three there are four distinct-color assignments compatible with the label, hence 32 tensors. The invisible members here come from the other vertex with quotient $U_2(q)\times U_1(q)$ and inducing degree $q-1$ by the odd-characteristic argument of §2.3. Here is a direct second-level check. In a Witt basis the orbits under $K$ of vertices of that type have representatives
$$
 \Lambda_s=\mathcal O_L e_1+\pi^s\mathcal O_L e_2+\pi^{2s+1}\mathcal O_L e_3,\qquad s\ge0
$$
by the rank-one affine Bruhat decomposition (odd distances in the apartment, with reflection at the origin). The stabilizer acts on the two graded pieces, with outer coordinates paired at scale $\pi^{2s+1}$ and the middle at $\pi^{2s}$. For $s\ge1$ the lower long-root matrices $1+\pi^{2s+1}x E_{31}$ for integral trace-zero $x$ lie in $K(2)$ and project onto a full proper parabolic radical in $U_2(q)$. Cuspidality kills that orbit. At $s=0$, $K(2)$ acts trivially on both pieces and the neighboring vertices correspond to $q^3+1$ isotropic residue lines (the Witt chart has $q^2$ middle coordinates and $q$ trace choices, plus infinity). Mackey therefore gives $(q^3+1)(q-1)=56$ for $q=3$.

At first level the three-distinct dimension is $D_3=(q-1)c$, $c=q^2-q+1$. For a repeated pair and different singleton the two dimensions sum to $q^3+1$ by induction. Their generic-minus-other difference is $D_3$. Indeed apply [Mok (3.2.11)](https://arxiv.org/pdf/1206.0882#page=48) at a distinct triple with negative component on two lines. In the $U(2)\times U(1)$ transfer keep the embedding fixed and replace the positive singleton by a copy of one negative line. The transfer can be cut to singleton reduction one since every matching element meeting $K_1$ has all eigenvalues reducing to one, and the singleton ratio is trivial there. Thus the signed trace stays fixed, and the component becomes a reflection on the pair and negative on the singleton. This gives $qc,c$. At norm six each of the three rows in Level Six has six dyadic and four triadic choices. Their dimension products are $3(21,14,7)$. Thus there are $72\cdot8=576$ tensors and $24\cdot8\cdot3(21+14+7)=24192$ dimensions, within the indicated matching.

**Norm 22.** Over $\mathbf Q(\sqrt3)$ the images at 2 and 3 have orders three and four. They generate without redundancy, explaining failure despite full detection. Either 11 is full and can be paired with 2. Below 22 only the split 13 adds another prime norm to $2,3,11$, and cannot correct labels. This gives sharpness separately for each odd rank. The even-rank local statement of Odd Residual Generic also survives. Its global construction uses the additional offset one, since the inverse different generator $(2\sqrt3)^{-1}$ has opposite real signs while both embeddings $1,5$ preserve $i$. In [Chen–Zou §3.5, Case U0](https://ems.press/content/serial-article-files/51452?nt=1#page=19) the half trace against $i$ on $ix$ gives $-x$, primitive even at two. The angular correction $(23,5)$ kills the phases on $\zeta_{12},1+\zeta_{12}$ by $23+25=48$, and shifts the projected residue by $48/2=24$. These units generate by norm $2+\sqrt3$ of the latter and Kronecker. Both bit classes at 2 have even size, and constant one at 11 supplies the offset by (2). This check does not extend the global odd-rank criterion to arbitrary even-rank fields.

## 5. Reproducible finite checks

This enumerates exact colors before projecting. The second test ranges over every residue triple and even label, using bit masks. It includes a three-place support with no full place, and the two full images whose lift counts differ. These computations check the finite deductions only.

~~~python
from itertools import product
from math import prod

def rows(h, size, image):
    assert size % image == h % image == 0
    for x in product(range(size), repeat=3):
        z = tuple(t*(h//image) % h for t in x)
        yield z, 0
        for t in set(x):
            if x.count(t) == 2:
                yield z, sum(1<<i for i in range(3) if x[i]==t)

def coverage(h, data):
    A = {((0,0,0),0)}
    for size,image in data:
        B = set(rows(h,size,image))
        A = {(tuple((u+v)%h for u,v in zip(x,y)),a^b)
             for x,a in A for y,b in B}
    return len(A)==4*h**3

assert not coverage(2,[(4,2)])
assert coverage(2,[(3,1),(4,2)])
assert not coverage(12,[(3,3),(4,4)])
assert coverage(12,[(3,3),(4,4),(4,4)])
assert coverage(12,[(3,3),(12,12)])
for size in [12,24]:
    assert (((0,0,0),3) in set(rows(12,size,12))) == (size==24)
for q in [2,3,11]:
    for j in range(1,q+2):
        assert prod(q**i-(-1)**i for i in range(1,j+1))%(q+1)**j==0
~~~

The global optimum here is for a common squarefree support in the character-line spectrum. Powers of primes, dimensions of unrelated automorphic summands and other choices of lattice require separate tests.
