# Three-row mixed Arthur blocks on Hermitian unitary groups

*Local results for an unramified quadratic extension in odd residue characteristic.*

For $\psi_{3,b}=\rho S_3^D S_b^A$, $b\ge3$, the calculation gives **two** inner endoscopic members, subject to the transfer and quasi-split ECR assumptions in §6. Only one is the Aubert dual of a member of the diagonal discrete packet. The other is the dual of a non-tempered quotient. On the even non-quasi-split group the two have the same ordinary parameter and different ordinary enhancements. On the other forms even their ordinary monodromy partitions are different.

The key step is the signed identity (3). Its proof uses bounded theory and ordinary parabolic induction, without presuming positivity of the inner mixed transfer. Sections 2–4 use the bounded pure-inner inputs specified below. Section 5 proves unitarity of the quotient branch by complementary series and treats the other branch using an additional depth-zero theorem. The identification of the two ordinary representations in the mixed character identity is conditional on §6.

## 1. Statement and conventions

Take an unramified quadratic extension $E/F$ of nonarchimedean local fields of characteristic zero and odd residue characteristic. Use normalized induction and Jacquet functors, $\nu=|\cdot|_E$, the stable embedding with $\kappa=+1,\chi_+=1$, fixed Whittaker data and compatible Hermitian pure twists. Take $\rho=1$, the unramified character of positive conjugate-duality sign. The formulas also transport along a common unitary determinant twist with the corresponding compatibility of the local correspondences. We prove the untwisted case here.

Let $G_\epsilon=U(3b)^\epsilon$, with pure central restriction $\epsilon=\pm1$ measured from the standard quasi-split space. In odd dimension both signs give the same abstract group with different pure data. In even dimension the negative sign gives Witt index $3b/2-1$. Removing hyperbolic planes preserves the indicated sign. $U(0)$ occurs only for the positive sign.

Write $S_j=\mathrm{Sym}^{j-1}\mathbf C^2$. The required total sign is $(-1)^{3b-1}=(-1)^{b-1}$. The two $\mathrm{SL}_2$ factors already give this sign, so the character sign is positive for all $b$. Suppress $\rho$ on every summand. Put

$$
\Delta_b=S_{b+2}\oplus S_b\oplus S_{b-2},\qquad
a=(b+1)/2,\quad c=a-1,\quad d=a-2.
$$

Here and below unmarked $S_j$ refer to Deligne blocks. Write $\sigma_j$ for the unique bounded member for $S_j$ on the indicated form, with $\sigma_0=1$ when available. Write $[j]_u=\mathrm{St}_j(\rho)\nu^u$, and $J$ for the Langlands quotient. Put

$$
P_b=\delta_{\Delta_b,(-\epsilon,\epsilon,-\epsilon)},\qquad
Q_b=J([b]_1\rtimes\sigma_b).
$$

The signs index the diagonal tempered parameter in descending order and have product $\epsilon$. They are not mixed Arthur labels. A hat means the irreducible Aubert dual. Let

$$
L_b(t,\tau)=J\left(\mathop{\times}_{j=0}^{(b-t)/2-1}
   [3]_{(b-1)/2-j}\rtimes\tau\right)
$$

in descending order with an empty product allowed. The residual group has dimension $3t$. Write $\delta_{42}^{\alpha,\beta}$ for a bounded member for $S_4+S_2$ with the stated signs.

**Ordinary quotient theorem.** In the bounded pure-inner correspondence extended by Langlands quotients the result is

| Case | $\widehat P_b$ | $\widehat Q_b$ |
|---|---|---|
| Odd $b$, either pure sign | $L_b(3,P_3)$ | $L_b(1,\sigma_3)$ |
| Even $b$, positive | $L_b(4,P_4)$ | $L_b(0,1)$ |
| Even $b$, negative | $L_b(2,\delta_{42}^{+,-})$ | $L_b(2,\delta_{42}^{-,+})$ |

The corresponding ordinary parameters append $S_3(\nu^u\oplus\nu^{-u})$ at every displayed positive center $u$ to the bounded residual parameter. These exchanged pairs contribute connected general-linear centralizers. Thus in the last row the ordinary parameters coincide with different residual enhancements. The other rows have different ordinary parameters. See [KMSW, p. 55 and Lemma 1.2.5](https://arxiv.org/pdf/1409.3731#page=55) for the quotient prescription and injectivity after stable base change.

| Case | Partition for $\widehat P_b$ | Partition for $\widehat Q_b$ |
|---|---|---|
| Odd | $(5,3^{b-2},1)$ | $(3^b)$ |
| Even positive | $(6,4,3^{b-4},2)$ | $(3^b)$ |
| Even negative | $(4,3^{b-2},2)$ | $(4,3^{b-2},2)$ |

All these have the semisimple Weil exponents of the evaluation $\bigoplus_{i=0}^{b-1}\nu^{c-i}S_3$. Indeed the centered residual strings are diagonal restrictions of $S_3\otimes S_t$, including $t=0,1,2$ with the evident empty or shortened lists. Clebsch–Gordan gives the same weight multiset as the central $t$ evaluated strings. At an even negative place evaluation itself would require the absent Siegel Levi.

## 2. Bounded input and the first derivatives

We use the bounded pure-inner correspondence of [KMSW, Theorem* 1.6.1, including the preceding qualification](https://arxiv.org/pdf/1409.3731#page=80) and [§4.7](https://arxiv.org/pdf/1409.3731#page=194). We take as bounded inputs discrete shortening in the compatible pure-twist normalization of [Mœglin–Renard, §§3.4–3.6](https://arxiv.org/pdf/1803.07662#page=9), bounded induction and the supercuspidal criterion in [Liu–Lo–Shahidi, Proposition 7.1 and Theorem 7.2](https://arxiv.org/pdf/2405.17407#page=21). Mœglin–Renard adopt orthogonal notation after §3.1. The proof of Liu–Lo–Shahidi Lemma 7.4 explicitly invokes their argument for unitary groups. For the one-step collision we use the component calculation below, since the displayed induction in Lemma 7.4(b-2) has a different dimension from the one-step shortening in Definition 7.3(b-2). No general nondiscrete derivative hypothesis is needed.

Write $D_x$ for the normalized $\rho\nu^x$ general-linear line Jacquet component in the Grothendieck group. Read multiple subscripts from left to right and retain the residual representation with its label.

For a discrete series, $D_x$ requires $x=(j-1)/2>0$ for a block of length $j$. Shortening into an empty position $j-2>0$ keeps the label and gives one discrete series. Length two disappears precisely for positive sign. Shortening onto a present block requires equal adjacent labels. In that case the shorter block occurs twice and one gets the corresponding tempered member, generally no longer discrete. Summing the two possible equal labels at that collision gives the full induction by $[j-2]_0$ of the remaining bounded packet with prescribed sign. This follows from the surjection of component groups in the proof of §3.4 and bounded induction in §3.6. In the absence of a relevant residual group the sum is empty.

More explicitly, let $q:A_\phi\to A_{\phi^-}$ be the component map for shortening and put $B_\phi(s)=\sum_\eta\eta(s)\Theta_{\pi(\phi,\eta)}$, summing over the prescribed central fibre. In the bounded Jacquet-transfer calculation of Mœglin–Renard §3.4, equation (1), one has $D_x B_\phi(s)=B_{\phi^-}(q(s))$ for the indicated block and $x>0$. The Kottwitz signs agree upon removing a hyperbolic plane. See also [Hiraga, Theorem 5.6](https://doi.org/10.1112/S0010437X04000892) for Jacquet descent of transfer and [Atobe et al., Appendix C.4](https://arxiv.org/pdf/2410.13504v3#page=172) for the quasi-split calculation under bounded ECR. At a collision the two old generators map to the same determinant component of $O_2$. At removal the length-two generator maps to the identity. Fourier inversion gives zero unless $\eta$ kills $\ker q$, and otherwise gives the shortened member once with its descended label. Thus the two surviving common signs at a collision give distinct members.

For $b\ge3$ each pure central fibre has four labels. For signs $(u,v,w)$ the first move at $a$ exists iff $u=v$, that at $c$ iff $v=w$. At $d$ there is no move for $b=3$, a removal iff $w=+$ for $b=4$, and a gap shortening for all labels for $b\ge5$. Thus only $P_b$ is free of both collisions. For $P_b$ the successive steps $d,c,a$ shorten the bottom, middle and top in that order whenever $b\ge5$. They also work for $b=4,\epsilon=-1$ by removing $2(+)$ first. At each step the previous move frees the next target. Starting with $c$ or with $d,a$ fails. The endpoints are precisely the supercuspidals $P_3$, $P_4$ on the positive form, and $\delta_{42}^{+,-}$ on the negative form. Their no-gap and alternating conditions include the negative bottom sign at length two.

In particular at $b=3$ the alternating word is empty, at $b=4$ it is empty on the positive form and $(1/2,3/2,5/2)$ on the negative, and at $b=5$ it is $(1,2,3)$ on either. An equal-label collision cannot be treated as another gap shortening.

We use the geometric lemma in the segment form of [Tadić, §§2.3–2.6, (2.5)–(2.7) and (2.12), with (2.13) for the full cut](https://arxiv.org/pdf/2006.12609#page=16). On a segment with upper and lower ends $p,l$, the first general-linear derivative can remove the upper end at $p$, remove the lower end at $-l$ by reflection, or act on the residual input. A general $\mathrm{GL}_j$ Jacquet term of $[n]_{-s}\rtimes\tau$ with $\tau$ tempered, $s>0$, takes a prefix of length $u$, a reflected suffix of length $v$, and a tempered cut of length $w$, where $u+v+w=j$, $u+v\le n$. Its total real exponent is at least

$$
-us+u(n-u)/2+vs+v(n-v)/2.
\tag{1}
$$

The residual contribution is nonnegative by Casselman's criterion. The bound is at least both $-ns$ and $-js$. Equality at $-js$ for $j>0$ requires $u=n=j$. That full negative segment with unchanged residual occurs once. Standard and opposite-standard inductions have the same semisimplification. Indeed subtracting $-js$ from (1) gives $s(2v+w)+(u(n-u)+v(n-v))/2$. Subtracting $-ns$ gives the same quadratic terms plus $s(n-u+v)$.

Throughout, extended support records the full semisimple $W_E$-representation, including the unitary character labels of all strings. Real parts alone would lose these labels. For a bounded representation the semisimple Weil exponents consist of its general-linear supercuspidal factors and their conjugate duals plus the exponents of its supercuspidal residual parameter. For tempered induction this follows by bounded induction and the segment formula. For a nonsupercuspidal discrete series take a nonzero derivative as in Mœglin–Renard §§3.4–3.5. Its tempered residual parameter deletes the two outer exponents $\pm x$, also in a collision. Induct on dimension, using Frobenius reciprocity and uniqueness of supercuspidal support. For arbitrary Langlands quotients append the ordinary exchanged pairs. This proof needs no assertion identifying mixed packets. Here each single-block $\sigma_j$ lowers to dimension $1$ for odd $j$, to $0$ for even positive and to $2$ for even negative. All general-linear cuspidal entries are characters on the indicated real line.

## 3. A signed identity before any mixed transfer

In the Grothendieck group set

$$
\begin{aligned}
A&=[b]_1\rtimes\sigma_b,&
B&=[b-1]_{1/2}\rtimes\sigma_{b+2},\\
C&=[b+1]_{1/2}\rtimes\sigma_{b-2},&
D&=\sum_{\xi:\prod\xi=\epsilon}\delta_{\Delta_b,\xi},\\
V_b&=A-B-C+D.
\end{aligned}
\tag{2}
$$

At the boundary $b=2$ the same notation $a,c,d$ gives $3/2,1/2,-1/2$. Omit the zero length in $D$, and omit $C$ on the negative form. Put $P_2=0$ on the positive form and $P_2=\delta_{42}^{+,-}$ on the negative form. The following identity is an assertion about ordinary representations.

$$
\boxed{V_b=Q_b+P_b\qquad (b\ge2).}
\tag{3}
$$

**First vanishings.** All constituents have possible first exponents only $a,c,d$, by exactness and §2. In the next table entries are unsigned. Write $[0]_0\rtimes\tau=\tau$ and set unavailable residual inductions to zero.

| Derivative | $A$ | $B$ | $C$ | $D$ |
|---|---|---|---|---|
| $D_a$ | $[b-1]_{1/2}\rtimes\sigma_b$ | same as $A$ | $[b]_0\rtimes\sigma_{b-2}$ | same as $C$ |
| $D_c$ | $[b]_1\rtimes\sigma_{b-2}$ | $[b-2]_0\rtimes\sigma_{b+2}$ | same as $A$ | same as $B$ |

Hence $D_aV_b=D_cV_b=0$. This includes $b=2$ with the length-two removal convention.

**Possible non-tempered factors.** All four terms have the extended support of $\Delta_b$. If a non-tempered constituent has a largest positive Langlands center $s$ with segment of length $n$, put that segment first. Its opposite-standard embedding yields the descending word starting at $y=(n-1)/2-s$ and ending at $y-n+1$. Therefore

$$
y\in\{a,c,d\},\quad y-n+1\ge-a,\quad n>2y+1 .
$$

The only $(n,s)$ are $(b,1),(b-1,1/2),(b+1,1/2)$. In each case the paired strings leave exactly one centered string of length $b,b+2,b-2$ respectively. A tempered residual is necessarily the corresponding $\sigma_j$, since centered strings are recovered by successive extreme multiplicities.

For $(b,1)$, (1) shows that only $A$ can supply the required total $-b$ on $\mathrm{GL}_b$ and the residual must be $\sigma_b$. Indeed the remaining irreducible Langlands quotient embeds into its opposite-standard induction. Induce that embedding with the negative first factor. The resulting nonzero submodule of the full opposite standard contains its unique simple socle. Frobenius reciprocity gives the required residual quotient of the Jacquet module at the extreme weight. The full-segment term is unique. Thus $Q_b$ has net coefficient one.

For center $1/2$ any further positive segment in the multiplicity-free remaining centered string of length $j$ must, for at least one such segment, reach the positive extreme $(j-1)/2$. Otherwise a tempered centered string would already use all entries. The segment and its mirror are disjoint, forcing length at most $\lfloor j/2\rfloor$ and center at least $j/4$. This excludes $j>2$. At $j=1$ no pair fits. At $j=2$ the only possibility is another center $1/2$ of length one, with opposite first exponent $-1/2$. Here $j=b-2=2$ and $b=4$, so that exponent is forbidden. Equal-center general-linear factors can be commuted since their tempered product is irreducible. This proves that the only remaining candidates are $J_B,J_C$, the heads of $B,C$. An unavailable Levi gives no candidate. All tempered constituents are members of $D$ by centered-string uniqueness and the bounded classification.

**Sign of the two competing coefficients.** By (1), $J_B$ cannot occur in $C$ and $J_C$ cannot occur in $B$. At $j=b\mp1$ the wrong inducing length cannot attain total $-j/2$. Each quotient occurs once in its own standard module by the Langlands classification. We use the ordinary linked-segment and commutation results of [Zelevinsky, §§4–7](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf) in the following argument. We show each also occurs in $A$. Write $I^{\rm op}$ for the standard-parabolic induction with the sign of its center reversed. Use the compositions

$$
\begin{aligned}
B&\hookrightarrow [b-1]_{1/2}\times[1]_a\rtimes\sigma_b
 \longrightarrow A,\\
A^{\rm op}&\hookrightarrow [b]_{-1}\times[1]_c\rtimes\sigma_{b-2}
 \longrightarrow C^{\rm op}.
\end{aligned}
$$

In the second line assume $C$ exists. The inclusions are the single-block shortenings by Frobenius reciprocity. The last arrows merge consecutive ascending segments by their general-linear quotient. The first image has $J_B$ as a composition factor since $B$ has simple head. The second contains $J_C$ since $C^{\rm op}$ has simple socle.

Here is a nonvanishing justification for both compositions. For the isotropic parabolics $P_j,P_{j+1}$ put $L=M_{j+1}$ and $R=P_j\cap P_{j+1}$. In the two lines $j=b-1,b$ respectively. Restrict sections of the first induction to $L$. The orbit $(P_j\cap L)\backslash L$ in $P_j\backslash G$ is compact and closed. Locally constant sections extend from it by local trivializations and finite disjoint compact-open refinements. Evaluation at the identity in the residual embedding $\tau'\hookrightarrow\chi\rtimes\tau$ is nonzero by translation, hence onto the irreducible inducing fibre up to its modulus. Smooth induction in $L$ is exact. On $R$ the matching modulus factors agree by induction in stages, since $\delta_{P_j}^{1/2}\delta_{R\cap M_j}^{1/2}=\delta_R^{1/2}=\delta_{P_{j+1}}^{1/2}\delta_{R\cap L}^{1/2}$ on the common Levi. Thus evaluation at the $P_{j+1}$ fibre after the inclusion covers the entire general-linear induction tensored with $\tau$. Its nonzero segment quotient cannot annihilate the image. This proves nonnegativity of the net coefficients of $J_B,J_C$ without a mixed positivity assumption.

**Elimination.** The opposite-standard word for $J_B$ begins $d,d-1,\ldots,-c$ followed by $a$ from $\sigma_{b+2}$. The exponent $a$ commutes past every preceding entry, since all differences are at least two. The general-linear adjacent factors are unlinked. Thus $D_aJ_B$ has a non-tempered constituent, witnessed by the remaining negative total $-(b-1)/2$. Likewise $J_C$ starts $c,c-1,\ldots,-a$ and $D_cJ_C$ has a non-tempered constituent. The two zero derivatives of $V_b$ force both coefficients to vanish. The non-tempered terms all have nonnegative coefficients, and the derivatives of the diagonal discrete series are tempered.

It follows that $D_aQ_b,D_cQ_b$ can have only tempered constituents. If either were nonzero, a simple quotient and Frobenius reciprocity would embed $Q_b$ in $\rho\nu^y\rtimes\tau$ with $\tau$ tempered and $y=a$ or $c$. Every $\mathrm{GL}_b$ Jacquet total of this induction is at least $-y$ by (1) and reflection. This contradicts the required $-b$ since $b>a$. Thus both derivatives vanish individually. For each derivative the surviving collision labels on $D$ give distinct tempered members by the component-group rule. At $b=2$ use removal of $2(+)$ for $D_c$. Consequently every diagonal term except $P_b$ has zero net coefficient. At $b=2$ on the positive form neither survives.

Finally $P_b$ occurs once when present. Its supercuspidal residual dimension is $9,12,6$ in the three rows of §1 by the explicit lowering words. All three proper inductions in (2) have residual dimension at most two. Supercuspidal support separates them. This proves (3).

## 4. Exact Jacquet recursion and ordinary quotients

For $b\ge4$, the geometric lemma and the same collision and removal rules give

$$
D_{d,a} V_b=0,\qquad D_{d,c,a} V_b=V_{b-2}.
\tag{4}
$$

To see this, write $\langle l,p\rangle$ for the segment with lower and upper ends $l,p$. Just after $D_d$ the four unsigned terms are

$$
\langle1-d,a\rangle\rtimes\sigma_b,\quad
\langle1-d,c\rangle\rtimes\sigma_{b+2},\quad
\langle-c,a\rangle\rtimes\sigma_{b-4},\quad
D(b+2,b,b-4).
$$

Here $D(j_1,\ldots)$ denotes the full discrete sum for the remaining distinct lengths, omitting zero. The third term is absent when $\sigma_{b-4}$ is unavailable. Applying $D_a$ gives matching first and second terms and matching third and fourth terms. Applying $D_c$ instead, the four outputs are

$$
\langle1-d,a\rangle\rtimes\sigma_{b-2},\quad
\langle1-d,d\rangle\rtimes\sigma_{b+2},\quad
\langle-d,a\rangle\rtimes\sigma_{b-4},\quad
D(b+2,b-2,b-4).
$$

The next $D_a$ gives exactly (2) at $b-2$. The discrete part $P_b$ satisfies the same recurrence separately by §2, including $P_4\mapsto0$ on the positive form. Subtraction gives (4) for $Q_b$ with right hand side $Q_{b-2}$. Also $D_c$ vanishes on each branch.

The two initial lengths matter.

- At $b=3$, $P_3$ is supercuspidal. Directly $D_0V_3=\langle1,2\rangle\rtimes\sigma_3-[1]_1\rtimes\sigma_5$. Thus $D_{0,2}Q_3=0$ and $D_{0,1,2}Q_3=[1]_1\rtimes\sigma_1-\sigma_3$. The last difference is $\widehat\sigma_3$, the rank-one trivial quotient with its common twist.
- At $b=2$ on the positive form, $D_{-1/2}Q_2=[1]_{3/2}\rtimes\sigma_2-\sigma_4$. Hence $D_{-1/2,3/2}Q_2=0$ and $D_{-1/2,1/2,3/2}Q_2=1$ on $U(0)$. Also $D_{-1/2,-3/2}Q_2=\sigma_2$ here. Only the specified triple and its two internal swaps are needed.
- At $b=2$ on the negative form, $P_2=\delta_{42}^{+,-}$ is supercuspidal. Again $D_{-1/2}Q_2=[1]_{3/2}\rtimes\sigma_2-\sigma_4$, now with compact residual $U(2)^-$. Its only nonzero further derivative is at $-3/2$ with residual $\sigma_2$, once. This computes the only full line word of $Q_2$ as $(-1/2,-3/2)$. The Aubert dual has the positive word $(1/2,3/2)$. Its supercuspidal support is two lines over that compact residual. For every proper Jacquet constituent, refine the general-linear factors to line characters by supercuspidal support. Both maximal-parabolic totals $1/2$ and $2$ are strictly positive. Casselman's criterion gives a discrete series. Its support gives $S_4+S_2$ and the first move removes $2(+)$, hence it is $\delta_{42}^{-,+}$.

**From triples to segments.** Iterate the applicable words $(d,c,a)$ in descending values of $b$ by two. Stop for $P$ as in §2. For $Q$ at odd $b$ include the final $(0,1,2)$, and at even positive $b$ include $(-1/2,1/2,3/2)$. At even negative $b$ stop with residual $Q_2$. In each case the entire specified ordered Jacquet term has multiplicity one with the stated irreducible residual. Interchanging either adjacent pair within any one triple gives zero, by $D_c=0$ and $D_{d,a}=0$ after the preceding complete triples. Only those swaps are asserted to vanish.

By [Tadić, §2.8](https://arxiv.org/pdf/2006.12609#page=19) and [Ban, Theorem 3.1(3)](https://faculty.siu.edu/_common/documents/faculty/math/personnel-docs/ban/06-aubert.pdf#page=7), the normalized Aubert dual negates the line exponents in their original order and applies irreducible Aubert duality to the residual. The relative Weyl element $w_0^G w_0^M$ flips each isotropic line separately and fixes the residual factor up to inner conjugation. On the finite-length Jacquet module, generalized character spaces for the commuting uniformizers split after projecting to the compact unit characters. The entire selected summand has length one, so in particular is a quotient. Frobenius reciprocity embeds the dual in the induction of the negated ordered word with the dual residual.

Within each descending triple $(-d,-c,-a)$, projection onto the adjacent rank-two character quotient is zero. That quotient embeds in the reversed induction, forbidden by the corresponding swap. The intersection of the two kernels is $[3]_{-c}$. Indeed after removing the center twist the descending principal series is the smooth dual of unnormalized induction of the trivial Borel character. The two kernels annihilate the inductions from the two proper maximal parabolics. Their intersection is dual to the defining Steinberg quotient. Exact induction preserves these finite intersections, also across disjoint triples.

The resulting embedding in the negative induction gives the Langlands quotient at centers $c,c-1,\ldots$ in that order. The grouped Weyl element reverses coordinates inside each block and exchanges it with its dual without permuting the blocks. Equivalently use smooth duality and the contragredient quotient prescription following [Tadić (2.15)](https://arxiv.org/pdf/2006.12609#page=18). This proves the ordinary quotient theorem in §1.

## 5. Unitarity, separated from mixed transfer

### 5.1. Complementary series for the $Q$ branch

The single-block $\sigma_j$ here is Steinberg on its form for $\rho=1$. Indeed at positive Witt rank the normalized Jacquet module of Steinberg along the first isotropic line contains exponent $(j-1)/2$ with residual Steinberg, by the Steinberg Jacquet formula and the line modulus $\delta_{P_1}(x)=|x|_E^{j-1}$. The discrete shortening rule forces the full length $j$. At compact $U(2)^-$ this follows by shortening from $U(4)^-$, and at $U(1)$ the character is trivial. Thus its Aubert dual is trivial. One may also check the formula by dualizing the normalized Jacquet module of the trivial representation via Aubert–Jacquet compatibility.

Here is an irreducibility argument for
$I(s)=[b]_s\rtimes\sigma_b$, $0\le s<1$.
At zero the existing block of multiplicity one becomes multiplicity three. The determinant-component map from $O_1$ to $O_3$ is an isomorphism and bounded induction is irreducible. For $0<s<1$ the first exponents lie among $c+s,c,c-s$. A tempered constituent is impossible. Its bounded strings would have half-integral Weil exponents, so the only possible interior value is $s=1/2$. There the centered lengths are $b+1,b,b-1$ by extreme multiplicities, and the two outer lengths have wrong parity with multiplicity one.

In a non-tempered constituent take a largest positive center $t$ of length $n$. The opposite-standard top $y=(n-1)/2-t$ must satisfy $2y+1<n\le y+c+s+1$. This eliminates $y=c+s,c$ and leaves $y=c-s$ with $n=b$, or $n=b-1$ when $s>1/2$. In the latter case $t=s-1/2$. Removing the exchanged pair leaves the centered length $b$ and the two isolated exponents $\pm(c+s)$. They are not half-integral and cannot extend by unit steps into the centered length since $s$ is nonintegral. Nor can they join each other, since $2s\notin\mathbf Z$ for $1/2<s<1$. Thus a further positive center $c+s>t$ is necessary, a contradiction. For $n=b$, the center is $s$ and equality in (1) forces residual $\sigma_b$. The only candidate is the unique multiplicity-one Langlands quotient. This proves irreducibility.

Normalized Aubert duality commutes with induction on the Grothendieck group. Thus $(\nu^s\circ\det_{\mathrm{GL}_b})\rtimes1$ is irreducible on the same interval. Both families are Hermitian there by reflection and irreducibility and are unitary at zero. The continuous-family and endpoint character arguments of [Tadić, §2.15](https://arxiv.org/pdf/2006.12609#page=28) give unitarizability of every constituent at $s=1$. In the compact picture the characters converge on each test by the finite matrices on compact-open invariants. In particular $Q_b$ and $\widehat Q_b$ are unitarizable. This argument does not assume a general preservation-of-unitarity theorem.

### 5.2. The $P$ branch

For a uniform unitarity assertion about $\widehat P_b$ we retain the depth-zero part of [Ciubotaru, December 2026 preprint v1, Corollaries 7.3 and 8.4](https://arxiv.org/pdf/2612.27516v1#page=26) as an additional input. Here is a direct type check for the three terminal supercuspidals.

Use [Lust–Stevens, §§2–4, 7.7 and the opening of §8](https://arxiv.org/pdf/1611.08421#page=25). Their field $F$ is our $E$. Choose the finite cuspidal unipotents on the two factors of the maximal parahoric quotient, inflate and compactly induce. For the indicated triangular dimensions $m_i(m_i+1)/2$ the larger of the two unramified self-dual reducibility points is $\alpha=(m_1+m_2+1)/2$. The other point is $|m_1-m_2|/2$.

| Terminal group | Finite unitary dimensions | $(m_1,m_2)$ | $\alpha$ | Forced residual lengths |
|---|---|---|---:|---|
| $U(9)^\epsilon$ | $3,6$ in the order of the form | $2,3$ up to order | $3$ | $5,3,1$ |
| $U(12)^+$ | $6,6$ | $3,3$ | $7/2$ | $6,4,2$ |
| $U(6)^-$ | $3,3$ | $2,2$ | $5/2$ | $4,2$ |

The two finite quotient dimensions are $2N_i+h_i$, with $h_i\in\{0,1\}$ summing to the anisotropic dimension. The respective pairs $(N_1,N_2)$ are $(1,3)$ up to order, $(3,3)$ and $(1,1)$. The stabilizer equals the connected parahoric in this unramified unitary case. The finite unitary determinants already have norm one.

At this positive reducibility point there is a square-integrable socle by [Tadić, §2.9](https://arxiv.org/pdf/2006.12609#page=20). Its first derivative has the constructed supercuspidal as quotient. Hence the socle contains length $2\alpha+1$ and parity forces the trivial unramified character, since the other unramified quadratic has negative conjugate-duality sign. A collision would give a tempered constituent of a proper induction, impossible for that supercuspidal quotient. Thus length $2\alpha-1$ is present in the terminal parameter. No holes and dimension force the table. Alternation with the fixed central sign gives precisely the required terminal. This identifies the types without general depth preservation.

The exhibited support of $P_b$ is a product of unramified characters and that depth-zero terminal. In [AFMO, Definition 5.1.1 and the condition following (5.1.2)](https://arxiv.org/pdf/2408.07801#page=75) take the reduced vertex of that maximal parahoric with the line tori, a zero-generic admissible embedding obtained by translating off extra affine-root walls, and the parahoric itself as $K_M$. Its normalizer condition is automatic. The inflation is the finite cuspidal product times the trivial finite torus characters.

To check coverage, let $I=i_P^G\tau$ be induction of this supercuspidal support and $j:\rho_M\hookrightarrow\tau|_{K_M}$ the inclusion. The sections supported on $PK_x$ given by
$$
f_v(pk)=\delta_P(p)^{1/2}\tau(p)j(\rho_x(k)v)
$$
realize $\rho_x$ in $I|_{K_x}$. The parahoric Iwahori decomposition and triviality of $\rho_x$ on the unipotent intersection make these sections well-defined. Every constituent of $I$ has the same inertial support. Since $(K_x,\rho_x)$ is a type, it covers the Bernstein component of $P_b$.

[AFMO, Theorem 5.3.6](https://arxiv.org/pdf/2408.07801#page=81) and the cited depth-zero corollaries apply. As $P_b$ is discrete series, this additional input gives unitarity of $\widehat P_b$. No lower bound excluding $3$ or $5$ is needed for the depth-zero clause. For supercuspidal $P_b$ the dual is already $P_b$. We do not extrapolate to dyadic or ramified extensions.

## 6. Which representations occur in the mixed character identity?

Let $S_\psi$ be the stable quasi-split distribution and $T_z S_\psi$ its evaluation on tests transferred from our pure form for $z=\pm I$. Write $\kappa_\epsilon(-I)=\epsilon$. The Kottwitz sign $e(G_\epsilon)$ is negative only for even negative. We use the usual Whittaker-normalized twisted and ordinary transfer compatibilities, including surjectivity onto the stable quasi-split test space and the bounded endoscopic identity.

### 6.1. Three-row determinant for the transpose

For $b\ge3$, $\operatorname{Speh}([b]_0,3)$ is the quotient of the standard module with rows at $1,0,-1$. Write $I_w$ for the general-linear standard with starts $1-c,-c,-1-c$ paired with ends $a,c,d$ in order $w$. Negation interchanges starts and ends, so the permutation action is $w\mapsto w_0w^{-1}w_0$. The inverse is essential. The four fixed indices are

| Index | Standard |
|---|---|
| $123$ | $[b]_1\times[b]_0\times[b]_{-1}$ |
| $231$ | $[b-1]_{1/2}\times[b+2]_0\times[b-1]_{-1/2}$ |
| $312$ | $[b+1]_{1/2}\times[b-2]_0\times[b+1]_{-1/2}$ |
| $321$ | $[b+2]_0\times[b]_0\times[b-2]_0$ |

The ordinary transition matrix on these indices has rows $(1,1,1,1),(0,1,0,1),(0,0,1,1),(0,0,0,1)$. All six permutations are admissible and all $S_3$ Kazhdan–Lusztig polynomials on comparable pairs are one. See [Gurevich, §3.3, (3)](https://arxiv.org/pdf/1609.04542#page=11) and [Lapid–Mínguez, §10.1 before (27)](https://arxiv.org/pdf/1605.08545#page=61). To use Gurevich's Langlands convention reverse both endpoint lists, replacing $w$ by $w_0ww_0$. For even $b$ shift the base character line by a common half-integral unramified twist. The same formula for $S_2$ identifies the kernel of a linked two-segment standard with the irreducible union/intersection product.

Link the first two rows by the ordinary segment sequence, then link their union or intersection with the last row after commuting nested segments. This embeds both middle standards in $I_{123}$. Their intersection is the common generic submodule $I_{321}$. Each image is invariant. In fact a standard with simple head occurring once has scalar endomorphisms, since after removing the scalar on the head a nonzero image in the radical would have that same head as a constituent. Two embedded copies in a module where the head occurs once intersect in a submodule containing that constituent, hence agree by the same argument. In detail, linking the union with the third row gives $I_{231}$ and linking the intersection with it gives $I_{312}$. The two submodules have just one common constituent, $I_{321}$, which embeds in each. Multiplicity one in $I_{123}$ identifies these two copies.

Use $\theta_N(g)=J_N\,{}^t\bar g^{-1}J_N^{-1}$ with alternating signs on the antidiagonal of $J_N$. For the palindromic block sizes $n_i$ of $I_{123},I_{231},I_{312}$, choose the block reversal preserving internal order with signs $\epsilon_{r+1-i}=(-1)^{N-n_i}\epsilon_i$. Multiplying the signed permutation matrices gives $\theta_N(w)=w$. The induced involution pulls sections back by $\theta_N$ and reverses the tensor factors with the Whittaker-normalized block maps. The compactly supported open-cell Whittaker integral is invariant, since $w$ preserves internal simple-root coordinates, $\theta_N$ preserves the trace character, and Haar measure is fixed by this finite-order automorphism. [Casselman–Shalika, Proposition 1.2 and Theorems 1.4, 1.6](https://www.numdam.org/item/CM_1980__41_2_207_0.pdf#page=4) identify these coinvariants with the full ones and give exactness, also at reducibility.

The generic $I_{321}$ has unequal block sizes. Its inclusion in $I_{123}$ induces an isomorphism of one-dimensional Whittaker coinvariants, so the restricted action fixes its generic line and gives its canonical extension. The same exactness identifies the actions on the two middle images. The quotient Speh inherits its normalized action by descent from the standard module as in [Mok §3.2](https://arxiv.org/pdf/1206.0882#page=46) and [Atobe et al. §1.4](https://arxiv.org/pdf/2410.13504v3#page=18). The exchanged pair $132,213$ contributes zero twisted trace. Inclusion-exclusion gives the twisted character
$\widetilde I_{123}-\widetilde I_{231}-\widetilde I_{312}+\widetilde I_{321}$.

For each standard with an exchanged pair, vary its two opposite exponents. Fix the inner test, its transfer and a twisted lift throughout by [Mok, Proposition 3.1.1(b), Theorem 3.2.1 and Remark 3.2.2](https://arxiv.org/pdf/1206.0882#page=44). The twisted lift need only map to the stable orbital-integral class of the ordinary transfer. At generic imaginary opposite exponents the exchanged pair contributes a connected torus and the single residual block contributes $\mu_2$. The bounded induction is irreducible by [KMSW §4.7](https://arxiv.org/pdf/1409.3731#page=194). Thus the bounded identity is the full normalized induction from the single residual block with scalar $e(G_\epsilon)\kappa_\epsilon(z)$. In the compact realization the inducing involution is constant and the two traces are Laurent polynomials on compact-open invariants. Use a common sufficiently small $\theta$-stable compact open subgroup. Equality on a dense subset of the unit circle continues the traces of the entire standard modules to the indicated real exponents, including reducibility points. The generic last term uses bounded transfer directly. Consequently

$$
T_zS_{\psi_{b,3}}
=e(G_\epsilon)\kappa_\epsilon(z)(\Theta_{Q_b}+\Theta_{P_b}).
\tag{5}
$$

This calculation on transfers from the given form requires neither a general inner mixed classification nor an assumption that the virtual expression (2) is positive.

### 6.2. Transposition

**Additional hypotheses.** Use [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin, Hypothesis 4.4.2 and Remark 4.4.3](https://arxiv.org/pdf/2410.13504v3#page=89) on the quasi-split group. Require ECR1 and ECR2 for both $\psi_{b,3},\psi_{3,b}$ and **for every Arthur parameter on every proper Levi subgroup**, together with the ordinary and twisted transfer and fundamental-lemma inputs used in the transposition theorems. At $b=3$ formula (5) itself already concerns the desired parameter.

Write $\mathcal D_G=\sum_P(-1)^{\dim A_M}i_P r_P$. The proof of [Lemma 4.4.4(1)](https://arxiv.org/pdf/2410.13504v3#page=90) and [Proposition 4.5.1](https://arxiv.org/pdf/2410.13504v3#page=94) give the quasi-split transposition sign $(-1)^{\lfloor3b/2\rfloor}$. By [Hiraga, Theorem 1.5](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/614729EA2490323F70C9080C4E93B96B/S0010437X04000892a.pdf/div-class-title-on-functoriality-of-zelevinski-involutions-div.pdf#page=3) as in [Liu–Lo–Shahidi, Theorem 5.5](https://arxiv.org/pdf/2405.17407#page=13), conversion from the rank-shifted conventions cancels the rank-difference sign, so $\mathcal D_{G_\epsilon}T_z=T_z\mathcal D_{G^*}$. Explicitly the shifted operator is $(-1)^{\mathrm{rank}_F G}\mathcal D_G$ here. Its transfer sign is $(-1)^{\mathrm{rank}_F G-\mathrm{rank}_F G^*}$, so no further factor $e(G_\epsilon)$ arises.

For $Q_b$ the supercuspidal support has $(3b-u)/2$ line factors with $u=1,0,2$ in the three rows of §1. For $P_b$ replace $u$ by $9,12,6$ respectively. In either case the signed inner Aubert sign multiplied by $(-1)^{\lfloor3b/2\rfloor}$ is $\kappa_\epsilon((-1)^{b-1}I)$. Therefore The exponent $\lfloor3b/2\rfloor+(3b-u)/2$ gives signs $+,+,-$ respectively for both branches.

$$
\boxed{
T_z S_{\psi_{3,b}}
=e(G_\epsilon)\kappa_\epsilon(z\,(-1)^{b-1}I)
  (\Theta_{\widehat Q_b}+\Theta_{\widehat P_b}).
}
\tag{6}
$$

The full centralizer of the one mixed block is $\mu_2$, so these central data exhaust the strict identities by [KMSW, Lemma 1.4.1](https://arxiv.org/pdf/1409.3731#page=75). The unique allowed Arthur character is $\kappa_\epsilon$. By character independence and Aubert involutivity the normalized positive multiset has two different members each once. No claim about general mixed packets or global occurrence is implied.

The obstruction to dualizing the entire diagonal packet is exact. Three diagonal labels have a nonzero $D_a$ or $D_c$, so their duals cannot be either of the two displayed members. In addition $\widehat Q_b$ cannot be the dual of any discrete series because $Q_b$ is non-tempered. At $b=3$ one gets the same two-member sum directly before transposition, with $Q_3=J([3]_1\rtimes\sigma_3)$.

## 7. First numerical tests

Ranks in the following table run from $N$ through $N^6$. They use $\sum_j\max(n_j-k,0)$ on the block lengths $n_j$.

| $b$ | Sign | Partitions in order $\widehat P_b,\widehat Q_b$ | Rank sequences |
|---:|---|---|---|
| 3 | either | $(5,3,1)$ and $(3,3,3)$ | $(6,4,2,1,0,0)$ and $(6,3,0,0,0,0)$ |
| 4 | positive | $(6,4,2)$ and $(3^4)$ | $(9,6,4,2,1,0)$ and $(8,4,0,0,0,0)$ |
| 4 | negative | both $(4,3,3,2)$ | both $(8,4,1,0,0,0)$ |
| 5 | either | $(5,3,3,3,1)$ and $(3^5)$ | $(10,6,2,1,0,0)$ and $(10,5,0,0,0,0)$ |

The accompanying integer replay needs Python 3.8 or later and only the standard library.

```sh
python3 -I -B check_unitary_three_row.py
```

It recomputes the fixed segment indices, first moves for all four diagonal labels on each sign, symbolic derivatives in (2)–(4), both rank-six boundaries, ordered alternating words and forbidden swaps, outer-center data, doubled Weil exponents, Jordan powers and parity signs. It tests both signs through $b=30$. It treats the Jacquet rules as inputs and does not prove the extension scalars, the nonzero maps, the Langlands classification, unitarity or transfer. The all-length argument is the recurrence and its boundary calculations above.

An independent doubled-exponent calculation through $b=200$ checked the two first vanishings, $D_{d,a}$, the triple recurrence and both boundaries, as well as the evaluated and ordinary Weil weights, signs and displayed ranks. A separate enumeration checked 4,121,290 prefix/suffix cuts for the three candidate lengths and 594 signed block reversals for the three palindromic standards. These finite checks take the representation-theoretic rules as inputs.
