# Optimal conductor budgets for matched lines on definite odd unitary groups

## Results

Let $F$ be totally real, $E/F$ CM quadratic unramified at all finite places, $c$ its involution, and $n=2m+1\ge3$. Work on $U(I_n)$, or equivalently an odd unitary group of a definite Hermitian space over $E$. We prescribe a dominant integral weight at each real place and a matching of the positions across all the shifted weights. The desired parameter is a sum of $n$ characters of $E$ trivial on the base idèles. We require an actual automorphic tensor of multiplicity one, spherical away from the chosen finite places.

The following extend [the one-prime calculation](https://github.com/jawest/langlands-atg/blob/65c14b9c9a5f311d517391c780d1252d488d69e0/research/reductive-reciprocity/FIELD-CUT-ONE-PRIME-23.md) and [the rank-three class group count, §2](https://github.com/jawest/langlands-atg/blob/65c14b9c9a5f311d517391c780d1252d488d69e0/research/reductive-reciprocity/FIELD-CUT-U3-CONDUCTOR-COUNT.md).

* A common conductor modulus works universally precisely when it detects every root of unity and leaves a nontrivial choice at some inert place after restriction to the roots. Formula (4) below is an integer test.
* Every working modulus contains a working divisor on at most **three places**. Three is sharp, even for the minimum tame norm. With a single inert place the exact wild threshold is given in (5).
* For the original $\mathbf Q(\sqrt3)$ example the minimum common norm drops from 23 for a single tame place to 16 for one wild place and 12 for unrestricted support. For $F=\mathbf Q(\zeta_{24})^+$ the respective minima are 47, 32 and 32. In this quartic example a different modulus on each line reduces the last bound to 23.
* In an infinite family of arbitrarily large even base degrees one prime of norm 3 with exponent one, or one prime of norm 2 with exponent two, suffices for every odd rank. The former is absolutely optimal.

Throughout, **cost** means $N_F\mathfrak m=\prod_v q_v^{s_v}$ for a common integral ideal $\mathfrak m$ of $F$, requiring each character conductor over $E$ to divide $\mathfrak m\mathcal O_E$. Its norm over $E$ is the square of this cost. Tame means all $s_v\le1$. We allow any character of smaller conductor. An optimization with other nondecreasing costs on common moduli uses the same test. A per-line bound with varying supports is treated separately in §6. None of these costs is a bound for the index of a level on the unitary group.

## 1. From weights to a finite problem

Put $f=[F:\mathbf Q]$. The quadratic class character evaluated at $-1$ gives $(-1)^f=1$, since it is unramified at every finite place. Choose one complex embedding $\tau$ over each real place. Add $(m,m-1,\ldots,-m)$ to each highest weight to get a strictly decreasing integral list $A_\tau$. The line indexed by $j$ has position $p_\tau(j)$ at $\tau$, with the first ordering fixed, and exponent $a_{\tau j}=A_{\tau,p_\tau(j)}$ in units of $z/\bar z$. Define
$$
d_j=\sum_\tau(p_\tau(j)-1)\pmod2,\qquad
r_j=-\sum_\tau b_\tau a_{\tau j}\pmod w ,
\tag{1}
$$
where $w=|\mu(E)|$, $\zeta$ generates $\mu(E)$ and $\tau(\zeta)=\exp(2\pi i b_\tau/w)$. Each $b_\tau$ is invertible modulo $w$. The vector $d$ has even sum. For **any** fixed matching its residues $r_j$ can be prescribed independently. Vary just the first list modulo $w$ and add suitably spaced multiples of $w$ to keep it strictly decreasing. Subtracting the shift recovers dominant integral weights.

Use the norm-one torus $D=U(1)$ and pull back along $x\mapsto x/x^c$. Local and global Hilbert 90 give exactly the characters trivial on base idèles. At an inert place a common uniformizer lies in the base, so equality on units determines equality of the local characters. At an unramified inert place outside the support all the local lines are trivial.

For a chosen list let $\mathcal P_v$ partition the indices by local equality at inert $v$. Put
$$
W=\{x\in\mathbf F_2^n:\textstyle\sum_j x_j=0\},\qquad
V_v=\{x\in W:x\text{ is constant on every block of }\mathcal P_v\}.
$$
The exact occurrence condition is
$$
d\in\sum_{v\ {\rm inert}} V_v .
\tag{2}
$$
Every solution $\sum_v x_v=d$ gives a distinct tensor of multiplicity one. For fixed global lines their number, if nonzero, is $2^{\sum_v\dim V_v-\dim(\sum_v V_v)}$. There are only finitely many nonzero spaces.

Indeed the lines are distinct by the first list, conjugate orthogonal by their base restriction, and form a discrete generic parameter in the sense of trivial Arthur factor. Apply [Chen–Zou, JEMS 27 (2025), §§2.1–2.2, Theorem 2.6, pp. 4775–80](https://ems.press/content/serial-article-files/51452?nt=1#page=12) with its quasi-split classification inputs. The global sign is trivial, also explained in their Remark 5.5. The real compact labels alternate by decreasing position by [Atobe, Theorem A.4, p. 45](https://arxiv.org/pdf/1610.07794#page=45). A common reversal of the initial sign cancels because $f$ is even. Order reversal preserves positional parity in odd degree. At finite inert places the determinant difference $(-1)^m$ is a unit norm. The centralizer has one orthogonal multiplicity space per distinct line. Its determinant bits on the scalar minus are the block sizes modulo two, and a global line flip gives one reflection in its own block. The quasi-split central restriction and the tempered bijection in [Mok, Theorem 2.5.1](https://arxiv.org/pdf/1206.0882#page=32) therefore give exactly $V_v$. Split places give one GL member and no sign. Outside the support the inert partition is scalar and its only allowed bit is zero. The member there is hyperspecial spherical. Anisotropy gives cuspidality. These are applications of the published packet results, without general GL reciprocity or arithmetic tensor curve hypotheses.

For a definite Hermitian space one can first rescale the form to be positive everywhere by weak approximation and then multiply by the inverse of its totally positive determinant. In odd degree the new determinant is an even power, hence a norm. At the finite places the local forms now match $I_n$ by the classification of Hermitian spaces, and the real signatures match as well. The local-global isometry theorem for Hermitian spaces gives the same group. The construction uses this positive marking, with no assertion about a preassigned integral lattice. See also [Chen–Zou §2, pp. 4773–75](https://ems.press/content/serial-article-files/51452?nt=1#page=5) for the classification and pure inner data.

## 2. Local capacity and the class group

For $s=s_v>0$ set $q=q_v$, $p$ the residue characteristic, $e_v=\mathrm{ord}_v(p)$, and let $C_v$ be the quotient of the maximal compact of $D(F_v)$ by congruence to one modulo $\mathfrak p_v^s$. Denote its order by $c_v$ and the order of the image of $\mu(E)$ in it by $h_v$. Then
$$
c_v=\begin{cases}
(q+1)q^{s-1}&v\text{ inert},\\
(q-1)q^{s-1}&v\text{ split},
\end{cases}
\qquad
h_v=w/p^{k_v},\quad
k_v=\max\big(\{0\}\cup\{1\le k\le v_p(w):s\varphi(p^k)\le e_v\}\big).
\tag{3}
$$
The split prime contributes just one compact factor since the two character components are inverse. At an inert prime the reduction of the norm-one torus has order $q+1$ and the successive kernels have order $q$ by the residue trace. More explicitly the map $x/x^c$ on units surjects by Hilbert 90 and adjustment by a base uniformizer. It also maps principal units of level $s$ onto the corresponding norm-one subgroup, since a lift fixed modulo $\mathfrak p^s$ differs from a base unit by a principal unit of that level. For this last assertion use a basis $1,\theta$ of the unramified quadratic ring with $\theta-\bar\theta$ a unit. This includes residue characteristic two. Thus the filtration is exactly the pullback conductor filtration. At split places use $(x,1)$.

The prime-to-$p$ roots inject on reduction. For a primitive $p^k$-th root, each primitive conjugate differs from one by the same valuation, and $\Phi_{p^k}(1)=p$. Hence the valuation is $e_v/\varphi(p^k)$ since the relative ramification index is one. This proves (3), including the strict boundary when a root still vanishes modulo the specified power. No cyclicity of a wild quotient is needed.

Let $X=\prod_{v\mid\mathfrak m}\widehat C_v$ and $R:X\to\widehat{\mu(E)}=\mathbf Z/w$ be restriction followed by multiplication. Its image has order $h=\mathrm{lcm}_{v\mid\mathfrak m}h_v$ by finite group duality. An empty lcm is one. A line requires $R(x)=r_j$. Every such tuple gives exactly
$$
h_D=|\mathrm{Cl}(E)/\mathrm{im}\mathrm{Cl}(F)|
=\frac{h_E}{h_F}\,|\ker(\mathrm{Cl}(F)\to\mathrm{Cl}(E))|
$$
global choices, using ordinary classes. Indeed $D(F)$ meets the product of the real and finite compact groups in precisely $\mu(E)$ by Kronecker. After killing this intersection, extend trivially over $D(F)$ and across the finite quotient by divisibility of the circle. The quotient is the claimed class group since $\mathfrak a\mapsto\mathfrak a/\bar{\mathfrak a}$ is onto the norm-one ideals, invariant ideals are exactly extended ideals by absence of finite ramification, and Hilbert 90 identifies the principal images. Extensions are continuous since the starting subgroup is open. The ambiguity is the dual of the quotient. In particular a large class number cannot separate inert unit characters at fixed local data.

For a fixed matching, sum the tensor counts of (2) over the finite choices $x_j\in R^{-1}(r_j)$ and multiply by $h_D^n$. There is no permutation divisor since the first real list orders the global lines. Distinct unordered supports have different good standard data by GL isobaric uniqueness. This gives an effective count as well as an existence test.

## 3. Sharp common-modulus criterion

Write $h_{-v}=\mathrm{lcm}_{u\ne v}h_u$ over the support. A necessary and sufficient condition for **every** weight matching, already at any one fixed odd rank $n\ge3$, is
$$
\boxed{\,h=w\quad\text{and}\quad
\exists v\mid\mathfrak m\text{ inert with } c_v h_{-v}/w\ge2.\,}
\tag{4}
$$

**Necessity.** Swap positions one and two at just the second embedding. All other orders agree. Then $d=(1,1,0,\dots,0)$. Require $r_j=1$ for every line using (1). A primitive residue forces $h=w$. The projection of $\ker R$ to $\widehat C_v$ has order
$$
k(v)=\frac{|\ker R|}{|\ker R_{-v}|}
=\frac{c_v h_{-v}}{h}
=\frac{c_v}{h_v}\gcd(h_v,h_{-v}).
$$
If every inert projection is trivial all lines agree at every inert place, contradicting (2). The same adversary works even if the common modulus may be chosen after seeing the weights. Thus minimizing over common moduli for this single test gives the universal minimum.

**Sufficiency.** For a witnessing $v$ the projection of each fibre $R^{-1}(r)$ is a coset of the same subgroup of order $k(v)$. These cosets are equal or disjoint. In each distinct coset mark two elements by the two bits. For line $j$ select the element marked $d_j$ in its coset and lift it to the full fibre of $r_j$. Equal local characters at $v$ then imply equal bits. Put $x_v=d$ in (2) and zero at the other inert places. This gives an actual tensor for every rank. A non-witness place in the support may still have ramified inducing characters. Its zero label need not be spherical.

### One place

Only an inert place can work. Its exact minimum exponent is
$$
s_{\min}(v)=\max\left\{1,\ 
1+\left\lfloor\frac{e_v}{p-1}\right\rfloor\ \text{if }p\mid w,\ 
1+\left\lceil\log_q\frac{2w}{q+1}\right\rceil\right\}.
\tag{5}
$$
Omit the middle term if $p\nmid w$. Use integer comparisons for the last term. Injectivity requires detecting the last order-$p$ root, and two choices require $c_v\ge2w$. In particular no dyadic prime alone works tamely since $-1$ disappears. An inert prime of norm 3 works tamely precisely for $w=2$. For $w=2$ the dyadic threshold is exactly $e_v+1$.

### At most three places

Take the witness $v$ in (4). If $h_v=w$, either it works alone or some other $h_u$ shares a prime divisor with $h_v$ and the pair works. Otherwise $h_v$ lacks only a power of its own residue characteristic $p$. Some $u$ restores the full $p$-part, so $\mathrm{lcm}(h_u,h_v)=w$. The pair works if $c_v>h_v$ or $\gcd(h_v,h_u)>1$. In the remaining case the formula for $k(v)$ forces a third place $t$ with $\gcd(h_t,h_v)>1$. These three suffice. A genuine three-place obstruction requires $w$ supported on precisely two rational primes, since otherwise the two deficient images share at least one untouched prime. One prime is necessarily 2.

This proves that enumeration of singletons, pairs and triples suffices under any downward-closed common budget. For exact norm minimization enumerate prime powers through an initial successful cost and keep products within that cost. For wild budgets any inert prime and (5) give a starting point. For a tame bound let $L=E(\zeta_M)$ with $2w\mid M$, supported on the primes of $2w$ and with $\varphi(p^{v_p(M)})>[F:\mathbf Q]$ at each such prime. These choices ensure that all places above those primes ramify in $L/F$, by absolute ramification indices. The extension $L/F$ is Galois. Complex conjugation fixes $F$ and restricts to $c$ on $E$. By [Ahn–Kwon, Theorem 1.1, p. 1413](https://www.numdam.org/item/10.5802/aif.3274.pdf#page=4) there is an unramified prime in its Frobenius class with norm at most $|\Delta_L|^{12577}$. Its residue size satisfies $q\equiv-1\bmod 2w$ and it is inert in $E$, so it works. This large unconditional bound certifies termination. In practice one stops at the first successful upper bound. Local character lists can be obtained by finite abelian group decomposition and restriction, without finding primitive generators of wild units.

## 4. Exact small budgets

### The original field

Let $E=\mathbf Q(\zeta_{12})$, $F=\mathbf Q(\sqrt3)$. Here $w=12$. At 2 and 3 the base has $q=p$, $e_v=2$ and the CM extension is inert. The lists of $(c_v,h_v)$ in increasing exponent begin
$$
2:\ (3,3),(6,6),(12,12),(24,12),\qquad
3:\ (4,4),(12,12),(36,12).
$$
The tame pair has no kernel. Raising the dyadic exponent to two makes the pair work at cost $4\cdot3=12$ since the images now overlap in order two. At cost below 12 the only other possible place is over 11, with $(12,12)$ and no freedom. Thus 12 is sharp. The least single-place wild cost is $2^4=16$. The least tame pair costs $2\cdot11=22$ and the least tame singleton costs 23. Indeed away from 6 a prime inert over $F$ must have $q\equiv-1\bmod12$. Below 23 only 11 qualifies, and at 23 the residue norm-one group has order 24.

### A real quartic with different optimal answers

Take $E=\mathbf Q(\zeta_{24})$, $F=E^+=\mathbf Q(\sqrt2,\sqrt3)$, $w=24$. At 2 inertia acts trivially on $\mu_3$, at 3 trivially on $\mu_8$, so neither contains conjugation. This proves no finite relative ramification. At 2 the decomposition group contains conjugation since $2\equiv-1\bmod3$ and the inertia group acts fully on $\mu_8$. There is one inert base place of norm 2 and absolute ramification index four. At 3 the powers of 3 modulo 8 do not contain minus one, giving two split base places of norm 9. These follow from the cyclotomic decomposition law, see [Nebe, Theorem 7.7](https://www.math.rwth-aachen.de/~Gabriele.Nebe/Vorl/AZTI.pdf#page=32). The same inertia argument with 4 and 3 gives the preceding field. The root counts also follow from the cyclotomic degree formula by adjoining an extra root and taking the lcm of the orders.

The dyadic list is
$$
(3,3),(6,6),(12,12),(24,12),(48,24).
$$
At norm 9 it begins $(8,8)$. The pair of costs 2 and 9 detects all roots but has no freedom. At primes away from 6 the Galois group over $\mathbf Q$ has exponent two. A prime has residue degree one in $F$ exactly for rational primes $\pm1\bmod24$, inert for the minus sign. Other primes have degree two in $F$ and split in $E$. In particular the first odd inert norm away from 6 is 23, with $(24,24)$, and the next is 47. The split prime norm 25 cannot help at cost below 32 with any other place. These facts exhaust the candidates and show
$$
\begin{array}{c|cc}
&\text{one place}&\text{arbitrary common support}\\\hline
\text{tame}&47&46=2\cdot23\\
\text{wild allowed}&32=2^5&32 .
\end{array}
$$
For instance at cost 46 the inert projections overlap through order three. At norm 23 alone every primitive prescription has a unique local extension despite the relatively large residue field.

### Three places can be essential

Put $E=\mathbf Q(\sqrt{-3},\sqrt{-491})$, $F=\mathbf Q(\sqrt{1473})$. The two coprime negative fundamental discriminants give $|\Delta_E|=1473^2$ by the biquadratic discriminant formula, or by taking the product integral basis for coprime discriminants. Thus $E/F$ is unramified at finite places. Its roots have order $w=6$ since the Galois group has exponent two and the quadratic subfields exclude $i$. The two places above 2 have norm 2 and are inert since both discriminants are $5\bmod8$. At 3 the base prime is ramified over $\mathbf Q$ and split in $E/F$ since $-491\equiv1\bmod3$. The base discriminant is nonsquare modulo each of $5,7,11$.

Consequently the entire tame list through norm 12 is
$$
(2,\mathrm{inert},3,3),\quad(2,\mathrm{inert},3,3),\quad
(3,\mathrm{split},2,2)
$$
in the order $(q,\text{type},c_v,h_v)$. A pair of dyadic places misses the 2-part. A dyadic place and the split place have coprime images and trivial kernel. All three together work at cost 12, the sharp tame optimum. Explicitly use the split character for the order-two component and divide the order-three component between the two dyadic characters, choosing one of them to encode the desired bit. This example explains why counting only inert primes in a study of general support is unsafe. If only inert support is allowed, discard split places in (4). For a sharp support example using only inert places, base change the original $\zeta_{12}$ pair by $\mathbf Q(\sqrt{73})$. Both 2 and 3 split in the extra field. The enlarged multiquadratic CM field still has $w=12$ since it does not contain $\sqrt2$. Use the two places over 2 and one over 3 tamely. The capacities and image orders are $3,3,4$, so every proper subproduct fails.

## 5. Small primes in growing fields and a class group control

Let $a=19$, $b=91$, $F_0=\mathbf Q(\sqrt{ab})$, $E_0=\mathbf Q(\sqrt{-a},\sqrt{-b})$. Enlarge by any list of distinct primes $\ell_i\equiv1\bmod24$ prime to $ab$, setting
$$
F=F_0(\sqrt{\ell_1},\ldots,\sqrt{\ell_t}),\qquad E=E_0 F.
$$
Already $\ell_1=73$ gives a nonquadratic totally real field. The base degree is $2^{t+1}$ by independence of square classes. Coprime fundamental discriminants give finite unramifiedness of $E_0/F_0$, preserved by base change. The Galois group of $E/\mathbf Q$ has exponent two, so its roots of unity have order dividing 24 (check the odd prime factors and powers of two). Neither $i$ nor $\sqrt{-3}$ occurs by square classes, whence $w=2$. Both negative discriminants are 5 modulo 24. Hence 2 and 3 split completely in $F$ and are inert in $E/F$ at every place above them. Each extra real quadratic field splits at both primes.

One place above 3 gives $(c,h)=(4,2)$ tamely. One place above 2 gives $(6,2)$ at exponent two, while tame reduction loses $-1$. Thus 3 is the smallest possible common norm and 4 the best dyadic cost, simultaneously for unbounded field degree and odd rank. More concretely the tame order-four characters above 3 use exponents $[r_j]_{0,1}+2d_j$ on a generator. The same prime in any fixed field works for all $n$. The extension primes exist by Dirichlet’s theorem. No splitting at additional primes of the matching is needed.

**Class group control at the bottom.** In $F_0=\mathbf Q(\sqrt{1729})$ the ramified prime over 19 is nonprincipal. A generator would give $x^2-1729y^2=\pm76$, impossible modulo 13 since both signs of 19 are nonsquares there. It becomes principal in $E_0$ by $\sqrt{-19}$, as is seen by squaring the ideals. In fact $h_D=2$ here. The following derivation checks both the units and the class factor.

Write $U_K=\mathcal O_K^\times$, $Q=[U_{E_0}:\mu(E_0)U_{F_0}]$. The map $u\mapsto u/\bar u$ has image of order $Q$ since $\mu(E_0)=\{\pm1\}$. Capitulating ideals modulo principals correspond to $\mu(E_0)/\{u/\bar u:u\in U_{E_0}\}$ by mapping a generator of an extended principal ideal to its ratio with its conjugate. The ratio is a norm-one unit. Hilbert 90 gives surjectivity because invariant ideals descend, and a trivial ratio after adjustment gives a base generator. Thus the kernel size is $2/Q$, necessarily two here. With complex logs counted twice, $R_{E_0}/R_{F_0}=2/Q$ for the regulators. The zeta identity
$$
\zeta_{E_0}\zeta_{\mathbf Q}^2=\zeta_{F_0}\zeta_{\mathbf Q(\sqrt{-19})}\zeta_{\mathbf Q(\sqrt{-91})}
$$
follows by the three nontrivial quadratic characters. Compare residues using the [analytic class number formula](https://math.mit.edu/classes/18.785/2015fa/LectureNotes18.pdf#page=1). All four nontrivial fields have two roots of unity and $|\Delta_{E_0}|=\Delta_{F_0}^2$, so
$$
h_D=(h_{E_0}/h_{F_0})(2/Q)=h(-19)h(-91)=1\cdot2 .
$$
The reduced positive primitive forms are $(1,1,5)$ for $-19$ and $(1,1,23),(5,3,5)$ for $-91$. Thus ignoring capitulation would give one instead of two. For a fixed choice of the local characters in the single-prime construction this makes $2^n$ distinct global lists, each with its unique occurring tensor. It does not change either minimum.

## 6. If each line can spend its own budget

A bound $N_F\mathfrak f_j\le B$ separately on each base conductor allows the lcm to cost more than $B$. There is still a finite exact criterion. Take the common ambient modulus with local exponents $\lfloor\log_{q_v}B\rfloor$ at $q_v\le B$, or cap them further for a tame problem. For residue $r$ let $Y_r$ be all tuples of compact characters in this ambient group of **actual** cost at most $B$ and restriction $r$. They can be listed by enumerating admissible moduli and inflating to the ambient group.

For universality in all odd ranks, choose one binary function $g_v$ on the local character set at each inert place. The test is whether one can arrange
$$
\left\{\sum_{v\ {\rm inert}} g_v(y_v):y\in Y_r\right\}=\mathbf F_2
\quad\text{for each }r.
\tag{6}
$$
This is a finite search. Equivalently choose two tuples per residue and solve the linear equations making their sums differ. For a single fixed matching, require the indicated sums $d_j$ on chosen tuples of residues $r_j$.

To prove sufficiency select tuples giving the desired bits. The resulting local vectors are constant on equality classes. At each place add the constant vector of their coordinate sum. Since $n$ is odd this makes them even, and since $d$ is even the changes sum to zero. This gives (2). Conversely any solution of (2) defines such functions on the values used. For necessity of full (6), take $n=2w+1$ and transpose $w/2$ disjoint odd-even pairs in one ordering, leaving all other orderings unchanged. There are $w$ one-bits and $w+1$ zero-bits. Use (1) to require each residue in both sets. Any solution now gives (6) on the whole residue set. Thus this one rank decides universality in all ranks. The argument also handles any larger odd fixed rank. For smaller fixed ranks enumerate the finitely many attainable bit patterns and residue assignments.

**Quartic separation of the two budgets.** In the $\zeta_{24}$ example the per-line minimum allowing wild conductors is **23**. Below 23 any tuple of primitive residue must use the cost-18 pair over 2 and 3. The restriction to the inert dyadic coordinate is forced by its component of order three, regardless of which split place above 3 is used. Thus the primitive-residue transposition fails. At cost 23 give the inert norm-23 coordinate value one under $g_v$ for every nontrivial character and zero otherwise. On the dyadic coordinate give value one only to the unique nontrivial kernel character at exponent four (order of the kernel $24/12=2$), which cannot be tame. Use zero functions elsewhere. For each nonzero residue the cost-18 pair gives bit zero and the norm-23 place gives bit one. For zero residue use the trivial tuple or the cost-16 dyadic kernel character. This proves (6), in fact with the same lower bound already in rank three. Over the original $\zeta_{12}$ field every individual modulus below 12 has trivial restriction kernel, so the all-zero-residue transposition still fails and 12 remains optimal.

## 7. What the level assertion buys

The selected local members are smooth, hence fixed by some sufficiently small compact open subgroup. Outside the common support the construction gives hyperspecial fixed vectors. For fixed $n$, field and local exponent cap at an inert place there are only finitely many local line multisets and packet members, so a single sufficiently deep principal congruence subgroup fixes a nonzero vector in each, by taking a maximum of finitely many depths. At split places unramified twists on the inducing lines do not affect the compact restriction of normalized unitary principal series by Iwasawa decomposition. For these tempered GL line sums the induction is irreducible, so the same uniform existence holds there. This supplies an existence statement about a common finite level at fixed rank. No specific depth at the auxiliary places, uniform depth as $n$ grows, or dimension of the fixed spaces follows from the character budget. In particular a nontrivial packet bit cannot be read as a hyperspecial spherical member for the unramified normalization. Tensor counts above carry no fixed-vector dimension factors.

## 8. Reproducible checks

The code below enumerates all moduli up to the asserted optima for both cyclotomic fields. It derives residue sizes and split types from rational primes. It also tests the three-place obstruction, the reduced forms, and the class group example’s congruences. For the two cyclotomic fields the root order equals the conductor of the cyclotomic field.

~~~python
from itertools import product
from math import gcd, lcm, isqrt, prod

def prime(p):
    return p > 1 and all(p % a for a in range(2,isqrt(p)+1))

def works(w,rows):
    # rows are (cost, inert, capacity, root image)
    if lcm(*(r[3] for r in rows)) != w:
        return False
    return any(r[1] and r[2]*lcm(*(s[3] for j,s in enumerate(rows)
                                   if i!=j)) >= 2*w
               for i,r in enumerate(rows))

def places(w,B):
    for p in range(2,B+1):
        if not prime(p):
            continue
        u=w
        while u%p==0:
            u//=p
        part=w//u
        e=part-part//p if part>1 else 1
        f=1
        while pow(p,f,u) not in (1,u-1):
            f+=1
        q=p**f
        inert=pow(p,f,u)==u-1
        if q>B:
            continue
        count=sum(gcd(j,w)==1 for j in range(w))//(2*e*f)
        opts=[]
        s=1
        while q**s<=B:
            lost=1
            while lost*p<=part and s*lost*(p-1)<=e:
                lost*=p
            size=(q+(1 if inert else -1))*q**(s-1)
            assert size%(w//lost)==0
            opts.append((q**s,inert,size,w//lost))
            s+=1
        for _ in range(count):
            yield opts

def optimum(w,B,tame,single):
    choices=[[None]+(v[:1] if tame else v) for v in places(w,B)]
    best=B+1
    for t in product(*choices):
        rows=[r for r in t if r]
        cost=prod(r[0] for r in rows)
        if cost<best and (not single or len(rows)==1) and works(w,rows):
            best=cost
    return best

for w,B,answer in [(12,23,[23,22,16,12]),(24,47,[47,46,32,32])]:
    got=[optimum(w,B,t,s) for t in (True,False) for s in (True,False)]
    assert got==answer
    print(w,got)

assert prime(491) and all(pow(1473,(p-1)//2,p)==p-1 for p in (5,7,11))
for w,k in [(6,2),(12,4)]:
    a=[(2,True,3,3)]*2+[(3,w==12,k,k)]
    assert works(w,a) and not any(works(w,a[:i]+a[i+1:]) for i in range(3))

def forms(D):
    for a in range(1,isqrt(abs(D)//3)+1):
        for b in range(-a,a+1):
            c,R=divmod(b*b-D,4*a)
            if R or c<a or (b<0 and (a==c or abs(b)==a)):
                continue
            if gcd(a,b,c)==1:
                yield a,b,c
assert list(forms(-19))==[(1,1,5)]
assert list(forms(-91))==[(1,1,23),(5,3,5)]
assert all((-d)%24==5 for d in [19,91])
assert all(x*x%13 not in (76%13,(-76)%13) for x in range(13))
print("support and class checks passed")
~~~

The finite checks certify the displayed arithmetic examples. The uniform rank statements follow from the packet formula, finite character duality and the two choices per projected fibre.

