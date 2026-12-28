# Binary Tate precision at nonremovable offsets

We use the [fixed standard polynomial lattice](https://github.com/jawest/langlands-atg/blob/main/paper/binary-tate-fixed-lattice-precision.md). A short commutator identity makes the higher-degree proof independent of weight separation. Degree two has its own answer, including a failure with exact Frobenius.

## Result

Let $L=\mathbb Z_2[z]_{\le d}$, $d=2^h$, $h\ge1$, $N\ge2$, $M=N+h-1$. For prescribed $a\in\mathbb Z_2^\times$ and $b\in\mathbb Z_2$ write
$$
 R(x)f(z)=f(z+x),\qquad T=R(1),\qquad Ff(z)=f(az+b).
$$
The observer sees $T\bmod2^M$ and $F\bmod2^K$ in the same unknown integral basis, and wants every coefficient of $R(x)\bmod2^N$ in that marking. Write
$$
 s=v_2(a-1),\quad t=v_2(b),\quad r=v_2(a+1),\quad v_2(0)=\infty.
$$
Assume $t<s$, exactly the condition that translation cannot remove $b$.

**For $h\ge2$ the exact answer is**
$$
 \boxed{K_{\min}=M+\max(t,r).}
$$
An infinite answer means even exact knowledge of $F$ fails. In particular, for $a\equiv1\pmod4$ the answer is $M+\max(t,1)$. Thus odd offsets cost precisely one more bit than $M$, independently of $s$, and offsets of valuation one give the same answer. At $a=5$ both nonremovable depths $0,1$ cost one bit. At $a=9$ the depths $0,1,2$ cost $1,1,2$ bits respectively. For $a\equiv3\pmod4$ the only nonremovable depth is zero and this reproves the earlier $M+r$ result.

**Degree two, $a\equiv1\pmod4$.** Set $h=1$ so $M=N$, and $\lambda=s-t$. For $t=0$ one still has $K_{\min}=N+1$. For $t\ge1$,
$$
 K_{\min}=
 \begin{cases}
 N+t & \lambda\ge N,\\
 N+t+1 & 2\le\lambda<N,\ \text{or }\lambda=1,\ N=2,\\
 \infty & \lambda=1,\ N\ge3.
 \end{cases}
$$
The translation-only slope $a=1$ is included with $\lambda=\infty$ for nonzero $b$. **Degree two, $a\equiv3\pmod4$.** Every nonremovable offset is odd. If $a\ne-1$ and $N=2$, the exact bound is $K_{\min}=2+r$. If $N\ge3$ or $a=-1$, even exact $F$ fails. No claim is needed in degree one, where the primitive translation gives its sole nonconstant coefficient directly.

## 1. A derivative criterion for all higher degrees

Use $[X,Y]=XY-YX$, $E=\operatorname{End}_{\mathbb Z_2}(L)$, $D=\partial_z$ and $Z=zD$. Comparing two markings by $G\in\operatorname{GL}(L)$ amounts to testing whether
$$
 [G,T]\in2^M E,\qquad [G,F]\in2^K E
 \quad\Longrightarrow\quad [G,R(x)]\in2^N E[x].
$$
Indeed multiplication by integral changes of basis or their inverses preserves each congruence.

**Lemma.** Suppose $h\ge2$, $c\in 2\mathbb Z_2$ and $X$ is a rational endomorphism over $\mathbb Q_2$ satisfying
$$
 [X,T]\in dE,\qquad [X,D+cZ]\in dE.
$$
Then $[X,R(x)]\in2E[x]$.

**Proof.** First $[X,D]\in(d/2)E$. In the monic integral falling-factorial basis $\Delta=T-I$ sends $z^{\underline j}$ to $j z^{\underline{j-1}}$, so $\Delta^u\in u! E$. The finite logarithm
$$
 D=\log T=\sum_{j=1}^d(-1)^{j-1}\Delta^j/j
$$
follows from $T=\exp D$ over $\mathbb Q_2$. Each term of $[X,\Delta^j]$ is $\Delta^u[X,\Delta]\Delta^v$ for $u+v=j-1$. Here $v_2(u!v!)\ge v_2(j)-1$. For even $j$ indeed $\lfloor u/2\rfloor+\lfloor v/2\rfloor=j/2-1\ge v_2(j)-1$, and for odd $j$ there is nothing to prove.

Put $H(x)=R(x)X R(-x)-X=\sum H_j x^j$. We have $H_0=0$ and
$$
 H'=R(x)[D,X]R(-x)\in (d/2)E[x].
$$
Thus every **odd** $H_j$ lies in $(d/2)E$. To control even indices, conjugate the second hypothesis by $R(x)$, using $R(x)(D+cZ)R(-x)=D+cZ+cxD$. Since $[X+H,D]=-H'$, subtracting the original congruence gives
$$
 (1+cx)H'\equiv -[X,D]+c[H,Z]\pmod{dE[x]}.
$$
Here the sign of the constant term also follows by evaluating at zero. In degree $j-1$ for even $j\ge2$ this reads
$$
 jH_j\equiv c\bigl([H_{j-1},Z]-(j-1)H_{j-1}\bigr)\equiv0\pmod{dE},
$$
because $c$ is even and $j-1$ is odd. Hence $H_j\in2E$ for every positive even $j<d$. The odd terms are even as $h\ge2$.

Now $H(x)R(x)=R(x)X-XR(x)$ has degree at most $d$ and every coefficient below $d$ is even. Its value at $x=1$ is in $dE$, so the highest coefficient is even as well. This proves the lemma. The last step uses the degree bound on the product, without assuming it for $H$.

## 2. Extracting the derivative from Frobenius

Put $c=(a-1)/b$ and $A=D+cZ$. Nonremovability implies $c\in2\mathbb Z_2$. Take $X=2^{1-N}G$, so that $[X,T]\in dE$ and at the proposed threshold $[X,F]\in 2^{\max(t,r)}dE$. Suppose first $a\ne\pm1$.

* If $t\ge1$ then $s>t$, $r=1$ and $F-I\in 2^t E$. In the rational basis $(z+1/c)^i$ the operators $A,F$ have eigenvalues $ci,a^i$. Thus $\log F=(\log a/c)A$, where $v_2(\log a/c)=s-(s-t)=t$.
* If $t=0$ use $F^2$ instead. It substitutes $a^2z+(a+1)b$, so $F^2-I\in2^r E$. The same rational basis gives $\log(F^2)=(\log(a^2)/c)A$, with scalar valuation $s+r-s=r$.

In either case write the operator being logged as $I+U$ and $j=\max(t,r)\ge1$. We have $U\in 2^j E$ and $[X,U]\in2^j dE$ in the **original** lattice. Then $[X,U^k]/k\in(2^{j(k-1)}/k)2^j dE$, so the logarithmic commutator converges in $2^j dE$. This works also at $j=1$. The scalar valuation formulas above use $v_2(\log y)=v_2(y-1)$ for $y\in1+4\mathbb Z_2$, obtained from the first term of the logarithm. Dividing gives $[X,A]\in dE$ exactly as required.

For $a=1$ use $\log R(b)=bD$ when $t\ge1$ and $\log R(2b)=2bD$ when $t=0$, with the same divisibilities. The lemma proves the upper bound. The case $a=-1$ is settled below.

The fixed point for $a\ne1$ has valuation $t-s<0$. Its role is to make the normalized logarithmic vector field $(1+cz)\partial_z$ have even $c$. There is no need to divide by differences of individual weights. For the polynomial convention here, $F R(x)F^{-1}=R(x/a)$. A prescribed arithmetic conjugation exponent $q$ corresponds to $a=q^{-1}$ and preserves the valuations of $q\pm1$. No particular offset class is inferred for a geometric Frobenius lift.

## 3. Matching unit witnesses

Let $m=d/2$, $\ell=[z^d]$, and $P=g\ell$ for a monic degree-$d$ polynomial $g$. The integral marking $G=I+2^{N-1}P$ has determinant $1+2^{N-1}$, a unit. We have $[P,T]=(g-Tg)\ell$, $[P,F]=(a^dg-Fg)\ell$ and $[P,[x^d]R(x)]=-1\ell$.

For $t=0$ take $u=z(z-b)$ and $g=u^m$. Then
$$
 Tu=u+2z+1-b,\qquad Fu=a^2u+ab(a+1)z.
$$
For $t\ge1$ take $u=z(z-1)$ and $g=u^m$. Then
$$
 Tu=u+2z,\qquad Fu=a^2u+a(2b+a-1)z+b(b-1).
$$
The Frobenius correction in the second case has constant coefficient of valuation $t$ and linear coefficient divisible by $2^{t+1}$.

For unit $\alpha$ and affine $w$ with content valuation $j\ge1$, every term of positive index $k$ in $(\alpha u+w)^m-(\alpha u)^m$ has valuation at least $h-1-v_2(k)+kj\ge h-1+j$. The leading correction in $Tg$ has valuation exactly $h$ at $z^{d-1}$. In $Fg-a^dg$ the valuation is exactly $h-1+\max(t,r)$. For odd $b$ use the $z^{d-1}$ coefficient. For even $b$ use $z^{d-2}$, where the linear part of $w$ in the first term costs an extra bit, the second term can contribute only via its squared linear part at strictly higher valuation, and all further terms have lower degree. At $a=-1$ the first quadratic is fixed exactly.

Consequently $G$ meets translation precision $M$ and Frobenius precision $M+\max(t,r)-1$ but changes the desired top coefficient modulo $2^N$. This also gives the basic lower bounds in degree two.

## 4. The degree-two exception for $a\equiv1\bmod4$

Now $d=2$, $M=N$, $c=(a-1)/b$, $\lambda=v_2(c)\ge1$. Write
$$
 G=\begin{pmatrix}x&y&z\\u&v&w\\p&q&l\end{pmatrix}.
$$
In this section $q$ denotes a matrix entry. From $[G,T]\equiv0\bmod2^N$ we obtain
$$
 p,u\equiv0,\qquad v\equiv x-q,\quad l=x+\delta,\quad
 w\equiv 2y-\delta,\quad 2q\equiv2\delta\equiv0\pmod{2^N}.
$$
These relations also suffice for translation congruence by multiplication. Since the top coefficient of $R$ is $1\ell$, full recovery is equivalent to $q\equiv\delta\equiv0\bmod2^N$. Indeed the remaining linear coefficient is determined by $T$.

Use $B=(F-I)/b$,
$$
 B=\begin{pmatrix}0&1&b\\0&c&2a\\0&0&(a+1)c\end{pmatrix}.
$$
At $K=N+t$ we know $[G,B]\equiv0\bmod2^N$. Its positions $(0,1),(0,2)$ reduce to
$$
 (1-b)q+cy\equiv0,\qquad (1-b)\delta+2(a-1)y+(a+1)cz\equiv0\pmod{2^N}.
$$
For $t\ge1$ and $\lambda\ge N$ these force both required vanishings. For $t\ge1$ and $\lambda<N$ there is an actual counterexample at this precision. With $Q=2^{N-1}$ take
$$
 y=(b-1)Q/c,\qquad
 G=\begin{pmatrix}1&y&0\\0&1-Q&2y\\0&Q&1\end{pmatrix}.
$$
The entries are integral and the determinant $1-Q-2yQ$ is odd. Both displayed congruences hold, and the remaining nontrivial entries of $[G,B]$ are multiples of $2Q$, $2cy$ or $cQ$. But $q=Q$.

At $K=N+t+1$ work first modulo $2^{N+1}$. Positions $(2,1),(0,0),(1,1)$ of $[G,B]$ give
$$
 p\equiv acq,\qquad u\equiv-bp,\qquad u\equiv2a q .
$$
As $bc=a-1$ is divisible by four and $2q\equiv0\bmod2^N$, this gives $u\equiv0\bmod2^{N+1}$ and $q\equiv0\bmod2^N$. Returning to $(0,1)$ yields $cy\equiv0\bmod2^N$. Position $(1,2)$ is $bu+2a(v-l)+acw$, hence
$$
 (2+c)\delta\equiv0\pmod{2^{N+1}}.
$$
If $\lambda\ge2$ this finishes the proof, including all odd offsets in this slope class. When $\lambda=1$ and $N=2$, $t\ge1$ and the earlier $(0,2)$ congruence directly gives $\delta\equiv0\bmod4$.

Finally let $\lambda=1$ and $N\ge3$. With $Q=2^{N-1}$ set
$$
 G=I+Q(z+1/c)^2\ell.
$$
The denominator of the square costs two bits, covered by $Q$. This marking has determinant $1+Q$ and commutes exactly with $F$ since the square has weight $a^2$. Its translation difference is controlled by $Q(2z+1+2/c)$, divisible by $2^N$ since $2/c$ is odd. Yet $[G,1\ell]=-Q\,1\ell$. Thus exact Frobenius cannot rescue this case.

## 5. Degree two at the remaining slopes

If $a\equiv3\pmod4$ then $s=1$, so nonremovability gives odd $b$ and $\lambda=1$. For $N\ge3$ the shifted-square witness in §4 applies unchanged, including $a=-1$. For $a=-1$, the reflection witness $z(z-b)$ in §3 also settles $N=2$.

Let $N=2$, $a\ne-1$, and $K=2+r$. The same logarithm of $F^2$ as in §2 gives $[G,D+cZ]\in4E$. Independently $F R(-b)$ and $T$ give the diagonal commutator equation $(a^j-a^i)G_{ij}\in4\mathbb Z_2$; at $(0,1)$ this makes $y$ even. Use the degree-two translation relations of §4. The entries $(0,1)$ and $(0,2)$ of $[G,D+cZ]$ then give $q+cy\equiv0$ and $\delta+2cz\equiv0\pmod4$, respectively. As $v_2(c)=1$, both $q,\delta$ vanish modulo four. The lower example in §3 supplies failure at $K=1+r$ for an actual invertible marking. This closes the last degree-two slope class. An independent modular row check confirmed the threshold for $a=3,7,11,15,31$ and both $b=1,3$.

## Independent replay

Run the appendix using Python 3.9+ and assertions enabled. It uses only the standard library. It multiplies the actual markings, checks integrality and invertibility, and separately tests the linear equations on all endomorphisms. For $K=M+j$ the target rows $2^{K-N}[G,1\ell]$ are reduced against the source rows $2^j[G,T]$ and $[G,F]$ modulo $2^K$. A pivot normalized to $2^v$ carries the extra annihilator relation given by $2^{K-v}$ times its row to the next variables. This preserves exactly the span of source combinations with that coordinate zero.

The checks cover 396 degree-two cases, 54 higher-degree cases at $d=4,8,16$ and slopes $5,9,17$, and 28 additional witness tests through $d=32$. Each finite threshold is tested one bit below and at the asserted value in the row checks. In infinite cases the script checks failure at one large finite precision and verifies exact commutation of the actual witness. The all-degree statements follow from the proof.


## Appendix: executable checks

```python
#!/usr/bin/env python3
"""Odd-offset binary Tate threshold. Standard library only, Python 3.9+."""
from math import comb

def val(x):
    return (x & -x).bit_length()-1 if x else float("inf")

def affine(d,a,b):
    return [[comb(j,i)*a**i*b**(j-i) if j>=i else 0 for j in range(d+1)]
            for i in range(d+1)]

def coef(d,k):
    return [[comb(j,k) if j==i+k else 0 for j in range(d+1)]
            for i in range(d+1)]


def check_rows(h,N,bonus,a,b):
    # Test ALL endomorphisms at fixed target precision, top coefficient.
    d=1<<h
    n=d+1
    K=N+h-1+bonus
    mod=1<<K
    variables=sorted(((i,j) for i in range(n) for j in range(n)),key=lambda ij:ij[0]-ij[1])
    idx={ij:k for k,ij in enumerate(variables)}
    def row(A,i,j,scale):
        r={}
        for l in range(n):
            if A[l][j]: r[idx[i,l]]=r.get(idx[i,l],0)+scale*A[l][j]
            if A[i][l]:
                z=idx[l,j]
                r[z]=r.get(z,0)-scale*A[i][l]
        return {k:v%mod for k,v in r.items() if v%mod}
    def enqueue(buckets,r):
        if r: buckets[min(r)].append(r)
    sources=[[] for _ in variables]
    targets=[[] for _ in variables]
    for A,scale,buckets in [(affine(d,1,1),1<<bonus,sources),
                            (affine(d,a,b),1,sources),(coef(d,d),1<<(K-N),targets)]:
        for i,j in variables:
            enqueue(buckets,row(A,i,j,scale))
    for k,(S,Y) in enumerate(zip(sources,targets)):
        if not S:
            if Y: return False
            continue
        i=min(range(len(S)),key=lambda j:(val(S[j][k]),len(S[j])))
        P=S.pop(i)
        v=val(P[k])
        u=pow(P[k]>>v,-1,mod)
        tail=[(l,x*u%mod) for l,x in P.items() if l!=k]
        # The pivot annihilator gives a further source relation.
        if v: enqueue(sources,{l:y for l,x in tail if (y:=x*(mod>>v)%mod)})
        for rows,buckets in ((S,sources),(Y,targets)):
            for r in rows:
                c=r.pop(k)
                if c%(1<<v): return False
                c >>= v
                for l,x in tail:
                    z=(r.get(l,0)-x*c)%mod
                    if z: r[l]=z
                    else: r.pop(l,None)
                enqueue(buckets,r)
            rows.clear()
    return True


from fractions import Fraction as Q
INF=float("inf")

def v(x):
    return val(x.numerator)-val(x.denominator)

def bonus(h,N,a,b):
    t=val(b)
    L=val(a-1)-t
    assert a%4==1 and L>0 and N>=2
    if h>=2 or not t:
        return max(t,1)
    if L==1 and N>=3:
        return INF
    return t+int(L<N)

def witness(h,N,a,b):
    d=1<<h
    r=d//2
    D=1<<(N-1)
    j=bonus(h,N,a,b)
    t=val(b)
    def projection(g):
        return [[int(i==k)+(D*g[i] if k==d else 0)
                 for k in range(d+1)] for i in range(d+1)]
    if j==INF:
        w=Q(b,a-1)
        return projection([w*w,2*w,1])
    if h==1 and t>0 and j==t+1:
        y=Q((b-1)*D*b,a-1)
        return [[1,y,0],[0,1-D,2*y],[0,D,1]]
    return projection([0]*r+[comb(r,i)*(-1)**(r-i) for i in range(r+1)])

def commval(X,A):
    n=len(X)
    return min(v(sum(X[i][k]*A[k][l]-A[i][k]*X[k][l] for k in range(n)))
               for i in range(n) for l in range(n))

def check(h,N,a,b,rows=False):
    j=bonus(h,N,a,b)
    d=1<<h
    M=N+h-1
    X=witness(h,N,a,b)
    assert all(v(x)>=0 for row in X for x in row)
    # For d=2 check determinant even when some off-diagonal entries are units.
    if h==1:
        (x,y,z),(u,V,w),(p,q,r)=X
        assert v(x*(V*r-q*w)-y*(u*r-p*w)+z*(u*q-V*p))==0
    else:
        assert all(v(x-int(i==l))>=1 for i,row in enumerate(X) for l,x in enumerate(row))
    assert commval(X,affine(d,1,1))>=M
    assert commval(X,affine(d,a,b))==M+j-1,(h,N,a,b,j)
    assert commval(X,coef(d,d))==N-1
    if rows:
        if j==INF:
            assert not check_rows(h,N,12+val(b),a,b)
        else:
            assert not check_rows(h,N,j-1,a,b)
            assert check_rows(h,N,j,a,b),(h,N,a,b,j)

if __name__=="__main__":
    if not __debug__: raise RuntimeError("Use python3 without -O")
    count=0
    for a in (1,5,9,13,17,33,65,-7,-3):
        for t in range(min(6,val(a-1))):
            for u in (1,-3):
                for N in range(2,8):
                    check(1,N,a,u*2**t,True)
                    count+=1
    print("Degree-two checks:",count,flush=True)
    count=0
    for h in (2,3,4):
        for a in (5,9,17):
            for t in range(val(a-1)):
                for N in (2,5):
                    check(h,N,a,2**t,True)
                    count+=1
        print("Through degree",2**h,"higher-degree row and witness checks:",count,flush=True)
    for h in (2,3,4,5):
        for a,b in ((1,3),(1,-8),(-7,-6),(5,3),(9,4),(17,-8),(1025,512)):
            check(h,4,a,b,False)
    print("28 extra witness checks. All checks passed.")

    for a in (3,7,11,15,31):
        for b in (1,3):
            r=val(a+1)
            assert not check_rows(1,2,r-1,a,b)
            assert check_rows(1,2,r,a,b)
    print('10 degree-two tests for slopes congruent to 3 mod 4.')

```
