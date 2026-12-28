# Integral recovery from unipotent generator samples

The coefficient prime is $p$ throughout. All results are about polynomial actions on a marked lattice. No claim about how a sheaf supplies the samples is needed.

## 1. Sharp answer

Let $L$ be finite free over $\mathbf Z_p$, with a common basis fixed for all observations, and let $N\ge1$. A degree-$\le D$ action of the additive group means
$$
 R(X)\in\operatorname{End}_{\mathbf Z_p}(L)[X],\qquad
 R(0)=1,\qquad R(X+Y)=R(X)R(Y)
$$
as polynomial identities. Our target is **every ordinary monomial coefficient modulo $p^N$**. The observed matrix $T=R(1)$ is given modulo $p^M$. This has exactly the same information as all $R(j)$ for integers $j$, or even all $R(t)$ for $t\in\mathbf Z_p$ by continuity. A known $p$-adic unit step is equivalent by rescaling.

For $D\ge1$ set $e(D)=\lfloor\log_p D\rfloor$. Then the least uniform precision is
$$
                         \boxed{M=N+e(D).}
$$
At fixed rank $r$ first replace $D$ by $\min(D,r-1)$. Indeed differentiating in characteristic zero gives $R(X)=\exp(XR'(0))$ with nilpotent derivative, and the identities return to the torsion-free lattice. Degree zero is the identity with no observation required. For the sharp lower bound even a pair of integral conjugates in the same translation representation suffices.

This answer depends on the lattice. Three distinct comparisons are useful.

| Requested data modulo $p^N$ | Least uniform sample precision, positive effective degree $D$ |
|---|---|
| Coefficients in $\binom{X}{j}$, all $j$ | $N$ |
| Ordinary monomials or monic falling powers, genuine actions | $N+e(D)$ |
| Ordinary monomials, arbitrary integral polynomial entries, samples $0,\ldots,D$ | $N+v_p(D!)$ |

In particular the second row does not require the factorial loss of the third. The same logarithmic loss holds for the **whole regular unipotent centralizer with the scalar factor removed**, with one generator for each independent coordinate and the degree convention in §4.

## 2. Divided differences and an effective reconstruction

Write $X^{\underline j}=X(X-1)\cdots(X-j+1)$ and $U=T-1$. Newton interpolation gives
$$
 R(X)=\sum_{j=0}^D U^j\binom Xj
     =\sum_{j=0}^D B_j X^{\underline j},\qquad B_j=U^j/j!.
$$
Indeed the $j$th forward difference at zero is $(T-1)^j$. The monic falling basis and ordinary monomials are related by a unimodular integral triangular matrix. In particular all $B_j$ are integral. The binomial coefficients of the action, meaning the matrices $U^j$, require no divisions. Their first nonconstant term $U$ already requires $N$ digits in general, as witnessed by the shear $1+p^{N-1}X E_{12}$ against the identity.

For arbitrary integral polynomials, ordinary forward differences and division by $j!$ give the third row. The polynomial $p^{N-1}X^{\underline D}$ has leading coefficient of valuation $N-1$ but every integer value is divisible by $p^{N-1}D!$. This is a comparison with a different class and a different sampling rule.

For genuine actions one has the extra identity
$$
              B_a B_b=\binom{a+b}a B_{a+b}.
$$
Compute in order starting at $B_1=U$. For $j\ge2$ use the following splits $a+b=j$.

* If $j=p^k$, take $a=p^{k-1}$. Then $v_p\binom ja=1$ and $e(a)=e(b)=k-1$.
* Otherwise take $a=p^{v_p(j)}$. There is no carry in $a+b$ and $v_p\binom ja=0$. Both smaller losses are at most $e(j)$.

These divisibilities follow either from the factorial valuation or from base-$p$ carries. Thus $B_j$ is computable to precision $M-e(j)$ by multiplying previously computed matrices and removing at most one factor of $p$ at a time. At each division the product is known to be divisible because the data come from an action. Any representatives at the available precision give the same claimed residue. Raising an arbitrary lifted $U$ to a high power and dividing just once by $j!$ is not required.

An independent comparison proof uses two observed matrices $1+U,1+V$ congruent modulo $p^M$. In
$$
 U^j-V^j=\sum_{a+b=j-1}U^a(U-V)V^b
$$
each summand is divisible by $p^M a!b!$. In the valuation of $j!/(a!b!)$, each power $p^i\le j$ contributes at most one because $j=a+b+1$. Hence the loss after division is at most $e(j)$, without any commutativity assumption between the two actions.

## 3. Sharp pair on the same integral symmetric power

Take $L=\mathbf Z_p[x]_{\le D}$ with basis $f_i=x^{\underline i}$. Translation $R(t)h(x)=h(x+t)$ is the integral degree-$D$ symmetric power of a rank-two shear, in the falling basis after homogenization. Set
$$
 P=p^{e(D)},\quad c=p^{N-1},\quad E=f_P f_{P-1}^*,\quad G=1+cE,\quad
 R'(t)=G R(t)G^{-1}.
$$
Here $f_i^*$ extracts the coefficient of $f_i$. Since $E^2=0$, $G^{-1}=1-cE$, including when $p=2$ and $N=1$.

The matrix $U=R(1)-1$ sends $f_j$ to $j f_{j-1}$. Therefore
$$
 R'(1)-R(1)=cP(f_P f_P^*-f_{P-1} f_{P-1}^*)-c^2P E.
$$
Its exact content valuation is $N-1+e(D)$. All integer samples agree to at least this precision. On the other hand
$$
 f_0^*(R'(t)-R(t))f_{P-1}=-c\,t^{\underline P},
$$
since left multiplication by $G$ leaves row zero unchanged. The coefficient of $t^P$ has valuation exactly $N-1$. This proves sharpness in every precision, even for unknown integral conjugates of the specified action. Extend by trivial summands for any larger prescribed rank. Transpose at $-t$ gives the same sharp result for dual lattices, hence for the corresponding divided powers of the dual.

**Small signed test.** At $p=3,D=3,N=1$, $G$ sends $f_2$ to $f_2+f_3$. The generator difference is $3(E_{33}-E_{22}-E_{32})$ with zero-based indices. Its $(0,2)$ polynomial entry is $-t^3+3t^2-2t$, nonzero as a polynomial modulo three and zero at every integer modulo three.

## 4. Independent directions, including the nonadditive centralizer

Let $\mathfrak a$ be a finite free associative $\mathbf Z_p$-algebra without unit, with an ordered basis $e_1,\ldots,e_d$, $d\ge1$, such that
$$
 e_i e_j\in\sum_{k>\max(i,j)}\mathbf Z e_k .
$$
The integer structure constants simplify the sampling statement. This includes strictly upper triangular matrices ordered by increasing superdiagonal, additive vector groups with zero multiplication, and $\mathfrak a=z\mathbf Z_p[z]/z^n$ with $e_i=z^i$ for $n\ge2$. In the last case $1+\mathfrak a$ is the unipotent factor of the regular Jordan centralizer. The group has coordinates $g(x)=1+\sum x_i e_i$ and polynomial inverse by nilpotence.

**Theorem.** For a polynomial representation $B(x)$ of $1+\mathfrak a$ of degree at most $D\ge1$ **in each coordinate**, observe only $T_i=B(h_i)$ at $h_i=1+e_i$, modulo $p^M$. The exact uniform precision for ordinary coefficient recovery modulo $p^N$ is again $M=N+e(D)$, with arbitrary finite ranks allowed. The result holds also for total degree at most $D$.

No assumption of a product decomposition into additive one-parameter subgroups is made. For example $(1+z)^j$ is not $1+jz$ when $n\ge3$.

**Linear decoder.** Solve in the unknown coefficients of $Q(x)$ with the given degree bound, over $\mathbf Z/p^M$, the finite linear system
$$
 Q(0)=1,\qquad Q(g(x)h_i)=Q(x)T_i\quad(1\le i\le d).
$$
Here and below the coordinates of the argument are understood. Equate polynomial coefficients, not merely point values. Right multiplication by a fixed element is affine linear. A solution exists by the input promise. **Every** solution reduces to $B\bmod p^N$, even without imposing a group law on $Q$. Gaussian elimination with valuations or Smith reduction suffices.

**Proof.** Lift $Q$ arbitrarily to integral coefficients with $Q(0)=1$ and put
$$
 H(x)=Q(x)B(x)^{-1}-1 .
$$
This is polynomial since $B(x)^{-1}=B(g(x)^{-1})$. The linear equations imply that $H$ is invariant modulo $p^M$ as a polynomial under right multiplication by each $h_i$. This holds for inverses by substitution, hence for every integral-coordinate element. Indeed ordered products $h_1^{a_1}\cdots h_d^{a_d}$ have $i$th coordinate $a_i$ plus an integer depending only on previous exponents. Solve successively over the integers, allowing negative powers. In particular this gives all residue-grid points and all $1+p e_i$.

Suppose that the minimum coefficient valuation $a$ of $Q-B$ is less than $N$. It is also that of $H$ by polynomial multiplication in both directions. Write $H=p^a H_0$ and $s=M-a$. Then $H_0(0)=0$, $\bar H_0\ne0$ modulo $p$, and $H_0$ is right translation invariant modulo $p^s$. We show
$$
                \bar H_0\in\operatorname{Mat}( \mathbf F_p[x_1^P,\ldots,x_d^P]),\qquad P=p^{s-1}. \tag{*}
$$

Take any scalar entry $f$ of $H_0$. All its ordinary partial derivatives are divisible by $p^{s-1}$. For a proof suppose their least coefficient valuation is $b<s-1$, and let $G_i=\overline{p^{-b}\partial_i f}$. Right multiplication by $1+p e_j$ substitutes $x+pV$, where $V=V^{(j)}(x)$ has entries zero below index $j$, entry one at $j$, and possibly nonzero entries at higher indices. Expand $f(x+pV)-f(x)$ by ordinary Taylor expansion over $\mathbf Q_p$ **freezing $V$ in the derivatives**. The term of multi-degree $\alpha$ with $l=|\alpha|\ge1$ has valuation at least
$$
              b+l-v_p(l).
$$
Indeed choose $i$ with $\alpha_i>0$ minimizing $v_p(\alpha_i)$, which is at most $v_p(l)$. The divided derivative of order $\alpha$ equals the integral Hasse derivative of order $\alpha-\mathbf e_i$ of $\partial_i f$, divided by $\alpha_i$.

After division by $p^{b+1}$ and reduction, only the linear term remains for odd $p$. At $p=2$ there is also the pure quadratic term, since a mixed quadratic uses $\alpha_i=1$. Thus in $\mathbf F_p[x]$ the equation is
$$
 0=\sum_i V_i G_i+\mathbf1_{p=2}\sum_i V_i^2\,\partial_i G_i .
$$
Choose the **largest** $j$ for which $G_j\ne0$. The equation for this $j$ says $G_j=0$ at odd $p$, and $G_j+\partial_j G_j=0$ at two. The latter too is impossible, by highest $x_j$-degree. This treats the binary cancellation without neglecting the second term. Consequently every exponent of a unit-coefficient monomial in $f$ is divisible by $P$, proving (*).

For the final step, the degree of $H_0$ itself can be much larger than $D$. To avoid a false degree bound let $C=p^{-a}(Q-B)$, so $C=H_0B$. Reduce modulo $p$ and decompose by all exponent residues modulo $P$:
$$
 \bar C(x)=\sum_{0\le r_i<P}x^r C_r(x^P),\qquad
 \bar B(x)=\sum_{0\le r_i<P}x^r B_r(x^P),\qquad
 \bar H_0(x)=H_*(x^P).
$$
Then $C_r=H_* B_r$ for each $r$. Translation invariance and $H_0(0)=0$ give $H_*(v)=0$ for every $v\in\mathbf F_p^d$, since $v^P=v$. Every $C_r$ has degree at most $\lfloor D/P\rfloor<p$ in each variable, because $s\ge e(D)+1$. Each vanishes on the full prime-field grid, so each is identically zero by successive univariate interpolation. This contradicts primitivity of $C$ and proves the decoder.

Sharpness follows by pulling the pair of §3 back along the first coordinate, which is additive. One may add the same faithful linear summand to both representations, for example left multiplication on the unitized algebra. Thus extra independent directions do not improve the worst-case loss, even for faithful actions.

## 5. Missing directions versus loss of digits

For $n\ge3$ the single regular element $h=1+z$ and **all its powers at infinite precision** fail to recover arbitrary degree-two polynomial representations of the unipotent factor. In coordinates $x=x_1,y=x_2$ its first two multiplication laws are $x+x'$ and $y+y'+xx'$. Hence
$$
                   \psi(g)=2y-x^2+x
$$
is additive and $\psi(h^j)=0$ for every integer $j$. The actions $1+\psi(g)E_{12}$ and $1+\psi(g)E_{21}$ are conjugate by the permutation matrix, identical on the entire sampled cyclic subgroup, yet different as polynomials modulo every $p$, including two. Add a common faithful summand if desired. At $p=2$ the distinction between point values and coefficients matters already for this character.

This degree is minimal among actions of total degree bounded in the standard coordinates. Indeed a degree-one action $1+\sum x_i B_i$ has $B_iB_j=B_{i+j}$ for $i+j<n$ and zero otherwise by the group law. Thus $B_i=B_1^i$ and $B_1$ is read from $h$ without loss. A formal one-curve test using the whole polynomial family $1+t z$ is a different observation from powers of $h$.

## 6. Checks and limits

Run the Python 3.9+ replay in the appendix with assertions enabled. It checks 42 integral translation examples, including adversarial lifts of the sampled matrix, signed top coefficients and full divided-difference reconstruction. Independently it computes right-translation invariant scalar polynomials on the nonlinear two-coordinate group modulo $p^s$, with vanishing constant. The first degree with a primitive solution is $p^s$ for the seven tested moduli $2,4,8,16,3,9,5$. The same threshold follows generally from (*) and the grid argument with $B=1$, and is attained by $x_1^{\underline{p^s}}$. It also checks the invisible character.

The sample model fixes a basis and a primitive generator in each indicated direction. It provides no assertion that arithmetic data supply these independent samples, nor that additional observations such as a fixed Frobenius matrix leave sharpness unchanged. Conjugating the lattice action is permitted in the lower bound, whereas identifying actions only up to integral conjugacy would change the question.

## Appendix: executable controls

```python
"""Run with Python 3.9+ and assertions enabled. Integer arithmetic only."""
from math import comb, factorial
from random import Random

rng = Random(10653)


def val(a, p):
    if a == 0:
        return 10**9
    v = 0
    while a % p == 0:
        a //= p
        v += 1
    return v


def loss(d, p):
    assert d > 0
    a = 0
    while p**(a + 1) <= d:
        a += 1
    return a


def eye(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def plus(A, B, c=1):
    return [[x+c*y for x,y in zip(r,s)] for r,s in zip(A,B)]


def mul(A, B):
    C = list(zip(*B))
    return [[sum(x*y for x,y in zip(r,s)) for s in C] for r in A]


def mv(A, p):
    return min(val(x,p) for r in A for x in r)


def falling(t, k):
    y = 1
    for j in range(k):
        y *= t-j
    return y


def coeff(D, j):
    # [t falling j] of the translation matrix acting on falling powers of X
    return [[comb(b,j) if a+j == b else 0 for b in range(D+1)]
            for a in range(D+1)]


def translation(D, t):
    return [[comb(b,a)*falling(t,b-a) if a<=b else 0 for b in range(D+1)]
            for a in range(D+1)]


def conjugate(D, P, c, X):
    G, H = eye(D+1), eye(D+1)
    G[P][P-1], H[P][P-1] = c, -c
    return mul(mul(G,X),H)


def recover(T, D, p, M):
    # Return divided differences with precision M - floor(log_p j).
    B = [eye(len(T)), plus(T,eye(len(T)),-1)]
    for j in range(2,D+1):
        i = p**(loss(j,p)-1) if j == p**loss(j,p) else p**val(j,p)
        k = j-i
        z = comb(j,i)
        u = val(z,p)
        assert max(loss(i,p),loss(k,p))+u == loss(j,p)
        Y = mul(B[i],B[k])
        mod = p**(M-loss(j,p))
        h = pow(z//p**u,-1,mod)
        assert all(y%p**u == 0 for row in Y for y in row)
        B.append([[y//p**u*h % mod for y in row] for row in Y])
    return B


def check_ga():
    trials = 0
    for p,D in [(2,1),(2,2),(2,3),(2,8),(2,11),(2,16),(3,2),
                (3,3),(3,8),(3,9),(3,11),(3,27),(5,5),(5,9)]:
        e = loss(D,p)
        P = p**e
        for N in [1,2,4]:
            c = p**(N-1)
            def twist(A):
                return conjugate(D,P,c,A)
            T = translation(D,1)
            assert mv(plus(twist(T),T,-1),p)==N-1+e
            for t in [-7,-1,0,2,p,11]:
                R = translation(D,t)
                assert mv(plus(twist(R),R,-1),p)>=N-1+e
                assert mul(twist(R),twist(T)) == twist(translation(D,t+1))
            C = coeff(D,P)
            assert plus(twist(C),C,-1)[0][P-1] == -c
            M = N+e
            # deliberately lift the sampled entries to unrelated representatives
            noisy = [[y % (p**M)+p**M*rng.randint(-5,5)
                      for y in row] for row in twist(T)]
            for j, Y in enumerate(recover(noisy,D,p,M)):
                assert mv(plus(Y,twist(coeff(D,j)),-1),p)>=M-loss(max(1,j),p)
            trials += 1
    print("Ga sharpness and recovery:", trials, "cases")


def primitive_kernel(rows,n,p,s):
    # Column operations are invertible over Z/p^s. A primitive kernel
    # vector exists exactly if a column is free after diagonalization.
    mod = p**s
    A = [[x%mod for x in r] for r in rows]
    for i in range(n):
        avail = ((val(A[j][k],p),j,k)
                 for j in range(i,len(A)) for k in range(i,n) if A[j][k])
        hit = min(avail,default=None)
        if hit is None:
            return True
        t,j,k = hit
        A[i],A[j] = A[j],A[i]
        for row in A:
            row[i],row[k] = row[k],row[i]
        inv = pow(A[i][i]//p**t,-1,mod)
        A[i] = [x*inv%mod for x in A[i]]
        for j in range(i+1,len(A)):
            if A[j][i]:
                b = A[j][i]//p**t
                A[j] = [(x-b*y)%mod for x,y in zip(A[j],A[i])]
        # The top row can now be cleared by column operations without
        # changing the lower-right block, so simply ignore it.
    return False


def check_U3():
    # Invariant H(x,y) under right translations by 1+z and 1+z^2
    # modulo p^s. H(0,0)=0. Test the exact primitive degree threshold.
    for p,s in [(2,1),(2,2),(2,3),(2,4),(3,1),(3,2),(5,1)]:
        for D in [p**s-1,p**s]:
            X = [(i,d-i) for d in range(D+1) for i in range(d+1)]
            pos = {a:i for i,a in enumerate(X)}
            K = len(X)
            rows = [[0]*(K-1) for _ in range(2*K)]
            for col,(a,b) in enumerate(X[1:]):
                # (x+1)^a (y+x)^b - x^a y^b
                for i in range(a+1):
                    for j in range(b+1):
                        rows[pos[i+b-j,j]][col] += comb(a,i)*comb(b,j)
                rows[pos[a,b]][col] -= 1
                # x^a (y+1)^b - x^a y^b
                for j in range(b):
                    rows[K+pos[a,j]][col] += comb(b,j)
            assert primitive_kernel(rows,K-1,p,s)==(D>=p**s)
        print("U3 first primitive invariant modulo", p**s, "at degree", p**s)
    # Ghost character invisible on all powers of 1+z.
    g = lambda x,y: 2*y-x*x+x
    for i in range(-15,16):
        assert g(i,i*(i-1)//2)==0
        for j in range(-4,5):
            assert g(i+j,3+7+i*j)==g(i,3)+g(j,7)
    assert g(0,1)==2
    print("single-generator obstruction checked")


if __name__ == "__main__":
    check_ga()
    check_U3()
```
