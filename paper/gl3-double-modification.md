# Split GL₃ at coefficient 3 needs two elementary modifications

Let $3\nmid q$, $\mathcal O=\mathbf Z_3$, $k=\overline{\mathbf F}_3$. Work with split data over $\mathbf F_q$, one choice of primitive pro-3 tame generator, and simultaneous arithmetic transport $w:F^*Y\to Y$ on all legs using one lift fixing the chosen roots of the parameter. Use shifted nearby cycles without a half twist. Write $\Pi$ for the **modular** regular quotient and a bar for reduction modulo 3 with extension to $k$ when projecting.

Let $J$ be the integral central sheaf of the standard minuscule $\mathcal O_{\mathbf P^2}[2]$. Write
$$
 T=m_J-1,\quad R=T^2,\quad X=J^{\star3},\quad
 i:C\hookrightarrow X,\quad o:X\twoheadrightarrow B
$$
for nearby monodromy minus identity, its square, the flag cube, the inclusion of symmetric tensors and the ordinary symmetric quotient. Set
$$
 H_X=R_1R_2+R_1R_3+R_2R_3,\quad
 U_X=\prod(1+R_i),\quad f=oi,\quad g=oR_1R_2i,\quad a=f-g.
$$
Subscripts $C,B$ denote restriction or descent. **The auxiliary $U_X$ is not the nearby monodromy $m_X=\prod(1+T_i)$.** It is constructed from the separate monodromies.

**Result.** The first inverse image in $B$ at $K=\ker(\bar U_B-1)$ gives a comparison of projected rank **8 out of 10**. Taking the smaller center $S=\operatorname{im}\bar a$ instead gives rank **9**. In either case a second elementary inverse image recovers the full divided cube. If $L=\ker(\Pi\bar T)$ and $A=\Pi\bar J\otimes L^\vee$, the resulting reduction projected and tensored with $(L^\vee)^{\otimes3}$ is $\Gamma^3 A$ with arrow
$$
            (1+\bar\lambda H_C)w_{\Gamma^3 A},\qquad
            \lambda=(1-q^4)/3 .                                  \tag{1}
$$
Here $H_C$ in (1) means its projected reduction. It is square zero of rank two and the correction gives a size-two block on a specified two-dimensional **mixed** geometric Hom subspace when $q=2$. The block disappears over $q=8$.

## 1. Integral input

Use [Achar–Riche, Central sheaves on affine flag varieties](https://lmbp.uca.fr/~riche/central.pdf) (Book, consulted SHA-256 f3a0fea7fc1e015475024c2e1783ecdc056d763d80cff0483f6735c600fd21cc) and [Bezrukavnikov–Riche–Rider, v2](https://arxiv.org/pdf/2005.05583v2) (BRR). The details that permit the calculation before projection are as follows.

* Book §5.3.1 carries Chapters 2–4 over to the étale coefficients of §9.5.1, including $\mathcal O$. The central functor is perverse exact by Lemma 2.4.5. Use §9.5.2 for simultaneous transport and Remark 5.3.1, Corollary 9.5.3 for the inverse rotation convention. In particular $w_J F^*(m_J)=m_J^q w_J$. Here flat means that 3 is monic in the ordinary perverse heart. The multiplication triangle gives perverse reduction on flat objects and exact reduction on sequences of flat objects. For finite residue coefficients one may use restriction of scalars in this heart, exact by stalks and costalks, fully faithful by derived adjunction since derived reduction of a restricted residue object $E$ is $E\oplus E[1]$.
* Derived reduction is compatible with the nearby-cycle diagram by the cone of 3, geometric generic pullback, direct image and special restriction of §9.5.1. For finite coefficients restriction of scalars commutes with the direct image by adjunction. For convolution use the derived external product on the smooth torsor, descent and proper pushforward. The centrality and tensor comparisons in Book Proposition 3.2.1, Theorems 3.2.3 and 3.4.1 use (3.2.3), (3.4.2), Lemma 2.4.2 and Corollary 2.4.3. Smooth and proper base change and the relative external product comparison restricted along the diagonal commute with coefficient change and simultaneous transport of the split diagram.
* Spherical powers through degree three are perverse by the flat-stalk factor in Book Lemma 1.3.2 and the discussion following it. Their spherical total cohomology is the ordinary tensor power of a free rank-three module, with permutations the ordinary flips by §§1.3.3–4. The standard component has parity $3-1=2$, so there is no extra minus. The simultaneous difference map out of the cube has saturated image on each content orbit: restrict word differences to a spanning tree for the adjacent swaps and recover all other differences by integral sums along paths. The incoming relations have free orbit quotient. By exact faithful spherical total cohomology (Proposition 1.3.4), all kernels, images and cokernels in these two diagrams are flat. The same holds for their central images by exactness. By Theorems 3.4.1 and 3.5.1 on these perverse powers these are exactly the flag diagrams defining $i,o$, so they reduce to the required maps. Naturality in the flag argument of Theorem 3.2.3 and involutivity give interchange of individual $T_i$ by adjacent transpositions. This only uses associativity in derived convolution.
* Apply BRR §§4.3, 5.1, Proposition 5.2, Theorem 5.4, Propositions 3.1, 5.8, Corollary 9.3 and Proposition 9.4 **after reduction**. The type A bound is $3>1$ and both lattice quotients are free. No very-good-prime condition is needed on this branch. The projection is exact and keeps point simples of length zero. Under the monoidal comparison with restriction to the regular centralizer, $\Pi\bar J$ is the standard $W$, with regular $m_J$ and ordinary projected flips.

### Why $R$ is a primitive integral point map

Book §2.2.4, (2.2.11)–(2.2.12) gives the minuscule family with a chart $x_1x_2x_3=t$ meeting every special-fiber Iwahori orbit and the unique length-zero point $z$ in this component. Thus the support has dimension at most two. On any Iwahori perverse subquotient the rotation difference lowers the dimension of support by at least one. Indeed restrict within the support to its open top-dimensional orbits. This restriction is exact, and there the object is a shifted constant local system since orbit stabilizers are connected. Rotation preserves each orbit and has trivial monodromy there. Apply naturality of the rotation morphism to the successive images (Book Lemma 2.4.1 and its proof, §9.5.3, BRR (4.3)). Equivalently on an open orbit the action map pulls the constant object back to a constant object, also for torsion coefficients. This argument bounds images in the perverse heart without inferring vanishing of a morphism just from its ordinary stalk cohomology.

It follows integrally that $T^3=0$, $\operatorname{im}R$ is supported at $z$, $R^2=0$ and
$$
 w_JF^*(R)w_J^{-1}=((1+T)^q-1)^2=q^2R.
$$
Let $I=j_*{}^pH^0j^!J$ for the point inclusion. This is the maximal point subobject by adjunction. Applying $j^!$ shows $J/I$ has no point subobject, hence is flat since its 3-kernel would be supported at $z$. The point module is free since $J$ is flat. Rotation gives $TI=0$. Therefore $\Pi\bar I$ injects into $\ker\Pi\bar T$ and contains $\operatorname{im}\Pi\bar R$, which is that same nonzero line by the regular block. It follows that $I$ has rank one, and the induced $J\to I$ is epic by reduction and Nakayama at the point. With the twist this gives a Weil epimorphism $J\to I(-2)$. These steps, rather than the modular Jordan matrix alone, establish primitivity.

## 2. A two-sided norm identity

The $R_i$ are commuting square-zero operators permuted by the corrected swaps. Put $M=U-1$. Then $H=(M^2-M^3)/2$, $H^2=0$, and
$$
 a H_C=3g,\qquad
 M_B a=3(o R_1i+g),\qquad
 w_B F^*(a)=a(1+\lambda H_C)w_C.                         \tag{2}
$$
The first equality counts the three equal pair sandwiches and uses overlapping pairs for the zero product. In the second the full triple cancels. The last uses the weight $q^2$ on each $R_i$. Thus $S\subset K$ and both are Weil stable. For $K$ use $w F^*(U)w^{-1}=U^{q^2}$ and the fact that $q^2$ is a unit at 3.

Let $s:B\to C$ be the half norm, defined by $i\circ s\circ o=\frac12\sum_{\sigma\in\mathfrak S_3}\sigma$. This factors integrally by the two universal properties. The key formulas are
$$
 sf=fs=3,\qquad sg=H_C,\qquad gs=H_B .
$$
The two 3's denote scalar endomorphisms of the respective objects. For $sg$ move each permutation past $R_1R_2$ and onto $i$. Each unordered pair occurs twice. For $gs$ move the permutations to $o$ instead. Thus $H_B a=a H_C$, because $H_B f=f H_C$ and $H_Bg=gH_C=0$. Consequently
$$
        \Psi=s(3+H_B),\qquad
        a\Psi=9\,\mathrm{id}_B,\qquad \Psi a=9\,\mathrm{id}_C .   \tag{3}
$$
In particular $a$ is monic and $D=aC$ contains $9B$. It is Weil stable by (2) since $1+\lambda H_C$ is invertible.

## 3. Two inverse images, and why one fails

For $E=S$ or $K$ form $\Lambda_E=B\times_{\bar B} E$. It is flat as a subobject of $B$. Factor $a$ as $a_E:C\to\Lambda_E$. Since $\bar H_B$ kills $K$, $\Psi$ maps $\Lambda_E$ into $3C$. Divide that restriction by 3 in the flat target and call the resulting map $V_E:\Lambda_E\to C$. By (3),
$$
 V_E a_E=3,\qquad a_E V_E=3 .
$$
Hence $3\Lambda_E\subset D$. The second inverse image in $\Lambda_E$ at $\ker\bar V_E=\operatorname{im}\bar a_E$ is **exactly $D$**. Indeed $V_E^{-1}(3C)=a_E C$ by cancellation of 3, and $3\Lambda_E\subset a_E C$. These are identities of subobjects in the integral perverse heart. The center is Weil stable by (2). In particular one may start with the actual fixed kernel of the auxiliary element. Formula (2) then gives (1) by transporting the arrow through $C\simeq D$. Here $w F^*(H_C)w^{-1}=q^4 H_C$ reduces to $H_C$, and the quotient tensor normalization is common on both sides.

To measure the first defect, $\Lambda_S=D+3B$ and
$$
 \ker\bar a_S=(3D+9B)/3D\simeq\operatorname{im}\bar\Psi
$$
under $C\simeq D$, using $a\Psi=9$. Also $\operatorname{coker}\bar a_E=\Lambda_E/D$ because $3\Lambda_E\subset D$. Both $\Pi\bar\Lambda_E$ have dimension 10 by the exact sequence with subobject $\bar B/E$ (multiplication by 3) and quotient $E$.

In the modular fiber take $Tx=0, Ty=x,Tz=y$, so $Rz=x$ and $Rx=Ry=0$. Denote invariant orbit sums by $E_w$ and symmetric monomials by $b_w$. The auxiliary $U$ translates $z\mapsto z+x$ and fixes $x,y$. Direct expansion gives, writing words for monomials,
$$
 \Pi S=\langle xxx,xxy,yyy,zzz-xxz\rangle,\qquad
 \Pi K=\Pi S\oplus k\,xyy .
$$
Indeed $f$ retains only pure cubes and $g$ is nonzero on $E_{xzz},E_{yzz},E_{zzz}$ with values $xxx,xxy,xxz$. For the fixed kernel split by the number of $y$'s and use the translation difference in degrees 0 through 3 in $z$.

On monomials the only nonzero reduced $H_B$ columns are $xzz\mapsto xxx$ and $yzz\mapsto xxy$ (the $zzz$ column is $3xxz$ integrally in word notation). The half norm sends $b_w$ to $\prod_i n_i!/2$ times $E_w$ for multiplicities $n_i$. It kills pure cubes modulo 3 and retains $xxy$. Thus $\Pi\bar\Psi$ has rank one, with $yzz\mapsto E_{xxy}$. This proves rank 9 for $\Pi\bar a_S$. The extra quotient $\Lambda_K/\Lambda_S=K/S$ adds one to the projected cokernel, proving rank 8 for $\Pi\bar a_K$. As a lattice diagnostic the word model has
$$
 a(E_{xxy})=3b_{xxy},\qquad
 a(E_{yzz})=3b_{yzz}-b_{xxy}.
$$
This two-column matrix has elementary divisors $1,9$. The argument with (3) proves the defect geometrically without an integral BRR fiber functor. The two-step lattice reduction can safely use the diagram modulo 27, since $27B\subset3D$. The scalar in (1) only requires $q\bmod9$.

## 4. Actual mixed Hom control

On $\Pi\bar C$ the nonzero $H_C$ columns are $E_{zzz}\mapsto E_{xxz}$ and $E_{yzz}\mapsto E_{xxy}$. For $xzz$ the coefficient to $xxx$ is 3. In particular $H_C$ is a nonzero geometric endomorphism commuting with the entire regular centralizer. The construction involved $R$ on separate legs and is not a polynomial recipe in the total nearby monodromy alone. Indeed in the modular fiber $m^3=1$. On $E_{zzz}$ only $m^2$ among $1,m,m^2$ contributes $E_{xxz}$, and it contributes $E_{xxx}$ with the same coefficient because $m^2z=z+2y+x$. Thus no linear combination gives $H_C$.

Let $d$ be the geometric comparison from the usual normalized divided cube to the twice-modified object. Equations (1)–(2) show on geometric Hom
$$
        F(d)=d+\bar\lambda\,dH_C,\qquad F(dH_C)=dH_C.
$$
The vectors are independent since $H_C$ is nonzero and square zero. At $q=2,4,8$ the digits are $1,2,0$ respectively, consistent with iterating one lift. This specifies a stable subspace, without computing the whole Hom.

**Replay.** Run the Python 3.9+ appendix with assertions. It uses all 27 tensor words, the six half-norm permutation terms with the ordinary GL₃ flip, rational entries integral at 3, and both lifted intermediate lattices. The bivariate polynomial identities for $1+iT+jT^2$ are verified by the $4\times4$ grid over the rationals (degree at most three separately), before reduction. The arithmetic matrices include the $\binom q2$ term. These are coefficient checks. The geometric proof above concerns particular integral affine-flag objects and their modular regular images, without a general arithmetic equivalence or a Tate-curve identification.


## Appendix: executable coefficient replay

```python
"""GL3, coefficient 3. Exact fiber checks. Python 3.9+ with assertions."""
from fractions import Fraction as Q
from itertools import permutations, product
from math import comb, prod

def tr(A): return [list(x) for x in zip(*A)]
def mul(A,B):
    Bt=tr(B)
    return [[sum(x*y for x,y in zip(row,col) if x and y) for col in Bt] for row in A]
def add(A,B,c=1):return [[x+c*y for x,y in zip(r,s)] for r,s in zip(A,B)]
def scale(A,c):return [[c*x for x in row] for row in A]
def I(n):return [[int(i==j) for j in range(n)] for i in range(n)]
def red(A):
    return [[(Q(x).numerator*pow(Q(x).denominator,-1,3))%3 for x in row] for row in A]
def rank(A):
    A=red(A); r=0
    for j in range(len(A[0])):
        i=next((i for i in range(r,len(A)) if A[i][j]),None)
        if i is None:continue
        A[i],A[r]=A[r],A[i]
        for i in range(r+1,len(A)):
            k=A[i][j]*A[r][j]
            A[i]=[(a-k*b)%3 for a,b in zip(A[i],A[r])]
        r+=1
    return r
def P(A,B,C):
    return [[A[a][i]*B[b][j]*C[c][k] for i,j,k in IW] for a,b,c in IW]
def cube(A):return P(A,A,A)
def column(A,w):return tr(A)[D.index(w)]
def vec(w):return I(10)[D.index(w)]
def plus(x,y,c=1):return [a+c*b for a,b in zip(x,y)]
def Cmap(X): # coefficient at one sorted target in each orbit
    c=[mul(X,inc)[W.index(w)] for w in D]
    assert mul(inc,c)==mul(X,inc)
    return c
def Bmap(X):
    b=tr([tr(mul(o,X))[W.index(w)] for w in D])
    assert mul(b,o)==mul(o,X)
    return b
def read(A,large):
    rows={w:row[:] for w,row in zip(D,A)}
    rows['xxz']=plus(rows['xxz'],rows['zzz'])
    for w in D:
        if w not in ('xxx','xxy','yyy','zzz') and not (large and w=='xyy'):
            rows[w]=[Q(x,3) for x in rows[w]]
    ans=[rows[w] for w in D]
    red(ans) # checks integrality at 3
    return ans

if not __debug__:raise RuntimeError('Enable assertions')
IW=list(product(range(3),repeat=3))
W=[''.join(w) for w in product('xyz',repeat=3)]
D=sorted(set(''.join(sorted(w)) for w in W))
o=[[int(''.join(sorted(w))==v) for w in W] for v in D]
inc=tr(o)
E=I(3); J=I(10)
T=[[0,1,0],[0,0,1],[0,0,0]]
R=mul(T,T)
Us=cube(add(E,R))
M=add(Us,I(27),-1)
M2=mul(M,M)
H=scale(add(M2,mul(M2,M),-1),Q(1,2))
assert H==add(add(P(R,R,E),P(R,E,R)),P(E,R,R))
MC,MB=Cmap(M),Bmap(M)
HC,HB=Cmap(H),Bmap(H)
assert rank(HC)==2 and column(HC,'zzz')==vec('xxz') and column(HC,'yzz')==vec('xxy')
actual=Cmap(cube(add(E,T)))
actual2=mul(actual,actual)
assert red(mul(actual2,actual))==J
assert rank([column(X,'zzz') for X in (J,actual,actual2,HC)])==4
f=mul(o,inc)
g=mul(mul(o,P(R,R,E)),inc)
a=add(f,g,-1)
assert mul(a,HC)==scale(g,3)
assert mul(MB,a)==scale(add(mul(o,mul(P(R,E,E),inc)),g),3)
assert rank(a)==4 and rank(MB)==5 and rank(mul(MB,a))==0
norm=[[Q(sum(''.join(v[i] for i in perm)==w for perm in permutations(range(3))),2)
       for v in W] for w in W]
s=[[norm[W.index(w)][W.index(v)] for v in D] for w in D]
assert mul(inc,mul(s,o))==norm
assert mul(s,a)==add(scale(J,3),HC,-1) and mul(a,s)==add(scale(J,3),HB,-1)
psi=mul(s,add(scale(J,3),HB))
assert mul(a,psi)==mul(psi,a)==scale(J,9)
assert rank(psi)==1 and red([column(psi,'yzz')])[0]==vec('xxy')
assert column(a,'yzz')==plus([3*x for x in vec('yzz')],vec('xxy'),-1)
assert column(a,'xxy')==[3*x for x in vec('xxy')]
for large in (False,True):
    L=tr([plus(vec(w),vec('xxz'),-1) if w=='zzz' else
          [x*(1 if w in ('xxx','xxy','yyy') or (large and w=='xyy') else 3)
           for x in vec(w)] for w in D])
    assert read(L,large)==J
    U=read(a,large)
    assert mul(L,U)==a
    assert rank(U)==9-int(large)
    V=scale(mul(psi,L),Q(1,3))
    assert mul(U,V)==mul(V,U)==scale(J,3)
    assert rank(V)==1+int(large)
    assert rank([column(U,'xxy')])==0 and rank([column(U,'xyy')])==1-int(large)
    print('first center', 'kernel' if large else 'image', 'rank',rank(U),'second rank',10)
# Polynomial identities on GL3 regular centralizer: coefficients in each
# variable have degree <= 3, hence the 4 by 4 grid over Q suffices here.
for i,j in product(range(4),repeat=2):
    X=cube(add(add(E,T,i),R,j))
    C,B=Cmap(X),Bmap(X)
    assert mul(B,a)==mul(a,C) and mul(HC,C)==mul(C,HC)
for q in [2,4,5,7,8,11]:
    F=[[q*q,comb(q,2),0],[0,q,0],[0,0,1]]
    assert mul(F,T)==mul(add(scale(T,q),R,comb(q,2)),F)
    C,B=Cmap(cube(F)),Bmap(cube(F))
    lam=(1-q**4)//3
    assert mul(B,a)==mul(a,mul(add(J,HC,lam),C))
    assert mul(C,HC)==scale(mul(HC,C),q**4)
    assert rank(add(mul(add(J,HC,lam),C),C,-1))==2*int(lam%3!=0)
    print('q, digit, mixed two-vector rank',q,lam%3,int(lam%3!=0))
assert ((1-2**4)//3)%3==1 and ((1-8**4)//3)%3==0
print('All GL3 cubic checks passed.')

```
