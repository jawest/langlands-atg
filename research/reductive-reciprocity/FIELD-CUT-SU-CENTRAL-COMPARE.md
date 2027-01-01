# One projective Galois class and many special unitary copies

A centralizer calculation for the Gaussian character packets

## 1. What is being counted?

For the families of [Odd Referee](https://github.com/jawest/langlands-atg/blob/1a84a65cc5cb283e49d64a5b35727daea214ee5e/research/reductive-reciprocity/FIELD-CUT-SU-ODD-REFEREE.md) and [Even Cross-check](https://github.com/jawest/langlands-atg/blob/1a84a65cc5cb283e49d64a5b35727daea214ee5e/research/reductive-reciprocity/FIELD-CUT-SU-EVEN-CROSSCHECK.md) over $E=\mathbf Q(i)$ the answers are as follows.

* **Exactly one** conjugacy class of continuous characteristic-zero projective unitary Galois sections passes the good split Frobenius tests. Even semisimplicity of competitors is unnecessary for this assertion. Over $E$ alone there is exactly one reductive projective class. For odd coefficient primes there is also just one over $E$ among finitely ramified competitors with the actual local restrictions, by an additional Selmer argument.
* The multiplicity of **one** restricted automorphic tensor can be zero, one or very large over that one class. It is exactly a finite invariant dimension with the enhancements specified below. The bare projective class and its local conjugacy classes do not determine that number. Even the order of its finite global centralizer gives no bound.
* In even dimension one must retain the central signs on the way to the invariant dimension. In dimension $2\bmod4$ two local factors need not separately descend to the ordinary projective sign group. An inconsistent lift changes an answer of two into zero already in dimension six.

These are statements about a particular family, not a bijection for all special unitary representations. The Galois count and finite algebra are independent of automorphic classification. Their identification with actual multiplicity uses the full unitary theorems in §5. The comparison sharpens the single-contribution test of [SU Prior, §4](https://github.com/jawest/langlands-atg/blob/1a84a65cc5cb283e49d64a5b35727daea214ee5e/research/reductive-reciprocity/FIELD-CUT-SU-PRIOR.md) without assuming a global Langlands group.

### Normalization

Write $H=SU(I_n)$ over $\mathbf Q$, $n\ge3$. Its connected dual is $PGL_n$. For the quasi-split pinning the nontrivial Galois action is inverse transpose followed by conjugation by the alternating antidiagonal matrix $J$, with $J^t=(-1)^{n-1}J$. We can use the isomorphic presentation with outer operator $\theta(g)=g^{-t}$ by absorbing $J$ in the coset representative. Indeed $J\theta(J)$ is scalar. This change of coordinates also works in even dimension. We count homomorphisms to $PGL_n(\overline{\mathbf Q}_\ell)\rtimes\mathrm{Gal}(E/\mathbf Q)$ over the prescribed quotient, up to **one** $PGL_n(\overline{\mathbf Q}_\ell)$ conjugation. These give sections with the full Galois coordinate restored. An ordinary map from $\Gamma_{\mathbf Q}$ into split $PGL_n$ asks a different question.

Write the full unitary character list as $L_j=L_0\lambda^j$, $0\le j<n$. For odd $n=2m+1$, take the inverse of the ratio character denoted $\lambda$ in Odd Referee §2, so $L_j=\lambda^{j-m}$. For even $n$ take $L_j=\gamma^{n-1-2j}$ and $\lambda=\gamma^{-2}$ as in Even Cross-check §2. The only arithmetic character needed here is $\lambda$. It is unitary of type $A_0$, trivial on base idèles and has infinity character $\bar z/z$ in these coordinates. The half-angular $\gamma$ itself need not have an algebraic avatar. Projectivizing cancels the common scalar, including any common normalization twist.

Fix an embedding comparison $\overline{\mathbf Q}_\ell\simeq\mathbf C$ and reciprocity sending uniformizers to geometric Frobenius. Use the rank-one class field avatar $\chi$ of $\lambda$ in that convention. Equivalently take the finite idèle character and remove its values on principal idèles by multiplying at $\ell$ by the algebraic infinity monomial transported to the coefficient field. Then $\chi^c=\chi^{-1}$ and $\chi$ has infinite image. For instance at a good split Gaussian prime the uniformizer ratio is a root of unity times $\pi/\bar\pi$ or its inverse and has nonzero valuation. Write $c$ also for a chosen complex conjugation. The section in inverse-transpose coordinates is
$$
 r(g)=[\mathrm{diag}(1,\chi(g),\ldots,\chi(g)^{n-1})]\quad(g\in\Gamma_E),
 \qquad r(c)=1\rtimes\theta . \tag{1}
$$
The relation under $c$ verifies the homomorphism. In pinned coordinates its coset matrix is $[J^{-1}]$. This formula gives the prescribed local projective ratios by class field theory. At the coefficient places use the labelled algebraic characters and their rank-one de Rham data. At infinity the real Weil parameter remembers the angular list on $\mathbf C^\times$ in addition to the outer operator. Complex conjugation alone loses that list. For the corresponding projective Weil action, $j^2=-1$ poses no problem since $\lambda_\infty(-1)=1$.

## 2. Rigidity from split tests

Here is an elementary proof that also addresses possible nonsemisimple competitors. Suppose a continuous projective representation $s$ of $\Gamma_E$, over an algebraic closure of a finite extension of $\mathbf Q_\ell$, agrees up to projective semisimple conjugacy with (1) at the primes above almost all split rational primes. Use both projections, or one with its conjugate determined by the unitary action. Assume unramifiedness at the test primes. These Frobenius classes are dense for class functions by Chebotarev over $E$: omitted primes of residue degree two have a convergent norm sum at one. Thus the characteristic polynomials in the adjoint representation agree everywhere. In particular the semisimplification of $\mathrm{Ad}s$ is a sum of characters by Brauer–Nesbitt. The adjoint action on $\mathfrak{sl}_n$ is faithful in characteristic zero.

Choose $g_0$ with $\chi(g_0)$ of infinite order, for instance a good split Frobenius. Its projective matrix has distinct eigenlines and the eigenvalues, up to scalar, are exactly the given progression. All commutators of the image act unipotently in the adjoint representation because the adjoint composition factors are lines. They are therefore projectively unipotent. Their Zariski closure $U$ is a normal unipotent group in the Zariski closure of the image. Lift $U$ to its unipotent lift in $GL_n$ (the identity component of its inverse image in $SL_n$, using characteristic zero). Filter the standard space by successive $U$-fixed spaces in the quotients. This filtration is exhaustive by unipotence and invariant under every matrix lifting the image. On its associated graded, all lifts commute **projectively**. A matrix commuting projectively with the graded $g_0$ must preserve each of its eigenlines, since a finite interval of powers of an infinite-order element has no nontrivial scalar translation. Refining the filtration therefore triangularizes the whole projective group.

Normalize upper triangular lifts by making their first diagonal entry one. This is a continuous homomorphic lift $\rho$. Its diagonal characters are $\chi^{a_i}$, with the exponents a permutation of $0,\ldots,n-1$ shifted by one common integer. Indeed all their ratios occur in $\mathrm{Ad}\rho$ and hence are powers of $\chi$. Evaluating at $g_0$ then gives the interval assertion. In particular these characters are pairwise distinct.

For a reductive competitor the lift splits into diagonal characters, proving uniqueness over $E$. For a possibly nonreductive competitor which is part of a **section**, the coset matrix gives
$$
 \rho(cgc^{-1})=\xi(g)B\,\rho(g)^{-t}B^{-1}.
$$
The scalar discrepancy is a character. Comparing composition factors shows that $\xi$ preserves the inverse interval, hence is trivial. Now the inverse-transpose representation has invariant **suffixes** and the conjugated-domain representation has invariant **prefixes** with matched ordered characters. The precise implication is that the transported suffixes are complementary to the corresponding preceding prefixes, as their composition factors are disjoint. This gives a second invariant, opposite flag. Intersecting the prefix ending at $i$ with the transported suffix starting at $i$ yields an invariant line for each $i$. These lines split the representation.

After diagonalizing and putting the interval in order, the coset matrix centralizes the projective interval and is diagonal. Conjugating by a diagonal matrix changes it by diagonal squares, so all such choices are equivalent over the algebraic closure. This proves uniqueness of the full section for **every** $\ell$. In particular imposing more local tests consistent with (1) cannot increase or decrease the count. The proof uses no lift theorem for arbitrary projective Galois representations.

### Over $E$ without a section

For an odd coefficient prime one can discard reductivity if the local tests are actual local conjugacies, including at the coefficient primes. Work with representations over a finite coefficient extension, enlarged as necessary. A triangular lift as above is then locally a direct sum, because projective conjugacy to a diagonal representation gives diagonal lifts up to scalar. The extension classes in a successive splitting of the flag lie in sums of
$$
 H^1_f(E,\chi^j),\qquad 0<|j|\le n-1 .
$$
Indeed a locally split class satisfies the finite local conditions, and the same applies to subquotients. [Newton–Thorne, *Adjoint Selmer groups of automorphic Galois representations of unitary type*, Theorem 5.7, p. 42](https://arxiv.org/pdf/1912.11265v3#page=42) gives zero for every such group. Its hypotheses hold for $\lambda^j$: unitary type $A_0$, anticyclotomic, infinity integers $j,-j$ nonzero of the same parity, and $\mathbf Q(i)\not\subset\mathbf Q(\mu_{\ell^\infty})$ by ramification at two. Thus the unpolarized strict fibre is one as well. The cyclotomic exclusion fails for $\ell=2$. I do not assert this additional unpolarized nonsemisimple conclusion there. The section proof needs none of it. In fact for the raw strict question over $E$ a necessary and sufficient condition for uniqueness is vanishing of the kernels of localization at all places on the finitely ramified $H^1(E,\chi^j)$ above. Sufficiency follows by the same flag splitting. Conversely a nonzero locally trivial class gives a nonsplit two-line extension inside the interval after twisting by a suitable power, leaving every other line unchanged. This cannot be projectively diagonal.

In contrast, split-prime testing alone on raw $\Gamma_E$ representations permits nonsplit extensions. For odd $\ell$ take a finite set containing all places above $\ell$, infinity and the ramification of $\chi$. Tate's global Euler characteristic formula for this imaginary quadratic field gives $h^0-h^1+h^2=-1$ for $\chi$ over its coefficient field (see [Neukirch–Schmidt–Wingberg, *Cohomology of Number Fields*, §8.7](https://doi.org/10.1007/978-3-540-37889-1)). Hence a nonzero class exists. Replace the pair $1,\chi$ by the associated extension of $1$ by $\chi$. At all good split primes their Frobenius eigenvalues differ, so the local unramified representations are actually conjugate to the diagonal ones. Projectivization cannot split this extension: a projectively diagonal action admits diagonal lifts in the same basis. This countertest does not impose the unitary section relation or the full local conditions.

## 3. The finite dual groups

Use the complex Weil parameters supplied by the same characters, or their rank-one WD realizations at finite places. Do not substitute raw $\ell$-adic inertia at $\ell$ for a WD inertial type. Over $E$ the centralizer of the interval is the diagonal torus. In the full dual action inverse transpose cuts it down to
$$
 V=C/\{\pm I\},\qquad C=\{\pm1\}^n .
$$
Indeed diagonal entries must have equal squares. This is the full global centralizer and the dual center of $PGL_n$ is trivial. At infinity the **angular** interval gives the same group. At a split prime the local projective centralizer is a connected torus by the infinite-order calculation.

At a nonsplit finite place group the indices by equal lines, with nonzero block sizes $m_r$. Let $D_v$ be the cyclic group of translations of the ratio cycle preserving the multiplicities. The projective centralizer and its component group are
$$
 \left(\prod_r O(m_r,\mathbf C)\rtimes D_v\right)/\{\pm I\},
 \qquad
 \left(\{\pm1\}^{\{r\}}\rtimes D_v\right)/
      \langle ((-1)^{m_r})_r\rangle . \tag{2}
$$
To prove this, a projectively commuting matrix must translate all characters by a common character, necessarily a power of the ratio by following the first index. It then permutes the blocks accordingly. In the coset the action is inverse transpose up to an internal diagonal factor, removable by a diagonal square root. In the model (1) the local outer lift is a diagonal times inverse transpose and the diagonal is constant on equal-character blocks when the local lift is chosen in Weil coordinates with the common pairing normalized. More generally one can remove any such diagonal by a diagonal square root, preserving the global signs. Commutation now says the matrix preserves the symmetric form up to one common scalar. Rescale it and use block permutation matrices for the translations, leaving precisely simultaneous $\pm I$ ambiguity. Taking determinants on blocks proves the second formula. Equivalently the common unitary sign of the lines and the sign of the unitary dual action cancel in the multiplicity pairing. The projective ratios are base-trivial, so their values on the square of an outside Weil element are one.

Use the convenient group **before** the last quotient,
$$
 B_v=\{\pm1\}^{\{r\}}\rtimes D_v,\qquad
 C\longrightarrow B_v,\quad s\longmapsto
          \left(\prod_{j\text{ in block }r}s_j\right)_r. \tag{3}
$$
This is the localization of signs by determinant, and in general it is not an inclusion. If the local member has minus bits $b_r$, put $\chi_b(x)=\prod x_r^{b_r}$. Extend it across its cyclic stabilizer by any stabilizer character and induce to $B_v$. Its character on $C$ is
$$
 P_v(s)=\sum_{b'\in D_v b}\ \prod_j s_j^{b'_{r(j)}}. \tag{4}
$$
Each distinct weight occurs once. The induced representation is irreducible by transitivity on its distinct one-dimensional weight spaces. Changing the stabilizer character changes the representation but leaves (4) unchanged. Thus the calculation needs no canonical ordering of the different special unitary constituents of a single restriction. At ordinary good inert places the single multiplicity block has zero marking in this family and $P_v=1$. At split places use 1. At a selected inert prime all blocks are singletons with full translation group of order $n$. An edge gives $P_p(s)=\sum_j s_js_{j+1}$. This is a degree-$n$ character on the sign subgroup, even though the corresponding local branching multiplicity is one.

### The even central sign

Locally $-I\in C$ acts in (4) by $(-1)^{\sum m_r b_r}$. At infinity take $P_\infty(s)=\prod s_j^{t_j}$, where
$$
 t_j=\begin{cases}
 j+m\bmod2 & n=2m+1,\\
 j\bmod2 & n\ \text{even}.
 \end{cases}
$$
For odd dimension all the relevant signs are positive on $-I$. For $n=2h$ on the Gaussian space the real and dyadic signs are both $(-1)^h$, since $(-1)^h$ is the signed determinant and $-1$ is a nonnorm at Gaussian 2. The other signs are positive. Their product always descends to $V$. If $h$ is odd the individual real and dyadic characters cannot come from (2) separately. Replacing either by the trivial scalar convention would lose the pure-space condition.

Here is a concrete check using the inverse image in $SL_n$. On representatives $zM$ of determinant one over (2), with $M$ block orthogonal times a permutation, write the chosen representation as $z^{a_v}R_v(M)$ using block determinants and the permutation for $R_v$. This is well-defined precisely when $(-1)^{a_v}$ equals the required scalar sign, by the ambiguity $(z,M)\mapsto(-z,-M)$. It factors through components because $z$ is discrete and the connected orthogonal factors act trivially. At real infinity use the same construction with sign matrices. For $n=2\bmod4$ choose $a_\infty=h$, $a_2=-h$, zero elsewhere. On the inverse image of the global sign group the powers cancel, leaving exactly the product above. Equal choices $h,h$ instead insert $z^n=\prod s_j$ on a global lift $z\,\mathrm{diag}(s)$, changing the answer in general. The two exponents agree on $\mu_n$ locally but the resulting representations can differ on the rest of the covering group. This is an explicit coherent realization of the finite calculation. I do not identify arbitrary such choices with canonical rigidifying cocycles.

## 4. Evaluation on the Gaussian families

In the notation of §3 the formula is
$$
 \boxed{\displaystyle m_H(\sigma)=2^{-n}\sum_{s\in C}P_\infty(s)P_2(s)
                               \prod_{p\in S}P_p(s).} \tag{5}
$$
It equals the dimension of invariants of the tensor of the localized representations under $C$, or under $V$ after descent. By binary character orthogonality it counts the choices of one distinct weight per local orbit whose sum is $t$. It is not a count of global projective conjugacy classes.

**Odd $n=2m+1$.** The ratio at 2 has order four. The consecutive interval of odd length has no nontrivial preserving translation modulo four. The prescribed dyadic bit is zero, giving $P_2=1$. At selected primes one can use arbitrary even-weight rotation orbits, giving precisely Odd Referee (1). For edges put $w_j=s_js_{j+1}$. They range once over product-one signs as $s$ ranges over $V$. The compact character is the product of $m$ edge signs, by pairing the marked vertices successively at distance two with one wrap edge first when $m$ is odd. The signed sum over patterns with $2j$ negative edges is
$$
 [x^{2j}](1-x)^m(1+x)^{m+1}=(-1)^j\binom mj .
$$
Hence (5) is $4^{-m}\sum_j(-1)^j\binom mj(n-4j)^k$, $k=|S|$.

**Even $n$.** The dyadic ratio again has order four. Write $x_r=\prod_{j\equiv r\bmod4}s_j$. At $n=4m$ the four blocks have size $m$, and the mark $1100$ has four translates, giving
$$
 P_2(s)=\sum_{r\bmod4} x_rx_{r+1}.
$$
At $n=4m+2$ the multiplicities are $(m+1,m+1,m,m)$, with no nonidentity preserving translation. Let $b=1$ for even $m$, $3$ for odd $m$. In the indexing of the given global list the **fixed** local special unitary representation gives
$$
 P_2(s)=x_{b-\epsilon},\qquad
 \epsilon=\sum_{p\in S}(p+1)/(2n)\bmod2 .
$$
Indeed the selected residue characters have order $2n$ with $p=-1\bmod 2n$. The class of $1+i$ has order four, so the square of the product of their values on it is $(-1)^\epsilon$. Writing that product $P$, the Gaussian unit correction gives $\gamma_2(1+i)=e^{-\pi i/4}P^{-1}$. Comparing with the baseline dyadic ratio thus gives slope $(-1)^\epsilon\bmod4$. The heavy pair $\{0,1\}$ requires the comparison to be $j$ or $1-j$ after aligning by a translation. Since $b$ is odd, the new index is $b-\epsilon$. This is why the block map in (3) has to be labelled relative to the global interval.

For edges and a target $t+u$ from one dyadic weight $u$, let $r$ be the weight of a solution to $y_{j-1}+y_j=t_j+u_j$ in $\mathbf F_2$. The two solutions are complementary. Thus its contribution is
$$
 C_n(k,r)=k![z^k]\left((\sinh z)^r(\cosh z)^{n-r}
                   +(\sinh z)^{n-r}(\cosh z)^r\right).
$$
At $4m$ each dyadic rotation leaves one adjacent pair per block of four up to cyclic shift, giving $4C_n(k,m)$. At $4m+2$ the unchanged marking leaves marked odd indices in one residue class spaced by four. There are $m$ for even $m$ or $m+1$ for odd $m$, giving $r=2m$ up to complement by pairing. With the changed marking the period-four target is $1101$ for even $m$ or $0111$ for odd $m$. Prefix sums have weight two per period even if complemented. The final two positions add one to this weight. This gives $C_n(k,2m+\epsilon)$.

## 5. Why this counts actual automorphic copies

Here are the inputs and the argument, to specify precisely the status of (5). No comparison theorem for special unitary packets is needed.

**Construction.** Use $G=U((-1)^m I_n)$ in odd dimension, $G=U(I_n)$ in even dimension, with derived group $H$ and determinant torus $T=U(1)$. Use distinct primes $p\equiv-1$ modulo $4n$ for odd $n$ and modulo $2n$ for even $n$. On the Gaussian units locally at each selected prime use an inflated character of $\mathbf F_{p^2}^\times/\mathbf F_p^\times$ of order $n$ or $2n$ respectively. For the odd construction build $\lambda^{-1}$ with phase $z/\bar z$ and dyadic unit character given by $u/\bar u$ reduced modulo four and lifted to $\mu_4$. This works since a dyadic norm-one unit has one coordinate odd and the other divisible by four by reduction modulo eight. The selected characters kill $1+i$ and $i$. For the even construction build $\gamma$ with phase $z/|z|$ and dyadic character modulo $(1+i)^3$ sending $i$ to $-iP^{-2}$ with $P$ as in §4. The four Gaussian units represent this unit quotient bijectively. Elsewhere use trivial unit characters. In each case the product $\vartheta$ of unit characters cancels the phase $a$ on global units. Put the finite value on $y$ equal to $a(x)^{-1}\vartheta(y/x)$ with $x$ generating the fractional ideal of $y$. This is well-defined by Gaussian principality. On rational idèles it gives, with infinity included, the trivial character in the odd construction and the Gaussian quadratic character in the even one (on odd dyadic units the latter is the sign modulo four). This proves the required line parities. The odd dyadic ratio takes value $i$ on $1+i$, the even one $iP^2$. At unselected odd inert places the ratio is trivial. The common product of all lines is one.

**Unitary inputs.** Use [Chen–Zou, JEMS 27, pp. 4773–80](https://ems.press/content/serial-article-files/51452?nt=1#page=5), Cases U1 and U0 respectively, Theorem 2.1 for exhaustive weak support and Theorem 2.6 with (2.5) and Remark 2.5 for the full generic near-equivalence class. The lines are distinct globally, of the required parity, and the Arthur factor is trivial. Thus the global character is trivial and each admitted tensor occurs once. This uses the theorems with their quasi-split dependencies as recorded on p. 4771. For local labels use [Chen–Zou, Theorems 2.5.1 and 2.5.5](https://arxiv.org/pdf/2008.01771#page=6) and [Propositions 7.2.3 and 7.3.1](https://arxiv.org/pdf/2008.01771#page=30) on determinant twist and datum change, with the same Hermitian to skew-Hermitian conversion throughout. These results include dyadic characteristic zero. Use [Ichino §§5.2–5.3.1](https://arxiv.org/pdf/2008.06174v2#page=14) with real additive character $e^{-2\pi i x}$ and trace-zero element $i$, coherently globalized. Decreasing exponents $\rho_n$ give trivial compact type, with alternating bits starting at zero for the positive space and one for the negative. The odd signed discriminant is one. At even rank the scalar conditions are exactly §3. In particular at 2 the block selected at $4m+2$ has odd size. At unselected inert primes take the spherical member, not just any scalar-compatible label.

**Local overlap.** Pullback by $x\mapsto x/\bar x$ identifies determinant characters with base-trivial characters by Hilbert 90. The twist rule therefore rotates the nonsplit lines and transports the bits exactly as in (4). At split places use ordinary linear group twisting. Two irreducibles sharing an $H_v$ constituent must be determinant twists. Indeed first align scalar characters by extending their quotient from $T_v^n$ to $T_v$ (the quotient agrees on the kernel of powering because of the common constituent). Now an intertwiner on $H_v$ intertwines $T_vH_v$, and taking a nonzero Fourier component under the finite abelian quotient $T_v/T_v^n$ gives the twist. Finiteness follows from the local unit filtration even at divisors of $n$, and powering is onto at infinity.

For a fixed upstairs member the same Fourier argument decomposes its bounded restriction commutant into one line per actual self-twist by Schur. The self-twists form precisely the cyclic stabilizer of the bit pattern in the translation group. A generator intertwiner can be rescaled to have the required finite order. Its powers span the commutant, hence give as many inequivalent summands as the stabilizer order, each once. Only finitely many places split this way. Restricted tensors of the local summands are irreducible by commuting with the full operator algebra on every finite block and compressing against a reference tail. Thus each **fixed** tensor sees one copy per admitted tuple of distinct orbit weights. Different constituents for the same weight do not multiply that answer.

**Restriction on the quotient.** Write $[A]=A(\mathbf Q)\backslash A(\mathbb A)$ with probability measure. All three quotients are compact and there are no proper rational parabolics. For continuous smooth finite-level and compact-type-finite vectors upstairs form
$$
 D(a)=\int_{[H]} f(h\,d(a))\overline{g(h\,d(a))}\,dh,\qquad d(a)=\mathrm{diag}(a,1,\ldots,1).
$$
This is continuous on $[T]$ by rational conjugation. Disintegration by the determinant section identifies its Fourier coefficients with upstairs pairings against automorphic determinant twists. Between members of the fixed support only the trivial twist can contribute. At almost all split places a translation preserving the interval is trivial, and a global character trivial there is trivial by pulling back to $E$ and applying Hecke nonvanishing at one (the degree-two factors converge absolutely there). Fourier uniqueness gives the upstairs inner product at $a=1$. Hence restriction extends on these copies to an isometry with mutually orthogonal images. There is no appeal to restriction of arbitrary square-integrable classes on a null set.

For completeness finite vectors of the full upstairs spectrum restrict densely by continuous extension from the closed fibre and compact type and finite level approximation. At fixed type and level the space is finite dimensional by compactness. Each competing irreducible also restricts boundedly by the same Fourier argument with finitely many automorphic self-twists. For finiteness see [Labesse–Schwermer, Lemma 5.1.1](https://arxiv.org/pdf/1812.03033v2#page=10), or observe that a self-twist has exponent dividing $n$, is unramified outside the level by spherical uniqueness of the unramified support under determinant twisting at good places, and has finitely many possibilities at the remaining places by local powering. In this last argument at good nonsplit places one can instead use unramified LLC and twist compatibility. Thus an additional copy orthogonal to the counted ones would force local overlap from a competing support by projecting a nonorthogonal restricted vector.

**Exhaustion.** At good split places the putative weak standard support has the given interval up to translation, hence all eigenvalues of absolute value one by unitarity of the determinant. A longer Arthur string is impossible by its unequal absolute values. Write the resulting support as a sum $\Sigma$ of distinct unitary cuspidal blocks. At almost all inert places the model restriction is irreducible. In fact the competitor having this constituent is a determinant twist of the model by local overlap. Both have hyperspecial vectors. The model $H_v$ hyperspecial line is unique by spherical theory, hence the twisting character must kill the determinant of the full hyperspecial, which is all of $T_v$ by integral hyperbolic pairs and unramified Hilbert 90. Thus the spherical standard lists agree there. Consequently outside a finite set the product
$$
 L^D(s,\Sigma\times(\Sigma^\vee\otimes\lambda^{-1}))
$$
equals the model product since common twists cancel. Its pole order at one is $n-1$ by Hecke theory. By [Cogdell, Lecture 4, Theorem 4.2, p. 48](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48) it is at most the number of adjacent twist matches among blocks. Removing finitely many factors cannot raise pole order. The match graph is a union of directed paths, since a cycle would force finite order of a positive power of $\lambda$ by central characters. Thus there are $n$ blocks, necessarily lines in one path. The common translation from the model is base-trivial by the required parity of each line and descends to an automorphic determinant twist by Hilbert 90. Untwisting leaves restriction unchanged on $[H]$. The global unitary product rule on the resulting support is exactly sign orthogonality in (5). This proves exhaustion and equality of discrete and cuspidal counts.

## 6. Interpretation and falsification tests

The direction established is from the constructed automorphic tensors to one arithmetic section via the projective ratios, and conversely from the specified character list **with local choices** to an occurrence test and multiplicity. A naked section cannot specify one tensor. The finite calculation uses the localization maps, pure signs and orbit weights. Those data suffice even without distinguishing the characters of cyclic stabilizers. The global group alone is far too small to explain the answer by counting its elements or its irreducibles.

Compare [Kaletha, §§5.2–5.3, Conjecture H](https://www.math.uni-bonn.de/people/kaletha/llcnqs.pdf#page=33). For a group satisfying the Hasse principle, as here by simple connectedness, the conjectural generic prescription sums averages of products of normalized local enhancement characters over compatible global parameters. The local refinement involves inner data, see Conjecture G there. The model here exhibits an invariant dimension of precisely this form with a single contribution. Neither identifying a conjectural global Langlands group with the absolute Galois group nor asserting a canonical refined LLC for all inner forms follows. [Adler–Prasad, Conjecture 1](https://arxiv.org/pdf/1806.03635v3#page=3) concerns local branching for pure inner forms. It cannot by itself supply the global multiplicity or the non-quasi-split even special unitary comparison. Our local branching argument and the finite covering construction have separate roles.

* At $n=3$, $S=\{11,23\}$, the same arithmetic section gives two copies for edge–edge, one for each of three tensors for edge–zero, and none for zero–zero. Indeed the three edges are the nonzero vectors of the even plane and $t$ is one of them. The zero orbit has stabilizer of order three. Already one selected prime distinguishes presence from absence.
* At $n=4$, $S=\{7,23,31\}$, the count is $64$ against $|V|=8$.
* At $n=6$, $S=\{47,191\}$ gives $\epsilon=0$ and two copies. Inserting the extra determinant sign of §3 complements the target, forcing odd edge parity and giving zero. For $\{11,23\}$ the fixed dyadic choice gives zero, rising to twelve on adding 47. In the latter comparison the global parameter changes.

The following Python check compares direct sign averaging against independent bit addition. The parity variable tests both formal dyadic alignments.

~~~python
from itertools import product
from collections import Counter

def check(n,k,e=0,flip=False):
    t=sum(1<<j for j in range(n) if (j+(n//2 if n%2 else 0))%2)
    if flip: t ^= (1<<n)-1
    X=[sum(1<<j for j in range(r,n,4)) for r in range(4)]
    if n%2: U=[0]
    elif n%4==0: U=[X[r]^X[(r+1)%4] for r in range(4)]
    else: U=[X[(3 if (n//4)%2 else 1)-e]]
    A=[(1<<j)^(1<<((j+1)%n)) for j in range(n)]
    d=Counter(U)
    for _ in range(k):
        h=Counter()
        for x,c in d.items():
            for a in A: h[x^a]+=c
        d=h
    z=0
    for s in product((1,-1),repeat=n):
        x=[1]*4
        y=1
        for j,a in enumerate(s):
            x[j%4]*=a
            if (t>>j)&1: y*=a
        if n%4==0: y*=sum(x[j]*x[j-1] for j in range(4))
        elif n%2==0: y*=x[(3 if (n//4)%2 else 1)-e]
        z+=y*sum(a*s[j-1] for j,a in enumerate(s))**k
    assert z==d[t]*(1<<n)
    return d[t]

for n in range(3,13):
    for k in range(6):
        for e in range(1+(n%4==2)): check(n,k,e)
assert [check(3,2),check(4,3),check(6,2),check(6,2,0,True),
        check(6,2,1),check(6,3,1)]==[2,64,2,0,0,12]
~~~

These tests check the finite arithmetic. The spectral assertion rests on §5 and the Galois singleton on §2.
