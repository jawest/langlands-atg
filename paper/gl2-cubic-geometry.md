# The cubic elementary modification on the split GL₂ affine flag

Here 3 is the **coefficient** prime. The base field is $\mathbf F_q$, $3\nmid q$. The construction uses integral nearby cycles and a point subobject on the affine flag. All regular projections below are modular.

## Result

Write $\mathcal O=\mathbf Z_3$, $k=\overline{\mathbf F}_3$. A bar means reduction followed, when computing the regular quotient, by extension to $k$. Write $\Pi$ for the modular regular projection and $J$ for the **integral** central sheaf of the standard minuscule $\mathcal O_{\mathbf P^1}[1]$. Choose a primitive 3-adic tame generator, the same lift of arithmetic Frobenius on every leg, and the split loop coordinate. We use arithmetic transport $w:F^*X\to X$, with cyclotomic scalar $q$, and no half Tate twist. The nearby monodromy $m$ is inverse loop-rotation monodromy in the conventions below. In particular $wF^*(m)w^{-1}=m^q$.

Put $L=\ker(m-1)$ **on $\Pi\bar J$**, $A=(\Pi\bar J)\otimes L^\vee$, $\chi=(A/\mathbf1)^\vee$ with $\mathbf1$ the normalized kernel line. With the induced Weil structures define
$$
 B_1=\chi\otimes\Gamma^3 A,\qquad B_0=\chi\oplus\operatorname{Sym}^2 A.
$$
Here divided powers mean symmetric tensors and ordinary powers mean symmetric quotients, with the corrected commutor. Set $\gamma=(1-q^2)/6\bmod 3$.

**Claim.** There are elementary inverse images on the integral affine flag, determined modulo 9 for the purpose of their reductions, whose reductions project after normalization to $B_\eta$ with Weil arrow
$$
             (1+\gamma(m-1)^2)\,w_{B_\eta}.                       \tag{1}
$$
The inverse images use the usual induced arrows. The correction is a consequence of their comparison with the ordinary modular tensors. The proof does not transport a submodule through an assumed integral regular quotient. In particular it computes a connecting map which ordinary reduction of the inclusion loses.

## 1. Coefficient and functor audit

Use the following sources.

* **Book** is [Achar–Riche, Central sheaves on affine flag varieties](https://lmbp.uca.fr/~riche/central.pdf), consulted SHA-256 f3a0fea7fc1e015475024c2e1783ecdc056d763d80cff0483f6735c600fd21cc. Its §5.3.1 explicitly transfers Chapters 2–4 to the étale setting with the coefficients of §9.5.1, including integer rings of finite extensions of $\mathbf Q_\ell$. See §9.5.1 for perverse exactness of shifted nearby cycles, §9.5.2 (9.5.2)–(9.5.3) and Remark 9.5.1 for the choice of lift. Use Remark 5.3.1 and Corollary 9.5.3 for the perverse monodromy convention. The unipotent action factors through $\mathbf Z_3(1)$. We choose a lift fixing compatible roots of the parameter on the tame extension. Use the inverse Weil convention throughout if starting with geometric Frobenius.
* [Achar–Riche, Higher nearby cycles, v2](https://arxiv.org/pdf/2305.11696v2) starts with **field** coefficients. Its Theorem 4.2 and Remark 4.4(2) alone do not prove a modulo-nine fusion comparison. Here we use the Book over the DVR and only the indicated two- and three-leg convolutions.
* [BRR, Modular affine Hecke category and regular unipotent centralizer, v2](https://arxiv.org/pdf/2005.05583v2) §§4.1–4.3, 5.1, Lemma 5.1, Proposition 5.2, Theorem 5.4, Lemma 5.6, Proposition 5.8, Corollary 9.3 and Proposition 9.4 apply **after reduction**. Both lattice quotients for GL₂ are free and the type A bound is $\ell>1$. The Serre projection is exact, preserves the length-zero simple objects, and takes perverse degree-zero convolution to the quotient tensor product, exact in each variable. Under the equivalence $\Pi\bar J$ is standard restricted to the regular unipotent centralizer, $m$ is the regular element, and the projected central permutation is the ordinary tensor flip. One can choose the marked Jordan frame accordingly. These statements use the compatibility with the restriction functor and with monodromy, not just the abstract equivalence.

Here are details of the exactness needed below. Work in the ordinary perverse heart over $\mathcal O$ and call a sheaf flat if 3 is monic there. The triangle of multiplication by 3 shows that such objects reduce perversely, and short exact sequences of flat objects reduce exactly. For a map of flat objects whose reduction is monic, its cokernel is flat if the original map is monic, by the same triangle or the snake lemma. A finite coefficient perverse object killed by 3 can be viewed in this heart by restriction of coefficients. This restriction is exact by stalks and costalks and fully faithful on hearts by derived adjunction, since reducing a restricted residue object $E$ gives $E\oplus E[1]$ and $\operatorname{Hom}(E[1],E')=0$. One can equally identify the reduction of a flat object with its cokernel of 3 in this heart. All inverse images below are taken here before extension to the algebraic closure of the coefficient field.

The coefficient comparisons used for $J$ and its powers are the derived ones. For nearby cycles apply the cone of 3 to the geometric generic pullback, derived direct image and special restriction in Book §9.5.1. These operations commute with this finite cone and on finite coefficients give the usual finite-coefficient operations (restriction of coefficient scalars commutes with the direct image by adjunction to pullback, or compute on geometric stalks). This is also the change to the first finite level in the adic construction. It preserves inertia and the chosen transport. For convolution use the twisted derived external product on the smooth torsors, followed by proper pushforward. Derived coefficient change is monoidal and gives the same comparison there. For the central swaps one can use the two orders in Book Proposition 3.2.1, (3.2.3), Theorem 3.2.3, followed by the component sign. Their maps use smooth and proper base change and the relative product comparison of Lemma 2.4.2 and Corollary 2.4.3. These commute with change of coefficients and simultaneous transport: on the torsors the product map is the exterior comparison restricted along the diagonal, built from adjunction, and the finite-level diagrams are split over the base. Inverting the comparisons preserves both properties. The same applies to the tensorator via (3.4.2), Theorem 3.4.1. This argument never commutes reduction with an arbitrary perverse image.

For spherical powers use Lemma 1.3.2 and its succeeding flatness observation, §1.3.5 Theorem 1.3.11 and §5.3.1. Repeated convolution with the minuscule input has a flat-stalk factor, hence is perverse, and under integral Satake the tensor powers are free over $\mathcal O$. The exact central functor (Lemma 2.4.5) preserves flatness. Thus by Theorem 3.4.1 the derived flag convolutions $J^{\star i}$ here, $i\le3$, are themselves perverse and flat. In particular the comparison in Theorem 3.5.1 on perverse degree zero is an equality on the actual two-leg object. It identifies the Satake transposition with the natural centrality map corrected by **minus** for two standard GL₂ legs (§§1.3.3, 3.5.1). No associativity assertion for general integral perverse flag convolution is needed.

## 2. A primitive map supported at the node

The minuscule family in Book §2.2.4 has two projective lines meeting at the unique length-zero point $z$ in this component, with local chart $x_1x_2=t$ at (2.2.12). Indeed (2.2.11) for two hyperplanes gives the two components and the open chart $u$ meets every orbit. Away from $z$ the family is smooth, so by smooth base change
$N=m_J-1$ has image supported at $z$.

Let $I=i_*\,{}^p H^0 i^!J$ for that point inclusion. It is the maximal point subobject by perverse adjunction ($i^!$ is left t-exact). Its quotient has no point subobject, by applying $i^!$ and using $i^!i_*=\mathrm{id}$. The point module of $I$ is finite free since $J$ is flat. The quotient is flat too, since its 3-kernel is supported at the point. A point here has connected Iwahori stabilizer, so its equivariant perverse objects geometrically are ordinary coefficient modules. The inverse rotation transformation acts trivially on these point objects by Book §9.5.3. Consequently $N I=0$, $N^2=0$ and $N$ factors through $I$.

Now $\Pi\bar I\hookrightarrow\Pi\bar J$ lies in the kernel line and contains the nonzero projected image of $N$. Thus $I$ has rank one and $\Pi\bar I=L$. The induced map $J\to I$ is epic: its reduced map is nonzero to a simple point object, and its cokernel vanishes by Nakayama at the point. In particular $N$ is primitive. Covariance makes this epimorphism a Weil arrow to $I(-1)$, since $wmw^{-1}=m^q$ in transport notation and $N^2=0$. After projection the quotient of $\Pi\bar J$ by $L$ is therefore $L(-1)$. It follows that $\chi$ has arithmetic scalar $q$. The point sheaf $I$ is convolution-invertible, since translation by a length-zero representative is an isomorphism and its coefficient line is invertible. One could normalize $J$ on one side by $I^{-1}$, but need not give that translated object a central structure. We retain the unnormalized powers and cancel the point twist after projection.

## 3. The cubic identity before projection

Put $X=J^{\star3}$. Write $i:C\to X$ for simultaneous invariants of the two adjacent corrected transpositions and $o:X\to B$ for simultaneous coinvariants. They are the central images of the divided and ordinary third powers. Indeed the joint kernel and cokernel diagrams are in integral spherical Satake and the central functor is exact. These diagrams reduce to the same kernels and cokernels. For the joint difference map out of tensor words each orbit gives the incidence map of a connected graph, whose image is saturated by restriction to a spanning tree. For the incoming relations the quotient has a free orbit basis. Thus all images, kernels and cokernels in these diagrams are flat by integral Satake and exactness of the central functor. The adjacent maps reduce to the required commutors by §1. Both $i,o$ carry induced Weil structures.

Let $N_i$ denote $N$ in leg $i$. They commute, square to zero, and
$m_X=\prod(1+N_i)$ by Book Proposition 3.4.2. An adjacent corrected transposition exchanges $N_i,N_{i+1}$ by Theorem 3.5.1 and naturality of Theorem 3.2.3 in the flag argument, then involutivity on this pair. This is the essential integral interchange. Put
$$
 f=oi,\qquad g=oN_1N_2 i,\qquad a=f-g,\qquad
 h_Y=\tfrac12((m_Y-1)^2-(m_Y-1)^3).
$$
Since $h_X=\sum_{i<j}N_iN_j$, all three sandwiches coincide and
$$
 a h_C=3g,\qquad
 (m_B-1)a=3(oN_1i+g),\qquad
 w_B F^*(a)=(f-q^2g) w_C=a(1+\lambda h_C)w_C,
 \quad\lambda=(1-q^2)/3.                                      \tag{2}
$$
For the middle equality the triple product in $(m_B-1)f$ cancels exactly against $(m_B-1)g$. The last uses the simultaneous lift on the tensorator. In particular $a$ need not be a Weil morphism for the original arrows.

## 4. The inverse image and its connecting coefficient

Take
$$
 S_B=\ker(\bar m_B-1),\qquad \Lambda=B\times_{\bar B}S_B .
$$
This is Weil stable since raising a unipotent operator to the prime-to-three power $q$ preserves its fixed kernel. By (2), $a$ factors through $a':C\to\Lambda$. As $3B\subset\Lambda\subset B$, $\Lambda$ is flat and there is a Weil exact sequence
$$
 0\longrightarrow\bar B/S_B\xrightarrow{\ 3\ }\bar\Lambda
     \longrightarrow S_B\longrightarrow0.                       \tag{3}
$$
Indeed the left term is $3B/3\Lambda$ using the injectivity of 3 on $B$. Equivalently take the inverse image inside $B/9B$ and then its ordinary quotient by 3. This gives the same object since $9B\subset3\Lambda$. One must not replace the quotient of this possibly nonflat finite object by its entire derived reduction over $\mathbf Z/9$.

Compute now in the modular BRR fiber, suppressing scalar lines. Choose $Ne=0,Nv=e$ and write $E_j$ for the sum of distinct words with $j$ letters $v$, $b_j=e^{3-j}v^j$. The maps $f,g$ have columns
$$
 f=(b_0,0,0,b_3),\qquad g=(0,0,b_0,b_1).
$$
Hence $\Pi S_B=\langle b_0,b_3-b_1\rangle=\operatorname{im}\Pi\bar a$,
$K=\ker\Pi\bar a=\langle E_1,E_2+E_0\rangle$. In (3) the induced map on $K$ takes $E_1$ to $[b_1]$. Indeed $h_C E_3=E_1$ in the reduced fiber and $a'h_C$ is precisely $g$ followed by multiplication by 3 into $\Lambda$, by (2) and the inclusion into $B$. This computes the connecting coefficient **before** any attempt to divide a modular matrix. In $K$, $(m-1)(E_2+E_0)=2E_1$. Every nonzero stable kernel would contain $E_1$, so the induced map is injective and therefore an isomorphism to the two-dimensional $\Pi(\bar B/S_B)$. By (3), $\Pi\bar a'$ is an isomorphism on the full four-dimensional objects. The last identity in (2) holds with $a'$ and $w_\Lambda$ by monicity into $B$. Projecting, $m^3=1$ on the cube and $\lambda h_C=\gamma(m_C-1)^2$ modulo 3. The correction commutes with transport after projection because $q^2=1$ modulo 3. This proves (1) on the cubic, after tensoring with $(L^\vee)^3\chi^3$ and identifying $\chi^3=\chi$ by the normalized line and the residue scalar.

## 5. Separating the point summand

Use $Z=I^{\star3}\to X\to B$. Its reduction projects to the nonzero map onto $k b_0$ by exact quotient tensor compatibility. Since the reduced source is a simple point object this is monic already before projection. Integrally it is monic as well: a nonzero submodule of a free point line contains a power of 3 times the line, whereas $B$ is flat and the map is nonzero. The cokernel $P=B/Z$ is flat by the snake lemma. The analogous inclusion into $X$ is fixed by both transpositions. Indeed $N_1N_2N_3$ factors through that point line with epic first map (nonzero after projected reduction, then Nakayama), so its image is stable under both transpositions. Their actions there are involutive scalars reducing to $+1$ in the projected fiber, hence $+1$ integrally. Thus $Z$ lifts to $C$ and $a'$ on this line is the original inclusion into $\Lambda$, since $g$ vanishes there.

Set $S=\operatorname{im}(S_B\to\bar P)$ and $\Delta=P\times_{\bar P} S$. The point line reduces into $S_B$, so $\Delta=\Lambda/Z$ by taking inverse images and $\Delta$ is flat as a subobject of $P$. Thus $\bar Z\oplus\bar\Delta$ is the point plus the quotient of $\bar\Lambda$ by that point, with induced arrows. After projection and the same normalization the quotient of $\chi\otimes\Gamma^3 A$ by its $E_0$ line identifies with $\operatorname{Sym}^2 A$ by $(-1)^i E_{i+1}/i!\leftrightarrow e^{2-i}v^i/i!$ for $0\le i\le2$. This follows by substituting $v\mapsto v+te$ on both sides and comparing weights in the diagonal arithmetic frame. A common arithmetic translation is compatible with the same map. The corrected endomorphism descends and vanishes on the separated line after subtracting identity. This proves (1) for the split object. Taking the fixed kernel on $\bar P$ instead would give two directions $[b_1],[b_3]$ in the fiber and would lose their required difference.

## 6. Control and limits

In the normalized frame put $x=E_0/2$, $w_i=(-1)^i E_{i+1}/i!$, separating $x$ in the split case. After a common translation of the fiber identification, $F$ has diagonal $(q,1,q^{-1},1)$ and adds $\gamma w_0$ to the last column. The common translation cancels on equivariant Hom. With $Q_0=w_0^{\otimes2}$ and $Q_2=w_0\otimes w_2-w_1^{\otimes2}+w_2\otimes w_0$, the split divided-square Hom from the square of $\operatorname{im}(m-1)^2$ has basis $x^{\otimes2},x\otimes w_0+w_0\otimes x,Q_0,Q_2$. The nonsplit basis omits $Q_2$. This is verified by the full polynomial coefficient equations in the replay. The source line has scalar one. Thus $Q_2\mapsto Q_2+2\gamma Q_0$ in the split test. At $q=2,8$ the respective digits are $1,0$ and the split ranks of $F-1$ are $2,1$. The nonsplit ranks are $1,1$. The two arithmetic elements are related by cubing. Their reductions on the ordinary normalized standard coincide, although their character squares modulo nine differ.

The appendix runs with Python 3.9+ and assertions enabled. It tests the integral sandwiches, the lattice comparison, all polynomial coefficients on the fiber, and arithmetic matrices. The sheaf comparison is the argument above. It constructs particular Iwahori perverse objects prior to modular projection. It does not assert that the point normalization or the modified lattices are themselves central, that an arithmetic equivalence lifts BRR integrally, or that these sheaves are Tate-curve nearby cycles. The nonexact reduction of the inclusion in (3) is essential.


## Appendix: executable coefficient replay

```python
"""Cubic point modification. Run python3 gl2-cubic-geometry.py with assertions on.
Only the arithmetic coefficients and fiber linear algebra are tested here."""
from itertools import product
from math import comb

def tr(A): return list(map(list,zip(*A)))
def mul(A,B): return [[sum(x*y for x,y in zip(r,c)) for c in tr(B)] for r in A]
def add(A,B,c=1): return [[x+c*y for x,y in zip(r,s)] for r,s in zip(A,B)]
def scale(A,c): return [[x*c for x in r] for r in A]
def mod(A): return [[x%3 for x in r] for r in A]
def diag(v): return [[int(i==j)*x for j in range(len(v))] for i,x in enumerate(v)]
def eye(n): return diag([1]*n)
def rank(A):
    B=mod(A)
    i=0
    for j in range(len(B[0])):
        v=next((s for s in range(i,len(B)) if B[s][j]),None)
        if v is None: continue
        B[i],B[v]=B[v],B[i]
        for s in range(i+1,len(B)):
            c=B[s][j]*B[i][j]
            B[s]=[(x-c*y)%3 for x,y in zip(B[s],B[i])]
        i+=1
    return i
w=list(product(range(2),repeat=3))
I=eye(4)
o=[[int(sum(z)==j) for z in w] for j in range(4)]
inc=tr(o)
def act(z,S):
    if any(not z[i] for i in S): return None
    return tuple(0 if i in S else x for i,x in enumerate(z))
def n(S): return [[int(act(z,S)==y) for z in w] for y in w]
pairs=[n(S) for S in [(0,1),(0,2),(1,2)]]
f=mul(o,inc)
g=mul(mul(o,pairs[0]),inc)
assert all(mul(mul(o,G),inc)==g for G in pairs)
a=add(f,g,-1)
def matrices(r):
    X=[[int(all(x<=y for x,y in zip(dst,src)) and sum(src)-sum(dst)==r)
        for src in w] for dst in w]
    C=[[comb(3-i,r) if j==i+r else 0 for j in range(4)] for i in range(4)]
    B=[[comb(j,r) if j==i+r else 0 for j in range(4)] for i in range(4)]
    assert mul(X,inc)==mul(inc,C) and mul(o,X)==mul(B,o)
    assert mul(B,a)==mul(a,C)
    return C,B
C,B=zip(*(matrices(r) for r in range(4)))
h=C[2]
assert mul(a,h)==scale(g,3)
Y=add(add(C[1],C[2]),C[3])
D=mul(Y,Y)
assert add(D,mul(D,Y),-1)==scale(h,2)
assert not any(map(any,mod(mul(D,Y))))
M=add(add(B[1],B[2]),B[3])
assert rank(a)==2 and rank(M)==2 and rank(mul(M,a))==0
# Lambda generators b0, 3b1, 3b2, b3-b1. The integral comparison has unit determinant.
def lift(A):
    r,s,t,u=A
    assert all((x+y)%3==0 for x,y in zip(s,u)) and all(x%3==0 for x in t)
    return [r,[(x+y)//3 for x,y in zip(s,u)],[x//3 for x in t],u]
L=[[1,0,0,0],[0,3,0,-1],[0,0,3,0],[0,0,0,1]]
ap=lift(a)
assert mul(L,ap)==a and rank(ap)==4
assert tr(ap)[1]==[0,1,0,0] and tr(g)[3]==[0,1,0,0]
for r in range(4): assert mul(lift(mul(B[r],L)),ap)==mul(ap,C[r])
def split(A):
    return [[x if (i==0)==(j==0) else 0 for j,x in enumerate(row)]
            for i,row in enumerate(A)]
def kron(A,B):
    return [[a*b for a in r for b in s] for r in A for s in B]
# Order x0,w0,w1,w2 in the E-basis.
T=diag([2,1,-1,2])
assert mod(mul(T,T))==I
def homtest(splitcase,q):
    P=split if splitcase else lambda A:A
    R=[mod(mul(T,mul(P(A),T))) for A in C]
    assert R[1]==[[0,0,0,0],[0,0,1,0],[0,0,0,1],[0,0,0,0]]
    assert R[3][0][3]==int(not splitcase)
    basis=eye(16)
    eq=[add([basis[4*i+j]],[basis[4*j+i]],-1)[0] for i in range(4) for j in range(i)]
    for r in range(1,7):
        E=scale(eye(16),0)
        for s in range(4):
            if 0<=r-s<=3: E=add(E,kron(R[s],R[r-s]))
        eq+=E
    V=[basis[0],[x+y for x,y in zip(basis[1],basis[4])],basis[5]]
    if splitcase: V.append([x-y+z for x,y,z in zip(basis[7],basis[10],basis[13])])
    assert rank(eq)+len(V)==16 and rank(V)==len(V) and rank(mul(eq,tr(V)))==0
    F=diag([q**(3-j) for j in range(4)])
    lam=(1-q*q)//3
    assert mul(F,a)==mul(mul(a,add(I,h,lam)),F)
    G=lift(mul(F,L))
    assert mul(G,ap)==mul(mul(ap,add(I,h,lam)),F)
    gamma=((1-q*q)//3 * 2)%3
    W=mod(mul(T,mul(P(add(I,h,lam)),mul(F,T))))
    assert W==mod([[q,0,0,0],[0,1,0,gamma],[0,0,q,0],[0,0,0,1]])
    H=diag([1,q,1]+[1]*int(splitcase))
    if splitcase: H[2][3]=2*gamma
    assert mod(mul(kron(W,W),tr(V)))==mod(mul(tr(V),H))
    print('q, split, gamma, Hom dimension, rank(F-I):',q,splitcase,gamma,len(V),rank(add(H,eye(len(V)),-1)))
    return mod(H)
for splitcase in (True,False):
    A=homtest(splitcase,2)
    assert mod(mul(A,mul(A,A)))==homtest(splitcase,8)
    for q in [4,5,7,11]: homtest(splitcase,q)
print('All cubic checks passed.')

```
