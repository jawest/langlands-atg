# Odd-prime digits on fixed split GL₂ point lattices

Let $p$ be odd, $k\ge1$, $d=p^{k-1}$, $h=(p-1)d$. Use the standard minuscule central sheaf $J$ with $\mathbf Z_p$ coefficients, a fixed primitive pro-$p$ tame generator and compatible arithmetic transport $F(m)=m^q$. Consider the multiplicity space of the length-zero point in $X_n=J^{\star n}$ relative to the ordinary point line $R_n$ specified below. Use fixed rational weight subspaces and integral multiplicity lattices stable for all prime powers $q$ prime to $p$, with the same coordinates, centers and markings for all tests. A marked coefficient is a fixed linear functional evaluated on $F$ applied to a fixed vector of the reduced geometric Hom out of $R_n$.

This is the odd-prime counterpart to the [binary leg bound](gl2-leg-bound.md).

**Sharp theorem.** The minimum number of standard legs for a universal marked separator of every pair $v_p(q'-q)=k$ is
\[
                              2h=2(p-1)p^{k-1}.
\]
Even the entire marked matrix at fewer legs misses one such pair. For the stronger requirement that a **single linear matrix coefficient** equal $\lfloor q/p^k\rfloor\bmod p$ for every $q$, the minimum is $2h+2$ with the specified reference line. This latter lower bound does not apply to nonlinear decoding, independently twisted sources or products of coefficients. These statements concern standard point multiplicity lattices with ordinary induced arrows. They make no claim for arbitrary nonpoint modifications, auxiliary Weil systems, or unmarked Jordan form.

## Point input

In the geometric basis proved in the appendix the relative matrix is $D(x)=\operatorname{diag}(x^i)$ with $0\le i\le j=\lfloor n/2\rfloor$, repetitions allowed, and every exponent occurs. For a weight used once write $z_i$ for its point map. All lattice operations below are on sums of the same point before reduction. A full stable lattice $\Lambda$ in a selected sum $S$ with $\Lambda\subset S$ can be formed by successive inverse images: $S_t=\Lambda+p^tS$ descends from $S$ to $\Lambda$, taking the inverse image of $S_{t+1}/pS_t$ in $S_t/pS_t$. Reduction always means reduction of the new lattice itself. The exact modular regular projection preserves the point simple and these multiplicities.

## Separation at $2h$

Use the weights $0,p-1,\ldots,(p-1)d$ and the multiplicity vectors
\[
 v(x)=\sum_{i=0}^d(1+px)^i z_{(p-1)i},\qquad b_i=\Delta^iv(0),
 \quad \Delta f(x)=f(x+1)-f(x).
\]
The columns form an integral lattice since they are triangular with nonzero diagonal $p^ii!$. Write $s=(q^{p-1}-1)/p$. The integral Newton identity gives
\[
 D(q)v(x)=v(s+q^{p-1}x),\qquad
 D(q)b_0=\sum_{i=0}^d\binom{s}{i} b_i .
\]
Taking differences shows stability, and the determinant is a unit. For $q'=q+p^k t$ with $p\nmid t$, expansion gives $s'-s\equiv -q^{-1}dt\bmod pd$. By the coefficient of $T^d$ in $(1+T)^s$ in characteristic $p$, $\binom{s}{d}\bmod p$ is digit $k-1$ of $s$. Thus the last coefficient changes by $-q^{-1}t\bmod p$, always nonzero. In general this is **not** the change $t$ of the literal digit.

## Lower bound from actual slopes

Every such lattice is stable under $D(x)$ for all $x\in\mathbf Z_p^\times$. Indeed it is stable under the primes other than $p$, hence their finite products by the common weight formula, and these positive units are dense. Stability passes to limits in the fixed rational coordinates. This does not assume every unit is an actual field cardinality. For Teichmüller roots $\zeta$ the projectors
\[
             \frac1{p-1}\sum_{\zeta^{p-1}=1}\zeta^{-a}D(\zeta)
\]
are integral and split the lattice by exponents $i\equiv a\bmod p-1$.

Choose a prime $b$ dividing $p+1$ with $Q=b^{p-1}\not\equiv1\bmod p^2$. Such a factor exists since $(1+p)^{p-1}\not\equiv1\bmod p^2$. Also $2\le b\le(p+1)/2<p$. Thus $Q$ is an actual prime power, $v_p(Q-1)=1$, and $v_p(Q^d-1)=k$ by successive $p$-th powers (the first binomial term has uniquely least valuation for odd $p$).

If $j<h$, every residue block has at most $d$ distinct exponents. On each block $U=D(Q)-1$ satisfies the monic polynomial with distinct roots $Q^i-1$ for the exponents present. All nonleading coefficients lie in $p\mathbf Z_p$. Therefore $\bar U^d=0$ blockwise and $\overline{D(Q)}^d=1$. The reduced marked matrices agree for $Q$ and $Q^{1+d}$, proving necessity for separation. Both are actual cardinalities, the second a field extension of the first.

## Why a literal linear reading costs another pair

At $j=h$, only block $a=0$ has $d+1$ distinct exponents. On every other block $\overline{D(Q)}^d=1$. On block zero let $B=\overline{D(b)}$. There $B-1$ has nilpotence index at most $d+1$ by the same annihilator argument since $b^i\equiv1\bmod p$. Then
\[
              \overline{D(Q)}^d-1=B^{(p-1)d}-1=(p-1)(B-1)^d .
\]
Its image is fixed by $B$. Consequently the full reduced matrix difference at $b^{l+h}$ versus $b^l$ is independent of $l\ge1$. But the literal digit difference is $b^l(Q^d-1)/p^k\bmod p$, distinct at $l=1,2$. A single fixed linear reading cannot have those two differences. This covers both $n=2h$ and $n=2h+1$.

For sufficiency let $r=q\bmod p$ and regard the literal digit as a function $G_r(s)$ on $s\bmod pd$. This is well defined: on each fixed nonzero residue $r$, $q\mapsto s$ bijects lifts modulo $p^{k+1}$ with residues modulo $p^k$, since the difference of $(p-1)$st powers divided by the difference of the two lifts is a unit. The preceding expansion gives
\[
                     G_r(s+d)-G_r(s)=-r\bmod p.
\]
Hence $G_r(s)+r\binom{s}{d}$ has period $d$. The functions $\binom{s}{i}$ for $0\le i<d$ are a basis of functions of period $d$ by triangularity and $(1+T)^d=1+T^d$ in characteristic $p$. Expand each coefficient as a function of $r$ using the basis $r^a$, $0\le a\le p-2$. The result is
\[
            G_r(s)=-r\binom{s}{d}+
            \sum_{a=0}^{p-2}\sum_{i=0}^{d-1} c_{a,i}r^a\binom{s}{i}.
\]
For each $a$ take the Newton construction with weights $a+(p-1)i$, through index $d-1$ except through $d$ for $a=1$. The columns transform by the previous formula times $q^a$. All weights are distinct and at most $h+1$. Use as input the sum of the first columns and as output the displayed linear combination of dual basis vectors. This proves the literal assertion at $2h+2$. The coefficient vanishes on the input by evaluation at $q=1$, so it can be made an off-diagonal entry in a fixed basis.

For example at $p=3,k=2$ the two costs are 12 and 14. The separator lower-bound pair is $4,256$, and the literal linear test at twelve legs fails on the simultaneous comparisons $2,128$ and $4,256$.

## Replay

Run **python3 gl2-odd-legs.py**. The script tests all units modulo $p^{k+1}$ at nine choices of $(p,k)$, the actual lower-bound slopes, the top character and interpolation, and signed integral Newton matrices at small orders. These finite controls complement the proof.

## Appendix. Geometric weights for odd coefficients

Use [Achar–Riche, Central sheaves on affine flag varieties](https://lmbp.uca.fr/~riche/central.pdf), §§1.3, 2.2.4, 3.4–5, 5.3.1 and 9.5, and [Bezrukavnikov–Riche–Rider v2](https://arxiv.org/pdf/2005.05583v2), Proposition 5.2, Theorem 5.4, Corollary 9.3 and Proposition 9.4. As in the binary construction, $J$ is the shifted central specialization of $\mathbf Z_p[1]$ on the standard minuscule projective line with no half twist. Nearby cycles are perverse exact, and the tensor comparisons and corrected permutation maps use simultaneous arithmetic transport on the split convolution diagrams. Flat means multiplication by $p$ is monic in the integral perverse heart. Standard spherical powers are perverse and flat by iteration with the flat-stalk minuscule factor and exact faithful spherical cohomology (Lemma 1.3.2 and Proposition 1.3.4), and the central tensor functor preserves this. Coefficient change uses the cone of $p$ on flat objects. Use BRR only after reduction, extending residue coefficients to an algebraic closure. GL₂ has free type A lattice quotients and $p>1$ satisfies the bound. Regular projection is exact, preserves the point simple and takes the standard to $W$ for the scalar times translation centralizer. Write $e,v$ with $v\mapsto v+te$ and $e$ fixed by translations.

In the nodal chart of §2.2.4 the image of $N=m_J-1$ is supported at the unique length-zero point. Inverse rotation is trivial there by naturality (Remark 5.3.1 and Corollary 9.5.3), giving $N^2=0$ and $F(N)=qN$ for arithmetic transport. The corrected exchange $\tau$ is the ordinary flip on spherical total cohomology (minus the raw exchange on the two odd shifted factors). At odd $p$ use $(1-\tau)/2$. To verify its point support, the spherical square on the open orbit $(2,0)$ is a shifted line since the cyclic length-two quotient has a unique intermediate lattice. The complement is the determinant point. The restriction of $\tau$ to the open is $+1$: compactly supported degree two of the shifted open line maps isomorphically to degree two of the proper convolution by the perverse stalk bound on the closed point, and this is the tensor of the two top cohomology lines with ordinary flip. Thus the alternating summand is a free point line, with rank one by total cohomology. Its central specialization is a point line because the central scalar modification extends as a section. Tensor products of these lines are determinant translations. All permutations below use the corrected symmetry and the same marked tame lift.


Set $j=\lfloor n/2\rfloor$, $b=n-2j$. Use the product $Z_j$ of $j$ determinant point lines, and for $b=1$ append the maximal point subobject $I$ of $J$. Let $R_n=Z_j\star I^{\star b}$. The indicated component contains just one length-zero point for GL₂. The point line $R_n$ serves as the reference for the induced arrows, so all weights below are relative. The standard projected basis is $e,v$ with $N v=e$ and $Ne=0$ for $N=m-1$.

For the odd factor, if $i$ includes the nodal point, $I=i_*{}^pH^0i^!J$ has point-free quotient in the sense of having no point subobject, by the long exact sequence of $i^!$ and $i^!i_*=\mathrm{id}$. The quotient is flat because its $p$-kernel is supported at the point. $I$ is free there as a subobject of a flat object. Since the image of $N$ is supported there and $NI=0$, the reduction of $I$ projects into the monodromy kernel line, containing the nonzero image of the projected $N$. The exact projection preserves point simples. Thus $I$ has rank one and its inclusion projects to the letter $e$ up to a common scalar. Its inclusion with induced arrow has relative weight zero.

**Claim.** The full integral geometric Hom from $R_n$ to $X_n$ has a basis with Frobenius eigenvalues
\[
 q^{j-r}\quad\text{with multiplicity}\quad
 \binom nr-\binom n{r-1},\qquad 0\le r\le j .
\]
Use $\binom n{-1}=0$. In particular its exponents lie in $[0,j]$.

For a ballot word of length $n$ on $e,v$ (each prefix has at least as many $e$ as $v$), pair each $v$ with the nearest available preceding $e$. With $r$ pairs, place the integral alternating map on each pair, and $e$ at the remaining sites. More precisely start with the $j$ alternating pairs, applying $N$ on the first leg of $j-r$ of them, and append $I\hookrightarrow J$ if necessary. Permute by corrected exchanges and choose signs so the cups read $ev-ve$ and changed pairs read $ee$. Their images after reduction and projection are precisely the signed cup tensors modulo $p$. These are actual maps from $R_n$ because the point convolution and the target standard convolution are perverse. Each changed pair contributes a factor $q$ by $F(N)=qN$. No half twist is used.

In lexicographic order $e<v$ the least word of each tensor is the defining ballot word with unit coefficient. Thus they are independent. The reflection count for $r$ letters $v$ is the displayed multiplicity (exchange letters through the first violating prefix to count the bad words). Summed over $r$, this gives $\binom nj$.

There can be no additional independent modular point columns. Exact regular projection detects every kernel in a sum of point simples and embeds the point Hom in the full algebraic translation invariants of $W^{\otimes n}$, after cancelling the common scalar. Their dimension is at most $\binom nj$. Indeed for $s\ge1$ the sequence
\[
 0\to\det W\otimes\operatorname{Sym}^{s-1}W
 \longrightarrow W\otimes\operatorname{Sym}^{s}W
 \longrightarrow\operatorname{Sym}^{s+1}W\to0
\]
is exact in any characteristic by multiplication and $f\mapsto e\otimes vf-v\otimes ef$, with the determinant factor understood. Starting with degree zero gives a filtration indexed by nonnegative up/down paths, exactly the ballot words. Each ordinary symmetric power has a single algebraic translation invariant, by the highest power of $t$ in $v\mapsto v+te$. Determinant factors are trivial on translations. Left exactness of invariants gives the bound. This step uses the polynomial group, not one sampled element.

For the integral conclusion, point Hom is a finite module, computed from the degree-zero point costalk with the connected point stabilizer, and torsion free by flatness of $X_n$. Reduction of this module modulo $p$ injects into modular Hom by the kernel sequence of $X_n\to\bar X_n$ and factorization through $\bar R_n$. Scalar extension cannot introduce a relation among images of independent point columns, since their joint source is a sum of point simples and an injection stays monic under field extension. The bound just proved and Nakayama now give the integral basis. The evaluation from the corresponding sum of point lines is saturated: its reduction is monic, any integral kernel would give a primitive relation by division by $p$, and the quotient has no $p$-torsion by the snake lemma.


