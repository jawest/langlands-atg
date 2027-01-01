# Principal level and ordinary conductor of the switched definite $SO_7$ family

> Review draft under the classification and local identification inputs below. The higher-level and reducibility calculations should be checked independently.

## Result

At an inert place of residue size $q$, use the **split Chevalley hyperspecial** $K_m$ of $SO_m$ and its reduction kernels $K_m(n)$ modulo $\mathfrak p^n$, with $K_m(0)=K_m$. This specifies the integral model even above 2. Put
$$
 D_q=\frac{q(q-1)^2}{2},\qquad A_q=1+\frac{q(q^2+1)}2,\qquad
 L_q=1+q+q^2+q^3+q^4+q^5.
$$
For the two members of [ODD-LOCAL §4](https://github.com/jawest/langlands-atg/blob/58bae3be708deb637d8cd5aad6ee69c9b36f4207/research/reductive-reciprocity/FIELD-CUT-ODD-LOCAL.md) and [KUMMER-REFEREE §2](https://github.com/jawest/langlands-atg/blob/58bae3be708deb637d8cd5aad6ee69c9b36f4207/research/reductive-reciprocity/FIELD-CUT-KUMMER-REFEREE.md), the answer is

| Member | Ordinary Jordan sizes | Standard WD conductor exponent | $\dim K_7$-fixed | $\dim K_7(1)$-fixed |
|---|---|---:|---:|---:|
| Spherical | $1^6$ | 0 | 1 | $L_q A_q$ |
| Switched | $2^2 1^2$ | 2 | 0 | $L_q D_q$ |

The switched member has depth zero and first principal exponent **one**. Its $SO_5$ inducing supercuspidal has exactly $D_q$ hyperspecial pro-unipotent invariants. At the dyadic place of $\mathbf Q(\sqrt3)$ the switched column gives **one** on $SO_5$ and **63** on $SO_7$. The spherical member contributes another **378** on $SO_7$ at the same level. These counts use characteristic-zero representations throughout.

There is also a finite sum for the switched member at **every** principal level (§4) and an exact global dimension formula at squarefree level (§6). The proof includes a check of the local correspondence by reducibility and a direct computation resolving a numerical inconsistency in the literature.

## 1. Which representations enter?

Work over a finite extension $k/\mathbf Q_p$. Write $\nu=|\ |$, $\xi$ for the unramified quadratic character, $\chi$ unramified with value $i$ or $-i$ on geometric Frobenius, and $S_2$ for the two-dimensional representation of the indicated $SL_2$. At the inert places in question the Arthur parameter is
$$
 (\chi\oplus\chi^{-1})[1]\oplus 1[2]\oplus \xi[2].
$$
The brackets are Arthur lengths and the Deligne factor is trivial. Write $\rtimes$ for normalized induction. The two representations are
$$
 \pi_0=\chi\rtimes\tau_0,\qquad \pi_1=\chi\rtimes\tau_1,
$$
from the isotropic-line parabolic of $SO_7$. On split $SO_5$, $\tau_0$ is spherical with ordinary standard parameter $(1\oplus\xi)(\nu^{1/2}\oplus\nu^{-1/2})$, while $\tau_1$ is supercuspidal with parameter $(1\oplus\xi)\boxtimes S_{2,D}$.

Here are the classification inputs used in this reduction. The discrete tempered parameter on $SO_5$ has orthogonal multiplicity groups $O_1^2$, and the two signs must agree on dividing by the diagonal center. The negative pair gives the unique supercuspidal by the no-holes and initial-sign test of [Xu, Theorems 2.2, 3.3](https://arxiv.org/pdf/1504.08364#page=9). Its Aubert dual is itself up to sign. Switching the two $SL_2$ factors gives two members including this one by [Liu–Lo–Shahidi, Theorems 1.3, 5.3, 5.9](https://arxiv.org/pdf/2405.17407#page=15). The spherical member follows from ordinary packet inclusion and the unramified character identity ([Arthur, Proposition 7.4.1](https://doi.org/10.1090/coll/061), [Taïbi, Lemma 4.1.1](https://arxiv.org/pdf/1406.4247#page=35)). This argument does not require Aubert duality to preserve labels. Restore the non-self-dual pair by [Atobe, Theorem 2.5](https://arxiv.org/pdf/2012.07232#page=12), both for the Arthur packet and for the tempered parameter of the switched member. Inductions are irreducible. The ordinary parameters thus add $\chi\oplus\chi^{-1}$ to those displayed for $SO_5$. Inertia acts trivially in both. Deligne's conductor formula here is simply $\dim V-\dim\ker N$, yielding the table. This uses the standard representation of the dual group. It does not identify a WD conductor with a principal exponent.

## 2. Identifying the precise supercuspidal

Use the split root datum isomorphism $PGSp_4\simeq SO_5$. The central quotient by $\mathbf G_m$ maps integral points and principal kernels onto their counterparts by vanishing of the Picard group of a local ring and lifting scalar units. This applies also mod 2. No identification with an arbitrary integral lattice of a diagonal quadratic form is needed.

Let $B$ be the quaternion division algebra of $k$ and $H=GSO(B)$ acting by $x\mapsto axb$, with multiplier $\mathrm{Nrd}(ab)$ and antidiagonal scalar kernel. Take the anisotropic similitude theta lift of the character
$$
 \lambda(a,b)=\xi(\mathrm{Nrd}b).
$$
It is trivial on the kernel and on the scalar center. Its two Jacquet–Langlands inputs are $\mathrm{St}$ and $\xi\mathrm{St}$. By [Gan–Takeda, Theorem 5.6(i) and §7, Type I](https://arxiv.org/pdf/0706.0952#page=14) this lift is nongeneric supercuspidal, with Gan–Takeda parameter $S_2\oplus\xi S_2$ and trivial similitude. For the Weil model and equality of big and small lift in this case see [Rösner, dissertation, Definition 4.26 and Lemma 4.27, pp. 76–78](https://d-nb.info/1180615417/34#page=84). In particular it descends to the split adjoint quotient.

**Independent bridge to the Arthur packet.** For either $\rho=1,\xi$, [Gan–Takeda, Main Theorem (vi) and Proposition 9.1](https://arxiv.org/pdf/0706.0952#page=22) compute reducibility for the $GSpin_7$ line parabolic. With $U=S_2\oplus\xi S_2$, the Plancherel function up to a nonvanishing factor is
$$
 \gamma(s,U\otimes\rho)\gamma(-s,U\otimes\rho)
 \gamma(2s,1)\gamma(-2s,1).
$$
Here $L(s,U\otimes\rho)=\prod_{\epsilon=\pm1}(1-\epsilon q^{-s-1/2})^{-1}$. Thus the function vanishes at zero and has a pole at $3/2$ from $L(1-s,U\otimes\rho)$, with no canceling zero there. The positive reducibility point is $3/2$. These induction spaces descend unchanged to $SO_7$ since the central kernel is in the $GSpin_5$ factor and acts trivially, the other factor is the line character, and the unipotent radicals agree. By [Xu, Proposition 3.2, (3.4)](https://arxiv.org/pdf/1504.08364#page=8), for the descended supercuspidal the largest Jordan block for **each** of $1,\xi$ in Arthur's tempered classification must therefore be 2. This uses odd $SO$, where the outer-automorphism qualification is vacuous. These blocks exhaust dimension four. Uniqueness of the supercuspidal in §1 proves it is $\tau_1$ without silently equating two parametrizations.

## 3. Direct hyperspecial restriction, including $q=2$

[Rösner, Theorem 4.7, Table 4.2](https://d-nb.info/1180615417/34#page=71) gives the finite cuspidal unipotent character for the negative lift in the unramified quadratic Steinberg pair, with dimension $q(q-1)^2/2$. A sentence in the proof on p. 63 gives $q(q^2-1)/2$ in the even case. The table and [Theorem 4.29, (4.30)](https://d-nb.info/1180615417/34#page=86) agree with the former value. We verify the dimension and an additional root subgroup property directly.

Use the space of Schwartz functions in $(X,t)\in B^2\times k^\times$ with additive character trivial on $\mathfrak p$ and nontrivial on $\mathcal O$. In the model of Rösner (4.25)–(4.29), $H$ acts on the $t$-coordinate through inverse multiplier. Taking the $\lambda$-quotient reduces to the fiber $t=1$ with $\lambda$-equivariance for $H^1=\ker(\mathrm{Nrd}(ab))$. Indeed the multiplier is onto, and this is compact induction in the multiplier variable followed by Frobenius reciprocity, or integration along that variable with the equivariance character. The stabilizer $H^1$ is compact (the two valuations sum to zero and simultaneous opposite central shifts remove even differences in the first valuation). Coinvariants there are the character projector by averaging.

For clarity, taking first principal invariants imposes the support and periods of [Rösner, Proposition 4.28](https://d-nb.info/1180615417/34#page=86). At $t=1$ they give functions on
$$
 (\mathcal O_B/\mathfrak P_B)^2=\mathbf F_{q^2}^2 .
$$
Indeed upper Siegel translations by symmetric matrices in $\mathfrak p$ impose integral norms on both entries by their diagonal terms. The mixed term is the integral polar pairing $\mathrm{Trd}(x\bar y)$, without division by two. Opposite translations impose the same Fourier support, hence periods $\mathfrak P_B^2$ in the sense of **two copies** of the maximal ideal. For example in $B=k_2+\Pi k_2$ with $k_2/k$ unramified quadratic, $\Pi^2=\varpi$ and conjugation by $\Pi$ the nontrivial field automorphism, the trace dual for conductor $\mathfrak p$ of $\mathcal O_B$ is $\mathfrak p\mathcal O_{k_2}+\Pi\mathcal O_{k_2}$. Levi matrices congruent to one act trivially on the residue variables. These upper, lower and Levi kernels generate the symplectic principal kernel by block elimination. A similitude in $1+\mathfrak p$ can be compensated by a multiplier in $H$ from $1+\mathfrak p\mathcal O_{k_2}$ by unramified norm surjectivity. Its character and residue action are trivial. This proves the fiber calculation for the full similitude kernel.

Write $l=\mathbf F_{q^2}$. On the two entries of $l^2$, unit pairs in $H^1$ act by all simultaneous rotations $z\mapsto uz$ with $u\bar u=1$. The pair $(\Pi,\Pi^{-1})$ acts by simultaneous conjugation and has sign $-1$. Together these give the whole action since their powers reduce the valuations to zero. Thus we take rotation-invariant, reflection-anti-invariant functions. A dependent pair over $\mathbf F_q$ is fixed by a reflection (for a nonzero entry $z$, take $u=z/\bar z$), so contributes nothing. Ordered bases have free orbits of size $2(q+1)$ and each contributes one line. The dimension is
$$
 \frac{(q^2-1)(q^2-q)}{2(q+1)}=D_q .
$$
The sign is complex, including when $q$ is even.

Two consequences will be useful. First, each **long root subgroup** of the finite group has zero invariants. For a diagonal Siegel translation the character on a basis $(x,y)$ is $b\mapsto\psi_0(b\,x\bar x)$, nontrivial since $x\ne0$. All long roots are conjugate. Second, the finite module $R$ is irreducible. The full symmetric Siegel translations separate the orbit lines by the three coefficients of the binary norm form in the chosen basis, including the mixed polar coefficient. Equal forms mean that the bases differ by an isometry, necessarily a rotation or reflection (fix 1 after a rotation and use trace and norm). This remains valid for binary quadratic forms in characteristic two. The finite Levi $GL_2$ acts transitively on ordered bases. Any invariant subspace is therefore zero or the whole module.

## 4. All switched principal levels

Put $K=K_5$, $K(n)=K_5(n)$. Inflate $R$ to $K$. We claim
$$
 \tau_1\simeq\mathrm{c\!-\!Ind}_{K}^{SO_5(k)}R .
$$
Here is an intertwining check. In adjoint $B_2$ the Cartan representatives are $t=\lambda(\varpi)$ with $\lambda=(a,b)$ integral, $a\ge b\ge0$, whose positive root pairings are $a-b,a+b,a,b$. For any nonzero $\lambda$ the long highest root has positive pairing. In $K\cap tKt^{-1}$ the opposite long root group over $\mathcal O$ acts trivially on the conjugated module and has no invariants on $R$. Thus no outside double coset intertwines. The compact induction maps onto $\tau_1$ by reciprocity. Its $R$-isotypic space under $K$ consists only of the identity coset by the same calculation. Every nonzero submodule meets that space by translating a nonzero value to the identity and projecting to the $R$-type by compact averaging. This proves irreducibility and the claim.

For $n\ge1$ define
$$
 r(a,b)=\#\{u>0:u\text{ in the list }(a-b,a+b,a,b)\}
$$
counting positions, and
$$
 C_0=1,\quad C_3=(q+1)(q^2+1),\quad C_4=(q+1)^2(q^2+1),\qquad
 M_n(q)=\sum_{\substack{a\ge b\ge0\\a+b<n}}
 C_{r(a,b)}q^{3a+b-r(a,b)} .
$$
Then
$$
 \boxed{\dim\tau_1^{K_5(n)}=D_q M_n(q),\qquad
 \dim\pi_1^{K_7(n)}=L_q q^{5(n-1)} D_q M_n(q).}
$$

Indeed on a double coset $KtK(n)$ the permitted value space is $R^{K\cap tK(n)t^{-1}}$. If $a+b\ge n$, the opposite highest root group over $\mathcal O$ lies in this intersection, killing the space. Otherwise every conjugated depth-$n$ root group lies in $K(1)$ and the torus kernel does too. These generate the congruence kernel by the big cell at the identity. Thus the full $R$ is available. The same holds on every right translate within $KtK$ by normality of $K(n)$ in $K$.

In the contributing range $tK(n)t^{-1}\subset K$, so the number of such cosets inside $KtK$ equals $[K:K\cap t^{-1}Kt]$. Reduction of the intersection is the parabolic for the zero pairings (up to the choice of opposite), and in the first kernel the root directions with positive cost $u$ contribute index $q^{u-1}$ each. To see the index directly, reduce an element of the intersection using the cocharacter filtration, which forces its reduction to preserve the weight flag, and lift the resulting parabolic by the integral Levi and the unrestricted root groups. In the remaining first kernel use ordered opposite-unipotent, torus, unipotent coordinates. Conjugation scales the costly coordinates by $\varpi^{-u}$. Integrality requires each to lie in $\mathfrak p^u$ since the other two factors remain integral. The flag indices are $C_r$ by Bruhat decomposition (length polynomial $(1+X)(1+X+X^2+X^3)$, divided by $1+X$ on either nonzero wall). The sum of costs is $3a+b$. This also describes the fixed space as a direct sum of copies of $R$ indexed by the contributing cosets, as a vector space.

For $SO_7$ use Iwasawa decomposition for the line parabolic. Restricting the induced representation to $K_7$ and taking $K_7(n)$ gives finite induction from the parabolic modulo $\mathfrak p^n$ on $\tau_1^{K_5(n)}$ with trivial line factor. Smooth split parabolic and Levi reduction give the required surjections, and the unramified character and modulus are trivial on integral points. The flag of isotropic lines has $L_q=(q^6-1)/(q-1)$ points by the split $B_3$ Bruhat cells and relative dimension five, hence $L_q q^{5(n-1)}$ lifts by smoothness. This proves the second formula, including the fixed module description by finite induction. At $n=0$ the space is zero by the long root calculation.

**Other vertex types.** For $SO_5$ the pro-unipotent radical at a point $y$ of the apartment contains $U_\alpha(\mathcal O)$ if $\alpha(y)>0$, by the split affine root filtration. Any nonzero $y$ has such a long root since long roots span. In the compact induction, for a vector fixed by a parahoric radical at $x$, a value at $g$ must be invariant under $K\cap G_{gx,0+}$. Move $gx$ to the apartment by $K$ (apartments through the hyperspecial origin). A nonzero value therefore requires $gx$ to be that origin. In particular the other maximal parahoric type, the paramodular vertex, gives zero, in agreement with [Rösner, Theorem 4.11 and Table 4.4](https://d-nb.info/1180615417/34#page=74). The two special vertices in the standard alcove are conjugate for the adjoint group.

For $SO_7$, in coordinates of the standard alcove $x_1\ge x_2\ge x_3\ge0$, $x_1+x_2\le1$, the two nonspecial vertices are $(1/2,1/2,0)$ and $(1/2,1/2,1/2)$. In restricting the line induction to a vertex parahoric, double cosets can be represented by finite Weyl elements by Iwasawa and reduction against the standard Iwahori contained in that parahoric. At each representative the radical intersected with the $SO_5$ Levi contains the radical for the projected point, by the root filtrations (drop the line coordinate after signed permutation). At least one half-coordinate survives. Such a point cannot be in the hyperspecial origin orbit in $B_2$, since apartment orbits are by signed permutations and integral translations. Hence both nonspecial radicals give zero on $\pi_1$. At hyperspecial vertices the radical gives the first-level module, which has no full hyperspecial invariants. This distinction concerns radicals at vertices and does not assign a newform conductor to an unspecified subgroup.

## 5. The spherical side and split places

On $PGSp_4$, $\tau_0$ is the spherical type Vd of [Rösner, Theorem 1.1(i), §4 hyperspecial table, row Vd](https://arxiv.org/pdf/1609.00625#page=14), with unramified quadratic $\xi$ and auxiliary $\mu_0=1$. Indeed the Borel coordinates $(\nu\xi,\xi,\nu^{-1/2})$ give the four standard dual weights $\sigma,\chi_1\sigma,\chi_2\sigma,\chi_1\chi_2\sigma$ for coordinates $(\chi_1,\chi_2,\sigma)$, exactly the indicated multiset. The central character is trivial. That row gives $A_q$ including even residue cardinality. This uses the unramified quadratic row, distinct from the tamely ramified quadratic row. The same finite induction as in §4 multiplies by $L_q$. In particular $A_q+D_q=1+q(q^2-q+1)$.

At a split place of $E/F$ the length-two roots are a non-self-dual unramified pair $\beta,\beta^{-1}$. Indeed for $w^r=(x)$ the relevant character power up to inversion is $(x/cx)^7\sigma(x/cx)$ with $\sigma(\zeta_{12})=\zeta_{12}^5$, of $w$-valuation $7r$ plus $0$ or $\pm r$. Atobe's reduction gives induction from $\beta\circ\det$ on $GL_2$ against the unramified principal series on $SO_3$ from the length-one pair. Equivalently the latter pair may first be removed as well, being of wrong parity if self-dual. The $SO_3$ first kernel contributes $q+1$. The isotropic two-plane flag index in $SO_7$ is $L_q(q^2+1)$ by counting incident lines and planes, since the residue rank-two quadric has $(q+1)(q^2+1)$ lines of vector dimension one. Thus write
$$
 B_q=L_q(q^2+1)(q+1)
$$
for the split first-level dimension. At higher $n$ this becomes $B_q q^{8(n-1)}$ by the same smooth lifting, with dimensions seven and one for the two flags.

## 6. Global switch enumerator

Take $F=\mathbf Q(\sqrt3)$, $E=\mathbf Q(\zeta_{12})$ and the positive seven-square form, split at finite places. For the latter assertion compare with three hyperbolic planes and $\langle-1\rangle$, with the same determinant square class and Hasse symbol $(-1,-1)^6=1$. At every finite place use a transported split hyperspecial. The discriminant quotient $144/12^2=1$ makes every finite place split or inert in $E/F$. The dyadic residue field is $\mathbf F_2$ and adjoining $\zeta_3$ gives unramified degree two there.

Fix $h\ge0$ and the global parameter $P_h[1]\boxplus T[2]$ with $P_h,T$ quadratic automorphic inductions from angular exponents $(23+24h,5)$ and $(14,2)$ in the first and fifth embeddings, trivial on finite units. For clarity, $a+5b\equiv0\bmod24$ kills the phases of $1+\zeta_{12}$ and of all roots of unity. These generate the units since the relative norm of the first generates the totally positive units and the norm-one units are torsion. Characters extend across the finite ideal class quotient. Their restrictions to the base are respectively the quadratic character of $E/F$ and the trivial character by the real signs and $h_F=1$. Thus at inert places the length-one roots are $\pm i$ and the length-two roots $1,-1$. These are distinct over complex coefficients even at 2.

Use the global packet calculation of ODD-LOCAL §4 on [Taïbi, Theorem 4.0.1 (9), Remark 4.0.2](https://arxiv.org/pdf/1510.08395#page=27). To recall the sign check, doubled positive coordinates are $(23+24h,15,13)$ and $(5,3,1)$, regular with compact weights $(9+12h,6,6),(0,0,0)$. The compact signs $(-,+,-)$ give product $+$ on each global block across both embeddings. The cross root number is $+$ since $P_h\times T$ has determinant one and is unramified finitely, and the real tensor of angular indices $m>l$ gives $i^{2m+2}=1$ for odd $m$. Global signs localize trivially at inert places, as the length-two block maps to the diagonal and the length-one pair has connected centralizer. Every finite inert switch set therefore occurs once, with no parity restriction.

For a squarefree level ideal let $I,J$ denote its inert and split supports. At each divisor take first principal level and elsewhere hyperspecial level. Measure dimension in the multiplicity space for the fixed compact infinity representation in this global parameter. Weight a tensor by $\prod_{v\in S}X_v$ for its switch set $S$. Then the entire answer is
$$
 \boxed{\quad\prod_{v\in J}B_{q_v}
 \prod_{v\in I}L_{q_v}\big(A_{q_v}+D_{q_v}X_v\big).\quad}
$$
Indeed a switch outside the level kills the fixed space. Every remaining choice contributes the product of its local dimensions. There are $2^{|I|}$ tensors, each with minimal principal ideal $\prod_{v\in S}\mathfrak p_v$ and ordinary standard conductor its square. Evaluating all variables at one gives total dimension. Keeping the variables separates the tensors without asserting that level alone identifies a switch. For prescribed switches and arbitrary powers **on the switches**, replace their factors by the §4 formula. We make no claim here of an all-power formula for an unswitched inert factor. These results are for a single global parameter on the cited classification inputs. They do not count the entire spectrum of those weights or require an arithmetic tensor curve hypothesis.

## 7. Reproducible checks

The following checks the Cartan sum and independently enumerates the dyadic orbit model. At $q=2$ the six bases of $\mathbf F_4$ form one orbit with reflection sign. At $n=2$ the two contributing Cartan weights are $(0,0),(1,0)$.

~~~python
from itertools import product
def M(q,n):
    C={0:1,3:(q+1)*(q*q+1),4:(q+1)**2*(q*q+1)}
    out=0
    for a in range(n):
        for b in range(min(a,n-1-a)+1):
            r=sum(u>0 for u in (a-b,a+b,a,b))
            out+=C[r]*q**(3*a+b-r)
    return out
def switched(q,n):
    return sum(q**j for j in range(6))*q**(5*(n-1))*(q*(q-1)**2//2)*M(q,n)
for q in (2,3,4,5,11):
    assert M(q,1)==1 and M(q,2)==1+(q+1)*(q*q+1)
    assert 1+q*(q*q+1)//2+q*(q-1)**2//2==1+q*(q*q-q+1)
assert [switched(2,n) for n in (1,2,3)]==[63,32256,10708992]
# None encodes zero, integers encode exponents of a generator of F4*
def act(x,a,s):
    return None if x is None else (a+s*x)%3
def transform(v,a,s):
    return tuple(act(x,a,s) for x in v)
orbits=set()
for v in product([None,0,1,2],repeat=2):
    if any(transform(v,a,-1)==v for a in range(3)): continue
    assert None not in v and v[0]!=v[1]
    orbits.add(frozenset(transform(v,a,s) for a in range(3) for s in (-1,1)))
assert len(orbits)==1 and len(next(iter(orbits)))==6
print("checks passed")
~~~
