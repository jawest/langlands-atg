# How often do two elements suffice on a fixed lattice?

**Proof supplement for review.** Use the [parity criterion](jl-parity-criterion/jl-parity-criterion.pdf), especially §7. Compare the two shears on the same parity action $T$ with the same short shift $J$. Here we sample two independent Haar elements of $G=G_{\mathbf Q,S}$, retaining a common basis. These are **not densities for pairs of unmarked rational primes**. See [the marked Frobenius test](INNER-SPEH-MARKED-TRIPLES.md) for the difference.

**Answer.** In the unramified quadratic coefficient field $\mathbf Q_3(j)$, $j^2=-1$, take distinct slopes $t=x+jy,\ t'=x'+jy'$ with integral coordinates and the same norm profile. Write
$$
 d=v_3(y)=v_3(y')<\infty,\qquad D=v_3(t'-t)\ge d .
$$
On the same split lattice for both actions as specified below, the probability that **no single integral change of basis works for both elements** is
$$
                       \boxed{\frac9{52}\,3^{d-2D}} .
$$
Over the field itself the failure probability for a pair is zero. For a triple it is one, even over an algebraic closure. For instance $j,-j$ give integral pair failure $9/52$, whereas $3j,6j$ give $3/52$.

## 1. A necessary equation for arbitrary intertwiners

Write $c=X+tY,\ c'=X+t'Y$ for the two combinations of $\kappa_5,\kappa_{17}$, and $b=1-\varepsilon$. The representations are $(I+cJ)T$ and $(I+c'J)T$. Almost every element separates the spectra of the $k$ graded slots. Indeed, multiplying a fixed element on the left by $s^n$ as in §1 of the paper fixes both seed eigenvalue ratios while multiplying the cyclotomic value by $\alpha^n$ with $\alpha$ of infinite order. A collision requires a seed eigenvalue ratio to equal a nonzero power of that value of exponent strictly between $-k$ and $k$. Only boundedly many $n$ are possible, uniformly in the element. Average over $1\le n\le M$ and use Haar invariance, then let $M$ tend to infinity.

One separating member of a tuple forces any simultaneous intertwiner $Q$ to preserve the terminal flags, sums of generalized eigenspaces. In the adjacent position $1\to2$ put $M=\varepsilon(g)R(g)$. The diagonal blocks of $Q$ commute with $M$, and
$$
 Q_{21}M+ c(g)Q_{22}M
   =c'(g)M Q_{11}+\varepsilon(g)M Q_{21}.
$$
Multiply on the right by $M^{-1}Q_{11}^{-1}$ and take half the trace:
$$
 c'=u c+w b,\quad
 u=\tfrac12\mathrm{tr}(Q_{22}Q_{11}^{-1}),\qquad
 w=\tfrac12\mathrm{tr}(Q_{21}Q_{11}^{-1}).
$$
These scalars are common across the tuple. Conversely any solution with $u\ne0$ works: scale the even block by $u$, then conjugate by $I+wJ$.

Use rescaled copies of one stable seed lattice in the individual slots. For slots in order take indices $0,1,1,2,2,\ldots,m-1,m-1,m$ for $k=2m$ and scale by $3^{-L\cdot\mathrm{index}}$. For large $L$ all strictly positive even entries of $T$ are integral by compactness, since their indices strictly increase. Every matched pair has equal scale, so $J$ is integral and primitive. An integral intertwiner must have integral $w$: the two relevant slots have equal scale and the diagonal blocks of a triangular lattice isomorphism are lattice isomorphisms.

## 2. The random denominator

Conditional on the cyclotomic values, the two Kummer columns $X,Y$ are independent Haar columns in $\mathbf Z_3^2$. Indeed left multiplication by independent uniform elements of $P=\ker(R,\varepsilon)$ translates each row by an independent uniform vector, preserving the law and the cyclotomic values. This also works in three rows. Hence for a triple the three columns $X,Y,b$ have nonzero determinant almost surely: $b\ne0$ almost surely and a proper linear subspace is null. This contradicts the necessary equation since $t\ne t'$.

For a pair let $m_0=\min_i v_3(b_i)$. Conditional on $b$, use an invertible integral row change taking it to $(3^{m_0},0)^t$. The transformed Kummer rows $(X_i,Y_i)$ remain independent uniform vectors. The second equation forces
$$
 u=\frac{X_2+t'Y_2}{X_2+tY_2}
$$
almost surely, a unit by the common profile. Hence the unique solution always works over the field off a null set, and works integrally exactly when $w$ is integral. Taking determinants,
$$
 v_3(w)=D+v_3(X_1Y_2-X_2Y_1)-m_0-v_3(X_2+tY_2).
$$

Write the second row as $3^n(A,B)$ with $(A,B)$ primitive. Conditional on this row, $\ell=v_3(X_1B-AY_1)$ satisfies $\Pr(\ell=i)=2\cdot3^{-i}/3$ for $i\ge0$, independently of the row and $b$. Put
$$
 s=v_3(A+tB)=\min(v_3(A+xB),d+v_3(B)).
$$
Then $0\le s\le d$. For $1\le r\le d$ the event $s\ge r$ requires $A+xB=0\bmod 3^r$ and $B$ a unit. Among primitive rows its probability is $(2/3)3^{-r}/(8/9)$. Therefore
$$
 \mathbf E[9^s]=1+\sum_{r=1}^d(9^r-9^{r-1})\frac34\,3^{-r}=3^d.
$$
Failure occurs precisely for $m_0>D+\ell-s$. For integer $h\ge0$, the full cyclotomic image gives $\Pr(m_0>h)=1/(4\cdot9^h)$. Since $D\ge d$, conditioning and summing the geometric series gives
$$
 \Pr(\text{failure})=\tfrac14\,9^{-D}\mathbf E[9^s]\mathbf E[9^{-\ell}]
          =\frac9{52}\,3^{d-2D}.
$$

## 3. What is independent of the lattice?

For any fixed pair of stable lattices, Corollary 7 supplies two elements admitting no simultaneous conjugator even over the field. Compactness of the integral isomorphism space detects the failure at some finite precision. The failure then holds on a nonempty open subset of $G^2$, hence with positive measure. This does not contradict almost-sure rational conjugacy: denominators need not stay bounded.

For the actual seed we can give a sharp answer without making the higher entries arbitrarily small. By [§2 of the main paper](jl-monodromy/jl-monodromy.pdf), the residual seed field has quadratic subfields of radicands $3,-2,-6$, not $-3$. Choose $g$ trivial on the residual seed with $\varepsilon(g)\equiv-1\bmod 3$. On a split lattice as above, $T(g)$ reduces to a unipotent on even slots and a negative unipotent on odd slots. Raising to $3^n$ tends to the parity sign matrix: on each block remove the sign first, then a fixed three-power puts the matrix in the principal congruence subgroup. Compactness gives $q$ whose image is exactly this sign matrix. It centralizes $T(G)$ and the diagonal slots give $\varepsilon(q)=-1$.

For $p\in P=\ker(R,\varepsilon)$ we now have
$$
          T([q,p])=I,\qquad (X,Y)([q,p])=-2(X,Y)(p).
$$
As $-2$ is a unit and the Kummer coordinates on $P$ fill the integral plane, **they fill it already on the kernel of the common parity action**. Pick $p_1,p_2$ in that kernel giving the two basis vectors.

On the displayed lattices the least precision detecting **some** obstructed pair is exactly $D+1$. Up to depth $D$ the matrices are literally identical. The pair $p_1,p_2$ acts by $I+J,I+tJ$ versus $I+J,I+t'J$. An intertwiner must commute with $J$ by the first element and would force $(t-t')J=0$ by the second, impossible modulo $3^{D+1}$ by primitivity.

Take a Frobenius lift $g$ at 11. For the marked triple $g,p_1gp_1^{-1},p_2gp_2^{-1}$ the second and third matrices times the inverse of the first give the same test with $J$ multiplied by the unit $1-\varepsilon(g)$. Thus the **same precision** detects the marked triple, though each of its pairs passes at every precision.

Enlarging the even lattice by $3^{-h}$ for $h\ge0$ replaces the matrix of the shear by $3^hJ$ in adapted coordinates. The half-trace condition becomes $3^h w$ integral and the unit scaling is unchanged. The failure probability becomes $(9/52)3^{d-2D-2h}$ and the first detecting precision becomes $D+h+1$. Neither number is intrinsic to the underlying rational representations.

## 4. Finite check on four examples

The following optional Python check enumerates a primitive second row and an arbitrary first row modulo 27. It computes the unit ratio by division in the quadratic ring, then bins the valuation of the first-row difference before division by $3^{m_0}$. In these four examples $D\le2$. For every primitive row the difference is a unit times $3^{D-s}$ times a primitive linear form on the first row. Thus conditional on reaching the last bin the excess valuation has the geometric law used above; that bin contributes $9^{-3}(9/52)$ per sample, not $9^{-3}/4$. This is a check of the formula with its analytic tail, not a simulation of Frobenius primes.

~~~python
from fractions import Fraction

def audit(x, y, xp, yp, d, D):
    N = 27
    counts = [0, 0, 0, 0]

    for A in range(N):
        for B in range(N):
            if A % 3 == B % 3 == 0:
                continue

            u, v = A + x*B, y*B
            w, z = A + xp*B, yp*B
            while u % 3 == v % 3 == 0:
                assert w % 3 == z % 3 == 0
                u, v, w, z = u//3, v//3, w//3, z//3

            inv = pow(u*u + v*v, -1, N)
            a = (u*w + v*z) * inv % N
            b = (u*z - v*w) * inv % N

            for X in range(N):
                for Y in range(N):
                    re = X + xp*Y - a*(X + x*Y) + b*y*Y
                    im = yp*Y - b*(X + x*Y) - a*y*Y
                    h = 0
                    while h < 3 and re % 3 == im % 3 == 0:
                        re, im = re//3, im//3
                        h += 1
                    counts[h] += 1

    n0, n1, n2, tail = counts
    total = sum(counts)
    assert total == 472392
    ans = Fraction(13*(81*n0 + 9*n1 + n2) + tail,
                   52*81*total)
    assert ans == Fraction(9, 52*3**(2*D-d))
    return counts, ans

for case in [
    (0, 1, 0, -1, 0, 0),
    (0, 3, 0, 6, 1, 1),
    (1, 3, 10, 3, 1, 2),
    (4, 9, 4, 18, 2, 2),
]:
    print(audit(*case))
~~~
