# A copy-by-copy pole test for the compact unitary double string

## Verdict

The main spectral conclusion of [U3 Spectral Base, §§2–4](https://github.com/jawest/langlands-atg/blob/ac50531088f978a621202d6d368acb312cd1acfe/research/reductive-reciprocity/FIELD-CUT-U3-SPECTRAL-BASE.md) survives. Wu's corrected bound has the right direction and character. I give a second proof of the crucial assertion about **each embedded copy**, using a Siegel residue on the double without adding auxiliary hyperbolic planes. This avoids a shift discrepancy in a supporting lemma of the older proof. The forward Rallis calculation is convergent. The minimal spectral statement can name the two finite members by ordinary induction and local theta lifting, leaving the enhanced LLC description as a separate assertion.

### 1. Scope

Let $E/F$ be CM, $c$ conjugation, $\omega=\omega_{E/F}$, $r=[F:\mathbf Q]$, $G=U(-I_3)$, $q(x)=x/x^c$, and $h=|\cdot|_E$ the normalized idèle norm. Let $\lambda,\beta$ be unitary Hecke characters of $E$ restricting to $\omega,1$ on base idèles. Put $\xi=\lambda/\beta$. Consider all copies with cofinite unramified standard support
$$
             \lambda h^{1/2},\quad\beta,\quad\lambda h^{-1/2}. \tag{1}
$$
Use the usual split projection and unramified base change at inert places. No classification of arbitrary near-equivalence classes is implicit. At infinity write the angular exponents of $\lambda,\beta$ as $N,2B$ at each chosen embedding and $d=N-2B$. The exponents are integral with $N$ odd by base restriction.

If any $|d|=1$ there are no copies. Otherwise take at each real place the decreasing rearrangement of $((N+1)/2,(N-1)/2,B)$ minus $(1,0,-1)$. At split places take the Langlands quotient for (1). At finite nonsplit places take Q, the quotient of normalized induction from $\lambda h^{1/2}$ and the line with pullback $\beta$, except on a finite set $S$ where one takes T, the supercuspidal theta lift of §4. The exact multiplicity is one if
$$
                     (-1)^{r+|S|}=W(\xi),                         \tag{2}
$$
and zero otherwise. This exhausts (1). Here $W$ is the global Hecke root number. All the quotients of anisotropic groups used for the two small members of the dual pair are compact. The larger doubled group used below is isotropic.

### 2. What the corrected Wu citation actually gives

Use [Wu, Pacific J. Math. 317 (2022), 207–237](https://doi.org/10.2140/pjm.2022.317.207), [author v2, §§1.1–2, pp. 6–9](https://arxiv.org/pdf/2104.11954v2#page=6). Publication is confirmed by the [publisher index](https://msp.org/index/ail.php?jpath=pjm&l=W). I checked the formulas in v2 and could not verify the typeset paper line by line. The corrections in question are printed in the later work's discussion of [Jiang–Wu, JNT (2016)](https://www.sciencedirect.com/science/article/pii/S0022314X14003709), [author text §§2–4](https://arxiv.org/pdf/1409.0767#page=12). I found no separate correction reversing the later convention.

Take $X=\delta(-I_3)$ skew-Hermitian for a nonzero trace-zero $\delta$, $Y$ Hermitian, and $\chi_1=\lambda,\chi_2=\lambda^3$. Wu attaches $\chi_1$ to the action on $G(X)$ with parity the dimension of $Y$. Equation (1.1) shows that changing the second splitting character twists the **line side**, via (1.2). It does not change lowest occurrence. The partial function for an occurrence $\mathcal P$ is
$$
 L^D(s,\mathcal P\times\lambda^{-1})
 =\zeta_E^D(s+1/2)\zeta_E^D(s-1/2)L^D(s,\xi^{-1}).
$$
At $3/2$ the second zeta has a simple pole, the other factors are finite and nonzero, and nothing lies farther right. This is entirely a good-factor computation. The opposite twist puts $\lambda^2$ instead of 1 in the would-be pole factor, impossible for a pole by its nonzero angular exponents. In Wu Theorem 2.3(1) the pole is $(3+1-\epsilon_\chi)/2-k$ with $\epsilon_\chi=1,k=0$. Hence lowest occurrence is at most one, and exactly one by odd parity. The minimum is over global Hermitian towers. The central-value alternative is unused.

Two conventions matter here.

* On pp. 8–9 Wu restores $\chi(\det g)$ in the separated kernel of Jiang–Wu after (4.3). Their pullback vector lies in $\chi^{-1}\mathcal P$ with character restricted to the determinant. Multiplication restores a vector of $\mathcal P$. Also Wu uses standard base change tensored with the indicated character and removes the extraneous shift in the lowest-occurrence statement. In particular the answer is not a bound of two resulting from an additional one.
* With the isotypic convention $\omega_{\rm Weil}\to\pi\boxtimes\rho$, integrate the kernel against $\bar f$ for $f\in\pi$. Wu explicitly uses the conjugate version. A nonzero reverse lift gives a nonzero Fourier coefficient against $\bar\rho$ on the compact line quotient. Fubini gives a nonzero pairing of $f$ with a forward lift. No claim about applying the same untwisted lift twice is justified by Wu Theorem 2.1, which contains determinant factors.

Wu §1.1 defines sections using the space of $\sigma$ in the Levi variable, and §1.2 integrates its actual forms. This supports the fixed-realization reading. In tracing the proof back one should correct a literal issue in [Jiang–Wu, Lemma 2.6, p. 14](https://arxiv.org/pdf/1409.0767#page=14). For $s_0$ maximal at index one it prints a pole at $s_0$ for large $a$. Proposition 2.1 and the proof of Proposition 2.8 use $s_0+(a-1)/2$. Likewise one must follow the shifted parameter in the proof surrounding (4.2). Merely replacing an abstract representation by an equivalent one does not identify its theta periods in a multiplicity space. The following argument avoids both ambiguities.

### 3. Direct proof for the specified copy

**Residue input.** For $D_X=U(X\oplus-X)\simeq U(3,3)$ take the Siegel parabolic stabilizing the diagonal, normalized induction $\lambda(\det)|\det|_E^s$ on its action on the diagonal, and the Siegel Eisenstein series $E_P(s,F_s)$. At $s=(3-1)/2=1$ its residues are in the span of theta integrals for **global Hermitian lines**. This is the first-term residue identity in [Jiang–Wu, Corollary 4.3 and (4.2), pp. 21–22](https://arxiv.org/pdf/1409.0767#page=22), using [Ichino, Math. Z., regularized Siegel–Weil](https://doi.org/10.1007/s00209-003-0580-5). In the general Siegel calculation there take rank three and $\ell=1$ ($j=0$, odd character), equivalently $m=3,a=0$ in the doubled notation. The condition is $\ell<3$. The large-$a$ device in their subsequent pullback proof is unnecessary for this identity. The line integral itself converges. A regularizing operator on the Schwartz data can be absorbed into those data. Compare [Gan–Qiu–Takeda, Invent. Math. 198 (2014), §§6.2–6.4, Prop. 6.2 and Thm. 7.1](https://arxiv.org/pdf/1207.4709#page=28), where $d(3)=3$, the positive parameter corresponds to dimension five and the complementary dimension is one. An abstract isomorphism of the residue module with coherent representations alone would leave a realization issue. Here we use the **identity of functions** (4.2).

**Pairing.** Choose a unit pure tensor $f$ in the given irreducible cuspidal subspace $\mathcal P\subset L^2([G])$, spherical outside a sufficiently large finite $D$, where $[G]=G(F)\backslash G(\mathbb A_F)$. Consider
$$
 \int_{[G]^2} E_P((g_1,g_2),s,F_s)\,
       \overline{f(g_1)}f(g_2)\lambda^{-1}(\det g_2)\,dg_1\,dg_2. \tag{3}
$$
The diagonal acts on the section through $\lambda(\det g)$ alone since the determinant has norm one. This explains the inverse in (3). Every rational maximal isotropic subspace is a graph of an isometry by anisotropy of $X$. Unfolding in absolute convergence and writing $g_1=xg,g_2=x$ gives
$$
       \int_{G(\mathbb A_F)} F_s((g,1))
          \int_{[G]}\overline{f(xg)} f(x)\,dx\,dg.                 \tag{4}
$$
With probability normalization this matrix coefficient factors for the actual embedding by unitarity. The compact periods commute with taking the residue. At bad finite places use a section on the open graph orbit supported on a sufficiently small compact open subgroup in $g$, taking value one there, so the local integral is positive. Such sections extend by zero and can be chosen holomorphic by the open orbit trivialization. At real places all graphs form the entire flag manifold by definiteness. Use the conjugate of the inner coefficient in (4) on it, a finite compact type. Thus no bad place can erase the pole.

**Good factors, with an elementary verification.** The usual unramified doubling calculation is cited for $a=0$ in [Jiang–Wu, Lemma 2.4, pp. 12–13](https://arxiv.org/pdf/1409.0767#page=12). We only need the leading Euler terms. The following establishes them without choosing between conventions for a doubled $L$-factor. Give hyperspecial subgroups volume one, the spherical section value one at the identity, and omit all places of bad integral models including those above 2. Write $Q$ for the base residue size and $\sigma=\Re s$.

At a split place identify the group with $GL_3$ in the first projection and write $\lambda_1$ for the corresponding component. For $g$ with Cartan exponents $a_i$ put $l=\sum|a_i|$. Then
$$
           F_s((g,1))=\lambda_1(\det g)\,Q^{-(s+3/2)l}.
$$
Indeed on the split Siegel Levi the two character factors are both $\lambda_1$ since the second projection of $\lambda$ is the inverse and the opposite block enters by inverse transpose. For diagonal $g$ the graph computation separates into three two-dimensional planes. The norm of the bottom row in each is $\max(1,|\varpi^{a_i}|)$, so the inducing modulus ratio is $|\varpi^{a_i}|/\max(1,|\varpi^{a_i}|)^2$. The two minuscule cosets $l=1$ have spherical Hecke eigenvalues $Q\sum z_i$ and $Q\sum z_i^{-1}$, with $z_i$ the normalized Satake entries of (1). This follows by the three triangular index-one sublattice cells of sizes $Q^2,Q,1$ and the Borel half modulus. Conjugating the coefficients as in (4), the first of these sums multiplied by $\lambda_1(\varpi)$ becomes $Q(Q^{1/2}+Q^{-1/2}+\lambda_1(\varpi)\overline{\beta_1(\varpi)})$, and the other gives the conjugate. Thus the linear contribution is $2Q^{-s}+O(Q^{-\sigma-1/2})$.

Here are tail bounds to justify this truncation near one. A Cartan coset has volume at most $C Q^{2(\max a_i-\min a_i)}$ by the integral matrix index (flag reduction and the subsequent entry congruences), and there are $O((l+1)^2)$ choices. For $l\ge3$ unitarity suffices, giving a total $O(Q^{-3(\sigma-1/2)})$ uniformly for $\sigma\ge 19/20$. For $l=2$ the spherical coefficient is $O(Q^{-1/2})$ uniformly. To see this realize the spherical constituent by normalized $(2,1)$ induction of the unitary characters $\lambda_1\circ\det$ and $\beta_1$, which has precisely this Satake multiset. In the compact model the coefficient is bounded by
$$
         |\det g|^{1/2}\,\mathbf E\|ug\|^{-3/2}
$$
for a uniform primitive integral row $u$ with sup norm. This is the parabolic half modulus with the last diagonal block of absolute value $\|ug\|$. Up to inverse and permutation the triples are $(2,0,0),(1,1,0),(1,0,-1)$. In the first, probabilities of norm at most $Q^{-1},Q^{-2}$ are $O(Q^{-2}),O(Q^{-4})$. In the second only $Q^{-1}$ is possible below one, with probability $O(Q^{-1})$, giving **$O(Q^{-1/2})$** after the determinant factor. For this second shape use its smaller volume $O(Q^2)$, or retain the weaker bound throughout. In the third, probabilities of norm at most $1,Q^{-1}$ are $O(Q^{-1}),O(Q^{-3})$. Consequently the whole $l=2$ contribution is $O(Q^{-2\sigma+1/2})$ or smaller.

At inert places use the Witt diagonal $(\varpi^l,1,\varpi^{-l})$, $l\ge1$. The section has modulus $Q^{-(2\sigma+3)l}$ by the same graph computation with the extension norm. Explicitly the image of the integral doubled lattice in the quotient by the graph has fractional determinant of absolute value $Q^{2l}$, and the Levi determinant is the inverse in absolute value by duality. Coset volumes are $O(Q^{4l})$ by the two short-root dimensions at depth $l$ and one long-root dimension at depth $2l$ (equivalently the first index is $(Q^3+1)Q$ and each additional step costs $Q^4$). For $l\ge2$ unitarity gives $O(Q^{-2(2\sigma-1)})$. At $l=1$ take the spherical induction with exponent $-1/2$, Weyl equivalent to the positive choice. The half modulus on the first entry $a$ is $|a|_E$ and the resulting integrand is bounded by $\|ug\|^{-1}$ for the bottom primitive isotropic row in base absolute-value units. The event $\|ug\|\le1$ requires the expanding coordinate to vanish in reduction. Isotropy then forces the middle coordinate to vanish, leaving just one of $Q^3+1$ isotropic lines. Hence the average is $O(Q^{-1})$, sufficient for absolute summability.

The product in (4) is therefore $\zeta_E^D(s)$ times an Euler product absolutely convergent near one and nonzero there after enlarging $D$. Indeed the split local zeta gives $1+2Q^{-s}+O(Q^{-2\sigma})$, the inert one $1+O(Q^{-2\sigma})$, and all remaining errors above have exponent strictly greater than one. The same estimates give continuation from the common convergence half-plane. This proves a pole at **$s=1$ on the double**, corresponding to $3/2$ in the standard function. In particular this argument did not average over a basis of a multiplicity space.


**Extracting the period.** In the residue identity decompose the oscillator for $(X\oplus-X)\otimes Y$ into the two summands. For product data the rational theta sum factors in the corresponding polarizations, by Poisson summation for a change of polarization. Finite sums of product data suffice by density and continuity on compact quotients. The first factor is the kernel for $X,Y$ up to splitting characters. The second and all its determinant factors can be left inside the coefficient against $f(g_2)$. Thus the nonzero residue of (3) forces, for some line, a nonzero function of $y$ obtained by pairing the **first** kernel with $\bar f$. This uses no inverse-lifting formula.

More explicitly compare splittings on the same symplectic space, absorbing a common scalar of its form into the variable global line. Their ratio is a character trivial on rational points. On $G$ it factors as $\tau\circ\det$ because the derived groups are perfect (at infinity compact connected semisimple, at finite places split or isotropic simply connected unitary of relative rank one, by Kneser–Tits). The determinant has a rational section. On the line it is absorbed by the Fourier character. This also allows reversal of both polarization signs. Expanding on the compact line quotient now gives a nonzero pairing of $\mathcal P$ with a determinant twist of a forward lift of some character $\rho'$. The split argument in §5 forces the determinant correction to be trivial. In particular no assumption that a second copy has a nonzero theta period because a first one does is needed.

### 4. Local audit

Use $\mathrm{Im}(\delta)>0$ at the chosen embeddings, real $\psi(x)=e^{-2\pi i x}$ as component of a global character, $Y=\langle a\rangle$, and splitting characters $\lambda,\lambda^3$ attached to the dimensions one and three. The required line character $\rho$ has
$$
                    \Phi=\rho\circ q=\beta\lambda^2.
$$
This exists uniquely by Hilbert 90 on points and idèles, since $\Phi$ kills base idèles. At unramified places unit preimages suffice. In particular the construction need not take a cube root.

**Finite nonsplit places.** Write $t_v=\omega_v(a)$ and $u_v=\omega_v(\delta^{-3}(-1)^3\det X)=1$. In the half-trace model put
$$
 b_v=\epsilon(1/2,\xi_v^{-1},\psi_v(\mathrm{Tr}(\delta\,\cdot))),
 \qquad s_v=t_v u_v b_v .
$$
The lift is Q for $s_v=+1$ and T for $s_v=-1$. These are precisely [Haan, Pacific J. Math. 286 (2017), (2-1), §3, Thm. 3.2(i)–(v), pp. 77–80](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=12) with $\phi=\Phi,\chi=\lambda$. The two character computations are $\Phi\lambda^{-3}=\xi^{-1}$ and $\Phi\lambda^{-2}=\beta$. The factor $b_v$ squares to one by conjugation and local duality. The superscripts in this theorem distinguish pure spaces. The optional inverse splitting mentioned in Haan Remark 3.1 is not used.

There is a useful boundary on this citation. [Haan p. 73](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=7) expressly assumes LLC. To use just the spectral alternatives, one can isolate the rank-one argument in [Haan, JNT, Thms. 3.2 and 3.4 with proof, pp. 9–12 of the author text](https://arxiv.org/pdf/1501.00885#page=9). Here are its ingredients.

1. The compact source character occurs in the oscillator. In the mixed model for an isotropic pair of the three-space the open nonzero coordinate in $E$ has free norm-one action. On a small open set of norm values choose a continuous local section of the norm and translate a locally constant vector along that compact orbit with the specified character, compensating the action on the remaining oscillator. Projection is exact by compact averaging. The big lift of this compact character is unitary, admissible of finite length and hence semisimple (orthogonal complements on compact-open fixed spaces suffice). [Gan–Takeda, Howe duality](https://arxiv.org/abs/1407.1995) gives irreducibility also in residue characteristic two.
2. In the normalized Jacquet module for the isotropic line only the bottom term remains because the source space is anisotropic. [Atobe–Gan, Lemma 5.1, p. 15](https://arxiv.org/pdf/1602.01299#page=15) gives exponent $(1-3+1)/2=-1/2$ on $\lambda$ and the residual line oscillator. Its source splitting still uses $\lambda^3$. To use equal splittings $\lambda,\lambda$ subtract $\lambda|_{E^1}$ from the source character multiplicatively, i.e. take $\eta=\rho(\lambda|_{E^1})^{-1}$. Its pullback is $\beta$. The sign of the residual skew line is unchanged after removing a hyperbolic plane.
3. Equal-line dichotomy in Haan Thm. 3.2(ii) is precisely the test $t_vu_v=\epsilon(1/2,\beta_v\lambda_v^{-1},\psi_v(\mathrm{Tr}(\delta\,\cdot)))$ after switching factors by $\delta$. The remaining line has character $\eta$ by equality of the two central actions. Thus nonzero Jacquet module exhibits the subrepresentation of the negative-exponent induction, equivalently the positive-exponent Langlands quotient by duality. Zero gives supercuspidality since the relative rank is one. At good places Q is spherical by unramified induction. This reasoning uses equal-line dichotomy, ordinary Jacquet modules and Howe duality, without higher packet labels. See also [Harris–Kudla–Sweet, JAMS 9 (1996), Cor. 8.5 and A.8–9](https://scispace.com/pdf/theta-dichotomy-for-unitary-groups-1x5vgrzgv7.pdf#page=54). Their displayed formula keeps extra $\eta(-1),\chi(-\delta),\omega(-2)$ factors and uses a negative Fourier kernel in (8.31). One must use a single convention. The numerical local formula here follows Haan's equal-line statement, not an identification of the bare epsilon symbols in the two papers.

For the **additional enhanced identification**, Haan (3-1)–(3-3) gives ordinary $\beta\oplus(\lambda\boxtimes S_2)$ for T with the Deligne $SL_2$. Both component bits are negative on the indicated positive form, since the singleton sign is $t_vb_v=-1$. One cannot select an arbitrary discrete member with that parameter. Compare [Atobe–Gan Thm. 4.1(2), Thms. 4.3 and 4.5](https://arxiv.org/pdf/1602.01299#page=11), with chain length zero and first dimensions 1 and 3. This refinement uses compatible local Langlands statements with their dependencies. It is dispensable for the multiplicity theorem.

**Split places.** By [Ichino, Lemma 8.4](https://arxiv.org/pdf/2008.06174v2#page=36), the lift from any line character with pullback $\Phi'$ has singleton $\Phi'\lambda^{-3}\lambda$ in the chosen projection and the length-two string $\lambda[2]$. The two local epsilon factors for the trace-zero additive character multiply to one by duality.

**Real places.** [Ichino, Adv. Math. 398 (2022), §§2.1–2.2, 4.1 and Lemma 7.10](https://arxiv.org/pdf/2008.06174v2#page=30) uses full trace and skew sign $i$ for a positive coordinate. For a half-trace model replace the additive character there by $\psi(x/2)$, a positive rescaling, or reindex the variable line globally. Scaling the line once by $1/2$ moves the finite signs by $\omega_v(2)$ with total product one. The compact signatures are $(0,3)$ and either $(1,0)$ or $(0,1)$. With splitting exponents $N,3N$ the circle weight $B+N$ must occur in the following rows of the polynomial oscillator. There is one symmetric power per degree with no mixed contractions.
 
| Line | Circle weight at degree $j\ge0$ | Three-space highest weight |
|---|---|---|
| positive | $(3N-3)/2-j$ | $(A,A,A-j)$, $A=(N-1)/2$ |
| negative | $(3N+3)/2+j$ | $(C+j,C,C)$, $C=(N+1)/2$ |

Thus $j=(|d|-3)/2$, $t_v=\mathrm{sgn}(d)$ when allowed. This proves both the singular exclusion and the asserted sorting. For exponent $l=-d$ the Fourier phase at the complex place for this negative real additive character composed with trace is $i^{-|l|}$, by transforming a Gaussian times the degree-$|l|$ harmonic monomial. Scaling by $\delta$ contributes $i^l$, giving $b_v=-\mathrm{sgn}(d)$ for odd $d$. Every admissible compact place contributes $s_v=-1$.

**Coherence.** By the relative Brauer group and Hilbert reciprocity, prescribed signs $t_v$ (almost all positive and positive at split places) specify a global line exactly when their product is one, and then a unique isometry class. Indeed the negative invariants $1/2$ define a Brauer class split by $E$, hence a cyclic algebra $(E/F,a)$ determining $a$ modulo norms. Since the trace-zero additive character is global, $\prod b_v=W(\xi^{-1})=W(\xi)$ by conjugation. Multiplying the tests gives (2) in both directions.

### 5. Actual forward image and uniqueness

[Ichino §2.2 and §8.2, pp. 36–37](https://arxiv.org/pdf/2008.06174v2#page=36) allows switching to skew source and Hermitian target, using the same tensor pairing. Both are anisotropic globally. In his forward notation $n=1,m=3,\chi_V=\lambda^3,\chi_W=\lambda$. The line representation is everywhere tempered. The denominator at $s=(m-n)/2=1$ is $L_F^D(3,\omega^3)$ and the numerator is $L_E^D(3/2,\Phi\lambda^{-3})=L_E^D(3/2,\xi^{-1})$. Both are nonzero by absolute convergence. The same holds for any unitary $\Phi'$ in place of $\Phi$. Neither the reverse pole nor a central nonvanishing assumption belongs in this calculation.

The local doubling integrals at nonsplit places are matrix entries of projection to the character on a compact group, hence can be made positive when the character occurs. At split finite places realize the source action by dilation on $F_v^3$ with a unitary character and the modulus normalization. Use the same vector on both sides, the indicator of $(1+\mathfrak p^l)\times(\mathfrak p^l)^2$. Its translate is disjoint unless the scalar lies in $1+\mathfrak p^l$, where both characters and the modulus are trivial for large $l$. This gives a positive integral. Ichino Proposition 7.1 is real, so citing it alone at all places would leave a gap. With the standard good data the convergent Rallis formula now gives a nonzero image. The Howe-duality assertion in §8.2 identifies this particular image as irreducible. Equivalently each projection onto an irreducible summand factors through the unique local quotients with one-dimensional intertwining spaces, giving proportional maps to equivalent copies. No use of Ichino §8.3 or the global classification used later in that paper is required.

For the nonzero pairing of §3 a possible splitting discrepancy on $G$ multiplies all three split entries by $(\tau\circ q)_v$. Comparing norm exponent $+1/2$ forces this character to be trivial at almost every split place. The exponent-zero entry then forces $\Phi'=\beta\lambda^2$ there. These are global equalities. A unitary Hecke character of $E$ trivial at almost every place over split primes has the zeta pole since the ratio over the remaining good inert primes converges absolutely and is nonzero near one by squared norms. Thus it is trivial. Surjectivity of $q$ finishes the comparison.

Consequently every embedded copy pairs with the forward image for the forced character. Its Q/T types recover the finite signs and its real existence recovers the infinite signs. Isometric lines give identical images by rational change of variables. If an extra equivalent copy existed, choose an irreducible subspace orthogonal to that image in the same isotypic space. Applying (3) to that very subspace contradicts orthogonality. This proves multiplicity one and exhaustion, also when the permitted list is empty.

### 6. Falsification tests and limits

* A local substitution $\xi$ for $\xi^{-1}$ at fixed trace-zero character changes the answer by $\omega_v(-1)$ by conjugating the additive character. At Gaussian 2 this is minus (a unit norm is one modulo four), and at infinity also minus. A global parity check alone misses both errors. Simultaneously negating $X,Y$ multiplies both pure signs by this factor, preserving the local test.
* A factor $2$ is independently detectable at an unramified quadratic extension over $\mathbf Q_2$, where $\omega_v(2)=-1$ but $\omega_v(-1)=1$. Over $\mathbf Q(\sqrt{-3})/\mathbf Q$ the compensating change is at 3. Choosing separate half-trace conventions at the two places without reindexing the line gives a false global test.
* At $N=5,B=0$ the degree is one and the weight $(2,2,1)$. The local ratio cannot be a cube of an integral angular character. Hence a projective theorem restricted to cubic ratios cannot justify the general proof. At $N=3,B=0$ degree zero gives $(1,1,1)$, while $N=1,B=0$ has no lift.

The following controls check the weight calculation, the complex phases, and the split tail estimate by residue-row counts. The last check evaluates the half-modulus bound on primitive rows modulo $Q^2$, sufficient for these three shapes. These are finite checks only.

~~~python
from itertools import product
for N,B in product(range(-21,22,2),range(-16,17)):
    d=N-2*B
    x=sorted([(N+1)//2,(N-1)//2,B],reverse=True)
    assert (len(set(x))==3)==(abs(d)>=3)
    assert (1j)**((-abs(d)-d)%4)==(-1 if d>0 else 1)
    if abs(d)==1: continue
    j=(abs(d)-3)//2
    A,C=(N-1)//2,(N+1)//2
    assert [x[0]-1,x[1],x[2]+1]==([A,A,A-j] if d>0 else [C+j,C,C])
    assert sum(x)==N+B
for Q in [3,5,7]:
    vals=[(0,Q*Q-Q),(1,Q-1),(2,1)]
    for a in [(2,0,0),(1,1,0),(1,0,-1)]:
        total=count=0
        for row in product(vals,repeat=3):
            v,w=zip(*row)
            if min(v): continue
            mass=w[0]*w[1]*w[2]
            count+=mass
            total+=mass*Q**(1.5*min(x+y for x,y in zip(a,v))-sum(a)/2)
        assert count==Q**6-Q**3
        assert total/count <= 3*Q**(-0.5)
~~~

The argument does not reprove the Siegel residue theorem, local theta dichotomy or the convergent Rallis identity. It separates those published inputs from higher endoscopic packet comparisons. The pole test concerns a fixed cofinite standard support on the definite three-space only. It supplies no arithmetic inverse or classification of all unlabeled spectra.
