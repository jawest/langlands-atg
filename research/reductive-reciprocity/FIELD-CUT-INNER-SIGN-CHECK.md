# Which sign belongs to inner Aubert duality?

## A convention audit for odd special orthogonal groups

**Working comparison for review, not an erratum.** With the actual-group Aubert operator, the evaluated beta computed on the split group and the pure-inner character on the full component group, the product in question is the local Kottwitz sign. It equals $-1$ on a nonsplit $p$-adic odd special orthogonal group. The sign-free version can be used if one beta is renormalized. There is a decisive rank-one test independent of any inner nontempered packet conjecture. In the single-block definite $SO_5$ application one can prove positivity locally or avoid the disputed local assertion altogether.

This note checks [the proposed repair, §§2–4](https://github.com/jawest/langlands-atg/blob/58bae3be708deb637d8cd5aad6ee69c9b36f4207/research/reductive-reciprocity/FIELD-CUT-SO5-REFEREE.md#L26-L104). References to LLS equations below are **only** to [Liu–Lo–Shahidi, arXiv:2405.17407v2](https://arxiv.org/abs/2405.17407v2), revised 20 August 2024. The [publisher record, IMRN 2026, issue 21, rnag256](https://doi.org/10.1093/imrn/rnag256) reports a later revision on 31 August 2026. I could access its metadata and abstract, not the body of that revision. [Liu’s publications page, J36](https://www.math.purdue.edu/~liu2053/Publications%20and%20Preprints.html) links to arXiv. No conclusion about the wording or correctness of the journal version follows from the v2 comparison.

## 1. Fixed dictionary

Work over a finite extension $k$ of $\mathbf Q_p$, including $p=2$. Put $G^*=SO_{2n+1}$ split, $J=SO(V)$ an inner form, $n\ge1$. These groups are adjoint, hence the inner twists are pure. Fix matching determinants by scaling the odd-dimensional forms. Write $a(X)$ for split rank, $A_M$ for the maximal split central torus of a Levi, and use

$$
e=e(J)=(-1)^{a(J)-a(G^*)},\qquad
D_X=\sum_{P=MU\supset P_0}(-1)^{a(X)-\dim A_M}i_P r_P .
$$

Here induction and Jacquet functors are normalized. Write $D_J\pi=b_\pi\widehat\pi$ for the unsigned irreducible dual $\widehat\pi$, with $b_\pi=(-1)^{a(J)-\dim A_{M_\pi}}$ for the **supercuspidal** support Levi. In particular a supercuspidal of a semisimple group has $b_\pi=(-1)^{a(J)}$. These are [LLS (1.1)](https://arxiv.org/pdf/2405.17407v2#page=1) and [§5.1, pp. 11–12](https://arxiv.org/pdf/2405.17407v2#page=11). Hiraga uses the semisimple split rank of $M$ as exponent on p. 1625. This is the same integer since $a(M)=a(X)$. An exponent $\dim A_{M_0}-\dim A_M$ means a difference, also when comparing tori in different groups.

Let $\phi$ be tempered and $\psi$ its switch, so $\psi$ is trivial on Deligne $SL_2$ and has its string factor on Arthur $SL_2$. Write $\lambda_\psi$ for its evaluated L-parameter, obtained by inserting $\mathrm{diag}(|w|^{1/2},|w|^{-1/2})$ in the Arthur factor. Set
$$
b_*=(-1)^{a(G^*)-\dim A_{M_{\lambda_\psi}}}
$$
using a minimal containing Levi **on $G^*$**. LLS p. 12 expressly specifies $G^*$ for this beta. The evaluated parameter may fail to be relevant to $J$. Its Levi need not even exist there.

Use $C=\pi_0 Z_{\widehat G}(\mathrm{im}\,\phi)$, also the component group for $\psi$, before quotienting by central minus. Denote the images of $-I$ and $\psi(1,1,-I_2)$ by $z$ and $s_\psi$. On a good type $\rho\otimes S_d$ of multiplicity $m$, their determinant coordinates are $(-1)^m$ and $(-1)^{m(d-1)}$, respectively [LLS §3.2, (3.4)](https://arxiv.org/pdf/2405.17407v2#page=8). In particular $s_\phi=1$ in the Arthur convention for the tempered parameter, and $s_\psi=z$ for exclusively even strings. Write $\eta$ for a tempered packet label on $J$, so $\eta(z)=\chi_J(-I)$. If $z=1$ and the required value is negative there is no such member.

### Hasse conventions

For $Q=\langle d_i\rangle$ write $h(Q)=\prod_{i<j}(d_i,d_j)_k$. The character at central minus is
$$
\chi_J(-I)=h(V)h(V^*)=e,\qquad V^*=\mathbb H^n\perp\langle1\rangle .
\tag{1}
$$
Indeed at fixed determinant the two local classes have opposite Hasse invariants and Witt indices $n,n-1$. The pointed Kottwitz bijection sends the split class to the trivial character [Ishimoto §2, (2.1)](https://arxiv.org/pdf/2301.12143v2#page=6). This proves (1) without inferring it from a particular diagonal model. Simultaneous scaling preserves the ratio. The raw invariant of $V^*$ is $(-1,-1)_k^{\binom n2}$, since there are $n$ negative entries. In dimension five over $\mathbf Q_2$ it is negative. The split principal tempered packet has trivial central restriction there. Using the raw product as the restriction would put it on the wrong form. Scaling a five-dimensional space by $u$ contributes $(u,u)^{10}(u,\det V)^4=1$, so a change of scalar cannot fix this example.

[LLS §2.1, p. 4](https://arxiv.org/pdf/2405.17407v2#page=4) gives the raw product, and §5.2 uses $\epsilon(V)$ in the central restriction. The charitable convention is to normalize against the chosen split space at this second use. This is explicit in [Mœglin–Renard (MR), §2.2, pp. 3–4 of the author text](https://perso.pages.math.cnrs.fr/users/david.renard/courtenote.pdf#page=3), [published chapter, LNM 2221, pp. 341–361](https://doi.org/10.1007/978-3-319-95231-4_8). The issue is logically separate from the Aubert sign. Over $\mathbf Q_3$ the split ternary space has raw invariant $+1$ and the quaternionic one $-1$, so the countercheck below survives either reading.

## 2. Transfer in a fixed direction

Let $H=H_x$ be the split product of odd special orthogonal groups from an involutive block flip representing $x\in C$. It has total split rank $n$, including the identity datum. Denote transferred distributions by $\mathcal T_x S(f)=S(f^H)$. Use [Ishimoto, IMRN rnae113](https://doi.org/10.1093/imrn/rnae113), [§3.1.2, Lemma 3.2, Definition 3.4 and Proposition 3.3](https://arxiv.org/pdf/2301.12143v2#page=11). The matching equation has the stable orbital integral of $f^H$ on the left and the sum of transfer factors times orbital integrals of $f$ on the right. The remark about inverse canonical adelic transfer concerns this dictionary. It does not call for another inversion. For identity endoscopy with lift $1$ the twist pairing is trivial and matching compares stable sums. Replacing the lift by central minus multiplies the transfer by $\chi_J(-I)$. This operation changes the spectral label evaluation by exactly the same sign.

Let $S_{\phi_H},S_{\psi_H}$ denote the stable split distributions with their usual Arthur normalization. In particular a stable A-distribution already evaluates its packet at the Arthur element. Three identities suffice.

1. [Ishimoto Thm. 3.11(2)–(4), (3.7), and Thm. 3.14(1), pp. 20–22](https://arxiv.org/pdf/2301.12143v2#page=21) give the **tempered** identity
$$
\mathcal T_x S_{\phi_H}=e\sum_\eta\eta(x)\Theta_{\pi_\eta}.
$$
The members are distinct and the indexing is bijective with the indicated central restriction. No starred theorem for general parameters is invoked.
2. [Hiraga, Compositio Math. 140 (2004), pp. 1625, 1627, Thms. 1.5 and 6.6](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/614729EA2490323F70C9080C4E93B96B/S0010437X04000892a.pdf/on_functoriality_of_zelevinski_involutions.pdf#page=3) gives $D_J\mathcal T_x=(-1)^{a(J)-a(H)}\mathcal T_xD_H=e\mathcal T_xD_H$. We use the theorem on stable virtual characters with ordinary endoscopic transfer, including its group and Lie algebra fundamental lemma inputs. See [§6, Thm. 6.6](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/614729EA2490323F70C9080C4E93B96B/S0010437X04000892a.pdf/on_functoriality_of_zelevinski_involutions.pdf#page=19), distinct from the conjectural packet discussion in §7. A constant rescaling of transfer for fixed datum commutes with this identity.
3. The split stable switch is $D_H S_{\phi_H}=b_H S_{\psi_H}$, with $b_H$ the evaluated beta on $H$. This is [LLS Prop. 5.6, (5.1), p. 13](https://arxiv.org/pdf/2405.17407v2#page=13), proved separately in §8. For the rank-one principal case it is elementary below. For the independent positive local argument in §4 there is also a route using MR alone.

Consequently
$$
\boxed{\mathcal T_x S_{\psi_H}
=b_H e D_J\mathcal T_x S_{\phi_H}
=b_H\sum_\eta b_{\pi_\eta}\eta(x)\Theta_{\widehat{\pi_\eta}}.}
\tag{2}
$$
The two $e$ factors have different origins. No choice of the overall transfer scalar for a fixed datum changes their ratio between the tempered and switched calculations.

### How to read the positivity requirement

For a positive packet distribution $\Pi_\nu$ in the inner endoscopic convention one asks for
$$
\mathcal T_x S_{\psi_H}=e\sum_\nu \nu(s_\psi x)\Pi_\nu .
\tag{3}
$$
Here positive means a nonnegative integral combination of irreducible characters. Neither a stable character at $s_\psi$ nor its transfer must be positive. Taking **$x=s_\psi$** in (3) removes the label weights, leaving $e$ times a positive distribution. This is a useful absolute test even without identifying the nontempered labeling.

At this particular $x$, $b_H=b_*$. Indeed the two factors separate even from odd lengths. After evaluation the former have strictly half-integral real shifts and the latter integral shifts. Bounded Weil constituents cannot match or be contragredient across these sets. Thus the number of dual pairs one can extract into GL factors of a minimal Levi is additive. Each extracted irreducible pair contributes one dimension to the split center, including paired copies at exponent zero. This proves the equality of betas. Comparing (2) at $s_\psi$ with (3) forces
$$
\boxed{\eta(s_\psi)b_*b_{\pi_\eta}=e.}
\tag{4}
$$
The coefficients have modulus one and irreducible Aubert duals are distinct. Conversely, once (4) holds, the ratio of each coefficient at $x$ to its coefficient at $1$ is $b_Hb_*\eta(x)$. The split beta ratio is the character in [LLS Lemma 5.7 and §§6.2–3](https://arxiv.org/pdf/2405.17407v2#page=17). Directly the only nonadditivity in counting the extracted pairs comes from self-dual good zero-shift types split between the two factors. For total multiplicity $m$ with $u$ on the negative side the difference of floors is
$\lfloor m/2\rfloor-\lfloor u/2\rfloor-\lfloor(m-u)/2\rfloor\equiv u(m-1)\pmod2$.
Wrong-sign zero types have even multiplicity on each side and the other pairs add. Hence $\delta(x)=b_Hb_*$ is a character, trivial on $z$ and $s_\psi$. Formula (3) then holds with $\Pi_{\eta\delta}=\Theta_{\widehat{\pi_\eta}}$.

In particular (4) is forced in all ranks wherever the MR positive anti-tempered theorem is used with the same Whittaker and pure-inner transfer. This deduction uses only positivity at one lift, without assuming that two different constructions have matched the names of the individual nontempered members. Below we give independent low-rank tests and a route that avoids taking this positivity theorem as input.

## 3. Quaternionic calibration

Let $G^*=PGL_2$, $J=D^\times/k^\times$ for the division quaternion algebra. The identifying three-space can be taken on trace-zero quaternions with the norm form, scaled to the same determinant as the split reference. Its special orthogonal group acts by conjugation. Use $\phi=S_{2,D}$ and $\psi=S_{2,A}$ with trivial Weil part. There is a single allowed character $\eta$ on $J$ because the centralizer in $SL_2$ is its center and the inner restriction is nontrivial. Thus
$$
z=s_\psi=-I,\quad \eta(s_\psi)=-1,\quad
a(G^*)=1,\quad a(J)=0,\quad e=-1.
$$
The evaluated parameter uses a split torus, so $b_*=+1$. Every representation of $J$ has $b_\pi=+1$ and is its own unsigned dual. The product in (4) is $-1$.

There is a direct verification of both transfers. On the split side $\phi$ gives Steinberg and $\psi$ gives the trivial representation. The exact sequence for functions on $\mathbf P^1(k)$ gives $[\mathrm{Ind}_B^{G^*}1]_{\rm unnormalized}=[1]+[\mathrm{St}]$. The induced character vanishes at regular elliptic elements. Hence Steinberg has value $-1$ there. This agrees with [Badulescu, local JL Thm. 2.2, pp. 7–8](https://arxiv.org/pdf/0704.2920#page=7) with $(n,d)=(1,2)$, and [Stanford JL seminar, §§1.2 and 1.4.1](https://virtualmath1.stanford.edu/~conrad/JLseminar/Notes/L20.pdf#page=2). Central characters are trivial, so the matching descends to the projective groups. On the strongly regular locus, matched classes are represented by the same quadratic algebra and element modulo scalars. For the identity datum, the tori and Weyl discriminants match and split regular classes outside the elliptic image have zero matching stable orbital integral. Weyl integration, with compatible measures, gives
$$
\mathcal T_1\Theta_{\rm St}=-\Theta_{1_J},\qquad
\mathcal T_1\Theta_{1_{G^*}}=+\Theta_{1_J}.
$$
One can equivalently obtain the first equality from tempered transfer and JL, and the second from vanishing of transfer of the full induction. The JL bijection of genuine irreducibles discards the character minus, whereas the transfer of distributions retains it. The unsigned JL correspondence does not send the split trivial representation to a discrete series.

On $PGL_2$, $D=i_Br_B-\mathrm{id}$ exchanges $1$ and $\mathrm{St}$ with positive signs by the same exact sequence and the normalized Jacquet modules. On $J$, $D=\mathrm{id}$. The minus in Hiraga is therefore visible without using any fundamental lemma. At the identity lift the switched coefficient is $e\eta(s_\psi)=+1$. At the lift $-I$ it is $e=-1$. Neither changing this lift nor inserting the JL minus twice can make $\eta(s_\psi)b_*b_\pi=+1$ in the fixed conventions. Quadratic twists via determinant and reduced norm give the same test.

### What the printed v2 symbols allow

In [LLS pp. 14–15, immediately after Lemma 5.7](https://arxiv.org/pdf/2405.17407v2#page=14) the expression before expanding the tempered transfer is $e\delta(x)b_*D_J\mathcal T_x S_{\phi_H}$. Substituting their §5.2(b-2) for the tempered parameter introduces another $e$. The displayed expansion retains a single $e$. With the literal §5.1 betas, v2 Proposition 5.8 would give $+1$ in the quaternionic test. Its (5.2) would require $-\Pi_\eta=+\Theta_{1_J}$ since the correction character is trivial on the center. In particular this cannot be salvaged by allowing a larger positive packet. Equivalently test against the normalized idempotent of the whole compact group $J$. The right side is one and the left side nonpositive. This is a failure of simultaneous readings, independent of a guess about authorial intent.

The most economical compatible readings are the following.

| Convention | Adjustments needed |
|---|---|
| Actual $D_J$, literal split $b_*$ | Put $e$ on the right of Proposition 5.8 and multiply the right of (5.2) by $e$. Retain (3). |
| Beta measured relative to $J$ | Write $\widetilde b_J(\lambda_\psi)=(-1)^{a(J)-\dim A_{M_{\lambda_\psi}^*}}=e b_*$. Then the sign-free product and (5.2) hold with this beta. The exponent is a rank difference, potentially negative. In the correction character use $\alpha(J,H)\widetilde b_J b_H$ where $\alpha(J,H)=(-1)^{a(J)-a(H)}$. |
| Common split rank on the representation side | Use $\widetilde D_J=eD_J$, so $\widetilde b_\pi=e b_\pi$ and $\widetilde D_J\mathcal T_x=\mathcal T_xD_H$ for the full-rank data. Keep the split parameter beta. |
| Rank-adjusted operators on both sides | Put $\mathscr D_X=(-1)^{a(X)}D_X$. Now transfer commutes, and the product of the two adjusted betas is $e b_* b_\pi$. |

The second row explains why using the same symbol $r(G)$ twice in [LLS §7.2, p. 22](https://arxiv.org/pdf/2405.17407v2#page=22) can produce the expected sign-free formula. With the literal definitions the evaluated beta in the supercuspidal calculation uses $a(G^*)$ and the representation beta uses $a(J)$. The other parity factors cancel, leaving $e$. With the second row one must also change the prefactor of $D_J\mathcal T_x$ to $\delta(x)\widetilde b_J$. Retaining every displayed factor simultaneously would mix the conventions.

Multiplying the transfer itself by $e$ removes the prefactor in **both** tempered and switched character relations. It leaves the discrepancy in their comparison unchanged. Replacing $s_\psi$ by $zs_\psi$ changes the packet weights on the inner form, but then the endoscopic lifts or (3) must change too. In the quaternionic example quotienting first by $z$ would leave no character with the required central restriction. None of these is a free local sign choice.

A second reason to avoid an unqualified induction citation is visible in [LLS Definition 7.3(b-2), Lemma 7.4 and the verification on p. 23](https://arxiv.org/pdf/2405.17407v2#page=22). The replacement $S_a\mapsto S_{a-2}$ in the definition lowers standard degree by $2\dim\rho$. The displayed string of $a-1$ general linear factors in the lemma lowers it by $2(a-1)\dim\rho$, agreeing with **removing both** $S_a,S_{a-2}$ in the later computation. For $S_4+S_2$ these give residual degrees four and zero. Reading the second operation in that proof resolves the dimension count. We do not need any such recursive repair in the cases below.

## 4. An alternate source and a direct dimension-five check

MR [§2.1, p. 2](https://perso.pages.math.cnrs.fr/users/david.renard/courtenote.pdf#page=2) explicitly normalizes by Whittaker and pure-inner data and puts the Kottwitz sign outside the evaluation at $s_\psi x$. Their §2.2 gives the central covariance. Their [§4.1, pp. 12–13](https://perso.pages.math.cnrs.fr/users/david.renard/courtenote.pdf#page=12) calls parameters trivial on the Deligne $SL_2$ unipotent and states that each allowed distribution is the absolute Aubert dual of a tempered representation after a label permutation. In their proof the rank-adjusted operator commutes with transfer. The paragraph defining $\sigma(\epsilon)$ explicitly replaces the inner normalization by the quasi-split one using the Kottwitz sign. This is the last row of the table. The asserted theorem, in particular its absolute-value formulation, is compatible with (4). We use its statement separately from the v2 expansion. The portable argument for exclusively even strings needs only the identity transfer and the central value, so no comparison of a noncentral endoscopic lift between two papers is needed.

Indeed if $s_\psi=z$, MR gives
$$
\mathcal T_1 S_\psi=e\chi_J(-I)\sum_{\nu}\Pi_\nu=\sum_\nu\Pi_\nu
$$
at finite places. The sum is multiplicity free by their signed permutation of the tempered packet and injectivity of unsigned Aubert duality. This argument works in every odd orthogonal rank for anti-tempered parameters consisting entirely of even strings. Alternatively (2) gives all coefficients up to signs, and the following dimension-five computation fixes them without using MR §4.1.

### Exhaustion on the nonsplit $SO_5$

Here $a(J)=1$, $a(G^*)=2$. Every non-supercuspidal has proper cuspidal Levi with one split central dimension, so $b_\pi=+1$, whereas a supercuspidal has $b_\pi=-1$. Use [MR §3.5, Corollary, p. 10](https://perso.pages.math.cnrs.fr/users/david.renard/courtenote.pdf#page=10), also restated in [LLS Thm. 7.2](https://arxiv.org/pdf/2405.17407v2#page=21). A discrete parameter must have no gaps in each Jordan chain and the character must alternate, starting with minus on a size-two block. This is a tempered input. For the two single-block rows of the global application even the distinction of individual labels within a two-member tempered packet is immaterial.

In the table $S_a$ denotes the Deligne factor **before** switching, $\chi,\chi'$ are quadratic or trivial lines, $T$ is an irreducible orthogonal Weil plane, $U$ an irreducible symplectic Weil plane, and $P$ a symplectic Weil plane consisting of two inverse lines, possibly equal. In a mixed row put $t=\eta(\chi S_2)$. The identity coefficient is $b_*b_\pi$.

| Tempered switch on the four-dimensional standard space | Allowed inner labels | $\eta(s_\psi)$ | $b_*$ | $b_\pi$ | Identity coefficient |
|---|---:|---:|---:|---:|---:|
| $\chi S_4$ | 1 | $-1$ | $+1$ | $+1$ | $+1$ |
| $T S_2$ | 1 | $-1$ | $-1$ | $-1$ | $+1$ |
| $\chi S_2+\chi' S_2$, distinct | 2 | $-1$ | $+1$ | $+1$ | $+1$ |
| $\chi S_2+U$ | 2 | $t$ | $-1$ | $t$ | $-t$ |
| $\chi S_2+P$ | 1 | $-1$ | $+1$ | $+1$ | $+1$ |

For $S_4$ the gap at two excludes supercuspidality. For $T S_2$ the unique label starts with minus and there is one extracted $GL_2$ pair after evaluation. For distinct quadratic lines the two signs have product minus, so one violates the initial condition. The evaluation is toral. For $\chi S_2+U$, the other sign is $-t$. The parameter is discrete, the alternating condition holds exactly for $t=-1$, and the evaluation extracts just one $GL_1$. For $\chi S_2+P$ the plane contributes no component and the parameter is nondiscrete. Two $GL_1$ pairs are extracted. In every row $b_*b_\pi=e\eta(s_\psi)$. The mixed row shows why demanding positive **identity transfer** in general is too strong. At $x=s_\psi$ both coefficients become negative, as (3) requires on this form.

For completeness a doubled $\chi S_2$ and a non-self-dual inverse pair times $S_2$ both have $z=1$ in the component group and give no inner member. A size-three chain would require even-dimensional symplectic multiplicity or a partner, impossible in degree four. With only size-one blocks the parameter is unchanged by switching. A discrete parameter then has $b_*=+1$ and only supercuspidals. A relevant nondiscrete one has one extracted $GL_1$ and a discrete residual symplectic plane, giving $b_*=-1$ and nonsupercuspidal members. More extracted rank makes it irrelevant. This proves the sign check for the remaining cases as well. The mixed check requires the ordinary matching of tempered Whittaker labels, fixed by the pure-inner character identities. It makes no assertion about a parameter where both $SL_2$ factors act nontrivially.

## 5. Consequences for the global repair

For the two single-block parameters $\chi[4]$ and $T[2]$ over a totally real field with compact real groups, the finite switched formulas in the [referee note, (3.1)](https://github.com/jawest/langlands-atg/blob/58bae3be708deb637d8cd5aad6ee69c9b36f4207/research/reductive-reciprocity/FIELD-CUT-SO5-REFEREE.md#L56-L77) are unchanged. At finite places $T$ here denotes the localization of a bounded orthogonal cuspidal plane, with no Deligne operator. Its irreducible or two-distinct-self-dual-line cases are exactly the nonzero inner rows, with one or two choices. A reducible plane of determinant one has the excluded paired form, and an irreducible orthogonal plane cannot have determinant one since over $\mathbf C$ the connected orthogonal torus acts reducibly. Thus the criterion $\det T_v\ne1$ as a character at every nonsplit finite place stands. The signs of the nonempty identity coefficients are actually positive, by either argument of §4. The relative character $b_H b_*\eta(x)$ for several blocks also survives, since any uniform sign in the transfer cancels in the ratio.

There are three separate global points.

* The stabilization input is [Ishimoto §5.1 and Prop. 5.1](https://arxiv.org/pdf/2301.12143v2#page=50) together with the regular real projection as in [Taïbi, proof of Thm. 4.0.1, pp. 27–30](https://arxiv.org/pdf/1510.08395#page=28). Ishimoto Thm. 3.14(2) proves general near-equivalence decomposition and a generic multiplicity statement. It does not license the general starred inner multiplicity formula. For the single-block projection one needs the actual projected trace identity with coefficient one. The unitary GL support has a single string, so a proper partition into two smaller odd groups cannot produce that support. In particular $T|\cdot|^{1/2}$ and $T|\cdot|^{-1/2}$ are not unitary cuspidals that can be assigned separately to two factors. The sign audit leaves this projection step as a distinct premise when used outside the setting of the referee note.
* Even if one retains only (2), after that projection each candidate tensor has coefficient of absolute value one or is absent. At fixed compact type and level the spectral side is a finite sum of characters of simple Hecke modules. The candidate side is finite there as well, with the unique unramified choices away from the level and bad set. Distinct candidates remain distinct by the fixed-vector equivalence for the level idempotent. Passing to the finite-dimensional image algebra on the combined modules and its semisimple quotient separates their traces. A negative coefficient cannot equal a spectral multiplicity. Every smooth candidate is detected at some level. Thus the global positivity argument works without using v2 Proposition 5.8 or the absolute local comparison in MR §4.1. No pointwise positivity of orbital integrals is involved.
* For $F=\mathbf Q(\sqrt3)$ the two compact real forms have relative Hasse sign $-1$ each and real Kottwitz sign $(-1)^3=-1$ each. The real sign uses the symmetric-space half-dimension, **not** the finite split-rank formula. At finite places the raw split invariant in degree five is always plus, including above 2 since the Hamilton Brauer invariant $1/2$ is multiplied by local degree two. Hilbert reciprocity forces an even number of finite nonsplit places. An erroneous uniform local minus at each of these would be invisible in their product. Thus a successful four-tensor global example alone cannot calibrate the sign. Conversely over $\mathbf Q$ the positive five-square form has just one nonsplit finite place, at 2, by the raw and relative computation in §1. The everywhere trivial representation occurs once by invariance, belongs to the principal string at good places, and has positive compact identity coefficient $e_\infty\chi_\infty(-I)=+1$. A spurious finite minus would contradict the projected single-block trace in this example. This control explains why relying on even cardinality is insufficient.

No revision to a separate Saito–Kurokawa argument is implied. In particular the mixed **anti-tempered** row in §4 cannot cover local data with a nontrivial Deligne chain alongside a nontrivial Arthur chain. Nor is this a proof of an unrestricted global inner classification.

### Suggested review wording

> We use the split stable Aubert identity and Hiraga’s signed commutation with transfer, starting from Ishimoto’s tempered character identity. In these conventions the two finite rank signs cancel, giving (3.1). For the single even strings the identity transfer has positive coefficients, also consistent with Mœglin–Renard §4.1. We do not use the absolute inner sign in arXiv:2405.17407v2, Proposition 5.8 or (5.2). Reading both betas literally there gives a discrepancy on quaternionic $SO_3$. Using the inner rank in the prefactor of the evaluated beta restores the sign-free product if the transfer prefactors are changed accordingly. This comparison concerns that preprint version only.

## 6. Reproducible sign tests

The code verifies the table from the rank and supercuspidality inputs, tests the split beta ratio on multiplicities and checks the parity of the supercuspidal chains in §7.2 of v2. The representation-theoretic inputs are proved or cited above.

~~~python
from itertools import product
def sign(n):
    return (-1)**(n%2)

# split rank, inner rank, extracted GL count, supercuspidal, eta(s)
rows = [(1,0,1,True,-1), (2,1,2,False,-1), (2,1,1,True,-1)]
for a,b in product([1,-1], repeat=2):
    if a*b == -1:
        rows.append((2,1,2,a==b==-1,a*b))   # distinct lines
        rows.append((2,1,1,a==-1,a))         # line and symplectic plane
rows += [(2,1,2,False,-1), (2,1,0,True,1), (2,1,1,False,1)]
for n,r,f,cusp,s in rows:
    e=sign(r-n)
    bstar=sign(n-f)
    bpi=sign(r-(0 if cusp else 1))
    assert s*bstar*bpi==e==-1
    assert s*sign(r-f)*bpi==1
    assert s*bstar*sign(n-(0 if cusp else 1))==1
    assert e*e*bstar*bpi==e*s

for m in range(33):
    for u in range(m+1):
        assert sign(m//2-u//2-(m-u)//2)==sign(u*(m-1))
    assert sign(m*(m-1)//2 + m//2)==1  # odd chain
    assert sign(m*(m+1)//2)==sign(sum(range(1,m+1)))  # even chain
for real_places in range(1,9):
    assert sign(real_places)*sign(real_places%2)==1
assert 4+2-2 != 4+2-2*(4-1)  # two readings of (b-2)
print(len(rows), "local cases passed, including both mixed labels")
~~~

The reliable invariant is the coefficient of a fixed transferred distribution with a fixed lift. Signs can move between the operator, the beta and the transfer notation. The character at central minus and the distinction between an irreducible and its signed Grothendieck class must travel with them.

