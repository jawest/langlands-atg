# The last 21-copy case: two lattices on the same rational period space

**A limit on what rational comparisons can prove, and a one-rank test.** In the tetrahedral quartic experiment write $d$ for the upper count, $x$ for the common sextic count and $z$ for the quartic count. The case $(d,x)=(21,5)$ is different from [the coherent case $(21,1)$](E8-QUARTIC-SELF-DUAL-CONTROLS.md). Here even the **same rational quadratic space with the same period vectors** admits two stable self-dual lattices at 3 with different Tate dimensions. The actual integral structure matters.

These are finite-dimensional deductions under the character and pairing assumptions, not claims about which lattice is selected by arithmetic cohomology.

## 1. A test using just the norm operator

Let $M$ be a free $\mathbf Z_3$-lattice with an action of a generator $s$ of order three, and a perfect invariant symmetric pairing. Set $n=\operatorname{rank}M$ and
$$
 r=\operatorname{rank}_{\mathbf F_3}(1+s+s^2\mid M/3M).
$$
Let $j_i$ count Jordan blocks of size $i$ in the reduction. Then $r=j_3$, since the norm is $(s-1)^2$ modulo 3. Moreover $j_2$ is even: $s-s^{-1}$ is skew-adjoint and has even rank by the perfect pairing. Its rank equals that of $s-1$ because $1+s^{-1}$ is invertible in the reduction. This rank is $j_2+2j_3$.

By the [integral cyclic module calculation](E8-QUARTIC-INTEGRAL-DESCENT.md#3-two-finite-rank-tests), the characteristic-zero trace $\tau$ is $j_1-j_2$. Thus
$$
                \tau=n-3r-3j_2\equiv n-3r\pmod 6 .
$$
In particular **$n-3r$ not divisible by 6 rules out zero trace**. When $n-3r=3$, the stronger conclusion $\tau=3$ follows because there is room for at most one size-two block and their count is even.

For a realization with trace $f z$ where $f$ is the local coefficient degree, the first test suffices for occurrence because $z$ is nonnegative. Check the hypotheses on the **selected lattice after restriction of scalars**, not an ambient cohomology group. Neither a perfect rational pairing nor a perfect pairing between two different degrees supplies integral self-duality in the chosen degree. It would suffice here to have a nondegenerate symmetric invariant pairing on the reduction. Do not apply the congruence to a larger residual block containing competitors.

## 2. Possibilities at $(21,5)$

For a single rational copy of the Klein-four invariant space $Y$, we have $n=(21+3\cdot5)/4=9$. If $z=0$, its rational order-three character is three regular copies. Since $j_1=j_2$, we have $j_2+j_3=3$. The only possibilities are
$$
          (j_1,j_2,j_3)=(0,0,3)\quad\text{or}\quad(2,2,1).
$$
So an actual norm rank of 2 in this nine-dimensional model would give $z=3$. Both odd ranks really are possible under the rational column identities, as we now show.

## 3. Fix the action, the form and the vectors first

Take three coordinate triples with $s$ acting on each by cyclic shift. On the first use the Gram matrix $4I+J$ in the basis $v_1,v_2,v_3$, where $J$ has every entry one. Its determinant 112 is a 3-adic unit. On the remaining two triples use the ordinary dot product scaled by $c=8/7$ and $2c$, respectively. The three triples are mutually orthogonal. Write $S,U,W$ for the sums of the basis vectors in the respective triples. Set
$$
                w=\tfrac57 S+U+W .
$$
Then $w\cdot v_i=5$, $v_i^2=5$, $v_i\cdot v_j=1$ for different indices, and
$$
               w^2=75/7+72/7=21.
$$
The form is positive definite over the reals. Inflate through $A_4/V_4$ and append four copies of the ordinary three-dimensional sum-zero representation of $A_4$ to recover the top character. Each appended sum-zero lattice has determinant 4. The total dimension is 21, the involution trace is $9-4=5$, and the order-three trace is zero. The added copies have no Klein-four invariants.

**First lattice.** Take the three ordinary coordinate lattices over $\mathbf Z_3$. Their matrices are unimodular at 3, and each triple gives one regular block. Thus $r=3$ and $(j_1,j_2,j_3)=(0,0,3)$.

**Second lattice.** Leave the first triple unchanged. In the other two split the rational space into the fixed plane and its orthogonal complement.

* On the plane take $U$ and $Z=(U-W)/3$. Their matrix is $c\left(\begin{smallmatrix}3&1\\1&1\end{smallmatrix}\right)$ with determinant $2c^2$. In particular $U+W=2U-3Z$ is still primitive. The vector $w$ is unchanged.
* In the complementary planes use successive differences of coordinate vectors in each triple. Before enlargement the matrix is $c(A\oplus 2A)$, $A=\left(\begin{smallmatrix}2&-1\\-1&2\end{smallmatrix}\right)$, and $s(a,b)=(-b,a-b)$ on each pair. Adjoin $g=(2,1,2,1)/3$ in this basis. Its square is $2c$, its pairings are $c(1,0,2,0)$ and $sg-g=(-1,0,-1,0)$. The new determinant is $4c^4$.

The orthogonal sum gives a second stable self-dual lattice. On the enlarged complement $1+s+s^2=0$ already over the rationals. Its reduction has two blocks of size two: for example, in the basis $(e_1,g,e_3,e_4)$ formed from the four difference vectors and the new generator, the matrix of $s$ is
$$
 \begin{pmatrix}
 -2&-1&0&0\\
 3&1&0&0\\
 -2&-1&0&-1\\
 -1&0&1&-1
 \end{pmatrix}.
$$
Subtracting the identity gives rank two and square zero modulo 3. Including the two fixed directions and the unchanged regular triple gives $r=1$ and $(j_1,j_2,j_3)=(2,2,1)$.

Thus the two lattices preserve even the displayed primitive residual vector $w-(5/7)S$ and the same rational form. The norm rank is not determined by these data. What is invariant is its parity in the zero-trace case.

## 4. Boundary table for a single rational model

| $(d,x)$ under absence | $n$ | Possible $r$ with the stated self-dual column data | Rank giving trace 3 by the one-rank test |
|---|---:|---|---:|
| $(15,3)$ | 6 | 2 | 1 |
| $(21,1)$ | 6 | 0 | 1 |
| $(21,5)$ | 9 | 1 or 3 | 2 |

The first two absence entries use the [fixed-plane calculation](E8-QUARTIC-SELF-DUAL-CONTROLS.md) and the relation between Tate dimensions and Jordan blocks. The last column is a sufficient diagnostic, not an existence claim or a classification of all positive traces. The most important remaining check is whether the actual arithmetic object admits the needed pairing or an equivalent parity constraint.