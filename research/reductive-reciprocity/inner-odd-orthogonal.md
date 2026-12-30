# Inner forms of odd special orthogonal groups over totally real fields: regular generic reciprocity, a compact $\mathrm{SO}_7$, and the symplectic gap

**Research draft, 30 December 2026, branch `review/claude-classical-inner` (from `main` at `fb6c915`).** This draft opens the README row *Other split GSp and classical inner forms*, starting with non-quasi-split $\mathrm{SO}_{2n+1}$. It is a scoped conditional deduction, not a Lean proof. It follows the structure of [pure-inner unitary groups](pure-inner-unitary.md) and complements [split $\mathrm{SO}_{2n+1}$](split-odd-orthogonal.md), whose L-algebraic locus is disjoint from the one treated here (Lemma 3.3). The finite replay for §6 is [`checks/compact_so7_level_one.py`](checks/compact_so7_level_one.py).

## 0. Summary

Let $F$ be totally real and $G=\mathrm{SO}(V)$ for any quadratic space $V$ of dimension $2n+1$ over $F$. The **locus** consists of multiplicity-free sums of absolutely irreducible geometric Galois representations, each with an alternating pairing into one common odd Tate twist and with regular Hodge–Tate weights. On the automorphic side these are the regular, C-algebraic, discrete generic Arthur parameters of $\mathrm{SO}_{2n+1}$.

| Result | Scope | Inputs | Status |
|---|---|---|---|
| **Theorem 1(i)** arithmetic parametrization | all $n$, odd normalizing weight $w$ | `gln` GL1–GL5 | Proved, conditional on the pinned GL statements |
| **Theorem 1(ii)–(iv)** labels, product rule, multiplicity one, cuspidality | **every** inner form $\mathrm{SO}(V)$, including forms non-split at finite places and compact at infinity | Arthur (A), Ishimoto (I), Wallach (W) | Proved. Residual occurrence is impossible on the locus, so cuspidal and discrete multiplicities agree and lie in $\{0,1\}$. |
| **Theorem 1(v)** finite Weil–Deligne comparison | every finite place, including $v\mid\ell$ and places where $G_v$ is non-split | GL3, (I), GGP | Proved, including monodromy, up to $\mathrm{Sp}_{2n}(\mathbf C)$-conjugacy |
| **Theorem 1(vi)** independent route | $G$ split at every finite place | Taïbi (T) | The same rule, with the same labels |
| **Proposition 6.2** compact $\mathrm{SO}(E_7)$ over $\mathbf Q$ | $\Delta_{19,7}\boxplus\Delta_{11}$ and relatives | §6, plus (CR) for the existence of $\Delta_{19,7}$ | Occurs once and is cuspidal. $\Delta_{19,7}\boxplus\Delta_{21}$ and every $\Delta_a\boxplus\Delta_b\boxplus\Delta_c$ do not occur, although every local packet is nonempty. A 23-weight finite replay agrees with the rule. |
| **§7** inner forms of $\mathrm{Sp}_{2n}$ | quaternionic unitary groups split at all finite places | (T) | The arithmetic side, cuspidality, the finite Weil–Deligne comparison and stable parameters carry over. **For $r\ge2$ blocks a step of Taïbi's argument (arXiv v1) fails** (Lemma 7.1). The missing input is isolated as (Ø) and is not assumed. |

Four points are new relative to the existing rows.

1. **Parity.** Regularity forces the normalizing weight $w$ to be odd, so the Galois objects have multiplier an odd power of the cyclotomic character. The split note's trivial-multiplier locus contains no regular objects over a totally real field.
2. **Coverage.** Ishimoto's theorem removes the condition of quasi-splitness at finite places from Taïbi's. Non-split finite places impose an explicit Galois-side relevance test (Corollary 5.2).
3. **Finiteness.** Because $\mathrm{Sp}_{2n}$ is simply connected, unramified places carry no labels. The global rule is a finite computation over the ramified and real places.
4. **The symplectic test fails at an identifiable step.** In Taïbi's argument (arXiv v1) for inner forms of $\mathrm{Sp}_{2n}$, an outer automorphism of an even orthogonal endoscopic factor is treated as an automorphism of the refined endoscopic datum. It is not: it changes the sign of the lift $\dot s$, and the transfers become anti-invariant.

## 1. Conventions and statement

Let $F$ be a totally real number field. Fix $n\ge1$, a prime $\ell$, an identification $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$, and an **odd** integer $w$. Write $\nu=|\cdot|_{\mathbf A_F}$; on general linear groups norm twists are composed with the determinant. As in the [unitary note](pure-inner-unitary.md#1-conventions-and-statement), Satake eigenvalues match geometric Frobenius, and $\mu_w$ is the rank-one Galois character corresponding to $\nu^{-w}$.

Let $G^*=\mathrm{SO}_{2n+1}$ be split, with $\widehat G=\mathrm{Sp}_{2n}(\mathbf C)$ and standard representation $\mathrm{Std}$ of degree $2n$.

**Inner forms.** Since $G^*$ is adjoint, inner forms, inner twists and pure inner twists of $G^*$ correspond bijectively to $H^1(F,G^*)$. Every one is $\mathrm{SO}(V)$ for a quadratic space $V$ of dimension $2n+1$ ([Ishimoto §2.2, p. 6](https://arxiv.org/pdf/2301.12143v2#page=6)). Let $\chi_{G_v}$ be the Kottwitz character of $\pi_0(Z(\widehat G)^\Gamma)=\{\pm1\}$ attached to $G_v$. Then
$$\prod_v\chi_{G_v}(-1)=1$$
by [Ishimoto (2.2)](https://arxiv.org/pdf/2301.12143v2#page=6).

* At a finite place there are two inner forms, and $\chi_{G_v}$ is trivial exactly when $G_v$ is split.
* At a real place $G_v\simeq\mathrm{SO}(p_v,q_v)$ with $p_v+q_v=2n+1$. Exactly one of $p_v,q_v$ is odd; write it as $1+2a_v$, so the other is $2b_v$ with $a_v+b_v=n$. Then
$$\chi_{G_v}(-1)=(-1)^{n(n-1)/2+a_v}$$
([Taïbi §3.1.1, p. 12, and Proposition 3.1.2(1), p. 14](https://arxiv.org/pdf/1510.08395v1#page=12)). Equivalently $\chi_{G_v}$ is trivial iff $p_v-q_v\equiv\pm1\pmod8$ ([Ishimoto §2.2](https://arxiv.org/pdf/2301.12143v2#page=6)). Indeed, with $p-q=1+4a-2n$ and $n=2m$ or $2m+1$, both conditions say $a\equiv m\pmod2$. The group $G_v$ is quasi-split iff $a_v=\lfloor n/2\rfloor$, and compact iff $a_v=n$.

A generic parameter has trivial Arthur $\mathrm{SL}_2$. Its local Weil–Deligne parameters may still have monodromy.

### 1.1. Arithmetic objects

Let $\mathcal R_{n,w}(F)$ be the set of unordered sums, up to isomorphism,
$$R=\bigoplus_{i=1}^rR_i,\qquad R_i:\Gamma_F\to\mathrm{GL}_{2n_i}(\overline{\mathbf Q}_\ell),\qquad \sum_in_i=n,$$
satisfying the following conditions.

* The $R_i$ are pairwise nonisomorphic, absolutely irreducible and geometric: continuous, unramified almost everywhere and de Rham above $\ell$.
* For each $i$ there is an invertible $J_i$ with
$$J_i^{t}=-J_i,\qquad R_i(g)^tJ_iR_i(g)=\mu_w(g)J_i\quad(g\in\Gamma_F).\tag{1}$$
* **(reg)** For every embedding $F\hookrightarrow\overline{\mathbf Q}_\ell$, the $2n$ Hodge–Tate weights of $R$ are pairwise distinct.

The matrices $J_i$ are not part of the datum. Since all blocks share the multiplier $\mu_w$, $R$ carries a symplectic similitude structure.

### 1.2. Automorphic parameters

Let $\mathcal P_{n,w}(F)$ be the set of formal unordered sums $\psi=\boxplus_{i=1}^r\pi_i[1]$ satisfying the following conditions.

1. Each $\pi_i$ is a unitary cuspidal automorphic representation of $\mathrm{GL}_{2n_i}(\mathbf A_F)$; the $\pi_i$ are pairwise distinct; $\sum n_i=n$.
2. **(sign)** The partial $L^S(s,\pi_i,\wedge^2)$ has a pole at $s=1$.
3. **(arith)** $A_i=\pi_i\nu^{-w/2}$ is L-algebraic.
4. **(reg)** At every real place $v$, the $2n$ eigenvalues of the infinitesimal character of $\bigoplus_i\mathrm{rec}(\pi_{i,v})$ are pairwise distinct.

Conditions 1–2 say exactly that $\psi$ is a discrete generic parameter for $G^*$, an element of Arthur's $\widetilde\Psi_{\mathrm{disc}}(\mathrm{SO}_{2n+1})$ with all $d_i=1$ ([Taïbi §2.4, p. 7](https://arxiv.org/pdf/1510.08395v1#page=7)). By Lemma 3.3, conditions 3–4 make it *algebraic regular* at every real place in the sense of Taïbi, that is, C-algebraic regular.

For each place $v$, the parameter $\phi_v=\bigoplus_i\mathrm{rec}(\pi_{i,v})$ factors through $\mathrm{Std}$ as a parameter $\phi_v:L_{F_v}\to\mathrm{Sp}_{2n}(\mathbf C)$, well defined up to conjugacy ([Arthur Theorem 1.4.2, as recalled in Taïbi §2.2, p. 5](https://arxiv.org/pdf/1510.08395v1#page=5)).

### 1.3. Sign groups

Use additive notation for component groups and multiplicative notation for characters. Globally put
$$A=\bigoplus_{i=1}^r\mathbf F_2e_i=\pi_0\bigl(\mathrm{Cent}(\psi,\widehat G)\bigr),\qquad z_\psi=\sum_ie_i,$$
so that $e_i$ is $-1$ on the $i$-th block and $z_\psi$ is the central $-1$. Locally put $A_v=\pi_0(\mathrm{Cent}(\phi_v,\widehat G))$, with $z_v$ the image of $-1$ and $d_v:A\to A_v$ the localization. For a label $\eta_v\in\widehat{A_v}$, write $d_v^*\eta_v=\eta_v\circ d_v$. Let
$$I_v(G)\subseteq\widehat{A_v}$$
be the set of labels of the actual members of the local packet $\Pi_{\phi_v}(G_v)$.

### Theorem 1 (conditional generic reciprocity for $\mathrm{SO}(V)$)

Assume the hypotheses of §2.

**(i) Arithmetic parametrization.** There is a bijection $\mathcal R_{n,w}(F)\leftrightarrow\mathcal P_{n,w}(F)$ sending $R_i$ to $\pi_i=A_i\nu^{w/2}$, where $A_i$ is the general linear partner of $R_i$. The analogous sets for even $w$ are empty, by Lemma 3.3, which is why $w$ is fixed odd.

**(ii) Quasi-split realization.** Every $\psi\in\mathcal P_{n,w}(F)$ occurs in $L^2_{\mathrm{disc}}(G^*)$, through the member with all labels trivial, and with multiplicity one.

**(iii) Arbitrary inner form.** For every $G=\mathrm{SO}(V)$ there is a decomposition
$$L^2_{\mathrm{disc},\psi}\bigl(G(F)\backslash G(\mathbf A_F)\bigr)\simeq\bigoplus\ \textstyle\bigotimes_v'\pi_v,$$
over tuples $\pi_v\in\Pi_{\phi_v}(G_v)$ with labels $\eta_v\in I_v(G)$, $\eta_v=1$ for almost all $v$, satisfying
$$\boxed{\ \prod_v d_v^*\eta_v=1\ \text{ on }A.\ }\tag{2}$$
The label sets $I_v(G)$ are given explicitly in §4.2. Each such product occurs exactly once, and different tuples or different $\psi$ give nonisomorphic representations. Only places in the finite set $D_\psi$ of §4.4 carry nontrivial labels.

**(iv) Cuspidality and recovery.** Every representation in (iii) is cuspidal; on this locus $L^2_{\mathrm{disc},\psi}=L^2_{\mathrm{cusp},\psi}$. An occurring $\pi$ determines $\psi$, hence $R$, uniquely for fixed $w,\ell,\iota$. Nonempty fibres correspond to near-equivalence classes. Individual representations correspond to $R$ together with labels satisfying (2).

**(v) Local comparison.** At every finite place $v$, including $v\mid\ell$ and places where $G_v$ is non-split, the Langlands parameter of $\pi_v$ is $\phi_v$, and
$$\iota\,\mathrm{WD}_v(R)^{\mathrm{F\text{-}ss}}\otimes|\cdot|_v^{w/2}\simeq\mathrm{Std}\circ\phi_v,\tag{3}$$
monodromy included. The general linear class in (3) determines the $\mathrm{Sp}_{2n}(\mathbf C)$-class of $\phi_v$. At a real place, $\phi_v=\bigoplus_jI(\tau_{v,j})$ is read off from the Hodge–Tate weights, and $\pi_v$ is the discrete series of $G_v$ with label $\eta_v$.

**(vi) Independent route.** If $G$ is split at every finite place, (iii) with the same labels is also [Taïbi Theorem 4.0.1, p. 27](https://arxiv.org/pdf/1510.08395v1#page=27). Take $S=\{v\mid\infty: G_v\text{ not quasi-split}\}$ when this is nonempty; otherwise $G=G^*$ and (A) applies.

**Excluded.** Repeated blocks, nontrivial Arthur factors, even $w$, nonregular parameters for the explicit real labels, even orthogonal inner forms, and inner forms of $\mathrm{Sp}_{2n}$, which are treated separately in §7.

## 2. Inputs and their roles

### 2.1. Arithmetic input from `gln`

Fix [`constantterm/gln` at `9924a35`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean). We assume the classical interpretation of the following statements, with compatible field, class-field-theory and local-Langlands normalizations, exactly as in [§2.1 of the unitary note](pure-inner-unitary.md#21-arithmetic-input-from-the-general-linear-challenge).

**GL1 (existence, uniqueness, irreducibility, duality, twists).** These are [Existence](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24819-L24822), [Corresponds](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24777-L24783), [IsGeometric and Matches](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19484-L19502), and [DualIsContragredient and Twist](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24790-L24796) within [ExactOperations](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24823-L24824). Irreducible representations correspond to cuspidal blocks.

**GL2 (exact normalization and temperedness).** For a cuspidal block $A$ of weight $\mathrm{wt}$, the twist $A\nu^{\mathrm{wt}/2}$ is unitary and tempered at **every** place ([IsExact.tempered](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19506-L19507)). Hodge–Tate weights match archimedean parameters by [IsExact.weights](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19510-L19512): a weight $b$ contributes $(\mathrm{wt}-2b,-\mathrm{wt}/2)$ to [the complex parameter](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L1768-L1771).

**GL3 (strong finite-place comparison).** At every finite place the Frobenius-semisimple Weil–Deligne representation exists and its parameter equals the local Langlands parameter. See [Corresponds.weilDeligne](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24783), [IsLocalReciprocityFinite](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24663), [IsWeilDeligne](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L9545-L9547) and [IsFontaineWith](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L3826-L3838). The construction is Grothendieck's away from $\ell$ and Fontaine's potentially semistable one above $\ell$, with the monodromy operator in both cases.

**GL4 (square lifts and the pole dictionary).** [Lifts](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L34-L42) supplies the lifts $Y_\pm(\Pi)$ along $\mathrm{Sym}^2$ and $\wedge^2$ as isobaric representations. They are unitary when $\Pi$ is, and a degree-two lift turns a twist by $\nu^x$ into one by $\nu^{2x}$. [Squares](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L44-L54) records three things: for self-dual cuspidal unitary $\Pi$, exactly one of $Y_+,Y_-$ has a pole at the boundary point; a pole of $Y_-$ forces even rank; and the pole corresponds to a pairing of the indicated parity on the Galois side. With the holomorphy and nonvanishing of $L^S(s,\sigma)$ at $s=1$ for unitary cuspidal $\sigma\neq\mathbf 1$ (Jacquet–Shalika), the pole order of $L^S(s,\Pi,\wedge^2)$ at $1$ is the multiplicity of $\mathbf 1$ in $Y_-(\Pi)$.

**GL5 (polarized square constituent test).** [Signs.squares](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L44-L49) (also [Challenge.lean L34735](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L34735-L34739)). If $\rho$ corresponds to a cuspidal family and $\mu$ to a Hecke character $\eta$, then $\eta$ is a constituent of $Y_e$ iff there is an invertible $J$ with $J^t=eJ$ and $\rho^tJ\rho=\mu J$. We use $e=-1$ and $\mu=\mu_w$.

### 2.2. Classical inputs

* **(A) Arthur's classification for quasi-split classical groups.** We use Theorems 1.4.1–1.4.2 (sign and local factorization), 1.5.1–1.5.2 (local packets and the multiplicity formula) and 2.2.1 for $\mathrm{SO}_{2n+1}$, $\mathrm{Sp}_{2n}$ and $\mathrm{SO}_{2n}^\alpha$, including Lemma 7.3.4 (unramified members). As in the [G₂ note](split-g2-all-places.md), this is a named input. For status see [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin, p. 5](https://arxiv.org/pdf/2410.13504v3#page=5), which proves all unproven assertions except the twisted weighted fundamental lemma, and [Halleck-Dubé, arXiv:2611.26750](https://arxiv.org/abs/2611.26750), which states that it proves that lemma.
* **(I) Ishimoto, *The endoscopic classification of representations of non-quasi-split odd special orthogonal groups*, IMRN 2024 (14), 10939–11012, [arXiv:2301.12143v2](https://arxiv.org/abs/2301.12143).** We use [Theorem 3.14 (p. 22)](https://arxiv.org/pdf/2301.12143v2#page=22) for generic parameters and every inner form over every global field. This comprises:
  * [Theorem 3.11 (p. 21)](https://arxiv.org/pdf/2301.12143v2#page=21): local packets; a bijection $\Pi_\phi(G)\to\mathrm{Irr}(S_\phi,\chi_G)$ at $p$-adic places and an injection at real places for bounded $\phi$; endoscopic character relations; and disjointness of packets;
  * Theorem 3.12: decomposition into near-equivalence classes;
  * Theorem 3.13: the multiplicity formula with $\varepsilon_\psi=1$ for generic $\psi$.

  It rests on (A), on the KMSW method, and on the ordinary stabilization of the trace formula for $G$.
* **(T) Taïbi, *Arthur's multiplicity formula for certain inner forms of special orthogonal and symplectic groups*, JEMS 21 (2019) 839–871, [arXiv:1510.08395v1](https://arxiv.org/abs/1510.08395).** We use:
  * [§3.1 (p. 10)](https://arxiv.org/pdf/1510.08395v1#page=10): $F$ totally real;
  * [§3.1.1 (pp. 11–12)](https://arxiv.org/pdf/1510.08395v1#page=11): the explicit map $H^1(\mathbf R,T^*)\to H^1(\mathbf R,G^*)$ with signatures and Kottwitz characters;
  * [Proposition 3.1.2 (p. 14)](https://arxiv.org/pdf/1510.08395v1#page=14): the global forms;
  * [§3.2.1 (pp. 17–18)](https://arxiv.org/pdf/1510.08395v1#page=17): the Shelstad–Kaletha labels;
  * [Proposition 3.2.6 (p. 23)](https://arxiv.org/pdf/1510.08395v1#page=23);
  * [§3.4 (pp. 25–26)](https://arxiv.org/pdf/1510.08395v1#page=25): adelic packets;
  * [Theorem 4.0.1 (p. 27)](https://arxiv.org/pdf/1510.08395v1#page=27).

  arXiv has only v1. The published version was not consulted for the point of §7.
* **(K) Kaletha, *Rigid inner forms of real and p-adic groups*, Ann. of Math. 184 (2016), [arXiv:1304.3292v5](https://arxiv.org/abs/1304.3292).** We use [§5.3, the definition of isomorphisms of refined data (p. 34), formula (5.1) and Proposition 5.6 (p. 36)](https://arxiv.org/pdf/1304.3292v5#page=34). For $\mathrm{SO}_{2n+1}$ one takes $Z=1$, and rigid inner twists are pure.
* **(W) Wallach**, *On the constant term of a square integrable automorphic form*, [Theorem 4.3](https://mathweb.ucsd.edu/~nwallach/tempered-cuspidal.pdf#page=8).
* **(GGP) Gan–Gross–Prasad**, [Theorem 8.1 (p. 26)](https://arxiv.org/pdf/0909.2999#page=26): a symplectic $2n$-dimensional, or orthogonal odd-dimensional, representation of $L_{F_v}$ determines the Langlands parameter of $\mathrm{SO}_{2n+1}$, resp. $\mathrm{Sp}_{2n}$.
* **(CR) Chenevier–Renard**, *Level one algebraic cusp forms of classical groups of small ranks*, Mem. AMS 237 (2015), [arXiv:1207.0724v3](https://arxiv.org/abs/1207.0724). This is used only to name and supply $\Delta_{19,7}$ in §6: [definition of $\Delta_{w,v}$ (p. 52)](https://arxiv.org/pdf/1207.0724v3#page=52) and [$S(19,7)=1$ (p. 16)](https://arxiv.org/pdf/1207.0724v3#page=16). Their [Table 12 (p. 110)](https://arxiv.org/pdf/1207.0724v3#page=110) serves only as a cross-check.

### 2.3. Division of the argument

GL1–GL5 identify the polarized Galois sums with the signed general linear data. (A) and (I), or (A) and (T) on the sublocus where $G$ is split at all finite places, construct the packets and decide occurrence. Wallach's theorem separates cuspidal from residual spectrum. No orthogonal multiplicity statement is deduced from `gln`.

## 3. Arithmetic data and formal parameters

**Lemma 3.1 (self-duality and unitarity).** Let $R_i$ satisfy (1), and let $A_i$ be its partner under GL1. Then $\pi_i=A_i\nu^{w/2}$ is self-dual, unitary and tempered at every place.

*Proof.* Equation (1) gives $R_i\simeq R_i^\vee\otimes\mu_w$. By GL1 (contragredient, twist and uniqueness), $A_i\simeq A_i^\vee\nu^{-w}$, which says $\pi_i\simeq\pi_i^\vee$. Write $\pi_i=\pi_i^0\nu^x$ with $\pi_i^0$ unitary and $x$ real. Self-duality and comparison of the absolute values of central characters give $x=-x$, so $x=0$. Hence the weight attached to $A_i$ by GL2 is $w$, and GL2 gives temperedness everywhere. $\square$

**Lemma 3.2 (sign).** $R_i$ admits $J_i$ as in (1) if and only if $L^S(s,\pi_i,\wedge^2)$ has a pole at $s=1$.

*Proof.* By GL5 with $e=-1$ and the pair $(\mu_w,\nu^{-w})$, $R_i$ admits $J_i$ iff $\nu^{-w}$ is a constituent of $Y_-(A_i)$. By the degree-two twist law of GL4, $Y_-(A_i)=Y_-(\pi_i)\nu^{-w}$. So the condition says $\mathbf 1\subset Y_-(\pi_i)$, which is equivalent to the pole by GL4. The converse direction reverses each equivalence, starting from GL1 existence. $\square$

**Lemma 3.3 (real places and the parity of $w$).** Let $\psi$ satisfy 1–3 of §1.2, together with (reg) at a real place $v$. Then $\phi_v=\bigoplus_{j=1}^nI(\tau_{v,j})$ with
$$\tau_{v,1}>\cdots>\tau_{v,n}>0,\qquad \tau_{v,j}\in\tfrac12+\mathbf Z,\qquad I(\tau)=\mathrm{Ind}_{\mathbf C^\times}^{W_{\mathbf R}}\bigl((z/\bar z)^{\tau}\bigr),$$
where $(z/\bar z)^{\tau}:=(z/|z|)^{2\tau}$ for $\tau\in\frac12\mathbf Z$.
In particular $w$ is odd, and $\phi_v$ is the discrete-series parameter of infinitesimal character $\tau_v$, which is that of the irreducible algebraic representation of highest weight $\tau_v-\rho$ with $\rho=(n-\tfrac12,\dots,\tfrac12)$.

*Proof.* By GL2, a Hodge–Tate weight $b$ contributes the character $(z/\bar z)^{(w-2b)/2}$ to $\phi_v|_{\mathbf C^\times}$ after unitarization. Since $\phi_v$ is self-dual, these $2n$ exponents form a symmetric multiset. By (reg) its entries are distinct, so $0$ does not occur: a symmetric set of even size containing $0$ would contain it twice. For $\tau\neq0$, no character of $W_{\mathbf R}$ restricts to $(z/\bar z)^{\tau}$, so each pair $\pm\tau$ spans the irreducible $I(\tau)$, with multiplicity one.

Let $e$ span the $(z/\bar z)^\tau$-line, let $j\in W_{\mathbf R}\smallsetminus\mathbf C^\times$, and let $B$ be an invariant form. Then
$$B(e,je)=B(je,j^2e)=(-1)^{2\tau}B(je,e).$$
So $I(\tau)$ is orthogonal for $\tau\in\mathbf Z$ and symplectic for $\tau\in\frac12+\mathbf Z$. By Arthur 1.4.2, $\phi_v$ is symplectic, and an irreducible self-dual summand of multiplicity one in a symplectic representation must itself be symplectic. Hence every $\tau_{v,j}\in\frac12+\mathbf Z$, and therefore $w$ is odd. $\square$

The trace-of-complex-conjugation clause `IsExact.sign` is not needed here, because the regular exponents already determine the $W_{\mathbf R}$-parameter. Lemma 3.3 also shows that a regular symplectic block over a totally real field can never be L-algebraic. Consequently the trivial-multiplier locus of the [split note](split-odd-orthogonal.md) contains no parameter that is regular at a real place.

*Proof of Theorem 1(i).* Lemmas 3.1–3.3 send $R$ to a parameter in $\mathcal P_{n,w}(F)$. Conversely, GL1 applied to $A_i=\pi_i\nu^{-w/2}$, together with Lemma 3.2, gives (1); (reg) translates through GL2. Uniqueness in GL1 preserves distinctness and makes the two maps inverse to each other. $\square$

## 4. Occurrence on a fixed inner form

### 4.1. Component groups

Write $\phi_v=\bigoplus_\tau m_{\tau}\tau$ over irreducible representations $\tau$ of $L_{F_v}$. Then
$$\mathrm{Cent}(\phi_v,\mathrm{Sp}_{2n})=\prod_{\tau\ \text{symplectic}}O(m_\tau)\times\prod_{\tau\ \text{orthogonal}}\mathrm{Sp}(m_\tau)\times\prod_{\{\tau,\tau^\vee\},\ \tau\neq\tau^\vee}\mathrm{GL}(m_\tau),$$
because the multiplicity space of a symplectic $\tau$ carries a symmetric form. Hence $A_v=\bigoplus_{\tau\ \text{sympl.}}\mathbf F_2a_\tau$, detected by determinants. If $m_{i,\tau,v}$ is the multiplicity of $\tau$ in $\mathrm{rec}(\pi_{i,v})$, the determinant computation of the [unitary note §4.1](pure-inner-unitary.md#41-component-groups-and-the-central-sign) gives
$$d_v(e_i)=\sum_\tau(m_{i,\tau,v}\bmod2)\,a_\tau,\qquad z_v=\sum_\tau(m_{\tau,v}\bmod2)\,a_\tau.\tag{4}$$

* **Unramified $\phi_v$.** Every constituent is an unramified character, and a character is never symplectic. So $A_v=0$; this is also Steinberg's connectedness theorem for the simply connected $\mathrm{Sp}_{2n}$.
* **Real $v$.** By Lemma 3.3, $A_v=\bigoplus_{j=1}^n\mathbf F_2a_j$ with $a_j\leftrightarrow I(\tau_{v,j})$, $z_v=\sum_ja_j$ and $d_v(e_i)=\sum_{j\in W_i(v)}a_j$, where $W_i(v)$ is the set of positions of the weights of $\pi_{i,v}$. Write a real label as $\varepsilon=(\eta(a_1),\dots,\eta(a_n))\in\{\pm1\}^n$, with $j=1$ the largest weight.

### 4.2. Actual local labels

**(a) Finite $v$, $G_v$ split:** $I_v(G)=\{\eta:\eta(z_v)=1\}$, and the label map is bijective ([Ishimoto Theorem 3.11(4)](https://arxiv.org/pdf/2301.12143v2#page=21) with $\chi_G=1$; this is Arthur's theorem for $G^*$, transported along the identification $G_v\simeq G^*_v$, which is canonical up to $G^*(F_v)$). If $\phi_v$ is unramified, the packet is a single representation, which is unramified (Arthur's Lemma 7.3.4, as cited in [Ishimoto p. 22](https://arxiv.org/pdf/2301.12143v2#page=22)).

**(b) Finite $v$, $G_v$ non-split:** $I_v(G)=\{\eta:\eta(z_v)=-1\}$, with bijective label map ([Ishimoto Theorem 3.11(4)](https://arxiv.org/pdf/2301.12143v2#page=21)). **Local relevance:** the packet is nonempty iff $z_v\neq0$, that is, iff some irreducible symplectic constituent of $\phi_v$ has odd multiplicity. In particular unramified parameters are never relevant at non-split places.

**(c) Real $v$:** $\Pi_{\phi_v}(G_v)$ is the set of discrete series of $G_v$ with infinitesimal character $\tau_v$, and
$$I_v(G)=\Bigl\{\varepsilon\in\{\pm1\}^n:\ \#\{j:\varepsilon_j=(-1)^{n+1-j}\}=a_v\Bigr\}.\tag{5}$$

*Justification of (5).* By [Taïbi §3.2.1](https://arxiv.org/pdf/1510.08395v1#page=17), the members of $\Pi_{\phi}(G)$ over all pure inner forms correspond to $H^1(\mathbf R,T^*)\simeq\{\pm1\}^n$. Here $T^*$ is anisotropic and the Borel subgroup $B^*$ has all simple roots noncompact, so the trivial class is the generic member of the quasi-split form. This set is identified with the characters of $C_\phi=\{t\in\widehat T:t^2=1\}$ through $\widehat{T^*}\simeq\widehat T$ and [Kaletha Corollary 5.4](https://arxiv.org/pdf/1304.3292v5#page=34). The parameter is aligned so that coordinate $j$ carries $(z/\bar z)^{\tau_j}$ with $\tau$ strictly dominant, so $a_j$ is the $j$-th largest weight. By [Taïbi p. 12](https://arxiv.org/pdf/1510.08395v1#page=12), the class $(\varepsilon_j)$ lies on
$$\mathrm{SO}\Bigl(1+2\#\{j:\varepsilon_j=(-1)^{n+1-j}\},\ 2\#\{j:\varepsilon_j=(-1)^{n-j}\}\Bigr),$$
with Kottwitz value $\prod_j\varepsilon_j$. Fixing $G_v$ fixes the odd entry $1+2a_v$, which gives (5).

*Consistency checks.*
* $|I_v(G)|=\binom n{a_v}$, which is the number of discrete series of $\mathrm{SO}(1+2a_v,2b_v)$ with a given regular infinitesimal character, namely $|W(B_n)|/|W(B_{a_v})\times W(B_{b_v})|$.
* $\prod_j\varepsilon_j=(-1)^{\sum_j(n-j)+a_v}=(-1)^{n(n-1)/2+a_v}=\chi_{G_v}(-1)$.
* The trivial label lies on $a_v=\lfloor n/2\rfloor$, the quasi-split form.
* The compact form has the single label $\varepsilon_j=(-1)^{n+1-j}$.

**(C) Convention match.** (I) uses Shelstad's real parametrization, and (T) uses Kaletha's refinement of it ([Taïbi p. 17](https://arxiv.org/pdf/1510.08395v1#page=17)). Both are characterized by the endoscopic character relations, [Ishimoto (3.7)](https://arxiv.org/pdf/2301.12143v2#page=21) and [Taïbi (3)](https://arxiv.org/pdf/1510.08395v1#page=18), with Whittaker-normalized transfer factors for the pure inner twist multiplied by $\langle\mathrm{inv},s\rangle$. For $\mathrm{SO}_{2n+1}$ the Whittaker datum is unique, and $s^2=1$ for all relevant $s$. Therefore the conventions $\Delta$ versus $\Delta'$ and $\psi_F$ versus $\psi_F^{-1}$ coincide. By linear independence of characters the two label maps agree.

On forms split at every finite place, Theorem 1(vi) does not need (C), because (T) proves the product rule with these labels directly. §6 tests (5) numerically.

### 4.3. Global multiplicity

By [Ishimoto Theorem 3.13](https://arxiv.org/pdf/2301.12143v2#page=22) and its global packet definition on the same page,
$$L^2_{\mathrm{disc},\psi}=\bigoplus_{\pi\in\Pi_\psi(G),\ \langle\cdot,\pi\rangle=\varepsilon_\psi}\pi,\qquad \langle x,\pi\rangle=\prod_v\langle x_v,\pi_v\rangle,$$
where $\varepsilon_\psi=1$ for generic $\psi$. The restriction to $z_\psi$ is $\prod_v\chi_{G_v}(-1)=1$, so the condition is exactly (2). Local packets on this locus are multiplicity-free with injective labels, distinct generic $\psi$ have disjoint near-equivalence classes ([Ishimoto Theorem 3.12](https://arxiv.org/pdf/2301.12143v2#page=22)), and $m_\psi=1$ for $\mathrm{SO}_{2n+1}$. Hence every multiplicity is $0$ or $1$. For $G=G^*$ all labels may be taken trivial, which proves (ii). We make no separate claim here about which member is locally generic.

For Theorem 1(vi), [Taïbi §3.4](https://arxiv.org/pdf/1510.08395v1#page=25) defines the same global packet. For odd orthogonal groups the outer automorphism groups of all endoscopic factors $\mathrm{SO}_{2a+1}\times\mathrm{SO}_{2b+1}$ are trivial, so the invariance claim of [Proposition 3.2.6](https://arxiv.org/pdf/1510.08395v1#page=23) is vacuous; contrast §7. On our locus the real infinitesimal characters are algebraic regular everywhere, so Theorem 4.0.1 applies with the minimal $S$.

When $r=1$, $A=\langle z_\psi\rangle$, and occurrence on $G$ is equivalent to nonemptiness of every local packet.

### 4.4. A finite rule

**Proposition 2.** Let $D_\psi$ be the set of places that are real, or where some $\pi_{i,v}$ is ramified. If $G_v$ is non-split at a finite place outside $D_\psi$, then $L^2_{\mathrm{disc},\psi}(G)=0$. Otherwise the occurring representations are exactly
$$\textstyle\bigotimes_{v\in D_\psi}\pi_v\otimes\bigotimes_{v\notin D_\psi}\pi_v^{\mathrm{ur}},\qquad \eta_v\in I_v(G)\ (v\in D_\psi),\qquad \prod_{v\in D_\psi}d_v^*\eta_v=1\ \text{on }A.$$
In particular the occurring set is finite and is cut out by finitely many $\mathbf F_2$-conditions.

*Proof.* Outside $D_\psi$ the parameter is unramified, so $A_v=0$ by §4.1. The packet is a singleton if $G_v$ is split and empty otherwise, by §4.2(a)–(b). Then apply (2). $\square$

This is simpler than the unitary [completion criterion](pure-inner-unitary.md#proposition-2-completion-of-local-prescriptions). There, places outside the prescribed set could still carry labels; here they cannot.

**Sanity check, $n=1$.** Here $G=PD^\times$ for a quaternion algebra $D$, and $\psi=\pi$ is a single block, so $r=1$. Occurrence means local relevance everywhere. At a finite place where $D$ ramifies, (b) asks for an irreducible symplectic constituent, that is, a discrete-series $\pi_v$. At a real place where $D$ ramifies, (5) gives $a_v=1$ and the label $\varepsilon_1=-1$, which is allowed. This is the Jacquet–Langlands correspondence for $PD^\times$.

### 4.5. Cuspidality, and residual versus cuspidal occurrence

Let $\pi\subset L^2_{\mathrm{disc},\psi}(G)$. By GL2 every $\pi_{i,v}$ is tempered, so every $\phi_v$ is bounded. At each real place $\phi_v$ is a discrete-series parameter by Lemma 3.3, so $\pi_v$ is a discrete series by [Ishimoto Theorem 3.11(4)](https://arxiv.org/pdf/2301.12143v2#page=21). Hence $\pi_\infty$ is tempered.

Take $f$ in the $\pi$-isotypic subspace, smooth, $K_\infty$-finite and right-invariant under an open compact $K_f$. We have
$$G(F)\backslash G(\mathbf A_F)/K_f=\bigsqcup_k\Gamma_k\backslash G(F_\infty),$$
a finite union with $\Gamma_k$ arithmetic in $(\mathrm{Res}_{F/\mathbf Q}G)(\mathbf R)$. Each restriction of $f$ is square-integrable, $K$-finite and $Z(\mathfrak g)$-finite, and generates a tempered module. By [Wallach Theorem 4.3](https://mathweb.ucsd.edu/~nwallach/tempered-cuspidal.pdf#page=8), its constant terms along proper rational parabolics vanish. For an $F$-parabolic $P=MN$, strong approximation for the unipotent group $N$ reduces the adelic constant term of $f$ to these arithmetic constant terms, as in [the unitary note §4.4](pure-inner-unitary.md#44-cuspidality). The group $G$ is semisimple, so no central reduction is needed. Thus $f$ is cuspidal.

If some $G(F_v)$ is compact, then $G$ is $F$-anisotropic, and every automorphic form is cuspidal for trivial reasons.

So **on this locus, discrete occurrence is cuspidal occurrence and residual occurrence is impossible.** The distinction is real off the locus: for $\psi=\mathbf 1\boxtimes S_{2n}$ the constants are residual on an isotropic $G$, since their constant terms do not vanish, but cuspidal on an anisotropic $G$.

### 4.6. Recovery

At almost every place the unramified $\pi_v$ determines $\phi_v$, and hence the Satake parameters of $\boxplus_i\pi_i$. Strong multiplicity one for isobaric representations recovers $\psi$, and GL1 recovers $R$ for the fixed $w$. All members of one packet share these components almost everywhere. This proves Theorem 1(iv).

## 5. Local comparison

**Proposition 5.1 (finite places).** Let $\pi$ occur, and let $v$ be finite. Then (3) holds, monodromy included, and the Langlands parameter of $\pi_v$ is the $\mathrm{Sp}_{2n}(\mathbf C)$-class $\phi_v$, which is determined by the left-hand side of (3).

*Proof.* GL3, applied to the matched pair $R\leftrightarrow\boxplus_iA_i$ through its sum clause, gives
$$\iota\,\mathrm{WD}_v(R)^{\mathrm{F\text{-}ss}}\simeq\bigoplus_i\mathrm{rec}(A_{i,v})=\Bigl(\bigoplus_i\mathrm{rec}(\pi_{i,v})\Bigr)\otimes|\cdot|_v^{-w/2}.$$
By §4.2, $\pi_v\in\Pi_{\phi_v}(G_v)$. Packets of distinct bounded parameters are disjoint ([Ishimoto Theorem 3.11(5)](https://arxiv.org/pdf/2301.12143v2#page=21)), so the parameter of $\pi_v$ is $\phi_v$. Finally, [GGP Theorem 8.1(ii)](https://arxiv.org/pdf/0909.2999#page=26) shows that a $2n$-dimensional symplectic representation determines the $\mathrm{Sp}_{2n}$-class. $\square$

The argument covers $v\mid\ell$, through Fontaine's construction in GL3, and places where $G_v$ is non-split. It does not require transporting the pairings $J_i$ to Weil–Deligne representations. If one wants an explicit symplectic intertwiner, the Grothendieck and Fontaine functors are tensor functors, so the $J_i$ do transport, and the polynomial square-root argument of the [split note](split-odd-orthogonal.md) applies.

**Corollary 5.2 (Galois-side relevance).** If $R$ occurs on $G$, then at every finite $v$ where $G_v$ is non-split, $\iota\,\mathrm{WD}_v(R)\otimes|\cdot|_v^{w/2}$ has an irreducible symplectic constituent of odd multiplicity. Examples are a block that is Steinberg at $v$ up to a quadratic twist, and an irreducible two-dimensional constituent with trivial determinant. In particular $R$ is ramified at $v$.

**Real places.** Lemma 3.3 recovers $\phi_v$ from the Hodge–Tate weights. The label of $\pi_v$, that is, which discrete series occurs, is not determined by $R$. It is constrained only through (2).

**Boundary.** As in the [unitary note §5.4](pure-inner-unitary.md#54-boundary-of-the-comparison), $R$ determines the parameter but not the enhancement. Enhancements are forced only by singleton packets or by the global rule.

## 6. Explicit non-split example: compact $\mathrm{SO}(E_7)$ over $\mathbf Q$

### 6.1. The group

Let $V=E_7\otimes\mathbf Q$ with $q(x)=x\cdot x/2$, and let $G=\mathrm{SO}(V)$, so $n=3$. The form $q$ is positive definite, so $G(\mathbf R)=\mathrm{SO}(7)$ is compact. The half-discriminant of the even lattice $E_7$ (of determinant 2) is a unit, so $\mathrm{SO}(E_7)$ is reductive over $\mathbf Z$. Hence $G(\mathbf Z_p)$ is hyperspecial and $G_{\mathbf Q_p}$ is split for every $p$.

Consistently, $a_\infty=3$ and $\chi_\infty(-1)=(-1)^{3+3}=1$, and $p-q=7$. By [Taïbi Proposition 3.1.2(1)](https://arxiv.org/pdf/1510.08395v1#page=14), $G$ is the unique inner form of $\mathrm{SO}_7$ over $\mathbf Q$ that is compact at infinity and split at all primes. Since $O(E_7)=W(E_7)$ and the genus of $E_7$ has one class, $G(\mathbf Q)\backslash G(\mathbf A_f)/G(\widehat{\mathbf Z})$ is a point with stabilizer $W(E_7)^+$, of order $1451520$ ([CR §5.1, p. 61](https://arxiv.org/pdf/1207.0724v3#page=61)). So the level-one forms of weight $V_\lambda$ are $V_\lambda^{W(E_7)^+}$. Both (I) and (T) apply.

### 6.2. Parameters and the rule

Let $\Delta_k$, for $k\in\{11,15,17,19,21\}$, be the unitary cuspidal representation of $\mathrm{PGL}_2(\mathbf A_{\mathbf Q})$ attached to the level-one eigenform of weight $k+1$. Each space $S_{k+1}(\mathrm{SL}_2(\mathbf Z))$ is one-dimensional. These representations are of symplectic type, since $\wedge^2=\omega=\mathbf 1$; they are unramified everywhere and have real parameter $I(k/2)$.

Let $\Delta_{19,7}$ be the cuspidal representation of $\mathrm{PGL}_4(\mathbf A_{\mathbf Q})$ attached to the level-one Siegel eigenform of weight $\mathrm{Sym}^6\otimes\det^8$. In [CR p. 52](https://arxiv.org/pdf/1207.0724v3#page=52) it is the unique member of the level-one PGSp₄ packet with cuspidal $\mathrm{GL}_4$ transfer, and $S(19,7)=1$ ([CR p. 16](https://arxiv.org/pdf/1207.0724v3#page=16)). It is symplectic, unramified everywhere, and has real parameter $I(19/2)\oplus I(7/2)$. Its existence uses (A) for $\mathrm{SO}_5$ and Tsushima's dimension formula.

Take $w=1$. Then each block's arithmetic object $R_i$ is the Galois partner of $A_i=\pi_i\nu^{-1/2}$, a Tate twist of the classical Galois representation, with multiplier $\mu_1$.

All blocks are unramified, so $D_\psi=\{\infty\}$, every finite label is trivial, and $I_\infty(G)=\{\varepsilon^{\mathrm c}\}$ with $\varepsilon^{\mathrm c}=(-,+,-)$ by (5). Rule (2) becomes
$$\prod_{j\in W_i(\infty)}\varepsilon^{\mathrm c}_j=+1\quad\text{for every block }i,\qquad\text{equivalently}\quad\sum_{j\in W_i}(4-j)\equiv0\pmod 2.\tag{6}$$

**Proposition 6.2.** Under the hypotheses of §2:

1. $\psi=\Delta_{19,7}\boxplus\Delta_{11}$ has weights $(\frac{19}2,\frac{11}2,\frac72)$ and blocks at positions $\{1,3\}$ and $\{2\}$. Rule (6) holds, so $L^2_{\mathrm{disc},\psi}(G)=L^2_{\mathrm{cusp},\psi}(G)$ is a single representation $\pi$ of multiplicity one. Its archimedean component is the irreducible $\mathrm{SO}(7)$-module of highest weight $(\frac{19}2,\frac{11}2,\frac72)-(\frac52,\frac32,\frac12)=(7,4,3)$, and $\pi_p$ is unramified for every $p$. At every prime the Weil–Deligne comparison (3) holds, here unramified with zero monodromy. The same $\psi$ occurs on split $\mathrm{SO}_7$, with all labels trivial.
2. $\psi'=\Delta_{19,7}\boxplus\Delta_{21}$ has blocks at positions $\{2,3\}$ and $\{1\}$, giving $(+)(-)=-1$. Hence $L^2_{\mathrm{disc},\psi'}(G)=0$, although every local packet on $G$ is nonempty: singletons at all primes, and the compact singleton at infinity.
3. More generally, at level one on $G$: a sum $\Delta_a\boxplus\Delta_b\boxplus\Delta_c$ never occurs, since the block at position 1 fails; $\Delta_{w,v}\boxplus\Delta_u$ occurs if and only if $v<u<w$; and a stable $\Delta_{w_1,w_2,w_3}$ always occurs.

*Proof.* Combine Theorem 1(iii)–(iv) with §4.2 and (6). In part 3, a $\mathrm{GL}_4$ block at positions $\{j,k\}$ passes iff $j+k$ is even, that is, iff the positions are $\{1,3\}$. $\square$

### 6.3. Finite replay

[`checks/compact_so7_level_one.py`](checks/compact_so7_level_one.py) is a pure-Python program that runs in about 28 s and 15 MB. It enumerates all $2903040$ elements of $W(E_7)$, each exactly once by canonical left descents, acting on the 126 roots. It records the power sums of the $1451520$ determinant-one elements; these give 27 characteristic polynomials. It evaluates $\mathrm{SO}(7)$ characters by the Koike–Terada determinant and computes $\dim V_\lambda^{W(E_7)^+}$.

Built-in controls:
* the order of $W(E_7)$;
* Weyl dimensions;
* Molien counts $0,1,0,1,0,2,0,3,0,4,0,6$ for $\mathrm{Sym}^k$ with $k\le12$, consistent with invariant degrees $2,6,8,10,12,14,18$.

For each weight the script enumerates every level-one Arthur parameter with that infinitesimal character, including nongeneric $\pi[d]$, from the Chenevier–Lannes list of motivic weight $\le22$. It asserts that all are generic, and compares the dimension with the count given by rule (6).

| $\lambda$ | parameter | blocks | rule (6) | $\dim V_\lambda^{W(E_7)^+}$ |
|---|---|---|---|---|
| (7,4,3) | $\Delta_{19,7}\boxplus\Delta_{11}$ | {1,3},{2} | occurs | 1 |
| (7,6,3), (7,7,3) | $\Delta_{19,7}\boxplus\Delta_{15}$, $\Delta_{19,7}\boxplus\Delta_{17}$ | {1,3},{2} | occurs | 1, 1 |
| (8,4,2), (8,6,2), (8,7,2), (8,8,2) | $\Delta_{21,5}\boxplus\Delta_u$ | {1,3},{2} | occurs | 1 each |
| (8,4,4), (8,6,4), (8,7,4), (8,8,4) | $\Delta_{21,9}\boxplus\Delta_u$ | {1,3},{2} | occurs | 1 each |
| (8,6,6), (8,7,6), (8,8,6) | $\Delta_{21,13}\boxplus\Delta_u$ | {1,3},{2} | occurs | 1 each |
| (8,8,3) | $\Delta_{19,7}\boxplus\Delta_{21}$ | {2,3},{1} | fails | **0** |
| (8,5,5) | $\Delta_{21,13}\boxplus\Delta_{11}$ | {1,2},{3} | fails | **0** |
| (6,6,5), (7,6,5), (8,6,5), (8,7,5), (8,8,7) | three $\Delta_k$ | singletons | fails | **0** each |
| (8,4,3), (5,4,3) | none | — | — | 0, 0 |

All 23 agree. The negative rows separate the rule from naive alternatives: a trivial compact label would give 1 in the three-$\Delta$ rows, and a label constant on blocks would accept $\{2,3\}$. The dimensions are an independent group-theoretic computation; the parameter list is the only external datum. The table agrees with Chenevier–Renard's [Table 12](https://arxiv.org/pdf/1207.0724v3#page=110), which was obtained from the then-conjectural formula. The replay checks finite group theory and bookkeeping, not automorphy.

## 7. Inner forms of symplectic groups

### 7.1. Setting

Let $G^*=\mathrm{Sp}_{2n}$, so $\widehat G=\mathrm{SO}_{2n+1}(\mathbf C)$, $Z=\mu_2$, and $\widehat{\bar G}=\mathrm{Spin}_{2n+1}(\mathbf C)$. Non-trivial inner forms are not pure. By [Taïbi Proposition 3.1.2(3), pp. 14–15](https://arxiv.org/pdf/1510.08395v1#page=14), those split at every finite place and non-quasi-split exactly on a set $S$ of real places exist iff $|S|$ is even. They are quaternionic unitary groups over the quaternion algebra $D$ ramified exactly at $S$, realized as rigid inner twists whose classes $z_v$ ($v\in S$) restrict nontrivially to $Z(\widehat{\bar G})=\mu_2$ ([p. 13](https://arxiv.org/pdf/1510.08395v1#page=13)). Over $\mathbf Q$ no such form is compact at infinity. Real labels are characters of the preimage $S^+_{\phi_v}$ of $C_{\phi_v}$ in $\mathrm{Spin}_{2n+1}$ that are nontrivial on $\mu_2$, that is, genuine characters.

### 7.2. What carries over

* **Arithmetic side.** Since $\rho_{C_n}$ is integral, the algebraic and L-algebraic normalizations agree. Take $w=0$, symmetric pairings ($e=+1$ in GL5) with trivial multiplier, $\det R=1$ (corresponding to $\prod\omega_{\pi_i}=1$), and $\dim R=2n+1$. Lemma 3.3 with the parities exchanged shows that regularity forces integral $\tau_{v,j}$ and exactly one odd-dimensional block. This repeats the [split symplectic note](split-symplectic.md) with Lemma 3.2 for $\mathrm{Sym}^2$.
* **Finite places.** Here $G_v\simeq\mathrm{Sp}_{2n}(F_v)$ for every finite $v$. GL3 together with GGP 8.1(ii), since odd-dimensional orthogonal representations determine $\mathrm{Sp}_{2n}$ parameters, gives the analogue of (3) with monodromy. Wallach gives cuspidality as in §4.5.
* **Stable parameters ($r=1$).** Separate the stabilized trace formula by the Hecke class $c(\psi)$, as in [Ishimoto §5](https://arxiv.org/pdf/2301.12143v2#page=50) or [KMSW (3.1.3)–(3.1.5)](https://arxiv.org/pdf/1409.3731#page=144). If $\psi$ is a single cuspidal block, then no parameter of a proper endoscopic group maps to $c(\psi)$, because that would split the cuspidal $\mathrm{GL}_{2n+1}$-representation. So by induction those terms vanish identically, not only on invariant test functions. Only $e=G^*$ contributes, with $\dot s\in Z(\widehat{\bar G})$, and [Taïbi Proposition 3.2.6](https://arxiv.org/pdf/1510.08395v1#page=23) is used only for $b=0$. Since the genuine central characters multiply to $(-1)^{|S|}=1$, **every member of $\Pi_\psi(G)$ occurs once, and is cuspidal.**

### 7.3. The step that fails for $r\ge2$

For $\mathrm{Sp}_{2n}$ and an endoscopic group $H=\mathrm{Sp}_{2a}\times\mathrm{SO}^\alpha_{2b}$ with $b>0$, [Taïbi p. 22](https://arxiv.org/pdf/1510.08395v1#page=22) asserts $\mathrm{Out}(H)\simeq\mathrm{Out}(e)=\mathrm{Out}(\dot e)$, calling the last equality crucial. He deduces that the transfer factors are invariant under the outer automorphism $\theta$ of $\mathrm{SO}^\alpha_{2b}$. Proposition 3.2.6 then asserts that stable orbital integrals of transfers are $\mathrm{Out}(H_1)\times\mathrm{Out}(H_2)$-invariant.

**Lemma 7.1.** Let $s\in\mathrm{SO}_{2n+1}(\mathbf C)$ be an involution whose $(-1)$-eigenspace $V^-$ has dimension $2b>0$. Let $\dot s\in\mathrm{Spin}_{2n+1}(\mathbf C)$ lift $s$, and let $g\in\mathrm{Cent}(s)$ induce the outer automorphism of the factor $\mathrm{SO}(V^-)$. Then $\tilde g\dot s\tilde g^{-1}=-\dot s$. Hence $g$ is not an isomorphism of the refined datum $\dot e=(H,\mathcal H,\dot s,\xi)$, and $\mathrm{Out}(\dot e)\subsetneq\mathrm{Out}(e)$.

*Proof.* The lifts of $s$ are $\pm e_1\cdots e_{2b}$ for an orthonormal basis of $V^-$, viewed in $\mathrm{Cl}^0(V)$. Conjugation by $\tilde g\in\mathrm{Spin}$ maps $e_1\cdots e_{2b}$ to $g(e_1)\cdots g(e_{2b})=\det(g|_{V^-})\,e_1\cdots e_{2b}$. The automorphism induced on $\mathrm{SO}(V^-)$ is outer exactly when $\det(g|_{V^-})=-1$. [Kaletha p. 34](https://arxiv.org/pdf/1304.3292v5#page=34) requires an isomorphism of refined data to send $\dot s$ to $\dot s'$ in the finite group $\pi_0(Z(\widehat{\bar H})^+)$, which here is $\{\pm1,\pm\dot s\}$. $\square$

**Corollary 7.2.** Let $v\in S$, so that $z_v$ is genuine. Then $\Delta'[\dot e](\theta\gamma,\delta)=-\Delta'[\dot e](\gamma,\delta)$. Hence every transfer to $H$ has $\theta$-anti-invariant stable orbital integrals, contrary to Proposition 3.2.6 unless the transfer vanishes.

*Proof.* Transporting structure along $g$, and using [Kaletha Proposition 5.6](https://arxiv.org/pdf/1304.3292v5#page=36) (invariance under isomorphisms of refined data), gives $\Delta'[\dot e](\theta\gamma,\delta)=\Delta'[(H,\mathcal H,-\dot s,\xi)](\gamma,\delta)$ by Lemma 7.1. By formula (5.1), replacing $\dot s$ by $-\dot s$ multiplies the factor by $\langle\mathrm{inv}(\delta,\dot\delta'),-1\rangle^{-1}=\chi_{z_v}(-1)^{-1}=-1$. $\square$

*Example $n=1$.* Here $G_v=\mathrm{SL}_1(\mathbb H)=\mathrm{SU}(2)$ and $H=U(1)$. Since $t\sim t^{-1}$ in $\mathrm{SU}(2)$, while the factor $e^{i\theta}-e^{-i\theta}$ in the transfer is odd, $f^H(t^{-1})=-f^H(t)$. The character $\sin((k+1)\theta)/\sin\theta$ matches $\theta^{k+1}-\theta^{-(k+1)}$ on $U(1)$, not an $\mathrm{Out}$-invariant combination.

**Consequence.** Take regular generic $\psi$ with $r\ge2$. Every $s\in S_\psi\smallsetminus\{1\}$ has $V^{s=-1}$ a nonzero even sum of blocks, so $b>0$. At $v\in S$ the localization of the $\mathrm{SO}_{2b}$ part is $\bigoplus I(\tau_j)$. Its centralizer in $O(2b)$ lies in $\mathrm{SO}(2b)$, because $-1$ on a plane has determinant $+1$. So it is not $\theta_v$-stable, and $\Lambda_{\theta\psi'_v}(f'_v)=-\Lambda_{\psi'_v}(f'_v)$ for the anti-invariant transfers. Arthur's stable multiplicity formula for $\mathrm{SO}^\alpha_{2b}$ is proved only for test functions with $\theta_v$-invariant stable orbital integrals at every place ([as Taïbi records, p. 28](https://arxiv.org/pdf/1510.08395v1#page=28)), where it sees $\psi'_v$ only up to $O(2b)$. Hence the endoscopic terms with $s\neq1$ are not controlled.

The same issue appears in the global packet. Taïbi's character $\prod_v\langle\cdot,\pi_v\rangle|_{S^+_\psi}$ uses localizations $S^+_\psi\to S^+_{\psi_v}$ of the Spin lifts. These are defined only after choosing orientations of the even blocks at the places of $S$, and changing one orientation multiplies the rule by a nontrivial character of $S_\psi$, by Lemma 7.1. His §2.6 constructs the localizations only on $S_\psi$.

**Missing theorem (Ø) — refined even-orthogonal stable multiplicity.** Let $\mathrm{SO}^\alpha_{2b}$ ($b\ge1$) be quasi-split over $F$. Let $\psi'$ be a discrete generic parameter whose localizations at the places of an even set $S$ are not $\theta$-stable. One needs a choice of $\mathrm{SO}_{2b}(\mathbf C)$-classes $(\psi'_v)_v$, coherent with the localizations $S^+_\psi\to S^+_{\psi_v}$ above, such that
$$S^{\mathrm{SO}^\alpha_{2b}}_{\mathrm{disc},\psi'}(f')=|\mathcal S_{\psi'}|^{-1}\prod_v\Lambda_{\psi'_v}(f'_v)$$
for every decomposable $f'$ whose stable orbital integrals are $\theta_v$-anti-invariant for $v\in S$ and $\theta_v$-invariant otherwise. Here $\Lambda_{\psi'_v}$ are the stable characters of the actual local L-packets.

With (Ø), Taïbi's argument goes through for inner forms of $\mathrm{Sp}_{2n}$ on the regular generic locus, with the rule $\prod_v\langle\cdot,\pi_v\rangle=1$ on $S^+_\psi$. Without it, (T) establishes the symplectic case only for stable parameters. (Ø) is an Arthur classification for even orthogonal groups without the proviso "up to outer automorphism at every place", in stable form. Natural sources are [Chen–Zou](https://arxiv.org/abs/2103.07956), the generic multiplicity formula for even orthogonal groups via theta lifts (accepted in JEMS), and [arXiv:2506.17907](https://arxiv.org/abs/2506.17907), local endoscopic character identities for even $\mathrm{SO}$. We have not checked that they yield (Ø), and we do not assume it.

For $n=1$, Labesse–Langlands settle $\mathrm{SL}_1(D)$ by other means. The issue is the method, not a claim that the multiplicity formula is false.

So **the same argument covers the arithmetic side, cuspidality, the finite Weil–Deligne comparison and stable parameters for inner symplectic forms, but not their non-stable multiplicities.** The odd orthogonal case does not meet this problem: its forms are pure, its endoscopic factors have no outer automorphisms, and its lifts $\dot s=s$ live in $\mathrm{Sp}_{2n}$.

## 8. Scope

| Object | Corresponding data | Inputs |
|---|---|---|
| $R\in\mathcal R_{n,w}(F)$, $w$ odd | regular C-algebraic generic discrete $\psi$ | GL1–GL5 |
| $\psi$ on an arbitrary $\mathrm{SO}(V)$ | finite set of occurring cuspidal members, given by (2) and Proposition 2 | (A), (I), (W); (T) when $G$ is split at all finite places |
| real member | discrete series with label (5) | (T) §3.1.1 and §3.2.1, (C) |
| finite place | full Weil–Deligne parameter, including monodromy; relevance test at non-split places | GL3, (I), GGP |
| compact $\mathrm{SO}(E_7)/\mathbf Q$ | Proposition 6.2, verified on 23 weights | §6 and the replay |
| inner forms of $\mathrm{Sp}_{2n}$ | arithmetic side, Weil–Deligne comparison, cuspidality, stable $\psi$; **not** $r\ge2$ | (T) and (Ø), the missing input |

This is a paper proof. The downstream theorem is not formalized in Lean; the replay checks only the finite group theory of §6.

## Sources

| Step | Source | Exact location |
|---|---|---|
| Quasi-split classification | Arthur, *The Endoscopic Classification of Representations*, AMS Colloq. 61 (2013) | Thms 1.4.1–1.4.2, 1.5.1–1.5.2, 2.2.1, Lemma 7.3.4; status: AGIKMS arXiv:2410.13504v3 p. 5, Halleck-Dubé arXiv:2611.26750 |
| Non-quasi-split $\mathrm{SO}_{2n+1}$, generic AMF and LLC | Ishimoto, IMRN 2024 | arXiv:2301.12143v2 §2.2 (p. 6), Thms 3.11–3.14 (pp. 21–22), §5 |
| Forms split at all finite places, real labels | Taïbi, JEMS 21 (2019) | arXiv:1510.08395v1 §3.1.1 (pp. 11–12), Prop. 3.1.2 (p. 14), §3.2.1 (p. 17), Prop. 3.2.6 (p. 23), §3.4 (p. 25), Thm 4.0.1 (p. 27); the claim at issue: p. 22 |
| Refined endoscopic data | Kaletha, Ann. Math. 184 (2016) | arXiv:1304.3292v5 p. 34, (5.1) and Prop. 5.6 (p. 36) |
| Cuspidality | Wallach (1984) | Thm 4.3 |
| Parameters from representations | Gan–Gross–Prasad, Astérisque 346 | arXiv:0909.2999 Thm 8.1 (p. 26) |
| $\Delta_{19,7}$; cross-check table | Chenevier–Renard, Mem. AMS 237 | arXiv:1207.0724v3 pp. 16, 52, 61, Table 12 (p. 110) |
| GL inputs | `gln` at 9924a35 | linked in §2.1 |

## Reproduction

```
python3 -I research/reductive-reciprocity/checks/compact_so7_level_one.py
```

Expected output: `W(E7) order 2903040; determinant-one characteristic polynomials: 27`, the Molien counts, the 23-row table of §6.3, and `All compact SO(7) level-one checks passed.` The run takes about 30 s and needs no third-party packages.
