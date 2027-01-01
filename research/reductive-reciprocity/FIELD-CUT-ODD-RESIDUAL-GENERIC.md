# Residual colors and the two Whittaker normalizations at 11

## Principal invariants in tame unitary packets and a level of norm 22

**Conclusion for review.** In odd rank the generic member always has invariants under the kernel of hyperspecial reduction. In even rank the analogous assertion for the **unramified** Whittaker datum of that hyperspecial is false, already for two distinct lines in rank two. The generic member for a character inducing a nondegenerate **finite** Whittaker character on that lattice always works. These two normalizations differ in even rank.

We identify the exact set of visible labels, including twelve distinct colors. The bridge to the endoscopic correspondence is a test for irreducibility at exponent zero. It uses the unconditional reducibility calculation of Lust–Stevens and ordinary tempered induction. In particular, we do not invoke a comparison with a proposed regular supercuspidal correspondence, any large-residue-field transfer theorem, or any December input. The global application uses the generic classification with its usual dependencies.

## 1. Statement and sources

Let $k$ be a nonarchimedean local field of characteristic zero and residue size $q=11$, $L/k$ unramified quadratic, with conjugation $c$. Write $\varpi$ for a common uniformizer. Use the quasi-split unitary group $G=U(n)$, the stabilizer $K$ of a self-dual lattice and its reduction kernel $K_1$. Take a Witt basis of this lattice. Write $\omega$ for the unramified quadratic character of $k^\times$.

A color is a character $\alpha$ of $L^\times$ trivial on $1+\mathfrak p_L$ and restricting to $\omega^{n-1}$ on $k^\times$. Thus $\alpha(\varpi)=(-1)^{n-1}$, and its residue character factors through $x\mapsto x/x^q$ onto the order-12 norm-one group. In particular $\alpha^{-c}=\alpha$. Take the tempered parameter in standard restriction
$$
 \phi=\bigoplus_{\alpha\in C}m_\alpha\alpha,\qquad
 n=\sum_{\alpha\in C}m_\alpha,\qquad
 S=\{\alpha:m_\alpha\ \text{odd}\},\qquad d=|S|.
$$
All multiplicities are positive, and the Deligne factor is trivial. The sign of every line is $(-1)^{n-1}$ by evaluating on the square of a Frobenius lift. On the quasi-split space the label bits $u_\alpha$ satisfy
$$
 \sum_{\alpha\in S}u_\alpha=0\pmod2.
$$
Indeed the multiplicity groups are orthogonal and the scalar $-1$ has determinant $(-1)^{m_\alpha}$ on each. Use the label relative to $\mathfrak w_0$, the Whittaker datum unramified for $K$. In even rank its last simple coordinate on the trace-zero line in the hyperbolic plane has additive conductor $\mathcal O_k$ in a trace-zero unit basis. Here the conductor is the largest fractional ideal on which the character is trivial. Write $\mathfrak w_1$ for the datum inducing a nondegenerate character on the residue unipotent, with last conductor $\mathfrak p_k$ in even rank.

**Theorem.** The exact condition is
$$
 \boxed{\quad \pi(\phi,u)^{K_1}\ne0
 \quad\Longleftrightarrow\quad
 u_\alpha=n-1\bmod 2\quad(\alpha\in S).\quad} \tag{1}
$$
The other bits are free. There are $2^{|C|-d}$ visible members. In particular the $\mathfrak w_0$-generic member works exactly when $n$ is odd or $S$ is empty. For $\mathfrak w_1$ the generic member always works. The proof applies unchanged for odd residue characteristic with $d\le q+1$.

We use the following primary results. Section and theorem numbers follow the linked texts.

* [Deligne–Lusztig, *Representations of reductive groups over finite fields*, Ann. of Math. 103 (1976), §§6–8 and 10](https://annals.math.princeton.edu/1976/103-1/p03), specifically Thms. 6.8, 7.1, Prop. 7.4, Thm. 8.3 and Thm. 10.7(ii), equation (10.7.3). [Scan, p. 147](https://personal.utdallas.edu/~nxw170830/docs/SLC93/papers/1976%20-%20Deligne%2C%20Lusztig%20-%20Representations%20of%20Reductive%20Groups%20Over%20Finite%20Fields.pdf#page=45).
* [Moy–Prasad, *Jacquet functors and unrefined minimal K-types*, §6, Props. 6.6 and 6.8](https://www.e-periodica.ch/cntmng?pid=com-001%3A1996%3A71%3A%3A10#page=20) for depth-zero compact induction. We spell out the fixed-space separation below.
* [Lust–Stevens, *On depth zero L-packets for classical groups*, Proc. LMS](https://doi.org/10.1112/plms.12340) (LS), [§§2–4](https://arxiv.org/pdf/1611.08421#page=7), [§5 (5.1)](https://arxiv.org/pdf/1611.08421#page=11), [§7.7 and the unramified calculation in §8, pp. 23–25](https://arxiv.org/pdf/1611.08421#page=23). Their $q$ for the GL residue field in the unitary calculation is our $q^2$. We use neither assumption (A) following Remark 9.1 nor a count inferred from it.
* [Mok, Thm. 2.5.1](https://arxiv.org/pdf/1206.0882#page=32) and [Cor. 9.2.4](https://arxiv.org/pdf/1206.0882#page=263), with the precise tempered restriction rule in [Atobe, *On the uniqueness of generic representations in an L-packet*, Thm. 2.1(2)–(4), pp. 7–8](https://repository.kulib.kyoto-u.ac.jp/server/api/core/bitstreams/81c42aaa-2008-4c8b-a3f9-6e3fb6994eee/content#page=7) and [Chen–Zou, Representation Theory 25 (2021), Thm. 2.5.1(5)–(7)](https://arxiv.org/pdf/2008.01771#page=6). Changing data uses [Chen–Zou Prop. 7.3.1](https://arxiv.org/pdf/2008.01771#page=30), also [Gan–Ichino §2.4, p. 8](https://arxiv.org/pdf/1409.6824#page=8).

## 2. The distinct core by finite groups

Suppose $d>0$ and first work in dimension $d$. This has the same parity as $n$. Set $\phi_S=\bigoplus_{\alpha\in S}\alpha$. For each even-cardinality subset $B\subseteq S$ use the maximal parahoric with reductive quotient
$$
 \mathrm U_{d-|B|}(q)\times\mathrm U_{|B|}(q).
$$
Here $\mathrm U_j(q)$ denotes the finite unitary group over the quadratic residue extension. In LS §2 the quasi-split space has anisotropic contributions $(d\bmod2,0)$, and $N_2=|B|/2$. The vertex with $B=\varnothing$ is self-dual. For $d$ even the other endpoint $B=S$ is a different hyperspecial vertex class. The full stabilizers equal the connected parahorics in this unramified unitary case. In the lattice description they act on the two successive Hermitian quotients with connected unitary factors, with pro-unipotent kernel. Their normalizers are the same stabilizers, since an isometry normalizing the vertex cannot shift its periodic lattice function by a nonzero translation (its determinant has valuation zero).

For each factor with assigned set $A=S\setminus B$ or $B$, use a regular semisimple dual element with one eigenvalue for each of the residue characters in $A$. More precisely associate to $\alpha|_{\mathcal O_L^\times}$ the linear polynomial $Q_\alpha$ for $\mathrm{GL}_1(\mathbf F_{q^2})$ in LS §§3, 7.7. Under a single fixed duality for the cyclic residue group its root lies in $\mu_{q+1}$, by conjugate self-duality. Use those very roots on orthogonal unit lines in the finite dual group. This prescription avoids an inverse-character or power ambiguity in identifying a finite torus character with a GL color. It uses the dual polynomial of the **pulled-back** character. All roots are distinct.

The centralizer is the product of norm-one tori, elliptic since the torus has split rank zero. The rational Weyl stabilizer of the associated character is trivial. Nonsingularity follows as well, since every ratio of two different coordinates is nontrivial on the norm-one group (the root norm from the quadratic splitting field uses the surjection $x\mapsto x^{1-q}$). The signed Deligne–Lusztig character is an irreducible cuspidal $\sigma_A$ of degree
$$
 D_j(q)=\frac{\prod_{i=1}^j(q^i-(-1)^i)}{(q+1)^j},\qquad j=|A| .
$$
For $j=0$ take the trivial representation. For positive $j$ the representation occurs once in the finite Gelfand–Graev representation. Indeed the algebraic center is connected, and in (10.7.3) the regular dual class has a single torus pair up to conjugacy, with scalar product one by 6.8. The sign gives the positive degree. No abundance of regular elements in other tori is needed.

Inflate the product of the two cuspidals and compactly induce from this parahoric, obtaining $\pi_B$. These are irreducible depth-zero supercuspidals. We record the separation argument since the level is tied to one particular vertex. For distinct vertices $x,y$ put them in a common apartment. The image of $G_x\cap G_{y,0+}$ in the reductive quotient at $x$ contains the radical of a proper parabolic. Indeed take the affine roots vanishing at $x$ and positive at $y$. Their groups map onto the positive-weight root groups in the quotient for the direction $y-x$, and lie in $G_{y,0+}$. The quotient roots at a vertex here span the apartment, so that direction is noncentral. Equivalently this is the radical argument of Moy–Prasad §6. Cuspidality kills invariants under the intersection. By applying this to each double coset of compact induction, only a summand with the inducing vertex carried to the fixed vertex can contribute.

In particular the $\pi_B$ are distinct, since different vertex classes are separated and at a given class the product of finite representations recovers the assigned sets. For the self-dual $K$ in dimension $d$,
$$
 \pi_B^{K_1}=
 \begin{cases}
 \sigma_S & B=\varnothing,\\
 0 & B\ne\varnothing .
 \end{cases} \tag{2}
$$
The equality in the first case is as a representation of the reductive quotient. In dimension one the group is compact and the assertion follows directly.

## 3. Detecting the parameter without a regular-packet comparison

It remains to prove that these particular compact inductions lie in the proposed packet. Finite cuspidality and the cardinality of a candidate list would not imply this.

Fix $\alpha\in S$. In LS §7.7 the exponent $a_Q$ of a self-dual irreducible polynomial is $m_Q(m_Q+1)/2$. For $Q=Q_\alpha$ the two values $m_Q^{(1)},m_Q^{(2)}$ are $1,0$ in some order. The two self-dual unramified twists of this residue character are $\alpha$ and $\alpha'$ obtained by changing the uniformizer sign. LS Thm. 4.1 and the display in §8 following (5.1) give the unordered pair of nonnegative real reducibility points
$$
 \{s_{\pi_B}(\alpha),s_{\pi_B}(\alpha')\}
 =
 \left\{\frac{m_Q^{(1)}+m_Q^{(2)}+1}{2},
 \frac{|m_Q^{(1)}-m_Q^{(2)}|}{2}\right\}
 =\{1,1/2\}.
$$
This formula covers $X-1$ and $X+1$ in the unramified unitary case. In particular normalized induction of $\alpha\boxtimes\pi_B$ to $U(d+2)$ is **irreducible at exponent zero**. There is no need to decide which twist has point one.

Now let $\Phi$ be the actual tempered parameter of $\pi_B$. If $\alpha$ were absent as an irreducible Weil–Deligne summand, adjoining $\alpha\oplus\alpha$ would add a fresh orthogonal multiplicity group $O_2$. Indeed $\alpha$ has conjugate sign $(-1)^{d+1}$, the good sign in dimension $d+2$. Scalar $-1$ has determinant plus in this new group. Hence every old admissible character has two extensions, and both must occur in that normalized induction by the tempered restriction rule. This contradicts irreducibility. The argument detects the actual summand $\alpha\boxtimes S_{1,D}$, since a longer Deligne block would still leave the new generator free.

There are $d$ distinct forced lines in dimension $d$, so $\Phi=\phi_S$. In particular no hidden monodromy or unramified twist remains. There are $2^{d-1}$ even subsets and exactly $2^{d-1}$ quasi-split packet labels. Thus the list exhausts the packet. This argument only uses the reducibility calculation before LS §9 and the published tempered correspondence. It neither assumes a packet count for supercuspidals nor uses Ohara's bridge.

## 4. Which member is generic?

In the self-dual induction take the finite Whittaker functional from §2. Choose a nondegenerate character of the local upper unipotent $N$ which on $N\cap K$ inflates the corresponding finite character. Such extensions are obtained on the simple coordinates by additive extension. This gives $\mathfrak w_1$. The functional lifts to the compact induction. In the right translation model integrate the functional on $f(n)$ against the inverse character on $(N\cap K)\backslash N$. The support meets finitely many such cosets and a section supported on $K$ gives a nonzero value. Thus $\pi_\varnothing$ is the unique $\mathfrak w_1$-generic member.

In odd rank the Whittaker orbit is unique. In even rank the last simple coordinate scales by a norm under rational torus conjugacy. Norm valuations are even and norm units are all units. Going from conductor $\mathcal O_k$ to $\mathfrak p_k$ changes orbit, since it multiplies the additive parameter by an element of valuation $-1$. Earlier coordinates can be adjusted by adjacent torus ratios. The change of datum multiplies the value on the generator of a type $T$ by $(-1)^{\dim T}$. For the core every type is a line. Thus relative to $\mathfrak w_0$ the sole visible label in (2) is zero in odd dimension and **all ones** in positive even dimension. The latter has even sum as required. The argument does not assign the remaining individual labels to the intermediate vertices.

**Minimal counterexample.** Take $n=2$ and distinct residue characters of exponents $0,1$ on the order-12 norm-one group, pulled back by $x/x^{11}$ and both extended with uniformizer value $-1$. The two labels are $00,11$. Their self-dual principal dimensions are respectively $0,10$. The generic representation for the unramified datum belongs to the other hyperspecial class. Both are depth zero. This is why knowing depth preservation alone could not settle the question.

## 5. Restoring pairs

Remove pairs until the core is reached. For $d=0$ start with the trivial representation of $U(0)$ and an empty label. Restore one pair at a time by normalized induction from $\mathrm{GL}_1(L)\times U(j-2)$ to $U(j)$. The label on every previously present color is preserved. A new color of multiplicity two allows either bit. The datum $\mathfrak w_0$ restricts to the same convention in the middle Witt block.

Here is the fixed-space assertion needed even when the induction splits. Let $\tau$ be the old irreducible and $I=i_P^{U(j)}(\alpha\boxtimes\tau)$. Iwasawa decomposition and reduction give
$$
 I^{K_1}\simeq
 \mathrm{Ind}_{\bar P}^{\mathrm U_j(q)}
 (\bar\alpha\boxtimes\tau^{K_{1,j-2}}).
$$
Indeed the modulus is trivial on $P\cap K$, normality of $K_1$ forces the indicated values, and reduction of the integral parabolic is surjective. In particular an invisible old member has no visible extensions.

Conversely if the old member is visible, the induction is generated by its $K_1$-invariants. To see this choose a nonzero fixed inducing vector $v$ and use the section equal to $v$ in the opposite chart on $\bar N_P(\mathcal O_k)$ and zero elsewhere. The integral chart is the inverse image of the residue open cell. Right translation by $K_1$ changes the parabolic factor there by an element reducing to one. This section is fixed. A central split element of the Levi contracting the opposite radical produces indicators on a cofinal sequence of compact open subgroups with the same vector up to nonzero scalar. For any Levi translate of $v$, translate first by that Levi element and then contract. The resulting subgroups are again cofinal, so translation and subdivision give compactly supported chart sections with that value. Irreducibility of the inducing module spans all values. Translate the chart and use a finite compact open partition of the flag variety. This proves generation. Every irreducible quotient therefore has a nonzero fixed vector, and tempered induction is a direct sum here.

This proves (1), including the all-paired case. It also gives a check on dimensions without identifying each individual higher-rank degree. With $D_0=1$, the sum over the entire packet is
$$
 \sum_u\dim\pi(\phi,u)^{K_1}
 =D_d(q)\prod_{j=d+2,d+4,\ldots,n}
 \frac{(q^j-(-1)^j)(q^{j-1}-(-1)^{j-1})}{q^2-1}.
$$
The factor counts isotropic lines. The count follows by taking the number $Z_j$ of vectors of norm zero including zero in a diagonal model, using $Z_1=1$, $Z_j=Z_{j-1}+(q+1)(q^{2j-2}-Z_{j-1})$, and dividing $Z_j-1$ by $q^2-1$. Each extended label has a unique restriction, and the multiplicities in the induction formula are one.

## 6. The endpoint $d=12$

In the full residual case the dual polynomial is $X^{12}-1$ over $\mathbf F_{121}$. Its derivative is $12X^{11}$, nonzero at every root. There is a regular dual element even though every available color is used. Its centralizer is a torus. Multiplication by a nontrivial scalar permuting the full set does not centralize this element in $\mathrm{GL}_{12}$, the relevant dual group. A projective centralizer would be the wrong test. The order of the Weyl group is divisible by 11, but neither general position in Deligne–Lusztig theory nor the LS odd-characteristic computation asks for its invertibility in the residue field. The coefficients here have characteristic zero.

The auxiliary induction tests in §3 go up to $U(14)$, without a need for fourteen distinct colors. No argument requires a bound on rank relative to $p$, the existence of a thirteenth color, or a depth-preservation theorem. At rank twelve with all colors distinct there are 2048 quasi-split members, precisely one visible at the stated lattice. Its $\mathfrak w_0$ label is all ones and its degree is $D_{12}(11)$. In arbitrary rank the residual cardinality is still at most twelve.

## 7. Global consequence at norm 22

Use the conventions of [Level 26 §§1, 5](https://github.com/jawest/langlands-atg/blob/9b4f20edb68d0aa2197c405faaae1f22cd99bc55/research/reductive-reciprocity/FIELD-CUT-LEVEL-26.md) and [23 Referee §§2–3](https://github.com/jawest/langlands-atg/blob/9b4f20edb68d0aa2197c405faaae1f22cd99bc55/research/reductive-reciprocity/FIELD-CUT-23-REFEREE.md). Let $F=\mathbf Q(\sqrt3)$, $E=F(i)$ and $G=U(I_n)$. Fix $v\mid2$ and either prime $w\mid11$ of $F$. Both are unramified inert in $E/F$. Indeed $E$ has absolute discriminant $144=12^2$, the dyadic residue extension comes from $\zeta_3$, and 3 is a square modulo 11 whereas $-1$ is not. Reduction at $w$ identifies $\mu_{12}$ with the norm-one residue group because 11 is prime to 12 and Frobenius acts by inversion.

**Corollary.** Under the generic global packet theorem, every matching of the two shifted compact weights has an actual cuspidal line tensor with invariants at the standard first principal level $vw$ and hyperspecial elsewhere, in every rank. The norm 22 is minimal among squarefree ideals serving all ranks with tame line characters on the support and unramified lines elsewhere.

Here are details isolating the sign correction. Add $\rho_n$ to the compact weights to get decreasing $A,B$, with embeddings $1,5$ on $\zeta_{12}$. For a matching $p$ let
$$
 d_j=j+p(j)\bmod2,\qquad b=(n-1)\bmod 2,\qquad
 r_j=-A_j-5B_{p(j)}\bmod12 .
$$
The required sum of finite bits is $d_j+b$. In fact [Atobe Thm. A.4](https://arxiv.org/pdf/1610.07794#page=45) gives alternating compact signs. In even rank use [Chen–Zou §3.5, Case U0](https://ems.press/content/serial-article-files/51452?nt=1#page=19) with $\delta=i$ and the trace additive character scaled by $(2\sqrt3)^{-1}$. This inverse different gives conductor $\mathcal O$ at finite places, and the last coordinate $ix$ has half-trace functional $-x$, primitive also at two. The earlier coordinates can be scaled by adjacent torus ratios. The two real scalings have opposite signs with the same orientation of $i$, giving the offset $b$ in even rank. Odd rank has one orbit. The hyperbolic model at finite inert places comes from pairing diagonal units using surjectivity of the unramified unit norm and integral trace. The unramified convention selects the spherical member off the level.

At $v$ assign a single residue color per bit class of $d_j$, different between classes. Its residue norm-one group has order three. Both classes have even size in even rank since $\sum d_j=0$ modulo two. In odd rank the ones class has even size. Thus the dyadic parameter is entirely paired apart from the possible single leftover, and admits the label $d_j$. The generation proof of §5 from rank zero or one applies at two, since it uses no odd-characteristic finite cuspidal input. At $w$ supply the unique residue character complementing the contribution at $v$ to $r_j$ on $\mu_{12}$. Choose the **constant bit $b$** there, regardless of color collisions. This is admissible and visible by (1). The sum is the required $d_j+b$. In particular in even rank the use of the opposite generic member at 11 is intentional.

For completeness, the torus extension has no additional unit obstruction. Both fields have class number one by the Minkowski bounds $\sqrt{12}/2$ and $18/\pi^2$. A norm-one fractional ideal is $J/J^c$ by the split valuations, so a generator of $J$ removes it by a rational point of $U(1)$. The integral rational points are exactly $\mu_{12}$ by Kronecker. For odd rank pull the torus characters back by $x/x^c$. For even rank first subtract $23/2,5/2$ from the two lists and restore the finite-unramified character of angular integers $23,5$. This changes the residual condition by $24$. The character exists since the phases on $\zeta_{12},1+\zeta_{12}$ are both trivial by $23+5\cdot5=48$. These units generate since $N(1+\zeta_{12})=2+\sqrt3$ generates the totally positive base units. Define the finite part by inverse infinity evaluation on ideal generators. Its base restriction is the quadratic character by the real signs and class number one. All inert uniformizer values are therefore as prescribed.

The first weights distinguish the global lines. [Chen–Zou Thm. 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=12) and [Remark 5.5](https://ems.press/content/serial-article-files/51452?nt=1#page=25) give occurrence once. Definiteness implies cuspidality. This application uses their classification dependencies. It involves no assertion about all automorphic parameters.

For minimality already take rank three, a matching with nonzero $d_j$ vector, and all $r_j=0$. Choose the second list first, then choose the first entries in the required residue progressions separated by large multiples of 12. Below 22 the only prime norms are $2,3,11,13$ and the only squarefree support with two primes is $2\cdot3$. The split place over 13 cannot correct the signs. At a single inert place the reduction of $\mu_{12}$ surjects onto the norm-one residue group of order $3,4,12$ respectively. Thus all colors are equal. At $2\cdot3$ the two possible contributions have coprime orders three and four, forcing both trivial separately. Scalar inert blocks admit only zero bits in odd rank, a contradiction.

This last lower bound is for line characters of at most tame conductor on the squarefree support and unramified off it, as in the construction. It does not assert that arbitrary wild inducing data can be excluded by a conductor comparison in all packets. Dropping the pairing condition at 11 is precisely what evades the restricted norm-26 obstruction.

## 8. Reproducible controls

The following checks the maximal finite torus, integral degrees, the full core count, a label with restored pairs and the obstruction to a smaller squarefree tame support. It does not compute a local Langlands correspondence by enumeration.

~~~python
from itertools import product
from math import prod, factorial
q = 11
# F_121 = F_11[i], i^2 = -1
def mul(x,y):
    a,b=x
    c,d=y
    return ((a*c-b*d)%q,(a*d+b*c)%q)
def power(x,n):
    z=(1,0)
    for _ in range(n):
        z=mul(z,x)
    return z
U={x for x in product(range(q),repeat=2) if power(x,12)==(1,0)}
assert len(U)==12 and factorial(12)%11==0
assert all(power(x,11)==(x[0],-x[1]%q) for x in U)
def degree(d):
    a=prod(q**i-(-1)**i for i in range(1,d+1))
    assert a%12**d==0
    return a//12**d
assert (degree(2),degree(3))==(10,1110)
for d in range(1,13):
    assert degree(d)>0
    assert sum(sum(x)%2==0 for x in product(range(2),repeat=d))==2**(d-1)
def visible(mult):
    S=[i for i,m in enumerate(mult) if m%2]
    b=(sum(mult)-1)%2
    return [x for x in product(range(2),repeat=len(mult))
            if sum(x[i] for i in S)%2==0 and all(x[i]==b for i in S)]
assert visible([1]*12)==[(1,)*12]
assert visible([1,1,2])==[(1,1,0),(1,1,1)]
assert visible([1,1,1,2])==[(0,0,0,0),(0,0,0,1)]
assert len(visible([2,2,2]))==8
assert {(4*a+3*b)%12 for a in range(3) for b in range(4)}==set(range(12))
print("controls passed",degree(12))
~~~
