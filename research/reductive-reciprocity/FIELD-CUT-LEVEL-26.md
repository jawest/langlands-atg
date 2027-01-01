# A single principal level for every matching in every rank

**Proposed theorem (generic packet inputs).** Let $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $G=U_{E/F}(I_n)$ with $n=2m+1\ge3$. Take the prime $v$ above 2 and fix **one** prime $w$ of $F$ above 13. Use the standard integral model. Write $K(vw)$ for the full hyperspecial level away from these primes and the kernel of reduction at each of them. The ideal $vw$ has norm **26**, not the subgroup index.

For every pair of dominant integral compact highest weights and **every matching** between their shifted entries there is an actual cuspidal tensor with these weights and this matching in the three-line or, generally, $n$-line family, **with nonzero $K(vw)$-fixed vectors**. The same level works for every weight and every odd rank. **Section 5 extends this to even ranks with a different coloring condition.** No GL reciprocity hypothesis is needed. The construction avoids regular supercuspidal packets and admits a uniform count.

In rank three the subfamily defined below contributes **66 distinct automorphic tensors and 876,204 dimensions** at this level for every pair of weights. The dimension is in the multiplicity space of the fixed compact representation, not multiplied by its dimension. These are exact contributions, not an exhaustion of the space of forms.

The [single inert prime over 23](FIELD-CUT-ONE-PRIME-23.md) instead optimizes a bound on the inducing characters. It can force many distinct local characters. Here the point is to **force principal series** without restricting the weights.

## 1. Separate the two jobs

Use the packet formula and normalization of [the one-prime construction, §§1–2](FIELD-CUT-ONE-PRIME-23.md), in particular [Chen–Zou, Theorem 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=12), [Mok, Theorem 2.5.1 and §3.4](https://arxiv.org/pdf/1206.0882#page=32) and [Atobe, Theorem A.4](https://arxiv.org/pdf/1610.07794#page=45). This is a deduction on those results with their classification inputs.

Add $\rho=(m,\ldots,-m)$ to the two highest weights to obtain strictly decreasing lists $A,B$. Orient the embeddings by powers 1 and 5 of $\zeta_{12}$. For a permutation $p$ write
$$
 r_j=-A_j-5B_{p(j)}\pmod{12},\qquad d_j=j+p(j)\pmod2 .
$$
The first number is the required restriction of the finite compact characters of the norm-one torus $D$ to $\mu_{12}$. The second is the product of the two compact packet signs in bit notation. Its sum is even.

* At $v$, the extension is unramified inert, and the residue norm-one group has order 3. Assign to line $j$ one of its three characters (a color). Use **at most two colors**, constant on each of the two bit classes and different between them if both occur, for an initial construction.
* At $w$, the extension splits since 13 is 1 modulo 12. The residue torus is $\mathbf F_{13}^\times$. Reduction identifies $\mu_{12}$ with this group. Hence whatever the choice at $v$, there is exactly one residual character at $w$ making the sum of the two exponents on $\mu_{12}$ equal to $r_j$. This split place has no packet sign constraint.
* Take trivial characters on all other finite maximal compacts. The prescriptions extend uniquely to automorphic characters of $D$: the only unit constraint is $\mu_{12}$ and the torus class number is one, by the ideal and Minkowski argument in the cited note. Pull back along $x\mapsto x/x^c$. Distinct first weights make the global lines distinct.

More generally allow **any** coloring using at most two colors at $v$. At every other inert place all lines are trivial locally and give a single spherical member in odd rank. At $v$ equal colors are exactly equal local lines. A local enhancement pulls back to an even-sum bit vector constant on each color; each such vector is available exactly once. Thus precisely the colorings satisfying
$$
       \text{equal colors imply equal bits}
$$
give an automorphic tensor, each with multiplicity one. Definiteness implies cuspidality. The initial construction always works. For nonzero $d$ there are exactly six colorings (two nonempty classes, an ordered pair of different colors). For zero $d$ there are three scalar colorings and $3(2^n-2)$ using exactly two colors. Each represents a different global parameter since $A$ distinguishes the lines, and different matchings cannot duplicate these parameters. Strong multiplicity one for the GL support separates them at almost all places in the sense of near-equivalence classes.

## 2. Why this gives vectors

At $w$ use normalized induction on the split $GL_n$. At $v$ an odd number of lines in at most two colors means exactly one color has odd size. Leave one line of this color in $U(1)$ and pair all remaining lines within colors. Each pair is $(\alpha,\alpha^{-c})$ with $\alpha^{-c}=\alpha$. The tempered induction description in Mok gives **all** members as constituents of a normalized minimal principal series with these $m$ outer characters and this $U(1)$ character. Every inducing character kills the corresponding principal units. This argument is why three or more odd-size blocks are deliberately excluded.

Here is the fixed-vector detail. For either group write $K$ for the hyperspecial and $K_1$ for its reduction kernel. Use a Borel $B_0$ and opposite radical $\bar N$ in the unramified integral model. Such a Witt basis at 2 follows by splitting off hyperbolic planes: the unit norm is onto, integral trace is onto, and one can make an integral partner isotropic by a trace adjustment. Equivalently use paired diagonal unit lines of $I_n$ and the remaining unit line. The flag reduction has an opposite open cell. In the induced line bundle on $B_0\backslash G$, the indicator section of $\bar N(\mathcal O)$, with value one in the opposite chart, is $K_1$-invariant. Indeed its support is the inverse image of the residue open cell, and on it the Borel change of trivialization under $K_1$ reduces to the identity.

This section generates the entire induced module. A strictly contracting split cocharacter on $\bar N$ gives nonzero constants times indicators of successively contracted compact open subgroups, cofinal at the identity. Translation gives all their cosets. Hence all locally constant compactly supported sections of the chart lie in the span. Translate the chart and subdivide a finite open cover of the compact flag space into compact open pieces to obtain the assertion. Normalized unitary tempered induction is semisimple here (alternatively use invariant orthogonal complements and admissibility). Thus each irreducible constituent is a quotient, and the generating section has nonzero image in it. This proves the claimed level for the globally selected member, not merely for some local member.

## 3. A rank-three count

At the split place the unitary GL principal series is irreducible and reduction gives the finite principal series of dimension
$$
                (13+1)(13^2+13+1)=2562.
$$
At $v$ the scalar member has dimension 9 at first principal level. For the pair and singleton the dimensions are 6 and 3 for zero and nonzero label respectively, by [the finite Hermitian curve and Whittaker calculation, §§2–3](FIELD-CUT-U3-LEVEL-AUDIT.md). Other finite places each contribute one.

| Matching | Number of matchings | Tensors per matching | Sum of dyadic dimensions per matching |
|---|---:|---:|---:|
| Middle stays in the middle | 2 | $3+18=21$ | $3\cdot9+18\cdot6=135$ |
| Middle changes | 4 | $6$ | $6\cdot3=18$ |

Consequently $2\cdot21+4\cdot6=66$ and $(2\cdot135+4\cdot18)2562=876204$. These are not 66 copies of a single representation.

## 4. What is optimal here

For a **squarefree level**, require spherical away from it, characters of at most tame conductor on it, and at most two distinct line characters at each inert place. In this class norm 26 is minimal for a construction uniform in weights and matchings already at rank three.

The prime norms below 26 in $F$ are $2,3,11,13,23,25$, by quadratic splitting. Of these 13 and 25 are split in $E/F$ and cannot be combined with any other prime below the bound. A split-only level cannot correct nonzero $d$. For the other cases prescribe three different required exponents $0,1,2$ and a matching with nonzero $d$; any residues can be realized by adding sufficiently separated multiples of 12 to the columns. A single inert place with at most two colors cannot realize all three. For $2\cdot3$, reduction at 3 contributes only multiples of 3 on $\mu_{12}$, so the dyadic place would require three colors modulo 3. For $2\cdot11$ the dyadic contribution is a multiple of 4 and the place over 11 would need three colors modulo 4. These exhaust the possibilities, including levels dividing them.

There is no assertion of minimality here for arbitrary depth-zero packets, other global parameter types or nonsquarefree ideals.

~~~python
from itertools import product
for n in (3,5,7,9):
    colors = [a for a in product(range(3), repeat=n) if len(set(a))<=2]
    assert len(colors)==3*(2**n-1)
    assert sum(all((a[j]==a[0])==(j<2) for j in range(n)) for a in colors)==6
assert 2*21+4*6==66
assert (2*135+4*18)*14*183==876204
~~~

## 5. Even ranks: insist on pairs all the way down

Now let $n=2m\ge2$. Use the fixed self-dual hyperspecial class outside $vw$. Use [the all-ranks normalization, §§2–3](FIELD-CUT-23-REFEREE.md): first subtract $23/2$ from list $A$ and $5/2$ from $B$, then restore the common everywhere finite-unramified character $\mu$ of angular exponents $(23,5)$ after pulling the norm-one characters back to $E$. The residual constraint $r_j$ is unchanged because the correction is 24. Now the local lines at every inert place take a common value $-1$ on a base uniformizer. Each has the required conjugate-symplectic sign.

The even-rank Whittaker convention in the cited calculation makes the required finite bit vector $t=d+\mathbf1$. The key point for **existence** is independent of that constant: both $d$ and its complement have even weight and partition the indices in the same way. If $d$ is constant, choose a scalar color. Otherwise give the two bit classes two distinct colors. In either case each color occurs an **even** number of times. Thus every line can be paired within its color. There is no residual $U(1)$ and §2 applies to the minimal principal series of $U(2m)$ induced from $m$ characters of $E_v^\times$. It sees the required enhancement, not just the generic one. The split prime still absorbs the entire unit constraint. This proves uniform visibility for all even ranks. At rank one the scalar construction works directly by the torus calculation.

For an exact count restrict to the two-color-or-scalar subfamily with **each color size even**. For nonconstant $d$ there are six choices as before. For constant $d$ there are three scalar choices and $3(2^{n-1}-2)$ two-color choices: for each unordered pair of colors choose a nonempty proper even subset for the first color. The total over all matchings at these weights is therefore
$$
 3(2^{n-1}-1)C+6(n!-C),\qquad C=2(m!)^2,
$$
since constant bits mean preserving or interchanging the two position parities throughout. For example rank four gives 264 tensors. Fixed hyperspecial level off $vw$ is part of this count; permitting additional inert label changes alters the answer. No dimension formula for the even constituents is needed here.

The norm-26 minimality in §4 already applies to a level intended to serve **all ranks** within its restricted two-color class, by the rank-three obstruction. The assertion does not require a separate optimality claim for each even rank.
