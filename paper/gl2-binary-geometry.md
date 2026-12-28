# The binary elementary modification for split GL₂

This is the coefficient-two companion to the [odd-prime construction](gl2-odd-geometry.md). Let $q$ be odd, $\mathcal O=\mathbf Z_2$, $k=\overline{\mathbf F}_2$. Use a fixed primitive pro-2 tame generator, a common lift of arithmetic Frobenius on both legs fixing the chosen tame roots of the coordinate, and no half Tate twist. A bar means reduction modulo two, extended to $k$ when applying the modular regular projection $\Pi$. Write $w:F^*Y\to Y$ for arithmetic transport and $m$ for nearby monodromy, so $wF^*(m)w^{-1}=m^q$.

Let $J$ be the integral central sheaf of $\mathcal O_{\mathbf P^1}[1]$ on the standard minuscule orbit. Put
$$
 L=\ker(m-1:\Pi\bar J\to\Pi\bar J),\quad A=(\Pi\bar J)\otimes L^\vee,\quad
 B_1=\Gamma^2 A,\qquad B_0=\mathbf1\oplus A .
$$
The cyclotomic line has scalar $q=1$ in $k$, so we suppress it with the marking above. Divided powers are invariant tensors.

**Claim.** The integral inverse images below, reduced before regular projection and normalized by $(L^\vee)^{\otimes2}$, give $B_\eta$ with arrow
$$
             w'_\eta=m_{B_\eta}^{\gamma}w_\eta,\qquad
             \gamma=(1-q)/2\bmod 2\in\{0,1\}.                   \tag{1}
$$
Here $w_\eta$ is the usual tensor-induced arrow. The difference is invisible on the corresponding divided-square invariant Hom. It is visible on geometric Hom from the usual to the modified object, with difference rank one precisely for $q\equiv3\bmod4$.

## 1. Geometric inputs and the integral sign

Use [Achar–Riche, Central sheaves on affine flag varieties](https://lmbp.uca.fr/~riche/central.pdf) (Book, consulted SHA-256 f3a0fea7fc1e015475024c2e1783ecdc056d763d80cff0483f6735c600fd21cc) and [Bezrukavnikov–Riche–Rider, v2](https://arxiv.org/pdf/2005.05583v2) (BRR). Book §5.3.1 explicitly transfers Chapters 2–4 to étale coefficients of §9.5.1, including $\mathcal O$. Use shifted perverse-exact nearby cycles, Book Lemma 2.4.5 and §§9.5.1–2, with the chosen lift as in (9.5.2)–(9.5.3). Monodromy is inverse rotation by Remark 5.3.1 and Corollary 9.5.3. In the ordinary integral perverse heart call an object flat if multiplication by 2 is monic. Its cone of 2 is perverse and identifies with its cokernel. Short exact sequences of flat objects reduce exactly by the snake lemma. View residue objects in this heart by coefficient restriction, exact by stalks and costalks and fully faithful on hearts by derived adjunction (reducing a restricted residue object $E$ gives $E\oplus E[1]$).

Use BRR only after reduction. Both type A lattice quotients for GL₂ are free, and $2>1$ satisfies Figure 5.1 and Theorem 5.4, without a very-good-prime assumption. By BRR §5.1, Proposition 5.2, Lemma 5.6, Propositions 3.1, 5.8, Corollary 9.3 and Proposition 9.4, $\Pi$ is exact, preserves point simples of length zero, and takes perverse degree-zero convolution to the exact quotient tensor product. The projected standard is standard restricted to $\mathbb G_m\times\mathbb G_a$, with $m$ a regular unipotent and the corrected permutation the ordinary flip.

Put $X=J\star J$, $N=m_J-1$. Book §2.2.4, (2.2.11)–(2.2.12) gives two lines meeting at the length-zero point $z$ with chart $x_1x_2=t$. Smooth base change away from $z$ puts $\operatorname{im}N$ at $z$. Let $I$ be the maximal point subobject $j_*{}^pH^0j^!J$ for $j:z\hookrightarrow\mathrm{Fl}$. The quotient has no point subobject by applying $j^!$ and using $j^!j_*=\mathrm{id}$. Thus it is flat since its 2-kernel is supported at the point. The sheaf $J$ is flat by exact central specialization of the flat input. The point module of $I$ is free, and rotation acts trivially there, so $NI=0$ and $N^2=0$. The injection $\Pi\bar I\hookrightarrow\Pi\bar J$ lies in $L$ and contains the nonzero projected image of $N$. Hence $I$ has rank one, $\Pi\bar I=L$, and $J\to I$ induced by $N$ is epic by reduction and Nakayama at the point. The point stabilizer is connected. The point objects here are ordinary coefficient modules, and convolution of length-zero point lines again gives a point line.

Let $\tau$ be the corrected swap on $X$. Book Lemma 1.3.2 and the flat-stalk observation there give perversity of the spherical square. Its total cohomology is the tensor square of a free rank-two module by (1.3.6), with the ordinary flip for the corrected swap by §§1.3.3–4. Indeed both cohomology degrees of the shifted standard are odd, so the derived exchange requires the extra **minus**. By exact faithful spherical total cohomology (Proposition 1.3.4), the square is flat and the kernel, image and cokernel of the corrected swap minus identity are flat: the only nonzero relation up to sign is the primitive difference of the two mixed words. This passes through the exact central functor. Book Theorem 3.4.1 identifies the resulting square with $X$. Therefore $i:C=\ker(\tau-1)\to X$ and $o:X\to B=\operatorname{coker}(\tau-1)$ reduce to the actual kernel and cokernel. The raw swap would impose twice each diagonal word as a relation over $\mathcal O$ and introduce torsion, although the two signs coincide modulo two.

Book Theorems 3.2.3 and 3.5.1 identify $\tau$ with the signed natural centrality map on this perverse square. Naturality in the flag argument and involutivity give $\tau N_1=N_2\tau$ and the reverse. The $N_i$ commute and square to zero. Proposition 3.4.2 gives $m_X=(1+N_1)(1+N_2)$. All comparisons here use ordinary derived coefficient change: apply the cone of two to the geometric generic pullback, derived direct image and special restriction of §9.5.1, and to the smooth torsor and proper convolution diagrams. Restricting finite coefficients commutes with direct image by adjunction. The maps in Proposition 3.2.1, (3.2.3) and (3.4.2) use smooth and proper base change and the relative product comparison of Lemma 2.4.2 and Corollary 2.4.3. The latter is induced by external product and diagonal restriction. These commute with coefficient change and simultaneous transport of the split diagram with the same generic lift. Thus $i,o$ have induced arrows and the indicated reductions. This uses no exactness of reduction on arbitrary images.

## 2. The missing coefficient

Write $M=m-1$ on each object. Put $f=oi$, $g=oN_1i=oN_2i$, $a=f-g$. Then
$$
 M_B a=a M_C=2g,\qquad w_BF^*a=(f-qg)w_C=a(1+\lambda M_C)w_C,
 \quad\lambda=(1-q)/2 .
$$
Indeed $M_X=N_1+N_2+N_1N_2$. The mixed term of $M_B f$ cancels $M_B g=oN_1N_2i$. Omitting it from $M_X$ on the right would leave an error $-oN_1N_2i$. Covariance uses $w_JF^*N=qNw_J$.

Form $S_B=\ker\bar M_B$, $\Lambda=B\times_{\bar B} S_B$ before projection. This is Weil stable since $q$ is odd and $m$ unipotent. The map $a$ factors through $a':C\to\Lambda$. As $2B\subset\Lambda\subset B$, $\Lambda$ is flat and
$$
 0\to\bar B/S_B\xrightarrow{\ 2\ }\bar\Lambda\to S_B\to0
$$
is exact by $2B/2\Lambda\simeq B/\Lambda$. Only the inverse image modulo four and its ordinary quotient by two are needed, since $4B\subset2\Lambda$.

In the projected fiber take $Nv=e,Ne=0$, $E_0=ee,E_1=ev+ve,E_2=vv$ in tensor words, and $b_j=e^{2-j}v^j$ in the symmetric quotient. The reduced columns of $a$ are $b_0,-b_0,b_2-b_1$. Their span equals $\Pi S_B$, since translation by one sends both $b_1,b_2$ to themselves plus $b_0$. The kernel is $k(E_0+E_1)=k M_C E_2$. The integral identity $a'M_C=(B\xrightarrow{2}\Lambda)g$ sends this generator after reduction to $[b_1]\ne0$ in $\Pi(\bar B/S_B)$, since $g E_2=b_1$. Both lines have dimension one. The exact sequence proves that $\Pi\bar a'$ is an isomorphism. The Weil identity passes to $a'$ by monicity into $B$. Modulo two $M_C^2=0$ and $1+\gamma M_C=m_C^\gamma$ commutes with transport. This proves (1) for $B_1$.

## 3. The point and the split object

The composite $Z=I\star I\xrightarrow{j_2}X\xrightarrow{o}B$ projects after reduction to the inclusion on $b_0$. Indeed the source and target convolutions are perverse and the projected tensor product is exact. Thus its reduction is already monic before projection by simplicity of the point source. Integrally a nonzero kernel in the point line would contain a power of two times that line, impossible since $B$ is flat and the map nonzero. Hence $B/Z$ is flat by the snake lemma.

The image of $j_2$ is stable under $\tau$: it is the image of $N_1N_2$, since the first map $X\to Z$ is epic by nonzero projected reduction and Nakayama at the point. Write $\tau j_2=j_2s$. Then $oj_2s=oj_2$, forcing $s=1$ by monicity. **Reduction of an involution alone cannot decide this sign over $\mathbf Z_2$.** Thus $Z$ lifts to $C$ and $a'$ on this line is its original inclusion into $\Lambda$ because $N$ kills the point.

Put $P=B/Z$, $S=\operatorname{im}(S_B\to\bar P)$ and $\Delta=P\times_{\bar P} S$. The reduced point lies in $S_B$, so $\Delta=\Lambda/Z$ and is flat inside $P$. Therefore $\bar Z\oplus\bar\Delta$ projects after normalization to the separated line plus the quotient by it. In the quotient $E_1,E_2$ transform as $e,v$ with the same induced arrows (the cyclotomic factor is trivial modulo two). This proves (1) for $B_0$. Taking the fixed kernel on $\bar P$ first would give the entire plane instead of $k[b_2-b_1]$.

One may also identify the point after projection without deciding its integral swap sign. The map $D=N_1N_2$ commutes with both square permutations and intertwines $a'$. Its action on $B$, hence on $\Lambda$, factors through $Z\subseteq\Lambda$. In the fiber $D_C E_2=E_0$; the projected isomorphism $\Pi\bar a'$ therefore carries the $E_0$ line onto the projected point line of $\bar\Lambda$. This gives the same separated object.

## 4. Where the digit is visible

In normalized coordinates $x=E_0,y=E_1,z=E_2$, separating $x$ when $\eta=0$, the additive action fixes $x,y$ and sends
$$
 z\longmapsto z+t y+\eta t^2x.
$$
The sampled image line is $L_\eta=k(y+\eta x)$, not always $ky$. In the common tensor-fiber marking the usual normalized arrows may be taken to be identity. Indeed arithmetic transport is symmetric on the standard generator by the split signed comparison above, hence on its tensor subquotients and duals. As in [Split GLₙ Weil thresholds, §§3–4](https://github.com/jawest/langlands-atg/blob/main/paper/split-gln-weil-thresholds.md), a common identification of the fiber functors exists over the algebraically closed coefficient field. On the normalized standard its arrow is upper triangular with diagonal $1,q^{-1}=1$, and a common centralizer translation removes the shear. This changes no geometric Hom operator.

The modified arrows are then $U(\gamma)$. On Hom made from simultaneously corrected inputs the common centralizer action cancels. In particular the operator on $\operatorname{Hom}(L_\eta^{\otimes2},\Gamma^2 B_\eta)$ is identity. Its basis consists of $xx,xy+yx,yy$ and, in the split case only, $yz+zy$. This follows by comparing the polynomial coefficients of the translation, first removing $zz$ by its $t^2 yy$ term and then checking the two mixed terms involving $z$.

**Mixed test.** Give the source $B_\eta$ its usual arrow and the target the modified one. Under the geometric comparison the resulting Hom is $\operatorname{End}_{\mathbb G_a}(B_\eta)$ with $F(D)=m^\gamma D$. If $\gamma=1$, then $(F-1)D=M D=D M$. Since $D$ preserves the image line of $M$, this is a scalar multiple of $M$. Identity attains $M\ne0$, proving rank one and square zero. Equivalently the comparison morphism itself and its composite with $M$ exhibit the block. At $q=3$ there is one size-two block, and at the compatible extension $q=9$ the operator is identity. The ordinary and modified targets must be compared with the **same** fiber identification.

Run the Python 3.9+ appendix with assertions enabled. The replay checks the integral identities, the omitted-term failure, the modulo-four inverse image and connecting coefficient, and every polynomial equation for both Hom tests at $q=3,5,7,9,13,27$. These are fiber checks. The geometric comparison is the paper argument above, confined to the indicated Iwahori perverse objects and their modular projections. No integral equivalence for the regular quotient or identification with nearby cycles of a Tate curve is claimed.


## Appendix: executable coefficient replay

```python
"""Binary GL2 degree-two comparison. Python 3.9+, no packages or downloads.
The checks are fiber algebra, independent of the geometric argument.
"""
from itertools import product
from math import comb

def tr(A): return list(map(list,zip(*A)))
def mm(A,B): return [[sum(x*y for x,y in zip(row,col)) for col in tr(B)] for row in A]
def add(A,B,c=1): return [[x+c*y for x,y in zip(r,s)] for r,s in zip(A,B)]
def scale(A,c): return [[x*c for x in r] for r in A]
def red(A,p=2): return [[x%p for x in r] for r in A]
def diag(v): return [[int(i==j)*x for j in range(len(v))] for i,x in enumerate(v)]
def eye(n): return diag([1]*n)
def kron(A,B):
    return [[x*y for x in row for y in col] for row in A for col in B]
def rank(A):
    b=red(A)
    i=0
    for j in range(len(b[0])):
        v=next((s for s in range(i,len(b)) if b[s][j]),None)
        if v is None: continue
        b[i],b[v]=b[v],b[i]
        for s in range(i+1,len(b)):
            if b[s][j]: b[s]=[x^y for x,y in zip(b[s],b[i])]
        i+=1
    return i
def isum(As):
    it=iter(As)
    y=next(it)
    for x in it:y=add(y,x)
    return y
def vec(n,j):return tr([eye(n)[j]])
def rm(A):
    # Keep the point as a separate summand.
    return [[x if (i==0)==(j==0) else 0 for j,x in enumerate(r)]
            for i,r in enumerate(A)]
def read(A):
    # b0, 2 b1, b2-b1 coordinates
    r,s,t=A
    assert all((x+y)%2==0 for x,y in zip(s,t))
    return [r,[(x+y)//2 for x,y in zip(s,t)],t]

words=list(product(range(2),repeat=2))
O=[[int(sum(w)==j) for w in words] for j in range(3)]
inc=tr(O)
tau=[[int(v==w[::-1]) for w in words] for v in words]
assert mm(O,tau)==O and mm(tau,inc)==inc
assert mm(O,scale(tau,-1))!=O
# Wrong sign gives 2-torsion on the ordinary diagonal words.
assert rank(add(tau,eye(4)))==rank(add(tau,eye(4),-1))==1
I=eye(3)
N=[[0,1],[0,0]]
N1,N2=kron(N,eye(2)),kron(eye(2),N)
assert mm(tau,N1)==mm(N2,tau)
f=mm(O,inc)
g=mm(mm(O,N1),inc)
a=add(f,g,-1)
L=[[1,0,0],[0,2,-1],[0,0,1]]
ap=read(a)
assert mm(L,ap)==a and rank(ap)==3
assert mm(ap,vec(3,0))==vec(3,0)
C=[]; B=[]
for d in range(3):
    X=[[int(sum(w)-sum(v)==d and all(x<=y for x,y in zip(v,w))) for w in words]
       for v in words]
    c=[[comb(2-i,d) if i+d==j else 0 for j in range(3)] for i in range(3)]
    b=[[comb(j,d) if i+d==j else 0 for j in range(3)] for i in range(3)]
    assert mm(X,inc)==mm(inc,c) and mm(O,X)==mm(b,O)
    assert mm(read(mm(b,L)),ap)==mm(ap,c)
    C.append(c); B.append(b)
M=isum(C[1:]); MB=isum(B[1:])
assert mm(MB,a)==mm(a,M)==scale(g,2)
assert mm(add(scale(M,1),C[2],-1),vec(3,2))==vec(3,1)
assert mm(add(mm(a,C[1]),scale(g,2),-1),vec(3,2))==scale(vec(3,0),-1)
assert rank(MB)==1 and rank(a)==2 and rank(mm(MB,a))==0
K=mm(M,vec(3,2))
assert K==add(vec(3,0),vec(3,1))
assert rank(mm(a,K))==0 and mm(ap,K)==vec(3,1)
assert rank(M)==1 and rank(mm(M,M))==0
assert rank([r[1:] for r in MB[1:]])==0 # quotient first gives the whole plane
assert rank([r[1:] for r in a[1:]])==1

def control(split,q):
    lam=(1-q)//2
    D=diag([q*q,q,1])
    assert mm(D,a)==mm(mm(a,add(I,M,lam)),D)
    # Actual lift read modulo 4. Changing any lifted numerator by 4
    # is immaterial after the one integral division by two.
    V=read(red(mm(D,L),4))
    assert red(V)==red(read(mm(D,L)))
    adapt=rm if split else lambda x:x
    A=red(adapt(ap))
    assert red(mm(A,A))==I
    W=red(mm(A,mm(adapt(V),A)))
    R=[red(adapt(x)) for x in C]
    T=red(isum(R)); U=red(add(T,I,-1))
    assert mm(U,vec(3,2))==tr([[int(not split),1,0]])
    assert W==(T if lam%2 else I)
    # Find all invariant symmetric tensors, testing every formal coefficient.
    eq=[add([eye(9)[3*i+j]],[eye(9)[3*j+i]],-1)[0] for i in range(3) for j in range(i)]
    for r in range(1,5):
        eq+=isum(kron(R[i],R[r-i]) for i in range(3) if 0<=r-i<3)
    H=[vec(9,0),add(vec(9,1),vec(9,3)),vec(9,4)]
    if split:H.append(add(vec(9,5),vec(9,7)))
    assert rank(eq)+len(H)==9
    assert rank(tr([sum(v,[]) for v in H]))==len(H)
    for v in H:
        assert rank(mm(eq,v))==0 and red(mm(kron(W,W),v))==v
    # Mixed Hom is the centralizer of the polynomial action, with Frobenius
    # acting by left multiplication only in the common diagonal gauge.
    endeq=[]
    for Z in R[1:]:
        endeq+=add(kron(Z,I),kron(I,tr(Z)),-1)
    dim=9-rank(endeq)
    diff=add(kron(W,I),eye(9),-1)
    change=rank(endeq+diff)-rank(endeq)
    assert dim==(5 if split else 3) and change==lam%2
    assert rank(endeq+add(kron(W,tr(W)),eye(9),-1))==rank(endeq)
    return (lam%2,rank(add(W,I,-1)),len(H),dim,change)

if __name__=='__main__':
    if not __debug__:raise RuntimeError("Enable assertions")
    print("q -> (digit, object change rank, square Hom dim, mixed Hom dim, mixed change rank)")
    for q in (3,5,7,9,13,27):
        print(q,"split",control(True,q),"nonsplit",control(False,q))
    print("All binary checks passed.")

```
