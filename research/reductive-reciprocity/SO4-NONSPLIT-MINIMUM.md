# The least joint image order for two irreducible orthogonal planes

This supplement uses the notation and the restriction argument of [Exact cuspidal multiplicity two for nonsplit $\mathrm{SO}_4$](SO4-NONSPLIT-MULTIPLICITY.md), abbreviated **M**. Write $D_{2m}$ for the dihedral group of order $2m$.

**Theorem.** Fix a quadratic extension $K=F(\sqrt D)$ of number fields with nontrivial character $\delta$. Consider finite-image orthogonal representations $R=R_1\oplus R_2$ of $G_F$, with both complex planes irreducible, their determinants distinct and their product $\delta$. Require the two orientations to be globally distinct and conjugate by $\mathrm{SO}_4(\mathbf C)$ on every decomposition group. Taking the cup product in $H^2(F,\mathbf F_2)$, the least possible order of the joint image is
$$
 \boxed{\begin{cases}
 16 & \delta\smile\delta=0,\\
 24 & \delta\smile\delta\ne0
 \end{cases}}.
$$
In either case the minimum is attained by a parameter giving, for each fixed rational Whittaker datum, a generic cuspidal representation of the nonsplit quasi-split $\mathrm{SO}_4$ with ordinary cuspidal and discrete multiplicities both two. The minimum concerns this two-plane class only.

## 1. Exhaustion below 24

Put $\Gamma=R(G_F)$ and use additive notation $y=\det R_1$, $x=\det R_2$ for the two sign characters, so $\delta=x+y$. A finite irreducible subgroup of $\mathrm O_2(\mathbf C)$ is dihedral $D_{2m}$ with $m\ge3$. Indeed its rotations form a cyclic group, and an element outside it is a reflection acting by inversion. A rotation image of order at most two would yield a reducible action. In particular $x,y$ are independent and $4\mid|\Gamma|$.

Neither projection is faithful. Otherwise $\Gamma$ itself would be dihedral, and every irreducible orthogonal plane of this group has the same determinant. The rotation generator must have image of order at least three, since otherwise the image is abelian. It therefore acts by a rotation and a generator inverting it acts by a reflection.

Both projections are thus proper quotients of order at least six. Below 24 the possibilities are exhausted by the table.

| Joint order | Possible orders of each projection | Kernel orders |
|---:|---:|---:|
| 12 | 6 | 2 |
| 16 | 8 | 2 |
| 20 | 10 | 2 |

The kernels intersect trivially and are central, being normal of order two. Each embeds in the center of the other image. This eliminates 12 and 20 since $D_6,D_{10}$ have trivial center. Order 18 already fails divisibility by four.

At order 16 the two kernels generate the entire scalar subgroup $\{\pm I\}^2$, which equals $N=\ker x\cap\ker y$ by cardinality. Let $J$ be a quarter-turn and $P$ a reflection in each plane. Write an element as $(J^aP^b,J^cP^d)$. Then $b=y,d=x$. The first exponent parity is a nonzero linear form on $\Gamma/N$ independent of $y$, hence $x$ or $x+y$. Replacing $P$ by $JP$ toggles these choices. The same argument applies to the second plane. In normalized coordinates the group is necessarily
$$
 \Gamma_{16}=\{(a,b,c,d):a\bmod 2=d,\ c\bmod2=b\}.
$$
Each pair of unnormalized parity choices defines a subgroup of order sixteen, by the dihedral law. The four resulting marked subgroups agree up to changes of reflections.

## 2. The obstruction and the full local test

In a single plane write $a=p+2u$ with $p,u$ bits. The law $a(gh)=a(g)+(-1)^{b(g)}a(h)\bmod4$ gives
$$
 \partial u=(p+b)\smile p,\qquad
 \partial u(g,h)=u(g)+u(h)+u(gh).
$$
Changing $P$ to $J^kP$ replaces $p$ by $p+(k\bmod2)b$. For odd $k$ the two cup factors interchange, changing the cocycle by $\partial(pb)$ for the pointwise product $pb$. Inverting $J$ preserves $p$. Thus every choice gives the same obstruction classes. In normalized coordinates they are
$$
 \delta\smile x,\qquad \delta\smile y.
$$
For fixed independent $x,y$ both must vanish on $G_F$ in cohomology. Conversely solutions of the two continuous cochain equations give a lift via the displayed multiplication law. Every such lift is onto because lifts of the two coordinate vectors square to $(-I,I)$ and $(I,-I)$. Adding the obstructions gives the necessary condition $\delta\smile\delta=0$. Sufficiency of this single condition will use freedom to choose $x$. As a check, $a+c+2ac\bmod4$ is a homomorphism lifting $\delta$ on $\Gamma_{16}$.

Let $M/F$ be the biquadratic extension of $x,y$. A local subgroup mapping onto $\operatorname{Gal}(M/F)$ is all of $\Gamma_{16}$ by the same squares. Its orthogonal centralizer consists of the independent scalar signs by Schur's lemma, hence has no improper isometry. If its image is cyclic, the kernel acts by scalars on both planes. A nontrivial generator reflects in at least one plane, so that reflection, extended by the identity on the other plane, centralizes the full local image. For trivial quotient image any such reflection works. The two orientations are properly conjugate on a subgroup exactly when its orthogonal centralizer contains an improper isometry, by composing conjugators. Thus local orientation coincidence is equivalent to local cyclicity of $M/F$.

## 3. Arithmetic attainment

Suppose $\delta\smile\delta=0$. The norm criterion for the quaternion symbol $(D,D)$ gives $u\in K^\times$ with $N_{K/F}u=D$. The field $T=K(\sqrt u)$ is cyclic quartic over $F$. Indeed $u$ cannot be square by its norm, and the lift of conjugation taking $\sqrt u$ to $\sqrt D/\sqrt u$ squares to the sign change. Choose a quartic character $\rho$ cutting out $T$, so $\rho^2=\delta$ and $\rho_K=\chi_u$, with $\chi_z$ denoting the quadratic Kummer character of $z$.

Choose a narrow ray modulus of $K$ with sufficiently high powers at all dyadic places and places over primes ramified in $K/F$, so that elements congruent to one there are local squares. By Chebotarev choose an odd prime $q$ of $F$ away from the modulus splitting completely in the Galois closure over $F$ of that ray class field. A prime above $q$ in $K$ is generated by a totally positive $a$ congruent to one modulo the finite modulus. Set
$$
 A=N_{K/F}a,\qquad x=\chi_A,\qquad y=x\delta,\qquad M=K(\sqrt A).
$$
We now multiply characters. The valuation of $A$ at $q$ is one, so $x,\delta$ are independent. At the old places $A$ is locally square, at $q$ the extension $K/F$ splits, and elsewhere at finite places $M/F$ is unramified. Thus $M/F$ is locally cyclic everywhere.

Take
$$
 \lambda_1=\chi_a,\qquad
 \lambda_2=\chi_{u/a}=\lambda_1\rho_K,\qquad
 R_i=\operatorname{Ind}_{K/F}\lambda_i .
$$
By compatibility of transfer with Kummer norms, the diagonal restrictions to $C_F$ are $x,y$ respectively. Their determinants are $y,x$. Each inducing character times its conjugate is $x_K\ne1$, giving two irreducible signed-permutation planes. With $P$ the swap matrix the permutation characters are $a_{\rm exp}+b$ and $c_{\rm exp}+d$ modulo two, both $\delta$. Here the subscripts distinguish exponents from the chosen field element. This gives exactly the normalized parity relations. The joint image surjects onto the two independent determinant bits, so the squares argument proves it is $\Gamma_{16}$. Section 2 proves the local and global orientation assertions.

For $\delta\smile\delta\ne0$ the exclusion below 24 and the cubic construction in the appendix of **M** give the required minimum and its automorphic realization.

## 4. Multiplicity at order 16

Here the character ratio in **M** §6 is quadratic. We give the changes to the restriction argument explicitly. Let $K_1,K_2$ correspond to $y,x$. The rotation characters $\mu_i$ of the two dihedral planes are quartic, restrict trivially to $C_F$ by the induction determinant formula, and satisfy $\mu_{i,M}=\lambda_{i,M}$ since $G_M$ acts by scalars. Both planes give orthogonal cuspidal blocks by [Henniart, Théorèmes 1–6](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5) and **M** §5.

As in **M** §6 choose $\theta_i/\theta_i^{\gamma_i}=\mu_i$ on $C_{K_i}$, put $b_0=\prod_i\theta_i|_{C_F}$, choose $\alpha|_{C_F}=b_0^{-1}$ on $C_K$, and set
$$
 \zeta=\theta_{1,M}\theta_{2,M}\alpha_M,\qquad
 \tau=\operatorname{AI}_{M/K}\zeta,\qquad \tau'=\tau\otimes\lambda_1.
$$
For the nontrivial $s$ over $K$,
$$
 \nu=\zeta/\zeta^s=\lambda_{1,M}\lambda_{2,M}=\rho_M .
$$
This is nontrivial quadratic because the cyclic quartic field $T$ differs from the biquadratic $M$. Thus both lifts are cuspidal. They have the same central character $(xb_0)_K\alpha^2$, trivial on $C_F$. In particular their restrictions agree on the full center of $H=\{g\in\operatorname{Res}_{K/F}\mathrm{GL}_2:\det g\in\mathbf G_m\}$. The positive Asai calculation in **M** §6.2 gives $R$ and $xR$ on the same tensor space. Conjugation by $P\oplus J$ gives this twist and is improper.

**Automorphic self-twists.** On base change to $M$ a self-twist fixes the two inducing characters or interchanges them, so its base change is $1$ or $\nu$. Conversely each possibility works, since $\nu=\nu^{-1}$. The kernel of base change on characters for $M/K$ is $\{1,x_K\}$. Hence
$$
 \mathcal S=\{1,x_K,\rho_K,x_K\rho_K\},
 \qquad \mathcal S|_{C_F}=\{1,\delta\}.
$$
Indeed $\rho_K|_{C_F}=\rho^2=\delta$. Exactly two automorphic self-twists kill $C_F$. Characters carrying $\tau$ to $\tau'$ restrict to $x$ or $y$ when they are Hecke characters. Neither is trivial. These restrictions distinguish twisting classes, while the central characters of the two lifts coincide.

**Local comparison.** Choose a quadratic or trivial local self-twist $\xi_v$ of $\tau_v$ restricting to $x_v$ as follows. Local cyclicity makes these rows exhaustive.

| Condition | $\xi_v$ |
|---|---|
| $x_v=1$ | $1$ |
| $x_v\ne1$, $K_v$ a field | $\rho_{K,v}$, since then $x_v=\delta_v$ |
| $x_v\ne1$, $K_v=F_v^2$ | $(x_v,1)$ |

In the last row $M_v=E_v^2$ with $E_v/F_v$ the field of $x_v$. Each separate local $\mathrm{GL}_2$ factor is induced from $E_v$ and has self-twist $x_v$, including when its inducing character is invariant. In the first row no assertion of uniqueness of the local self-twist is needed. These choices are unramified almost everywhere. Thus $\eta=\lambda_1\prod_v\xi_v$ is an adelic quadratic character trivial on $\mathbf A_F^\times$ and $\tau\eta\simeq\tau'$. It cannot be Hecke by the preceding calculation.

**Exact count.** The central intersection identity and Fourier formula (3)–(4) of **M** §8 apply with exactly two automorphic self-twists trivial on $C_F$. They give bounded restriction on both summands and orthogonal restriction images. The common Whittaker integral selects the same abstract generic constituent $\pi_0$ in both, as in §8.3. The diagonal scalar character is trivial, so the occurrence descends through $H/\mathbf G_m$.

For clarity put $\mathcal D=(\mathbf A_K^\times/(\mathbf A_F^\times\mathbf A_K^{\times2}))^\wedge$. Let $X$ be its Hecke characters, $X_{\rm loc}$ its self-twists of $\tau$, and $Y$ its twists giving cuspidal automorphic representations. Here $X_{\rm loc}$ may include non-Hecke characters. The inclusion of $H$ is injective, the groups are quasi-split with equal derived groups, and both representations are generic cuspidal. By [Labesse–Schwermer, Theorem 5.4.1](https://arxiv.org/pdf/1812.03033#page=13) and upstairs multiplicity one, we must count $Y/(X_{\rm loc}X)$.

For $\eta'\in Y$, the adjoint classes of $\tau\eta'$ and $\tau$ agree almost everywhere. By [Ramakrishnan, Theorem 4.1.2](https://arxiv.org/pdf/math/0007203#page=46), $\tau\eta'\simeq\tau\beta$ for a Hecke character $\beta$, quadratic or trivial by equality of central characters. Equivalently the dihedral proof of **M** §9 applies, since the unordered ratio pair is now $\{\nu,\nu\}$. This description makes $Y$ a group.

The good-place Asai classes agree because $\eta'$ kills the base idèles. Consequently $d=\beta|_{C_F}$ satisfies $dR\simeq R$ by Chebotarev. It fixes each plane since twisting preserves their distinct determinants. Each plane's quadratic self-twists factor through its $D_8$ image and are exactly the four characters of its abelianization, since $D_8$ has just one irreducible of dimension two. Both sets are $\{1,x,y,\delta\}$.

The assignment $\eta'\mapsto d\bmod\{1,\delta\}$ is independent of the choice of $\beta$ by the calculation of $\mathcal S$. Its kernel is exactly $X_{\rm loc}X$. Indeed when $d$ is $1$ or $\delta$, multiply $\beta$ by a member of $\mathcal S$ to make its restriction trivial. The resulting Hecke character lies in $X$, and its quotient with $\eta'$ lies in $X_{\rm loc}$. The converse is immediate. The class of $\eta$ maps to the nontrivial coset. Thus the quotient has order two. As in **M** §10.1, bounded archimedean parameters and [Wallach, Theorem 4.3](https://mathweb.ucsd.edu/~nwallach/tempered-cuspidal.pdf#page=8) exclude residual occurrences. This proves $m_{\rm cusp}(\pi_0)=m_{\rm disc}(\pi_0)=2$ without an endoscopic multiplicity formula.

## 5. A rational example and the finite certificate

Take $K=\mathbf Q(t)$ with $t^2=17$, $u=17+4t$ and $a=4+t$. Then $Nu=17$, $Na=-1$, $u/a=t$. The determinants are $\chi_{-17},\chi_{-1}$ and $M=\mathbf Q(t,i)$. It is locally cyclic since $17$ is square at $2$, $-1$ is square at $17$, and elsewhere at finite places $M$ is unramified. At infinity the quotient is cyclic. These direct checks suffice in place of the auxiliary prime construction.

The separate Lean file `SO4Order16.lean` imports the finite model of **M** and checks reflection changes, the arbitrary and normalized carry equations, the quartic lift and the central squares. With the earlier patch installed, place the file at the root of the Lean package and run

```sh
lake --no-cache build ReductiveReciprocity.SO4Nonsplit
lake --no-cache env lean SO4Order16.lean
```

All five declarations report no axioms on Lean 4.19.0. These checks concern the finite identities. The classification, cohomological interpretation, arithmetic and multiplicity argument are mathematical proofs.
