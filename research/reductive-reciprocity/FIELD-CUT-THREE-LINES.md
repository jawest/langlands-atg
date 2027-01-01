# Three lines on definite $U(3)$ over $\mathbf Q(\sqrt3)$

**Review draft.** The multiplicity calculation uses the classical endoscopic inputs in §§3–4, including the global rank-two packet statement. The latter is used via published accounts rather than an independent reading of Rogawski’s full monograph. See §5 for the separate arithmetic interpretation.

## 1. The middle character

Let
$$
 F=\mathbf Q(\sqrt3),\qquad E=F(i)=\mathbf Q(\zeta_{12}),\qquad
 U=U_{E/F}(\langle1,1,1\rangle),\qquad D=U_{E/F}(1).
$$
Label the two real places by $v=1,2$, choosing the complex embeddings above them that fix $i$. Let $\chi_1,\chi_2,\chi_3$ be unitary Hecke characters of $E$ trivial on $\mathbf A_F^\times$. At $v$ write their infinity types as $(z/\bar z)^{a_{jv}}$. Require that the three integers at each place be distinct. At every inert finite place require that the three restrictions to the local units coincide. Allow arbitrary split ramification.

Write $b_v$ for the **global index** of the middle exponent in column $v$. Form the restricted tensor $\sigma$ with the prescribed split GL components, the spherical members up to determinant character at inert places, and the compact representations at infinity, as specified in §2.

**Theorem.** Its discrete multiplicity on $U$ is
$$
                         m(\sigma)=\mathbf 1_{b_1=b_2}.                    \tag{1}
$$
In particular swapping the two extremes between the real places costs nothing. Moving a different global character into the middle costs the entire occurrence. The test is independent of labeling and of either choice of complex embedding. The occurring tensors are cuspidal.

This gives the regular $1+1+1$ case with the stated finite prescriptions in [Field cut alternatives](https://github.com/jawest/langlands-atg/blob/ab1895dfd4486510c031c8473c5c9d13f24d7baa/research/reductive-reciprocity/FIELD-CUT-ALTERNATIVES.md). No invocation of a general unfinished endoscopic classification is necessary. The key published formula is in Blasius–Rogawski, *Motives for Hilbert modular forms*, [§§1.8–1.11, pp. 60–64](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=67), [journal DOI](https://doi.org/10.1007/BF01232663). In particular the **inner-form** formula is displayed on p. 63 and explained on p. 64. Their subsequent choice of a Picard surface with one noncompact real factor in §1.12 is not a hypothesis of that formula.

At hyperspecial level at all finite places the field gives a further exact result. For fixed compact highest weights there are at most **two** occurring three-line systems. Section 6 gives a congruence formula for the count and an infinite family attaining two, alongside four rejected systems with the same two compact weights. This counts systems, independently of the dimensions of the two compact representations.

## 2. What is being prescribed

The three quadratic discriminants are $12,-4,-3$. Their product $144=12^2$ is the absolute discriminant of $E$. Thus the relative discriminant is the unit ideal. The standard lattice gives a reductive unramified group at every finite place, including those above two. We use its hyperspecial subgroups. The real group is compact at both places. This is precisely the standard group of [Thorne, §4, (4.1), pp. 18–19](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=18), with his $F^+,F,F_0$ equal to our $F,E,\mathbf Q(i)$. This is an isometry group. We take no similitude extension and no quotient by the center.

Hilbert 90 gives a unique character $\theta_j$ of $D(F)\backslash D(\mathbf A_F)$ such that
$$
                       \chi_j(x)=\theta_j(x/x^c),                      \tag{2}
$$
where $c$ denotes CM conjugation. Indeed the local maps are onto, units suffice at the unramified inert places, and rational surjectivity gives the assertion on idèle classes. The characters $\theta_j$ are distinct by regularity. Use the following conventions.

* At $v=ww^c$ split, project to $w$ and take the normalized principal series of $\mathrm{GL}_3(F_v)$ with the three characters $\chi_{j,w}$. It is irreducible because the characters are unitary and no quotient is $|\cdot|^{\pm1}$. Coincidences at individual finite places are allowed. Changing projection gives the contragredient under the corresponding unitary identification.
* At $v$ inert let $w$ lie above it. The characters $\chi_{j,w}$ all agree since a uniformizer can be taken in $F_v$. Write their common value as $\theta_v(x/x^c)$. Take the hyperspecial spherical representation with unramified base change $1\boxplus1\boxplus1$, twisted by $\theta_v\circ\det$. Here $1\boxplus1\boxplus1$ means normalized unitary GL induction, not the trivial representation. The spherical parameter is unique. In diagonal twisted Satake coordinates $(t_1,t_2,t_3)$ its base change has eigenvalues $t_1/t_3,1,t_3/t_1$. The ratio up to inversion is the full invariant, since twisted conjugation rescales the outer entries together and changes the middle by a square. Thus the trivial norm spectrum selects one spherical class.
* At a real place sort the exponents as $m>r>n$. Take the compact highest weight $(m-1,r,n+1)$. This subtracts $\rho=(1,0,-1)$ as in [Blasius–Rogawski, p. 61](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=68). A weight $a$ on the norm-one circle pulls back by (2) to angular exponent $2a$ in $z/|z|$ coordinates.

For the multiplicity calculation first twist the entire tensor by $\theta_1^{-1}\circ\det$ and divide each $\chi_j$ by $\chi_1$. This operation is global, preserves multiplicities and subtracts the same integer from each entry at a real place. It makes all inert characters literally trivial and leaves arbitrary split ramification. Thus one needs no global extension lemma for this particular common twist. We use the same notation for the resulting data through §4.

## 3. Why there are exactly three endoscopic sources

We specify the classical input carefully. Write $U^*$ for the quasi-split group and $H=U(2)\times U(1)$ with quasi-split binary factor.

* Use Rogawski, [*Automorphic Representations of Unitary Groups in Three Variables*, Ch. 11 (starting p. 161), Ch. 13, Theorems 13.3.2–3, and Ch. 14, (14.6.1), p. 241](https://doi.org/10.1515/9781400882441). The rank-two fact needed is that a regular pair of distinct norm-one characters gives a cuspidal global endoscopic packet of quasi-split $U(2)$. In rank three the regular toral triple gives a discrete quasi-split packet, with the semi-regular exclusion in Theorem 13.3.2. For an accessible account of exactly the regularity and cuspidality distinctions see [Ballantine, *Ramanujan Type Buildings*, pp. 1133–35, especially “Global Packets” on p. 1134](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/1A88332BEEB04572FD0D4139ABB944AF/S0008414X00019180a.pdf/ramanujan-type-buildings.pdf#page=14). Her application is over $\mathbf Q$. The global input used here is Rogawski's number-field theorem. The rank-two statement and chapter references here follow the published accounts in Ballantine and Blasius–Rogawski. The full monograph was not available for a line-by-line check. Local equality of two characters at some places does not make the global pair singular.
* [Blasius–Rogawski, §1.9, p. 62](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=69) describes transfer from $H$, the set $X$ of preimage packets and its cardinality one or three. [§1.11, p. 64](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=71) distinguishes ordinary binary base change from its twist by the auxiliary character. We do **not** apply the dichotomy for a cuspidal $\mathrm{GL}_2$ representation there to a sum of two lines. It is the binary **unitary packet** that is cuspidal in this argument.
* For embedding conventions compare [Newton–Thorne, *Symmetric power functoriality for holomorphic modular forms*, §1.5, pp. 11–13, especially Proposition 1.7](https://arxiv.org/pdf/1912.11261#page=11). The $2+1$ embedding twists the binary base change by $\mu$ and the singleton by $1$, where $\mu|_{\mathbf A_F^\times}=\omega_{E/F}$. In the $1+1$ embedding to the binary group use $\mu^{-1}$ on each line. This is an allowed extension of the quadratic character. Equivalently, if using $\mu$ there as well, compensate on both source lines by $\mu^{-2}$, which descends via (2). Thus the composed embedding has no residual auxiliary twist.

One can take $\mu$ unramified at every inert finite place. Start with an extension of $\omega_{E/F}$ by character extension on norm-one idèle classes, extending trivially in the positive radial direction. The inclusion of $F$-classes is injective by the diagonal principal-element test and closed on the compact norm-one group. At each inert place the unit restriction kills $\mathcal O_{F_v}^\times$. Correct its inverse by a character of $D$ using the unit quotient in (2). To globalize these corrections prescribe them at the finitely many needed inert factors, trivially at the other inert factors and at infinity. On the product of real circles and finite maximal compact subgroups the intersection with $D(F)$ is $\mu(E)$ by Kronecker. Cancel the discrepancy on this finite group by a residue character at one fresh split prime of residue characteristic prime to 12, where reduction of the roots of unity is injective. Extend trivially over $D(F)$ and across the discrete quotient by divisibility of the circle. This changes the auxiliary choice only. At an inert place the resulting $\mu_w$ takes a base uniformizer to $-1$.

For each $j$ use $\theta_j$ as singleton. If $\{k,l\}$ is the complementary pair, the binary packet has standard base change
$$
                (\chi_k\mu^{-1})\boxplus(\chi_l\mu^{-1}).             \tag{3}
$$
The two characters differ globally. Their restrictions to $\mathbf A_F^\times$ are both $\omega_{E/F}$ as required by the binary embedding. Returning to $U^*$ multiplies (3) by $\mu$ and restores the intended three characters.

These sources have the same target packet. At split places the normalized induction is unchanged by order. At inert places the binary Satake eigenvalues after base change are $-1,-1$, the singleton is $1$ and the composed norm gives $1,1,1$. The unramified member is the same by the spherical computation in §2. Local L-packets partition the tempered dual here, so a common spherical member suffices. Equivalently the local sources themselves at these places are identical. At real places the regular three-element list determines the quasi-split packet. The toral triple is globally regular, so its transfer is discrete on $U^*$. The three global sources are distinct by their singleton characters. The bound $|X|\in\{1,3\}$ therefore gives **exactly three**, all cuspidal. In particular we do not multiply by a further two for the order of the binary lines.

## 4. Local signs and the divisor

Use [Blasius–Rogawski, §§1.9–1.10, pp. 62–64](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=69) throughout this calculation. Their setting in [§0, p. 56](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=63) allows a totally real field of degree greater than one and a CM quadratic extension. Their §1.8 makes the finite identifications up to inner automorphism and the compact real correspondence for every Hermitian three-space. In §1.10 they explicitly warn that an entire inner-form packet can have zero multiplicity. Their later sufficient condition involving a quasi-split infinite place is used to prevent that outcome in their application. We do not impose it.

At a split place the packet is a singleton, so its sign for each source is $+1$ by the quasi-split sign property on p. 64. At an inert place the chosen unramified member has sign $+1$ by the same property. This includes places above 2 and 3. The split assertion uses no spherical assumption. A normalization check is [Newton–Thorne, Proposition 1.7(1)–(2), p. 13](https://arxiv.org/pdf/1912.11261#page=13), with unramified data at inert places and bounded parameters at split places. Here the split binary and ternary inductions from unitary characters are tempered. No nontrivial finite sign is inserted on account of the auxiliary character.

At a real place put $\mu_v(z)=(z/|z|)^{2t+1}$. The pair entries $a$ in (3) have exponents $2a-2t-1=2(a-t-1)+1$ in binary discrete-series notation. Thus [the three source formulas and the compact sign display on p. 63](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=70) read as follows.

| Singleton | Binary labels | Source in Blasius–Rogawski | Compact sign |
|---|---|---|---:|
| $m$ | $r-t-1,n-t-1$ | $\sigma^-$ | $-1$ |
| $r$ | $m-t-1,n-t-1$ | $\sigma^o$ | $+1$ |
| $n$ | $m-t-1,r-t-1$ | $\sigma^+$ | $-1$ |

The superscript of the source is not its sign. In particular at either real place the three compact signs multiply to $+1$. The table also shows directly why $\mu$ drops out.

Let $s_{jv}$ be this sign for the source with singleton $j$. The inner-form formula, the display at the end of p. 63 with the explanation at the start of p. 64, is
$$
 m(\sigma)=\frac{1}{1+|X|}
          \left(1+\sum_{j=1}^3 s_{j1}s_{j2}\right)
        =\frac{1+s_{11}s_{12}+s_{21}s_{22}+s_{31}s_{32}}4.            \tag{4}
$$
The authors derive the inner-form rule from Rogawski (14.6.1), explicitly noting that it is not stated in this form there. The cuspidality of the **sources** checked in §3 is essential for the use of (1.9.1) and its inner analogue. The root-number formula for non-tempered packets induced from one-dimensional representations of the binary group is not applicable.

As a check on the order, independent scalar sign changes on the three lines modulo the common sign give $(\{\pm1\}^3)/\{\pm(1,1,1)\}$ of order four. Its three nonidentity elements are precisely the singleton cuts, since a pair and its complement define one cut. The product relation on the three signs makes (4) the average of a character. There is no extra $3!$ divisor. The order here comes from the published formula, not from inferring an automorphic multiplicity from the abstract group.

If the middles agree then all three products equal $+1$. Otherwise two products are $-1$ and one is $+1$. This proves (1). Undoing the common determinant twist gives exactly the originally prescribed tensor. The group is anisotropic over $F$ by definiteness, so occurrence is cuspidal.

**Weak versus exact.** On the quasi-split group choose the nonholomorphic member $\pi^o$ at both real places. Its column in the separate quasi-split table on p. 63 is all $+1$, and the same finite prescriptions give multiplicity one by (1.9.1). Hence a quasi-split realization and the corresponding weak standard GL data exist even in the rejected cases. They do not imply occurrence on the specified definite group. Equation (4) computes the multiplicity of the individual tensor. We do not use it to exclude representations with other finite prescriptions merely from agreement almost everywhere.

## 5. Arithmetic inverse and the pairing issue

With the classical interpretation of [gln, isobaric reciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22477) and [the strong comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24773-L24783) with [existence](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24816-L24826), the result gives a bijection on the following range.

* Take unordered triples of geometric one-dimensional representations of $\Gamma_E$ with $R_j^c=R_j^{-1}$, distinct labeled weights within each column and common WD inertia at every inert place. Keep precisely the triples passing (1). The middle is unchanged by reversing the convention for Hodge–Tate signs.
* On the automorphic side take irreducible constituents on $U$ spherical up to determinant character at all inert places, whose standard transfer is a sum of three individually conjugate-self-dual unitary L-algebraic characters with regular angular lists. Here one can construct the transfer before testing its support by [Thorne, Theorem 4.2, pp. 19–20](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=19) after making the inert components spherical.

For precision, conjugate duality on each geometric line passes to its Hecke partner by good Frobenius comparison and uniqueness. On the idèles of $F$ the character kills norms since $\chi\chi^c=1$, so it is either trivial or $\omega_{E/F}$ by global class field theory. At a complex place unitary conjugate duality and L-algebraicity give $(z/\bar z)^a$ with integral $a$. Restriction at a real place is therefore trivial and excludes $\omega_{E/F}$. Conversely characters in (2) give the required geometric lines. This passage uses no parity claim for a general higher-dimensional constituent. If phrased over the ordinary L-group of $U$, take $R=\bigoplus R_j$ diagonal, the pinned action $g\mapsto\Phi\,{}^tg^{-1}\Phi^{-1}$ with symmetric $\Phi$, and send complex conjugation to $(\Phi^{-1},c)$. The square and conjugation relations hold directly. Other extensions differ by diagonal scalars removable by diagonal square roots since the lines are distinct.

For the automorphic inverse, the same compact-subgroup construction used for $\mu$ in §3 globalizes the inert determinant characters with trivial real exponents, allowing extra split ramification. Untwist, apply Theorem 4.2 and restore the character by (2). This yields the split components, twisted spherical parameters and the compact infinitesimal characters. The result on GL is independent of the choice by strong multiplicity one for isobaric support. The split transfers determine the actual split members, inertia determines the inert twisting character by the unit quotient, and twisted Satake determines the spherical member. The compact highest weights are forced. This recovers the given representation and shows that its three lines must pass (1). Conversely (4) realizes every accepted triple, and GL uniqueness recovers the triple. At every finite place of $E$ the WD comparison after this base change is the direct sum of the three local characters, with $N=0$, also above the coefficient prime. There is no assertion that arbitrary split representations with nonzero monodromy occur on this line locus.

**Relative pairing.** An exact repetition of the *labeled* triple up to a common translation of one column is sufficient. It preserves the middle index. It is unnecessarily restrictive, since changing the gaps or interchanging the extremes is harmless. Repetition after independently sorting the two columns is insufficient. Even identical sorted triples can hide a transposition of the middle and an extreme. The two-block result [Thorne, Theorem 4.5](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=20) requires two cuspidal GL blocks. Regrouping two lines into their isobaric sum does not meet that hypothesis. The sign table supplies the missing third-block argument.

## 6. An exact level-one count

Assume now hyperspecial level at every finite place. This forces all three GL characters to be unramified there by the local descriptions. Conversely such characters give the required hyperspecial vectors. We compute the number of distinct occurring three-line systems with a fixed pair of compact highest weights.

Take the orientations $\tau_1(\zeta_{12})=\zeta_{12}$ and $\tau_2(\zeta_{12})=\zeta_{12}^5$. Both fix $i$. A character of $D$ with infinity powers $(a,b)$ and trivial on all finite maximal compact subgroups exists **uniquely** exactly when
$$
                            a+5b\equiv0\pmod {12}.                    \tag{5}
$$
Indeed the Minkowski bound for $E$ is $(4/\pi)^2(4!/4^4)\sqrt{144}=18/\pi^2<2$. Thus every ideal is principal. The quotient of $D(\mathbf A_F)$ by the archimedean group and the finite maximal compact subgroups records one integral valuation per split pair, with the opposite valuation at the other prime. For a prime $\mathfrak p$ over a split place take a generator $u$ of $\mathfrak p$. Then $u/u^c\in D(F)$ realizes the individual generator of this valuation group. The remaining intersection with $D(F)$ is just $\mu(E)=\mu_{12}$, by Kronecker and the cyclotomic field. Triviality on $\zeta_{12}$ gives (5). This proves necessity, sufficiency and uniqueness. On GL the condition of being unramified is equivalent to this compact-unit condition by (2).

Add $(1,0,-1)$ to each prescribed dominant compact highest weight, giving decreasing triples $A=(A_1,A_2,A_3)$ and $B=(B_1,B_2,B_3)$. Label the global lines by their positions in $A$. Write $C_{ij}=1$ when $A_i+5B_j=0\bmod12$ and zero otherwise. The multiplicity of this compact type in the three-line contribution to finite level-one vectors is
$$
                  C_{22}\big(C_{11}C_{33}+C_{13}C_{31}\big).         \tag{6}
$$
Indeed a global triple corresponds by (5) to a permutation matching the two columns. Only permutations fixing position two survive (1). Distinct surviving matchings produce distinct unordered triples because the first column is regular. Each has a one-dimensional finite hyperspecial line and multiplicity one. The full unordered matching count before the sign test is the permanent of $C$. Equation (6) concerns this endoscopic summand alone.

For $M=12d$, $d=1,2,\ldots$, take
$$
                         A=(3M,M,0),\qquad B=(4M,2M,-M).
$$
All six permutations satisfy (5). Exactly two occur. The middle index condition is the only cut, and the gaps of the columns differ, so neither occurring matching comes from common-translation repetition. Even the unordered infinity types differ over the two extensions of the embedding of $\mathbf Q(i)$, ruling out base change from that field. Choosing instead $B=A$ shows the failure of sorted pairing alone. For example the identity occurs and the transposition $(12)$ fails, with identical compact highest weights in both tests.

One can also obtain exactly one or zero despite a unique global matching. For $A=(2,1,0)$ take $B=(14,7,0)$ or $(19,14,0)$. The condition is $B_j\equiv7A_i\bmod12$. The first forces the identity, the second forces $(12)$, giving opposite outcomes.

## 7. Checks

The following code compares the multiplicity average with the middle test on every pair of real orderings. It independently enumerates the residue matchings for the examples. It cannot certify the packet theorems.

~~~python
from itertools import permutations, product
from math import pi

assert (-4)*(-3)*12 == 12**2 and 18/pi**2 < 2
P = list(permutations(range(3)))
def sign(i,order):
    return 1 if order[1]==i else -1
def mult(a,b):
    t = 1+sum(sign(i,a)*sign(i,b) for i in range(3))
    assert t in (0,4)
    return t//4
for a,b in product(P,repeat=2):
    assert mult(a,b)==int(a[1]==b[1])
assert sum(mult(a,b) for a,b in product(P,repeat=2))==12

def counts(A,B):
    C = [[int((a+5*b)%12==0) for b in B] for a in A]
    matches = [p for p in P if all(C[i][p[i]] for i in range(3))]
    accepted = sum(mult(P[0],tuple(p.index(j) for j in range(3)))
                   for p in matches)
    assert accepted==C[1][1]*(C[0][0]*C[2][2]+C[0][2]*C[2][0])
    return len(matches),accepted
for M in range(12,121,12):
    A=(3*M,M,0)
    assert counts(A,(4*M,2*M,-M))==counts(A,A)==(6,2)
assert counts((2,1,0),(14,7,0))==(1,1)
assert counts((2,1,0),(19,14,0))==(1,0)
print("36 real order pairs and all level-one controls passed")
~~~

