# Maximum multiplicity for regular line packets on definite odd special unitary groups

## 1. Results and the convention on bad primes

Let $n=2m+1\ge3$, $E=\mathbf Q(i)$, $G=U((-1)^m I_n)$ and $H=SU(I_n)$. This is the matrix group of the positive definite form, with signed determinant one. Use the classification inputs of §2. Consider an irreducible adelic representation of $H$ trivial at infinity occurring under a generic elliptic sum of $n$ conjugate-orthogonal character lines on $G$. Count copies of this representation in **all** of $L^2([H])$, where $[J]=J(\mathbf Q)\backslash J(\mathbf A)$. These groups are anisotropic, so the discrete occurrences are cuspidal.

As in [Odd Cycle](https://github.com/jawest/langlands-atg/blob/54bcc4f322cebd83fe1bcf0ac178f3ab2ea1d8a7/research/reductive-reciprocity/FIELD-CUT-SU-ODD-CYCLE.md), $k$ counts the auxiliary bad primes **away from 2**. Require standard hyperspecial invariants outside at most $k$ odd primes and the ramified prime 2. Let $A_n(k)$ be the maximum allowing the dyadic member to vary. Let $B_n(k)$ fix the original restricted dyadic member with zero upstairs label. The results for both maxima are unchanged if trivial adelic center on $H$ is imposed. The attaining constructions use exactly $k$ nonspherical odd primes. If the ramified prime is charged automatically, replace $k$ by the budget minus one.

Write $W=\{x\in\mathbf F_2^n:\sum x_j=0\}$, $t_j=j+m\bmod 2$ for $0\le j<n$. Let $a_n$ be the minimum sum of degrees of a selection of distinct irreducible factors of $(X^n-1)/(X-1)$ over $\mathbf F_2$ whose root orders have lcm $n$. For prime $n$, $a_n=\mathrm{ord}_n(2)$.

**Theorem.** For each fixed odd $n$,

$$
 \frac{n^k}{2^{a_n}}\ \le A_n(k)\ \le\
 \frac{n^k}{2^{a_n}}+(1-2^{-a_n})(n-2)^k,\qquad k\ge1. \tag{1}
$$

There is an exact finite optimization for both maxima in §3, and a single-orbit formula for $A_n(k)$ for every even $k$ in §4. For prime $n$ and even $k$ the latter becomes
$$
 A_n(k)=2^{-a_n}\sum_{u\in\mathbf F_{2^{a_n}}}
       \left(\sum_{x\in\mu_n(\mathbf F_{2^{a_n}})}
                    (-1)^{\mathrm{Tr}(ux)}\right)^k . \tag{2}
$$

At **every Mersenne length** $n=2^r-1$ including composite ones and every $k\ge1$,
$$
 \boxed{\quad A_n(k)=
 \begin{cases}(n^k+n)/(n+1)& k\ \mathrm{even},\\
 (n^k+1)/(n+1)& k\ \mathrm{odd},
 \end{cases}
 \qquad B_n(k)=\frac{n^k-(-1)^k}{n+1}.\quad}                    \tag{3}
$$

In particular $B_{31}(8)=26\,652\,844\,920$, compared with $859\,769\,191$ in the fixed-progression optimization. The dyadic component is the same in this comparison. Already $B_7(2)=6$ exceeds the earlier two-prime maximum of two. The gain comes from decoupling the cyclic order of finite characters from the order of the infinity weights. Neither a noncyclic twist group nor several global projective supports contribute.

The earlier [orbit optimization](https://github.com/jawest/langlands-atg/blob/54bcc4f322cebd83fe1bcf0ac178f3ab2ea1d8a7/research/reductive-reciprocity/FIELD-CUT-SU-ORBIT-OPTIMUM.md) uses the *same* rotation on the same positions at all primes. Its denominator $\min |C|\cdot|\mathrm{Orb}(t+C)|$ for full cyclic spans $C$ and its [Mersenne refinement](https://github.com/jawest/langlands-atg/blob/54bcc4f322cebd83fe1bcf0ac178f3ab2ea1d8a7/research/reductive-reciprocity/FIELD-CUT-ORBIT-REFEREE.md) are consistent with (3). They answer a more constrained question. In our larger family the denominator for $A$ is $2^{a_n}$, compared to $2^{n-1}$ for the original edges. The exponential base stays $n$. At prime ranks where 2 is primitive the original leading constant is already optimal. At rank 89 even arbitrary reorderings with the original dyadic member incur a strict loss relative to $A$ (§5).

## 2. Arithmetic rigidity and restriction multiplicities

Use [Chen–Zou, JEMS 27 (2025), pp. 4775–80, Case U1, Theorems 2.1 and 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=7), [their local Theorem 2.5.1(2),(5),(9) and Theorem 2.5.5](https://arxiv.org/pdf/2008.01771#page=6), [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=12) and split GL correspondence. We use the published results with their quasi-split classification dependencies as recorded on [JEMS p. 4771](https://ems.press/content/serial-article-files/51452?nt=1#page=3). We do not verify the underlying stabilization. For the analytic upper bound use [Cogdell, Lecture 4, Theorem 4.2, PDF p. 48](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48), [Jacquet–Piatetski-Shapiro–Shalika](https://www.math.columbia.edu/~hj/Rankin%20Selberg%20convolutions.pdf) and Hecke nonvanishing at one. Removing finitely many local factors cannot increase pole order because their reciprocals are holomorphic at one. These are the spectral inputs, without arithmetic reciprocity beyond character theory.

Let $T=U(1)$ and $Q(z)=z/\bar z$. A line trivial on base idèles descends through $Q$ by Hilbert 90. Write its infinity power as $(z/\bar z)^w$. Trivial real restriction to $H$ means a determinant character on $G(\mathbf R)$, so the ordered powers are $w_j=c+m-j$ with a common integer $c$. Twisting away $c$ globally is possible by the character of §3. In particular regularity forces distinct infinity powers even if the lines do not form a progression globally.

**Split rigidity.** At any split rational prime and either chosen projection, the value on a uniformizer of a line of power $w$ is
$$
                      (\bar\pi/\pi)^w\cdot\text{a root of unity}            \tag{4}
$$
for a Gaussian generator $\pi$ of that prime of $E$. This follows by dividing the idèle by $\pi$, using the finite image on finite units. The generator ratio is nontorsion by its valuations at the two primes. Consequently even at ramified split components the multiset of local characters has no nonidentity translating symmetry. At good split primes a common scalar relating two lists forces a unique matching, by ordering their powers in the quotient by roots of unity.

**Local bound.** At a nonsplit place $v$ write $D_v$ for the group of translations by characters of $T_v=T(\mathbf Q_v)$ preserving the local multiset, using their pullbacks by $Q$. Translation acts freely on the distinct colors, and multiplicities are constant along every translation orbit. Thus $|D_v|\mid n$. At an inert odd $p$ the residue norm-one group is cyclic of order $p+1$. The principal norm-one units are isomorphic by the logarithm to a free rank-one $\mathbf Z_p$-module since the extension is unramified and $p$ is odd. Thus every finite character subgroup is cyclic, including wild $p$-parts, by coprimality. At 2 the group is pro-2 by reduction and the principal filtration, so $D_2=1$. At infinity powering by $n$ is onto. In particular a noncyclic local stabilizer cannot occur here. The scalar and determinant quotient at a split place by itself would not suffice to prove this assertion. Equation (4) is essential.

The label at a nonsplit place consists of bits on distinct types repeated on each copy, with even total sum. Indeed a reflection on any copy projects to the determinant generator of its orthogonal multiplicity space, and the signed discriminant gives the positive scalar condition. Twisting transports exactly these bits. Fixing a local restricted constituent therefore gives an orbit $O_v$ of distinct labels under $D_v$, with $|O_v|\le n$. No multiplicity factor from the stabilizer should be inserted. To prove this, $G_v/(T_v H_v)=T_v/T_v^n$ is finite by the local power filtration. Its action on the bounded $H_v$-commutant of an irreducible unitary upstairs representation has one-dimensional eigenspaces precisely for determinant self-twists by Schur's lemma. Those twists are a subgroup of the cyclic $D_v$. Normalize a generating intertwiner to have its order as operator order. Its powers span the commutant, a commutative algebra, proving multiplicity-free restriction. Two restrictions overlap only for locally twist-equivalent representations. Their central characters agree on $T_v[n]$, so the ratio factors through powering and extends from $T_v^n$ by abelian character extension. After aligning centers take a nonzero eigenspace in the space of bounded derived intertwiners. Conversely determinant twisting preserves the entire restriction.

At an unramified odd place where the downstairs member has standard hyperspecial invariants, a determinant twist of the upstairs member is spherical. In fact the compact stabilizer acts on its derived-kernel fixed space through integral determinant, surjective by the diagonal section. Pick a character there and extend its inverse locally. At an inert place unramified base-trivial lines are all trivial, since a common uniformizer lies in the base. Hence such a spherical restriction has scalar local list up to twist and label zero. At split places there are no labels. This bounds the number of odd places contributing nonzero labels by $k$, even if an upstairs presentation has extra common ramification.

**All competing spectral shapes for this restriction.** Here are the details needed to turn the label bound into an upper bound in the entire cuspidal space. For continuous finite-level, finite-real-type vectors on $[G]$, determinant Fourier inversion gives
$$
 \langle Rf,Rg\rangle_{[H]}
     =\sum_{\eta\in\widehat{[T]}}\langle f,(\eta\circ\det)g\rangle_{[G]}.
                                                                    \tag{5}
$$
Use probability measures, the diagonal section $s(a)=\mathrm{diag}(a,1,\dots,1)$, and integrate $f(hs(a))\overline{g(hs(a))}$ over $[H]$. Rational changes act by conjugation, the average over $[T]$ is the invariant probability integral, and finite level and type give finite Fourier expansion. Restrictions span densely by continuous extension from the closed identity fiber, compact approximation and finite dimensionality at fixed level and real type. Restriction is bounded on each individual irreducible copy by (5), since its automorphic determinant self-twists have exponent dividing $n$ and are unramified outside a fixed finite set by spherical comparison. Local bounded-exponent character groups and ray class finiteness after pullback give finiteness. Thus a contributing competitor must overlap locally everywhere, by taking coefficients on the complementary factors. This is the determinant argument of [Odd Referee §§3–4](https://github.com/jawest/langlands-atg/blob/54bcc4f322cebd83fe1bcf0ac178f3ab2ea1d8a7/research/reductive-reciprocity/FIELD-CUT-SU-ODD-REFEREE.md).

By Theorem 2.1 a competitor has weak transfer. Almost everywhere its standard multiset differs by scalars from the given one by local overlap. Any longer Arthur string gives unequal absolute values at a good split place and is excluded. For the remaining support $\Sigma$ of distinct unitary cusps compare the partial product $L^D(s,\Sigma\times\Sigma^\vee)$ with the same product of the original lines. Scalars cancel. The latter has pole order $n$ at one by Hecke nonvanishing. The former has order at most the number of blocks by the pole bound, so all blocks are lines. This step works without a distinguished consecutive ratio.

The competitor's compact restriction forces its ordered powers to differ from ours by one common integer. By (4) the cofinite split-place matching must therefore identify corresponding indices. Every pair of ratios of corresponding lines agrees there. A unitary Hecke character trivial at almost all places over split primes is trivial globally. Indeed its Euler product differs from $\zeta_E$ by finitely many harmless factors and a product absolutely convergent and nonzero near one because inert norms are squares. The pole forces triviality. Thus the entire competing list is a common translate. The translation kills base idèles, descends through $Q$, and can be removed globally without changing restricted functions. This proves projective rigidity even for nonconsecutive finite characters. No global self-translation survives distinct infinity powers.

After alignment the only changes possible are the indicated local label orbits. The image of each admitted tensor is orthogonal to the others and isometric by (5). Any contributing multiplier between aligned tensors is trivial at every split place by (4), trivial at almost all inert places by scalarity, and trivial at infinity. Density of $T(\mathbf Q)$ on a finite product by weak approximation through $Q$ kills it globally. Local multiplicity-free restrictions give one copy per chosen constituent by restricted tensor product, with splitting at only finitely many places. Theorem 2.6 supplies exactly one upstairs occurrence when the pulled-back labels sum to zero, and none otherwise. Thus the count is exactly
$$
           \#\{(x_v)\in\prod_{v\ {\rm odd}} O_v:
                         \ \sum x_v=t+b_2\},                         \tag{6}
$$
where $b_2$ is the unique aligned dyadic label. The compact bits are $t_j=j+m\bmod2$ by positive or negative signature as appropriate. This proof rules out additional cuspidal shapes contributing to the **same** downstairs representation. It gives no bound on representations with no character-line lift.

## 3. Exact finite reduction and arbitrary orientations

Let $\mathcal O$ consist of all sets
$$
              \{P^j b:0\le j<n\},\qquad b\in W,
$$
where $P$ is any $n$-cycle of the positions. Use sets without repetition. Write $N(x;O_1,\ldots,O_k)$ for the coefficient at $x$ of the convolution of their indicators on $W$. Then
$$
 A_n(k)=\max_{O_i\in\mathcal O,\ x\in W}N(x;O_1,\ldots,O_k),\qquad
 B_n(k)=\max_{O_i\in\mathcal O}N(t;O_1,\ldots,O_k).                  \tag{7}
$$
This is also an exact terminating algorithm at the odd lengths where (2) need not apply.

For the upper bound, a generator of $D_v$ of order $d$ lifts to a permutation of the $n$ positions consisting of $n/d$ cycles of length $d$ by numbering repeated copies consistently. Interleave these cycles into one $n$-cycle $P$ with $P^{n/d}$ equal to the lifted generator. The local set is contained in the resulting orbit. This includes $d=1$ and arbitrary stationary marks. Pad absent primes with zero. For $B$ even an alignment by an arbitrary local twist preserves zero at 2.

For the reverse inequality fix *any* $k$ primes $p\equiv-1\bmod 4n$. Choose on each $\mathbf F_{p^2}^\times/\mathbf F_p^\times$ a character $\theta_p$ of order $n$. It kills the classes of $i,1+i$ since these have 2-power order. Independently assign its $n$ powers to the positions so that multiplication by $\theta_p$ acts as $P_p$. On position $j$ take infinity power $w_j=m-j$ and dyadic unit character
$$
          u\mapsto \big((u/\bar u)\bmod4\big)^{w_j}\quad
               \text{read in }\mu_4.
$$
For a norm-one dyadic unit the even coordinate is divisible by four by reduction modulo eight, so this is well-defined. On the global unit $i$ this cancels the infinity contribution. Extend by the unique principal-ideal prescription
$$
         \chi_{j,f}(a)=\chi_{j,\infty}(z)^{-1}\theta_j(a/z),
                  \qquad (z)=\mathrm{ideal}(a),
$$
where $\theta_j$ denotes the product on units. The resulting characters kill base idèles by rational generators. Their product is one since the infinity powers sum to zero and each selected sum of exponents is a multiple of $n$. At 2 the uniformizer value is $(-i)^{w_j}$, as in Odd Cycle. No other inert place carries a nontrivial line. The product-one assertion implies trivial scalar center on every occurring tensor by unramified central comparison and global character uniqueness after pullback. At selected places all restrictions lack hyperspecial vectors by the spherical test above. This realizes $B$ with its original dyadic member. In general the finite data are not a progression in the ordering given by infinity.

For arbitrary $x$ make the dyadic characters distinct as follows. The compact group $T_2$ has a quotient $\mathbf Z_2$ after removing torsion, by the logarithm on deep units and the structure of finitely generated abelian pro-2 groups. Take a character $\nu$ of that quotient of order $2^a>4n$. Multiply the dyadic unit factors by $(\nu\circ Q)^{w_j}$. This keeps the unit condition, the uniformizer value since $Q(1+i)=i$, and the global product. The resulting lines are distinct since $Q$ on units has index at most two in $T_2$ and the old factors have order at most four. More precisely if a difference $d$ of weights gave equality, $\nu^d$ on the full torus would equal a character of order dividing four, by equality also on $Q(1+i)$ and Hilbert 90. This would force $2^a\mid4d$. Hence any even dyadic mark $x+t$ is available. Take the desired label orbits at the odd primes. Every positive count is now realized by actual copies by §2. These choices require no additional odd primes.

## 4. Sharp concentration and prime ranks

Write $\widehat O(\ell)=\sum_{b\in O}(-1)^{\ell(b)}$ for $\ell\in W^*$. By Fourier inversion and Hölder,
$$
 N(x;O_1,\ldots,O_k)\le
 \prod_i\big(\mathbf E_\ell|\widehat O_i(\ell)|^k\big)^{1/k}.
                                                                  \tag{8}
$$
The sum of every orbit in $\mathcal O$ is zero, since summing the full cycle repeats the orbit an odd number of times and $b$ has even weight. For full orbits, absolute value $n$ occurs only for functionals vanishing on the span. Else the absolute value is at most $n-2$. Short orbits already have size at most $n-2$. The shift module is the direct sum of the fields for the nontrivial irreducible factors in §1 by squarefreeness. Period is the lcm of the orders present and span dimension is the sum of their degrees. Thus the probability of absolute value $n$ is at most $2^{-a_n}$. This proves the upper half of (1). For the lower half repeat a minimizing orbit and use the largest coefficient on its span. The average there is $n^k/2^{a_n}$. Even a **fixed** dyadic mark $t$ (so target zero) attains the same asymptotic for all $k$ by Fourier inversion with error at most $(1-2^{-a_n})(n-2)^k$. That mark is constant on the original dyadic types since their exponents repeat modulo four.

For even $k\ge2$, equality in the single-orbit bound from (8) is automatic by repeating a maximizing orbit and taking target zero. One can restrict to full periods. Indeed take a nonzero short orbit of size $d\mid n$. The module it spans is a quotient of the cyclic module of length $d$, with no constants since the orbit sums to zero. By semisimplicity embed it equivariantly in the even subspace on $d$ positions. Put this word into one of $n/d$ disjoint blocks of size $d$, zero elsewhere. An $n$-cycle interleaving the blocks generates a full orbit containing the embedded orbit. Thus the number of zero sums can only increase. The singleton zero gives one and is harmless.

For a full orbit project away any irreducible factor redundant for the lcm. This is injective on the letters and can only increase the zero-sum count. We get the exact all-odd-rank even-length formula
$$
 A_n(k)=\max_J \frac1{|V_J|}\sum_{\ell\in V_J^*}
           \left(\sum_{j=0}^{n-1}(-1)^{\ell((\alpha_i^j)_{i\in J})}\right)^k,
                                                                    \tag{9}
$$
where $J$ ranges over inclusion-minimal selections with lcm $n$, $V_J$ is the product of their fields and $\alpha_i$ the image of $X$. Nonzero starting coordinates can be scaled away. For prime $n$ one factor suffices, all choices give the same multiplicative subgroup, and the trace pairing gives (2). This proof does not require any relation between the cyclic permutations at different primes.

### Mersenne ranks

For any odd-size letter set of size $d\le n$, all Fourier sums have odd absolute value between 1 and $n$, and the mean square is $d$. Convexity on $[1,n^2]$ applied to $u^{k/2}$ gives for $k\ge2$
$$
 \mathbf E|\widehat O|^k\le 1+(d-1)\frac{n^k-1}{n^2-1}
                       \le\frac{n^k+n}{n+1}.
$$
This is an upper bound for (7). For odd $k$ take the integer part using $n\equiv-1\bmod n+1$. For even $k$ and target $t\ne0$ equality is impossible. Indeed the contribution of the zero functional to Fourier inversion is positive, and equality requires every nonzero term to have positive sign after inserting $(-1)^{\ell(t)}$. All Fourier sums are odd and nonzero. For $k>2$ equality forces all factors to have identical absolute spectra by Hölder and each absolute value to be $1$ or $n$. Consequently their spans coincide, say $C$, and each has $|C|=n+1$ by Parseval. Each full orbit is $C\setminus\{0\}$ since no full orbit contains zero. Their even product has everywhere positive sign before inserting the target. For $k=2$ the upper value $n$ would force one full orbit to be the translate of the other by $t$, contradicting the zero sum of both odd sets. Thus at even $k$ subtract at least one for $B$.

For $n=2^r-1$ take the simplex code
$$
 C=\{(\mathrm{Tr}(u\alpha^j))_{j=0}^{n-1}:u\in\mathbf F_{2^r}\}
$$
with $\alpha$ primitive. Its nonzero vectors form a full orbit and have weight $2^{r-1}$ by the trace pairing. This is precisely the weight of $t$. Permute the positions so $t$ belongs to $C$, and use the conjugated cycle at all odd primes. The nonzero-letter set sums on $C$ have Fourier values $n,-1,\ldots,-1$, giving $(n^k+n(-1)^k)/(n+1)$ at zero and $(n^k-(-1)^k)/(n+1)$ at every nonzero point. This proves (3), including $k=1$ directly. For $A$ the target-zero case needs only changing the dyadic label to $t$ on the original dyadic parameter. The two optimal parity families thus require at most two dyadic choices.

For example at $n=7$ choose $\alpha^3=\alpha+1$. The trace of $\alpha^j$ is one at $0,3,5,6$. Assign exponents $(0,1,3,2,5,4,6)$ to the global positions at each selected prime, e.g. 83 and 139. This puts the trace word on $0,2,4,6$, the compact target. It is not an affine reindexing. The nonconstant exponents of adjacent ratios at 83 alone rule out a common global progression in the infinity ordering. The untwisted dyadic member gives six copies at two primes. The dyadic mark $t$ gives seven.

## 5. What remains after freezing the original dyadic member

Here is a sharp limiting characterization even when the smallest spans miss $t$. Put $\mu_O=1_O/n$ on $W$ for every orbit in (7), allowing mass below one. For a full orbit span $C$ define
$$
 b(C)=\sup_{j\ge0,\ O_1,\ldots,O_j\in\mathcal O}
            (\mu_{O_1}*\cdots *\mu_{O_j})(t+C),
 \qquad L=\max_C b(C)/|C|.                                      \tag{10}
$$
Use the point mass at zero for the empty product. Then for some $\rho_n<1$,
$$
                         B_n(k)/n^k=L+O_n(\rho_n^k).
$$
Moreover (10) is effectively computable to arbitrary absolute accuracy by a finite truncation. This formulation allows different permutations at exceptional places, where the common-rotation quotient bound need not hold.

Indeed write $h$ for the finite number of orbits available. A maximizing word of orbits contains at least $k/h$ repetitions of some orbit. If it is short the normalized mass is at most $(1-2/n)^{k/h}$. Otherwise its repeated law is uniform on its span up to absolute pointwise error $(1-2/n)^{k/h}$ by Fourier inversion. Condition on the other factors to get the upper bound. Conversely truncate each multiplicity in any convolution in (10) at $J$. For each functional a Fourier factor is either exactly one or of absolute value at most $1-2/n$ by the zero-sum argument. Changing the product by truncation costs at most $2(1-2/n)^J$ at each functional, hence also for a coset by Fourier inversion on the quotient. The supremum with all multiplicities at most $J$ has this same error bound. Take $J=\lfloor k/(2h)\rfloor$ and fill the remaining positions with the full orbit spanning $C$. Its mixing error proves the lower bound. The resulting algorithm is finite but potentially very large.

In particular $L=2^{-a_n}$ exactly when some minimal full span contains a word of weight $|t|$ before permuting coordinates. Sufficiency follows by repetition. For necessity, if $t\notin C$, a short factor reduces the total mass to at most $(n-2)/n$. If every factor is full and contained in $C$ the target is missed. Otherwise some projected full orbit is nonconstant, since a constant coset would have to be zero by odd cardinality and zero sum. Its largest projected atom is at most $(n-1)/n$, a bound preserved by convolution. Larger spans cost at least a factor two. This proves a strict gap.

**A prime obstruction and a gain from genuinely different local orders.** For prime $n$, every minimal full span up to a permutation is the trace code of the order-$n$ subgroup of $\mathbf F_{2^{a_n}}^\times$. Indeed the cyclic action on the irreducible span is field multiplication and reading one coordinate is a nonzero linear functional, hence a trace after scaling. For 89 the nonzero weights are $40,48,56$ with counts $979,979,89$. Since $|t|=44$, the original dyadic member cannot attain the free leading constant. Nevertheless
$$
                \frac{2}{89\cdot2048}\le L\le\frac{88}{89\cdot2048}.
$$
For the lower bound position a word $c$ of weight 40 so that exactly twenty of its ones lie on the support of $t$. Then $t$ and $t+c$ both have weight 44 with intersection 24. There exists an 89-cycle $P$ carrying the first to the second. To construct the circular order prescribe twenty runs of ones and twenty runs of zeros with respective totals 44 and 45. The adjacent pairs have counts $24,20,20,25$ for $11,10,01,00$. Assign indices to slots according to their $t$-bit and the desired incoming bit from $t+c$. This gives the required cycle. Its orbit of $t$ has two or more letters in $t+C$. Spend one prime on it and the rest on the minimal trace code. The common-rotation denominator at 89 was $89\cdot2048$, so the gain here is at least two even though full recovery is impossible. The exact numerical value of (10) at 89 is not evaluated here.

## 6. Reproducible checks and limits

Even lengths from (2), allowing the dyadic member to vary, give

| Rank | $k=2$ | $k=4$ | $k=8$ |
|---:|---:|---:|---:|
| 7 | 7 | 301 | 720601 |
| 17 | 17 | 833 | 28120193 |
| 23 | 23 | 1541 | 44979881 |
| 31 | 31 | 28861 | 26652844921 |
| 89 | 89 | 47081 | 1925588998961 |

The integer code uses binary polynomial coefficients and enumerates all linear functionals, which is equivalent to using the trace pairing. It also convolves the permuted seven-letter example directly.

~~~python
from collections import Counter
from itertools import product

def moments(n,r,z):
    # prime n and r=ord_n(2)
    assert all(n%p for p in range(2,n))
    assert next(j for j in range(1,n) if pow(2,j,n)==1)==r
    h=[1]
    for i in range(n):
        x=h[-1]<<1
        h.append(x^z if x>>r else x)
    assert h[-1]==1 and len(set(h))==n
    # Thus z divides X^n-1 and has a nontrivial n-th root.
    # Every such root has degree r, hence z is irreducible.
    dist=Counter(sum((a&x).bit_count()%2 for x in h[:-1])
                 for a in range(1<<r))
    return dist,[sum(b*(n-2*t)**k for t,b in dist.items())//(1<<r)
                 for k in [2,4,8]]

for args in [(7,3,0xb),(17,8,0x139),(23,11,0xae3),
             (31,5,0x25),(89,11,0x8c3)]:
    print(args[0],moments(*args))

e=[0,1,3,2,5,4,6]
O=[sum(1<<j for j,x in enumerate(e) if (x+b)%7 in (0,3,5,6))
   for b in range(7)]
t=sum(1<<j for j in [0,2,4,6])
assert len(set(O))==7 and t in O
c=Counter({0:1})
for k in range(1,11):
    d=Counter()
    for x,v in c.items():
        for y in O: d[x^y]+=v
    c=d
    assert c[t]==(7**k-(-1)**k)//8
    assert c[0]==(7**k+7*(-1)**k)//8
assert (31**8-1)//32==26652844920
~~~

All exact counts use the generic packet and restriction statements, with weak transfer and the pole bound for exclusion. The computation by itself proves no automorphic occurrence. The Gaussian argument that local twist groups are cyclic uses the base field $\mathbf Q$, and the split rigidity argument uses the distinct powers at the one complex place. No assertion is made for arbitrary inner forms, general CM fields, or a maximum over cusp shapes that have no character-line lift. For general odd $k$ outside (3), (7) is an exact finite prescription and (1) gives sharp leading growth. A comparably short closed formula in those cases remains open here.
