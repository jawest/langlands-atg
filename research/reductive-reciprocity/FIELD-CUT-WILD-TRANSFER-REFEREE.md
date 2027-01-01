# Principal kernels in unramified unitary base change

Independent review of [*The least principal level for every three-line matching on definite U(3)*, §§3–4](https://github.com/jawest/langlands-atg/blob/58a4519b31df7aa240362cdc5f99e043a5a98940/research/reductive-reciprocity/FIELD-CUT-LEVEL-OPTIMUM.md#L54).

**Verdict.** The conductor obstruction and the singleton substitution survive, including at the ramified-over-$\mathbf Q_2$ base field in the draft. The asserted equality of orbital integrals of *unnormalized characteristic functions* for maximal compact volumes one is false. Replace the two maximal compact coset spaces by the two principal coset spaces, and compare **idempotents**. There is also a power of two to track when changing discriminant conventions. Neither issue changes the stable dimension formula. This review does not assess the finite flag or intertwining calculations of §§5–6 or certify the global optimum.

## 1. Setting and the precise correction

Let $L/k$ be an unramified quadratic extension of nonarchimedean local fields of characteristic zero, with conjugation denoted by a bar, base uniformizer $\pi$ and base residue cardinality $q$. Put $M=GL_3(L)$, $G=U_3(k)$, $\theta(g)=(g^*)^{-1}$, with $*$ the Hermitian adjoint for a unimodular quasi-split form. Put
$$
 C=GL_3(\mathcal O_L),\quad K=G\cap C,\quad
 C_n=1+\pi^n M_3(\mathcal O_L),\quad K_n=G\cap C_n\quad(n\ge1).
$$
Use a pinned antidiagonal model for the twisted space $M\theta$ and its $\theta$-stable Borel. Integral basis changes transport all these kernels. One may work in orthonormal coordinates for the integral argument. Indeed a nondegenerate Hermitian form over the residue field represents a nonzero value, also in characteristic two by surjectivity of the residue trace applied to a cross term. Lift a vector of unit norm, rescale by unit norm surjectivity, split it off and repeat. Unit norm surjectivity follows from the finite-field norm and successive lifting by residue trace. This identifies the unimodular models needed here.

Write $e_J=1_J/\mathrm{vol}(J)$. For matching representatives meeting the indicated kernels and corresponding centralizer measures, the raw integrals (without discriminants) satisfy
$$
       O^\theta_\delta(e_{C_n})=O_\gamma(e_{K_n}),\qquad
       O^\theta_\delta(1_{C_n})
       =\frac{\mathrm{vol}(C_n)}{\mathrm{vol}(K_n)}
          O_\gamma(1_{K_n}).                                      \tag{1}
$$
On the left the function is on the $\theta$-coset using its standard base point. With $\mathrm{vol}(C)=\mathrm{vol}(K)=1$, the ratio is
$$
 \frac{|U_3(q)|}{|GL_3(q^2)|}\ q^{-9(n-1)} .
$$
Here $|U_3(q)|=q^3(q+1)(q^2-1)(q^3+1)$ by counting orthonormal bases, and $|GL_3(q^2)|=(q^6-1)(q^6-q^2)(q^6-q^4)$. The kernel steps have respective dimensions 9 and 18 over the residue field. Lifting unitaries is justified in §2. At $q=2$ the ratio is $1/280$ for $n=1$ and $1/143360$ for $n=2$.

**Concrete failure.** In orthonormal coordinates choose $z=(1+\pi^n b)/(1+\pi^n\bar b)$ with $b-\bar b$ a unit and $z\ne\pm1$, and $\gamma=\mathrm{diag}(1,z,z^{-1})$. Its lift $\delta=P(\gamma)$ below belongs to $C_n$. For $c=1+E_{12}$ the element $c^{-1}\delta c^{-*}$ is not even $1\bmod\pi$ since $cc^*\not\equiv1$. The identity and $c$ represent the same right $C$-coset. Thus membership is not a function of that coset. Even treating membership as existence of a good representative fails to give its measure. The orbital integral is positive here because the good set contains an open neighborhood. Formula (1) therefore gives a strongly regular counterexample to the unnormalized equality, with no singular-orbit ambiguity.

## 2. Integral descent without division by two

Choose $a\in\mathcal O_L$ of trace one, and write $P(X)=a+\bar a X$ (scalar constants denote scalar matrices). For $\delta\in C_n$ define
$$
       \beta=\delta\delta^{-*},\qquad H=P(\beta)^{-1}\delta .
$$
Then $\beta\equiv1$ and $P(\beta)\equiv1\bmod\pi^n$. From $\delta=\beta\delta^*$ and $\delta\beta^*=\beta^{-1}\delta$ one obtains
$$
 H^*=\beta^{-1}(\bar a+a\beta^{-1})^{-1}\delta=H,\qquad
 \beta H\beta^*=H .
$$
In particular $H\equiv1\bmod\pi^n$. More generally, wherever defined, $\beta$ and $H$ transform under $\delta\mapsto g^{-1}\delta g^{-*}$ by conjugation and by $H\mapsto g^{-1}Hg^{-*}$ respectively.

There is $h\in C_n$ with $H=hh^*$. Starting with $h=1$, if $h^{-1}Hh^{-*}=1+\pi^j A$ for $j\ge n$, solve $X+X^*=\bar A_{\rm res}$ over the residue field, where the right side means reduction of $A$. One can use triangular entries and the residue trace on the diagonal. More simply take $X=aA$ before reduction, since $A=A^*$. Replace $h$ by $h(1+\pi^j X)$. The new error is in $\pi^{2j}$, so the process converges also at two. The same correction applied to an arbitrary integral lift of a unitary residue matrix proves surjectivity onto unitary matrices modulo every $\pi^j$.

Now $\gamma=h^{-1}\beta h\in K_n$ and $h^{-1}\delta h^{-*}=P(\gamma)$. Conversely for $\gamma\in K_n$, $P(\gamma)=\gamma P(\gamma)^*$ and its norm is $\gamma$, with $H=1$. A twisted conjugator between $P(\gamma)$ and $P(\gamma')$ must therefore be unitary and conjugate $\gamma$ to $\gamma'$. All unitary conjugators work. This proves a bijection of **rational classes meeting the kernels** and identifies their centralizers by the same equations over extensions of $k$. In particular for regular $\gamma$ the twisted centralizer is the identical torus $J=G_\gamma$. No assertion that every rational orbit in an entire stable class meets a given kernel is needed.

## 3. Principal cosets and matching Haar measures

Fix $\delta=P(\gamma)$ with $\gamma\in K_n$ regular. Set
$$
 X=\{g\in M:g^{-1}\delta g^{-*}\in C_n\},\qquad
 Y=\{u\in G:u^{-1}\gamma u\in K_n\}.
$$
The inclusion induces a $J$-equivariant bijection
$$
                        Y/K_n \longrightarrow X/C_n .               \tag{2}
$$
Indeed these are right-invariant sets for the indicated subgroups. For $g\in X$, descend its twisted conjugate by $h\in C_n$ as above. Then $gh$ intertwines two representatives with $H=1$, so $gh\in Y$. Injectivity follows from $G\cap C_n=K_n$. The stabilizers $J\cap u C_n u^{-1}$ and $J\cap uK_nu^{-1}$ coincide. In the quotient integral each $J$-orbit of right cosets has mass equal to the ambient subgroup volume divided by the stabilizer volume. Division by the ambient volume proves (1). Equivalently, inside a contributing maximal compact coset the good fraction on the linear side is $[K:K_n]/[C:C_n]$, precisely the missed ratio.

For clarity, the measure prescription in [Kottwitz–Shelstad, *Foundations of twisted endoscopy*, §5.5, (5.5.1) and the paragraph immediately following, pp. 70–71](https://www.numdam.org/item/AST_1999__255__R3_0.pdf) agrees here with the identical-torus convention. In split coordinates identify the second factor by inverse adjoint so that the torus involution exchanges factors. On the Lie algebra write $V$ for the common diagonal-torus coordinate space. The exact sequence comparing invariants and coinvariants is
$$
 0\to V\xrightarrow{x\mapsto(x,x)}V^2
 \xrightarrow{(x,y)\mapsto(x-y,y-x)}V^2
 \xrightarrow{(x,y)\mapsto x+y}V\to0.
$$
The final map is the differential of the product norm in these coordinates. The determinant-line identification has scalar $\pm1$ in the two $V$ coordinates, as seen by using $(x,0)$ to lift both the image coordinate $(x,-x)$ and the quotient coordinate $x$. This calculation descends since the maps are canonical and the two coordinates are identified by the same centralizer torus in (2). In particular one does **not** push the invariant torus measure through the squaring map obtained by restricting the product to the diagonal. Using that map would insert an erroneous dyadic Jacobian. Transport the measure compatibly within each stable class.

## 4. Matching stable classes, transfer factor and normalization

The stable assertion uses the **simple**, untwisted base-change embedding of $U_3$. See [Waldspurger, §§1.3–1.4 and 1.8–1.10, especially pp. 11–13](https://arxiv.org/pdf/0911.1615#page=11) and [Mok, §§2.1, 2.4, 3.1](https://arxiv.org/pdf/1206.0882#page=40). Over an algebraic closure the twisted group is a product with the two factors exchanged after the inverse-transpose identification. A pair $(x,y)$ is twisted conjugate to $(xy,1)$ and its geometric class is determined by the ordinary class of $xy$. On rational representatives the first component is $\delta\delta^{-*}$. This is the ratio in Waldspurger §1.9 with $\nu=1$ and $(-1)^{3+1}=1$. Equivalently one can invert the resulting convention throughout, as inversion preserves the kernels and their stable orbital integrals in the sense $SO_{\gamma^{-1}}(e_{K_n})=SO_\gamma(e_{K_n})$.

Thus (2) matches exactly the contributing rational classes inside each matching stable class. Any omitted rational class has zero integral by definition. For $d^-=0,d^+=3,\mu^+=1$ the product over the negative index set in Waldspurger's Proposition §1.10 is empty, and both character contributions are one. The proposition omits $\Delta_{\rm IV}$. Its apparent denominators involving $P_I(-1)$ cause no extra test at an eigenvalue $-1$. Compute on the dense open where they are defined and extend by local constancy on the strongly regular set, or use constancy of orbital integrals on sufficiently small regular neighborhoods in a fixed torus. This matters at two since $-1$ can belong to a positive principal level. The Whittaker adjustment in Mok §3.1 depends on the datum and additive character, not the orbit or packet. For this base-change datum the invariant diagonal character module and the endoscopic diagonal character module agree over $\mathbf C$ (reversal with sign under conjugation).

**Two discriminants.** [Kottwitz–Shelstad, §4.5, p. 46, Lemma 4.5.A](https://www.numdam.org/item/AST_1999__255__R3_0.pdf) compute the numerator of $\Delta_{\rm IV}$ after removing the full torus, i.e. the centralizer of the twisted fixed torus in the ambient connected group. Here this is the doubled maximal torus. After geometric conjugation to $(\gamma,1)$ the twisted action on the pair of Lie algebras is $(X,Y)\mapsto(\mathrm{Ad}(\gamma)Y,X)$. On the two root-space complements block elimination gives
$$
 \det\begin{pmatrix}1&-\mathrm{Ad}(\gamma)\\-1&1\end{pmatrix}
          =\det(1-\mathrm{Ad}(\gamma)).
$$
Consequently the KS discriminant **ratio** is one. With raw orbital integrals as in KS §5.5, (1) yields matching idempotents in the indicated factor convention.

By contrast the full twisted Weyl discriminant, with only the actual fixed Lie algebra removed as in the display at the start of [Mok §3.1, pp. 39–40](https://arxiv.org/pdf/1206.0882#page=39), retains a three-dimensional quotient of the doubled torus with action $-1$. It satisfies
$$
        |D_{\rm full}(\delta\theta)|^{1/2}
                =|2|_k^{3/2}|D_G(\gamma)|^{1/2}.
$$
At the draft's dyadic place this factor is $1/8$. With the same Haar measures, rewriting the raw KS matching identity using *both* full normalized orbital integrals requires the reciprocal $|2|_k^{-3/2}$ on the twisted side. Dropping $\Delta_{\rm IV}$ and inserting the full discriminants with no further convention change is not literally an equality of these normalizations. This is a conversion of formulas, not evidence of a failure of endoscopic character transfer. The following calibration only uses proportionality. It also avoids deciding where a convention places this fixed factor.

## 5. The stable trace and the conductor bound

Let $\alpha_i$ be unitary characters of $L^\times$ trivial on $k^\times$, the pullbacks of three characters of $D=U(1)(k)$ by $x\mapsto x/\bar x$. All are conjugate-orthogonal. Write $\phi=\bigoplus_i\alpha_i$ and $\Pi$ for normalized linear Borel induction. This induction is irreducible even for repeated characters by [Zelevinsky, Theorem 4.2](https://www.numdam.org/item/ASENS_1980_4_13_2_165_0.pdf#page=21), since singleton segments for unitary characters are unlinked. Let $I$ implement $\theta$ unitarily. The Whittaker choice is unitary and unique with the given normalization by [Mok §3.2, (3.2.1)–(3.2.3)](https://arxiv.org/pdf/1206.0882#page=45). Changing $I$ changes the trace only by a unit scalar.

Use [Mok, Theorem 2.5.1(b) and Theorem 3.2.1, (3.2.8)–(3.2.11)](https://arxiv.org/pdf/1206.0882#page=48) for the quasi-split group. The former gives multiplicity-free tempered packets. The latter applied at $s=1$ gives the sum of ordinary characters, because the Arthur $SL_2$ is trivial, and relates it to the twisted linear character. No non-quasi-split packet comparison is needed. The input here is the stated local theorem with its endoscopic dependencies. By §§2–4 the transferred test is proportional in stable orbital integrals to $e_{K_n}$ by a nonzero constant independent of $\phi$. It follows already that
$$
        \left|\mathrm{tr}(I\mid\Pi^{C_n})\right|
           = c_n\sum_{\pi'\in\Pi_\phi(G)}\dim(\pi')^{K_n},\qquad c_n>0 .       \tag{4}
$$

**Calibration without any flag enumeration.** At $\phi=1^{\oplus3}$ the central scalar surjects on the component group of $O(3)$, so the positive packet has a single member. It is the full normalized unitary Borel induction of the trivial character by [Chen–Zou, Theorem 2.5.1(7) and Theorem 2.5.5](https://arxiv.org/pdf/2008.01771#page=6), using the same trivial line for the middle $U(1)$. In compact pictures the linear intertwiner can act by permutation via $\theta$. Its fixed complete flags over $\mathcal O_L/\pi^n$ are precisely pairs $(\ell,\ell^\perp)$ for a primitive isotropic rank-one summand $\ell$. These are the unitary flag space at the same level. To see transitivity over the ring, pair a primitive generator with a vector of pairing one, make that vector isotropic by a trace correction, and normalize the remaining line by a unit norm. Lift the resulting unitary change of basis by §2. The stabilizer of the standard line reduces from the integral Borel (diagonal units lift and the unipotent relation is solved by trace). Thus the two cardinalities agree and are positive, proving $c_n=1$. No value of either cardinality is used. This also detects a missing fixed normalization in (4).

**Conductor obstruction.** For the vanishing implication one may omit calibration entirely. In the compact picture of $\Pi$, if $f$ is right $C_n$-invariant then at every $c\in C$ it is invariant under left multiplication by diagonal principal units, since $C_n$ is normal in $C$. Induction equivariance multiplies by the product of the three characters on independently chosen units. Hence $f=0$ if any one character is nontrivial on $1+\pi^n\mathcal O_L$. Equation (4) and positivity then kill every member, even if the product character has smaller conductor. The map
$$
             1+\pi^n\mathcal O_L\longrightarrow D_n,\qquad
             x\longmapsto x/\bar x
$$
is onto: on successive quotients $u\mapsto u-\bar u$ maps onto the trace-zero residue space, also in characteristic two, and successive corrections converge. Thus the obstruction is exactly in terms of the line conductors used in the draft. At split places use linear induction directly. At level zero the spherical correspondence forces unramified standard restriction, and an unramified character trivial on $k^\times$ is trivial here. No general preservation-of-depth theorem is required.

## 6. Substitution on the ordinary endoscopic group

In this section use a fixed ordinary datum $G'=U_2\times U_1$, with the minus eigenspace the pair $i,j$ and the plus eigenspace the singleton $k$. These subscripts index positions, not the local field. By [Mok, (2.1.12)–(2.1.13), §2.4 p. 20, §3.2 pp. 47–49](https://arxiv.org/pdf/1206.0882#page=20) the auxiliary characters on the two blocks have signatures $-,+$, respectively. For example take the unramified quadratic character of $L^\times$ on the size-two block and 1 on the singleton. Untwist the two lines on the former by that quadratic character. They are now of the right sign for $U_2$. The same semisimple element and actual embedding work before and after replacing $\alpha_k$ by $\alpha_i$. The two copies of $\alpha_i$ after replacement are in different eigenspaces. There is no change of transfer factor. Indeed this is a fixed block embedding with the same auxiliary characters, not an arbitrary choice for the new parameter.

Let $f'$ be a transfer of $e_{K_n}$ to $G'$. It can be replaced by $1_{D_n}(z) f'(g_2,z)$. To prove it, on a strongly $G$-regular matching pair, $z$ is an eigenvalue of the matching unitary class by [Waldspurger, §1.9](https://arxiv.org/pdf/0911.1615#page=11). If a rational representative $g$ lies in $K_n$, then $(z-1)/\pi^n\in L$ is integral since it is a root of the monic characteristic polynomial of $(g-1)/\pi^n$. Thus for $z\notin D_n$ all matching orbital integrals on $G$ vanish, as does the transferred stable orbital integral. The singleton is constant on stable classes, so the cut preserves the transfer. This suffices on the full regular set of $G'$ by density and local constancy, or directly by the stable transfer quotient [Mok, (3.1.1)–(3.1.2)](https://arxiv.org/pdf/1206.0882#page=40). In particular the argument does not require $f'$ itself to have small pointwise support initially.

The endoscopic stable trace factors by (3.2.9), applied by linearity to finite sums of pure tensors of test functions. The $U_2$ trace stays fixed. The ratio on $U_1$ is trivial on $D_n$ provided only that $\alpha_i/\alpha_k$ has conductor at most $n$ in the pullback sense. Consequently the signed trace is unchanged. This proves the slightly stronger invariance under **any** singleton change trivial on $D_n$, including when the individual conductors are larger. There is no continuity argument across a singular parameter here.

Finally (3.2.11) identifies the signed trace. For distinct lines its value is $D_0+D_k-D_i-D_j$ in the draft's notation. On replacement the element has eigenvalues $-1,+1$ on the repeated multiplicity space and $-1$ on the remaining line. In $O(2)\times O(1)$ it therefore has determinant bits $(1,1)$. The scalar has bits $(0,1)$, so the two admissible characters take values $+1,-1$ on our element. The first is generic by [Chen–Zou (6)](https://arxiv.org/pdf/2008.01771#page=6), also [Mok, Corollary 9.2.4](https://arxiv.org/pdf/1206.0882#page=263). This proves exactly the generic-minus-nongeneric formula. Replacing the reflection on the repeated block by $-I_2$ would instead give the wrong stable sum.

## 7. Reproducible dyadic falsification checks

The following code uses the actual ring at the prime of norm two, with $\pi=\sqrt3-1$, $\pi^2=2-2\pi$, and $\zeta^2=-1-\zeta$ for a primitive cube root. It works modulo $8$, i.e. modulo $\pi^6$, so quadratic error terms remain visible. It samples the full matrix descent at levels 1 through 5, tests the failed maximal-coset assertion, and exhausts the additive trace and multiplicative norm-one lifting tests in this finite ring. These checks neither prove the transfer theorem nor use the finite flag calculations.

~~~python
from itertools import product
from random import Random
from fractions import Fraction
R = range(8)
Z = (0,0,0,0)
U = (1,0,0,0)
P = (0,1,0,0)
A = (0,0,7,0)                 # -zeta has trace one
def add(*args):
    return tuple(sum(t)%8 for t in zip(*args))
def neg(x):
    return tuple(-u%8 for u in x)
def bar(x):
    a,b,c,d=x
    return ((a-c)%8,(b-d)%8,-c%8,-d%8)
def mul(x,y):
    a,b,c,d=x
    e,f,g,h=y
    def base(a,b,e,f):
        return (a*e+2*b*f,a*f+b*e-2*b*f)
    r,s=base(a,b,e,f)
    u,v=base(c,d,g,h)
    l,m=base(a,b,g,h)
    i,j=base(c,d,e,f)
    return ((r-u)%8,(s-v)%8,(l+i-u)%8,(m+j-v)%8)
assert add(A,bar(A))==U
allR=list(product(R,repeat=4))
assert len({add(x,bar(x)) for x in allR})==64
pi=[U]
for j in range(6): pi.append(mul(P,pi[-1]))
assert pi[5]!=Z and pi[6]==Z
J=[{mul(p,x) for x in allR} for p in pi]
assert [len(t) for t in J]==[4**i for i in range(6,-1,-1)]
def inv1(x):
    h=add(U,neg(x))
    y=U
    for _ in range(5): y=add(U,mul(h,y))
    assert mul(x,y)==U
    return y
for n in range(1,6):
    units={add(U,x) for x in J[n]}
    assert {mul(x,inv1(bar(x))) for x in units}=={
        x for x in units if mul(x,bar(x))==U}
I=tuple(U if i%4==0 else Z for i in range(9))
def plus(X,Y): return tuple(map(add,X,Y))
def sc(a,X): return tuple(mul(a,x) for x in X)
def star(X): return tuple(bar(X[3*j+i]) for i in range(3) for j in range(3))
def mm(X,Y):
    return tuple(add(*(mul(X[3*i+l],Y[3*l+j]) for l in range(3)))
                 for i in range(3) for j in range(3))
def inverse(X):
    D=plus(I,sc(neg(U),X))
    Y=I
    for _ in range(5): Y=plus(I,mm(D,Y))
    assert mm(X,Y)==I
    return Y
def poly(X): return plus(sc(A,I),sc(bar(A),X))
def cong(X,n):
    return all(add(x,neg(y)) in J[n] for x,y in zip(X,I))
rng=Random(314159)
for n in range(1,6):
    for trial in range(20):
        X=plus(I,sc(pi[n],tuple(rng.choice(allR) for _ in range(9))))
        B=mm(X,star(inverse(X)))
        H=mm(inverse(poly(B)),X)
        assert star(H)==H and cong(H,n)
        h=I
        for _ in range(3):
            w=inverse(h)
            err=plus(mm(mm(w,H),star(w)),sc(neg(U),I))
            h=mm(h,plus(I,sc(A,err)))
        assert mm(h,star(h))==H and cong(h,n)
        w=inverse(h)
        g=mm(mm(w,B),h)
        assert cong(g,n) and mm(g,star(g))==I
        assert mm(mm(w,X),star(w))==poly(g)
c=list(I)
c[1]=U
assert not cong(mm(c,star(c)),1)
q=2
ratio=Fraction(q**3*(q+1)*(q**2-1)*(q**3+1),
               (q**6-1)*(q**6-q**2)*(q**6-q**4))
assert ratio==Fraction(1,280)
print("100 descents passed, raw level ratios",ratio,ratio/q**9)
~~~

**Scope.** Unramifiedness of the local quadratic extension is essential to the integral argument as given. At a wildly ramified quadratic extension the trace of integral elements need not contain one. The obstruction proved here for the unramified case is necessary for vectors at the specified hyperspecial principal kernel. It is not a claim that every member has vectors whenever all lines pass the conductor test.
