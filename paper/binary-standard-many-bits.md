# Multiple target bits on the fixed binary Tate lattice

The replay is in the appendix. The starting convention is that of [Binary Frobenius precision on one standard Tate symmetric power](https://github.com/jawest/langlands-atg/blob/main/paper/binary-tate-fixed-lattice-precision.md) (source blob `bc1bd84d9822eae3960ab32418e411712a796772`).

## Statement

Let $L=\mathbb Z_2[z]_{\le d}$ with $d=2^h$, $h\ge1$. Use
$$
 R(t)f(z)=f(z+t),\qquad T=R(1),\qquad F=S_aR(b),\qquad Ff(z)=f(az+b)
$$
for prescribed $a\in\mathbb Z_2^\times$, $b\in\mathbb Z_2$. The two samples are $T$ modulo $2^M$ and $F$ modulo $2^K$ in an unknown common integral basis. Recovery means uniqueness in that marking of every monomial coefficient of $R(t)$ modulo $2^N$. Two markings are compared by $G\in\operatorname{GL}(L)$. Equivalently one asks whether
$$
 [G,T]\in2^M E,\qquad [G,F]\in2^K E
 \quad\Longrightarrow\quad [G,R(t)]\in2^N E[t],
 \qquad E=\operatorname{End}_{\mathbb Z_2}(L)
$$
with $[G,A]=GA-AG$. Multiplication by the basis changes or their inverses preserves divisibility.

**Theorem.** For $N\ge2$ fix $M=N+h-1$. In the diagonal case $b=0$ the least sufficient Frobenius precision is
$$
 \boxed{K_{\min}=M+v_2(a-1).}
$$
At $a=1$ even exact knowledge of the diagonal operator fails. The same formula applies for $b\in(a-1)\mathbb Z_2$, since $R(c)S_aR(-c)$ has offset $(a-1)c$ and $R(c)$ commutes with the target. For $a=3$ this gives $N+2$ for $d=4$ and $N+3$ for $d=8$. For one target bit the published threshold is $v_2(a-1)+1$ at $M=h$ for finite valuation. The unit condition explains the change.

Two further conclusions hold.

* With a common sample precision, the sharp number for $N\ge2$ is $N+h$ for every fixed offset and slope.
* At slope $3$ and $d=4,8$, **odd** offsets give $K_{\min}=M+2$, by the exact all-$N$ certificates below. A Smith formula handles general fixed offsets. In particular the offset cannot always be discarded at unequal precisions.

These are statements about the marked polynomial lattice. No change of Galois lattice or geometric comparison is used.

## 1. An upper bound by parity and polynomial translation

Suppose $b=0$, $s=v_2(a-1)<\infty$, $K=M+s$. In the monomial basis $[G,S_a]_{ij}=(a^j-a^i)G_{ij}$. For odd $j-i$ the difference of powers has valuation exactly $s$, by factoring out a unit and $a-1$ with an odd geometric sum. Thus $G$ preserves parity modulo $2^M$.

Here is an elementary polynomial fact. Suppose $f\in\mathbb Z_2[t]$ is periodic under $t\mapsto t+1$ as a polynomial modulo $2^M$, and all its surviving exponents have the same parity. Write $c_j=[t^j]f$. Then
$$
  j c_j\equiv0\pmod {2^M}\quad (j\ge1).
$$
For odd parity the polynomial vanishes modulo $2^M$, since its largest surviving exponent $j$ gives the nonzero coefficient $j c_j$ in the first difference at $t^{j-1}$. For even parity descend through the positive even $j$. In the difference at $t^{j-1}$ one obtains $j c_j$ plus terms $\binom{k}{j-1} c_k$ with even $k>j$. Each is a multiple over $\mathbb Z_2$ of $k c_k$ since $j-1$ is odd and $\binom{k}{j-1}=k\binom{k-1}{j-2}/(j-1)$. This proves the fact by descending induction.

Apply it entry by entry to
$$
 H(t)=R(t)G R(-t)-G.
$$
The difference $H(t+1)-H(t)$ is $R(t)(TGT^{-1}-G)R(-t)$ and vanishes modulo $2^M$. The $(i,j)$ entry has only exponents of parity $j-i$ modulo $2^M$, by the monomial matrix entries of $R(t)$ and parity preservation of $G$. Since $H(0)=0$ and $v_2(j)\le h-1$ for $1\le j<d$, the polynomial $H(t)$ is divisible by $t^d$ modulo $2^N$. So is
$$
 H(t)R(t)=R(t)G-GR(t).
$$
This last polynomial has degree at most $d$ and vanishes at $t=1$ modulo $2^N$ by the translation sample. It must vanish identically there. The proof works even for endomorphisms $G$.

## 2. Sharp integral witness

Put $f_j=z^{\underline j}$, the falling factorial, and let $P=f_d f_d^*$ project onto the top of this integral monic basis. Take
$$
 G=I+2^{N-1}P.
$$
It is invertible for $N\ge2$ and has determinant $1+2^{N-1}$. At $N=1$ the determinant would be $2$. Since $(T-I)f_j=j f_{j-1}$, one has $[P,T]=-d f_{d-1} f_d^*$. Also $B_d=[t^d]R(t)=f_0 f_d^*$ and $[P,B_d]=-B_d$. Thus $[G,T]$ has content valuation exactly $M$ and $[G,B_d]$ exactly $N-1$.

For finite $s$ we claim that the coefficient content of
$$
 f_d(az)-a^d f_d(z)
$$
has valuation exactly $s+h-1$. The $z^{d-1}$ coefficient equals $\binom d2 a^{d-1}(a-1)$, giving the upper estimate. For the reverse use the falling-factorial binomial identity at $u=(a-1)z$,
$$
 f_d(z+u)-f_d(z)=\sum_{j=1}^d\binom dj f_{d-j}(z)f_j(u).
$$
This identity follows from the ordinary Vandermonde identity after dividing by $d!$. Now $\binom dj$ has valuation at least $h-v_2(j)$. In $f_j(u)$ the first factor contributes $s$, and every remaining even shift contributes at least one, giving $s+\lfloor(j-1)/2\rfloor\ge s+v_2(j)-1$. Finally $a^d-1$ has valuation at least $s+h$ by repeated squaring. This proves the claim. For example, $f_4(3z)-81f_4(z)=324z^3-792z^2+468z$.

The only nonzero possible column of $[P,S_a]$ in the falling basis is the negative of this difference on $f_d$. Consequently $[G,S_a]$ has valuation exactly $M+s-1$, giving failure all the way up to the preceding bit. For $a=1$ it is identically zero.

## 3. Translation alone and a Smith formula for every fixed offset

We record the translation estimate to justify linearizing the unit condition. If $[X,T]$ is divisible by $2^M$, then $[X,R(t)]$ is divisible coefficientwise by $2^{M-h}$ for $M\ge h$. Indeed, with $\Delta=T-I$,
$$
 R(t)=\sum_{\ell=0}^d f_\ell(t)\Delta^\ell/\ell!,
 \qquad [X,\Delta^\ell]=\sum_{u+v=\ell-1}\Delta^u[X,\Delta]\Delta^v .
$$
The first formula holds on all nonnegative integral $t$ by the binomial theorem, hence as polynomials. The falling basis gives $\Delta^u\in u! E$. By Legendre's formula the valuation of $\ell!/(u!v!)$ is at most $\lfloor\log_2 \ell\rfloor$, since each difference of floors is at most one for $\ell=u+v+1$.

At equal precision $M$ the affine factor $R(b)$ can be canceled since it is a limit of nonnegative powers of $T$. The diagonal witness therefore gives failure for any $b$ at common precision $M=N+h-1$. Translation alone succeeds at $M+1$ by the estimate.

For unequal precisions and arbitrary $b$, put
$$
 \mathcal L_M=\{X\in E:[X,T]\in2^M E\}.
$$
Compute Smith bases for $\mathcal L_M\to E,\ X\mapsto [X,F]$, with domain basis $X_i$ and elementary valuations $\lambda_i$ (zero images get $\infty$). This uses finite matrices. For the domain one can first take Smith coordinates of $X\mapsto[X,T]$ and scale each domain vector of valuation $\mu$ by $2^{\max(0,M-\mu)}$. Mark an index $i$ precisely when $[X_i,R(t)]$ has some coefficient of valuation $N-1$. By the translation estimate this is the smallest possible valuation. Then
$$
 \boxed{K_{\min}=1+\max_{i\ \mathrm{marked}}\lambda_i.}
$$
An empty marked set would mean $K_{\min}=0$. In this setting $2^{N-1}P$ shows it is nonempty. An infinite marked valuation means no precision works, even exact $F$.

Indeed, in Smith coordinates coefficients at indices $\lambda_i<K$ must be even. If all marked indices have this property, recovery follows. Otherwise $X_i$ itself witnesses linear failure. To obtain an actual unit, every $X\in\mathcal L_M$ commutes modulo two with the full polynomial $R(t)$ because $N\ge2$. In $\mathbb F_2[z]_{\le d}$ it preserves each degree filtration step, since the degree in $t$ of $R(t)g$ equals the degree of a nonzero $g$. Comparing the $t^j$ terms on $z^j$ shows every diagonal entry equals the scalar on $1$. Thus either $X_i$ or $I+X_i$ is invertible, and their commutators agree. This proves sharpness without an assumption of surjectivity from units.

For a nonremovable example with no finite answer, take $a=-1$ and odd $b$. Use the top projection in the shifted basis $f_j(z+c)$, $c=(d-1-b)/2$. The reflection $z\mapsto b-z$ fixes the monic top polynomial by reversing the roots, and preserves lower degrees. The same unit witness now commutes with $F$ exactly.

## 4. Exact affine controls at slope three

For odd $b$, translation conjugacy reduces to $b=1$. For $d=4,8$ the answer is $K=M+2$, one bit above the diagonal answer. The following finite proof is implemented in the companion Python script using exact rational elimination. No bound on $N$ is used.

Let $C_A$ be the row matrix sending the entries of $X$ in row-major order to the entries of $[X,A]$. Work in the monomial basis indexed from zero. The matrices are $T_{ij}=\binom ji$, $F_{ij}=\binom ji 3^i$ for $i\le j$ and zero below, and $(B_k)_{ij}=\binom jk$ if $i=j-k$, zero otherwise. The checked row containment over $\mathbb Z_{(2)}$ is
$$
 \operatorname{rows}(2^{h+1}C_{B_k})\ \subseteq\
 \operatorname{span}_{\mathbb Z_{(2)}}\operatorname{rows}
 \begin{pmatrix}4C_T\\ C_F\end{pmatrix},\qquad 1\le k\le d .
$$
At $K=M+2$ the right side vanishes on the unknown change modulo $2^K$ and $K-(h+1)=N$. The replay takes a pivot of minimum valuation in the remaining source and subtracts rational multiples of that row from the remaining sources and targets, checking each denominator is odd. Every target ends at zero. There are respectively 24 and 80 pivots and 70 and 444 nonzero input target rows.

For failure at $K=M+1$, use $G=I+2^{N-1}X$ with the following rows in ordinary monomial coordinates.

```
d = 4
7 2 0 0 0
6 3 0 0 0
2 6 1 0 7
0 2 2 1 0
0 0 0 0 0

d = 8
15 0 6 8 12 12 12 0 0
8 15 8 14 4 0 0 0 4
8 0 9 12 4 0 8 0 6
8 0 4 1 4 0 8 0 8
8 8 2 0 3 8 8 0 15
8 0 8 10 12 15 0 0 0
8 0 8 4 0 8 13 0 2
0 8 8 8 8 0 0 1 12
0 0 0 0 0 0 0 0 0
```

Independent multiplication gives $[X,T]\in2^h E$, $[X,F]$ of valuation $h+1$, and $[X,B_d]$ of valuation zero. The scaled change is the identity modulo two, and supplies the required witness for every $N\ge2$.

Run the appendix with Python 3.9+ and assertions enabled. It also verifies the diagonal row certificates at $d=2,4,8$ and slopes $-1,3,5,9$, and checks the lower examples and reflection through $d=32$. The affine calculation in this section makes no extrapolation to larger degrees.


## Appendix: executable checks

```python
#!/usr/bin/env python3
"""Fixed binary Tate polynomial lattice: exact commutator and containment checks."""
from math import comb

def val(x):
    return (x & -x).bit_length()-1 if x else float("inf")

def affine(d,a,b):
    return [[comb(j,i)*a**i*b**(j-i) if j>=i else 0 for j in range(d+1)]
            for i in range(d+1)]

def coef(d,k):
    return [[comb(j,k) if j==i+k else 0 for j in range(d+1)]
            for i in range(d+1)]

def rows(A):
    # One row per output entry of X A - A X, variables X_{ij}, row major.
    n=len(A)
    for i in range(n):
        for j in range(n):
            r=[0]*(n*n)
            for l in range(n):
                r[n*i+l]+=A[l][j]
                r[n*l+j]-=A[i][l]
            if any(r):
                yield r


from fractions import Fraction

def v(x):
    return val(x.numerator)-val(x.denominator)

def prove_upper(h,a,b,jump):
    """Proof by row containment over Z_(2), with K=M+jump for ALL N."""
    d=2**h
    source=[[Fraction(x*scale) for x in r]
            for A,scale in [(affine(d,1,1),2**jump),(affine(d,a,b),1)]
            for r in rows(A)]
    targets=[[Fraction(x*2**(h+jump-1)) for x in r]
             for k in range(1,d+1) for r in rows(coef(d,k))]
    nrows=len(targets)
    # Pivot row is always unscaled. Subtract its integral-local multiples
    # from all remaining rows and targets. No precision truncations.
    count=0
    while source:
        best=float("inf")
        for i,r in enumerate(source):
            for k,x in enumerate(r):
                if x and v(x)<best:
                    best=v(x)
                    ii,jj=i,k
                    if not best: break
            if not best: break
        if best==float("inf"): break
        pivot=source.pop(ii)
        nz=[(k,x) for k,x in enumerate(pivot) if x]
        count+=1
        for group in source,targets:
            for r in group:
                if not r[jj]:continue
                c=r[jj]/pivot[jj]
                assert c.denominator%2==1
                for k,x in nz:r[k]-=c*x
    assert not any(map(any,targets))
    print("upper d,a,b,K-M,pivots,targets:",d,a,b,jump,count,nrows)

def comm(X,A):
    # Independent matrix multiplication for lower witnesses
    n=len(A)
    return [[sum(X[i][l]*A[l][j]-A[i][l]*X[l][j] for l in range(n))
             for j in range(n)] for i in range(n)]

def content(A):
    return min(val(x) for r in A for x in r)

def top(d,c=0):
    f=[1]
    for i in range(d):
        f=[x*(c-i)+y for x,y in zip(f+[0],[0]+f)]
    return [[0]*d+[x] for x in f]

def lower(h,a,b,X,jump):
    d=2**h
    assert len(X)==d+1 and all(len(r)==d+1 for r in X)
    assert content(comm(X,affine(d,1,1)))>=h
    assert content(comm(X,affine(d,a,b)))==h+jump-1
    assert content(comm(X,coef(d,d)))==0
    # Realize I+2^(N-1)X. Reduction is identity as required for N>=2.
    for N in (2,3,8):
        G=[[int(i==j)+(x<<(N-1)) for j,x in enumerate(r)]
           for i,r in enumerate(X)]
        assert all(x%2==int(i==j) for i,r in enumerate(G) for j,x in enumerate(r))
        assert content(comm(G,affine(d,1,1)))>=N+h-1
        assert content(comm(G,affine(d,a,b)))==N+h-2+jump
        assert content(comm(G,coef(d,d)))==N-1

X4=[[7,2,0,0,0],
    [6,3,0,0,0],
    [2,6,1,0,7],
    [0,2,2,1,0],
    [0,0,0,0,0]]
X8=[[15,0,6,8,12,12,12,0,0],
    [8,15,8,14,4,0,0,0,4],
    [8,0,9,12,4,0,8,0,6],
    [8,0,4,1,4,0,8,0,8],
    [8,8,2,0,3,8,8,0,15],
    [8,0,8,10,12,15,0,0,0],
    [8,0,8,4,0,8,13,0,2],
    [0,8,8,8,8,0,0,1,12],
    [0,0,0,0,0,0,0,0,0]]

if __name__=="__main__":
    if not __debug__: raise RuntimeError("Use python3 without -O")
    for h,X in ((2,X4),(3,X8)):
        lower(h,3,1,X,2)
        prove_upper(h,3,1,2)
    for h in (1,2,3):
        for a in (-1,3,5,9):
            prove_upper(h,a,0,val(a-1))
    for h in range(1,6):
        d=2**h
        E=top(d)
        for a in (-9,-3,-1,3,5,7,9,17):
            lower(h,a,0,E,val(a-1))
            assert comm(E,affine(d,a,0))[d-1][d]==-comb(d,2)*a**(d-1)*(a-1)
        for b in (-3,-1,1,3):
            lower(h,-1,b,top(d,(d-1-b)//2),float("inf"))
    print("OK: all-N row certificates, invertible witnesses, reflection controls")

```
