# Arbitrary Arthur lengths for a mixed block on an inner unitary group

*Local appendix to Mixed Arthur blocks of lengths three and four on pure inner unitary groups. The conventions and inputs for this calculation are given below.*

The two irreducible Aubert duals of the diagonal discrete series have the same ordinary Langlands parameter precisely at even length. At even length their ordinary monodromy has partition $(3,2^{b-2},1)$ and evaluation of the Arthur parameter gives $(2^b)$. At odd length one dual has the evaluated parameter and the other has partition $(4,2^{b-2})$.

These are three separate results.

- Theorem A computes ordinary Langlands quotients using the bounded classification, Jacquet modules and Aubert duality.
- Theorem B makes unitarity conditional on the depth-zero result of Ciubotaru's December 2026 preprint. It checks the type hypotheses even at residue characteristics $3$ and $5$.
- Theorem C identifies the endoscopic character sum under the additional quasi-split ECR and transfer hypotheses of §5. Its conclusion concerns this family on the specified inner form.

## 1. Conventions

Let $E/F$ be an unramified quadratic extension of nonarchimedean local fields of characteristic zero and odd residue characteristic $p$. Use $\nu=|\cdot|_E$, normalized parabolic induction and normalized Jacquet functors for upper standard parabolics. Set $b\ge2$ integral and let $\rho$ be the unramified character with $\rho(\varpi_E)=(-1)^{b-1}$. If $w\in W_F\setminus W_E$ lifts Frobenius then $w^2$ lifts Frobenius of $E$. The sign of a conjugate-self-dual unramified character $\chi$ is $\chi(w^2)=\chi(\varpi_E)$, unchanged by inverting reciprocity since the value is $\pm1$. Thus $\rho$ has sign $(-1)^{b-1}$. We have $\rho^{c,\vee}=\rho$, where $c$ acts through $\mathrm{Gal}(E/F)$.

Use the quasi-split group $G^*=U(2b)^*$ and the pure Hermitian inner form $G^-=U(2b)^-$ of Witt index $b-1$. Throughout the Witt tower use compatible Whittaker and pure-inner data, the stable embedding $\kappa=+1,\chi_+=1$ and the component signs in the Jacquet normalization of Mœglin–Renard. Use the bounded pure-inner correspondence in this normalization and extend it by Langlands quotients as in §2.4. An ordinary parameter is written after stable base change, with its enhancement specified separately. The embedding is injective on parameter classes by [Kaletha–Mínguez–Shin–White (KMSW), Lemma 1.2.5](https://arxiv.org/pdf/1409.3731#page=61).

Write $S_d=\operatorname{Sym}^{d-1}\mathbf C^2$, with $D$ for the Deligne and $A$ for the Arthur factor. Put

$$
\begin{aligned}
\psi_{2,b}&=\rho\boxtimes S_2^D\boxtimes S_b^A,\\
\Delta_b&=\rho(S_{b+1}^D\oplus S_{b-1}^D),\\
\phi_{\mathrm{pr},b}&=\bigoplus_{i=0}^{b-1}\rho\nu^{(b-1)/2-i} S_2^D .
\end{aligned}
$$

The first has sign $-1$, the second is its diagonal restriction, and the last is its evaluation on the Arthur norm cocharacter. The two distinct blocks of $\Delta_b$ both have sign $-1$. Its full component group has two generators, ordered by decreasing block size. The bounded pure-inner classification gives exactly two discrete series $\delta_\xi$ on $G^-$, with $\xi=(+,-),(-,+)$ since the central restriction is negative. See [KMSW, Theorem* 1.6.1 and its preceding qualification](https://arxiv.org/pdf/1409.3731#page=80) in the proved bounded range. The signs $\xi$ index these **tempered inputs**. The mixed Arthur centralizer has just one character satisfying the inner-form restriction.

Write $\widehat\pi$ for the irreducible Aubert dual and $\pi^\vee$ for the smooth contragredient. Our signed operator is

$$
D_G=\sum_{P=MN}(-1)^{\dim A_M}i_P r_P
$$

with $A_M$ the split central torus of $M$. Set $[d]_s=\operatorname{St}_d(\rho)\nu^s$.

## 2. The ordinary Langlands quotients

**Theorem A.** Put $h=b/2$. Choose $t$ and the supercuspidal representation $\sigma_\xi$ of $U(4t)^-$ as in the table. All the residual blocks carry $\rho$.

| Case | $t$ | Residual Deligne lengths | Residual signs |
|---|---:|---|---|
| Even $b$, either $\xi$ | $1$ | $3,1$ | $\xi$ |
| Odd $b$, $(+,-)$ | $3/2$ | $4,2$ | $(+,-)$ |
| Odd $b$, $(-,+)$ | $1/2$ | $2$ | $-$ |

Let $r=h-t$ and $s_j=h-1/2-j$ for $0\le j<r$. These centers are strictly decreasing and positive. With $J$ denoting the unique Langlands quotient,

$$
\boxed{
D_{G^-}\delta_\xi=\widehat\delta_\xi
 = J\left([2]_{s_0}\times\cdots\times[2]_{s_{r-1}}\rtimes\sigma_\xi\right).
}
\tag{A1}
$$

An empty list means $\sigma_\xi$. The ordinary parameter is

$$
\boxed{
\phi_\xi=\phi_{\sigma_\xi}\oplus
 \bigoplus_{j=0}^{r-1}\rho(\nu^{s_j}\oplus\nu^{-s_j})S_2^D .
}
\tag{A2}
$$

The nonzero exponent pairs have connected general-linear centralizers. The ordinary component group and enhancement come from the tempered residual representation in the Langlands-quotient normalization.

### 2.1. Reachable states and exact ordered Jacquet summands

Use [Mœglin–Renard, §§3.4–3.5, including the proof on pp. 9–10](https://arxiv.org/pdf/1803.07662#page=9) and [Liu–Lo–Shahidi, Theorem 7.2, Definition 7.3 and Lemma 7.4](https://arxiv.org/pdf/2405.17407#page=21). For a discrete parameter the $\rho\nu^x$ Jacquet component requires a length $d\ge2$ with $x=(d-1)/2$. If $d>2$ and $d-2$ is absent, shortening to $d-2$ gives the discrete series with the inherited label once. If $d-2$ is present with opposite sign, this component vanishes. A length-two block can be removed exactly for positive label, again with multiplicity one and the other labels retained. All references to presence are on the same $\rho$-line. In particular we use the equalities at the end of the proof of §3.4, beyond the nonvanishing criterion in its statement. No repeated-block Jacquet formula is needed.

**Lemma A.** Count the shortenings of the original upper and lower blocks by $i,j$ respectively. The reachable states have lengths

$$
 A=b+1-2i,\qquad B=b-1-2j,\qquad 0\le i\le j\le r,
$$

where a zero length is deleted and the surviving labels keep their order. The allowed moves and their normalized Jacquet exponents are

| Move | Condition | Exponent |
|---|---|---|
| Shorten the lower block | $j<r$ | $h-1-j$ |
| Shorten the upper block | $i<j$ | $h-i$ |

Every maximal lowering word has $2r$ entries. The number of distinct words is the Catalan number

$$
 C_r=\frac{1}{r+1}\binom{2r}{r}.
$$

**Proof.** If $j<r$, the lower length is at least $2t+1$. Its target is free when this length exceeds two. At length two the move occurs only in the $t=1/2$ row, where its label is positive. If $j=r$, the lower length is $1$, $2$ with negative label, or $0$, in the three respective cases. None allows a further lower move.

When $i=j$ and the lower block survives, it is adjacent to the upper block and bears the opposite label. Thus the upper move is forbidden. When $i=j=r$ and the lower block has disappeared, the upper length is two with negative label. When $i<j$, the upper length is at least $2t+3\ge4$ and its target exceeds the lower length. This move always gives a discrete series with inherited signs. At every stage the product of the labels stays negative. Thus all paths stay on the specified inner tower.

These moves preserve the triangular region in the statement and reach each of its states, for example by taking $j$ lower moves followed by $i$ upper moves. Every maximal path ends at $(r,r)$. The two exponents at a fork differ by $1+j-i>0$, so a word recovers its path. The paths are the balanced words in $r$ moves of each kind whose every prefix has at least as many lower as upper moves. Reflection through the first offending prefix subtracts $\binom{2r}{r-1}$ bad words from $\binom{2r}{r}$, with the subtracted count zero at $r=0$. Each path contributes once by transitivity and the irreducible Jacquet equalities. The endpoints have no gaps, alternating labels and a negative label on every surviving length-two block. They are precisely the supercuspidals in Theorem A. $\square$

For the standard Levi

$$
M_1=\mathrm{GL}_1(E)^{2r}\times U(4t)^-
$$

write a word $w=(x_1,\ldots,x_{2r})$ for the ordered character $\chi_w=\boxtimes_i\rho\nu^{x_i}$, read from the outermost isotropic line inward. Let $r_{P_1}(\pi)[w]$ denote its simultaneous generalized character summand, retaining the residual group action. Define the ordered concatenation

$$
W=\big((h-1,h),(h-2,h-1),\ldots,(t,t+1)\big).
$$

For $0\le j<r$ let $W^{(j)}$ interchange just the two entries in pair $j$, indexed from zero. Then

$$
r_{P_1}(\delta_\xi)[W]=\chi_W\boxtimes\sigma_\xi,\qquad
r_{P_1}(\delta_\xi)[W^{(j)}]=0.
\tag{A3}
$$

Indeed at the start of pair $j$ one has $i=j$ in Lemma A. The word takes a lower move and then an upper move. Reversing that pair attempts an upper move on the diagonal while leaving every earlier move unchanged. The lemma gives (A3), including the multiplicity. For $r=0$ interpret $W$ as empty and $P_1=G^-$.

The residual representation is supercuspidal, so $M_1$ is a supercuspidal-support Levi. Its split center has dimension $2r$, because the residual unitary center is anisotropic and each restriction-of-scalars general-linear line contributes one. Thus $D_{G^-}\delta_\xi=(-1)^{2r}\widehat\delta_\xi=\widehat\delta_\xi$ by the support sign in [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin (AGIKMS), Appendix B.1–B.2, Theorem B.2.3(2)–(4)](https://arxiv.org/pdf/2410.13504v3#page=158). Those two subsections concern arbitrary connected reductive groups. This use of Appendix B is independent of the hypotheses on packets in §5.

### 2.2. First proof by the ordered Jacquet module of the dual

For this Levi the Aubert–Jacquet formula on semisimplifications acts by conjugate contragredience on each general-linear character and by the irreducible Aubert dual on the residual group. See [Tadić, §§2.1, 2.3 and 2.8](https://arxiv.org/pdf/2006.12609#page=19) for the Hermitian Witt tower and the formula, and [Ban, Theorem 3.1(3)](https://faculty.siu.edu/_common/documents/faculty/math/personnel-docs/ban/06-aubert.pdf#page=7). The unsigned statement on irreducibles removes the different signed-operator conventions. On the relative apartment $w_0^G$ negates every coordinate. Multiplication by $w_0^{M_1}$ cancels the action on the residual coordinates. A representative swaps the paired isotropic lines individually and fixes the residual space. Thus it negates the word **in its original order**. Supercuspidality fixes $\sigma_\xi$ under the irreducible Aubert dual. Consequently

$$
r_{P_1}(\widehat\delta_\xi)[-W]=\chi_{-W}\boxtimes\sigma_\xi,\qquad
r_{P_1}(\widehat\delta_\xi)[-W^{(j)}]=0.
\tag{A4}
$$

Here semisimplified multiplicity one suffices. In the finite-length Jacquet module the compact units split into isotypes and the commuting uniformizers split into simultaneous generalized eigenspaces. The entire summand for $-W$ has length one. It is a quotient even when values recur in different coordinates. Frobenius reciprocity therefore embeds $\widehat\delta_\xi$ into $i_{P_1}(\chi_{-W}\boxtimes\sigma_\xi)$.

Group adjacent entries of $-W$ in their specified pairs. For a pair $(-a,-a-1)$, the normalized rank-two segment sequence is

$$
0\longrightarrow [2]_{-a-1/2}\longrightarrow
 \rho\nu^{-a}\times\rho\nu^{-a-1}
 \longrightarrow(\rho\nu^{-a-1/2})\circ\det\longrightarrow0 .
$$

The character quotient embeds in the induction in reversed order. This is the elementary length-two case of the segment convention in [Lapid–Mínguez, §§1–2](https://albertominguez.com/papers/lapid_minguez_tadic.pdf#page=3). If projection onto that quotient in any one pair were nonzero on $\widehat\delta_\xi$, exact induction and this reverse embedding would contradict (A4) by Frobenius reciprocity. On the grouped Levi, the intersection of the pair kernels is the tensor product of the indicated Steinberg submodules. This follows by choosing vector-space complements in each factor. Exact induction preserves the intersection, which is the kernel of the map to the direct sum of the quotients. Equivalently one may extract one Steinberg factor at a time and embed all earlier factors back into their original two-character inductions when testing the next reversal. We obtain

$$
\widehat\delta_\xi\hookrightarrow
 [2]_{-s_0}\times\cdots\times[2]_{-s_{r-1}}\rtimes\sigma_\xi .
\tag{A5}
$$

Here is the dualization in detail. Let $P$ be the parabolic with grouped Levi $M=\mathrm{GL}_2(E)^r\times U(4t)^-$ and let $d=([2]_{s_0},\ldots,[2]_{s_{r-1}})$. Normalized induction commutes with smooth contragredience for the same parabolic. Dualizing (A5) gives a quotient of the positive standard module with data $(d,\sigma_\xi^\vee)$, since $\rho^{-1}=\rho$. Hence

$$
 (\widehat{\delta_\xi})^\vee=L(d\,;\sigma_\xi^\vee),
 \qquad L(d\,;\tau)^\vee=L(d^c\,;\tau^\vee)
$$

by [Tadić, §2.6, the rule immediately following (2.15)](https://arxiv.org/pdf/2006.12609#page=18), where $L$ denotes the Langlands quotient. Since $d^c=d$, a second contragredient proves (A1). This requires no self-duality assertion about $\sigma_\xi$ and no reordering of linked segments.

### 2.3. Second proof by exact duality and the opposite parabolic

One can instead extract the characters on the grouped Levi before applying Aubert duality. The multiplicity-one summand of (A3) splits off by the same joint generalized character argument as above. Frobenius reciprocity gives $\delta_\xi\hookrightarrow i_{P_1}(\chi_W\boxtimes\sigma_\xi)$. For an increasing pair $(a,a+1)$ use

$$
 0\longrightarrow (\rho\nu^{a+1/2})\circ\det
 \longrightarrow \rho\nu^a\times\rho\nu^{a+1}
 \longrightarrow [2]_{a+1/2}\longrightarrow0 .
$$

The Steinberg quotient embeds in the reversed induction. By (A3) every map obtained by projecting to one such quotient vanishes on $\delta_\xi$. Intersecting the kernels as in §2.2 gives

$$
 \delta_\xi\hookrightarrow i_P^{G^-}
 \left(\left(\boxtimes_{j=0}^{r-1}
 ((\rho\nu^{s_j})\circ\det)\right)\boxtimes\sigma_\xi\right).
$$

Apply [AGIKMS, Theorem B.2.3(1),(3),(5)](https://arxiv.org/pdf/2410.13504v3#page=158). The irreducible Aubert dual is obtained from an exact covariant functor on finite-length smooth representations, and that functor takes induction from $P$ to induction of the dual data from $\bar P$. On a product Levi it acts factorwise on irreducibles, as is also immediate from the product expansion of the signed operator and removal of the support sign. On $\mathrm{GL}_2$ the dual of $(\rho\nu^s)\circ\det$ is $[2]_s$ by the displayed rank-two sequence and the defining two-term Aubert formula. Thus

$$
 \widehat{\delta_\xi}\hookrightarrow
 i_{\bar P}^{G^-}\left(
 \left(\boxtimes_{j=0}^{r-1}[2]_{s_j}\right)\boxtimes\sigma_\xi\right).
$$

The relative element $w_0^G w_0^M$ exchanges each two-dimensional isotropic block with its paired dual and reverses the two coordinates within each block. A representative may be chosen to fix the residual Hermitian space. It carries $\bar P$ to $P$ and acts on each general-linear representation by conjugate contragredience, keeping the blocks in their original order. This gives (A5) again. Its unique irreducible submodule is the positive standard module's Langlands quotient by the double dualization in §2.2. This proof of (A1) uses only (A3) on the input side.

### 2.4. The ordinary parameter and its enhancement

Use the bounded correspondence of §1 extended by the Langlands quotient construction. See [KMSW, p. 55](https://arxiv.org/pdf/1409.3731#page=55) and [Silberger–Zink, §7, (3)–(5) and Proposition 7.1](https://arxiv.org/pdf/1407.6494#page=31) for the parameter-side identification. Each $[2]_{s_j}$ contributes $\rho\nu^{s_j} S_2^D$ and its conjugate dual. This gives (A2).

For the inner-form enhancement one needs the full component group before taking the quotient by the invariant center. The equality of full centralizers immediately before Silberger–Zink Proposition 7.1 also follows here by inspection. The positive exponents are distinct and nonzero. Each added pair has a connected $\mathrm{GL}_1(\mathbf C)$ factor acting by a scalar on one summand and its inverse on the other. The remaining centralizer is that of $\phi_{\sigma_\xi}$ in the residual dual group. Thus inclusion identifies the two component groups, taking the residual central sign to the ambient central sign because the extra scalar factors are connected. The enhancement is transported by this identification.

Compare [Chen–Zou, Theorem 2.5.1(8) and Remark 2.5.2](https://arxiv.org/pdf/2008.01771#page=6) for the corresponding quotient recipe in their construction. Their [Remark 2.5.4](https://arxiv.org/pdf/2008.01771#page=7) distinguishes the methods. We have used one fixed bounded labeling and its quotient extension throughout, with no comparison theorem for independently constructed enhancements. $\square$

## 3. Parameters, partitions and the first mixed cases

For even $b=2k$ both outputs have positive centers $k-1/2,k-3/2,\ldots,3/2$ and residual parameter $\rho(S_3^D\oplus S_1^D)$. Their enhancements differ. For odd $b=2k+1$ the first has positive centers $k,k-1,\ldots,2$ and residual $\rho(S_4^D\oplus S_2^D)$. The second has centers $k,k-1,\ldots,1$ and residual $\rho S_2^D$, hence is exactly the evaluated parameter. Lists stop if the initial center is below the indicated lower bound. The duals are distinct by involutivity. More explicitly, suppressing the common factor $\rho$ and writing $S_d=S_d^D$,

$$
\begin{aligned}
 b=2k:\quad \phi_{+,-}=\phi_{-,+}
   &= S_3\oplus S_1\oplus
       \bigoplus_{i=1}^{k-1} S_2(\nu^{i+1/2}\oplus\nu^{-i-1/2}),\\
 b=2k+1:\quad\phi_{+,-}
   &= S_4\oplus S_2\oplus
       \bigoplus_{i=2}^{k} S_2(\nu^i\oplus\nu^{-i}),\\
 \phi_{-,+}&=\bigoplus_{i=-k}^{k} S_2\nu^i .
\end{aligned}
$$

A length $d$ contributes $\max(d-j,0)$ to the rank of $N^j$.

| Parameter | Jordan partition | Ranks of $N,N^2,N^3,N^4$ |
|---|---|---|
| Evaluation, every $b$ | $(2^b)$ | $(b,0,0,0)$ |
| Even, both | $(3,2^{b-2},1)$ | $(b,1,0,0)$ |
| Odd, $(+,-)$ | $(4,2^{b-2})$ | $(b+1,2,1,0)$ |
| Odd, $(-,+)$ | $(2^b)$ | $(b,0,0,0)$ |

All have the same semisimple Weil representation for the given $b$. A string $S_d^D\nu^s$ gives exponents $s+(d-1)/2-i$ for $0\le i<d$. At even length the two central evaluation strings at $\pm1/2$ have precisely the exponents of $S_3^D\oplus S_1^D$. At odd length the three at $1,0,-1$ have those of $S_4^D\oplus S_2^D$. The rest agree termwise. This proves the asserted parity dichotomy.

In the following table $[a,c]$ denotes the **positive** Steinberg segment on the $\rho$-line with endpoints $a,c$. The listed order is the inducing order of (A1).

| $b$ | $\xi$ | Selected Jacquet word $W$ | Positive segments | Residual lengths |
|---|---|---|---|---|
| 2 | both | empty | empty | $3,1$ |
| 3 | $(+,-)$ | empty | empty | $4,2$ |
| 3 | $(-,+)$ | $(1/2,3/2)$ | $[1/2,3/2]$ | $2$ |
| 4 | both | $(1,2)$ | $[1,2]$ | $3,1$ |
| 5 | $(+,-)$ | $(3/2,5/2)$ | $[3/2,5/2]$ | $4,2$ |
| 5 | $(-,+)$ | $(3/2,5/2,1/2,3/2)$ | $[3/2,5/2],[1/2,3/2]$ | $2$ |
| 6 | both | $(2,3,1,2)$ | $[2,3],[1,2]$ | $3,1$ |

At $b=5$ the partitions are $(4,2,2,2)$ and $(2^5)$. At $b=6$ both give $(3,2,2,2,2,1)$. The other legal words $(3/2,1/2,5/2,3/2)$ for $b=5,(-,+)$ and $(2,1,3,2)$ for both signs at $b=6$ show why uniqueness of the whole lowering path would be too strong.

At $b=3$ the first member is supercuspidal and the other is non-tempered. At $b=4$ both are non-tempered with common ordinary partition $(3,2,2,1)$ and evaluated partition $(2,2,2,2)$. After the rank-one reducibility identification in §4.1, the non-tempered outputs at $b=3,4$ are the corank-two representations $L([\alpha-1,\alpha]\,;\sigma)$ at $\alpha=3/2,2$ respectively. These cases agree with [Tadić, §3.4.3, Proposition 3.7 and (3.4)](https://arxiv.org/pdf/2006.12609#page=36), which also give their unitarity directly. The calculation here is local and supplies no global multiplicity or nonvanishing assertion.

## 4. A separate unitarity argument

**Theorem B (conditional on Ciubotaru).** Accept the depth-zero assertion of [Ciubotaru, *Transfer of unitarity to Hecke algebras of Bernstein components*, 16 December 2026, v1, Corollaries 7.3 and 8.4](https://arxiv.org/pdf/2612.27516v1#page=26). Then all the quotients (A1) are unitarizable for every odd $p$ in §1. For $b=2$ this already follows from supercuspidality with compact center, and for $b=3,4$ from the preceding direct calculations. We keep the recent preprint as a named input. Its [introduction, p. 1](https://arxiv.org/pdf/2612.27516v1#page=1) explains the gap in the earlier depth-zero argument.

### 4.1. Identifying the residual supercuspidals without assuming depth preservation

Use [Lust–Stevens, §§2–3](https://arxiv.org/pdf/1611.08421#page=7), [§7.7](https://arxiv.org/pdf/1611.08421#page=23), [§5, (5.1)](https://arxiv.org/pdf/1611.08421#page=11) and [§8, p. 25, before the symplectic calculation in §8.1](https://arxiv.org/pdf/1611.08421#page=25). Their extension fields denoted by $F/F_o$ here mean $E/F$. The anisotropic plane has a diagonal model with one unit and one uniformizer coefficient, so the two residue spaces are lines. The standard maximal parahorics have ordered reductive quotients $U_{2N_1+1}\times U_{2N_2+1}$ over the residue field with $N_1+N_2$ equal to the Witt index. The two orders in dimension four give nonconjugate standard parahorics. In the unramified quadratic case the parahoric is its own compact normalizer.

For the polynomial $X-1$, take on each factor of dimension $1$ or $3$ its unique cuspidal unipotent representation. The triangular dimensions $m_i(m_i+1)/2$ correspond to $m_i=1,2$. Inflate the product to the parahoric. The defining point projects to a vertex in the reduced building, the center is compact and the stabilizer is the parahoric itself. Thus compact induction gives an irreducible depth-zero supercuspidal $\tau$ by [Fintzen, Remark 2.3 and the depth-zero case $n=0$](https://arxiv.org/pdf/1908.09819#page=4), [Theorem 3.1](https://arxiv.org/pdf/1908.09819#page=7). These groups split over the unramified extension and $p$ is odd. Uniqueness of the supporting parahoric class in Lust–Stevens §3 gives distinct representations for the two ordered choices in dimension four.

The trivial inertial line of $\mathrm{GL}_1(E)$ contains precisely two conjugate-self-dual representatives, the trivial and unramified quadratic characters. With $q=|k_E|$ and $\nu(\varpi_E)=q^{-1}$, the two Hecke parameters in Lust–Stevens are $q^{f_i}$ with $f_i=(2m_i+1)/2$. Their calculation gives the **unordered** nonnegative reducibility points of $\rho'\nu^x\rtimes\tau$ on these two representatives as

$$
 \left\{\frac{f_1+f_2}{2},\frac{|f_1-f_2|}{2}\right\}
 =\left\{\frac{m_1+m_2+1}{2},\frac{|m_1-m_2|}{2}\right\}.
$$

| Group of $\tau$ | Finite factor dimensions | Points | Larger point $\alpha$ gives length $2\alpha+1$ | Forced lengths for $\tau$ |
|---|---|---|---:|---|
| $U(2)^-$ | $1,1$ | $3/2,0$ | 4 | $2$ |
| $U(4)^-$ | $3,1$ or $1,3$ | $2,1/2$ | 5 | $3,1$ |
| $U(6)^-$ | $3,3$ | $5/2,0$ | 6 | $4,2$ |

Select the character $\rho'$ attaining the larger point $\alpha$, leaving its identity undetermined for now. By [Tadić, §§2.3, 2.9 and (2.18), with $n=0$ in the segment](https://arxiv.org/pdf/2006.12609#page=20), the induction at this positive point has a square-integrable socle $\delta'$. His Hermitian Witt tower allows an anisotropic initial space. By Frobenius reciprocity the normalized Jacquet module of $\delta'$ has a quotient $\rho'\nu^\alpha\boxtimes\tau$. Mœglin–Renard §3.4 therefore forces $\rho'S_{2\alpha+1}^D$ in the discrete parameter of $\delta'$. Its total dimension is $4,6,8$ respectively. After this block there remain $0,1,2$ dimensions, strictly below $2\alpha-1=2,3,4$ respectively. The resulting gap gives an irreducible shortened Jacquet component. Its quotient is already $\tau$ on the residual factor, so the parameter of $\tau$ contains $\rho'S_{2\alpha-1}^D$.

Every irreducible summand in a discrete even-unitary parameter has conjugate-duality sign $-1$ by the parameter convention in [Chen–Zou, §2.2](https://arxiv.org/pdf/2008.01771#page=3). Thus for $a=2\alpha+1$ the sign equation

$$
 \rho'(\varpi_E)(-1)^{a-1}=-1
$$

gives $\rho'(\varpi_E)=+1,-1,+1$ in the three rows. No gaps force the full chains $2$, $3,1$ and $4,2$ on that same Weil line by dimension. The allowed labels on the negative inner form are respectively $(-)$, both opposite pairs, and $(+,-)$. In dimension four the two distinct compact inductions exhaust the two possibilities by injectivity of the bounded enhanced correspondence. This determines their unordered pair, which suffices here. No assignment of the ordered parahorics to individual labels is needed.

This proves depth zero for all the residual supercuspidals of Theorem A. We used the reducibility calculation preceding [Lust–Stevens, §9, Remark 9.1](https://arxiv.org/pdf/1611.08421#page=28) and the bounded classification. Their packet-counting assumption (A) and any general depth-preservation assertion are unnecessary.

### 4.2. The precise depth-zero type

The supercuspidal support exhibited by (A3) is on $M_1$. All general-linear factors are unramified characters. Work over $\mathbf C$ and use [Adler–Fintzen–Mishra–Ohara (AFMO), Definition 5.1.1 and the normalizer condition following (5.1.2)](https://arxiv.org/pdf/2408.07801#page=75).

1. Take the Levi $M=M_1$. Choose $x_0$ above the reduced vertex of the residual maximal parahoric with the torus factors on the general-linear lines. Choose an admissible embedding $\iota$ of buildings which is $0$-generic relative to $x_0$. Concretely, translate in the real apartment of $A_M$ off the locally finite affine root walls for roots outside $M$. These restrict nontrivially to that apartment, and this leaves the residual vertex unchanged. Then the reductive quotients of $M$ at $x_0$ and $G^-$ at $\iota(x_0)$ agree. For $M=G^-$ use the identity.
2. Take $K_M=M(F)_{x_0,0}$. The representation $\rho_M$ is the inflation of the residual finite cuspidal product times trivial characters of the finite tori. It is irreducible and its restriction to the parahoric is precisely the required inflation. The normalizer $N_G(M)(F)_{[x_0]_M}$ normalizes $K_M$ by equivariance of the parahoric filtration. The resulting $K_{x_0}=K_M G^-(F)_{\iota(x_0),0}$ with the transported inflation is a type over $\mathbf C$ by AFMO §5.1 after (5.1.2). Unramified twists do not change the type.

**Detection of the specified component.** Write $K=K_{x_0}$, let $\tau_K$ denote this transported inflation and set $\Sigma=\chi_W\boxtimes\sigma_\xi$. There is a nonzero $K_M$-map $j:\rho_M\to\Sigma$ from the construction in §4.1. For $P_1=MU$, [AFMO, Lemma 5.3.1(1)(b)–(d)](https://arxiv.org/pdf/2408.07801#page=77) gives $K\cap P_1=K_M(K\cap U)$, with $\tau_K$ trivial on $K\cap U$. For $v$ in the space of $\tau_K$, form the function supported on $P_1K$ given by

$$
 f_v(pk)=\delta_{P_1}(p)^{1/2}\Sigma(p)j\big(\tau_K(k)v\big).
$$

Here $\Sigma$ is extended trivially across $U$. The decomposition of $K\cap P_1$, triviality of the modulus on this compact group and equivariance of $j$ make the formula well defined. Evaluation at $1$ shows that $v\mapsto f_v$ is a nonzero $K$-map into $i_{P_1}^{G^-}\Sigma$. Thus a constituent contains the type. Every irreducible constituent of this induction has the same inertial support, so the type summand contains its whole Bernstein block, in particular $\delta_\xi$. A type for a finite union of blocks suffices by [Ciubotaru, §2.1](https://arxiv.org/pdf/2612.27516v1#page=4).

**Hecke algebra hypotheses.** [AFMO, §5.3, Theorem 5.3.6 and Proposition 3.11.7](https://arxiv.org/pdf/2408.07801#page=81) give the affine crossed-product presentation with compatible anti-involution. The parahoric choice of $K_M$ satisfies their normalizer hypothesis by the opening of §5.3. [Ciubotaru, Proposition 7.1, Remark 7.2 and Corollary 7.3](https://arxiv.org/pdf/2612.27516v1#page=22) verify the normalization of the length-zero basis, positivity of the affine Hecke parameters, the unitary scalar cocycle and the finitely generated virtually abelian extension group acting by parameter-preserving diagram automorphisms. They also account for the opposite convolution algebra convention. This supplies the $\ast$-isomorphism of [Theorem 1.1](https://arxiv.org/pdf/2612.27516v1#page=2), with no matrix amplification needed here. The depth-zero assertion of [Corollary 8.4](https://arxiv.org/pdf/2612.27516v1#page=26) applies directly, equivalently by Corollary 1.3 and Theorem 8.3.

Since $\delta_\xi$ is square-integrable and unitary, that corollary gives unitarity of $\widehat\delta_\xi$. The restriction $p\nmid |W_{\rm abs}|$ belongs to the preprint's assertion about **every** Bernstein component of a tame group. The depth-zero clause has no such restriction. Lust–Stevens requires odd residue characteristic here. In particular at $p=3,5$, and more generally at every odd $p\le 2b$, we use only the depth-zero clause, including when $p$ divides $(2b)!$. We make no dyadic or ramified-extension assertion. $\square$

## 5. Conditional identification of the endoscopic multiset

Write $S_\psi$ for the stable quasi-split distribution and $T_xS_\psi(f^-)=S_\psi(f_x^*)$ for evaluation on a matching transfer of the test $f^-$ from $G^-$ for the central datum $x=\pm I$. Let $\kappa^-(-I)=-1$. Here $e(G^-)=-1$ and $s_{\psi_{2,b}}=(-1)^{b-1}I$.

**Inputs for Theorem C.** On $G^*$ assume [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin, Hypothesis 4.4.2 and Remark 4.4.3](https://arxiv.org/pdf/2410.13504v3#page=89). Require ECR1 and ECR2 for $\psi_{b,2}=\rho\boxtimes S_b^D\boxtimes S_2^A$ and $\psi_{2,b}$, and **ECR1 and ECR2 for every Arthur parameter on every proper Levi subgroup**. Use the ordinary and twisted transfer results invoked there, the matching-test lift and the Whittaker-normalized extensions of Mok specified below, the bounded pure-inner identities in the chosen normalization and Hiraga's transfer hypotheses, including the fundamental lemmas for groups and Lie algebras. No unitarity of general mixed packets is assumed.

**Theorem C.** Under these hypotheses, with $\Theta$ denoting the ordinary character,

$$
\boxed{
T_x S_{\psi_{2,b}}
 =(-1)^b\kappa^-(x)
 \bigl(\Theta_{\widehat\delta_{+,-}}+\Theta_{\widehat\delta_{-,+}}\bigr).
}
\tag{A6}
$$

Thus the positive endoscopic multiset normalized by $e(G^-)\kappa^-(x s_{\psi_{2,b}})$ consists of precisely the two distinct quotients (A1), each once. With the additional input of Theorem B both are unitarizable.

**Proof.** First compute the transfer for $\psi_{b,2}$. The block $\rho S_b^D$ is conjugate-orthogonal, so this transposed parameter has the required conjugate-symplectic sign. Fix $x$, a test $f^-$, its transfer $f_x^*$ and a twisted general-linear test lifting the stable orbital-integral class of $f_x^*$ as in [Mok, Proposition 3.1.1(b), Theorem 3.2.1 and Remark 3.2.2](https://arxiv.org/pdf/1206.0882#page=44). Keep these tests fixed throughout.

Write $I(s)=[b]_s\times[b]_{-s}$. At generic imaginary $s$ the two distinct parameters are exchanged by conjugate duality. Their bounded unitary-group parameter has connected centralizer $\mathbf C^\times$ acting as $\operatorname{diag}(zI_b,z^{-1}I_b)$, so the central $-I$ lies in its identity component. The negative pure-inner central restriction is impossible. Equivalently, the Siegel Levi would require Witt index $b$. The bounded identities of [KMSW, Theorem* 1.6.1(1),(4),(5)](https://arxiv.org/pdf/1409.3731#page=80) and Mok therefore give zero for the Whittaker-normalized twisted trace of $I(s)$ on the fixed test.

Use the compact realization of normalized parabolic induction. The pinned involution $\theta(g)=J_{2b}\,{}^c g^{-t}J_{2b}^{-1}$ interchanges the two inducing blocks and negates their twist exponents. The operator on the inducing space can therefore be chosen independently of $s$, normalizing it to preserve the product Whittaker functional. The open-cell calculation below verifies that its induced action has the required Whittaker normalization on the generic unitary axis. Choose a sufficiently small $\theta$-stable compact open subgroup giving bi-invariance of the twisted test. Its fixed space in the compact realization is finite dimensional and independent of $s$. Compact support leaves finitely many integral valuation exponents in each Hecke matrix entry, so the twisted trace is Laurent polynomial in $q_E^s$. Its vanishing for generic imaginary $s$ forces vanishing also at $s=1/2$.

At $s=1/2$ the linked segments give the exact sequence

$$
 0\longrightarrow [b+1]_0\times[b-1]_0
 \longrightarrow I(1/2)
 \longrightarrow\operatorname{Speh}([b]_0,2)\longrightarrow0 .
$$

Here [Chenevier–Renard, Theorem 3.1 and §4](https://perso.pages.math.cnrs.fr/users/david.renard/LC.pdf#page=3), with $(l,n)=(b,1)$, give the two composition factors. The Speh factor is the Langlands quotient and the other is the irreducible generic tempered kernel. Both are preserved by the inducing involution.

**Quotient sign.** The extension on the Speh factor is the extension by descent from this normalized standard module by [Mok, §3.2, pp. 46–47, following (3.2.4)](https://arxiv.org/pdf/1206.0882#page=46). Thus its coefficient is $+1$. This step uses Mok's definition for a nongeneric quotient.

**Kernel sign.** Let $J_b$ be the alternating signed antidiagonal matrix starting with $1$ in the top row and set $J_{2b}=\operatorname{diag}(J_b,J_b)w$ with

$$
w=\begin{pmatrix}0&I_b\\(-1)^bI_b&0\end{pmatrix}
$$

Use a pinned, $\theta$-invariant nondegenerate character $\lambda$ of the maximal upper unipotent subgroup, obtained from a $c$-invariant additive character of $E$. We have $w^{-t}=w$, and $w$ commutes with $J_{2b}$. Hence $\theta(w)=w$. Conjugation by $w$ interchanges the two within-block upper unipotents and preserves their product character.

For the parabolic $Q$ of type $(b,b)$ with radical $U_Q$, write $A_{\rm ind}$ here for the normalized operator on the inducing representation and $\widetilde A f(g)=A_{\rm ind} f(\theta(g))$. On sections compactly supported on the open cell modulo $Q$, the Whittaker map before taking Levi coinvariants is

$$
 \Omega f=\int_{U_Q} f(wu)\lambda(u)^{-1}\,du .
$$

Changing variables by $\theta$ gives $\Omega(\widetilde A f)=A_{\rm ind}\Omega f$. Indeed $\theta$ preserves $U_Q$, $\lambda$ and Haar measure, the last because it is an involution. Applying the product Levi functional now gives eigenvalue $+1$. By [Casselman–Shalika, Proposition 1.2 and Theorems 1.4, 1.6](https://www.numdam.org/article/CM_1980__41_2_207_0.pdf#page=5), the open cell computes the full one-dimensional Whittaker coinvariants of $I(s)$ at every $s$. Exactness at $s=1/2$ identifies this line with the Whittaker coinvariants of the generic kernel. Its extension therefore also has coefficient $+1$. This calculation uses no boundedness at the endpoint.

The bounded kernel transfers with scalar $e(G^-)\kappa^-(x)=-\kappa^-(x)$. Subtracting it from the zero full trace gives

$$
T_x S_{\psi_{b,2}}=\kappa^-(x)
 \bigl(\Theta_{\delta_{+,-}}+\Theta_{\delta_{-,+}}\bigr).
$$

This vanishing of the induced twisted trace concerns lifts of transfers from the specified inner form. It gives no vanishing statement on arbitrary quasi-split tests.

Next apply [AGIKMS, Lemma 4.4.4(1)](https://arxiv.org/pdf/2410.13504v3#page=89) on $G^*$. The quasi-split component group modulo the invariant center is trivial for each irreducible block here. The stable sum therefore transforms by the sign $\beta(\psi_{b,2})$. By [Proposition 4.5.1](https://arxiv.org/pdf/2410.13504v3#page=94) this is $(-1)^{r(\psi_{b,2})}=(-1)^b$ since $r(\psi_{b,2})=\lfloor 2b/2\rfloor$. Thus

$$
D_{G^*}S_{\psi_{b,2}}=(-1)^b S_{\psi_{2,b}} .
$$

For the sign in transfer, let $a(H)$ be the split rank of a group $H$. Hiraga defines $\mathbf D_H$ using the semisimple split rank of each Levi $M$, namely $a(H)-\dim A_M$. Hence $\mathbf D_H=(-1)^{a(H)}D_H$ with the convention of §1. By [Hiraga, opening definition and Theorem 1.5](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/614729EA2490323F70C9080C4E93B96B/S0010437X04000892a.pdf/div-class-title-on-functoriality-of-zelevinski-involutions-div.pdf#page=1), also [Liu–Lo–Shahidi, §5.1 and Theorem 5.5](https://arxiv.org/pdf/2405.17407#page=11),

$$
 \mathbf D_{G^-}T_x
   =(-1)^{(b-1)-b}T_x\mathbf D_{G^*},
 \qquad
 D_{G^-}T_x
   =(-1)^{(b-1)+(b-1)-b+b}T_x D_{G^*}
   = T_x D_{G^*}.
$$

These identities act on stable virtual characters. They are unaffected by the common scalar choice for the fixed central transfer datum. Apply the second identity to $S_{\psi_{b,2}}$, use the just-computed quasi-split sign and insert both positive inner signs from (A1). This proves (A6).

Finally, the full Arthur centralizer is $\mu_2$, so the central data exhaust the strict endoscopic identities by [KMSW, Lemma 1.4.1](https://arxiv.org/pdf/1409.3731#page=75). The only permitted Arthur character is $\kappa^-$. Its prescribed scalar is

$$
e(G^-)\kappa^-(x s_{\psi_{2,b}})=(-1)^b\kappa^-(x).
$$

Character independence and involutivity on the two distinct tempered inputs give the claimed multiplicities. For odd $b$ the raw character sum at $x=+I$ has negative sign. Positivity refers to the multiset after division by the displayed scalar. The result concerns these strict endoscopic identities. A comparison with arbitrary theta packets and a general nongeneric inner classification would require further arguments. $\square$

## 6. Finite replay

Run the accompanying script with Python 3.8 or later, using only the standard library.

```sh
python3 -I -B check_unitary_arbitrary_length_refereed.py
```

For each of the two inputs at every $2\le b\le20$ the program generates all maximal labeled paths by the block-lowering rules, using doubled integral exponents. Independently it enumerates the sets of $r$ upper-move positions among $2r$ slots, rejects those violating the ballot condition, and constructs the corresponding exponent lists from the move numbers. The two word multisets must agree exactly. The program also checks the Catalan count, multiplicity one, all signed endpoints, each forbidden single-pair swap of $W$, positionwise negation and decreasing positive centers.

The replay compares the semisimple Weil multisets of the ordinary, evaluated and diagonal parameters and computes ranks by iterating the Jordan arrows. It checks the central signs for both $x$, the four numerical depth-zero rows and the parity criterion for equal ordinary parameters. At $b=19$ the two path counts are $1430,4862$, and at $b=20$ both are $4862$. The total counts complete paths separately for each labeled input. The final line is

```text
PASS | 38 labelled inputs | 22809 complete words | 4 depth-zero rows
```

The finite computation checks consequences of the Jacquet, duality and reducibility rules. The arguments in §§2–5 supply the representation-theoretic content. Theorem A uses the fixed bounded classification and its quotient extension. Theorem B uses the named depth-zero unitarity preprint. Theorem C uses the extra ECR and transfer assumptions independently of Theorem B.
