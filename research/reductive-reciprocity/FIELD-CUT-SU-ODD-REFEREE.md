# Exact tempered multiplicities on definite special unitary groups of odd degree

Independent review of [*A cycle formula for tempered multiplicities on definite SU(n)*](https://github.com/jawest/langlands-atg/blob/ad1b879b44adf160da5759ecfe978d616f0cfb02/research/reductive-reciprocity/FIELD-CUT-SU-ODD-CYCLE.md).

**Verdict.** The formula survives for every odd $n=2m+1\ge3$, composite degrees included, at the level of the published packet inputs below. A single twisted Rankin–Selberg product forces the entire competing support. One can also allow periodic markings. They change the number of different restricted representations and must not be counted as extra copies of one representation. The analytic citation in the draft needs supplementation.

## 1. Statement and inputs

Let $E=\mathbf Q(i)$, $G=U((-1)^m I_n)$, $H=SU(I_n)$, $T=U(1)$, and $q(x)=x/\bar x$. The matrix group $G$ is unchanged by the scalar in the form. Write $[J]=J(\mathbf Q)\backslash J(\mathbb A)$ with invariant probability. These quotients are compact by definiteness and anisotropy. For $G,H$ there are no proper rational parabolics, so discrete and cuspidal multiplicity agree.

Choose $k$ different rational primes forming $S$, all $-1\bmod 4n$. Use the character and unselected local members in §2. Let
$$
 A=\{b\in\mathbf F_2^n:\sum b_j=0\},\qquad
 t_j=(j+m)\bmod 2\quad(0\le j<n).
$$
At each $p\in S$ choose any rotation orbit $O_p\subset A$, and put $d_p=n/|O_p|$. For each orbit take one member upstairs and one irreducible constituent of its restriction locally. This specifies a tensor $\sigma$ downstairs, independently of whether the choices occur globally. Then the $\prod d_p$ different tensors obtained by varying the constituents each have multiplicity
$$
                  \#\{(b_p)\in\prod O_p:\ \sum b_p=t\}.              \tag{1}
$$
The count uses **distinct words**, even for periodic markings. A zero on the right is a genuine absence. These tensors are tempered, trivial at infinity and on the adelic center of $H$, spherical outside $S\cup\{2\}$, and fixed at 2 for given $n$.

For all $O_p$ the orbit of $e_0+e_1$, every $d_p=1$. For $k\ge m$ the resulting tensor occurs with multiplicity
$$
      k![z^k]\,e^z(\sinh(2z)/2)^m
       =4^{-m}\sum_{j=0}^m(-1)^j {m\choose j}(n-4j)^k.            \tag{2}
$$
In particular fixing the group and real type does not bound these multiplicities when finite ramification varies.

**Inputs and limits.** Use [Chen–Zou, JEMS 27 (2025), pp. 4773–4780, (2.2)–(2.5), Theorems 2.1 and 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=5), Case U1. Theorem 2.1 attaches an elliptic support with the evaluated parameter at almost every place. Theorem 2.6 describes the full generic near-equivalence class by the trivial global character, once per admitted tensor. The totally imaginary condition of their special Proposition 2.8 is absent from these statements. See also their p. 4771 on quasi-split dependencies, including the local intertwining relation and twisted weighted fundamental lemma. This review invokes the cited results with those dependencies. It does not verify their foundational proofs. No full nongeneric multiplicity theorem, arithmetic reciprocity beyond character theory, or classification for $H$ is required.

## 2. Character, center and packet

Use $\lambda_\infty(z)=z/\bar z$. At $p\in S$, $p$ is inert and the cyclic quotient $\mathbf F_{p^2}^\times/\mathbf F_p^\times$ has order $p+1$ divisible by $n$. Choose a character of exact order $n$ inflated to units. The classes of $i$ and $1+i$ have order dividing four and so are killed. At 2 send a unit $u$ to the unique element of $\mu_4$ congruent to $u/\bar u$ modulo $4\mathbf Z_2[i]$. Indeed $x^2+y^2=1$ forces one odd coordinate and one divisible by four, by reduction modulo eight. The four reductions are distinct. This rule is multiplicative, trivial on rational units, and sends $i$ to $-1$. Let $\theta$ be the product of these unit characters, trivial on the remaining unit groups. For a finite idèle $a$ set
$$
                 \lambda_f(a)=\lambda_\infty(w)^{-1}\theta(a/w)
$$
where $w$ generates its fractional ideal. The Gaussian integers are principal and $\lambda_\infty\theta$ kills all Gaussian units. Thus $\lambda$ is well defined, continuous and trivial on principal idèles. Rational generators show triviality on base idèles. In particular $\lambda^c=\lambda^{-1}$.

At each selected prime $\lambda_p$ has exact order $n$ and value one on the uniformizer $p$. At other odd inert primes it is trivial. At 2 it has order four with value $-i$ on $1+i$, independent of $S$. At each split prime the value on the uniformizer in one projection is $\bar\pi/\pi$ times a root of unity for a Gaussian prime generator $\pi$. Its valuation at $(\pi)$ is nonzero, so the projected character has infinite order. In particular the entire global character has infinite order.

Take the ordered global lines $\lambda^{m-j}$ for $0\le j<n$. They are distinct, unitary and conjugate-orthogonal since rank-one positive Asai is base restriction. Their product is 1. The group has positive pure sign at every finite nonsplit place by $(-1)^m\det((-1)^mI_n)=1$. For this quasi-split local space [Mok, Theorem 2.5.1(b),(c)](https://arxiv.org/pdf/1206.0882#page=32) with untwisted embedding identifies the pullback by $q$ of the central character with the determinant of the parameter. This is 1 on every member. Hilbert 90 gives trivial central character, also directly true at split places by GL and at infinity by the trivial representation computed below. Hence the restrictions are trivial on $Z_H(\mathbb A)$, not merely on the rational center. As an independent check for occurring tensors, a global central character trivial at all split places must be trivial. Its pullback to $E$ has Euler product differing from $\zeta_E$ at most at 2 and primes of squared norm, with nonzero convergent ratio near 1, forcing triviality by Hecke theory.

At infinity the Harish-Chandra entries in decreasing order are $(m,m-1,\ldots,-m)$, equal to the compact half-sum of positive roots. [Ichino, §§5.2–5.3.1, pp. 13–14](https://arxiv.org/pdf/2008.06174v2#page=14) assigns sign $(-1)^j$ on the positive definite form and $(-1)^{j+1}$ on the negative one in zero-based indexing. Thus the representation is trivial with label $t$. Its weight as a bit vector is $m$ for even $m$ and $m+1$ for odd $m$, always even. Using positive definite signs regardless of $m$ while keeping all finite signs positive would fail the scalar test for odd $m$.

At selected places the $n$ lines remain distinct of orthogonal sign. Local components are generated by their reflections, and the scalar is their sum. The positive form allows exactly $A$, each label once. Global reflections map to the respective local reflections. Outside $S$ take the zero label at field places, also at 2 where coincident lines are grouped by type. Pullback of zero remains zero. At good inert primes the scalar parameter has component group from $O(n)$ with the central $-I$ in its negative component, so the allowed character is unique and spherical. Split places use ordinary GL and contribute no sign. Thus the global rule of Theorem 2.6 is precisely $\sum b_p=t$. Every list satisfying it gives one irreducible copy upstairs.

## 3. Rotation and restriction

The essential input on enhancements is [Chen–Zou, Representation Theory 25 (2021), Theorem 2.5.1(2),(5),(6),(9), Theorems 2.5.3 and 2.5.5, author version pp. 5–8](https://arxiv.org/pdf/2008.01771#page=5). Property (9) transports the label by the component identification under tensoring by the pullback via $q$. Quasi-split positive spaces suffice, including residue characteristic two. This is an assertion about the character of the component group, stronger than preserving the packet. There is a unique Whittaker datum in odd rank.

Write $\lambda_p=\xi_p\circ q$ at a selected prime. Twisting by $\xi_p\circ\det$ moves the line with index $j$ to $j-1\bmod n$, hence the bit at position $i$ becomes $b_{i+1}$. Reordering does not introduce a permutation sign. The same reflection now belongs to the translated line, and changing the reordering intertwiner by the centralizer acts trivially on its characters. This preserves the generic zero label as required. Every parameter-preserving determinant twist is a power of this one by following the trivial line. The member stabilizer is the rotation stabilizer, cyclic of order $d_p$. In particular the edge stabilizer is trivial since a nontrivial translation fixing an unordered pair would interchange the two points and have order two.

Outside $S$ all determinant self-twists are trivial. This follows from the scalar parameter at unselected odd inert primes. At 2 a self-twist has order dividing $n$ by testing scalar matrices, and its pullback is a ratio of powers of $\lambda_2$, of order dividing four. Coprimality suffices. At a split place a translation preserving the finite interval in an infinite cyclic group is trivial. At infinity powering by $n$ is surjective on the circle.

Here and below $G_v,H_v,T_v$ denote local points. The determinant section is $s(a)=\mathrm{diag}(a,1,\ldots,1)$, and
$$
                 G_v/(T_v H_v)=T_v/T_v^n .
$$
This group is finite even at primes dividing $n$, by the local unit filtration and the valuation factor in the split case. The bounded commutant of $H_v$ on an irreducible unitary $G_v$-space equals that of $T_vH_v$. Conjugation decomposes it under this finite abelian quotient into self-twist spaces of dimension one for each actual self-twist, by Schur. Smooth equivalences here can be made unitary by uniqueness of invariant norms. For a cyclic stabilizer of order $d$ choose a unitary intertwiner for a generator. Its $d$th power is scalar, so after rescaling its powers span the commutant, which is commutative of dimension $d$. The minimal projections therefore give exactly $d$ inequivalent summands, each once. This proof works for nongeneric members without using Whittaker uniqueness.

Only finitely many factors split. For each choice of summands the incomplete tensor product is irreducible since its commutant commutes with the full bounded operator algebra on every finite block. Compressing to finite blocks with reference tail gives consistent scalars and their union is dense. Different choices give inequivalent tensors by local slicing. Orbit changes preserve these same representations by determinant twisting. The compact type and center were checked in §2. Temperedness follows locally from bounded parameters and restriction through the open finite-index subgroup $T_v H_v$, whose quotient by the scalar group is $H_v/Z(H_v)$. Indeed the tempered matrix-coefficient integrability bounds modulo the center restrict to this subgroup. A good spherical vector stays fixed by the corresponding hyperspecial subgroup of $H_v$.

## 4. Actual orthogonal embeddings and the converse

Take smooth finite-level, real-type-finite vectors $f,g$ in the chosen upstairs copies. They have unique continuous representatives by convolution with level and compact isotype projections, since the invariant measure has full support. On $[T]$ put
$$
 P(a)=\int_{[H]}f(hs(a))\overline{g(hs(a))}\,dh .
$$
The section is rational and multiplicative. A rational change of representative acts on $[H]$ by conjugation preserving probability. The resulting continuous function integrates to $\langle f,g\rangle_{[G]}$ since the iterated probability is invariant under both $s(T(\mathbb A))$ and $H(\mathbb A)$. Its Fourier coefficient at $\eta$ is $\langle f,(\eta\circ\det)g\rangle$. Nonvanishing forces equivalence after twisting since multiplication takes a closed copy to an irreducible copy of the twist. Equivalence forces $\eta_v=1$ outside $S$ by §3. But $T(\mathbf Q)$ is dense in $\prod_{p\in S}T_p$, by local Hilbert 90 followed by simultaneous approximation in $E^\times$. Thus $\eta=1$, even with periodic markings. Local stabilizers do not produce global ones.

Fourier uniqueness and continuity give $P(1)=\langle f,g\rangle$. Distinct admitted words give inequivalent upstairs representations by their different labels at some selected place. Restriction therefore extends from the indicated dense vectors isometrically on each copy with mutually orthogonal closed images. There is no evaluation of arbitrary $L^2$ functions on a null fibre. This proves the lower bound in (1).

For the converse the following argument avoids any global bound on restriction. The fibre over 1 is exactly the compact embedded $[H]$, since a rational determinant can be removed by the section. Extend its continuous functions by Tietze, then approximate uniformly by finite-level averages and compact real Peter–Weyl sums. Each fixed-level, finite-real-type space is finite dimensional by compactness and finite double cosets. Thus restrictions of the algebraic spectral sum are dense.

Suppose there is another copy of $\sigma$ orthogonal to all the constructed ones, including the case where none was constructed. By density some upstairs irreducible copy has a nonzero map on its smooth, real-type-finite vectors by restriction followed by projection to this extra copy. This map intertwines $H(\mathbb A)$ there. For each $v$ take a pure input tensor with nonzero image, hold its other factors fixed and slice the image against a complementary tensor giving nonzero output at $v$. Such inputs span the algebraic space by restricted tensor factorization. The resulting nonzero $H_v$-map has smooth image at a finite place since the input is smooth. Compose with the inclusion of the chosen summand into the reference local $G_v$-representation. Its $H_v$-smooth vectors are $G_v$-smooth since the center acts by a smooth character and $T_vH_v$ is open, with multiplication onto it open. At infinity the spaces are finite dimensional.

Here is why even this algebraic overlap suffices. The scalar characters agree on $T_v[n]=Z(H_v)$ by the nonzero map. Their ratio descends along powering to $T_v^n$ and extends to a continuous character of $T_v$ by character extension from a closed subgroup. This is smooth at finite places. After aligning by a determinant twist, the map intertwines $T_v H_v$. The action on such maps factors through the finite abelian quotient of §3, so some eigencomponent is a nonzero $G_v$-intertwiner up to another determinant twist. Irreducibility gives local equivalence. No global choice of roots or compatibility of these local twisting characters is assumed.

The draft's alternative bounded-map step is also sound. An automorphic self-twist of a fixed upstairs representation has exponent dividing $n$ by scalars. At good places sphericality on both sides forces the twist unramified. One can see this without twist compatibility for nongeneric parameters. Embed the spherical irreducible in an unramified principal series by choosing the appropriate ordering, or use that it is a subquotient and project to a compact type. On a hyperspecial subgroup $K$, the unramified principal series restricts by Iwasawa decomposition to induction of the trivial character from $B\cap K$. A determinant character type there must be trivial on $\det(B\cap K)$, the maximal compact of $T_v$ (use the middle unitary coordinate at odd nonsplit rank). Thus the pullbacks are unramified off a fixed finite set and have bounded conductor there by local finiteness modulo $n$th powers. Ray class finiteness gives finitely many possibilities, infinity contributing no finite-order character. Fourier inversion for a single copy is then a finite sum bounded in absolute value by this number times the squared norm. Neither approach requires uniformity across the spectrum.

## 5. One twisted pole suffices

Take a competing copy as above. At almost every place both local representations are spherical, so their local connecting twist is unramified by the compact-type argument just given. At a good inert place it is trivial since the torus is compact. At good split places its effect is a scalar on the Satake multiset in one projection and the inverse in the other. Thus all ratios on the standard support over $E$ agree outside finitely many primes. We need no choice of a globally matching scalar at this stage.

Apply Chen–Zou Theorem 2.1 and (2.4). A global block of Arthur length $a>1$ supplies, for each of its unramified eigenvalues at a good split prime, a progression whose successive absolute values differ by the residue cardinality. All observed absolute values are one. This excludes such a block regardless of temperedness of the underlying cusp. Consequently the weak support is a sum $\Sigma=\boxplus_{i=1}^r\Pi_i$ of distinct unitary cusps on general linear groups over $E$, with $\sum n_i=n$. Here unitarity also follows by conjugate self-duality killing any real norm twist.

For a sufficiently large finite omitted set $D$ containing infinity form just
$$
 \prod_{i,j} L^D(s,\Pi_i\times(\Pi_j^\vee\otimes\lambda^{-1}))
       =\prod_{a,b=-m}^m L^D(s,\lambda^{a-b-1}).               \tag{3}
$$
Equality holds first by the unramified factors in a right half-plane, since the local scalars cancel, and then by continuation. The right side has pole order $n-1$ at 1. Precisely $n-1$ pairs have $a=b+1$. For a nonzero exponent the character $\nu=\lambda^{a-b-1}$ and its square are nontrivial by infinity. For real $s>1$ the Euler logarithm of
$$
          \zeta_E^D(s)^3\,|L^D(s,\nu)|^4\,|L^D(s,\nu^2)|
$$
is nonnegative by $3+4\cos x+\cos(2x)=2(1+\cos x)^2$. A zero at 1 would contradict this by Hecke holomorphy and the simple zeta pole. Thus no nonvanishing theorem for higher-degree Rankin products is needed.

Each factor on the left has at most a simple pole at 1 and can have one only if $\Pi_i\simeq\Pi_j\otimes\lambda$. Omitting finitely many local factors cannot increase pole order since their reciprocals are entire. For a direct proof reference see [Cogdell, *L-functions and Converse Theorems for GL(n)*, Lecture 4 §4.2, Theorem 4.2, p. 44, with Theorems 2.1–2.2](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48), also [Brumley, §1, paragraph on completed Rankin products](https://arxiv.org/pdf/math/0306052#page=6). The central characters here are trivial on the positive radial splitting because conjugation fixes it and acts by inversion on those characters. The [JPSS article linked in the draft, §0.1, p. 368](https://www.math.columbia.edu/~hj/Rankin%20Selberg%20convolutions.pdf#page=3) states the global conclusion but explicitly defers the proof. It should not serve as the sole proof citation.

Draw $j\to i$ for these possible poles. Indegrees and outdegrees are at most one. Even for higher cusps there is **no cycle** of length $l>0$, as returning to $\Pi_i$ would give $\lambda^{l n_i}=1$ by its central character. Therefore
$$
           n-1\ \le\ \#\text{edges}\ \le\ r-1\ \le\ n-1 .
$$
All degrees must be one and the graph a single path. The inequality allows zeros in competing factors. This removes the preliminary untwisted pole comparison, without requiring any conjecture about matching projective parameters.

The middle line $\mu$ gives $\Sigma=\boxplus_{j=0}^{n-1}\mu\lambda^{m-j}$. Each line has conjugate-orthogonal sign by Case U1. Rank-one positive Asai is restriction to base idèles, hence $\mu$ descends via $q$ to an automorphic character of $T$. Here one uses $q(E^\times)=T(\mathbf Q)$ and idèlic surjectivity, choosing unit lifts at good places. Untwist by its inverse on determinant. The resulting representation has the original good support, and multiplication by this character on functions is literally the identity on $[H]$. Chen–Zou Theorem 2.6 applies to the full aligned class. Indeed equal standard data at good places give the same spherical member there by unramified LLC (at inert good places here the scalar packet has just one positive member). The local twisting rule now leaves only the prescribed orbits and the unchanged members elsewhere. The global test is exactly (1). Each accepted tensor occurs once upstairs, so after alignment the projection to the alleged extra copy is zero, a contradiction. This proves equality.

## 6. Counting and adversarial tests

The edge-count parity vector $x$ satisfies $x_{j-1}+x_j=t_j$. There are two solutions, complements, since the kernel consists of constants. For even $m$ pair marked vertices $1,3,\ldots,2m-1$ successively by length-two arcs. For odd $m$ join $2m$ to 0 by the wrap edge and pair the remaining marked even vertices by length-two arcs. In each case the disjoint arcs use $m$ edges, giving weights $m,m+1$ for the two solutions. For labelled prime positions their generating function is
$$
 (\sinh z)^m(\cosh z)^{m+1}+(\sinh z)^{m+1}(\cosh z)^m
              =e^z(\sinh(2z)/2)^m .
$$
Expansion proves (2). Only one parity solution contributes for each length. The first nonzero counts at $k=m,m+1,m+2$ are $m!,(m+1)!,(m+2)!(4m+3)/6$. For fixed $n$ the main term is $n^k/2^{n-1}$ with error $O_n((n-2)^k)$.

| $n$ | $k=5$ | $k=8$ | $k=12$ |
|---:|---:|---:|---:|
| 3 | 61 | 1,640 | 132,860 |
| 5 | 180 | 24,824 | 15,292,004 |
| 7 | 300 | 83,664 | 212,430,504 |
| 9 | 120 | 184,464 | 1,153,484,904 |
| 11 | 120 | 141,120 | 2,722,674,240 |

**Composite control.** In rank nine take the orbit of $110110110$ at the first prime and the edge orbit at each of three further primes. The first orbit has three distinct labels and stabilizer of order three. Formula (1) gives six copies of **each of three** inequivalent tensors. Counting all nine rotations at the first prime would incorrectly give 18 for one tensor. With only two further edge primes the count is zero. The test is realizable with the first four primes $-1\bmod36$. Periodicity is a genuine issue for an extension to arbitrary labels, harmless for the edges themselves.

The following standalone checks use the distance recurrence on the binary cube. If $F_k(w)$ counts walks from zero to one prescribed weight-$w$ vertex, its neighbors have weights $w-1$ or $w+1$. This checks the analytic count without expanding its exponential series. A separate convolution in vertex labels tests the periodic case. The residue check uses the exponent $(p^2-1)/n$ in $\mathbf F_p[i]^\times$ and verifies exact order by image size. No numerical test verifies the packet or pole results.

~~~python
from math import comb, factorial, isqrt
from itertools import product
from collections import Counter

def orbit(n,b):
    return {((b<<j)|(b>>(n-j))) & ((1<<n)-1) for j in range(n)}

def closed(n,k):
    m=n//2
    r=sum((-1)**j*comb(m,j)*(n-4*j)**k for j in range(m+1))
    assert r%4**m==0
    return r//4**m

for n in range(3,34,2):
    m=n//2
    t=sum(1<<j for j in range(n) if (j+m)%2)
    assert len(orbit(n,3))==n
    weights=[]
    for last in [0,1]:
        bit=last
        w=0
        for j in range(n):
            bit ^= (t>>j)&1
            w += bit
        assert bit==last
        weights.append(w)
    assert sorted(weights)==[m,m+1]
    f=[1]+[0]*n
    for k in range(25):
        assert f[m]+f[m+1]==closed(n,k)
        f=[w*f[w-1]+(n-w)*(f[w+1] if w<n else 0) for w in range(n+1)]
    assert closed(n,m)==factorial(m)
    assert closed(n,m+1)==factorial(m+1)
    assert closed(n,m+2)==factorial(m+2)*(4*m+3)//6
    if n<=15: print(n,[closed(n,k) for k in (5,8,12)])

o=orbit(9,int("110"*3,2))
assert len(o)==3
c=Counter(o)
for k in range(2,5):
    g=Counter()
    for a,v in c.items():
        for b in orbit(9,3): g[a^b]+=v
    c=g
    assert c[0b010101010]==(6 if k==4 else 0)
primes=[p for p in range(35,1000,36) if all(p%d for d in range(2,isqrt(p)+1))]
print("rank nine primes",primes[:4])
assert len(primes)>=4
def power(z,e,p):
    def mul(x,y):
        a,b=x
        c,d=y
        return ((a*c-b*d)%p,(a*d+b*c)%p)
    r=(1,0)
    while e:
        if e&1: r=mul(r,z)
        z=mul(z,z)
        e//=2
    return r
for n,p in [(9,primes[0]),(15,59)]:
    def chi(z): return power(z,(p*p-1)//n,p)
    assert len({chi(z) for z in product(range(p),repeat=2) if z!=(0,0)})==n
    assert all(chi(z)==(1,0) for z in [(0,1),(1,1)]+[(a,0) for a in range(1,p)])
assert {(x%4,y%4) for x,y in product(range(8),repeat=2)
        if (x*x+y*y)%8==1}=={(1,0),(3,0),(0,1),(0,3)}
~~~

**Dependency boundary.** The lower bound needs only the indicated generic occurrences, local LLC with enhancement twisting and compact Fourier analysis. The reverse inequality uses weak support, the global pole bound and multiplicity one inside the aligned generic class. Without the enhancement rule a cyclic symmetry of parameters alone would not identify the restrictions of the selected labels. Without the reverse inputs one still obtains unbounded multiplicities from the constructed orthogonal copies. The proof makes no assertion for even degree, division groups, or arbitrary supports.
