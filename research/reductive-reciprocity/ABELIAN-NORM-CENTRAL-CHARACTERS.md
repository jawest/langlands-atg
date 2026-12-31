# An arbitrary central character: untwist before taking the finite cover

**Research draft, pending independent review.** This extends the [power calculation](ABELIAN-NORM-POWER-DEFECT.md) and the [dual-centre calculation](ABELIAN-NORM-PARAMETER-FIBRES.md). The spectral argument works for **every** central character. For the arithmetic argument the obvious Hecke extension can fail, but exactly then a twist from the abelianization repairs it. Thus **every algebraic central character** is covered on the stated sector. We treat the cuspidal / irreducible sector, not the whole constituent problem. No Lean or priority claim.

## 1. The result and the choice to make

Let $K/F$ be a finite abelian extension of number fields with group $A$, exponent $m$, degree $d=mn$, $n\ge 2$. Write $J_L$ for the idèles of $L$, $T=R^1_{K/F}\mathbf G_m$ and
$$
 H=(\mathrm{SL}_n\times T)/\{(zI,z):z^n=1\}.
$$
Its centre is $T$. Fix an automorphic character $\omega$ of $T$. Choose a Hecke character $\Psi$ of $K$ restricting to $\omega$ on $T(\mathbf A_F)$, and write $\psi=\Psi|_{J_F}$ along the scalar inclusion. A unitary extension exists by extension of characters on closed subgroups of locally compact abelian groups: the image of $T(F)\backslash T(\mathbf A_F)$ in $K^\times\backslash J_K$ is compact by anisotropy, and the map is injective. We may instead use a nonunitary extension, as explained below.

The important point is to extend $\omega$ to the **induced torus**, not to the abelianization of $H$. The latter attempt would require $\omega$ to kill $\mu_n$ locally. No such hypothesis occurs here.

With $D_v$ the decomposition groups put
$$
 Q=\bigwedge\nolimits^2 A\big/\sum_v\mathrm{im}(\bigwedge\nolimits^2 D_v),
 \quad c=\binom m2,\quad U=cQ,\quad V=A/2A,\quad b(\bar x,\bar y)=c(x\wedge y).
$$
The last two groups $U,V$ are elementary abelian 2-groups. Write $Q^\vee$ for the character group of $Q$ (and similarly for other finite groups). Use the signs $\lambda_l$ of [§4 of the power calculation](ABELIAN-NORM-POWER-DEFECT.md#4-the-central-quotient-and-its-cuspidal-multiplicities), $l\in U^\vee$, identifying signs with $\mathbf F_2$.

**Spectral statement.** For fixed $\Psi$, the cusp space with central character $\omega$ decomposes into sectors indexed by $l\in U^\vee$. In each, take all cuspidal $\mathrm{GL}_n$ representations $\pi$ of central character $\psi^{-1}$, once each. The right representation of $H(\mathbf A_F)$ is
$$
 [M,t]\ \longmapsto\ \Psi(t)\lambda_l(\det M)\pi(M),
 \qquad N_{K/F}(t)=(\det M)^m . \tag{1}
$$
For any one such presentation set $X$ equal to the subgroup of $V^*$ giving determinant self-twists of $\pi$, $R=X^\perp$, $W=\langle b(R,R)\rangle$. Its exact total cuspidal multiplicity is $|U/W|$. In particular the central character itself costs no extra multiplicity factor.

**Arithmetic statement.** Suppose $\omega$ is algebraic. Make the choices of §3A: first remove a character of the abelianization if necessary, then work with an algebraic Hecke extension of the remaining character. Use the left sectors of §2 after this untwisting. Use the classical reading of the [pinned GL package](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451), as in the [split adjoint dossier](PGL-FULL-CLOSURE.md), and the [reviewed torus dictionary](TORUS-FULL-CLOSURE.md). In either L- or C-normalization, the following data correspond:

* geometric global parameter classes projecting to the torus fibre of $\omega$, with irreducible residual GL representation as defined in §4, **modulo everywhere locally trivial central twists**;
* pairs consisting of a left sector and the isomorphism class of an algebraic right cusp in that sector.

The sector is part of the answer. Forgetting it gives exactly the multiplicity above. Before dividing out central twists there are $|Q/U|$ classes per pair. The comparison uses the all-place GL and torus data, not a reconstruction of ramified Galois representations from their Weil–Deligne classes. We specify the local dictionaries in §4.

## 2. Spectral proof

By the [matrix presentation](ABELIAN-NORM-POWER-DEFECT.md#4-the-central-quotient-and-its-cuspidal-multiplicities) the relation on representatives is $(M,t)\sim(zM,zt)$. Every adelic $M$ can be used, since $m$ kills every local Artin symbol. Rationally the allowable $M$ form
$$
 \Gamma=\{M\in\mathrm{GL}_n(F):(\det M)^m\in N_{K/F}K^\times\},
 \qquad \mathrm{GL}_n(F)/\Gamma=U.
$$
Here and below the equality with $U$ uses the power formula in the companion draft. On a form $\phi$ of character $\omega$ put
$$
 f(M)=\Psi(t)^{-1}\phi([M,t]).
$$
The ratio is independent of $t$, since two choices differ by a norm-one idèle. It is left $\Gamma$-invariant, using a rational lift and triviality of $\Psi$ on $K^\times$. It obeys $f(zM)=\psi(z)^{-1}f(M)$. Conversely these properties make $\phi([M,t])=\Psi(t)f(M)$ well defined and automorphic. The unipotent radicals are identified by $u\mapsto[u,1]$, so this preserves constant-term vanishing. Local lifts exist smoothly near the identity and integrally at almost all good primes; the construction transports smoothness and the local module structures.

For unitary $\Psi$, the norm comparison is just integration on the finite cover modulo centre: $T(\mathbf A_F)\backslash H(\mathbf A_F)=\mathrm{PGL}_n(\mathbf A_F)$ and the rational image is the projection of $\Gamma$. If $|\Psi|=|\cdot|_K^s$, replace $\Psi$ by $\Psi|\cdot|_K^{-s}$ and $\pi$ by $\pi|\det|^{ms}$ for this comparison. The changes cancel in (1), and $mn=d$ gives the correct central character. Nonunitary GL cusps here are understood as essentially unitary.

Decompose under left translation by the finite quotient $U$. In sector $l$, dividing $f$ by $\lambda_l(\det M)$ gives an ordinary GL cusp: the sign on rational points is precisely $l$, and is trivial on scalar matrices. Transporting the right action gives (1). The resulting representation in each sector determines $\pi$ uniquely, since testing with any lift of $M$ recovers the GL action. This proves the assertion per sector by GL multiplicity one. The number of sectors yielding an isomorphic right representation is the number of signs $\lambda_{l'}$ for which the patchwise determinant twist of $\pi$ is again a GL cusp. The [signed isobaric test](RANK-ONE-GRAPH-MULTIPLICITY.md#3-when-is-a-patchwork-of-local-signs-automorphic) uses only irreducible cuspidal support, twisting and strong multiplicity one, not triviality of the central character. It says exactly $l'|_W=1$. This proves the multiplicity formula.

## 3. When can the Hecke extension be algebraic?

This part works for any finite extension $K/F$. Write $\Sigma_L$ for the embeddings in a fixed complex normal closure. Lift the algebraic infinity type of $\omega$ on the connected archimedean subgroup to integers $(w_\sigma)_{\sigma\in\Sigma_K}$, using monomials $\prod \sigma(x)^{w_\sigma}$. Such a lift exists by the character lattice sequence. Two lifts differ by integers constant on each fibre over $\Sigma_F$. Put
$$
 r_\tau=d^{-1}\sum_{\sigma|\tau}w_\sigma .
$$
Let $j$ range over the conjugates of complex conjugation in the normal closure.

**Integral test.** There is an algebraic extension of the given character, including its finite and disconnected components, if and only if one can find $s_\tau\in r_\tau+\mathbf Z$ such that
$$
                      s_\tau+s_{j\tau}=k \tag{2}
$$
for one integer $k$ independent of $\tau,j$. Equivalently:

* If $F$ contains a CM subfield there is always an extension.
* Otherwise all the residues $r_\tau\bmod\mathbf Z$ are either $0$ or $1/2$, and an extension exists exactly when **they all agree**.

In particular the test always passes over $\mathbf Q$ and for odd $d$. The square of every algebraic $\omega$ passes, but squaring need not solve the original problem.

**Unit argument.** On norm-one units the monomial $w$ has finite image. Indeed the finite unit group of idèles is compact profinite, hence has finite image under the continuous complex character on its norm-one subgroup; at infinity one only has to pass to the connected component, of finite index. Apply every conjugation of the normal closure to the resulting roots of unity and take logarithmic absolute values. Dirichlet's unit theorem gives
$$
 w_\sigma+w_{j\sigma}=r_\tau+r_{j\tau}\quad(\sigma|\tau).
 \tag{3}
$$
In detail, the logarithms of the relative units span the conjugation-symmetric vectors with sum zero on each fibre: the norm on units has full rank in the base units since the image contains their $d$th powers. For a conjugate of the monomial one permutes the coefficients before taking the same logarithms, giving the corresponding $j$. Orthogonality forces the symmetrized coefficients to be constant on each fibre. Averaging gives (3).

A monomial on $K$ has finite image on **all** units precisely when its symmetrizations for every $j$ are constant on all embeddings. Necessity is the same logarithm argument, now with just the total sum zero. Conversely all conjugates of each unit value then have modulus one, so it is a root of unity by Kronecker, in a fixed number field. The common sum is twice the average weight. Adding the fibre constants $s_\tau-r_\tau$ to $w$ gives exactly condition (2).

Here is why the unit calculation suffices for the **specified** $\omega$. Let $P$ be the corrected monomial. Take a compact open finite unit subgroup $U_0$ of $J_{K,f}$ on whose intersection with $T(\mathbf A_{F,f})$ the character is trivial. The group $E_0$ of totally positive units of $F$ whose scalar finite idèles lie in $U_0$ and on which $P$ is one has finite index in the units. By [Chevalley, Théorème 1](https://doi.org/10.2969/jmsj/00310036), choose a smaller compact open $U_1\subset U_0$ so any global $F$-unit in $N(U_1)$ belongs to $E_0^d$: take a congruence subgroup inside this finite-index subgroup and shrink by continuity of norm.

On the open subgroup $K^\times T(\mathbf A_F) K_\infty^{\times,0} U_1$ prescribe respectively $1,\omega,P,1$. For a relation $a t x u=1$ in this order, $N(a)$ is a global unit with finite component in $N(U_1)$, hence $N(a)=e^d$ with $e\in E_0$. Absorb $a/e\in T(F)$ into $t$. Now $t_f=(eu)^{-1}$ contributes one and $t_\infty=(ex)^{-1}$ is in the connected norm-one subgroup, so contributes $P(x)^{-1}$. Here the kernel of norm on the connected archimedean group is connected: over a real place this is a product of positive radii with one linear log constraint and circles, and over a complex place it is the kernel of a product map. This proves consistency. The prescription is continuous already on the open subgroup $K_\infty^{\times,0}U_1$, and extends as an abstract group homomorphism to $J_K$ by divisibility of $\mathbf C^\times$. Openness gives continuity, so this is the desired Hecke character. We did not assume every finite-order twist extends by a visibly chosen finite conductor.

**Residue form of the test.** Equation (3) gives $r_{j\tau}\equiv-r_\tau$ modulo integers. The normal subgroup generated by all products $jj'$ therefore leaves the residues fixed. On its orbits on $\Sigma_F$ all conjugations induce the same central involution. By transitivity either every orbit is fixed or they are paired without fixed points. In the paired case choose opposite rational representatives on paired orbits and take $k=0$. In the fixed case each residue is $0$ or $1/2$, and averaging is not needed: (2) forces $2s_\tau=k$ by taking a representative constant on each orbit, as (2) itself implies invariance under $jj'$. Conversely a common representative works. The orbits are the embeddings of the intersection of $F$ with the fixed field of this normal subgroup. This intersection is totally real in the fixed case and CM in the paired case: the common conjugation acts on it by centrality, with totally real fixed field. Every CM subfield of $F$ lies in that intersection, since every conjugation restricts to the same intrinsic involution on it. This proves the alternatives.

**A genuine obstruction.** Take $F=\mathbf Q(\sqrt5)$ and $K=F(\mathrm i,\sqrt2)$, so $A=C_2^2$ and $n=2$. Above one real embedding put weight one on one member of each complex pair and zero on the others; above the second put zero everywhere. The residues are $1/2$ and $0$. This really gives an algebraic automorphic character of $T$: the relative units have finite monomial image by the same absolute-value argument (the normal closure is abelian), so by Chevalley choose a finite congruence level killing it on relative units. Prescribe the monomial at infinity, triviality on this level and on $T(F)$, and extend from the resulting open subgroup by divisibility as above. Here $T(F_\infty)$ is connected. There is no algebraic Hecke extension. This obstructs a **method**, not reciprocity.

### 3A. Why the obstruction always disappears on the coupled group

There is a second way to change the central character: twist the **whole group** by a character of its abelianization $B=T/\mu_n$. In the one case where §3 fails, this route always accommodates the infinity type. More precisely, with $i:T\to B$, every algebraic $\omega$ factors as
$$
             \omega=(\eta\circ i)\cdot(\Psi_0|_{T(\mathbf A_F)})
             \tag{4a}
$$
with $\eta$ an algebraic automorphic character of $B$ and $\Psi_0$ an algebraic Hecke character of $K$. If §3 applies, take $\eta=1$. Otherwise we can take $\Psi_0$ of finite order.

**Proof.** In the obstructed case the residues are 0 and $1/2$. Thus $d$ is even, and so is the exponent $m$ of the finite group $A$. At each embedding the sum of the weights in the fibre satisfies
$$
                \sum_{\sigma|\tau} w_\sigma=d r_\tau
                \ \in\ (d/2)\mathbf Z\ \subseteq\ n\mathbf Z.
$$
This is precisely the condition that the weight on $T$ kill the scalar $\mu_n$, and therefore be the pullback of a weight on $B$. It is independent of the choice of integral representative. In the example above the two sums are 2 and 0, both divisible by $n=2$. The infinity type descends even when the **given global character** does not.

Here are details ensuring this weight occurs on $B$. Use a finite Galois splitting field $L$ and a closed embedding of $B$ into a finite product of restrictions of scalars of $\mathbf G_m$ from $L$, obtained from a generating set of characters and their Galois translates. Use the integral units in these coordinates to define a compact open $C$ at finite places, and put $\Delta=B(F)\cap C$ (finite components understood). Its coordinates lie in number-field unit groups, so it is finitely generated. The prescribed monomial $P_B$ has finite image on $\Delta$: the map $t\mapsto t^n$ from $T$ to itself descends to $j_B:B\to T$ with $i j_B=[n]$. Each coordinate of $j_B$ over $L$ is a Laurent monomial in the embedding coordinates, so $j_B(\Delta)$ consists of norm-one units. Thus $P_B(\Delta)^n$ is finite by the first unit argument of §3.

Choose a finite-index subgroup of $\Delta$ in the kernel of $P_B$. It contains a congruence subgroup: for clarity, apply Chevalley's theorem to the unit coordinates and use that for a subgroup $\Delta$ of a finitely generated abelian group $D'$, given $h$ one can choose $k$ with $\Delta\cap kD'\subset h\Delta$. Indeed choose $k=h$ times the exponent of the torsion of $D'/\Delta$; if $kx\in\Delta$ then $(k/h)x\in\Delta$. Take $D'$ to be the product of the unit groups above, in additive notation. Consequently a smaller compact open $C'$ makes $P_B$ trivial on $B(F)\cap C'$. Prescribe $P_B$ at infinity and triviality on $B(F)C'$, then extend from this open subgroup by divisibility. This gives $\eta$ with exactly the required infinity type.

The remaining character $\omega/(\eta\circ i)$ is trivial on the connected archimedean part. Apply §3 with the zero weight and $P=1$. The resulting Hecke character is trivial on the connected archimedean part and an open compact finite level, hence has finite order by finiteness of the narrow ray class group. This proves (4a). In particular we did not take an $n$th root of an automorphic character or assume surjectivity on rational points of $T\to B$.

## 4. Dual bookkeeping and the arithmetic proof

First take $\omega$ admitting an algebraic extension $\Psi$. Dualizing the matrix presentation gives
$$
 \widehat H=\{(M,f)\in\mathrm{GL}_n\times(\mathbf G_m)^A:
                 \det M\prod_x f(x)=1\}/\{(u^{-m}I,u\mathbf1)\}.
 \tag{4}
$$
Indeed the norm relation divided by $\det^m$ dualizes to the indicated scalar cocharacter, and quotient by $(zI,z)$ imposes the displayed character. The Galois action permutes the entries of $f$. Projection to $D=\widehat T$ forgets $M$ and takes $f$ modulo constants. This agrees with the [dual-centre description](ABELIAN-NORM-PARAMETER-FIBRES.md#2-where-the-centre-enters): $[f,z]$ there acts by the pair $(z^{-1}I,f)$ here.

Let $f_\Psi$ be the tuple cocycle of the algebraic Hecke character by Shapiro and the arithmetic avatar, and $\psi_\ell$ the avatar of $\psi$. Its coordinate product is $\psi_\ell$ by transfer, and its projection to $D$ represents $\omega$ by torus functoriality. Use the [explicit central cocycles](ABELIAN-NORM-PARAMETER-FIBRES.md#3-a-cocycle-and-its-local-residue) $d_\theta$ for $\theta\in Q^\vee$. Choose the quadratic refinement for the spectral signs compatibly: on $V$ take the sum of $x_i x_j b(e_i,e_j)$ in the ordered primary basis used for those cocycles. Then the local residue of $d_\theta$ is exactly $\lambda_{\theta|_U}$ in Galois notation. Another refinement merely changes the GL labeling by global quadratic twists.

**Global classes.** Each torus projection over $\omega$ differs from $[f_\Psi]$ by a unique $\theta\in Q^\vee$ by the [torus exact sequence](TORUS-FULL-CLOSURE.md#1-statement) and the local kernel calculation. Divide by $d_\theta$ and align the projection by conjugation. In (4) there is now a unique representative with tuple exactly $f_\Psi$ at every argument. The scalar quotient makes the matrix part an ordinary representation $\rho$ with
$$
 \det\rho=\psi_\ell^{-1}.
$$
Indeed multiplication of the fixed tuples is already the cocycle law, so no scalar error remains. There is no hidden twist from conjugation: invariant classes in $D$ have invariant lifts to the dual centre, as proved in [§2 of the fibre note](ABELIAN-NORM-PARAMETER-FIBRES.md#2-where-the-centre-enters). The matrix part thus varies only by conjugacy. The extraction is algebraic in the group element and the chosen tuple (normalize by one nonzero coordinate). Consequently geometricity in both directions follows by restricting to $G_K$, using closure of de Rham representations under tensor operations and subquotients, then finite descent. The irreducible sector means that $\rho$ is absolutely irreducible. Conversely every such pair $(\theta,\rho)$ constructs the parameter by (4) and multiplication by $d_\theta$.

**Matching and exhaustion.** Apply GL reciprocity to $\rho$. Its central character is $\psi^{-1}$ by the determinant comparison. Put its cusp into (1) with $l=\theta|_U$. Conversely from a sector and right cusp recover its GL cusp by (1); take the attached $\rho$ and lift $l$ to any $\theta$. With the ordered bimultiplicative representatives the map $\theta\mapsto d_\theta$ is multiplicative, and differences between these lifts are exactly the locally trivial central twists of [the fibre theorem](ABELIAN-NORM-PARAMETER-FIBRES.md#4-global-exhaustion-including-the-kernel): for $\theta$ killing $U$ the chosen local residues are identically one. Thus the construction loses precisely the stated kernel.

At every place, use (4) on the GL and induced-torus parameters. The only correction is the quadratic determinant twist just computed by a local coboundary. This is the transported local dictionary: with fixed central character and local $\Psi$, (1) without the sign identifies local representations with the indicated GL representations since the matrix projection is onto; the sign is absorbed by twisting that GL representation. The dual normalization is the same after aligning the tuple. Finite comparison retains the GL monodromy operator in the matrix factor, including at $\ell$; the torus has zero monodromy. At infinity use the corresponding algebraic Hodge and real-involution comparisons with the same finite sign. Algebraicity passes both ways: at a fixed embedding the weight of the pair is taken modulo the integral line generated by $(-m\mathbf1,\mathbf1)$, with the common scalar action trivial. Once the tuple weight is integral, the coefficient of any correction making the pair integral must itself be integral. Thus the GL weight is integral exactly when the quotient weight is. The same argument works after subtracting the GL half-sum of positive roots, which is also the half-sum for $H$.

**C-normalization.** Adjoin the cyclotomic coordinate $a$ and replace the determinant condition in (4) by $\det M\prod f(x)=a^{n(n-1)/2}$. This follows from the same [Buzzard–Gee quotient](https://arxiv.org/pdf/1009.0785#page=32) by sending $(M,f,z)$ to $(z^{n-1}M,f,z^2)$. Use $a=\varepsilon$ and the corresponding C-normalized GL statement; all central and sector calculations are unchanged.

**Restoring the abelianization twist.** In general fix (4a). Tensoring by $\eta^{-1}$ through $H\to B$ identifies the given sector with the central-character problem for $\Psi_0|_T$. This is an invertible operation on the entire cusp space, preserving multiplicities and algebraicity. On parameters choose any geometric avatar of $\eta$ by the torus exact sequence for $B$, and multiply by its inverse through $\widehat B=Z(\widehat H)$. This changes the projection to $D$ by precisely the avatar of $(\eta\circ i)^{-1}$, by functoriality; the cyclotomic coordinate is unchanged. Another avatar changes this operation only by a locally trivial central twist. Use the preceding dictionary and undo the twists on both sides. The local comparison is transported by the local character of $B$ and its central cocycle, with the torus avatar correction at infinity and $\ell$. This defines the comparison with the choices stated, not an appeal to an independent packet classification for $H$.

**Boundary.** This handles all algebraic central characters on the stated sector. It does not identify a canonically preferred extension $\Psi$, assert an unqualified local correspondence independent of all conventions, or settle noncuspidal multiplicities and extension fibres. In particular a unitary extension adequate for §2 cannot simply be used as an algebraic input in §4.

**Small reproducibility check.** For $2\le m\le24$, $2\le n\le32$, retain the 126 pairs for which every prime divisor of $n$ divides $m$ (necessary here). Put $d=mn$. For two fixed embeddings run over $0\le i,j<d$ representing the two weight sums modulo $d$. In the fixed-orbit test keep $d\mid 2i,2j$: there are 429 instances. Testing $2i\equiv 2j\equiv kd\bmod 2d$ for $k=0,1$ succeeds exactly for $i=j$. In all 202 failures, $m$ is even and $n$ divides both sums. In the paired-orbit test all 23,627 instances with $d\mid i+j$ admit opposite representatives. These checks concern the residue calculation, not the global extension theorem.
