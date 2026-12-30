# Seven elliptic forms on split E₇

## Result and scope

Here is a conditional **occurrence** theorem on a proper locus. The argument uses the ordinary trace formula in the style of the [split E₈ calculation](split-e8-endoscopic-existence.md). Two changes matter. The dual center changes the real Fourier calculation. Also, twelve terms of the real transfer require a stable vanishing argument before applying a classical formula. A difference of just two real pseudocoefficients will give an individual generic real member.

Let $G$ be split **adjoint** $E_7$ over $\mathbf Q$. For any positive odd $k$, replace each $w$ in

$$
(28,22),\quad (40,30),\quad (54,36),\quad 162
$$

by $1+k(w-1)$. Choose independently a normalized level-one elliptic cuspidal eigenform of each resulting weight. Use unitary Satake classes.

**Theorem.** Under the inputs below, there is a level-one **cuspidal** representation of $G(\mathbf A)$, generic discrete series at infinity for the chosen Whittaker datum, of infinitesimal character

$$
\Lambda=k(44,34,24,9,5,3\,;\,161/2).
$$

At **every** prime its Satake class is the image of the seven elliptic classes under the following map up to conjugacy, with the orientations specified in §4,

$$
{\rm SL}_2^7 \longrightarrow {\rm Spin}_{12}\times{\rm SL}_2
 \longrightarrow \widehat H \longrightarrow E_{7,\rm sc}.
\tag{1}
$$

On split simply connected $E_7$ this also realizes the projection to $E_{7,\rm ad}$ of (1), which comes from an explicit regular geometric Galois representation (§5). The family is nonempty for each $k$. Each weight is even and at least 22, hence is $12+4a+6b$ with $a,b\ge0$. Use $\Delta E_4^a E_6^b$ and simultaneous Hecke diagonalization. No global Whittaker assertion or exceptional packet classification is used.

**Inputs.** Normalize finite Chevalley hyperspecial volumes to one, use normalized Satake and product $L$-embeddings, compatible global Whittaker data and compatible torus measures. Assume for all the groups in §§1–3 the ordinary discrete identities

$$
 I^A_{\rm disc}(f)= S^A_{\rm disc}(f)
 +\sum_{\mathfrak e\ {\rm proper\ elliptic}}
 \iota(A,\mathfrak e)S^{A_{\mathfrak e}}_{\rm disc}(f^{\mathfrak e}).
\tag{2}
$$

This includes the fundamental lemma for the full Hecke algebra at every finite prime (including 2 and 3), the reduction at full level to everywhere unramified data, any required auxiliary central character formalism, transfer of the finite tests by Satake pullback at **all** primes, and Whittaker-normalized real spectral transfer as specified below. See [Arthur, A stable trace formula III](https://annals.math.princeton.edu/wp-content/uploads/annals-v158-n3-p02.pdf), [Kisin–Shin–Zhu §9.1](https://math.berkeley.edu/~swshin/KSZ.pdf#page=311) and [Taïbi §3.2](https://arxiv.org/pdf/2510.00656v2#page=32). We retain (2) and its transfer requirements as hypotheses, especially for the exceptional and intermediate isogeny types. We also assume the classification inputs of **Taïbi's preprint** [§1.6 and Proposition 3.4.7](https://arxiv.org/pdf/2510.00656v2#page=24), with the qualifications there. These are additional dependencies for this family: in particular Proposition 3.5.2 uses the classes of Proposition 3.4.7 (see Remark 3.4.8), inheriting its Arthur-classification and weighted-fundamental-lemma input. No pinned GL conjecture is needed for it.

For strictly dominant coefficient weights use the regular discrete spectral formula of [Dalal, Proposition 6.3.3](https://arxiv.org/pdf/1910.10800#page=45) on trace-one discrete-series pseudocoefficients $\varphi_\delta$. Thus $I$ counts actual discrete multiplicities. We require this version also with the indicated central data. Write $\eta$ for a real packet average of these tests, of trace one against the stable packet sum. In stable orbital integrals transfer of $\varphi_\delta$ contributes that average for each matching real parameter, multiplied by the packet pairing with the transported endoscopic element. Use [Dalal, Lemmas 5.1.1–2 and Corollary 5.1.4](https://arxiv.org/pdf/1910.10800#page=29) and [Adams–Kaletha §§4.3–5.1](https://arxiv.org/pdf/2409.13375#page=46). In particular the generic coefficient is $+1$ with the stated Whittaker normalization. The generic-member conclusion requires (2) with those Whittaker-normalized transfer factors; without identifying the overall sign, the difference calculation gives occurrence of one of the two discrete-series members, not a prescribed generic member. We use the compatible normalization in (2) throughout.

**Independent review.** The root/lattice and transfer calculations have been independently reproduced in [a second exact script](checks/e7_seven_forms_referee.py). [The referee's report, §10](https://github.com/jawest/langlands-atg/blob/729fc2ce04e932e733e92623e4196273d7c6f30a/research/reductive-reciprocity/CENTRAL-ISOGENY-REFEREE-REPORT.md#10-astras-split-e7-seven-formsmd-at-9312695) checks the discrete stabilization, real-packet sign, and classical classification dependencies; no end-to-end Lean verification or unconditional exceptional stabilization is claimed.

## 1. Which datum and which real test?

Write $(x_1,\ldots,x_6\,;\,y)$ for $(x_1,\ldots,x_6,y,-y)$ with Euclidean metric. Put $\beta=(0^6\,;\,1)$ and $\alpha=(-1,-1,-1,-1,-1,1\,;\,1)/2$. The roots are the $D_6$ roots $\pm e_i\pm e_j$, $\pm\beta$, and the halves $(\pm1,\ldots,\pm1\,;\,\pm1)/2$ with an odd number of minus signs among the six. Put

$$
 R=D_6\oplus\mathbf Z\beta,\qquad Q=R\cup(\alpha+R),\qquad P=Q^*,
$$

where $D_6$ in a lattice denotes integral vectors of even sum. These give the $D_6+A_1$ root lattice and the $E_7$ root and weight lattices. The primal character lattice of $G$ is $Q$, also the dual cocharacter lattice. Since $\det Q=2$, the central subgroup of $\widehat T[2]=Q/2Q$ is $2P/2Q$ of order two. The nonzero central class is $z=2(1,0,0,0,0,0\,;\,1/2)$ in this notation. The form $q(a)=a^2/2\bmod 2$ on $Q/2Q$ takes value one on $z$ and its polar form kills $z$.

A relevant split endoscopic element centralizes the matching real parameter. Indeed the outer action at full level is trivial by Minkowski over $\mathbf Q$, as are locally trivial finite central cocycles by Chebotarev. With inner action removed the Weil lifts centralizing the endoscopic dual lie in its maximal torus, hence in its center, giving the product embedding. Compact-Cartan inversion therefore fixes the element itself. Thus only involutions modulo the dual center are needed. The 63 nonzero elements of $Q/2P$ are represented by the 63 root lines. A root pairs oddly with some root. Distinct nonopposite roots pairing oddly are distinguished by one of themselves, and for orthogonal roots their difference has norm squared four, smaller than the minimum six of $2P$ (or use the pairing enumeration below). They form one Weyl orbit.

Take $s=\beta(-1)$ on the dual side. Its connected centralizer has roots $D_6+A_1$, and is the whole centralizer by simple connectivity. This defines $H$ with primal lattice $Q$ and $\widehat H$ in (1). No Weyl element takes $s$ to $sz$ in multiplicative notation since $q$ changes. The normalizer modulo the centralizer is therefore trivial, as the center of $\widehat H$ modulo $Z(\widehat G)$ has order two. The dual center orders are $2$ and $[P:R]=4$, so $\iota(G,H)=1/2$ by the split coefficient formula [Kottwitz, Theorem 8.3.1](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=23), [KSZ (8.3.7.1)](https://math.berkeley.edu/~swshin/KSZ.pdf#page=307). The matching real parameters are indexed by these 63 lines, since the line stabilizer is precisely $W(D_6+A_1)$.

Choose the positive roots $e_i\pm e_j$ for $i<j$, $\beta$ and the halves with positive last coordinate. Half sums for $G,H$ are respectively

$$
 r=(5,4,3,2,1,0\,;\,17/2),\qquad r_H=(5,4,3,2,1,0\,;\,1/2).
$$

Here $\alpha$ is simple since $(r,\alpha)=1$. The minimum positive pairing with $\Lambda$ is at least two. We have $\Lambda-r_H\in R$ (the sum of the first six before scaling is 119) and $r-r_H=8\beta$.

In compact-Cartan coordinates take the Whittaker-generic member $\delta_0$ and change the embedding by the simple reflection in $\alpha$. Call the resulting member $\delta_1$. To see the label explicitly, the generic chamber has all simple roots noncompact, so the compact involution on the root spaces is given by $r(-1)$ in the adjoint torus. The reflected chamber changes the compact-Cartan cocycle by $\alpha^\vee(-1)$ since $s_\alpha r-r=-\alpha$. Equivalently in the rank-one noncompact root group a complex Weyl representative has conjugation cocycle $\alpha^\vee(-1)$ (in compact coordinates conjugation acts on a compact Weyl representative by the toral involution). This is a coboundary in the group, so both embeddings are on the split form. Under $H^1(\mathbf R,T)=P/2P$ and Tate–Nakayama the relative pairing on a line $a$ is $(-1)^{(\alpha,a)}$. It is trivial on the dual center and nontrivial at $\beta$. This uses the embedding parametrization of [Adams–Kaletha §§3.3, 4.3–4.4](https://arxiv.org/pdf/2409.13375#page=40).

Consequently $\varphi_{\delta_0}-\varphi_{\delta_1}$ kills the stable term. It contributes **two** at each of the 32 lines $a$ with $(\alpha,a)$ odd and zero elsewhere. Indeed 62 roots pair evenly, including $\pm\alpha$. For each surviving line carry it to the line of $\beta$ by $w_a$, and take $\nu_a=w_a\Lambda$ up to the endoscopic Weyl group. In particular take $w_\beta=1$.

## 2. The central character issue

All $\nu_a-r_H$ belong to $Q$ by Weyl integrality. They belong to $R$ precisely when $(\Lambda,a)$ is odd. This follows by looking at the last coordinate of the two cosets of $R$ in $Q$. There are 20 such lines among the 32, including $\beta$. We give the stable comparison, including what happens on the other twelve.

Refine the six coordinates into even blocks $\mathcal B$, keeping the $A_1$ unchanged. On the roots $\prod D_{|B|}\times A_1$ keep the two primal character lattices **$Q$ and $R$**. Denote the groups by $H_{\mathcal B},J_{\mathcal B}$. The top $J$ is $\mathrm{PSO}_{12}\times\mathrm{PGL}_2$. The lattice inclusion gives $\kappa:H_{\mathcal B}\to J_{\mathcal B}$ with kernel $\mu_2$. For an infinitesimal character $\nu$ transported down this tree write $r_{\mathcal B}$ for the positive half sum. The class of $\nu-r_{\mathcal B}$ in $Q/R$ is unchanged. Weyl changes add roots with integral coefficients. A block of size $2d$ contributes coordinate sum $d(2d-1)$, and $\sum d=3$ throughout. Thus half sums differ by $R$. The root gaps remain at least two.

Here are the details of the recursion in (2).

* In each orthogonal block the connected centralizer on a torus is read from the coordinate values $u_i$ by testing $u_i/u_j$ and $u_i u_j$ against one. One can use coordinates on a covering torus. Any cluster away from $\pm1$ contributes a general linear center, precluding split ellipticity. The two sign blocks must have even sizes, since a singleton gives a torus and a split odd $D$-block has no compact Cartan. The $A_1$ cannot split. Thus the only proper steps are $6\to4+2$ and $4\to2+2$. Each sign pattern lifts for both lattices by an integral even-sum subset cocharacter in the **parent root lattice**, with zero $A_1$ coordinate.
* Modulo center, signs are identified up to complement on each parent block, since the values on the roots determine that quotient. The Weyl identifications and matching real cosets agree. The relative outer orders are two and four respectively, from simultaneous odd sign changes in the children and, for equal sizes, their interchange. Indeed the parent Weyl group allows exactly even total sign change and permutations preserving the partition up to exchange. The dual centers are of orders $[P:R_{\mathcal B}]$ and $[R^*:R_{\mathcal B}]$ with $R_{\mathcal B}$ the child root lattice. Each order doubles per step. Hence the two recursions have the same coefficients. Finite transfers commute by composition of the torus maps.
* On $H_{\mathcal B}$ the **ordinary** level-one trace for an incompatible weight vanishes. The kernel element $-1\in\mu_2(\mathbf Q)$ is hyperspecial everywhere finite and acts trivially at infinity on level-one forms by rational invariance. Its scalar in the real packet is the restriction of $\nu-r_{\mathcal B}$, nontrivial in this case by the discrete-series central character formula. This argument applies equally to every child. Subtract proper terms in (2) starting at the leaves, using a generic test at each step. The **stable** trace is therefore zero too.
* For a compatible weight the ordinary generic traces on $H_{\mathcal B}$ and $J_{\mathcal B}$ agree with the finite test pushed by dual Satake pullback $\kappa_*$. Indeed [Chenevier–Renard, Proposition 4.9](https://arxiv.org/pdf/1207.0724#page=55) identifies the level-one discrete spaces under restriction, equivariantly for the smaller real group and its Hecke algebra. For the real discrete series use multiplicity-free restriction and uniqueness of the containing discrete series for a given constituent [Taïbi, Proposition 3.4.1](https://arxiv.org/pdf/2510.00656v2#page=42). The generic downstairs representation restricts with the compatible generic constituent since the unipotent groups identify. The infinitesimal and central data are compatible by construction. Proper terms agree inductively, since the generic real coefficients are one and stable traces allow replacing a packet average by any one pseudocoefficient.

Thus at the top, with $h$ any level-one finite test on $H$,

$$
 S^H_{\rm disc}(\eta_{\nu_a}h)=
 \begin{cases}
 S^J_{\rm disc}(\eta'_{\nu_a}\kappa_*h)&\nu_a-r_H\in R,\\
 0&\text{otherwise}.
 \end{cases}
\tag{3}
$$

In particular this does not apply a formula for quotients of $\mathrm{SO}_{12}\times\mathrm{SL}_2$ directly to $H$.

## 3. Positivity at all competing parameters

For a compatible line write the dominant coordinates $(d_1,\ldots,d_6\,;\,b/2)$ with $d_1>\cdots>d_5>|d_6|$ and $b>0$. Then $d_i$ are integers and $b$ is odd. For $k=1$ the signed final coordinates in the order of [check_e7_period.py](check_e7_period.py) are

$$
4,2,-2,9,7,3,4,2,-2,3,-14,-10,-8,-9,-5,-3,-14,-10,-8,-9.
$$

The script enumerates the stated roots, checks the pairing classes, and takes a path from $a$ to $\beta$ through a half root if orthogonal. With signs chosen to give inner product one, reflection in the difference carries one root to the other. Sorting absolute values leaves the sign of the product on the last entry. This finite calculation proves $|d_6|\ge1$. All other gaps follow from root regularity. Multiplication by odd $k$ preserves compatibility and scales the coordinates. Run `python3 check_e7_period.py`.

The stable distribution on $J$ factors on product tests. For clarity, this follows here directly by induction in (2). The ordinary generic trace factors by the Hilbert tensor product, the $\mathrm{PGL}_2$ factor has no relevant proper split elliptic datum, and every proper term is the corresponding orthogonal term times the unchanged rank-one factor, with unchanged coefficient. Subtract and use stability. In rank one the generic trace counts the usual elliptic forms of weight $b+1$, with their full $\mathrm{SL}_2$ Satake classes.

Use [Taïbi, Proposition 3.4.7(2), (3.4.2)](https://arxiv.org/pdf/2510.00656v2#page=51) on $\mathrm{PSO}_{12}$. In its standard infinitesimal spectrum $\{\pm d_i\}$ all successive gaps are at least two, including the middle gap. An Arthur string of length $>1$ would contribute entries differing by one. Thus $s_\psi=1$, the real twisted Levi is a compact torus ($q=0$), and the coefficient $\epsilon_\psi(s_\psi)(-1)^q/|\mathcal S_\psi|$ is **positive**. Keep the oriented class, including the sign of $d_6$, in the lifted homomorphism. No change of outer orientation is averaged in this calculation.

For any all-prime sequence $c$ on $G$, let $B_a(c)$ sum these coefficients times the rank-one multiplicities over all parameters pushing to $c$ via (3) and the endoscopic embedding. Set it to zero on incompatible lines. If $m_i(c)$ denotes the level-one discrete multiplicity with infinity $\delta_i$, we have

$$
 m_0(c)-m_1(c)=\sum_{a:\,(\alpha,a)\ {\rm odd}} B_a(c)\qquad (B_a(c)\ge0).
\tag{4}
$$

In fact the coefficient two from real transfer cancels $1/2$ in (2). To isolate $c$, use finiteness at fixed level and infinitesimal character on the invariant side and the finitely many classical spectra in the stable expansions. For each distinct competing sequence choose a prime at which it differs, use separation of semisimple classes by the Satake algebra, subtract the competing value and divide by the difference. Multiply these tests. This keeps all coincidences of pushed sequences with their full coefficients.

## 4. A positive term with specified full classes

For the line $\beta$ take the three tensor products of the paired elliptic forms, in the order displayed at the start. By [Taïbi, Proposition 3.5.2](https://arxiv.org/pdf/2510.00656v2#page=54) they are self-dual cuspidal $\mathrm{GL}_4$ blocks whose lifted $\mathrm{Spin}_4$ classes are the **ordered** elliptic pairs. Each is orthogonal by the two alternating forms. Their positive coordinates for an original pair $(A,B)$ are $k((A+B-2)/2,(A-B)/2)$, giving

$$
 k(24,3),\quad k(34,5),\quad k(44,9).
$$

These distinct blocks with strings of length one give a discrete orthogonal parameter of the required orientation after a permutation alone. With the last elliptic form for $\mathrm{PGL}_2$ this has exactly $\nu_\beta$. In the torus of $\mathrm{Spin}_{12}$ use coordinates $(x_1,\ldots,x_6;s)$ with $s^2=\prod x_i$. For elliptic eigenvalues $a_i^{\pm1},b_i^{\pm1}$ in pair $i$ the classes have

$$
 x_{2i-1}=a_ib_i,\quad x_{2i}=a_i/b_i,\quad s=a_1a_2a_3.
$$

Indeed these are the characters of the block lift from the simply connected product, with the half-sum character fixed by the displayed monomial. The lift is unique, and [Taïbi, Proposition-Definition 3.4.4 and Proposition 3.4.7](https://arxiv.org/pdf/2510.00656v2#page=47) use precisely the product of the lifted block classes. The last elliptic class goes unchanged to the other $\mathrm{SL}_2$. The remaining map in (1) is induced by $R\subset Q$ on cocharacters, then by the root subgroup inclusion. This specifies the signs even before taking the adjoint projection.

The centralizer in the standard $\mathrm{SO}_{12}$ has independent block signs, all of determinant one. Dividing by the diagonal sign gives $|\mathcal S_\psi|=4$ [Taïbi, Lemma 3.1.8](https://arxiv.org/pdf/2510.00656v2#page=30). Consequently $B_\beta(c)\ge1/4$ for the claimed sequence. Equation (4) gives $m_0(c)\ge1$ by integrality. The discrete series at infinity is tempered, so [Wallach, Theorem 4.3](https://mathweb.ucsd.edu/~nwallach/tempered-cuspidal.pdf#page=8) at finite level and on all finite translates gives cuspidality.

## 5. The arithmetic conclusion and its normalization

Pull back along $E_{7,\rm sc}\to G$ by [Chenevier–Renard, Propositions 4.7 and 4.9](https://arxiv.org/pdf/1207.0724#page=55). This gives level-one occurrence with the projected Satake classes. The real restriction has discrete-series constituents, hence again cuspidality. A nonzero Whittaker functional on the real representation restricts nontrivially to at least one such constituent.

Here is the Galois input for this last assertion about Satake classes. Use [Deligne's representations of elliptic eigenforms](https://www.numdam.org/item/SB_1968-1969__11__139_0/) in the convention giving the Hecke polynomial at geometric Frobenius, dualizing as necessary. Write $m_i=k(w_i-1)$ and take the Tate character $d$ with value $p$ there. The determinants are $d^{m_i}$. The homomorphism from

$$
 \{(g_i,d)\in{\rm GL}_2^7\times\mathbf G_m:\det g_i=d^{m_i}\}
 \longrightarrow E_{7,\rm ad}
$$

is obtained by writing $t^2=d$ and applying (1) followed by projection to $(t^{-m_i}g_i)_i$. It is algebraic. Indeed changing $t$ by a sign changes the image in $E_{7,\rm sc}$ by $(2\Lambda)(-1)$ up to the sorting permutation, by the displayed torus formula. This is central since $\Lambda\in P$. Thus the map descends along the double cover. All Frobenius comparisons away from $\ell$ follow by evaluating it with $t=\sqrt p$. The elliptic representations are geometric with weights $0,m_i$ in the corresponding Hodge convention (use the modular-curve cohomology realization and de Rham comparison). Algebraic tensor constructions and subquotients preserve this condition. The resulting Hodge cocharacter is $\Lambda$ up to Weyl conjugacy and convention of sign, hence regular. The image lies in the proper seven-factor subgroup.

In fact $\Lambda\notin Q$ since $161k/2$ is half-integral while the first six entries are integral. The simultaneous sign survives in the simply connected dual. We claim the geometric comparison only for the adjoint dual. The all-prime complex automorphic assertion on $G$ used the full classes without discarding this sign.
