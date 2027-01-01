# A referee test for compact line lifts in every rank at least three

## The residue as an actual automorphic subspace

**Decision.** The principal conclusion of [Compact Wu Extension, §§1–8](https://github.com/jawest/langlands-atg/blob/05eed0749d3931160a371d36d75d07feba0ca440/research/reductive-reciprocity/FIELD-CUT-COMPACT-WU-EXTENSION.md) survives, with the analytic inputs specified below. The most important clarification is the passage from the abstract coherent quotient to an identity of **images in the space of automorphic functions**. I give a proof using the first-term identity on complementary spaces and a nonzero vector for each summand. This avoids extrapolating a pullback calculation with an auxiliary rank to rank zero. A second clarification is that one can compare the two oscillator models on the first target factor alone, before selecting any source character. The Euler calculation also yields a weaker sufficient hypothesis on inert data.

## 1. Exact scope

Let $E/F$ be CM over a totally real number field, $H$ an $n$-dimensional Hermitian space definite at every real place, $n\ge3$, and $G=U(H)$. Let $c$ be the involution, $q(x)=x/x^c$, $\omega=\omega_{E/F}$ and $\nu=|\cdot|_E$. Use unitary Hecke characters $\lambda,\beta$ of $E$ restricting to $\omega,\omega^{n-1}$ respectively. Prescribe the cofinite unramified standard base changes
$$
              \lambda\nu^{(n-2)/2-j}\quad(0\le j\le n-2),
                    \qquad \beta.                                      \tag{1}
$$
These are multisets, with the first projection used at split places. The norm relation makes both characters conjugate-inverse. Fix a CM type, a trace-zero $\delta$ positive imaginary there, and a global additive character with real components $e^{-2\pi i x}$. Use [Ichino, §§2.1–2.2 and 4.1](https://arxiv.org/pdf/2008.06174v2#page=4), including full trace, skew line $W_a=\langle\delta a\rangle$, target $H$, splitting characters $(\chi_V,\chi_W)=(\lambda^n,\lambda)$, and oscillator **quotient** $\rho\boxtimes\pi$. Define
$$
                       \rho\circ q=\beta\lambda^{n-1}.
$$
This is a unique automorphic character of the norm-one torus by Hilbert 90, since the right side kills base idèles. The idèlic surjection uses unit lifts at unramified good places.

Let $N,B$ be the local angular exponents of $\lambda,\beta$ in powers of $z/|z|$, $d=N-B$ and $\epsilon$ the sign of the definite form. If $|d|<n$ anywhere there is no occurrence. Otherwise at infinity take the sorted list $((N+n-2)/2-j)_{0\le j\le n-2}$ together with $B/2$, in decreasing order, less the half-sum of positive roots. At split places take the GL Langlands quotient for (1). At nonsplit finite places take the actual lift of $\rho_v$ from a line of sign $t_v=\omega_v(a_v)$, with almost all signs positive. The exact multiplicity is
$$
 \mathbf1\left\{\prod_{v<\infty,\ {\rm nonsplit}}t_v
             =\prod_{v\mid\infty}(-\epsilon_v\,\mathrm{sgn}d_v)\right\}. \tag{2}
$$
These exhaust the indicated support. This is a theorem on the cited Siegel–Weil, local theta and convergent inner product results. It uses no endoscopic packet identification. Neither finite-level dimensions nor general inner-form LLC follow.

## 2. The pole and its direction

The partial standard function twisted by $\lambda^{-1}$ has factors $L_E^D(s,\beta/\lambda)$ and $\zeta_E^D(s+(n-2)/2-j)$. At $s=n/2$ the final zeta has a simple pole and all other arguments are strictly beyond one. With the other twist the extremal factor is $L_E^D(1,\lambda^2)$, with no pole since its real angular exponents are nonzero. In [Wu, §2, Theorem 2.3(1), pp. 7–9](https://arxiv.org/pdf/2104.11954v2#page=9) ([journal](https://doi.org/10.2140/pjm.2022.317.207)), the corrected convention is standard base change times $\chi^{-1}$, with $\chi=\lambda$, $\epsilon_\chi=1$ and $k=0$. This gives lowest occurrence at most one and parity forces one. The correction immediately preceding the theorem restores a determinant character and removes an extraneous unit from a bound. Wu uses conjugated theta kernels. We will not infer nonvanishing on an orthogonal second embedding from an abstract isomorphism or apply an untwisted double lift.

Write $X=\delta H$, $\mathcal D=U(X\oplus-X)$, with Siegel parabolic stabilizing the diagonal. Let $F_s$ be a normalized section induced by $\lambda(\det)\nu^s$ on that diagonal, $s_*=(n-1)/2$. Fix **any given** closed irreducible automorphic copy with (1) and a smooth, compact-finite unit pure tensor $f$ therein. The quotient $[G]$ is compact by anisotropy, and all its automorphic spectrum is cuspidal. Consider
$$
 \int_{[G]^2} E((g_1,g_2),s,F_s)
        \overline{f(g_1)}f(g_2)\lambda^{-1}(\det g_2)\,dg_1dg_2.          \tag{3}
$$
Every rational maximal isotropic space is a graph, because both coordinate projections have zero kernel by anisotropy. The stabilizer is the diagonal $G$. Its parabolic modulus is one and its section factor is $\lambda(\det x)$. Thus unfolding for large real part, with $g_1=xg,g_2=x$, gives
$$
             \int_{G(\mathbb A)}F_s((g,1))\,\overline{C_f(g)}\,dg,
 \qquad C_f(g)=\int_{[G]} f(xg)\overline{f(x)}\,dx.                       \tag{4}
$$
Without the inverse determinant in (3) a character of $x$ remains. On norm-one elements the restriction of $\lambda$ need not be trivial. Formula (4) factors since the chosen embedding is isometric and the vector decomposable. No uniqueness of automorphic embedding is used.

For each excluded finite place the graph orbit is open. Prescribe the indicator of a compact open subgroup fixing the local vector in the graph trivialization. Extension by zero is smooth since this support is compact inside the open orbit. In compact picture the resulting sections depend holomorphically on $s$ with a common open stabilizer, by local constancy of the valuation on compact pieces. This includes ramified dyadic places. At infinity all flags are graphs and $G\times G$ is a maximal compact of the double. The local function $C_f$ on the graph gives a compact-finite section with integral of $|C_f|^2$ positive. These sections are holomorphic combinations of flat sections near $s_*$. Compact periods commute with Laurent coefficients by meromorphic continuation of the Eisenstein series in smooth automorphic forms.

## 3. Uniform good-place estimates

Here is a check independent of the exact unramified doubling denominator. For comparison see [Jiang–Wu, proof of Lemma 2.4, the case $a=0$](https://arxiv.org/pdf/1409.0767#page=12). Use hyperspecial volume one, unit spherical coefficient, $Q$ the base residue size, $\sigma=\Re s\ge s_*-1/20$. Constants below are uniform at good places for fixed $n$. We omit all dyadic and ramified places in this calculation.

At a split place put $g=\mathrm{diag}(\varpi^{a_i})$, $l=\sum|a_i|$. The first and second projections on the diagonal Levi give the same character on the two GL blocks because inverse transpose cancels conjugate inversion. Their product is $\lambda_1(\det g)$. The ratio of determinant moduli on each graph plane is $|\varpi^{a_i}|/\max(1,|\varpi^{a_i}|)^2$. Hence
$$
                    F_s((g,1))=\lambda_1(\det g)Q^{-(s+n/2)l}.
$$
The two length-one integrals of $C_f$ before the section factor are $Q^{(n-1)/2}\sum z_i^{\pm1}$ for the normalized Satake entries. Indeed index-one sublattices have one triangular pivot with cell sizes $Q^j$, $0\le j<n$, and normalization by the Borel half modulus makes the coefficients $Q^{(n-1)/2}$. In (4) conjugation cancels the extremal $\lambda_1$ in each direction. With $u=s-(n-3)/2$ the sum is
$$
                   2Q^{-u}+O(Q^{-\Re u-1/2}).
$$
The smallest gap is $1/2$ at $n=3$. The two terms correspond to two primes of $E$.

The volume bound is $O_n(Q^{\sum_{i<j}|a_i-a_j|})\le O_n(Q^{(n-1)l})$ by the entry congruences in $K\cap gKg^{-1}$ and the bounded inverse density of invertible matrices. The number of shapes is polynomial in $l$. Thus $l\ge3$ costs $O_n(Q^{-27/20})$ by unitarity. At $l=2$ only the shapes $(2,0,\ldots)$ and $(1,0,\ldots,-1)$ and their inverses attain the bound. For these, realize the spherical coefficient in normalized induction from $\lambda_1\circ\det$ and $\beta_1$ on the $(n-1,1)$ Levi. Its spherical vector has the required Hecke eigencharacter and normalized bi-invariant coefficients are determined by it, even if using an ambient induction. In the compact model the absolute bound is
$$
             |\det g|^{1/2}\mathbf E\|xg\|^{-n/2}
$$
for a uniform primitive row. Indeed the bottom scalar has modulus $\|xg\|$ and the parabolic half modulus is the displayed integrand. In the first shape the norm thresholds $Q^{-1},Q^{-2}$ have probabilities $O(Q^{-(n-1)}),O(Q^{-2(n-1)})$, with prefactor $Q^{-1}$. In the second, the thresholds $1,Q^{-1}$ cost $O(Q^{-1}),O(Q^{-n})$, the latter requiring two powers of divisibility in the expanding coordinate and one in each neutral coordinate. Both bounds are $O(Q^{-1})$. Omitting this step leaves a nonsummable estimate at length two.

At an inert place let $l=\sum_i a_i$ for dominant nonnegative Witt exponents. The graph section has absolute value $Q^{-(2\sigma+n)l}$ since the contracting and expanding coordinates give index $Q^{2a_i}$ per Witt pair in the projected lattice. The volume is
$$
       O_n(Q^{2\sum_i(n+1-2i)a_i})\le O_n(Q^{2(n-1)l}).
$$
Indeed $e_i\pm e_j$ have root dimensions two, $2e_i$ dimension one and, in odd rank, $e_i$ dimension two. In the hyperspecial intersection the first congruence for roots with positive pairing costs the index of the finite parabolic, bounded by a constant times $Q$ to the sum of those dimensions by Bruhat cells. The remaining layers cost one residue factor per root coordinate per further congruence by triangular root coordinates. Thus $l\ge2$ costs $O_n(Q^{-9/5})$. The isolated $l=1$ coefficient needs decay.

Take first normalized line exponent $-(n-2)/2$ in extension units. The remaining spherical function in dimension $m=n-2$ is bounded by one. Indeed its torus real exponents may be chosen $\max((m-2i)/2,0)$, bounded by $(m+1-2i)/2$, the Borel half modulus in these units. The resulting vector lies in the box spanned by independent sign changes of the latter. After absolute values in the spherical integral, Hölder bounds by the interpolated integrals at the vertices, all one by Weyl symmetry of the trivial spherical character. This includes $m=1$. The first parabolic half modulus contributes $(n-1)/2$, leaving $1/2$ in extension units. Thus the bound is $\mathbf E\|xg\|^{-1}$ in base units on primitive isotropic bottom rows.

Reduction gives uniform isotropic lines by transitivity and smooth reduction. Their number in dimension $m$ is
$$
             h_m=\frac{(Q^m-(-1)^m)(Q^{m-1}-(-1)^{m-1})}{Q^2-1}.
$$
This follows by summing additive characters of the diagonal norm form, each nontrivial one-coordinate sum being $-Q$. Norm at most one requires reduction in the perpendicular hyperplane with $1+Q^2h_{n-2}$ lines, and norm at most $Q^{-1}$ requires the contracting line. Consequently the bound is at most
$$
                Q^{-1}+(1+Q^2h_{n-2})/h_n+Q/h_n=O_n(Q^{-1}).
$$
At $n=3$ the cone has just its vertex. The extension absolute value and this small-rank endpoint both matter.

Dividing by $\zeta_E^D(u)$ now leaves a normally convergent product of holomorphic factors $1+O_n(Q^{-1-\varepsilon})$ for some $\varepsilon>0$ in this half-plane. Inert zeta terms already have squared residue size. Enlarge $D$ and prescribe the omitted sections as above so no factor vanishes near $s_*$. Equality starting in absolute convergence proves the simple pole of (3) on the prescribed copy.

**A weaker pole test.** Retain the split long string but allow an arbitrary unitary singleton at each good split place. At inert places one only needs the spherical coefficients $c_v$ at the first Witt translation to satisfy
$$
                  \sum_v Q_v^{-1+\eta}|c_v|<\infty
$$
for some $\eta>0$. Shrink the strip to width less than $\min(1/20,\eta/2)$. The same proof works. In particular an arbitrary unitary bound alone does not prove this by absolute estimates. At split places the singleton is forced by the central character $\Omega$ to be the first component of $(\Omega\circ q)\lambda^{1-n}$, whose base restriction is $\omega^{n-1}$. The extraction below then forces the full cofinite support. This supplies a sufficient extension without prescribing inert Satake multisets.

## 4. Closing the residue-image argument

[Jiang–Wu, Corollary 4.3 and (4.2), p. 22](https://arxiv.org/pdf/1409.0767#page=22) distinguish factorization from an equality of functions. The discussion of (4.2) returns to a maximal pole of a separate series and the application uses a sufficiently large auxiliary index. Rather than assume all its context applies with index zero, use the following direct argument. In particular, the proof does not require a surjectivity assertion about the sections constructed by a pullback.

Write GQT for [Gan–Qiu–Takeda, *Inventiones* 198, §§5–7](https://arxiv.org/pdf/1207.4709#page=24). Their split doubled space has dimension $2n$, $d(n)=n$, $\epsilon_0=0$, $\chi=\lambda$. The positive Siegel point is $s_{m,n}=(m-n)/2$ with $m=2n-1$, $m'=1$. The character restriction is correct for both odd dimensions. The excluded split local middle point $m=n$ in Proposition 5.1 does not arise.

1. [Propositions 6.1 and 6.2(i), pp. 28–29](https://arxiv.org/pdf/1207.4709#page=28) give at most a simple pole and describe its image as the direct sum of $R_n(Y)$ over coherent collections of complementary lines. Here $R_n(Y)$ is the restricted product of the maximal invariant quotients of the oscillator by the local line groups, as in §§5.4 and 6.2–6.3. For a line these are irreducible. At finite places this follows from Proposition 5.2(i) at the negative point, including the unique split space with no second term. At real places use compact line projection and Howe duality in the oscillator, or the compact-source Fock model. Distinct line classes give inequivalent products. At a differing nonsplit finite place use the frequency test of §6 below on the doubled target, with the same fixed splitting. At a real place the same distinction follows by restricting the Siegel unipotent spectral measure to rank-one Hermitian matrices of opposite sign. Explicitly, in the Schrödinger space on $Y^n$ the spectral map is $x\mapsto a x x^*$ up to a common scalar. Averaging over the circle retains nonzero radial functions away from zero, with spectral support of just that sign. A global line is determined by its local classes.
2. For any such $Y$ take the **global** space $V_r=Y\oplus\mathbb H^{n-1}$, $r=n-1,r'=0$, with $\mathbb H$ a hyperbolic plane. [GQT Theorem 7.3(i), p. 34](https://arxiv.org/pdf/1207.4709#page=34) explicitly allows $r'=0$ and gives the identity of functions
$$
 A^{n,r}_{-1}(\phi)
      =\kappa_{r,0}\,B^{n,0}_0\big(\mathrm{Ik}_{n,r}(\mathrm{pr}_{K_{H_r}}\phi)\big).
$$
Here $\kappa_{r,0}\ne0$, the left side is the residue on a Siegel–Weil section and the right side uses the ordinary anisotropic line integral up to nonzero measure normalization. It is the **zeroth** coefficient on the small side. The anisotropic interpretation is also given in [§7.1](https://arxiv.org/pdf/1207.4709#page=33). Applying this formula only to one fixed large space would not address all possible lines.
3. The displayed right side is nonzero for some data for each $Y$. Choose nonnegative lattice indicators positive at zero at finite places and positive oscillator Gaussians at infinity in compatible compact coordinates. The latter are compact-finite vacuum vectors, using the positive majorant of the orthogonal positive and negative coordinates. By [GQT §§2.7–2.8, pp. 11–13](https://arxiv.org/pdf/1207.4709#page=12), the $H_r$ action in this model is ordinary change of variables, with **no** character factor. Compact averaging preserves nonnegativity and positivity at zero. The Ikeda map restricts in one isotropic variable and Fourier transforms the other at zero, so its value at zero is a positive integral and the resulting function remains nonnegative. With standard lattices and measures all but finitely many local zero values are one. At the identity of the double the zero rational vector by itself gives a strictly positive contribution to the convergent integral.
4. For fixed $Y$ the full line integral map into automorphic functions factors through $R_n(Y)$ by invariance under the adelic line group and is equivariant for the double. In compact-finite smooth vectors its nonzero image is irreducible. Step 3 exhibits an actual vector in the intersection with the residue image, so the entire image lies there. By step 1 it exhausts the unique summand of that type. Running over $Y$ proves that the entire residue image is the sum of the actual integral images. Equivalently one may work in the smooth completions and take closures for pairing against compact periods.

This proves the precise inclusion needed in (3). An abstract isomorphism of two multiplicity-free modules without step 3 would not suffice. Two diagonal copies in $U\oplus U$ illustrate the problem even when $U$ is irreducible.

## 5. Extraction without a hidden choice of embedding

The nonzero residue of (3) now uses some coherent line integral. Change from the Siegel polarization to the direct sum polarization by rational Fourier transforms. Poisson summation identifies the theta distributions up to a harmless nonzero normalization. On the direct sum, products of test functions give products of kernels times the splitting characters. Finite sums of products are dense, and the theta series is continuous in Schwartz data uniformly on compact sets of representatives, by the usual rapid decay bound on a rational lattice. Thus a product can be chosen with nonzero period.

A useful simplification is to fix the line variable and the second factor before comparing models. Nonzero integral implies that for some fixed line variable the pairing in $g_1$ against $\bar f$ is nonzero. The other actions commute and can be absorbed into Schwartz data for this step. As a rational symplectic $G$-space the first summand is the underlying $F$-space of $H$ with its standard action, tensoring with one line. Its invariant alternating forms are scalar multiples of the trace pairing with $\delta H$. Indeed after extension to $E$ the representation is standard plus dual, with only the cross pairing invariant and a unique alternating combination up to scalar. Thus a common rational scaling, including a possible negative sign or half trace, amounts to using some $W_a$ over $F$. This compares the **first** action, without guessing the dual representation on the second.

Two adelic splittings on that same action differ by a character trivial on rational points by the global splitting and rational theta distribution. It factors through determinant. Here is a global proof requiring no generation theorem at a bad finite place. At infinity the compact connected semisimple special unitary groups are perfect. At one split finite place the special group is $\mathrm{SL}_n$, perfect by elementary matrices. Apply [strong approximation, Rapinchuk Theorem 2.3, p. 12](https://archive.birs.ca/files/2013/13w5019/files/Rapinchuk-StrongApproximation.pdf#page=12) away from these places to the absolutely almost simple simply connected $SU(H)$, noncompact at the split place. Rational triviality and continuity now kill the entire special adelic subgroup. A rational diagonal section of determinant gives the asserted automorphic torus character.

We can therefore pair $f$ nontrivially with a determinant twist $\tau$ of a kernel in Ichino's convention. Fourier expansion on the compact norm-one quotient, now in this model, gives a nonzero projection from the twist of a forward image of some automorphic $\rho'$. This is equivalent to integrating against $\overline{\rho'}$ in the quotient convention. Nonzero projection between irreducible subspaces implies equivalence, not yet equality of the subspaces.

By [Ichino, §8.1.3, Lemma 8.4, p. 36](https://arxiv.org/pdf/2008.06174v2#page=36) the first projection at a split place has singleton $(\rho'\circ q)\lambda^{1-n}$ and string $\lambda[n-1]$, both multiplied by $\tau\circ q$. The lemma allows repetitions of the unitary characters. The unique positive extreme of size $Q^{(n-2)/2}$ forces $\tau\circ q=1$ at almost all split places. Removing the string with multiplicity then forces $\rho'\circ q=\beta\lambda^{n-1}$ there. A unitary Hecke character of $E$ trivial there is globally trivial. Its partial $L$-function differs from partial zeta by an Euler product holomorphic and nonvanishing near one, since inert norms are squared. The Hecke pole criterion proves the claim, and idèlic Hilbert 90 removes both ambiguities.

## 6. Local tests and the forward direction

**Real sign.** In [Ichino, Lemma 7.10, pp. 30–31](https://arxiv.org/pdf/2008.06174v2#page=30), the skew signature counts positive $i$ entries first and the additive character is negative as in §4.1. Put $(p,q)$ the signature of the skew line, $(r,s)$ that of $H$, $m_0=nN,n_0=N$, $t=\mathrm{sgn}a$. Only one family of symmetric powers occurs for two definite spaces. There is no polynomial contraction between opposite coordinates. The source weight and target common offset are
$$
       \frac{nN}{2}+t\epsilon(n/2+j),\qquad (N+t\epsilon)/2.
$$
For $t\epsilon=+1$ add $j$ to the first target entry, otherwise subtract $j$ from the last. The required source weight is $(B+(n-1)N)/2$, since $q$ doubles angles. Hence $t=-\epsilon\mathrm{sgn}d$ and $j=(|d|-n)/2\ge0$. Parity makes this integral. Sorting (1) at infinity gives exactly these two highest weights. Equality $|d|=n$ means degree zero. A collision excludes occurrence. Flipping both definite signatures preserves the offset, while flipping just one reverses the allowed source direction.

**Nonsplit finite places.** A Hermitian space of dimension at least three over a quadratic extension of a $p$-adic field has a hyperbolic plane, by dimension and determinant classification ([Ichino §2.1](https://arxiv.org/pdf/2008.06174v2#page=4), compare the plane plus the required complement). The mixed model is $\mathcal S(E_v)\otimes\mathcal S_0$. Calibrate the central shear of the line parabolic at $a=x=1$. At $x$ the multiplier is $\psi_v(z a x\bar x)$ by the quadratic shear formula, with the same constant absorbed in $z$ for all $a$. A dual coordinate using $a^{-1}$ instead has the same norm class since $a^2$ is a norm. The argument takes place over the field, including above 2. It never divides by two in the residue ring.

For nonzero frequency $b$, the twisted coinvariants restrict to $aN(x)=b$. Restriction is onto by local constancy and compactness. A function vanishing there has compact support away from the fibre, partitioned into finitely many clopen pieces on each of which some twisted shear difference is an invertible constant. This proves the kernel assertion. On a nonempty fibre the compact line torus acts freely transitively, and the regular representation tensored diagonally with a nonzero smooth space contains every character by untwisting the action on functions. Character projection commutes with these coinvariants. The projected big lift is unitary on its smooth vectors and of finite length. It is semisimple by taking orthogonal complements, since closure adds no vectors on any finite-dimensional compact-open fixed space. [Gan–Takeda, introduction and Theorem 1.2](https://arxiv.org/pdf/1407.1995#page=2) apply in arbitrary residual characteristic, hence this lift is irreducible. The nonzero frequencies of the actual lift are exactly $aN(E_v^\times)$. Both choices exist and are distinct, even at Witt index one. This distinguishes the two within the family, without characterizing arbitrary representations by their frequencies.

**Good inert support.** In [Atobe–Gan, Lemma 5.1](https://arxiv.org/pdf/1602.01299#page=15) take the Jacquet module on the target of current dimension $m$, plane size one, opposite dimension one. Only the zero-isotropic stratum survives. Its GL factor is $\lambda\nu^{(2-m)/2}$. The splittings stay fixed in the smaller pair. For a spherical output the minimal Jacquet module is nonzero and has unramified support by spherical principal series theory. Iteration recovers the pairs with exponents $\pm(m-2)/2$ down to $m=3$ or 2. At 2 the exponent is **zero**, not a strictly positive Langlands step. The odd residual unramified line is trivial. For even $n$, $\beta$ and $\lambda$ are both unramified with value $-1$ on a base uniformizer, giving the two equal middle entries. This proves (1) almost everywhere for forward images. A global line with prescribed real signs exists by approximation and supplies the positive-sign spherical reference almost everywhere. Two spherical choices at the same good hyperspecial would have identical Satake data, contradicting disjoint frequencies.

**Forward nonvanishing.** [Ichino, §8.2, pp. 36–37](https://arxiv.org/pdf/2008.06174v2#page=36) takes both spaces globally anisotropic, larger target, everywhere tempered source and partial standard value holomorphic and nonzero at $(m-n_{\rm source}+1)/2$. Here the source has dimension one. The convergent quotient is
$$
               L_E^D(n/2,\beta/\lambda)/L_F^D(n,\omega^n).
$$
Both arguments exceed one. Local matrix coefficient integrals are nonzero by compact character projection at nonsplit places and infinity for the allowed source weights. At a split finite place use dilation on $F_v^n$ with the characteristic function of $(1+\mathfrak p^j)\times(\mathfrak p^j)^{n-1}$ on both sides. Its support meets its scalar translate precisely for scalars in $1+\mathfrak p^j$, where the unitary factors are trivial for large $j$ and the modulus is one. The integral is positive. The same argument applies to any $\rho'$ with its own standard character. Ichino's irreducibility assertion for a nonzero forward image applies to the whole span. Section 8.3 is unnecessary.

## 7. Multiplicity, coherence and independent controls

The local norm classes come from one $a\in F^\times$ precisely when their signs multiply to one. Indeed prescribe the invariants $0,1/2$ of the cyclic algebra at nonsplit places and zero elsewhere. Brauer reciprocity gives a global class, killed by extension to $E$ by the local degree rule. The relative cyclic Brauer group is $F^\times/N E^\times$, giving existence and uniqueness up to isometry. See [Milne, *Class Field Theory*, Ch. VIII, fundamental exact sequence](https://www.jmilne.org/math/CourseNotes/CFT.pdf). This gives (2). The local tests recover the line at all places and the split tests recover the source character. Rational isometry identifies the forward images by change of variables. Hence for one tensor there is at most one such image. If another equivalent copy existed, the isotypic space would contain an irreducible copy orthogonal to this image. Applying (3) to a pure tensor in that copy contradicts §5. This is why the location of the pole in the isotypic space matters.

As a normalization check, set $\xi=\lambda/\beta$, $b_v=\varepsilon(1/2,\xi_v^{-1},\psi_v\circ\mathrm{Tr}_{E/F}(\delta\,\cdot))$, $u_v=\omega_v((-1)^{n(n-1)/2}\det H)$. Conjugating the additive character inverts it, so local duality gives $b_v^2=1$. The split pair contributes one. For negative real additive convention the complex Fourier eigenvalue on degree $|d|$ is $i^{-|d|}$, with scaling by positive imaginary $\delta$ giving $i^{-d}$. Thus $b_v=-\mathrm{sgn}d$ for odd $n$ and $1$ for even $n$. Multiplying by $t_vu_v$ gives $(-1)^{(n-1)/2}$ for odd $n$ and $(-1)^{n/2+1}\epsilon_v\mathrm{sgn}d$ for even $n$. This verifies the numerical root-number reformulation, without an identification with endoscopic labels.

Over $\mathbf Q(i)$ take $n=4$, $\delta=i$, $H=-\mathrm{diag}(1,1,1,3)$ and angular $N=1$ extending the quadratic base character. Such an extension exists by extending from the closed base idèle class image and correcting the odd exponent by pullback of a circle character of the norm-one torus. The real circle injects as a compact subgroup in the torus class group, so characters extend. Let $\kappa$ have angular exponent eight and trivial finite unit restrictions, defined by inverse archimedean evaluation on principal ideals using Gaussian class number one. For $\beta=\lambda\kappa^{-1}$ the weight is $(0,0,0,-2)$ and the all-positive finite choice occurs. For $\beta=\lambda\kappa$ the weight is $(3,1,1,1)$ and that choice fails. A sole change at 3 now occurs via $a=-3$. Indeed $-3$ and $21$ are $1\bmod4$, hence dyadic norms, and 3 and 7 are inert. The two $\beta$ agree at every nonsplit finite place, since $(1+i)/(1-i)=i$ and $i^4=1$. The determinant 3 is a nonnorm at 2 and 3, so both places have Witt index one. Suppressing the side of the singleton gives an incorrect test despite identical nonsplit finite characters.

The following code checks the weight and local estimates. The split calculations count divisibility probabilities conditional on primitive reduction. The inert bound uses only necessary reduction conditions. These checks supply no analytic continuation.

~~~python
from fractions import Fraction as F
for n in range(3,32):
    for N in range(-7,8,2):
        for B in range(-50+(n-1)%2,51,2):
            d=N-B
            m=sorted([N+n-2-2*j for j in range(n-1)]+[B],reverse=True)
            assert (len(set(m))==n)==(abs(d)>=n)
            if abs(d)<n: continue
            j=(abs(d)-n)//2
            for e in (-1,1):
                t=-e*(1 if d>0 else -1)
                assert n*N+t*e*(n+2*j)==B+(n-1)*N
                h=[(N+t*e)//2]*n
                h[0 if t*e==1 else -1]+=t*e*j
                assert h==[(a-n+1+2*i)//2 for i,a in enumerate(m)]
                assert 1j**((-abs(d)-d)%4)==(1 if n%2==0 else t*e)
    for Q in (3,5,7,11,13,17,19):
        def lines(m):
            return (Q**m-(-1)**m)*(Q**(m-1)-(-1)**(m-1))//(Q*Q-1)
        assert 1+F(Q*(1+Q*Q*lines(n-2)+Q),lines(n))<=4
        den=1-F(1,Q**n)
        p1=F(Q-1,Q**n)/den
        p2=p1/Q**(n-1)
        assert p1*p1*Q**n<=1 and p2*Q**n<=1
        q0=F(1,Q)/den
        q1=F(1,Q**n)/den
        assert q0*Q<=2 and q1*q1*Q**(n+2)<=1
print("controls passed")
~~~

**Boundary.** In rank two the singleton may also furnish a pole at one, neither character is singled out by a positive extreme, and an anisotropic finite plane has no hyperbolic shear. The forward value is on the boundary of absolute convergence. The proof gives all $n\ge3$ with the stated definite hypotheses and no residual characteristic exception. It does not rule out other low-rank arguments or cover noncompact automorphic quotients where rational graph orbits and convergence need new work.
