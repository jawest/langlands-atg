# Two wall ratios and the first principal kernel for unramified U(3)

Independent referee report on [FIELD-CUT-U3-REGULAR-TAME, §§1–6](https://github.com/jawest/langlands-atg/blob/ac2140efefb63d90b79d5e445537eff09a1755ef/research/reductive-reciprocity/FIELD-CUT-U3-REGULAR-TAME.md).

**Verdict.** The distinct-line table survives, including the dyadic case. The decisive exponent is 1 in normalized induction from the quadratic field. There are three different uses of normalization here. The finite indices use the smaller residue field, the unramified coordinate uses the larger one, and the Asai factor uses twice the induction exponent over the smaller field. Confusing any two can destroy the identification. Below I give the comparison, an independent odd-residue proof by tempered Jacquet modules, and an elementary genericity test. No general depth-preservation assertion or arithmetic tensor curve input is required.

## 1. Statement and candidates

Let $L/k$ be the unramified quadratic extension of a finite extension of $\mathbf Q_p$. Write $c$ for its involution, $l/\kappa$ for the residue extension, $|\kappa|=q$, and $l^1$ for the norm-one subgroup. Let $C$ consist of three distinct complex characters $\theta_i$ of $l^1$. Put
$\alpha_i(a)=\theta_i(\mathrm{red}(a/a^c))$ on $L^\times$. Use the untwisted standard restriction for the quasi-split $G=U_3(k)$, with the hyperbolic plane plus the line of norm 1. Fix a self-dual lattice vertex $K$, its kernels $K(n)$ modulo the $n$th power of the maximal ideal, and an adjacent vertex $J$ with radical $J^+$. Put $d=(q-1)(q^2-q+1)$.

For the tempered parameter with restriction $\bigoplus_i\alpha_i$ and $N=0$, the dimensions are

| character on the three summands | $K$ | $K(1)$ | $J^+$ | $K(2)$ |
|---|---:|---:|---:|---:|
| $(+,+,+)$ | 0 | $d$ | 0 | $d+q(q^3+1)(q^2-1)$ |
| any permutation of $(+,-,-)$ | 0 | 0 | $q-1$ | $(q^3+1)(q-1)$ |

In particular the generic first-level dimension is **1110 at $q=11$**, and is 3 at $q=2$. Individual nontrivial enhancements are not matched to individual inducing pairs by this argument.

Here is the construction. For a sublist $D$ of size $m$ use the signed-to-positive Deligne–Lusztig representation $R(D)$ of $U_m(q)$ from $U_1^m$, and $R(\varnothing)=1$. The torus is elliptic and the permutation stabilizer is trivial. The [Deligne–Lusztig theorems, §§6–8](https://annals.math.princeton.edu/1976/103-1/p03) give irreducible cuspidals of degree
$\prod_{j=1}^m(q^j-(-1)^j)/(q+1)^m$. Inflate and compactly induce

* $R(C)$ at $K$,
* $R(C-\{\theta_i\})\boxtimes\theta_i$ at $J$ for each $i$.

The quotients are $U_3(q)$ and $U_2(q)\times U_1(q)$. For two distinct vertices the radical of one contains root groups mapping onto the unipotent radical in the other's quotient in the direction of the first. Indeed put both on a line in the apartment. The affine roots zero at the second and positive toward the first have strictly positive value there. Thus fixed sections under a vertex radical can be supported only at that vertex, by finite cuspidality. There they give the whole inducing module. This separates all four representations. It proves irreducibility as well, since translating a nonzero section to have nonzero value at the inducing vertex and averaging over its radical isolates that summand, whose translates generate. For admissibility one can use the finite support bounds of §6 below for each principal kernel. Matrix coefficients of compactly supported sections are compactly supported. These are unitary supercuspidals.

## 2. The two walls, including at 2

In the lattice-function model in odd dimension $2s+1$ take weights $\pm x_j,0$ with $1/2>x_1>\cdots>x_s>0$. A coordinate of weight $x$ at depth $t$ has ideal $\mathfrak p_L^{\lceil t-x\rceil}$. The self-paired grades are 0 and $1/2$ modulo $\mathbf Z$, with the latter pairing rescaled by a uniformizer. Opposite distinct grades give a linear factor over $l$. These quotients follow by lifting the paired linear blocks by inverse adjoints and the self-paired blocks by smooth unimodular unitary models. Smoothness follows by étale splitting. The split lattice chain descends over an unramified extension, so the kernels on the graded pieces are the parahoric radicals ([Bruhat–Tits II, §§4.6, 5](https://www.numdam.org/item/PMIHES_1984__60__5_0/)). In particular no averaging by $1/2$ is involved. The apartment normalizer modulo the bounded diagonal subgroup acts by integral translations and signed permutations, generated already by reflections in the displayed walls. The bounded diagonal consists of unit groups and an unramified norm-one group with connected reduction. Hence there is no additional facet symmetry in the full stabilizer, by the affine Bruhat decomposition.

Fix one of the four $\pi$, and test by $\alpha=\alpha_i$ on $M=L^\times\times G$ in $H=U_5(k)$. The old grades $C_0,C_{1/2}$ have sizes $(3,0)$ or $(1,2)$. Add the weights $\pm u$, $0<u<1/2$. The edge type is the inflation of
$\bar\alpha\boxtimes R(C_0)\boxtimes R(C_{1/2})$, with bar denoting reduction of the character. In the triangular alcove the fixed node is $x_2=0$ in the first case and $x_1=1/2$ in the second. Adding a missing node gives a rank-two system of type $B_2$ or $A_1\times A_1$. In each, the longest element acts by minus identity about the endpoint. Its product with the fixed-node reflection fixes the old coordinate and acts on $u$ by $-u$ or $1-u$. The added pair can be interchanged, with uniformizer rescaling at the half endpoint, identically on the old space. This preserves the linear character since $\bar\alpha^{-c}=\bar\alpha$.

At endpoint $e$ the varying finite induction is from $GL_1(l)\times U_m(q)$ to $U_{m+2}(q)$ with $m=|C_e|$. Twist by $\theta_i^{-1}\circ\det$, killing the line character since the determinant there is $a/a^q$. Transitivity of torus induction gives a hyperbolic pair with trivial character and the translated old anisotropic lines. The dual eigenvalue 1 has multiplicity $b=2+[\theta_i\in C_e]$, the others are distinct and different from 1. By [Lusztig, Characters of reductive groups over a finite field, 4.23](https://press.princeton.edu/books/paperback/9780691083513/characters-of-reductive-groups-over-a-finite-field), Jordan decomposition for connected center carries the scalar products with this torus character up to common sign and scales degrees by a common factor. The centralizer is $U_b$ times unitary lines. Its torus is maximally split in $U_b$. Thus compare Borel induction of 1 there. The isotropic lines are doubly transitive by Witt extension, of cardinality $q+1$ or $q^3+1$, giving constants and one complementary irreducible. Positivity fixes the common sign. The larger-to-smaller ratio is therefore $q$ for absence and $q^3$ for presence. This uses the ordinary connected-center type A results also in characteristic two. Even $U_2(2)$ causes no exception. Its degree-one cuspidal has nontrivial restriction to the Borel radical.

## 3. From affine data to a divisor

Here are the checks for [Ohara, A comparison of endomorphism algebras](https://arxiv.org/pdf/2301.09182), using the numbering of the linked text ([publication](https://doi.org/10.1016/j.jalgebra.2024.07.002)).

1. [§5, pp. 18–20](https://arxiv.org/pdf/2301.09182#page=19) requires irreducible affine system and, in the nontrivial case, more than one omitted node. Both hold. The two products above are exactly $v[a,J_{\rm node}]$ in the type stabilizer. The $p_a$ there are degree ratios, with no additional square or power of the residue degree. Both exceed 1. Thus both reflections occur in the Morris group. There is no wall between them and their product translates by one. The rank-one root evaluates to 2 on its coroot generator, so the second case in [(5.6), pp. 23–24](https://arxiv.org/pdf/2301.09182#page=23) applies. The nearest parallel reflection gives the other endpoint, hence $\{p_a,p'_a\}=\{q^3,q\}$.
2. [Assumptions 7.1 and 7.3](https://arxiv.org/pdf/2301.09182#page=34) hold. $H^1=H$ in the notation for the kernel of unramified characters, since $H$ has no nontrivial rational character. The full facet stabilizer was checked above. The Levi parahoric is $\mathcal O_L^\times$ times the old vertex group. Its enlarged stabilizer replaces units by $L^\times$. Extension by $\alpha$ restricts with multiplicity one. Inducing in $M$ gives $\alpha\boxtimes\pi$, irreducible also on $M^1=\mathcal O_L^\times\times G$, verifying 6.1. These hypotheses do not impose odd residue characteristic.
3. [Theorem 7.15 and Remark 7.16](https://arxiv.org/pdf/2301.09182#page=43) identify the nonempty root systems, with opposite simple bases. [Theorem 7.17 and Corollary 7.19](https://arxiv.org/pdf/2301.09182#page=46) give in either orientation of the unequal pair
$$
 Q=\sqrt{q^3 q}=q^2,\qquad Q_*=\sqrt{q^3/q}=q .
$$
The equal-parameter alternatives in the corollary cannot be used here. For instance a fourth character absent from both lists would give $(q,q)$ and would require a fresh argument.
4. The generator before Ohara Proposition 6.4 is primitive in $(M_\sigma\cap M_\beta^1)/M^1$ for the relative root $\beta$. Here $M_\sigma=M$ since the linear character has no unramified self-twist, and $M_\beta=H$. Thus the lattice is $\mathbf Z$ via $v_L$. The rational norm takes valuation **two** on a base uniformizer, but that uniformizer itself generates the quotient. With $z=q^{-2s}$, the value of $|\cdot|_L^s$ there, the variable $X$ is $u_0 z^{\pm1}$ for $|u_0|=1$. The unitary zero base point and ordering in [Solleveld, Condition 3.2 and (3.4)–(3.8)](https://arxiv.org/pdf/2005.07899#page=18) allow that change of origin. In fact the reflection fixes such a base point, so the unramified shift is self-inverse.

In particular (3.7) gives the divisor on $\mathbf C^\times$ of
$$
 \prod_{\delta=\pm1}
 \frac{(1-X^\delta)(1+X^\delta)}
 {(1-q^{-2}X^\delta)(1+q^{-1}X^\delta)} .
$$
All four poles survive. Substituting $z^2$ for $X$ would put the outer pair at the Asai radii and ruin the proof. A pole radius in this calculation is measured in $z$, not in $q^{-s}$.

## 4. Which Plancherel comparison is needed?

Use complex coefficients. Write $\phi$ for the standard parameter of the actual $\pi$ over $L$ and $r$ for its semisimple Weil representation in WD conventions. In [Dat–Helm–Kurinczuk–Moss, §§7.1, 7.4, Proposition 7.6(2), pp. 32–33](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=32) the parameter in the formula is semisimple. The gamma identity immediately preceding the proposition allows omission of $N$ in the gamma factor, **not** in an isolated $L$-factor. With $\psi_L=\psi\circ\mathrm{Tr}_{L/k}$ their displayed product is
$$
 \gamma_L(s,\alpha\otimes r^\vee,\psi_L)
 \gamma_L(-s,\alpha^{-1}\otimes r,\psi_L)
 \gamma_k(2s,\mathrm{As}^-\alpha,\psi)
 \gamma_k(-2s,\mathrm{As}^-\alpha^{-1},\psi).
$$
Appendix C.4 defines $\mu=j^{-1}$ for the composition of opposite standard intertwiners. In particular these are poles of $\mu$, zeros of $j$. This characteristic-zero assertion is separate from banality hypotheses on integral families.

One can instead take [Chen–Zou, §2.4, Theorem 2.5.1(4) and Theorem 2.5.5](https://arxiv.org/pdf/2008.01771#page=5) directly. Here $n=3$ is odd, $\pi$ is on the quasi-split form and $\tau=\alpha$ is square-integrable modulo center on $GL_1(L)$. They specify the inverse composition with the Gan–Ichino measures and use **inverse additive characters** in the negative-argument factors. Replacing an additive character by its inverse multiplies a gamma factor by the determinant at $-1$, independent of $s$. Changing the two Haar measures also changes only a constant. Use equality of divisors, without asserting literal equality between differently normalized products. Either formulation works at 2. With the WD version one can even bypass semisimplification invariance here, since absence of an inertia line implies its absence on both relevant monodromy kernels.

For a line, $\mathrm{As}^+$ is restriction to $k^\times$ by transfer. Thus both minus factors use the unramified quadratic character. Their product up to a nonzero scalar is
$$
 \prod_{\delta=\pm1}\frac{1+z^\delta}{1+q^{-1}z^\delta}.
$$
Without $\alpha|_{I_L}$ in $r$, both other factors have trivial $L$-functions in numerator and denominator, so at most a Laurent monomial remains. This contradicts the outer poles. No tameness assumption on the unknown parameter was used.

Run all three tests. The map $l^\times\to l^1$ is onto, so three distinct inertia characters occur. They exhaust dimension three, each stable under $q^2$-Frobenius. The nilpotent operator preserves each line and vanishes. Conjugate duality matches each line only to itself by inertia. Every multiplicity-one line must therefore be conjugate orthogonal in this odd unitary parameter. For a character this says its value on the square of an outside Weil lift is 1, equivalently trivial restriction to $k^\times$. Indeed transfer sends the outside class to its square and the inside classes to conjugate products. Thus the unramified factor on each $\alpha_i$ is trivial. The symmetric multiplicity forms are unique over $\mathbf C$ up to change of basis. This proves membership for each candidate. As a cross-check the matching gamma pair now supplies
$\prod_{\delta=\pm1}(1-z^\delta)/(1-q^{-2}z^\delta)$
up to scalar. The negative inner poles and positive outer poles fix the remaining sign of the ordered coordinate. A negative unramified twist on a single line would move its outer pair and violate the pairing condition as well.

By [Mok, Theorem 2.5.1](https://arxiv.org/pdf/1206.0882#page=32) the bounded packet on the quasi-split group has character group dual to $\{\pm1\}^3/\langle(-1,-1,-1)\rangle$, so the four inequivalent candidates exhaust it. Packet cardinality alone would not have established membership.

## 5. A second proof at residue size 11

This route needs neither Ohara nor Solleveld nor any Plancherel identity. It suffices to do it for the induction at $K$. The argument also applies to the other candidates in odd residue characteristic. It uses the ordinary tempered endoscopic identities for quasi-split unitary groups.

**Reducibility.** Use [Lust–Stevens, §4, (5.1) and the equality just below it](https://arxiv.org/pdf/1611.08421#page=11), [§7.7](https://arxiv.org/pdf/1611.08421#page=23) and [§8, p. 25](https://arxiv.org/pdf/1611.08421#page=25) ([published paper](https://doi.org/10.1112/plms.12340)). Their $q$ is our $q^2$. The two conjugate-self-dual extensions of the testing residue character are $\alpha_i$ and its unramified quadratic twist. For the corresponding degree-one self-dual polynomial the multiplicities in the two finite semisimple classes are 1 and 0 in some order, hence the triangular-number indices $m_Q$ are 1 and 0. Equivalently the finite exponents relative to $q^2$ are $3/2,1/2$. Their unordered pair of nonnegative reducibility points is
$$
 \left\{(3/2+1/2)/2,\ |3/2-1/2|/2\right\}=\{1,1/2\}.
$$
This is the equality for the two twists, stronger than the necessary condition on real parts in (5.1) alone. The exceptional even special orthogonal case does not intervene. No packet prediction from their §9 is used. Take the twist $\rho$ giving 1.

**Why a tempered derivative is available.** Let $P$ be the line parabolic and $I=i_P^H(\rho|\cdot|_L\boxtimes\pi)$, normalized. The geometric lemma gives exactly the two terms $\rho|\cdot|_L^{\pm1}\boxtimes\pi$ in the semisimplified normalized $P$-Jacquet module. Indeed the line and opposite line give these terms and the remaining orbit takes a proper Jacquet module of the supercuspidal. For the plane parabolic and the minimal parabolic there is no conjugate of the inducing Levi inside their Levis (the plane Levi has absolute derived type $A_1\times A_1$ versus $A_2$). Thus those Jacquet modules vanish. See also [Atobe et al., Appendix C.1, Theorem C.1.1](https://arxiv.org/pdf/2410.13504#page=165).

Each constituent has nonzero proper Jacquet module, since a supercuspidal cannot occur as a subquotient of proper induction. Exactness and reducibility force length two with one line-Levi term each. An irreducible submodule $\sigma$ has the positive exponent by normalized Frobenius reciprocity. The split center in the line Levi contracts the upper radical when $|a|_L<1$, and the exponent there has absolute value $|a|_L<1$. The other proper Jacquet modules vanish and the group center is compact. Casselman's square-integrability criterion therefore gives a discrete series with $D_{\rho|\cdot|}(\sigma)=\pi$. Choosing a quotient instead would reverse this crucial inequality.

**Recovering the line.** Let $\Phi$ be the tempered parameter of $\sigma$. Use [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin, Appendix C, Hypothesis C.0.1 and Lemma C.3.1, pp. 164, 170–171](https://arxiv.org/pdf/2410.13504#page=170). The input for the stable-sum argument is tempered twisted transfer (ECR1), here [Mok, Theorem 3.2.1 and Theorem 7.1.1](https://arxiv.org/pdf/1206.0882). In the lemma $x=1$, $d_{\rho}=1$, $\rho$ unitary conjugate-self-dual. If the multiplicity $k'$ of $\rho\boxtimes S_3$ were zero, the first derivative would vanish. Hence $k'=1$ by dimension five. The lemma gives
$$
 D_{\rho|\cdot|}\left(\sum_{\sigma'\in\Pi_\Phi}\sigma'\right)
 =e\sum_{\pi'\in\Pi_{\Phi_0}}\pi',\quad
 \Phi_0=\Phi-\rho\boxtimes S_3+\rho\boxtimes S_1,\quad e\in\{0,1\}.
$$
Positivity in the Grothendieck group forces $e=1$ and $\pi\in\Pi_{\Phi_0}$. This avoids any individual component-character calculation. Alternatively apply [Theorem C.4.3](https://arxiv.org/pdf/2410.13504#page=174) after noting that a wrong-parity $S_3$ would require two copies, impossible in dimension five. Since $S_3$ is orthogonal, $\rho$ is conjugate orthogonal and equals $\alpha_i$. Repeat for each $i$. This proves the desired parameter by a second route. The derivative source cited here is the linked preprint, with the stated tempered-transfer hypothesis. The main proof does not depend on it.

## 6. Genericity and level counts

In the finite upper unipotent $N_f$ the last column is $(x,y,1)$ with $\mathrm{Tr}x=-y\bar y$. Its center $Z_f$ has $y=0$. For nonzero $y$ the commutator $\bar y' y-\bar y y'$ runs over the trace-zero line, so an irreducible with nontrivial central character vanishes off the center in character values and has degree $q$ by orthogonality. Cuspidality excludes the trivial $N_f$-character, and diagonal conjugation is transitive on nonzero characters of the quotient $l$. Thus $\dim R(C)^{Z_f}=m(q^2-1)$ with $m\equiv1\bmod q$ by reduction of $d$ modulo $q$. Since $d<q(q^2-1)$, $m=1$. Extend a nontrivial character via $y$ to the upper unipotent over $k$. Integrating a corresponding finite equivariant functional against the inverse character over $(N\cap K)\backslash N$ gives a Whittaker functional, nonzero already on sections supported on $K$.

There is a useful converse check. In the tree every $J$-type vertex lies on an apartment containing the end fixed by $N$. Equivalently $G=BJ$ for the minimal parabolic $B$ by Iwasawa at the special rank-one vertex. In the standard apartment the long-root center of $N$ intersected with any such stabilizer surjects onto the finite upper unipotent of $U_2(q)$ by the odd-distance valuation calculation below (allow signed distance). Conjugating by $B$ preserves this center. Any Whittaker character kills it, while the inducing module has zero coinvariants by cuspidality. Mackey restriction to $N$ thus gives no functional on any of the three $J$ inductions. This supplies uniqueness directly. [Mok, Corollary 9.2.4(a)](https://arxiv.org/pdf/1206.0882#page=263) gives genericity of the trivial mark, or use Chen–Zou 2.5.1(6), 2.5.5 for uniqueness as well.

For a compact check at every level let $A(t),B(t)$ generate the dimensions at $K(n)$, starting with $t^1$, for the $K$ and any $J$ induction respectively. Then
$$
 A(t)=\frac{dt}{1-t}\left(1+\frac{(q^3+1)qt^2}{1-q^4t^2}\right)
 +\frac{(q^2-1)(q^3+1)qt^2}{(1-q^3t)(1-q^4t^2)},\qquad
 B(t)=\frac{(q-1)(q^3+1)t^2}{(1-t)(1-q^4t^2)}.
$$

Indeed write $x=-\lambda y\bar y+\delta z_0$ for an integral trace-one element and a unit generator $\delta$ of trace zero. Both exist by unramifiedness, including above 2. On the contracting ray at distance $j$ the upper bounds are $v(y)\ge\lceil j/2\rceil,\ v(z_0)\ge j$ by the lattice weights. At $K(n)$ both bounds are $n$. Lower and torus factors from elimination near the identity already lie in the vertex radical. For $j<n$ the entire kernel acts trivially at that vertex. For odd $j\ge n$ the scaled long-root coordinate surjects onto the finite unipotent. At $j=2r$ with $r\ge n$ both finite coordinates survive. These last two cases give zero. For $r<n\le2r$ only the center survives, giving $q^2-1$ per orbit of size $q^{2r-n}$ by the missing trace-zero digits (cross terms have valuation at least $2n$). The spheres at $2r>0$ and $2r+1$ have sizes $(q^3+1)q^{4r-3}$ and $(q^3+1)q^{4r}$ by alternating valencies. Summing gives the two series. In particular dropping the orbit divisor overcounts already at $n=3$.

## 7. Scope of the global application

In the [three-line setting, §6](https://github.com/jawest/langlands-atg/blob/ac2140efefb63d90b79d5e445537eff09a1755ef/research/reductive-reciprocity/FIELD-CUT-U3-INERT.md) take $F=\mathbf Q(\sqrt3)$, $E=\mathbf Q(\zeta_{12})$. The absolute discriminants $12,144$ give trivial relative discriminant. At the dyadic place of $F$ the residue field has size two and adjoining a primitive cube root is unramified quadratic. The Minkowski bound $18/\pi^2<2$ gives class number one for $E$. Thus on the norm-one torus the valuations at split pairs can be cleared by generators divided by their conjugates, and compatibility of compact characters amounts to cancellation on the norm-one units $\mu_{12}$ by Kronecker. Under embeddings 1 and 5 the pairs $(12,4),(8,16),(0,0)$ give exponents $8,4,0$ modulo 12, canceled by $4,8,0$. Reduction has order three on the generator, and $a/a^2$ is inversion on residue units. Hence the lines really are distinct locally.

Use the positive definite real forms, quasi-split finite forms and coherent pure-inner conventions. These exist, for example from the identity Hermitian form, since a unit determinant and its negative are norms at each inert unramified finite place. By [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13) the compact mark in decreasing order is $(+,-,+)$ at each real place. The middle indices are 2 and 1. Their product is $(-,-,+)$, trivial on the diagonal. The three global pullbacks are distinct conjugate orthogonal characters, hence give a generic elliptic parameter. By [Chen–Zou, Remark 2.5 and Theorem 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=12) spherical choices elsewhere contribute the identity and the required dyadic mark has multiplicity one. Its fixed dimensions are **0 and 9** at exponents one and two. This counts the finite multiplicity space with compact infinity type fixed.

In the [bounded one-place count, §4](https://github.com/jawest/langlands-atg/blob/ac2140efefb63d90b79d5e445537eff09a1755ef/research/reductive-reciprocity/FIELD-CUT-U3-LEVEL-AUDIT.md), specialize the choices to conductor at most one for the first-level term. For each surviving matching let $a$ be the common fiber size of local choices over a prescribed root-of-unity restriction, $B$ the blocks of equal restrictions and $h_D$ the number of class extensions per line. Different fibers are disjoint, and within one fiber the choices must be injective. Thus the distinct contribution is $d h_D^3\prod_B(a)_{|B|}$ for zero middle parity and zero otherwise, with falling factorials. Counting all higher-conductor choices in $a$ without a first-level cutoff would be unjustified. No assertion here covers repeated characters or arbitrary monodromy.

## 8. Reproduction and limits

The following standard Python checks the two series by coefficient multiplication against sphere counts. It tests finite degree divisibility, the smallest fields and the dyadic matching. The arithmetic checks cannot prove the type comparison or the endoscopic inputs. The reference numbers above refer to the linked texts. The finite Jordan decomposition, building theory and square-integrability criterion are used as standard theorems, without rechecking their original proofs.

~~~python
from math import prod

def sphere(q,n):
    d=(q-1)*(q*q-q+1)
    a,b,s=d,0,1
    for j in range(1,2*n):
        s*=q**3+1 if j==1 else (q if j%2==0 else q**3)
        if j<n:
            if j%2: b+=s*(q-1)
            else: a+=s*d
        elif j%2==0:
            size=q**(j-n)
            assert s%size==0
            a+=(q*q-1)*(s//size)
    return a,b

def coeff(n,*pairs):
    if n<0: return 0
    v=[1]+[0]*n
    for step,base in pairs:
        for j in range(step,n+1):
            v[j]+=base*v[j-step]
    return v[n]

for q in (2,3,4,5,7,8,9,11,16,23):
    d=(q-1)*(q*q-q+1)
    h=q**3+1
    for m in range(4):
        deg=prod(q**j-(-1)**j for j in range(1,m+1))//(q+1)**m
        flags=(q**(m+2)-(-1)**(m+2))*(q**(m+1)-(-1)**(m+1))//(q*q-1)
        for present in (0,1):
            if (present and not m) or (not present and m>=q+1): continue
            assert flags*deg%(1+q**(1+2*present))==0
    for n in range(1,13):
        w=(2,q**4)
        a=d*(1+h*q*coeff(n-3,(1,1),w))
        a+=(q*q-1)*h*q*coeff(n-2,(1,q**3),w)
        b=(q-1)*h*coeff(n-2,(1,1),w)
        assert (a,b)==sphere(q,n)
    if q in (2,3,11): print(q,[sphere(q,n) for n in (1,2,3)])
assert sphere(11,1)==(1110,0)
assert sphere(2,2)==(57,9) and sphere(2,3)==(489,9)
assert sphere(3,2)==(686,56) and sphere(3,3)==(19334,56)
pairs=[(12,4),(8,16),(0,0)]
assert [(-a-5*b)%12 for a,b in pairs]==[4,8,0]
assert [sorted(range(3),key=lambda j:pairs[j][i])[1]+1 for i in (0,1)]==[2,1]
~~~
