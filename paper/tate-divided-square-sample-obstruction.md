# A divided-square probe sees what sampled Tate matrices miss

For the Tate curve of parameter $s$ over $K=\mathbb F_3((s))$, take coefficient prime two and a primitive inertia generator with an adapted arithmetic Frobenius lift. The [stable lattice construction](pure-tate-precision.md) produces two lattices in the same rational symmetric square. Their reduced inertia-generator and Frobenius matrices are identical. Nevertheless their **algebraic** divided-square invariant spaces have dimensions **three and four**. The ordinary symmetric-square invariants have dimension three on both sides.

This is a statement about Tate Galois lattices and their polynomial additive-group actions. It does not identify these lattices with Satake objects or use an equivalence with a regular centralizer category.

## Explicit lattices

In the rational polynomial model of degree at most two, put $g_0=1$, $g_1=2z$, $g_2=z^2-z$, and
$$
\Lambda_c=\mathbb Z_2g_0\oplus c\mathbb Z_2g_1\oplus c\mathbb Z_2g_2,\qquad c\in\{1,2\}.
$$
These are the two intrinsic modifications in the linked proof. In the displayed basis of each lattice, reduce modulo two and denote the basis by $e_0,e_1,e_2$. Over $k=\overline{\mathbb F}_2$ the algebraic inertia action fixes $e_0,e_1$ and sends
$$
 e_2\longmapsto e_2+t e_1+\bar c(t^2+t)e_0 .
$$
Indeed the integral action on the marked last basis vector has terms $t g_1+c(t^2-t)g_0$, and the middle vector gains $2ct g_0$. Thus at $t=1$ the two matrices coincide. The exact arithmetic Frobenius matrix is also the same in both markings: in column convention it is
$$
 \begin{pmatrix}9&0&0\\0&3&-1\\0&0&1\end{pmatrix}.
$$
Its reduction is the same matrix as the $t=1$ operator. The reduced **polynomial actions**, not their evaluations at points of $\mathbb F_2$, are the input to the invariant test.

## The divided and ordinary comparisons

Use $\Gamma^2 W=(W^{\otimes2})^{\mathfrak S_2}$, with basis $u_i=e_i\otimes e_i$ and $v_{ij}=e_i\otimes e_j+e_j\otimes e_i$ for $i<j$. Set $r(t)=\bar c(t^2+t)$.

* The coefficient of $u_2$ in an invariant vector must vanish: its change has $v_{12}$-coefficient $t$, which no other basis vector contributes.
* The three vectors $u_0,v_{01},u_1$ are invariant. The changes of $v_{02}$ and $v_{12}$ are $t v_{01}$ and $r(t)v_{01}$, respectively. Terms on the tensor diagonal cancel in characteristic two.
* If $c=1$, the polynomials $t,r(t)$ are independent and no further vector is invariant. If $c=2$, $r(t)=0$ and $v_{12}$ is a fourth invariant.

This calculates the full geometric fixed space, equivalently the Hom from the trivial character into the divided square for the displayed algebraic $\mathbb G_a$-action. Using just the sampled inertia and Frobenius would instead give dimension four on both sides.

In the ordinary symmetric square, every candidate can be written $A+Be_2+Ce_2^2$, with $A,B,C$ of degrees two, one, zero in the fixed variables. Its change is $B(t e_1+r(t)e_0)+C(t e_1+r(t)e_0)^2$. The coefficient of the highest power of $t$ forces $C=0$, and then the nonzero polynomial $t e_1+r(t)e_0$ forces $B=0$. Thus this comparison has no dimension gap for the ordinary symmetric square.

## Exact replay of the divided-square calculation

The script encodes a tensor by its individual words with coefficients in $\mathbb F_2[t]$, and tests every vector in the six-dimensional divided square. For the finite-generator control it evaluates at $t=1$; for the geometric calculation it tests all polynomial coefficients.

```python

from itertools import product

basis = [((i, i),) for i in range(3)]
basis += [((i, j), (j, i)) for i in range(3) for j in range(i+1, 3)]

def counts(c):
    R = [[(0,0)], [(1,0)], [(2,0), (1,1)]]
    if c:
        R[2] += [(0,1), (0,2)]
    full = point = 0
    for bits in product((0,1), repeat=6):
        diff = set()
        def toggle(term):
            if term in diff:
                diff.remove(term)
            else:
                diff.add(term)
        for use, words in zip(bits, basis):
            if not use:
                continue
            for i, j in words:
                toggle((i,j,0))
                for a, r in R[i]:
                    for b, s in R[j]:
                        toggle((a,b,r+s))
        full += not diff
        values = set()
        for a,b,_ in diff:
            if (a,b) in values:
                values.remove((a,b))
            else:
                values.add((a,b))
        point += not values
    return full, point

assert counts(1) == (2**3, 2**4)
assert counts(0) == (2**4, 2**4)

```
