# A cycle formula for tempered multiplicities on definite SU(n), n odd

**Research draft.** This combines the [determinant Fourier argument](FIELD-CUT-SU3-LOWER-REFEREE.md) and [trivial-infinity construction and twisted pole test](FIELD-CUT-SU3-PRIOR.md) in every odd dimension. The lower bound needs fewer inputs than the exact formula. The [all-ranks review and periodic-label extension](FIELD-CUT-SU-ODD-REFEREE.md) gives a one-pole exhaustion argument, incorporated in §4 here.

## 1. Statement

Fix $n=2m+1\ge3$, not necessarily prime, $E=\mathbf Q(i)$ and $H=SU(I_n)$ over $\mathbf Q$. Choose any set $S$ of $k\ge m$ primes $p\equiv-1\bmod 4n$. On the unitary packet inputs specified below, there exists an irreducible everywhere tempered $\sigma_S$ of $H(\mathbf A)$, trivial at infinity and on the center, spherical away from $S\cup\{2\}$, with the component at 2 fixed independently of $S$, such that
$$
 \boxed{\displaystyle
 m_{\rm cusp}(\sigma_S)= k!\,[z^k]\ e^z\big(\tfrac12\sinh(2z)\big)^m.}       \tag{1}
$$

Here multiplicity counts orthogonal copies in the automorphic space, not the dimension at any level. For fixed $n$ it grows as $n^k/2^{n-1}$, with error $O_n((n-2)^k)$. At $k=m$ the answer is already $m!$. Dirichlet gives arbitrarily many choices of the primes. The group and real type are fixed; the finite representation varies.

| $n$ | $k=5$ | $k=8$ | $k=12$ |
|---:|---:|---:|---:|
| 3 | 61 | 1,640 | 132,860 |
| 5 | 180 | 24,824 | 15,292,004 |
| 7 | 300 | 83,664 | 212,430,504 |
| 9 | 120 | 184,464 | 1,153,484,904 |
| 11 | 120 | 141,120 | 2,722,674,240 |

**Inputs.** For the lower bound use [Chen–Zou, JEMS 27, Case U1, §§2.1–2.3 and Theorem 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=12) on generic elliptic parameters, with the stated quasi-split dependencies, [their local Theorem 2.5.1, especially (9), and Theorem 2.5.5](https://arxiv.org/pdf/2008.01771#page=6) on determinant twists and packet labels, the compact real convention of [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13), and ordinary split GL correspondence. For equality also use Chen–Zou Theorem 2.1 on weak supports, the [Rankin–Selberg pole theorem, Cogdell, Lecture 4, Theorem 4.2](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48) and nonvanishing at one for nontrivial unitary Hecke characters. These are applications at the level of the cited results, not an independent proof of their trace formula foundations. No arithmetic GL reciprocity or multiplicity conjecture for $H$ is assumed.

## 2. The upstairs packet

Use $G=U((-1)^m I_n)$, literally the same matrix group as for $I_n$, with the indicated pure space. Its signed determinant is one at all finite places. Let $T=U(1)$ and $Q(a)=a/\bar a$. In particular $T$ is the determinant quotient of $G$ and also its scalar center, with composite map the $n$th power.

Take the infinity character $\lambda_\infty(z)=(z/|z|)^2$. At each selected prime choose a character of exact order $n$ of $\mathbf F_{p^2}^\times/\mathbf F_p^\times$, inflated to units. It kills $i$ and $1+i$, whose classes have order dividing four. At 2 on units use $u\mapsto u/\bar u\bmod4$, read in $\mu_4$. This is well defined since $x^2+y^2=1$ in $\mathbf Z_2$ forces the even coordinate divisible by four, and the reductions of $\mu_4$ are distinct. Its value on $i$ is $-1$. Multiply these finite unit characters to get $\theta$. On finite idèles put
$$
 \lambda_f(a)=\lambda_\infty(t)^{-1}\theta(a/t),
 \qquad (t)=\text{fractional ideal of }a.
$$
This works because $\mathbf Z[i]$ is principal and $\lambda_\infty\theta$ kills its units. Taking rational generators on base idèles shows $\lambda|_{\mathbf A_\mathbf Q^\times}=1$. At 2 the character is independent of the primes and has order dividing four since $\lambda_2(1+i)=-i$. At unselected odd inert primes it is trivial. At a split prime its projection has infinite order: the uniformizer value is $\bar\pi/\pi$ up to a root of unity for a Gaussian prime generator $\pi$, and has nonzero valuation at $(\pi)$.

Use the generic elliptic lines
$$
                    \lambda^m,\lambda^{m-1},\ldots,\lambda^{-m}.
$$
They are conjugate orthogonal, globally distinct, and have trivial product. Their compact shifted list is $\rho_n$ itself, yielding trivial infinity type. The central character is trivial by the central-character rule for the unitary LLC (at field places a torus character is determined by its pullback along $Q$). Thus the restrictions have trivial center. Number the lines $0,\ldots,n-1$. The compact signs have negative bits
$$
                     t_j=j+m\pmod 2 .
$$
Indeed at positive signature they alternate beginning with plus, and negative signature interchanges the two signs. Our pure choice makes their sum even. At finite nonsplit places outside $S$ take label zero, spherical where unramified. At each $p\in S$ the restrictions are the $n$ different powers of a character of order $n$. Each line contributes a reflection bit and the only constraint is even sum. Restrict the choice to
$$
                     v_j=e_j+e_{j+1},\qquad j\in\mathbf Z/n .
$$
The global product rule gives one occurrence for each word of length $k$, in a fixed ordering of $S$, whose letters sum to $t$. The parameters are bounded at each place and hence give tempered representations. Both groups are anisotropic by definiteness.

## 3. Why these are copies of a single representation

At a selected place $\lambda_p$ is the pullback of a character of $T_p$ via $Q$. Twisting by this character composed with determinant rotates the line labels. All stabilizers of the local parameter are powers of this twist, by following the trivial line. The indicated edge has trivial stabilizer under rotation for $n\ge3$. Thus the selected *members* are inequivalent on $G_p$, equivalent on $H_p$, and have no determinant self-twist. At other inert places the parameter is scalar. At 2 a preserving character must both have order dividing $n$ (by the scalar center) and pull back to a ratio of powers of a character of order dividing four. At split places a nontrivial translation cannot preserve a finite interval in an infinite cyclic group. At infinity cubing in the three-dimensional argument is replaced by the surjective $n$th power. This proves absence of self-twists everywhere for our chosen tensors.

Locally the commutant of the derived group on each selected representation has a conjugation action through the finite group $T_v/T_v^n$, since scalars act by scalars. This quotient is finite by the local unit filtration, including at divisors of $n$. Its character spaces are determinant intertwiners, hence only the scalar space survives. Thus each restriction is irreducible. Passing to the restricted tensor product preserves irreducibility: an operator commuting with every finite block commutes with its full bounded operator algebra and its compressions to the nested subspaces with reference tail are the same scalar. The union is dense. Equivalence for different words uses only finitely many local twists. Denote the common restriction by $\sigma_S$. Temperedness descends since the scalar times derived subgroup is open of finite index locally and the quotient by the center there is the derived group modulo its finite center.

Here is the key orthogonality step. Write $[J]=J(\mathbf Q)\backslash J(\mathbf A)$ with probability measures. On continuous finite-level, compact-type-finite vectors $f,g$ of the chosen copies, the function
$$
 P(a)=\int_{[H]} f(h\,s(a))\overline{g(h\,s(a))}\,dh,\qquad
 s(a)=\mathrm{diag}(a,1,\ldots,1)
$$
is continuous on $[T]$. Rational changes of lift act by measure-preserving conjugation. Integration on $[T]$ gives invariant probability on $[G]$, by right invariance under both $s(T(\mathbf A))$ and $H(\mathbf A)$. The coefficient at a character $\eta$ is $\langle f,(\eta\circ\det)g\rangle$. A nonzero coefficient forces local determinant equivalence, so $\eta_v=1$ off $S$. But $T(\mathbf Q)$ is dense in the product over $S$ by lifting through $Q$ and weak approximation. Hence $\eta=1$. Fourier uniqueness and evaluation at $1$ give isometry on each copy and orthogonality between different words, since those are inequivalent upstairs. Completion gives closed copies, without restricting arbitrary measurable functions to a null fibre. This proves the lower bound once the words are counted.

## 4. Why there are no further copies under the additional inputs

Restriction from continuous finite-level, real-type-finite functions is dense in $L^2([H])$: the fibre over one in $[G]$ is the embedded compact $[H]$ by the determinant section. Extend continuous functions from it and use finite-level averaging and compact Peter–Weyl approximation. Each resulting fixed-level and fixed-type space is finite dimensional by compactness and the finite double coset description. Thus the algebraic spectral sum suffices.

On **each** irreducible upstairs copy restriction extends to a bounded map. The same Fourier formula with $f=g$ bounds its squared norm by the number of automorphic determinant self-twists. These are of exponent dividing $n$, unramified off a fixed finite set by unramified LLC, and finite in number: pull back by $Q$ and use finiteness of local bounded-exponent character groups and ray class groups. This bound need not be uniform across copies. A nonzero projection of a restriction to the $\sigma_S$-isotypic space therefore implies local overlap everywhere, by taking matrix coefficients on the complementary tensor factors. Local overlap implies determinant equivalence: take the nonzero space of bounded derived-group intertwiners. Scalar characters agree on the center of the derived group, so their ratio factors through $T_v^n$ under the power map and extends to $T_v$ by character extension. Twist to align them. The finite quotient argument of §3 now gives a nonzero determinant intertwiner.

Write $\Sigma$ for a competitor's weak GL support. Almost everywhere its Satake multiset over $E$ differs from ours by a scalar, since the local twist is unramified there. A string of length greater than one would supply two eigenvalues differing in absolute value at a good split place, impossible. Thus $\Sigma$ consists of distinct unitary cusps. Write $r$ for their number and $n_i$ for their degrees. Use a single twist. Outside a common finite bad set $D$,
$$
 \prod_{i,j} L^D(s,\Pi_i\times(\Pi_j^\vee\otimes\lambda^{-1}))
     = \prod_{a,b=-m}^m L^D(s,\lambda^{a-b-1}).
$$
The local scalars cancel in a right half-plane, giving equality by continuation. The right side has pole order $n-1$ at one: exactly that many pairs have $a=b+1$, and all other factors are nonzero and regular there.

A left factor can contribute at most a simple pole, and then only if $\Pi_i\simeq\Pi_j\otimes\lambda$. Draw an edge from $j$ to $i$ for each such pair. In- and out-degrees are at most one by distinctness. A cycle of length $l$ would force $\lambda^{l n_i}=1$ by comparing central characters, impossible at infinity. Thus
$$
             n-1\le \#\{\text{edges}\}\le r-1\le n-1.
$$
Every cusp has degree one. There is exactly one path, so the support is a common translate of our list. No nonvanishing hypothesis for the higher-rank factors is necessary.

The translating character is the middle line, trivial on base idèles by the generic parity condition. It descends via $Q$ to an automorphic character of $T$ by Hilbert 90. Untwisting globally does not change the restricted functions. In this aligned packet local equivalence allows only the selected edge orbit at each prime in $S$ and the same members elsewhere, by the stabilizer calculations. Each word occurs once upstairs, and automorphic twists have identical images. Density proves exhaustion of the multiplicity space.

## 5. Counting words

View $v_j$ as the boundary of the $j$th edge in an odd cycle. The parity vector of edge counts giving boundary $t$ has just two possibilities, complementary to one another: the kernel of the boundary map consists of the empty and full cycle. One has weight $m$, the other $m+1$. Indeed if $m$ is even pair off the marked vertices $1,3,\ldots,2m-1$ consecutively along paths of length two. If $m$ is odd pair $2m$ with 0 by the wrap edge and pair the remaining marked even vertices consecutively along paths of length two. In either case exactly $m$ edges are used.

For labelled positions the exponential generating function for a prescribed odd count is $\sinh z$ and for an even count $\cosh z$. Thus the word count has series
$$
 (\sinh z)^m(\cosh z)^{m+1}+(\sinh z)^{m+1}(\cosh z)^m
       = e^z(\sinh(2z)/2)^m .
$$
This gives (1), equivalently
$$
             4^{-m}\sum_{j=0}^m(-1)^j\binom mj(n-4j)^k.
$$
The first exponent gives the main term and every other absolute base is at most $n-2$. In rank three one recovers $(3^k-(-1)^k)/4$. The calculation concerns one orbit of markings, not the entire unitary packet.

~~~python
from math import comb
for n in (3,5,7,9,11):
    m=n//2
    mask=(1<<n)-1
    target=sum(1<<j for j in range(n) if (j+m)%2)
    f=[1]+[0]*mask
    for k in range(1,13):
        g=[0]*(mask+1)
        for j in range(n):
            edge=(1<<j)|(1<<((j+1)%n))
            for a,b in enumerate(f):
                g[a^edge]+=b
        f=g
        assert f[target]*4**m == sum((-1)**j*comb(m,j)*(n-4*j)**k for j in range(m+1))
~~~

**Limits.** This is a fixed-group, varying-ramification construction, not a uniform bound at fixed level. It does not assert an analogous formula in even dimension, for division forms or for arbitrary parameters. No priority claim is made.
