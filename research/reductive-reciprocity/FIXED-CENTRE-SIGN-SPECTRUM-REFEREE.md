# Referee report: the fixed-centre sign spectrum

**Target.** [FIXED-CENTRE-SIGN-SPECTRUM.md](FIXED-CENTRE-SIGN-SPECTRUM.md) at `baf8963eb77cf08d37a2df1e3532808fb1b5e5b1`. The draft claims two things for $H=(\mathrm{SL}_{16}\times R^1_{K/\mathbf Q}\mathbf G_m)/\mu_{16}$ with $K=\mathbf Q(\sqrt{37},\sqrt{157},\sqrt{173},\sqrt{197},\sqrt{233})$:

* at one fixed central character the length-four discrete multiplicities are exactly $\{1,16,128\}$;
* at trivial central character the maximum is $1{,}024$.

It also states a general theorem (§§1–3) behind the example. **Method.** I tried to break the argument before checking it. The order was the upper bound, then sharpness, then the root test including the Hasse norm obstruction, then the numerical witness. Every arithmetic and finite step is replayed by [checks/check_fixed_centre_referee.py](checks/check_fixed_centre_referee.py), using the standard library and exact arithmetic. It takes about a minute. Primary sources were reread from scans where stated in §9. There is no Lean component and no priority claim.

## 0. Verdicts

| Item | Verdict |
|---|---|
| **Numerical example (§4 of the draft)** | **Pass.** Every number recomputes. The witness prime 3889 is in fact the least admissible prime for this field and length. The list $\{1,16,128\}$ and the contrasting $1{,}024$ are correct on the same group. |
| **General theorem (§§1–3)** | **Pass, conditional on the companion inputs the draft names.** These are the fixed-$\omega$ sector decomposition, the signed isobaric test, the Speh rule (S) and the power formula. I found no counterexample. The required changes are citation anchors and two clarifications of wording (§7). |
| Upper bound (§2 lemma) | Pass. A quadratic twist cannot interchange the two base-change constituents at the tracked place. The proof is written out with the explicit chain of places in §2.2. |
| Sharpness (§3) | Pass. The prescribed determinant, the closed-subgroup extension, cyclic induction and exact self-twists are all verified in §3. |
| Root test and Hasse obstruction (§1) | Pass. The earlier report's step "$\Psi'/\Psi$ factors through the norm" is **false** on this very group. An explicit failure is in §4.2. The draft's repair $\psi'/\psi=\gamma^n$ is correct. |
| Strengthenings (new, proved here) | (i) Splitting in the maximal exponent-2 subextension already suffices. (ii) A graded version of the lemma: an odd value on $\mu_{2^j}$ gives $\dim X\le s+j-1$. (iii) The hypothesis "all of $X$ trivial at $v$" cannot be weakened. (iv) Over $\mathbf Q$ at an odd prime, the draft's $z$-test is exactly the condition that every admissible seed central character is odd there. |

## 1. Notation and the exact claims checked

The notation is that of the draft:

* $K/F$ is abelian with group $A$ of exponent $m$, and $[K:F]=mn$ with $n=kh$;
* $T=R^1_{K/F}\mathbf G_m$;
* $Q=\bigwedge^2A/\sum_v\mathrm{im}\bigwedge^2D_v$, $c=\binom m2$, $U=cQ$ and $V=A/2A$;
* $b$ is the alternating map, $W_R=\langle b(R,R)\rangle$ and $s=v_2(k)$;
* $\Psi$ is a unitary Hecke character of $K$ extending $\omega$ on $T(\mathbf A_F)$, and $\psi=\Psi|_{C_F}$.

For a seed $\sigma$ (a unitary cusp on $\mathrm{GL}_k(\mathbf A_F)$), $X(\sigma)\le V^*$ is its group of quadratic determinant self-twists through $A$. Its length-$h$ string has multiplicity $2^{\dim U-\dim W_{X^\perp}}$ on $H$, by the companion formula ([ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md](ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md) (2)).

The draft claims the following.

* **(a)** Length $h$ occurs iff $\psi^{-1}$ has a unitary Hecke $h$-th root.
* **(b)** Every $X\le V^*$ with $\dim X\le s$ occurs exactly, with any prescribed root as seed central character.
* **(c)** Suppose there is a place $v$ split completely in $K$ and $z\in F_v^\times$ with $z^h=-1$ and $\omega_v(z)=-1$, and suppose $mk$ is even. Then only $\dim X\le s$ occurs.

## 2. The upper bound: can a twist interchange the constituents?

### 2.1 The interchange question, at one step

Let $\sigma$ be a unitary cusp on $\mathrm{GL}_k(\mathbf A_F)$ and $\chi\in X$ nontrivial, with quadratic field $L$. Assume every element of $X$ is trivial at $v$, so $v$ splits in $L$ as $w,\bar w$, and $L_w=L_{\bar w}=F_v$.

By [AC, III, Theorem 4.2(b), p. 202](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218), the base change is $\tau\boxplus\tau^\theta$ with $\tau\not\simeq\tau^\theta$ cuspidal of rank $k/2$. Take $\chi'\in X$. Then $\sigma\otimes\chi'\simeq\sigma$ gives
$$
(\tau\otimes\chi'_L)\boxplus(\tau^\theta\otimes\chi'_L)\simeq\tau\boxplus\tau^\theta,
\qquad \chi'_L=\chi'\circ N_{L/F}.
$$
By [Jacquet–Shalika II, Theorem (4.4), p. 809](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34), $\chi'_L$ either fixes both cusps or interchanges them.

**Central characters at the same place.** Comparing determinants at good places and using uniqueness of Hecke characters gives $\omega_\tau\omega_{\tau^\theta}=\omega_\sigma\circ N_{L/F}$. Evaluate at $-1\in L_w^\times=F_v^\times$:
$$
\omega_{\tau,w}(-1)\,\omega_{\tau^\theta,w}(-1)=\omega_{\sigma,v}(-1)=-1 .
$$
So exactly one of $\tau,\tau^\theta$ is odd **at $w$**. Since $(\tau^\theta)_w\simeq\tau_{\bar w}$, equivalently $\tau$ is odd at exactly one of $w,\bar w$.

**An interchange is impossible.** Suppose $\tau\otimes\chi'_L\simeq\tau^\theta$. Then $\omega_{\tau^\theta}=\omega_\tau\,(\chi'_L)^{k/2}$, and at $w$ we have $\chi'_{L,w}=\chi'_v=1$. Hence $\omega_{\tau^\theta,w}=\omega_{\tau,w}$, which contradicts the parity split. So the answer to the referee question is **no**: no twist in $X$ interchanges the constituents.

Two remarks locate where each hypothesis enters:

* If $k/2$ is even, the interchange already forces $\omega_\tau=\omega_{\tau^\theta}$ globally, so the local triviality of $\chi'$ is not needed at this step. If $k/2$ is odd it is essential.
* For the *next* step, local triviality at $w$ is always needed. It is what makes the next quadratic field split at $w$.

The argument never uses local base change at $v$. It only uses the global identity of central characters evaluated at one place.

### 2.2 The iteration with an explicit chain of places

**Lemma (draft §2, restated with the tracked place).** Let $\sigma$ be a unitary cusp on $\mathrm{GL}_k(\mathbf A_F)$ and $X$ an elementary abelian group of quadratic self-twists. Let $v$ be a place with $\chi_v=1$ for all $\chi\in X$ and $\omega_{\sigma,v}(-1)=-1$. Then $|X|$ divides $k$.

*Proof, by induction on $k$.*

* *Base cases.* If $X=1$ there is nothing to prove. If $k$ is odd then $X=1$, since $\omega_\sigma=\omega_\sigma\chi^k=\omega_\sigma\chi$.
* *Passing to $L$.* Otherwise pick $\chi\in X$ nontrivial and form $L,\tau,\tau^\theta$ as in §2.1. Every element of $X$ fixes both $\tau$ and $\tau^\theta$. The kernel of $X\to X_L$, $\chi'\mapsto\chi'_L$, is the group of characters of $C_F$ trivial on $N_{L/F}C_L$, which is $\{1,\chi\}$. So $X_L$ is elementary abelian of order $|X|/2$ and fixes $\tau$.
* *Choosing the place.* Let $w_1\in\{w,\bar w\}$ be the place where $\tau$ is odd. Every element of $X_L$ is trivial at $w_1$, because $\chi'_{L,w_1}=\chi'_v$, and $L_{w_1}=F_v$.
* *Induction.* Apply the induction hypothesis to $(L,\tau,X_L,w_1)$. This gives $|X_L|\mid k/2$, hence $|X|\mid k$. $\square$

The chain of places is $v=w_0\leftarrow w_1\leftarrow\cdots\leftarrow w_r$. At each stage the retained factor is odd at $w_i$, all surviving twists are trivial there, and the completion is still $F_v$.

The draft says "the odd factor therefore inherits the whole restricted group". That is correct, but which factor is odd depends on the place: $\tau$ is odd at $w$ and $\tau^\theta$ is odd at $\bar w$. Both factors inherit $X_L$, and the iteration continues with the pair (factor, place) at which it is odd. §7 suggests a one-line rewording.

### 2.3 Application to every seed at the fixed character

Suppose $z\in F_v^\times$ with $z^h=-1$ and $mk$ is even. Then $N_{K/F}(z)=z^{mn}=(-1)^{mk}=1$, so the scalar $z$ lies in $T(F_v)$. For every extension $\Psi$, $\psi_v(z)=\Psi_v(z)=\omega_v(z)$, independent of the choice.

Every length-$h$ seed, in every sector and for every $\Psi$, has central character $\xi$ with $\xi^h=\psi^{-1}$. This holds because the sector signs are trivial on scalars. Hence
$$
\xi_v(-1)=\xi_v(z)^h=\psi_v(z)^{-1}=\omega_v(z)^{-1}=-1 .
$$
Every element of $V^*$ is trivial at a place split completely in $K$. The lemma therefore gives $\dim X(\sigma)\le s$ for every seed, and the multiplicity lies in $\{2^{\dim U-\dim W_R}:\mathrm{codim}\,R\le s\}$.

### 2.4 The hypothesis "all of $X$ trivial at $v$" is necessary

Take the dihedral group $D_4$ acting on $\mathbf C^2$, with rotation $\begin{psmallmatrix}0&-1\\1&0\end{psmallmatrix}$ and reflection $t=\mathrm{diag}(1,-1)$. All three nontrivial quadratic characters are self-twists, since the character vanishes off the centre. So $\dim X=2=2v_2(2)$.

The reflection $t$ is an involution with $\det=-1$, and it lies in the kernel of exactly one nontrivial twist. Yet $|X|=4\nmid2$. So in the Galois model the conclusion fails once one asks only that a single twist be trivial at the place. This is the Galois shadow of a dihedral cusp of $\mathrm{GL}_2$ with projective image $C_2^2$, at a place split in only one of its three quadratic fields; the report does not need the automorphic version.

The proof therefore needs **every** twist in $X$ trivial at $v$, and the sign test guarantees this by splitting. Check script, Part E.

### 2.5 Galois-side stress test

On the Galois side the lemma says the following. Let $\rho$ be irreducible of degree $k$ with quadratic self-twists $X$, and let $t$ be an involution in $\bigcap_{\chi\in X}\ker\chi$ with $\det\rho(t)=-1$. Then $|X|\mid k$. The automorphic proof above transfers verbatim, with restriction to $\ker\chi$ in place of base change and $t$ in place of $-1$.

Part E of the script tests this exactly on 735 irreducible monomial representations of finite groups with $k\in\{2,3,4,6,8\}$:

* random groups over regular, dihedral and $Q_8$ permutation patterns with root-of-unity entries;
* Pauli/Heisenberg groups;
* an explicit $k=8$ example.

For each representation it tests every subgroup $X'$ of the full self-twist group and every such $t$. There were **no violations**.

Both bounds are attained:

* $\dim X'=v_2(k)$ with an odd involution present, for $k=2,4,6,8$;
* $\dim X=2v_2(k)$ without one, for $k=2,4,6,8$.

The second is the varying-character budget of the companion note.

## 3. Sharpness at a prescribed determinant

Fix $X\le V^*$ with $r=\dim X\le s$, and a unitary $h$-th root $\xi$ of $\psi^{-1}$.

### 3.1 The field

Let $L\subset K$ be the fixed field of $X^\perp=\bigcap_{\chi\in X}\ker\chi$, so that $\mathrm{Gal}(L/F)=A/X^\perp$ has character group exactly $X$ and $[L:F]=2^r$.

Let $M$ be the degree-$k2^{-r}$ subfield of $\mathbf Q(\zeta_\ell)$, for a prime $\ell\equiv1\pmod{k2^{-r}}$ unramified in $K$. Since $\ell$ is totally ramified in $M$ and unramified in $K$, $M\cap K=\mathbf Q$, so $[MK:K]=[M:\mathbf Q]$.

With $E=LM$ we have $EK=MK$, so $[E:E\cap K]=[M:\mathbf Q]$. Also $[E:L]\le[M:\mathbf Q]$. Together these force $E\cap K=L$ and $[E:F]=k$. The extension $E/F$ is abelian.

### 3.2 The determinant

Let $\epsilon$ be the sign of the regular permutation action of $G=\mathrm{Gal}(E/F)$ on itself. Translation by an element of order $o$ has sign $(-1)^{(o-1)k/o}$. So $\epsilon$ is a quadratic character, nontrivial iff the 2-Sylow subgroup of $G$ is cyclic and nontrivial. Part D checks this formula and criterion on all 77 abelian groups of order at most 64.

For the example ($k=4$):

| $r$ | $G$ | $\epsilon$ |
|---|---|---|
| 0 | $C_4$ | nontrivial |
| 1 | $C_2^2$ | trivial |
| 2 | $C_2^2$ | trivial |

At almost all places, the automorphic induction is described by [AC, III, Definition 6.1 and formulas (6.1)–(6.2), pp. 215–216](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=231), together with induction by stages (p. 215). At an unramified place with Frobenius of order $f$, each orbit of $k/f$ places above it contributes the eigenvalues $\zeta_f^j\,\eta_w(\varpi)^{1/f}$, whose product is $(-1)^{f-1}\eta_w(\varpi)$. The total is $\epsilon(\mathrm{Frob})\,\eta(\varpi)$, where $\varpi$ is viewed as a scalar idèle of $E$.

So $\omega_{\mathrm{AI}(\eta)}=\epsilon\cdot\eta|_{C_F}$ at almost all places, hence everywhere by uniqueness of Hecke characters. With $\eta|_{C_F}=\xi\epsilon^{-1}$ the central character is exactly $\xi$. **Verified.**

### 3.3 The character $\eta$ (closed-subgroup extension)

Fix a place $u$ split completely in $EK$ at which $\xi$ is unramified, so $\epsilon$ is trivial there. The $k$ places $w_i\mid u$ all have $E_{w_i}=F_u$. Let $U_0=\prod_iO_{w_i}^\times$, embedded in $C_E$; the embedding is injective and compact.

**Intersection with $C_F$.** Suppose $[a]=[u_0]$ with $a\in J_F$, $u_0\in U_0$, so $a=u_0e$ with $e\in E^\times$. At a second completely split place, $e$ has equal images under all $k$ embeddings, so $e\in F^\times$. Then $u_0=ae^{-1}$ is scalar, so it is a diagonal unit. Thus $C_F\cap U_0$ is the diagonal image of $O_u^\times$.

**Compatibility.** On this intersection the prescriptions $\xi\epsilon^{-1}$ (unramified at $u$) and $\prod_i\chi_i$ both equal $1$. The labels are inverse pairs of distinct orders at least 3, plus the trivial character when $k$ is odd. They are $k$ distinct characters with product one; Part D checks this for $k\le64$.

**Extension.** $C_F$ is closed, because the scalar map is proper. So $C_FU_0$ is closed. The character on $C_FU_0$ is continuous, by the open mapping theorem for the σ-compact group $C_F\times U_0$ onto the closed subgroup $C_FU_0$. It extends to a unitary character of $C_E$ by Pontryagin duality. **Verified.**

### 3.4 Cuspidality along a prime cyclic tower

The labels are distinct, so $\eta^\gamma\ne\eta$ for every $\gamma\ne1$: $\gamma$ permutes the places $w_i$ simply transitively, and only the identity preserves distinct labels (Part D).

Take a tower $E=E_0\supset E_1\supset\cdots\supset F$ with prime cyclic steps. Inductively, the base change of the $i$-th induced representation to $E$ is $\boxplus_{\gamma\in\mathrm{Gal}(E/E_i)}\eta^\gamma$. A nontrivial conjugate under $\mathrm{Gal}(E_i/E_{i+1})$ has base change indexed by a disjoint coset. So the two representations are inequivalent, by Jacquet–Shalika (4.4).

Hence [AC, III, Theorem 4.2(e), p. 202](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218) gives a cuspidal induction at each prime step. Alternatively, [AC, III, Lemma 6.4, p. 217](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=233) gives cuspidality for a cyclic step of any degree. **Verified.**

### 3.5 Exact self-twists, excluding extra twists

* **Inclusion.** For $\chi\in X$, $\chi\circ N_{E/F}=1$ because $L\subset E$. So $\sigma\otimes\chi\simeq\sigma$ at good places, hence globally.
* **Exclusion.** Let $\chi\in V^*$ with $\sigma\otimes\chi\simeq\sigma$. Base change to $E$ and Jacquet–Shalika give $\eta\,\chi_E=\eta^\gamma$ for some $\gamma$. Now $\chi$ is trivial at $u$, which splits in $K$. Comparing unit labels at the $w_i$ then forces $\gamma=1$, so $\chi_E=1$. Thus $\chi$ factors through $\mathrm{Gal}(E/F)$ and through $A$, hence through $E\cap K=L$, so $\chi\in X$.

Non-quadratic twists, and twists not coming from $A$, play no role in the multiplicity formula. **Verified.**

### 3.6 Placing the string

$\mathrm{Speh}(\sigma,h)$ has central character $\xi^h=\psi^{-1}$. It sits in sector 0 as $[M,t]\mapsto\Psi(t)\,\mathrm{Speh}(\sigma,h)(M)$, and its self-twist group is $X(\sigma)$ by rule (S). So (b) holds as stated.

## 4. The root test and the Hasse norm obstruction

### 4.1 The test is intrinsic for a formal reason

For **one** fixed $\Psi$, the sectors exhaust the whole $\omega$-space, and in every sector the seed satisfies $\omega_\sigma^h=\psi^{-1}$. Conversely, any unitary $\xi$ is the central character of some rank-$k$ cusp, for instance the $X=0$ case of §3. So (a) holds for each single $\Psi$, and independence of $\Psi$ follows formally.

The draft's "point about choices" is therefore a consistency check, not a needed step. It is nonetheless correct, as §4.3 verifies.

### 4.2 The earlier report's factorization is false on this group

[The earlier report, §4.2 item 1](https://github.com/jawest/langlands-atg/blob/1f5e824dd3b4c944cbac44148d3009637f1e63c4/research/reductive-reciprocity/NORM-SPECTRUM-REFEREE-REPORT.md) asserts that $\Psi'/\Psi$ factors through $N_{K/F}(C_K)$, so that $\Psi'=\Psi\cdot(\gamma\circ N)$.

Now $[b]\mapsto N(b)$ induces an isomorphism
$$
\ker\big(N:C_K\to C_F\big)\big/\operatorname{im}T(\mathbf A_F)\ \xrightarrow{\ \sim\ }\ (F^\times\cap NJ_K)/NK^\times=:\mathcal K .
$$
*Proof.* It is well defined and onto. If $N(b)=N(e)$ with $e\in K^\times$, then $b/e\in T(\mathbf A_F)$. $\square$

Any $\gamma\circ N$ kills the left side. So the earlier claim holds for all $\Delta=\Psi'/\Psi$ iff $\mathcal K=0$.

On the five-radicand group, $|\mathcal K|=2^{10}$ ([Frei–Loughran–Newton, Theorem 6.1 (Tate)](https://arxiv.org/pdf/1508.02518#page=34); all $D_v$ are cyclic, Part B). An explicit failure:

* The local Artin symbols of $a=23$ are $e_1+e_2$ at 23, $e_1$ at 37 and $e_2$ at 157, and zero elsewhere. This uses quadratic reciprocity and the bit row `11000` at 23 (Part B).
* The power formula gives $[23^2]=(e_1+e_2)\wedge e_1+(e_1+e_2)\wedge e_2+e_1\wedge e_2=e_1\wedge e_2\neq0$ in $Q$.
* Choose $t\in J_K$ with $Nt=23^2$; this is possible because squares are local norms everywhere. Its class lies in $\ker N$ but not in $\operatorname{im}T$.
* Extend a character of the finite subgroup $\mathcal K$ with value $-1$ on $[t]$ to $C_K/\operatorname{im}T$. This gives $\Delta$ with $\Psi\Delta$ still extending $\omega$, but $\Delta\neq\gamma\circ N$ for every $\gamma$, since $\gamma(23^2)=1$.

So the step is false here, exactly as the draft says.

### 4.3 The draft's repair

Define $r(a)=\Delta(t)$ for $Nt=a^m$, with $a\in J_F$.

* **Existence.** Local Artin symbols are killed by $m$, and unramified units are norms of units.
* **Well defined.** Two choices of $t$ differ by an element of $T(\mathbf A_F)$, on which $\Delta$ is trivial.
* **Continuous.** The norm is open onto its image.

On $F^\times$, $r$ kills every $a$ with $a^m\in NK^\times$. So $r|_{F^\times}$ factors through $a\mapsto[a^m]$, whose image is $U$ by the power formula, and therefore equals $(-1)^{l([a^m])}$ for some $l\in U^\vee$. The adelic sign $\lambda_l$ takes the same values on $F^\times$: polarize the zero sum $\sum_v x_v=0$ with the quadratic refinement, which is linear on each local image. Hence $\gamma=r/\lambda_l$ is a unitary Hecke character.

Taking the scalar lift $t=a$ gives $N(a)=a^{mn}$, so
$$
\psi'(a)/\psi(a)=\Delta(a)=r(a^n)=\gamma(a)^n\lambda_l(a)^n=\gamma(a)^n .
$$
The last step holds because $\lambda_l$ is $\pm1$-valued and either $n$ is even or $U=0$. If $n$ is odd, the 2-Sylow subgroup of $A$ has order equal to its exponent, so it is cyclic and $\bigwedge^2$ of it vanishes. Since $h\mid n$, the $h$-th power coset of $\psi$ is unchanged. **Verified.**

### 4.4 What survives of the earlier statement

The earlier displayed consequence $\psi'=\psi\gamma^d$ (with $d=[K:F]$) does hold over $F=\mathbf Q$, although its proof does not.

The set of possible $\psi'/\psi$ is the annihilator of
$$
Z=\{[x]\in C_{\mathbf Q}:x\in K^\times T(\mathbf A_{\mathbf Q})\},
$$
by extension of characters from the closed subgroup $C_{\mathbf Q}\operatorname{im}T/\operatorname{im}T$. Now take $[x]$ with $x^d=a\in\mathbf Q^\times$. Then $a$ is a local $d$-th power everywhere. With no places excluded the Grunwald–Wang exception does not occur over $\mathbf Q$, so $a=b^d$ with $b\in\mathbf Q^\times$. Then $x/b$ is a $d$-torsion scalar idèle and lies in $T(\mathbf A_{\mathbf Q})$, so $[x]\in Z$.

Hence $C_{\mathbf Q}[d]\subset Z$, and the possible ratios lie in $\mathrm{Ann}(C_{\mathbf Q}[d])=(C_{\mathbf Q}^\vee)^d$. That group is closed, since $C_{\mathbf Q}^\vee\simeq\mathbf R\times(\text{discrete})$.

The Grunwald–Wang input is standard (Artin–Tate, *Class Field Theory*, Ch. X, Thm. 1), but I did not reread it from a scan in this pass. None of the verdicts depends on §4.4.

## 5. The $p=3889$ witness, recomputed

| Quantity | Value | Check |
|---|---|---|
| $p$ | 3889, prime, $p-1=2^4\cdot3^5$ | Part A |
| square roots of $37,157,173,197,233$ | $1241,779,806,1776,769$; Tonelli–Shanks agrees up to sign | Part A |
| splitting | all radicands are $\equiv1\pmod4$ (so $K/\mathbf Q$ is unramified at $p$), and all are squares mod $p$, so $p$ splits completely | Part A |
| $z$ | $427^4\equiv-1$; $427$ has order 8; the Hensel lift is checked mod $p^6$ | Part A |
| $z\in T(\mathbf Q_p)$ | $mk=8$ is even, and $z^{mn}=z^{32}=1$ | Part A |
| $\xi$ faithful mod $p$ | primitive root 11, $\operatorname{dlog}(-1)=1944=(p-1)/2$, so $\xi_p(-1)=-1$ | Part A |
| $\omega_p(z)$ | $\psi_p(z)=\xi_p(z)^{-4}=\xi_p(-1)^{-1}=-1$ (with $\operatorname{dlog}427=3402$), in either normalization of $\xi_p$ | Part A |
| $U$ | all $D_v$ cyclic, so $U=Q=\bigwedge^2\mathbf F_2^5$; the ten pair primes give an identity matrix of signs | Part B |
| fixed-centre list ($\mathrm{codim}\le2$) | $\{1,16,128\}$ over all 374 subspaces, using $\dim W_R=\binom{\dim R}{2}$ | Part C |
| varying list ($\mathrm{codim}\le4$) | $\{1,16,128,512,1024\}$ | Part C |

**Additional facts.**

* For odd $q$, $z^4=-1$ is solvable in $\mathbf Q_q$ iff $q\equiv1\pmod 8$. Among primes up to 3889 that are $\equiv1\pmod8$ and split completely in $K$, **3889 is the only one**. So it is the least admissible witness at $h=4$ for this $K$.
* The real place is split but cannot serve, because there is no real $z$ with $z^4=-1$.
* For $h\in\{1,2\}$ the sign test fails at **every** place for this $\omega$. Here $\psi=\xi^{-4}$, and $z^h=-1$ with $h\mid2$ forces $z^4=1$, so $\omega_v(z)=\xi_v(z^4)^{-1}=1$. For instance $\omega_p(-1)=1$ and $\omega_p(427^2)=1$. The draft makes no claim at those lengths.

**Verdict on the example:** pass. The length-four list at this $\omega$ is exactly $\{1,16,128\}$: the upper bound is §2.3 with $s=2$, and every value is realized by §3 with the prescribed root $\xi$. At $\omega=1$ the $Q_8^{\otimes2}$ seed of [TEN-SIGNS-1024-COPIES.md](TEN-SIGNS-1024-COPIES.md) has $\dim X=4$ and multiplicity $2^{10}$, on the same group and at the same length.

## 6. Strengthenings (proved)

### 6.1 Splitting in the exponent-2 subextension suffices

Let $K_2=K^{2A}$ be the compositum of the quadratic subfields of $K$. Every $\chi\in V^*$ factors through $\mathrm{Gal}(K_2/F)$. The facts $z\in T(F_v)$ and $\omega_v(z)=\psi_v(z)$ only use that $z$ is a scalar with $z^{mn}=1$. So the sign test of (c) may assume only that $v$ splits completely in $K_2$. In the example $K_2=K$, so nothing changes there.

### 6.2 Graded lemma

**Proposition.** Let $\sigma$, $X$ and $v$ be as in the lemma, with every element of $X$ trivial at $v$, and let $j\ge1$. Suppose $\omega_{\sigma,v}$ is not the $2^j$-th power of a unitary character of $F_v^\times$; this holds, for instance, if it is nontrivial on $\mu_{2^j}(F_v)$. Then
$$
\dim X\le v_2(k)+j-1 .
$$
For $j=1$ this is the draft's lemma.

*Proof, by induction on $k$, as in §2.2.* Form $\tau,\tau^\theta$.

* **Case 1: no element of $X$ interchanges the constituents.** Then $X_L$ fixes $\tau$ and $\omega_{\sigma,v}=\omega_{\tau,w}\,\omega_{\tau,\bar w}$. So one of the two factors is not a $2^j$-th power. Induct at that place: $\dim X_L\le v_2(k/2)+j-1$, which gives the claim.
* **Case 2: some $\chi'$ interchanges them.** As in §2.1, $\omega_{\tau^\theta,w}=\omega_{\tau,w}$, so $\omega_{\sigma,v}=\omega_{\tau,w}^2$.
  - If $j=1$ this is a contradiction.
  - If $j\ge2$, then $\omega_{\tau,w}$ is not a $2^{j-1}$-th power. The stabilizer $X_0$ of $\tau$ has index 2 and contains $\chi$. Its restriction to $L$ has dimension $\dim X-2$, fixes $\tau$, and is trivial at $w$. Induction with $j-1$ gives $\dim X-2\le v_2(k/2)+j-2$. $\square$

**Corollary (graded fixed-centre bound).** Suppose $v$ splits completely in $K_2$, and $z\in F_v^\times$ satisfies $z^{mn}=1$, $z^h\in\mu_{2^j}(F_v)$ and $\omega_v(z)\neq1$. Then every length-$h$ seed at $\omega$ has $\dim X\le s+j-1$. Indeed $\xi_v(z^h)=\omega_v(z)^{-1}\neq1$.

So the multiplicities lie in $\{2^{\dim U-\dim W_R}:\mathrm{codim}\,R\le\min(s+j-1,2s)\}$. This is an **upper bound only**. Its sharpness for $j\ge2$ at a prescribed central character is open: it would require Heisenberg-type seeds whose determinant can be prescribed.

The Galois analogue is tested in Part E, with $t$ of order dividing $2^j$, for $j=1,2,3$, with no violation. It is attained for $j=2$ at $k=4$, and by an explicit $k=8$ example ($\mathrm{Pauli}\otimes\mathrm{Ind}$, $\dim X=4=s+1$, $t$ of order 4 with $\det\rho(t)=-1$).

### 6.3 The $z$-test is optimal at odd primes over $\mathbf Q$

Let $F=\mathbf Q$, let $p$ be odd and split completely in $K_2$, let $mk$ be even, and suppose length $h$ is nonempty. Then the following are equivalent:

* the draft's hypothesis at $p$;
* every unitary $h$-th root of $\psi^{-1}$ is odd at $p$.

*Proof.* The forward direction is §2.3. Conversely, there are two ways the hypothesis can fail.

* $-1$ is not an $h$-th power in $\mathbf Q_p$. This is equivalent to $v_2(h)\ge v_2(p-1)$. Then a Dirichlet character $\mu$ mod $p$ of order $2^{v_2(p-1)}$ satisfies $\mu^h=1$ and $\mu(-1)=-1$. So if $\xi$ is a root, so is $\xi\mu$, with the opposite parity at $p$.
* A $z$ exists but $\omega_p(z)=1$. Then every root is even at $p$.

Both facts are checked for all odd primes below 2000 in Part A. $\square$

## 7. Requested edits to the draft (none affects the mathematics)

1. **AC anchors.**
   - Theorem 4.2 (all of parts (a)–(e)) is on p. 202, which is PDF page 218 of the Clay scan. The draft's `#page=219` lands on p. 203, where only part (f) appears.
   - In [ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md](ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md) §2, `#page=215` lands on p. 199; it should be 218.
   - For §3 of the draft, cite Theorem 4.2(e) (p. 202) for each prime step, and Definition 6.1, formulas (6.1)–(6.2) and Theorem 6.2 (pp. 215–216) for the Hecke eigenvalues used in the determinant. Lemma 6.4 (p. 217, the current `#page=233`) gives cuspidality for cyclic steps of any degree.
   - Theorem 7.1 and Proposition 7.2 are on p. 220 (PDF page 236).
2. **§2 wording.** Replace "The odd factor therefore inherits the whole restricted group. Iterate." with: "Both factors inherit the restricted group, of order $|X|/2$. Continue with the factor that is odd at the chosen place above $v$; all restricted twists are trivial there and the completion is still $F_v$."
3. **§1, "point about choices".** Add that, for a single $\Psi$, intrinsicness already follows from exhaustion by sectors. The computation $\psi'/\psi=\gamma^n$ is a correct consistency check.
4. Optionally record §6.1 (splitting in $K_2$ suffices) and the graded bound of §6.2.

## 8. Reproducibility

```
python3 -I research/reductive-reciprocity/checks/check_fixed_centre_referee.py
```

The script uses only the standard library, with exact integers and exact $\mathbf Z[\zeta_{2^a}]$ arithmetic, and has a fixed random seed. It takes about 45–60 seconds and ends with `all checks passed`. Parts A–D concern arithmetic and finite combinatorics. Part E is a finite-group model of the lemma; it is not a proof about automorphic representations.

## 9. Primary references, with exact locations

* J. Arthur, L. Clozel, *Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, Ann. of Math. Stud. 120 (1989), Ch. III ([Clay scan](https://www.claymath.org/library/cw/arthur/pdf/30.pdf)):
  - Theorem 4.2(b),(e), p. 202 (PDF p. 218);
  - Definition 6.1, Theorem 6.2 and (6.1)–(6.2), pp. 215–216;
  - Lemma 6.4, p. 217;
  - Theorem 7.1 and Proposition 7.2, p. 220.

  All were reread from the scan for this report.
* H. Jacquet, J. Shalika, On Euler products and the classification of automorphic forms II, *Amer. J. Math.* 103 (1981), Theorem (4.4), p. 809. Reread from the [scan](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34).
* C. Frei, D. Loughran, R. Newton, *The Hasse norm principle for abelian extensions*, [arXiv:1508.02518](https://arxiv.org/pdf/1508.02518#page=34), Theorem 6.1 (Tate). Reread.
* Extension of unitary characters from closed subgroups of LCA groups: Pontryagin duality (Hewitt–Ross I, (24.12), as cited in the earlier report; not reread here).
* Grunwald–Wang: E. Artin, J. Tate, *Class Field Theory*, Ch. X, Thm. 1. Used only in §4.4; not reread here.
* Companion inputs taken as stated:
  - [ABELIAN-NORM-POWER-DEFECT.md](ABELIAN-NORM-POWER-DEFECT.md) (1) and §4;
  - [ABELIAN-NORM-CENTRAL-CHARACTERS.md](ABELIAN-NORM-CENTRAL-CHARACTERS.md) §2;
  - [ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md](ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md) (2);
  - the signed isobaric test and rule (S) cited there.
