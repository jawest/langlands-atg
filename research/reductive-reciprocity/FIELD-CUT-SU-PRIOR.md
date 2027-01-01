# Where the odd special unitary cycle count sits in the literature

A restriction argument for definite groups, a component group test, and a count across the whole set of finite labels

## 1. Assessment

The [cycle formula, §§1–5](https://github.com/jawest/langlands-atg/blob/2b31d82a939e1684a256a4c04e2cd5cbe1956f73/research/reductive-reciprocity/FIELD-CUT-SU-ODD-CYCLE.md) survives comparison with the sources below. Its mechanism is implicit in earlier restriction theory combined with generic **full** unitary packets. In particular, one can derive the exact answer by induction in stages from Labesse–Schwermer, without evaluating an automorphic form on a measure-zero fibre. Their final multiplicity theorem has hypotheses that fail here. Its twist index must be interpreted with care even as a model for this example.

I found no explicit statement of this family with all of the following features in the sources checked. For each fixed odd $n=2m+1\ge3$, over $\mathbf Q$ with $E=\mathbf Q(i)$, fix $H=SU(I_n)$, **compact at infinity**, and the trivial real representation. At $k\ge m$ distinct primes $p\equiv-1\bmod 4n$ vary the finite representation as below. A single everywhere tempered irreducible adelic representation, trivial on the adelic center, then has cuspidal multiplicity
$$
 M_n(k)=2^{1-n}\sum_{\ell=0}^m(-1)^\ell{m\choose\ell}(n-4\ell)^k
       \sim 2^{1-n}n^k .
$$
The group of adèles itself is noncompact. The automorphic quotient is compact, and anisotropy makes its discrete spectrum cuspidal. The real representation alone, dimensions at a congruence level, and counts of distinct packet members are different observables.

This is a source comparison and deduction on the stated packet inputs. It gives no precedence claim. A particularly close parallel for **tempered growth** on a different group appears in §6. Sections 3 and 5 give two tests using actual theorems. Section 4 separately evaluates a conjectural prediction.

## 2. Data and the precise upstairs inputs

Put $G=U((-1)^m I_n)$, $T=U(1)$, $q(x)=x/\bar x$. The scalar in the form fixes the pure space, with signed determinant one. The determinant $G\to T$ is split by $\mathrm{diag}(a,1,\ldots,1)$, and on the scalar center it is the $n$th power. Write $S$ for the chosen primes.

Take the base-trivial Hecke character $\lambda$ of $E$ with infinity factor $z/\bar z$ defined as follows. On units take a character of exact order $n$ on each $\mathbf F_{p^2}^\times/\mathbf F_p^\times$ for $p\in S$, the reduction of $u/\bar u$ modulo 4 read in $\mu_4$ at 2, and one elsewhere. In a dyadic norm-one unit the even coordinate is divisible by four by reduction modulo eight, so this prescription works. The odd-order characters kill $i$ and $1+i$ since their classes have order dividing four. The product $\theta$ on finite units cancels the infinite factor on Gaussian units. For a finite idèle $a$ take a generator $x$ of its ideal and set $\lambda_f(a)=\lambda_\infty(x)^{-1}\theta(a/x)$. Rational generators on base idèles give base triviality. At 2 the value on $1+i$ is $-i$, independently of $S$. Outside $S$ the odd inert components are trivial. At split primes the uniformizer value on a chosen factor is $\bar\pi/\pi$ times a root of unity, of infinite order by valuation.

Use the distinct conjugate-orthogonal lines $\lambda^{m-j}$, $0\le j<n$. Their product is one. Write
$$
 A=\{b\in\mathbf F_2^n:\textstyle\sum b_j=0\},\qquad
 t_j=(j+m)\bmod2 .
$$
At infinity the parameters are $\rho_n$ in decreasing order. The trivial compact representation has label $t$ by [Ichino §5.3.1, pp. 12–13](https://arxiv.org/pdf/2002.09148#page=13). The positive compact signature alternates beginning with plus, the negative with minus. At the selected places the powers are distinct locally and the allowed labels on this space are precisely $A$. Take the trivial label elsewhere at finite nonsplit places and the unique member at split places. The central character is trivial. With these choices a word $(b_p)_{p\in S}$ occurs once upstairs exactly when $\sum b_p=t$.

Here the global inputs are [Chen–Zou, JEMS 27, Case U1, §§2.1–2.3, Theorems 2.1 and 2.6, pp. 4773–4780](https://ems.press/content/serial-article-files/51452?nt=1#page=5) on weak supports and the complete generic elliptic summand with trivial global label. Generic describes the parameter. No Whittaker model at compact infinity is required. Retain their p. 4771 caveat on quasi-split foundations including the local intertwining relation and twisted weighted fundamental lemma. For finite nonsplit places use [Chen–Zou, Theorems 2.5.1, especially (5), (6), (9), and 2.5.5](https://arxiv.org/pdf/2008.01771#page=6), in particular transport of the label under determinant twists. At split places use ordinary local GL correspondence. These inputs suffice without a global classification for $H$.

At $p\in S$, twisting by the character of $T_p$ pulling back to $\lambda_p$ through $q$ rotates labels. Every preserving twist is such a power by following the trivial line. Write $O_p$ for the rotation orbit and $d_p=n/|O_p|$ for the self-twist order of a **member**. Elsewhere there are no nonidentity self-twists. At 2 any one has order dividing both four and $n$, at split places a finite interval of powers of a generator of infinite order admits no translation, at unselected inert places the parameter is scalar, and the real power map on the center is onto.

The local commutant on restriction has dimension the number of self-twists by [Labesse–Schwermer, Proposition 2.3.1](https://arxiv.org/pdf/1812.03033v2#page=4), applied with the center adjoined. Indeed conjugation factors through the finite $T_v/T_v^n$ and each eigenspace is a twist intertwining space. A cyclic self-twist group gives a commutative algebra generated by one invertible intertwiner, so there are $d_p$ distinct constituents, each once. This also agrees with [Adler–Prasad, Theorem 9(b), pp. 8–9](https://arxiv.org/pdf/1806.03635v3#page=8) at selected primes and at 2 since $p\nmid n$ there. No general assertion about arbitrary wild self-twist groups is needed. For fixed central character, local overlap forces determinant equivalence by the same character decomposition on intertwiners. Consequently different orbits give disjoint sets of constituents. Taking restricted products introduces no extra multiplicity since splitting occurs only in $S$ and a tensor product of local irreducibles with fixed tails is irreducible by the finite-block commutant argument.

## 3. Applying the earlier induction formulas directly

[Labesse–Schwermer, *Central morphisms and cuspidal automorphic representations*, §§5.2–5.4](https://arxiv.org/pdf/1812.03033v2#page=12) give occurrence in both directions and a packet correspondence (Theorems 5.2.1, 5.2.2, 5.3.4) for our injection. Their packets here are defined using conjugation and restriction. Remarks 5.3.5 warn about automorphy of conjugates and twists. Theorem 5.4.1 assumes quasi-split groups and generic cuspidal representations. The definite example fails these hypotheses. Here is a way to get the count from their earlier propositions.

Let $D=G(\mathbb A)$, $Z=Z_G(\mathbb A)$, $B=ZG(\mathbf Q)H(\mathbb A)$. This is a closed normal subgroup with compact abelian quotient $T(\mathbb A)/(T(\mathbf Q)T(\mathbb A)^n)$, by compactness of the torus class group. We need the intersection in their §5.5:
$$
 ZG(\mathbf Q)\cap H(\mathbb A)= Z_H(\mathbb A)H(\mathbf Q).
$$
Indeed if $z\gamma$ has determinant one, $\det\gamma\in T(\mathbf Q)$ has all Gaussian valuations divisible by $n$. Its ideal is an $n$th power of a principal fractional ideal. The remaining Gaussian unit is an $n$th power since $n$ is odd. The resulting rational root in $E^\times$ has norm one by positivity. Dividing $\gamma$ by this scalar gives the claim. This argument would require rechecking over a different field.

Let $R=L^2(ZG(\mathbf Q)\backslash B)$. Restricted to $H(\mathbb A)$ this is the entire trivial-central-character space by the intersection calculation and compactness. By induction in stages ([§5.1, display after $(\star)$](https://arxiv.org/pdf/1812.03033v2#page=12)),
$$
 \mathrm{Ind}_B^D R = L^2(ZG(\mathbf Q)\backslash D).
$$
All actions are unitary. $R$ splits discretely with finite multiplicities since its restriction to $H(\mathbb A)$ does (the commutant embeds in a product of finite matrix algebras). Each irreducible summand $\tau$ induces to a nonzero subspace of this discrete upstairs spectrum. For any upstairs irreducible $\pi$, the automorphic self-twists trivial on $B$ are finite by Lemma 5.1.1. Hence [Proposition 2.3.3](https://arxiv.org/pdf/1812.03033v2#page=5) gives
$$
 \dim\mathrm{Hom}_D(\pi,\mathrm{Ind}_B^D\tau)
 =\dim\mathrm{Hom}_B(\pi|_B,\tau).
$$
Thus a $\tau$ containing a candidate $\sigma$ on $H(\mathbb A)$ comes from a $\pi$ containing it, with **trivial** full center. This deals with center extension before counting.

We verify exactly which $\pi$ can contribute. Local overlap gives a determinant twist everywhere. Almost everywhere the twist is unramified, by spherical parameters (a ramified scalar would change trivial inertia). Thus weak GL supports over $E$ have Satake multisets agreeing up to scalars. No string of length greater than one can occur, since it gives two different absolute values already at a good split place. By Theorem 2.1 the support therefore consists of distinct unitary cusps $\Pi_i$, $1\le i\le r$. At good places the ratios cancel scalars, giving off a finite bad set $D_0$
$$
 \prod_{i,j} L^{D_0}(s,\Pi_i\times(\Pi_j^\vee\otimes\lambda^{-1}))
 =\prod_{a,b=-m}^m L^{D_0}(s,\lambda^{a-b-1}).
$$
The right pole has order $n-1$ by Hecke nonvanishing. By [Cogdell, Lecture 4, Theorem 4.2](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48), each left pole is at most simple and requires $\Pi_i=\Pi_j\otimes\lambda$ (omitting local reciprocal polynomials cannot create poles). Such arrows have in- and out-degree at most one with no cycle by central characters and infinite order. Thus $n-1\le r-1\le n-1$, forcing one path of lines. The middle character is base-trivial by odd unitary generic parity, hence descends by Hilbert 90 to an automorphic character $\eta$ of $T$. Since the product is trivial by the central character, $\eta^n=1$. Translation is therefore a twist from $D/B$.

After alignment, Theorem 2.6 and local overlap leave exactly the admitted words with $b_p\in O_p$. Each has **no** nontrivial self-twist from $D/B$, because such a character is supported on $S$ and $T(\mathbf Q)$ is dense in $\prod_{p\in S}T_p$ by lifting through $q$ and weak approximation. Hence $\pi|_B$ is irreducible by Proposition 2.3.1. Two aligned words give the same $B$-representation only if they are equal, by Proposition 2.2.2 and the same approximation argument. Conversely automorphic twists trivial on $B$ give the same restriction. Reciprocity now gives each resulting $\tau$ precisely the multiplicity one of its upstairs lift. This proves for **each** choice of the $\prod_p d_p$ restricted tensors
$$
 m_H(\sigma)=\#\{(b_p)\in\prod_p O_p:\textstyle\sum_p b_p=t\}. \tag{1}
$$
There is no null-fibre restriction and no assumption that all members of arbitrary restriction packets occur. This recovers the [periodic extension](https://github.com/jawest/langlands-atg/blob/2b31d82a939e1684a256a4c04e2cd5cbe1956f73/research/reductive-reciprocity/FIELD-CUT-SU-ODD-REFEREE.md) by another route.

**Failure test for a literal group quotient.** In rank three with $S=\{11,23\}$ the target is $101$. Take the admitted word $(110,011)$. With rotation $110\to011\to101\to110$, the exponent pair $(1,-1)$ gives its admitted reversal, and doubling that pair gives $(101,101)$, absent. These twists are trivial on the scalar center. Thus the set of twists taking this cuspidal representation to cuspidal representations is not closed under multiplication. One must count orbits of admissible twists, even though the ambient twists are a group. This falsifies a literal extension of the “group” wording of Theorem 5.4.1 outside its hypotheses. The actual orbit count is two and the local branching multiplicities are one.

## 4. Independent test of the proposed special unitary packet explanation

[Adler–Prasad, Conjecture 1](https://arxiv.org/pdf/1806.03635v3#page=3) predicts branching by restriction of enhancements in the reverse direction on component groups. [Kaletha, §§5.2–5.3, Conjecture H, pp. 32–34](https://www.math.uni-bonn.de/people/kaletha/llcnqs.pdf#page=32) gives the global invariant average for discrete generic parameters under the Hasse principle, summed over compatible global classes. The simply connected semisimple group here has the Hasse principle. The quasi-split form with $m$ hyperbolic planes and a positive line has the same determinant $(-1)^m$ as the chosen space, so a geometric isometry can be adjusted to determinant one and gives a pure special unitary cocycle. This allows the pure comparison with ordinary component groups. What follows tests the **single projected parameter contribution**, assuming compatible pure labels. It does not infer global parameter uniqueness from local conjugacy or prove either conjecture.

In the dual $PGL_n$ the global centralizer for the projected list is
$$
 V=\{\pm1\}^n/\{\pm I\},\qquad \widehat V=A .
$$
Indeed a projective centralizer on the $E$ side permutes distinct lines by a common character translation, necessarily trivial by the infinite interval generator. The remaining diagonal entries have equal squares by the outer involution, which acts by inverse transpose in an orthogonal basis. At a selected prime the translation group instead has order $n$, and the centralizer is $V\rtimes C_n$. The coset operator can be normalized to inverse transpose since each line is conjugate orthogonal and its value on the square of a Frobenius lift is one. Permutation matrices for rotations then split the extension. A dilation of indices that fails to translate them changes some inertia ratios and cannot centralize the parameter. At a good unselected inert place the projective orthogonal group is connected in odd dimension. At 2 there is no translation by the coprime orders argument, and the product of orthogonal groups of the repeated lines projects modulo common sign. The trivial enhancement pulls back trivially. Split places have connected torus centralizer here. At infinity the sign character is $\chi_t(s)=\prod s_j^{t_j}$.

For orbit $O$ the stabilizer of a label in $C_n$ has order $d=n/|O|$. Extend its character of $V$ by each of the $d$ characters of the stabilizer and induce. The resulting $d$ irreducibles are distinct by the stabilizer action on the original weight space, and irreducible by transitivity on the distinct weight lines. Each restricts to $\sum_{b\in O}\chi_b$. Thus the branching prediction agrees exactly with §2, and the invariant average is (1) by orthogonality.

For the edge orbit $e_j+e_{j+1}$ the predicted character is $\sum_j s_js_{j+1}$. Put $w_j=s_js_{j+1}$, identifying $V$ with sign patterns of product one. Then $\chi_t$ is the product on a fixed set of $m$ edges. For even $m$ join consecutive pairs of odd vertices by paths of length two. For odd $m$ first join $2m$ to zero by the wrap edge and pair off the remaining even marked vertices similarly. Among patterns with $2\ell$ negative edges the signed sum is
$$
 [x^{2\ell}](1-x)^m(1+x)^{m+1}=(-1)^\ell{m\choose\ell}.
$$
The trace there is $n-4\ell$. This proves the expression in §1 from the actual count as well as from the predicted average. In rank three a mistaken trivial compact label would give $(3^k+3(-1)^k)/4$, already zero at $k=1$ instead of one.

## 5. A check across all labels, including composite rank

Fix the packet data outside $S$ and allow every even label in $S$. Sum the individual multiplicities over **distinct** restricted tensors so obtained, writing the answer $P_n(k)$. Put
$$
 N=2^{n-1},\qquad B_n=\sum_{d\mid n,\ d>1}\varphi(d)\,2^{n/d-1}.
$$
Then for $k\ge1$
$$
 P_n(k)=\frac{(N+B_n)^k-B_n^k}{N}.
$$
Indeed (1) weights each admitted word by the product of its local stabilizer orders. Expand each order as a sum over rotations fixing that letter. An order-$d$ rotation fixes the subspace of period dividing $n/d$, of size $2^{n/d-1}$ because $d$ is odd. If any rotation is the identity, one unrestricted letter enforces the sum condition uniquely. If none is, the sum condition is impossible. To see this, evaluate binary coefficient polynomials at a primitive $n$th root $\xi$ in $\overline{\mathbf F}_2$. Every proper periodic pattern vanishes by the geometric series. But adding $t$ to its one-step rotation gives all ones except at zero, so $(1+\xi)t(\xi)=1$. Summing the choices proves the formula.

For $n=9$, $B_9=14$. At $k=4$ there are $256^3$ admitted upstairs words and total restricted multiplicity $20,759,264$, while a single edge tensor has multiplicity $24$. The difference tests splitting at periodic labels even when the group and infinity type are fixed. The following computations compare direct convolution with both closed formulas.

~~~python
from math import comb, gcd
for n in (3,5,7,9):
    N, m = 1 << (n-1), n//2
    A = [x for x in range(2*N) if x.bit_count()%2 == 0]
    t = sum(1<<i for i in range(n) if (i+m)%2)
    def rot(x,j):
        return ((x<<j) | (x>>(n-j))) & (2*N-1)
    stab = {x:sum(rot(x,j)==x for j in range(n)) for x in A}
    B = sum(1<<(gcd(j,n)-1) for j in range(1,n))
    f = g = {x:int(x==0) for x in A}
    for k in range(1,6):
        f = {x:sum(f[x^y]*stab[y] for y in A) for x in A}
        g = {x:sum(g[x^rot(3,j)] for j in range(n)) for x in A}
        assert N*f[t] == (N+B)**k-B**k
        assert N*g[t] == sum((-1)**j*comb(m,j)*(n-4*j)**k
                              for j in range(m+1))
        if n==9 and k==4:
            assert (B,f[t],g[t]) == (14,20759264,24)
~~~

## 6. Scope of the comparisons

* **Split type A.** [Anandavardhanan–Matringe §§9.1–9.2](https://arxiv.org/pdf/2010.05678#page=27) explicitly distinguish global twist, everywhere local twist and almost-everywhere local twist. They report [Hiraga–Saito, Theorem 1.6](https://doi.org/10.1090/S0065-9266-2011-00642-8) for split $SL_n$ and discuss [Lapid's Conjecture 1](https://doi.org/10.1007/BF02773481) on bounding the weak count in terms of $n$. Their Proposition 9.3 treats the Heisenberg examples. I use their account for those older theorem identifications. The split comparison starts with a cuspidal $GL_n$ lift. Here the standard transfer is a sum of lines, and after alignment there is only one such support. Already two distinct full unitary members of that same support account for the rank-three example in §3. This explains why a bound on projective GL supports would not bound the count here.
* **Endoscopic and simply connected precedents.** [Gan, *Multiplicities of cusp forms*, Theorem 1.1, pp. 186–187](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1338-18.pdf#page=2) reports the Gan–Gurevich–Jiang split $G_2$ family with residual multiplicity one and discrete multiplicity at least $(2^s+2(-1)^s)/6$ for $s\ge2$. Those examples are non-tempered. The prospective tempered discussion there must be read alongside [Takanashi, preprint v1, Theorem 0.2 and Theorem 32.1, p. 84](https://arxiv.org/pdf/2609.19439v1#page=84). For endoscopic lifts from cuspidal $PGL_3$ it states a discrete invariant average with global group $A_3$ or $S_3$ and explicitly announces unbounded tempered multiplicities on p. 4. As a finite check, $s>0$ standard two-dimensional $S_3$ factors have invariant dimension $(2^s+2(-1)^s)/6$ from traces $2,0,-1$. That calculation alone does not globalize any prescribed factors. The preprint is a comparison only. Its group, lift and real condition differ from §1.
* **Real multiplicity and level.** For example [Stadler, abstract and §5](https://arxiv.org/abs/2504.01183) studies integrable discrete series for real $SU(n,1)$ at principal congruence level. Level multiplicities combine adelic multiplicities with dimensions of fixed spaces and may involve a choice of component. Even for the definite group, fixing a finite level and trivial infinity gives a finite double-coset space. Growth here requires varying the finite data.
* **Full versus special unitary.** The full group product rule is precisely what permits many distinct admitted words with multiplicity one each. The local multiplicity-free result cannot stop such words from coinciding upon restriction. Conversely the existence of many endoscopic labels would prove no growth without local equivalence and control of global twists. The induction argument supplies both the missing multiplicity comparison and the reason for its scope.

The checks concern this odd-dimensional Hermitian construction over the Gaussian field. No general special unitary classification, uniform fixed-level growth, or extension to even degree follows. The literature search does not exclude other explicit constructions or unpublished accounts.
