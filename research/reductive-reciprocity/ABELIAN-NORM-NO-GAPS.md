# No gaps between the powers of two

**Draft for independent review.** This is a sharp range statement for the [single abelian norm family](ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md), not for all reductive groups. The upper bound uses the companion spectral arguments. The lower construction uses only classical arithmetic and automorphic inputs, not a general arithmetic Langlands conjecture. No priority or Lean claim.

Fix $n\ge2$ and a divisor $k\mid n$. The representations in question are discrete terms of Speh length $h=n/k$ (so $k=n$ means cuspidal). Vary the number field $F$ and the finite abelian extension $K/F$ subject to
$$
 A=\mathrm{Gal}(K/F),\qquad m=\exp A,\qquad |A|=mn,\qquad
 H=(\mathrm{SL}_n\times R^1_{K/F}\mathbf G_m)/\{(zI,z):z^n=1\}.
$$
Multiplicity means the number of closed discrete copies of a right representation in the spectrum with its fixed unitary central character. In particular we are not counting points of a continuous spectral family or globally different Galois lifts.

## 1. Proposed theorem

Write
$$
 d=1+v_2(n),\qquad s=v_2(k),\qquad
 M(d,s)=\binom d2-\binom{\max(d-2s,0)}2 .
$$
The exact range of multiplicities, as the data vary, is
$$
                       \{2^j:0\le j\le M(d,s)\}. \tag{1}
$$
All values already occur over $\mathbf Q$ **with trivial central character**.

A stronger simultaneous assertion holds. For every $0\le j\le\binom d2$ there is a single totally real abelian $K/\mathbf Q$ as above with rational adjoint index $2^j$, such that **for each divisor $k$ of $n$** the maximum at that length on this group is
$$
                          2^{\min(j,M(d,s))}. \tag{2}
$$
Each maximum is attained in the trivial-central-character space. The field is fixed in (2), but the representation can and generally must vary with $k$. We do not claim that the intermediate values of (1) all occur on each fixed group.

For example take $n=24$. Here $d=4$, even though the derived group is $\mathrm{SL}_{24}$. At ranks $1,3$ only multiplicity one is possible. Ranks $2,6$ allow powers of two through 32, and ranks $4,8,12,24$ allow them through 64. A single example of index 16 realizes multiplicity 16 at **all six even ranks**, including the cuspidal one.

## 2. Upper bound

In the [fixed-field formula, §§1–2](ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md#1-the-spectrum-in-terms-of-an-alternating-map), $V=A/2A$ and $U$ is the image of the alternating map
$$
 \bigwedge\nolimits^2 V\longrightarrow
 \bigwedge\nolimits^2_{\mathbf Z} A\big/\sum_v\mathrm{im}(\bigwedge\nolimits^2_{\mathbf Z}D_v),
 \qquad \bar x\wedge\bar y\longmapsto\binom m2 (x\wedge y),
$$
where $D_v$ runs over decomposition groups. The rational adjoint index is $|U|$. For a rank-$k$ seed let $X\subset V^*$ be its quadratic determinant self-twists through $V$, $R=X^\perp$, and $W_R$ the image of $\bigwedge^2 R$. The discrete multiplicity is $|U/W_R|$ and $\dim X\le2s$.

If the 2-part of $A$ has $e>0$ cyclic factors of orders $2^{a_1}\ge\cdots\ge2^{a_e}>1$, then $v_2(n)=\sum_{i>1}a_i$. Thus $e=\dim V\le d$, also true if $e=0$. There is a surjection
$$
               (\bigwedge^2 V)/(\bigwedge^2 R)\twoheadrightarrow U/W_R .
$$
Its source has dimension $\binom e2-\binom{e-\dim X}2\le M(d,s)$. This proves the upper bounds in (1) and (2). In particular odd seed rank always gives multiplicity one, even on a group of large rational index.

## 3. Prescribing which wedges survive

Write $n=2^{d-1}b$ with $b$ odd. We will take $A=C_2^d\times C_b^2$. The exponent is $2b$, so $|A|/\exp A=n$. The odd part can be supplied by two independent cyclic fields of degree $b$ of distinct prime conductors congruent to one modulo $2b$ (omit both if $b=1$). They are totally real since their degrees are odd, and independent by total ramification at their respective conductors. Use conductors distinct from the primes in the construction below.

The multiplier $\binom{2b}2=b(2b-1)$ kills the odd part and acts identically on the elementary 2-part of the wedge. Mixed wedges of the coprime factors vanish. Each decomposition group is the product of its primary parts, and its projection onto the elementary factor is the decomposition group for the multiquadratic subfield. It therefore suffices to prescribe local wedge relations in that subfield.

**Graph construction.** Let $G$ be any simple graph on $\{1,\ldots,d\}$; its edges will be the surviving wedges. Introduce one prime labelled $i$ for each vertex. For each **nonedge** $\{i,l\}$ introduce two more fresh primes, one labelled $i$ and one labelled $l$. Call these two partners. Choose all primes distinct and $1\bmod 8$, with mutual Legendre symbol $-1$ for partners and $+1$ for every other pair. This is possible successively by the Chinese remainder theorem and Dirichlet: prescribe the residue or nonresidue class modulo each earlier prime and use quadratic reciprocity for the reverse direction.

Let $a_i$ be the product of the primes labelled $i$. The disjoint nonempty supports ensure independence of their square classes. Adjoin all $\sqrt{a_i}$. At a prime labelled $i$ inertia is the coordinate $e_i$. Every other radicand is a square locally except that, if the prime has a partner labelled $l$, exactly $a_l$ is a nonsquare unit. The decomposition group is then exactly $\langle e_i,e_l\rangle$ and otherwise $\langle e_i\rangle$. Indeed a ramified quadratic field and the unramified quadratic field are distinct and the other coordinates split. At 2 and infinity everything splits, and all other decomposition groups of this subextension are cyclic. Consequently
$$
              U=\bigoplus_{\{i,l\}\in E(G)}\mathbf F_2(e_i\wedge e_l). \tag{3}
$$
In this display we use the indicated quotient basis. The *same* partner prescription also controls the arithmetic cost of obtaining determinant-one seeds.

**Pivot bound.** On this graph the logarithm to base two of any multiplicity at seed rank $k$ is at most the number of edges covered by a best choice of at most $2s$ vertices. Indeed take a reduced row-echelon basis of $R$. For every edge between two pivot vertices the wedge of the corresponding rows has a unique unit entry on that pivot pair and zero on the other pivot pairs. These vectors stay independent in (3). Hence all edges internal to the pivots cost dimension in $W_R$. Conversely for the coordinate subspace on the complement of a covering set the bound is attained at the linear-algebra level. By the fixed-field theorem this gives the exact maximum if the central character may vary. Requiring trivial central character needs a separate construction.

## 4. Simultaneous attainment with determinant one

Take the first $j$ pairs in lexicographic order
$$
              12,13,\ldots,1d,\quad 23,\ldots,2d,\quad\ldots
$$
as the edges of $G$. For $j>0$ let $r$ be the smaller endpoint of the last selected edge; put $r=0$ for $j=0$. The first $r$ vertices meet every edge and form a clique: every row of pairs before row $r$ is complete. For the chosen divisor $k$ put $t=\min(r,2s)$. The first $t$ vertices cover exactly $\min(j,M(d,s))$ edges. If $t<r$ they cover precisely the first $t$ complete rows; otherwise they cover all edges. Importantly, **every pair among those $t$ vertices survives**.

We need a rank-$k$ cusp with determinant one whose quadratic self-twists through $V$ are exactly the first $t$ coordinate characters. Complete these to $2s$ independent quadratic characters using $2s-t$ fresh prime radicands, chosen $1\bmod8$ and split against every previous prime and each other. These are independent modulo $V^*$ by valuations. Pair the resulting $2s$ characters arbitrarily. For each pair of radicands $a,a'$ the three quaternion classes
$$
                   (a,-1),\qquad (a',-1),\qquad(a,a')
$$
vanish over $\mathbf Q$. For the first two, all prime factors are $1\bmod4$. For the third, the supports are disjoint and there are no partner primes across them by the clique condition. Thus every cross-prime pair has mutual symbol $+1$, and 2 and infinity contribute nothing. This explains why arbitrary deletion of wedges followed by arbitrary quaternion pairings would not be justified.

By the [quaternion lifting argument](ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md#5-a-simultaneous-sharp-family-with-trivial-central-character), these pairs give a joint $Q_8^s$ quotient. Tensor its faithful two-dimensional factors. The resulting irreducible finite representation $\rho_0$ has degree $2^s$, determinant one, and all $2s$ independent self-twists. For $s=0$ take the trivial one-dimensional representation.

**Preserving determinant through the odd factor.** Write $k=2^s q$, $q$ odd. For $q=1$ use $\rho_0$. Otherwise take a cyclic degree-$q$ field $L/\mathbf Q$, with generator $\tau$. Choose a fresh odd prime split completely in $L$ and unramified for $\rho_0$. By weak approximation take a quadratic character $\nu$ of $L$ ramified at just one prime of that orbit and unramified at the others. Use
$$
              \chi=\nu/\nu^\tau,\qquad
              \rho=\rho_0\otimes\mathrm{Ind}_{G_L}^{G_{\mathbf Q}}\chi .
$$
The ramification pattern of $\chi$ in that orbit consists of two adjacent primes. Its translates are distinct because $q$ is odd and greater than one. The restriction of $\rho_0$ remains irreducible over $L$ by coprimality. By the projection formula and the distinct ramification patterns, $\rho$ is induced from an irreducible representation with pairwise inequivalent conjugates, hence irreducible.

The induced character representation has determinant one. Indeed the permutation on the $q$ cosets has positive sign because the quotient has odd order. For the scalar contribution, the determinant of induction of a character is the permutation sign times the character evaluated on transfer, by multiplying the entries of the monomial matrices. Transfer has conjugation-invariant image in $G_L^{\rm ab}$: conjugating the source gives the same transfer, by the coset formula. Thus $\nu/\nu^\tau$ is one on that image. Equivalently take a finite quotient containing all the conjugate characters to do this computation. The tensor determinant formula now gives $\det\rho=1$. Using $\nu$ alone would give no such guarantee.

As in [the fixed-field proof, §3](ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md#3-any-prescribed-intersection-of-self-twists-can-be-realized), this representation is induced from a character of an abelian extension: use the cyclic field and the compositum of the quadratic inducing fields of the $Q_8$ factors. Apply [Arthur–Clozel III, Proposition 7.2](https://www.claymath.org/library/cw/arthur/pdf/30.pdf), with the finite solvable quotient obtained by taking the core of the inducing kernel. This gives a cuspidal GL seed $\sigma$ with trivial central character by determinant comparison. The $2s$ self-twists persist by strong multiplicity one, and the [quadratic base-change bound](ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md#2-upper-bound-two-dimensions-per-factor-of-two) excludes any more. Therefore its intersection with $V^*$ is exactly the prescribed coordinate span.

The rank-$n$ term $\mathrm{Speh}(\sigma,n/k)$ has trivial central character. Descend to $\mathrm{PGL}_n$ and pull back to $H$. Its multiplicity exponent by (3) is the number of edges covered by the first $t$ vertices, as required. The group depended only on $n,j$, proving (2) simultaneously. Taking $j$ in the range of (1) proves that assertion too. At the upper endpoint one may take all pairs, so one group achieves the untruncated upper bound for every divisor $k$.

## 5. A numerical example and replication checks

For $n=8$ take $d=4$, $j=4$ and retain $12,13,14,23$. The following lists give an explicit multiquadratic $K$ (no odd factor needed):

| Label | Prime factors of $a_i$ |
|---|---|
| 1 | 17 |
| 2 | 89, 1481 |
| 3 | 257, 1801 |
| 4 | 769, 1913, 8297 |

The only nonresidue pairs are $(1481,1913)$ and $(1801,8297)$. Thus $24,34$ are killed. For $k=2$ the two characters of $\sqrt{a_1},\sqrt{a_2}$ lift to a quaternion seed and cover all four surviving edges. Its length-four residual representation has 16 copies; the maximum for the same seed rank **over all fields in the family** is 32.

Finite checks, distinct from the number-theoretic proof:

* Test primality by trial division and the 28 pair signs by Euler's criterion. The prime lists above result from taking the least unused prime $1\bmod8$ consistent with the earlier signs, in label order $1,2,3,4,2,4,3,4$.
* For all 1,099 labelled simple graphs on one through five vertices and all reduced row-echelon subspaces $R$ in each ambient space, project wedges of basis rows onto the edge coordinates and compute binary rank. On 387,404 graph/subspace pairs, the minimum rank at each codimension agrees with the minimum using only coordinate subspaces.
* For $1\le d\le12$, $0\le j\le\binom d2$, $0\le s<d$, construct the prefix graph and the first $t$ vertices. In all 2,795 triples they form a clique and cover the predicted number of edges.

The range is specific to one norm-one centre with $|A|/\exp A=n$ and the indicated coupling. [Products of norm-one tori](RANK-ONE-CENTRAL-MULTIPLICITY.md) behave differently even at fixed derived rank. Neither statement justifies extrapolating an upper bound to all connected reductive groups.
