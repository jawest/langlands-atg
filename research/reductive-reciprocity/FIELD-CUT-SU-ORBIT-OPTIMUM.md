# Optimizing the odd SU(n) construction: one orbit versus mixed orbits

**Scope.** Use the fixed Gaussian character progression, the prescribed labels at 2 and infinity, and the [arbitrary-orbit theorem, (1)](FIELD-CUT-SU-ODD-REFEREE.md). We vary only which rotation orbit is used at each selected prime. We count copies of a **single** irreducible representation after restriction. We do not add multiplicities of distinct constituents. This is a combinatorial deduction for review, not a maximum over all cuspidal representations.

**The useful trick.** With different markings allowed, spend one prime realizing the target modulo a small shift-invariant space. Let all other primes explore only that small space. The exact leading constant is controlled by the size of the space times the period still visible in the quotient. For $n=31$ this replaces $2^{30}$ in the denominator by **992**.

## 1. Notation and the exact homogeneous maximum

Set $n=2m+1\ge3$, $W=\{b\in\mathbf F_2^n:\sum b_i=0\}$, $T e_i=e_{i+1}$ cyclically, and $t_i=i+m\bmod2$ for $0\le i<n$. For rotation orbits $O_i\subseteq W$ the multiplicity in question is
$$
                  \#\{b_i\in O_i:\ \sum_{i=1}^k b_i=t\}.           \tag{1}
$$
An orbit of period less than $n$ is counted without repetitions. Local splitting in that case gives different representations, each with count (1). All constructions giving our asymptotic lower bound use full periods.

The shifts of $t$ span $W$ since $(1+T)^2 t=e_0+e_1$ and the adjacent pairs span $W$. If a single orbit is used throughout it must therefore span $W$ to give a nonzero count. For a generator $b$, the map $x\mapsto\sum_j x_j T^j b$ from $\mathbf F_2^n$ onto $W$ has kernel the constant vectors. Of the two complementary parity vectors giving $t$, exactly one has weight $w\equiv k\bmod2$. The multiplicity equals
$$
              C(n,k,w)=k![z^k](\sinh z)^w(\cosh z)^{n-w}.
$$
For $w$ and $w+2$ the difference of the generating functions is $(\sinh z)^w(\cosh z)^{n-w-2}$, coefficientwise nonnegative. Weight zero is impossible. Thus the exact homogeneous maximum at positive $k$ is
$$
 \begin{cases}
 C(n,k,1) & k\text{ odd},\quad b=t,\\
 C(n,k,2) & k\text{ even},\quad b=(1+T)^{-1}t .
 \end{cases}                                                       \tag{2}
$$
Here $1+T$ is invertible on $W$, because the all-ones vector is not in $W$. The indicated parity solutions are $e_0$ and $e_0+e_1$. Already two primes give 2 copies, and three give $3n-2$ in every odd rank. These are not the adjacent-edge counts in the [first construction](FIELD-CUT-SU-ODD-CYCLE.md).

**Distribution when 2 is primitive modulo an odd prime $n$.** Then $W$ is a simple cyclic module, identified with $\mathbf F_2[X]/(1+X+\cdots+X^{n-1})$. Every nonconstant parity vector acts invertibly. For each such vector there is exactly one $b$ carrying it to $t$, and rotation of the vector inversely rotates $b$. Hence weight $w$ of the required parity, $1\le w<n$, contributes $\binom nw/n$ orbits, including orbits with zero count when $w>k$. At rank 11 and five primes there are 1, 15 and 42 orbits with counts 1,501, 540 and 120 respectively, and 35 more nonzero orbits with no occurrence. The zero orbit is absent too. At eight primes the maximum is 618,536 rather than the edge value 141,120.

## 2. Sharp leading constant allowing different orbits

Let $M_n(k)$ maximize (1) over all ordered choices of $k$ orbits, allowing repetitions. For a vector $b$ of exact period $n$ put
$$
 B_b=\langle T^j b\rangle_{\mathbf F_2},\qquad
 d_b=|\mathrm{Orb}_{W/B_b}(t+B_b)|,\qquad
 D_n=\min_{b:\ {\rm period}(b)=n}|B_b|d_b .
$$
In particular $d_b=1$ if $B_b=W$.

**Theorem.** For each fixed odd $n$ there exists $\rho_n<1$ with
$$
                   M_n(k)=n^k\big(D_n^{-1}+O_n(\rho_n^k)\big).
                                                                    \tag{3}
$$
The leading constant is attained by repeating just one minimizing orbit $k-1$ times and using the orbit of $t$ once. In particular mixing a bounded number of exceptional primes into the construction can give a strictly larger asymptotic constant than any homogeneous choice.

**Proof.** Sample uniformly from one full orbit $O$ spanning $B$. Its repeated sums approach uniform on $B$ exponentially fast. Indeed the Fourier coefficient of a nontrivial binary character has absolute value strictly below one: constant plus would contradict spanning, and constant minus would contradict $\sum_{x\in O}x=0$ and odd cardinality. The sum is zero because each coordinate receives the even weight of the generator. Every such absolute coefficient is at most $1-2/n$. Fourier inversion proves the assertion uniformly in the target.

For the lower bound, the single $t$-step hits the required coset $t+B$ with probability $1/d_b$. Conditional on hitting it, the other steps give the required element of $B$ with probability $1/|B|+O_n((1-2/n)^{k-1})$. Multiply by $n^k$.

For the upper bound, if at least half the chosen orbits have smaller period then even the total number of words divided by $n^k$ is exponentially small. Otherwise, among the finitely many full orbits some $O$ occurs at least $k/(2h_n)$ times, with $h_n$ the number of full orbits. Condition on the sum $Y$ of all remaining letters. Its distribution on $W/B$ is shift-invariant, so $\Pr(Y+B=t+B)\le1/d_b$. Given any suitable $Y$, the repeated orbit contributes at most $1/|B|+O_n((1-2/n)^{k/(2h_n)})$. There are at most $n^k$ words. This gives (3) with a constant independent of the choice of orbits. The estimate concerns fixed $n$, not a uniform mixing time as $n$ grows. $\square$

**Computing the minimum.** Factor $1+X+\cdots+X^{n-1}$ over $\mathbf F_2$. The factors are distinct by oddness. To each nonempty subset associate $a$ the sum of its degrees, $l$ the least common multiple of the multiplicative orders of its roots, and $d$ the corresponding lcm for the complementary factors (empty lcm 1). Then
$$
                         D_n=\min_{l=n} 2^a d.
$$
Indeed $W$ is the product of the corresponding finite fields as a shift module. A generator of $W$, such as $t$, has nonzero projection to every factor. A vector with precisely the chosen nonzero projections has period $l$, spans exactly those factors, and leaves period $d$ in the quotient. This gives a finite search, not a need to enumerate $k$-tuples of orbits.

For odd prime $n$ write $f$ for the multiplicative order of 2 modulo $n$. If $f=n-1$ then $D_n=2^{n-1}$. Otherwise
$$
                         D_n=\min(2^{n-1},n2^f).
$$
The quotient-period penalty here is necessary: concentrating all primes in a proper submodule would give zero, not $n^k/2^f$.

## 3. An exact mixed family at Mersenne lengths

Let $n=2^r-1$, $r\ge3$, with **no** primality requirement. Let $\alpha$ generate $\mathbf F_{2^r}^\times$. Take
$$
        B=\{(\mathrm{Tr}_{\mathbf F_{2^r}/\mathbf F_2}(a\alpha^j))_{j=0}^{n-1}:
                              a\in\mathbf F_{2^r}\}.
$$
The trace pairing gives injectivity and every nonzero word has weight $2^{r-1}$. All nonzero vectors form one shift orbit of size $n$. The quotient retains a primitive factor: the inverse of a primitive root is not a Frobenius conjugate of it, since $2^j+1<n$ for $0\le j<r$. Thus $d=n$.

This is optimal in (3). For any full orbit its span has size at least $n+1$. If the quotient period $d<n$, then $d$ divides $n$ and is at most $n/3$. The cyclic generator of the quotient and its $d$ shifts have sum zero (the repetition count $n/d$ is odd). Hence the quotient dimension is at most $d-1$, and $|B_b|\ge2^{n-d}$. For $n\ge15$, $2^{2n/3}>n(n+1)$, so this cannot improve the proposed value. For 7 use the prime formula. Consequently $D_n=n(n+1)$.

Use this orbit at $k-1$ primes and the orbit of $t$ at the last. Only the letter $t$ in the last orbit can hit the required quotient class. The earlier letters must sum to zero. Fourier inversion on $B$, where every nontrivial character sums to $-1$ on $B\setminus\{0\}$, gives the **exact count for this family**
$$
                 \frac{n^{k-1}+n(-1)^{k-1}}{n+1}.                  \tag{4}
$$
This is an asymptotic maximizer, not necessarily the best word at small $k$. At $n=31,k=8$ it yields 859,769,190 copies. The asymptotic improvement over the best homogeneous leading constant is $2^{30}/992$, more than a millionfold. The word count is conditional on the same packet inputs as (1); the finite combinatorics does not prove the automorphic transfer.

## 4. Finite checks

~~~python
from math import comb
n=11
f=[1]+[0]*((1<<n)-1)
for k in range(1,9):
    f=[sum(f[x^(1<<i)] for i in range(n)) for x in range(1<<n)]
    if k==5:
        assert [f[(1<<w)-1] for w in (1,3,5,7,9)]==[1501,540,120,0,0]
        assert [comb(n,w)//n for w in (1,3,5,7,9)]==[1,15,42,30,5]
    if k==8:
        assert f[3]==618536 and f[63]==141120
for n in (7,15,31):
    g=[1]+[0]*n
    for j in range(8):
        assert (n+1)*g[0]==n**j+n*(-1)**j
        g=[sum(g)-x for x in g]
assert (31**7-31)//32==859769190
~~~
