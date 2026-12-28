# Removing rank cancellation in the geometric Weil modification

The [all-rank split GLₙ construction](gln-double-modification.md) uses $T=m_J-1$, $T^n=0$, and $R=T^{n-1}$ on the integral minuscule central sheaf. Its digit vanishes when $p\mid n-1$. This can be avoided by changing the polynomial in monodromy. The only exceptional pair for that square-zero strategy, $(n,p)=(3,2)$, admits a modified two-step inverse-image argument even though its integral operator is not square zero.

The geometric input, coefficient-change comparisons and corrected swaps are exactly those of the linked note. The conclusions are about those integral Iwahori perverse objects and their modular regular projections, not an integral quotient equivalence.

## 1. The square-zero replacement

When $p\nmid n-1$, retain $R=T^{n-1}$. Otherwise put $r=n-2$. For odd $p$ use
$$
 R=T^r-\frac r2 T^{r+1},
$$
and for $p=2,\ n\ge5$ use $R=2T^r-rT^{r+1}$. These are integral, square zero since $2r\ge n$, and nonzero after modular regular projection. Their arithmetic weight is $q^r$. To see this, expand $((1+T)^q-1)^r$ through degree $r+1$; the next terms vanish and the quadratic correction exactly cancels $r q^{r-1}\binom q2 T^{r+1}$ against the weight discrepancy. Equivalently this is the truncated $r$-th logarithm power, with a factor of two in the binary case. The direct expansion uses no division by two in the latter case.

The identities underlying the two inverse images in the linked proof only need commuting square-zero operators in the individual legs, their interchange by the corrected swaps, and their arithmetic weight. They do not need the image to be supported at a point. Apply that proof with this $R$ and weight $q^r$; its rank formulas for the *old* initial center are not being applied to the new operator. A nonzero square-zero $R$ on the standard fiber has a pair $z,x$ with $Rz=x$, $Rx=0$. The invariant word submodule on these two letters sees a nonzero correction operator: in odd degree $p$ it sends $z^p$ to the orbit sum of $x^{p-1}z$; at two it sends $zz$ to $xz+zx+xx$. Thus the mixed geometric Hom plane has a block precisely when the arithmetic digit is nonzero. As $r\equiv-1\pmod p$, that is precisely when $q^{p-1}\not\equiv1\pmod{p^2}$.

## 2. The exceptional binary square: integral identities

Now $n=3,p=2$. Keep $R=2T-T^2$, $D=T^2$, so $R^2=4D$, $RD=D^2=0$, and arithmetic transport multiplies $R$ by $q$. Let $C\hookrightarrow X=J\star J\twoheadrightarrow B$ be symmetric tensors and the symmetric quotient, with maps $i,o$. Use
$$
 f=oi,\quad g=oR_1i,\quad a=f-g,\quad
 G=R_1+R_2,\quad M=G+R_1R_2,\quad
 K_0=D_1+D_2+D_1R_2+D_2R_1 .
$$
The corrected swaps give $oR_1i=oR_2i$; $a$ intertwines symmetric polynomials in the leg operators. Put $s:B\to C$ for the ordinary permutation norm, so $as=2-G_B$, $sa=2-G_C$. Since $G^2=4(D_1+D_2)+2R_1R_2$,
$$
 (2-G)(2+M)=4(1-K_0).
$$
The positive-degree operator $K_0$ is nilpotent. Thus
$$
 \Psi=s(2+M_B)(1-K_{0,B})^{-1},
 \qquad a\Psi=\Psi a=4 .
$$
Let $h=oD_1(1+R_2)i$. Direct expansion also gives
$$
 aM_C=M_Ba=2g-4h .
$$
For $\lambda=(1-q)/2$, the transported map $f-qg$ equals
$$
 a\bigl[1+\lambda(M_C+\Psi h)\bigr].
$$
This is an invertible correction on $C$: every added term is induced by sums of positive-total-degree monomials in the nilpotent leg operators and permutation maps. Any sufficiently long product of those terms vanishes.

Crucially $\overline{\Psi h}=0$. In characteristic two put $\bar D_i=\bar R_i$; then $\bar K_0=\bar D_1+\bar D_2$. On the tensor expression for $h$, multiplication by $\bar M (1-\bar K_0)^{-1}$ reduces to $\bar D_1\bar D_2$, since each $\bar D_i$ is square zero. The remaining composite is $s o\bar D_1\bar D_2 i$, zero because the symmetric norm on $C$ acts as 2. The required reduction of the Weil correction is therefore $1+\bar\lambda\bar M_C$, not the identity when $q\equiv3\bmod4$.

## 3. Geometric inverse images in the binary exception

The two centers in $\bar B$ are $S=\operatorname{im}\bar a$ and $K=\ker\bar M_B$; $S\subseteq K$ by the identity for $M_Ba$. They are Weil stable: for $S$, use the displayed invertible comparison, and for $K$, note that $U=1+M$ has arithmetic covariance modulo two since $R_i^2=0\bmod2$ and $q$ is odd. In the first inverse image $\Lambda_E$ for $E=S$ or $K$, $\Psi$ has image in $2C$ since $\bar M_B$ kills $E$. Thus the divided map $V_E=\Psi/2:\Lambda_E\to C$ satisfies $V_Ea_E=a_EV_E=2$. Exactly as in the [general construction](gln-double-modification.md), the next inverse image at $\ker\bar V_E$ equals $aC$; all operations take place on the integral sheaves before projection.

On the rank-three modular standard, $\bar R=-T^2$ is the same operator as $T^2$ in characteristic two. In the divided square, $M_C$ sends the orbit sum of $zy$ to that of $xy$, and $zz$ to $xz+zx+xx$, using $Tz=y,Ty=x,Tx=0$. These images are independent and square to zero. The geometric comparison and its composite with $M_C$ give the mixed Hom plane, with a nontrivial size-two Weil block exactly at $q\equiv3\bmod4$. This is a genuine replacement for the canceled top-power test, not a different interpretation of that test.

## Checks

An independent integer word-basis calculation on the nine tensor words and six symmetric orbits verified $a\Psi=\Psi a=4$, $aM_C=2g-4h$, and evenness of every entry of $\Psi h$. It also checked the transported comparison at $q=1,3,5,7,9,27$. The construction and its base-change scope rest on the integral argument above rather than on these checks.


## A second integral inverse and an exact obstruction

In the exceptional binary case the operator $R=2T-T^2$ is not square zero. In fact no nonzero integral polynomial in $T$ of arithmetic weight $q$ can be square zero: its constant coefficient must vanish, and the coefficient $b$ of $T$ then has $b^2T^2=0$. Flatness and the nonzero modular projection of $T^2$ force $b=0$. A multiple of $T^2$ has weight $q^2$, not $q$ (for the actual $q>1$).

There is a second exact way to make the two-step inverse. Put $H=G+G^2/2+G^3/4+G^4/8$. These terms are integral: with $D_i=T_i^2$, the three quotients are $2(D_1+D_2)+R_1R_2$, $3(D_1R_2+R_1D_2)$, and $12D_1D_2$. Since $G^5=0$, one has $(2-G)(2+H)=4$; the two cubic terms cancel modulo two, so $\bar H=\bar M$. Also $2a=f(2-G_C)$ by permutation counting, so multiplying by $2+H_C$ gives $aH_C=2g$. This yields the equivalent integral comparison $1+\lambda H_C$ directly. The $K_0$-inverse above gives an independent check of the same reduction.

The included replay uses this second inverse. It checks the first comparison rank five and the restored rank six for the binary GL₃ square, and detects the block at $q=3$ but not at $q=9$. It also checks larger ranks at both odd and binary coefficient primes.

## Appendix: executable coefficient replay

```python
"""GL_n, degree p. Exact fiber checks. Python 3.9+ with assertions."""
from fractions import Fraction as Q
from itertools import permutations, product, combinations
from math import comb, factorial as fac

def tr(A): return [list(x) for x in zip(*A)]
def mul(A,B):
    nz=[[(i,v) for i,v in enumerate(row) if v] for row in B]
    C=[[0]*len(B[0]) for _ in A]
    for row,c in zip(A,C):
        for j,w in enumerate(row):
            if w:
                for i,v in nz[j]: c[i]+=w*v
    return C
def add(A,B,c=1):return [[x+c*y for x,y in zip(r,s)] for r,s in zip(A,B)]
def scale(A,c):return [[c*x for x in row] for row in A]
def I(n):return [[int(i==j) for j in range(n)] for i in range(n)]
def red(A):
    return [[(Q(x).numerator*pow(Q(x).denominator,-1,p))%p for x in row] for row in A]
def rank(A):
    A=red(A); r=0
    for j in range(len(A[0])):
        i=next((i for i in range(r,len(A)) if A[i][j]),None)
        if i is None:continue
        A[i],A[r]=A[r],A[i]
        for i in range(r+1,len(A)):
            if not A[i][j]:continue
            k=A[i][j]*pow(A[r][j],-1,p)
            A[i]=[(a-k*b)%p for a,b in zip(A[i],A[r])]
        r+=1
    return r
def zero(): return [[0]*d for _ in range(d)]
def diag(v): return [[x*int(i==j) for j in range(len(v))] for i,x in enumerate(v)]
def sortedword(w): return tuple(sorted(w))

def worddata(R):
    # Form all four maps directly from words with letterwise R.
    f=zero(); g=zero(); MC=zero(); MB=zero(); GC=zero(); GB=zero()
    choices=[[(i,v) for i,v in enumerate(row) if v] for row in tr(R)]
    for w in product(range(n),repeat=p):
        src=sortedword(w); j=index[src]; f[j][j]+=1
        Z=[i for i,x in enumerate(w) if choices[x]]
        for l in range(1,len(Z)+1):
            for mask in combinations(Z,l):
                for mov in product(*(choices[w[i]] for i in mask)):
                    v=list(w); c=1
                    for i,(b,u) in zip(mask,mov): v[i]=b; c*=u
                    v=tuple(v)
                    dst=sortedword(v); k=index[dst]
                    if v==dst:
                        MC[k][j]+=c
                        if l==p-1:GC[k][j]+=c
                    if w==src:
                        MB[k][j]+=c
                        if l==p-1:GB[k][j]+=c
                    if mask==tuple(range(p-1)):g[k][j]+=c
    s=diag([Q(sum(tuple(perm)==w for perm in permutations(w)),fac(p-1)) for w in D])
    return f,g,MC,MB,GC,GB,s

def echelon(rows):
    basis={}
    for v in red(rows):
        for i,b in sorted(basis.items()):
            if v[i]: v=[(x-v[i]*y)%p for x,y in zip(v,b)]
        if any(v):
            i=next(i for i,x in enumerate(v) if x)
            b=[x*pow(v[i],-1,p)%p for x in v]
            for j,w in list(basis.items()):
                if w[i]:basis[j]=[(x-w[i]*y)%p for x,y in zip(w,b)]
            basis[i]=b
    return basis
def lifts(A,kernel):
    if kernel:
        b=echelon(A)
        a={}
        for i in range(d):
            if i in b:continue
            a[i]=[int(i==j) for j in range(d)]
            for j,row in b.items(): a[i][j]=-row[i]
    else:a=echelon(tr(A))
    J=I(d)
    L=tr([a[i] if i in a else [p*x for x in J[i]] for i in range(d)])
    inv=I(d)
    for j in range(d):
        if j not in a:
            inv[j][j]=Q(1,p)
            for i in a: inv[j][i]=-Q(a[i][j],p)
    assert mul(inv,L)==J
    return L,inv

def arithmetic(q,f,R):
    # Basis x,...,z identifies with X^(n-1),...,1 in Z[X]/X^n
    # Arithmetic operator substitutes Y=(1+X)^q-1.
    Y=[0]+[comb(q,i) for i in range(1,n)]
    P=[[1]+[0]*(n-1)]
    for _ in range(1,n):
        P.append([sum(P[-1][k]*Y[i-k] for k in range(i+1)) for i in range(n)])
    F=tr([row[::-1] for row in P[::-1]])
    assert mul(F,R)==scale(mul(R,F),q**r)
    FB=zero()
    for j,w in enumerate(D):
        vec={():1}
        for letter in w:
            new={}
            for word,c in vec.items():
                for a in range(letter+1):
                    if F[a][letter]:
                        dst=sortedword(word+(a,))
                        new[dst]=new.get(dst,0)+c*F[a][letter]
            vec=new
        for key,c in vec.items(): FB[index[key]][j]=c
    FC=[[Q(x*f[j][j],f[i][i]) for j,x in enumerate(row)] for i,row in enumerate(FB)]
    assert all(x.denominator==1 for row in FC for x in row)
    return FC,FB

def corrected(G):
    v=G; ans=G
    for k in range(2,5):
        v=mul(v,G)
        ans=add(ans,v,Q(1,2**(k-1)))
    assert not any(map(any,mul(v,G)))
    assert all(Q(x).denominator==1 for row in ans for x in row)
    return ans

def check():
    J=I(d); P=scale(J,p)
    A=[[int(i+r==j) for j in range(n)] for i in range(n)]
    B=[[int(i+r+1==j) for j in range(n)] for i in range(n)]
    R=add(scale(A,2),B,-r) if p==2 else add(A,B,Q(-r,2))
    special=(n,p)==(3,2)
    assert mul(R,R)==scale(B,4 if special else 0)
    assert rank(R)==(1 if p==2 else 2)
    f,g,MC,MB,GC,GB,s=worddata(R)
    HC,HB=(corrected(GC),corrected(GB)) if p==2 else (GC,GB)
    if p==2:
        assert red(HC)==red(MC) and red(HB)==red(MB)
    a=add(f,g,-1)
    assert mul(s,f)==mul(f,s)==P
    assert mul(s,g)==GC and mul(g,s)==GB
    assert mul(a,HC)==scale(g,p)
    assert mul(a,HC)==mul(HB,a)
    assert not rank(mul(MB,a)) and rank(mul(HC,HC))==0
    psi=mul(s,add(P,HB))
    assert mul(psi,a)==mul(a,psi)==scale(P,p)
    defect=n-2 if p==2 else p*(n-2)-2
    assert rank(psi)==defect
    assert rank(HC)==defect+rank(R)
    if p==2:
        old=mul(a,mul(s,add(P,MB)))
        assert (old!=scale(P,p))==special
        assert (mul(a,MC)!=scale(g,p))==special
        if special:
            err=add(mul(a,MC),g,-2)
            assert err[index[(0,2)]][index[(2,2)]]==-4
            assert err[index[(0,0)]][index[(2,2)]]==4
    ranks=[]
    for A,kernel in [(a,False),(MB,True)]:
        L,inv=lifts(A,kernel)
        assert rank(mul(MB,L))==0
        U=mul(inv,a)
        V=scale(mul(psi,L),Q(1,p))
        assert mul(L,U)==a and mul(U,V)==mul(V,U)==P
        assert rank(U)+rank(V)==d
        if not kernel: assert rank(U)==d-defect
        ranks.append(rank(U))
    q=3 if p==2 else 2
    digits=[]
    for b in [q,q**p]:
        FC,FB=arithmetic(b,f,R)
        lam=(1-b**(r*(p-1)))//p
        assert lam%p==((b**(p-1)-1)//p)%p
        assert ((1-b**(z*(p-1)))//p)%p==0
        assert mul(FB,a)==mul(a,mul(add(J,HC,lam),FC))
        assert rank(add(mul(FC,HC),mul(HC,FC),-1))==0
        W=mul(add(J,HC,lam),FC)
        assert red(mul(W,HC))==red(mul(HC,FC))
        assert rank([sum(J,[]),sum(HC,[])])==2
        digits.append(lam%p)
    assert digits[-1]==0 and digits[0]!=0
    print('n,p',n,p,'first S/K',*ranks,'second',d,'rank H',rank(HC),'q,digits',q,*digits)

if not __debug__: raise RuntimeError('Enable assertions')
for n,p in [(3,2),(5,2),(7,2),(4,3),(7,3),(6,5)]:
    z=n-1;r=n-2
    D=sorted(set(sortedword(w) for w in product(range(n),repeat=p)))
    d=len(D);index={w:j for j,w in enumerate(D)}
    assert d==comb(n+p-1,p)
    check()
print('All checks passed.')

```
