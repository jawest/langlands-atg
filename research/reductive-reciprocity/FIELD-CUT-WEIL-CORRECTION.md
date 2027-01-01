# Reflection parity in the norm-plane Weil representation

## A common model for the two local constituents of the switched $SO_7$ family

**Result for review.** The reflection-odd space really is the quaternionic supercuspidal. We prove this by comparing actions on a finite space, including the full Weyl element and nonsquare unit multipliers, and proving that the resulting compact induction is irreducible. We then give an explicit intertwiner on Schwartz functions. This yields both principal dimension formulas by a single orbit count. A one-column Weil constant used literally for a two-column Fourier transform would spoil the comparison. Section 4 tests the scalar by a group relation, also in residue characteristic two.

The problem and notation come from [Odd Conductor Referee, §§2–4](https://github.com/jawest/langlands-atg/blob/1770b48020b6a2ef24bbdaaebaf7df9830631d82/research/reductive-reciprocity/FIELD-CUT-ODD-CONDUCTOR-REFEREE.md#L36-L161) and [Odd Conductor](https://github.com/jawest/langlands-atg/blob/1770b48020b6a2ef24bbdaaebaf7df9830631d82/research/reductive-reciprocity/FIELD-CUT-ODD-CONDUCTOR.md). The comparison of Weil spaces is local and independent of Arthur packets. We separate the classification inputs in §7. No December results are used.

## 1. The theorem and the similitude convention

Let $k/\mathbf Q_p$ be finite, $\mathcal O$ its integers, $\mathfrak p=(\varpi)$, and $\mathbf f$ its residue field of size $q$. Write $L/k$ for the unramified quadratic extension, $l/\mathbf f$ for the residue extension, $\xi$ for the unramified quadratic character and $\nu=|\cdot|$. Set
$$
 X=(L,N_{L/k}),\qquad B=L+\Pi L,\qquad \Pi^2=\varpi,\quad \Pi x=\bar x\Pi .
$$
Thus $B$ is division with quadratic form $\mathrm{Nrd}(x+\Pi y)=N(x)-\varpi N(y)$. Write $H=\mathrm{GSp}_4(k)$, $H^+=\{g:\xi(\lambda(g))=1\}$ and $G=H/k^\times=\mathrm{PGSp}_4(k)\simeq SO_5(k)$. Use the integral split root datum, $K=G(\mathcal O)$ and $K(n)$ its principal kernel. The central $\mathbf G_m$ quotient is onto on integral points by vanishing of the Picard group. Lifting a scalar modulo $\mathfrak p^n$ and dividing by it also gives surjectivity on the principal kernels.

Realize the Weil representation on pairs, with the action of a Siegel translation $n(T)$ given by
$$
 \psi\left(T_{11}Q(x)+T_{12}[x,y]_Q+T_{22}Q(y)\right),\qquad
 [x,y]_Q=Q(x+y)-Q(x)-Q(y).
 \tag{1}
$$
Here $\psi$ has conductor $\mathfrak p$, meaning it is trivial there and nontrivial on $\mathcal O$. The pair is a row $Z=(x,y)$. For $m(A)=\mathrm{diag}(A,A^{-t})$ the action is
$$
 \chi_Q(\det A)|\det A|^{\dim Q/2} f(ZA),\qquad
 \chi_X=\xi,\quad \chi_B=1.
 \tag{2}
$$
Pair the two similitudes using **inverse** multipliers as in [Gan–Takeda, *The local Langlands conjecture for GSp(4)*, §2, pp. 4–6](https://arxiv.org/pdf/0706.0952#page=4) (GT). Choose the additive character in each Schrödinger formula to give (1). In half-polar notation this absorbs the factor two before taking conductors. For $d(u)=\mathrm{diag}(uI_2,I_2)$ the symplectic factor $g_1$ of GT is one. Pair it with left multiplication by $z^{-1}$ of norm $u^{-1}$. The resulting operator is
$$
 f(Z)\longmapsto |u|^{\dim Q/2} f(zZ).
 \tag{3}
$$
For the binary model choose $z\in L^\times$ and hence $u\in NL^\times$. For the quaternionic model choose $z\in B^\times$ of reduced norm $u$.

On the norm plane take the rotation invariants $\mathcal S(L^2)^{L^1}$, with $L^1=\ker N$. Equation (3) is independent of the lift. The involution $c:f(Z)\mapsto f(\bar Z)$ commutes with this action since $\bar z/z$ is a rotation. Denote its spaces by $W^\pm$. Extend to the full multiplier group by
$$
 M^\pm=\mathrm{Ind}_{H^+}^{H} W^\pm .
$$
Induction has index two. Reflection acts pointwise on the induced model. In particular the full rotation-invariant model is $M^+\oplus M^-$. This specification of the multiplier action matters. The action on a single norm class only gives an $H^+$ representation.

On the quaternionic side put $J=\mathrm{GSO}(B)$ acting by $x\mapsto axb$ (opposite multiplication in the right factor), $J^1=\ker\lambda_J$ and $\eta(a,b)=\xi(\mathrm{Nrd} b)$. It kills the antidiagonal scalar kernel. Use
$$
 V=\{f\in\mathcal S(B^2): f(aZb)=\eta(a,b) f(Z),\ (a,b)\in J^1\}.
$$
This is the $J$-character theta space. Indeed $\lambda_J$ is onto and the induced similitude model in GT §2 is compact induction in the multiplier variable. Taking the $\eta$ quotient evaluates that induction by integration along the multiplier with the character, leaving the $\eta|_{J^1}$ coinvariants of the identity fiber. Equivalently this is transitivity of coinvariants for the transitive $J$-space $J/J^1$. On the compact stabilizer $J^1$ normalized averaging identifies these with the displayed space. The chosen lift in (3) has right factor one, hence contributes no $\eta$ factor. The analogous argument with $L^\times$ leaves rotation invariants and two multiplier orbits. In both models scalar $sI_4=m(s^{-1}I_2)d(s^2)$ acts trivially by (2)–(3), using $z=s$.

**Theorem.** In these conventions, as representations of $G$,
$$
 M^+\simeq L(\nu\xi,\xi\rtimes\nu^{-1/2})^\vee,\qquad
 M^-\simeq V\simeq \mathrm{c\!-\!Ind}_K^G R ,
 \tag{4}
$$
where $R$ is the finite module described below. The minus space is the anisotropic theta lift of the distinct Jacquet–Langlands inputs $\mathrm{St},\xi\mathrm{St}$. Reversing the convention for joint maps may dualize the representations. We work over $\mathbf C$.

## 2. Why no extra quotient is hidden in (4)

On the norm side restrict the induction to $\mathrm{Sp}_4$. The two summands use the norm form and a scalar multiple of odd valuation, as conjugation by $d(\varpi)$ scales $n(T)$ by $\varpi$. Each parity in each summand is irreducible. Here is a proof covering the sign local system.

On the open set of ordered $k$-bases of $L$, the three coefficients in (1) distinguish orthogonal orbits. Indeed equality of the quadratic forms gives an isometry carrying one basis to the other. The isometry group is generated by rotations and conjugation, as is seen by fixing 1 and then using trace and norm. The stabilizer of a basis is trivial. The map to coefficient triples is proper over compact sets in the nonsingular locus by the two norm bounds. The quotient thus identifies topologically with its image. In each parity its fibers carry one-dimensional spaces of equivariant values, with the odd line changing sign under a change of orientation. The complement of the basis locus has measure zero.

In the unitary completion a commuting projection for the translation group is multiplication by an indicator on the coefficient space. Indeed averaging against characters on compact additive subgroups yields the spectral projections of all compact open boxes. These generate the measurable multiplication operators, with multiplicity one by the preceding description. The linear Levi acts transitively on this space in the measure class of Haar measure modulo a compact group. Its invariant indicators are constant almost everywhere. Thus the completed summands are irreducible. Their nonsingular translation spectra are disjoint since the represented nonzero values have opposite valuation parities. The principal symplectic fixed spaces in the completions are finite-dimensional and Schwartz by the support and period argument in §8. Averaging a dense smooth submodule gives the full fixed spaces, proving smooth irreducibility. The odd multiplier exchanges the two inequivalent summands, proving irreducibility of $M^\pm$ separately.

For the plus identification use [Roberts–Schmidt, *Some results on Bessel functionals for GSp(4)*, (51), (59), (78)–(79) and Prop. 4.6.2(i)](https://arxiv.org/pdf/1501.00221#page=39). Their $X_{m,1}$ is our plane for $L=k(\sqrt m)$. Their $\psi^2$ gives exactly (1) with $\psi$ in their (78). They pair **equal** multipliers. Replacing the orthogonal lift $h$ by $h/\lambda(h)$ converts to inverse multipliers, leaving its component unchanged. In particular for the linear block $A$ of determinant $u$ and a norm lift $z$ of $u$, their argument in (79), after the coordinate reversal for their symplectic basis, is $z^{-1}ZA$. Our decomposition $m(u^{-1}A)d(u)$ gives $(z/u)ZA$ with the same determinant character $\xi(u)$ and absolute factors cancelling. The ratio is a rotation. The joint map for $\alpha=1$ and the trivial extension $\mu^+$ therefore factors by orthogonal averaging through $W^+$, then gives the first isomorphism by finite-index reciprocity and irreducibility. Their proposition does not give the negative extension.

For $V$ use [Gan–Takeda, *Theta correspondences for GSp(4)*, Thm. 8.1(i),(iii), pp. 13–14 and §9](https://arxiv.org/pdf/1006.3367#page=13). The **big** lift is irreducible, nongeneric and supercuspidal since $1$ and $\xi\circ\mathrm{Nrd}$ are distinct on $B^\times$ and their central characters coincide. Swapping the two factors gives the same lift. This uses the quaternion division theorem, including the supercuspidal case at residual characteristic two. GT §2 explicitly treats that characteristic. We use the genuine Weil representation in this input, not a separately postulated Fourier sign.

## 3. A common finite module

Write $\mathcal D=\mathcal O_L+\Pi\mathcal O_L$ and $\mathcal P=\Pi\mathcal D$. Use the same character of conductor $\mathfrak p$ in the two models. In the identity norm summand the $K(1)$ calculation yields support on $\mathcal O_L^2$ and periods $\mathfrak p_L\times\mathfrak p_L$. In the other norm class only the one-point quotient occurs, so it contributes nothing in odd parity. See §8 for the calculation at all levels.

On $B$ the upper translations of level one require integral reduced norms, hence support in $\mathcal D\times\mathcal D$. The opposite translations impose the same condition on Fourier support. The annihilator of $\mathcal D$ for the polar pairing and this character is $\mathcal P$, since the two trace pairings on $L+\Pi L$ have coefficients $1,-\varpi$. Thus the periods are $\mathcal P\times\mathcal P$. This uses unimodularity of the unramified trace, including at two. The linear Levi kernel acts trivially, and multipliers in $1+\mathfrak p$ lift to $1+\mathfrak p_L$ by successive trace surjectivity. Upper, lower and Levi kernels generate the symplectic kernel by block elimination. The stated conditions are sufficient.

In $J^1$ the two division valuations add to zero. The units act on the residue plane by exactly the norm-one rotations. The remaining generator $(\Pi,\Pi^{-1})$ acts by conjugation modulo $\mathcal P$ and has $\eta=-1$. Consequently both fixed spaces identify, by taking values on residue classes, with
$$
 R=\{f:l^2\to\mathbf C:\ f(rZ)=f(Z)\ (N r=1),\quad f(\bar Z)=-f(Z)\}.
 \tag{5}
$$
Here $N$ in a residue expression is the finite norm. A dependent pair is fixed by some reflection. A basis has trivial orthogonal stabilizer. Hence
$$
 \dim R=(q^2-1)(q^2-q)/(2(q+1))=q(q-1)^2/2 .
$$
This establishes equality of vector spaces in fixed coordinates. We next check the group action.

## 4. The actual action, including the Fourier scalar

Let $\psi_0$ be the descended character on $\mathbf f$. In both reductions the generators on (5) are as follows.

* $n(T)$ multiplies by $\psi_0(T_{11}N x+T_{12}\mathrm{Tr}(x\bar y)+T_{22}N y)$. The division norm reduces to the same norm and its polar form to the trace. The mixed coefficient occurs once.
* $m(A)$ sends $f(Z)$ to $f(ZA)$ for $A\in\mathrm{GL}_2(\mathbf f)$, since the binary discriminant character is unramified and the quaternionic one trivial.
* $d(u)$ sends $f(Z)$ to $f(zZ)$ for $N z=u$. In the division case lift $z$ in the unramified subfield and use it on the left. The right character contributes one. This checks **all** unit classes, including nonsquares.
* $w=\left(\begin{smallmatrix}0&I\\-I&0\end{smallmatrix}\right)$ acts by
$$
 \mathcal F f(Z)=q^{-2}\sum_{Y\in l^2}
 \psi_0\left(\mathrm{Tr}(x\bar y_1+y\bar y_2)\right)f(Y),
 \quad Z=(x,y).
 \tag{6}
$$
Changing the sign in the kernel has no effect since $-1$ is a rotation. The Weyl action is Fourier up to scalar. In each model the lattice and its annihilator have product of volumes one for self-dual measure and index $q^2$ per coordinate, hence coset volume $q^{-1}$ per coordinate.

To fix the scalar let $U$ multiply by $\psi_0(Nx+Ny)$. Completing the square by $Q(Y)+[Y,Z]=Q(Y+Z)-Q(Z)$ gives
$$
 \mathcal F^2 f(Z)=f(-Z),\qquad
 (\mathcal F U)^3=\left(q^{-1}\sum_{x\in l}\psi_0(Nx)\right)^2 I=I .
$$
Indeed the one-coordinate sum is $1+(q+1)\sum_{a\ne0}\psi_0(a)=-q$. No division by two is used. Since $w^2=m(-I)$ and $(wn(I))^3=1$, any additional scalar has square and cube one. Hence it is $+1$. The Siegel generators and $w$ generate the finite symplectic group by elementary symplectic operations, since the opposite translations supply the opposite long roots and the Levi the other simple root. The $d(u)$ supply the remaining multipliers. This proves equality as $K$-modules.

**A check on reading the Fourier normalization.** Compare [Rösner, dissertation, pp. 76–77, Def. 4.26, (4.24)–(4.29)](https://d-nb.info/1180615417/34#page=84). With the one-variable integral defining $\epsilon$ on p. 76 and the character of Prop. 4.28, the integral over $\mathcal D$ with volume one is $-q^{-1}$ by reduction. Each outer shell has integral zero. Indeed normalized multiplicative Haar on division units pushes forward under reduced norm to Haar on $\mathcal O^\times$. A shell of negative norm valuation gives an additive character of conductor exponent at least two on the integral variable, whose integral over the units vanishes. Additive measure on the shell is proportional to translated multiplicative measure. Thus the one-variable phase is $-1$. Reading the single $\epsilon$ in (4.27) literally with (4.24) would give $-\mathcal F$ on the two-column space, contradicting the cube relation above. The two-column phase here is $\epsilon^2$. This check concerns the displayed formulas. The support test of Prop. 4.28 and the independent theta theorem are unaffected.

## 5. Compact induction

The finite translations distinguish the orthogonal orbits of bases by their three norm coefficients. Equality of forms gives an isometry, and an isometry of $l$ fixing 1 preserves trace and norm, hence is identity or conjugation. Each orbit gives one translation eigenline in $R$. The linear Levi is transitive on bases, proving irreducibility. More strongly a single diagonal translation root group has zero invariants since each basis vector has nonzero norm. By Weyl conjugacy all long root groups have this property.

For every nontrivial dominant Cartan translation $a$ in the split adjoint group there is a long root $\alpha$ with positive pairing against its cocharacter. The long roots span the rational apartment. In $K\cap aKa^{-1}$ the integral group for $-\alpha$ acts trivially on the conjugate of $R$ by $a$ because conjugation by $a^{-1}$ moves it to positive depth. It has no invariants in $R$. Thus no double coset outside $K$ intertwines $R$. The argument uses the adjoint cocharacter lattice, without requiring lifts of Cartan representatives to the symplectic group.

In compact induction the $R$-isotypic space is therefore just the copy supported on $K$. Translate any nonzero function to have nonzero value at the identity. Projection to that isotypic part preserves this value by $K$-equivariance of evaluation. Every nonzero submodule thus contains the generating copy. This proves irreducibility without inferring simplicity merely from a scalar endomorphism ring. Frobenius reciprocity and §§2–4 identify this compact induction with both $V$ and $M^-$. The unique isomorphism normalized by the identity on (5) intertwines all higher levels.

## 6. An explicit intertwiner on Schwartz functions

Fix an integral basis of $\mathcal O_L$ and let $\Delta(Z)$ be the coordinate determinant of the ordered pair in that basis. Put $\kappa(t)=\xi(t)|t|$ for $t\ne0$, $\kappa(0)=0$. In the induced-function convention $F(hg)=W^-(h)F(g)$ for $h\in H^+$, with right translation, the map is
$$
 \boxed{\quad (\mathcal T f)(g)(Z)=\kappa(\Delta(Z))\,(\rho_V(g)f)(Z),
 \qquad Z\in L^2\subset B^2 .\quad} \tag{7}
$$
In particular at $g=d(\varpi)$ the second sheet is $\kappa(\Delta(Z))|\varpi|^2 f(zZ)$ for $\mathrm{Nrd}(z)=\varpi$. A uniformizer of reduced norm $-\varpi$ needs a unit correction for that representative.

**Proof.** Take the isomorphism from §5 and evaluate on its identity sheet. Evaluation at the chosen integral basis $Z_0$ gives an eigenfunctional for the Siegel translations with the coefficient triple of $Z_0$. On $V$ such functionals form a space of dimension at most one. Indeed if a Schwartz function vanishes on the matching fiber, averaging over a sufficiently large compact additive subgroup against the prescribed character kills it by compactness of its support and (1). The averaging preserves $V$. The fiber consists of isometric embeddings of the norm plane into $B$. Witt extension gives transitivity of $O(B)$, and composing with a reflection in the orthogonal complement if needed gives transitivity of $SO(B)=J^1$. The $\eta$-equivariant restrictions therefore have dimension at most one. The functional is exactly evaluation on $V$ since the identity identification of the finite $R$ has a vector nonzero at $Z_0$.

Move $Z_0$ to $Z_0A$ by (2). The quotient of the quaternionic Levi factor by the binary factor is
$$
 |\det A|^2/(\xi(\det A)|\det A|)=\kappa(\det A).
$$
This proves the identity-sheet formula on bases. On dependent pairs the odd binary value vanishes by a stabilizing reflection. The restriction of $f$ itself also vanishes there, since $x\mapsto r\bar x$ on $L$ for $N r=1$ is realized by $x\mapsto (r\Pi)x\Pi^{-1}$, of character $-1$. Equivariance gives (7) for every $g$. Since it was obtained from an existing isomorphism, the formula has the required Schwartz regularity and intertwines Fourier transforms. Unweighted restriction fails already for $A=\mathrm{diag}(\varpi,1)$.

## 7. Matching the split orthogonal packet

The spin weights of the spherical Vd row are $\sigma,\chi_1\sigma,\chi_2\sigma,\chi_1\chi_2\sigma$ for Borel coordinates $(\chi_1,\chi_2,\sigma)=(\nu\xi,\xi,\nu^{-1/2})$. This gives
$$
 U_0=(1\oplus\xi)(\nu^{1/2}\oplus\nu^{-1/2}).
$$
It is unchanged by duality. The spherical representation is self-dual by uniqueness for its Satake class.

For $V$, [GT Thm. 5.6(i) and §7, Type I](https://arxiv.org/pdf/0706.0952#page=14) give spin parameter $U_1=(1\oplus\xi)\boxtimes S_{2,D}$ with trivial similitude, where $S_{2,D}$ denotes the two-dimensional Deligne factor. To check this in the orthogonal correspondence use [GT Main Thm. (vi)](https://arxiv.org/pdf/0706.0952#page=2) and [Prop. 9.1(iii)](https://arxiv.org/pdf/0706.0952#page=22). For either line $\rho=1,\xi$ the rank-one Plancherel measure is, up to nonvanishing factors,
$$
 \gamma(s,U_1\rho)\gamma(-s,U_1\rho)\gamma(2s,1)\gamma(-2s,1).
$$
Since $L(s,U_1\rho)=(1-q^{-2s-1})^{-1}$, the measure vanishes at zero, the apparent pole at $1/2$ cancels with $1/L(-s,U_1\rho)$, and $3/2$ is a pole. This gives reducibility at $3/2$. The $GL_1$ exponent is unchanged in passing from $GSpin_7$ to $SO_7$. In a hyperbolic Clifford pair $ef+fe=1$, $aef+fe$ acts on $e$ by $a$ and on $f$ by $a^{-1}$, centralizing the complementary even Clifford algebra. The scalar kernel is in the complementary factor. The radicals and modulus are unchanged and the projection is onto by Hilbert 90.

By [Xu Prop. 3.2, (3.4) and Thm. 3.3](https://arxiv.org/pdf/1504.08364#page=8) the two maximal Jordan lengths are two, exhausting dimension four, and both initial signs must be negative for a supercuspidal. This proves the required uniqueness without assuming blanket compatibility of the two local correspondences.

For the parameter $1[2]\oplus\xi[2]$ with brackets denoting Arthur dimensions, use [Liu–Lo–Shahidi Thms. 1.3, 5.3, 5.9](https://arxiv.org/pdf/2405.17407#page=15) on the split group. Aubert duality gives two members and fixes the supercuspidal up to Grothendieck sign. The other member is spherical with evaluated parameter $U_0$ by [Arthur Prop. 7.4.1](https://doi.org/10.1090/coll/061) and [Taïbi Lemma 4.1.1](https://arxiv.org/pdf/1406.4247#page=35). This requires no invariance of component labels under duality. For $\chi$ unramified with $\chi(\varpi)=\pm i$, [Atobe Thm. 2.5](https://arxiv.org/pdf/2012.07232#page=12) restores the non-self-dual pair by irreducible normalized induction. Thus on $SO_7$ the unswitched and switched members are $\chi\rtimes M^+$ and $\chi\rtimes M^-$. These spectral assertions use the cited classification inputs with their dependencies.

## 8. A single orbit count at every level

For $n\ge1$ take the two binary summands with characters of conductors $\mathfrak p^e$, $e=1,0$, respectively. For the second sheet choose conjugation by $d(\varpi)$, so that the additive argument acquires a factor $\varpi$. The support lower bound from the upper translations of level $n$, and the period bound from the opposite translations by self-duality, are
$$
 a=\lceil(e-n)/2\rceil,\qquad b=e-a,\qquad m=b-a .
$$
Indeed the diagonal terms require $n+2v_L(x)\ge e$ and similarly for $y$, which also suffices for the mixed term. The annihilator of $\varpi^a\mathcal O_L$ is $\varpi^b\mathcal O_L$. These statements hold almost everywhere in the unitary completion as well, proving the finite-dimensionality used in §2. The two lengths are $n,n-1$. Linear and multiplier kernels act trivially by (2)–(3) since $m\le n$ and norm lifts can be chosen in $1+\mathfrak p_L^n$. Thus take the two spaces of rotation-invariant functions on $(\mathcal O_L/\mathfrak p_L^m)^2$ and split each by reflection. At level zero the unimodular sheet has the invariant lattice line by Fourier self-duality and (1)–(3), while the other sheet has none by incompatible support and period bounds.

At primitive length $j>0$, rotation stabilizers in the reduced norm kernel are trivial since some coordinate is a unit. There are
$$
 C_j=\frac{q^{4j}-q^{4j-4}}{(q+1)q^{j-1}}=(q-1)(q^2+1)q^{3j-3}
$$
rotation orbits. The norm of a chosen unit coordinate and the ratio of the other coordinate to it specify the orbit. Choose the first if possible, otherwise the second with ratio in the maximal ideal. Reflection fixes the orbit exactly when the ratio is in the base ring. This fixed-ring assertion holds at two since an integral generator of the unramified extension can be chosen with unit difference from its conjugate. Hence there are $R_j=(q-1)q^{j-1}(q^j+q^{j-1})=(q^2-1)q^{2j-2}$ fixed orbits.

Counting also the origin on each sheet gives total dimension and reflection trace
$$
 T_n=2+(q-1)(q^2+1)\frac{q^{3n}+q^{3n-3}-2}{q^3-1},
 \qquad E_n=q^{2n}+q^{2n-2}.
$$
Therefore the **actual** dimensions on $SO_5$ are $(T_n\pm E_n)/2$. By Iwasawa decomposition, induction from the line Levi multiplies each by the number of isotropic lines in the smooth split flag scheme modulo $\mathfrak p^n$. The residue degree is $(q^6-1)/(q-1)$ by the $B_3$ parabolic length polynomial and each lift contributes $q^5$ by smoothness. Thus on $SO_7$ the two answers for $n\ge1$ are
$$
 \frac{q^6-1}{q-1}q^{5(n-1)}\frac{T_n\pm E_n}{2}.
$$
At zero they are $1,0$. The trace calculation is now an operator calculation on one representation, independent of the Cartan shell sum.

## 9. Reproducible tests

This exact calculation uses the prime fields of sizes two and three. The multiplication laws use the quadratic polynomials $t^2+t+1$ at two and $t^2+1$ at three. It checks the Fourier cube on the full two-column function space via integral cyclotomic arithmetic on each column, and independently counts basis orbits and their distinct Siegel spectra. The displayed negative sign test would fail if the full Fourier operator carried the single negative phase.

~~~python
from itertools import product
for q in (2,3):
    L=list(product(range(q),repeat=2))
    def mul(x,y):
        a,b=x
        c,d=y
        return ((a*c-b*d)%q,(a*d+b*c-(q==2)*b*d)%q)
    def bar(x):
        a,b=x
        return ((a-(q==2)*b)%q,-b%q)
    def N(x): return mul(x,bar(x))[0]
    def B(x,y):
        z=mul(x,bar(y))
        return (z[0]+bar(z)[0])%q
    U=[x for x in L if N(x)==1]
    orbits={}
    for x,y in product(L,repeat=2):
        if (x[0]*y[1]-x[1]*y[0])%q==0: continue
        key=N(x),B(x,y),N(y)
        orb={(mul(u,a),mul(u,b)) for u in U
             for a,b in ((x,y),(bar(x),bar(y)))}
        assert len(orb)==2*(q+1)
        assert orbits.setdefault(key,orb)==orb
    assert len(orbits)==q*(q-1)**2//2
    # Unnormalized (Fourier times chirp)^3 on one column
    def entry(x,y): return (B(x,y)+N(y))%q
    for x,y in product(L,repeat=2):
        counts=[0]*q
        for a,b in product(L,repeat=2):
            counts[(entry(x,a)+entry(a,b)+entry(b,y))%q]+=1
        assert len(set(counts[1:]))==1
        assert counts[0]-counts[1]==-q**3*(x==y)
    one=-q**3
    assert one**2==q**6 and (-1)**3*one**2!=q**6
for q,n,want in [(2,1,(6,1)),(2,2,(36,16)),(3,1,(16,6)),(3,2,(336,246))]:
    T=2+(q-1)*(q*q+1)*(q**(3*n)+q**(3*n-3)-2)//(q**3-1)
    E=q**(2*n)+q**(2*n-2)
    assert ((T+E)//2,(T-E)//2)==want
print("Fourier, orbit and principal-level tests passed")
~~~
