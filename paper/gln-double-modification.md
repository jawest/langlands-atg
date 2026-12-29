# A two-step elementary modification for the split GLₙ standard

This extends the [GL₃ double modification](gl3-double-modification.md). Let $n\ge2$, $p$ any coefficient prime, $q$ a prime power prime to $p$, $\mathcal O=\mathbf Z_p$, $k=\overline{\mathbf F}_p$. Work with split data over $\mathbf F_q$, a primitive pro-$p$ tame generator and a common lift of arithmetic Frobenius fixing the chosen tame roots of the parameter. Use perverse nearby cycles without a half twist and denote arithmetic transport by $w:F^*Y\to Y$. A bar denotes reduction modulo $p$, extended to $k$ when applying the modular regular projection $\Pi$.

## Statement

Let $J$ be the integral central sheaf of the standard minuscule $\mathcal O_{\mathbf P^{n-1}}[n-1]$. Write
$$
 T=m_J-1,\quad R=T^{n-1},\quad X=J^{\star p},\quad
 i:C\hookrightarrow X,\quad o:X\twoheadrightarrow B
$$
for nearby monodromy minus identity, its highest potentially nonzero power, the flag convolution power, the inclusion of symmetric tensors and the ordinary symmetric quotient. Use the corrected adjacent transpositions. An elementary modification in a flat object is the inverse image of a specified subobject of its reduction.

Set $R_i$ equal to $R$ on leg $i$ and put
$$
 U=\prod_i(1+R_i),\quad M=U-1,\quad G=\sum_{|S|=p-1}\prod_{i\in S}R_i,\quad
 H=\begin{cases}G&p>2,\\ M=G+R_1R_2&p=2.\end{cases}
$$
Use subscripts $C,B$ for restriction and descent. The auxiliary $U$ is built leg by leg. The actual nearby monodromy of the power uses $1+T_i$ instead. Define
$$
 f=oi,\quad g=oR_1\cdots R_{p-1}i,\quad a=f-g,\qquad
 S=\operatorname{im}\bar a,\quad K=\ker\bar M_B.
$$

**Theorem.** We have $S\subset K$. For any Weil-stable $S\subseteq E\subseteq K$, take $\Lambda_E$ at $E$ in $B$. A second elementary modification in $\Lambda_E$ at the kernel of the divided map of §3 is exactly $\mathcal D=aC$ and $a:C\to\mathcal D$ is an isomorphism of geometric objects. With $L=\ker\Pi\bar T$ and $A=\Pi\bar J\otimes L^\vee$, projection of the reduction of $\mathcal D$, normalized by $(L^\vee)^{\otimes p}$, identifies with $\Gamma^p A$ with arrow
$$
    (1+\bar\lambda H_*)w_{\Gamma^p A},
    \qquad H_*=\Pi\bar H_C\text{ with the same normalization},\qquad
    \lambda=\frac{1-q^{(n-1)(p-1)}}{p}.                            \tag{1}
$$
Here $H_*^2=0$ and $\operatorname{rank}H_*=n-1$. The change yields a nontrivial size-two block on the indicated mixed Hom plane precisely when
$$
       p\nmid(n-1)\quad\text{and}\quad q^{p-1}\not\equiv1\pmod{p^2}.
$$
The correction vanishes for every $q$ when $n\equiv1\bmod p$.

Put $d=\binom{n+p-1}p$, $c=\binom{n+p-2}p$. The first comparison $C\to\Lambda_E$ has the following ranks after reduction and projection:
$$
 \operatorname{rank}_S=d-(n-2),\qquad
 \operatorname{rank}_K=d-(c-n+1).
$$
Thus $n=2$ already has full projected comparison after one step. For $n>2$ no single elementary inverse image in $B$ through which this particular $a$ factors can achieve it. This is a minimality statement for the given comparison.

## 1. Integral input

Use [Achar–Riche, Central sheaves on affine flag varieties](https://lmbp.uca.fr/~riche/central.pdf) (Book, consulted SHA-256 f3a0fea7fc1e015475024c2e1783ecdc056d763d80cff0483f6735c600fd21cc) and [Bezrukavnikov–Riche–Rider, v2](https://arxiv.org/pdf/2005.05583v2) (BRR). The details that permit the calculation before projection are as follows.

* Book §5.3.1 carries Chapters 2–4 over to the étale coefficients of §9.5.1, including $\mathcal O$. The central functor is perverse exact by Lemma 2.4.5. Use §9.5.2 for simultaneous transport and Remark 5.3.1, Corollary 9.5.3 for the inverse rotation convention. In particular $w_J F^*(m_J)=m_J^q w_J$. Here flat means that $p$ is monic in the ordinary perverse heart. The multiplication triangle gives perverse reduction on flat objects and exact reduction on sequences of flat objects. For finite residue coefficients one may use restriction of scalars in this heart, exact by stalks and costalks, fully faithful by derived adjunction since derived reduction of a restricted residue object $E$ is $E\oplus E[1]$.
* Derived reduction is compatible with the nearby-cycle diagram by the cone of $p$, geometric generic pullback, direct image and special restriction of §9.5.1. For finite coefficients restriction of scalars commutes with the direct image by adjunction. For convolution use the derived external product on the smooth torsor, descent and proper pushforward. The centrality and tensor comparisons in Book Proposition 3.2.1, Theorems 3.2.3 and 3.4.1 use (3.2.3), (3.4.2), Lemma 2.4.2 and Corollary 2.4.3. Smooth and proper base change and the relative external product comparison restricted along the diagonal commute with coefficient change and simultaneous transport of the split diagram.
* Spherical powers through degree $p$ are perverse by the flat-stalk factor in Book Lemma 1.3.2 and the discussion following it. Their spherical total cohomology is the ordinary tensor power of a free rank-$n$ module, with permutations the ordinary flips by §§1.3.3–4. The standard component has parity $n-1$ so the corrected exchange is $(-1)^{n-1}$ times the raw fusion exchange, once per adjacent pair. This matters over $\mathbf Z_2$ even though both signs later coincide. The simultaneous difference map out of the tensor power has saturated image on each content orbit: restrict word differences to a spanning tree for the adjacent swaps and recover all other differences by integral sums along paths. The incoming relations have free orbit quotient. By exact faithful spherical total cohomology (Proposition 1.3.4), all kernels, images and cokernels in these two diagrams are flat. The same holds for their central images by exactness. By Theorems 3.4.1 and 3.5.1 on these perverse powers these are exactly the flag diagrams defining $i,o$, so they reduce to the required maps. Naturality in the flag argument of Theorem 3.2.3 and involutivity give interchange of individual $T_i$ by adjacent transpositions. This only uses associativity in derived convolution.
* Apply BRR §§4.3, 5.1, Proposition 5.2, Theorem 5.4, Propositions 3.1, 5.8, Corollary 9.3 and Proposition 9.4 **after reduction**. The type A bound is $p>1$ and both lattice quotients are free. No very-good-prime condition is needed on this branch. The projection is exact and keeps point simples of length zero. Under the monoidal comparison with restriction to the regular centralizer, $\Pi\bar J$ is the standard $W$, with regular $m_J$ and ordinary projected flips.

### Why $R$ is a primitive integral point map

Book §2.2.4, (2.2.11)–(2.2.12) gives the minuscule family with a chart $x_1\cdots x_n=t$ meeting every special-fiber Iwahori orbit and the unique length-zero point $z$ in this component. Thus the support has dimension at most $n-1$. On any Iwahori perverse subquotient the rotation difference lowers the dimension of support by at least one. Indeed restrict within the support to its open top-dimensional orbits. This restriction is exact, and there the object is a shifted constant local system since orbit stabilizers are connected. Rotation preserves each orbit and has trivial monodromy there. Apply naturality of the rotation morphism to the successive images (Book Lemma 2.4.1 and its proof, §9.5.3, BRR (4.3)). Equivalently on an open orbit the action map pulls the constant object back to a constant object, also for torsion coefficients. This argument bounds images in the perverse heart without inferring vanishing of a morphism just from its ordinary stalk cohomology.

It follows integrally that $T^n=0$, $\operatorname{im}R$ is supported at $z$, $R^2=0$ and
$$
 w_JF^*(R)w_J^{-1}=((1+T)^q-1)^{n-1}=q^{n-1}R.
$$
Let $I=j_*{}^pH^0j^!J$ for the point inclusion. This is the maximal point subobject by adjunction. Applying $j^!$ shows $J/I$ has no point subobject, hence is flat since its $p$-kernel would be supported at $z$. The point module is free since $J$ is flat. Rotation gives $TI=0$. Therefore $\Pi\bar I$ injects into $\ker\Pi\bar T$ and contains $\operatorname{im}\Pi\bar R$, which is that same nonzero line by the regular block. It follows that $I$ has rank one, and the induced $J\to I$ is epic by reduction and Nakayama at the point. With the twist this gives a Weil epimorphism $J\to I(1-n)$. This proves primitivity integrally.

## 2. A single identity for both parities

Write $e_j$ for the sum of square-free products of $j$ distinct $R_i$ and $g_j=o R_1\cdots R_j i$. All sandwiches of the same size coincide. The $R_i$ commute and square to zero. For odd $p$,
$$
 H=\frac{M^{p-1}-\frac{p-1}2 M^p}{(p-1)!}.
$$
Indeed the ordered decompositions of a $(p-1)$-set into $p-1$ nonempty subsets number $(p-1)!$. For the full set the corresponding number is $(p-1)!\binom p2$, and $M^p=p!e_p$. For $p=2$ just use $H=M$. In particular $H$ kills $\ker M$ also after reduction.

The identities needed for the comparison are
$$
 M_Ba=\sum_{j=1}^{p-1}\binom pj g_j,\qquad a H_C=p g,\qquad
 w_B F^*a=a(1+\lambda H_C)w_C.                                   \tag{2}
$$
For the first equation the full product occurs once on each side of the subtraction. In the second, at odd $p$, $fG_C=pg$ and $gG_C=0$ since any two $(p-1)$-sets intersect. At two the first identity gives $M_Ba=2g$, and $a$ intertwines every symmetric polynomial in the $R_i$ because the $R_i$ commute. This last observation gives $aM_C=2g$ too. Using $G$ alone at two would leave a spurious $-oR_1R_2i$. For the last equation in (2), $g$ has arithmetic weight $q^{(n-1)(p-1)}$ by §1. Since $H$ is nilpotent, $\mathcal D$ is Weil stable. So are $S,K$ since $U$ is carried to $U^{q^{n-1}}$ and the exponent is prime to $p$. The first identity in (2) gives $S\subset K$.

Define the normalized permutation sum $s:B\to C$ by
$$
 i\circ s\circ o=\frac1{(p-1)!}\sum_{\sigma\in\mathfrak S_p}\sigma .
$$
This uses a unit denominator. The displayed sum factors by the two universal properties. Then
$$
 sf=fs=p,\qquad sg=G_C,\qquad gs=G_B.
$$
Indeed moving each permutation past the product of $p-1$ legs gives each omitted position $(p-1)!$ times. Hence $sa=p-G_C$, $as=p-G_B$. The key algebra identity on $X$ is
$$
                    (p-G)(p+H)=p^2.
$$
For odd $p$, $G^2=0$. For $p=2$, put $D_2=R_1R_2$. Then $G^2=2D_2$, $GD_2=0$ and $(2-G)(2+G+D_2)=4$. Thus
$$
          \Psi=s(p+H_B),\qquad a\Psi=p^2\,\mathrm{id}_B,\qquad
          \Psi a=p^2\,\mathrm{id}_C .                             \tag{3}
$$
The last equality uses $H_Ba=aH_C$. This proves monicity of $a$ by flatness of $C$, and $p^2B\subset\mathcal D$.

## 3. Two inverse images before projection

Take $\Lambda_E=B\times_{\bar B}E$ with $S\subseteq E\subseteq K$, and factor $a$ as $a_E:C\to\Lambda_E$. We have $pB\subseteq\Lambda_E\subseteq B$. This is flat, with exact sequence
$$
   0\longrightarrow\bar B/E\xrightarrow{\ p\ }\bar\Lambda_E
          \longrightarrow E\longrightarrow0
$$
since $pB/p\Lambda_E\simeq B/\Lambda_E$. In particular both projected fibers of $a_E$ have dimension $d$.

As $\bar H_B$ kills $K$, the map $\Psi|_{\Lambda_E}$ factors through $pC$. Divide by $p$ in the flat target to get $V_E:\Lambda_E\to C$. Then
$$
             V_Ea_E=p,\qquad a_EV_E=p
$$
by (3) and cancellation of $p$. Thus $p\Lambda_E\subset\mathcal D$ and $V_E^{-1}(pC)=\mathcal D$. The second center is precisely $\ker\bar V_E=\operatorname{im}\bar a_E$. It is Weil stable by (2). This describes $\mathcal D$ by two inverse images using integral maps, without dividing a modular morphism. Its reduction can be computed from the image in $B/p^3B$ and ordinary quotient by $p$ since $p^3B\subset p\mathcal D$. This sufficiency bound on the diagram differs from the two digits of $q$ in (1).

Equation (2) transports the induced arrow through $C\simeq\mathcal D$. The operator $H$ reduces to a square-zero operator. For odd $p$ it has arithmetic weight $q^{(n-1)(p-1)}\equiv1\bmod p$. At two the terms $G,D_2$ can have different integral weights, both odd. Thus $H_*$ commutes with arithmetic transport in the required sense. This proves (1) by exact projection and common tensor normalization.

## 4. Rank formulas and the obstruction to a single step

The kernel of $\bar a_E$ identifies under $C\simeq\mathcal D$ with $p\Lambda_E/p\mathcal D\simeq\Lambda_E/\mathcal D$. For $\Lambda_S=\mathcal D+pB$, this kernel corresponds to $\operatorname{im}\bar\Psi$ by (3). For larger $E$ the extra quotient $\Lambda_E/\Lambda_S=E/S$ adds exactly its projected dimension to the defect. Even without $E\subseteq K$, enlarging an admissible center factors the comparison through the smallest one at $S$, so the first rank cannot increase.

In the BRR fiber choose a Jordan basis $x,y_1,\ldots,y_{n-2},z$, in order from bottom to top. Thus $Rz=x$ and the other letters are killed. Use $E_w$ for the orbit sum of a word and $b_w$ for its monomial. We suppress scalar weights. In characteristic $p$,
$$
 \Pi S=\left\langle x^p,\ y_j^p,\ z^p-x^{p-1}z,\ x^{p-1}y_j\right\rangle,\qquad
 \Pi K=k[x,y_1,\ldots,y_{n-2}]_p\oplus k(z^p-x^{p-1}z).
$$
Indeed $f$ retains only pure powers, and $g$ acts only on words with at least $p-1$ letters $z$. For the second equality use $z\mapsto z+x$, removing the top term by the displayed invariant. A highest remaining positive $z$-degree $i<p$ contributes the nonzero leading difference with factor $ix$. Hence the dimensions are $2n-2$ and $c+1$.

The normalized permutation sum on $b_w$ has coefficient $\prod n_j!/(p-1)!$ on $E_w$ for letter multiplicities $n_j$. It vanishes modulo $p$ on pure powers. The only potentially nonzero columns of $G_B$ are
$$
 z^{p-1}w\mapsto x^{p-1}w\quad(w\ne z\text{ a letter}),\qquad
 z^p\mapsto p x^{p-1}z .
$$
The added term $D_2$ at two only contributes $z^2\mapsto x^2$, killed by the norm after reduction. Thus $\Pi\bar\Psi$ has precisely the $n-2$ independent surviving columns $z^{p-1}y_j\mapsto E_{x^{p-1}y_j}$. This gives the first defect $n-2$, and the second is $n-2+(c+1)-(2n-2)=c-n+1$. The basic two-column obstruction is $a(E_{x^{p-1}y})=p b_{x^{p-1}y}$ and $a(E_{z^{p-1}y})=p b_{z^{p-1}y}-b_{x^{p-1}y}$ in the integral word model. The projected defect proof above uses (3) in the perverse heart.

## 5. Which arithmetic digit survives?

On orbit sums $H_*$ has the $n-2$ nonzero columns $E_{z^{p-1}y_j}\mapsto E_{x^{p-1}y_j}$ and one more column
$$
 E_{z^p}\longmapsto E_{x^{p-1}z}+[p=2]E_{x^2}.
$$
The $E_{z^{p-1}x}$ column of $G_C$ is $p E_{x^p}$ before reduction. Hence $\operatorname{rank}H_*=n-1$, also when the digit vanishes.

Let $d_0$ be the geometric comparison from the usual normalized divided power to the modified one. On geometric Hom with its induced arithmetic operator,
$$
 F(d_0)=d_0+\bar\lambda d_0H_*,\qquad F(d_0H_*)=d_0H_* .
$$
The vectors are independent because $H_*$ is nonzero and square zero. This is a specified two-plane, not a claim about all Jordan blocks on the full Hom. For $p=2$ the correction is the action of the *auxiliary* centralizer element $1+R$ to the digit power. A common such translation cancels in simultaneously corrected equivariant Hom, but it does not cancel on this mixed plane.

By the binomial expansion modulo $p^2$,
$$
 \bar\lambda=-(n-1)\,\frac{q^{p-1}-1}{p}\pmod p .
$$
Thus the rank-dependent obstruction is exact. When $p\nmid n-1$ some prime $q$ detects it: the displayed Fermat quotient is additive on multiplication modulo $p$ and takes the nonzero value $p-1$ at $1+p$, so some prime factor works. Replacement of $q$ by $q^r$ multiplies the digit by $r$. At $n=1$ the proposed $R=T^0$ is the identity, so the square-zero construction is outside its scope.

## 6. Replays

Run the Python 3.9+ appendix with assertions enabled. It computes by tensor words and normalized permutations, checks the integral identities, the rank and both inverse-image steps, and uses arithmetic substitution $X\mapsto(1+X)^q-1$ on the truncated polynomial module in reverse degree order. The binary negative controls omit the mixed term from the inverse or arithmetic calculation. Representative outputs are below.

| $n,p$ | first ranks $S,K$ | restored dimension | $q$ | digit at $q,q^p$ |
|---|---|---:|---:|---|
| 2,2 | 3,3 | 3 | 3 | 1,0 |
| 3,2 | 5,5 | 6 | 3 | 0,0 |
| 4,2 | 8,7 | 10 | 3 | 1,0 |
| 3,3 | 9,8 | 10 | 2 | 1,0 |
| 4,3 | 18,13 | 20 | 2 | 0,0 |
| 3,5 | 20,17 | 21 | 2 | 4,0 |

The code checks coefficient identities. The geometric argument uses only the cited comparisons and these specific integral affine-flag objects with modular projection. No integral equivalence for the regular quotient, unconditional arithmetic Satake theorem, or Tate-curve identification is asserted.


## Appendix: executable coefficient replay

```python
"""GL_n, degree p. Exact fiber checks. Python 3.9+ with assertions."""
from fractions import Fraction as Q
from itertools import permutations, product, combinations
from math import comb, factorial as fac

def tr(A): return [list(x) for x in zip(*A)]
def mul(A,B):
    Bt=tr(B)
    return [[sum(x*y for x,y in zip(row,col) if x and y) for col in Bt] for row in A]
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
            k=A[i][j]*pow(A[r][j],-1,p)
            A[i]=[(a-k*b)%p for a,b in zip(A[i],A[r])]
        r+=1
    return r
def zero(): return [[0]*d for _ in range(d)]
def diag(v): return [[x*int(i==j) for j in range(len(v))] for i,x in enumerate(v)]
def sortedword(w): return tuple(sorted(w))

def worddata():
    # Accumulate orbit inclusions, symmetric projections and all selected R_i
    f=zero(); g=zero(); MC=zero(); MB=zero(); GC=zero(); GB=zero()
    for w in product(range(n),repeat=p):
        src=sortedword(w); j=index[src]; f[j][j]+=1
        Z=[i for i,x in enumerate(w) if x==z]
        for l in range(1,len(Z)+1):
            for mask in combinations(Z,l):
                v=tuple(0 if i in mask else x for i,x in enumerate(w))
                dst=sortedword(v); k=index[dst]
                if v==dst:
                    MC[k][j]+=1
                    if l==p-1:GC[k][j]+=1
                if w==src:
                    MB[k][j]+=1
                    if l==p-1:GB[k][j]+=1
                if mask==tuple(range(p-1)):g[k][j]+=1
    # Count permutations giving a sorted word in its orbit.
    s=diag([Q(sum(tuple(perm)==w for perm in permutations(w)),fac(p-1)) for w in D])
    return f,g,MC,MB,GC,GB,s

def arithmetic(q,f):
    # Basis x,...,z identifies with X^(n-1),...,1 in Z[X]/X^n
    # Arithmetic operator substitutes Y=(1+X)^q-1.
    Y=[0]+[comb(q,i) for i in range(1,n)]
    P=[[1]+[0]*(n-1)]
    for _ in range(1,n):
        P.append([sum(P[-1][k]*Y[i-k] for k in range(i+1)) for i in range(n)])
    F=tr([row[::-1] for row in P[::-1]])
    R=[[int(i==0 and j==z) for j in range(n)] for i in range(n)]
    assert mul(F,R)==scale(mul(R,F),q**z)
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

def check():
    J=I(d); P=scale(J,p)
    f,g,MC,MB,GC,GB,s=worddata()
    HC,HB=(MC,MB) if p==2 else (GC,GB)
    a=add(f,g,-1)
    assert mul(s,f)==mul(f,s)==P
    assert mul(s,g)==GC and mul(g,s)==GB
    assert mul(a,HC)==scale(g,p)
    assert mul(a,HC)==mul(HB,a)
    assert not rank(mul(MB,a)) and rank(a)==2*n-2
    assert rank(HC)==n-1 and rank(mul(HC,HC))==0
    target=zero()
    for j in range(1,z):
        target[index[(0,)*(p-1)+(j,)]][index[(j,)+(z,)*(p-1)]]=1
    target[index[(0,)*(p-1)+(z,)]][index[(z,)*p]]=1
    if p==2:target[index[(0,0)]][index[(z,z)]]=1
    assert red(HC)==target
    psi=mul(s,add(P,HB))
    assert mul(psi,a)==mul(a,psi)==scale(P,p)
    assert rank(psi)==n-2
    if p==2:
        bad=mul(a,mul(s,add(P,GB)))
        assert bad!=scale(P,p)
        assert mul(a,GC)!=scale(g,p)
    top=(z,)*p; off=(0,)*(p-1)+(z,)
    c=comb(n+p-2,p)
    assert rank(MB)==d-c-1
    ranks=[]
    for fixed in (False,True):
        # The two predicted centers lifted as explicit lattices.
        def retain(w):
            if w==top:return True
            if fixed:return z not in w
            return len(set(w))==1 or (w.count(0)==p-1 and z not in w)
        sizes=[1 if retain(w) else p for w in D]
        L=diag(sizes)
        L[index[off]][index[top]]=-1
        assert rank(L)==(c+1 if fixed else 2*n-2)
        assert rank(mul(MB,L))==0
        U=[row[:] for row in a]
        U[index[off]]=[v+w for v,w in zip(U[index[off]],U[index[top]])]
        U=[[Q(v,b) for v in row] for row,b in zip(U,sizes)]
        assert mul(L,U)==a
        V=scale(mul(psi,L),Q(1,p))
        assert mul(U,V)==mul(V,U)==P
        defect=(c-n+1) if fixed else n-2
        assert rank(V)==defect and rank(U)==d-defect
        ranks.append(rank(U))
    # Test the common arithmetic lift and the mixed two-vector obstruction.
    q=3 if p==2 else 2
    digits=[]
    for b in [q,q**p]:
        FC,FB=arithmetic(b,f)
        lam=(1-b**(z*(p-1)))//p
        assert lam%p==(-z*((b**(p-1)-1)//p))%p
        assert mul(FB,a)==mul(a,mul(add(J,HC,lam),FC))
        assert rank(add(mul(FC,HC),mul(HC,FC),-1))==0
        assert rank(mul(scale(HC,lam),FC))==(n-1 if lam%p else 0)
        # In the mixed Hom, W on the target, FC on the source.
        W=mul(add(J,HC,lam),FC)
        assert red(mul(W,HC))==red(mul(HC,FC))
        assert rank([sum(J,[]),sum(HC,[])])==2
        digits.append(lam%p)
    assert digits[-1]==0
    if p in (2,3,5,7):assert bool(digits[0])==bool((n-1)%p)
    print('n,p',n,p,'first S/K',*ranks,'second',d,'rank H',rank(HC),'q,digits',q,*digits)

if not __debug__: raise RuntimeError('Enable assertions')
for n,p in [(2,2),(3,2),(4,2),(5,2),(2,3),(3,3),(4,3),(5,3),(2,5),(3,5),(4,5),(3,7)]:
    z=n-1
    D=sorted(set(sortedword(w) for w in product(range(n),repeat=p)))
    d=len(D);index={w:j for j,w in enumerate(D)}
    assert d==comb(n+p-1,p)
    check()
print('All checks passed.')

```


## Exact binary GL₃ one-leg depths over base three

Use the fixed arithmetic base $B=3$ and a standard central GL₃ leg $J$. Mark the point with the induced quotient arrow. Among inherited flat finite-index modifications defined over $\mathbf Z_2$, the exact depth is **3** for odd extension-degree difference, **10** for difference of valuation one, and **no one-leg separation** for a difference divisible by four. The first bound changes if the modification itself can be defined over a larger coefficient ring.

**Geometric linear test.** The primitive factorization above gives $N^3=0$, $N^2=\iota\rho$ and $N(J)\subset K=\ker\rho$, where $N$ is monodromy minus identity. Use the ordinary point-projective test from [the GL₂ depth note](gl2-cup-free.md#16-absolute-depth-bounds-on-the-first-two-leg-counts); the RSW hypotheses on this finite Schubert union follow from the affine-root orbit sections. The exact modular regular quotient gives rank three. A lift $x$ of the quotient generator has basis $x,Nx,N^2x$. Its ordinary modular image is an equivariant subobject by the connected-group forgetful argument, so its projection, containing a cyclic vector of the regular block, has dimension three. Projectivity and endomorphism reduction therefore lift multiplication by $z=N$ to precomposition, killing the quotient. In $A=\mathbf Z_2[z]/z^3$ the tested lattice $L$ satisfies $zL\subset L$ and $zy\in2L$ for a lift of any marked point class. Dividing the tested action by $F(x)/x$ does not change its marked reduction, since this series has constant term one. The resulting operator is substitution $z\mapsto3z+3z^2$, namely $T(a,b,c)=(a,3b,3b+9c)$. A change $z\mapsto z+\gamma z^2$ linearizing it would require $\gamma=-1/2$.

**Odd difference.** Set $C=4N+N^2$ and $\Lambda=8J+2N(K)+C(J)$. The maps $C,8N$ descend geometrically since they send $K$ into $2\Lambda$. Transport sends $C$ to $3C+18N^2$ and preserves $\Lambda$ in both directions. The test has basis $8,4z+z^2,2z^2$, so the two columns survive independently and carry a nontrivial unipotent block. For the lower bound suppose $4A\subseteq L$ and work modulo $8A\subseteq2L$. The point condition forces $a,b$ even, and $(T-1)y\equiv2bz+3bz^2$. The vectors $2y,zy,z^2y$ are in $2L$. If $v_2(a)=1$, they supply $2z^2$ and then $2z$. If $v_2(a)=2$, they supply $4z^2$; for $b\equiv2\bmod4$, subtract $3zy$ to kill the result modulo eight. If $8\mid a$, then $bz^2$ is already supplied by $zy$, and $2y$ supplies the linear term when needed. This proves that depth two cannot separate over $\mathbf Z_2$.

**Difference of valuation one.** Set $Y=64+16N+N^2$, $V=32N+8N^2$, $D=16N^2$, and take
\[
\Lambda=1024J+(32+8N)K+16N(K)+Y(J).
\]
On $K$ the first map is twice the first kernel correction, the second is $32N|_K$, and the third is zero. The kernel correction changes under transport by $16N|_K$. Transport sends $Y\mapsto Y+V+3D$, $V\mapsto3V+9D$ and $D\mapsto9D$. The test has basis $Y,V,D$; the ambient generators are accounted for by $16Y-8V+3D=1024$ and $32V-16D=1024z$. Thus all three descended geometric maps survive and $(F-1)^2\bar Y=\bar D$.

Conversely, for a separating point lift $y=a+bz+cz^2$, the polynomial values $(24b+48c)z^2$ and $16a$ of $(T-1)(T-3)$ and $(T-3)(T-9)$ must survive. Since $z(T-1)y=2bz^2\in2L$, the first reduces to $48cz^2$ and forces $v_2(b)\ge4+v_2(c)$. The relation $z^2y=az^2\in2L$ forces $v_2(a)>4+v_2(c)$. At depth at most nine this implies that $c$ is odd and $v_2(a)=5$. However
\[
(T-1)y-\frac{4b}{a}\frac{zy}{2}
 =\left(3b+8c-\frac{2b^2}{a}\right)z^2\in L
\]
has coefficient of valuation three. This kills $48cz^2$ on reduction, a contradiction. Finally the cubic annihilator of $T$ gives $T^4=1$ on the marked reduction.

**Dependence on the coefficient ring.** Over the unramified quadratic ring $\mathbf Z_2[\omega]$ with $\omega^2+\omega+1=0$, a modification defined over that ring has depth two for odd difference. Use $\Lambda=4J+(2+\omega N)K+2N(K)$ and the point columns $Y=4+2\omega N+\omega^2N^2$, $D=2N^2$. Full-kernel descent follows from $Y(K)=2(2+\omega N)K$ and $D(K)=0$, and the transport correction to $(2+\omega N)|_K$ is $2\omega N|_K$. With $t=2z+\omega z^2$, the test basis is $4,t,2z^2$ and $(T-1)Y=2\omega t-3D$. The two point columns survive. Depth one cannot work: modulo $4A$, the only possible nonzero term of $(T-1)y$ is $3bz^2$ with $a,b$ even. If $a$ has valuation one, $z^2y$ already kills it modulo $2L$; otherwise $zy$ does. Thus the depth over this larger ring is exactly two. This is a newly coefficient-defined lattice, not scalar extension of a $\mathbf Z_2$-defined modification.

### Arbitrary odd base, valuation-one differences

For an odd base cardinality $B>1$, put $s=v_2(B-1)$, $t=v_2(B+1)$ and $S=2s+t$. For extension-degree differences of valuation one, the exact minimum depth in the same one-leg quotient-point-marked model is **$2S+2$**. This holds over any finite unramified coefficient extension of $\mathbf Z_2$ with coefficient-linear Weil transport. It does not classify valuation-zero differences over other bases or coefficient rings.

Use the same primitive point factorization and cyclic projective test as above. Set $\delta=B-1$, $\mu=B^2-1$, $C=\binom B2$, $u=s+t$, and normalize the tested action to $T(z)=Bz+Cz^2$. Define
\[
 b=\frac{2\mu}{1-2C},\quad a=2\delta b,\quad
 v_1=\delta b,\quad v_2=b/2,\quad d=B^2v_1/2.
\]
With $Y=a+bN+N^2$, $V=v_1N+v_2N^2$ and $D=dN^2$, the transport identities are $F(Y)=Y+V$, $F(V)=BV+D$, $F(D)=B^2 D$. Their coefficients $a,b,v_1,v_2,d$ have valuations $S+2,u+1,S+1,u,S$, respectively.

For $H=v_1+v_2N$ take
\[
 \Lambda=2^{2S+2}J+H(K)+dN(K)+Y(J).
\]
On the full geometric kernel, $Y|_K=2H|_K$, $V|_K=2B^{-2}dN|_K$ and $D|_K=0$. Moreover $V(J)\subseteq H(K)$, $D(J)\subseteq dN(K)$, and the two kernel corrections transform by $F(H)|_K=H|_K+B^{-2}dN|_K$ and $F(dN)|_K=BdN|_K$. This gives descent through the actual quotient point after reduction and Weil stability in both directions. The modification is flat by its integral inclusion in $J$.

In the cyclic test the columns $y=(a,b,1)$, $v=(0,v_1,v_2)$ and $w=(0,0,d)$ generate the image apart from the ambient scalar; multiplication by $z$ sends $y$ to $2v$ and $v$ to $2B^{-2}w$. Inverting their triangular matrix gives bottom-left entry $(bv_2-v_1)/(av_1d)$, of valuation $-2S-2$ because $v_2(bv_2)=2u+1>S+1$. All other entries have larger valuation. Thus the columns already contain $2^{2S+2}A$ and form a tested basis. Their independent reductions give independent geometric point maps. On their span the reduced action has a size-three unipotent block, detecting all extension-degree differences of valuation one.

For the lower bound, let $L$ be any tested lattice from an inherited modification and take a separating point lift $y=A_0+W_0z+C_0z^2$. Precomposition gives $zL\subseteq L$ and $zy\in2L$. Since $T(zy)=z(B+Cz)T(y)$ and $B+Cz$ acts invertibly, we have $z(T-1)y=\delta W_0z^2\in2L$. Both endpoint polynomials reduce to $(T-1)^2$ and must survive:
\[
 (T-B)(T-B^2)y=\delta\mu A_0,\qquad
 (T-1)(T-B)y=(C\mu W_0+B\delta\mu C_0)z^2.
\]
The term in $W_0$ is killed by $z(T-1)y$; survival of the second endpoint then forces $v_2(W_0)\ge u+1+v_2(C_0)$ and, using $z^2y\in2L$, $v_2(A_0)\ge S+1+v_2(C_0)$. If the depth were at most $2S+1$, survival of the constant endpoint would require $C_0$ a unit and $v_2(A_0)=S+1$. But the integral combination
\[
 (T-1)y-\frac{2\delta W_0}{A_0}\frac{zy}{2}
 =\left(CW_0+\mu C_0-\frac{\delta W_0^2}{A_0}\right)z^2
\]
belongs to $L$ and has coefficient of valuation $u$: the first and third terms have valuation at least $u+1$. Hence $2^uz^2\in L$, which kills the second endpoint, a contradiction. The inequalities are strict and remain valid over unramified coefficient extensions.

As exact replay controls, the depths for $B=3,5,7,9,17,31,81,257$ are $10,12,12,16,20,16,20,36$. The triangular-column checks can be reproduced using integers: multiply each column by $1-2C$, solve the three triangular equations in order for each coordinate vector scaled by $2^{2S+2}$, and check that the solved denominators are odd after cancellation. For the first coordinate vector the last solved coefficient has valuation zero, so scaling one digit less fails. This checks the test-lattice calculation, not the geometric descent in isolation.

### Odd differences when the base is one modulo four

For $B\equiv1\bmod4$, set $s=v_2(B-1)\ge2$. In the same one-leg marked model, the exact depth for odd extension-degree differences is **$\lfloor3s/2\rfloor+1$** over every finite unramified coefficient ring with coefficient-linear transport. In particular, enlarging the coefficient ring does not lower this depth.

For the lower bound put $\delta=B-1$, $\mu=B^2-1$, $C=\binom{B}{2}$, of valuations $s,s+1,s-1$ respectively. A separating lift $y=a+bz+cz^2$ at depth $d$ satisfies $zy,z^2y\in2L$ and $(T-1)y\notin2L$. Applying a functional on $L$ that takes a unit value there and scaling it by $2^d$ yields a functional $(f,g,h)$ on $A$ with
\[
 af+bg+ch\equiv0\pmod{2^d},\qquad ag+bh\equiv ah\equiv0\pmod{2^{d+1}},\qquad
 v_2(\delta bg+Cbh+\mu ch)=d.
\]
(The functional need not be geometrically realized.) Depth zero is impossible since $T$ reduces to the identity on $A$. For $d\ge1$ put $q=\lfloor d/3\rfloor+1$. If $R=v_2(bg)<q$, the first congruence forces $\min(v_2(a),v_2(h))\le R$. In the second congruence the term using that smaller valuation has order at most $2R<d+1$, so the other term must match it. Hence the larger valuation is at most $2R$, contradicting $v_2(ah)\ge d+1$. Thus $v_2(bg)\ge q$. If $v_2(ch)<q$, the first congruence forces $v_2(af)=v_2(ch)$ and contradicts the bound on $ah$. Lastly $v_2(bh)\le q$ would imply $v_2(ag)=v_2(bh)$ by the second congruence, whence $2v_2(bh)=v_2(ah)+v_2(bg)\ge d+1+q>2q$. These three estimates give $d\ge s+q$, equivalently $2d>3s$.

For the matching modification put $k=\lfloor s/2\rfloor+1$, $t=2^k$, $d=s+k$, and use
\[
 Y=t^2+tN+N^2,\quad H=(t^2+tN)/2,\quad V=2^dN,\qquad
 \Lambda=2^dJ+H(K)+2^sN(K)+Y(J).
\]
The maps descend through the actual quotient point since $Y|_K=2H|_K$ and $V(K)\subset2\Lambda$. The correction $F(H)-H$ on $K$ is $(t\delta/2)N|_K$, of valuation $d-1\ge s$, and the subobject $2^sN(K)$ transforms by the unit $B$. Moreover
\[
 F(Y)-Y=t\delta N+(tC+\mu)N^2,\qquad F(V)-BV=2^d C N^2 .
\]
Here $v_2(tC+\mu)\ge s+1$ and $N^2(J)\subseteq N(K)$, so stability holds in both directions and the extra terms in $N^2$ vanish on reduction. Flatness follows from the inclusion in $J$.

In the projective test the functional $\ell(a+bz+cz^2)=b-tc$ takes values in $2^d\mathcal O$ on $\Lambda$: on the nontrivial test generators the only nonzero values are $-t^3$, $-t^3/2$, and $-2^d$, using $2k\ge s+1$. But $\ell(V)=2^d$, so the descended point map $\bar V$ survives. The reduced action sends $\bar Y$ to $\bar Y+\overline{\delta/2^s}\bar V$ and fixes $\bar V$, detecting every odd difference. Examples at $B=5,9,17,97$ give depths $4,5,7,8$. The two functional divisibilities and the boundary inequality were replayed for every $B\equiv1\bmod4$ from $5$ to $8189$.

### Complete binary one-leg classification

For any fixed odd base $B>1$, let $s=v_2(B-1)$, $t=v_2(B+1)$, and let $e$ be the valuation of the extension-degree difference. The following minima are over inherited flat modifications of the standard split GL₃ central leg with quotient-point marking and coefficient-linear Weil transport over a finite unramified coefficient ring $\mathcal O$.

| Difference | Base and coefficients | Exact depth |
| --- | --- | --- |
| $e=0$ | $B\equiv1\bmod4$, any $\mathcal O$ | $\lfloor 3s/2\rfloor+1$ |
| $e=0$ | $B\equiv3\bmod4$, $\mathcal O=\mathbf Z_2$ | $3$ |
| $e=0$ | $B\equiv3\bmod4$, larger residue field | $2$ |
| $e=1$ | any odd base and any $\mathcal O$ | $4s+2t+2$ |
| $e\ge2$ | any odd base and any $\mathcal O$ | no separation with one leg |

For the remaining $B\equiv3\bmod4$ branch, write $\delta=B-1$, $\beta=\binom B2$, and $\mu=B^2-1$. Thus $\delta$ has valuation one, $\beta$ is odd, and $8\mid\mu$. Over $\mathbf Z_2$ the depth-three modification is $\Lambda=8J+2N(K)+C(J)$ for $C=4N+N^2$, with quotient-point maps $C,V=8N$. Indeed $C(K)=4N(K)$ and $V(K)=8N(K)$; transport sends $C$ to $BC+6\beta N^2$, and the extra term belongs to $2N(K)$ as $N^2(J)\subseteq N(K)$. The tested lattice has basis $8,4z+z^2,2z^2$, and $8z=2(4z+z^2)-2z^2$. The reduced difference $(F-1)\bar C$ is $\overline{\delta/2}\bar V$, a nonzero class.

For a larger residue field choose $\theta$ with residue outside $\{0,1\}$. Take $H=2+\theta N$, $\Lambda=4J+H(K)+2N(K)$ and $Y=4+2\theta N+\theta^2N^2$, $D=2N^2$. Here $Y=4+\theta HN$, $Y|_K=2H|_K$, $D|_K=0$, and transport changes $H$ on $K$ by $\delta\theta N|_K$. The tested basis is $4,w=2z+\theta z^2,2z^2$, and $Y,D$ survive independently. The identity
\[
 (F-1)Y=\delta\theta HN+\beta(\theta+\theta^2)D
\]
gives separation since the first term is in $2\Lambda$ and the second coefficient is a unit. This is a modification defined over the larger ring, not scalar extension of a modification defined over $\mathbf Z_2$.

For the lower bound a marked lift $y=a+bz+cz^2$ has $a,b$ even and $2y,zy,z^2y\in2L$. At depth one work modulo $4A$; the only possible term in $(T-1)y$ is $\beta bz^2$. If $v_2(a)=1$, use $z^2y$ to kill it; otherwise use $zy$. Over $\mathbf Z_2$ at depth two the difference is $\delta bz+\beta bz^2$ modulo $8A$. If $v_2(a)=1$, the same two vectors supply $2z^2$ and $2z$. If $v_2(a)=2$ and $b$ is divisible by four, $z^2y$ suffices. If $v_2(a)=2$ and $v_2(b)=1$, subtract $\beta zy$: both $\delta b$ and $\beta a$ are four modulo eight. Finally if $8\mid a$, use $zy$ for the quadratic term, and when $v_2(b)=1$ use it again with $2y$ to obtain $2bz$; otherwise the linear term is already zero modulo eight. These cases were replayed for all even $a,b$ and all $c$ modulo eight at every $B\equiv3\bmod4$ below 1024. The cubic annihilator $(T-1)(T-B)(T-B^2)$ reduces to $(T-1)^3$, so the marked reduction has $T^4=1$ at every odd base, giving the final row.

### Odd coefficient primes at a base congruent to one

Let $p$ be an odd coefficient prime, let $B\equiv1\bmod p$ be the fixed base cardinality, and put $s=v_p(B-1)$. Over $\mathbf Z_p$ or a finite unramified coefficient extension with coefficient-linear transport, the minimum one-leg depth is **$\lfloor3s/2\rfloor+1$** for extension-degree differences prime to $p$; no such modification separates a difference divisible by $p$.

The primitive integral factorization and cyclic test used above also apply here. The two type-A lattice quotients in [BRR, Theorem 5.4](https://arxiv.org/pdf/2005.05583v2#page=26) are free and the bound is $p>1$; Proposition 5.8 and §9 give regular monodromy, including at $p=3$. The finite Schubert union has the requisite constant strata via its affine-root subgroup sections, so [RSW, Proposition 2.4.1 and Corollary 2.4.2](https://arxiv.org/pdf/1209.3760v1) give the flat ordinary projective lift and reduction of its endomorphisms. Primitivity and the regular rank-three block give the basis $x,Nx,N^2x$ for a lift $x$ of the quotient generator. The ordinary modular image is equivariant by the connected-group forgetful argument (BRR, Lemma 7.12); projectivity and endomorphism reduction lift multiplication by the nilpotent to precomposition killing the quotient. This gives $zL\subseteq L$ and $zy\in pL$ for a marked lift.

Now use the integral coordinate $X=N-N^2/2$, with $X^2=N^2$ and $F(X)=BX$. In the test use $z=X$, so normalized transport is diagonal, $T(z)=Bz$. The same dual-functional proof as in the base-one-modulo-four section applies with $p$ in place of two: a detecting functional at depth $d$ obeys the same three congruences with $p^d,p^{d+1}$, hence $v_p(bg),v_p(ch)\ge\lfloor d/3\rfloor+1$. No mixed term in $bh$ occurs in the diagonal coordinate. Since $B-1$ and $B^2-1$ have valuation $s$, this forces $2d>3s$.

For equality set $k=\lfloor s/2\rfloor+1$, $t=p^k$, $d=s+k$, and use the actual geometric kernel $K$:
\[
 Y=t^2+tX+X^2,\quad H=(t^2+tX)/p,\qquad
 \Lambda=p^dJ+H(K)+p^sX(K)+Y(J).
\]
Then $Y|_K=pH|_K$, so $Y$ descends. The Weil difference of $H$ on $K$ is $t(B-1)X/p$, in $p^sX(K)$; the difference of $Y$ is in $p^dJ+p^sX(K)$ because $X^2(J)\subseteq X(K)$. These triangular identities give stability in both directions. The test functional $\ell(a,b,c)=b-tc$ takes values in $p^d\mathcal O$ on the lattice, by $2k\ge s+1$. On the geometric comparison it gives
\[
 \ell((F^{a'}-F^{a})Y)
 =t(B^{a'}-B^a)(1-B^{a'}-B^a),
\]
of valuation exactly $d$ for $p\nmid(a'-a)$. Thus the difference survives after reduction. Conversely, the integral cubic annihilator gives $(T-1)^3=0$ on the reduction, hence $T^p=1$, including for $p=3$. When $p\nmid(a'-a)$ the difference polynomial is $(T-1)$ times an invertible operator modulo $p$, justifying the lower-bound test with $T-1$.

For example $(p,B)=(3,4),(3,19),(3,109),(5,11),(7,8)$ give depths $2,4,5,2,2$. The diagonal transport and functional valuation were checked by exact integer arithmetic at 4,774 slope-prime pairs with $B<5000$ and $p=3,5,7,11,13,17,19$.

### Other odd-prime base residues

This completes the fixed-base marked one-leg GL₃ classification. Let $p$ be odd, $m=\operatorname{ord}_{\mathbf F_p^\times}(B)>1$, and $j>0$ the difference of extension degrees. Use the same quotient point, inherited flat modifications and coefficient-linear transport as above, over any finite unramified coefficient extension of $\mathbf Z_p$.

| Condition | Exact depth |
| --- | --- |
| $m\nmid 2j$ | $0$ |
| $m\mid 2j$ but $m\nmid j$ | $1$ |
| $m=2$, $2\mid j$, $p\nmid j$ | $2v_p(B^2-1)+1$ |
| Otherwise | no separation with one leg |

In the diagonal coordinate $X=N-N^2/2$, precomposition in the depth-zero test bounds the marked point space by the line $z^2$ in $A/pA$. The primitive geometric point map induced by $X^2$ realizes that line and has relative eigenvalue $B^2$, because the point carries the quotient arrow. For depth one take $\Lambda=pJ+X(K)$. The map $pX$ sends $K$ into $p\Lambda$, and its reading $pz$ is primitive in $L=pA+\mathcal O z^2$. It realizes eigenvalue $B$. If $m>2$, all three characters $1,B,B^2$ are distinct modulo $p$. Their integral polynomial projectors split any tested lattice, so the reduced operator has order dividing $m$ and cannot separate a multiple of $m$.

For $m=2$ the polynomial projector $(T-1)(T-B^2)/((B-1)(B-B^2))$ splits the minus line $z$ from the plus span $1,z^2$, preserving the marked subspace on reduction. The minus line does not matter for even $j$; the plus block has reduced annihilator $(T-1)^2$, excluding $p\mid j$. If $j$ is even and prime to $p$, separation is equivalent to survival of the difference $T-1$ on the plus block. For a separating plus lift $y=a+cz^2$, both endpoints $(B^2-1)cz^2$ and $(1-B^2)a$ must survive. Multiplication by $z^2$ commutes with parity projection and gives $az^2\in pL$. This forces $v_p(a)>v_p(B^2-1)+v_p(c)$. The constant endpoint then forces depth at least $2s+1$, for $s=v_p(B^2-1)$.

For equality take $Y=p^{s+1}+X^2$, $D=p^sX^2$ and $\Lambda=p^{2s+1}J+p^sK+Y(J)$. The full-kernel restrictions are $Y|_K=p^{s+1}$ and $D|_K=0$; both descend. Transport sends $Y$ to $Y+((B^2-1)/p^s)D$ and scales $D$ by $B^2$, so the modification is stable. The basis of the tested lattice is $p^{s+1}+z^2,p^sz,p^sz^2$. The first and last columns survive independently and give the required nontrivial unipotent block on the plus part. For example, at $p=3$ the bases $B=2,8,53$ give depths $3,5,7$ for even differences prime to three. The endpoint containment and valuation were checked across 4,775 slopes congruent to minus one at $p=3,5,7,11,13,17,19$ below 5000; independent projector and power checks covered all four branches.

## A sharp all-rank depth in logarithmic coordinates

Let $2\le n\le p$, with $p$ an odd coefficient prime distinct from the geometric characteristic, and fix a base cardinality $B\equiv1\bmod p$. Put $s=v_p(B-1)$. In the split GLₙ standard central leg with the primitive tame marking, induced quotient-point arrow, and inherited flat finite-index modifications, the exact depth for distinguishing extension-degree differences prime to $p$ is
\[
 d_{\min}=s+\left\lfloor\frac{s}{n-1}\right\rfloor+1 .
\]
A difference divisible by $p$ is undetectable with one leg. The coefficient ring may be any finite unramified extension of $\mathbf Z_p$ with coefficient-linear transport.

### The geometric test in rank n

The minuscule support has dimension $n-1$. The rotation description of monodromy in [Achar–Riche](https://riche.perso.math.cnrs.fr/central.pdf), §§2.2.4, 5.3.1 and Corollary 9.5.3, gives the support filtration for successive perverse images of $N$: restriction to their open, top-dimensional orbits is constant, so $N^n=0$ and $N^{n-1}$ is point-supported. [BRR](https://arxiv.org/pdf/2005.05583v2), Theorem 5.4, Proposition 5.8 and §9, identify the modular projected standard as a regular block. The type-A lattice quotients are free, also at $p=n$. The maximal integral point subobject is saturated, since torsion in the quotient would be point-supported; its reduction injects into the regular kernel and contains the image of the top power. This gives the primitive factorization $N^{n-1}=\iota\rho$ through the rank-one point, with quotient map $\rho:J\to P$ and kernel $K$.

The ordinary point projective cover has a flat lift $E$ by [RSW](https://arxiv.org/pdf/1209.3760v1), §2.1 and Proposition 2.4.1, using affine-root coordinate sections to verify constancy on strata. The exact ordinary test commutes with reduction on flat objects. For a lift $x:E\to J$ of the quotient generator, $x,Xx,\ldots,X^{n-1}x$ form a basis, where $X=\log(1+N)$, integral because the denominators stop at $n-1<p$. The ordinary image of $\bar x$ is equivariant by the forgetful argument in BRR, Lemma 7.12. Its projection contains a cyclic vector and hence the entire regular block, so the exact ordinary test of this image is the full test of $\bar J$. Lifting ordinary endomorphisms of the projective cover by RSW, Corollary 2.4.2, realizes $Xx$ by precomposition with an endomorphism killing the point quotient. Thus in $A=\mathcal O[z]/z^n$ the test lattice $L$ satisfies $zL\subseteq L$ and every marked point lift $y$ satisfies $zy\in pL$. On those reductions the factor $g(z)$ from $F(x)=g(z)x$ acts as one, since $g(0)=1$. The tested transport may therefore be normalized to $T(z^i)=B^iz^i$. This argument only uses the modular regular comparison, not an integral Satake or quotient equivalence.

### Lower bound by a weighted polynomial valuation

At depth $D\ge1$, scale a detecting functional on $L$ by $p^D$ to obtain integral coefficients $\lambda_i$ on $A$. For a lift $y=\sum_i y_i z^i$, the product of $\sum_i y_i u^i$ and $\sum_i\lambda_i u^{n-1-i}$ has coefficients below degree $n-1$ divisible by $p^{D+1}$, since $z^j y\in pL$ for $j\ge1$. The middle coefficient is divisible by $p^D$ and the rest are integral.

Suppose a diagonal term has order $R=v_p(y_i\lambda_i)$ with $nR<D+1$. Choose rational $w$ with $R<w<(D+1-R)/(n-1)$. The multiplicative weighted Gauss valuation (assigning $u$ the valuation $w$) bounds the product valuation above by $R+(n-1)w$ using that term in the two factors. Every coefficient has strictly greater weighted valuation: below the middle use $D+1$, at the middle use $D>R$, and above it use $nw>R+(n-1)w$. This contradiction proves that every diagonal term has order at least $\lfloor D/n\rfloor+1$. Since every $B^i-1$ is divisible by $p^s$, a functional detecting $(T-1)y$ requires $D\ge s+\lfloor D/n\rfloor+1$, or $(n-1)D>ns$. Depth zero cannot detect because $T$ reduces to one on $A$.

### Geometric attainment

Set $k=\lfloor s/(n-1)\rfloor+1$, $t=p^k$, $d=s+k$, and let
\[
 Y=\sum_{i=0}^{n-1}t^{n-1-i}X^i,\qquad
 H=(Y-X^{n-1})/p,\qquad
 \Lambda=p^dJ+H(K)+p^s X^{n-2}(K)+Y(J).
\]
Since $X^{n-1}|_K=0$, the point map descends by $Y|_K=pH|_K$. For $F(Y)-Y$, coefficients below the top are divisible by $p^d$, while the top term belongs to $p^s X^{n-2}(K)$ since $X(J)\subseteq K$. For $F(H)-H$ on $K$, all coefficients below degree $n-2$ have valuation at least $s+2k-1\ge d$, and the degree-$n-2$ term has valuation at least $s+k-1\ge s$. The same holds in inverse transport, giving a genuine inherited flat modification.

In the test $M(K)=zA$. The functional $\ell(a)=a_{n-2}-ta_{n-1}$ takes values on the lattice divisible by $p^d$: on the shifted $Y,H$ generators the only possibly limiting nonzero values are $-t^n$ and $-t^n/p$, and $nk-1\ge d$. But $\ell((T-1)Y)=-tB^{n-2}(B-1)$ has valuation $d$, so the geometric comparison survives. Finally the integral annihilator $\prod_{i=0}^{n-1}(T-B^i)$ reduces to $(T-1)^n$. As $n\le p$, this gives $T^p=1$; on the marked space each power difference prime to $p$ has the same kernel as $T-1$. The arithmetic generator check was replayed across 12,243 rank-prime-base triples, and an independent replay included $n=p$ and nonzero starting powers.

### All odd-prime base residues in ranks up to p

The same geometric test works for arbitrary fixed $B$ prime to $p$ and $2\le n\le p$, $p$ odd. Let $N_0=n-1$, $m=\operatorname{ord}_{\mathbf F_p^\times}(B)$, $\ell=1+\lfloor N_0/m\rfloor$, $s=v_p(B^m-1)$, and $j>0$ be the extension-degree difference. The following table gives the exact minimum in the same inherited, quotient-point-marked model.

| Condition | Depth |
| --- | --- |
| $m\nmid N_0j$ | $0$ |
| $m\mid N_0j$ but $m\nmid j$ | $1$ |
| $m\mid j$, $p\nmid j$, $\ell\ge2$ | $s+\lfloor s/(\ell-1)\rfloor+1$ |
| $m\mid j$ and either $p\mid j$ or $\ell=1$ | no separation with one leg |

At depth zero only the primitive $X^{N_0}$ point line survives, with character $B^{N_0}$. At depth one $\Lambda=pJ+X^{N_0-1}(K)$ has test $pA+\mathcal O z^{N_0}$. The point map $pX^{N_0-1}$ sends the full kernel into $p\Lambda$, and its test is primitive with character $B^{N_0-1}$. These two characters prove the first two rows.

For $m\mid j$, split the integral transport by residues of the diagonal exponents modulo $m$: the polynomials for distinct residue blocks have unit resultants, giving integral projectors. They preserve the marked subspace and commute with $z^m$. In a detecting block of length $b\le\ell$, use $u=z^m$ after factoring its initial power of $z$. Precomposition gives $uy\in pL$ in this block. Apply the weighted Gauss argument in rank $b$ to a functional detecting $T^j-1$. All its diagonal entries are divisible by $p^s$, so the lower inequality is $D\ge s+\lfloor D/b\rfloor+1\ge s+\lfloor D/\ell\rfloor+1$. A length-one block has scalar reduction; in general each block of the reduced $T^m$ is unipotent of size at most $\ell\le p$, hence $T^{mp}=1$.

For attainment choose the top residue $r=N_0\bmod m$, set $b=\ell-1$, $k=\lfloor s/b\rfloor+1$, $t=p^k$, and use $d=s+k$ and
\[
 Y=\sum_{i=0}^{b}t^{b-i}X^{r+mi},\qquad
 H=(Y-X^{N_0})/p,\qquad
 \Lambda=p^dJ+H(K)+p^sX^{N_0-1}(K)+Y(J).
\]
Again $Y|_K=pH|_K$. For stability compare $F(Y)$ with $B^{N_0}Y$ and $F(H)$ with $B^{N_0-m}H$, respectively. The largest term cancels in each comparison. The other $Y$ coefficients have valuation at least $s+k=d$ and the other $H$ coefficients at least $s+2k-1\ge d$; the same estimates hold in inverse transport. Comparing both generators to $B^r$ would not give this estimate.

Use the test functional $\lambda(a)=a_{N_0-m}-t a_{N_0}$. On the shifted $Y,H$ generators the exceptional values are $-t^\ell,-t^\ell/p$, divisible by $p^d$ since $(\ell-1)k\ge s+1$; the additional kernel generator tests to $-tp^s$. On the point comparison,
\[
 \lambda((T^{a'}-T^a)Y)
 =t\bigl[B^{a'(N_0-m)}(1-B^{a'm})-B^{a(N_0-m)}(1-B^{am})\bigr].
\]
For $m\mid j=|a'-a|$ the two outside factors agree modulo $p$, and $(1-B^{hm})/p^s\equiv-h(B^m-1)/p^s\bmod p$. Thus the displayed value has valuation $d$ precisely in the claimed prime-to-$p$ detection case. The test includes nonzero starting powers, nonzero $r$, and the endpoint $n=p$. Dot's replay checked 8,235 rank-prime-base triples; an independent replay checked over 160,000 power differences, with explicit lattice-index checks in five nontrivial cases.

## The first rank beyond the integral logarithm

For odd $p$, rank $n=p+1$, fixed $B\equiv1\bmod p$, and extension-degree difference prime to $p$, the exact marked depth is still **$s+\lfloor s/p\rfloor+1$**, where $s=v_p(B-1)$. The hypotheses on coefficients, tame marking and inherited quotient-point modifications are unchanged. This assertion does not classify differences divisible by $p$.

The geometric cyclic projective test transfers to this rank: the support has dimension $p$, the top power is the primitive point factorization $N^p=\iota\rho$, and the regular modular block has length $p+1$. In the ordinary test use the integral truncated logarithm
\[
 X=\sum_{i=1}^{p-1}(-1)^{i+1}N^i/i.
\]
It is a unitriangular coordinate and $X^p=N^p$. Omitting $N^p/p$ from the full logarithm gives normalized transport
\[
 T(z)=Bz+c z^p,\qquad c=(B-B^p)/p,\qquad T(z^i)=B^iz^i\quad(i\ge2)
\]
on $A=\mathcal O[z]/z^{p+1}$, and the same formulas for powers and inverse with $B$ replaced by the corresponding power. The precomposition conditions $zL\subseteq L$, $zy\in pL$ are unchanged. At depth zero the marked point line has character $B^p$, hence cannot detect.

For the lower bound take depth $D\ge1$, a marked lift $y=\sum a_i z^i$, and a scaled detecting functional with coordinates $\lambda_i$. In the reversed product $\bigl(\sum a_i U^i\bigr)\bigl(\sum\lambda_i U^{p-i}\bigr)$ the coefficients below degree $p$ are divisible by $p^{D+1}$; the middle coefficient is divisible by $p^D$. The diagonal terms therefore have valuation at least $q=\lfloor D/(p+1)\rfloor+1$ by the earlier weighted Gauss proof. The new off-diagonal term $a_1\lambda_p$ occurs at degree one. If its valuation $R$ were less than $p(D+1)/(p+1)$, take a weight $R/p<w<D+1-R$. Multiplicativity gives an upper bound $R+w$ for the product valuation, but each coefficient has higher weighted order: below degree $p$ use $D+1$, at degree $p$ use $D+(p-1)w>R$, and above it use $pw>R$. Therefore $R\ge\lceil p(D+1)/(p+1)\rceil\ge q+1$. This compensates for the valuation $s-1$ of the extra transport coefficient at a prime-to-$p$ power. The detecting functional needs $D\ge s+q$, which yields the claimed lower bound.

For equality use $k=\lfloor s/p\rfloor+1$, $t=p^k$, $d=s+k$ and
\[
 Y=\sum_{i=0}^p t^{p-i}X^i,\qquad H=(Y-X^p)/p,\qquad
 \Lambda=p^dJ+H(K)+p^sX^{p-1}(K)+Y(J).
\]
The point map descends since $Y|_K=pH|_K$. The extra top term on $Y$ has order $s-1+(p-1)k\ge d$; the ordinary top term needs only order $s$, as $X^p(J)\subseteq X^{p-1}(K)$. The extra term on $H(K)$ vanishes since $X^p(K)=0$. The lower coefficients and inverse transport have the same bounds as before. The functional $a_{p-1}-ta_p$ takes values in $p^d\mathcal O$ on the test, using $pk\ge s+1$. Its value on $(T^j-1)Y$ is
\[
 tB^{(p-1)j}(1-B^j)-c_jt^p,\qquad c_j=(B^j-B^{pj})/p .
\]
The first term has valuation $d$ and the second strictly larger valuation for $p\nmid j$. This gives survival of an actual marked class. The reduced annihilator $(T-1)^{p+1}$ also shows that the prime-to-$p$ powers have the same fixed space as $T$ on the marked reduction.

The nonlinear substitution, top correction and functional were replayed for 4,774 slope-prime pairs. An independent replay checked inverse transport and included $p=3,B=109$, where the depth is five and the ordinary top correction has order four, so it must use the separate kernel term.

### The first divisible difference in rank p+1

In the same geometric model, for $v_p(j)=1$ the exact minimum is **$2ps+p+2$**. A difference divisible by $p^2$ is undetectable, by the reduced annihilator $(T-1)^{p+1}$. Together with the preceding result this classifies extension-degree differences at the fixed bases $B\equiv1\bmod p$ in this rank.

For the lower bound, detection of $j=pu$, $p\nmid u$, requires $(\bar T-1)^p\bar y\ne0$. Hence the detecting marked class is cyclic in the whole rank-$(p+1)$ test. Its orbit consists of marked classes, all killed by $z$ on reduction. Thus **$zL\subseteq pL$**, strengthening the usual precomposition constraint on an individual point class. In particular $z^pL\subseteq p^pL$.

Over the fraction field use $w=z+z^p/p$ with $T(w)=Bw$. The endpoint polynomials $E_i(T)=\prod_{\nu\ne i}(T-B^\nu)$ at $i=0,p$ both reduce to $(T-1)^p$. For $y=\sum_i a_i z^i$ they give
\[
 E_0(T)y=A_0a_0,\qquad E_p(T)y=A_p(a_p-a_1/p)z^p,\qquad
 v_p(A_0)=v_p(A_p)=ps+1.
\]
Here $A_i=\prod_{\nu\ne i}(B^i-B^\nu)$. The off-diagonal term in the second endpoint vanishes modulo $pL$ because $z^{p-1}(T-1)y=(B-1)a_1z^p\in pL$ and $v_p(A_p/p)=ps\ge s$. Survival of $A_pa_p z^p$ now determines the exponent of $L$ on the top coordinate line to be $ps+1+v_p(a_p)$. Since $z^py=a_0z^p\in p^pL$, it forces $v_p(a_0)\ge ps+p+1+v_p(a_p)$. The surviving constant endpoint then forces ambient depth at least $2ps+p+2$.

For equality set $\delta_i=p(B^i-1)$ and use the cyclic vector
\[
 a_i=\prod_{\nu=i+1}^p\delta_\nu \quad(0\le i<p),\qquad
 a_p=1-pc\prod_{\nu=2}^{p-1}\delta_\nu,\qquad y=\sum_{i=0}^p a_i z^i .
\]
The coefficients satisfy $zy=p(T-1)y$. In the $w$-basis all coefficients are nonzero, and the top coefficient $a_p-a_1/p$ is a unit. Thus $y,Ty,\ldots,T^py$ form a basis of $L_*=\mathcal O[T]y$, whose reduction is the full cyclic block. The top endpoint puts $p^{ps+1}z^p$ in $L_*$, and $v_p(a_0)=ps+p+1$ gives $z^py\in p^pL_*$. The identity
\[
 zT^iy=B^{-i}T^i(zy)+\frac{B^{-i}-B^{-ip}}pT^i(z^py)
\]
then gives $zL_*\subseteq pL_*$. The endpoint polynomials on all coordinates also give $p^DA\subseteq L_*$ at $D=2ps+p+2$: their scalar valuations are $ps+1$ at the endpoints and $ps$ in the interior. The constant coordinate requires exactly $D$ by this calculation; the fraction-field conversion $z=w-w^p/p$ costs at most one more digit on the top-coordinate term, still within $D$.

To realize the test geometrically write $Y=y(X)$, $H=(Y-a_pX^p)/p$, and $Y_i,H_i$ for the Frobenius conjugates, $0\le i\le p$. Set
\[
 \Lambda=p^D J+\sum_iY_i(J)+\sum_iH_i(K).
\]
The unit constant coefficient of the integral transport annihilator gives stability in both directions, on the kernel corrections as well as on the full images. The primitive point factorization gives $X^pK=0$, so $Y(K)=pH(K)\subseteq p\Lambda$ and $Y$ descends. In the exact test the full images generate $L_*$ since $L_*$ is $z$-stable; the kernel corrections add nothing because their test is $(zT^iy/p)A\subseteq L_*$. Thus the actual descended point class tests as the cyclic generator $\bar y$, proving separation.

For $p=3$ and $B=4,19,109$ the minimum depths are $11,17,23$. The recurrence and endpoint-order checks were replayed for 3,452 slope-prime pairs; independent determinant checks included $p=5,7,11$ and several differences of valuation one.

### Other base residues in rank p+1

This completes the fixed-base one-leg classification in rank $p+1$ for odd $p$. When $m=\operatorname{ord}(B\bmod p)>1$, set $h=(p-1)/m$ and $s=v_p(B^m-1)$. In the same marked model the exact depth is

| Difference $j>0$ | Depth |
| --- | --- |
| $m\nmid j$ | $0$ |
| $m\mid j$, $p\nmid j$ | $s+\lfloor s/h\rfloor+1$ |
| $mp\mid j$ | no separation with one leg |

The normalized $T$ is still $T(z)=Bz+c z^p$. The single off-diagonal entry stays within one residue block since $p\equiv1\bmod m$. The integral CRT projectors from the grouped transport annihilator are the coordinate residue projectors. They preserve the marked subspace and commute with $z^m$. The primitive depth-zero line has character $B^p$, giving the first row. The reduced $T^m$ is unipotent on each block of length at most $h+1\le p$, proving the last row.

If $m\mid j$ and $p\nmid j$, take a detecting block of length $b\le h+1$ and use its $z^m$ precomposition condition to apply the weighted Gauss proof from above. The diagonal products of the scaled dual coefficients have valuation at least $\lfloor D/b\rfloor+1$. The off-diagonal pairing, present only in the block of exponents $1,1+m,\ldots,p$, is the constant coefficient of the reversed product, divisible by $p^{D+1}$. Its transport multiplier has valuation $s-1$, so that term cannot cause detection. The diagonal terms force $D\ge s+\lfloor D/b\rfloor+1$ and give the claimed lower bound.

For equality put $k=\lfloor s/h\rfloor+1$, $t=p^k$, $d=s+k$, and use
\[
 Y=\sum_{i=0}^h t^{h-i}X^{1+mi},\qquad H=(Y-X^p)/p,\qquad
 \Lambda=p^dJ+H(K)+p^sX^{p-1}(K)+Y(J).
\]
Compare $F(Y)$ to $B^pY$ and $F(H)$ on $K$ to $B^{p-m}H$. The lower coefficients of the first difference have valuation at least $s+k$; the nonlinear top contribution $ct^h$ has valuation at least $s$ and is absorbed by $p^sX^{p-1}(K)$. In the second difference the nonlinear term vanishes on $K$, the largest remaining term cancels, and the others have valuation at least $s+2k-1$. These bounds hold for inverse transport. Since $Y|_K=pH|_K$, the map descends through the geometric quotient point. In the test, $\lambda(a)=a_{p-m}-ta_p$ reads the shifted lattice generators in $p^d$, using $hk\ge s+1$. Its reading on $(T^j-1)Y$ is
\[
 tB^{(p-m)j}(1-B^{mj})-c_jt^{h+1},\qquad c_j=(B^j-B^{pj})/p .
\]
The first term has order $d$ and the second strictly greater order. Nonzero initial powers give the same valuation, by applying the integral lattice automorphism $T^a$ to the nonzero reduced comparison. For instance $p=3,B=2$ has $Y=9z+z^3$ and the detecting value at $j=2$ is $1080=27\cdot40$. Exact controls checked 10,416 prime-base pairs (including three starting exponents); an independent replay used the original monodromy coordinate and verified lattice stability, descent and survival in eight cases.

## Beyond rank p+1 before the second nonlinear term

For odd $p$, $p+2\le n\le2p-1$, $B\equiv1\bmod p$, and differences prime to $p$, the exact minimum in the same inherited, quotient-point-marked model is **$s+\lfloor s/(n-1)\rfloor+1$**, $s=v_p(B-1)$. This theorem does not address differences divisible by $p$.

The primitive geometric test extends as above, with top power $N^{n-1}=\iota\rho$. To obtain the integral coordinate, let $w$ be the fraction-field logarithm and $X_0$ the logarithm with degree $p$ omitted. Then $w=X_0+N^p/p$ and $w^p=X_0^p$ in this range, since the cross terms start in degree $2p-1$. The correct integral coordinate is
\[
 X=w-w^p/p=X_0+(N^p-X_0^p)/p .
\]
The correction is integral by reduction modulo $p$. It is needed: at $p=3,n=5$, $X_0^3=N^3-3N^4/2$. In the corrected coordinate $X^p=w^p$ exactly and normalized transport with slope $A=B^j$ is $T_A(z)=Az+c_Az^p$, $c_A=(A-A^p)/p$. Its mixed term on $z^i$ is $iA^{i-1}c_Az^{i+p-1}$, with no double mixed terms before degree $2p-1$.

For the lower bound use the same ordinary cyclic test and the reversed dual product at depth $D\ge1$. All off-diagonal pairings from transport are in product degree $b=n-p$. If one such term has valuation $R$ with $nR<p(D+1)$, choose Gauss weight $R/p<\omega<(D+1-R)/b$. Multiplicativity gives an upper bound $R+b\omega$; every product coefficient has higher weighted order, using $D+1$ below the middle, $D+(p-1)\omega>R$ in the middle, and $p\omega>R$ above. Thus the off-diagonal valuation is at least $\lceil p(D+1)/n\rceil\ge\lfloor D/n\rfloor+2$, paying the one-digit loss from $c_A$. Diagonal terms obey the earlier bound $\lfloor D/n\rfloor+1$. A detecting functional consequently requires $(n-1)D>ns$. Depth zero cannot detect on the actual top point line.

For attainment set $L_0=n-1$, $k=\lfloor s/L_0\rfloor+1$, $t=p^k$, $d=s+k$, and use
\[
 Y=\sum_{i=0}^{L_0}t^{L_0-i}X^i,\qquad
 H=(Y-X^{L_0})/p,\qquad
 \Lambda=p^dJ+H(K)+p^sX^{L_0-1}(K)+Y(J).
\]
The map descends since $Y|_K=pH|_K$. A mixed term into degree $L_0-u$ in $Y$ has order at least $s-1+(p-1+u)k$. The top term is absorbed by $p^sX^{L_0-1}(K)$, and the lower terms are sufficiently divisible by $p^d$. On $H(K)$ the top term vanishes, and the next mixed term after division by $p$ has valuation at least $s-2+pk\ge d$. The diagonal degree-$(L_0-1)$ term of $H$ only needs valuation $s$. These estimates apply to inverse transport as well.

The functional $\lambda(a)=a_{L_0-1}-ta_{L_0}$ takes values in $p^d$ on the test since $L_0k\ge s+1$. On $(T_A-1)Y$ it gives
\[
 tA^{L_0-1}(1-A)+c_At^p\big((b-1)A^{b-2}-bA^{b-1}\big).
\]
For $p\nmid j$ the first term has valuation $d$ and the second strictly higher valuation, proving genuine geometric survival. Exact coefficient checks covered 8,496 rank-prime-base triples; the independent replay also checked raw monodromy substitution in both coordinates and inverse transport, including the upper endpoint. At $p=3,n=5,B=4$, the corrected-coordinate reading is $3204$, of valuation two.

### Other base residues through rank 2p−1

For odd $p$, $p+2\le n\le2p-1$, and $m=\operatorname{ord}(B\bmod p)>1$, the classification in ranks at most $p$ continues to hold. With $N_0=n-1$, $\ell=1+\lfloor N_0/m\rfloor$ and $s=v_p(B^m-1)$, the depth is zero if $m\nmid N_0j$, one if $m\mid N_0j$ but $m\nmid j$, and $s+\lfloor s/(\ell-1)\rfloor+1$ if $m\mid j$, $p\nmid j$. If $mp\mid j$, one leg cannot separate the marked powers.

In the corrected integral coordinate the only nonlinear shift is $p-1=mh$, with $h=(p-1)/m$. Integral CRT projectors therefore again split the tested lattice by exponent residues modulo $m$ and commute with $z^m$. The first two depth assertions use the primitive top point line and the map $pX^{N_0-1}$ into $pJ+X^{N_0-1}(K)$, respectively. All residue blocks have length at most $\ell\le 2h+1\le p$, giving the impossibility claim by the reduced annihilator.

For the positive-depth lower bound in a detecting block of length $b$, the reversed dual product in $u=z^m$ has nonlinear pairings in degree $e=b-1-h$. For $e<0$ there are none, and for $e=0$ the constant coefficient already has valuation at least $D+1$. If $e>0$ and a pairing has valuation $R$ with $bR<(h+1)(D+1)$, the weight
\[
 R/(h+1)<\omega<(D+1-R)/e
\]
gives a Gauss upper bound $R+e\omega$. All coefficients have larger weighted order, by $D+1$ in the low degrees, $D+h\omega>R$ in the middle, and $(h+1)\omega>R$ above. Thus such pairings have order at least $\lceil(h+1)(D+1)/b\rceil\ge\lfloor D/b\rfloor+2$. This pays the one-digit nonlinear loss and leaves the earlier diagonal depth lower bound intact.

For the upper bound put $l=\ell-1$, $r=N_0-lm$, $k=\lfloor s/l\rfloor+1$, $t=p^k$, $d=s+k$, and take
\[
 Y=\sum_{i=0}^l t^{l-i}X^{r+mi},\qquad H=(Y-X^{N_0})/p,\qquad
 \Lambda=p^dJ+H(K)+p^sX^{N_0-1}(K)+Y(J).
\]
The point map descends as before. Compare $F(Y)$ with $B^{N_0}Y$ and $F(H)$ on $K$ with $B^{N_0-m}H$. A mixed term landing $u$ residue steps below the top has valuation at least $s-1+(h+u)k$ in $Y$. In $H(K)$ the top term vanishes; the others lose one digit on division by $p$. There is only one possible shortfall at $u=1$, $hk=1$, which forces $m=p-1$, $N_0=2p-2$, $s=k=1$, and $r=0$. That term would arise from $X^0$, whose mixed coefficient is zero. These estimates hold also for inverse transport.

The functional on the last two slots of the top residue block, $\lambda(a)=a_{N_0-m}-ta_{N_0}$, takes values in $p^d$ on the lattice because $lk\ge s+1$. Its nonlinear correction to the comparison has strictly higher valuation than $d$ except in the same exceptional case. There, at $A=B^j$, the ratio of the correction to the diagonal reading $tA^{N_0-m}(1-A^m)$ is exactly $-m$, using $c_A=A(1-A^m)/p$ and $t=p$. Hence the total is multiplied by $2-p$, a unit. This proves survival in all fields in scope. At $p=3,n=5,B=2,j=2$, the diagonal reading $-720$ and correction $1440$ give depth two. Dot checked 11,427 exact rank-prime-base triples, and an independent raw-coordinate replay covered 68 valuation ties, inverse transport and kernel containment.

### Bounds for the first divisible difference above rank p+1

For odd $p$, $p+2\le n\le2p-1$, $B\equiv1\bmod p$, $s=v_p(B-1)$, and $v_p(j)=1$, there is a geometric witness of depth **$2ps+p+2$**. The exact minimum in this range remains open. Differences divisible by $p^2$ are impossible by the annihilator, since $n<p^2$.

Put $q=n-p-1$, $c=(B-B^p)/p$, and $S=B^{-q}T$ on the shifted space $z^qA$. In its basis $z^{q+i}$ the off-diagonal terms of $S$ are $q(c/B)$ from index $0$ to $p-1$ and $(q+1)c$ from index $1$ to $p$. Let $\delta_i=p(B^i-1)$, $A_0=\prod_{i=1}^{p-2}\delta_i$, and $U=1-pq(c/B)A_0$. Define $y=z^q\sum_{i=0}^p a_i z^i$ by
\[
 a_{p-1}=U\delta_p,\quad a_{p-2}=\delta_{p-1}\delta_p,\quad
 a_{i-1}=\delta_i a_i\ (1\le i\le p-2),\qquad
 a_p=U-p(q+1)c\,a_1/\delta_p .
\]
These choices give the exact relation $zy=p(S-1)y$. In the eigenbasis $w^{q+i}$ only the last two coefficients change, to $a_{p-1}-qa_0/p$ and $a_p-(q+1)a_1/p$, preserving their orders. In particular the top remains a unit, and the $i$th coefficient for $i<p$ has valuation $(p-i)(s+1)+1$.

As before, the orbit lattice $L_*=\mathcal O[S]y$ in $z^qA$ has a cyclic reduction of length $p+1$. Interpolation at the endpoints has scalar valuation $ps+1$, and at interior exponents $ps$; together with the coefficient orders this gives $p^Dz^qA\subseteq L_*$ for $D=2ps+p+2$, even after the one-digit corrections in the last two eigenvectors. The top endpoint gives $z^py\in p^pL_*$, and the inverse-substitution identity for $zS^iy$, together with $zy=p(S-1)y$, then gives $zL_*\subseteq pL_*$.

For geometric realization let $Y=y(X)$ and $H=(Y-a_pX^{n-1})/p$. Use their arithmetic conjugates $Y_i,H_i$, $0\le i\le p$, and $\Lambda=p^DJ+\sum_iY_i(J)+\sum_iH_i(K)$. The shifted annihilator has a unit constant coefficient and gives inverse stability. Since $X^{n-1}K=0$, the identity $Y|_K=pH|_K$ supplies actual point descent. In the test the kernel generators lie in $L_*$ by $zL_*\subseteq pL_*$, and the full lattice is $L_*\oplus p^D\langle1,z,\ldots,z^{q-1}\rangle$. Thus the shifted block retains all its reduced classes and $\bar y$ detects $v_p(j)=1$.

Here is a separate lower bound. A detecting marked orbit has dimension at least $p+1$ on reduction, so the rank of $\bar z$ is at most $q$. Nilpotence gives $z^{q+1}L\subseteq pL$, hence $z^iy\in p^{\lceil i/(q+1)\rceil}L$ for a marked lift. For any detecting functional scaled by $p^D$, put
\[
 \alpha=\min_{0\le i<n}\frac{D+\lceil i/(q+1)\rceil}{i+1}.
\]
The reversed dual product and weighted Gauss valuation at weight $\alpha$ give $v_p(a_i\lambda_j)\ge(j-i+1)\alpha$ for $j\ge i$: each coefficient of the product has weighted valuation at least $n\alpha$. Call $i$ active when $v_p(a_i\lambda_i)\le D-ps-1$. If two active indices coincide modulo $p$ they differ by $p$, so their cross pairing, together with the integral reverse pairing, forces
\[
 2(D-ps-1)\ \ge\ (p+1)\alpha .
\]
Otherwise choose one exponent from each residue modulo $p$, including all active indices, and form the product of its $p$ linear spectral factors. This reduces to $(T-1)^p$. At each omitted index the diagonal evaluation has valuation at least $ps+1$, so no diagonal term can detect. The nonlinear shift of $p-1$ has scalar coefficient of order at least $ps$ (the eigenbasis correction divides the diagonal difference by $p$). A detecting pairing therefore requires $D\ge ps+p\alpha$. Since $\alpha\ge D/n$ and $n\le2p-1$, this implies $(p-1)\alpha\ge2$ and hence the same boxed inequality above. This argument does not assume the detecting orbit spans the whole test.

For example $p=3,n=5,B=4$ gives the bounds $8\le D_{\min}\le11$. The witness can be read as $z(76545+8505z+25704z^2+5536z^3)$. Exact recurrence and eigenvaluation checks covered 3,368 configurations; an independent lattice replay checked 109 rank/base pairs, including descent, containment and detecting powers.

### Exact depth eleven at rank five over base four

For split GL₅ with $p=3$, $B=4$, and $v_3(j)=1$, the minimum in the same marked model is **eleven**, also over finite unramified coefficient extensions. The preceding shifted witness attains eleven; here is the absolute lower bound, allowing arbitrary mixing with the fifth direction.

Suppose $3^{10}A\subseteq L$. A detecting lift $y$ has $zy\in3L$ and $(T-1)^3y\notin3L$, with $T(z)=4z-20z^3$. Its reduced marked orbit has dimension at least four. Thus $\bar z$ has rank at most one, is nilpotent, and its kernel is $T$-stable. Since $\bar T$ is unipotent, it acts trivially on the quotient by that kernel. In particular $z^2 L,z(T-1)L\subseteq3L$. For a marked lift $w$ the identity
\[
 z^2(T-1)w=z(T-1)zw+z(z-T(z))Tw
\]
strengthens this to $z^2(T-1)w\in9L$: the first term uses $zw\in3L$, and the second uses $z(z-T(z))=-3z^2+20z^4$.

Choose a functional on $L$ unit on $(T-1)^3y$; write $\lambda_i=\psi(3^{10}z^i)$, $y=\sum a_i z^i$, $A_i=v_3(a_i)$, $C_i=v_3(\lambda_i)$ and $U_i=A_i+C_i$. For $P_S(T)=\prod_{i\in S}(T-4^i)$ with $S$ nonempty, the scaled functional on $z^rP_S(T)y$ has order at least $10,11,12,12,12$ for $r=0,1,2,3,4$, respectively. At $r=0$ and $|S|=3$ the order is exactly ten. The empty product at shift two gives order at least eleven. These conditions follow from the marked lift property and the preceding inclusions.

At shift three, use $T-1$ and the empty product; at shift two use $P_{\{0,1\}}$, $T-1$ and the empty product. They give
\[
 A_0+C_3,\ A_1+C_4\ge11,\qquad
 A_0+C_2,\ A_1+C_3,\ A_2+C_4\ge10.
\]
These inequalities kill the nonlinear terms at shifts zero and one modulo their required precisions, so only diagonal evaluations matter there. The polynomials with roots indexed by $\{1,2,4\}$ and $\{0,2,3\}$ leave pairs $(0,3)$ and $(1,4)$ respectively, both with coefficients of valuation three. If the minimum order in either pair is below seven, the two $U$-orders in that pair must agree. Their pair sums are at least twelve and eleven, respectively, by the displayed bounds, integrality and $A_3\ge1$. The polynomial with roots indexed by $\{0,1,2\}$ leaves indices three and four with valuation-four coefficients; detection therefore forces at least one pair to have both $U$-orders equal to six.

The shift-one polynomials with roots $\{1,2\}$ and $\{0,2\}$ also give
\[
 x_0,x_3\ge8,\qquad x_1\ge9,\qquad x_i=A_i+C_{i+1}.
\]
Indeed the first leaves $x_0+2,x_3+2$. If one of $x_0,x_3$ is below eight they agree, while $x_1=U_1+(A_0+C_2)-x_0\ge9$. Then the second leaves $x_1+2,x_3+3$ with a unique term below eleven, impossible. Now that same second polynomial forces $x_1\ge9$.

If $(U_0,U_3)=(6,6)$, the first pair-sum bound forces $(A_0,C_0,A_3,C_3)=(6,0,1,5)$. Since $x_3\ge8$, we have $C_4\ge7$. Cancellation in the unweighted shift-three moment forces $A_1+C_4=11$, so $A_1\le4$, contradicting $A_1+C_3\ge10$. Thus $(U_1,U_4)=(6,6)$. We have $11\le A_1+C_4\le12$. Equality to eleven would force $A_0+C_3=11$ by the same unweighted moment, contrary to $A_0+C_3=x_0+(A_1+C_3)-U_1\ge12$. So $(A_1,C_1,A_4,C_4)=(6,0,0,6)$, and the shift-one bounds give $A_0\ge8$, $C_2\ge3$.

Finally the unweighted shift-two moment and its first difference force $A_1+C_3,A_2+C_4\ge11$: the $a_0\lambda_2$ term is already divisible by $3^{11}$ and the two remaining coefficient rows, after dividing the difference by three, are $(1,1)$ and $(1,5)$, independent modulo three. Thus $U_2\ge8$ and, by excluding the first active pair, $U_3\ge7$. The unshifted polynomial with roots $\{0,1\}$ leaves valuations at least ten, at least ten, and exactly nine at indices $2,3,4$. The last term cannot cancel, contradicting the order-ten condition. This excludes all depths at most ten.

The endpoint valuations and two-by-two moment determinant were independently replayed. The witness at eleven is the preceding shifted vector; its orbit basis has index of valuation 22 and the four ambient coordinate exponents are $(11,8,6,4)$.

## The second coordinate boundary: rank \(2p\)

For odd $p$, fixed $B\equiv1\bmod p$, and prime-to-$p$ extension-degree differences, the exact minimum at rank $n=2p$ is **$s+\lfloor s/(2p-1)\rfloor+1$**, where $s=v_p(B-1)$. This uses the same primitive geometric quotient-point test and inherited flat modifications with coefficient-linear transport. It does not address $p$-divisible differences at this rank.

Put $R=2p-1$, let $w$ be the rational logarithm, and $X_0$ its integral truncation omitting degree $p$. Here $w^p=X_0^p+N^R$ and $w^R=N^R$, so the integral coordinate is
\[
 X=w-w^p/p+w^R/p=X_0+(N^p-X_0^p)/p .
\]
Indeed $X^p=w^p-w^R$ and $w=X+X^p/p$. In the cyclic test the exact normalized transport for slope $A$ is
\[
 T_A(z)=Az+c_Az^p+e_Az^R,\qquad
 c_A=(A-A^p)/p,\quad e_A=(A^R-A^p)/p .
\]
For $A=B^j$ with $p\nmid j$ both exceptional coefficients have valuation $s-1$. The first shifts power indices by $p-1$ and the second only joins indices $1,R$; any double mixed term is beyond the truncation. The geometric test transfers because the coordinate is integral unitriangular and has the same primitive highest power as the raw monodromy.

For depth $D\ge2$, take Gauss weight $\omega=(D+1)/(2p)$ on the same reversed dual polynomial product. All coefficients, including the middle and higher ones, have weighted order at least $D+1$. Multiplicativity gives
\[
 v_p(a_i\lambda_{i+r})\ge\left\lceil\frac{(r+1)(D+1)}{2p}\right\rceil.
\]
At $r=0$ this is $\lfloor D/(2p)\rfloor+1$. At $r=p-1$ it is $\lceil(D+1)/2\rceil\ge\lfloor D/(2p)\rfloor+2$, and the last shift has a stronger bound. A detecting functional consequently forces $D\ge s+\lfloor D/(2p)\rfloor+1$.

At depth one the image of $L$ in $A/pA$ is an ideal, so $L=pA+z^uA$ for some $u$. For an interior tail the kernel of $z$ on $L/pL$ is spanned by $pz^{u-1}$ and $z^R$. Upper-triangular transport with diagonal entries congruent to one fixes both: the off-diagonal terms from $pz^{u-1}$ lie in $pL$. The endpoint tails are immediate. Since marked classes lie in this kernel, depth one cannot separate; depth zero is excluded by the top point line.

Take $k=\lfloor s/R\rfloor+1$, $t=p^k$, $d=s+k$ and the dense construction
\[
 Y=\sum_{i=0}^Rt^{R-i}X^i,\quad H=(Y-X^R)/p,\quad
 \Lambda=p^dJ+H(K)+p^sX^{R-1}(K)+Y(J).
\]
The primitive point factorization gives $Y|_K=pH|_K$ and hence genuine descent. The first mixed contribution to slot $R-u$ in $Y$ has order at least $s-1+(p-1+u)k$, sufficient also after division by $p$ in $H$ for nontop mixed slots. The new $e_A$ term only contributes at the top, has order at least $s$ in $Y$, and vanishes on $H(K)$. The ordinary degree-$(R-1)$ term of $H$ needs only order $s$, as before. The same checks apply in inverse transport. The functional $\lambda(a)=a_{R-1}-ta_R$ takes the lattice into $p^d$ and reads
\[
 \lambda((T_A-1)Y)=
 tA^{R-1}(1-A)+c_A t^p\big((p-1)A^{p-2}-pA^{p-1}\big)-e_A t^R.
\]
The first term has order $d$ and the other two strictly larger order. For $p=3,n=6,B=4$ the reading is $-58464$, of valuation two. Independent raw substitution checks include both forward and inverse transport; Dot replayed 151 coordinate and 1,726 lattice/functional controls.

## Exact minimum rank at every Frobenius digit

**Theorem.** Let $p$ be odd and $B\equiv1\bmod p$ a fixed base cardinality, with coefficient-linear transport over a finite unramified extension of $\mathbf Z_p$. For extension-degree differences $j$ of valuation $e=v_p(j)$, the **least rank is $p^e+1$** in the one-standard-leg inherited quotient-point marked model. At this rank a geometric modification exists at depth
\[
 D=N(2s+1)+2v_p(N!),\qquad N=p^e,\quad s=v_p(B-1).
\]
This is an existence bound on depth, not a claim of depth optimality.

### Geometric input and the lower bound on rank

The primitive cyclic projective test applies in arbitrary rank. [Achar–Riche](https://riche.perso.math.cnrs.fr/central.pdf), §§2.2.4, 2.4, 5.3.1 and 9.5, give the minuscule chart, perverse exactness and rotation picture. Successive rotation differences lower support dimension, giving $N_J^n=0$ and point-supported $N_J^{n-1}$. [BRR](https://arxiv.org/pdf/2005.05583v2), Theorem 5.4, Proposition 5.8 and Proposition 9.4, identify the modular regular block of length $n$ in type A without a rank restriction: both lattice quotients are free and the coefficient bound is $p>1$. The maximal integral point subobject is saturated; its reduction contains the nonzero highest image and lies in the regular kernel. Thus $N_J^{n-1}=\iota\rho$ with primitive point quotient $\rho:J\to P$ and kernel $K$.

[RSW](https://arxiv.org/pdf/1209.3760v1), (2.1.1), Proposition 2.4.1 and Corollary 2.4.2, supply the ordinary projective point lift on the finite orbit union as above. The regular block gives its cyclic test $A=\mathcal O[z]/z^n$ with $z=N_J$ and $M(K)=zA$. The quotient arrow normalizes actual transport to $g(z)T$, where $g(0)=1$ and $T(z)=(1+z)^B-1$. The resulting triangular transport has eigenvalues $1,B,\ldots,B^{n-1}$. On any full inherited lattice its reduced characteristic polynomial is $(U-1)^n$. If $n\le p^e$, its $p^e$-th power is one, so it cannot separate on the marked subspace. This argument does not need an integral Satake equivalence or a precomposition lift in arbitrary rank.

### A cyclic lattice at the first possible rank

Now take $n=N+1$. Choose $y=\sum_{i=0}^N y_i z^i$ with $y_N=1$ by the equation
\[
 zy=p(T-1)y .
\]
Reading degrees $1$ through $N$ gives an affine $p$-adic contraction for the lower coefficients. To see their exact orders, write $\delta_i=p(B^i-1)$ and $C_{ih}=[z^i]T(z^h)$. Before normalizing the last coefficient, start with $u_0=\prod_{i=1}^N\delta_i$ and solve successively
\[
 u_i=\frac{u_{i-1}-p\sum_{h<i}C_{ih}u_h}{\delta_i}.
\]
Writing $u_i=(\prod_{k=i+1}^N\delta_k)v_i$, the correction to $v_{i-1}$ is integral and divisible by $p$, so each $v_i$ is a unit. Thus $y_i=u_i/u_N$ has valuation $E_i=\sum_{k=i+1}^N(1+s+v_p(k))$.

In the rational eigenbasis $w=\log(1+z)$ the coefficient of $w^k$ in $z^i=(\exp(w)-1)^i$ loses at most $(k-i)/(p-1)$ digits, by the factorial bound on each summand. Since $E_i-E_k\ge(s+1)(k-i)$, the $w^k$ coefficient of $y$ still has valuation $E_k$. All components are nonzero, so the first $N+1$ orbit columns form a basis of $L_*=\mathcal O[T]y$. Interpolation at exponent $i$ costs $Ns+v_p(i!)+v_p((N-i)!)$ digits. Including $E_i$, the cost is at most $D-i(s+1)$, which also allows conversion back from $w$ to $z$. Consequently $p^DA\subseteq L_*$.

The key integral closure works without an integral logarithm. Let $L'$ be generated by all $T^a(z^k y)$ for $a\in\mathbf Z$, $k\ge0$; it is a finite submodule of $A$. Write $P(z)=T^{-1}(z)$, integral since $B$ is prime to $p$. For $k\ge1$ the defining equation gives
\[
 z^ky=p\big[T(P(z)^{k-1}y)-z^{k-1}y\big]\in pL'.
\]
Thus $L'=L_*+pL'$, and Nakayama gives $L'=L_*$. Applying inverse substitution, with zero constant term, now gives $zL_*\subseteq pL_*$.

### Actual descent and survival

Set $Y=y(N_J)$, $H=(Y-N_J^N)/p$, and let $Y_i,H_i$ be their arithmetic conjugates, $0\le i\le N$. Use
\[
 \Lambda=p^D J+\sum_iY_i(J)+\sum_iH_i(K).
\]
The integral substitution polynomial has unit constant coefficient, so both forward and inverse transport preserve these sums. The primitive factorization of $N_J^N$ gives $Y|_K=pH|_K$ and hence the actual descended point map. The exact test is $L_*$: the full images generate it, and the kernel corrections test inside it since $H_i(z)zA=(zT^iy/p)A\subseteq L_*$. On reduction $g$ acts as one by $zL_*\subseteq pL_*$. The cyclic orbit has reduced module $k[U]/(U-1)^{N+1}$; the descended generator therefore has nonzero difference at $j=Nu$ for $p\nmid u$. Here $k$ is the coefficient residue field. This realizes the lower bound on rank.

Exact controls include coefficient $3$, $B=4$, $N=9$ (rank ten, extension-degree differences of valuation two), where the construction has depth 35 and orbit index valuation 175. Independent modular lattice elimination also checked $N=27,25,49$ at coefficients $3,5,7$ respectively, including kernel corrections and both $j=N,2N$; separate fixed-point controls covered 148 parameter sets.

### Minimum rank for arbitrary fixed-base residues

Let $p$ be odd and $m=\operatorname{ord}_{\mathbf F_p^\times}(B)>1$, with all other hypotheses of the preceding rank theorem unchanged. If $m\nmid j$, the least rank is **two**, at depth zero. If $m\mid j$ and $e=v_p(j)$, the least rank is **$mp^e+1$**. At this rank the construction has depth at most
\[
 D=N(2s+1)+2v_p(N!),\qquad N=p^e,\quad s=v_p(B^m-1).
\]
No depth optimality is asserted.

For the lower bound, the characteristic polynomial of actual transport in the full test is $\prod_{i=0}^{n-1}(U-B^i)$, even with its unit normalization factor and on an arbitrary inherited full lattice. Grouping roots by exponents modulo $m$ gives integral projectors by unit resultants. The size of each reduced primary block is at most $1+\lfloor(n-1)/m\rfloor$. For $n\le mN$ the $j$-th power kills both the residue-field character and the unipotent block, so it acts identically on the actual marked point Hom. If $m\nmid j$, the primitive top point line in rank two has character $B$, while rank one is trivial.

At rank $mN+1$ use the integral coordinate
\[
 X=\frac1m\sum_{\zeta\in\mu_m}\zeta^{-1}\bigl((1+z)^\zeta-1\bigr),\qquad U=X^m .
\]
The coordinate has linear coefficient one, and the finite Teichmüller substitutions scale $X$ by their character. The arithmetic substitution commutes with them, so it preserves the exponent residue grading in $X$. On grade zero $A_0=\mathcal O[U]/U^{N+1}$ let $S$ be its restriction, with diagonal entries $B^{mi}$. The finite recurrence above, using $\delta_i=p(B^{mi}-1)$, gives $Uy=p(S-1)y$ and top coefficient one. Its coefficients have orders $E_i=\sum_{k=i+1}^N(1+s+v_p(k))$.

Rationally $X=\sum_{a\equiv1\bmod m}w^a/a!$ with $w=\log(1+z)$. Passing from $U^i$ to $(w^m)^k$ loses at most $m(k-i)/(p-1)\le k-i$ digits, less than the strict difference in the $E_i$. Thus the eigen coefficients retain those orders. The same interpolation proves $p^DA_0\subseteq L_*=\mathcal O[S]y$; the inverse-substitution and Nakayama argument gives $UL_*\subseteq pL_*$.

Set $Y=y(X^m)$, $H=(Y-X^{mN})/p$, and use the ambient scalar and conjugate images as before:
\[
 \Lambda=p^D J+\sum_{i=0}^N Y_i(J)+\sum_{i=0}^N H_i(K).
\]
The invariant-block annihilator has unit constant coefficient, so the modification is stable in both directions. The primitive factorization of $X^{mN}$ gives $Y|_K=pH|_K$ and actual descent. These tested generators are homogeneous for the residue grading. In grade zero the full images generate $L_*$ and the kernel terms test inside it by $UH_i=US^iy/p\in L_*$. Thus the full test contains $L_*$ as its grade-zero summand. This grading need not be preserved by the actual Weil normalization factor $g(X)$, but $XY_i=pXH_i$ in the full truncated test, since the difference $Y_i-pH_i$ is a multiple of the top power. Therefore $(g(X)-1)Y_i\in pL$ on every marked orbit column. The actual transport agrees with $S$ there on reduction, and the cyclic block of length $N+1$ detects the required difference.

For example $p=5,B=2,m=4$ and $v_5(j)=2$ with $4\mid j$ give least rank 101 and sufficient depth 87. Independent exact lattice checks included that example, a nonconstant normalization factor mixing residues, and several intermediate values of $m$. All-depth optimality is separate from this rank theorem.

## Binary minimum rank and sharp depth

**Theorem.** At coefficient prime two, fix an odd base $B>1$, a primitive tame marking and the quotient-point reference, over a finite unramified coefficient extension with coefficient-linear transport. For a difference $j>0$ with $e=v_2(j)$, the exact least separating rank in the inherited one-standard-leg model is **$N+1$**, $N=2^e$. At that rank the exact minimum depth is
\[
 D=N+2F(N),\qquad F(r)=\sum_{i=1}^r v_2(B^i-1).
\]
In terms of $s=v_2(B-1)$ and $t=v_2(B+1)$,
$F(r)=rs+\lfloor r/2\rfloor(t-1)+v_2(r!)$. For $e=0$ the depth is $2s+1$; for $e\ge1$ it is $N(2s+3)-2$ when $B\equiv1\bmod4$ and $N(t+4)-2$ when $B\equiv3\bmod4$. For example rank five has depth 22 at base three and 26 at base five. This theorem concerns depth at the least rank only.

### Raw-coordinate attainment

Use the same arbitrary-rank primitive quotient and projective test, now at coefficient two (type A in the modular regular comparison has coefficient bound $p>1$). The unipotent reduced characteristic polynomial at smaller rank gives the rank obstruction. In $A=\mathcal O[z]/z^{N+1}$ solve $zy=2(T-1)y$, $y_N=1$, for $T(z)=(1+z)^B-1$. The finite recurrence in the preceding theorem applies with $\delta_i=2(B^i-1)$. It gives
\[
 v_2(y_i)=E_i=N-i+F(N)-F(i).
\]
The inverse-substitution and Nakayama argument gives $zL_*\subseteq2L_*$ for the orbit lattice $L_*=\mathcal O[T]y$.

In passing rationally to $w=\log(1+z)$ the coefficient at index $i$ retains order $E_i$: the loss to degree $k>i$ is at most $k-i$, while $E_i-E_k\ge2(k-i)$. The interpolation scalar at $B^i$ costs $F(i)+F(N-i)$, so together with the coefficient its order is $N-i+F(N)+F(N-i)\le D-i$. This bound also covers the change back to the ambient $z$ basis, giving $2^DA\subseteq L_*$. The geometric modification uses $Y=y(N_J)$, $H=(Y-N_J^N)/2$, the full kernel $K$, the conjugate images $Y_i(J),H_i(K)$, and $2^DJ$. Its exact test is $L_*$ by the same kernel and interpolation identities. The actual marked orbit descends and the normalization factor acts trivially there. Reduction is the full cyclic block of size $N+1$; its $N$-th difference survives.

### Absolute sharpness of depth

In any separating rank-$N+1$ lattice the normalized test precomposition realizes multiplication by **raw** $z=N_J$. To see this, the ordinary modular image of the quotient lift $x:E\to J$ is equivariant by the connected-group forgetful argument, and its regular projection contains a cyclic vector. Thus its ordinary point test is the full test. Ordinary projectivity, integral endomorphism reduction and Nakayama give a precomposition $xu=N_Jx$ killing the quotient generator. No integral logarithm is needed.

A detecting marked lift $a$ has full reduced cyclic orbit, all killed by this precomposition. Therefore $zL\subseteq2L$, the quotient-normalized transport agrees with $T$ on reduction, and $L=\mathcal O[T]a$ by Nakayama. Write $za=2Q(T)a$ for an integral polynomial $Q$. Rational cyclicity gives $a_0\ne0$, so the constant equation forces $Q(1)=0$. The degree-$i$ equation is
\[
 a_{i-1}=2Q(B^i)a_i+2\sum_{h<i}c_{ih}a_h .
\]
Inductively the earlier coefficients are all multiples of $a_{i-1}$. Moving the correction left therefore multiplies $a_{i-1}$ by a unit, and $Q(1)=0$ yields $v_2(a_{i-1})\ge1+v_2(B^i-1)+v_2(a_i)$. In particular $v_2(a_0)\ge N+F(N)$.

If $2^dA\subseteq L$, write $2^d=R(T)a$, reducing $R$ to degree at most $N$. In the rational eigenbasis every component of $a$ is nonzero. The right side is constant, so $R$ vanishes at $B,B^2,\ldots,B^N$. It is an integral scalar times their monic root polynomial. Evaluating at the constant coordinate gives $d\ge v_2(a_0)+F(N)\ge D$. This is an absolute lower bound over the allowed unramified coefficients, not just for the constructed cyclic lattice.

Exact raw-coordinate replay tested $B=3,5,7,9,15,17$ and $N=1,2,4,8$, including nonconstant normalization, kernel correction, and survival for differences of valuation $e$ but not $e+1$.

## Sharp depth at the minimum odd-prime rank

**Theorem.** In the same fixed-base, quotient-point-marked one-standard-leg model, let $p$ be odd, $m=\operatorname{ord}_{\mathbf F_p^\times}(B)$, and $m\mid j$. Put $N=p^{v_p(j)}$ and $s=v_p(B^m-1)$. At the least separating rank $mN+1$, the **exact** minimum depth is
\[
 \boxed{D=N(2s+1)+2v_p(N!).}
\]
The case $m=1$ is included. At $m\nmid j$ the least rank is two and the depth is zero. This result does not assert the same depth at larger ranks.

The constructions in the rank theorem give the upper bound. For the lower bound use raw monodromy precomposition as in the binary depth proof: the ordinary modular image of the quotient lift is equivariant and has a cyclic regular projection, so its point-projective test is the whole test. Ordinary projectivity, integral endomorphism reduction, and Nakayama lift precomposition realizing multiplication by $z=N_J$ and annihilating the quotient generator. Thus $zL\subseteq L$, and $z$ kills every reduced marked lift. Since the unit factor in actual transport has constant term one, normalized transport $T$ preserves $L$ and agrees with the actual arrow on the marked subspace.

Use the averaged coordinate for $m>1$ and its integral residue projectors. At rank $mN+1$ only residue zero has dimension $N+1$; every other block has dimension $N$ and cannot separate the given difference. The detecting marked orbit in the zero block fills the whole reduction of its lattice $L_0$. For $U=X^m$ this gives $UL_0\subset pL_0$, because $X$ is a multiple of $z$ and kills marked classes on reduction. When $m=1$ take $U=z$, $L_0=L$. The normalized substitution $S$ on this block has diagonal entries $Q^i$, where $Q=B^m$.

Choose a cyclic detecting lift $a$. Nakayama gives $L_0=\mathcal O[S]a$, so $Ua=p f(S)a$ for an integral polynomial $f$. The constant term $a_0$ cannot vanish by rational cyclicity, hence $f(1)=0$. In the raw $U$ basis the coefficient equation in degree $i$ is
\[
 a_{i-1}=p f(Q^i)a_i+p\sum_{h<i}c_{ih}a_h,\qquad c_{ih}\in\mathcal O.
\]
Inductively the coefficients preceding $a_{i-1}$ are multiples of it; moving their contribution to the left multiplies $a_{i-1}$ by a unit. Hence
\[
 v_p(a_{i-1})=1+v_p(f(Q^i))+v_p(a_i)
 \ge1+v_p(Q^i-1)+v_p(a_i).
\]
It follows that $v_p(a_0)\ge N+S_0$ with $S_0=\sum_{i=1}^N v_p(Q^i-1)=Ns+v_p(N!)$. If $p^dA\subseteq L$ then its constant vector belongs to $L_0$. Write $p^d=R(S)a$ of degree at most $N$. Rational cyclicity forces $R$ to vanish at $Q,\ldots,Q^N$, so $R(1)$ is divisible by $\prod_{i=1}^N(1-Q^i)$. Thus $d\ge v_p(a_0)+S_0\ge N+2S_0$, matching the upper bound.

The proof is denominator-free and covers the borderline $m=p-1$. In particular the same formula gives exact depth 35 at rank ten for $p=3,B=4,j$ of valuation two, and exact depth 87 at rank 101 for $p=5,B=2$ when $4\mid j$ and $v_5(j)=2$. Exact checks of the recurrence and endpoint include $N=49$ and a quadratic control $f(U)=(U-1)^2$, which raises the endpoint requirement by $S_0$.

## No depth saving at binary rank six over base three

For $p=2$, $B=3$ and $v_2(j)=2$, the exact minimum depth is **22 also at rank six**, over every finite unramified coefficient extension with coefficient-linear transport. Rank five is the least separating rank; one extra rank does not buy a digit here.

Suppose a witness has $2^{21}A\subseteq L$ in $A=\mathcal O[z]/z^6$. Set $T(z)=3z+3z^2+z^3$, $\delta=T-1$. We may choose a marked lift $y$ with $\delta^4y\notin2L$, $\delta^5y\in2L$: if the chosen generator's fifth difference survives, use its first difference as the new lift. A nonzero fourth difference gives at least five independent marked classes, hence $\operatorname{rank}\bar z\le1$. Thus $z^2L,z\delta L\subseteq2L$, the latter since $\bar T$ is unipotent on the at-most-one-dimensional quotient by $\ker\bar z$. Normalization does not change the marked action. For any marked lift $w$,
\[
 z^2\delta w=z\delta zw+z(z-T(z))Tw\in4L .
\]
Indeed $zw\in2L$ and $z(z-T(z))=-2z^2-3z^3-z^4$, with $z^3Tw\in4L$ by markedness. Iterating $z^2L\subseteq2L$ gives the normalized moment divisibilities below.

Let $\psi:L\to\mathcal O$ be unit on $\delta^4y$, put $\lambda_j=\psi(2^{21}z^j)$, and let $x_{ij}=v_2(a_i\lambda_j)$ for $y=\sum a_i z^i$. In particular $a_i$ is even for $i<5$. For $0\le r+k\le5$ write
\[
 m_{rk}=2^{-b_{rk}}\psi(2^{21}z^r\delta^k y),\qquad
 b_{rk}=21+\lceil r/2\rceil+\mathbf1_{\{r>0\ {\rm even},\,k>0\}\cup\{k=5\}} .
\]
These 21 moments are integral and $m_{04}$ is a unit. List them lexicographically in $(r,k)$, starting at zero, with reduced residues denoted $m_0,\ldots,m_{20}$. The following inverse-matrix certificate gives order bounds on the products and their residues after division by the stated power.

| Products, in index notation | Minimum order | Residue |
| --- | ---: | --- |
| 00, 44 | 12 | $m_4+m_5$ |
| 22 | 13 | $m_4+m_5$ |
| 11, 55 | 12 | $m_5$ |
| 33 | 13 | $m_5$ |
| 02, 13, 24, 35 | 18 | $m_{14}$ |
| 03, 25 | 19 | $m_{17}$ |
| 14 | 21 | $m_{17}$ |
| 04 | 23 | $m_{18}+m_{19}$ |
| 15 | 23 | $m_{19}$ |

To reproduce the certificate, form the rational $21\times21$ matrix with rows $(r,k)$, columns $(i,j)$ with $0\le i\le j\le5$, and entries $2^{-b_{rk}}[z^j]z^r(T-1)^k(z^i)$ in the truncation $z^6=0$. Invert it over $\mathbf Q$. In each listed inverse row, take the least two-adic valuation and reduce the row after dividing by that power. Both the lower-bound proof and independent exact replay use this finite matrix, not an optimization heuristic.

As $m_4\ne0$, either $m_4+m_5\ne0$ or $m_5\ne0$. In the first case $x_{00}=x_{44}=12$, $x_{22}=13$, and $x_{04}\le23$ since $a_4$ is even, so $x_{04}=23$. Then $x_{02}+x_{24}=x_{04}+x_{22}=36$ forces both summands to be 18. In the second case $x_{11}=x_{55}=12$, $x_{33}=13$, hence $x_{15}\le24$ and $x_{13}+x_{35}\le37$. Their shared residue forces both to be 18. Thus in either case $m_{14}\ne0$. All four second-shift orders are 18, and the first two give $x_{04}=23$ since $x_{22}\ge13$. Consequently
\[
 x_{03}+x_{14}=x_{04}+x_{13}=41.
\]
The left side is 40 if $m_{17}\ne0$, and at least 42 otherwise. This contradiction excludes every depth at most 21.

For attainment use the shifted raw recurrence $zy=2(T-3)y$ with
\[
 y=z^5+(43130880z-17971200z^2+11306880z^3-8213280z^4)/6432001 .
\]
The five orbit vectors give $L_*\subset zA$ with $2^{22}zA\subseteq L_*$ and $zL_*\subseteq2L_*$. These inclusions follow by exact inversion on the five positive degrees. Put $Y=y(N_J)$ and $H=(Y-N_J^5)/2$ and take their five conjugate images on $J,K$ respectively with $2^{22}J$. The usual characteristic polynomial gives two-sided stability, and $Y|_K=2H|_K$ gives actual point descent. The full test is $2^{22}A+L_*$, with the reduced shifted block of length five; it detects precisely the differences of valuation two among positive powers divisible by four. Exact replay checks include $j=4,8,12$ and nonconstant normalization.

## No depth saving at rank eleven over base four

At $p=3$, $B=4$, and $v_3(j)=2$, the exact one-leg depth at rank eleven is **35**, the same as at the least separating rank ten. The lower bound allows the extra direction to mix with the marked orbit.

Suppose $3^{34}A\subseteq L$, $A=\mathcal O[z]/z^{11}$, and choose a detecting marked lift $y$. Its reduced orbit has dimension at least ten and is killed by raw $z$-precomposition, so $z$ on $L/3L$ has rank at most one. For every $r\ge1$,
\[
 z^rL\subseteq3^{r-1}L .
\]
Indeed the $r$-minors of $z$ on $L$ are divisible by $3^{r-1}$, and the identity $(1-tz)^{-1}=\operatorname{adj}(1-tz)$, valid by nilpotence, expresses the $r$-th power using those minors. In rational logarithmic coordinates $w=\log(1+z)$, the coefficient from degree $r$ to $k$ loses at most $(k-r)/2$ digits. Thus $w^rL\subseteq3^{r-1}L$, and $wy'\in3L$ for any marked lift $y'$ (use $zy'\in3L$ for the first term).

Choose $\psi$ unit on $(T-1)^9y$, set $\lambda=3^{34}\psi$, and write $y=\sum b_iw^i$, $c_i=\lambda(w^i)$, $A_i=v_3(b_i)$, $C_i=v_3(c_i)$. Put $f(i)=v_3(i!)$ and $d_r=34,35,33+r$ for $r=0,1,r\ge2$, respectively. The shifted moments on the actual marked orbit give the integral polynomials
\[
 G_r(X)=3^{-d_r}\sum_{i=0}^{10-r}b_i c_{i+r}
       \prod_{\substack{0\le h\le10-r\\h\ne i}}(X-4^h)\ \in\mathcal O[X].
\]
For integrality, apply $\lambda(w^r\,\cdot\, y)$ to the polynomial in $T$ obtained as the divided difference of $\prod_h(X-4^h)$; its coefficients are integral combinations of shifted orbit moments. At $4^i$ this gives
\[
 A_i+C_{i+r}=\beta_{i,r}+v_3(G_r(4^i)),\qquad
 \beta_{i,r}=d_r-(10-r)-f(i)-f(10-r-i).
\]
The rows used below are
\[
\begin{array}{c|l}
0&20,20,22,21,21,22,21,21,22,20,20\\
1&22,24,24,23,24,24,23,24,24,22\\
2&25,25,25,25,25,25,25,25,25\\
9&41,41\\
10&43.
\end{array}
\]
For any index with $A_i+C_i\le21$, both $A_i$ and $C_i$ are nonnegative: every positive-shift bound exceeds $21+r/2$, so converting each of the two leading readings back to the raw integral coordinate cannot cancel it.

If $G_0(1)$ were a unit, all diagonal floors would be attained. Indices 0 and 9 would have sum 20 individually, contradicting $A_0+C_9\ge41$ and nonnegativity. Detection implies $G_0'(1)$ is a unit, since its reduction reads exactly the scaled $(T-1)^9$ moment. Therefore $G_0(4^i)/3\equiv G_0(1)/3+iG_0'(1)\pmod3$: in at least two residue classes modulo three, the diagonal orders equal $\beta_{i,0}+1$. Call these indices active.

Every shift-one order is at least $\beta_{i,1}+1$. Otherwise $G_1(1)$ is a unit, all shift-one floors are attained, and summing them minus the internal diagonal orders gives $A_0+C_{10}\le234-199=35$, contradicting 43. At every active interior index $j$, combining two shift-one bounds with the active diagonal equality gives $A_{j-1}+C_{j+1}\ge27$. Hence $G_2$ vanishes modulo nine at arguments $4^{j-1}$ in at least two distinct residue classes of the exponent. The first-order Taylor expansion then gives this vanishing at all $4^i$. Thus shift two always gains two digits over its floor.

Join active indices by steps of one or two, from $i_0$ to $i_0+9$ with $i_0=0$ or $1$. For each step $i\to i+r$ subtract its active diagonal from the strengthened shift bound; the result is
\[
 C_{i+r}-C_i\ \ge\ 2r+f(10-i)-f(10-i-r).
\]
The right sides telescope to 22, since $f(10-i_0)-f(1-i_0)=4$. Both endpoints have diagonal order 21 and nonnegative individual orders, an impossibility. This rules out every depth at most 34.

For attainment, use the shifted raw recurrence $zy=3(4^{-1}T-1)y$ with leading coefficient $[z^{10}]y=1$. Its orbit lies in $zA$ and has length ten after reduction. Exact modular elimination verifies that its depth-35 ambient generators in that block are contained and that its $z$-shifts are divisible by three on the orbit lattice. The whole test adds the ambient $3^{35}A$ without changing that cyclic block. The conjugate kernel corrections are as above with $H=(Y-N_J^{10})/3$, so the full geometric point map descends. The ninth-power difference survives. The full orbit-plus-ambient pivot valuations in an independent replay were $(35,22,21,20,19,18,17,16,15,14,13)$.

## No depth saving at rank twelve over base four

At $p=3$, $B=4$ and $v_3(j)=2$, the exact one-leg depth is **35 also at rank twelve**, with unramified coefficients in the same inherited marked model. The extra two directions can mix arbitrarily with the marked orbit.

Suppose $3^{34}A\subseteq L$ in $A=\mathcal O[z]/z^{12}$, with raw $T(z)=(1+z)^4-1$, $\Delta=T-1$. A detecting marked lift $y$ has $\Delta^9y$ nonzero on reduction. Its orbit $W$ has dimension at least ten and is killed by $\bar z$, so the adjugate argument gives $z^rL\subseteq3^{\max(0,r-2)}L$. With $w=\log(1+z)$ this implies $wL\subseteq L$, and on reduction only $z-z^2/2+z^3/3$ contributes. On $\ker\bar z$ its image is contained in $\operatorname{im}\bar z^2$. If $\bar z^2\ne0$, there is a single length-three string; on the one-dimensional quotient by $\ker\bar z^2$ the commuting nilpotent $\bar w$ acts trivially. It follows also that $\bar w(\operatorname{im}\bar z)\subseteq\operatorname{im}\bar z^2$. Thus $\operatorname{rank}\bar w\le2$ and $\dim \bar w(W)\le1$.

Since $Tw=4wT$, the reductions commute, and unipotence gives $w\Delta^2 L,w\Delta y\subseteq3L$ (the latter for the marked lift). Moving further $w$ factors left through the differences, with scalar twists congruent to one, gives
\[
 w^r\Delta^k y\in3^{\min(r,\lfloor(k+1)/2\rfloor)}L.
\]
For the first marked step one uses $w\Delta y\in3L$ when $k$ is odd; pairs of differences use $w\Delta^2 L\subseteq3L$. The rank-two adjugate bound applies to $w$ as well, giving also exponent $r-2$.

Choose $\psi:L\to\mathcal O$ unit on $\Delta^9y$, put $\lambda=3^{34}\psi$, and write $y=\sum b_iw^i$, $A_i=v_3(b_i)$, $C_i=v_3(\lambda(w^i))$, and $f(i)=v_3(i!)$. Use the shifted divided differences
\[
 G_r(X)=3^{-34}\sum_{i=0}^{11-r} b_i\lambda(w^{i+r})
       \prod_{0\le h\le 11-r,\ h\ne i}(X-4^h).
\]
Define $M_r(i)=v_3(G_r(4^i))-r$ and $t_i=M_0(i)$. Interpolation gives $M_r(i)=A_i+C_{i+r}-23-2r+f(i)+f(11-i-r)$ and, for finite orders,
\[
 M_{r+s}(i)=M_r(i)+M_s(i+r)-t_{i+r}.
\]
All shifted orders $M_r$ are at least $-2$ by the adjugate bound. For $0\le r\le3$, the coefficient of $x^j$ in $Q_r(x)=3^{-r}G_r(1+3x)$ has valuation at least $\min(j,3)$. In fact the $k$-th difference moment contributes only for $j+k\le11-r$ and its coefficient has order at least $11-2r-k+\min(r,\lfloor(k+1)/2\rfloor)$. The quadratic coefficient of $Q_0$ has order exactly two, since divided by nine it reads $\psi(\Delta^9y)$ on reduction.

It follows that each $M_r$ for $r\le3$ is nonnegative. If its minimum is zero, all its values are zero; if its minimum is one, at least two entire residue classes of $i$ attain it. For $t=\min_i t_i\le2$, call the indices attaining $t$ active. All classes are active when $t=0$, at least two when $t=1$, and at least one when $t=2$. We claim a path from an active $i\in\{0,1,2\}$ to $i+9$ through active indices, each step of length $r$ satisfying $M_r\ge t$:
- If $t=0$, use unit steps.
- If $t=1$, neither $M_1$ nor $M_2$ can be identically zero: composing four such steps would give $M_{4r}\le-3$. Use steps one and two.
- If $t=2$, composing three zero steps excludes zero minima for $M_1,M_2,M_3$. A minimum-one $M_1$ would give consecutive minimizing classes and hence $M_2\le0$. Thus $M_1\ge2$. When at least two classes are active, $M_2\ge2$ on every starting class with active intermediate class, which rules out a minimum one on two classes. Use steps one and two. Otherwise $M_3$ cannot have a minimum one on an inactive class: three such steps would give $M_9\le3-3-3=-3$. Use steps of length three along the active class.

Set $V_i=C_i-2i+f(11-i)$. The identity $M_r(i)=t_i+V_{i+r}-V_i$ gives $V_{i+9}\ge V_i$ along the path. At an active index $i$, the shift bounds imply
\[
 A_{i-r}-A_i\ \ge\ 2r+f(i)-f(i-r)-t+M_r(i-r)>r/2,
\]
and likewise $C_{i+r}-C_i>r/2$. Here for $r\ge4$ use $M_r\ge-2$; for smaller $r$ use the preceding improved bounds. Thus in each conversion back to the raw coordinate the leading term strictly dominates, so $A_i,C_i\ge0$ at the path endpoints. Both endpoints have $A_i+C_i=19+t$, because $f(i)+f(11-i)=4$ there. But $V_{i+9}-V_i=C_{i+9}-C_i-22\le19+t-22<0$, the contradiction.

For attainment, on $z^2A$ solve the shifted raw recurrence $zy=3(4^{-2}T-1)y$ with top coefficient one. The ten orbit columns span $L_*$, contain $3^{35}z^2A$, and satisfy $zL_*\subseteq3L_*$ by the integral recurrence and Nakayama. Use their geometric images, the full-kernel corrections from $H=(Y-N_J^{11})/3$, and $3^{35}J$. As before the actual quotient point descends and its test is $3^{35}\mathcal O\{1,z\}\oplus L_*$; the length-ten cyclic block detects. Independently replaying the recurrence and exact elimination modulo $3^{37}$ gives pivot orders $(35,35,22,21,20,19,18,17,16,15,14,13)$ and survival of the ninth-power difference. This is the specified rank-two-defect example, not an all-rank depth curve.
