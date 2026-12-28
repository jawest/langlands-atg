# Degree-p elementary modifications on the split GL₂ affine flag

This extends the [cubic construction](gl2-cubic-geometry.md). Throughout, $p$ is any **odd coefficient prime**, the base field is $\mathbf F_q$, and $p\nmid q$. All regular projections in this note are modular. The integral construction uses $\mathcal O=\mathbf Z_p$ and depends only on the indicated diagrams modulo $p^2$ for the resulting reduction.

## Result

Write $\mathcal O=\mathbf Z_p$, $k=\overline{\mathbf F}_p$. A bar means reduction followed, when computing the regular quotient, by extension to $k$. Write $\Pi$ for the modular regular projection and $J$ for the **integral** central sheaf of the standard minuscule $\mathcal O_{\mathbf P^1}[1]$. Choose a primitive $p$-adic tame generator, the same lift of arithmetic Frobenius on every leg, and the split loop coordinate. We use arithmetic transport $w:F^*X\to X$, with cyclotomic scalar $q$, and no half Tate twist. The nearby monodromy $m$ is inverse loop-rotation monodromy in the conventions below. In particular $wF^*(m)w^{-1}=m^q$.

Put $L=\ker(m-1)$ **on $\Pi\bar J$**, $A=(\Pi\bar J)\otimes L^\vee$, $\chi=(A/\mathbf1)^\vee$ with $\mathbf1$ the normalized kernel line. With the induced Weil structures define
$$
 B_1=\chi\otimes\Gamma^p A,\qquad B_0=\chi\oplus\operatorname{Sym}^{p-1} A.
$$
Here divided powers mean symmetric tensors and ordinary powers mean symmetric quotients, with the corrected commutor. Set $\gamma=(1-q^{p-1})/(p(p-1)!)\bmod p$.

**Claim.** There are elementary inverse images on the integral affine flag, determined modulo $p^2$ for the purpose of their reductions, whose reductions project after normalization to $B_\eta$ with Weil arrow
$$
             (1+\gamma(m-1)^{p-1})\,w_{B_\eta}.                       \tag{1}
$$
More precisely, write $\Lambda,\Delta,Z$ for the inverse images of §§5–6 and the point line of §6. The two objects to project are $\bar\Lambda$ for $\eta=1$ and $\bar Z\oplus\bar\Delta$ for $\eta=0$. Normalize the result by $(L^\vee)^{\otimes p}\otimes\chi^{\otimes p}$ in both cases. The inverse images use the usual induced arrows. The correction is a consequence of their comparison with the ordinary modular tensors. The proof does not transport a submodule through an assumed integral regular quotient. In particular it computes a connecting map which ordinary reduction of the inclusion loses.

## 1. Coefficient and functor audit

Use the following sources.

* **Book** is [Achar–Riche, Central sheaves on affine flag varieties](https://lmbp.uca.fr/~riche/central.pdf), consulted SHA-256 f3a0fea7fc1e015475024c2e1783ecdc056d763d80cff0483f6735c600fd21cc. Its §5.3.1 explicitly transfers Chapters 2–4 to the étale setting with the coefficients of §9.5.1, including integer rings of finite extensions of $\mathbf Q_\ell$. See §9.5.1 for perverse exactness of shifted nearby cycles, §9.5.2 (9.5.2)–(9.5.3) and Remark 9.5.1 for the choice of lift. Use Remark 5.3.1 and Corollary 9.5.3 for the perverse monodromy convention. The unipotent action factors through $\mathbf Z_p(1)$. We choose a lift fixing compatible roots of the parameter on the tame extension. Use the inverse Weil convention throughout if starting with geometric Frobenius.
* [Achar–Riche, Higher nearby cycles, v2](https://arxiv.org/pdf/2305.11696v2) starts with **field** coefficients. Its Theorem 4.2 and Remark 4.4(2) alone do not prove an integral fusion comparison. Here we use the Book over the DVR and only the indicated two-leg comparisons and their iterates.
* [BRR, Modular affine Hecke category and regular unipotent centralizer, v2](https://arxiv.org/pdf/2005.05583v2) Proposition 3.1, §§4.1–4.3, 5.1, Lemma 5.1, Proposition 5.2, Theorem 5.4, Lemma 5.6, Proposition 5.8, Corollary 9.3 and Proposition 9.4 apply **after reduction**. Both lattice quotients for GL₂ are free and the type A bound is $\ell>1$. The Serre projection is exact, preserves the length-zero simple objects, and takes perverse degree-zero convolution to the quotient tensor product, exact in each variable. Under the equivalence $\Pi\bar J$ is standard restricted to the regular unipotent centralizer, $m$ is the regular element, and the projected central permutation is the ordinary tensor flip. One can choose the marked Jordan frame accordingly. These statements use the compatibility with the restriction functor and with monodromy, not just the abstract equivalence.

Here are details of the exactness needed below. Work in the ordinary perverse heart over $\mathcal O$ and call a sheaf flat if $p$ is monic there. The triangle of multiplication by $p$ shows that such objects reduce perversely, and short exact sequences of flat objects reduce exactly. For a map of flat objects whose reduction is monic, its cokernel is flat if the original map is monic, by the same triangle or the snake lemma. A finite coefficient perverse object killed by $p$ can be viewed in this heart by restriction of coefficients. This restriction is exact by stalks and costalks and fully faithful on hearts by derived adjunction, since reducing a restricted residue object $E$ gives $E\oplus E[1]$ and $\operatorname{Hom}(E[1],E')=0$. One can equally identify the reduction of a flat object with its cokernel of $p$ in this heart. All inverse images below are taken here before extension to the algebraic closure of the coefficient field.

The coefficient comparisons used for $J$ and its powers are the derived ones. For nearby cycles apply the cone of $p$ to the geometric generic pullback, derived direct image and special restriction in Book §9.5.1. These operations commute with this finite cone and on finite coefficients give the usual finite-coefficient operations (restriction of coefficient scalars commutes with the direct image by adjunction to pullback, or compute on geometric stalks). This is also the change to the first finite level in the adic construction. It preserves inertia and the chosen transport. For convolution use the twisted derived external product on the smooth torsors, followed by proper pushforward. Derived coefficient change is monoidal and gives the same comparison there. For the central swaps one can use the two orders in Book Proposition 3.2.1, (3.2.3), Theorem 3.2.3, followed by the component sign. Their maps use smooth and proper base change and the relative product comparison of Lemma 2.4.2 and Corollary 2.4.3. These commute with change of coefficients and simultaneous transport: on the torsors the product map is the exterior comparison restricted along the diagonal, built from adjunction, and the finite-level diagrams are split over the base. Inverting the comparisons preserves both properties. The same applies to the tensorator via (3.4.2), Theorem 3.4.1. This argument never commutes reduction with an arbitrary perverse image.

For spherical powers use Lemma 1.3.2 and its succeeding flatness observation, §1.3.5 Theorem 1.3.11 and §5.3.1. Repeated convolution with the minuscule input has a flat-stalk factor, hence is perverse, and under integral Satake the tensor powers are free over $\mathcal O$. The exact central functor (Lemma 2.4.5) preserves flatness. Thus by Theorem 3.4.1 the derived flag convolutions $J^{\star i}$ here, $i\le p$, are themselves perverse and flat. In particular the comparison in Theorem 3.5.1 on perverse degree zero is an equality on the actual two-leg object. It identifies the Satake transposition with the natural centrality map corrected by **minus** for two standard GL₂ legs (§§1.3.3, 3.5.1). No associativity assertion for general integral perverse flag convolution is needed.

## 2. A primitive map supported at the node

The minuscule family in Book §2.2.4 has two projective lines meeting at the unique length-zero point $z$ in this component, with local chart $x_1x_2=t$ at (2.2.12). Indeed (2.2.11) for two hyperplanes gives the two components and the open chart $u$ meets every orbit. Away from $z$ the family is smooth, so by smooth base change
$N=m_J-1$ has image supported at $z$.

Let $I=i_*\,{}^p H^0 i^!J$ for that point inclusion. It is the maximal point subobject by perverse adjunction ($i^!$ is left t-exact). Its quotient has no point subobject, by applying $i^!$ and using $i^!i_*=\mathrm{id}$. The point module of $I$ is finite free since $J$ is flat. The quotient is flat too, since its $p$-kernel is supported at the point. A point here has connected Iwahori stabilizer, so its equivariant perverse objects geometrically are ordinary coefficient modules. The inverse rotation transformation acts trivially on these point objects by Book §9.5.3. Consequently $N I=0$, $N^2=0$ and $N$ factors through $I$.

Now $\Pi\bar I\hookrightarrow\Pi\bar J$ lies in the kernel line and contains the nonzero projected image of $N$. Thus $I$ has rank one and $\Pi\bar I=L$. The induced map $J\to I$ is epic: its reduced map is nonzero to a simple point object, and its cokernel vanishes by Nakayama at the point. In particular $N$ is primitive. Covariance makes this epimorphism a Weil arrow to $I(-1)$, since $wmw^{-1}=m^q$ in transport notation and $N^2=0$. After projection the quotient of $\Pi\bar J$ by $L$ is therefore $L(-1)$. It follows that $\chi$ has arithmetic scalar $q$. The point sheaf $I$ is convolution-invertible, since translation by a length-zero representative is an isomorphism and its coefficient line is invertible. One could normalize $J$ on one side by $I^{-1}$, but need not give that translated object a central structure. We retain the unnormalized powers and cancel the point twist after projection.

## 3. From the two-leg symmetry to the prime-degree maps

Put $X=J^{\star p}$, and write $i:C\hookrightarrow X$, $o:X\twoheadrightarrow B$ for the simultaneous kernel of the adjacent differences $\tau_j-1$ and the simultaneous cokernel, respectively. Here $\tau_j$ is the corrected transposition of legs $j,j+1$.

The following points justify these constructions at the prime itself.

* Use the associative **derived** tensorators (Book Theorems 3.1.1(2) and 3.4.1), always identifiable on the spherical powers and their central images in the heart by §1. To apply the adjacent two-leg identity, first associate that pair together and then convolve with the remaining factors. This realizes the same transposition as the central image of the spherical one, so the Coxeter relations hold, including $\tau_j^2=1$. No symmetric-group averaging enters.
* By Theorem 3.2.3 the centrality morphism is natural in the flag argument, also for $N$ even though $N$ need not be a spherical morphism. The sign of Theorem 3.5.1 is scalar. Thus $\tau_j N_{j+1}=N_j\tau_j$ and involutivity gives the reverse relation. The adjacent morphisms carry the induced Weil structures, by §1. Here $N_i$ is $N$ on leg $i$. The $N_i$ commute and square to zero, and repeated use of Proposition 3.4.2 gives $m_X=\prod_i(1+N_i)$. This descends and restricts to $B,C$.
* Integral spherical Satake and exactness of the central functor give the indicated kernel and cokernel objects as central images. In the standard tensor word basis the outgoing joint difference map on each fixed-content orbit is the incidence map of a connected graph of words, edges given by adjacent swaps. Its image is saturated over $\mathcal O$ because restricting to a spanning tree gives all edge differences there and the other differences are integral sums along paths. The incoming map has free cokernel on the orbits. Both diagrams therefore have flat kernels, images and cokernels over the DVR, a property preserved by the exact central functor. Thus **these** diagrams reduce exactly. Projecting yields the ordinary divided and symmetric powers in BRR. This argument uses no assertion of reduction-exactness for general images.
* For maps between powers of $I$ and powers of $J$, reduction followed by projection gives the corresponding tensor maps. Indeed both iterated source and iterated target at each binary step are perverse (point translations for $I$, §1 for $J$). Apply BRR Proposition 5.2 to the two morphisms at that step and induct. Its exactness also gives the componentwise injections and surjections on the projected side. No assertion of integral exactness on arbitrary mixed flag convolutions is implicit.

## 4. The integral identities

Set $M_Y=m_Y-1$ on $Y=X,C,B$ and define
$$
 h_Y=\frac{M_Y^{p-1}-\frac{p-1}{2}M_Y^p}{(p-1)!},
 \quad
 f=oi,\quad g_j=o N_1\cdots N_j i,\quad g=g_{p-1},\quad a=f-g .
$$
All denominators shown are units in $\mathcal O$. If $e_j$ is the sum over $j$ distinct legs, then $M_X=\sum_{j=1}^p e_j$. In $M_X^r$ only disjoint nonempty subsets survive, with multiplicity the number of ordered decompositions into $r$ nonempty parts. In particular
$$
 M_X^p=p!\,e_p,\qquad
 M_X^{p-1}=(p-1)!\left(e_{p-1}+\binom p2 e_p\right).
$$
Hence $h_X=e_{p-1}$. All sandwiches of a given size coincide by §3. Any two $(p-1)$-subsets overlap because $p>2$. Consequently
$$
 f h_C=p g,\quad g h_C=0,\quad a h_C=p g,\qquad
 (m_B-1)a=\sum_{j=1}^{p-1}\binom pj g_j.                       \tag{2}
$$
Indeed the full set occurs once in $M_B f$ and once in $M_B g$. Each remaining coefficient is divisible by $p$. The two-leg exchange is important here. Equality of the sandwiches only after modular projection would lose exactly the desired information.

By $w_J F^*(N)=qNw_J$ the arithmetic comparison is
$$
 w_B F^*(a)=(f-q^{p-1}g)w_C=a(1+\lambda h_C)w_C,\qquad
 \lambda=(1-q^{p-1})/p\in\mathcal O .                           \tag{3}
$$
Also $h_C^2=0$ and $w_CF^*(h_C)=q^{p-1}h_Cw_C$, by the elementary sum on $X$.

## 5. The inverse image and the entire missing kernel

Over the prime field of coefficients, set
$$
 S_B=\ker(\bar m_B-1),\qquad
 \Lambda=B\times_{\bar B} S_B .
$$
This kernel is Weil stable: the quotient of $t^q-1$ by $t-1$ evaluates at a unipotent element to a unit because $p\nmid q$. The second identity in (2) for $M_Ba$ gives a factorization $a':C\to\Lambda$. Since $pB\subset\Lambda\subset B$, the object $\Lambda$ is flat, with a Weil exact sequence
$$
 0\longrightarrow \bar B/S_B\xrightarrow{\ p\ }\bar\Lambda
       \longrightarrow S_B\longrightarrow 0.                   \tag{4}
$$
In fact $pB/p\Lambda\simeq B/\Lambda$ by injectivity of $p$ on $B$. Computing the inverse image inside $B/p^2B$ and taking its ordinary quotient by $p$ gives the same reduction since $p^2 B\subset p\Lambda$. Using the entire derived reduction of a possibly nonflat $\mathbf Z/p^2$ object in place of this ordinary quotient is unjustified.

In the projected modular fiber suppress the scalar weight and choose $Ne=0,Nv=e$. Denote by $E_j$ the sum of the distinct words with $j$ letters $v$, and $b_j=e^{p-j}v^j$. Then
$$
 f(E_j)=\binom pj b_j,\qquad
 g(E_{p-1})=b_0,\quad g(E_p)=b_1,\quad g(E_j)=0\ (j<p-1).
$$
Thus $\operatorname{im}\Pi\bar a=\langle b_0,b_p-b_1\rangle=\Pi S_B$. For the last equality remove the leading term of a translation-fixed polynomial in $v/e$ using $X^p-X$. No nonconstant polynomial of degree $<p$ can then remain, by the leading difference. The kernel is
$$
 K=\langle E_1,\ldots,E_{p-2}, E_{p-1}+E_0\rangle .
$$
It is one block for the marked element. Indeed
$$
 m E_j=\sum_{i=0}^j\binom{p-i}{j-i}E_i
$$
by counting supersets of the remaining $v$-positions. The $E_0$ term in the difference is zero for $0<j<p$, and the next coefficient for $2\le j\le p-1$ is $p-j+1\ne0$. So $(m-1)^{p-2}(E_{p-1}+E_0)=(p-1)!\,E_1$, and the fixed line in $K$ is $k E_1$.

On $K$ the map $\Pi\bar a'$ factors through the left term of (4). It sends
$$
                       E_1\longmapsto [b_1]\ne 0.              \tag{5}
$$
Indeed $h_C E_p=E_1$ in the fiber. By monicity into $B$, $a'h_C$ equals the composite of $g$ with multiplication by $p$ from $B$ to $\Lambda$ **integrally**. Reduction identifies this composite using the left arrow of (4). This proves (5) without dividing a modular morphism. A nonzero stable kernel would contain the fixed line, so the map is injective. Both spaces have dimension $p-1$, giving an isomorphism. With the surjection onto $\Pi S_B$ this proves
$$
                    \Pi\bar a':\Pi\bar C\xrightarrow{\sim}\Pi\bar\Lambda .
$$
The comparison is one of representations of the full algebraic centralizer. Only the injectivity test uses a single element.

Equation (3) holds for $a'$ with $w_\Lambda$ by monicity into $B$. Modulo $p$, $M_C^p=0$ since this holds on $X$. Therefore $\lambda h_C=\gamma M_C^{p-1}$ after reduction, and this commutes with the induced transport since $q^{p-1}=1$ in the residue field. After the common normalization $(L^\vee)^{\otimes p}\otimes\chi^{\otimes p}$ this is (1) on $B_1$. The normalized quotient line identified by $N$ fixes the marked basis for the twist identification $\chi^{\otimes p}\simeq\chi$ with scalar $q^p=q$ in the residue field.

## 6. Removing the point before reduction

Take the map $Z=I^{\star p}\to X\to B$. On projected reduction this is the nonzero inclusion on $b_0$, by §3. Its reduced source is a simple point line, so the reduction was already monic before projection. The integral map is monic too: a nonzero kernel in a free point line would contain a power of $p$ times that line, impossible since $B$ is flat and the map nonzero. Now $P=B/Z$ is flat by the snake lemma, as is the cokernel of $Z\to X$ by the same argument.

In fact $Z\to X$ factors through $C$. The full product $N_1\cdots N_p$ factors through $Z$ with epic first map: the latter has nonzero projected reduction by §3, hence is epic by Nakayama at the point. Its image in $X$ is preserved by each transposition. These act on the free point line by involutive scalars reducing to $+1$ in the projected fiber. Since $p$ is odd they are $+1$ integrally. Thus the simultaneous factorization exists, and $a'$ there agrees with the original point inclusion, as $g$ vanishes on it.

Now put $S=\operatorname{im}(S_B\to\bar P)$ and $\Delta=P\times_{\bar P} S$. Since $\bar Z\subset S_B$, the preimage of $S$ in $\bar B$ is $S_B$, giving $\Delta=\Lambda/Z$. As a subobject of $P$ it is flat. It follows that $\bar Z\oplus\bar\Delta$ is the point plus the quotient of $\bar\Lambda$ by that point, with induced arrows. Its normalized projection gives (1) on $B_0$. Explicitly the quotient of $\chi\otimes\Gamma^p A$ by $E_0$ identifies with $\operatorname{Sym}^{p-1} A$ by
$$
 w_i=(-1)^i E_{i+1}/i!\ \longleftrightarrow\
       e^{p-1-i}v^i/i!,\qquad 0\le i<p .
$$
For the coefficient of $w_j$ in $U(t)w_i$ use
$\binom{p-j-1}{i-j}=(-1)^{i-j}\binom ij\bmod p$. This gives $t^{i-j}/(i-j)!$ on both sides. Before separating the point, the only extra term is $t^p x_0$ in the top column, with $x_0=E_0/(p-1)!$. The diagonal arithmetic weights are $q^{-i}$ on $w_i$ and $q$ on $x_0$. An arithmetic shear is a common translation on the left, respected by these same formulas. The correction descends to the quotient and is the identity on the separated line.

It matters that the fixed kernel is taken before removal of $Z$. In $\Pi\bar P$ the fixed kernel is the plane spanned by $[b_1],[b_p]$, while $\Pi S$ is just the line of their difference.

## 7. Check and scope

In either output $(m-1)^{p-1}$ sends $w_{p-1}$ to $w_0$ and kills the other displayed vectors. On the split divided square, let $Q_j=\sum_{i=0}^j(-1)^i w_i\otimes w_{j-i}$ for even $j\le p-1$. These are invariant by the binomial cancellation of all positive powers in the translation. On the Hom from the square of the $w_0$ line the change is
$$
                    Q_{p-1}\longmapsto Q_{p-1}+2\gamma Q_0 .
$$
The two signs are positive since $p-1$ is even. For the nonsplit module that vector is excluded by the extra $t^p x_0$ term. The arithmetic digit obeys $\gamma(q^r)=r\gamma(q)$ modulo $p$ by the binomial expansion modulo $p^2$.

Run the appendix with Python 3.9+ and assertions enabled. It checks every subset sandwich on the word orbits for $p=3,5,7,11$, verifies the correction term of $h$ on a cyclic word for the commuting square-zero operators, and tests the actual connecting rank $2,4,6,10$, respectively. A second calculation uses the monomial inverse image modulo $p^2$ and all translation coefficients through the tensor square, including the split and nonsplit invariant-space ranks and arithmetic shears. For example the split Hom dimension at $p=5$ is five, and $q=2,32$ give digits $3,0$ and ranks $4,3$ for $F-1$. At $p=3$, $q=2,8$ the split ranks are $2,1$. The code tests fiber arithmetic. The geometric proof uses the cited comparisons above.

The claim concerns these specific integral Iwahori perverse objects with induced Weil structures and their modular regular images. It supplies neither an integral regular-quotient equivalence nor an identification with nearby cycles of a Tate curve. The elementary modification is performed before forming further tensor powers. Its correction is not proposed as a monoidal change of the entire category.


## Appendix: executable coefficient replay

```python
"""Odd prime geometric comparison: word identities and integral fiber controls only.
Python >=3.9, standard library. Matrices are lists of columns.
"""
from math import comb, factorial as fac

def rank(cols,p):
    basis={}
    for v in cols:
        v=[a%p for a in v]
        for i,u in sorted(basis.items()):
            v=[(x-v[i]*y)%p for x,y in zip(v,u)]
        if any(v):
            i=next(j for j,x in enumerate(v) if x)
            basis[i]=[x*pow(v[i],-1,p)%p for x in v]
    return len(basis)

def check(p,q,eta):
    n=p+1
    I=range(n)
    R=p*p
    gamma=((1-pow(q,p-1,R))//p)*pow(fac(p-1),-1,p)%p
    def unit(j):
        return [int(i==j) for i in I]
    def plus(u,v,c=1):
        return [x+c*y for x,y in zip(u,v)]
    def mul(c,u):
        return [c*x for x in u]
    def red(v):
        return [a%p for a in v]
    def mapv(B,x):
        return [sum(a*b[j] for a,b in zip(x,B))%p for j in I]
    def prod(A,B):
        return [mapv(A,v) for v in B]
    def translation(v,d):
        # [t^d] on degree-p monomials e^(p-j) f^j in the ORIGINAL lattice
        return [v[j+d]*comb(j+d,d)%R if j+d<=p else 0 for j in I]
    def F(v):
        return [q**(p-j)*v[j]%R for j in I]
    # Kernel before projecting constants, versus after.
    diff=[[sum(translation(unit(j),d)[i] for d in range(1,n))%p
           for i in I] for j in I]
    assert n-rank(diff,p)==2
    assert diff[p]==diff[1]==unit(0)
    assert p-rank([v[1:] for v in diff[1:]],p)==2
    assert (p-1)-rank([v[1:] for v in diff[1:]],p)==1 # projected fixed line
    # Lift x0 and the adapted basis. eta=0 uses constants as a separate summand.
    x=mul(pow(fac(p-1),-1,R),unit(0))
    basis=[x]
    for j in range(1,p):
        v=mul(p*pow(fac(j),-1,R),unit(j))
        basis.append(plus(v,x,-eta*int(j==p-1)))
    basis.append(mul(pow(fac(p-1),-1,R),plus(unit(p),unit(1),-1)))
    def read(v,source):
        # Class in the elementary modification modulo p, using only Z/p^2
        t=fac(p-1)*v[p]%R
        b=[]
        for j in range(1,p):
            w=(v[j]+int(j==1)*v[p])%R
            assert w%p==0
            b.append(fac(j)*(w//p)%p)
        a=fac(p-1)*v[0]%p if eta or source==0 else 0
        return red([a+eta*b[-1],*b,t])
    coeff=[[read(translation(v,d),i) for i,v in enumerate(basis)] for d in I]
    actual=[read(F(v),i) for i,v in enumerate(basis)]
    assert coeff[0]==[unit(i) for i in I]
    for d in range(1,n):
        for j in I:
            expected=[0]*n
            if j>d:
                expected=mul(pow(fac(d),-1,p),unit(j-d))
            if j==p==d:
                expected=mul(eta,unit(0))
            assert coeff[d][j]==expected
    E=[unit(i) for i in I]
    for d in range(p-1):
        E=prod(coeff[1],E)
    assert E==[[0]*n for i in range(p)]+[unit(1)]
    Tminus=[[sum(A[j][i] for A in coeff[1:])%p for i in I] for j in I]
    v=[unit(i) for i in I]
    for d in range(p-1):
        v=prod(Tminus,v)
    assert E==v
    standard=[mul(q,unit(0))]+[mul(pow(q,1-i,p),unit(i)) for i in range(1,n)]
    standard=[red(v) for v in standard]
    assert actual==prod([red(plus(unit(i),E[i],gamma)) for i in I],standard)
    for d in I:
        assert prod(actual,coeff[d])==[red(mul(q**d,v)) for v in prod(coeff[d],actual)]
    # Direct symmetric-tensor invariant computation in the full tensor square.
    pairs=[(i,j) for i in I for j in range(i,n)]
    def tensor(A,B):
        return [x*y for x in A for y in B]
    def sym(i,j):
        w=tensor(unit(i),unit(j))
        return plus(w,tensor(unit(j),unit(i))) if i!=j else w
    def action(A,B,w):
        ans=[0]*(n*n)
        for index,v in enumerate(w):
            if v:
                i,j=divmod(index,n)
                ans=plus(ans,tensor(A[i],B[j]),v)
        return red(ans)
    def sqtest(w):
        out=[]
        for d in range(1,2*p+1):
            v=[0]*(n*n)
            for i in range(max(0,d-p),min(p,d)+1):
                v=plus(v,action(coeff[i],coeff[d-i],w))
            out.extend(red(v))
        return out
    H=[sym(0,0),sym(0,1)]
    for j in range(0,p-eta,2):
        v=[0]*(n*n)
        for i in range(j+1):
            v=plus(v,tensor(unit(i+1),unit(j-i+1)),(-1)**i)
        H.append(red(v))
    assert all(not any(sqtest(w)) for w in H)
    assert rank(H,p)==len(H)==len(pairs)-rank([sqtest(sym(i,j)) for i,j in pairs],p)
    def shear(c):
        return [[sum(c**d*A[i][j] for d,A in enumerate(coeff))%p for j in I] for i in I]
    for w in H:
        a=action(actual,actual,w)
        delta=red(plus(a,action(standard,standard,w),-1))
        assert delta==red(mul(2*gamma if not eta and w==H[-1] else 0,H[2]))
        for b in (1,p-1):
            Z=prod(shear(b),actual)
            assert action(Z,Z,w)==a
    return gamma,len(H),rank([plus(action(actual,actual,w),w,-1) for w in H],p)

def sandwich(p):
    """Compare maps on actual tensor words, prior to the independent lattice test."""
    # Subsets are word masks with bits marking the second letter.
    # U(1) expands a basis word on all its submasks with coefficient one.
    n=1<<p
    allbits=n-1
    weights=[bin(u).count("1") for u in range(n)]
    def inc(j):
        return [int(t==j) for t in weights]
    def out(x):
        v=[0]*(p+1)
        for i,t in enumerate(weights): v[t]+=x[i]
        return v
    def step(x):  # M_X via one (1+N_i) at a time
        z=x[:]
        for i in range(p):
            for u in range(n):
                if u&(1<<i): z[u^(1<<i)]+=z[u]
        return [t-y for t,y in zip(z,x)]
    def nm(x,s):   # product of the N_i for i in s
        return [0 if u&s else x[u|s] for u in range(n)]
    def vec(j): return [int(k==j) for k in range(p+1)]
    def dif(x,y): return [a-b for a,b in zip(x,y)]
    def sc(c,x): return [a*c for a in x]
    def total(terms): return list(map(sum,zip(*terms)))
    def sand(x,s): return out(nm(x,s))
    def a(x): return dif(out(x),sand(x,allbits>>1))
    def bm(x):
        return [sum(comb(j,i)*x[j] for j in range(i+1,p+1)) for i in range(p+1)]
    def lattice(x):
        # Ordered b0,pb1,...,pb_(p-1),bp-b1
        z=x[:]
        z[1]+=z[p]
        for j in range(1,p):
            assert z[j]%p==0
            z[j]//=p
        return z
    def low(x): return [v%p for v in x]
    # Check the symmetric-sum identity on the top word. Products of the N_i
    # generate all words from this one, and commute with both sides.
    y=inc(p)
    for _ in range(p-1): y=step(y)
    z=step(y)
    assert y!=sc(fac(p-1),inc(1))  # omitting the correction fails
    assert dif(y,sc((p-1)//2,z))==sc(fac(p-1),inc(1))
    assert z==sc(fac(p),inc(0))
    mats=[]
    for j in range(p+1):
        x=inc(j)
        c=[sand(x,(1<<r)-1) for r in range(p+1)]
        for s in range(n):
            # Directly compute the signed sandwich on each admissible input word.
            # For a fixed s only masks containing s contribute.
            sub=allbits^s
            counts=[0]*(p+1)
            while True:
                if x[s|sub]: counts[weights[sub]]+=1
                if sub==0: break
                sub=(sub-1)&(allbits^s)
            assert counts==c[weights[s]]
        hx=total(nm(x,allbits^(1<<i)) for i in range(p))
        assert a(hx)==sc(p,c[p-1])
        assert bm(a(x))==total(sc(comb(p,r),c[r]) for r in range(1,p))
        assert a(step(x))==bm(a(x))
        mats.append(lattice(a(x)))
        if j==p:
            assert hx==inc(1) and c[p-1]==vec(1)
            assert lattice(a(hx))==vec(1)
    assert rank(mats,p)==p+1
    assert mats[0]==vec(0) and mats[p]==vec(p)
    # Check the entire block K, including the signed last preimage E_(p-1)+E0.
    K=[inc(i) for i in range(1,p)]
    K[-1]=total([K[-1],inc(0)])
    assert all(not any(low(a(x))) for x in K)
    cols=[low(lattice(a(x))) for x in K]
    assert all(v[0]==v[-1]==0 for v in cols) and rank(cols,p)==p-1
    z=K[-1]
    for _ in range(p-2): z=low(step(z))
    assert z==low(sc(fac(p-1),inc(1))) and not any(low(step(z)))
    # All nonzero signed coefficients agree with the separate lattice calculation.
    for i in range(p-1):
        v=low(sc((-1)**i*pow(fac(i),-1,p),mats[i+1]))
        expected=sc(pow(fac(i+1),-1,p),vec(i+1))
        if i==p-2: expected=dif(expected,sc(pow(fac(p-1),-1,p),vec(0)))
        assert v==low(expected)
    for q in [2,2**p,p+1]:
        lam=(1-q**(p-1))//p
        def weight(v): return [a*q**(p-i) for i,a in enumerate(v)]
        for j in range(p+1):
            x=inc(j)
            hx=total(nm(x,allbits^(1<<i)) for i in range(p))
            assert lattice(weight(a(x)))==sc(q**(p-j),lattice(a(total([x,sc(lam,hx)]))))
    print('p',p,'words',n,'all sandwiches, integral h, connecting rank',p-1,'OK')

def main():
    if not __debug__:raise RuntimeError("Enable assertions")
    for p in [3,5,7,11]: sandwich(p)
    for p,q in [(3,2),(3,8),(3,4),(3,5),(5,2),(5,11),(5,32),(7,3),(7,128),(11,2)]:
        split=check(p,q,0)
        nonsplit=check(p,q,1)
        print("p,q",p,q,"(gamma, Hom dimension, rank(F-I)) split/nonsplit",split,nonsplit)
        if (p,q)==(3,2):assert split==(1,4,2) and nonsplit==(1,3,1)
        if (p,q)==(3,8):assert split==(0,4,1) and nonsplit==(0,3,1)
    print('all checks passed')

if __name__=='__main__':
    main()
```
