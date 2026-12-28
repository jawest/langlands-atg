# Binary Tate precision for odd offsets and slopes congruent to minus one modulo four

The [fixed-lattice convention](https://github.com/jawest/langlands-atg/blob/main/paper/binary-tate-fixed-lattice-precision.md) compares integral markings of a single prescribed polynomial action. This proof extends the [slope-three argument](binary-tate-odd-offset.md). The two changes that make it uniform are the quadratic $z(z-b)$ and a distance-two estimate from the affine logarithm.

## Theorem

Let $d=2^h$ with $h\ge2$, $N\ge2$, $M=N+h-1$, and $L=\mathbb Z_2[z]_{\le d}$. Put
$$
 R(t)f(z)=f(z+t),\quad T=R(1),\quad Ff(z)=f(az+b),
 \qquad a\in -1+4\mathbb Z_2,\quad b\in\mathbb Z_2^\times.
$$
For prescribed $a,b$, observe $T\bmod 2^M$ and $F\bmod 2^K$ in one unknown common integral basis. The exact least precision guaranteeing coefficientwise recovery of $R(t)\bmod2^N$ in that marking is
$$
 \boxed{K_{\min}=M+s,\qquad s=v_2(a+1).}
$$
When $a=-1$ even exact $F$ fails. There is no hypothesis $h\ge s$. In particular slopes $7,11,15$ require respectively $M+3,M+2,M+4$ at **every** indicated degree.

Write $E=\operatorname{End}_{\mathbb Z_2}(L)$ and $[X,Y]=XY-YX$. Comparing markings is equivalent to asking whether every $G\in\operatorname{GL}(L)$ with commutators $[G,T]\in2^M E$ and $[G,F]\in2^K E$ satisfies $[G,R(t)]\in2^N E[t]$. This follows by multiplying the differences of the observed conjugates by the integral basis changes and their inverses.

## Lower bound on the actual lattice

Let $\ell=[z^d]$, $u=z(z-b)$, $m=d/2$, $g=u^m$ and $P=g\ell$. Since $\ell(g)=1$, the marking $G=I+2^{N-1}P$ has determinant $1+2^{N-1}$, a unit. Direct substitution gives
$$
 Tu=u+2z+1-b,\qquad Fu=a^2u+ab(a+1)z .
$$
For an affine polynomial $w$ of coefficient valuation $c\ge1$ and unit $\lambda$, the term of index $j\ge1$ in $(\lambda u+w)^m-(\lambda u)^m$ has valuation at least
$$
 h-1-v_2(j)+jc\ \ge\ h-1+c.
$$
Only $j=1$ contributes to $z^{d-1}$. Its coefficients in $Tg-g$ and $Fg-a^dg$ are respectively $d$ and $m a^{d-2}ab(a+1)$, so the estimates are exact for both. As $\ell T=\ell$, $\ell F=a^d\ell$, and $B_d=[t^d]R(t)=1\ell$, we obtain
$$
 v_2([G,T])=M,\qquad v_2([G,F])=M+s-1,\qquad
 [G,B_d]=-2^{N-1}B_d .
$$
Matrix valuation means minimum entry valuation. At $a=-1$ the identity $Fu=u$ gives exact commutation with $F$. This proves the lower assertion for every odd $b$.

## Upper bound for finite $s$

Conjugation by $R(c)$ replaces $b$ by $b+(a-1)c$ and preserves the whole target. As $v_2(a-1)=1$ we may set $b=(a-1)/2$. For $X=2^{1-N}G$ the two sample hypotheses become
$$
 [X,T]\in dE,\qquad [X,F]\in 2^s dE. \tag{1}
$$
The proof permits $X$ rational over $\mathbb Q_2$. Congruences modulo $d$ below assert that a difference lies in $d\mathbb Z_2$.

**Reduction to the highest coefficient.** Put $\Delta=T-I$. The polynomial identity
$$
 R(t)=\sum_{j=0}^d t^{\underline j}\Delta^j/j!
$$
holds at all nonnegative integers by the binomial theorem. In the integral monic falling-factorial basis, $\Delta z^{\underline j}=jz^{\underline{j-1}}$, so $\Delta^v\in v!E$. For $j\ge1$, the commutator of $\Delta^j$ is a sum of terms $\Delta^v[X,\Delta]\Delta^w$ with $v+w=j-1$. Legendre's formula gives $v_2(j!/(v!w!))\le\lfloor\log_2 j\rfloor$ since each power of two contributes at most one. Thus for $j<d$ all commutator coefficients in the displayed basis lie in $2E$. The remaining multiplier is $[X,B_d]$ because the last falling factorial is monic. It suffices to show $[X,B_d]\in2E$.

**Two consequences of the affine sample.** Use monomial entries $x_{ij}$ of $X$, indexed from zero. First, $R(-b)$ is a limit of nonnegative integral powers of $T$. Thus (1) gives $[X,FR(-b)]\in dE$. This diagonal sample yields
$$
 (a^j-a^i)x_{ij}\equiv0\pmod d,\qquad
 x_{ij}\in(d/2)\mathbb Z_2\quad\text{if }i-j\text{ is odd}. \tag{2}
$$
Only the odd differences will be used. Directly at distance two this estimate would give only $d/2^{s+1}$.

Second, let $A=(1+2z)\partial_z$. Since $F^2$ substitutes $a^2z+(a^2-1)/2$, its difference $U=F^2-I$ is in $2^s E$. The logarithm satisfies
$$
 \log(F^2)=\tfrac12\log(a^2)\,A,\qquad [X,A]\in dE.
$$
Indeed, the rational basis $(z+1/2)^i$ diagonalizes both operators $F^2,A$ with eigenvalues $a^{2i},2i$. We make no integral change to that basis. In the original lattice $[X,U]\in2^s dE$ and $[X,U^j]/j\in(2^{s(j-1)}/j)\,2^s dE$, so the logarithmic commutator converges in $2^s dE$. Since $v_2(a^2-1)=s+1\ge3$, the logarithm's linear term gives $v_2(\log(a^2)/2)=s$.

In entries the second constraint is
$$
 jx_{i,j-1}-(i+1)x_{i+1,j}+2(j-i)x_{ij}\equiv0\pmod d \tag{3}
$$
with missing indices zero. At opposite parities the last term vanishes by (2). At $j=i+2$ the other two terms are in $(d/2)\mathbb Z_2$ by (2). Therefore
$$
 \boxed{4x_{i,i+2}\in(d/2)\mathbb Z_2.} \tag{4}
$$
This restores the slope-three distance-two estimate even for $s>h$.

**Boundary argument.** For even $k<d$, equation (3) at $(d,k+1)$ gives $x_{d,k}\in d\mathbb Z_2$. For odd $k$ use (2) to conclude evenness. Let $v=X1$. We have $(1+2z)v'\in dL$ from the logarithm. Multiplication by $1+2z$ is invertible in $\mathbb Z_2[z]/(z^{d+1})$, so $v'\in dL$. Hence $x_{i,0}$ is even for $0<i<d$, and the case $i=d$ was already covered. Moreover
$$
 x_{d-2,0}\in d\mathbb Z_2 .
$$
Indeed, $(T-I)v\in dL$ by (1). At $z^{d-4}$ the terms with indices $d-3,d-1$ vanish modulo $d$ by $v'\in dL$, and the one at $d$ vanishes by the last row. The remaining coefficient $\binom{d-2}2$ is odd.

Applying (3) at $(j-1,j)$ gives $j(x_{j-1,j-1}-x_{jj})\equiv0\bmod d$. The diagonal entries through index $d-1$ agree modulo two. To reach the final one, use (3) at $(d-3,d)$,
$$
 (d-2)x_{d-2,d}\equiv d x_{d-3,d-1}\pmod d .
$$
By (4) the right side belongs to $(d/2)\mathbb Z_2$ since $h\ge2$. As $v_2(d-2)=1$, we get $4x_{d-2,d}\equiv0\bmod d$. Then (3) at $(d-2,d)$ and (2) imply $x_{d-1,d}\equiv0\bmod d$.

For $0<k<d-2$ we claim $\binom d k x_{d-2,k}\equiv0\bmod d$. For odd $k$ this follows from (2) and $v_2(\binom d k)\ge h-v_2(k)$. For even $k$, (3) at $(d-2,k+1)$ and $(d-1,k+2)$ gives
$$
 (k+1)x_{d-2,k}\equiv(d-1)x_{d-1,k+1},\qquad
 (k+2)x_{d-1,k+1}\equiv d x_{d,k+2}\equiv0\pmod d .
$$
Hence $v_2(x_{d-2,k})\ge h-v_2(k+2)$. As one of $k,k+2$ has valuation one and neither reaches $d$, their valuations sum to at most $h$. This proves the claim.

Finally,
$$
 [X,T]_{d-2,d}=
 \sum_{k<d-2}\binom d k x_{d-2,k}
 +\binom d2(x_{d-2,d-2}-x_{dd})
 +d x_{d-2,d-1}-(d-1)x_{d-1,d}.
$$
All terms outside the diagonal difference vanish modulo $d$, including the $k=0$ term. Since $v_2(\binom d2)=h-1$, the final diagonal jump is even. Together with the first column and last row this proves $[X,B_d]\in2E$ and finishes the theorem.

## What determines the price

The fixed point $-b/(a-1)$ has valuation $-1$, so integral translations normalize it to $-1/2$ but cannot move it to zero. At an even offset an integral translation does move it to zero, and the diagonal threshold in this slope class is $M+1$. In the odd class the reflection $z\mapsto b-z$ fixes $z(z-b)$. The defect of this quadratic after factoring out the weight $a^2$ sees exactly $a+1$, giving the additional precision requirement. The matching upper bound pays for the logarithm at that half-integral center. Diagonal weight separation supplies the opposite-parity estimate, while (4) avoids a further price for poor same-parity separation.

Under the polynomial convention here $F R(t) F^{-1}=R(t/a)$. For a prescribed conjugation exponent $q$ take $a=q^{-1}$, so $v_2(a+1)=v_2(q+1)$ for odd $q$. The result is conditional on the actual marked pair having the stated offset class. A pure Kummer lift with zero offset uses the diagonal case. No claim about a preferred arithmetic lift or sheaf descent is needed.

## Exact replay

Run the appendix with Python 3.9+ and assertions enabled. The script checks the invertible witnesses by multiplying every column of the three commutators, including slopes $-1,3,7,11,15,31,127,1023$, degrees $4$ through $64$ in powers of two, and $N=2,5$.

Independently it tests the simultaneous commutator equations in degrees $4,8,16,32$ for $a=7,11,15$, $b=(a-1)/2$, $N=2,5$. For $K=M+j$ it asks if the rows of $2^{K-N}[G,B_d]$ lie in the module generated by the rows of $2^j[G,T]$ and $[G,F]$ modulo $2^K$, using entries of $G$ as variables. Each pivot of minimum valuation $v$ in a column is normalized to $2^v$ by a unit. The algorithm subtracts multiples to clear that column and carries forward the pivot row multiplied by $2^{K-v}$ to retain the annihilator relation. These rows span exactly the source combinations zero in that column. The target is reduced against them recursively. Containment fails at $j=s-1$ and holds at $j=s$. The explicit marking proves necessity for units separately.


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


def apply(A,x):
    return [sum(u*v for u,v in zip(row,x)) for row in A]

def check_witness(h,a,b):
    d=1<<h
    A=affine(d,a,b)
    T=affine(d,1,1)
    # g=(z^2-b*z)^(d/2)
    s=val(a+1)
    r=d//2
    g=[0]*r+[comb(r,i)*(-b)**(r-i) for i in range(r+1)]
    def error(x):
        return [u-a**d*v for u,v in zip(apply(A,x),x)]
    assert g[-1]==1
    assert error(g)[-2]==a*b*(a+1)*r*a**(d-2)
    assert apply(T,g)[-2]-g[-2]==d
    assert min(map(val,error(g)))==h+s-1
    assert min(val(u-v) for u,v in zip(apply(T,g),g))==h
    for N in (2,5):
        # Columnwise independent commutator computation for the actual marking.
        def change(x):
            return [u+(1<<(N-1))*x[-1]*v for u,v in zip(x,g)]
        cols=[change([int(i==j) for i in range(d+1)]) for j in range(d+1)]
        assert all(v%2==int(i==j) for j,c in enumerate(cols) for i,v in enumerate(c))
        for mat,w in [(T,N+h-1),(A,N+h+s-2),(coef(d,d),N-1)]:
            vs=[]
            for col,basis_image in zip(zip(*mat),cols):
                diff=[x-y for x,y in zip(change(col),apply(mat,basis_image))]
                vs.extend(map(val,diff))
            assert min(vs)==w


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

if __name__=="__main__":
    if not __debug__: raise RuntimeError("Use python3 without -O")
    for h in range(2,7):
        for a in (-1,3,7,11,15,31,127,1023):
            for b in {1,-3,(a-1)//2}:
                check_witness(h,a,b)
    print("Invertible witnesses passed through d=64 at N=2,5",flush=True)
    for N in (2,5):
        for h in range(2,6):
            for a in (7,11,15):
                s=val(a+1)
                b=(a-1)//2
                got=[check_rows(h,N,j,a,b) for j in (s-1,s)]
                print("d,N,a,b,containment at M+s-1,M+s:",1<<h,N,a,b,*got,flush=True)
                assert got==[False,True]
    print("All checks passed.")

```
