# Even cycles and unbounded tempered multiplicity on definite SU(n)

## 1. Result

Take $E=\mathbf Q(i)$, $G=U(I_n)$ and $H=SU(I_n)$ over $\mathbf Q$. The following is a deduction from the unitary packet and transfer inputs listed below. Multiplicity means copies of one irreducible adelic representation, before taking any level invariants.

**Proposed theorem for review.** For every fixed even $n\ge4$, cuspidal multiplicity on $H$ is unbounded among everywhere tempered representations trivial at infinity and on the center. The component at 2 can be held fixed. Choose $k$ distinct primes $S$ congruent to $-1\bmod 8n$. The representations below are spherical off $S\cup\{2\}$. Set
$$
 C_n(k,r)=k![z^k]\left((\sinh z)^r(\cosh z)^{n-r}
                    +(\sinh z)^{n-r}(\cosh z)^r\right).
$$
There is an explicit restricted tensor $\sigma_S$ with the following exact multiplicity, including zero when the selection fails.

| Rank | Multiplicity | Positive exactly for |
|---|---:|---|
| $n=4m$ | $4C_n(k,m)$ | $k\ge m$, $k\equiv m\bmod2$ |
| $n=4m+2$, $m\ge1$ | $C_n(k,2m)$ | $k\ge2m$, $k$ even |

On the indicated parity subsequence,
$$
 C_n(k,r)=\frac{n^k}{2^{n-2}}+O_n((n-2)^k).
$$
Dirichlet supplies arbitrarily large sets. The ramification and the representation vary. The group, real type, central character and dyadic type do not.

**Rank four.** The answer is exactly $4^k$ for odd $k$. For example the primes $31,127,191$ give 64 copies. For even $k$ the same choice gives zero. A different dyadic choice gives four *different* local constituents, each with global multiplicity $4^{k-1}$ for positive even $k$.

**Rank six.** The group at 2 is the nonsplit Hermitian inner form of Witt index two. The construction gives two copies at $S=\{47,191\}$ and 80 for $k=4$. One needs the negative pure-space sign at 2.

This extends the question in [*A cycle formula for tempered multiplicities on definite SU(n), n odd*, revision 89d76d5](https://github.com/jawest/langlands-atg/blob/89d76d57ab644983462d7a5cac3a3beed2247add/research/reductive-reciprocity/FIELD-CUT-SU-ODD-CYCLE.md). The changes are essential. Use odd powers of a conjugate-symplectic character, count an additional orbit at 2 in ranks divisible by four, and impose the bipartite parity obstruction. The rank-two edge is fixed by rotation, so this proof starts at four.

### Inputs and qualifications

* Use [Chen–Zou, JEMS 27, pp. 4775–80, Case U0, Theorems 2.1 and 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=7), for generic elliptic parameters on pure inner forms and weak transfer. We take their results with their quasi-split dependencies as inputs, including the qualifications on [pp. 4771–72](https://ems.press/content/serial-article-files/51452?nt=1#page=3). No independent proof of the trace formula foundations is intended. Generic refers to the parameter. The chosen real and finite representations need not be Whittaker generic.
* Use the compatible enhanced LLC in [Chen–Zou, *Local Langlands correspondence for unitary groups via theta lifts*, §§2.1–2.5, Theorem 2.5.1(2),(5),(9), Propositions 7.2.3 and 7.3.1](https://arxiv.org/pdf/2008.01771#page=6). We need the even-dimensional result on both Hermitian spaces, including at 2. For the compact labeling use [Ichino, §§5.2–5.3.1, pp. 12–13](https://arxiv.org/pdf/2002.09148#page=12), and at split places use ordinary GL correspondence.
* Exactness also uses the [partial Rankin–Selberg pole theorem](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48) for unitary cusps, as in [Jacquet–Shalika](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf) and [Jacquet–Piatetski-Shapiro–Shalika](https://www.math.columbia.edu/~hj/Rankin%20Selberg%20convolutions.pdf), and nonvanishing at one for nontrivial unitary Hecke characters. For the unbounded lower bound one can omit the exclusion of competitors, including weak transfer. No general multiplicity conjecture for special unitary groups or arithmetic GL reciprocity is needed.

## 2. A character whose square rotates the packet

Write $T=U(1)$ and $Q(a)=a/\bar a$. Let $\omega$ be the quadratic character of $E/\mathbf Q$. We construct a unitary Hecke character $\gamma$ of $E$ restricting to $\omega$.

At infinity take $\gamma_\infty(z)=z/|z|$. At $p\in S$ inflate a character of exact order $2n$ of $\mathbf F_{p^2}^\times/\mathbf F_p^\times$. This group is cyclic of order $p+1$, so the kernel contains its subgroup of order four by $8n\mid p+1$. In particular the character kills $i$ and $1+i$ because $(1+i)^4=-4$.

At 2 reduce units modulo $(1+i)^3$. The unit quotient has four elements and the four Gaussian units reduce distinctly by their pairwise differences. Take the inverse of the resulting $\mu_4$-valued character. Write $\theta$ for the product on finite units, trivial elsewhere. If a finite idèle $a$ has fractional ideal $(t)$, set
$$
             \gamma_f(a)=\gamma_\infty(t)^{-1}\theta(a/t).
$$
Principality and $\gamma_\infty\theta=1$ on Gaussian units prove independence of generator and triviality of the full character on $E^\times$. On rational odd units at 2 the auxiliary character is the sign modulo four. Indeed units congruent to $\pm1\bmod4$ reduce to $\pm1$ in the dyadic quotient. Rational generators and the real sign therefore give precisely $\gamma|_{\mathbb A_\mathbf Q^\times}=\omega$, and $\gamma^c=\gamma^{-1}$.

Put $\lambda=\gamma^{-2}$. The local data are as follows.

* At $p\in S$, $\gamma_p(p)=-1$ by restriction to the base, and the unit character has order $2n$. Thus $\lambda_p$ has order $n$ and kills the base.
* At 2, $\gamma_2(1+i)=\exp(-\pi i/4)$ by the generator formula and the kernel check at the selected primes. Its order is eight and $\lambda_2$ has order four, independent of $S$.
* At every other inert prime $\gamma_p$ is unramified quadratic and $\lambda_p=1$. At a split prime the value in one orientation of $\lambda$ on a uniformizer is $\pi/\bar\pi$ up to a root of unity or inversion, for a Gaussian prime generator $\pi$. Its valuation at $(\pi)$ is nonzero, so it has infinite order.

Use the distinct generic global lines
$$
       L_j=\gamma^{n-1-2j}=L_0\lambda^j,\qquad 0\le j<n.
$$
Each restricts to $\omega$ as required for even rank. Their product is identically one. Their list of angular half-exponents in decreasing order gives the Harish-Chandra list $\rho_n=((n-1)/2,\ldots,(1-n)/2)$, so the compact highest weight is zero. The automorphic center is trivial for every occurring list. For example its character pulled back by $Q$ agrees almost everywhere with the product of the lines by unramified correspondence and hence everywhere by uniqueness for characters. Hilbert 90 is surjective on idèles, using unit preimages at unramified places. Local determinant twists used below at 2 and $S$ have order dividing $n$ whenever they preserve the parameter, hence preserve the center as well.

## 3. The marks and the dyadic calculation

Take the global Whittaker datum from the standard additive character with real component $\exp(-2\pi i x)$ and trace-zero element $i$, using $\psi(\tfrac12\mathrm{Tr}_{E/\mathbf Q}(ix))$ as in Ichino. This is unramified at odd inert primes. Use the associated pure-space markings. The signed determinant of $I_n$ is $(-1)^{n/2}$. At odd inert primes it is a norm, while $-1$ is not a norm at 2 or infinity (at 2 a unit norm is $1\bmod4$). Thus the pure signs at 2 and infinity are both $(-1)^{n/2}$.

Write signs as bits, with one for minus. The compact label on global lines is
$$
                       t_j=j\bmod2.
$$
Indeed for the positive definite signature, Ichino's one-based formula is $(-1)^{i-1}$ at position $i$. Each nonsplit local line type of multiplicity $a$ contributes one reflection bit $x$. Its contribution to the scalar sign is $ax\bmod2$. The pullback to global lines **repeats** $x$ on every line of that type. These rules follow from determinant on the $O(a)$ multiplicity group, comparing a single coordinate reflection and the scalar $-I_a$.

At unselected odd inert primes choose the trivial label, spherical by the unramified normalization. There is one type of multiplicity $n$, so the scalar condition alone would not single out this member. At split places take the unique prescribed member. At $p\in S$ all $n$ types are distinct and every even label is allowed. Choose one of the edges
$$
               v_j=e_j+e_{j+1},\qquad j\in\mathbf Z/n.
$$
At 2 group the indices by residue modulo four. The types are $L_0\lambda_2^a$ in local notation, $a=0,1,2,3$. For a dyadic label $b$ let $u(b)_j=b_{j\bmod4}$. The following are the orbits used in the theorem.

| Rank | multiplicities at 2 | dyadic labels |
|---|---|---|
| $4m$ | $(m,m,m,m)$ | all four cyclic shifts of $(1,1,0,0)$ |
| $4m+2$, $m$ even | $(m+1,m+1,m,m)$ | the single bit at residue 1 |
| $4m+2$, $m$ odd | $(m+1,m+1,m,m)$ | the single bit at residue 3 |

The first row has scalar exponent $2m$ and the other two pick an odd multiplicity, so all are relevant. In the last two rows using the zero label would put the representation on the wrong form. For any fixed ordering of $S$, the generic formula gives multiplicity one upstairs precisely for lists satisfying
$$
                    \sum_{p\in S}v_{j_p}=t+u(b).                    \tag{1}
$$

Changing a finite Whittaker datum by the nontrivial class multiplies the label on an element by $(-1)^{\dim\phi^a}$ in the notation of Chen–Zou Proposition 7.3.1. Thus each reflection here flips once, including for a repeated line, and the pullback changes by the all-ones vector. The other real convention likewise interchanges the alternating patterns. For a coherent global change by a rational factor the number of such changes is even by the product formula for $\omega$. Equation (1) is unchanged when the *same members* are relabeled everywhere. One must transport the local orbits too. Keeping all finite numerical bits unchanged while changing just the real convention is not that operation.

## 4. Restriction, self-twists and centers

A local character of $T$ acts by determinant twist, multiplying the lines by its pullback via $Q$ and transporting their labels. In a geometric progression of local characters, a preserving translation must take $L_0$ to some $L_j$, hence be a power of $\lambda_v$. Every such power descends along $Q$. At selected primes these translations act by all cyclic rotations, freely on the edge orbit for $n\ge4$. At 2 in rank $4m$ all four translations preserve the parameter and act freely on the chosen label orbit. In rank $4m+2$ no nonidentity rotation preserves the multiplicity vector. Elsewhere there is no nontrivial preserving translation, by scalarity or the infinite-order interval calculation. At infinity the $n$th power on $T(\mathbf R)$ is onto. Consequently the selected local **members** have no nontrivial self-twist.

Here are details of the center issues. Locally $G_v/(T_v H_v)\simeq T_v/T_v^n$ by determinant and its section $s(a)=\mathrm{diag}(a,1,\ldots,1)$. This is finite by the local unit filtration even at primes dividing $n$. The commutant of $H_v$ on an irreducible unitary $G_v$-representation decomposes under conjugation by this finite quotient into determinant intertwining spaces, each of dimension one for an actual self-twist and zero otherwise. Trivial stabilizer therefore implies irreducible restriction. More generally if two restrictions overlap, the scalar characters agree on $T_v[n]$. Their quotient descends under powering to $T_v^n$ and extends to $T_v$ by character extension for closed subgroups of locally compact abelian groups. Aligning the centers this way and taking a character space of the nonzero intertwiner space gives local determinant equivalence. No assumption of unique $n$th roots is needed.

For clarity even the global power test holds in this particular field:
$$
             T(\mathbf Q)\cap T(\mathbb A)^n=T(\mathbf Q)^n.
$$
Indeed for each prime power $d\Vert n$ and $a$ in the intersection, $X^d-a$ has a root in every completion of $E$. By Chebotarev every element of its splitting group fixes some root. Over $E(\mu_d)$ a nontrivial element would act as a fixed-point-free translation, so the splitting field is $E(\mu_d)$. Its group is cyclic for odd prime powers, and for powers of two it lies in the cyclic units congruent to one modulo four because $i\in E$ (the case $d=2$ is immediate). A generator fixes a root, hence there is a root over $E$. Combining the coprime powers by Bézout gives an $n$th root whose rational norm is positive and has $n$th power one. This proves the test. In particular for $B=T(\mathbf Q)\backslash T(\mathbb A)$ we have $B[n]=\mathrm{im} T(\mathbb A)[n]$, and two automorphic extensions of the same derived central character differ by an $n$th power of a character of $B$, by compact character extension along $B^n$. We will actually use the full determinant fibration, which bypasses this global power issue.

The local restrictions for all choices in the specified orbits coincide. Their restricted tensor product $\sigma_S$ is irreducible, since a commuting operator compresses to scalars on every finite tensor block with fixed reference tail and these nested subspaces have dense union. Temperedness passes down by finite index modulo the scalar center, or restriction of the regular representation to an open finite-index subgroup and projection to the appropriate central character there. Even when the list fails (1), its individual local factors have trivial central character. To see this without using ramified central-character compatibility, enlarge $S$ by one further prime distinct from the place being checked. All the old nonsplit parameters away from the added prime remain unchanged, by the calculations in §2. Prescribe any original list and compensate its discrepancy in (1) at the added prime by an arbitrary even label. This is possible because the real and dyadic scalar signs cancel. The resulting occurring tensor has trivial center by the cofinite argument in §2. At split places use the product-one GL central character directly.

## 5. Actual copies and the exclusion of competitors

Write $[J]=J(\mathbf Q)\backslash J(\mathbb A)$ with invariant probability. These quotients are compact by anisotropy, and all automorphic occurrences on $G,H$ are cuspidal. For continuous finite-level, finite-real-type vectors upstairs set
$$
  P(a)=\int_{[H]} f(hs(a))\,\overline{g(hs(a))}\,dh,\qquad a\in[T].
$$
Rational changes of lift preserve the integral by conjugation on $[H]$. Integrating over $[T]$ gives the invariant probability integral on $[G]$ by right invariance under the determinant section and the kernel. Thus the Fourier coefficient at $\eta$ is $\langle f,(\eta\circ\det)g\rangle$. The expansion is finite for these vectors by the level and real-type conditions. Evaluation at the identity gives the inner product of the restrictions.

For two lists in the chosen orbits, any nonzero coefficient forces the local determinant twists to be trivial off $\{2\}\cup S$ by the stabilizer calculation. But $T(\mathbf Q)$ is dense in that finite product by weak approximation on $E$ followed by $Q$ and local Hilbert 90. Hence $\eta=1$. The restriction on each occurring copy extends isometrically and different lists have orthogonal images, since their upstairs representations are inequivalent. This proves the lower bound without any multiplication or division by a central index. The argument applies even when there are local self-twists at 2 alone.

Here are details ensuring the bound is exact.

1. The fibre at one is an embedded compact $[H]$. Extend continuous functions to $[G]$, then approximate by finite-level averaging and compact Peter–Weyl approximation. Each level and real-type space is finite dimensional by the finite double coset decomposition. Thus restrictions of the algebraic spectral sum are dense.
2. On any irreducible upstairs copy restriction is bounded. For $f=g$ the Fourier formula bounds its squared norm by the number of automorphic determinant self-twists times $\|f\|^2$. This number is finite. Such characters have exponent dividing $n$ by the center and are unramified off a fixed finite set by unramified parameter compatibility. Pullback by $Q$, finiteness of local bounded-exponent character groups and ray class finiteness suffice. Consequently any copy contributing after projection to the $\sigma_S$-isotypic space must have local overlap at every place, by taking matrix coefficients on the complementary factors. Section 4 gives local determinant equivalence, without having fixed the central character of the competitor.
3. At good places the resulting twist is unramified, since both ordinary parameters are unramified. The weak standard support $\Sigma$ of a competitor thus differs place by place by scalars from the displayed lines. A longer Arthur string would give eigenvalues of unequal absolute values at good split primes, impossible here. Thus $\Sigma$ is a sum of distinct unitary cusps. For each of $\chi=1,\lambda^{-1}$ compare outside a common finite set $B$ the partial products
$$
                  L^B(s,\Sigma\times(\Sigma^\vee\otimes\chi)).
$$
The local scalars cancel, so these are the same meromorphic functions as for the original support. For $\chi=1$ the pole order at one is $n$, at most the number of cuspidal blocks by the pole theorem. Every block is therefore a line. For $\chi=\lambda^{-1}$ the order is $n-1$ by character nonvanishing, so among the competitor lines there are exactly $n-1$ ordered ratios equal to $\lambda$. Multiplication by $\lambda$ has in-degree and out-degree at most one and has no cycles by its infinite order. Thus the lines form a single path $M_0\lambda^j$.
4. The translating character $M_0/L_0$ is trivial on base idèles since **both** lines restrict to $\omega$. There is no middle line in even rank. Hilbert 90 descends this ratio via $Q$ to an automorphic character of $T$. Untwist the competitor globally, leaving the restricted functions unchanged. With supports aligned, local equivalence allows precisely the indicated edge and dyadic orbits and no other changes. Each admitted tensor has multiplicity one upstairs. Its global twists contribute identical images by multiplication of functions, and density excludes any additional copies.

## 6. Exact combinatorics and falsification tests

For an even target $w=t+u(b)$, the parity vector of the edge counts has boundary $w$ on the cycle. There are exactly two possibilities, complementary since the kernel consists of the empty and full cycles. If one has weight $r$, the word count is $C_n(k,r)$ by the exponential series for odd and even counts on labeled positions. The two vectors are distinct even when $r=n-r$. Each edge touches one odd vertex, so
$$
               k\equiv\sum_{j\ {\rm odd}}w_j\pmod2.
$$
Unlike the odd-cycle case, complementation cannot repair an incorrect parity. The sharp minimum length is $\min(r,n-r)$. Expanding the hyperbolic functions, the extreme exponential bases $n,-n$ contribute equally on the allowed parity and cancel otherwise. The remaining absolute bases are at most $n-2$, giving the stated asymptotic.

* For $n=4m$ the target is one adjacent pair in every period of four, possibly straddling two periods. The boundary can be filled by $m$ disjoint edges. There are four independent choices of the **dyadic member** in the common restriction orbit. This gives $4C_n(k,m)$.
* For $n=4m+2$ the dyadic bit deletes one odd residue class from the compact pattern. If $m$ is even, $m$ vertices remain at $3,7,\ldots,4m-1$, giving $2m$ edges by pairing consecutively along intervals of length four. If $m$ is odd, $m+1$ vertices remain at $1,5,\ldots,4m+1$, giving $2m+2$ edges, whose complement has $2m$. Only one dyadic label is available in this orbit.

For $n=4$ an odd number of edge letters always sums to an adjacent pair, since each bipartition side has two vertices and must have odd weight. Adding $t$ takes adjacent pairs to adjacent pairs, giving exactly one compatible dyadic choice per odd word, hence $4^k$. If instead the dyadic label is zero, its stabilizer is cyclic of order four. The restriction has **four inequivalent constituents of multiplicity one**. Indeed the commutant is generated by the powers of a unitary intertwiner for a generator, in distinct character spaces, and its fourth power is scalar. The same Fourier proof works because the only possible additional local twists are at 2. The upper bound argument for any one constituent now allows just the zero dyadic orbit. For $k>0$ even, the boundary must be the opposite pair $t$. Each of the four possible even boundaries is achieved equally often: every edge word prefix of length $k-1$ has adjacent boundary, and exactly one last edge reaches each even boundary having even weight on both sides. Thus each individual constituent has multiplicity $4^{k-1}$. This checks that local splitting is not an additional multiplicity factor.

In rank six $t$ has support $\{1,3,5\}$ and the negative dyadic mark deletes vertex 3. The two paths of lengths 2 and 4 between 1 and 5 give $C_6(k,2)$. At $k=2$ only the two orders of the wraparound path work. Switching to the zero dyadic mark would violate local relevance before any word count.

### Reproducible check

The code compares direct boundary enumeration with the closed formula through length eight. It checks the small-rank numbers and the two congruences on primes. It does not assume that packet counting by itself computes restriction multiplicity.


~~~python
from math import comb
from collections import Counter

def C(n,k,r):
    return sum((-1)**i * comb(a,i)*comb(n-a,j)*(n-2*i-2*j)**k
               for a in (r,n-r) for i in range(a+1)
               for j in range(n-a+1)) // 2**n

for n in range(4,15,2):
    m=n//4
    t=sum(1<<j for j in range(1,n,2))
    marks=([{a,(a+1)%4} for a in range(4)] if n%4==0
           else [{1 if m%2==0 else 3}])
    targets=[t^sum(1<<j for j in range(n) if j%4 in b) for b in marks]
    edges=[(1<<j)^(1<<((j+1)%n)) for j in range(n)]
    f=Counter({0:1})
    counts=[]
    for k in range(9):
        total=sum(f[x] for x in targets)
        counts.append(total)
        assert total==len(marks)*C(n,k,m if n%4==0 else 2*m)
        if n==4:
            assert total==(4**k if k%2 else 0)
            if k>0 and k%2==0:
                assert f[t]==4**(k-1)
        g=Counter()
        for x,y in f.items():
            for v in edges:
                g[x^v]+=y
        f=g
    if n==6:
        assert counts[2:5]==[2,0,80]
    print(n, counts)
for n,S in [(4,[31,127,191]),(6,[47,191])]:
    assert all((p+1)%(8*n)==0 and
               all(p%d for d in range(2,int(p**0.5)+1)) for p in S)
~~~
