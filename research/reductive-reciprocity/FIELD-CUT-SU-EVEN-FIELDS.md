# Even special unitary multiplicities over arbitrary CM pairs

## 1. Result

Let $E/F$ be a CM quadratic extension of a totally real field of degree $d$, with conjugation $c$ and quadratic character $\omega$. Let $V$ be **any Hermitian space** of dimension $n=2h\ge4$ definite at all real places. Put $G=U(V)$, $H=SU(V)$ and $T=U_{E/F}(1)$. Fix any finite set $B_0$ of finite places. In this note the multiplicity counts closed copies of one irreducible representation in $L^2_{\rm cusp}(H(F)\backslash H(\mathbb A_F))$. Both unitary groups are anisotropic, so the discrete and cuspidal counts coincide.

**Theorem on the packet inputs in §3.** There are fixed auxiliary data and a positive-density set $\mathcal P$ of inert places away from $B_0$ and the auxiliary places. For every $S\subset\mathcal P$ of finite size $k\ge2$ there exists a tempered irreducible tensor with trivial real components, trivial adelic center action, and multiplicity
$$
 \begin{cases}
 C_n(k,0),& k\text{ even},\\
 d_n C_n(k-1,2),& k\text{ odd},
 \end{cases}
 \quad
 C_n(l,r)=l![z^l]\left((\sinh z)^r(\cosh z)^{n-r}
                    +(\sinh z)^{n-r}(\cosh z)^r\right),
 \quad d_n=\begin{cases}2&n=4,\\ n&n\ge6.\end{cases}
 \tag{1}
$$
All components at $B_0$ and **all auxiliary local representations** are independent of $S$ and its parity. Outside $S$ and a fixed finite set the tensor is spherical. For $n\ge6$ the count is asymptotic to $n^k/2^{n-2}$ on both parities. At four the odd leading constant is half the even one. In (1) only a selected place changes its marking rule for odd $k$. There is also a nested version in which every old selected representation stays fixed and both parities have exponential growth (§5).

The result allows split places to be protected in advance, including the full uniformizer direction. It does not assert that arbitrary representations specified beforehand can occur there. The construction uses no global classification for special unitary groups. It extends the [even cross-check](https://github.com/jawest/langlands-atg/blob/feb7312fb68464d35de3c4462094d4924878406b/research/reductive-reciprocity/FIELD-CUT-SU-EVEN-CROSSCHECK.md) using the [CM-pair character method](https://github.com/jawest/langlands-atg/blob/feb7312fb68464d35de3c4462094d4924878406b/research/reductive-reciprocity/FIELD-CUT-SU-OTHER-FIELDS.md). The even-dimensional discriminant is retained throughout. No division algebra inner form is included.

## 2. An odd angular character with full local control

Fix a CM type. Write $Q(x)=x/x^c$. Hilbert 90 gives local and rational surjectivity onto $T$. At unramified inert places any preimage of a norm-one unit can be made a unit by a base uniformizer, so idèlic surjectivity holds too.

Let $R$ contain the finite nonsplit places ramified in $E$, those of negative pure sign, all nonsplit places over $2n$, and any exceptions to unramified local data including the global Whittaker datum. One may enlarge $R$ by protected nonsplit places. We construct a unitary Hecke character $\gamma_0$ of $E$ with
$$
 \gamma_0|_{\mathbb A_F^\times}=\omega,\qquad
 \gamma_{0,\infty}((z_\tau))=\prod_{\tau} z_\tau/|z_\tau|.
$$
At each $v\in R$ choose a character of $E_v^\times$ extending $\omega_v$ whose square has order strictly greater than $n$. To see existence, extend first from $F_v^\times$ by continuous character extension on locally compact abelian groups. The extension has finite order because its square descends to the compact profinite quotient $T_v$. Twist it through $Q$ by characters of arbitrarily large order. Such characters exist by the local logarithm on a sufficiently deep open subgroup of $T_v$ and character extension. This applies also above two. At every other nonsplit finite place start with the unramified quadratic character sending a common uniformizer to $-1$. At split places prescribe the trivial character on the diagonal base and on both unit groups.

**Why only roots of unity remain.** In $\mathbb A_E^\times$ take the open subgroup consisting of all infinite coordinates, full nonsplit factors and at split places the product of the diagonal base and both unit groups. The prescriptions define a character on it. A rational $x\in E^\times$ in this subgroup has equal valuations at paired split primes. Thus $Q(x)$ is a global unit with all conjugates of modulus one, hence in $\mu(E)$. Conversely every root of unity is attained, by rational Hilbert 90. The kernel is $F^\times$, where the prescribed product is one by reciprocity for $\omega$. So the defect is a character of $\mu(E)$, even when the unit index of the CM field is two. Testing the angular character just on units of $E$ without passing to this quotient need not suffice.

Take an additional inert prime $a$ away from all named places and $w=|\mu(E)|$. With residue size $q_a$, reduction embeds $\mu(E)$ into the cyclic norm-one group of size $q_a+1$ and maps $T_a$ onto it. Choose a character on this group inverse to the defect on $\mu(E)$ of order $>2n$. There are $(q_a+1)/w$ extensions and at most $\sum_{j=1}^{2n}j$ characters of order at most $2n$. Take $q_a$ sufficiently large. Multiply the initial local character by this correction through $Q$. Its square now has order $>n$. The product is trivial on the rational intersection.

Extend by one on $E^\times$. The remaining quotient is finite since the original open subgroup contains infinity and all finite units, so the quotient is an image of the ideal class group. Extension by taking circle roots gives $\gamma_0$. In particular it is unramified at split places. This proves existence without assuming a class-number or unit hypothesis.

### Increments

Let $K_v$ be the finite maximal compact of $T_v$, equal to $T_v$ if nonsplit. Enlarge the split part of $B_0$ to a finite set $B$ so that
$$
 U_B=T_\infty\prod_{v\in B}T_v\prod_{v\text{ finite},\,v\notin B}K_v,\qquad
 T(\mathbb A_F)=T(F)U_B.
$$
Indeed the quotient by $T(F)$, infinity and maximal compacts is finite. Split valuations give a divisor lattice on one prime of each pair, and principal divisors supported there are realized by $x/x^c$. Hence the class number bounds the index. Add finitely many coordinate generators. The group $D_B=T(F)\cap U_B$ is finitely generated by its valuations with kernel $\mu(E)$.

In the finite Galois extension
$$
 P=E(\mu_{2n},D_B^{1/(2n)})/F
$$
choose primes with arithmetic Frobenius the class of complex conjugation, excluding all fixed places, primes over $2n$ and ramification. This has positive density by [Chebotarev](https://math.mit.edu/classes/18.785/2025/lectures.html). For normality use $x^c=x^{-1}$ on $D_B$. In a chosen complex embedding every root has modulus one. At a place over $p$ with Frobenius equal to that conjugation we have $q_p\equiv-1\bmod 2n$, $p$ inert and $y^{q_p}=y^{-1}$ on the reductions of the roots. Thus every $D_B$-value is a $2n$th power **in the norm-one residue group**. Choose any character of exact order $2n$ there. On $U_B$ prescribe just this inflated character, trivial elsewhere. It kills $D_B$, hence extends uniquely by one on $T(F)$ to an automorphic character $\xi_p$ of exact order $2n$.

For $S$ finite set
$$
 \gamma=\gamma_0\prod_{p\in S}(\xi_p\circ Q),\qquad
 \lambda=\gamma^{-2},\qquad
 L_j=\gamma^{n-1-2j}=L_0\lambda^j,\quad 0\le j<n .
$$
The increments are trivial on every other nonsplit full group, on the full groups in $B$, and at infinity. At a selected place $\lambda$ has order $n$. Elsewhere at good nonsplit places it is trivial. At $R\cup\{a\}$ its order is $>n$, independently of every choice at selected places. All lines restrict to $\omega$, are conjugate-symplectic, are unitary and globally distinct by infinity, and their product is one. Conjugate duality follows from $\omega(Nx)=1$. This use of the odd powers of a single half-angular character removes any ambiguity about the central character of an even progression.

## 3. Global labels and the single fixed target

Use [Chen–Zou, JEMS 27 (2025), Case U0, §§2.1–2.3, (2.5), Remark 2.5 and Theorems 2.1, 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=7). The first theorem supplies the weak support of a competitor. The second gives multiplicity one for exactly the admitted members of the generic elliptic summand. This is genericity of the parameter, with no Whittaker model required at compact infinity. I take these statements with the quasi-split and stabilization dependencies on pp. 4771–72, without a separate verification of those foundations. For the local rules use [Chen–Zou, Representation Theory 25, §§2.1–2.5, Theorem 2.5.1(2),(5),(9)](https://arxiv.org/pdf/2008.01771#page=6) and [Propositions 7.2.3, 7.3.1, p. 30](https://arxiv.org/pdf/2008.01771#page=30). The latter include the negative space in twist transport and give the change of datum. Use ordinary GL correspondence at split places.

Fix one coherent global Whittaker datum, unramified almost everywhere, as in [Chen–Zou §3.5](https://ems.press/content/serial-article-files/51452?nt=1#page=19). Transport the datum if passing between Hermitian and skew-Hermitian conventions. The signed discriminant is $\Delta=(-1)^h\det V$. At a finite nonsplit place put $(-1)^{s_v}=\omega_v(\Delta)$ and at a split place $s_v=0$. The real signed determinant has sign $(-1)^h$ for either definite signature. Therefore
$$
 \sum_{v\text{ finite}}s_v=dh\bmod2.
$$
A scalar rescaling cannot switch this sign locally in even dimension. In particular one must not impose the split pure label everywhere by decree.

At infinity the half-exponents are $\rho_n$. The compact member is trivial and its vector of minus bits at each real place has weight $h$. In the positive compact convention of [Ichino §§5.2–5.3.1](https://arxiv.org/pdf/2002.09148#page=13) these bits are $j\bmod2$ starting at zero. Changing definite signature or reversing the order complements that pattern. Denote by $t_\infty$ the sum in $\mathbf F_2^n$ for our actual data. Only its total parity $dh$ is needed.

At a nonsplit place each distinct local line has the correct conjugate-duality sign. A multiplicity $l$ gives an orthogonal multiplicity space, with its determinant bit pulled back to **each** of the $l$ global positions. Its contribution at the scalar is $l$ times that bit modulo two. Thus at $R$ choose any vector $b_v$ of total parity $s_v$ since the lines there are distinct. At a remaining unselected inert place the lines coincide. Either bit is relevant since the multiplicity is even and $s_v=0$. Choose the zero label, spherical for the unramified datum. The other bit is not an additional choice with the same restriction, since preserving the scalar parameter allows only the identity twist. Split places have no labels.

Put $A=\{b\in\mathbf F_2^n:\sum b_j=0\}$. For **any** fixed target $u\in A$ choose the label
$$
 b_a=u+t_\infty+\sum_{v\in R}b_v.
$$
It is even by the product formula and therefore available at $a$. This is one fixed member of one fixed packet. No assertion of invariance under changing the datum while keeping numerical labels unchanged is necessary. At each $p\in S$ take a rotation orbit $O_p$ of even bits. The generic formula gives exactly one copy upstairs for each word with $\sum x_p=u$, $x_p\in O_p$. Each place is labelled separately. The formula uses the trivial global generic character. The duplicate lines at unselected inert places have already been accounted for.

## 4. Exact restriction, including local split torsion

We prove that **each** tensor obtained by choosing one local restricted constituent consistently across each orbit, spherical almost everywhere, has multiplicity
$$
 \#\{(x_p)\in\prod O_p:\textstyle\sum_p x_p=u\}. \tag{2}
$$

The center is trivial on these representations in the sense that it acts trivially. For an occurring list the central character pulled back by $Q$ agrees with $\prod_j L_j=1$ at good split places by GL and at good inert places by sphericity. Hecke character uniqueness and idèlic Hilbert 90 give global triviality. For an absent word, add one fresh selected place with any compensating even bit vector. This preserves all earlier nonsplit members. The same argument proves their individual central claim, and the split claim is immediate by determinant of the local parameter.

At each place $G_v/(Z_G(F_v)H_v)=T_v/T_v^n$ is finite, by the local unit filtration even above $2n$, and trivial at infinity. Conjugation decomposes the bounded $H_v$-commutant into determinant self-twist spaces, each at most one-dimensional by Schur. For a cyclic group of order $r$ the powers of one normalized unitary intertwiner span the commutant, which is commutative of dimension $r$. This gives $r$ inequivalent constituents once each. For overlap between restrictions, the scalar characters agree on $T_v[n]$. Their ratio descends through powering to $T_v^n$ and extends to $T_v$. Align the centers and apply the same finite quotient to the nonzero intertwining space to get determinant equivalence. See also [Labesse–Schwermer §§2.2–2.3, 4.1](https://arxiv.org/pdf/1812.03033v2#page=4).

A preserving translation is a power of the ratio by following the first line. An interval of length $n$ in a cyclic group of larger or infinite order has a unique first point with predecessor outside. Hence no self-twists occur at $R\cup\{a\}$. At a selected place the translations are cyclic of order $n$ and rotate the labels with no permutation sign by the local twist rule. Thus all members in $O_p$ restrict identically with $n/|O_p|$ different constituents, not extra copies of any one. For split ratio order $l$ finite, the multiset has full cycles and an excess consecutive interval of length $n\bmod l$. Its stabilizer has order $l$ if $l\mid n$ and one otherwise. The infinite-order case has no stabilizer. This matters over general CM fields.

Every split list here is unramified. Select the unique standard spherical constituent of its restriction. The $SL_n(\mathcal O_v)$-fixed space transforms by determinant units, and any nontrivial unit character in it would give a spherical ramified twist after cancellation, contradicting trivial standard inertia. The trivial eigenspace is one-dimensional by GL spherical theory. Thus even infinitely many split stabilizers do not obstruct taking the tensor product. Local embeddings preserve the spherical tail and their tensor is isometric. The intersection of the chosen local isotypic projections equals the chosen product by finite-block approximation. This proves multiplicity one inside the abstract restriction. Irreducibility follows by compression of the commutant to finite blocks with reference tail. Temperedness follows from bounded parameters and passage to the open finite-index scalar times derived group, using its finite central covering by $T_v\times H_v$.

### Actual automorphic copies

Write $[J]=J(F)\backslash J(\mathbb A_F)$ with probability measure. An orthogonal basis gives the rational determinant section $s(z)=\mathrm{diag}(z,1,\ldots,1)$. For finite-level, real-type-finite continuous vectors $f,g$ upstairs, the function on $[T]$
$$
 z\longmapsto\int_{[H]}f(xs(z))\overline{g(xs(z))}\,dx
$$
is well defined by rational conjugation, and iterated integration gives invariant probability by right invariance under section and kernel. Its Fourier series is finite by level and compact real types. At a character $\eta$ the coefficient is $\langle f,(\eta\circ\det)g\rangle$. If nonzero between counted words, the standard lists agree globally after translation by $\eta\circ Q$ by good-place comparison and isobaric uniqueness for characters. The translation must be a power of $\lambda$, hence trivial by infinity. Therefore $\eta=1$. This step avoids assuming finite support of local self-twists or a local-global principle for even powers. Fourier inversion at 1 gives isometry on each admitted copy and orthogonality between different words, followed by Hilbert completion. No evaluation of arbitrary measurable functions on the identity fibre is involved.

For exhaustion, the identity fibre is the embedded compact $[H]$. Continuous extension, finite-level averaging and compact Peter–Weyl approximation give density of restrictions of algebraic spectral sums, since fixed-level fixed-real-type spaces are finite-dimensional by finiteness of the double class set. Restriction on each upstairs copy separately is bounded by the same Fourier formula, with squared norm at most the number of its automorphic self-twists. This number is finite by [Labesse–Schwermer Lemma 5.1.1](https://arxiv.org/pdf/1812.03033v2#page=10), since these twists kill the center. Equivalently they have exponent dividing $n$, are unramified almost everywhere outside a fixed finite set by spherical inducing support, and are finite by local unit filtrations and ray class finiteness. Thus an additional copy forces an upstairs competitor by orthogonal projection, with local overlap everywhere by slicing on complementary tensor factors.

Theorem 2.1 gives its weak GL support. At good places the Satake lists agree up to a scalar by determinant equivalence. At an unramified inert place a twist preserving sphericity is unramified by spherical inducing support, since determinant on a diagonal hyperbolic pair maps units onto $T_v$ via $Q$. A longer Arthur string would give eigenvalues of unequal absolute values at a good split place. The remaining support consists of distinct unitary cusps $\Pi_i$. Outside a common finite set $D$ of places of $E$, cancel the local scalars in
$$
 \prod_{i,j}L^D(s,\Pi_i\times(\Pi_j^\vee\otimes\lambda^{-1}))
       =\prod_{a',b'=0}^{n-1} L^D(s,\lambda^{a'-b'-1}).
$$
The right pole at one has order $n-1$ by Hecke nonvanishing for nonzero powers, which are nontrivial by infinity. On the left a pole is at most simple and requires $\Pi_i=\Pi_j\otimes\lambda$ by [Cogdell, Lecture 4, Theorem 4.2](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48). Deleting local factors cannot increase pole order. The corresponding arrows have in- and out-degree at most one, with no cycle by determinants at infinity. With $r$ vertices one obtains $n-1\le r-1\le n-1$. Thus the support is one path of $n$ lines $M_0\lambda^j$. Both $M_0$ and $L_0$ restrict to $\omega$ by even generic parity. Their quotient descends through $Q$ to an automorphic torus character. Untwisting leaves restricted functions unchanged. After alignment the local overlap calculation leaves exactly the counted orbits. Generic multiplicity one, the projection argument and density prove (2), also in the zero cases.

## 5. The parity obstruction and two ways around it

Set $u=0$ once and for all. Write $E_j=e_j+e_{j+1}$ for an edge and $D_j=e_j+e_{j+2}=E_j+E_{j+1}$ for a distance-two pair, with cyclic indices. Let $\mathcal E,\mathcal D$ be the sets of distinct such vectors, of sizes $n,d_n$.

**Edges alone.** The binary edge boundary map has kernel consisting of zero and the full cycle. For a target with one solution of weight $r$ the complementary solution has weight $n-r$. Prescribing odd or even usage of each edge gives exactly $C_n(k,r)$. Since $n$ is even both solutions have the same parity. Equivalently the functional $\ell(b)=\sum_{j\ {\rm odd}} b_j$ is one on every edge and invariant under rotation on the even subspace. Consequently no fixed single target works for both parities of an all-edge family. This obstruction survives every change of field with that marking rule.

For even $k$ use all edges. For odd $k\ge3$ use one $\mathcal D$ slot and $k-1$ edges. Each distance-two pair has an edge preimage of weight two. This proves (1), including positivity, and the binomial exponential expansion on the allowed parity gives
$$
 C_n(l,r)=\frac{n^l}{2^{n-2}}+O_n((n-4)^l)
$$
for positive $l$ of matching parity. Indeed the terms indexed by an odd number of negative exponents cancel between the complementary weights and the two extremes add. For $n=4$ the $\mathcal D$ orbit has size two and each of the two local constituents receives (1) separately. In a nested sequence one may use the newest prime for the exceptional slot, so each selected place becomes constant after at most one further step.

**Never changing any old selected member.** Use two initial edges and thereafter only $\mathcal D$. The latter span
$$
 W=\{x:\textstyle\sum_{j\ {\rm even}}x_j=\sum_{j\ {\rm odd}}x_j=0\},
$$
of dimension $n-2$, since each index parity forms a connected graph. This holds also for the two isolated pairs at four. All edges lie in one coset of $W$. For $\chi\in\widehat W$ put $a_\chi=\sum_j\chi(E_j+E_0)$ and $b_\chi=\sum_{D\in\mathcal D}\chi(D)$. The exact multiplicity for $k\ge2$ is
$$
 2^{2-n}\sum_{\chi\in\widehat W}a_\chi^2 b_\chi^{k-2}.
$$
Use the zeroth power one. The trivial character contributes $2^{2-n}n^2 d_n^{k-2}$. Only it can have $b_\chi=d_n$ by spanning. If $b_\chi=-d_n$ then $\chi(E_j+E_0)=(-1)^j$ because successive edges add to $D_j$. Hence $a_\chi=0$. All remaining terms have $|b_\chi|\le d_n-2$. Thus the answer is asymptotic to $n^k/2^{n-2}$ for $n\ge6$ on **every** length sequence, and equals $2^k$ at four (at $k=2$ count four equal pairs directly). Positivity for every $k\ge2$ also follows by using equal initial edges and doubled pairs for even lengths, neighboring initial edges and their sum followed by doubled pairs for odd lengths.

At rank four this smaller exponential base is forced for eventual positivity at every step in the nested single-addition, fixed-old-orbit model with one fixed target. Each rotation orbit has constant $\ell$, so after the two successive counts are positive each new letter must have $\ell=0$. Such orbits in four coordinates have size at most two. This qualification does not bound more general unitary families.

To stabilize also every fixed split place, enumerate the remaining split places, enlarge $B$ by the first $j$ before the $j$th choice, and use the same Chebotarev argument with the larger $D_B$. Earlier choices are unchanged. The new primes can be taken from the original supply since the original radical field is contained in the new one. Only the initial supply is claimed to have positive density. Pointwise stabilization does not give an automorphic limit at infinite level.

**A second genuine even restriction.** For a tame full orbit at an odd good inert prime with local lines $D\lambda^j$, $D|_{F_v^\times}=\omega_v$, $\lambda=\mu\circ Q$ of order $n$, the central character on $T_v[n]$ is $\mu^{n/2}$ there. Indeed on units $D$ factors through $Q$ since $\omega_v$ is unramified, and its $n$th power contributes trivially. The ratio exponent is $n(n-1)/2$. This calculation uses the standard central-character rule, or follows by pulling back along $Q$ as above when the list is globalized. For residue characteristic prime to $n$ and $n\mid q_v+1$, the quadratic character kills $T_v[n]$ exactly when $2n\mid q_v+1$. At $q_v=3,n=4$ it fails. Using order $2n$ before squaring enforces precisely the extra divisibility needed here. Also at a negative finite place an all-scalar list of even length has scalar bit zero for every mark and cannot live on that space. This explains the high-order corrections at the negative places.

## 6. A finite-unramified example with one marking rule for both parities

Take $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $V=I_6$. The absolute discriminants $12$ and $144$ imply trivial relative different. All finite pure signs are positive since $-1$ is a unit and units are norms in the unramified case. Use the two embeddings over the same choice of $i$ and a trace-zero datum $i$ with the standard rational additive character composed with the trace. Both real compact patterns agree and cancel. Choose bit zero on every unselected scalar finite packet, even if the additive datum is exceptional above 2 or 3. We require sphericity only away from the fixed exceptions. There is no need for high-order changes at these positive places.

At the initial unramified choices of §2 the rational defect on $\mu_{12}$ is read off at $x=1+\zeta_{12}$. This is a unit since $\Phi_{12}(-1)=1$, and $Q(x)=\zeta_{12}$. Its two phases have arguments $\pi/12,5\pi/12$, so their product is $i$. The roots of unity are exactly $\mu_{12}$ by degree and the quadratic subfields. Take one place above 47. It is inert over the real subfield with residue size 47 on the base, since $47=-1\bmod12$. Choose a faithful residue torus character sending the reduction of $\zeta_{12}$ to $\zeta_{12}$ in the fixed complex embedding, possible since units modulo 48 surject onto units modulo 12. Its ninth power sends this generator to $-i$ and has order 16. The squared ratio has order eight, strictly greater than six. Take auxiliary label zero, so the target is zero.

No split protection is needed for this explicit example. The class number of $E$ is one by the Minkowski bound $(4/\pi)^2(4!/4^4)\sqrt{144}<2$, so $B=\varnothing$ works. Choose one place above each of any distinct primes $p\equiv-1\bmod144$, for instance 431, 719 and 863. The primes are split in $F$ and inert over it, and exact order-12 residue characters kill $\mu_{12}$. Infinitely many such primes exist by Dirichlet's theorem.

Use only the distance-two orbit. The two triangles on the even and odd indices each give the three nonzero elements of a binary plane. On the sum of the two planes the character sums of the six letters are $6,2,-2$ with multiplicities $1,6,9$. The exact count at zero is therefore
$$
 \frac{6^k+6\cdot2^k+9(-2)^k}{16}.
$$
For $k=2,3,4,5,6$ it gives $6,12,96,480,2976$. The same selected rule, infinity, center and auxiliary representation work throughout. The extension is unramified at finite places. The selected **representations** have nontrivial tame data.

## 7. Checks

The following recursion counts distinct letters, tests (1), the fixed-old-orbit rule at four and the two-triangle example. Its arithmetic checks concern residue orders and congruences. It does not verify automorphic classification.

~~~python
from collections import Counter
from math import isqrt, gcd

def orbit(n,s):
    return {(1<<j) | (1<<((j+s)%n)) for j in range(n)}
def step(f,O):
    g=Counter()
    for x,v in f.items():
        for y in O:
            g[x^y]+=v
    return g
def C(n,k,r):
    a=[1]+[0]*n
    for _ in range(k):
        a=[(j*a[j-1] if j else 0)+((n-j)*a[j+1] if j<n else 0)
           for j in range(n+1)]
    return a[r]+a[n-r]

for n in range(4,15,2):
    E,D=orbit(n,1),orbit(n,2)
    assert len(D)==(2 if n==4 else n)
    f=g=b=Counter({0:1})
    for k in range(1,10):
        a=step(f,D)
        f=step(f,E)
        g=step(g,E if k<=2 else D)
        b=step(b,D)
        assert f[0]==C(n,k,0)
        assert a[0]==len(D)*C(n,k-1,2)
        if k>=2:
            assert g[0]>0 and (a[0] if k%2 else f[0])>0
            if n==4: assert g[0]==2**k
        if n==6: assert 16*b[0]==6**k+6*2**k+9*(-2)**k

assert 48//gcd(48,9)==16 and 9%12==9
for p in (47,431,719,863):
    assert all(p%j for j in range(2,isqrt(p)+1)) and p%12==11
    if p!=47: assert (p+1)%144==0
print("All checks passed.")
~~~

The rank restriction is substantive. For two coordinates the even labels $00,11$ are each fixed by rotation, so this mechanism has no growing orbit. Nothing above asserts exponential multiplicity in dimension two.
