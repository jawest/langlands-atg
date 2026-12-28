# A divided square distinguishes two Tate lattices with identical sampled reduction

Coefficient prime $p$, residue cardinality $q$ prime to $p$, $k=\overline{\mathbb F}_p$. Use arithmetic Frobenius. The input is the $D=p$, $N=1$ modification of [Pure Tate precision](https://github.com/jawest/langlands-atg/blob/main/paper/pure-tate-precision.md), §§1–3. The second comparison below uses the **geometric** quotient and tensor-induced symmetry as in [Split GLₙ Weil thresholds](https://github.com/jawest/langlands-atg/blob/main/paper/split-gln-weil-thresholds.md), §§1–4. The distinction between algebraic and sampled invariants follows the [GL₃ control](https://github.com/jawest/langlands-atg/blob/main/paper/modular-gl3-monodromy.md). The [rank-three example](tate-divided-square-sample-obstruction.md) does not have regular GL₃ monodromy.

## Result

Inside a single rational symmetric power of the covariant Tate module of a split multiplicative elliptic curve there are two Galois-stable lattices, with integral algebraic additive actions, satisfying all the following.

* In suitable markings the adapted Frobenius matrices coincide exactly and all inertia matrices coincide modulo $p$.
* For the two reduced **polynomial** actions $W_1,W_p$, the line $L_*=\operatorname{im}(T-1)^{p-1}$ from their common sampled generator is fixed by the additive group and has Frobenius one. Put
  \[
  H_c=\operatorname{Hom}_{\mathbb G_a}(L_*^{\otimes2},\Gamma^2 W_c),
  \qquad \Gamma^2 W=(W^{\otimes2})^{\mathfrak S_2}.
  \]
  Then
  \[
  \boxed{\dim H_1=2+\lfloor p/2\rfloor,\qquad \dim H_p=3+\lfloor p/2\rfloor.}
  \]
  At divided degree one both dimensions are two. Testing only the generator in degree two gives the larger answer in **both** cases.
* For $p=2,q=3$ the divided-square answers are three and four, while ordinary symmetric squares give three in both cases. For $p=3,q=2$ the larger Hom has an additional nontrivial size-two Frobenius block at eigenvalue one. The smaller Hom has semisimple Frobenius.
* A pair of explicitly constructed objects in the split $\mathrm{GL}_2$ BRR quotient realizes these algebraic Hom dimensions. Its tensor-induced Frobenius is semisimple on these Hom spaces. In odd characteristic the Tate block, when present, needs an additional Weil arrow modification described below.

Thus one bit of missing generator precision can change an **unmarked** invariant. The reduced Galois representation by itself cannot supply this distinction. The action over the polynomial ring before reduction is essential.

## 1. Actual Tate inputs and the additive action

Let $K=\mathbb F_q((s))$ and take the Tate curve of parameter $s$. As in the cited Tate note and [Tate, *A review of non-Archimedean elliptic functions*, Theorem 1 and pp. 18–19](https://people.math.harvard.edu/~ctm/home/text/others/tate/tate-unif/tate-unif.pdf), compatible $p$-power roots of $s$ and of unity give a basis $x,y$ with
$$
 \tau_t x=x+ty,\quad \tau_t y=y,\quad F x=x,\quad F y=qy.
$$
The same adapted lift fixes the chosen roots of $s$ on both inputs. It is a choice. The Kummer parameter is primitive since the extension adjoining the $p^r$-th root of the uniformizer has degree $p^r$ over the unramified tower. In $\operatorname{Sym}^p(T_p E_s\otimes\mathbb Q_p)$ identify $X^j=x^j y^{p-j}$. Then
$$
 R(t)f=f(X+t),\qquad Ff=q^p f(X/q),\qquad F R(t)F^{-1}=R(qt).
$$
These are lattices in a geometric rational representation. We make no assertion of two canonical integral cohomology models.

Let $B=\mathbb Z_p[X]_{\le p}$ and $\Lambda=\{f\in B:(R(1)-1)f\in pB\}$. For $c=1,p$ take $\Lambda_c=\mathbb Z_p+c\Lambda$. Modulo $p$, the kernel of the first difference on polynomials through degree $p$ is spanned by $1,X^p-X$, by removing the top term and taking the leading difference below $p$. Thus an integral basis of $\Lambda_c$ is
$$
 x_0=\frac{1}{(p-1)!},\quad
 v_i=\frac{cp X^{i+1}}{(i+1)!}\ (0\le i\le p-2),\qquad
 v_{p-1}=\frac{c(X^p-X)}{(p-1)!}.
$$
The coefficient maps of $R(t)$ preserve $B$ and commute with the first difference, so they preserve both lattices. Frobenius is integral invertible on them. Indeed $F$ scales $x_0$ by $q^p$, scales $v_i$ by $q^{p-1-i}$ for $i<p-1$, and
$$
 Fv_{p-1}=v_{p-1}+\frac{1-q^{p-1}}{p(p-1)!}v_0.
$$
The fraction is integral by Fermat. These matrices agree exactly. The common markings identify the constant column and scale nonconstant polynomials by $c$. The only change to $R(t)$ is in the constant row. At $t\in\mathbb Z_p$ its change is divisible by $p$ because $t^p-t\in p\mathbb Z_p$. The generator difference has valuation exactly one on $v_0$. Together with $F$ this gives identical reduced Galois matrices.

For the algebraic calculation put $\eta=\bar c\in\{1,0\}$, write $x_0$ also for its reduction, and change coordinates **after reduction** to
$$
 w_i=v_i\quad(i\ne p-2),\qquad w_{p-2}=v_{p-2}-\eta x_0.
$$
Binomial expansion gives
$$
 R_\eta(t)x_0=x_0,\qquad
 R_\eta(t)w_i=\sum_{j=0}^i\frac{t^{i-j}}{(i-j)!}w_j+
 \mathbf 1_{i=p-1}\eta t^p x_0. \tag{1}
$$
In the original marking the last column has $\eta(t^p-t)x_0$ instead. No factorial divisible by $p$ occurs in (1).

In the original basis $T=R(1)$ has the trivial summand $x_0$ and a single block of length $p$ on the $v_i$, since the subleading coefficients are one. Thus $L_*=k v_0$. For $p=2$ this is $k(w_0+\eta x_0)$, so replacing it thoughtlessly by $kw_0$ would change the marked line. Its Frobenius scalar is $q^{p-1}=1$ in $k$. The kernel of $T-1$ is two-dimensional, unlike the regular standard object. In degree one (1) has exactly the fixed plane $\langle x_0,w_0\rangle$ by the coefficient of $t$.

## 2. A signed basis in divided degree two

Use $[u,v]=u\otimes v+v\otimes u$ for distinct letters. Define
$$
 Q_j=\sum_{i=0}^j(-1)^i w_i\otimes w_{j-i}\qquad(0\le j\le p-1).
$$
Keep even $j$ for odd $p$ and both indices for $p=2$. Then a basis of $H_c$, after evaluating on $v_0^{\otimes2}$, is
$$
 x_0^{\otimes2},\quad [x_0,w_0],\quad Q_j\ \text{as above, omitting }Q_{p-1}\text{ when }\eta=1.
$$

**Proof.** The linear coefficient of the tensor action is $D\otimes1+1\otimes D$ with $Dw_i=w_{i-1}$, $Dw_0=Dx_0=0$. In the block tensor square, grade by sum $j$ of the indices. At $j<p$ neighboring coefficients must be negatives, giving exactly $Q_j$. At $j\ge p$ the first available index $j-p+1$ is positive, and the output with first index $j-p$ has only one source. Its vanishing propagates along the entire diagonal. The swap acts on $Q_j$ by $(-1)^j$. The constant and mixed pieces of the divided square give the two other listed vectors.

To check the **full** algebraic action, ignore the exceptional term in (1) first. Every $Q_j$ has action of degree $\le j<p$ there, and the coefficient of order $l\le j$ is the $l$-th power of the tensor derivative divided by $l!$. All positive coefficients vanish. Restoring the exceptional term affects only the endpoint letters in $Q_{p-1}$, giving
$$
 (R_\eta(t)^{\otimes2}-1)Q_{p-1}=\eta t^p [x_0,w_0].
$$
No other candidate has a contribution there. This proves the basis and the dimension formula. The generator-only answer follows also because the common length-$p$ block is the regular representation of the cyclic group of order $p$ in characteristic $p$. Its divided-square permutation basis has $1+\lfloor p/2\rfloor$ translation orbits of unordered pairs with repetition, plus one mixed and one constant orbit in the full module.

**Binary control.** In the original basis $x_0,y=v_0,z=v_1$ we have $z\mapsto z+ty+\eta(t^2+t)x_0$ and $x_0,y$ fixed. Thus $[y,z]$ picks up $\eta(t^2+t)[x_0,y]$, zero at the sampled generator and nonzero as a polynomial for $\eta=1$. The ordinary symmetric algebra in degree two has fixed space $\langle x_0^2,x_0y,y^2\rangle$ in both cases. Indeed a nonzero coefficient of $z^2$ would give a $t^2 y^2$ term which the other terms cannot cancel, and then a linear $z$ term would multiply the nonzero shift in a polynomial domain. For odd $p$ the two square functors are isomorphic using the invertible $2!$.

## 3. Normalized Frobenius on the Tate probe

Write $\gamma=\overline{(1-q^{p-1})/(p(p-1)!)}$. The source line scalar is one, so on Hom the operator is the restriction of $F^{\otimes2}$. At $p=2$, $F=T^\gamma$ in the common marking using $\gamma\in\mathbb F_2$. It acts trivially on both invariant spaces.

For odd $p$, $F$ scales $w_i$ for $i<p-1$ by $q^{p-1-i}$, since $q^p=q$ in $k$, and $F w_{p-1}=w_{p-1}+\gamma w_0$. On $x_0^{\otimes2},[x_0,w_0]$ the eigenvalues are $q^2,q$. For $j<p-1$ the eigenvalue on $Q_j$ is $q^{2p-2-j}$. Only $H_p$ contains the last vector and
$$
 FQ_{p-1}=Q_{p-1}+2\gamma Q_0.
$$
Hence there is a size-two block exactly when $q^{p-1}\not\equiv1\bmod p^2$ on the larger space. For $p=3,q=2$, $\gamma=1$ and $Q_2\mapsto Q_2-Q_0$. For $q=8$ the same reduced $q\bmod3$ gives $\gamma=0$. These controls concern the full polynomial invariant spaces. The finite generator and its Frobenius together are identical between the two lattices for each fixed $q$.

## 4. A separate split GL₂ quotient realization

Use the BRR geometric equivalence and the tensor-induced arithmetic conventions of [Split GLₙ Weil thresholds, §§1–4](https://github.com/jawest/langlands-atg/blob/main/paper/split-gln-weil-thresholds.md). For split $\mathrm{GL}_2$ the two lattice quotients in BRR Theorem 5.4 are free and the type A bound is $p>1$. The group in the equivalence is $C=\mathbb G_m\times U$, $U=\{1+tN\}\cong\mathbb G_a$ with $N^2=0$. Use the corrected commutor, which is the negative of the raw fusion exchange for two standard GL₂ legs, and use actual tensor kernels for divided powers.

Let $J$ be the projected standard, $L=\ker(m_J-1)$ its actual monodromy line and $A=J\otimes L^\vee$ in the quotient, with $\otimes$ denoting quotient convolution. Its representation has scalar weight zero and basis $e,f$ with $f\mapsto f+te$, $e$ fixed. For $k(q)$ use the unit with arithmetic Weil scalar $q$. Form
$$
 B_0=k(q)\oplus\operatorname{Sym}^{p-1} A,\qquad
 B_1=k(q)\otimes\Gamma^p A,\qquad
 L_\eta=\operatorname{im}(m_{B_\eta}-1)^{p-1}.
$$
Here $k(q)$ in the first expression denotes its one-dimensional underlying unit object with that Weil structure. Both $B_\eta$ have central weight zero. The geometric Hom
$$
 \operatorname{Hom}_{\mathcal P^0}(L_\eta^{\otimes2},\Gamma^2 B_\eta)
$$
has precisely the dimension computed in §2 for the corresponding $\eta$.

Indeed for $B_0$ identify $w_i=e^{p-1-i}f^i/i!$ and use the extra line for $x_0$. For $B_1$ let $E_j$ be the sum of distinct words with $j$ letters $f$ in length $p$. The coefficient of $t^l E_{j-l}$ on $E_j$ is $\binom{p-j+l}{l}$. With
$$
 w_i=\frac{(-1)^i}{i!}E_{i+1},\qquad
 x_0=\frac{(-1)^{p-1}}{(p-1)!}E_0
$$
this is exactly (1). For $l\le i$ use $\binom{p-i-1+l}{l}=(-1)^l\binom{i}{l}$ in $k$. A pure $E_0$ term of positive order occurs only from $E_p$, with coefficient as in (1). The monodromy line maps to the indicated image line. Since the scalar center acts trivially, full $C$-Hom equals the additive invariant probe. This comparison uses explicit objects constructed **in the quotient**. No equivalence from Tate lattices to Satake objects is asserted.

**Arithmetic boundary.** Choose the tensor-fiber identification of the split note. The normalized Frobenius on $A$ conjugates $1+N$ to $1+qN$ and fixes $e$. It is upper triangular with diagonal $1,q^{-1}$, and the freedom to multiply by a centralizer element removes the off-diagonal entry simultaneously on tensor constructions. This changes no Hom operator. Thus tensor-induced Frobenius on $B_\eta$ is diagonal in the displayed coordinates, with weights $q$ on $x_0$ and $q^{-i}$ on $w_i$. The line $L_\eta$ has scalar one. Consequently these geometric Hom actions give the diagonal part of §3. At $p=2$ they agree on Hom, and at odd $p$ they agree on Hom unless $\eta=0$ and $\gamma\ne0$.

In the latter case the size-two block cannot arise from these specified tensor-induced Weil arrows, since the diagonal action is semisimple. An explicit extra choice at odd $p$ realizes the Tate matrix: postcompose the Weil arrow on $B_\eta$ with the $C$-automorphism $1+\gamma E$ where $Ew_{p-1}=w_0$ and $E$ vanishes on the other displayed basis vectors. This commutes with the whole additive action because $w_0$ is fixed and the top covector is preserved. The equivalence therefore supplies an actual quotient morphism. Its choice requires the Tate scalar $\gamma$. This is an independently specified Weil structure, with no assertion of an arithmetic Satake comparison theorem supplying it.

Finally, neither reduced Tate generator is regular in rank $p+1$; its type is $(p,1)$. In particular the binary example is outside the standard regular GL₃ formula. If one instead assigns the full matrix centralizer of the **sampled** $T$ to both inputs, the identical matrices give identical centralizers and tests. The separating datum is the specified algebraic additive action.

## Replay

Run the Python 3.9+ appendix with assertions enabled. The standard-library code derives the coefficient matrices by rational triangular division in the actual lattices, checks exact common Frobenius and equal reduced samples, verifies arithmetic covariance, and compares (1) to the ordinary and divided GL₂ models. It computes all tensor coefficient equations, generator ranks and the signed Frobenius actions on the proposed bases. It does not implement the geometric equivalence. Tested $(p,q)$ are $(2,3),(2,5),(3,2),(3,8),(5,2),(5,11),(7,3)$.

Source blobs consulted in jawest/langlands-atg are `bd3150d1fcca8bfbe9582534f4a50332fa0361b4` (pure Tate), `cff6563921a887f942eee29751f7aef2bc921a49` (split GLₙ), and `e8e53f8009b595c77d76c54d754b39bc51fbc5f8` (modular GL₃).


## Appendix: executable checks

```python
#!/usr/bin/env python3
"""Divided-square probe on two Tate lattices. Python 3.9+, no packages."""
from fractions import Fraction as Q
from math import comb, factorial as fac

def red(x,p):
    x=Q(x)
    assert x.denominator%p
    return x.numerator*pow(x.denominator,-1,p)%p

def rank(vectors,p):
    # Columns or rows, the rank is the same.
    basis={}
    for v in vectors:
        v=[x%p for x in v]
        for j in sorted(basis):
            if v[j]:
                v=[(x-v[j]*y)%p for x,y in zip(v,basis[j])]
        if any(v):
            j=next(i for i,x in enumerate(v) if x)
            basis[j]=[x*pow(v[j],-1,p)%p for x in v]
    return len(basis)

def check(p,q,c):
    assert q%p and c in (1,p)
    n=p+1
    I=range(n)
    a=c%p
    def unit(i):
        return [int(i==j) for j in I]
    def lin(u,v,b=1):
        return [x+b*y for x,y in zip(u,v)]
    def scaled(v,b):
        return [b*x for x in v]
    def basis(adapt):
        B=[scaled(unit(0),Q(1,fac(p-1)))]
        B += [scaled(unit(j),Q(c*p,fac(j))) for j in range(1,p)]
        B += [scaled(lin(unit(p),unit(1),-1),Q(c,fac(p-1)))]
        if adapt:
            B[p-1]=lin(B[p-1],B[0],-c)
        return B
    def action(B,degree):
        # Columns computed in Q[X], descending triangular division.
        out=[]
        for f in B:
            if degree is None:
                r=[x*q**(p-j) for j,x in enumerate(f)]
            else:
                r=[sum(f[j]*comb(j,degree) for j in I if j==i+degree) for i in I]
            y=[0]*n
            for j in reversed(I):
                y[j]=Q(r[j])/B[j][j]
                r=lin(r,B[j],-y[j])
                red(y[j],p)
            assert not any(r)
            out.append(y)
        return out
    def mod(A):
        return [[red(x,p) for x in v] for v in A]
    def total(A):
        return [[sum(M[i][j] for M in A) for j in I] for i in I]
    raw=basis(False)
    T=mod(total([action(raw,j) for j in I]))
    F=action(raw,None)
    adapted=basis(True)
    R=[mod(action(adapted,k)) for k in I]
    P=mod(action(adapted,None))
    g=red(Q(1-q**(p-1),p*fac(p-1)),p)
    assert R[0]==[unit(i) for i in I]
    # Independent centralizer comparison. Coordinates are x,w_0,...,w_{p-1}.
    for i in I:
        for k in I:
            v=[0]*n
            if i==0:
                v[0]=int(k==0)
            elif a:
                # Divided p: E_i changes to binom(p-i+k,k) E_{i-k}.
                u=lambda h: Q((-1)**(h-1),fac(h-1)) if h else Q((-1)**(p-1),fac(p-1))
                if k<=i:
                    v[i-k]=red(comb(p-i+k,k)*u(i)/u(i-k),p)
            elif k<i:
                # Ordinary p-1 in basis normalized by factorials.
                v[i-k]=red(Q(comb(i-1,k)*fac(i-1-k),fac(i-1)),p)
            assert R[k][i]==v
    def act(A,v):
        return [sum(x*A[i][j] for i,x in enumerate(v))%p for j in I]
    for k in I:
        for v in I:
            assert act(P,R[k][v])==[x*pow(q,k,p)%p for x in act(R[k],P[v])]
    for i in I:
        e=scaled(unit(i),q if i==0 else pow(q,p-i,p))
        if i==p:
            e=lin(e,unit(1),g)
            if p==2: e=lin(e,unit(0),g*a)
        assert [x%p for x in e]==P[i]
    # Work in tensor orbit sums (divided) and monomials (ordinary).
    pairs=[(i,j) for i in I for j in range(i,n)]
    m=len(pairs)
    def square(A,divided):
        out=[[[0]*m for _ in pairs] for _ in range(2*len(A)-1)]
        for col,(i,j) in enumerate(pairs):
            src=[(i,j)]+([(j,i)] if divided and i!=j else [])
            for row,(u,v) in enumerate(pairs):
                dst=[(u,v)]+([(v,u)] if not divided and u!=v else [])
                for l,B in enumerate(A):
                    for h,C in enumerate(A):
                        out[l+h][row][col]+=sum(B[x][y]*C[z][w] for x,z in src for y,w in dst)
        return out
    A=square(R,True)
    joint=[r for M in A[1:] for r in M]
    single=[[sum(M[i][j] for M in A[1:]) for j in range(m)] for i in range(m)]
    ordinary=[r for M in square(R,False)[1:] for r in M]
    # Explicit invariant basis, using ordered tensor coefficients.
    vecs=[[int(x==0 and y==0) for x,y in pairs],
          [int(x==0 and y==1) for x,y in pairs]]
    for k in range(p):
        if k%2 and p!=2: continue
        if k==p-1 and a: continue
        vecs.append([(-1)**(x-1) if x and x+y==k+2 else 0 for x,y in pairs])
    def image(M,v):
        return [sum(x*y for x,y in zip(r,v))%p for r in M]
    assert all(not any(image(joint,v)) for v in vecs)
    r=len(vecs)
    assert r==rank(vecs,p)==m-rank(joint,p)==2+p//2+1-a
    assert m-rank(single,p)==r+a
    assert m-rank(ordinary,p)==(3 if p==2 else r)
    FP=square([P],True)[0]
    expected=[scaled(vecs[0],q*q),scaled(vecs[1],q)]
    for i in range(2,r):
        k=2*(i-2) if p>2 else i-2
        v=scaled(vecs[i],q**(2*p-2-k))
        if k==p-1: v=lin(v,vecs[2],2*g)
        expected.append(v)
    assert all(image(FP,v)==[x%p for x in w] for v,w in zip(vecs,expected))
    minus=[lin(image(FP,v),v,-1) for v in vecs]
    return T,F,(r,m-rank(single,p),m-rank(ordinary,p),rank(minus,p))

if __name__=="__main__":
    if not __debug__: raise RuntimeError("Run with assertions enabled")
    print("p q | divided, generator-only, ordinary, rank(F-I) on divided | c=1 then c=p")
    for p,q in [(2,3),(2,5),(3,2),(3,8),(5,2),(5,11),(7,3)]:
        A,F,u=check(p,q,1)
        B,G,v=check(p,q,p)
        assert A==B and F==G
        print(p,q,u,v,flush=True)
    print("All checks passed.")

```
