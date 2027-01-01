# Principal congruence dimensions for definite unitary line packets

## A referee report on level 26 and a finite flag calculation

**Result.** The visibility, cuspidality, restricted minimality and counts in [Level 26](https://github.com/jawest/langlands-atg/blob/ba1475b941abce90d8a9963b5a20adc514826017/research/reductive-reciprocity/FIELD-CUT-LEVEL-26.md) survive under the stated generic packet inputs. At the dyadic place in odd rank with two colors, the generic and other members get respectively **two thirds and one third** of the full finite flag degree, independently of the color sizes. With one color the member gets the entire degree. These are dimensions of actual fixed spaces.

We prove a product formula including more colors and even rank. The even-rank seed has the *opposite* generic fraction for the datum attached to the specified hyperspecial. We also remove squarefreeness and the numerical color cap from the lower bound within the family admitting the indicated pairing into principal series. We make no claim of optimality among arbitrary packets. No arithmetic reciprocity conjecture or December input is used.

## 1. Precise local theorem

Let $L/k$ be an unramified quadratic extension of nonarchimedean local fields of characteristic zero, $q$ the residue size of $k$. Use the standard self-dual hyperbolic lattice, plus a unit line in odd rank, with hyperspecial $K$ in $U(n)$ and reduction kernel $K_1$. Fix the unramified Whittaker datum for this hyperspecial. Take a tempered parameter consisting of characters of $L^\times$ trivial on principal units, each restricting on $k^\times$ to $1$ in odd rank or the unramified quadratic in even rank. Thus each is its own conjugate inverse and has the required conjugate sign. Call distinct characters colors. They are distinguished on residue units because the uniformizer value is fixed.

Write $n=2m+b$, $b\in\{0,1\}$. Require **exactly $b$ colors of odd multiplicity**. Call the unique such color when present the singleton color, even if its multiplicity exceeds one. Let $r$ be the number of remaining colors, all of positive even multiplicity. On the quasi-split form the label of the singleton color must be zero. The $r$ other bits are free. For a label with $s$ ones put
$$
 F_n(q)=\prod_{j=n,n-2,\ldots,\ j\ge2}
 \frac{(q^j-(-1)^j)(q^{j-1}-(-1)^{j-1})}{q^2-1}.
$$
Here and below an empty product is one.

**Theorem 1.** Every member is visible and its dimension is
$$
 \boxed{\dim\pi_\eta^{K_1}=\frac{F_n(q)}{(q+1)^r}
 \begin{cases}
 q^{r-s}&n\text{ odd},\\
 q^s&n\text{ even}.
 \end{cases}}
 \tag{1}
$$
Bit zero denotes positive sign. All bits zero denotes the Whittaker member. The sum over the packet is $F_n(q)$. The formula requires the pairing hypothesis. In particular it says nothing about three distinct lines in rank three.

### Sources and normalization

* We use [Chen–Zou, local paper, §2.1 and Thm. 2.5.1(5)–(7),(9), pp. 3–7](https://arxiv.org/pdf/2008.01771#page=5), including their [quasi-split statement and Remark 2.5.4](https://arxiv.org/pdf/2008.01771#page=7). These references use manuscript numbering. The relevant part of (7) is the direct-sum formula with **restriction of characters**. The intertwiner scalar is unnecessary. Compare [Mok, Thm. 2.5.1](https://arxiv.org/pdf/1206.0882#page=32), [§7.6](https://arxiv.org/pdf/1206.0882#page=212) and [Cor. 9.2.4](https://arxiv.org/pdf/1206.0882#page=263). The fields may be dyadic.
* For the unramified convention see [KMSW, Prop. 1.5.2(4)–(5), pp. 78–79](https://arxiv.org/pdf/1409.3731#page=78), a manuscript formulation of the quasi-split result. We also check the rank-two normalization directly below. Changing the even-rank datum twists by $(-1)^{\dim\phi^a}$ on a component $a$ by [Chen–Zou, Prop. 7.3.1](https://arxiv.org/pdf/2008.01771#page=30).
* Global occurrence uses [Chen–Zou, JEMS 27, §§2.1–2.3, Thms. 2.1 and 2.6, pp. 4775–80](https://ems.press/content/serial-article-files/51452?nt=1#page=7) and [Remark 5.5](https://ems.press/content/serial-article-files/51452?nt=1#page=25). These are deductions with the upstream classification dependencies of those results. We do not independently establish stabilization.

For each color the multiplicity group is orthogonal. Its determinant gives a component bit. Scalar $-1$ has coordinates the multiplicities modulo two. This gives exactly the stated quasi-split restriction. A line flip maps to the determinant generator for its color. In adding two copies of a color by normalized induction from $\mathrm{GL}_1(L)\times U(n-2)$, the embedding on old component groups preserves each determinant generator. The inducing character is unitary and discrete on $\mathrm{GL}_1$. Thus (7) gives **one** constituent for each extension of the old label, with multiplicity one. In particular adding a pair of an existing color gives an irreducible induction. The rank-zero starting group is trivial.

## 2. Finite induction and visibility

For any standard parabolic $P=MN$ in this lattice and smooth $\sigma$ of $M$,
$$
 (i_P^G\sigma)^{K_1}\simeq
 \mathrm{Ind}_{\overline P}^{\overline G}
 \left(\sigma^{M\cap K_1}\right),
 \tag{2}
$$
with inflation across the finite radical. Restrict to $K$ by Iwasawa decomposition. The modulus is trivial on $P\cap K$ and normality of $K_1$ forces values in the indicated fixed space. Reduction of the integral flag stabilizer is onto by smoothness, giving the inverse by inflation. This proves (2), finite Harish-Chandra induction, with no assertion that it preserves irreducibility.

For an isotropic line the index is the factor displayed in $F_n$. Indeed in the diagonal finite model the number $Z_j$ of vectors of norm zero including zero satisfies $Z_1=1$ and $Z_j=Z_{j-1}+(q+1)(q^{2j-2}-Z_{j-1})$ by solving for the last norm. Divide $Z_j-1$ by $q^2-1$ and iterate in the nondegenerate quotient of the line's orthogonal space by the line. This gives $F_n$ for the full flag degree. The split analogue at residue size $Q$ is
$$
 S_n(Q)=\prod_{j=1}^n \frac{Q^j-1}{Q-1},
$$
where each denominator is inside the product.

Consequently existing-color pairs only multiply the dimension by $F_j/F_{j-2}$. Remove them first, leaving one pair of each even color and possibly one singleton. This already reduces the entire odd two-color problem to $U(3)$ and the scalar problem to $U(1)$.

**Check on [Level 26 §2](https://github.com/jawest/langlands-atg/blob/ba1475b941abce90d8a9963b5a20adc514826017/research/reductive-reciprocity/FIELD-CUT-LEVEL-26.md#L31-L38).** The cyclic-vector argument works. On the opposite cell the section supported on the integral radical and constant one there is $K_1$-fixed. For $x$ integral and $u\in K_1$, the Borel factor of $xu$ reduces to one by uniqueness in the open cell, and membership in the integral cell is preserved. An integral strictly contracting cocharacter direction gives a nested basis of contracted subgroups. Translation spans their coset indicators, and compact open subdivision of translates of the chart spans all sections. Every nonzero quotient sees this vector. The direct-sum statement above ensures that each constituent is a quotient. Equation (2) alone, without this argument or the calculations below, would only count the sum.

## 3. The two seed calculations

### Odd seed

We give the details of the rank-three input, checking [U3 Level Audit §§2–3](https://github.com/jawest/langlands-atg/blob/ba1475b941abce90d8a9963b5a20adc514826017/research/reductive-reciprocity/FIELD-CUT-U3-LEVEL-AUDIT.md). Twist off the singleton by a tame determinant character. The remaining outer character has nontrivial inverse $\chi$ on $l^\times=\mathbf F_{q^2}^\times$, trivial on $\mathbf F_q^\times$. The finite induction is functions $f(av)=\chi(a)f(v)$ on nonzero isotropic vectors for
$$
 h(v,w)=v_1\bar w_3+v_2\bar w_2+v_3\bar w_1 .
$$
Use representatives $e_1$ and $(x,y,1)$ with $\mathrm{Tr}x=-y\bar y$. Extend $\chi$ by zero. For nonzero trace-zero $\delta$ put $\epsilon=\chi(\delta)=\pm1$ and
$$
 Tf(v)=\epsilon\sum_{[w]}\chi(h(v,w))f(w).
$$
This is independent of representatives. There are two orbits on ordered pairs of lines, so the commutant has dimension at most two, attained by $I,T$. On the diagonal $T^2$ has entry $q^3$. At $(e_1,e_3)$ sum $\chi(x)$ over the chart. For each nonzero $x$ there are one or $q+1$ choices of $y$ according as the trace is zero or not. Thus the entry is $-q(q-1)\epsilon$. Consequently
$$
 T^2=q^3 I-q(q-1)T .
$$
The trace is zero. The eigenvalues $q,-q^2$ have degrees $q(q^2-q+1),q^2-q+1$. The finite commutant dimension and visibility put one irreducible on each side.

For a nontrivial additive character $\psi_0$ of $l$, set $f(x,y,1)=\psi_0(y)$ and $f(e_1)=0$. Its unipotent character space is one-dimensional by simple transitivity on the chart. At $e_3$ the sum over $x$ of $\chi(\bar x)$ is $(q-1)\epsilon$ for $y=0$ and $-\epsilon$ otherwise by scaling nonzero trace fibers. Hence $Tf=qf$. Extend $\psi_0$ from the integral coordinate by inflation and additive extension to $L$. On the open unipotent orbit the inverse-character integral on this inflated vector equals the positive volume of the integral radical. It gives a Whittaker functional on the entire induction since the quotient by compactly supported chart sections is a trivial unipotent line and twisted coinvariants are exact by exhaustion by compact open subgroups and averaging. Thus the **generic** degree is $qF_3/(q+1)$. The finite eigenvector alone would not have established the label.

### Even seed

In $U(2)$ divide by a tame determinant twist to leave the unramified inducing character taking $-1$ on a uniformizer. This uses the surjection $a\mapsto a/\bar a$ on residue units and leaves the component character unchanged. The finite flag module on $q+1$ lines is the constants plus the irreducible augmentation space by double transitivity. The spherical line lies on the generic side for the unramified datum. Thus the generic degree is **one**, the other degree **$q$**.

For a direct check use the split derived group $\mathrm{SL}_2$ in the hyperbolic plane. In a trace-zero unit coordinate the upper radical is $k$, and the coroot character is the unramified quadratic. In the open chart the normalized spherical section equals one on $\mathcal O_k$ and $(-1)^a q^{-a}$ for $|x|=q^a>1$ by triangular factorization. For a character of conductor $\mathcal O_k$ the integral against its inverse on balls stabilizes at $1+q^{-1}$ with integral volume one. Only the first outer shell contributes, with character integral $-1$. This stable integral defines the Whittaker functional since the tail of any section is a constant multiple of the spherical tail by smoothness at the omitted point. In contrast, a nontrivial **residue** additive character is trivial only on the maximal ideal in the integral coordinate. That changes the even Whittaker orbit by a nonnorm. Using finite genericity here would interchange the answer.

## 4. A trace identity for adjoining a new color

Work in the reduced case of $r$ distinct pairs, and a different residual line if $b=1$. For $r=0,1$ the result is proved. For $r\ge2$ put the new pair outermost. On the finite principal series $V$ fix all old bits by the projection $P$ induced from the old member. By (2) its kernel on full flags is supported on pairs having the same **first line**. Its rank is the old dimension times $F_n/F_{n-2}$.

Now move the new pair to the innermost position by interchanging adjacent outer coordinates. Each interchange is an isomorphism of the local principal series, induced in stages from the two orders of the same irreducible $\mathrm{GL}_2(L)$ induction. Here and at split places use [Zelevinsky II, Thm. 4.2, p. 185](https://www.numdam.org/item/ASENS_1980_4_13_2_165_0.pdf#page=21) on unlinked unitary singleton segments. On reduction the map changes only the intermediate subspace at that step, by (2) with the corresponding $\mathrm{GL}_2$ Levi. Moreover its diagonal vanishes since the two characters of the finite diagonal torus in that fiber are different in the two orders. The same holds for its inverse. This support statement needs no normalization of intertwining integrals.

In the reordered module impose just the new bit by the projection induced from the rank-two or rank-three seed. In each fiber over the truncated flag the diagonal is constant by transitivity, hence equals the degree fraction $a$ from §3. Subtract $aI$. The remaining kernel changes precisely the last subspace. Transport this projection back, obtaining $Q$. By the label restriction formula and multiplicity freeness, $P,Q$ commute and $PQ$ selects the desired member. Indeed at the local level these are sums of projections onto inequivalent irreducibles, and any reordering isomorphism respects their isomorphism classes. These identities persist on $K_1$-fixed vectors.

**Separation lemma.** The kernel of $Q-aI$ is supported on pairs with *different* first lines. A nonzero summand requires a walk changing the subspaces of dimensions
$$
 1,2,\ldots,r-1,r,r-1,\ldots,2,1
$$
one at a time, each change strict. After the first change the original line is absent from the new line. Inductively, when dimension $j$ changes, the old and new $j$-spaces meet in the current $(j-1)$-space since both contain it and are distinct. The old $j$-space still contained the original line, the intersection does not. Thus the new $j$-space loses that line. After dimension $r$ changes no later line can recover it. This proves the lemma also for a terminal Hermitian quotient of dimension three.

Consequently
$$
 \mathrm{tr}(P(Q-aI))=0,\qquad
 \dim\pi_\eta^{K_1}=\mathrm{tr}(PQ)=a\mathrm{rank}P.
 \tag{3}
$$
This proves (1) by induction. It is a trace identity for the actual local projectors. No assertion that the higher finite fixed modules are irreducible, or that label choices are probabilistically independent in an unspecified basis, is needed.

For instance, two pairs of distinct colors in $U(4,2)$ give degrees $15,30,30,60$ in bit order $00,01,10,11$. For $U(5,2)$ two pairs and a third singleton give $660,330,330,165$. In contrast, two colors of sizes $4,1$ or $2,3$ in $U(5,2)$ give $990,495$. The size of the component group alone does not determine which degree is generic.

## 5. Global audit

Take $F=\mathbf Q(\sqrt3)$, $E=F(i)$, $G=U(I_n)$, $v\mid2$ and a fixed $w\mid13$ of $F$. Write $K(vw)$ for principal reduction level at the two indicated places and the standard hyperspecial elsewhere. The relative discriminant is trivial since $144=12^2$. The prime $v$ is inert by adjoining $\zeta_3$ over residue field $\mathbf F_2$, and $w$ splits. At a finite inert place the integral plane of $I_n$ is hyperbolic. Take $(1,u)$ with norm of $u$ equal to $-1$, find a partner pairing to one and subtract a multiple of the first vector from the partner to make it isotropic, using integral trace surjectivity. Both norm on units and integral trace are onto in the unramified extension, including at two.

Orient the two embeddings by $\zeta_{12}\mapsto\zeta_{12},\zeta_{12}^5$. Add $\rho_n=((n+1)/2-j)_{j=1}^n$ to the two dominant integral weights, obtaining strictly decreasing $A,B$. For a matching $p$ define
$$
 r_j=-A_j-5B_{p(j)}\pmod {12},\qquad
 d_j=j+p(j)\pmod2,\qquad t_j=d_j+1-b\pmod2 .
$$
The following checks justify these assignments.

**Characters.** Minkowski bounds $\sqrt{12}/2$ and $18/\pi^2$ imply class numbers one. For $D=U(1)$ each norm-one fractional ideal is $J/J^c$ by split prime valuations. Taking a generator of $J$ kills that ideal by a rational point of $D$. The remaining rational integral points are precisely $\mu_{12}$ by Kronecker. Hence infinity and finite compact characters agreeing on these units in the sense of trivial total product extend uniquely. Pull back by $x/x^c$, surjective by Hilbert 90, also on local units at inert places by division by a base uniformizer power.

In even degree first remove the finite-unramified Hecke character $\mu$ with angular integers $23,5$, then restore it on every line. Indeed $1+\zeta_{12}$ has norm $2+\sqrt3$, generating the totally positive base units by the Pell equation. Together with $\zeta_{12}$ it generates the units of $E$. The weighted phase on these generators respectively has numerator $23+5\cdot5=48$ in units of $\pi/12$ and $\pi/6$. Hence inverse evaluation on ideal generators works. The restriction to the base equals $\omega_{E/F}$ by the real signs and class number one. Subtracting $23/2,5/2$ from the two lists changes $r_j$ by 24. Thus the residual torus exponents are integral and the required finite total on $\mu_{12}$ is $r_j$ in either parity. This also checks the sign of every line by restriction to the base, giving a generic elliptic parameter with trivial Arthur strings.

A residual torus character at $v$ is one of three choices. At $w$ reduction identifies $\mu_{12}$ with $\mathbf F_{13}^\times$ on the torus, so **exactly one** split residual character supplies the remainder for each line. One must impose this on the torus before pulling back. Using a square map on the roots of unity instead would lose odd exponents. At all other places take trivial torus compact restrictions.

**Labels and occurrence.** At real places [Atobe Thm. A.4, pp. 45–46](https://arxiv.org/pdf/1610.07794#page=45) gives alternating compact signs in decreasing order, with reversal of all signs for the other even datum. For the even convention use [Chen–Zou §3.5, Case U0, p. 4787](https://ems.press/content/serial-article-files/51452?nt=1#page=19) with $\delta=i$ and the trace additive character scaled by $(2\sqrt3)^{-1}$, inverse different generator. On the last coordinate $ix$ the half-trace of $i\cdot ix$ is $-x$, primitive even at two. Earlier coordinates can be rescaled by successive diagonal ratios fixing the last. The real scalings have opposite signs while $i$ keeps the same orientation, so the two real choices are opposite in even rank. Equivalently with the unscaled character the different has even valuation two at $v$ and odd valuation one above 3, giving the extra all-ones bit by the change-of-datum formula. Compare [23 Referee §3.1](https://github.com/jawest/langlands-atg/blob/ba1475b941abce90d8a9963b5a20adc514826017/research/reductive-reciprocity/FIELD-CUT-23-REFEREE.md). In odd rank there is a unique orbit. This gives exactly $t$, of even weight.

At inert places off $v$ all lines coincide and the chosen spherical member has trivial label. In even rank the other scalar member is excluded by the fixed hyperspecial. At split places the unitary GL principal series is irreducible even for repetitions and (2) gives degree $S_n(13)$ at $w$. At $v$ the line flips pull back the local bits to vectors constant on colors with even total sum. Thus for the paired profiles of Theorem 1 the specified tensor exists exactly when equal colors imply equal $t_j$. Its label is then unique, and
$$
 \dim \pi_f^{K(vw)}=S_n(13)\dim\pi_v^{K_1}.
$$
The generic global character is trivial by Chen–Zou Remark 5.5. Theorem 2.6 gives multiplicity one. Although the local members here are parabolically induced or constituents thereof, **global cuspidality** follows from definiteness excluding any nontrivial rational isotropic flag, hence all proper rational parabolics. The center is anisotropic. Distinct first weights distinguish the lines, so the global unordered support recovers the matching and coloring. Distinct supports cannot duplicate tensors by Theorem 2.1 and uniqueness of isobaric support, here already independence of distinct Hecke characters. This counts multiplicity spaces at the given infinity type, without multiplying by its dimension.

## 6. Closed totals

Put $F_*=F_n(2)$, $S=S_n(13)$. For $2k$ parity changes there are
$$
 C_k=\lceil n/2\rceil!\lfloor n/2\rfloor!
 \binom{\lceil n/2\rceil}{k}\binom{\lfloor n/2\rfloor}{k}
$$
such matchings in total, by choosing the positions sent to opposite parities and then the two bijections. Write $C=C_0$, $T$ for tensor count and $D$ for the sum of dyadic dimensions. The answer at level is $SD$.

**Odd ranks, at most two colors.** For $d=0$ every coloring works. Three are scalar, and $3(2^n-2)$ have two colors and generic label. Otherwise the two nonempty bit classes must get distinct colors in six ways and the even class of ones gives the nongeneric label. Hence
$$
 T=3(2^n-1)C+6(n!-C),\quad
 D=F_*\left[C\{3+2(2^n-2)\}+2(n!-C)\right].
$$
In particular at $n=3$ the two matching types contribute dyadic sums 135 and 18 per matching. There are respectively two and four matchings.

**Even ranks with even sizes and at most two colors.** There are $C$ matchings for each constant value of $t$. For each such matching three scalar assignments work and $3(2^{n-1}-2)$ two-color assignments work. Sum the scalar fractions $1/3+2/3$ over the two constant values, and the two-color fractions $1/9+4/9$. For nonconstant $t$ use six times $2/9$. Thus
$$
 T=6(2^{n-1}-1)C+6(n!-2C),\quad
 D=F_*\left[C\{3+3(2^{n-1}-2)5/9\}+6(n!-2C)2/9\right].
$$
The main terms in this even total would not detect interchanging both generic conventions. The rank-two per-matching calculation does.

| $n$ | $F_*$ | $T$ | $D$ | $SD$ |
|---:|---:|---:|---:|---:|
| 2 | 3 | 6 | 9 | 126 |
| 3 | 9 | 66 | 342 | 876204 |
| 4 | 135 | 264 | 9900 | 60365844000 |
| 5 | 1485 | 1764 | 1443420 | 272322262647943200 |
| 6 | 93555 | 10584 | 259334460 | 19680196714576590391214400 |

**Allow all paired colors.** Here is a finite coefficient formula extending both counts. For each $k$ set $h=2k$ in odd rank and $h=n-2k$ otherwise. For $0\le r\le3-b$, $0\le s\le r$ use the number
$$
 M_{krs}= C_k\,3^b\binom{3-b}{r}\binom rs
 h!(n-h)!\,[x^h y^{n-h}]
 (\cosh x-1)^s(\cosh y-1)^{r-s}(\sinh y)^b .
$$
Choose the possible singleton color, the even colors and the negative ones. The exponential series place the labelled positions in nonempty boxes of required parity, with the singleton color necessarily positive. Sum $M_{krs}$ for the count, or weight by (1) and $S$ for the dimension. Restricting $r+b\le2$ recovers the displayed formulas. At rank five the paired three-color extension gives $T=4788$, $D=2690820$ including the original family.

## 7. Minimality with arbitrary powers of primes

**Theorem 2.** Fix *any* $n\ge2$. In the global line construction above, require at every inert prime that the local lines can be paired within equal colors except for one leftover in odd rank. Allow any number of colors and arbitrary conductors on the supporting ideal, and impose the standard hyperspecial off it. Then a level serving every weight and matching has ideal norm at least 26. The bound is attained. In particular this proves [Level 26 §4](https://github.com/jawest/langlands-atg/blob/ba1475b941abce90d8a9963b5a20adc514826017/research/reductive-reciprocity/FIELD-CUT-LEVEL-26.md#L54-L63) in its stated rank-three setting.

**Proof.** At a place with this pairing property the histogram of restrictions to *any* subgroup of the compact torus has at most $b$ odd bins. Restriction only merges bins. Off the ideal the compact restrictions are trivial by sphericality and unramified transfer. Equivalently in the paired setting apply Iwasawa to the minimal principal series. These facts concern the residual torus characters after removal of the common unramified twist.

At an inert prime dividing the level to exponent $s$, nonzero $K(s)$-fixed vectors in a member imply the same for the ambient minimal principal series. The argument of (2) with $K(s)$ in place of $K_1$ forces the inducing characters to kill the corresponding principal units on its diagonal Levi. The norm-one quotient preserves these conductors by unramified descent, including for the residual line. Thus the exponent really does bound the character data used in the following test.

The prime norms below 26 are $2,3,11,13,23,25$ by the splitting law of discriminant 12. The places of norms 13 and 25 are split in $E/F$, and below the bound either must occur alone. A split-only support cannot correct a nonzero $t$ with the prescribed hyperspecial elsewhere. In odd rank use a transposition of positions 1 and 2, in even rank the identity.

For a single inert support, prescribe residual exponents with three odd bins in odd rank or two in even rank. Use $0,1,2$ once each in odd rank and $0,1$ once each in even rank, appending zeros in pairs. These prescriptions are compatible with any fixed matching. Choose a decreasing second list of the required parity, then choose each first entry in its required residue progression with sufficiently large successive gaps, and subtract $\rho_n$. No one place with the pairing property can supply the histogram on $\mu_{12}$.

For at least two distinct inert primes below the bound the support is either $\{2,3\}$ or $\{2,11\}$ in residue norms, irrespective of powers. In the first case the norm-one residue group above 3 has order four. Wild characters at 3 *can* see $\mu_3$, so a tame argument here by itself would fail. The norm bound forces the exponent above 3 to be at most two. For $\zeta_3$ primitive, $(1-\zeta_3)^2=-3\zeta_3$ and the absolute ramification index is two, so this exponent two really can distinguish $\zeta_3$. Instead, whenever the exponent above 3 is **two**, the dyadic exponent must be one. Restrict to $\mu_4$ then. The tame dyadic contribution is trivial, so the place above 3 must alone supply the impossible histogram modulo four. When the exponent above 3 is one use $\mu_3$, forcing the histogram modulo three at the dyadic place. For the second support both exponents are one and $\mu_4$ again forces the histogram at 11. The prescribed residues are distinct both modulo three and modulo four. This exhausts supports and proves the assertion. $\square$

For the upper bound in odd rank use colors equal exactly on bit classes, taking a scalar if constant. In even rank both classes have even size, so the same prescription works. Section 5 proves visibility. The hypotheses matter. Three distinct odd blocks in rank three can lead to a discrete local packet and our pairing proof excludes it at the outset. A lower bound allowing arbitrary depth-zero discrete packets, or other global parameters, would require different information. The norm of the ideal is not a subgroup index.

## 8. Reproducible checks

This code enumerates the three named colors independently of the exponential formula. It also constructs the 135 full flags of the four-dimensional diagonal space over $\mathbf F_4$ and tests all strict walks of type $1,2,1$. The computations test the combinatorics, not the packet theorems.

~~~python
from itertools import product
from math import factorial as fac, prod, comb
from fractions import Fraction as Q
def flags(n,q):
    return prod((q**j-(-1)**j)*(q**(j-1)-(-1)**(j-1))//(q*q-1)
                for j in range(n,1,-2))
def cross(n,k):
    a,b=(n+1)//2,n//2
    return fac(a)*fac(b)*comb(a,k)*comb(b,k)
def enum(n,cap):
    F=flags(n,2)
    T=D=0
    for k in range(n//2+1):
        h=2*k if n%2 else n-2*k
        for c in product(range(3),repeat=n):
            if len(set(c))>cap or set(c[:h]) & set(c[h:]): continue
            even={x for x in set(c) if c.count(x)%2==0}
            if len(set(c)-even)!=n%2: continue
            s=len(set(c[:h]))
            r=len(even)
            a=r-s if n%2 else s
            dim=Q(F*2**a,3**r)
            assert dim.denominator==1
            T+=cross(n,k)
            D+=cross(n,k)*int(dim)
    return T,D
for n in range(2,9):
    F=flags(n,2)
    C=cross(n,0)
    if n%2:
        T=C*3*(2**n-1)+6*(fac(n)-C)
        D=C*(3*F+3*(2**n-2)*2*F//3)+6*(fac(n)-C)*F//3
    else:
        T=2*C*3*(2**(n-1)-1)+6*(fac(n)-2*C)
        D=C*(3*F+3*(2**(n-1)-2)*5*F//9)+6*(fac(n)-2*C)*2*F//9
    assert (T,D)==enum(n,2)
    S=prod((13**j-1)//12 for j in range(1,n+1))
    print(n,F,T,D,D*S,enum(n,3))
for q in (2,3,4,5):
    assert flags(3,q)==q**3+1
    assert flags(4,q)==(q+1)**2*(q*q+1)*(q*q-q+1)
    assert flags(5,q)==(q**3+1)*(q**5+1)*(q*q+1)
# U(4,2) flags for the diagonal model, F4=F2[t]/(t^2+t+1)
from itertools import product
def mul(a,b):
    if not a*b: return 0
    return 1+(a+b-2)%3
def dot(x,y):
    s=0
    for a,b in zip(x,y): s ^= mul(a,mul(b,b))
    return s
points=[x for x in product(range(4),repeat=4)
        if next((a for a in x if a),0)==1 and dot(x,x)==0]
def plane(x,y):
    return frozenset(tuple(mul(a,u)^mul(b,v) for u,v in zip(x,y))
                     for a,b in product(range(4),repeat=2))
planes={plane(x,y) for x in points for y in points if x!=y and not dot(x,y)}
flags={(x,P) for P in planes for x in points if x in P}
assert (len(points),len(planes),len(flags))==(45,27,135)
walks=[(x,y,z) for x,P in flags for y in points if y in P and y!=x
       for Q0 in planes if y in Q0 and Q0!=P for z in points if z in Q0 and z!=y]
assert len(walks)==135*4*2*4 and all(x!=z for x,y,z in walks)
~~~
