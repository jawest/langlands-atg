# A second Euler factor for the Gaussian kernel and a test for its Siegel descent

## Result and dependencies

Take the distinguished line of [Identify][I] for the definite quintic unitary division group over $\mathbf Q$, with Gaussian splitting field $E=\mathbf Q(i)$, division at split 5, trivial infinity, division units at 5 and standard maximal levels elsewhere. Use the normalization and the incidence and forward comparison hypotheses of [I, §1]. Use the compact comparison of [Transfer][T], extended to the two inert spherical tests as explained below. No December manuscript is used.

**New calculation.** For the two positive sphere sums at the inert prime 3, distances $(1,0)$ and $(1,1)$, I get
$$
                T_{10}^{(3)}=24,\qquad T_{11}^{(3)}=-2128.
$$
Consequently for the Gaussian cuspidal transfer $\Pi$, with $X=9^{-s}$,
$$
          L_3(s,\Pi)^{-1}=(1-X)^3(1+\tfrac{158}{81}X+X^2).        \tag{1}
$$
This comes from a simple eigenline on the matrix side and a calculation of 5,533,920 selected two-step paths at one flag. Section 6 gives the reproducible computation. The numerical claims do not require an inverse arithmetic correspondence.

**New exclusion.** For the determinant-one rational descent $P$ of [I] there are four possible standard factors at 3 before using global constraints. If the dyadic type is A, the rational class at 3 must have eigenvalue $-1$ twice. Equivalently its spin trace is zero. A nonzero spin trace at 3 forces dyadic type B, assuming the two-type reduction in [I]. The proof uses a quadratic character of the rational five-dimensional system at coefficient prime 71. It does not assume the existence of a globally normalized four-dimensional spin lift. The zero-trace case does not decide between A and B.

In particular the test can reject proposed classical forms and separates some rational signs invisible over $E$. I do not identify a database entry, select a global spin normalization or infer equality from two Euler factors.

## 1. Why one matrix line suffices

Use the seven flag spaces on the matrix group $U(I_5)$ of [Compute][C] and [Replay][R]. Their levels at 5 are inverse images of standard parabolics, so all embed by pullback in the full-flag space of dimension 2133. The dyadic operators are $H=T_{10}^{(2)}$ and $R=15I+3H+T_{11}^{(2)}$. They are commuting self-adjoint operators for the positive class masses. The imported division-line assertion is $\dim\ker R=1$, with $H=-11$ there.

On the **full flag space**, $H+11I$ has rank 2132 and its kernel lies in $\ker R$. An integral column $v$ with largest absolute entry 164 gives the upper bound by direct multiplication. Deleting row and column 10 (zero based with the ordering below) gives an invertible minor modulo 1000003. This proves the lower bound, independently of tolerance in finding a trial vector. Thus each partial space has joint eigenspace of dimension zero or one, with every nonzero one the very same line in the full space. Any common spherical operator at 3 acts by a single scalar on that line.

Here are details of the comparison needed beyond the literal dyadic statement in [T, §§1–4]. Multiply a dyadic test by a sphere at 3 on both sides. The noncentral comparison uses matching rational classes locally conjugate off 5 with equal centralizer measures. Thus it applies with the extra common factor at 3, since the orbital integrals there are identical. In the central term a rational norm-one scalar has valuation zero at an inert prime. In particular the extra sphere misses every scalar. Even the residual central difference vanishes for this test. The compact flag averaging at 5 commutes with the new operator. For the unit at 3 use the original comparison. These are the precise joint trace identities being used, with coefficients $5,-5,-5,5,5,-5,1$ in the order $5,14,23,113,122,1112,11111$.

On the combined finite spectrum of $(H+11I)^2+R^2$ take a polynomial with value one at zero and zero at every other eigenvalue. The signed sum of its matrix-side traces is one by the division calculation. With either sphere inserted, every nonzero matrix-side contribution is multiplied by the same eigenvalue. Hence this eigenvalue is the division-line eigenvalue. We need neither nonnegativity of the seven weights nor a claim that the two class spaces are isomorphic.

## 2. Inert neighbors and exact normalization

Let $q=3$, write $\mathcal O=\mathbf Z_3[i]$ and let $L$ be a unimodular rank-five lattice. In the Cartan range between $3L$ and $3^{-1}L$, the rank of the leading image $3L'\bmod3L$ is the number of negative elementary divisors. The elementary exponents come in opposite pairs by self-duality. For rank $r=1,2$ the image is an isotropic $r$-space $U$ over $\mathbf F_9$. For fixed $U$ there are $q^{r^2}$ choices. Indeed $L\cap L'$ is the preimage of $U^\perp$ by duality and indices. Lift a basis of $U$ to columns $z$ in $L$, adding $3^{-1}z$ to this intersection. Integrality requires $z^*z=0\bmod9$. Changing $z$ by $3y$ modifies the obstruction by the Hermitian part of the matrix of pairings with $y$ modulo three. Modulo the intersection the solutions form a translate of the skew-Hermitian matrices. The resulting lattices have the correct volume, hence are self-dual.

There are $(q^5+1)(q^2+1)=2440$ isotropic lines by counting norm-zero vectors (each nonzero norm in $\mathbf F_9$ has four preimages). Each lies in $q^3+1=28$ isotropic planes by passing to its three-dimensional quotient. Each plane has ten lines. Thus the degrees are 7320 and $2440\cdot28\cdot81/10=553392$.

The code stores $a=3g$ for a rational unitary isometry $g$ carrying target lattice $L_t$ to a neighbor of $L_o$. The two matrix genus representatives coincide with the standard lattice at 3 and 5. Away from 2 and 3 the matrices are integral with unit determinant locally. At 2 the basis check on $a$ suffices, since 3 is a unit and covolumes agree. At 3 the rank-one condition is checked by the column identities in the code. For the uniqueness key take a nonzero leading column modulo 3 and normalize the first nonzero entry to 1 modulo 3. Let $z_0$ be the resulting residue representative with digits $0,1,2$ on each part. Record also $\mathrm{Im}(z_0^*z)\bmod9$ for the lifted normalized column $z$. The real part is forced by the norm equation, since $2\mathrm{Re}(z_0^*z)\equiv z_0^*z_0\bmod9$. The two parts determine exactly the class modulo the intersection just described. Rescaling by a unit congruent to 1 modulo 3 does not change the key. Distinct keys and the degree count prove completeness. The seed search is only a way of finding representatives.

For two successive steps through a middle lattice, compare the backward and forward leading lines there. Select **distinct orthogonal** lines. Nonorthogonal lines give a nonzero leading product at denominator nine. For orthogonal lines the endpoints are within the denominator-three range. When the lines are distinct the index of their intersection in either endpoint is $9^2$, since their common part in the middle lattice has codimension two modulo 3 and no common fractional line survives. When the lines coincide the common hyperplane already lies in both endpoints. Hence the selection is exactly distance $(1,1)$. Each step permits $28\cdot9\cdot3=756$ continuations. Transitivity on that Cartan sphere gives constant multiplicity $7320\cdot756/553392=10$. Transport of a flag is by $g^{-1}=a^*/3$ at 5, so successive transports multiply in reverse order.

**Satake calculation.** Write the unramified base-change spectrum as $1,u,u^{-1},v,v^{-1}$ and $x=u+u^{-1}$, $y=v+v^{-1}$. For the normalized Satake map, the two sphere sums are
$$
                  81(x+y)+20,\qquad 729xy+162(x+y)+708.             \tag{2}
$$
Here is a direct derivation to control both constant terms. Use the parabolic of an isotropic line in a Witt basis, with Levi $\mathrm{GL}_1(E_3)\times U_3$. In the normalized constant term at diagonal $(3^{-1},m,3)$, the upper unipotent must be integral. The first row requires its vector and central entry integral since the row is multiplied by $3^{-1}$. Conversely an integral unipotent does not change the right coset. The modulus square root is $q^4$ (six vector coordinates and one central coordinate of double weight). Thus the coefficient of the first torus variable is $q^4$ times the $U_3$ unit or first sphere respectively, by elementary divisors. No higher power occurs by the denominator bound. In $U_3$ the same argument gives leading coefficient $q^2$ and degree $q(q^3+1)=84$, hence polynomial $9y+2$ on evaluating the trivial character at $y=q^2+q^{-2}$. Signed permutation invariance then leaves only the two constants. Evaluate at the trivial exponents $(q^4,q^2)$ and the sphere degrees to obtain (2). These variables are the unramified outer characters evaluated on 3 in $E_3$ in normalized Borel induction, i.e. the reciprocal pairs on restriction of the unramified parameter. Inverting a variable for the Frobenius convention has no effect.

The computed values give $x+y=4/81$ and $xy=-316/81$, hence $\{x,y\}=\{2,-158/81\}$. This proves (1). In particular the second negative quadratic trace is close to $-2$ but is not equal to it.

## 3. Standard, adjoint and spin comparisons

Use unitary Euler polynomials $\det(1-X\,\mathrm{Fr}\mid(\ker N)^I)$, now $X=p^{-s}$ over $\mathbf Q$. The Gaussian factor at a rational inert prime uses $X^2$. Write $\epsilon=\omega_{E/\mathbf Q}$. By [I, §§2–4] with its stated global inputs, $P$ is the orthogonal determinant-one rational descent, $P'=P\otimes\epsilon$ the other. For clarity the two-type conclusion here imports the central-sign and small-level Steinberg dimension argument of [I, §3]. If that dimension input is withheld, the positive implication “type A forces zero spin trace” still holds, but excluding A need not select B. I make no new verification of the small-level dimension formula.

### At 3

Squaring the rational Frobenius gives (1). The three-dimensional subspace with square one has an even number of minus signs by determinant. The remaining reciprocal pair has trace $b$ with $b^2-2=-158/81$. Thus the rational standard polynomial is
$$
 (1-X)(1-aX+X^2)(1-bX+X^2),\qquad a=\pm2,\quad b=\pm2/9.          \tag{3}
$$
For $P'$ replace $X$ by $-X$ in the entire polynomial, including the first factor. One cannot exchange $a$ with $-a$ by this prescription while retaining a determinant-one standard representation.

The actual adjoint of the dual $\mathrm{SO}_5$ is of degree **ten**, the exterior square of the standard, unchanged by the quadratic twist. If $u+u^{-1}=a$, $v+v^{-1}=b$, its eigenvalues are two ones, the two reciprocal pairs and $u^{\pm1}v^{\pm1}$ with independent signs. Its trace is $2+a+b+ab$. The centered similitude-one **spin** lift instead has degree four. Its trace $t$ and polynomial satisfy
$$
 t^2=(2+a)(2+b),\qquad
 1-tX+(2+a+b)X^2-tX^3+X^4 .
$$
This follows from weights $u^{\pm1/2}v^{\pm1/2}$ and $\wedge^2\mathrm{spin}=1\oplus\mathrm{std}$. For scalar weight three put $A_3=3^{3/2}t$, the arithmetic spin trace. The following numbers apply to an unramified spin lift of trivial normalized similitude. With unramified similitude $\mu$ divide the squared trace and the second coefficient by $\mu(\mathrm{Fr}_3)$ before comparison.

|$a$|$b$|$9\mathrm{tr}P_3$|$A_3^2$|arithmetic spin coefficient of $X^2$|
|---:|---:|---:|---:|---:|
|2|$2/9$|29|240|114|
|2|$-2/9$|25|192|102|
|$-2$|$2/9$|$-7$|0|6|
|$-2$|$-2/9$|$-11$|0|$-6$|

In particular the rationally scaled standard trace at 3 would decide all four signs. The arithmetic spin trace alone cannot separate the last two rows. A ramified scalar twist of an unramified spin lift can delete its Euler factor at 3 without changing the projective class. One must undo such twists before using the table.

### At 2

Write $e=\epsilon_2$, $\eta$ the unramified sign, $\zeta$ unramified with Frobenius value $z$, $z+z^{-1}=-3/2$. Take the Frobenius lift inside $W_{E_w}$. Type A is $1, \eta e,\eta e,\zeta e,\zeta^{-1}e$. Type B is $e,\eta,\eta e,\zeta e,\zeta^{-1}e$. Both have zero monodromy. The Gaussian restriction has polynomial $(1-X)(1+X)^2C(X)$ with $C(X)=1+3X/2+X^2$ since $w$ has residue size two. In the following table the entries are inverse Euler factors.

|type|$P$|$P'$|adjoint, degree ten before taking inertia|
|---|---|---|---|
|A|$1-X$|$(1+X)^2C(X)$|$(1-X)^2 C(-X)^2$|
|B|$1+X$|$(1-X^2)C(X)$|$(1-X^2)C(X)C(-X)$|

Indeed the adjoint invariants are the exterior square of the four-dimensional $e$-space. This gives a separating test even for the adjoint lift with the rational quadratic twist forgotten. The two standard conductors are $2^8 5^4$ and $2^2 5^4$, respectively for $P,P'$. Only $P$ has the determinant of the usual $\mathrm{Sp}_4$ standard transfer.

For a similitude-one spin lift of A take $d$ unramified with $d^2=\eta\zeta$, and $f=\eta e/d$. The characters are $d,d^{-1},f,f^{-1}$. Its unitary Euler polynomial is $1-(d(2)+d(2)^{-1})X+X^2$, with squared trace $7/2$. Twisting by $e$ exchanges the two pairs of invariant candidates. Their traces differ by sign. Any other quadratic inertia character makes both pairs ramified. Thus for trivial normalized similitude the two possible local arithmetic spin factors at minimal conductor are
$$
                    1\pm2\sqrt7\,X+8X^2 .
$$
In B use the dihedral parameter $\tau$ of [I, §3] with determinant $\eta e$, twisted by an unramified $\nu$ with $\nu^2=\zeta/\eta$. The sum $\tau\nu\oplus(\tau\nu)^\vee$ gives the lift. Its local polynomial is one, also after every scalar twist since each two-dimensional summand stays irreducible and cannot have inertia invariants. The minimum spin exponents are 4 and 8 respectively. For A at least one pair must have conductor at least two per character. For B the inducing characters on the unramified quadratic field have ratio $e\circ N$ of conductor two, unchanged by a base-field twist, so each conjugate pair has conductor at least two per inducing character. Equality holds in the displayed model.

### Infinity and levels

At infinity the standard parameter is $I_4+I_2+1$, with $I_j$ induced from angular exponent $j$ on $z/|z|$. For $P'$ the final line becomes sign. The spin angular exponents are $\pm3,\pm1$ and the arithmetic weights are $0,1,2,3$. The holomorphic member has scalar weight three. At 5 the standard principal Deligne block has size five, the spin block size four by restriction of the spin weights to the principal cocharacter. The untwisted unitary standard factor is $1-5^{-2}X$ in inverse notation. An unramified sign on the spin lift gives $1\mp5^{-3/2}X$. The minimum spin conductor exponent there is three. Hence the minimal local spin conductors multiply to **2000 or 32000**, distinct from the standard conductors and from the common classical $\mathrm{Sp}_4$ space $S_3(\Gamma(4)\cap B(5))$ of [I, §4]. The latter uses a full flag at 5. These products are local bounds. Using them as exact paramodular levels requires a global lift with the stipulated twists and local newform hypotheses, cf. [Roberts–Schmidt][RS]. The assertion that some $\mathrm{Sp}_4$ constituent has a fixed vector does not select such a lift.

## 4. A spinor-norm restriction without a global spin lift

**Proposition.** In A the first two rows of (3)'s table are impossible.

Use the self-dual regular algebraic cusp $P$ over $\mathbf Q$ supplied by [I, §2]. By [Barnet-Lamb–Gee–Geraghty–Taylor, Theorem 2.1.1(1)–(3)][BL] take its semisimple system at $\ell=71$, removing the Tate shift $|\det|^{-2}$ of their local formula to center the weights. This is the odd-rank polarized case with trivial central character and trivial coefficient highest weight. In particular WD compatibility away from 71 includes 2 and 5. The centered determinant is one and the system is self-dual by good-prime comparison. The single Jordan block on inertia at 5 forces irreducibility, also over $E$, by complete reducibility and persistence under finite extension. Thus the invariant pairing is symmetric by odd dimension.

Here the coefficient field of definition matters. At almost all split primes the centered trace is rational. Indeed the split spherical operator on the division class space preserves the rational one-dimensional kernel, and the standard split trace differs from its first sphere eigenvalue by the integral normalization power $p^{-2}$ (use the inverse sphere if needed). The degree-one split primes have density one upstairs in $E$. Hence coefficient conjugation over $\mathbf Q_{71}$ fixes the trace on $\Gamma_E$ by Chebotarev. The conjugate representation is isomorphic there. Two extensions of that irreducible restriction differ by at most $\epsilon$ by Schur, and the determinant rules this out. There is a $\mathbf Q_{71}$-model: choose an orthonormal basis over a finite Galois coefficient extension. For every coefficient automorphism the intertwiner can be chosen orthogonal with determinant one, uniquely by irreducibility and odd rank. Its entries are already in the extension by uniqueness over the algebraic closure. These intertwiners satisfy the cocycle relation, giving descent of the quadratic space and representation. No assumption of split integral lattices is involved.

Compose the resulting representation with the spinor norm on its rational special orthogonal group and the quadratic sign of the **unit part** of a $71$-adic square class, sending $71$ to $+1$. Call the resulting global quadratic character $\chi$. It is unramified outside $2,71$: inertia at 5 is unipotent, killed by the spinor norm. At 2 its inertia is trivial or that of $e$, so its conductor exponent there is at most two. By quadratic discriminants
$$
                  \chi\in\{1,\epsilon,\chi_{-71},\epsilon\chi_{-71}\}.
$$
In particular $\chi_{-71}$ is trivial at 2 and takes value $+1$ at 3, by $-71\equiv1\bmod8$ and $-71\equiv1\bmod3$. No assumption on inertia weights at 71 enters.

For $g$ without eigenvalue $-1$ the spinor norm is $\det((1+g)/2)$ modulo squares, by [Zassenhaus's formula, Conrad Theorem C.5.7][Z]. In A multiply the chosen Frobenius at 2 by an inertia element with $e=-1$. The spectrum is $1,1,1,-z,-z^{-1}$. The determinant in the formula is $7/8$, a nonsquare at 71 since 2 is a square and 7 is not. Thus $\chi$ contains $\epsilon$ and $\chi(\mathrm{Fr}_3)=-1$. If $a=2$ the same formula at 3 yields $(2+b)/4$, either $5/9$ or $4/9$, both squares at 71. This contradiction proves the proposition. The characteristic polynomial is unaffected by Frobenius semisimplification, and the two finite calculations use elements with no eigenvalue $-1$. In B the dyadic element used above has two negative eigenvalues, so the argument does not give the same sign.

## 5. What would identify a form

There are three different decisions.

1. **Reject locally.** A purported determinant-one standard transfer with a different rational factor at 2 or a factor outside (3) fails. In particular a trivial-similitude spin newform with minimal A type must have spin trace zero at 3. Even without §4 the A arithmetic polynomial at 2 prevents a rational-coefficient spin match at that minimal conductor. For a level with an additional scalar twist, compare the standard or degree-ten adjoint instead. The familiar normalized symmetric fourth power of a two-dimensional form fails even over $E_w$: its reciprocal traces would be $r,r^2-2$, inconsistent with $-2,-3/2$. A scalar twist cannot help since the determinant and the unique repeated eigenvalue force that scalar to be one. The degree-three adjoint of a single $\mathrm{GL}_2$ form and the degree-ten adjoint just computed are not degree-five standard transfers.
2. **Identify in a restricted global space.** Verify that the candidate's standard lift really is tempered cuspidal on $\mathrm{GL}_5/\mathbf Q$, self-dual of determinant one, with the given infinity type, untwisted Steinberg at 5 and no other odd ramification. Require restriction at 2 to $E_w$ unramified with zero monodromy and an eigenvalue $-1$. With the reverse transfer hypothesis of [I, §§1,5], these tests suffice. Indeed the quadratic base change stays cuspidal by odd rank and determinant, has the required positive parity, and supplies a division line killed by the incidence norm. There is only one such line. The determinant-one descent within its base-change fibre is unique. This identifies a standard parameter and does not identify a particular spin twist or classical vector. The real and ramified packet inputs are substantive, cf. [Gee–Taïbi, §8.1][GT].
3. **Without reverse transfer**, equality of the standard classes outside a finite set suffices by strong multiplicity one. The two small Euler factors by themselves do not supply such equality. The adjoint comparison is blind to the quadratic twist $P\leftrightarrow P'$. No table search or selected pair of coefficients is substituted for the cuspidality and global type checks.

## 6. Reproduction and limitations

Use the definitions in [Compute, lines 109–317][base] exactly at the linked commit, from the first NumPy import through the end of the recursive modular inverse, stopping **before** `def cert`. Append the following Python. I ran this combination locally with NumPy and SciPy, assertions enabled and two OpenBLAS threads. It needs no precomputed tables. The old definitions supply the bases, the two stabilizer generator lists, the dyadic neighbors, the full flag orbit indexing and modular matrix arithmetic. The new code uses those same flags at 5 and no entries of an assumed division incidence matrix.

The two neighbor counts by target are $(4760,2560)$ and $(3840,3480)$, consistent with the stabilizer orders. The maximum test coordinates in the two classes were at indices 10 and 1260, values $-144,164$ up to common sign. Both first-sphere quotients were 24. The partial and final two-step numerators from index 10 were $1901360,3064320$, giving $3064320/(10\cdot(-144))=-2128$. The final minor test returned 2132. An initial column-only pivot choice ran into a singular intermediate block in modular inversion. The listed run uses LU row pivot selection and verifies the full product. A different numerical ordering may require another permutation. Neither SVD nor LU is trusted for rank. The matrix entries and the rounded kernel vector are checked by integer-sized operations, and the modular products before reduction are bounded by $2133\cdot1000003^2<2^{52}$. The seeded scaled matrices have dyadic denominators and are checked by their lattice, unitarity and leading-rank tests. For a different ordering choose a nonzero coordinate for the deleted minor and for each row evaluation.

~~~python
def k3(a):
    u=N.rint(16*a.real).astype(int)%9
    v=N.rint(16*a.imag).astype(int)%9
    col=N.flatnonzero(((u%3!=0)|(v%3!=0)).any(axis=0))[0]
    u=u[:,col];v=v[:,col]
    j=N.flatnonzero((u%3!=0)|(v%3!=0))[0]
    c,d=u[j],v[j];e=(c*c+d*d)%3
    x=(u*c+v*d)*e%9;y=(v*c-u*d)*e%9
    return tuple(x%3)+tuple(y%3)+(int((x%3@y-y%3@x)%9),)
def build3(o):
    out={}; stack=[]
    def seed(g,t):
        if not integral(bi[o]@g@bases[t]):return
        stack.append((g,t))
        while stack:
            a,b=stack.pop()
            k=k3(a)
            if k in out:continue
            out[k]=(a,b)
            stack.extend((m@a,b) for m in gens[o])
    for vv in ([1,1,1,0,0],[1,1,1,1,1+1j],[1,1,1+1j,1+1j,0]):
        for ph in [-1,1j,-1j]:
            z=N.array(vv)
            a=3*I+(ph-1)*3*N.outer(z,z.conj())/(z.conj()@z)
            for g,t in [(I,o)]+list(edges[o].values()):
                # dyadic correction on right
                b=g@a
                seed(b,0)
                for f,l in list(edges[0].values())+list(edges[1].values()):seed(b@f,l)
                if o==1:
                    for c,k in list(edges[0].values()):
                        for f,l in edges[k].values():seed(b@c@f,l)
                if len(out)==7320:return out
    return out
P3=[build3(o) for o in range(2)]
assert all(len(d)==7320 for d in P3)
for o,dct in enumerate(P3):print('three',o,len(dct),Counter(b for a,b in dct.values()))
part=(1,)*5
M,H=compute(part)
nodes,maps=tree(part)
W=H+11*N.eye(len(M))
U,S,V=la.svd(W)
v=V[-1];v=v/min(abs(v[abs(v)>1.e-7]))
print('v',max(abs(v)),max(abs(v-N.rint(v))))
v=N.rint(v).astype(int)
assert v.any() and not (W@v).any() and not (M@v).any()
def row(o):
    return max([i for i,(b,_,_) in enumerate(nodes) if b==o],key=lambda i:abs(v[i]))
def mods(dct,o):
    g=N.array([g for g,t in dct.values()])
    assert integral(16*g)
    for a,t in dct.values():assert integral(bi[o]@a@bases[t])
    assert N.all(g@g.conj().transpose((0,2,1))==9*I)
    return mod5(g.conj().transpose((0,2,1)))*2%5,N.array([t for g,t in dct.values()])
for o in range(2):
    i=row(o);A,T=mods(P3[o],o)
    print('eigen',i,v[i],sum(v[locate(maps,T,A@nodes[i][1]%5)])/v[i])
def lines(G):
    x=N.rint(G.real*16).astype(int)%3
    y=N.rint(G.imag*16).astype(int)%3
    j=((x+y)>0).any(axis=1).argmax(axis=1)
    u=x[N.arange(len(x)),:,j]
    b=y[N.arange(len(y)),:,j]
    j=((u+b)>0).argmax(axis=1)
    c=u[N.arange(len(u)),j,None];d=b[N.arange(len(b)),j,None]
    e=(c*c+d*d)%3
    a=(u*c+b*d)*e%3
    b=(b*c-u*d)*e%3
    assert N.all((a*a+b*b).sum(1)%3==0)
    assert N.all((x-a[:,:,None]*x[N.arange(len(x)),j,None,:]+b[:,:,None]*y[N.arange(len(x)),j,None,:])%3==0)
    assert N.all((y-a[:,:,None]*y[N.arange(len(x)),j,None,:]-b[:,:,None]*x[N.arange(len(x)),j,None,:])%3==0)
    return a,b
i=row(0);tot=0
A,T=mods(P3[0],0)
G=N.array([a for a,t in P3[0].values()])
for o in range(2):
    B,U=mods(P3[o],o)
    x,y=lines(G[T==o].conj().transpose((0,2,1)))
    a,b=lines(N.array([g for g,t in P3[o].values()]))
    F=A[T==o]@nodes[i][1]%5
    def key3(x,y):return (x+3*y)@9**N.arange(5)
    for l in range(0,len(F),100):
        u=x[l:l+100];w=y[l:l+100]
        good=((u@a.T+w@b.T)%3==0)&((u@b.T-w@a.T)%3==0)&(key3(u,w)[:,None]!=key3(a,b))
        assert (good.sum(1)==756).all()
        j,k=N.where(good)
        tot+=int(v[locate(maps,U[k],B[k]@F[l+j]%5)].sum())
    print(o,tot,flush=True)
print("T11",tot,tot/(10*v[i]))
p=1000003
Y=N.delete(N.delete(W,i,0),i,1)
perm=la.lu(Y,p_indices=True)[0].argsort()
Y=Y[perm]
X=invert(Y)
assert N.all(mod(Y@X)==N.eye(len(Y)))
print("rank",len(Y))
~~~

The calculation introduces no test at the division place beyond the unit transfer. It does not itself verify the earlier global spectral classification, the small-level dimension input of [I] or the existence of a specific holomorphic spin newform at the product of the local lower bounds.

[I]: https://github.com/jawest/langlands-atg/blob/918dd8ac1dbcd069e5b99368c958bed87d9808b8/research/reductive-reciprocity/FIELD-CUT-U5-403-IDENTIFY.md
[C]: https://github.com/jawest/langlands-atg/blob/918dd8ac1dbcd069e5b99368c958bed87d9808b8/research/reductive-reciprocity/FIELD-CUT-U5-403-COMPUTE.md
[R]: https://github.com/jawest/langlands-atg/blob/918dd8ac1dbcd069e5b99368c958bed87d9808b8/research/reductive-reciprocity/FIELD-CUT-U5-403-REPLAY.md
[T]: https://github.com/jawest/langlands-atg/blob/918dd8ac1dbcd069e5b99368c958bed87d9808b8/research/reductive-reciprocity/FIELD-CUT-U5-403-TRANSFER.md
[base]: https://github.com/jawest/langlands-atg/blob/918dd8ac1dbcd069e5b99368c958bed87d9808b8/research/reductive-reciprocity/FIELD-CUT-U5-403-COMPUTE.md#L109-L317
[BL]: https://arxiv.org/pdf/1010.2561#page=33
[Z]: https://math.stanford.edu/~conrad/papers/luminysga3smf.pdf#page=351
[RS]: https://doi.org/10.1007/978-3-540-73324-9
[GT]: https://www.numdam.org/article/JEP_2019__6__469_0.pdf#page=49
