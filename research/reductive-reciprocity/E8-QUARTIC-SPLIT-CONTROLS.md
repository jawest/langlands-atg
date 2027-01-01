# Split the coefficient prime, keep the other local quartic tests

**Field construction, independent of the December manuscripts.** In the [tetrahedral experiment](E8-TETRAHEDRAL-THRESHOLD.md) the original quartic $K_0$ has degrees $1+3$ at 3. Can we make 3 split completely in the top field while keeping, for instance, the original local data at both 2 and 31?

**Yes.** Let $S,T$ be disjoint finite sets of rational primes. There are infinitely many mutually linearly disjoint $A_4$ splitting fields $L$ of primitive totally imaginary quartics $K$ such that:

* every prime of $S$ splits completely in $L$;
* at every prime in $T$ the four roots have the same local Galois action as the roots of $X^4+2X^2+4X+10$, under a local identification.

The cubic resolvent field is totally real. We can also require disjointness from any fixed finite extension. The identifications are place by place. No matching of global automorphic multiplicities is asserted. One can keep **any finite list**, not every other prime at once.

## A small certificate for the split-at-3 condition alone

Use
$$
            3x^3-x^2-10x-3=0.
$$
It has no root modulo 2, and discriminant $91^2$. Its cyclic cubic field $R$ is totally real. At 3 the coefficient valuations in ascending order are $1,0,0,1$. Each of the three Newton segments has length one, so each root is uniquely distinguished by its valuation and belongs to $\mathbf Q_3$.

For the three roots put $\beta_i=1+9x_i$. Their polynomial is $Y^3-6Y^2-261Y-463$. Two are negative and one positive, as follows by bracketing the $x_i$ in $(-2,-1),(-1,-1/9),(0,3)$. Set $a_i=463\beta_i$. These are all $1$ modulo 3 under every embedding at 3, hence local squares. The sum of their square roots with product $463^2$ has polynomial
$$
        X^4-5556X^2-1714952X+231518520 .
$$
The explanation below proves that its splitting field is tetrahedral. The displayed quartic reduces to $X^4+X$ at 3, **with repetition**. Four different residues in $\mathbf F_3$ are impossible. The cubic and the square classes, not the quartic power basis, certify complete splitting.

## The flexible construction

Use the [Shanks polynomial shape](https://www.jstage.jst.go.jp/article/kodaimath/44/2/44_290/_article/-char/en), allowing a rational rather than integral parameter:
$$
 f_t(X)=X^3-tX^2-(t+3)X-1,\qquad
 \mathrm{disc}(f_t)=(t^2+3t+9)^2 .
$$
Write $x_i$ for its roots. Choose a polynomial $P$ of degree at most two and put
$$
 \beta_i=P(x_i),\quad b=\prod_i\beta_i,\quad a_i=b\beta_i,\quad
 A=\sum_i a_i,\quad D=\sum_{i<j}a_i a_j .
$$
All four coefficients (one for $t$, three for $P$) can be approximated independently. The output polynomial is
$$
 Q(X)=X^4-2AX^2-8b^2X+A^2-4D.
$$
Its coefficients are rational polynomial functions of the four inputs by symmetry. Indeed $\prod a_i=b^4$; take the signed sums of three square roots with product $b^2$. Expanding gives $Q$. The four sums are distinct for distinct nonzero $a_i$, and pairwise sums recover the square roots up to sign.

At infinity keep the parameters close to the example $t=1/3,\ P=1+9X$. Thus the signs of the $a_i$ are two negative and one positive. Once the cubic is irreducible, it is cyclic and the three nontrivial square classes are distinct by their three conjugate sign patterns. Their product is square. Adjoining the square roots gives exactly a Klein four extension of $R$, with the cubic action cycling the three nontrivial characters. The full group is $A_4$ (an element of order three splits the quotient). The Klein four acts transitively on the sums, and complex conjugation changes two signs, fixing no sum. The quartic is therefore totally imaginary and primitive, since an order-three subgroup is maximal in $A_4$.

**At a prime of $S$**, take $v_p(t)=-1$. The cubic valuations $0,-1,-1,0$ give three length-one segments, hence three roots in $\mathbf Q_p$. Choose $P$ close enough to the constant 1 that all $\beta_i$ are squares: use $1+8\mathbf Z_2$ at 2 and $1+p\mathbf Z_p$ otherwise. This works uniformly because the worst root valuation is $-1$. Then every $a_i$ is square locally.

**At a prime of $T$**, approximate the particularly simple input
$$
                     t=-1/2,\qquad P(X)=-1/2-X .
$$
Indeed $-f_{-1/2}(-1/2-Y)=Y^3+Y^2-(9/4)Y-1/4$, so $b=1/4$, $A=-1/4$, $D=-9/64$. Directly,
$$
                 16Q(-X/2)=X^4+2X^2+4X+10.
$$
In the original local splitting field each new root is uniquely close to its corresponding old scaled root by Hensel's lemma, in disjoint balls of a common radius. Uniqueness gives an equivariant bijection, even at ramified primes. Only the input parameters must be approximated, not the roots themselves.

**Irreducibility and disjointness.** Choose a fresh prime $\ell>3$ outside both sets and unramified in the Galois closure of any fields to avoid, with a nontrivial cube root of unity $a$ modulo $\ell$. To obtain one, take a prime divisor of $m^2+m+1$ with $m$ divisible by 6 and all excluded primes. Take an integer lift of $a$. At $t=3a$ modulo $\ell$, the cubic is $(X-a)^3$. Choose the lift of $t$ modulo $\ell^2$ so that $v_\ell(f_t(a))=1$, possible since $-a^2-a=1$ modulo $\ell$. Then $f_t(X+a)$ is Eisenstein. The cubic is irreducible and ramifies at this fresh prime.

Weak approximation meets all the conditions simultaneously. The only nontrivial proper normal subgroup of $A_4$ is its Klein four group, so every nontrivial Galois subextension contains the ramified cubic. The intersection with the Galois closure to avoid is trivial. Iterating with the previous compositum included proves the asserted disjointness.

## Why this is a control rather than a transfer theorem

Take $S=\{3\}$ and include the finite places of interest away from 3 in $T$. At 3 the deck action permutes split places. That eliminates nonsplit local transport, **not** modular deck torsion. Neither the size and family conditions of the [ordinary argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L40894-L40917) nor the [selected cohomological rank bound](E8-QUARTIC-INTEGRAL-DESCENT.md) follow. New ramified primes elsewhere are allowed. At each new field the arithmetic position must be restricted and its counts determined anew.

There is a useful simplification independent of splitting. Let $B=V_4$ and let $C$ be an order-three subgroup. On any bounded complex $D$ of $\mathbf Z_3[A_4]$- or $\mathbf F_3[A_4]$-modules, the four sign idempotents for $B$ exist since 4 is a unit. The three nontrivial idempotents are cycled freely by $C$. For one such character $\chi$, summing the three translates identifies
$$
             (1-e_B)D\big|_C \simeq
             \mathrm{Ind}_{1}^{C}(e_\chi D)
$$
as complexes. The complement is consequently Tate-acyclic: the cyclic norm and difference complex is exact on each induced term, and the original complex is bounded. This also applies directly on each cohomology group. For a finite-dimensional mod-3 module $D$ and $k$ counting blocks of size at least two,
$$
             k(D^B)=k(D)-(\dim D-\dim D^B)/3,
$$
since each discarded triple is a regular block. Use a deck-stable complex if localizing. The observation does not require $B$ to act on the geometric $C$-fixed locus. It does not convert total Tate information into a bound in degree 720. For the broader Smith-theoretic framework see [Treumann and Venkatesh](https://annals.math.princeton.edu/2016/183-1/p04).
