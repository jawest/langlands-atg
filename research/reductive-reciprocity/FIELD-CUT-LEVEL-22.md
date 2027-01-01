# Two small primes suffice: the sharp squarefree level for three-line U(3)

**Statement for review.** Use $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $G=U(I_3)$ and the standard integral hyperspecials as in [Level 26](FIELD-CUT-LEVEL-26.md). Write $K(\mathfrak m)$ for principal level at an ideal of $F$. Fix the dyadic prime $v$ and either one prime $w$ over 11. Both are inert in $E/F$.

The least norm of a **squarefree** common level supporting every matching of every pair of compact highest weights by sums of three line characters, with inducing conductors dividing the extended level ideal, is **22**. The level is $\mathfrak m=vw$. In the full family at this level, summing over the six matchings of any two weights, the sharp bounds are

| Object counted | Minimum | Maximum |
|---|---:|---:|
| Distinct automorphic tensors with nonzero fixed space | 78 | 162 |
| Dimension in the fixed compact type's multiplicity space | 419,580 | 503,496 |

The two maxima need not occur together. Counts exclude all other parameter shapes. A tensor with fixed vectors is counted once, not once per old vector. The level norm is neither the subgroup index nor the arithmetic conductor of the direct sum.

**Dependencies.** This deduction takes the packet rule of [Chen–Zou, Theorem 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=12) and its quasi-split inputs, and the local calculations in [the repeated-pair audit](FIELD-CUT-U3-LEVEL-AUDIT.md) and [the distinct-line draft](FIELD-CUT-U3-REGULAR-TAME.md). The latter's Hecke-to-parameter comparison is a separate review point. **Existence at norm 22 only uses the distinct-line result at 11, not at 2**, and there only the visibility of the generic member. The exact counts use it at both. No GL reciprocity conjecture is involved.

## 1. Character conductors versus actual vectors

Write $A,B$ for the decreasing triples obtained after adding $(1,0,-1)$ at the two real places. Orient the two embeddings by $\zeta_{12}\mapsto\zeta_{12},\zeta_{12}^5$. For a permutation $p$ of positions set
$$
 r_j=-A_j-5B_{p(j)}\pmod{12},\qquad
 d=e_2+e_{p^{-1}(2)}\in\mathbf F_2^3 .
$$
These are the global root-of-unity constraint and the two compact middle signs. See [the odd-rank calculation](FIELD-CUT-ONE-PRIME-23.md). All three line characters are trivial on base idèles and are distinct globally by their real weights. The finite compact characters live on the norm-one torus, with pullback by $x/x^c$ understood.

At $v$ the three available residue characters have exponents $0,4,8$ on $\zeta_{12}$. At $w$ reduction identifies the roots of unity with the residue norm-one group of order 12. So choose any vector $z\in\{0,4,8\}^3$ at $v$; then the exponents at $w$ are **forced** to be $r-z$. This gives exactly 27 global triples per matching: the remaining finite unit data are trivial, the only unit relation is the one just imposed, and the norm-one torus class number is one. Equalities among the local exponents are exactly equalities among the corresponding local characters. The global sign rule says the two finite label vectors must sum to $d$.

If $d=0$, choose $z$ scalar. Otherwise give the two entries in the support of $d$ the same color, and the other entry a different color. In both cases use label $d$ at $v$, zero at $w$. The repeated-pair or scalar member at $v$ has first principal invariants. At $w$ take the generic member: it always has first principal invariants, **even if the three remaining exponents are all different**. This is the extra case excluded in the two-color construction at norm 26.

For sharpness take $A=B=(24,12,0)$ and swap positions 1 and 2. Then $r=0$ and $d\ne0$. The only prime norms below 22 in $F$ are 2, 3, 11, 13, the first two ramified over $\mathbf Q$ and the latter two split over $\mathbf Q$. The place over 13 is split in $E/F$ and alone supplies no correction. At 11 alone the zero residue forces a trivial local character. At 2 and 3 the images on the roots have coprime orders 3 and 4, each equal to the local tame capacity, so even together both must be trivial. These exhaust the smaller squarefree levels, including the unit ideal. There is then no nonscalar inert block on which to correct $d$.

This explains why the [character bound of norm 12](FIELD-CUT-INERT-BUDGET.md) is not contradicted: that bound uses a square at 2 and concerns conductors. No optimality for nonsquarefree principal levels is asserted here.

## 2. Count by the common label

For a residue triple $a$ let $L_q(a)$ be a list of pairs (label, dimension divided by $q^2-q+1$) at the first hyperspecial kernel. The two local calculations give
$$
 L_q(a)=
 \begin{cases}
 \{(0,q+1)\} &\text{one distinct value},\\
 \{(0,q),(e_i+e_j,1)\} &\text{equal pair }i,j\text{ only},\\
 \{(0,q-1)\} &\text{three distinct values}.
 \end{cases}
$$
The last row **omits** the three genuine nongeneric representations, which have no vectors at this kernel. For each $z$ take all $(x,u)\in L_2(z)$ and $(y,t)\in L_{11}(r-z)$ with $x+y=d$. Each pair contributes one tensor and $333ut$ dimensions since $(4-2+1)(121-11+1)=333$. Distinct choices really are distinct: changing $z$ or the matching changes the global line support, and changing a finite label changes a local member. The packet theorem gives multiplicity one.

The lower bounds also have a direct proof. Each zero-$d$ matching gives at least the 27 generic-generic choices. At 2 the sum of their dimensions is $3\cdot9+18\cdot6+6\cdot3=153$; at 11 each contributes at least 1,110 locally. Each nonzero-$d$ matching admits at least six dyadic pair choices with the nonzero label, each giving at least $3\cdot1110$. There are two matchings of the first kind and four of the second. Hence the lower bounds are $2\cdot27+4\cdot6=78$ and $(2\cdot153+4\cdot18)1110=419580$. Take $A=(24,12,0)$ and $B=(12,2,1)$. For every matching the three residues are distinct modulo 4; subtracting dyadic colors preserves this, so the place over 11 always has just the last row. Both bounds are attained.

## 3. Finite proof of the upper bounds

Only differences in each column matter. Adding a common residue to a column translates the three exponents at 11 together and leaves each list of dimensions unchanged. Every residue triple is obtainable in decreasing order by adding multiples of 12 to its entries. Thus the following enumeration exhausts $12^4$ normalized column pairs, using only $4\cdot12^2$ one-matching tables. The maxima are attained for $A=B=(24,8,0)$ in tensor count and $A=B=(24,6,0)$ in dimension.

~~~python
from itertools import permutations, product
P = list(permutations(range(3)))
def local(q, a):
    k = len(set(a))
    if k != 2:
        return [(0, q+2-k)]
    mask = sum(1 << i for i in range(3) if a.count(a[i]) == 2)
    return [(0, q), (mask, 1)]

def count(r, d):
    num = dim = 0
    for z in product((0,4,8), repeat=3):
        y = [(a-b)%12 for a,b in zip(r,z)]
        for x,u in local(2,z):
            for t,v in local(11,y):
                if x^t == d:
                    num += 1
                    dim += 333*u*v
    return num, dim

C = [(0,a,b) for a,b in product(range(12),repeat=2)]
T = {(r,d):count(r,d) for r in C for d in (0,3,5,6)}
def total(A,B):
    ans = [0,0]
    for p in P:
        r = tuple((A[0]-a+5*(B[p[0]]-B[j]))%12 for a,j in zip(A,p))
        d = 2^(1 << p.index(1))
        c,h = T[r,d]
        ans[0] += c
        ans[1] += h
    return tuple(ans)
vals = [total(A,B) for A in C for B in C]
assert [(min(x),max(x)) for x in zip(*vals)] == [(78,162),(419580,503496)]
assert total((24,12,0),(12,2,1)) == (78,419580)
assert total((24,8,0),(24,8,0)) == (162,499500)
assert total((24,6,0),(24,6,0)) == (150,503496)
~~~
