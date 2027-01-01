# Definite unitary groups in every degree

## A two-way arithmetic packet theorem and an even-degree exception to finite counting

**Research draft for review.** The general-rank compact label calculation, normalization and inverse below warrant independent checks. This is a proposed deduction for packets with arithmetic evaluation, not an all-member ordinary local compatibility theorem or a Lean certification.

**Conclusion.** The rank-three argument of [the full ledger, §§2–5](https://github.com/jawest/langlands-atg/blob/faed3ffe84234a6d5a403049834112b007d6888d/research/reductive-reciprocity/FIELD-CUT-U3-FULL-LEDGER.md#L42-L140) extends to every degree for groups of definite Hermitian spaces. The output is a multiplicity formula for actual representations with local theta labels. The arithmetic object is the standard semisimple restriction to the CM field, with recoverable strings and a local selection. Even in degree two the ordinary WD parameters of the selected representations can disagree with the arithmetic evaluation. Also in degree two, one generic arithmetic input can have infinitely many automorphic tensors. We give an exact finite existence test for generic inputs despite that phenomenon.

### Scope of the theorem

Let $E/F$ be CM over totally real, with involution $c$ and quadratic character $\omega$. Let $V$ be an $N$-dimensional Hermitian space over $E$, $N\ge1$, definite at every real place, and $G=U(V)$. Keep the actual space as pure inner datum. This includes all finite local forms arising this way, without a condition on residue characteristic or relative ramification. It excludes unitary groups of nonsplit central simple algebras at split places, similitude groups and projective quotients. The whole automorphic spectrum is discrete and cuspidal in the constant-term sense by anisotropy. All levels and central characters are allowed.

Use standard untwisted base change, normalized induction, $h=|\cdot|_{\mathbf A_E}$, geometric Frobenius, $e=\epsilon_\ell$ corresponding to $h$, and $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$. At complex places write $\chi_a(z)=(z/|z|)^{2a}$ for $a\in\frac12\mathbf Z$. Fix an embedding above each real place. Exponents below are holomorphic exponents in the algebraic Hecke convention, with $h$ contributing $+1$ at both embeddings. This avoids an implicit choice of Hodge–Tate sign.

The spectral input is [Chen–Zou, JEMS 27 (2025), 4769–4843, here CZ](https://doi.org/10.4171/JEMS/1564), including its quasi-split inputs, especially [Mok, Memoirs AMS 235 (2015), §§2.4–2.5, 3.2 and 8.2](https://arxiv.org/pdf/1206.0882). This is an application of their stated results with their dependencies, not an independent verification of the twisted trace formula or outstanding foundational inputs. See [CZ pp. 4771–72](https://ems.press/content/serial-article-files/51452?nt=1#page=3). No general inner-form Arthur conjecture or December manuscript is assumed.

**GL hypothesis for the two-way assertion.** In degrees $m\le N$ over $E$, stipulate the conventional correspondence for irreducible geometric representations and algebraic cuspidal GL representations, including irreducible/cuspidal equivalence at the chosen $\ell$, algebraicity at infinity and almost-all-place matching in the same normalization. In operational terms a geometric irreducible $B$ has a cuspidal partner $P$ with $\mathrm{rec}(P_w)$ matching $B$ at good places, allowing real norm shifts in $P$. Conversely the algebraically normalized cuspidal partners used here give irreducibles. Uniqueness follows by strong multiplicity one and Chebotarev. One only needs this for the blocks tested below. The stronger formulation using arithmetic weights assumes the usual weight comparison or derives it after identifying the cohomological partner. Compare the [pinned GL interface](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23711-L23731). An interpretation of formal interfaces as conventional objects is a hypothesis. Matching good polynomials alone supplies neither local monodromy nor irreducibility of known Galois systems.

## 1. Index and formula

Use distinct pairs $(\Pi_i,d_i)$ of conjugate self-dual unitary cuspidals on $GL_{m_i}(\mathbf A_E)$ and positive integers, with

$$
\sum_i m_i d_i=N,\qquad
\mathrm{sgn}_{As}(\Pi_i)=(-1)^{N-d_i}.
\tag{1}
$$

The sign denotes the Asai factor with a pole at one, plus for conjugate orthogonal. For lines this requires restriction $1$ or $\omega$, respectively. Write $\psi=\boxplus_i\Pi_i[d_i]$ with brackets for Arthur dimensions. Indeed the Arthur factor contributes $(-1)^{d_i-1}$ and the total sign is $(-1)^{N-1}$. These are Cases U0 and U1 of [CZ §2.1, pp. 4775–77](https://ems.press/content/serial-article-files/51452?nt=1#page=7).

At each real place require the constituents of $\Pi_{i,\infty}$ to be $\chi_{a_{ik}}$, with
$$
a_{ik}\in (N-d_i)/2+\mathbf Z,\qquad
H=\coprod_{i,k}\{a_{ik}+(d_i-1)/2-j:0\le j<d_i\}
\tag{2}
$$
having $N$ distinct entries. Drop the real-place index in this formula only. Sort $H$ decreasingly and subtract $\rho_N=((N+1)/2-t)_{t=1}^N$. This gives the only possible compact highest weight. Each interval lies in $(N-1)/2+\mathbf Z$, is consecutive in the sorted list, and forces equality of the corresponding consecutive highest-weight entries. Thus a strictly decreasing highest weight at even one real place forces every $d_i=1$. Different real places may order the blocks differently.

At every finite $w$ use the full Frobenius-semisimple WD parameter $D_{iw}=\mathrm{rec}(\Pi_{i,w})$, with inertia and Deligne operator. Form $\oplus_i D_{iw}\boxtimes S_{d_i,A}$, keeping the Deligne and Arthur groups separate. Its evaluation is
$$
D_w^{ev}=\bigoplus_{i,j}D_{iw}h_w^{(d_i-1)/2-j}.
\tag{3}
$$
A split place has one GL member with this ordinary parameter in the chosen orientation. In the opposite orientation use the contragredient. This follows from the type-II calculation [Mínguez, Thm. 1(2), Cor. 6.3](https://arxiv.org/pdf/0709.4384#page=3), with the opposite GL factor absorbing the contragredient and the splitting characters supplying the twist, as in CZ Remark 6.4(2). The calculation applies to an arbitrary Langlands quotient.

Here is the general test, also usable without any explicit compact label simplification. Let $e_i$ now denote a block flip in $C=\mathbf F_2^{\# i}$, **before** quotienting by the scalar. For a requested local representation $\pi_v$ let $B_v(\pi_v)$ be the multiset of characters of $C$ obtained by the construction below. Then
$$
m_\psi(\otimes'_v\pi_v)=
\#\left\{(b_v)_v:\ b_v\in B_v(\pi_v),\
\prod_v b_v(e_i)=
\prod_{j\ne i}\epsilon(1/2,\Pi_i\times\Pi_j^\vee)^{\min(d_i,d_j)}
\quad\forall i\right\}.
\tag{4}
$$
Take the restricted packet product of CZ §5.3, with unramified member of parameter (3) almost everywhere. Equivalently count in that product, retaining repeated entries. A missing entry gives zero. For unmarked arithmetic data require a nonempty selection satisfying (4). The epsilon factors are global over $E$. They can be computed using the full local GL factors, normalized with a coherent global additive character, including complex places. In particular one cannot in general replace them with conductor parities from the rank-one unramified CM calculation.

**Construction.** Write $N=2n$ or $2n+1$. Fix $r>N$, and a quasi-split skew-Hermitian $W$ of dimension $M=2r+1$ or $2r+2$ respectively. In the first case take anisotropic line $\delta$ as in CZ, for trace-zero $\delta\in E^\times$. Take unitary splitting characters restricting to $\omega^N,\omega^M$ respectively and the matching additive and Whittaker data of [CZ §§3.1, 3.5](https://ems.press/content/serial-article-files/51452?nt=1#page=13). Put
$$
L=M-N=2r-2n+1,\qquad
\Theta\psi=(\psi\otimes\chi_W^{-1}\chi_V)\boxplus\chi_V[L].
$$
The new length exceeds $N$. In particular it cannot collide with an old Arthur factor. For odd $N$ one can use $(\chi_V,\chi_W)=(\mu,1)$ and for even $N$ use $(1,\mu)$, where $\mu|_{\mathbf A_F^\times}=\omega$. Such unitary characters exist by extension of a character from the closed image of the base idele class group (compact norm-one part and the positive real factor). They are conjugate inverse by the norm identity. Section 2 will also use high odd powers or even powers to separate the real exponents.

Use the quasi-split local A-packet of $\Theta\psi_v$ on $U(W_v)$ with its labels. Keep the entries whose nonzero small theta lifts down to $G_v$ equal $\pi_v$. Pull their labels back under the map matching old summands after twist and then projecting modulo the large scalar. Finally localize $C$ into the small component group. At nonsplit places a good irreducible $T$ of the full local parameter contributes one determinant bit, and the image of $e_i$ there is
$$
[T:D_{iw}\boxtimes S_{d_i,A}]\pmod 2.
$$
Good means conjugate-dual of sign $(-1)^{N-1}$ including both $SL_2$ signs. Other multiplicity spaces have connected centralizers. This determinant description follows by decomposing into orthogonal, symplectic and paired general linear multiplicity spaces. It handles coincidences. Taking each local small character modulo its scalar in advance would erase pure-form information.

**Proof of (4).** [CZ Thm. 2.1](https://ems.press/content/serial-article-files/51452?nt=1#page=9) exhausts the spectrum by full near-equivalence classes, possibly empty. The global Witt index is zero. Thus every $m_i$ with $d_i>1$ is strictly greater than that index, exactly Assumption 7.2, regardless of local Witt indices. [CZ §5.3, Prop. 5.4 and Lemma 5.6, pp. 4792–95](https://ems.press/content/serial-article-files/51452?nt=1#page=24) supply the packet, the displayed epsilon character and its compatibility with the enlarged parameter. [Thm. 7.7 and Remarks 7.8–9, p. 4823](https://ems.press/content/serial-article-files/51452?nt=1#page=55) give precisely (4). This is a representation-theoretic test and does not presume a matrix algorithm for all small theta lifts.

## 2. Compact places without assuming a nongeneric inner-form classification

**Necessity, including potentially non-tempered GL localizations.** Let $\pi$ be a compact member with Harish-Chandra list $H_0$. Its ordinary tempered parameter $\phi$ has characters $\chi_t$ for $t\in H_0$. By [CZ Thms. 6.2–3, p. 4796](https://ems.press/content/serial-article-files/51452?nt=1#page=28), its upward correspondent is in the large packet of $\Theta\phi$. If it occurs by (4), local Howe duality places the same large representation in the packet of $\Theta\psi_v$.

Quasi-split real packet members have the infinitesimal character of the evaluated parameter. To see the precise input, [Mœglin–Renard, Pacific J. Math. 299 (2019), Thms. 1.1–2](https://doi.org/10.2140/pjm.2019.299.53) give cohomological induction for good parity and ordinary induction for the remaining bounded data. Their infinitesimal characters are the union of the shifted segment lists by the two induction formulas. For nonbounded localizations use the standard-module extension in [Mok immediately after Thm. 2.5.1](https://arxiv.org/pdf/1206.0882#page=33), which adds the corresponding exponents to the Levi lists and preserves infinitesimal character on subquotients. This also follows for the bounded case from Mok (3.2.11) with $s=s_\psi$ so all coefficients are positive, and Prop. 8.2.1. Thus one may subtract the **same multiset** of $L$ extra exponents and undo the common splitting shift. No regularity of the large parameter is needed for this cancellation.

Write a complex GL constituent $\chi_a h^s$, $a\in\frac12\mathbf Z$. Its holomorphic exponent is $a+s$. Since $H_0\subset (N-1)/2+\mathbf Z$, equality forces $s\in\frac12\mathbf Z$ real. Generic unitarity of the cuspidal GL local factors gives $|\Re s|<1/2$ (CZ Remark 6.1, Jacquet–Shalika Cor. 2.5). Thus $s=0$. The equality of lists gives exactly (2), including regularity inside every bare block. This argument avoids assuming Ramanujan before proving cohomologicality.

**Sufficiency and a label calculation for separated splitting data.** Choose $\chi_W$ with angular half-exponent $u$ so large in absolute value at each real place that every entry of $H-u$ is on the same side of $[-(L-1)/2,(L-1)/2]$ with a strict gap. This is possible simultaneously by powers of $\mu$ of parity $M$ since its angular exponents are all odd. Write $v_0$ for the half-exponent of $\chi_V$. The large lists have one common interval centered at $v_0$ and old entries shifted by $v_0-u$. They are regular integral. We claim that the compact entry occurs once locally and that the small label on each old string is the **product of the ordinary compact tempered labels at its positions**.

Here are details of the refinement argument. For $\Theta\phi$ the old entries are singletons. The upward lift of the compact representation is the cohomologically induced representation with those singleton coordinates all on one signature side and the remaining coordinates in the long Levi block. Indeed [Ichino, Adv. Math. (2022), §§3.4–4, Thm. 4.1(i)](https://arxiv.org/pdf/2008.06174#page=10) subtracts $u$, separates positive and negative entries, inserts the zero block and adds $v_0$. Interchanging the Hermitian and skew-Hermitian models by reciprocal trace-zero scalings preserves the symplectic tensor space and can exchange signature sides. Only uniformity within the old coordinates is needed here. Definiteness and the chosen separation give that uniformity. Stable range gives nonvanishing.

Now merge each consecutive old interval to one compact Levi block of size $d$. In ordinary (unnormalized inducing-weight) coordinates its entries are constant because the original coordinates decrease by one, exactly the step of $\rho_M$. Refining that block back to a Borel gives its determinant character by compact Borel–Weil, and cohomological induction in stages gives the same representation. Equivalently the normalized Levi coordinates of the merged block are its center with the internal $\rho_d$ restored at refinement. All these inductions are in good range by strict integral separation of the lists. Apply [Mœglin–Renard (1.3)–(1.4), Thm. 1.1](https://arxiv.org/pdf/1804.06121#page=4) on the **large quasi-split group**. The merged representation occurs once. A block with $b$ preceding positions and signature $(p,q)$ has label exponent
$$
pb+q(b+1)+\binom d2,\qquad d=p+q.
$$
This is exactly the sum of the singleton exponents $b+j$ on the positive side or $b+j+1$ on the negative side, $0\le j<d$. The long-block label is unchanged. This comparison uses the same Whittaker datum on both packets. Changing the real Whittaker normalization multiplies a flip by the determinant sign $(-1)^{\dim(\text{flipped space})}$ when the datum changes nontrivially, also multiplicative under refinement (equivalently interchange the two signature sides in (1.3)). Pull back and use CZ Thm. 6.3 for the refined parameter. Howe duality prevents a second large representation mapping to this same compact member. This proves the claim and gives a choice of global auxiliary data for which the real calculation is explicit.

For example in the [positive compact convention of the discrete-series formula, §5.3.1](https://arxiv.org/pdf/2002.09148#page=13) where the first line has plus sign, position $t$ contributes $(-1)^{t-1}$, hence a string beginning at $t$ gives $(-1)^{d(t-1)+\binom d2}$. Multiply over the $m_i$ intervals of block $i$. For a changed convention take the ordinary real LLC signs for the specified pure space and datum before multiplying. The label on the scalar need not be positive locally. Even a single double string has sign minus in this convention regardless of its position. Formula (4) with actual lifts remains valid for arbitrary coherent auxiliary data.

## 3. Arithmetic construction and converse

The uniform C-normalization uses $h^{(1-N)/2}$ on (3). Define
$$
a_i^0=(d_i-N)/2,\qquad
P_i=\Pi_i h^{a_i^0},\qquad
R=\bigoplus_i\bigoplus_{j=0}^{d_i-1} B_i e^{-j},
\tag{5}
$$
where $B_i$ realizes $P_i$. Thus
$$
B_i^c\simeq B_i^\vee e^{d_i-N},\qquad R^c\simeq R^\vee e^{1-N}.
\tag{6}
$$
Indeed the first relation follows on good polynomials and the second pairs $j$ with $d_i-1-j$. The two algebraic exponents of the top term are $a_i^0\pm a_{ik}$, both integral by (2). The first-coordinate list for $R$ is $H+(1-N)/2$. With the opposite Hodge–Tate sign convention negate the exponents. An embedding change exchanges the two coordinates. The compact ordinary characters at infinity are angular $\chi_t$ for $t\in H$, whereas an evaluated nontrivial string has radial factors.

**Established forward construction.** Choose $\eta_i=\mu^{f_i}$ with $f_i\in\{0,1\}$ satisfying
$$
f_i\equiv m_i-1-(N-d_i)\pmod2.
$$
Then $\Pi_i\eta_i$ is conjugate self-dual and regular cohomological. Its half-exponents are distinct and lie in $(m_i-1)/2+\mathbf Z$ at every embedding, with the opposite conjugate list. Subtracting $\rho_{m_i}$ gives integral dominant weights. For $m_i>1$ take the known semisimple system for $\Pi_i\eta_i$ in geometric normalization $\mathrm{rec}((\Pi_i\eta_i)h^{(1-m_i)/2})$ and tensor by the avatar of
$$
\eta_i^{-1}h^{(d_i-N+m_i-1)/2}.
\tag{7}
$$
Its angular parity cancels its half shift by the congruence defining $f_i$. Thus (7) is algebraic even if its displayed factors separately are not. For lines use ordinary algebraic class field theory directly on $P_i$. No half Tate character of $\Gamma_E$ has been chosen.

[Caraiani, Thms. 1.1–2](https://arxiv.org/pdf/1010.2188#page=1) give full compatibility away from $\ell$ and finite temperedness, and [Caraiani, Thm. 1.1 for places above $\ell$](https://arxiv.org/pdf/1202.4683#page=1) gives the remaining WD comparison. Their hypotheses are precisely CM, cuspidal conjugate self-dual and cohomological for the corrected blocks. Undo the twists. We have at **every** finite place, including wild and coefficient places,
$$
\iota\,\mathrm{WD}(B_i|_{\Gamma_{E_w}})^{F\text{-ss}}=D_{iw}h_w^{a_i^0},
\qquad
\iota\,\mathrm{WD}(R|_{\Gamma_{E_w}})^{F\text{-ss}}=D_w^{ev}h_w^{(1-N)/2}.
\tag{8}
$$
All $D_{iw}$ are tempered. Frobenius semisimplification retains $N_D$. For odd $N$ twist $R$ by $e^{(N-1)/2}$ to recover the ledger’s untwisted evaluation. For even $N$ retaining (5) avoids a spurious square root.

**Polarization in C-coordinates.** The sign of an arithmetic form is not obtained by transplanting the Asai sign in (1). For the cohomological system use [Bellaïche–Chenevier, Thm. 1.2, pp. 2–3](https://gaetan.chenevier.perso.math.cnrs.fr/articles/sign.pdf#page=2) on its polarized irreducible factors. Their sign is symmetric. Distinct Hodge weights give multiplicity one, and interchanged factors can be paired hyperbolically. Tensoring by (7) preserves symmetry while changing the multiplier over $E$ to $e^{d_i-N}$. Lines are immediate. Use the symmetric anti-diagonal pairing on the indices $j$ of each string. This yields an invertible symmetric $A$ with
$$
R(g)^t A R(cgc^{-1})=e(g)^{1-N} A
$$
for a fixed order-two complex conjugation in $\Gamma_F$.

For clarity use [Buzzard–Gee §8.3, pp. 39–40](https://www.ma.imperial.ac.uk/~tsg/Index_files/bgagsvn.pdf#page=40). On the connected C-dual quotient by $((-1)^{N-1}I,-1)$ use coordinates $(X,d)=(g u^{1-N},u^2)$. This is an isomorphism since the two choices of $u$ give the same quotient point. Conjugation acts by
$$
(X,d)\mapsto(d^{1-N}\Phi X^{-t}\Phi^{-1},d),\qquad \Phi^t=(-1)^{N-1}\Phi .
$$
Send $\Gamma_E$ to $(R,e)$ and $c$ to $(A^{-1}\Phi^{-1},-1)\rtimes c$, retaining the Galois projection throughout. The conjugation equation is the displayed pairing and the square is one by cancellation of $(-1)^{1-N}$ against the transpose sign of $\Phi$. The C-coordinate $d$ is cyclotomic. In the convention with multiplier negative on the disconnected generator of $\mathcal G_N$ the multiplier is $\omega^N e^{1-N}$, since the value at $c$ must be $-1$. This constructs an extension. We classify the restriction and packet data, without a claim of ordinary local matching of the section at every place.

**Inverse.** Given grouped geometric irreducibles $B_i$ with lengths $d_i$, require (6) blockwise, total degree $N$, and distinct pairs. Use the GL hypothesis to find $P_i$. Strong multiplicity one applied to (6) gives
$P_i^c=P_i^\vee h^{d_i-N}$. Hence $\Pi_i=P_i h^{(N-d_i)/2}$ is conjugate self-dual and unitary, since its real central norm exponent equals its negative. Check (1) by Asai poles and (2) on these partners, then use (4). For a purely weight-based version when the GL comparison includes infinity types, require the holomorphic exponents $p_{ik}$ of $B_i$ and conjugate exponents paired as $d_i-N-p_{ik}$, and require all $p_{ik}-j$ distinct at each embedding. Then $a_{ik}=p_{ik}-a_i^0$ gives (2). Even if one only has the holomorphic lists, generic unitarity and the half-integral argument of §2 force zero radial part after normalization when those lists match. Keep the Asai test if no sign comparison is stipulated. With [Mok Thms. 2.4.2 and 2.4.10](https://arxiv.org/pdf/1206.0882#page=22) it is automatic, since distinct real lines have value $(-1)^{N-d_i}$ at $-1$ and the opposite sign would require even multiplicities. The explicit Asai test avoids dependence on that shortcut.

Reconstruct the forward representations using (7). Good-polynomial equality and Chebotarev identify them with the inputs. Thus (8) follows even from a weak finite matching assumption once the cohomological partners have been found. In particular $D_{iw}$ for (4) can be recovered from the arithmetic input, not guessed from inertia alone.

**Ungrouped version.** Under the irreducible/cuspidal hypothesis the grouping in (5) is unique if it exists. At a common good place each irreducible summand has eigenvalue moduli $q_w^{(N-d_i)/2+j}$ by temperedness. Partition summands by their unitary GL normalization after removing the corresponding real norm exponent. In each class subtract the common midpoint $(N-1)/2$ from the powers of $q_w$. The resulting list must be a sum of centered strings of step one. With multiplicities $n(s)$, the number of strings of length $2s+1$ is $n(s)-n(s+1)$ for nonnegative half-integral $s$, separately on the two lattices. Check symmetry, nonnegativity, distinct pairs, actual Tate-twist identities and (1)–(2). In fact two strings with the same bare cuspidal have the same length parity by (1), so their real intervals intersect and (2) excludes them. This also explains why arithmetic evaluation loses local choices but need not lose the global partition. The absolute values here refer to actual GL partners via $\iota$, with a common good place chosen after the partners are known.

## 4. Generic packets in all degrees and an infinite family of local switches

Assume $d_i=1$ for all $i$. By (8) use ordinary tempered LLC at all finite places. [CZ §2.2, (2.5), Remark 2.3, Thms. 2.6 and 6.3](https://ems.press/content/serial-article-files/51452?nt=1#page=10) give the labels on the actual pure form and their compatibility. The right hand character in (4) is trivial by CZ Remark 5.5. At a nonsplit finite place set
$$
M_v(T,i)=[T:D_{iw}]\bmod 2,\quad z_v=M_v{\bf1},\quad
(-1)^{\kappa_v}=\omega_v((-1)^{N(N-1)/2}\det V).
$$
Use only distinct good types $T$. A local column of character bits $u_v$ satisfies
$$
u_v^t z_v=\kappa_v,\qquad
\sum_{v\ {\rm finite\ nonsplit}}M_v^t u_v=b_\infty ,
\tag{9}
$$
where the second equation is global and $b_\infty$ sums the compact labels of §2 in bits. Indeed $z_v$ records the scalar in the orthogonal multiplicity spaces, and Kottwitz compatibility imposes the first equation. If $z_v=0$ and $\kappa_v=1$ the local packet on this form is empty. Every admissible local bit vector gives one actual member. The vector is zero almost everywhere.

**Finite reduction for existence.** Choose a finite exceptional set including all bad parameters, bad spaces, ramified extensions and bad normalizations. At an inert place outside it the local parameters are unramified with zero monodromy. Non-self-dual eigencharacters occur in inverse pairs. The self-dual values $+1,-1$ have respective conjugate signs $+,-$ by evaluating at a square of a lift of base Frobenius. A wrong-sign type has even multiplicity within each block. Consequently the sole possible good type has Frobenius value $(-1)^{N-1}$ and its row, when present, is
$$
m=(m_1,\ldots,m_t)\bmod 2.
$$
For odd $N$ it must occur and $z_v=1$, leaving only the trivial choice. For even $N$, $z_v=0$. If $m\ne0$ the good type occurs at **every** such inert place, with two choices, and the nontrivial choice contributes $m$. If $m=0$ there may be two choices or one, but all give global contribution zero.

Thus solve the finite affine equations (9) on the exceptional set with one extra free column $m$ in even degree. This is necessary and sufficient for existence, since Chebotarev gives infinitely many available inert places and a single one realizes a nonzero required correction. When $N$ is even and $m\ne0$, every nonempty class has countably infinitely many all-level tensors by adding pairs of switches. When $m=0$ the existence decision remains finite, while the count depends on the number of good inert places with an actual $-1$ eigencharacter. Each such place supplies an independent finite-support bit. For odd $N$ the count is zero or $2^{\dim\ker}$ for the finite combined linear map in (9), after choosing one solution. These are counts of distinct tensors, with multiplicity one.

**Example over the ledger field.** Let $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $V=I_2$. There is a unitary $\mu$ unramified at every finite place, restricting to $\omega$, of angular exponents $(23,5)$ for the two embeddings fixing $i$. Indeed Minkowski bounds $18/\pi^2,\sqrt{12}/2$ give class numbers one. The units of $E$ are generated by $\zeta_{12},1+\zeta_{12}$ by relative norm $2+\sqrt3$ generating the totally positive units and Kronecker’s theorem for the kernel. The sum $23+5\cdot5=48$ kills both phases, so use the inverse infinity value on a generator of each finite ideal. Restriction follows from class number one and the real signs. Take the two distinct lines $\mu,\mu^{2a+1}$ for $a\ge1$. Their infinity order is the same at both places, so the two real labels cancel with coherent $\delta=i$ and the base trace additive character. At every inert finite place both characters are the unramified quadratic, giving $M_v=(1,1)$ and $z_v=0$. The pure sign is plus there. Hence exactly the finite even subsets of inert places occur as nontrivial-label sets. This is a generic family, including arbitrary choices of the two small residue characteristics subject to the single global parity. The generic odd-degree assertion of finitely many tensors cannot be copied to even degree.

## 5. Field effects and the first false strengthening

The discriminants $12$ and $144$ make the ledger extension unramified at every finite place. The primes above 2 and 3 are inert by adjoining $\zeta_3$ and $i$, respectively. For $I_N$ the signed determinant is a unit and hence a norm at all finite nonsplit places. Thus all finite pure signs are positive and the finite groups quasi-split. Other Hermitian spaces over the same fields still require the determinant test. A general CM pair can have ramified places even at 2. Neither (4) nor (8) discards them. Use the actual local involution, WD representations and norm character, with the splitting and Whittaker data of CZ. A base unit need not be a norm and a Frobenius eigenvalue test alone does not compute the signs. In odd rank both pure forms can give the same group with different labels, as in CZ Remark 2.3(2).

**A degree-two obstruction with a genuine automorphic representation.** Take $F=\mathbf Q$, $E=\mathbf Q(i)$, $V=I_2$ and the constant automorphic representation. It has multiplicity one by invariance. Its parameter is $1[2]$ by unramified standard transfer of the trivial representation (the $\rho_2$ shift, or the spherical principal series at good places and CZ Thm. 2.1). At 2, $-1$ is not a norm from $\mathbf Q_2(i)$. A norm of valuation zero comes from a unit of $\mathbf Z_2[i]$ and its sum of squares is $1$ modulo 4. Hence the plane is anisotropic and its unitary group compact. Every irreducible there is tempered, so its ordinary LLC parameter has bounded Weil image in the $W\times SL_2^D$ convention by [Chen–Zou, local LLC, Thm. 2.5.1](https://arxiv.org/pdf/2008.01771#page=5). Yet (3) is $h^{1/2}\oplus h^{-1/2}$ with trivial Deligne factor and unbounded Weil image. These cannot agree. Even without identifying the exact tempered enhancement, this disproves ordinary all-finite equality. Here (5) is simply $1\oplus e^{-1}$ and dividing by the common C-shift is essential to the comparison.

Even removing relative ramification leaves the [rank-three counterexample](https://github.com/jawest/langlands-atg/blob/faed3ffe84234a6d5a403049834112b007d6888d/research/reductive-reciprocity/FIELD-CUT-U3-FULL-LEDGER.md#L112-L118). For $\mu[2]\oplus\mu^{-2}$ with the displayed $(23,5)$ character, the projective root number is $-1$ and a single supercuspidal at the dyadic place occurs. See [Bakić et al., Thm. 3.11](https://math.mit.edu/~sdlh/papers/aws.pdf#page=15) and [Haan, Thm. 3.2(iii)](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=12) for the classical comparison. The ordinary block there contains $\mu_w\boxtimes S_{2,D}$, with nonzero monodromy, whereas (3) has zero monodromy. The degree-two argument above is independent of this classical example.

**Boundary.** For nongeneric $\psi$ the first additional local comparison usually wanted is identification of the small theta multiset and its labels with an independently normalized small-group A-packet. [CZ Remark 7.8](https://ems.press/content/serial-article-files/51452?nt=1#page=55) points to [Chen–Zou, *Theta correspondence and Arthur packets*, Thm. 2.8](https://arxiv.org/pdf/2104.12354#page=13) for nonarchimedean independence and comparison on the distinguished quasi-split space $V^+$ under boundedness, which (8) provides. The [author’s publication list](https://sites.google.com/umich.edu/jialiang-zou/publications) lists this as a preprint. It is unnecessary for (4). Even granting that comparison would not identify the ordinary L-parameter of every member with (3). A request for the ordinary parameters can be met abstractly by applying local LLC to the actual retained representations. A shortcut using just their evaluated GL data fails. The unmarked semisimple arithmetic object does not choose local enhancements, and the construction makes no claim of a canonical nonsemisimple lift restoring their monodromy.

## 6. Finite reproducibility checks

This code uses doubled exponents. It checks all block ranks and lengths fitting in ranks through 32, the refinement sign with either signature side, and the generic even-degree count. These checks do not decide nonvanishing of general theta lifts.

~~~python
from itertools import product
from math import comb
for N in range(1,33):
    for d in range(1,N+1):
        for m in range(1,N//d+1):
            f=(m-1-N+d)%2
            for k in (N-d, N-d+2, N-d-4):
                assert (k+f-(m-1))%2==0
                assert (d-N+m-1-f)%2==0
                for j in range(d):
                    H2=k+d-1-2*j
                    assert (H2-N+1)%2==0
                    assert H2+1-N==k+d-N-2*j
                    assert d-N-2*j+d-N-2*(d-1-j)==2*(1-N)
        for b in range(N-d+1):
            for q in (0,d):
                assert (d*b+q+comb(d,2))%2==sum(
                    b+j+(q==d) for j in range(d))%2
for r in range(1,13):
    assert sum(sum(u)%2==0 for u in product(range(2),repeat=r))==2**(r-1)
assert 3 not in {(a*a+b*b)%4 for a,b in product(range(4),repeat=2)}
print("normalization, polarization, refinement, parity and norm checks passed")
~~~

For a mixed check take $N=6$ with lengths $3,2,1$ on lines and half-exponents $11/2,1,-3/2$. The real segments are $(13,11,9)/2,(3,1)/2,-3/2$. The shifted highest weight is $(4,4,4,2,2,1)$. The top norm exponents are $-3/2,-2,-5/2$. All three top characters are algebraic, although two have half-integral norm shifts. This is a local normalization check without a global occurrence assertion. Conversely a repeated pre-subtraction entry is impossible, even when every individual bare line has the prescribed parity.

