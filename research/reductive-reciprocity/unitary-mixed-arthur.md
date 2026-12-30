# Mixed Arthur parameters on pure inner unitary groups

*Finite completion, an inner transfer calculation and four cuspidal representations with the same local Langlands parameters*

## Abstract

For discrete unitary Arthur parameters we compute the entire group of component-character corrections available outside a finite exceptional set. One further inert place suffices whenever a correction is possible. This removes rank and length restrictions from the completion test.

We then compute the endoscopic multiset on the non-quasi-split form of $U(2n)$ for a single mixed block $\rho\boxtimes S_a^D\boxtimes S_2^A$, $a\ge2$. Both members have ordinary Deligne lengths $a+1,a-1$. The evaluated Arthur parameter has lengths $a,a$. The proof deforms a twisted general-linear character and uses only bounded inner transfer at the two steps where an inner classification is needed.

Subject to the stabilization and transfer hypotheses below, this gives a discrete multiplicity and cuspidality theorem for $\Pi[2]$. A weight-four newform of level five gives an explicit near-equivalence class on a Hermitian $U(4)$ consisting of exactly four cuspidal representations. They have identical ordinary local Langlands parameters everywhere. A separate stable-range argument identifies the exceptional theta labels.

## 1. Conventions and hypotheses

Let $E/F$ be quadratic over number fields, with involution $c$. Fix a Hermitian space $V$ of dimension $N$ and the associated pure inner twist of the quasi-split unitary group. Write $G=U(V)$ and $G^*$ for the distinguished form. Use compatible Whittaker data and the stable embedding with $\kappa=+1,\chi_+=1$. At split places order the two branches. Write $\nu$ for the normalized absolute value or its composition with the determinant. Use geometric Frobenius, so $\nu(\mathrm{Frob}_u)=q_u^{-1}$.

The symbols $S_a^D$ and $S_d^A$ denote the irreducible representations of dimensions $a,d$ of the Deligne and auxiliary Arthur $\mathrm{SL}_2$, respectively. For a local Arthur parameter $\psi_v$, its **evaluation** $\phi_{\psi_v}$ replaces $S_d^A$ by the characters $\nu^{(d-1)/2-j}$ for $0\le j<d$ and retains the Deligne factor. The **ordinary parameter** of a member is its local Langlands parameter. Throughout, a displayed standard parameter over $E_u$ specifies its unitary parameter through the fixed embedding when in its image. See [Kaletha–Mínguez–Shin–White (KMSW), Lemma 1.2.5](https://arxiv.org/pdf/1409.3731#page=61) and [Mok, (2.2.10)](https://arxiv.org/pdf/1206.0882#page=15).

Consider
$$
\psi=\boxplus_{i=1}^r\Pi_i[d_i],\qquad \sum_i n_id_i=N,
$$
where the pairs are distinct, the $\Pi_i$ are unitary conjugate self-dual cuspidal representations of $\mathrm{GL}_{n_i}(\mathbf A_E)$ of sign $(-1)^{N-d_i}$, and their local Weil parameters are bounded. Repetitions of an underlying $\Pi_i$ with different lengths are allowed. Tensoring by $S_{d_i}^A$ supplies sign $(-1)^{d_i-1}$, as required for the stable embedding. See [KMSW, Proposition 1.3.1, Lemma 1.3.2 and Proposition 1.3.3](https://arxiv.org/pdf/1409.3731#page=67).

### 1.1. Logical inputs

The automorphic results use the following inputs in the stated ranges. We keep the trace-formula assumptions explicit.

- **Local transfer.** Use the quasi-split classification, normalized twisted transfer and Whittaker extensions of [Mok, §§3.1–3.2](https://arxiv.org/pdf/1206.0882#page=44), including Proposition 3.1.1(b), Theorem 3.2.1 and Remark 3.2.2. For pure inner twists use the **bounded** case of [KMSW, Theorem* 1.6.1](https://arxiv.org/pdf/1409.3731#page=80), with the qualification immediately preceding it and the proof completed in Chapter 4. All matching functions use the same local normalizations.
- **Global stabilization.** Assume the ordinary stabilized discrete identities separated by the archimedean trace parameter $t$ and the almost-everywhere class $c$, including [KMSW, (3.1.3)–(3.1.5)](https://arxiv.org/pdf/1409.3731#page=144), their transfer-factor compatibility, and the quasi-split stable multiplicity and support identities. Include the twisted stabilization required in [Mok, Hypothesis 4.2.1](https://arxiv.org/pdf/1206.0882#page=90), [Proposition 4.3.4 and Corollary 4.3.7](https://arxiv.org/pdf/1206.0882#page=95), and Theorem 5.1.2. These assumptions include the trace identities and fundamental-lemma inputs used to obtain the indicated expansions. We use [KMSW, Lemma 3.5.6 and Proposition 3.6.1](https://arxiv.org/pdf/1409.3731#page=159) in this range.
- **Weak support and theta lifting.** Use Chen–Zou, [*Arthur’s multiplicity formula for even orthogonal and unitary groups* (CZ), Theorem 2.1](https://ems.press/content/serial-article-files/51452#page=9), [DOI 10.4171/JEMS/1564](https://doi.org/10.4171/JEMS/1564), and the general-linear discrete classification and uniqueness of isobaric support. For the bounded nonarchimedean comparison and multiplicity-freeness we use the local preprint [Chen–Zou (CZL), Theorems 2.8 and 8.7(1)–(2)](https://arxiv.org/pdf/2104.12354#page=50). The stronger comparison in §6 specifies additional stable-range inputs there.

The proof takes no unrestricted nongeneric pure-inner packet classification or local intertwining relation as an input. The finite calculation in §2 applies whenever the stated character product formula is available. The global existence theorem depends on the separate stabilization assumptions. The arithmetic example uses classical modular-form and rank-one constructions. The automorphic theorem itself needs no general geometric reciprocity conjecture.

## 2. Finite completion with arbitrary ranks and lengths

Write characters additively using $\{\pm1\}\simeq\mathbf F_2$ in this section, with $+1$ corresponding to zero. Put
$$
A=\bigoplus_i\mathbf F_2e_i,\qquad z=\sum_i e_i,\qquad
\mathcal S_\psi=A/\langle z\rangle.
$$
Use the full local component group $A_v$ before quotient by the central image $z_v$. At a nonsplit place there is one generator $a_\tau$ for each irreducible conjugate self-dual type of the required total parity in the localized parameter, including both $\mathrm{SL}_2$ factors. The orthogonal multiplicity spaces contribute determinants. The symplectic and general-linear factors are connected. Consequently
$$
d_v(e_i)=\sum_\tau(m_{i,\tau,v}\bmod2)a_\tau,\qquad
z_v=d_v(z),
$$
where $m_{i,\tau,v}$ is the multiplicity from $\Pi_i[d_i]$. At a split place the component group is trivial. See [KMSW, §§1.2–1.3](https://arxiv.org/pdf/1409.3731#page=62).

Let $D$ contain the archimedean places, all prescribed places, and every exception to unramified data and the distinguished local pure twist. Put
$$
O_d=\{i:n_i\text{ odd},\ d_i=d\},\qquad
\lambda_d=\sum_{i\in O_d}e_i^\vee.
$$

### Theorem 1. The correction group

Suppose occurrence is governed by the product of the actual local character pullbacks equalling $\epsilon_\psi$ on $A$. At **each** inert finite place outside $D$ the entire set of available pullbacks is
$$
B=\operatorname{span}_{\mathbf F_2}\{\lambda_d:O_d\ne\varnothing\}\cap z^\perp .
\tag{1}
$$
For $v\in D$ let $C_v\subset A^\vee$ consist of the pullbacks of the allowed actual local members. A completion exists precisely when
$$
\epsilon_\psi\in B+\sum_{v\in D} C_v .
\tag{2}
$$
The sum of the $C_v$ is a setwise sum. One additional inert prime suffices to correct any admissible discrepancy. Its chosen member may be ramified even if the packet parameter is unramified.

**Proof.** At a good inert place the Weil constituents are unramified characters, with trivial Deligne factor. The two conjugate self-dual such characters take geometric Frobenius to $+1$ and $-1$. Their signs are those two values, as one sees by squaring a Frobenius lift from the base field. For fixed length $d$, only the character of sign $(-1)^{N-d}$ gives an orthogonal multiplicity space after tensoring with $S_d^A$.

Each localized global block respects its own parity by KMSW Propositions 1.3.1 and 1.3.3. Exchanged pairs have even total degree and opposite-sign characters have even multiplicity. Thus
$$
d_v(e_i)=(n_i\bmod 2)a_{d_i},
\tag{3}
$$
where $a_d$ refers to that common correct-sign type if it occurs. The image is zero for an even $n_i$, including when the type is absent.

Here the local parameter is anti-tempered, meaning that its Deligne factor is trivial. The corrected theorem of [Liu–Lo–Shahidi (LLS), Proposition 5.8 and Theorem 5.9](https://arxiv.org/pdf/2405.17407#page=15), [DOI 10.1093/imrn/rnag256](https://doi.org/10.1093/imrn/rnag256), gives the full central fibre on this nonarchimedean form. In multiplicative notation the member for a character $\eta$ is the irreducible Aubert dual of the bounded member for $\eta\epsilon_{\psi_v}^{M/MW}$ after interchanging the two $\mathrm{SL}_2$ factors. The correction preserves the available fibre. The distinguished spherical label is trivial by [KMSW, Proposition 1.5.2(5)](https://arxiv.org/pdf/1409.3731#page=79).

Since $z_v=d_v(z)$,
$$
d_v^*(z_v^\perp)=\operatorname{im}(d_v^*)\cap z^\perp.
$$
Additional local generators invisible to $A$ cannot affect this equality. Equation (3) computes the image and proves (1). Split places contribute zero. All good inert places have the same image, and Chebotarev supplies an unused one. Choosing spherical members elsewhere proves (2). $\square$

### 2.1. What the test decides

For a fixed tuple on $D$ the discrepancy must vanish at every even-rank index, be constant on each $O_d$, and have total sum zero. If $m$ counts the nonempty $O_d$, then $\dim B=m-1$ when some $|O_d|$ is odd and $\dim B=m$ otherwise. Indeed the nonzero $\lambda_d$ have disjoint supports and evaluation at $z$ records the parities of their sizes.

The equality $B=z^\perp$ holds exactly for one block, for all ranks odd and lengths pairwise distinct, or for two odd-rank blocks of the same length. To see this, the kernel of (3) is generated by even-rank basis vectors and differences of odd-rank basis vectors within one length. It must be contained in $\langle z\rangle$. These are precisely the three cases stated. When all ranks are even, $B=0$.

For an unrestricted **nonarchimedean anti-tempered** place, let $\kappa_v$ be the required central sign in additive notation. The fibre is nonempty exactly when $z_v\ne0$ or $\kappa_v=0$. Given one available character $\eta_v^0$, the local pullback set is
$$
d_v^*\eta_v^0+d_v^*(z_v^\perp).
$$
This reduces (2) to affine linear algebra when all the free exceptional sets have this form. At real places and for general inner theta packets retain the actual sets. For instance a compact $U(3,0)$ regular discrete packet with three distinct appropriate characters has one member, while the central-compatible fibre has four characters. Replacing an arbitrary $C_v$ by its span can produce a false existence claim.

### 2.2. The range of the theta formula

[CZ, §5.3](https://ems.press/content/serial-article-files/51452#page=24) defines the theta labels on the full source component group. [Theorem 7.7 and Remarks 7.8–7.9](https://ems.press/content/serial-article-files/51452#page=55) give the formula with the actual theta-packet multisets for Witt index one or under [Assumption 7.2](https://ems.press/content/serial-article-files/51452#page=51),
$$
n_i>\operatorname{Witt}(V)\qquad(d_i>1).
\tag{4}
$$
This includes every elliptic parameter for an anisotropic form. Proposition 7.3 gives cuspidality under (4). Witt index one alone does not give that conclusion. At good inert places CZL Theorem 2.8 identifies the theta packet and labels with Mok's, so Theorem 1 applies in this range.

Over totally imaginary $F$, the local bound of two on anisotropic dimension at nonsplit finite places and the Hermitian Hasse principle give Witt index at least $m$ in dimension $2m+1$ and at least $m-1$ in dimension $2m$. Thus a nongeneric parameter satisfying (4) over such a field must have
$$
N=2m,\qquad \operatorname{Witt}(V)=m-1,\qquad \psi=\Pi_m[2].
$$
Indeed a block of length greater than one would exceed the odd dimension and in even dimension must use the entire degree. The separate rank-one clause of CZ Theorem 7.7 is unaffected.

## 3. A mixed transfer calculation on the non-quasi-split form

Return to multiplicative sign notation. Let $E_v/F_v$ be a quadratic extension of nonarchimedean local fields of characteristic zero and $G^-=U^-_{2n}$ the non-quasi-split Hermitian form of Witt index $n-1$. Let $\rho$ be an irreducible bounded Weil representation of dimension $h$, using the same letter for its unitary supercuspidal partner. Take $a\ge2$, $ah=n$, and assume
$$
T=\rho\boxtimes S_a^D
$$
is conjugate-orthogonal. Put $\delta=\operatorname{St}_a(\rho)$ and
$$
\begin{aligned}
\psi_v&=\rho\boxtimes S_a^D\boxtimes S_2^A,\\
\phi_\Delta&=(\rho\boxtimes S_{a+1}^D)\oplus
               (\rho\boxtimes S_{a-1}^D),\\
\phi_{\psi_v}&=T\nu^{1/2}\oplus T\nu^{-1/2}.
\end{aligned}
\tag{5}
$$
The first line is a single mixed block. The second is its diagonal restriction, with distinct conjugate-symplectic summands. The third is its evaluation.

### Theorem 2. The endoscopic multiset on $G^-$

Under the local inputs of §1.1, the strict endoscopic identities for $\psi_v$ on $G^-$ are realized uniquely by two members, each once. Their ordinary parameter is $\phi_\Delta$. Their ordinary enhancements on the two summands in (5) are $(+,-)$ and $(-,+)$. Both have the same Arthur character, the negative character of $A_{\psi_v}=\{\pm I\}$.

**Proof.** Write $S_\gamma$ for the quasi-split stable distribution of a parameter $\gamma$. Fix a central representative $s_e=\pm I$, a test $f^-$ on the specified inner form, and its matching quasi-split transfer $f^*_{s_e}$. By [Mok, Proposition 3.1.1(b) and Remark 3.2.2](https://arxiv.org/pdf/1206.0882#page=49), lift the stable orbital-integral class of this transfer to a twisted $\mathrm{GL}_{2n}(E_v)$ test $h_0$. Keep the three tests and $s_e$ fixed through the deformation.

**Vanishing.** Use the normalized induction
$$
J(s)=\delta\nu^s\times\delta\nu^{-s}
$$
with the induced Whittaker extension for the pinned involution $\theta$. For generic imaginary $s$ the two summands of the parameter are distinct and exchanged by conjugate duality. Its centralizer is the connected torus
$$
t\longmapsto\operatorname{diag}(tI_n,t^{-1}I_n)
\quad\text{in }\mathrm{SL}_{2n}(\mathbf C).
$$
Its refined component quotient is trivial. The negative central restriction of the pure twist is impossible. Equivalently the Siegel Levi is unavailable on a space of Witt index $n-1$. The bounded identities of [Mok, Theorem 3.2.1](https://arxiv.org/pdf/1206.0882#page=48) and [KMSW, Theorem* 1.6.1(1),(4),(5)](https://arxiv.org/pdf/1409.3731#page=80) give
$$
\operatorname{tr}_\theta J(s)(h_0)=0 .
$$

Choose a sufficiently small $\theta$-stable compact open subgroup giving bi-invariance of the test in the twisted realization. The compact realization of induction has a fixed finite-dimensional space of invariants, since the unramified exponent twists are trivial on compact subgroups. Compact support gives finite sums of powers of $q_{E_v}^s$ in its Hecke matrices. The inducing involution is constant. Thus this trace is a Laurent polynomial and vanishes also at $s=1/2$.

**Endpoint and normalization.** By [Chenevier–Renard, Theorem 3.1 and §4](https://perso.pages.math.cnrs.fr/users/david.renard/LC.pdf#page=3), with their indices $(l,n)=(a,1)$,
$$
[J(1/2)]=[\operatorname{Speh}(\delta,2)]
+[\operatorname{St}_{a+1}(\rho)\times\operatorname{St}_{a-1}(\rho)].
\tag{6}
$$
The first term is the unique Langlands quotient. The second is the irreducible generic tempered kernel. The two twisted coefficients are both $+1$.

For the quotient this follows from the definition of its extension in [Mok, (3.2.1)–(3.2.6)](https://arxiv.org/pdf/1206.0882#page=45). For the kernel take the pinning matrices
$$
J_{2n}=\begin{pmatrix}0&J_n\\(-1)^nJ_n&0\end{pmatrix},\qquad
w=\begin{pmatrix}0&I_n\\(-1)^nI_n&0\end{pmatrix}.
$$
They commute and $w^{-t}=w$, so $\theta(w)=w$. The open-cell Whittaker integral $\Omega_s$ in the convergence chamber is invariant under the induced operator. Indeed change variables by $\theta$, which fixes the chosen representative, preserves the unipotent Haar measure and Whittaker character, and preserves the normalized inducing functional. Thus
$$
\Omega_s\circ\widetilde J(s)(\theta)=\Omega_s.
$$
Use entire continuation as in [Mok, (3.5.26)–(3.5.27)](https://arxiv.org/pdf/1206.0882#page=83). Nonvanishing at any specified exponent follows by choosing an open-cell section with a small compact bump on which the Whittaker character is trivial and an inducing vector of Whittaker value one. The integral on this section is a nonzero volume. The same calculation gives the tempered Whittaker extension on the generic unitary axis used above. At the endpoint, exactness of Whittaker coinvariants and nongenericity of the quotient give the normalized extension on the kernel.

It follows from the vanishing and (6) that
$$
\boxed{S_{\psi_v}(f^*_{s_e})=-S_{\phi_\Delta}(f^*_{s_e}).}
\tag{7}
$$
This equality is restricted to transfers from $G^-$ for the indicated datum. Extending it to arbitrary quasi-split tests would be false.

**The actual characters.** Apply the bounded KMSW relation to $\phi_\Delta$ with the **same** transfer. Its full component group is $\mathbf F_2^2$, with central vector $(1,1)$. The two ordinary characters with the required negative restriction are $(+,-)$ and $(-,+)$. Write their representations as $\pi_{+,-}$ and $\pi_{-,+}$.

For $G^-$ the Kottwitz sign is $-1$. For $\phi_\Delta$ the auxiliary Arthur element is $+I$, while $s_{\psi_v}=-I$. Each ordinary enhancement $\eta$ satisfies $\eta(s_e)=\kappa^-(s_e)$, with $\kappa^-(-I)=-1$. Hence
$$
-e(G^-)\eta(s_e)=e(G^-)\kappa^-(s_es_{\psi_v}).
$$
In particular, if $P(f^-)=\operatorname{tr}\pi_{+,-}(f^-)+\operatorname{tr}\pi_{-,+}(f^-)$, then
$$
S_{\psi_v}(f^*_{+I})=P(f^-),\qquad S_{\psi_v}(f^*_{-I})=-P(f^-).
\tag{8}
$$
The centralizer of the single irreducible block is $\mu_2$. These are all strict endoscopic identities by [KMSW, Lemma 1.4.1](https://arxiv.org/pdf/1409.3731#page=75). Only one Arthur label meets the central restriction, so its coefficient for $+I$ is positive for every possible member. Linear independence of irreducible characters on $G^-$ proves uniqueness and both multiplicities. $\square$

### 3.1. Ordinary monodromy

The semisimple Weil restrictions in the last two lines of (5) coincide. The Clebsch–Gordan identity $S_a\otimes S_2=S_{a+1}\oplus S_{a-1}$ also gives this equality after restriction to the diagonal torus. Their Jordan partitions are $(a,a)$ and $(a+1,a-1)$, respectively for the projection and the ordinary member, with each block repeated $h$ times. Thus
$$
\operatorname{rank}N_{\rm proj}=\operatorname{rank}N_{\rm ord}=2h(a-1),
\qquad N_{\rm proj}^a=0,\qquad \operatorname{rank}N_{\rm ord}^a=h .
\tag{9}
$$
For $a=2$ the two representations are supercuspidal by [LLS, Theorem 7.2](https://arxiv.org/pdf/2405.17407#page=21). The ordinary parameter is discrete, the block of length three has its predecessor of length one, and the labels alternate. There is no length-two block.

## 4. Global realization and exhaustion

### Theorem 3. The single-block family

Let $F$ be totally imaginary and $G=U(V)$ of dimension $2n$ with nonempty set $T_-$ of non-quasi-split places. Let $\Pi$ be an everywhere tempered, conjugate-orthogonal, unitary cuspidal representation of $\mathrm{GL}_n(\mathbf A_E)$. Take $\psi=\Pi[2]$. For every $v\in T_-$ require
$$
\Pi_u=\operatorname{St}_{a_v}(\rho_v),\qquad
a_v\ge2,\qquad a_v\dim\rho_v=n
$$
with the local hypotheses of Theorem 2. All archimedean places split.

Under §1.1 the full discrete near-equivalence class with good parameters $\phi_{\psi_v}$ consists of all restricted products of the two members of Theorem 2 at $T_-$ and the quasi-split packet members elsewhere. Each occurs once and is cuspidal. There are exactly $2^{|T_-|}$ members with ordinary parameter $\phi_{\psi_v}$ at every place outside $T_-$. Those $2^{|T_-|}$ members have identical ordinary local parameters everywhere.

**Proof.** We give the support and multiplicity arguments separately.

**Proper Levi terms for all spectral parameters.** The Witt index is $n-1$. For the archimedean spectral norms use the compatible conventions of [KMSW, p. 151](https://arxiv.org/pdf/1409.3731#page=151). A proper rational Levi contains a positive-degree general-linear factor of degree at most $n-1$. Its discrete general-linear support contains a cuspidal constituent of degree less than $n$. In the standard transfer the string from that factor occurs with its conjugate dual. The remaining unitary factor has weak standard support by [CZ, Theorem 2.1](https://ems.press/content/serial-article-files/51452#page=9). See also [KMSW, §1.3.2](https://arxiv.org/pdf/1409.3731#page=64) for the general-linear discrete strings.

The resulting positive multiset cannot be the two twists $\Pi\nu^{1/2},\Pi\nu^{-1/2}$ of a single degree-$n$ cuspidal class. This uses uniqueness of general-linear cuspidal support, including real exponents, as in [Mok, Example 4.3.1 and Lemma 4.3.2](https://arxiv.org/pdf/1206.0882#page=92). Thus every proper-Levi term in the invariant spectral expansion vanishes for the specified good standard classes, independently of the archimedean trace parameter $t$.

**Exclusion of other $t$.** The grouping in [KMSW, §3.3 and (3.3.1)](https://arxiv.org/pdf/1409.3731#page=149) uses both the good classes $c(\psi_N)$ and $t(\psi_N)$ for the general-linear parameter $\psi_N$. At a product endoscope group pairs of infinitesimal characters by the norm of their combined image. With orthogonal direct-sum metrics this means $t^2=t_1^2+t_2^2$.

Apply the separated identities at every $t$. By [Mok, Proposition 4.3.4, (4.3.18)](https://arxiv.org/pdf/1206.0882#page=95) and the stable expansion, the invariant distribution vanishes unless the good classes and $t$ arise from the same general-linear parameter. This is exactly the invariant-distribution assertion of [KMSW, Corollary 3.3.2 and the first sentence of its proof](https://arxiv.org/pdf/1409.3731#page=151). The general-linear parameter is unique by its support. Hence the invariant distribution vanishes at all $t\ne t(\psi_N)$.

The proper-Levi argument identifies it with the actual discrete trace on this support at each $t$. Testing with $h^\ast\star h$ gives a sum of nonnegative squared Hilbert–Schmidt norms. Vanishing for all such $h$ excludes any discrete occurrence there. This proves the needed spectral exclusion without invoking the inductive assertion about $L^2$ spaces in that corollary.

**The remaining distribution.** At $t(\psi_N)$ the invariant distribution again equals the actual discrete trace. The single block makes $\mathcal S_\psi$ trivial. Equations (3.3.3)–(3.3.5) and [KMSW, Proposition 3.6.1](https://arxiv.org/pdf/1409.3731#page=163) give one stable term, with coefficient one. [Lemma 3.5.6](https://arxiv.org/pdf/1409.3731#page=159) allows the global representative $+I$. The product of normalized local transfers is then the product of positive sums in (8) at $T_-$ and the quasi-split character sums elsewhere. On the distinguished forms $s_{\psi_v}$ is central and the labels are trivial on it. Split places have a single general-linear member.

**Individual representations.** Fix a finite set $S$ containing the archimedean and exceptional places, and impose volume-one distinguished hyperspecial idempotents at all places outside $S$. The predicted trace is now a finite list of irreducible characters of $G_S=\prod_{v\in S}G(F_v)$. At each omitted place the spherical representation is unique with its indicated Satake parameter and its fixed line has dimension one.

For a compactly supported test $h_S$ in the common kernel of the predicted list, apply the trace identity to $h_S^\ast\star h_S$ with the outside idempotents. Positivity forces every actual $S$-component with those outside invariants to annihilate $h_S$. There can be no extra irreducible $S$-component. Indeed, for an extra component and the finite predicted list, choose sufficiently small finite compact opens and finitely many archimedean maximal compact types meeting all of them. The corresponding Hecke corner acts on finite-dimensional spaces by admissibility. The simple modules remain distinct in that corner since each is generated by its nonzero corner. Density on the simultaneous list separates the extra module from the others, contradicting the kernel assertion. Equivalently one can apply the Chinese remainder theorem to their distinct maximal two-sided annihilators in the corner.

Linear independence now gives the multiplicities grouped by $S$-component. Adjoining an omitted good prime and keeping its spherical idempotent forces its unique spherical member. Any two different restricted products are distinguished after a finite enlargement, and every automorphic representation has the required invariants outside some finite $S$. This proves the full representation-level assertion. Local multiplicity-freeness at distinguished nonarchimedean places here follows from CZL Theorem 8.7(1)–(2). The explicit example below needs only the anti-tempered singleton calculation at its other nonsplit places.

**Cuspidality and ordinary parameters.** We have $n>n-1=\operatorname{Witt}(V)$. Hence CZ Proposition 7.3 applies. At a distinguished nonsplit place the evaluation has only the two exponents $\pm1/2$ on the bounded parameter of $\Pi_u$. There is no residual exponent-zero unitary factor, so its ordinary packet is the singleton Langlands quotient. It occurs once in the Arthur packet by [Mok, Proposition 8.4.1](https://arxiv.org/pdf/1206.0882#page=240). These choices are spherical almost everywhere. Each place of $T_-$ now gives two independent choices with one common ordinary parameter. This proves all the assertions. $\square$

## 5. An explicit near-equivalence class of cardinality four

Take
$$
F=\mathbf Q(\sqrt{-91}),\qquad K=\mathbf Q(\sqrt{-7}),\qquad
E=FK=F(\sqrt{13}),\qquad V=\mathbb H\perp\langle1,-5\rangle ,
$$
where $\mathbb H$ is a Hermitian hyperbolic plane.

### 5.1. The two exceptional places

The three quadratic discriminants in the biquadratic field are $-91,-7,13$. The conductor-discriminant formula gives $\operatorname{disc}(E)=91^2$, so $E/F$ is everywhere unramified at finite places. All archimedean places of $F$ split.

The prime $5$ splits in $F$ and is inert in $K$. Its two places $v_1,v_2$ in $F$ are inert in $E/F$. At either one, $5$ has odd valuation and is not a norm. At every other nonsplit finite place it is a unit norm. Thus the binary summand is anisotropic precisely at $v_1,v_2$, the Witt index of $V$ is one, and $T_-=\{v_1,v_2\}$.

### 5.2. Cuspidal and character data

Use the normalized weight-four level-five newform
$$
f(z)=\eta(z)^4\eta(5z)^4
=q-4q^2+2q^3+8q^4-5q^5+\cdots .
$$
The eta-quotient criterion gives trivial character, weight four and order one at each cusp. Indeed the two divisibility sums are both $24$ and $5^4$ is a square. The index of $\Gamma_0(5)$ is six, so the valence formula gives total order two. Division by $f$ identifies any other cusp form of this weight and level with a holomorphic modular function, hence a constant. There is no level-one old space in weight four. See also the [newform data for 5.4.a.a](https://www.lmfdb.org/ModularForm/GL2/Q/holomorphic/5/4/a/a/).

Write $\pi_f$ for the unitary normalization. The conductor exponent one at $5$ and trivial central character give a Steinberg representation with at most an unramified quadratic twist. The two quadratic base changes through $F$ to $E$ remain cuspidal by [Langlands, *Base Change for GL(2)*](https://publications.ias.edu/book/export/html/64). At each stage the Steinberg localization above $5$ rules out induction from a character of the quadratic extension, which would have zero local monodromy. Temperedness follows from the holomorphic newform bounds and the indicated local types, preserved by local base change.

Put $\delta_K=\sqrt{-7}$ with positive imaginary part. Minkowski's bound $2\sqrt7/\pi<2$ gives class number one. The units are $\{\pm1\}$. For ideals prime to $(\delta_K)$ define
$$
\chi_K((\alpha))=
\left(\frac{\alpha\bmod\delta_K}{7}\right)\frac{\alpha}{|\alpha|}.
$$
The two factors both change sign under negation. In idèle conventions the infinity character is $(z/|z|)^{-1}$ and the component at $7$ is
$$
\chi_{K,7}(\delta_K^b u)=i^b
\left(\frac{\bar u}{7}\right)
$$
with $\bar u$ denoting residue reduction. They cancel on the units and on $\delta_K$. At other primes take the indicated ideal values on uniformizers and trivial unit characters. For rational odd primes $p\ne7$ quadratic reciprocity identifies $(p/7)$ with $(-7/p)$, and $2$ is split. At $7$ the restriction has the quadratic residue sign on units and value $+1$ on $7=-\delta_K^2$. The real restriction is the sign character. Thus $\chi_K|_{\mathbf A_\mathbf Q^\times}=\omega_{K/\mathbf Q}$.

Set
$$
\chi=\chi_K\circ N_{E/K},\qquad
B_F=\operatorname{BC}_{F/\mathbf Q}\pi_f,\qquad
\Pi=\operatorname{BC}_{E/F} B_F\otimes\chi .
$$
Restriction and the norm identity give $\chi|_{\mathbf A_F^\times}=\omega_{E/F}$ and $\chi^c=\chi^{-1}$. The untwisted base change is self-dual with trivial determinant. Hence $\Pi$ is conjugate self-dual. At either exceptional place the unramified quadratic extension kills the Steinberg twist and $\chi_u(5)=(5/7)=-1$. Thus
$$
\Pi_u=\chi_u\operatorname{St}_2.
$$
Here $\chi_u$ is conjugate-symplectic and $S_2^D$ is symplectic. The irreducible tensor has positive conjugate sign. The global sign is therefore positive by localization of the signed embedding, [KMSW, Propositions 1.3.1 and 1.3.3](https://arxiv.org/pdf/1409.3731#page=71). This makes $\psi=\Pi[2]$ a discrete stable parameter for $U(4)$.

There is also a check by partial Asai factors. Write $\omega=\omega_{E/F}$. At the good places the tensor flip on the two-dimensional base parameter separates the symmetric and exterior squares. The rank-one tensor induction of $\chi$ is $\omega$. Since $\det B_F=1$, the resulting plus Asai factors are those of $1\oplus(\operatorname{Ad}B_F\otimes\omega)$. The latter summand has partial $L$-function
$$
\frac{L_E^S(s,\operatorname{BC}B_F\times(\operatorname{BC}B_F)^\vee)}
{L_F^S(s,B_F\times B_F^\vee)L_F^S(s,\omega)} .
$$
The two cuspidal Rankin–Selberg poles are simple and $L_F^S(1,\omega)\ne0$. The quotient has a finite nonzero value at one, leaving exactly the plus Asai pole.

### 5.3. Excluding every further nonsplit choice

For the Eisenstein series $E_4$ with constant term one,
$$
240 f\equiv E_4(z)+25E_4(5z)\pmod {13}.
\tag{10}
$$
The weight-four level-five bound in [Sturm, *On the congruence of modular forms*](https://doi.org/10.1007/BFb0072985) is $4\cdot6/12=2$. The right constant term is $26$, and after dividing by the unit $240$ the first two positive-degree coefficients are $1,9$ on the right and $1,-4$ on the left. This proves (10) in all degrees. In particular,
$$
a_p(f)\equiv1+p^3\pmod {13}\qquad(p\ne5).
\tag{11}
$$

For $p\nmid 2\cdot7\cdot13$ a nonsplit place of $E/F$ can occur only over a split prime of $F/\mathbf Q$, since the biquadratic Galois group has exponent two. Such a $p$ is inert in both other quadratic subfields. In particular $(p/13)=-1$. Since $-1$ is a square modulo $13$, a nonsquare cannot have cube $-1$. Explicitly the roots are $4,10,12$, all squares. Thus for $p\ne5$ in this case we have $a_p(f)\ne0$.

| Rational prime | Local calculation |
|---|---|
| $2$ | Inert in $F$, split in $K$, hence split in $E/F$. |
| $5$ | Split in $F$, inert in $K$. There are two mixed places. |
| $7$ | Ramified in $F$, relatively inert since $13\bmod7=6$ is nonsquare. We have $a_7=6$. |
| $13$ | Ramified in $F$, relatively inert since $(-7/13)=-1$. We have $a_{13}=-38$. |

At $7$ the character $\chi_u$ **is ramified**. The extension over $K_7$ is unramified quadratic. On residue units the character is the quadratic character composed with $N_{\mathbf F_{49}/\mathbf F_7}$, and on $\sqrt{-7}$ its value is $i^2=-1$. At $13$ the extension over $K_{13}$ is ramified quadratic. The character is unramified and its value on $\sqrt{13}$ is $\chi_{K,13}(-13)=-1$.

At every nonsplit $v\nmid5$ the residue degree of $E_u$ over $\mathbf Q_p$ is two, including at $7$ and $13$. With $\alpha_p,\alpha_p^{-1}$ the unitary Satake roots of $f$, the localized Weil parameter therefore consists of
$$
\chi_u\operatorname{unr}(\alpha_p^2),\qquad
\chi_u\operatorname{unr}(\alpha_p^{-2}),
$$
where $\operatorname{unr}(\alpha)$ has geometric Frobenius value $\alpha$. The two characters are exchanged by conjugate duality. A fixed one would require $\alpha_p^4=1$, since $\chi_u^c=\chi_u^{-1}$ also at the ramified character. It would follow that $a_p(f)=0$ or $a_p(f)=\pm2p^{3/2}$. The preceding argument excludes zero and integrality excludes the other two values.

The localized Arthur parameter at these places is anti-tempered with trivial component group. LLS gives a singleton, and Mok Proposition 8.4.1 identifies its ordinary parameter with the evaluation.

### 5.4. The four representations

At either exceptional place the mixed parameter is $\chi_u\boxtimes S_2^D\boxtimes S_2^A$. Its two actual members are supercuspidal, with ordinary parameter
$$
(\chi_u\boxtimes S_3^D)\oplus\chi_u .
$$
The following entries are **ordinary** enhancements, ordered by lengths three and one.

| Global representation | $v_1$ | $v_2$ |
|---|---|---|
| $\pi_{++}$ | $(+,-)$ | $(+,-)$ |
| $\pi_{+-}$ | $(+,-)$ | $(-,+)$ |
| $\pi_{-+}$ | $(-,+)$ | $(+,-)$ |
| $\pi_{--}$ | $(-,+)$ | $(-,+)$ |

Each local Arthur character at $v_1,v_2$ takes the same negative value on the sole generator. The global quotient is trivial. Theorem 3 gives all four products, each cuspidal of multiplicity one. Every remaining local packet is a singleton. These four exhaust the discrete near-equivalence class. Their ordinary local parameters agree at every place and their Arthur character pullbacks agree as well.

## 6. Separate comparison with the theta packet

### Lemma 4. The exceptional theta sign

Assume the setting of Theorem 3 and the stable-range theta results below, with the quasi-split multiplicity formula for the auxiliary group. Every theta member at $v\in T_-$ has negative value on the unique component generator. Under the global result of Theorem 3, the exceptional theta packet consists precisely of its two ordinary tempered members with this common Arthur label.

**Proof.** Use the even-dimensional unitary case of [CZ, §3.1](https://ems.press/content/serial-article-files/51452#page=13). Choose $r>2n$, a trace-zero element $\delta_E\in E^\times$, and the skew-Hermitian space $W$ consisting of $r$ hyperbolic planes and the line represented by $\delta_E$. Let $H=U(W)$. Fix a global additive character and splitting characters $\chi_V=1$ and $\chi_W$ with $\chi_W|_{\mathbf A_F^\times}=\omega_{E/F}$. In §5 one may use $r>4$, $\delta_E=\sqrt{-7}$, the additive character from the rational trace and $\chi_W=\chi$.

The elliptic auxiliary parameter and its component quotient are
$$
\Theta(\psi)=(\Pi\chi_W^{-1})[2]\boxplus 1[2r-2n+1],
\qquad
\mathcal S_{\Theta(\psi)}=\mathbf F_2^2/\langle(1,1)\rangle .
$$
By [CZ, §5.3 and Lemma 5.6](https://ems.press/content/serial-article-files/51452#page=24) the full source group $A=\mathbf F_2$ maps isomorphically onto this quotient, sending its generator to the first block. The pullback of the auxiliary global character is $\epsilon_\psi=1$. Locally the theta character is defined by this same pullback from the chosen auxiliary packet member.

First choose a discrete representation $\pi^+$ in the distinguished quasi-split $\psi$-part. Indeed the global quotient is trivial, the evaluated members exist by Mok Proposition 8.4.1, and [Mok, Theorem 2.5.2](https://arxiv.org/pdf/1206.0882#page=35) gives occurrence. Its abstract lift $\sigma^+=\theta^{\rm abs}(\pi^+)$ is discrete by [CZ, Theorem 3.1](https://ems.press/content/serial-article-files/51452#page=15). The unramified formula [CZ, (5.1)](https://ems.press/content/serial-article-files/51452#page=23) and quasi-split support identify its parameter with $\Theta(\psi)$.

Fix one exceptional place $v$. At that place the distinguished quasi-split source lift gives positive pullback on the generator, since its image in the full local source group is $z_v$ and [CZL, Theorem 2.8](https://arxiv.org/pdf/2104.12354#page=13) identifies the labeled distinguished packet. In using this label one can invoke CZL Theorem 8.7(1)–(2) on the nonarchimedean auxiliary group as well, so the auxiliary representation has a unique packet occurrence there.

Suppose a theta member on $G_v^-$ had positive pullback. By the definition of the theta packet it has an auxiliary member $\sigma_v^-$ lifting it, with that pullback. Replace only $\sigma_v^+$ by $\sigma_v^-$ in the occurring product. The global auxiliary character is unchanged because the source generator maps onto the entire auxiliary quotient. By [CZ, Theorem 3.4](https://ems.press/content/serial-article-files/51452#page=18), the quasi-split multiplicity formula gives a discrete auxiliary occurrence $\sigma$.

This is impossible by low-rank factorization. The local lift at $v$ has rank $2n<r$. Rank at that one place suffices for global rank $2n$. By [Li, *Automorphic forms with degenerate Fourier coefficients*, Proposition 5.7](https://doi.org/10.1353/ajm.1997.0017) in the formulation of [CZ, §3.2](https://ems.press/content/serial-article-files/51452#page=15) and [CZL, Theorems 2.2–2.3](https://arxiv.org/pdf/2104.12354#page=7), we have
$$
\sigma\simeq\theta^{\rm abs}(\pi')\otimes\lambda
$$
for a coherent global Hermitian space $V'$ of dimension $2n$ and an automorphic character $\lambda$ of $H$.

At each nonsplit place compare the factorization with the constructed local lift with trivial auxiliary character. The local bijection includes the character as part of its input and is disjoint over the source Hermitian spaces. See also [Li, Theorems 4.7–4.8](https://www.numdam.org/item/CM_1989__71_1_29_0.pdf#page=18). Thus $V'$ must be non-quasi-split at precisely the single changed place and distinguished at every other nonsplit place. Split Hermitian spaces are unique. The product of the local Hermitian invariants would be $-1$, contradicting reciprocity. No assertion about vanishing of the global character $\lambda$ is needed.

All available exceptional theta members therefore have negative pullback. This proves the sign without using the mixed inner trace calculation. For **identification and nonemptiness**, now use Theorem 3 together with CZ Theorem 7.7, available by (4). Each of the two exceptional representations occurs in a global product and hence in the theta packet. Any additional theta member could replace an exceptional component in such a product without changing the global character. This contradicts the exhaustion in Theorem 3. Local multiplicity-freeness gives the asserted labeled multiset. $\square$

The sign argument uses one changed place. Merely placing an identical label at two isomorphic exceptional places would determine equality of the available signs but would not determine their common value.

## 7. Arithmetic comparison for the example

Let $\ell\ne5$ and fix a coefficient identification with $\mathbf C$. Use the Tate convention $\mu_j=\epsilon_\ell^{-j}$, with value $q^j$ on geometric Frobenius. Let $r_f$ be the two-dimensional representation of the weight-four newform in the normalization
$$
\det r_f=\mu_3,\qquad
\det(X-r_f(\mathrm{Frob}_p))=X^2-a_p(f)X+p^3
\quad(p\nmid5\ell).
$$
The Hecke character $\chi_K\nu_K^{-1/2}$ is algebraic, with infinite exponents $(-1,0)$ in the chosen embedding. Let $\rho_\chi$ be the rank-one partner of $\chi\nu_E^{-1/2}$ obtained by restriction of the corresponding character of $K$. Set
$$
A_f=r_f(2),\qquad R=(A_f|_{\Gamma_E})\otimes\rho_\chi .
$$
Here $\Gamma_L$ denotes the absolute Galois group of $L$. At good places $A_f$ has normalization $\pi_f\nu^{1/2}$, so $R$ matches $\Pi$ with arithmetic weight zero. The restriction of $r_f$ to the finite-index normal subgroup $\Gamma_E$ is semisimple, and its monodromy at $5$ is nonzero. It cannot split as a sum of characters. Thus $R$ is absolutely irreducible.

For the monodromy assertion use [Carayol, Théorème (A), §§0.4–0.7](https://numdam.org/item/10.24033/asens.1512.pdf#page=3), with the above Hecke normalization. In unitary notation the arithmetic Weil–Deligne parameter of $r_f$ at $5$ is the parameter of $\pi_{f,5}$ twisted by $\nu^{-3/2}$. Restriction to the unramified quadratic extension preserves the nonzero monodromy, and twisting by $(2)$ and $\rho_\chi$ makes the net norm exponent zero. All calculations at $5$ here are away from $\ell$.

For $s\in\Gamma_F\setminus\Gamma_E$ and $g\in\Gamma_E$, class field transfer gives
$$
\rho_\chi(g)\rho_\chi(sgs^{-1})=\mu_1(g),\qquad
\rho_\chi(s^2)=-\mu_1(s).
$$
Indeed the plus transfer of the rank-one character is $\omega_{E/F}\nu_F^{-1}$. With $J_0$ the standard nondegenerate alternating matrix of size two, put $J=J_0 A_f(s)^{-1}$. Since $\det A_f=\mu_{-1}$,
$$
R(g)^tJR(sgs^{-1})=J,\qquad
J^t=-\mu_1(s)J_0 A_f(s)=JR(s^2).
$$
Thus $R$ has the positive conjugate sign and multiplier one. At central weight $w=1$ the evaluated arithmetic projection is
$$
D=R\oplus R(-1).
$$
Indeed the two exponents of the evaluated unitary parameter are $\pm1/2$, and the common arithmetic twist is $\nu^{-1/2}$. The resulting constituent weights are zero and two.

At $u\mid5$ we have $q_u=25$ and $\chi_u(5)=-1$. In arithmetic normalization both semisimple Weil actions admit the same Frobenius matrix
$$
\Phi=\operatorname{diag}(-1/5,-5,-5,-125).
$$
Writing $E_{ij}$ for matrix units, choose bases so that
$$
N_{\rm proj}=E_{12}+E_{34},\qquad
N_{\rm ord}=E_{12}+E_{24}.
$$
In both cases $\Phi N\Phi^{-1}=25^{-1}N$. Here $N_{\rm ord}$ refers to the ordinary local member after the same arithmetic twist.

| Invariant | Arithmetic projection | Ordinary member |
|---|---:|---:|
| Rank of $N$ | 2 | 2 |
| $N^2$ | $0$ | $E_{14}$ |
| $N^3$ | $0$ | $0$ |
| Jordan partition | $2+2$ | $3+1$ |

Thus equality of the semisimple Weil action and the first monodromy rank leaves an ambiguity detected by the square. Chebotarev and semisimplicity also preclude replacing $D$ by a different global semisimple representation with the same good Frobenius family and the ordinary Jordan partition at $5$.

## 8. Two further local consequences

### 8.1. Requiring evaluation at every place

On the distinguished quasi-split form [Mok, Proposition 8.4.1](https://arxiv.org/pdf/1206.0882#page=240) embeds the evaluated ordinary packet with multiplicity one and pulls its labels back from the evaluated component group. Every nonzero real exponent pairs with its opposite in a general-linear factor. Only odd lengths supply an exponent-zero constituent. Equal bounded Deligne types at the zero exponent merge.

At a good inert place all odd lengths have the same required Weil sign. Consequently the correction group **within the evaluated packet** is
$$
B_{\rm eval}
=\operatorname{span}\left\{\sum_{\substack{n_i\ {\rm odd}\\ d_i\ {\rm odd}}}e_i^\vee\right\}\cap z^\perp .
\tag{12}
$$
Indeed the bounded residual packet on the distinguished nonarchimedean form realizes its whole central-compatible fibre, and the other factors contribute no components. This group has dimension at most one and vanishes for odd $N$. On a globally distinguished quasi-split form any even-length block with $\epsilon_\psi(e_i)=-1$ obstructs occurrence with the evaluated ordinary parameters everywhere. Every such local pullback kills $e_i$, including at the archimedean places.

### 8.2. A mixed pair in a relevant Levi

Let a nonarchimedean unitary space be $V_0\oplus\mathbb H^{2ah}$ and take
$$
\psi_v=\phi_0\oplus\beta\oplus\beta^{c\vee},\qquad
\beta=\rho\boxtimes S_a^D\boxtimes S_2^A,\qquad a\ge2,
$$
where $\rho$ is irreducible bounded of dimension $h$ and $\phi_0$ is tempered. Let $\pi_0$ be an ordinary member for $\phi_0$ on $U(V_0)$, and put $\delta=\operatorname{St}_a(\rho)$. The evaluated ordinary quotient
$$
\operatorname{LanglandsQuotient}
\left((\delta\times\delta^{c\vee})\nu^{1/2}\rtimes\pi_0\right)
\tag{13}
$$
belongs to the local theta packet with the inherited label on the residual component group.

Indeed [CZ, Theorem 6.3](https://ems.press/content/serial-article-files/51452#page=28) supplies the tempered starting member with label. Apply [CZL, Theorem 7.3(1)–(2)](https://arxiv.org/pdf/2104.12354#page=41) directly to the Arthur-type inducing representation $\operatorname{Speh}(\delta,2)$. It places every constituent of $\operatorname{Speh}(\delta,2)\rtimes\pi_0$ in the theta packet and fixes the restriction of its character. No good-parity condition on the residual packet from the separate Corollary 5.4 is needed.

Induce (6) with $\pi_0$. Weyl invariance of semisimplified induction replaces the negative exponent block by its conjugate dual with positive exponent, giving the standard module in (13). The second summand of (6) induces only tempered constituents. The non-tempered quotient (13) must therefore occur in the Speh-induced term. Its ordinary parameter is the evaluation by Langlands classification. When the added pair contributes no new component generator, for example for $\rho\not\simeq\rho^{c\vee}$, the inherited character determines the full label.

## 9. Reproducibility and limits

Run `python3 check_mixed_unitary.py` with Python 3.10 or later. The companion uses only the standard library and exact arithmetic. Its SHA-256 digest is `6f44161f6005dd2853a3006967b8fd65d4299961d38d62fd0b1e71fe4324d1a8`. It checks all 1,554 ordered patterns of one to four ranks modulo two and lengths one to three, allowing an invisible local component. It computes the eta product and congruence through $q^{1000}$, the exceptional splitting and residue tests, the displayed Frobenius covariance, the ranks of nilpotent powers and the four combinations of ordinary signs. The Sturm argument establishes (10) in every degree.

The proofs of the correction group and the local endpoint identity have distinct hypotheses. The theta-sign lemma also requires the specified stable-range results and auxiliary quasi-split classification. The four-member conclusion remains conditional on the global trace identities in §1.1. The computations do not verify stabilization or a packet classification. No assertion is made about unrestricted mixed pure-inner parameters, or about a general arithmetic correspondence beyond the stated inputs.
