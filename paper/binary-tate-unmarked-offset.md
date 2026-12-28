# What an unmarked Frobenius lift hides on the standard binary Tate lattice

We compare integral markings of one standard polynomial lattice, keeping the slope known while allowing the affine offset to vary. The exact Frobenius classification below only needs the first two basis vectors for a nontorsion slope. A finite-precision refinement explains the additional degree-two ambiguity.

## Setup and main conclusions

Let $L=\mathbb Z_2[z]_{\le d}$, $R(x)f(z)=f(z+x)$, $T=R(1)$, $F_b f(z)=f(az+b)$, for prescribed $a\in\mathbb Z_2^\times$. Write $s=v_2(a-1)$, $t=v_2(b)$, $v_2(0)=\infty$. The offset class is $b\bmod(a-1)\mathbb Z_2$. Two offsets fit the same observations at precisions $M,K$ if some $G\in\mathrm{GL}(L)$ satisfies
$$
 [G,T]\equiv0\pmod{2^M},\qquad G F_b-F_{b'}G\equiv0\pmod{2^K}. \tag{1}
$$
Infinite precision means equality. Our target is congruence of $G R(x)$ and $R(x)G$ modulo $2^N$ coefficientwise. This compares the two marked polynomial actions, a stronger question than comparing their point values.

**Exact Frobenius.** For any $d\ge1$, $M\ge1$, (1) at $K=\infty$ is possible precisely when
$$
 v_2(b'-b)\ \ge\ \min(s,M+t). \tag{2}
$$
Thus the offset class is forced exactly when $s\le M+t$. In particular the class can be ambiguous even with exact Frobenius. Every ambiguity in (2) can be absorbed by an integral affine marking preserving the polynomial action modulo $2^M$. Consequently, for $M\ge N$, allowing the offset to vary at exact Frobenius introduces **no new failure of coefficient recovery** beyond the fixed-offset problem.

**Finite Frobenius.** Assume now $d=2^h$, $h\ge1$, $N\ge2$, $M=N+h-1$, $J=\max(1,h-1)$. A complete criterion for (1) is
$$
 v_2(b'-b)\ge\min(K,s,M+t) \tag{3}
$$
or the following single additional possibility, with all four conditions required,
$$
 1\le t<\infty,\qquad s\ge M+t,\qquad
 M+t\le K<M+t+J,\qquad v_2(b'-b)=M+t-1 . \tag{4}
$$
For $h\ge2$, even (4) preserves every target coefficient modulo $2^N$. Consequently the exact fixed-offset thresholds transfer unchanged to the problem in which the *other* offset is arbitrary, evaluated at each true offset $b$. For a uniform guarantee over all offsets one must take the worst fixed-offset threshold.

For $h=1$ the extra possibility (4) changes the target. In its range of parameters $1\le t<\infty$, $s\ge N+t$, the threshold rises from $N+t$ to $N+t+1$. Outside that range the fixed-offset criterion is unchanged.

## Exact Frobenius proof and examples

For $a\ne\pm1$, the affine action has distinct rational eigenvalues $a^i$ with eigenlines $(z+b/(a-1))^i$. Hence $G$ preserves the degree filtration between the two models, even when the eigenvectors are nonintegral. Write $G1=u$, $Gz=v z+w$, where $u,v$ are units. Applying (1) to $z$ gives
$$
 u-v\in 2^M\mathbb Z_2,\qquad b'v=bu+(a-1)w.
$$
This proves (2). If $a=1$ and $b\ne0$, then $b'\ne0$ and the filtration is recovered by the kernels of powers of $R(b)-1$, since a nonconstant polynomial loses exactly one degree on taking a nonzero difference over $\mathbb Q_2$. The same two equations apply. If $a=1,b=0$ necessarily $b'=0$. For $a=-1$ reduce (1) modulo two, where $F_b$ is $T$ to the power $b\bmod2$ and $T$ is nonidentity of order two. This forces $b\equiv b'\bmod2$ as required.

For sufficiency, let $C f(z)=f(yz+w)$ for an odd unit $y\equiv1\bmod2^M$. Then
$$
 C F_b C^{-1}=F_{(b+(a-1)w)/y},\qquad C R(x) C^{-1}=R(x/y).
$$
If $s\le M+t$ choose $y=1$ and adjust $w$. If $s>M+t$ choose $w=0$, $y=b/b'$. The latter case has finite $t$ and $v_2(b')=t$. In both cases $C$ preserves the full target modulo $2^M$. Given any solution $G$, the marking $C^{-1}G$ then compares the fixed pair at offset $b$. The same construction works modulo $2^K$ under (3) by using $C=I$ whenever $b'\equiv b\bmod2^K$.

For a concrete counterexample put $N=2$, $y=1+2^M$, $C f(z)=f(yz)$. Then $C F_y C^{-1}=F_1$ exactly, $C T C^{-1}=R(1/y)$ agrees with $T$ to exactly $M$ bits, and the target polynomial also agrees to exactly $M$ bits. Two arithmetic-slope examples are

| $d$ | $M$ | $a$ | $s$ | offsets |
|---:|---:|---:|---:|---:|
| 2 | 2 | $1/9$ | 3 | 5 and 1, distinct modulo 8 |
| 4 | 3 | $1/81$ | 4 | 9 and 1, distinct modulo 16 |

**Lift versus marking.** In the convention here $F_0 T^j=F_j$ and $F_b T F_b^{-1}=R(1/a)$. In a split Tate model with primitive Kummer shear and a lift fixing the chosen compatible roots of the period, multiplication on the right by an inertia element of parameter $j$ gives the displayed offsets. For example, with period the uniformizer over $\mathbb F_q((s_0))$ and $q=9,81$, take arithmetic $q$-power on constants fixing the compatible roots of $s_0$. In the standard two-dimensional model one has $x\mapsto x+jy$ on inertia, and $x\mapsto x,\ y\mapsto qy$ on that lift. Identifying $z^i$ with $x^i y^{d-i}$ gives $T$ and Frobenius $q^d F_0$ for $a=q^{-1}$. The common unit scalar $q^d$ cancels throughout (or one can twist by $-d$). The displayed rescaling is induced by the rank-two marking $x\mapsto(1+2^M)x$ fixing $y$. In particular the two lift choices really are available in this model. They give different matrices in one fixed basis. Equality of observed Frobenius uses the extra marking freedom, and the generator is then equal only to the stated precision. If $T$ is observed exactly, (2) forces the offset class. No canonical Frobenius lift is asserted.

## The one-bit window at finite precision

Write $D=\partial_z$, $Z=zD$. A useful estimate follows from $[G,T]\equiv0\bmod2^M$:
$$
 [G,D]\equiv0\bmod2^{M-1}.
$$
Indeed, with $\Delta=T-I$, write $D=\log T=\sum_{i=1}^d(-1)^{i-1}\Delta^i/i$. The falling-factorial basis gives $\Delta^u\in u!\operatorname{End}(L)$. Every commutator term at index $i$ is $\Delta^u[G,\Delta]\Delta^v/i$, $u+v=i-1$, up to sign. For even $i$, $v_2(u!v!)\ge i/2-1\ge v_2(i)-1$, and odd indices are immediate.

Put $H(x)=R(x)G R(-x)-G$. Then $H_0=0$ and $H'=R(x)[D,G]R(-x)$ is divisible by $2^{M-1}$. Alternatively, the Newton expansion $R(x)=\sum x^{\underline i}\Delta^i/i!$ gives directly
$$
 [G,R(x)]\equiv0\bmod 2^{M-h}=2^{N-1}
$$
coefficientwise. In fact $v_2(i!/(u!v!))\le\lfloor\log_2 i\rfloor$ by the floor formula for factorials. In particular $G$ commutes with polynomial translation modulo two. It preserves the degree filtration there by comparing degrees in $x$ and has unit diagonal. Thus $G1=1$ and $Gz=z+\text{constant}$ modulo two.

Modulo $2^s$, $F_b$ and $R(b)$ agree. Since $R(b)$ is a limit of powers of $T$, its commutator with $G$ vanishes modulo $2^M$. For $t\ge1$ finite, expansion of $R(b)=\exp(bD)$ improves this to $2^{M+t-1}$, since $v_2(b^i/i!)\ge t$ for $i\ge1$. For $b=0$ it vanishes exactly. Comparing $R(b)$ and $R(b')$ in (1), and applying their difference to $z$, gives (3) except possibly when
$$
 1\le t<\infty,\quad s,K\ge M+t,\quad
 \epsilon=b'/b-1,\quad v_2(\epsilon)=M-1 . \tag{5}
$$

Under (5), write $c=(a-1)/b$ so $v_2(c)\ge M$. For $K\ge M+t+j$ put $L_0=M+j$. Taking logarithms of the two affine operators gives
$$
 [G,D]+c[G,Z]-\epsilon DG\equiv0\bmod2^{L_0}. \tag{6}
$$
Indeed $F_b-I,F_{b'}-I$ are divisible by $2^t$. In the difference of the two log series, term $i$ retains precision at least $K+t(i-1)-v_2(i)\ge K$ by telescoping. For $a\ne1$ the logarithm of $F_b$ is $\frac{\log a}{a-1}(b D+(a-1)Z)$, by diagonalization over $\mathbb Q_2$ about the affine fixed point. Here $s\ge M+t\ge3$, so the prefactor is a unit. At $a=1$ it is interpreted as one. Divide by this unit times $b$ to obtain (6).

We use $0\le j\le J$. With $H=\sum H_i x^i$ as above, conjugate (6) by $R(x)$ and subtract the constant term. Since $R(x)ZR(-x)=Z+xD$ and $[G+H,D]=-H'$, this gives
$$
 (1+cx)H'\equiv -[G,D]+c[H,Z]-\epsilon D H\pmod{2^{L_0}} .
 \tag{7}
$$
At $j=0$, $H$ is even by the Newton bound. Hence $iH_i$ is divisible by $2^M$ for $i\ge2$. Also $H_1=[D,G]$ is divisible by $2^{M-1}$. For $h\ge2$, $M-1\ge N$ and $v_2(i)\le h-1$ for $1\le i<d$. Thus $H R(x)=R(x)G-GR(x)$ has every coefficient below $d$ divisible by $2^N$. This polynomial has degree at most $d$ and vanishes modulo $2^M$ at one. Its top coefficient follows. This proves the target assertion for (5) in all degrees $d\ge4$.

### Why the window closes

Suppose $K\ge M+t+J$. Use (7) with $j=J$. If $h\ge2$, then $M-1\ge h$ and $L_0=M+h-1$. For $2\le i<d$, induction gives
$$
 iH_i\equiv0\bmod 2^{L_0},\qquad H_i\equiv0\bmod 2^M.
$$
Indeed $H_1$ has valuation at least $M-1$. In the recurrence for $iH_i$ every term is a multiple of $H_{i-1}$ on one side or the other with a factor $c$ or $\epsilon$, and $2(M-1)\ge L_0$. Dividing by $i$ loses at most $h-1$ bits. For $h=1$ this index range is empty.

The top row, column two of (6), indexed from zero, gives
$$
 2G_{d,1}+c(2-d)G_{d,2}\equiv0\bmod 2^{L_0},
$$
so $G_{d,1}\equiv0\bmod 2^M$ since $d$ is even and $J\ge1$. Evaluate the constant coordinate of $(R(x)G-GR(x))z$ at $x=1$. Its term of degree $d$ has constant coordinate $G_{d,1}$. The sum of its terms of lower degree is, modulo $2^M$, the constant coordinate of
$$
 H_1\sum_{k=0}^{d-2}([x^k]R(x))z .
$$
By (6), $H_1\equiv-\epsilon DG\bmod2^M$. The vector in the sum is $z$ or $z+1$, and $DG$ sends either to one modulo two. The lower terms therefore contribute $-\epsilon$ modulo $2^M$, a contradiction to (1). This proves necessity of the upper limit in (4).

### Realizing every offset in the window

Take (5), $J=\max(1,h-1)$. We give an integral operator $X$ with
$$
 [X,T]\equiv0\bmod2,\qquad [X,D]\equiv D\bmod2^J .
$$
When $d=2$, take $Xz=z^2-z$ and $X1=Xz^2=0$, which works by substitution. For $h\ge2$ let $k=d/2=2^J$ and $w=z^d-z^k$. Split the lattice into polynomials of degree below $d$ and the line $\mathbb Z_2 w$. Set $Xw=0$ and on the first summand put
$$
 Xf=\operatorname{rem}_w\big((z^k-z)Df\big)
$$
using the monic remainder. Modulo two, $w$ and $z^k-z$ are invariant under translation by one, and $D$ commutes with translation. Modulo $k$, $w'=0$, so $D$ descends to the quotient by $w$ and kills the extra line. The derivative of $z^k-z$ is $-1$ there, giving precisely $[X,D]=D$.

Now $G=I+\epsilon X$ is an integral unit and commutes with $T$ modulo $2^M$. Put $P=M+t+J-1$. From the derivative identity, $[X,D^i]\equiv iD^i\bmod2^J$, so
$$
 [X,R(b)]\equiv bD R(b)\pmod{2^{t+J}}.
$$
Replacing $R(b)$ by $F_b$ in the commutator preserves this precision because $s\ge M+t$. Also
$$
 F_{b'}-F_b=F_b(R(b\epsilon)-I)\equiv b\epsilon R(b)D\pmod{2^P}.
$$
Here the linear term may replace $F_b$ by $R(b)$, and terms of degree at least two have valuation at least $2(t+M-1)$ by the integral translation coefficients. Since $J\le M-1$, the product $(F_{b'}-F_b)\epsilon X$ vanishes at precision $P$ as well. Consequently $GF_b-F_{b'}G$ vanishes at precision $P$, proving sufficiency throughout (4).

This marking changes the coefficient $D$ at exactly valuation $M-1$ by construction. For $h=1$ this is fewer than $N$ bits, so it is a genuine failure of recovery. In the affected regime the fixed-offset degree-two threshold is $N+t$ directly. Indeed, from $[G,T]\equiv0\bmod2^N$ in degree two one gets $G_{20}=G_{10}=0$, $G_{11}=G_{00}-G_{21}$ and $G_{12}=2G_{01}-(G_{22}-G_{00})$ modulo $2^N$. Since $s\ge N+t$, the fixed second sample at $N+t$ reduces to commutation with $R(b)$. Its $(0,1)$ and $(0,2)$ entries after division by $b$ give $(1-b)G_{21}=(1-b)(G_{22}-G_{00})=0$ modulo $2^N$. This forces commutation with the top coefficient and then the linear one. The marking $I+2^{N-1}(z^2-z)[z^2]$ fails recovery at $N+t-1$ by direct substitution. Thus the additional bit is exact.

## Replay and scope

Run the Python 3.9+ appendix with assertions enabled. It checks 35 exact affine pairs including the two inverse arithmetic slopes, 90 explicit exceptional markings through degree 32, and 48 independent row-module tests on both sides of the window through degree 16. The row test asks whether the two congruences force the $(0,0)$ entry of a general comparison matrix to be even, incompatible with invertibility by the Newton argument. It retains the annihilator multiple of each nonunit pivot during elimination. Positive examples are verified separately by multiplying the actual matrices.

This is a statement about prescribed slope and primitive translation on the fixed integral lattice, with arbitrary integral markings. It does not assert that an inertia generator known exactly in a fixed basis can be changed without detection, or that different Frobenius lifts are the same element of a Weil group.


## Appendix: executable checks

```python
#!/usr/bin/env python3
"""Odd-offset binary Tate threshold. Standard library only, Python 3.9+."""
from math import comb
from fractions import Fraction

def val(x):
    if isinstance(x,Fraction): return val(x.numerator)-val(x.denominator)
    return (x & -x).bit_length()-1 if x else float("inf")

def affine(d,a,b):
    return [[comb(j,i)*a**i*b**(j-i) if j>=i else 0 for j in range(d+1)]
            for i in range(d+1)]

def coef(d,k):
    return [[comb(j,k) if j==i+k else 0 for j in range(d+1)]
            for i in range(d+1)]


def obstruct(h,N,bonus,a,b,other):
    # True if the rows of both congruences force the constant entry even.
    d=1<<h
    n=d+1
    K=N+h-1+bonus
    mod=1<<K
    variables=sorted(((i,j) for i in range(n) for j in range(n)),key=lambda ij:ij[0]-ij[1])
    idx={ij:k for k,ij in enumerate(variables)}
    def row(A,B,i,j,scale):
        r={}
        for l in range(n):
            if A[l][j]: r[idx[i,l]]=r.get(idx[i,l],0)+scale*A[l][j]
            if B[i][l]:
                z=idx[l,j]
                r[z]=r.get(z,0)-scale*B[i][l]
        return {k:v%mod for k,v in r.items() if v%mod}
    def enqueue(buckets,r):
        if r: buckets[min(r)].append(r)
    sources=[[] for _ in variables]
    targets=[[] for _ in variables]
    T=affine(d,1,1)
    for A,B,scale in [(T,T,1<<bonus),(affine(d,a,b),affine(d,a,other),1)]:
        for i,j in variables:
            enqueue(sources,row(A,B,i,j,scale))
    enqueue(targets,{idx[0,0]:1<<(K-1)})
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


def diff(G,A,B):
    n=len(G)
    return [[sum(G[i][k]*A[k][j]-B[i][k]*G[k][j] for k in range(n))
             for j in range(n)] for i in range(n)]

def content(X):
    return min(val(x) for r in X for x in r)

def coeff_precision(G,d):
    return min(content(diff(G,A,A)) for A in (coef(d,k) for k in range(1,d+1)))

def exceptional(h,N,a,b,u=1):
    d=1<<h
    M=N+h-1
    t=val(b)
    assert 1<=t and val(a-1)>=M+t and u%2
    eps=u*(1<<(M-1))
    other=b*(1+eps)
    T=affine(d,1,1)
    X=[[0]*(d+1) for _ in range(d+1)]
    if h==1:
        X[1][1]=-1
        X[2][1]=1
    else:
        k=d//2
        for j in range(1,d):
            i=j+k-1
            if i>=d: i-=k
            X[i][j]+=j
            X[j][j]-=j
        for i in range(d+1):
            X[i][d]=X[i][k]
    D=coef(d,1)
    assert content(diff(X,T,T))>=1
    assert content([[v-w for v,w in zip(r,s)]
                    for r,s in zip(diff(X,D,D),D)])>=max(1,h-1)
    G=[[int(i==j)+eps*x for j,x in enumerate(r)] for i,r in enumerate(X)]
    assert content(diff(G,T,T))>=M
    K=M+t+max(1,h-1)
    assert content(diff(G,affine(d,a,b),affine(d,a,other)))==K-1
    assert coeff_precision(G,d)==M-1
    return other

def exact(h,N,a,b):
    M=N+h-1
    d=1<<h
    T=affine(d,1,1)
    # G F_{b(1+2^M)} = F_b G
    v=1+(1<<M)
    G=affine(d,v,0)
    assert val(b*v-b)<val(a-1)
    assert content(diff(G,affine(d,a,b*v),affine(d,a,b)))==float("inf")
    assert content(diff(G,T,T))==M
    assert coeff_precision(G,d)==M

if __name__=="__main__":
    if not __debug__: raise RuntimeError("Run with assertions enabled")
    exact(1,2,9,1)
    exact(2,2,17,1)
    exact(2,2,81,1)
    exact(1,2,Fraction(1,9),1)
    exact(2,2,Fraction(1,81),1)
    for h in range(1,6):
        for N in (2,4):
            M=N+h-1
            for b in (1,2,6):
                exact(h,N,1+(1<<(M+val(b)+1)),b)
            for b in (2,4,-6):
                for a in (1,1+(1<<(M+val(b))),1-(1<<(M+val(b)+2))):
                    exceptional(h,N,a,b,-3)
    print("35 exact affine pairs and 90 exceptional unit markings passed",flush=True)
    cases=0
    for h in range(1,5):
        for N in (2,4):
            M=N+h-1
            for t in (1,2):
                b=1<<t
                for a in (1,1+(1<<(M+t)),1+(1<<(M+t+1))):
                    other=exceptional(h,N,a,b)
                    bonus=t+max(1,h-1)
                    assert not obstruct(h,N,bonus-1,a,b,other)
                    assert obstruct(h,N,bonus,a,b,other)
                    cases+=1
        print("Through degree",1<<h,"offset row checks on both sides:",cases,flush=True)
    print("All checks passed")

```
