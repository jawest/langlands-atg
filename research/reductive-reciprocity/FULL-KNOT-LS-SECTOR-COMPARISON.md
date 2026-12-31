# Labesse–Schwermer Theorem 5.4.1 and the full-knot count: one sector or the whole spectrum?

**Target.** [FULL-KNOT-CUSPIDAL-MULTIPLICITY.md](https://github.com/jawest/langlands-atg/blob/184b267f174e5a84be0e710d89d3b1ae05421f45/research/reductive-reciprocity/FULL-KNOT-CUSPIDAL-MULTIPLICITY.md) at `184b267`, and [Labesse–Schwermer, *Central morphisms and cuspidal automorphic representations*, §§5.1–5.5](https://arxiv.org/pdf/1812.03033v2#page=9) (cited as LS).

**Question.** The draft says the maximum multiplicity at a fixed central character is $|D|$, with one copy in each of $|D|$ sectors. LS Theorem 5.4.1 seems to give $1$ for the same groups. Which count does 5.4.1 make?

**Method.** I read LS and the draft and derived everything below before opening the [earlier referee report](https://github.com/jawest/langlands-atg/blob/986cf4c9e3f2a04709078148991ccb357c26dd4b/research/reductive-reciprocity/FULL-KNOT-CUSPIDAL-MULTIPLICITY-REFEREE.md). §7 compares the two. This is a review note only. There is no Lean build, no edit to the draft, and no contact with the authors.

## 0. Verdict

| Question | Answer |
|---|---|
| What 5.4.1 counts | **As proved, it counts a single extended central character.** It gives the multiplicity of $\sigma$ in the one summand $L^2_{\rm cusp}(H(F)\backslash H(\mathbf A),\omega_1)$ with $\omega_1=\omega_\pi|_{Z_1}$. The statement says "the cuspidal spectrum of $H$". |
| Example: $K=\mathbf Q(\sqrt{13},\sqrt{17})$, $n=4$, trivial centre, $\theta$ with free Galois orbit | Full multiplicity of the generic $\sigma_+$ is **2**. The 5.4.1 sum is **1**, for either cuspidal $\pi\supset\sigma_+$. Summand by summand the two sides agree, $1=1$ and $1=1$. |
| Whittaker test | **Confirmed.** $\sigma_+$ occurs twice, but a fixed global $\psi$-coefficient sees only one line in the two-dimensional multiplicity space. The kernel line is generic for $\psi^t$, $t=\mathrm{diag}(25,1,1,1)$. That character is locally conjugate to $\psi$ at every place but not globally. |
| Overlooked hypothesis? | Nothing stated in 5.4 excludes the example. $Z_1=Z_0H(F)$ would remove the tension, but LS assume it only in remarks ([§5.5](https://arxiv.org/pdf/1812.03033v2#page=13)), not in 5.4.1. No reading of "generic" helps. |
| Narrowest comparison | §6. This concerns one explicit $\sigma$ on one group, with $Z_1/Z_0H(\mathbf Q)\simeq D=\mathbf Z/2$. It is not a general claim that LS is wrong. |
| Strongest alternative interpretation | "Cuspidal spectrum of $H$" means $\rho_{{\rm cusp},\omega_1}$, the space set up in §5.1 and the only one the proof uses. On that reading 5.4.1 is correct in the example. The draft's $|D|$ is then the sum of $|D|$ instances of it. |
| Draft | Consistent with LS under the per-sector reading. No change to its mathematics is needed. |

## 1. Versions, corrections and follow-ups

* **arXiv.** [v1](https://arxiv.org/pdf/1812.03033v1#page=13) (7 Dec 2018) and [v2](https://arxiv.org/pdf/1812.03033v2#page=13) (23 Apr 2019) are listed on [the abstract page](https://arxiv.org/abs/1812.03033). The multiplicity theorem is v1 Theorem 4.4.1 and v2 Theorem 5.4.1. Statement and proof are word-for-word identical. The two §5.5 remarks on $Z_1$ and Chenevier are also unchanged. Otherwise v2 adds introductory material and footnotes, renumbers, and rewrites the closing functoriality remark of §5.5. In §5.1 only the wording changes.
* **Published version.** J. Number Theory 205 (2019) 170–193, [doi:10.1016/j.jnt.2019.05.005](https://doi.org/10.1016/j.jnt.2019.05.005). It is open archive, but ScienceDirect returned 403 to automated access, and the Elsevier API requires a key. **I could not read the published text.** The DOI suffix suggests acceptance around May 2019, after v2, but I have not confirmed that the printed §5.4 matches v2.
* **Corrections.** [Crossref](https://api.crossref.org/works/10.1016/j.jnt.2019.05.005) records no update or corrigendum, and searches found none. The Labesse–Schwermer erratum [arXiv:1912.04632](https://arxiv.org/abs/1912.04632) corrects Borel–Labesse–Schwermer (Compositio 1996), not this paper. LS itself is the correction of Labesse–Schwermer 1986 for $\mathrm{SL}_n$.
* **Follow-ups.** [arXiv:2407.10859, §4 (p. 9)](https://arxiv.org/pdf/2407.10859#page=9) reuses $(\star)$ with an explicit choice "let $\omega_1$ be a character … that occurs". Like LS 5.2.2, it works one summand at a time. For $\mathrm{SL}_n$, [Anandavardhanan–Matringe §9.1 (p. 27)](https://arxiv.org/pdf/2010.05678#page=27) recalls Hiraga–Saito, Mem. AMS 215 (2012), Thm 1.6: $m(\sigma)=M(L(\tilde\pi))$. That count runs over twists by arbitrary local characters $\eta_v$ modulo Hecke characters. It therefore does not hold the $\mathrm{GL}_n$ central character fixed. I know Hiraga–Saito only through this summary. I screened the citing works that OpenAlex lists by title and opened only 2407.10859 and 2010.05678. I found no work that revisits 5.4.1.

## 2. Quantifiers of Theorem 5.4.1

As printed ([p. 13](https://arxiv.org/pdf/1812.03033v2#page=13)), with $f$ injective from the start of §5.4:

> Let $G,H$ be quasi-split. Let $\pi$ be a generic cuspidal representation of $G$ and $\sigma$ a generic cuspidal representation of $H$ occurring in $\pi|_{H(\mathbf A)}$. Then $m(\sigma)=\sum_{\mu\in M(\pi)}m(\pi\otimes\mu)$, where $M(\pi)=Y(\pi)/X_{\rm loc}(\pi)X$.

Here are the quantifiers and what each one fixes.

1. **$Y(\pi)$** consists of characters of $G(\mathbf A)/Z^G(\mathbf A)H(\mathbf A)$ with $\pi\otimes\mu$ cuspidal. Each $\mu$ is trivial on $Z^G(\mathbf A)$, so **every $\pi\otimes\mu$ has the central character $\omega=\omega_\pi$**. Twists that are trivial on $H(\mathbf A)$ but change $\omega$ are excluded by definition.
2. **$X$** consists of characters of $G(\mathbf A)/H^+$, where $H^+=Z^G(\mathbf A)G(F)H(\mathbf A)$. These are automorphic and also trivial on $Z^G(\mathbf A)$. **$X_{\rm loc}(\pi)$** is the subgroup of $Y(\pi)$ fixing $\pi$; it is not required to be automorphic.
3. **Proof.** It has three sentences, all inside $\rho_{{\rm cusp},\omega}$. First, $\pi$ determines a unique $\sigma^+\subset\rho^+_{{\rm cusp},\omega}$. Second, $\sigma^+$ determines $\pi$ up to $X$. Third, "the set of representations $\pi'$ **in $\rho_{{\rm cusp},\omega}$** whose restriction contains $\sigma$ is $\{\pi\otimes\mu:\mu\in Y(\pi)\}$". By $(\star)$ ([p. 11](https://arxiv.org/pdf/1812.03033v2#page=11)), $\rho^+_{{\rm cusp},\omega}\simeq L^2_{\rm cusp}(H(F)\backslash H(\mathbf A),\omega_1)$ for $\omega_1=\omega|_{Z_1}$. The proof therefore counts $\dim\mathrm{Hom}_{H(\mathbf A)}(\sigma,L^2_{\rm cusp}(\omega_1))$.
4. **"Generic".** LS define it only locally ([§4.1, p. 9](https://arxiv.org/pdf/1812.03033v2#page=9)): a Whittaker model for some generic character. It is used only to make $\pi_v|_{H_v}$ multiplicity free. Nothing in the statement ties $\sigma$ to one global Whittaker datum.
5. **By the proof, the value of the sum depends on $\pi$ only through $\omega_\pi|_{Z_1}$.** If $\sigma$ lies in several $\pi$ with different $\omega_\pi|_{Z_1}$, each choice of $\pi$ sees only its own summand.

## 3. The $Z_1$-action and the twist quotient in the full-knot family

Let $\widetilde G=(\mathrm{GL}_n\times R_{K/F}\mathbf G_m)/\{(aI,a^r)\}$ and $\nu[g,p]=\det g/Np$. Then the draft's $H$ is $\ker\nu$. The inclusion is injective, both groups are quasi-split, and their derived groups agree, so LS §5.4 applies. $Z^{\widetilde G}\simeq R_{K/F}\mathbf G_m$, and $\nu(Z^{\widetilde G}(\mathbf A))=NJ_K$, $\nu(Z^{\widetilde G}(F))=NK^\times$, $\nu(\widetilde G(F))=F^\times$. Hence
$$
Z_1/Z_0H(F)\ \xrightarrow{\ \sim\ }\ (F^\times\cap NJ_K)/NK^\times=D,\qquad z\gamma\mapsto[\nu(\gamma)].
$$
Well-definedness uses $\nu(Z^{\widetilde G}(F))=NK^\times$. For surjectivity take $\gamma=[\mathrm{diag}(d,1,\dots),1]$ and $z=[1,p]$ with $Np=d$. In the kernel, $\nu(\gamma)\in NK^\times$, so $\gamma\in Z^{\widetilde G}(F)H(F)$.

* **Action of $Z_1$.** $Z_1$ normalizes $H(F)$, and left translation by it commutes with the right action. On $L^2_{\rm cusp}(H(F)\backslash H(\mathbf A),\omega_0)$ it acts through the finite group $D$, so this space is the orthogonal sum of $|D|$ summands $L^2_{\rm cusp}(\omega_1)$. These are the draft's sectors ([§2](https://github.com/jawest/langlands-atg/blob/184b267f174e5a84be0e710d89d3b1ae05421f45/research/reductive-reciprocity/FULL-KNOT-CUSPIDAL-MULTIPLICITY.md#L35-L41)), up to inverting $l$ under the left-translation convention. Take a cusp form $\phi$ on $\widetilde G$ with central character $\omega'$ and $c=z\gamma\in Z_1$. Then $\phi(ch)=\omega'(z)\phi(h)$, so **its restriction lies in the summand $\omega'|_{Z_1}$**.
* **Twist quotient.** $\widetilde G(\mathbf A)/Z^{\widetilde G}(\mathbf A)H(\mathbf A)\simeq J_F/NJ_K$ via $\nu$. Each local $\mu_v\in(F_v^\times/N_v)^\vee=D_v^\vee$ is the restriction of some $\beta\in A^\vee$. The Jacquet–Shalika argument of the draft's [§3, last bullet](https://github.com/jawest/langlands-atg/blob/184b267f174e5a84be0e710d89d3b1ae05421f45/research/reductive-reciprocity/FULL-KNOT-CUSPIDAL-MULTIPLICITY.md#L52) then gives $Y(\pi)=X_{\rm loc}(\pi)X$, so $|M(\pi)|=1$. Per summand, 5.4.1 and the draft both say **at most one copy**.
* **The excluded twists.** The draft's $\lambda_l\circ\nu$ is trivial on $H(\mathbf A)$. Its restriction to $\widetilde G(F)\cap Z^{\widetilde G}(\mathbf A)H(\mathbf A)$ is $l\ne1$, so it is not trivial on $Z^{\widetilde G}(\mathbf A)$. It lies outside $Y(\pi)$ by definition, and it moves the restriction into the summand $l$.

## 4. The example $K=\mathbf Q(\sqrt{13},\sqrt{17})$, $n=4$, trivial centre

### 4.1 Arithmetic

* $(17/13)=(13/17)=1$. So at each ramified prime the other quadratic subfield splits. At $2$, $\mathbf Q(\sqrt{13})$ is inert ($13\equiv5\bmod 8$) and $\mathbf Q(\sqrt{17})$ splits. $K$ is real. **Every $D_v$ is cyclic of order at most 2**, so squares are local norms everywhere and $25\in\mathbf Q^\times\cap NJ_K$.
* **$25\notin NK^\times$.** Suppose $25=N_{K/\mathbf Q}x$, and put $k=\mathbf Q(\sqrt{13})$ and $z=N_{K/k}x$. Since $(13/5)=-1$, $5$ is inert in $k$, so $(z)=(5)$. The fundamental unit $(3+\sqrt{13})/2$ has norm $-1$, so $z\in\pm5\,k^{\times2}$. Now $17$ splits in $k$, and at a place $w\mid17$, $K_w=\mathbf Q_{17}(\sqrt{17})$. The Hilbert symbol there is $(\pm5,17)_{17}=(\pm5/17)=-1$, so $z$ is not a local norm. This is a contradiction.
* All $D_v$ are cyclic and $A=C_2^2$, so [Tate's formula (Frei–Loughran–Newton, Thm 6.1)](https://arxiv.org/pdf/1508.02518#page=34) gives $|D|=|\wedge^2A|=2$. Hence **$D=\{1,[25]\}$**.
* $43$ is the least prime split completely in $K$: $(13/43)=(17/43)=1$. Let $\eta$ be a character of $\mathbf F_{43}^\times$ of order $42$. Assign the four places over $43$ the labels $\eta^{\pm1},\eta^{\pm2}$. Their product is trivial, and no nonzero translation in $A$ preserves the labelling.

These are hand checks. I also replayed them with a standard-library script, which is not pushed.

### 4.2 Groups

Here $r=1$. $\widetilde G=(\mathrm{GL}_4\times R_{K/\mathbf Q}\mathbf G_m)/\mathbf G_m$ and $H=\ker\nu$, $Z_0=T(\mathbf A)$. The element
$$
c=[\mathrm{diag}(25,1,1,1),\,p]\in H(\mathbf A),\qquad p\in J_K,\ Np=25,
$$
equals $z\gamma$ with $z=[1,p]$ and $\gamma=[\mathrm{diag}(25,1,1,1),1]$. Its image in $D$ is $[25]$, which is nontrivial. Since $625=N_{K/\mathbf Q}(5)$, we have $c^2\in Z_0H(\mathbf Q)$. At trivial centre, left translation $L_c$ is therefore a unitary involution of $L^2_{\rm cusp}(H(\mathbf Q)\backslash H(\mathbf A))$ commuting with $H(\mathbf A)$. **The two summands are its $\pm1$ eigenspaces $V_\pm$.**

### 4.3 Representations

* Let $\theta$ be a Hecke character of $K$, trivial on $J_{\mathbf Q}$, with the unit characters of §4.1 at $43$. It exists by the draft's [§4](https://github.com/jawest/langlands-atg/blob/184b267f174e5a84be0e710d89d3b1ae05421f45/research/reductive-reciprocity/FULL-KNOT-CUSPIDAL-MULTIPLICITY.md#L58). The regular sign of $C_2^2$ is trivial, so $\pi=\mathrm{AI}_{K/\mathbf Q}(\theta)$ is cuspidal with trivial central character. Put $\Pi=\pi\boxtimes1$.
* Let $\lambda$ be a unitary character of $J_{\mathbf Q}$ that is trivial on $NK^\times$, with $\lambda(25)=-1$. It extends the nontrivial character of $D$ off the closed discrete subgroup $\mathbf Q^\times\cap NJ_K$. It is not a Hecke character, since $25\in\mathbf Q^\times$.
* Put $\theta'=\theta\cdot\lambda^{-1}\circ N$. This is a Hecke character of $K$ with the same free orbit. Put $\pi'=\mathrm{AI}(\theta')$, with central character $\lambda^{-4}$, and $\Pi'=\pi'\boxtimes(\lambda\circ N)$, which is trivial on $[a,a]$. The draft's all-place input in [§4](https://github.com/jawest/langlands-atg/blob/184b267f174e5a84be0e710d89d3b1ae05421f45/research/reductive-reciprocity/FULL-KNOT-CUSPIDAL-MULTIPLICITY.md#L68-L80), passed in the earlier report §3, gives $\Pi'_v\simeq\Pi_v\otimes(\lambda_v^{-1}\circ\nu)$ at **every** $v$. So $\Pi'|_{H(\mathbf A)}\simeq\Pi|_{H(\mathbf A)}$, with the same $\psi$-generic constituent $\sigma_+$.
* **Central characters on $Z^{\widetilde G}(\mathbf A)\simeq J_K$.** $\Pi$ has trivial central character, and $\Pi'$ has $q\mapsto\lambda(Nq)$. Both are trivial on $T(\mathbf A)$, so both lie at trivial centre for $H$. On $z=[1,p]$ they take the values $1$ and $\lambda(25)=-1$. By §3, **restrictions from $\Pi$ lie in $V_+$ and restrictions from $\Pi'$ lie in $V_-$.**

### 4.4 Right-hand side of 5.4.1

Each local $\mu_v\in D_v^\vee$ is some $\beta_v$ with $\beta\in A^\vee$, and $\pi\otimes\beta\simeq\pi$ for all $\beta$, because $\pi$ is induced from $K$. Also $\mu\circ N_{K/\mathbf Q}=1$. Hence $\Pi\otimes(\mu\circ\nu)\simeq\Pi$ for every $\mu\in(J_{\mathbf Q}/NJ_K)^\vee$, and
$$
Y(\Pi)=X_{\rm loc}(\Pi)=\textstyle\prod'_vD_v^\vee\supset X=A^\vee,\qquad M(\Pi)=1,\qquad \sum_{M(\Pi)}m(\Pi\otimes\mu)=m(\Pi)=1 .
$$
The same holds for $\Pi'$. **The right-hand side is 1, whichever $\pi\supset\sigma_+$ is chosen.** $\Pi'$ never appears in the sum for $\Pi$: it differs from $\Pi$ by $\lambda^{-1}\circ\nu$, which is nontrivial on $Z^{\widetilde G}(\mathbf A)$ because $\lambda\circ N\ne1$.

### 4.5 Left-hand side

Restriction $\Phi\mapsto\Phi|_{H(\mathbf A)}$ is $H(\mathbf A)$-equivariant and maps into cusp forms. On $H(\mathbf A)$, the $\psi$-Whittaker coefficient of $\Phi|_H$ equals that of $\Phi$, since $U\subset H$. That coefficient is nonzero on $\Pi$ and on $\Pi'$, which are $\mathrm{GL}_4$ cusp forms tensored with a character. By local uniqueness it vanishes on every constituent of $\Pi|_{H(\mathbf A)}$ other than $\sigma_+$. Hence the restriction is nonzero on the $\sigma_+$-summand, which gives a ψ-generic copy $\iota_1$ in $V_+$. The same argument for $\Pi'$ gives $\iota_2$ in $V_-$. Since $V_+\perp V_-$, $m(\sigma_+)\ge2$. Each summand holds at most one copy, by 5.4.1 read per summand (§4.4) or the draft's §3. Since $|D|=2$,
$$
\dim\mathrm{Hom}_{H(\mathbf A)}\bigl(\sigma_+,L^2_{\rm cusp}(H(\mathbf Q)\backslash H(\mathbf A))\bigr)=2=1+1 .
$$

### 4.6 Whittaker test

Let $\psi(u)=\psi_0(u_{12}+u_{23}+u_{34})$ and $\psi^t(u)=\psi(tut^{-1})=\psi_0(25u_{12}+u_{23}+u_{34})$.

* **Globally inequivalent.** $H(\mathbf Q)$-equivalence of generic characters is realized in $B_H(\mathbf Q)$. Suppose $s=[s_0,p_s]\in T_H(\mathbf Q)$ gave $\psi^s=\psi^t$. Then $s_0\in\mathbf Q^\times t$, so $\det s_0\in25\,\mathbf Q^{\times4}$. But $\det s_0=N(p_s)$ is a global norm and $\mathbf Q^{\times4}\subset NK^\times$, so $25\in NK^\times$, which is false.
* **Locally equivalent everywhere.** $c_v\in T_H(\mathbf Q_v)$ conjugates $\psi_v$ to $\psi_v^t$ at every $v$. So $\sigma_+$ has a $\psi^t$-Whittaker functional $\Lambda'=\Lambda\circ\sigma_+(c)$, where $\Lambda$ spans $\mathrm{Hom}_{U(\mathbf A)}(\sigma_+,\psi)$. Each of these Hom spaces is a line by local uniqueness.
* **Computation.** Substitute $u\mapsto cuc^{-1}$ in the Whittaker integral and use $f(ch)=\pm f(h)$ on $V_\pm$. This gives $W_{\psi^t}(f)(1)=\pm W_\psi(f)(c)$. With $W_\psi\circ\iota_j=w_j\Lambda$ and $w_1w_2\ne0$ by §4.5,
$$
\begin{pmatrix}W_\psi\\ W_{\psi^t}\end{pmatrix}\circ(\iota_1,\iota_2)=\begin{pmatrix}w_1\Lambda& w_2\Lambda\\ w_1\Lambda'&-w_2\Lambda'\end{pmatrix}.
$$

**So the same abstract representation occurs twice, but on the multiplicity space $W_\psi$ is the single functional $a\iota_1+b\iota_2\mapsto(aw_1+bw_2)\Lambda$.** Its kernel, the line spanned by $w_2\iota_1-w_1\iota_2$, is a cuspidal realization of $\sigma_+$ with every $\psi$-coefficient zero. That line is detected by $\psi^t$, with value $2w_1w_2\Lambda'$. The two summands are the copies on which $W_{\psi^t}/W_\psi=\pm1$. This is the distinction drawn in the draft's [§1](https://github.com/jawest/langlands-atg/blob/184b267f174e5a84be0e710d89d3b1ae05421f45/research/reductive-reciprocity/FULL-KNOT-CUSPIDAL-MULTIPLICITY.md#L16): multiplicity of the right representation, not the span of the Whittaker coefficients for one datum.

Blasius-type multiplicity for $\mathrm{SL}_n$ behaves differently, because it occurs inside one summand. When $Z_1=Z_0H(F)$, locally equivalent generic characters are globally equivalent. The extra copies are then invisible to every Whittaker datum. Here, the extra copy is invisible to one datum and visible to another.

## 5. Hypotheses that might resolve the tension

* **$f$ injective; $G,H$ quasi-split; $\pi$, $\sigma$ cuspidal; $\sigma\subset\pi|_H$.** All hold.
* **Genericity.** $\sigma_+$ is generic in every sense: locally generic at every place, and ψ-generic in each of its two summands. If $m(\sigma)$ meant the $\psi$-generic multiplicity, it would always be $\le1$. That contradicts the purpose of 5.4.1, which LS introduce to explain $\mathrm{SL}_n$ multiplicities above one. **Genericity does not resolve the tension.**
* **$Z_1=Z_0H(F)$.** This would resolve it, since there is then one summand. It is not a hypothesis of 5.4.1. LS mention it after the theorem as "often" true, as true for $\mathrm{SL}_n\subset\mathrm{GL}_n$ when Grunwald–Wang holds, and as Chenevier's hypothesis. Here $Z_1/Z_0H(\mathbf Q)\simeq D=\mathbf Z/2$.
* **A fixed $\omega$.** The proof fixes one throughout. This is the resolution adopted in §6.

## 6. Narrowest precise comparison, and the strongest alternative interpretation

**Comparison.** Take $H=\ker\nu\subset\widetilde G=(\mathrm{GL}_4\times R_{K/\mathbf Q}\mathbf G_m)/\mathbf G_m$ with $K=\mathbf Q(\sqrt{13},\sqrt{17})$, trivial character of $Z^H=T$, and $\sigma_+$ the generic constituent of $\mathrm{AI}_{K/\mathbf Q}(\theta)|_{H(\mathbf A)}$. Then
$$
\dim\mathrm{Hom}\bigl(\sigma_+,L^2_{\rm cusp}(H(\mathbf Q)\backslash H(\mathbf A))\bigr)=2,
\qquad
\sum_{\mu\in M(\pi)}m(\pi\otimes\mu)=1\quad(\pi=\Pi\text{ or }\Pi').
$$
Each value of the sum equals $\dim\mathrm{Hom}(\sigma_+,L^2_{\rm cusp}(\omega_1))$ for $\omega_1=\omega_\pi|_{Z_1}$. So the identity proved by LS's argument is
$$
m_{\omega_1}(\sigma)=\sum_{\mu\in M(\pi)}m(\pi\otimes\mu),\qquad m(\sigma)=\sum_{\omega_1|_{Z_0}=\omega_0}m_{\omega_1}(\sigma),
$$
where for each $\omega_1$ the inner sum uses any cuspidal $\pi$ whose central character extends $\omega_1$ and which contains $\sigma$ (zero if none exists). Read as the full multiplicity, 5.4.1 undercounts **exactly when $\sigma$ occurs in more than one $Z_1/Z_0H(F)$-summand**. That requires $Z_1\ne Z_0H(F)$. For LS's main example, $\mathrm{SL}_n\subset\mathrm{GL}_n$, it can happen only in the Grunwald–Wang special case. In the full-knot family $Z_1/Z_0H(F)$ is all of $D$.

**Full count in this family.** Let $\widetilde Y$ be the characters of $\widetilde G(\mathbf A)/H(\mathbf A)$ with $\pi\otimes\mu$ cuspidal, and $\widetilde X$ the automorphic ones, that is, Hecke characters of $F$ composed with $\nu$. Restriction to $F^\times\cap NJ_K$ gives $\widetilde Y/X_{\rm loc}\widetilde X\hookrightarrow D^\vee$. For the kernel, extend $\mu|_{F^\times}$ to $\eta\in(J_F/NJ_K)^\vee$, using that $NJ_K$ is open. Then $\mu\eta^{-1}\in\widetilde X$ and $\eta\in Y=X_{\rm loc}X$. So $m(\sigma)=|\widetilde Y/X_{\rm loc}\widetilde X|$, which is $|D^\vee|=2$ in the example. This has the shape of the Hiraga–Saito count in §1, not of LS's $M(\pi)$. I claim it only for this family.

**Strongest alternative interpretation.** In 5.4.1, "the cuspidal spectrum of $H$" means $\rho_{{\rm cusp},\omega_1}=L^2_{\rm cusp}(H(F)\backslash H(\mathbf A),\omega_1)$, with $\omega_1$ fixed by $\omega_\pi$. On this reading 5.4.1 is correct in the example, $1=1$ in each summand, and the draft agrees with it. Four points support the reading.

1. §5.1 introduces exactly this space and names its right regular representation $\rho_{{\rm cusp},\omega_1}$.
2. The proof of 5.2.2 says "let $\omega_1$ be a character that occurs", so LS know that one $\sigma$ can sit over several $\omega_1$.
3. The proof of 5.4.1 confines itself to $\rho_{{\rm cusp},\omega}$.
4. §5.5 flags $Z_1\ne Z_0H(F)$ immediately afterwards.

Against it, the statement names neither $\omega$ nor $\omega_1$. The §5.4 preamble also motivates the theorem by the full $\mathrm{SL}_n$ multiplicity. On this reading the tension is a matter of exposition, not of error.

## 7. Comparison with the earlier referee report (read after §§2–6)

The [earlier report's §5](https://github.com/jawest/langlands-atg/blob/986cf4c9e3f2a04709078148991ccb357c26dd4b/research/reductive-reciprocity/FULL-KNOT-CUSPIDAL-MULTIPLICITY-REFEREE.md#L189-L214) reaches the same reading by the same route. It identifies $Z_1/Z_0H(F)\simeq D$ via $\nu(Z^{\widetilde G}(F))=NK^\times$ and gets $|M(\pi)|=1$ from Jacquet–Shalika. It concludes that 5.4.1 is a one-summand count that must be summed over $\omega_1$. Its summed formula matches §6. This note differs in four ways.

* The earlier report says the literal reading is "false whenever $|D|>1$". That is right given the draft's sharpness theorem, but it depends on the whole of §4 of the draft. Here the failure is pinned to one explicit $\sigma_+$ at $|D|=2$, and the per-summand reading is put forward as the strongest interpretation, not as a correction.
* The Whittaker test of §4.6 is new. It identifies the second global datum $\psi^t$.
* §1 is new. v1 and v2 agree verbatim, the published text was not accessible, and no corrigendum was found.
* The earlier report cites [TEN-SIGNS-1024-COPIES.md](TEN-SIGNS-1024-COPIES.md) as a second instance. I did not re-check that.

## 8. Scope

There are no changes to the draft. Several other notes apply 5.4.1 as a full-spectrum count: [SO4-NONSPLIT-MINIMUM.md](SO4-NONSPLIT-MINIMUM.md), [SO4-NONSPLIT-MULTIPLICITY.md §9](SO4-NONSPLIT-MULTIPLICITY.md), and [SO6-ALL-PLACE-COLLISION.md](SO6-ALL-PLACE-COLLISION.md). The SO6 note checks $Z_1=Z_0H(F)$ explicitly. [REVERSE-TYPE-A-CLOSURE.md](REVERSE-TYPE-A-CLOSURE.md) already uses the per-summand reading. I have not audited whether the SO4 notes need the summand check. No priority claim.
