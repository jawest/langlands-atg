# Wild determinant twists of unitary groups and restriction to the special unitary group

## Verdict

The wild table in [SU-CM-LOCAL-SIZE, §§2–6](https://github.com/jawest/langlands-atg/blob/53b5f1dcbcfe898e88e35e1910e01e25fc355195/research/reductive-reciprocity/FIELD-CUT-SU-CM-LOCAL-SIZE.md) survives. There are 48 different local restrictions counted by irreducible constituents, including nine over the generic mark. For one fixed choice over that mark the global multiplicities at zero and two auxiliary edges are 1 and 9 respectively, with the spectral dependencies below.

Two extensions address the concern about nongeneric members.

* **Purely local.** For every Hermitian space over a quadratic extension of nonarchimedean local fields of characteristic zero, the commutator pairing of determinant self-twists of an irreducible unitary representation takes values in $\{\pm1\}$. In particular restriction is multiplicity-free in **every odd dimension**, without any hypotheses on the parameter or the ramification. The same holds in even dimension if the 2-primary self-twist group is cyclic.
* **Using the generic global multiplicity formula.** For tempered parameters made of good-parity lines, repetitions allowed, restriction is multiplicity-free also when the 2-primary self-twist group is elementary abelian. The proof globalizes the self-twists together, putting the compensating enhancement at a place where all these twists are trivial. It works for dyadic fields. It requires neither genericity of the target representation nor a correspondence for special unitary groups.

Thus if the **full** translation group of the good-parity line multiset is $C_p^2$, no number of orbits produces a matrix algebra, including for $p=2$. For a subgroup alone the conclusion concerns its commutators. Nothing here identifies a general special-unitary packet by its cardinality.

## 1. A local obstruction to odd commutators

Write $D/k$ for the quadratic field extension, $G=U(V)(k)$, $H=SU(V)(k)$, $T=D^1$, $n=\dim_D V$, and $Z$ for the scalar center. All characters are continuous, with complex values. In a diagonal basis the determinant is onto, and
$$
 G/ZH=T/T^n
$$
is finite since a sufficiently deep open subgroup is a finite free $\mathbf Z_\ell$-module under logarithm, where $\ell$ is the residue characteristic. Put $X=X(\pi)=\{\chi\in\widehat T:\pi\simeq\pi\otimes(\chi\circ\det)\}$. Necessarily $\chi^n=1$ by scalars.

For comparison see [Adler–Prasad, §6, Theorem 9(b), pp. 8–9](https://arxiv.org/pdf/1806.03635#page=8). The cyclic-quotient proof there does not address the degree-two unramified base over $\mathbf Q_3$ in the example. Even over $\mathbf Q_3$ one should check torsion before using cyclicity. For $D=\mathbf Q_3(\zeta_3)$ the norm-one group contains $\mu_3$ and has pro-3 free rank one, so its quotient by cubes has order nine. This challenges the cyclicity step in that case, without contradicting multiplicity one. The multiplicity-two construction in [their §7, Theorem 10](https://arxiv.org/pdf/1806.03635#page=9) starts upstairs on **GU**.

Here are the restriction details. The bounded $H$-commutant of $\pi$ carries conjugation by the finite quotient above. By Schur's lemma its eigenspaces are precisely the lines $\mathbf C A_\chi$ for $\chi\in X$, with
$$
 \pi(g)A_\chi\pi(g)^{-1}=\chi(\det g)A_\chi .
$$
Choose unitary generators. Their products span the indicated product lines. Their scalar commutators define an alternating bicharacter $B$ by $A_x A_y=B(x,y)A_y A_x$. Its radical $R$ indexes a basis of the center by comparison of coefficients. The finite-dimensional star algebra decomposition gives $|R|$ distinct irreducible constituents. They have common multiplicity $m$ because $G$ acts transitively on the central projections by irreducibility. Thus
$$
 m^2=|X|/|R|.
$$
These statements agree with smooth restriction. Indeed $ZH$ is open and central characters are smooth, so smooth vectors for $H$ and $G$ coincide, and compact open invariants for $H$ are finite dimensional by adjoining a small central subgroup. Dense invariant smooth subspaces therefore contain every compact open fixed space by averaging.

**Duality.** Let $\theta$ be entrywise conjugation in the diagonal basis. Then $\det\theta(g)=(\det g)^{-1}$ and $\pi^\theta\simeq\pi^\vee$ on smooth vectors. This is MVW duality, see [Prasad, §3, p. 4](https://arxiv.org/pdf/1705.03262#page=4). For precision one can deduce this instance directly from Harish-Chandra's locally integrable character theorem in characteristic zero (*Admissible invariant distributions on reductive p-adic groups*, Queen's Papers 48, 1978). For regular semisimple $g$, $A=D[g]$ is étale of degree $n$ and $V$ is free of rank one over it. Adjoint induces $\tau$ extending conjugation and taking $g$ to $g^{-1}$. In a generator the form is
$\mathrm{Tr}_{A/D}(c x\tau(y))$ with $\tau(c)=c$, by trace duality applied to the pairing against 1 and Hermitian symmetry. Hence $\tau$ acts antiunitarily and conjugates $g$ to $g^{-1}$. Its product with coordinate conjugation belongs to $G$, proving that $\theta(g)$ and $g^{-1}$ are $G$-conjugate. Equality of characters on the regular set suffices. No odd residual characteristic restriction enters.

Take the resulting nondegenerate **bilinear** pairing with
$\beta(\pi(g)v,\pi(\theta g)w)=\beta(v,w)$.
Transposition exists on these intertwining operators since precomposition by $A_x$ preserves the smooth dual (use the open kernel of $x\circ\det$). It reverses products and is complex linear. Transposing the conjugation equation gives
$$
 \pi(\theta g) A_x^t \pi(\theta g)^{-1}=x(\det g)A_x^t .
$$
Thus $A_x^t$ is proportional to $A_{x^{-1}}$ by smooth Schur. Consequently
$$
 B(x,y)=B(x^{-1},y^{-1})^{-1}=B(x,y)^{-1}.
$$
In particular $X^2\subset R$ and $m$ is a power of two bounded by $2^{\lfloor\dim_{\mathbf F_2}(X/X^2)/2\rfloor}$. This proves the first assertion. A Hermitian adjoint would conjugate the commutator scalar and invalidate this proof. For $C_2^2$ the diagonal matrix with entries $1,-1$ and the coordinate swap anticommute, with both generators symmetric. Duality alone genuinely leaves that possibility.

## 2. The order-four test by simultaneous globalization

Use the tempered LLC in [Chen–Zou, Theorem 2.5.1(2),(5),(6),(9), pp. 5–7 and Theorem 2.5.5](https://arxiv.org/pdf/2008.01771#page=5) with compatible Whittaker normalization. The extra global input is [Chen–Zou, JEMS 27, pp. 4778–80, (2.5), Remark 2.5, Theorem 2.6 and Remark 2.7](https://ems.press/content/serial-article-files/51452?nt=1#page=10), only for **quasi-split** groups here, with the quasi-split foundations discussed on pp. 4771–72. We use the published generic elliptic formula with those dependencies, without independently verifying the trace formula. Generic refers to absence of longer Arthur strings. In particular singular infinity types are allowed. No assertion about the nongeneric global formula is used.

Suppose the local parameter is a sum of unitary characters $\alpha$ of $D^\times$ with multiplicities $d_\alpha$ and
$\alpha|_{k^\times}=\omega_{D/k}^{n-1}$. These are conjugate self-dual of the required sign. The enhancement is a bit $f_\alpha$ on the determinant of each orthogonal multiplicity space, with relevance $(-1)^{\sum d_\alpha f_\alpha}$. Twisting by $x$ translates lines by $x\circ q$, $q(z)=z/\bar z$, carrying bits unchanged. Surjectivity of $q$ makes this action free on individual lines. Hence $X$ consists exactly of translations preserving multiplicities and bits.

Let $P\subset X$ be any nontrivial elementary abelian 2-group. Its orbits have even size, so $n$ is even and relevance is positive. This forces the quasi-split space. It also shows why in this case one cannot simply apply the argument to a negative inner form. We prove $B|_{P\times P}=1$.

**Global characters.** Choose a totally real field $F$ with completion $k$ at $v$ by approximating a local primitive polynomial while keeping all roots real at infinity (Krasner and weak approximation). Choose a CM quadratic $E/F$ with completion $D$ there by prescribing a negative radicand at every real place and its square class at $v$. Choose a second inert finite place $w$ by Chebotarev. Denote the global norm-one torus by $\mathcal T$ and its compact adelic class group by $C$.

The map
$$
 \mathcal T_v/\mathcal T_v^2\times\mathcal T_w/\mathcal T_w^2
 \longrightarrow C/C^2
$$
is injective. Indeed a tuple in the kernel is an adelic square times $a\in\mathcal T(F)$. Then $a$ is a square in almost every completion of $E$, hence in $E$ by Chebotarev for $E(\sqrt a)/E$. Its square root has norm $+1$ by total positivity, so already lies in $\mathcal T(F)$. By extension of characters from closed subgroups of locally compact abelian groups (Pontryagin duality), extend a basis of $P$ to quadratic characters of $C$ trivial at $w$. Their products form $\widetilde P\simeq P$. The square quotient is Hausdorff by compactness. Allowing arbitrary-order extensions here would lose the required permutation action.

Choose a unitary Hecke character of $E$ restricting to $\omega_{E/F}$ on the idèles of $F$. Indeed the idèle class group of $F$ embeds as a closed subgroup of that of $E$ by intersection with principal idèles and compactness of the norm-one idèle classes, with the modulus squared under inclusion. Extend the character by the same duality theorem. For each local orbit take **one global representative per copy** of the orbit, with prescribed local representative at $v$ and pairwise distinct good-sign lines at $w$. This is possible by multiplying the chosen Hecke character by pullbacks via $q$. The desired ratios are trivial on base units and uniformizers, hence factor via $q$ by Hilbert 90, and $\mathcal T_v\times\mathcal T_w$ embeds as a compact subgroup in $C$ (a principal element equal to 1 elsewhere is 1). There are infinitely many available local characters at $w$.

Take all $\widetilde P$-translates by pullback. They are distinct globally by separation at $w$ between representatives and at $v$ within each orbit. Their sum is a generic elliptic global parameter for the hyperbolic unitary group. The sign is correct because every line restricts to $\omega_{E/F}$, and conjugate self-duality follows by evaluating on norms.

**Correction of the global sign.** Fix global Whittaker data and use the target bits in that normalization. At $w$ each global orbit has collapsed to a distinct local line of multiplicity $|P|$. Give it the common target bit of that orbit. Relevance is positive automatically. Every global reflection maps to a reflection of determinant $-1$ in its own local multiplicity space at each of $v,w$, even when several copies merge at $v$. Thus its two signs cancel. Elsewhere take the Whittaker member, spherical almost everywhere. All local parameters are bounded, including at infinity. The product label is trivial and Theorem 2.6 gives one discrete copy. Any equivalent copy belongs to the same near-equivalence space by its unramified data. The dependence on the chosen datum causes no problem since one starts with the actual local representation and reads its label in the global normalization.

**Taking the commutator.** Each global twist fixes this representation locally at $v$ by hypothesis, at $w$ by triviality, and elsewhere by preservation of the list and uniqueness of the Whittaker member (at split places use GL). At real places quadratic twists of the circle are trivial. Multiplication by these automorphic determinant characters therefore preserves the unique copy in the discrete spectrum. These operators commute. They are proportional there to restricted tensor products of local intertwiners by Schur, choosing inverses of the multipliers if needed for the convention of §1. Normalize almost everywhere by fixing the spherical vector. Away from $v,w$ the local commutators are one because the intertwiners preserve the one-dimensional Whittaker functional line, on which their commutator acts trivially. See [Matringe–Trias, §4, Theorem 4.1 and the characteristic-zero references there](https://arxiv.org/pdf/2209.15353#page=6). At $w$ take identities. The product commutator is therefore exactly the one at $v$, proving the assertion. Together with §1 this gives the second result.

This argument does not globalize a regular definite example with finite-order self-twists. Regular infinity would exclude precisely those global symmetries. The auxiliary group is quasi-split and used to settle a **local** question. We have not treated non-elementary noncyclic 2-primary groups by this globalization, nor arbitrary higher-dimensional summands with internal quadratic twists.

## 3. Several orbits and concrete stress tests

Suppose there are $r$ free orbits of distinct lines and the full translation group is $P=C_p^2$, so $n=rp^2$. For the positive space let
$$
 N=2^{n-1},\qquad A=2^{r-\delta},\qquad C_1=2^{rp-\delta},
 \qquad \delta=\begin{cases}1&p\text{ odd},\\0&p=2.\end{cases}
$$
There are $A$ fully invariant labels and $C_1$ invariant under each specified order-$p$ subgroup. This follows by counting cosets and imposing even weight only when the cosets are odd. Two directions generate $P$. The number of **distinct irreducible constituents across the packet** is
$$
 p^2 A+(p+1)(C_1-A)+\frac{N-A-(p+1)(C_1-A)}{p^2}.
$$
Indeed each stabilizer of size $s$ contributes $s$ constituents per orbit of $p^2/s$ labels. Overlap is equivalent to twisting. To see necessity, the ratio of central characters is trivial on $T[n]$ by the common constituent, hence factors through $T^n$ and extends to $T$. Align centers by the resulting twist. The nonzero space of bounded $H$-intertwiners now carries the action of $T/T^n$ and any nonzero eigenvector gives a determinant twist. Sufficiency is immediate.

* Over the wild field of §4 take $P$ as there and three cosets $P,\tau P,\tau^{-1}P$ with $\tau$ of residue order ten. Modulo $P$ any extra translation would belong to the cyclic group of order ten and have order dividing three. Thus $n=27$ works with exactly $P$. Mark two orbits. This is a nonzero even label fixed by all translations and nongeneric (odd rank has one Whittaker datum). The restriction has nine summands, each once.
* Over $k=\mathbf Q_2$ and $D/k$ unramified quadratic, $T\simeq C_3\times C_2\times\mathbf Z_2$ by the deep logarithm, rank one and absence of fourth roots of unity. Take all four quadratic-or-trivial characters $P$, and the two cosets $P,\tau P$ for a residue character of order three. Pull back by $q$ and multiply every line by the unramified character taking 2 to $-1$. This common factor supplies the even-rank sign. No extra translation preserves a two-element subset of $C_3$. Mark just one orbit. This gives a nongeneric member for the chosen datum with four distinct constituents, excluding a single constituent twice. Here $N=128,A=4,C_1=16$ and the total is $16+36+22=74$.

## 4. Audit of the wild nine-line example

With $u^2=u+1$, $K=\mathbf Q(u)$, $A_0=3+4u$, $B_0=11+4u$, take $F=K(\sqrt{A_0B_0})$, $E=F(\sqrt{-A_0})$. Both radicands before negation are totally positive of distinct prime norms 5 and 149. At odd primes at least one negative radicand is a unit and either suffices over $F$. At 2 both are $1\bmod4$, giving étale quadratic algebras by half-shift. At 3 both reduced norms are 2, hence both nonsquares over $\mathbf F_9$ while the product is square. This gives two inert places of residue size nine. At 89, $u=10$ gives $43,51$ with product $18^2\bmod89$ and both negatives nonsquare. The two places are usable independently. The minimal real degree claim for finite-unramified CM and this inert residue degree follows from the reciprocity test on $-1$ and splitting of the totally positive principal prime $(3)$ in the quadratic-base case.

At the chosen $v\mid3$ first principal units modulo second in $T$ give the trace-zero part of $\mathbf F_{81}/\mathbf F_9$, since $q$ induces $x\mapsto x-x^9$. After choosing a generator over $\mathbf F_9$, the two trace characters with coefficients $1,u$ are independent. The trace Gram matrix modulo 3 has rows $(2,1),(1,0)$ and determinant $-1$. Their span $P$ has eight nontrivial characters, each of exponent-two conductor also on pullback, total conductor exponent 16 with zero monodromy. This says nothing about fixed-vector dimensions.

The positive relevance condition for $U(I_9)$ gives 256 even marks. A nonzero invariant mark for one direction consists of two affine lines parallel to it. Thus the numbers of marks with stabilizers of sizes $9,3,1$ are $1,12,243$. The restriction counts are $9,3,1$ respectively by §1, yielding $9+12+27=48$. The original Whittaker argument independently works for the zero mark. In particular there is no hidden multiplicity factor of nine for a specified constituent.

**Global checks.** The compact prescriptions in the source extend. Indeed $A_0=u^2(2+u)$ gives $K(\sqrt{-A_0})=\mathbf Q(\zeta_5)$, and the degree-eight field $E$ has just $\mu_{10}$ by unramifiedness at 2 and 3 and the degree bound with $\mu_5$. These roots form the entire rational intersection with the prescribed product of compact subgroups by Kronecker. Opposite CM embeddings over each embedding of $K$ cancel on them and all chosen finite characters have order prime to ten. Extend by compact abelian duality. The resulting pullbacks $\lambda,\mu$ have infinity weights $1,3$ in half-angular notation. A relation $\lambda^a\mu^b=1$ requires $a=-3b$ and $3\mid b$ by $v$, excluding nonzero relations of coordinate size at most eight. The nine lines $\lambda^a\mu^b$ for $a,b=-1,0,1$ have product one and distinct weights $-4,\ldots,4$. Compact alternating signs cancel across four real places ([Ichino, §5.3.1](https://arxiv.org/pdf/2002.09148#page=12)). Reversing the order preserves the alternating pattern. At each tame place the order-nine rotation has free orbit on the adjacent-pair marks. Elsewhere nonsplit finite lists are scalar with one positive label. Split unramified lists can have only cyclic unramified translations. The spherical restricted constituent is unique by the determinant-unit argument of the source, or by the one-dimensional fixed space upstairs after excluding ramified spherical twists by inertia.

**Shorter exhaustion test.** Use [Chen–Zou, Theorem 2.1](https://ems.press/content/serial-article-files/51452?nt=1#page=8) for any competing upstairs copy with local restriction overlap. Good standard lists agree up to scalars by the twist test, and different absolute values within a longer Arthur string are impossible at a good split place. For the resulting distinct unitary cuspidal blocks $\Pi_i$ use first the *zero* difference in the Rankin product. Writing $I=\{-1,0,1\}^2$ and $L_h=\lambda^{h_1}\mu^{h_2}$, outside a finite set one has
$$
 \prod_{i,j}L^S(s,\Pi_i\times(\Pi_j^\vee\otimes L_h^{-1}))
 =\prod_{x,y\in I}L^S(s,L_{x-y-h}).
$$
At $h=0$ the right pole order is nine. For each nontrivial factor here and for $h\in I-I$ its character and square are nontrivial by bounded independence. Nonvanishing at one follows from the Euler logarithm inequality $3+4\cos t+\cos 2t\ge0$ applied to zeta, the character and its square with powers $3,4,1$ in absolute value. The left pole order is at most the number of blocks by [Rankin–Selberg, Cogdell Lecture 4, Theorem 4.2](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48). Thus all nine are lines **before** any nonzero difference test. For nonzero $h$ in the difference box the lower bounds $(3-|h_1|)(3-|h_2|)$ sum to 72 and no ordered pair qualifies twice. All ratios therefore occur in the box. Divide by a fixed line. The nine resulting exponent vectors have coordinate diameters at most two by bounded independence applied to differences minus tested exponents. They fill a translated square. Its central character line is conjugate-orthogonal by generic parity and descends along $q$ by Hilbert 90. Untwisting aligns the packet.

For clarity the passage to copies uses compactness, not just local overlap. On the compact adelic quotients disintegrate probability over the determinant using the first-coordinate diagonal section. For two smooth finite-level, finite-real-type vectors the fibre inner product has finite Fourier expansion, by compact open invariance and finite circle types. Its coefficients are upstairs inner products against automorphic determinant twists. No nonidentity global translation preserves the square since such translations have finite order but every nonidentity ratio has nonzero infinity weight. Hence evaluation at determinant one is isometric on each admitted copy and orthogonal across aligned words. Restrictions are dense by continuous extension from the closed fibre and uniform approximation by finite types and levels. On each individual competing copy restriction is bounded by the Fourier calculation and finiteness of the global self-twists ([Labesse–Schwermer, Lemma 5.1.1](https://arxiv.org/pdf/1812.03033v2)). Projection to any missing irreducible copy would therefore give a local overlap everywhere by slicing and force alignment as above. Within one word the prescribed restricted tensor occurs once by local multiplicity one and uniqueness of the spherical reference line almost everywhere, taking intersections of local isotypic projections.

For the generic wild mark one must thus count ordered choices of cycle edges whose mod-two boundary vanishes by Theorem 2.6. Fourier inversion on even marks gives
$$
 2^{-8}\sum_{j=0}^4\binom9{2j}(9-4j)^k
$$
since spins modulo overall reversal with $2j$ changes have energy $9-4j$. The answer counts copies of **one** restricted tensor. Its validity uses the cited global inputs and no arithmetic Langlands conjecture.

## 5. Reproducible finite controls

The code independently enumerates stabilizers by translating subsets and counts zero boundaries by unordered edge multiplicities with multinomial weights. It tests the finite arithmetic and combinatorics only.

~~~python
from itertools import product, combinations_with_replacement
from collections import Counter
from math import factorial, prod, comb

assert (10**2-10-1)%89 == 0 and (43*51-18**2)%89 == 0
assert [pow(-a,44,89) for a in (43,51)] == [88,88]
assert [a*a+4*a-16 for a in (3,11)] == [5,149]
assert [(a,b) for a,b in product(range(-8,9),repeat=2)
        if a+3*b==0 and b%3==0] == [(0,0)]

def audit(p,r):
    pts=list(product(range(r),range(p),range(p)))
    translations=[[(i,(x+a)%p,(y+b)%p) for i,x,y in pts]
                  for a,b in product(range(p),repeat=2)]
    count=Counter()
    for bits in product(range(2), repeat=len(pts)):
        if sum(bits)%2: continue
        S={x for x,t in zip(pts,bits) if t}
        count[sum({y for y,t in zip(row,bits) if t}==S
                  for row in translations)]+=1
    return dict(count), sum(s*s*c for s,c in count.items())//(p*p)

assert audit(3,1)==({9:1,3:12,1:243},48)
assert audit(2,2)==({4:4,2:36,1:88},74)
for k in range(7):
    total=0
    for word in combinations_with_replacement(range(9),k):
        d=Counter(word)
        if all((d[i]+d[(i-1)%9])%2==0 for i in range(9)):
            total+=factorial(k)//prod(factorial(t) for t in d.values())
    assert 256*total==sum(comb(9,2*j)*(9-4*j)**k for j in range(5))
    print(k,total)
~~~

The decisive distinction is between a scalar commutator and a permutation of labels. Duality controls the former in odd order. For elementary quadratic translations on lines the compensation place makes the global commuting action detect precisely that same local scalar.
