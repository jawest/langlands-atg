# Exact Frobenius precision at slope three with odd offset

The replay is in the appendix. We use the [fixed standard binary Tate lattice convention](https://github.com/jawest/langlands-atg/blob/main/paper/binary-tate-fixed-lattice-precision.md).

## Theorem

Let $d=2^h$ with $h\ge2$, $N\ge2$, $M=N+h-1$. On $L=\mathbb Z_2[z]_{\le d}$ put
$$
 R(t)f(z)=f(z+t),\quad T=R(1),\quad F_b f(z)=f(3z+b),\quad b\in\mathbb Z_2^\times .
$$
Observe $T$ modulo $2^M$ and $F_b$ modulo $2^K$ in one unknown common integral basis, with $b$ known. The least $K$ guaranteeing the whole polynomial matrix $R(t)$ coefficientwise modulo $2^N$ in that marking is
$$
 \boxed{ K=M+2=N+h+1. }
$$
Thus the odd offset costs one further bit compared with the diagonal case at the same translation precision. The result concerns integral changes of basis of this one specified lattice.

Conjugating $F_1$ by $R(c)$ gives $F_{1+2c}$, preserving $R(t)$ and $T$. Take $b=1$ and write $F=F_1$. Use $[X,B]=XB-BX$. Comparing two integral markings amounts to testing all $G\in\mathrm{GL}(L)$ with $[G,T]\equiv0\bmod 2^M$ and $[G,F]\equiv0\bmod 2^K$, since multiplication by an integral invertible change and its inverse preserves divisibility. The desired implication is $[G,R(t)]\equiv0\bmod 2^N$ coefficientwise.

## Lower bound from one quadratic

Set $u=z^2-z$, $r=d/2$, $g=u^r$. Let $\ell$ extract the coefficient of $z^d$ and $P=g\ell$. Then $P^2=P$. The actual marking $G=I+2^{N-1}P$ has determinant $1+2^{N-1}$, a unit. The two substitutions are
$$
 Tu=u+2z,\qquad Fu=9u+12z.
$$
In each binomial expansion of $(c u+\eta z)^r-(c u)^r$ with $(c,\eta)=(1,2),(9,12)$, the term indexed by $j\ge1$ has coefficient valuation at least
$$
 h-1-v_2(j)+j v_2(\eta)\ \ge\ h-1+v_2(\eta).
$$
The coefficient of $z^{d-1}$ comes only from $j=1$ and equals $r c^{r-1}\eta$, giving equality. Since $\ell T=\ell$ and $\ell F=3^d\ell$, the commutators $[P,T]=(g-Tg)\ell$ and $[P,F]=(3^d g-Fg)\ell$ have exact content valuations $h,h+1$. But $B_d=[t^d]R(t)=1\ell$ and $[P,B_d]=-B_d$. Thus $G$ meets precisions $M,M+1$ and fails the target by exactly one bit.

## Upper bound

Write $E=\operatorname{End}_{\mathbb Z_2}(L)$ and $X=2^{1-N}G$. All the following arguments allow rational $X$. The two hypotheses become
$$
 [X,T]\in dE,\qquad [X,F]\in 4dE. \tag{1}
$$
We will show $[X,R(t)]\in2E[t]$.

### Why only the top coefficient matters

For $\Delta=T-I$ the Newton identity gives
$$
 R(t)=\sum_{j=0}^{d}\frac{t^{\underline j}}{j!}\Delta^j .
$$
It holds at every nonnegative integral $t$ by the binomial theorem. In the monic integral falling-factorial basis $\Delta f_j=j f_{j-1}$, so $\Delta^u\in u!E$. Each term of $[X,\Delta^j]$ is of the form $\Delta^u[X,\Delta]\Delta^v$, $u+v=j-1$. By Legendre's formula $v_2(j!/(u!v!))\le\lfloor\log_2 j\rfloor$, since each power of two contributes at most one. Therefore the terms with $1\le j<d$ in the commutator expansion are even. The multiplier of $t^{\underline d}$ is exactly $[X,B_d]$. It suffices to show that this is even.

### Two consequences of the affine sample

Use monomial indices $0,\dots,d$, write $x_{ij}=X_{ij}$, let $D=\partial_z$, and set $A=(1+2z)D$. Congruence modulo $d$ means difference in $d\mathbb Z_2$, also for rational entries.

First, $S=FT^{-1}$ has $Sf(z)=f(3z)$, so $[X,S]\in dE$. Thus
$$
 (3^j-3^i)x_{ij}\in d\mathbb Z_2.
 \tag{2}
$$
In particular, opposite-parity entries lie in $(d/2)\mathbb Z_2$ and entries at distance two lie in $(d/8)\mathbb Z_2$. At $d=4$ the latter allows a half-integer.

Second, $F^2 f(z)=f(9z+4)$ and $U=F^2-I\in4E$. The logarithm gives
$$
 \log F^2=\frac{\log 9}{2}A,\qquad [X,A]\in dE.
 \tag{3}
$$
Indeed, the rational basis $(z+1/2)^j$ diagonalizes $F^2$ with eigenvalues $9^j$ and $A$ with eigenvalues $2j$. This basis is used only for the identity in characteristic zero. In the original lattice, $[X,U]\in4dE$ and $[X,U^j]/j\in(4^{j-1}/j)\,4dE$, so the convergent logarithmic commutator lies in $4dE$. The scalar $\log(9)/2$ has valuation two.

In entries (3) says
$$
 j x_{i,j-1}-(i+1)x_{i+1,j}+2(j-i)x_{ij}\equiv0\pmod d,
 \tag{4}
$$
with out-of-range terms zero. When $i,j$ have opposite parity the last term vanishes modulo $d$ by (2). This selectively gives the ordinary derivative equation with full precision.

### Boundary entries and one diagonal jump

The top row satisfies $x_{d,k}\in d\mathbb Z_2$ for even $k<d$ by (4) at $(d,k+1)$. For odd $k<d$ it lies in $(d/2)\mathbb Z_2$ by (2). Similarly $x_{i,0}$ for positive odd $i$ is even by (2), and for positive even $i<d$ we have $i x_{i,0}\equiv0\bmod d$ by (4) at $(i-1,0)$. Hence the first column and last row are even off their diagonal positions. Also (4) at $(j-1,j)$ yields
$$
 j(x_{j-1,j-1}-x_{jj})\equiv0\pmod d.
$$
All diagonal entries through $d-1$ therefore agree modulo two. It remains to bridge the last jump.

We use $[X,T]_{d-2,d}$. The following three estimates isolate its diagonal contribution.

1. **Upper edge.** Equation (4) at $(d-3,d)$ gives
   \[
   (d-2)x_{d-2,d}\equiv d x_{d-3,d-1}\pmod d.
   \]
   The right side is in $(d/2)\mathbb Z_2$ by the distance-two estimate and $h\ge2$. Since $v_2(d-2)=1$, we obtain $4x_{d-2,d}\equiv0\bmod d$. Now (4) at $(d-2,d)$ gives $(d-1)x_{d-1,d}\equiv d x_{d-2,d-1}\equiv0\bmod d$, hence $x_{d-1,d}\equiv0\bmod d$.
2. **Constant column.** Let $v=X1$. From (3), $(1+2z)v'\in dL$. Multiplication by $1+2z$ is invertible modulo $z^{d+1}$ over $\mathbb Z_2$, so $v'\in dL$. In particular $x_{d-3,0}$ and $x_{d-1,0}$ are divisible by $d$, as is $x_{d,0}$ by the top row calculation. Now $(T-I)v\in dL$ by (1). Its coefficient at $z^{d-4}$ involves these three entries and $\binom{d-2}{2}x_{d-2,0}$. The binomial coefficient is odd, so $x_{d-2,0}\equiv0\bmod d$. This also works when $d=4$.
3. **Interior columns.** For $0<k<d-2$ odd, $\binom d k x_{d-2,k}$ is divisible by $d$ directly from (2) and $v_2(\binom d k)\ge h-v_2(k)$. For even $0\le k<d-2$, applying (4) at $(d-2,k+1)$ and $(d-1,k+2)$ gives
   \[
   (k+1)x_{d-2,k}\equiv(d-1)x_{d-1,k+1},\qquad
   (k+2)x_{d-1,k+1}\equiv d x_{d,k+2}\equiv0\pmod d.
   \]
   Thus $v_2(x_{d-2,k})\ge h-v_2(k+2)$. For positive even $k$ this suffices because $v_2(k)+v_2(k+2)\le h$, one being one and the other at most $h-1$.

Now expand
$$
 [X,T]_{d-2,d}=
 \sum_{k<d-2}\binom d k x_{d-2,k}
 +\binom d2(x_{d-2,d-2}-x_{dd})
 +d x_{d-2,d-1}-(d-1)x_{d-1,d}.
$$
All terms except the diagonal difference vanish modulo $d$ by the estimates and (2). As $v_2(\binom d2)=h-1$, this last diagonal difference is even. Thus $x_{00}-x_{dd}\in2\mathbb Z_2$. Together with the boundary entries this proves $[X,B_d]\in2E$, completing the upper bound.

## Independent checks

Run the appendix with Python 3.9+ and assertions enabled. The script uses only the Python standard library. It evaluates every column of the commutators of the actual invertible witness with $T,F,B_d$ at degrees $4,8,16,32,64,128$ and $N=2,5$.

Separately, for $d=4,8,16,32$ and $N=2,5$, it works directly with the simultaneous linear equations over $\mathbb Z/2^K$. For $K=M+j$ the source rows are $2^j [G,T]$ and $[G,F]$, and the target rows are $2^{K-N}[G,B_d]$. Here a matrix expression denotes all entry functionals on the unknown entries of $G$. The script verifies target row containment at $j=2$ and failure of containment at $j=1$ in each case. The concrete unit witness supplies the actual lower bound independently of row noncontainment.

For auditability, each elimination step takes a source row of minimum valuation at the current variable, normalizes its pivot to $2^v$ by a unit, and removes that variable from the other rows. It retains the pivot's multiple by $2^{K-v}$ among the remaining source relations, since this generates the extra tail relation from its annihilator. This gives precisely the submodule of source combinations zero at that variable. A target must be divisible there by the pivot, and its reduced tail is tested recursively.

The proof handles every $h\ge2$ and $N\ge2$. It uses no assertion for other slopes with nonremovable offsets, for smaller degrees, or for a different choice of lattice.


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

def check_witness(h):
    d=1<<h
    A=affine(d,3,1)
    T=affine(d,1,1)
    # g=(z^2-z)^(d/2)
    r=d//2
    g=[0]*r+[comb(r,i)*(-1)**(r-i) for i in range(r+1)]
    def error(x):
        return [u-3**d*v for u,v in zip(apply(A,x),x)]
    assert g[-1]==1
    assert error(g)[-2]==12*r*9**(r-1)
    assert apply(T,g)[-2]-g[-2]==d
    assert min(map(val,error(g)))==h+1
    assert min(val(u-v) for u,v in zip(apply(T,g),g))==h
    for N in (2,5):
        # Columnwise independent commutator computation for the actual marking.
        def change(x):
            return [u+(1<<(N-1))*x[-1]*v for u,v in zip(x,g)]
        cols=[change([int(i==j) for i in range(d+1)]) for j in range(d+1)]
        assert all(v%2==int(i==j) for j,c in enumerate(cols) for i,v in enumerate(c))
        for mat,w in [(T,N+h-1),(A,N+h),(coef(d,d),N-1)]:
            vs=[]
            for col,basis_image in zip(zip(*mat),cols):
                diff=[x-y for x,y in zip(change(col),apply(mat,basis_image))]
                vs.extend(map(val,diff))
            assert min(vs)==w
    print("d =",d,"invertible witness passed",flush=True)

def check_rows(h,N,bonus):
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
                            (affine(d,3,1),1,sources),(coef(d,d),1<<(K-N),targets)]:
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
    for h in range(2,8):
        check_witness(h)
    for h in range(2,6):
        for N in (2,5):
            got=[check_rows(h,N,j) for j in (1,2)]
            print("d,N,containment at M+1,M+2:",1<<h,N,*got,flush=True)
            assert got==[False,True]
    print("All checks passed.")

```
