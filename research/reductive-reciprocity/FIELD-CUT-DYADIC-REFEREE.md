# A referee check of the auxiliary-label bound and the Gaussian dyadic threshold

**Decision.** Accept the finite theorems in [Sharp Auxiliary](https://github.com/jawest/langlands-atg/blob/275d2def109ac8803df0d38348f95be530e7c9cc/research/reductive-reciprocity/FIELD-CUT-SU-SHARP-AUXILIARY.md) and [Dyadic Threshold](https://github.com/jawest/langlands-atg/blob/275d2def109ac8803df0d38348f95be530e7c9cc/research/reductive-reciprocity/FIELD-CUT-SU-DYADIC-THRESHOLD.md). Accept their spectral interpretations relative to the packet inputs in §4. Two qualifications matter. The universal bound is attained for every length $k\ge3$ only at the specified Mersenne dimensions. The dyadic budget measures the character $\lambda_2$ in an ordered progression of lines. It is not an intrinsic newform level on the special unitary group.

Here are independent proofs, including a stronger classification within one copy of the bound, an exact dimension-five optimum, and a calculation of several different conductors. No assertion concerns unrestricted multiplicities on a group with a fixed number of ramified places.

## 1. Rigidity within one copy

For odd $n\ge3$ let $W$ be the even subspace of $\mathbf F_2^n$, with rotation $T$. Take $k$ orbits $A_i$ of vectors in $W$, counting distinct vectors once per orbit. Let $N(a)$ count ordered choices summing to $a$. Put
$$
 U_k=\begin{cases}
 (n^k+n)/(n+1)& k\text{ even},\\
 (n^k+1)/(n+1)& k\text{ odd}.
 \end{cases}
$$

**Stronger finite theorem.** For $k\ge3$ either all the orbits are one common $B\setminus\{0\}$ for an invariant binary subspace of size $n+1$, or
$$
                         N(a)\le n^{k-3}(U_3-2)
                                      \le U_k-2.
                                                        \tag{1}
$$
On the common orbit the count is zero outside $B$ and on $B$ equals
$$
             \frac{n^k+(-1)^k((n+1)\mathbf1_{a=0}-1)}{n+1}.
                                                        \tag{2}
$$
Thus both $U_k$ and $U_k-1$ force the common orbit. At even length the larger count requires zero and the smaller one any nonzero target in $B$. At odd length these roles reverse.

**Proof.** A short orbit has at most $n/3$ points. In a triple containing one, another slot is forced by the first two, giving at most $n^2/3\le U_3-2$. Every full orbit sums to zero because its words have even weight. Write three full orbits as $A,C,D$.

For $x\in A$ the number of pairs is $|C\cap(a+x+D)|$. At most one $x$ gives $n$, because an odd set has no nonzero translation period. Therefore $N\le n+(n-1)^2=U_3$. If a full intersection occurs, summing its elements gives $a=x$ and $C=D$. All the other pair counts are even by interchange of the two entries.

Suppose $N\ge U_3-1$. If a full intersection occurs in any slot, the total is odd and thus equals $U_3$. In that case there must be a full intersection in every slot, so $A=C=D$, $a\in A$, and all remaining counts are $n-1$. By rotation every nonzero difference of $A$ occurs $n-1$ times. Counting ordered pairs gives $|A+A|=n+1$.

In the other case $N=U_3-1=n(n-1)$ and every intersection in every slot has size $n-1$. For distinct $x,y\in A$, the two translates of $D$ intersect inside $C$ in at least $n-2$ points. Hence
$$
 |D\cap(D+x+y)|\ge n-1
$$
by evenness for a nonzero shift. There are only $n(n-1)$ ordered distinct pairs from $D$, so $|A+A|\le n+1$. The reverse inequality holds since two different translates $A+x,A+y$ are distinct sets of size $n$ inside $A+A$. The same argument gives the corresponding sizes for $C,D$ and also $A+A=D+D=C+C$ by containment and cardinality.

In both cases put $B=A+A$. For every $u=x+y\in B$, the two translates $A+x,A+y$ inside $B$ intersect in at least $n-1$ points. Thus any two $u,v\in B$ admit a common $z\in A$ with $z+u,z+v\in A$, proving $u+v\in B$. Hence $B$ is a subspace. Each orbit lies in one coset, necessarily $B$ by odd size and zero sum. A full orbit omits zero, so all are $B\setminus\{0\}$.

For $k>3$, any list failing the common-orbit condition contains a triple failing it. Fix the remaining entries. This proves the first inequality of (1). The second follows successively from $U_j=nU_{j-1}$ for even $j$ and $U_j=nU_{j-1}-(n-1)$ for odd $j$. Finally Fourier inversion on $B$ with sums $n,-1$ gives (2). This avoids any issue of rounding an odd moment. The original fourth-moment argument is consistent with this proof. At $k=1$ the test is membership. At $k=2$ equality $n$ forces full translated equality and hence zero target by summation.

The common orbit exists precisely for $n=2^r-1$. Order $\mathbf F_{2^r}^\times$ by powers of a primitive element and evaluate binary linear functionals. Nonzero words have weight $2^{r-1}$ and form one full orbit. In fact there are $\varphi(n)/r$ such subspaces in the given coordinates: rotation acts irreducibly on each by transitivity, with eigenvalue of order $n$. In the regular binary cyclic module each primitive irreducible factor occurs once since $n$ is odd. Its degree is $r$ since $2^j-1<n$ for $0<j<r$. All these factors lie in the even subspace. They intersect pairwise only at zero.

## 2. Where “sharp” stops — dimension five

For $n=5$ the exact maximum for every $k\ge3$ is
$$
 \begin{cases}
 (5^k+5\cdot3^k+10)/16& k\text{ even},\\
 (5^k+3^{k+1}+2)/16& k\text{ odd}.
 \end{cases}                                             \tag{3}
$$
Use one repeated nonzero orbit and take zero for even $k$, a point in that orbit for odd $k$.

Indeed the three nonzero orbits have size five and each spans $W$, since the fifth cyclotomic polynomial is irreducible over $\mathbf F_2$. For a nontrivial character, the orbit sum is $1$ or $-3$ by the zero vector sum and spanning. Parseval gives five occurrences of $-3$ among the 15 nontrivial characters. These form one dual orbit. The three resulting dual orbits are distinct by Fourier inversion. On the dual orbit paired with $A$ the sum of characters evaluated at nonzero $a$ is $-3$ for $a\in A$ and $1$ otherwise, again by inversion of the indicator of $A$. This gives (3) for a repeated orbit and shows the prescribed targets are best.

For positive usage of at least two nonzero orbits and no zero letter, write the three usage counts as $k_i$. The absolute nontrivial Fourier contribution before division by 16 is at most $5\sum_i3^{k_i}\le5(3^{k-1}+4)$ by convexity. This is below the nontrivial term in (3) for $k\ge3$. A singleton zero slot gives at most $5^{k-2}$ by forcing another letter. This completes the proof. In particular the first odd maximum is 13, far below $U_3=21$.

## 3. The Gaussian filtration and exactly which targets survive

Return to $E=\mathbf Q(i)$, $n=2^r-1$, $r\ge3$, $m=(n-1)/2$. Fix the infinity character $z/\bar z$ and at $k\ge3$ selected primes $p\equiv-1\bmod 4n$ take residue characters of exact order $n$ on $\mathbf F_{p^2}^\times/\mathbf F_p^\times$. All other finite unit characters outside 2 are trivial. Require $\lambda$ trivial on base idèles. At 2 write $\pi=1+i$, $\mathcal O=\mathbf Z_2[i]$ and $c=a_E(\lambda_2)$, using the $\pi$-adic exponent.

At a selected prime the classes of $i,\pi$ have order dividing four and the selected character kills both. Principal idèles give $\lambda_2(i)=-1$ and $\lambda_2(\pi)=-i$. The latter is consistent with $\pi^2=2i$. Conversely choose any unit character killing rational units with that value on $i$. For a finite idèle $y$ choose a Gaussian generator $w$ of its ideal and put $\lambda_f(y)=(w/\bar w)^{-1}\theta(y/w)$ for the prescribed unit product $\theta$. Independence follows from the four Gaussian units, and rational generators give base triviality. At a split prime the projected uniformizer value has infinite order by the opposite valuations of a Gaussian prime and its conjugate, unaffected by any roots of unity from $\theta$.

For $C\ge2$, $h=\lfloor C/2\rfloor$, the quotient of units by rational units and $1+\pi^C\mathcal O$ is
$$
                \langle i\rangle\times\langle g\rangle
                   \simeq C_2\times C_{2^{h-1}},\qquad g=-1+2i .
$$
Indeed its size is $2^{C-1}/2^{\lceil C/2\rceil-1}=2^h$. For odd real and even imaginary coordinate, congruence to a rational unit requires divisibility of the imaginary part by $2^h$, and suffices: at odd $C$ adjust the rational approximation by $2^h$ if needed to give the two quotient coordinates equal parity. Squaring $g$ successively increases the imaginary valuation by exactly one, and reduction modulo $\pi^2$ separates its powers from $i$. Thus exponent one is impossible, all attainable conductors are even, and at **exact** $c=2h$ the value on $g$ has order $2^{h-1}$. There is one choice for $h=1$, and $2^{h-2}$ choices for $h\ge2$. The order of the full local character is
$$
                         L=\max(4,2^{h-1}).
$$
In particular three different budgets $c=2,4,6$ give exactly the same partition of the indices by equality of local lines. Using unit order alone at $c=2$ would give the wrong partition.

For the spectral rule of §4 the target is $a=t+b$, where $t_j=(j+m)\bmod2$ and $b$ ranges over even vectors constant on equal residues $j\bmod L$, for $0\le j<n$. Because $L$ is even, so does $a$. The target zero always works by taking $b=t$. For a nonzero target in a maximizing $B$ and $L<n$, the vector $a+T^L a$ has $n-L$ consecutive zero coordinates, up to orientation. Now $L\le2^{r-1}$ and $n-L\ge r$ for $r\ge3$. An invertible shift on an $r$-dimensional space propagates $r$ consecutive zeros in both directions by Cayley–Hamilton. Thus $T^La=a$, impossible by full period. All targets become available at $L>n$, equivalently $c\ge2r+2$.

Consequently, in this fixed family, even $k$ gives maximum $U_k$ at every budget $C\ge2$. Odd $k$ gives $U_k-1$ below $2r+2$ and $U_k$ from there on. **Every odd-length maximizer below threshold has $b=t$ and one common punctured subspace orbit**, by (1)–(2). At or above threshold an odd-length optimum requires $b=t+a$ with $0\ne a\in B$ and the same common orbit. For each exact conductor permitting the optimum there are $n\varphi(n)/r$ such odd-length orbit/label pairs per fixed inducing character. These count data, without claiming inequivalence across changes of the inducing character. A single fixed target cannot optimize both parities once the larger budget is allowed.

The exclusion $r=2$ matters: at $n=3$ one already has $L=4>n$ at $c=2$. The prices here also do not apply if one is allowed another prime with a distinct-line packet.

## 4. Audit of the spectral bridge

Here and only here assume the quasi-split and pure-inner unitary packet results used in [Odd Referee](https://github.com/jawest/langlands-atg/blob/275d2def109ac8803df0d38348f95be530e7c9cc/research/reductive-reciprocity/FIELD-CUT-SU-ODD-REFEREE.md) and [Other Fields](https://github.com/jawest/langlands-atg/blob/275d2def109ac8803df0d38348f95be530e7c9cc/research/reductive-reciprocity/FIELD-CUT-SU-OTHER-FIELDS.md). The following checks explain why a nonzero dyadic mark, or a freely chosen auxiliary mark, does not invalidate the counting rule.

* Use [Chen–Zou, JEMS 27 (2025), Case U1, Theorems 2.1 and 2.6, (2.2)–(2.5)](https://ems.press/content/serial-article-files/51452?nt=1#page=7) for weak elliptic support of all competitors and the full generic elliptic near-equivalence class with trivial global character and multiplicity one. Here generic means Arthur lengths one. No Whittaker model at compact infinity is required. Retain their [pp. 4771–72 qualification](https://ems.press/content/serial-article-files/51452?nt=1#page=3) about the underlying quasi-split classification, local intertwining relation and twisted weighted fundamental lemma. This report does not independently close those dependencies.
* For the positive finite spaces use [Chen–Zou, local Theorems 2.5.1(2),(5),(9) and 2.5.3](https://arxiv.org/pdf/2008.01771#page=6) and [Mok, Theorem 2.5.1 and Remark 3.2.3](https://arxiv.org/pdf/1206.0882#page=49). The twist rule transports the enhancement itself. Residue characteristic two is allowed in characteristic zero. The archimedean signs are those of [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13).

For the Gaussian family take $G=U((-1)^m I_n)$ and $H=SU(I_n)$. The scalar in the form leaves the group unchanged and its signed discriminant is one. For an odd-dimensional definite form over a general CM pair, rescale by the inverse signed determinant. Its new signed determinant is a norm since $1-n$ is even. Every finite nonsplit space then has positive pure sign. At each real place the space is positive definite for even $m$, negative definite for odd $m$. The $n$ lines $\lambda^{m-j}$ are unitary conjugate-orthogonal by base triviality, globally distinct by infinity, with product one. Their real half-angular exponents are $\rho_n$ and the compact representation is trivial with label $t$. Reversal of the order preserves $t$. The center acts trivially by the determinant rule for the untwisted embedding and Hilbert 90.

Each distinct nonsplit local line gives an orthogonal multiplicity group with one determinant bit. Its restriction to the global generators repeats the bit on every occurrence of that line. Scalar relevance is exactly even total weight counted with repetitions. At unselected scalar places the odd multiplicity forces the zero bit. At 2 this gives exactly the allowed $b$ in §3. In the full order-$L$ group the local multiset is full cycles followed by a nonempty proper consecutive remainder, since odd $n$ is not divisible by $L$. A stabilizing translation must be a power of the ratio by following the trivial line. The remainder has a unique starting position immediately after a missing position. Therefore the only preserving twist is trivial. In particular two different allowed dyadic marks cannot merge upon restriction.

At each selected place the group of preserving translations is cyclic of order $n$ and twists rotate the labels by the local enhancement rule. If an orbit has $s$ distinct marks, restriction gives $n/s$ different constituents, each once. Indeed $G_v/(Z_G(F_v)H_v)=T_v/T_v^n$ is finite, where $T=U(1)$. Conjugation decomposes the commutant on restriction into the self-twist lines by Schur. For a cyclic stabilizer the powers of one normalized intertwiner span this commutative algebra. Likewise local overlap implies determinant equivalence: the two scalar characters agree on $T_v[n]$, so their ratio descends through powering to $T_v^n$ and extends to $T_v$. Align the centers, then decompose the intertwiner space under the finite quotient. This argument handles 2 without assuming general multiplicity-free restriction in wild settings. Compare [Adler–Prasad, Theorem 9(b)](https://arxiv.org/pdf/1806.03635v3#page=8).

**Auxiliary version.** For $[F:\mathbf Q]=d$ the real total is $dt$. On the norm-one torus take the product of the chosen circle coordinates at infinity. On the product of finite maximal compacts the only compatibility condition is cancellation on $\mu(E)$, since norm-one global units are roots of unity and the remaining valuation quotient is finite by the ideal class group. At one sufficiently large inert auxiliary place the norm-one residue group contains the injected roots of unity. The number of extensions of the required character grows as $(q+1)/|\mu(E)|$, so one can choose order greater than $n$. Its interval has no translation symmetry. The auxiliary bit vector $dt+a$ is always relevant and gives exactly target $a$.

To keep split components fixed on a finite set enlarge the split set until its valuations generate the finite quotient just mentioned. Let $U$ contain infinity, these full split groups and the other maximal compacts of $T$. Then $T(\mathbb A_F)=T(F)U$ and $D=T(F)\cap U$ is finitely generated by valuations and torsion. Chebotarev for complex conjugation in $E(\mu_n,D^{1/n})/F$ supplies inert primes where every element of $D$ reduces to an $n$th power in the norm-one residue group: each chosen root has modulus one and the chosen Frobenius inverts it. Order-$n$ residue characters therefore extend by one on $T(F)$ without changing the auxiliary component. Pull back along $x/x^c$. Over general fields a split ratio can have finite order $l$. There are $l$ preserving translations if $l\mid n$, otherwise only one by the remainder test. These groups are cyclic. The standard split spherical constituent is unique since a nontrivial determinant-unit character on the $SL_n(\mathcal O_v)$-fixed space would give a spherical ramified twist of an unramified GL representation. This supplies the reference tail. Finite tensor approximation proves each restricted product occurs abstractly once, since each local choice occurs once and the spherical lines agree almost everywhere.

**Actual multiplicities.** Write $[J]=J(F)\backslash J(\mathbb A_F)$ with invariant probability. Both groups are anisotropic. In diagonal coordinates use the rational determinant section $s$. For finite-level, real-type-finite continuous vectors upstairs, Fourier inversion at one of
$$
 z\longmapsto\int_{[H]}f(xs(z))\overline{g(xs(z))}\,dx
$$
gives
$$
 \langle f|_H,g|_H\rangle
    =\sum_{\eta\in\widehat{[T]}}\langle f,(\eta\circ\det)g\rangle .
$$
Rational conjugation makes the integral well defined, and finite level and compact real types make its Fourier expansion finite. The mean is the upstairs integral by right invariance. A contribution between two counted tensors forces the global lists to agree after translation by the pullback of $\eta$, by unramified comparison and uniqueness of character sums. An interval of powers of an infinite-order character admits no nontrivial translation. Thus $\eta=1$ by idèlic Hilbert 90. Counted words give orthogonal isometric copies even after restriction. This argument allows every upstairs central character initially.

For exhaustion, continuous extension from the closed identity fibre followed by finite-level and compact real-type approximation makes the restrictions of algebraic spectral sums dense. Fixed level and bounded real types give finite dimension by compactness and the finite double coset description. Restriction on each isotypic space separately is bounded by the displayed formula and finiteness of automorphic self-twists [Labesse–Schwermer, Lemma 5.1.1](https://arxiv.org/pdf/1812.03033v2#page=10). A further orthogonal copy therefore forces a competitor with local overlap everywhere, by projecting and slicing on complementary factors.

Apply weak support. Good Satake lists over $E$ agree up to local scalars by the overlap test. At good inert places a twist retaining sphericity is unramified by spherical inducing support and unit Hilbert 90 on a hyperbolic pair. At split places this follows from inertia. Longer Arthur strings are excluded by the unequal absolute values of consecutive shifts at a good split place. Thus the competitor has distinct unitary cusps $\Pi_i$. Outside a finite set $D'$ cancel the local scalars to get
$$
 \prod_{i,j} L^{D'}(s,\Pi_i\times(\Pi_j^\vee\otimes\lambda^{-1}))
     =\prod_{u,v=-m}^{m}L^{D'}(s,\lambda^{u-v-1}).
$$
The right pole has order $n-1$ by Hecke nonvanishing. Each left pole is at most simple and requires $\Pi_i=\Pi_j\otimes\lambda$ by [Jacquet–Piatetski-Shapiro–Shalika, introduction](https://www.math.columbia.edu/~hj/Rankin%20Selberg%20convolutions.pdf#page=3) and [Cogdell, Lecture 4, Theorem 4.2](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48). Removing factors cannot increase pole order. These arrows have in- and out-degree at most one, with no cycles by determinants at infinity. Thus there are $n$ vertices and a single path, necessarily of characters. Its middle character is base-trivial by odd generic parity, hence descends by Hilbert 90 to a determinant twist. Untwist without changing restrictions. Local overlap now leaves exactly the counted orbits and the fixed auxiliary or dyadic member. Generic multiplicity one and abstract local multiplicity one prove the count for **each individual restricted tensor**, including the zero cases. This is not an application of a generic Whittaker theorem to compact infinity.

## 5. What the conductor budget buys

Let $K=\mathbf Q_2(i)$ here, and write $a_K$ for the conductor exponent measured by $\pi$. At exact $c=2h$ let $f_h(j)=a_K(\lambda_2^j)$ for positive $j$ and $v=v_2(j)$. The quotient in §3 gives
$$
 f_h(j)=
 \begin{cases}
 2h & v=0,\\
 2(h-v)&1\le v<h-1,\\
 0 & v\ge1,\ v\ge h-1 .
 \end{cases}
$$
Indeed the $i$-value disappears for even $j$ and the order on $g$ drops by the corresponding power of two. A residual nontrivial value on the uniformizer does not add ramification.

**Standard transfer.** For the determinant-one list the standard Artin exponent over $K$ is
$$
                   A_{\rm std}=2\sum_{j=1}^m f_h(j).
$$
It is the ordinary last-row newform exponent of the full $GL_n(K)$ base change. The principal congruence exponent of that GL representation is instead exactly $2h$. Here is a direct check of both, avoiding any transfer of newvectors between groups.

The GL representation is the full normalized principal series on the given unitary characters, irreducible by [Zelevinsky, Theorem 4.2](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf#page=20) since the singleton segments are unlinked. On the maximal compact the principal kernel at depth $s\ge1$ is normal, so in the compact induction model invariants exist precisely when every inducing character kills $1+\pi^s\mathcal O$. For the subgroup fixing the last row modulo $\pi^s$ the compact double cosets are upper triangular unit-group orbits on primitive rows modulo $\pi^s$ (use the last row of the inverse). For such a row $x$ put $d_0=s$, $d_i=\min(d_{i-1},v_\pi(x_i))$, so $d_n=0$. The possible diagonal units $u_i$ in the upper triangular stabilizer are independently specified by
$$
                        x_i(u_i-1)\in(\pi^{d_{i-1}}).
$$
This follows by solving for the upper entries of each column. Thus they are unrestricted for a zero drop, and otherwise congruent to 1 modulo $\pi^{d_{i-1}-d_i}$. A supporting orbit requires each drop at least the corresponding conductor. Conversely all such drops summing to $s$ occur, by taking entries $\pi^{d_i}$ modulo $\pi^s$. This gives the asserted minimum. At depth zero the representation is ramified. Neither exponent computes the first fixed space of a member on the ramified unitary group.

**Projective comparison.** A common character twist preserves the ratios but can change $A_{\rm std}$. For example at $c=2$ and $n=7$ the centered list has four odd powers and exponent eight. Translating the exponents by one gives three odd powers and exponent six. This leaves the centered determinant-one normalization. By contrast the largest conductor among ratios is $c$, intrinsic to the projective Weil list. The adjoint exponent over $K$ is $2\sum_{j=1}^{n-1}(n-j)f_h(j)$.

Over $\mathbf Q_2$ the adjoint Weil representation on $\mathfrak{sl}_n$ of the unitary parameter gives
$$
                 A_{\rm ad,F}=(n-1)(n+2)+
                         \sum_{j=1}^{n-1}(n-j)f_h(j).
$$
Indeed the parameter is a sum of conjugate-orthogonal lines, and one can take the orthogonal multiplicity forms diagonal, also for repeats. The outer action on the Lie algebra is negative transpose in this basis up to diagonal factors. Thus the trace-free diagonal gives $n-1$ copies of the quadratic character of $K/\mathbf Q_2$, each of conductor two. Every unordered off-diagonal pair gives the induction of its ratio and contributes $2+f_h(j)$ by the conductor induction formula. This remains true for coinciding lines. To see the formula directly, subtract the induction of the trivial character. In the lower-numbering Artin sum for a finite Galois extension realizing the characters, the trace difference vanishes off the index-two subgroup. On the subgroup the two conjugates give equal sums, cancelling the extra factor two in the inertia denominator since $K/\mathbf Q_2$ is totally ramified. Lower groups intersect to give the subgroup's lower groups. The remaining permutation representation contributes two by the discriminant $-4$. This uses the ordinary rank-one equality of Artin and unit conductors under local reciprocity, see [Serre, *Local Fields*, Chapters VI and XV](https://doi.org/10.1007/978-1-4757-5673-9).

| $n$ | minimum $c$ for even optimum | $A_{\rm std},A_{\rm ad,F}$ there | minimum $c$ for odd optimum | $A_{\rm std},A_{\rm ad,F}$ there |
|---:|---:|---:|---:|---:|
| 7 | 2 | 8, 78 | 8 | 44, 198 |
| 15 | 2 | 16, 350 | 10 | 124, 1134 |
| 31 | 2 | 32, 1470 | 12 | 316, 5790 |

These minima follow since the conductor sums increase with $h$, strictly already from $j=1$. At 31 the seven-prime optimum changes from 859,769,190 to 859,769,191, while eight primes permit 26,652,844,921 at $c=2$. The odd jump is a minimum budget for reaching the larger count. It does not mean that a chosen representation must acquire one extra fixed vector at that level. The comparison [Atobe–Oi–Yasuda, introduction](https://arxiv.org/pdf/2206.09515#page=1) assumes an unramified quadratic extension, odd residue characteristic and a generic tempered member. Here the extension is ramified dyadic and the mark can be nongeneric. No least congruence level for $SU(I_n)(\mathbf Q_2)$ follows from that result.

## 6. Reproduction

Both original scripts pass. The following separate check ranges over mixed orbit lists up to permutations of slots, retaining all targets. It prints the best count and the best count outside the common punctured-subspace case. For triples at $n=3,5,7,9$ the pairs are $(7,3),(13,13),(43,19),(25,25)$. At seven the next lengths give $(301,133),(2101,541)$.

~~~python
from itertools import combinations_with_replacement
from collections import Counter
def orbits(n):
    m=(1<<n)-1
    for x in range(1<<n):
        if x.bit_count()%2:continue
        A=frozenset(((x<<j)|(x>>(n-j)))&m for j in range(n))
        if min(A)==x:yield A
def simplex(A,n):
    return len(A)==n and all(x==y or (x^y) in A for x in A for y in A)
def check(n,k):
    u=(n**k+(1 if k%2 else n))//(n+1)
    best=outside=0
    for word in combinations_with_replacement(orbits(n),k):
        f={0:1}
        for A in word:
            g=Counter()
            for x in A:
                for y,w in f.items():g[x^y]+=w
            f=g
        same=len(set(word))==1 and simplex(word[0],n)
        best=max(best,max(f.values()))
        if not same: outside=max(outside,max(f.values()))
        for a,v in f.items():
            assert v<=u
            if v>=u-1:
                assert same and ((k%2 and v==u-(a==0)) or (not k%2 and v==u-(a!=0)))
    return best,outside
for n in (3,5,7,9):
    print(n,check(n,3))
for k in range(3,10):
    assert check(5,k)[0]==(5**k+(3**(k+1)+2 if k%2 else 5*3**k+10))//16
for k in (4,5):print(7,k,check(7,k))

for r in (3,4,5):
    n=2**r-1
    for h in (1,r+1):
        def f(j):
            v=(j&-j).bit_length()-1
            return 2*h if not v else (2*(h-v) if v<h-1 else 0)
        print(n,2*h,2*sum(f(j) for j in range(1,n//2+1)),
              (n-1)*(n+2)+sum((n-j)*f(j) for j in range(1,n)))
~~~

The finite inequalities and conductor arithmetic do not use the spectral classification. Their interpretation as actual multiplicities is restricted to the families and inputs of §4.
