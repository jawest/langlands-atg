# Two definite unitary groups of rank four and the ordinary switch at 47

## Spectral cross-check and a finite packet count

This report revisits [Infinite Adjoint §§1, 6–7](https://github.com/jawest/langlands-atg/blob/e76fa69ecbb4f576096a9be08fe158a9d5d4d2a6/research/reductive-reciprocity/FIELD-CUT-INFINITE-ADJOINT.md) and [Double Endoscopy §§1–3](https://github.com/jawest/langlands-atg/blob/e76fa69ecbb4f576096a9be08fe158a9d5d4d2a6/research/reductive-reciprocity/FIELD-CUT-DOUBLE-ENDOSCOPY.md) at the same revision. The latter is a self-review. The scope is automorphic occurrence, multiplicity and the ordinary local standard parameter. No conclusion here depends on Selmer localization, a Galois realization, or a December manuscript.

**Verdict.** On the quasi-split classification and theta inputs specified below, the compact transfer works over both fields. In fact the two basic families admit an exact count by the same argument. Each of the two places above 47 in the second family admits ranks 0 and 1, once each. Holding the other finite factors fixed gives four global tensors of multiplicity one. In the first family the prime 2 contributes a separate binary choice of ranks 0 and 2. Omitting it would undercount that full class.

The point is that at all but at most one finite place the quasi-split lower packet already fills the upper packet by local theta lifting. A single remaining place can be dealt with by one global sign. This avoids a separate nongeneric local theta comparison and avoids a general derivative formula.

## 1. Statement and input boundary

Let $E/F$ be CM, $G_0=U(2,2)$ the globally hyperbolic four-space, $G_1=U(I_4)$ totally definite. They are isometric locally at every finite place by dimension and determinant, including at dyadic places. Fix such isometries. Use the standard stable embedding and compatible Whittaker data. Let $\Pi$ be conjugate-orthogonal unitary cuspidal on $GL_2(\mathbb A_E)$ with bounded finite parameters $D_w$ having zero Deligne operator. At each real place take angular characters $(z/|z|)^{2a},(z/|z|)^{2b}$, $a,b$ integers with $a-b\ge2$, allowed to vary. Put $\psi=\Pi[2]$, with brackets denoting the Arthur factor.

For nonsplit finite $v$ write $A_v$ for the full component group for $\psi_v$ before dividing by the invariant dual center, and $z_v$ for the image of the scalar $-1$. In additive notation there is one basis element per distinct orthogonal multiplicity space, and $z_v$ is the sum weighted by multiplicity modulo two. Use zero groups at split places.

**Theorem relative to the inputs below.** Every restricted product of finite quasi-split Mok members of $\psi_v$, evaluated spherical almost everywhere, occurs on $G_1$ with compact highest weights
$$
                 (a-1,a-1,b+1,b+1).
$$
Each occurs once. If at most one finite $v$ has $z_v\ne0$, these exhaust the near-equivalence class with standard support $\Pi|\cdot|^{1/2}\boxplus\Pi|\cdot|^{-1/2}$. All are cuspidal. For the two examples in §5 the hypothesis for exhaustion holds.

Here and below use the following results as stated, including their endoscopic prerequisites.

* [Mok, Theorems 2.5.2, 3.2.1 and Proposition 8.4.1](https://arxiv.org/pdf/1206.0882) for the quasi-split discrete decomposition, local endoscopic normalization and inclusion of the evaluated packet. See also [Chen–Zou, JEMS 27 (2025), 4769–4843, §§3.4–3.5](https://ems.press/content/serial-article-files/51452?nt=1#page=16), abbreviated CZ. We use CZ §§3–4 and Theorems 6.2–6.3, the latter only for tempered lower data at infinity.
* [Liu–Lo–Shahidi, IMRN, rnag256](https://doi.org/10.1093/imrn/rnag256), [author version, Theorems 5.3, 5.9 and (5.2)](https://arxiv.org/pdf/2405.17407#page=15), abbreviated LLS. At nonsplit finite places with trivial Deligne factor we use the quasi-split anti-tempered packet, multiplicity-free with every character of the reduced group once. Its underlying set consists of irreducible Aubert duals of the tempered swap. This is the Mok packet by the same twisted stable identity, endoscopic identities and finite Fourier inversion, using both ranks 4 and 11. In particular one must use the corrected endoscopic rule. No naive identification of the two individual labellings or use of LLS Working Hypothesis 9.3 is needed. At split places the local GL packet is a singleton.
* The real packet and local induction results cited below, and for §5 quadratic automorphic induction with its local Weil rule.

Thus there is no **additional** need for [Chen–Zou, local comparison, Theorem 2.8](https://arxiv.org/abs/2104.12354), the derivative appendix of [AGIKMS](https://arxiv.org/abs/2410.13504), or a general theorem identifying infinitesimal parameters under parabolic induction. This does not certify a proof from entirely audited published foundations. In particular [CZ pp. 4771–72](https://ems.press/content/serial-article-files/51452?nt=1#page=3) identify the twisted weighted fundamental lemma and local intertwining relation as dependencies absent from the original classification proofs and discuss the latter's subsequent treatment. The theorem here takes the quasi-split formulas as input. A stronger claim of independence from all upstream preprint results would require a further foundational audit.

## 2. A direct test of the repeated line

Write $\nu=|\cdot|_{E_w}$ and call a character good if trivial on $F_v^\times$. Set
$$
 P(\lambda)=\lambda\nu^{1/2}\oplus\lambda\nu^{-1/2},\qquad
 J(\lambda)=\lambda\boxtimes S_{2,D}.
$$
The first has zero monodromy and the second has rank one. For $D_w=\lambda\oplus\lambda$ good, $A_v=\mathbf F_2$ from $O_2$ and $z_v=0$. The two ordinary parameters are precisely
$$
              2P(\lambda),\qquad P(\lambda)\oplus J(\lambda).
$$
The respective Arthur labels are $+,-$. The ordinary rank-one parameter has the sole quasi-split label $+$ on its Deligne block.

Here is a proof that also determines the actual second representation. The tempered swap has two distinct constituents of normalized Siegel induction of $\lambda\mathrm{St}_{GL_2(E_w)}$, by tempered induction for a hyperbolic pair [Chen–Zou, Theorem 2.5.1(7), §2.5.3](https://arxiv.org/pdf/2008.01771#page=6), or Mok's induced tempered identity in §§3.4, 7.6 with trivial endoscopic element and residual group $U(0)$. The Levi packet is a singleton and both labels occur. By [Aubert, Théorème 1.7](https://doi.org/10.1090/S0002-9947-1995-1285969-0) with its [erratum](https://www.ams.org/journals/tran/1996-348-11/), duality commutes up to sign with induction and interchanges Steinberg and the determinant character on $GL_2$. LLS therefore gives exactly the two constituents of
$$
                 I=(\lambda\circ\det_{GL_2})\rtimes 1_{U(0)} .
$$
Indeed the two signed terms are distinct irreducibles, so positivity of $[I]$ forces both coefficients to be one. Unitarity makes this finite-length induction semisimple.

Write $\lambda^\pm=\lambda\nu^{\pm1/2}$. The character embeds in $\lambda^-\times\lambda^+$ by normalized induction. Each constituent thus embeds into
$$
                 \lambda^-\rtimes(\lambda^+\rtimes 1_{U(0)}).
$$
The inner $U(2)$ principal series has just the character and its Steinberg twist as factors. To see this, descend $\lambda$ along $x\mapsto x/\bar x$ and twist by the resulting determinant character. In the untwisted case the negative induction is unnormalized induction of 1 from the Borel since its modulus on the Levi is $\nu$. Constants and the Steinberg quotient give the two factors, and the positive induction is dual. Denote the character and Steinberg twist by $C,S$.

By exactness and simplicity each constituent embeds in $\lambda^-\rtimes C$ or $\lambda^-\rtimes S$. In the former case it embeds further in $\lambda^-\times\lambda^-\rtimes1$, whose unique irreducible submodule is the evaluated representation by opposite Langlands classification (the equal-character $GL_2$ product is irreducible). In the latter case the unique submodule is the opposite-standard realization of the Langlands quotient of $\lambda^+\rtimes S$. The ordinary LLC of $S$ is $J(\lambda)$ by the Steinberg parameter and determinant twisting, so the quotient has the asserted mixed parameter by [Chen–Zou, Theorem 2.5.1(8)](https://arxiv.org/pdf/2008.01771#page=7). The two possible answers are distinct and both are forced. Mok's evaluated inclusion assigns the first the trivial Arthur character, fixing the other by exclusion. This proof also rules out rank two without identifying any Jacquet-module sign.

For two **distinct** good lines the reduced group has order two with signs $++$ and $--$. The evaluated member has label $++$. In the tempered swap the $--$ member is supercuspidal by [Mœglin–Renard §3.5](https://webusers.imj-prg.fr/~colette.moeglin/courtenote.pdf#page=10), also [LLS Theorem 7.2](https://arxiv.org/pdf/2405.17407#page=21). Both Jordan lengths are two on distinct lines and both alternating signs start negative. It is fixed as an irreducible by Aubert duality, hence supplies the other member, with both joins and rank two. A conjugate-dual pair of non-self-dual lines gives connected multiplicity group and just the evaluated member. These arguments require no odd residue characteristic assumption.

## 3. Why the real replacement preserves occurrence

The global lower parameter has one summand, so its reduced global group is trivial. On $G_0$ choose any allowed finite tensor and at every real place take successive signatures $(2,0),(0,2)$ for the descending intervals with centers $a,b$. This occurs discretely by Mok. Write
$$
 H=(a+1/2,a-1/2,b+1/2,b-1/2).
$$
Refining the compact Levi factors to singletons gives an ordinary discrete series with these entries and signature sequence $++--$. On the definite group use $++++$ with the same entries, whose highest weight is $H-\rho_4$ as stated. This refinement uses angular characters at $H$, distinct from evaluating the Arthur factor on norm powers.

Use CZ §3.1 with $r=5$, upper quasi-split skew-Hermitian dimension 11 and splitting characters $1,\mu$ restricting to $1,\omega_{E/F}$. A unitary extension $\mu$ exists by continuous character extension from the closed subgroup of base idèle classes (the norm-one class group is compact and the modulus map on the positive real factor is squaring). At real places its angular exponents $2u$ are odd, hence nonzero. Raising to a sufficiently high odd power makes all shifted entries $H_i-u$ lie strictly on one side of $[-3,3]$ at each place. Either side works. This also avoids any conductor choice at 2.

By [CZ Theorem 3.1 and the proof of Proposition 4.1](https://ems.press/content/serial-article-files/51452?nt=1#page=15) the abstract lift occurs discretely, with upper parameter
$$
                   \Psi=(\Pi\mu^{-1})[2]\boxplus 1[7].
$$
The good-place computation determines this class by uniqueness of GL cuspidal support [Jacquet–Shalika §4.2](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31). The same assertion applies to any discrete definite tensor in the lower near-equivalence class. The upper reduced global group has one generator, the old summand flip.

Here are details checking the labels of the two real lifts. Use [CZ Theorems 6.2–6.3, diagram (6.2)](https://ems.press/content/serial-article-files/51452?nt=1#page=28) on the **refined tempered** lower parameters. In the upper packet with long block and shifted singletons, the four old labels pull back to the lower ordinary labels. Within either pair the latter alternate since the signatures coincide and positions are consecutive [Ichino §§5.3.1–5.3.2](https://arxiv.org/pdf/2002.09148#page=13). A simultaneous reversal of lower labels preserves alternation.

For a real block of size $d$, center $h$, negative index $q$ and preceding size $j$ in dimension $m$, the label and inducing determinant exponent are
$$
          (-1)^{dj+q+\binom d2},\qquad h+(d-m)/2+j.
$$
See [Mœglin–Renard (1.3)–(1.4), §4 and Theorem 1.3](https://arxiv.org/pdf/1804.06121#page=4) with Ichino's correction on p. 14. Thus alternation upstairs forces equal signatures within each pair. The two inducing exponents agree since the entry drops by one as $j$ increases by one. Refining a compact two-block therefore just induces the common determinant weight on its compact flag, giving that determinant by Borel–Weil in the required degree. Induction in stages recovers the merged module. This also verifies the lower refinement. All the intervals are strictly disjoint on the correct lattice, so these are good-range calculations.

Each merged old label is minus since $q=0$ or 2. The old flip evaluates to plus in both real lifts. Consequently replacement at all real places leaves the upper global condition unchanged, whatever its epsilon value. The new tensor is the abstract lift from $G_1$ by the chosen finite isometries. For that lower tensor $\pi$, Li's inequalities as stated in CZ Theorem 3.1 give
$$
 m_{\rm disc}(\pi)\le m_{\rm disc}(\theta^{\rm abs}\pi)
 \le m(\theta^{\rm abs}\pi)\le m(\pi).
$$
The outer terms agree by anisotropy and the second is positive by the upper formula. Hence $\pi$ occurs. Moreover the upper local packets are multiplicity-free by LLS at nonsplit finite places, GL at split places and the real formula at infinity. CZ Theorems 3.3–3.4 give upper discrete multiplicity one and thus exactly one downstairs. No converse discrete descent theorem for the isotropic lower group has been used.

## 4. Exhaustion with a single exceptional finite place

Any competing definite tensor has the same real type. Indeed its compact factors are tempered, so CZ Theorem 6.3 computes their lifts using their ordinary parameters. Their infinitesimal multisets upstairs must equal those of $\Psi$ by the upper classification. Subtract the common seven entries with multiplicity and undo the shift. The remaining $H$ determines the compact representation uniquely.

At a nonsplit finite place twisting by $\mu^{-1}$ switches parity as required in the odd upper rank, preserving the old multiplicity groups. The new length seven is distinct from every length two. Thus the upper reduced component group is
$$
       (A_v\oplus\mathbf F_2 e_7)/\langle z_v+e_7\rangle
          \simeq A_v .
$$
Under this identification the global old flip maps to $z_v$. There are $|A_v|$ distinct upper members. The lower quasi-split packet has $|A_v|/|\langle z_v\rangle|$ distinct members. Both counts use the full anti-tempered theorem, not merely inclusion of the evaluated packet.

Vary one finite place at a time in §3. Every such lower member lifts into this upper packet and distinct ones have distinct lifts by local Howe duality. For $z_v=0$ this fills the packet. Split places are immediate by the singleton count. If exactly one finite $v_*$ has $z_{v_*}\ne0$, all other finite places contribute trivially to the global old flip. At infinity the definite lifts are fixed. Thus only one specified value on $z_{v_*}$ is admissible, cutting the upper count exactly in half. The lower lifts already fill this half by the same variation. Any competitor's finite lifts are therefore among the listed lifts at every place. Local injectivity proves exhaustion.

With two or more exceptional places this last argument controls a product only. Two simultaneous changes of value survive that test. No claim about their local theta relevance follows from this proof. In particular the argument does not certify unrestricted ramified variants of Double Endoscopy.

## 5. Arithmetic controls

Use the following two rows with $E=F(i)$, $L=F(\sqrt m)$, $K=\mathbf Q(\sqrt{-m})$, $M=EL$.

| Base $F$ | $m$ | integer $d$ | exceptional finite $z_v\ne0$ |
|---|---:|---:|---|
| $\mathbf Q$ | 5 | any $d\ge1$ | 2 only |
| $\mathbf Q(\sqrt3)$ | 17 | any $d\ge1$ | none |

On $K$ prescribe $(x)\mapsto(x/\bar x)^{-d}$ on principal fractional ideals and extend to the ideal group using roots on cyclic class group generators. Units are $\pm1$. This gives a finite-unramified unitary character $\alpha$ with infinite part $(z/\bar z)^d$, trivial on rational idèles. The construction permits odd $d$ also in the first row. Put $\theta=\alpha\circ N_{M/K}$ and $\Pi=\mathrm{AI}_{M/E}\theta$. Use [Arthur–Clozel, Chapter 3, Theorem 6.2](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=231) for cyclic induction with local compatibility stipulated as in §1. Here one can also recover the local rule from degree-two monomial Euler factors and the quadratic self-twist. At unramified extension places full degree two forces unramified WD with $N=0$. At ramification over $m$ the degree-one factor gives the unramified line and the ramified quadratic self-twist forces its companion. The two infinity centers are $d,-d$, proving noninvariance and cuspidality. In particular $d=1$ gives trivial compact weight in either row.

For the sign, let $U$ be the Weil induction to $F$ from $FK$ of $\alpha\circ N_{FK/K}$. Its inducing character kills base idèles, is inverted by conjugation and has infinite order. The restriction of $U$ to $E$ models $\Pi$ at good places. Tensor interchange gives
$$
 \mathrm{As}^+(U|_E)=\mathrm{Sym}^2 U\oplus(\det U)\omega_{E/F}
 =1\oplus\mathrm{Ind}_{FK}^F((\alpha\circ N_{FK/K})^2)\oplus\omega_{L/F}.
$$
Indeed conjugation interchanges the two basis lines and fixes their symmetric product. The simple pole follows from the zeta factor and nonvanishing of the two nontrivial Hecke factors at one. This checks conjugate-orthogonality without using a compact packet to infer it.

At an unramified inert place of $E/F$, $L/F$ is unramified since the primes over $m$ split in $E$. When $L$ splits we get two trivial lines because $\theta$ kills $L$-idèles and a base uniformizer suffices. These places have rank choices 0 and 1. When $L$ is inert the two quadratic completions coincide. The odd rational prime below has residue degree one in $F$ (otherwise $-1$ is a square), including the ramified prime 3 in the second row. Both $-1,m$ are nonsquares, hence the prime splits in $K$. Each inducing value on a uniformizer has infinite order by principalizing a power of one prime of $K$ and comparing valuations at its conjugate. The two lines are therefore a non-self-dual pair, with only rank zero. The dyadic case of this inert-in-both alternative never occurs.

In the second row $|d_E|=12^2$ by the biquadratic discriminant formula, so $E/F$ is unramified at finite places. At 2 its completion is unramified quadratic over $F_v$ since $E$ contains $\zeta_3$ and $F_v$ has residue field of size two. Also $17\equiv1\bmod8$ is a dyadic square. This is a repeated good line even at 2. In the first row $E_2/\mathbf Q_2$ is ramified and $L_2/\mathbf Q_2$ unramified quadratic. The extension of $K_2$ to $M$ locally is unramified quadratic, so the inducing value is $\alpha(\mathfrak p)^2=1$ since $\mathfrak p^2=(2)$. Thus $D_2=1\oplus\eta_{\rm unr}$ with $\eta_{\rm unr}$ unramified quadratic on $E_2^\times$. Both are good since base valuations double. This gives $z_2=(1,1)$ and the additional supercuspidal member of §2.

**Reproducible tests.** At 47, $12^2\equiv3$ and $8^2\equiv17$ modulo 47, while $47\equiv3\bmod4$. At the two primes $(47,\sqrt3\mp12)$ the ordered rank pairs are exactly $(0,0),(1,0),(0,1),(1,1)$. Repeating with $83,13,10$ in place of $47,12,8$ gives another independent pair. In the first row $59\equiv3\bmod4$ and $8^2\equiv5\bmod59$, giving a rank-one option even outside the progression $11\bmod20$. With other factors evaluated, the ranks at $(2,59)$ are exactly $(0,0),(2,0),(0,1),(2,1)$. In contrast 13 splits in $\mathbf Q(i)$, so neither line there can be joined in this automorphic class.

In either row the unramified switchable primes have density $1/4$ over $F$ by biquadratic Chebotarev. At any $k$ marked such places and with every other factor fixed there are $2^k$ tensors, with an extra factor of two if the first row's dyadic component is also left free. These count full irreducible tensors, without level-vector dimensions. The information distinguishing a switch is ordinary Deligne monodromy. Evaluating the common Arthur parameter alone gives rank zero throughout.
