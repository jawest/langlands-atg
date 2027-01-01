# Odd special unitary multiplicities over CM pairs: prescribed targets and simultaneous stabilization

Referee report on [*Odd-cycle multiplicities over every CM pair*](https://github.com/jawest/langlands-atg/blob/e44bd88ae5778215dbcb783d7cc669ec92eac195/research/reductive-reciprocity/FIELD-CUT-SU-OTHER-FIELDS.md)

**Verdict.** The stated theorem survives for every odd $n\ge3$ on its specified unitary packet inputs. Fixing the places in advance and then keeping the chosen representations constant works. Arbitrarily assigning their representations in advance would fail. Below I give an exact prescription test for split characters, prove that one extra tame inert prime suffices even with those prescriptions, and distinguish two meanings of simultaneous stabilization. With one new prime per step the stabilizing supply must have density zero in this construction. With two new primes per step one can exhaust the original positive-density supply. Neither produces an adelic representation ramified at infinitely many places.

## 1. Result and scope

Let $E/F$ be CM with $F$ totally real of degree $d$, $c$ conjugation, $T=U(1)$ and $q(x)=x/x^c$. Take an odd-dimensional Hermitian **space** $V$ definite at all real places, $G=U(V)$, $H=SU(V)$, $n=2m+1$. Use local projections at split places and a CM type $\Phi$ at infinity. Put
$$
 A=\{x\in\mathbf F_2^n:\textstyle\sum x_i=0\},\qquad t_i=(i+m)\bmod 2,\quad 0\le i<n.
$$
Fix any finite set of protected finite places. Outside it there is an auxiliary inert place $a$ and a positive-density set $\mathcal P$ of other inert places. All the following choices can be made on **one** family of character progressions, for every finite $S\subset\mathcal P$, every $u\in A$, and any rotation orbits $O_p\subset A$ at $p\in S$. The exact multiplicity of each indicated irreducible restricted tensor is
$$
 N(u;(O_p))=\#\{(x_p)\in\prod_{p\in S}O_p:\textstyle\sum x_p=u\}. \tag{1}
$$
At $a$ take the single label $b=u+dt$. Thus varying $u$ varies the auxiliary representation. With $u$ fixed it is constant. All protected components are fixed, infinity and center act trivially, and the tensor is tempered, spherical away from the selected, auxiliary and CM-ramified places with the standard spherical choices. In the variant with ramified split prescriptions or nonspherical restricted choices also except those places. Zero means absence. Shorter periods give several different tensors with the same answer. No factor for their number enters (1).

The argument is specific to the odd progression of distinct base-trivial lines with consecutive exponents $m,\ldots,-m$. It uses no conjectural $SU$ packet formula. The even-rank analog would already require different sign and infinity data. The multiplicity here counts closed copies in the automorphic Hilbert space of a full adelic irreducible.

## 2. Globalization and the exact split prescription test

Let $K_v$ be the whole local torus at nonsplit finite places and its unit group at split places. Write $I=\prod_{\tau\in\Phi}z_\tau$ on the real circles. Hilbert 90 gives surjectivity of $q$ rationally and locally. Unit surjectivity at unramified nonsplit places follows by adjusting a preimage by a base uniformizer, hence idèlic surjectivity. The intersection of $T(F)$ with the product of infinity and all $K_v$ is $\mu(E)$ by Kronecker. The remaining quotient is finite. Indeed split valuations form a free divisor group on chosen split primes, and any principal divisor supported there is realized in these coordinates by $x/x^c$ for a generator $x$. The cokernel therefore has size at most the class number of $E$. Characters agreeing on the intersection extend over this finite quotient by taking circle roots. The subgroup is open, so no continuity issue arises.

For the original choice at $a$, reduction embeds $\mu(E)$ into the order-$Q_a+1$ norm-one group when the residue characteristic is prime to $w=|\mu(E)|$. The reduction is onto from $K_a$ by lifting finite-field Hilbert 90. There are $(Q_a+1)/w$ extensions of $I^{-1}|_{\mu(E)}$ and at most $n(n+1)/2$ characters of order at most $n$. The draft's inequality is sufficient. Arbitrarily large inert places exist by [Chebotarev density](https://math.mit.edu/classes/18.785/2025/lectures.html). This proves existence of $\chi_0$ with auxiliary order $>n$ and otherwise trivial compact factors.

### Prescribing full split characters beforehand

Let $B$ be any finite set of split places, and prescribe continuous unitary characters $\beta_v$ on $T(F_v)$ for $v\in B$. In this subsection $B$ need not generate any class group. Put
$$
 U_B=T_\infty\prod_{v\in B}T(F_v)\prod_{v\text{ finite},\,v\notin B}K_v,\qquad
 D_B=T(F)\cap U_B.
$$
The split valuations embed $D_B/\mu(E)$ in $\mathbf Z^B$, so $D_B$ is finitely generated. Define on it
$$
 f(x)=\left(I(x)\prod_{v\in B}\beta_v(x)\right)^{-1}.
$$

**Prescription lemma.** There is an automorphic torus character with infinity $I$, these exact $\beta_v$, and trivial compact factors elsewhere except for a single tame inert place of order $>n$ if and only if $f$ has finite image. The auxiliary can avoid any finite set. This criterion still holds if finitely many auxiliary compact factors are allowed instead.

Necessity follows because continuous characters of compact profinite groups have finite image. For sufficiency we prove the following slightly more general realization assertion. For $D=D_B$, every finite character $f$ on $D$ can be obtained by reducing at one inert place and applying a residue character of arbitrarily large order.

Let $E_\infty^{\rm cyc}=E(\mu_\infty)$. Choose an even integer $C$ such that $E\cap\mathbf Q(\mu_\infty)\subset\mathbf Q(\mu_C)$ and $w\mid C$. For sufficiently divisible $L$ we claim
$$
 D\cap E(\mu_L)^{\times L}\ \subset\ \ker f. \tag{2}
$$
Here are details to account for a possible cyclotomic loss of powers, including powers of two.

* For $C\mid L$, the cyclotomic Galois group over $E$ on $\mu_L$ contains every unit congruent to 1 modulo $C$. Choose such a unit $b$ with $\gcd(b-1,L)=C$ by the Chinese remainder theorem, using a nonidentity unit modulo each new odd prime. Also $\mu(E(\mu_L))=\mu_L$. Indeed $E(\mu_L)\cap\mathbf Q(\mu_\infty)=\mathbf Q(\mu_L)$ by the Galois correspondence over the indicated intersection, and $L$ is even.
* Suppose $y^L=x\in D$ with $y\in E(\mu_L)$. Write $z_g=g(y)/y\in\mu_L$. Commuting $g$ with the automorphism of exponent $b$ gives $z_g^{b-1}=g(z_b)/z_b$. Bézout then gives $z_g^C=g(\xi)/\xi$ for a fixed $\xi\in\mu_L$. Thus $t'=y^C/\xi\in E$ satisfies $(t')^L=x^C$ and belongs to $D$. Its valuations outside $B$ vanish and $t'(t')^c$ is a totally positive root of unity.
* The subgroup $D\cap(E_\infty^{\rm cyc})^{\times C}$ is finitely generated. Enlarge the divisibility requirement on $L$ once so that chosen $C$th roots of a generating set lie in $E(\mu_L)$. This choice is independent of $x,y$. The element $t'$ belongs to this subgroup because $\xi$ has a cyclotomic $C$th root. Write $t'=z^C$ in $E(\mu_L)$. Now $(y/z)^C=\xi$, so $y/z$ is a root of unity in $E(\mu_L)$ and $(y/z)^L=1$. Hence $x=z^L=(t')^{L/C}$. Requiring $\mathrm{ord}(f)\mid L/C$ proves (2).

Take such an $L>n$ and $P=E(\mu_L,D^{1/L})$. It is finite Galois over $F$ since conjugation inverts $D$. By (2) there is $\sigma$ over $E(\mu_L)$ with $\sigma(y)/y=f(x)$ for $y^L=x\in D$. Indeed the pairing between the Galois group and the image of $D$ modulo $L$th powers has zero kernel on the left by generation and on the right by the fixed-field theorem. Both groups are finite abelian killed by $L$, so this gives full duality. In a chosen complex embedding $c$ inverts every such $y$. Choose a prime with arithmetic Frobenius $c\sigma^{-1}$ at a place of $P$, away from $L$ and the excluded places. Its base prime is inert, $Q\equiv-1\bmod L$, and in the residue field
$$
 x^{(Q+1)/L}=y^{Q+1}=f(x).
$$
The left hand power on the cyclic norm-one residue group has exact image $\mu_L$, read via inverse reduction. Thus the desired tame character exists. On $U_B$ the prescribed product now kills $D_B$. Extend trivially on $T(F)$ and across the finite quotient as above. This proves the lemma.

For a prescribed split $SL_n$ member within this construction, the exact test is consequently to find $\beta_v$ satisfying the lemma such that the member lies in the restriction of the local GL representation with parameter $\bigoplus_{j=-m}^m\beta_v^j$. One may choose any of its constituents. For the spherical statement require the indicated spherical member. These restrictions are genuine. Already over $\mathbf Q(i)$ at the split prime 5, prescribing the trivial local ratio is impossible. The norm-one number $(2+i)/(2-i)$ belongs to $D_{\{5\}}$ and its infinite value has infinite order by valuation. A trivial ratio, even any finite-order ratio, fails the necessary finite-image condition on $f$. A scalar GL list cannot be salvaged by a common twist because the ratios are then trivial.

## 3. Independent increments and auxiliary labels

After fixing the initial character, enlarge $B$ to include the protected split places and finitely many split valuation generators of the class quotient. Thus $T(\mathbb A_F)=T(F)U_B$. A character supported on the compact factor at an inert prime $p$ and trivial on all the other factors of $U_B$ now extends uniquely precisely when it kills $D_B$. Its global order then equals its local order.

Apply Chebotarev to $P_B=E(\mu_n,D_B^{1/n})/F$ with Frobenius $c$ in one embedding, excluding all protected places, $a$, residue characteristics dividing $n$ and the finitely many bad primes. Normality follows from $x^c=x^{-1}$, and conjugation inverts every chosen root since it has modulus one. In fact this conjugation is central, since every conjugate root has the same property. At each resulting prime, $Q_p\equiv-1\bmod n$ and every chosen root reduces into the norm-one group since $y^{Q_p}=y^{-1}$. Thus any residue character of exact order $n$ kills $D_B$. Denote its automorphic extension by $\chi_p$. This proves the positive-density assertion including composite $n$. The places in $B$ are fixed on their full local groups. Killing $\mu(E)$ alone would not imply this. Any finite collection of odd ranks can use the same auxiliary of order greater than all of them and the same prime supply by using the lcm in the field construction and taking the appropriate orders at each rank.

Set $\lambda=(\chi_0\prod_{p\in S}\chi_p)\circ q$. At $a$ its order exceeds $n$, at a selected prime it has order $n$, and at every other nonsplit finite place it is trivial. For the ordered lines $L_j=\lambda^{m-j}$ the global list is distinct by infinity, conjugate orthogonal by base triviality, and has product one.

Rescale the form by the inverse of $\Delta=(-1)^m\det V$. The new signed determinant $\Delta^{1-n}$ is a norm, and the groups are unchanged. At each real place the signature is positive definite for even $m$ and negative definite for odd $m$. The ordered infinity list is $\rho_n$ and the trivial compact type has bits $t$ by [Ichino §5.3.1, pp. 12–13](https://arxiv.org/pdf/2002.09148#page=13). Reversing the list preserves $t$. Its weight is $m$ for even $m$ and $m+1$ otherwise, hence even. At a scalar nonsplit parameter there is one orthogonal multiplicity space and relevance forces the trivial label. At $a$ and the selected places there are $n$ distinct orthogonal lines and relevance is precisely even total weight. See [Chen–Zou, local Theorem 2.5.1(2),(5),(9), Theorems 2.5.3 and 2.5.5](https://arxiv.org/pdf/2008.01771#page=6). The local standard determinant is trivial, so the central character is trivial. Alternatively place any specified nonsplit word in an occurring list by adding one compensating prime. The central character in that list is trivial by cofinite comparison after pullback along $q$ and Hecke character uniqueness. This proves the central assertion even for absent words, since split central characters are trivial directly.

[Chen–Zou, JEMS 27, Case U1, Remark 2.5 and Theorem 2.6, p. 4780](https://ems.press/content/serial-article-files/51452?nt=1#page=12) gives one occurrence upstairs precisely when $\sum x_p=dt+b$. The totally imaginary condition of their special Proposition 2.8 is absent here. I take these theorems with their quasi-split dependencies on pp. 4771–72, without independently verifying those foundations.

**Sharpness of the auxiliary order.** For a nonsplit auxiliary ratio of order $h$, the pullback of a local label to the global lines is constant on indices congruent modulo $h$, and the total has even parity because the scalar acts with the multiplicities of those classes. All such patterns occur upstairs. If $h<n$ this cannot cover $A$. For $h=n$ every pattern occurs upstairs but rotation gives identical restrictions and a sum over an orbit of target labels. If $h>n$ the proper consecutive interval has a unique first point with predecessor outside. Translation stabilizing it is trivial. Thus $h>n$ gives independent single-target control **downstairs** for every even pattern. With the auxiliary representation held fixed one cannot change its bit to correct a new target. For example at $n=3$, $d$ even, one edge prime and auxiliary bit zero give absence, whereas replacing that bit by $t$ gives one copy.

## 4. Local and global restriction audit

At each place the scalar map to the determinant quotient is the $n$th power. The finite quotient $T_v/T_v^n$ acts by conjugation on the restricted commutant. Finiteness also holds above $n$ by the local unit filtration, and at infinity the quotient is trivial. Each nonzero eigenspace is one-dimensional by Schur and corresponds to a determinant self-twist. For a cyclic self-twist group of order $r$ a generator intertwiner can be normalized to have $r$th power one. Its powers span the commutant, giving $r$ inequivalent constituents each once. For overlap of two restrictions first align central characters. Their ratio kills $T_v[n]$, hence factors through $T_v^n$ and extends to $T_v$ by character extension. A nonzero character space in the resulting intertwiners gives determinant equivalence. Compare [Labesse–Schwermer, §§2.2–2.3 and 4.1](https://arxiv.org/pdf/1812.03033v2#page=4). Their quasi-split generic Theorem 5.4.1 is unnecessary here.

At $p\in S$ the trivial middle line forces every preserving translation to be a power of the ratio. The twist rule in local Theorem 2.5.1(9) permutes the label in exactly the same way. The self-twist order is $n/|O_p|$. Elsewhere at nonsplit places it is one, including $a$. At a split place of ratio order $h$, the multiset of exponents consists of complete cycles and the excess interval of length $n\bmod h$ if $h$ is finite. Thus the stabilizer has order $h$ when $h\mid n$ and one otherwise, also one at infinite order. This holds even with a prescribed ramified ratio. For an unramified ratio there is exactly one spherical restricted constituent for the chosen standard hyperspecial. Indeed $SL_n(\mathcal O_v)$-fixed vectors decompose under determinant units. Any nontrivial character there could be canceled to give a spherical ramified twist, impossible by inertia. The trivial eigenspace is the single $GL_n(\mathcal O_v)$-fixed line.

These arguments require no finiteness of the set of split self-twist places. Take spherical vectors at almost every place. The tensor of the local embeddings is isometric. Any other copy in the same abstract restriction lies in every local isotypic projection by slicing on the complementary factors. The intersection is the selected tensor, by approximation with finite blocks containing the exceptional places. It is irreducible by finite-block commutants and compression to the nested fixed tails. Temperedness passes by restriction to the finite-index product of scalars and derived group modulo center. The nonsplit unramified scalar member is spherical by unramified correspondence.

### Multiplicity in the actual quotient

Use probability measures on the compact quotients $[J]=J(F)\backslash J(\mathbb A_F)$ and the rational section $s(z)=\mathrm{diag}(z,1,\ldots,1)$ in an orthogonal basis. On smooth finite-level real-type-finite vectors the continuous function
$$
 P(z)=\int_{[H]} f(hs(z))\overline{g(hs(z))}\,dh
$$
descends to $[T]$ by rational conjugation. Iterated integration gives invariant probability on $[G]$ by right invariance under the kernel and section. Its Fourier coefficient is $\langle f,(\eta\circ\det)g\rangle$ at the automorphic character $\eta$ and the Fourier expansion is finite by level and compact infinity types.

For two admitted words, a nonzero coefficient implies cofinite agreement of the standard sums after translation by $\eta\circ q$. Isobaric uniqueness for characters gives equality of the global multisets. The middle line forces translation by a power of $\lambda$, and infinity forces that power to be zero. Idèlic Hilbert 90 gives $\eta=1$. Weak approximation limited to $S$ alone would not establish this when split self-twists are present. Evaluation at 1 gives isometry on each copy and orthogonality across the distinct admitted words. Completion only follows this calculation.

Restrictions of the algebraic spectral sum are dense by continuous extension from the closed fibre $[H]$, finite-level averaging and compact Peter–Weyl approximation. Each level and finite real type gives a finite-dimensional space by compactness and the finite class set. On any one upstairs irreducible the same Fourier calculation bounds the squared restriction norm by the number of its automorphic self-twists. This number is finite by [Labesse–Schwermer Lemma 5.1.1](https://arxiv.org/pdf/1812.03033v2#page=10), since every self-twist kills scalars. Equivalently they have exponent dividing $n$, are unramified off a fixed finite set by unramified inducing support and are finite by local power quotients and ray class finiteness. No bound uniform over all copies is needed.

A missing orthogonal copy would therefore receive nonzero projection from some upstairs competitor, giving overlap locally everywhere. By [Chen–Zou Theorem 2.1](https://ems.press/content/serial-article-files/51452?nt=1#page=7) and determinant equivalence, its good standard Satake multisets differ only by scalars. Indeed at a good inert place a spherical-to-spherical determinant twist is trivial on $T_v$ by unit Hilbert 90 on the hyperbolic diagonal torus. Longer Arthur strings would give different absolute values at a good split place. Thus the remaining support consists of distinct unitary cusps $\Pi_i$. Off a common finite set $D$ cancellation of ratios gives
$$
 \prod_{i,j}L^D(s,\Pi_i\times(\Pi_j^\vee\otimes\lambda^{-1}))
 =\prod_{a',b'=-m}^m L^D(s,\lambda^{a'-b'-1}).
$$
The pole order on the right is $n-1$ by Hecke nonvanishing at one. For nonzero powers this also follows by the Euler logarithm inequality $3+4\cos x+\cos(2x)\ge0$, since the character and its square are nontrivial. On the left each possible simple pole requires $\Pi_i=\Pi_j\otimes\lambda$ by [Cogdell, Lecture 4, Theorem 4.2](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48). Removing local reciprocal factors cannot increase pole order. The arrows have in- and out-degree at most one and cycles are impossible by determinants at infinity. Thus there must be at least $n$ vertices, forcing exactly $n$ lines in one path. Its middle character is base-trivial by odd generic parity and descends along $q$ to an automorphic torus character. Untwisting does not change restriction of functions. After alignment only the indicated local orbits remain. Generic multiplicity one, the local projections and density now prove (1).

## 5. Stabilization has two different thresholds

Keep the original positive-density supply $\mathcal P$ of §3 and one exact-order increment $\chi_p$ per selected prime. Throughout this section fix the target and use edge orbits. The same stabilization arguments work with any fixed choice at each selected prime.

**One prime per step.** Enlarge $B$ by the first $j$ split places in an enumeration before choosing the $j$th increment. Keep the original class generators. The Chebotarev argument works anew at each step and the new field contains the original one, so the selected primes still belong to $\mathcal P$. Each finite place eventually stops changing.

In fact any such single-addition sequence with eventual stabilization at every split place uses a zero-density subset, even if only the spherical special unitary representations must stabilize. To prove this, take distinct rational primes splitting completely in a normal closure containing the Hilbert class field of $E$, avoiding $n$ and the bad set. At each choose one split place $v_i$ of $F$, a principal prime $w_i$ of $E$ over it with generator $\pi_i$, and $x_i=\pi_i/\pi_i^c$. Its split valuation is one up to orientation and it has no other split support. The value $I(x_i)$ is not torsion. At any fixed prime of the normal closure over that rational prime the embeddings of $E$ correspond bijectively to the primes above it. Of the two embeddings inducing $w_i,w_i^c$, exactly one occurs in $\Phi$. Thus the product has valuation $1$ or $-1$. Automorphy and the finite images of all compact factors force the unramified local ratio at $v_i$ to have infinite order, also after any finite number of increments.

If successive spherical restricted components agree there, the two GL lists agree up to translation. Their ratios differ by an $n$th root of unity. Every adjacent ratio of the new list must be a power of the old ratio by the translated equality. Infinite order forces the increment to be trivial. Hence for each fixed $i$ almost every increment in the sequence kills $x_i$ at its selected prime by automorphy. Here “almost every” means all but finitely many terms.

For any first $r$ such constraints the Kummer extension over $E(\mu_n)$ obtained by adjoining $x_i^{1/n}$ has degree $n^r$ by the separate unit valuations at primes unramified in $E(\mu_n)/E$. At a selected prime killing $x_i$ says its reduction is an $n$th power in the norm-one group, since the local character has order exactly $n$. All $n$ roots are then in that group because $n\mid Q_p+1$. Frobenius acts by inversion on every chosen root, and by $c$ on $E(\mu_n)$. It is the central conjugation element of the full extension. By Chebotarev the upper density is at most $1/([E(\mu_n):F]n^r)$ for every $r$, hence zero. In particular one cannot freeze every split **torus character** from the outset with even one nontrivial increment of this kind. For this last assertion use density of completely split-over-$F$ prime ideals of $E$ in the Hecke character comparison: primes over inert base places have norm a square and Dirichlet density zero, so a finite order pullback trivial at all split places is trivial by Chebotarev in its class field.

**Two primes per step.** There exists a nested sequence $S_j$ with $|S_j|=2j$, union **all** of $\mathcal P$, and eventual stabilization at every finite place. Choose local characters in the course of the pairing, then fix them forever. The proof does not require pairing arbitrary preassigned characters.

Enumerate $\mathcal P$ and at step $j$ take the first unused $p$. Let $B_j$ include the original split generators and first $j$ split places. In $P_{B_j}$ the prime $p$ is unramified since $p\nmid n$, $E/F$ is unramified there and the new radicands are local units. Select a place above it and write $\gamma$ for its Frobenius. For $x\in D_{B_j}$, $y^n=x$, the element
$$
 \gamma(y)y\in\mu_n
$$
reduces to $x^{(Q_p+1)/n}$. This does not depend on the root chosen because $\gamma$ inverts $\mu_n$. The local order-$n$ character on this residue group is this power map followed by inverse reduction and a unit power on $\mu_n$. Choose a fresh $p'$ with the same Frobenius at a place above it. There are infinitely many and restriction to $P_B$ puts them in $\mathcal P$. Use the opposite unit power at $p'$. The two local characters cancel on all of $D_{B_j}$. Each individually kills $D_B$ and has its unique global extension from $U_B$. Their product agrees there with the extension constructed using $U_{B_j}$ with trivial full components on $B_j$. Uniqueness forces equality. Hence this pair fixes all previously protected split components. Every nonsplit component changes at most once. The first-unused rule exhausts $\mathcal P$.

The one-prime impossibility concerns successive increments, not the size of a supply from which one can make arbitrarily many finite choices. The pair result allows an intermediate change at a split place if the pair is artificially separated.

## 6. Two tests against taking a limit

At a selected good inert prime the restricted member has no fixed vector for the standard hyperspecial of $H$. Otherwise its containing $G$-member would have such a vector. The $H$-fixed space for this compact subgroup is stable under the corresponding hyperspecial of $G$, whose determinant quotient is $T_v$ by a unit line in a unimodular basis. A determinant eigenspace could be twisted to make the $G$-member spherical. Its standard inertia characters have nontrivial ratios, impossible after any scalar twist. We may exclude residue characteristic two from the supply.

* Along either nested construction the stabilized list has infinitely many nonspherical factors. A smooth adelic vector must be fixed by the standard compact factors outside a finite set, so no such irreducible automorphic restricted product exists.
* Even when the stabilized list **is** an adelic tensor, occurrence need not survive componentwise stabilization. Choose $u=t\ne0$. At stage $j$ choose a fresh disjoint batch of $m+j$ primes, protecting the first $j$ split places by §3. The multiplicities tend to infinity by §7. Every finite component eventually equals the corresponding component for $S=\varnothing$, as does infinity. This legitimate unramified-almost-everywhere tensor has multiplicity zero by (1). In fact any fixed finite adelic level eventually has no invariants in these batches, because some selected prime lies outside its exceptional set. Thus there is no convergence of vectors at a common level. One should not interchange this local stabilization and Hilbert-space restriction.

## 7. Counts and arithmetic checks

If the orbit is always the set of neighboring edge boundaries $e_i+e_{i+1}$, the edge parity solutions for $u$ are complementary. Their weights are $r,n-r$ for some $r$, since the cycle has one-dimensional kernel. The answer is
$$
 k![z^k]\big((\sinh z)^r(\cosh z)^{n-r}
             +(\sinh z)^{n-r}(\cosh z)^r\big).
$$
For $t$ one solution uses $m$ edges. When $m$ is even pair marked odd vertices consecutively by two-edge paths. When $m$ is odd first pair $2m$ with zero by the wrap edge, then pair the remaining even vertices likewise. Thus $b=(d+1)t$ recovers
$$
 k![z^k]e^z(\sinh(2z)/2)^m
 =4^{-m}\sum_{j=0}^m(-1)^j{m\choose j}(n-4j)^k.
$$
The first positive value is $m!$ at $k=m$ and the leading term is $n^k/2^{n-1}$. For $d$ even and $b=0$ use $r=0$. More generally as $b$ varies, the words partition into target classes, so their multiplicities across the $2^{n-1}$ auxiliary choices sum to $\prod |O_p|$ for fixed restricted choices elsewhere. This is an aggregate, not one multiplicity.

The example of the draft also passes. For $F=\mathbf Q(\sqrt3)$, $E=\mathbf Q(\zeta_{12})$, the type over $i$ gives exponents $1,5$, so $I(\zeta_{12})=-1$. At 467 the exponent 78 has order six and restricts to exponent six modulo twelve. Over 7 the two factors of $2+\sqrt{-3}$ and its conjugate have separate support, remaining prime in $E$ since 7 is inert in $\mathbf Q(i)$. Their ratio $\alpha=(1+4\sqrt{-3})/7$ has $I(\alpha)=1$ and valuations $\pm1$. Hence the local unramified value has order three by the reduction check. The discriminant 144 gives Minkowski bound less than two, and the split valuation at 7 is generated by $\alpha$. The order-three increments at 71 and 251 kill both $\alpha$ and $\mu_{12}$. There are three restricted constituents at the split place. Each gives two copies for $b=t$ or three copies for $b=0$ at two selected places.

The following checks compare all targets with the parity formula, including the zero case, and test both the order threshold and the explicit residues. They do not test the analytic packet inputs.

~~~python
from collections import Counter
from math import comb, gcd, isqrt

def order(p):
    assert p%12==11 and all(p%j for j in range(2,isqrt(p)+1))
    x,y=1,0
    for h in range(1,p+2):
        x,y=(x-12*y)*pow(7,-1,p)%p,(4*x+y)*pow(7,-1,p)%p
        if (x,y)==(1,0):
            return h

assert [order(p) for p in (467,71,251)]==[234,24,42]
assert 468//gcd(468,78)==6 and 234//gcd(234,78)==3
for p in (71,251):
    assert (p+1)%36==0 and ((p+1)//3)%order(p)==0

for n in range(3,12,2):
    m=n//2
    t=sum(1<<j for j in range(n) if (j+m)%2)
    mask=(1<<n)-1
    def rot(x):
        return ((x<<1)&mask)|(x>>(n-1))
    for h in range(1,2*n+2):
        a=[sum(j%h==i for j in range(n)) for i in range(h)]
        assert sum(a==a[j:]+a[:j] for j in range(h))==(h if n%h==0 else 1)
    f=Counter({0:1})
    c=[1]+[0]*n
    for k in range(12):
        assert sum(f.values())==n**k
        for x in range(1<<n):
            w=x.bit_count()
            assert f[x^rot(x)]==c[w]+c[n-w]
        assert f[t]*4**m==sum((-1)**j*comb(m,j)*(n-4*j)**k
                               for j in range(m+1))
        g=Counter()
        for x,v in f.items():
            for i in range(n):
                g[x^(1<<i)^rot(1<<i)]+=v
        f=g
        c=[(w*c[w-1] if w else 0)+((n-w)*c[w+1] if w<n else 0)
           for w in range(n+1)]
print("All checks passed.")
~~~

**Boundary.** The arithmetic and counting lemmas stand separately from the unitary packet inputs. Full split prescriptions are subject to §2, and the assertions about changing a single auxiliary label concern the consecutive character family. No passage to a general multiplicity bound or to a limit automorphic representation is implied.
