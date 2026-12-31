# Local conjugacy, central twists and the number of cusp copies

**Draft for independent review.** Companion to [Which powers are global norms?](ABELIAN-NORM-POWER-DEFECT.md). This is a computation of an actual fibre, not a reciprocity theorem for arbitrary central character. The Galois calculation uses no automorphy conjecture. Its comparison with cusp multiplicity requires a matching GL pair. No Lean or priority claim.

**Question.** Above a fixed adjoint cusp, does the number of distinct, everywhere locally matching global parameters count copies in the spectrum? Not before dividing out locally trivial twists by the **dual centre**. In this family one can calculate both numbers, the action relating them, and exactly how the answer changes on omitting a ramified place.

## 1. The two counts

Let $K/F$ be abelian over a number field, $A=\mathrm{Gal}(K/F)$ of exponent $m$, $n=|A|/m\ge2$, $T=R^1_{K/F}\mathbf G_m$ and
$$
 H=(\mathrm{SL}_n\times T)/\{(z I,z):z^n=1\},\qquad
 B=T/\mu_n,\qquad p:H\longrightarrow\mathrm{PGL}_n.
$$
Here $T$ is the centre and $B$ the abelianization. Take $\Omega$ to be all places or any cofinite subset. With $D_v\subset A$ a decomposition group, put
$$
 Q_\Omega=\bigwedge\nolimits^2 A\big/\sum_{v\in\Omega}\mathrm{im}(\bigwedge\nolimits^2 D_v),
 \qquad c=\binom m2,\qquad U_\Omega=cQ_\Omega .
$$
Exterior powers here are over $\mathbf Z$. Write $V=A/2A$. The alternating pairing
$b_\Omega(\bar x,\bar y)=c(x\wedge y)$ on $V$ takes values in $U_\Omega$, killed by 2.

Fix $E=\overline{\mathbf Q}_\ell$ with trivial coefficient action. Start with a continuous absolutely irreducible $\rho:G_F\to\mathrm{SL}_n(E)$ unramified outside a finite set. Include it as a parameter for $H$ by the dual of $p$, always retaining the Galois component. Let $\mathcal F_\Omega(\rho)$ be the set of global conjugacy classes of continuous semisimple parameters for $H$, unramified almost everywhere, conjugate to this one on **each entire local Galois group** for $v\in\Omega$. Conjugators may vary with $v$. Semisimple here means reductive Zariski closure with the action recorded through the finite splitting group. This is not a quotient by locally trivial twists.

Let $X\subset V^*$ consist of the quadratic characters through $V$ fixing $\rho$ up to isomorphism, let $R=X^\perp$, and put $W_\Omega=\langle b_\Omega(R,R)\rangle$. For a finite abelian group $D$ write $D^\vee=\mathrm{Hom}(D,E^\times)$. Define $\mathrm{Sha}_\Omega(M)$ to be the kernel of localization on continuous $H^1(G_F,M(E))$ at $\Omega$.

**Fibre theorem.** Projection to the dual of $T$ identifies the pointed set $\mathcal F_\Omega(\rho)$ with $(Q_\Omega/W_\Omega)^\vee$. More precisely there is an exact sequence, using this identification to give the middle set its group law,
$$
 1\longrightarrow \mathrm{Sha}_\Omega(\widehat B)
 \longrightarrow \mathcal F_\Omega(\rho)
 \longrightarrow (U_\Omega/W_\Omega)^\vee
 \longrightarrow 1,\qquad
 \mathrm{Sha}_\Omega(\widehat B)\simeq (Q_\Omega/U_\Omega)^\vee.
 \tag{1}
$$
The left action is free and is central twisting. No splitting is asserted. For a geometric seed all the resulting parameters are geometric, since over $K$ they are conjugate to the seed and de Rhamness descends through finite extensions.

**Spectral comparison.** Now take all places and suppress $\Omega$. Suppose a cuspidal $\pi$ on $\mathrm{PGL}_n(\mathbf A_F)$ matches $\rho$ at almost all unramified places in the [split adjoint normalization](PGL-FULL-CLOSURE.md), after fixing a coefficient identification. By strong multiplicity one and Chebotarev the groups $X$ on the two sides agree: twisting the good data by any character through $V$ tests exactly the same equality. Hence by [the norm-power and spectral calculation, §4](ABELIAN-NORM-POWER-DEFECT.md#4-the-central-quotient-and-its-cuspidal-multiplicities),
$$
 \boxed{\quad |\mathcal F(\rho)|=\frac{|Q|}{|U|}\ m_{\rm cusp,H}(\pi\circ p),
 \qquad m_{\rm cusp,H}(\pi\circ p)=|U/W|.\quad} \tag{2}
$$
In fact the quotient in (1) indexes the **left characters** carrying this right representation. It does not pick a basis of its multiplicity space. The assumed GL match is sufficient for this numerical comparison; a match at good primes is not being declared an all-place compatibility theorem.

## 2. Where the centre enters

Use translation $(g f)(x)=f(x+g)$ on $A$-indexed tuples. Over $E$ the relevant dual groups are
$$
 D=\widehat T=(\mathbf G_m)^A/\mathbf G_m,\qquad
 \widehat B=\{(f,z):z^n=\prod_{x\in A} f(x)\}/
     ((f,z)\sim (u f,u^m z)).
$$
Write $\kappa(s)=[1,s]$ for the kernel of $\widehat B\to D$. Then
$$
 \widehat H=(\mathrm{SL}_n\times\widehat B)/
     \{(sI,\kappa(s)):s^n=1\}.
$$
Thus $\kappa(s)$ acts as $s^{-1}I$. To check the convention, the augmentation lattice $I_A$ is $X_*(T)$. Passing to $B$ adjoins $\delta=(\mathbf 1-|A|e_0)/n$, as is also seen from the character $z f(0)^{-m}$ on the displayed model. Passing from $\mathrm{SL}_n\times T$ to $H$ adjoins the pair $((\mathbf 1-ne_n)/n,\delta)$ to the cocharacter lattice of its maximal torus. On the dual simply connected factor the first weight is $-e_n$ modulo constants. The pair therefore kills exactly the indicated diagonal in the two central kernels. The derived dual is split with trivial pinned action. The map $\widehat H\to D$ has kernel $\mathrm{SL}_n$.

**No hidden conjugation quotient.** For any subgroup of $A$, an invariant class $[f]\in D$ has scalar ratios $(gf)/f$ forming a character of that subgroup. Their $m$th powers are one. Thus *every* lift $[f,z]$ is invariant. The same holds for absolute or local Galois groups acting through $A$. Once projections have been made equal, a conjugator preserving the projection can be divided by an invariant lift to leave an $\mathrm{SL}_n$ conjugator. This also proves injectivity from $H^1(\mu_n)$ to $H^1(\widehat B)$ for these actions.

## 3. A cocycle and its local residue

A class in $\mathrm{Sha}_\Omega(D)$ restricts to a homomorphism on $G_K$ trivial on decomposition groups at almost all places of $K$. Chebotarev makes it trivial there, so it inflates from $A$. Shapiro for the regular tuple module, also free in orbits over each subgroup, gives
$$
 H^1(A,D)=H^2(A,E^\times)=(\bigwedge\nolimits^2 A)^\vee,\qquad
 \mathrm{Sha}_\Omega(D)=Q_\Omega^\vee .
$$
The last cohomology identification uses the alternating commutator and divisibility of $E^\times$; inflation from every $D_v$ is injective. Compare the [biquadratic calculation](norm-one-torus.md).

For $\theta\in Q_\Omega^\vee$ choose a bimultiplicative $\beta:A^2\to\mu_m$ with
$\beta(g,h)/\beta(h,g)=\theta(g\wedge h)$. In cyclic coordinates take the product of $\theta(e_i\wedge e_j)^{g_i h_j}$ for $i<j$. Set
$$
 C_g(x)=\beta(x,g),\qquad d_g=[C_g,1]\in\widehat B .
$$
The product of the entries is one: it is $\beta(\sum_{x\in A}x,g)$. This sum vanishes except when there is a unique involution. In that case choose primary cyclic coordinates; the cyclic 2-part pairs trivially with every other factor, so the product is still one. The scalar defect in $C_g(x)C_h(x+g)$ is $\beta(g,h)$, killed by the $m$th power. Therefore $d$ is an honest central cocycle lifting $\theta$.

On $D_v$ for $v\in\Omega$, $\beta$ is symmetric. Choose scalars satisfying
$a_{g+h}=a_ga_h\beta(g,h)$ there; these exist because a symmetric scalar extension splits. On each free orbit one can then solve
$$
 t(x+g)/t(x)=a_g C_g(x)
$$
by prescribing one starting value. Lift $t$ to $[t,z]$ by taking any allowed root. Its coboundary is $[a_g C_g,1]=[C_g,a_g^{-m}]$. Since $a_0=a_{mg}=1$, we have $a_g^m=\beta(g,g)^{-c}$. After removing the coboundary the central residue is the sign
$$
 q_\theta(g)=\beta(g,g)^c\in\{1,-1\}.
$$
Inversion does not affect it. This calculation applies to noncyclic ramified groups too. The sign factors through $V$, with polarization
$$
 q_\theta(g+h)/(q_\theta(g)q_\theta(h))=\theta(c(g\wedge h)).
$$
In particular it is linear on the image of each $D_v$ in $V$, not necessarily on $V$. Its value can change by a global character if a different refinement is chosen. The polarization is intrinsic.

## 4. Global exhaustion, including the kernel

Take a class in the proposed fibre. Conjugate to align its projection with the explicit representative above. Dividing by $d$ then leaves an ordinary $\mathrm{SL}_n$ representation $\tau$. It is semisimple: restriction to $G_K$ has reductive closure and the extension is finite. By §§2–3 its local requirement is precisely
$$
 \tau|_{G_{F_v}}\simeq q_\theta|_{D_v}\otimes\rho|_{G_{F_v}}
 \qquad(v\in\Omega),
$$
with characters inflated. Intertwiners can always be rescaled to determinant one.

**Necessity.** At good Frobenius elements and hence by continuity and Chebotarev on all of $G_F$,
$\mathrm{tr}\,\tau(g)=q_\theta(\bar g)\mathrm{tr}\,\rho(g)$, where $\bar g$ is the image in $V$. Expand the sign in Fourier characters of $V$. In the resulting rational virtual character identity, the irreducibles $\chi\otimes\rho$ coincide exactly on cosets modulo $X$. Clear denominators and apply Brauer–Nesbitt. The grouped coefficients must be nonnegative integers; they sum to $q_\theta(0)=1$, hence are a single point mass. This says precisely that $q_\theta|_R$ is a character: restricting the Fourier expansion to $R$ groups the coefficients along $X$. Equivalently $\theta$ kills $W_\Omega$. It also forces $\tau$ to be a unique twist up to isomorphism.

**Sufficiency.** Extend $q_\theta|_R$ to a character $\chi$ on $V$. Take $\tau=\chi\otimes\rho$. For odd $n$ the 2-part of $A$ is cyclic, so $U_\Omega=0$, the primary-coordinate construction gives $q_\theta=1$ and we choose $\chi=1$. Otherwise the determinant is unchanged. On the image of any $D_v$, $q_\theta/\chi$ is a character trivial on its intersection with $R$. By linear extension it is the restriction of a member of $X$. Thus the global self-intertwiner supplies the required local one, not just equality of traces. This proves existence and uniqueness over each allowed $\theta$.

**Kernel.** Repeat the calculation for a locally trivial $\widehat B$-cocycle. After aligning projections and dividing by $d$, the remainder is a single $\mu_n$-character. It must match $q_\theta$ locally, so Chebotarev forces it to factor through $V$ and equal $q_\theta$ globally. This is possible exactly when $\theta$ kills $U_\Omega$. Conversely this character cancels all the residues, with the same odd-$n$ convention as above. Hence projection embeds $\mathrm{Sha}_\Omega(\widehat B)$ as precisely the annihilator of $U_\Omega$. Central multiplication translates projections, proving freeness. Restriction of characters to $U_\Omega$ is onto the annihilator of $W_\Omega$ there by divisibility. This proves (1). For all places the restriction is exactly the label in the spectral count, since the signs have the same polarization as the determinant twists in the companion calculation.

**C-normalization.** The same fibre calculation holds with fixed cyclotomic coordinate in the [Buzzard–Gee C-group, Proposition 5.3.3](https://arxiv.org/pdf/1009.0785#page=32). The extra quotient identifies $((-1)^{n-1}I,-1)$ in $\mathrm{SL}_n\times\mathbf G_m$ with the identity and leaves the projection to $D$ unchanged. Its kernel over $D$ is the adjoint case's augmented dual, identified by $(S,z)\mapsto(z^{n-1}S,z^2)$ with pairs $(M,d)$ satisfying $\det M=d^{n(n-1)/2}$. Thus one runs exactly the same trace and conjugator argument with $\det\rho=\varepsilon^{n(n-1)/2}$ and $d=\varepsilon$. Nothing here recovers an arbitrary ramified Galois restriction from its Weil–Deligne representation.

## 5. One rational prime can separate the entire fibre

Take $F=\mathbf Q$. Let $K$ be the compositum of the unique cubic subfields of the cyclotomic fields of prime conductors 7 and $r$, with $r=13$ or $337$. These fields are disjoint by ramification. Then $A=C_3^2$, $m=n=3$, and every $U_\Omega$ is zero. For a concrete seed use the sign twist of the standard three-dimensional permutation summand of the splitting group of $x^4-x-1$. Modulo 2 this polynomial is irreducible (no root and not divisible by the only irreducible quadratic). Modulo 7 it has exactly one root, 3, and is squarefree; the discriminant is $-283$. Hence there are a 4-cycle and a 3-cycle, forcing $S_4$. The twist is irreducible with determinant one.

* For $r=13$, the prime 13 splits in the first cubic because $13\equiv-1\bmod 7$. But $7^4\equiv9\bmod13$, so 7 is inert in the other cubic. Total ramification in the first and the unramified degree three in the second give $D_7=A$. All other decomposition groups are cyclic. **Omitting just 7 leaves three classes; putting 7 back leaves one.** The obstruction at 7 is the nontrivial alternating commutator itself. These finite-image examples can also be distinguished there on full local Weil data.
* For $r=337$, $337\equiv1\bmod7$ and $7^{112}\equiv1\bmod337$. Both ramified primes split in the other cubic. Every decomposition group is cyclic. **All three global classes remain locally conjugate everywhere**, but the adjoint cuspidal multiplicity is one for any matching cusp.

The first example also shows why testing every individual Frobenius conjugacy class can miss exactly what a whole decomposition group detects. Every cyclic subgroup has zero exterior square. Neither example requires automorphy to distinguish the Galois classes.

## 6. Finite replication test

For $A=C_m^2$, $2\le m\le12$, run through $\beta(x,g)=\zeta_m^{k x_1g_2}$, $0\le k<m$. Enumerate subgroups as in [the companion, §5](ABELIAN-NORM-POWER-DEFECT.md#5-examples-and-checks), retaining exactly those with trivial commutator. For generators $u,w$ in that order (first-coordinate projection order $h$, vertical kernel generated by $w$), put $a_w=1$, $a_u^{h}=\beta(u,u)^{-\binom h2}$ and extend by the scalar recursion. This is consistent since $hu$ is vertical and the cross terms with $w$ vanish. If $h=1$, the normal form gives $u=0$; use $a_0=1$. In exponents modulo $2m^2$, choose the exponent of $a_u$ to be $-(h-1)m (k u_1 u_2\bmod m)$. Start $t$ at one in each coset. The product and power tests passed for 6,083 pairs $(k,g)$ across these groups, the coboundary equations for 374,641 ordered subgroup pairs and 2,239,027 orbit equations over 2,022 admissible subgroup/character choices. These check the finite calculation only. The arithmetic, duality and spectral claims require independent review.
