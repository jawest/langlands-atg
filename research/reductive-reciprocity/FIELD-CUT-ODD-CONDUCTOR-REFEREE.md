# Referee report and all-power dimension formula for the switched $SO_7$ family

**Verdict.** The local counts, vertex distinction, conductor, Cartan sum and global switch rule in [FIELD-CUT-ODD-CONDUCTOR](https://github.com/jawest/langlands-atg/blob/540af6ef129cbdf96b074c5b3c396446ae5ba8ab/research/reductive-reciprocity/FIELD-CUT-ODD-CONDUCTOR.md) survive the checks below, on the indicated packet and trace formula inputs. The missing unswitched dimensions admit a closed formula. The essential additional input is the **two-dimensional anisotropic** Weil representation. Both multiplier classes in the similitude induction matter, even at hyperspecial principal level one. The four-dimensional division-algebra model used to identify the switched member has just one multiplier class.

## 1. The formula

Let $k$ be a finite extension of $\mathbf Q_p$, $\mathcal O$ its integers, $\varpi$ a uniformizer, and $q$ its residue cardinality. Use the split Chevalley integral models, $K_m=SO_m(\mathcal O)$ and $K_m(n)$ the kernel modulo $\varpi^n$, with $K_m(0)=K_m$. Put $\nu=|\cdot|_k$, let $\xi$ be the unramified quadratic character and let $\chi$ be unramified with uniformizer value $i$ or $-i$. For the local Arthur parameter
$$
 (\chi\oplus\chi^{-1})[1]\oplus 1[2]\oplus\xi[2]
$$
on split $SO_7$, let $\pi_0,\pi_1$ denote the spherical and switched representations. Brackets indicate Arthur lengths and the input Deligne factor is trivial. Put
$$
 \begin{aligned}
 L_q&=(q^6-1)/(q-1),\qquad F_n=L_q q^{5(n-1)},\\
 T_n&=2+(q-1)(q^2+1)\frac{q^{3n}+q^{3n-3}-2}{q^3-1},\\
 E_n&=q^{2n}+q^{2n-2},\qquad
 A_n=(T_n+E_n)/2,\qquad D_n=(T_n-E_n)/2.
 \end{aligned}
$$
For $n\ge1$ the answer is
$$
 \boxed{\dim\pi_0^{K_7(n)}=F_n A_n,\qquad \dim\pi_1^{K_7(n)}=F_n D_n.}       \tag{1}
$$
At $n=0$ the two dimensions are $1,0$. The standard ordinary WD conductor exponents are $0,2$, respectively. Both representations have depth zero. At first principal level $A_1=1+q(q^2+1)/2$, $D_1=q(q-1)^2/2$.

| $q$ | $n$ | $A_n$ | $D_n$ | Unswitched $SO_7$ | Switched $SO_7$ |
|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 6 | 1 | 378 | 63 |
| 2 | 2 | 36 | 16 | 72,576 | 32,256 |
| 2 | 3 | 246 | 166 | 15,869,952 | 10,708,992 |
| 3 | 1 | 16 | 6 | 5,824 | 2,184 |
| 3 | 2 | 336 | 246 | 29,719,872 | 21,759,192 |

In particular an unswitched tensor already has vectors at all the deeper levels used to see a switch. The excess at fixed level is exactly $F_n E_n$.

## 2. Representation and normalization checks

Write $\rtimes$ for normalized induction. The isotropic-line Levi of $SO_7$ gives $\pi_j=\chi\rtimes\tau_j$, where the two ordinary standard parameters on split $SO_5$ are
$$
 U_0=(1\oplus\xi)(\nu^{1/2}\oplus\nu^{-1/2}),\qquad
 U_1=(1\oplus\xi)\boxtimes S_{2,D}.
$$
Here $S_{2,D}$ denotes the two-dimensional Deligne representation. The following checks specify the scope of this assertion.

1. For $U_1$ the discrete component signs on the split group must multiply to $+1$. The initial even signs must both be negative for a supercuspidal by [Xu, Theorems 2.2 and 3.3](https://arxiv.org/pdf/1504.08364#page=9). There are no adjacent tests or holes. This gives exactly one such member. It is fixed by Aubert duality up to Grothendieck sign. The anti-tempered packet after switching the two $SL_2$ factors has two members by [Liu–Lo–Shahidi, Theorems 1.3, 5.3 and 5.9](https://arxiv.org/pdf/2405.17407#page=15). The ordinary evaluated packet and the spherical identity give the other member, with parameter $U_0$ ([Arthur, Proposition 7.4.1](https://doi.org/10.1090/coll/061), [Taïbi, Lemma 4.1.1](https://arxiv.org/pdf/1406.4247#page=35)). This reasoning avoids an assumption on preservation of Whittaker signs under duality.
2. The pair $\chi,\chi^{-1}$ is non-self-dual. [Atobe, Theorem 2.5](https://arxiv.org/pdf/2012.07232#page=12) yields irreducible induction for the Arthur packet and separately for the switched tempered packet. The spherical parameter follows by normalized unramified induction. Ordinary monodromy has partition $1^6$ or $2^2 1^2$. All inertia is trivial, so the conductor is $\mathrm{rank} N$. In particular the larger group representation with nonzero $N$ is induced and tempered. Only its $SO_5$ inducing representation is supercuspidal.
3. The exceptional isomorphism of split root data $PGSp_4=SO_5$ is integral for the stated models. Lifting integral points through the central $\mathbf G_m$ uses $\mathrm{Pic}(\mathcal O)=0$. A lift reducing to a scalar can be adjusted by a lifted unit, giving surjectivity on every principal kernel. Passing only to $Sp_4$ would require an additional similitude check, especially at two. At the global dyadic place this calculation specifies a transported split model. The naive reduction of an odd sum of squares in characteristic two is not the model used here.

### The $GSpin$ test for the supercuspidal

For the quaternion division algebra $B$, take the anisotropic theta lift from $GSO(B)$ of $(a,b)\mapsto \xi(\mathrm{Nrd} b)$ in the action $x\mapsto axb$. This kills the antidiagonal scalar kernel and the scalar center. By Jacquet–Langlands the two inputs are $\mathrm{St}$ and $\xi\mathrm{St}$. [Gan–Takeda, Theorem 5.6(i) and §7, Type I](https://arxiv.org/pdf/0706.0952#page=14) give a nongeneric supercuspidal of trivial central character and parameter $U_1$ in their correspondence.

Here is a check that descent has the stated *Arthur* parameter. In the line Levi $GL_1\times GSpin_5$ of $GSpin_7$ the first coordinate acts on the isotropic line by the ordinary scalar. For example in a hyperbolic Clifford pair with $ef+fe=1$ the element $aef+fe$ conjugates $e$ to $ae$ and $f$ to $a^{-1}f$, and commutes with the even Clifford group of the complement. This supplies the splitting with no squaring of $a$. The central kernel lies in $GSpin_5$. On the dual side the line coordinate is the first entry in $\mathrm{diag}(z,g,\mathrm{sim}(g)/z)$ up to the usual ordering of the symplectic basis. The unipotent weights are standard-dual times the line and the line squared divided by the similitude, as in [Gan–Takeda §9, pp. 22–23](https://arxiv.org/pdf/0706.0952#page=22). The unipotent radicals and modular characters descend unchanged. Surjectivity on field points follows from Hilbert 90. Thus reducibility is tested on the quotient at the same normalized exponent.

For $\rho=1,\xi$, their Main Theorem (vi) gives the Plancherel function up to nonvanishing factors
$$
 \gamma(s,U_1\otimes\rho)\gamma(-s,U_1\otimes\rho)
 \gamma(2s,1)\gamma(-2s,1).
$$
The last two factors give a zero at zero. The first pair has a pole at $s=3/2$ since $L(s,U_1\otimes\rho)=(1-q^{-2s-1})^{-1}$ and $L(1-s,U_1\otimes\rho)$ has a pole there. No denominator cancels it. The apparent positive pole at $1/2$ from $\gamma(2s,1)$ cancels against $1/L(-s,U_1\otimes\rho)$. Proposition 9.1 thus gives $3/2$ as positive reducibility point for both tests. By [Xu, Proposition 3.2, (3.4)](https://arxiv.org/pdf/1504.08364#page=8) both largest Jordan blocks have size two. They exhaust dimension four. This identifies $\tau_1$ independently of a blanket equality of two LLC constructions.

## 3. Unswitched dimensions via the norm plane

Let $L/k$ now denote the unramified quadratic extension and $X=(L,Q)$ with $Q(x)=x\bar x$. Its orthogonal group is $L^1\rtimes\langle c\rangle$, a compact group acting by rotations and conjugation. The group of orthogonal similitude multipliers is $N L^\times=\varpi^{2\mathbf Z}\mathcal O^\times$. Write $G^+$ for the index-two subgroup of $GSp_4(k)$ with multiplier in this image.

Use [Roberts–Schmidt, *Some results on Bessel functionals for GSp(4)*, §§4.1, 4.4, 4.5 and Proposition 4.6.2(i)](https://arxiv.org/pdf/1501.00221#page=39). Their $X_{m,1}$ is the norm plane for $L=k(\sqrt m)$, including when $p=2$. Take their $\alpha=1$, $\mu=1$ and the extension $\mu^+$ trivial on conjugation. Their nonzero joint map for the equal-multiplier group $R$ has target the contragredient of the type Vd representation
$$
 L(\nu\xi,\xi\rtimes\nu^{-1/2}).
$$
Its central character is trivial. The four spin weights of the inducing Borel coordinates $(\chi_1,\chi_2,\sigma)$ are $\sigma,\chi_1\sigma,\chi_2\sigma,\chi_1\chi_2\sigma$. Substitution gives exactly $U_0$. This is the spherical Vd row with unramified quadratic character in [Rösner, Theorem 1.1(i), hyperspecial table](https://arxiv.org/pdf/1609.00625#page=14). Dualizing does not affect dimensions of compact invariants.

**Why the whole model computes the dimensions.** A nonzero theta map alone is insufficient. Let $W=\mathcal S(X^2)^{O(X)}$ in the Schrödinger model. Orthogonal coinvariants equal invariants by compact averaging. The joint action of $R$ descends on $W$ to $G^+$. The joint map gives a nonzero morphism from $\mathrm{Ind}_{G^+}^{GSp_4} W$ to the Vd dual. Restricted to $Sp_4$ the source is the sum of the two norm-plane models for $Q$ and $\varpi Q$, by conjugating Siegel translations with a multiplier-$\varpi$ element. Inverting $\varpi$ here gives the same second class after a change of variables.

We justify irreducibility, to avoid a small-prime assumption on a theta theorem. On either model the Siegel radical acts by the three coefficients of the quadratic form
$$
 (u,v)\longmapsto \varpi^t Q(ux+vy),\quad t=0,1,\quad (x,y)\in X^2 .
$$
Use an additive character with conductor $\mathcal O$ in this formula. The coefficients are the two norms and the trace pairing, as in Roberts–Schmidt (78). On ordered bases the fibers are precisely the orthogonal orbits. The coefficient map there identifies the quotient with its image topologically: it is proper over compact sets of nonsingular forms by the norm bounds on the two entries. The singular pairs have measure zero. In the unitary completion on invariant functions the spectral multiplicity of this abelian radical on the open set is consequently one. In detail, its characters separate the coefficient triples, and averaging over compact open additive subgroups against characters gives the projections onto all compact open boxes by Fourier orthogonality. A bounded commuting projection is thus multiplication by an indicator on the coefficient space. The Siegel $GL_2$ acts transitively on ordered bases and hence ergodically on their quotient with the induced measure class (Haar class on $GL_2$ modulo a compact group). A projection commuting also with this Levi must be scalar. The two models have disjoint nonsingular spectra since the nonzero values represented have opposite valuation parity. They are therefore inequivalent irreducible unitary $Sp_4$ representations. A multiplier of odd valuation interchanges them.

These assertions also give smooth irreducibility. The principal $Sp_4$-fixed spaces in the completions are finite and already Schwartz, by the support and Fourier-period argument immediately below, valid almost everywhere for $L^2$ functions. Any dense smooth subrepresentation contains each such space by averaging and finite dimensionality. Thus each summand is smoothly irreducible. The full induced representation is irreducible by the interchange (or the index-two criterion). This proves that the displayed joint map computes the entire Vd dual.

### Congruence conditions in both summands

Write $v_L(\varpi)=1$. At principal exponent $n\ge1$ in the $t$-summand set
$$
 a=\left\lceil\frac{-n-t}{2}\right\rceil,\qquad b=-a-t,\qquad m=b-a .
$$
Upper Siegel translations by $\varpi^n\mathrm{Sym}_2(\mathcal O)$ require both entries to lie in $\varpi^a\mathcal O_L$, since the two diagonal coefficients have valuations $t+2v_L(x)$ and $t+2v_L(y)$. The mixed coefficient $\varpi^t\mathrm{Tr}(x\bar y)$ is then integral after multiplication by $\varpi^n$. The opposite group imposes this same support on the Fourier transform. The trace pairing of the unramified extension is unimodular, so the equivalent periods in each entry are $\varpi^b\mathcal O_L$. This uses the polar pairing of the norm. Inserting an extra factor 2 in that pairing would give wrong dyadic periods. In Roberts–Schmidt §4.4 the use of $\psi_2$ in defining the representation produces precisely (78) with $\psi$.

The two lengths $m=2\lfloor(n+t)/2\rfloor-t$ form the unordered pair $\{n,n-1\}$. Matrices in $1+\varpi^n M_2(\mathcal O)$ act trivially on the quotient, and the discriminant character is unramified. Upper, lower and Levi kernels generate the symplectic principal kernel by block elimination. To allow a similitude $u\in1+\varpi^n\mathcal O$, choose a norm lift in $1+\varpi^n\mathcal O_L$ using trace surjectivity at each successive step. In (79) choose a matrix congruent to one with determinant $u$ and this norm lift on the orthogonal side. The action is trivial on the quotient and the Hilbert-symbol factor is one. These elements realize every missing multiplier. Representatives with diagonal multiplier commute with the conjugation changing $t$, so the same check applies to both summands. Thus we have exactly the spaces of orthogonal-invariant functions on
$$
  (\mathcal O_L/\varpi^m)^2,\qquad m=n,\ n-1.                         \tag{2}
$$
At $m=0$ this is one point. For example at $n=1$ dropping that point would lose the spherical line in the first-level count.

### Counting the orbits

Separate the zero vector and stratify by common valuation. A nonzero stratum reduces to primitive pairs modulo $\varpi^j$, $1\le j\le m$. Rotations act freely through the finite norm kernel of order $(q+1)q^{j-1}$, by surjectivity of successive norms. The number of rotation orbits there is
$$
 C_j=\frac{q^{4j}-q^{4j-4}}{(q+1)q^{j-1}}
     =(q-1)(q^2+1)q^{3j-3}.
$$
For a unit first entry a rotation orbit is specified by its norm and the second-to-first ratio. If only the second entry is a unit use its norm and the first-to-second ratio in the maximal ideal. Conjugation fixes the orbit just when the ratio belongs to the base ring modulo that power. Indeed in an integral basis $1,\omega$ with $\omega-\bar\omega$ a unit, being fixed forces the second coefficient to vanish. This works above 2. Hence the number fixed by conjugation is
$$
 R_j=(q-1)q^{j-1}(q^j+q^{j-1})=(q^2-1)q^{2j-2}.
$$
Consequently (2) has total dimension
$$
 2+\frac12\sum_{m\in\{n,n-1\}}\sum_{j=1}^m(C_j+R_j)=A_n.
$$
This proves the missing formula on $SO_5$. For a check define the reflection-odd numerical count
$$
 D'_n=\frac12\sum_{m\in\{n,n-1\}}\sum_{j=1}^m(C_j-R_j)=D_n.
$$
The difference telescopes to $E_n$. We next prove the switched formula separately, so no correspondence for the negative extension of the binary character is presumed.

## 4. Refereeing the switched Cartan computation

### The finite module at a hyperspecial vertex

[Rösner, dissertation, Table 4.2 and the following proof, p. 63](https://d-nb.info/1180615417/34#page=71) contains conflicting expressions for the even-$q$ degree. The table and [Theorem 4.29, (4.30), p. 78](https://d-nb.info/1180615417/34#page=86) give $q(q-1)^2/2$, whereas the prose gives $q(q^2-1)/2$. The former is correct. The odd residue restriction of §4.4.3 comes after the dimension theorem. One should also distinguish the unramified quadratic row from the tamely ramified quadratic row.

Here is a check using the quaternionic Weil model of [Rösner, Definition 4.26, Lemma 4.27 and Proposition 4.28](https://d-nb.info/1180615417/34#page=84). The multiplier $\mathrm{Nrd}(ab)$ is surjective. Taking its character quotient in the variable $t\in k^\times$ leaves the $t=1$ fiber with the character of the multiplier-one subgroup. This is transitive induction in that variable, with compact stabilizer after dividing by the antidiagonal scalars. In the latter subgroup the valuations of $a,b$ in division-algebra normalization sum to zero and central shifts change them by opposite even integers. The character is trivial on the units and negative on $(\Pi,\Pi^{-1})$ for a division uniformizer $\Pi$.

With additive character of conductor $\mathfrak p$ in this model, first principal invariance is integral support and periods the division maximal ideal in each entry. The diagonal Siegel translations impose integral reduced norms, the opposite group imposes integral Fourier support, and the trace dual for this character is $\mathfrak P_B$. Concretely in $B=L+\Pi L$ with $\Pi^2=\varpi$ and $\Pi a=\bar a\Pi$ the dual is $\varpi\mathcal O_L+\Pi\mathcal O_L$. The same Levi and norm-lifting test as in §3 deals with the full kernel. The residual module $R$ is therefore functions on $\mathbf F_{q^2}^2$ invariant by simultaneous norm-one rotations and odd under conjugation. A dependent pair is fixed by a reflection, whereas an ordered basis has a free orbit. This gives
$$
 \dim R=\frac{(q^2-1)(q^2-q)}{2(q+1)}=D_1,
$$
including the one-dimensional case at two. The additive conductor here differs from the convention in §3 and is deliberate.

The full symmetric translations distinguish the basis orbits by their binary norm forms. Two bases with the same form differ by an isometry, which is a rotation or a reflection since after fixing 1 it preserves trace and norm. This argument concerns quadratic forms, including the mixed coefficient in characteristic two. The orbit lines are distinct eigenspaces permuted transitively by the finite linear Levi, proving irreducibility. Each diagonal Siegel root group has zero invariants because its norm coefficient on a basis vector is nonzero. These are long roots in $C_2$ and correspond to long roots under the $B_2=C_2$ root datum identification. Weyl conjugation gives the assertion for all long roots. Ordinary finite cuspidality alone would not have justified this stronger test.

### Cartan weights and the exact cutoff

Write $K=K_5$. The compact induction from inflated $R$ maps onto $\tau_1$. For a Cartan element $t=(a,b)(\varpi)$ of adjoint $B_2$ with $a\ge b\ge0$ integers the positive pairings are $a-b,a+b,a,b$. For $(a,b)\ne(0,0)$ the opposite highest-root group over $\mathcal O$ in $K\cap tKt^{-1}$ acts trivially on the conjugated module and has zero invariants on $R$. There is no intertwining. The compact induction is irreducible: the $R$-isotypic space under $K$ is supported on the identity coset, and translating a nonzero function to have nonzero value at 1 then projecting to this type preserves that value. Thus it equals $\tau_1$.

On $KtK(n)$ the value space is $R^{K\cap tK(n)t^{-1}}$. If $a+b\ge n$, the same opposite long root kills it, including equality. If $a+b<n$, all conjugated principal root kernels and the torus kernel lie in $K(1)$, so the full module occurs. Normality in $K$ allows every translate within $KtK$. In the latter range $tK(n)t^{-1}\subset K$ and the number of cosets is $[K:K\cap t^{-1}Kt]$. The finite parabolic index is 1 at zero, $C=(q+1)(q^2+1)$ on either open wall and $(q+1)C$ in the interior by the $B_2$ length polynomial. The positive-cost root coordinates of the first kernel lose $u-1$ residue digits for each positive pairing $u$. This follows by factoring the kernel in the big cell into the contracted directions, torus and expanded directions. The contracted and torus factors stay integral, and ordered root coordinates in the expanded unipotent are integral exactly when each has the prescribed valuation. In particular there is no determinant or parity correction from a simply connected cocharacter lattice.

Put $c_0=1,c_3=C,c_4=(q+1)C$ and let $r$ count positive positions among the four pairings. The resulting dimension is
$$
 D_1\sum_{a\ge b\ge0,\ a+b<n} c_r q^{3a+b-r}.
$$
To check **all** powers put $X=q^3z$, $Y=q^4z^2$ corresponding to increasing $a-b$ and $b$. Sum the zero term, two open walls and open chamber separately. The generating function for the shell $a+b=j$ with weight $z^j$ is
$$
 1+\frac{C}{q^3}\left(\frac X{1-X}+\frac Y{1-Y}\right)
 +\frac{(q+1)C}{q^4}\frac{XY}{(1-X)(1-Y)}
 =\frac{(1+z)(1+qz)}{(1-q^2z)(1-q^3z)}.
$$
Multiply by $D_1/(1-z)$ to sum strict cutoffs with power $z^{n-1}$. This equals
$$
 \frac{1+z}{2(1-z)}
 \left(\frac{(q-1)(q^2+1)}{1-q^3z}
       -\frac{q^2-1}{1-q^2z}\right)
 =\sum_{n\ge1}D'_n z^{n-1}.
$$
This both proves the second dimension on $SO_5$ and supplies a check independent of any identification of a reflection-odd binary theta lift.

### Other vertices

If a compactly induced vector is fixed by a facet radical, a nonzero value at $g$ requires invariance in $R$ under the intersection of $K$ with the radical at the translated point. Move that point to the apartment through the hyperspecial origin by $K$. At every nonzero point $y$ a long root $\alpha$ has $\alpha(y)>0$ since the long roots span. Its integral group is then in the radical by the split affine root filtration, a contradiction. Only the hyperspecial origin orbit can give nonzero radical invariants. This also checks the paramodular vanishing in [Rösner, Theorem 4.11](https://d-nb.info/1180615417/34#page=74).

In $B_3$ the two nonspecial vertices have coordinates $(1/2,1/2,0)$ and $(1/2,1/2,1/2)$. For the line parabolic, double cosets against a standard vertex parahoric have finite Weyl representatives by Iwasawa and the finite flag decomposition against the Iwahori. In the Levi the translated radical contains the $B_2$ radical at the projection obtained by deleting one coordinate after signed permutation, by restriction of the root inequalities. Some half coordinate always survives, excluding the integral origin orbit. Thus neither nonspecial radical sees $\pi_1$. The two special vertices are conjugate for each adjoint group, by integral translation and signed permutation. These are statements about specific stabilizers and radicals.

## 5. Rank changes and the global formula

For the line parabolic in $SO_7$, Iwasawa identifies $K_7(n)$-fixed vectors in normalized induction with finite parabolic induction modulo $\mathfrak p^n$ on the corresponding Levi fixed vectors. Indeed the parabolic and Levi reduce surjectively by smoothness, the inducing character and modulus are trivial on integral line units, and the principal kernel is normal in the hyperspecial. The line flag has cells of dimensions zero through five, so it has $L_q$ points and each lifts $q^{5(n-1)}$ ways. This proves (1).

Now take $F=\mathbf Q(\sqrt3)$, $E=\mathbf Q(\zeta_{12})$, the positive seven-square form, and fix $h\ge0$. The parameter is $P_h[1]\boxplus T[2]$ where $P_h,T$ are quadratic automorphic inductions of unramified-at-finite-units Hecke characters of $E$ with angular exponents $(23+24h,5),(14,2)$ for the embeddings $1,5$ on $\zeta_{12}$. We spell out the checks fixing the range of the formula.

* The seven-square form agrees locally at finite places with three hyperbolic planes and $\langle-1\rangle$ by determinant and Hasse invariant $(-1,-1)^6=1$. The discriminants $12,144$ imply finite unramifiedness of $E/F$. Above 2 the base residue cardinality is two and adjoining $\zeta_3$ is unramified quadratic. Above 3 the residue cardinality is three and adjoining $i$ is unramified quadratic.
* The congruence $a+5b\equiv0\bmod24$ kills the phases of $1+\zeta_{12}$ and all roots of unity. The relative norm of this unit is $2+\sqrt3$, generating the totally positive units. Norm-one units are torsion. Thus the infinity characters extend with the required finite units by finite class-group extension. The base has class number one by Minkowski. The two restrictions are respectively $\omega_{E/F}$ and 1 by real signs and finite units. Each character is inverted by conjugation, and neither is invariant by its nonzero exponents. Quadratic automorphic induction ([Arthur–Clozel, Ch. 3 §6](https://www.math.toronto.edu/arthur/pdf/30.pdf)) gives self-dual cusps with determinants 1 and $\omega_{E/F}$ respectively, hence symplectic and orthogonal. At inert places the induced Frobenius squares give $-1$ and $1$ respectively, the input of §1.
* At a split place $v=ww^c$, the $T$ roots are $\beta,\beta^{-1}$ with $\beta\ne\beta^{-1}$. Indeed for $w^r=(x)$, the relevant value to power $r$ is up to inversion $(x/cx)^7\sigma(x/cx)$ for $\sigma(\zeta_{12})=\zeta_{12}^5$. Its $w$-valuation is $7r$ plus one of $0,\pm r$. The same argument after squaring rules out torsion for the $P_h$ roots using $23+24h>5$. Apply Atobe's reduction with one character of the short pair and the length-two $\beta$ row. The latter contributes $\beta\circ\det$ on $GL_2$. Transitivity of induction gives the plane Levi with unramified principal series on $SO_3$. There is just one member. The plane index is $L_q(q^2+1)$ by counting incident lines and planes in both orders, since the residual $SO_5$ line index is $(q+1)(q^2+1)$ and each plane contains $q+1$ lines. The plane flag has dimension $2(7-2)-3=7$, the $SO_3$ flag dimension one. Thus the split factor is
$$
 B_n(q)=L_q(q^2+1)(q+1)q^{8(n-1)}.
$$
* The doubled positive coordinates are $(23+24h,15,13),(5,3,1)$ and compact highest weights $(9+12h,6,6),(0,0,0)$. At the two embeddings the compact marking gives the same sign per block since both position lists agree, hence total $+$. The cross root number is $+$: the finite tensor has determinant one and no ramification, and at each real place $I_m\otimes I_l=I_{m+l}\oplus I_{m-l}$ for odd $m>l>0$, with epsilon $i^{2m+2}=1$. Use [Arthur §1.5 (1.5.6)](https://doi.org/10.1090/coll/061) and [Taïbi §§3.1.1, 3.2.2, Theorem 4.0.1 (9) and Remark 4.0.2](https://arxiv.org/pdf/1510.08395#page=27) in the regular algebraic range with both real places marked. The short pair has connected centralizer and the long global sign maps to the diagonal of the two local signs, killed by the central quotient. Therefore every finite inert switch set occurs once.

For an arbitrary integral level ideal $\mathfrak n$ put $n_v=v(\mathfrak n)$, and let $I,J$ denote the inert and split primes dividing it. At other places take the full hyperspecial. In the fixed compact infinity multiplicity space for this parameter the dimension enumerator is
$$
 \boxed{\displaystyle\prod_{v\in J} B_{n_v}(q_v)
 \prod_{v\in I} F_{n_v}(q_v)
       \big(A_{n_v}(q_v)+X_v D_{n_v}(q_v)\big).}
$$
The coefficient indexed by $S\subset I$ is the dimension for precisely those switches. There are $2^{|I|}$ represented tensors. Minimal principal ideal and standard conductor ideal are $\prod_{v\in S}\mathfrak p_v$ and its square. The equalities concern this global packet and this filtration. They are not a full count of all forms of the compact weights, a paramodular newvector formula, or a statement about arbitrary odd rank. All spectral deductions take the cited local and global classifications and their foundations as inputs. No December manuscript is used.

## 6. Falsification tests

The code compares the strict Cartan sum with (1) through exponent 25. It separately enumerates the dyadic residue ring of length two: $\varpi=1+\sqrt3$ has $\varpi^2=2(1+\varpi)$, so $\mathcal O_L/\varpi^2=\mathbf F_4[\varpi]/(\varpi^2)$ by adjoining $\zeta_3$. Conjugation fixes $\varpi$. There are 46 rotation orbits with 16 fixed by conjugation, giving even and odd eigenspace dimensions 31 and 15. The length-one summand adds 5 and 1 respectively.

~~~python
from itertools import product
def cart(q,n):
    C={0:1,3:(q+1)*(q*q+1),4:(q+1)**2*(q*q+1)}
    total=0
    for a in range(n):
        for b in range(min(a,n-1-a)+1):
            r=sum(x>0 for x in (a-b,a+b,a,b))
            total+=C[r]*q**(3*a+b-r)
    return total*q*(q-1)**2//2
def dim(q,n):
    T=2+(q-1)*(q*q+1)*sum(q**(3*j) for m in (n,n-1) for j in range(m))
    E=q**(2*n)+q**(2*n-2)
    return (T+E)//2,(T-E)//2
for q in [2,3,4,5,7,8,9,11,16,25]:
    for n in range(1,26):
        a,b=dim(q,n)
        assert b==cart(q,n) and a-b==q**(2*n)+q**(2*n-2)
# F4[pi]/pi^2. Two low bits give constant coefficient.
def f(a,b): return 0 if not a*b else 1+(a+b-2)%3
def mul(x,y):
    a,b=x%4,x//4
    c,d=y%4,y//4
    return f(a,c)+4*(f(a,d)^f(b,c))
def bar(x): return f(x%4,x%4)+4*f(x//4,x//4)
U=[x for x in range(16) if mul(x,bar(x))==1]
assert len(U)==6
def orbit(x,y): return min((mul(x,u),mul(y,u)) for u in U)
O={orbit(x,y) for x,y in product(range(16),repeat=2)}
fixed=sum(orbit(bar(x),bar(y))==(x,y) for x,y in O)
assert (len(O),fixed)==(46,16)
assert dim(2,2)==(36,16)
print("checks passed")
~~~
