# Sharp generator loss inside one symmetric power of a Tate curve

Denote the **coefficient** prime by $p$, take a prime power $q$ with $p\nmid q$, and put $K=\mathbf F_q((s))$. All Frobenius exponents below are arithmetic. Let $D\ge p$, $e=\lfloor\log_p D\rfloor$, $P=p^e$, and let $N\ge1$ be the requested coefficient precision.

## Result

Even for a single rational representation
$$
                  V_D=\operatorname{Sym}^D(T_p E_s\otimes\mathbf Q_p)
$$
of the Tate curve of parameter $s$, knowledge of the exact Frobenius matrix and $R(1)$ modulo $p^M$ requires **$M=N+e$ in the worst case** to recover all monomial coefficients of $R(t)$ modulo $p^N$. The class allows arbitrary marked stable lattices on which the inertia action extends to an integral polynomial additive-group action. The construction uses two natural modifications of the standard symmetric-power lattice by inertia invariants. At $M=N+e-1$ their generator matrices agree and their Frobenius matrices coincide exactly. Yet even forgetting the markings, the reduced polynomial actions have different image lengths for their coefficient of $t^P$.

This uses rank $D+1$, with no repeated Frobenius weight and only one Jordan chain over $\mathbf Q_p$. Strictly, that chain is indecomposable and reducible as a representation of the Frobenius and unipotent pair. The top-weight line is stable. The full rational $\mathrm{GL}_2$ symmetric power is irreducible. “Single” here does not assert purity in the sense of Weil weights.

## 1. Kummer origins and the rational representation

By [Tate, A review of non-Archimedean elliptic functions](https://people.math.harvard.edu/~ctm/home/text/others/tate/tate-unif/tate-unif.pdf), Theorem 1 and “Points of finite order”, pp. 18–19, $E_s[p^r]$ has representatives $(a,i)$ with $a^{p^r}=s^i$, modulo $(s^j,p^r j)$. The group operation multiplies the first entries and adds the second ones. This description works in equal characteristic. Choose compatible primitive roots of unity $\zeta_r$ of order $p^r$ in the constants, and compatible $\varpi_r=s^{1/p^r}$ in the tame extension. The classes
$$
 x_r=(\varpi_r,1),\qquad y_r=(\zeta_r,0)
$$
give a compatible basis $x,y$ of the covariant Tate module. Multiplication by $p$ from level $r+1$ to level $r$ sends the first entry to its $p$th power and keeps the integer index when expressed at the new level.

On the tower over the maximal unramified extension, inertia acts by $\varpi_r\mapsto\zeta_r^{t\bmod p^r}\varpi_r$. The map to $\mathbf Z_p$ is onto because $s$ is a uniformizer and the successive Kummer degrees are $p^r$ at level $r$ (Eisenstein over finite unramified extensions). Acting by $q$-power on the constants and fixing the $\varpi_r$ gives a compatible arithmetic Frobenius lift on this tower, which extends to the separable closure. Hence
$$
 \tau_t x=x+t y,\quad \tau_t y=y,\qquad Fx=x,\quad Fy=q y,\qquad
 F\tau_tF^{-1}=\tau_{qt}
$$
on the module. Inertia and this lift topologically generate the image. The lift is not canonical. Replacing $\varpi_r$ by $\zeta_r^h\varpi_r$ changes $x$ to $x+h y$ and the adapted lift to $\tau_{(1-q)h}F$ on the tower. With the old lift, $F(x+hy)=(x+hy)+(q-1)h y$. Our exact common matrix uses the **same adapted lift** on the two inputs.

The [étale Kummer sequence](https://stacks.math.columbia.edu/tag/03PK) gives $H^1(E_{\bar K},\mathbf Z_p(1))\simeq T_p E_s$ by the principal polarization. Indeed geometric global units are divisible and Picard torsion lies in degree zero. Thus $V_D$ is the symmetric power of this twisted cohomology. For untwisted $H^1$ multiply $F$ on the degree-$D$ summand by $q^{-D}$, with no change to inertia or the comparison. Rationally the tensor-power Künneth summand and the usual symmetric idempotent realize the representation in cohomology of a power of the curve with twist. No integral symmetric idempotent is being used.

**Check on the earlier larger example.** The space of polynomials in $x,y$ of total degree $\le P$ is the direct sum of these rational symmetric powers from degree zero through $P$. Its lattice with basis $x^a\binom yb$ for $a+b\le P$ consists of polynomials with integral coefficients in $x$ whenever $y\in\mathbf Z_p$, by Newton interpolation. Substitution $x\mapsto x+t y$ preserves it coefficientwise in $t$, and $y\mapsto q^{\pm1}y$ preserves it as well. It is thus a genuine Galois-stable lattice. It can mix homogeneous degrees. The next construction avoids that mixing altogether.

## 2. An intrinsic lattice modification inside a single chain

Identify $X^j$ with $x^j y^{D-j}$ and put $B=\mathbf Z_p[X]_{\le D}$. This is the usual symmetric-power lattice. The operators are
$$
               R(t)f(X)=f(X+t),\qquad Ff(X)=q^D f(X/q).
$$
On $B$ every monomial is a separate integral weight. In the eigenbasis each entry of a polynomial action satisfying Frobenius covariance sees at most one power of $t$, since the eigenvalue ratio must be $q^i$ for the coefficient of $t^i$. Thus exact split weights already separate coefficients at sample precision $N$.

Change the lattice to
$$
 \Lambda=\{f\in B:(R(1)-1)f\in P B\}
          = \operatorname{preimage}_B((B/PB)^{I_K}).
$$
The second equality uses the primitive inertia generator. The construction is Galois-stable by normality of inertia. More strongly, all coefficient maps of $R(t)$ preserve $\Lambda$ since they preserve $B$ and commute with $R(1)-1$. Thus the algebraic additive action on $\Lambda$ is integral, a stronger property than pointwise stability.

Write $f_j=X^{\underline j}=X(X-1)\cdots(X-j+1)$ and $f_0=1$. The falling polynomials are an integral basis of $B$. Since $(R(1)-1) f_j=j f_{j-1}$ for $j\ge1$, a basis for $\Lambda$ is
$$
             g_0=1,\qquad g_j=p^{e-v_p(j)} f_j\quad(1\le j\le D).
$$
In particular $g_1=PX$ and $g_P=f_P$. The index in $B$ is $p^{eD-v_p(D!)}$. The lattice fails to split integrally under $F$. The rational spectral projection to $q^{D-P}$ sends $g_P$ to $X^P$, outside $\Lambda$ by evaluation of its first difference at zero. The rational eigenvalues are nevertheless all distinct.

The invariants $\Lambda^{I_K}$ are exactly the constants, by the leading term of the first difference in characteristic zero. Since evaluation at zero is integral, write $\Lambda=\mathbf Z_p\oplus\Lambda_+$, $\Lambda_+=\{f:f(0)=0\}$. Both summands are preserved by the chosen $F$. For $0\ne c\in\mathbf Z_p$ set
$$
        \Lambda_c=\Lambda^{I_K}+c\Lambda,\qquad
        \alpha_c:\Lambda\xrightarrow{\sim}\Lambda_c,\quad
        a+g\longmapsto a+c g\qquad(g\in\Lambda_+).
$$
Each $\Lambda_c$ is again stable under Galois and all polynomial coefficient maps. The lattice definition uses only inertia and scaling. The marking uses the Kummer origin via the polynomial model.

## 3. Exact same Frobenius, and an obstruction without markings

On the common marked domain $\Lambda$ the matrix of $F$ is independent of $c$. Directly splitting the translated polynomial into its constant and nonconstant parts gives
$$
        R_c(t)f=\alpha_c^{-1}R(t)\alpha_c f
              = f(X+t)+(c-1)(f(t)-f(0))\,1.
$$
For $c,d\ne0$ distinct this implies
$$
 \begin{aligned}
  v_p(R_c(1)-R_d(1)) &=v_p(c-d)+e,\\
  \min_{j\ge1} v_p([t^j](R_c(t)-R_d(t))) &=v_p(c-d).
 \end{aligned}
$$
The valuation of an endomorphism is its content on the marked lattice. For the first line $f(1)-f(0)$ is divisible by $P$ with equality on $g_1$. For the second, all ordinary coefficients of $f\in\Lambda$ are integral and $[t^P]g_P(t)=1$.

Now take $c=p^{N-1}$ and $d=p^N$. All generator powers agree modulo $p^{N+e-1}$. Yet the operators $A_c=[t^P]R_c(t)$ and $A_d$ differ modulo $p^N$, even up to independent changes of integral basis. Indeed $A_c g_P=c\,1$. On the remaining basis columns the constant entries are $c[t^P]g_j(t)$ and the nonconstant entries are independent of $c$. Clear those constant entries with the $g_P$ column. Up to invertible row and column operations this gives
$$
                     A_c\sim (c)\oplus A_*,
$$
where $A_*$ is identical for every $c$. Thus the image of $A_c$ modulo $p^N$ has length exactly **one greater** than that of $A_d$. In particular the polynomial actions over $\mathbf Z/p^N$ are nonisomorphic, whereas their sampled Galois actions coincide in the displayed markings even modulo the larger precision. This does not distinguish rational isomorphism types. Both rational actions are the original $V_D$.

**Sharp upper bound.** For any integral additive polynomial action $S$ of degree $\le D$, Newton interpolation yields $S(t)=\sum_j U^j t^{\underline j}/j!$ with $U=S(1)-1$. Every $U^j/j!$ is integral by the monic triangular change of basis. For two samples differing modulo $p^M$ by zero, the telescoping sum
$$
          U^j-V^j=\sum_{a+b=j-1} U^a (U-V)V^b
$$
has each term divisible by $p^M a! b!$. The valuation of $j!/(a!b!)$ is at most $\lfloor\log_p j\rfloor$, because each floor difference in Legendre's formula is at most one. This proves sufficiency of $M=N+e$ without Frobenius. The construction attains this bound already inside one chain. At fixed $e$ the choice $D=P$ gives the smallest possible rank $P+1$ for this much loss, since a rational additive action of rank $r$ has degree at most $r-1$ by its nilpotent derivative.

## 4. Holding even the integral lattice fixed

If $p$ is odd or $N>1$, instead take $c=1,\ d=1+p^{N-1}$. Both are units. This is one and the same lattice $\Lambda$ with two integral markings commuting with $F$. The two valuation formulas are unchanged. This proves marked sharpness even for this more restrictive question. Of course these two actions are integrally isomorphic.

There is a real exception for **unit remarking** at $p=2,N=1,D=P=2^e$. In that case the one-digit-short ambiguity cannot occur by remarking a single lattice while keeping $F$ fixed. Here is the obstruction.

Suppose $S'=GSG^{-1}$ for an integral automorphism $G$ commuting with $F$, with the indicated single rational chain, and $S'(1)\equiv S(1)\bmod P$. Since $F$ has simple rational spectrum, $G$ acts by a unit on each eigenline (intersect the line with the lattice). The degree-$P$ coefficient of $S$ maps only the bottom Frobenius weight to the top. Conjugation multiplies it by a ratio of two units, hence leaves it unchanged modulo two.

Put $H(t)=(S'(t)-S(t))S(-t)$. It has $H(0)=0$ and $H(t+1)\equiv H(t)\bmod P$ by the group law. In the falling expansion $H=\sum B_j t^{\underline j}$ this says $P\mid jB_j$. Modulo two only positive multiples of $P$ can occur. Thus every entry of $\bar H$ is divisible by $t^{\underline P}$ and so is every entry of $\overline{S'-S}=\bar H\bar S$. But the latter has degree less than $P$ by the top coefficient argument. It vanishes. This exception concerns the fixed lattice and integral isomorphism requirement at $D=P$. The two distinct modified lattices in §3 still give the full obstruction for $p=2,N=1$.

## 5. Small signed examples and exact replay

* At $p=2,D=2,q=3$ use $(1,2X,X^2-X)$. Frobenius is $\left(\begin{smallmatrix}9&0&0\\0&3&-1\\0&0&1\end{smallmatrix}\right)$ in column convention. The last basis vector goes under $R_c(t)$ to $g_2+t g_1+c(t^2-t)g_0$. For $c=1,2$ the generator difference is $-2E_{01}$ but the quadratic difference is $-E_{02}$. In particular equal point values modulo two do not determine the polynomial.
* At $p=3,D=3,q=2$ use $(1,3X,3X(X-1),X(X-1)(X-2))$. The constant entry in the last column of $R_c(t)$ is $c(t^3-3t^2+2t)$. For $c=1,3$ the generator difference is $-6E_{01}$ while the cubic difference is $-2E_{03}$. The choice $c=1,2$ instead gives two markings of the same lattice and cubic difference $-E_{03}$.

Run the Python 3.9+ replay in the appendix with assertions enabled. It computes the operators directly in the sublattices of the ordinary polynomial lattice, checking integral triangular division, every group-law coefficient, Frobenius covariance, the adapted-lift change, the generator and polynomial contents, and the image lengths by modular Smith elimination. It checks 39 different-lattice pairs and 33 unit remarkings.

## 6. Scope

The lattice $\Lambda$ is the inverse image of an inertia-fixed subgroup of the canonical lattice modulo $p^e$, and $\Lambda_c$ is a second intrinsic lattice modification. Thus these are geometrically specified sublattices of an actual Tate-curve representation. This proof does not identify either with the unmodified integral cohomology of a variety, an integral symmetric summand of a tensor projector, or a prescribed Satake lattice. The usual symmetric and divided Tate lattices in the adapted coordinates have integrally split weights, so exact $F$ separates their coefficients. The loss here comes from the integral lattice geometry rather than from mixing several rational symmetric powers.

## Appendix: executable controls

```python
"""Pure symmetric-power lattice control. Python 3.9+, no packages."""
from math import comb

def valuation(n,p):
    if not n:
        return 10**9
    h = 0
    while n%p == 0:
        h += 1
        n //= p
    return h

def vmat(A,p):
    return min([valuation(v,p) for v in A.values()]+[10**9])

def matrix_sum(*args):
    S = {}
    for A in args:
        for ij,v in A.items():
            S[ij] = S.get(ij,0)+v
    return {ij:v for ij,v in S.items() if v}

def mul(A,B):
    S = {}
    for (i,j),v in A.items():
        for (l,h),w in B.items():
            if j==l:
                S[i,h] = S.get((i,h),0)+v*w
    return {ij:v for ij,v in S.items() if v}

def scale(A,c):
    return {ij:v*c for ij,v in A.items() if v*c}

def diff(A,B):
    return matrix_sum(A,scale(B,-1))

def eye(d):
    return {(i,i):1 for i in range(d)}

def basis(D,p,e,c):
    # Columns of L^I + cL in ordinary polynomials 1,X,...,X^D.
    f = [1]
    cols = [[1]]
    for i in range(1,D+1):
        f = [(f[j-1] if j else 0)-(i-1)*(f[j] if j<i else 0)
             for j in range(i+1)]
        cols.append([a*c*p**(e-valuation(i,p)) for a in f])
    return cols

def matrix(cols,op):
    # Apply a monomial-basis operator and solve triangularly in the lattice.
    A = {}
    for j,col in enumerate(cols):
        f = op(col)
        for i in reversed(range(len(f))):
            b = cols[i]
            v,r = divmod(f[i],b[i])
            assert r==0, "not integral"
            if v:
                A[i,j] = v
                for l,w in enumerate(b):
                    f[l] -= v*w
        assert not any(f)
    return A

def matrices(D,p,e,q,c):
    cols = basis(D,p,e,c)
    F = matrix(cols,lambda f:[q**(D-j)*v for j,v in enumerate(f)])
    R = [matrix(cols,lambda f:[comb(j,k)*f[j] for j in range(k,len(f))])
         for k in range(D+1)]
    assert R[0]==eye(D+1)
    assert all(F[i,i]==q**(D-i) for i in range(D+1))
    for j,B in enumerate(R):
        assert mul(F,B)==scale(mul(B,F),q**j)
        for i,A in enumerate(R):
            assert mul(A,B)==(scale(R[i+j],comb(i+j,i)) if i+j<=D else {})
    T = matrix_sum(*R)
    assert T==matrix(cols,lambda f:[sum(comb(j,i)*f[j] for j in range(i,len(f)))
                                     for i in range(len(f))])
    def ev(t):
        return matrix_sum(*(scale(A,t**i) for i,A in enumerate(R)))
    # Change Kummer origin by h=2. The new lift is tau^((1-q)h) F.
    h = 2
    assert mul(mul(ev(h),F),ev(-h))==mul(ev((1-q)*h),F)
    return F,T,R

def image_length(A,d,p,N):
    # log_p |image modulo p^N|, independently by Smith elimination.
    m = p**N
    M = [[A.get((i,j),0)%m for j in range(d)] for i in range(d)]
    ans = 0
    while M:
        n = len(M)
        b,i,j = min((valuation(M[i][j],p),i,j)
                    for i in range(n) for j in range(n))
        if b>=N:
            break
        ans += N-b
        M[0],M[i] = M[i],M[0]
        for row in M:
            row[0],row[j]=row[j],row[0]
        lead = pow(M[0][0]//p**b,-1,m)
        M = [[(x-(row[0]//p**b)*lead*y)%m
              for x,y in zip(row[1:],M[0][1:])] for row in M[1:]]
    return ans

def run():
    c1=c2=0
    for p,q,D in [(2,3,2),(2,3,3),(2,5,4),(2,3,7),(2,7,8),
                  (3,2,3),(3,4,5),(3,2,9),(3,7,10),(5,2,5),(5,4,7),
                  (2,3,16),(3,2,27)]:
        e = 0
        while p**(e+1)<=D:
            e+=1
        P = p**e
        for N in (1,2,4):
            a,b = p**(N-1),p**N
            F,T,R = matrices(D,p,e,q,a)
            H,U,S = matrices(D,p,e,q,b)
            assert F==H and vmat(diff(T,U),p)==N-1+e
            assert diff(R[P],S[P])[0,P]==a-b
            assert min(vmat(diff(X,Y),p) for X,Y in zip(R,S))==N-1
            x,y = [image_length(A,D+1,p,N) for A in (R[P],S[P])]
            assert x==y+1
            c1+=1
            if N==1 and D==p and p<=3:
                print("p,q,D",p,q,D,"T difference",diff(T,U),
                      "top difference",diff(R[P],S[P]),"image lengths",x,y)
            if p!=2 or N!=1:
                F,T,R = matrices(D,p,e,q,1)
                H,U,S = matrices(D,p,e,q,1+a)
                assert F==H and vmat(diff(T,U),p)==N-1+e
                assert diff(R[P],S[P])[0,P]==-a
                c2+=1
    print(c1,"different-lattice pairs and",c2,"unit-remarking pairs passed")

if __name__=="__main__":
    run()
```
