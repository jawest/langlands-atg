# Individual multiplicities under restriction to special unitary groups

## An orbit formula, a missing central summand in degree eight, and a self-twist in degree two

The multiplicity in question is the number of copies of one irreducible adelic representation in the automorphic Hilbert space. A count of upstairs packet labels gives this number only after three checks. One must exhaust the relevant twist orbits, take the actual self-twist invariants within each orbit, and cover the desired central space. The second and third checks can both change the answer.

The argument below is independent of a packet classification. It gives a compact-quotient version of the restriction formalism for central morphisms, including noninjective ones. The two arithmetic tests are unconditional. In the second test an entire family of individual multiplicities is calculated twice, by a self-twist and directly from a quaternion order.

Background at revision feb490b includes [Central U3 §2](https://github.com/jawest/langlands-atg/blob/feb490bf1947080df9eff6c747f6b2393a2a9ef4/research/reductive-reciprocity/FIELD-CUT-CENTRAL-U3.md), [Even Referee §2](https://github.com/jawest/langlands-atg/blob/feb490bf1947080df9eff6c747f6b2393a2a9ef4/research/reductive-reciprocity/FIELD-CUT-SU-EVEN-REFEREE.md), [Other Fields §4](https://github.com/jawest/langlands-atg/blob/feb490bf1947080df9eff6c747f6b2393a2a9ef4/research/reductive-reciprocity/FIELD-CUT-SU-OTHER-FIELDS.md) and [Prior §§3–5](https://github.com/jawest/langlands-atg/blob/feb490bf1947080df9eff6c747f6b2393a2a9ef4/research/reductive-reciprocity/FIELD-CUT-SU-PRIOR.md). The following derivation also explains why an everywhere local determinant twist and an automorphic one play different roles.

## 1. Fourier restriction on a compact quotient

Let $f:H\to G$ be a morphism of connected reductive groups over a number field inducing a central isogeny on derived groups. Assume both automorphic quotients compact, write $[J]=J(F)\backslash J(\mathbb A)$ with invariant probability, and put
$$
 D=G(\mathbb A),\quad \Gamma=G(F),\quad U=f(H(\mathbb A)),\quad
 B=D/(\Gamma U),\quad X=\widehat B,\quad
 \Delta=H(F)\backslash f^{-1}(\Gamma).
$$
Inverse images are taken on adèles. Then $B$ is compact abelian. Indeed commutators lift through the simply connected cover of the derived group (lift the two elements geometrically in the adjoint quotient and take the commutator, independent of central choices and rational by descent). This commutator morphism works adelically. Also $\Gamma U$ is closed by compactness of the image of $[H]$ in $[G]$. Elements of $f^{-1}(\Gamma)$ normalize $H(F)$ since their adjoint action comes from a rational point under the isomorphism on adjoint groups. Thus $\Delta$ is a compact group, the closed fibre over the identity coset in $[H]$. It acts by left translation, commuting with the right action.

Write $V_\pi$ for the **entire isotypic summand** of an occurring $\pi$ upstairs. Let $M_\chi$ be multiplication by $\chi$ pulled back from $B$, and $S_\pi=\{\chi\in X:\pi\otimes\chi\simeq\pi\}$. Then
$$
 \boxed{\displaystyle
 L^2([H])^\Delta\simeq
 \widehat{\bigoplus}_{\pi\bmod X}
 (V_\pi)^{M(S_\pi)}\big|_{H(\mathbb A)} .}                 \tag{1}
$$
In particular for an inclusion the left side is all of $L^2([H])$. No power principle, global section, local multiplicity-one hypothesis or quasi-split assumption is required.

The technical input is finiteness of $S_\pi$. A self-twist is trivial on $Z_G(\mathbb A)$ by central character, so [Labesse–Schwermer, Lemmas 4.1.1–2 and 5.1.1](https://arxiv.org/pdf/1812.03033v2#page=10) apply. In brief the exponent is locally bounded by the scalar-times-image quotient, with finite local quotient in characteristic zero. At all good spherical places a self-twist is unramified. Hence all stabilizing characters kill a common open subgroup modulo the center and the image, giving finiteness by compactness. The abstract proof only needs these finite stabilizers, compact quotients with the stated group properties, a discrete finite-multiplicity spectrum, and the density and finite Fourier properties proved next.

**Proof of (1).** Take continuous vectors in the algebraic spectral sum, fixed at some compact open finite level, with a single central character each. These are uniformly dense in continuous functions. Indeed right convolution by a continuous compactly supported approximate identity with a finite level on both sides smooths uniformly on the compact quotient. For a fixed kernel the periodized integral kernel is bounded on the compact square, by discreteness and compact representatives, so the operator maps $L^2$ continuously to continuous functions in sup norm. Approximate the input in $L^2$ by finite spectral sums and convolve. This works also at noncompact real groups. Discreteness here follows as usual from compactness of these convolution operators on $L^2$ and the reductive spectral decomposition.

For such vectors $u,v$ put
$$
 P(d)=\int_{[H]}u(f(h)d)\overline{v(f(h)d)}\,dh.
$$
Left multiplication by $U$ makes a right change of variable, and left multiplication by $\Gamma$ acts by rational conjugation on $H$, preserving probability. Thus $P$ lives on $B$. Its average is the upstairs inner product by right invariance. It is invariant by a common open finite level. Under the image of the connected real center it transforms by the ratio of the central characters. Together these subgroups have open image in $B$, since the real derived directions are already covered by $f$. Compactness gives finite index. Hence the Fourier series is finite, even when $B$ is infinite. With inner product linear in the first variable its coefficient at $\chi$ is $\langle u,M_\chi v\rangle$. For ordinary pullback $R$ we obtain
$$
          \langle Ru,Rv\rangle=\sum_{\chi\in X}\langle u,M_\chi v\rangle .
                                                               \tag{2}
$$
Twisted copies have identical restrictions, and different orbits give orthogonal images. Within $V_\pi$ the right side is the form of $|S_\pi|$ times the orthogonal projection onto the multiplier invariants. This extends restriction boundedly on each summand. On the invariants divide restriction by $\sqrt{|S_\pi|}$ for an isometry. Finally the compact image of $[H]$ is homeomorphic to $\Delta\backslash[H]$. Continuous functions there extend to $[G]$ by Tietze and the uniform approximation above applies. This proves density and (1). There is no evaluation of arbitrary measurable representatives on a null set.

For an irreducible $\sigma$ the contribution of an orbit is
$$
 \dim\mathrm{Hom}_{H(\mathbb A)}(\sigma,V_\pi)^{M(S_\pi)}
 =\frac1{|S_\pi|}\sum_{\chi\in S_\pi}
 \mathrm{tr}\left(M_\chi\mid\mathrm{Hom}_{H(\mathbb A)}(\sigma,V_\pi)\right) . \tag{3}
$$
Use the trace expression when the Hom space is finite dimensional, and the invariant dimension otherwise. Actual multiplication fixes the normalization, including the action on any upstairs multiplicity space. Abstractly rescaling a local intertwiner can reverse the answer.

For comparison, [Labesse–Schwermer §§5.1–5.5](https://arxiv.org/pdf/1812.03033v2#page=10) induce the central-character fibre from $Z_G(\mathbb A)\Gamma U$ to $D$. Equation (2) gives the norm on the generating fibre directly. Their Theorem 5.4.1 assumes an injection and quasi-split generic hypotheses. Their Remarks 5.3.5 already distinguish nonautomorphic twists. Neither that theorem nor a conjectural parameter multiplicity law is used here.

## 2. Exactly what fixing the center does

Take $G=U(V)$ for a definite Hermitian space of dimension $n$ over a CM pair $E/F$, $H=SU(V)$, $T=U(1)$ and $C=T[n]$. Now $B=[T]$ via determinant, with section $s$ on an orthogonal coordinate. The center is scalar $T$ and maps by the $n$th power. Put $C_0=\mathrm{im}(C(\mathbb A)\to B)$.

There is a unitary action of $B[n]$ commuting with $H(\mathbb A)$ on the downstairs spectrum. Represent $b$ by $z\in T(\mathbb A)$ with $z^n=a\in T(F)$. On functions it is
$$
       (L_b u)(h)=u(s(a)^{-1}zh).
$$
The translating element normalizes $H(F)$ and changing $z$ by a rational scalar changes it by a rational element of $H$. On $C_0$ this is the central action. Restriction from upstairs central character $\Omega$ lands precisely, after taking the closed span, in the $\Omega|_{B[n]}$ eigenspace. Indeed the formula follows from rational left invariance. Conversely an eigenfunction extends on the scalar saturation of the fibre by $u(zh)=\Omega(z)u(h)$, with consistency exactly the displayed law. For continuous vectors use compactness, Tietze and central averaging, then uniform approximation and central projection. Equation (2) now applies with $X$ replaced by $\widehat{B/B^n}$.

For a prescribed downstairs central character $\zeta$ trivial on $C(F)$, sum this fixed-center formula over extensions of $\zeta$ to $B[n]$, choosing one extension to $B$ of each. Character extension holds for closed subgroups of compact abelian groups. Two upstairs choices giving the same character on $B[n]$ differ by an $n$th power of a character, by factoring through $B^n$ and extending. The precise defect is
$$
 B[n]/C_0\simeq (T(F)\cap T(\mathbb A)^n)/T(F)^n,\qquad b\mapsto z^n .
$$
In particular one fixed extension always suffices if this quotient vanishes. For odd $n$ apply Chebotarev over $E$ to each prime power dividing $n$. Every splitting-group element fixes a root, so no nonidentity translation survives over the cyclotomic field. The remaining group is cyclic, whose generator fixes a root. Combine coprime powers and use positivity of the norm. For even $n$ this reasoning can fail.

### An actual missing eigenspace

Let $F=\mathbf Q$, $E=\mathbf Q(\sqrt{-17})$, $n=8$ and $\alpha=(1+\sqrt{-17})/3$, of norm two. Then $a=16/\alpha^8$ belongs to $T(\mathbf Q)$ and is everywhere locally an eighth power in $T$, but is no such global power. Indeed seek a local eighth root of 16 of norm two and divide by $\alpha$.

* At 2 the field is $\mathbf Q_2(i)$ since 17 is a square there. Use $1+i$.
* For odd $p\equiv1,7\bmod8$ use a base square root of 2, including at 17. For $p\equiv3\bmod8$ use $1+i$ in the unramified quadratic field. For $p\equiv5\bmod8$ use $\sqrt{-2}$ in that field, of norm two. These latter prescriptions concern inert places.
* At any split place choose a base eighth root $r$ of 16 and use $(r,2/r)$. Such a root exists since one of $2,-2,-1$ is square, using $1+i$ in the last case. At infinity take $\sqrt2$.

The choices are integral units almost everywhere. Globally all roots are $\sqrt2\,\mu_8$, none in $E$. The defect has order exactly two. Indeed over $E$ any everywhere local eighth power determines a cocycle on $\mathrm{Gal}(E(\mu_8)/E)=(\mathbf Z/8)^\times$ with values in $\mathbf Z/8$, locally a coboundary on every cyclic subgroup by the same translation argument. Subtract a coboundary to kill its value on $-1$. The value on 5 then lies in $4\mathbf Z/8$, giving at most two classes. The map from the norm-one defect is injective by positivity.

Both eigenvalues genuinely occur with trivial downstairs center. On $[H]/C(\mathbb A)$ the defect involution acts freely, since a fixed point would put $s(a)^{-1}z$ in $H(F)C(\mathbb A)$ and force $b\in C_0$ by rationality of the scalar after removing that central element. A bump function on an open set disjoint from its translate gives nonzero even and odd functions. Thus fixing just trivial upstairs center misses an entire nonzero summand, even at trivial downstairs center. This is a statement about copies, without asserting disjoint irreducible supports for the two eigenspaces.

## 3. A definite SU(2) calculation with a nontrivial projector

Here is a small example where ignoring the projector would make a false positive prediction. The construction uses neither global Jacquet–Langlands nor the local Langlands correspondence.

Let $E=\mathbf Q(i)$, $D=E+E\varpi$ with $\varpi^2=-3$ and $\varpi x=\bar x\varpi$. The reduced norm is $|x|^2+3|y|^2$ on $x+y\varpi$. Let $G=U(\langle1,3\rangle)$ and $H=SU(\langle1,3\rangle)$. Using $D$ as a right $E$-space, left multiplication by $d$ followed by right multiplication by $e^{-1}$ gives
$$
 G=\{(d,e)\in D^\times\times E^\times:\mathrm{Nrd}d=N e\}/\mathbf G_m,
 \qquad \det(d,e)=\bar e/e,\qquad H=D^1.
$$
The scalar quotient is diagonal. This follows from norm preservation by polarization, kernel the diagonal scalars and equality of dimensions over an algebraic closure. Hilbert 90 gives the same quotient on field points.

### The two class numbers

Put $\zeta=(-1+\varpi)/2$ and $\mathcal O=\mathbf Z[\zeta]+i\mathbf Z[\zeta]$. This is an order since $i$ conjugates the Eisenstein integers. In these coordinates norm is the sum of the two Eisenstein norms. The covering radius squared of each hexagonal lattice is $1/3$ by the equilateral triangulation. Thus $\mathcal O$ is norm Euclidean on either side. Its units are $\langle\zeta,i\rangle$ of order 12. The trace pairing has absolute determinant 9 (two orthogonal binary blocks of determinant of absolute value 3). The algebra is division at 3 since $-3$ is not a norm from the unramified quadratic field, and the order there is $\mathbf Z_3[i]+\mathbf Z_3[i]\varpi$, the valuation ring by the norm formula. Elsewhere at finite primes the unimodular trace pairing gives maximality and the algebra splits (at odd primes other than 3 use the unramified norm or splitting, at 2 use $-3=2^2+(\sqrt{-7})^2$ in $\mathbf Q_2$).

Write $K^H_p=\mathcal O_p^1$ and $K_p$ for pairs of integral units in the above description of $G$. Every finite norm-one adèle generates a locally principal fractional right ideal, globally principal by Euclidean division after clearing denominators. Its generator has positive rational norm of valuation zero everywhere, hence norm one. Thus $H$ has one finite double coset at this level. Also $\det K_p=q(\mathcal O_{E,p}^\times)$ for $q(e)=\bar e/e$, by surjectivity of the unit reduced norm (at 3 use the unramified subfield). Hilbert 90 and Gaussian principality give
$T(\mathbb A_f)=T(\mathbf Q)\prod_p\det K_p$.
Lifting the rational determinant and the compact determinants reduces the class number of $G$ to that of $H$. The stabilizers are respectively $\mathcal O^\times$ and $(\mathcal O^\times\times\mu_4)/\{\pm1\}$, since a pair integral up to local scalars can be made integral everywhere by one rational scalar.

### The representation at 3

At 3 the center times $K_3$ is all of $G_3$ (indeed $K_3=G_3$ since $E_3$ is unramified and one can scale $e$ to a unit). Projecting a unit pair to $d$ modulo scalar units, and then modulo $1+\varpi^2\mathcal O_3$, gives the quotient
$$
 A\rtimes B_3=\mathbf F_9^+\rtimes(\mathbf F_9^\times/\mathbf F_3^\times).
$$
Here $1+x\varpi$ gives $x$, Teichmüller units split the reduction, and $b$ acts by $b/\bar b=b^{-2}$ on $x$. Thus $B_3$ acts through all fourth roots of unity in $\mathbf F_9$. The image of $H_3$ is $A\rtimes\{\pm1\}$ in action notation. Indeed the norm of $1+x\varpi$ can be corrected by a scalar in $1+3\mathbf Z_3$ and the norm-one residues act by the two signs.

Take a nontrivial additive character of $A$ killing $\mathbf F_3$, for example $x\mapsto\exp(2\pi i\,\mathrm{Tr}(ix)/3)$. Induce it to $A\rtimes B_3$, obtaining $V$ irreducible of degree four, as its four weights are distinct and transitively permuted. On $H_3$ it splits into two inequivalent degree-two representations $V_+,V_-$, the opposite pairs of weights. Define $V_+$ by the pair killing $\mathbf F_3$. The element $\zeta$ maps to a generator of this additive subfield, and $i$ acts by swapping opposite weights. Therefore
$$
 \dim V_+^{\mathcal O^\times}=1,\qquad
 \dim V_-^{\mathcal O^\times}=0.
$$
These are invariants under the rational units embedded at 3. The scalar center acts trivially on $V$. The two-class-number calculation now gives exactly one copy of the $G_3$-type $V$ at trivial infinity and level $\prod_{p\ne3}K_p$. Indeed functions at trivial infinity restrict to the left stabilizer invariant functions on the compact level group, so this is finite-group reciprocity. Consequently a unique irreducible automorphic $\pi$ supplies this type, with multiplicity one and one-dimensional fixed lines away from 3. Its central character is trivial since central finite idèles reduce to integral ones by Gaussian principality on the norm-one torus (split valuations can be removed by $q$ of a generator).

### The self-twist and the individual multiplicities

Let $\omega$ be the quadratic idèle class character of $\mathbf Q(\sqrt{-3})/\mathbf Q$. The rule
$$
                    \eta(q(e))=\omega(N e)
$$
defines an automorphic quadratic character of $T$ by Hilbert 90. At $p\ne3$ it kills $\det K_p$, at infinity it is trivial, and at 3 it is the quadratic character of $B_3$ by residue norm. Twisting $V$ by this character preserves its induction from $A$. Uniqueness at the indicated level proves $\pi\otimes(\eta\circ\det)\simeq\pi$.

In fact $S_\pi=\{1,\eta\}$. Here are details also checking the dyadic level. At $p\ne3$ any $K_p$ character trivial on $K^H_p$ occurring in $\pi_p$ must be trivial. A nonzero vector on that line has nonzero pairing with some translate of the cyclic fixed vector. Hence the character kills $K_p\cap gK_pg^{-1}$ for that translate. This intersection maps onto $\det K_p$. In the split quaternion matrix algebra diagonalize the matrix of $g$ by left and right integral basis changes. For every unit $e$ the diagonal matrix $\mathrm{diag}(N e,1)$ in the left basis preserves both lattices and pairs with $e$ in the intersection. This argument works even when the basis changes themselves have no unitary lift. In particular the $K^H_p$-fixed space equals the $K_p$-fixed line, by compact abelian decomposition. Any self-twist thus kills these determinants. At 3 it is quadratic by the center, hence has at most two possibilities on $T_3$ (cyclic residue order four and pro-3 kernel). Infinity is connected. The determinant class-number calculation rules out any further character.

For every $p\ne3$ let $\sigma_p^0$ denote the irreducible $H_p$-module generated by the fixed line. It is irreducible since any commuting projection on the cyclic span preserves this unique line. For $p\equiv5\bmod12$ the field $E$ splits and $\eta_p$ is unramified quadratic on the determinant of $GL_2(\mathbf Q_p)$. Write $\sigma_p^1$ for the translate by determinant of valuation one. This is well-defined since integral units preserve the spherical span and squares act via scalars times $H_p$. These two representations are inequivalent. Indeed a local self-intertwiner normalized on the fixed vector has opposite eigenvalues on the two spans, and a second isomorphic copy would give a second fixed line. They exhaust the restriction since translates of the cyclic vector span.

For a finite set $P$ of these primes use $\sigma_p^1$ there and $\sigma_p^0$ at every other $p\ne3$, with trivial real factor and $V_\delta$ at 3, $\delta=\pm1$. Denote this individual tensor by $\sigma(P,\delta)$. Then
$$
          \boxed{\displaystyle m_H(\sigma(P,\delta))
              =\frac{1+\delta(-1)^{|P|}}{2}.}                  \tag{4}
$$

First take $P$ empty. The class number for $H$ and the two rational-unit dimensions give total multiplicities one and zero at the indicated level. To identify the actual positive tensor, use the restriction of the upstairs type. In the compact level model evaluation at the identity is a nonzero rational-unit invariant functional on $V$, thus nonzero on $V_+$ and zero on $V_-$. The $H$-spans have the stated factors by cyclicity of the local lines and irreducibility of the restricted product (commute first with each finite product and then use the dense finite tensors). This gives the claimed positive copy. Both choices occur abstractly inside $\pi|_H$, each once since the fixed space away from 3 with trivial infinity is exactly $V$. On these two spaces multiplication by $\eta\circ\det$ has opposite eigenvalues by the $B_3$ action interchanging the pairs. Identity evaluation fixes the positive sign on $V_+$. Thus (3) is essential.

For general $P$ translate at the marked primes upstairs. Each translation reverses the multiplier sign. For a separate proof that no other orbit changes the answer, choose for each marked $p$ a rational pair $(d,e)$ of common norm $p$. Gaussian principality gives $e$, and a right ideal of local norm $p$ at $p$ and unit elsewhere gives $d$ by Euclidean division. This rational element conjugates the downstairs automorphic quotient, preserving multiplicities. It changes the spherical member at $p$ to its companion, preserves the other spherical choices, and interchanges the two pairs at 3 since $p\equiv-1\bmod3$ is a nonsquare residue norm value for the quadratic character. Multiplying the conjugations proves (4) globally. For $p=5$ take $e=2+i$ and $d=2+i$ inside $D$. At $P=\varnothing,\{5\},\{5,17\}$ the ordered multiplicities are $(1,0),(0,1),(1,0)$.

The shape agrees with the order-two average of [Labesse–Langlands, *L-indistinguishability for SL(2)*, Proposition 7.3, p. 68](https://publications.ias.edu/sites/default/files/ll-ps.pdf#page=68). Their formulation uses torus packets and local pairings. The direct argument here specifies the sign by a rational unit computation and requires no identification of their packet labels. The fixed space under a level subgroup was used to certify a unique tensor and exclude competitors. In general its dimension alone would not do that.

## 4. Consequences for the earlier cycle counts

Here is the exact interface with the [odd cycle](https://github.com/jawest/langlands-atg/blob/feb490bf1947080df9eff6c747f6b2393a2a9ef4/research/reductive-reciprocity/FIELD-CUT-SU-ODD-CYCLE.md) and even tests. Suppose an upstairs list has at selected places finite sets $O_v$ of **distinct** markings obtained by local determinant twists of a member. Include every auxiliary place whose markings can vary. Suppose further that

1. the admitted words have upstairs multiplicity one, with admission given by a sum of labels equal to $t$ in a binary vector space,
2. each word contains the specified restricted tensor once abstractly,
3. no two different words are automorphic twists and no admitted word has a nontrivial automorphic self-twist.

Then a lower bound for that individual multiplicity is
$$
             [t]\prod_v \left(\sum_{b\in O_v}[b]\right)
$$
in the integral group algebra, where $[b][c]=[b+c]$ and $[t]$ before the product means coefficient extraction. Equality requires coverage of all contributing orbits in (1), or all relevant central eigenspaces in §2. This follows immediately from (1)–(3). Taking the union of markings with repetitions indexed by twisting characters instead of distinct members would weight each local choice by its stabilizer order. Dividing by a global cyclic rotation without an automorphic twist would also change the answer.

In the interval-of-powers examples a global stabilizer of the common standard support translates a finite interval of powers of an infinite order character into itself. Following an endpoint shows the translation is a power, hence the identity. Hilbert 90 then kills the determinant character. This uses uniqueness of the standard support and twist compatibility, not a similar assertion for an isolated finite component. For the generic upstairs automorphic input compare [Chen–Zou, Theorems 2.1 and 2.6 and the caveats on p. 4771](https://ems.press/content/serial-article-files/51452?nt=1#page=3). The Fourier proof does not establish those inputs or by itself exclude other standard supports.

For the orbit of cycle edges $e_j+e_{j+1}$, subscripts modulo $n$, start with $c_0(0)=1$ and all other values zero. Then
$$
     c_{k+1}(b)=\sum_{j=0}^{n-1} c_k(b+e_j+e_{j+1}).
$$
The boundary kernel consists of the empty and full edge sets. For $n=2m+1$ and $t_j=j+m\bmod2$ the two preimages have sizes $m,m+1$. Indeed when $m$ is even join consecutive pairs of odd marked vertices by two-edge paths. When $m$ is odd join $2m$ to 0 by the wrap edge and pair the remaining even marked vertices by two-edge paths. Taking exponential generating functions for odd and even occupancy gives
$$
 c_k(t)=k![z^k]\,e^z(\sinh(2z)/2)^m
       =4^{-m}\sum_{j=0}^m(-1)^j\binom mj(n-4j)^k.
$$
This recovers the earlier count under its spectral and exhaustion hypotheses. For even $n$ retain both parity tests and any auxiliary markings. For example, on a four-cycle the target $\{1,3\}$ has two preimages of size two, giving zero for odd $k$ and $4^{k-1}$ for positive even $k$. This is one prescribed target before any auxiliary sum.

Reproduction by integer arithmetic, with bit zero the first coordinate:

~~~python
def counts(n, target):
    a = [1] + [0] * ((1 << n)-1)
    edges = [(1 << j) ^ (1 << ((j+1) % n)) for j in range(n)]
    out = []
    for _ in range(6):
        a = [sum(a[b ^ e] for e in edges) for b in range(1 << n)]
        out.append(a[target])
    return out

assert counts(3, 5)  == [1, 2, 7, 20, 61, 182]
assert counts(5, 10) == [0, 2, 6, 44, 180, 1022]
assert counts(4, 10) == [0, 4, 0, 64, 0, 1024]
assert counts(6, 34) == [0, 2, 0, 80, 0, 2912]
~~~

Two distinct phenomena are therefore relevant even on compact automorphic quotients. A power defect can force a sum over more than one upstairs central character. An actual automorphic stabilizer can remove a locally present constituent entirely. Neither correction is an overall factor determined just by the rank.
