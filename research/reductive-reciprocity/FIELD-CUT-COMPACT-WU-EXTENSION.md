# A line in the definite unitary spectrum

## A doubled residue for each copy of $\lambda[n-1]+\beta$

**Proposed extension for review, conditional on the theta and Siegel–Weil inputs below.** For every $n\ge3$ the compact argument works, including on the non-quasi-split even spaces. A convenient finite label is the norm class of the **source line**. It is detected on the target by a one-dimensional unipotent subgroup. This avoids an endoscopic comparison and works even when the two inducing characters agree locally. At infinity the sign depends on the side of the long string on which the singleton lies. In even dimension omitting this dependence can reverse occurrence.

This extends [the rank-three calculation, §§2–5](https://github.com/jawest/langlands-atg/blob/baaabe05fa8d6de25cc10d1f8526c4e44adc4f76/research/reductive-reciprocity/FIELD-CUT-U3-WU-REFEREE.md). The result is about actual representations and copies with prescribed cofinite support. It does not identify a general inner Arthur packet or require an arithmetic reciprocity conjecture.

### 1. Statement and conventions

Let $E/F$ be CM over totally real, $c$ conjugation, $\omega=\omega_{E/F}$, $\nu=|\cdot|_E$, $q(x)=x/x^c$. Let $H$ be a Hermitian $n$-space definite at every real place and $G=U(H)$. Write $\epsilon_v=+1$ for positive and $-1$ for negative definite. Fix a complex embedding at each real place and $\delta\in E^\times$ of trace zero with positive imaginary part there. Use the real additive character $e^{-2\pi i x}$ as part of a global character. Use the full-trace convention and actions of [Ichino §§2.1–2.2, 4.1](https://arxiv.org/pdf/2008.06174v2#page=10) with skew source $W_a=\langle\delta a\rangle$, target $H$, and $(\chi_V,\chi_W)=(\lambda^n,\lambda)$. The label refers to this choice throughout. Simultaneous global rescalings of the oscillator convention reindex the line.

Take unitary Hecke characters of $E$ satisfying
$$
 \lambda|_{\mathbf A_F^\times}=\omega,\qquad
 \beta|_{\mathbf A_F^\times}=\omega^{n-1}.
$$
They are conjugate-inverse by the norm identity. The support at almost all places is the multiset in the standard base change
$$
       \{\lambda\nu^{(n-2)/2-j}:0\le j\le n-2\}\ \sqcup\ \{\beta\}.             \tag{1}
$$
Use the first projection at a split place. Write the real angular exponents of $\lambda,\beta$ as $N,B$, so the first character is $(z/|z|)^N$, $N$ odd, $B\equiv n-1\bmod2$. Put $d=N-B$ locally. Define the automorphic character $\rho$ of the norm-one torus by
$$
                       \rho\circ q=\Phi=\beta\lambda^{n-1}.
$$
It exists uniquely by Hilbert 90 locally and globally, with unit preimages at good places, since the right side kills base idèles. The source isotypic convention is a quotient of the oscillator onto $\rho\boxtimes\pi$. Equivalently project the source variable of the kernel against $\bar\rho$.

**Theorem.** If any $|d|<n$, the class (1) is empty. Otherwise the following is a complete list.

* At each infinity sort $\{(N+n-2)/2-j:0\le j\le n-2\}\sqcup\{B/2\}$ decreasingly and subtract $\rho_n(i)=(n+1)/2-i$. Use this compact highest weight.
* At a split place take the GL Langlands quotient for (1), and the dual on the other projection.
* At every nonsplit finite place select $t_v\in\{\pm1\}$, almost all $+1$. Take the local theta lift of $\rho_v$ from $W_{a_v}$ with $\omega_v(a_v)=t_v$. The two choices are nonzero and inequivalent. Section 3 gives a representation-side test for this label. No unramifiedness condition on the characters at these places is needed.

The multiplicity of that tensor is one exactly when
$$
                 \boxed{\displaystyle \prod_{v<\infty,\ {\rm nonsplit}}t_v
                    =\prod_{v\mid\infty}(-\epsilon_v\,\mathrm{sgn}d_v).}         \tag{2}
$$
Otherwise it is zero. This is a product of **line** signs, not a convention that the spherical representation has positive endoscopic label in every model. There is an equivalent root-number version in §4. All levels are allowed. Compactness here means compact automorphic quotient, not compactness of the local group at finite places.

### 2. Real calculation

At a real place let $t=\mathrm{sgn}a$. On the circle the required weight is $(B+(n-1)N)/2$. In degree $j\ge0$ the oscillator gives
$$
 \text{source weight}=\frac{nN+nt\epsilon}{2}+t\epsilon j,\qquad
 \text{target offset}=\frac{N+t\epsilon}{2}.
$$
Add $(j,0,\ldots,0)$ to every-coordinate offset when $t\epsilon=+1$, and $(0,\ldots,0,-j)$ when $t\epsilon=-1$. Indeed in [Ichino Lemma 7.10, pp. 30–31](https://arxiv.org/pdf/2008.06174v2#page=30) put $(p,q)$ equal to the signature of the line, $(r,s)$ that of the definite target, $m_0=nN,n_0=N$. Only one symmetric power survives at each degree, with no mixed contractions. Thus
$$
               j=(|d|-n)/2,\qquad t=-\epsilon\,\mathrm{sgn}d.             \tag{3}
$$
**Orientation detail.** The negative-coordinate shift in Lemma 7.10 is $(q-p)/2$, so the offset depends on the product of the two signature signs. Thus when $d>0$ the weight is $(A,\ldots,A,A-j)$ with $A=(N-1)/2$, and when $d<0$ it is $(C+j,C,\ldots,C)$ with $C=(N+1)/2$. This is precisely the sorting in §1. By parity $|d|<n$ means collision, including $d=0$ in even dimension. The case $|d|=n$ has degree zero and is allowed.

### 3. The two finite lifts without packet labels

At a finite nonsplit place a Hermitian space of dimension at least three over a quadratic extension of a nonarchimedean local field has an isotropic line by local Hermitian classification. Fix a hyperbolic plane and write the complement as $H_0$. In the mixed Schrödinger model the space is
$$
                  \mathcal S(E_v)\otimes\mathcal S_0,
$$
where $\mathcal S_0$ is the oscillator for the remaining pair. The center $Z\simeq F_v$ of the line parabolic's unipotent radical acts at $x$ by
$$
                    z\longmapsto\psi_v(z\,a_v\,x\bar x) .                       \tag{4}
$$
Here choose the coordinate on $Z$ by the line $a=1$: its character at $x=1$ is $\psi_v(z)$. This removes any trace, $\delta$ or Fourier sign ambiguity. Indeed a shear on a hyperbolic pair acts by multiplication by the additive character of half its quadratic pairing on the position coordinate. This is a nonzero constant times $a_v x\bar x$ by the tensor form, with the same constant for both lines. The splitting characters on the unitary group are trivial on the shear. This also derives (4) in residue characteristic two over a field of characteristic zero. Compare [Kudla's filtration in Atobe–Gan Lemma 5.1](https://arxiv.org/pdf/1602.01299#page=15).

The compact source $E_v^1$ acts freely on each nonzero norm fiber in $E_v$ and diagonally on the remaining oscillator, with a possible character. Every source character occurs there. More precisely, evaluation on that fiber gives the twisted $Z$-coinvariants at frequency $a_v x\bar x$. Restriction is surjective by local constancy and compactness of the fiber. For the kernel, a compact support disjoint from the fiber has a finite clopen partition on each piece of which some shear differs from the requested scalar by an invertible constant. Hence the kernel is generated by the twisted relations. On the fiber the regular action of the compact torus tensored with any nonzero smooth module contains every character, by translation or compact averaging. Projection commutes with the quotient.

The big lift is the character projection because the source is compact. It is unitary on its smooth space, admissible of finite length by local theta theory, hence semisimple: orthogonal projection to an invariant closed subspace preserves smooth vectors and closure adds no vectors fixed by a given compact open by finite dimensionality. By [Gan–Takeda, Howe duality](https://arxiv.org/abs/1407.1995) it is irreducible. Thus the **nonzero** frequencies on the actual small lift are exactly $a_v N_{E_v/F_v}E_v^\times$. This proves existence and disjointness, including Witt index one. It also gives an intrinsic test once the group, coordinate and model have been fixed. A frequency alone is not a membership test on arbitrary representations.

For another description use the normalized line Jacquet module. The anisotropic source allows only the zero-isotropic-plane term in Kudla's filtration. In current dimension $m$ it is $\lambda_v\nu^{-(m-2)/2}$ times the remaining lift in dimension $m-2$, keeping the original splittings. All maximal parabolics of larger isotropic size have a determinant character on that GL factor by the same formula. Iterating means one can stop at dimension one or three in odd towers, and zero, two or four in even towers. The actual first nonzero lift is the residual datum. In an even tower the zero-dimensional oscillator can occur only in the split tower and for the matching source character (pullback $\Phi_v=\lambda_v^n$, i.e. $\beta_v=\lambda_v$). The first occurrences in the two even target towers are $0,4$ in that case and $2,2$ otherwise, by [Sun–Zhu conservation as formulated in Atobe–Gan §4](https://arxiv.org/pdf/1602.01299#page=11) and the zero-space splitting. In applying this assertion one holds the **source** fixed and varies the target tower. It is not an identification of the two line choices with the two target towers. At a dimension-two step the exponent is zero, so a prescription by unique positive-exponent quotient at every step would be wrong. Formula (4) still separates the two choices on a fixed split four-space. In odd dimension the first occurrences are one and three. These refinements are not needed for (2).

At split places the source character with pullback $\Phi'$ gives the length $n-1$ string and singleton $\Phi'\lambda^{1-n}$, by [Ichino Lemma 8.4](https://arxiv.org/pdf/2008.06174v2#page=36), citing Mínguez. This includes the case of repeated unitary entries.

Here is a way to check the good inert support without invoking a nongeneric unramified packet comparison. Any spherical lift at an unramified place has nonzero minimal Jacquet module, since it is an unramified principal series constituent with spherical line (equivalently use the Satake classification and the unramified embedding). Iterating the preceding Jacquet formula determines the inducing exponents $(m-2)/2$ up to Weyl reflection for $m=n,n-2,\ldots$ down to 2 or 3. In odd dimension the residual unramified $U(1)$ character is trivial. Each outer GL character contributes its pair under unramified base change. For odd $n$ this gives the entire long string and trivial singleton. For even $n$ the last pair is two copies of $\lambda_v$, since both unramified $\beta_v,\lambda_v$ take value $-1$ on a base uniformizer. This is exactly (1). All global forward images constructed below are spherical almost everywhere. In the regular case choose one global line with (3) by weak approximation. Its forward image therefore supplies the $t=+$ spherical reference almost everywhere. The other lift cannot also be spherical for the same hyperspecial group there, by Satake uniqueness and (4).

### 4. Coherence and a root-number check

At split places set $t_v=1$. The classes $a_v$ with given signs arise from a global $a$ exactly when $\prod_v t_v=1$, and then the line is unique up to isometry. Indeed the local invariants $0,1/2$ of the cyclic algebra $(E/F,a)$ must sum to zero. The Brauer exact sequence gives sufficiency since the resulting class splits over $E$, and injectivity gives uniqueness modulo norms. Together with (3) this is (2).

For comparison put $\xi=\lambda/\beta$, and use the global trace-zero additive character $\psi(\mathrm{Tr}_{E/F}(\delta\,\cdot))$. Define
$$
 b_v=\epsilon(1/2,\xi_v^{-1},\psi_{E,v}),\qquad
 u_v=\omega_v((-1)^{n(n-1)/2}\det H),\qquad s_v=t_vu_v b_v .
$$
These are numerical labels. Local duality and conjugation give $b_v^2=1$, and at split places the two factors give one. Since $u$ is principal, coherence reads $\prod_v s_v=W(\xi)$, using conjugation for the global inverse. At a real place the angular exponent of $\xi^{-1}$ is $-d$ and the complex Fourier factor is $i^{-|d|}i^{-d}$ with our negative additive character and positive imaginary $\delta$ (Fourier transform of a harmonic monomial times a Gaussian, followed by scaling). It is $-\mathrm{sgn}d$ for odd $n$, and $1$ for even $n$. Consequently
$$
 s_\infty(v)=
 \begin{cases}
 (-1)^{(n-1)/2},&n\text{ odd},\\
 (-1)^{n/2+1}\epsilon_v\mathrm{sgn}d_v,&n\text{ even}.
 \end{cases}                                                            \tag{5}
$$
Thus $\prod_{v<\infty}s_v=W(\xi)\prod_{v\mid\infty}s_\infty(v)$. The odd three-dimensional value is $-1$. No identification of an individual $s_v$ with a Whittaker-normalized Arthur label is needed. In particular the $Z$ coordinate must be recalibrated if one changes the trace convention at a dyadic place.

### 5. The forward images

Use [Ichino §8.2, pp. 36–37](https://arxiv.org/pdf/2008.06174v2#page=36), with his source dimension one and target dimension $n$. Both spaces are anisotropic globally, the line character is tempered and the convergent Rallis formula has good quotient
$$
 \frac{L_E^D(n/2,\Phi\lambda^{-n})}{L_F^D(n,\omega^n)}
             =\frac{L_E^D(n/2,\beta/\lambda)}{L_F^D(n,\omega^n)} .
$$
Both factors are absolutely convergent and nonzero. At nonsplit places the local inner product is a matrix coefficient of compact character projection, so a positive value is available by §§2–3. At split finite places the source acts by scalar dilation on $F_v^n$ times a unitary character and modulus normalization. Use the characteristic function of $(1+\mathfrak p^k)\times(\mathfrak p^k)^{n-1}$ on both sides. Distinct translates are disjoint unless the scalar lies in $1+\mathfrak p^k$, where all factors are trivial for large $k$. This gives a positive integral. Thus for every coherent choice the forward image is nonzero, and by Howe duality as in §8.2 it is one irreducible subspace with the asserted local tensor. This argument works also for any unitary source character with the required local occurrences. It uses none of Ichino's §8.3 global packet classification.

### 6. Each embedded copy sees a pole

For $\mathcal P$ an occurrence of (1), the partial standard function twisted by $\lambda^{-1}$ is
$$
 L^D(s,\mathcal P\times\lambda^{-1})
  =L_E^D(s,\beta/\lambda)\prod_{j=0}^{n-2}\zeta_E^D(s+(n-2)/2-j).
$$
The simple rightmost pole is $n/2$. Every other factor there is nonzero by absolute convergence. The opposite twist puts $\lambda^2$ in the extremal factor and loses the pole by the nonzero angular exponents. [Wu Theorem 2.3(1) and preceding corrections](https://arxiv.org/pdf/2104.11954v2#page=9), [published article](https://doi.org/10.2140/pjm.2022.317.207), give lowest occurrence at most one, hence one, with $\epsilon_\chi=1,k=0$ in either parity of $n$. We give the fixed-subspace argument directly so that no inference about a second equivalent embedding rests on this citation.

Take $X=\delta H$ and the Siegel Eisenstein series on $U(X\oplus-X)$ with normalized section $F_s$ induced by $\lambda(\det)\nu^s$ on the diagonal isotropic subspace. Use the residue identity at
$$
                               s_*=(n-1)/2.
$$
The precise input is [Jiang–Wu Corollary 4.3 and (4.2), pp. 21–22](https://arxiv.org/pdf/1409.0767#page=22) with [Ichino's regularized Siegel–Weil formula](https://doi.org/10.1007/s00209-003-0580-5). The general Siegel rank is $n$, complementary dimension $\ell=1<n$, odd inducing character, $j=0$, and no auxiliary hyperbolic plane. Use the identity **of functions** expressing residues in the span of theta integrals for coherent global lines, with regularizing data absorbed in the Schwartz function. The line integrals converge. The corollary about factoring through a module alone would not identify a particular realization. The notation surrounding (4.2) uses a maximal pole of a different pullback. Here one uses the Siegel identity at the indicated Siegel point, independently of existence of that other pole. Compare [Gan–Qiu–Takeda §§6–7](https://arxiv.org/pdf/1207.4709#page=28), with dimensions $2n-1$ and $1$ complementary. We do not use the large-index shift in Jiang–Wu Lemma 2.6.

Fix a unit pure tensor $f$ **in this subspace**. Integrate over the two compact quotients $[G]=G(F)\backslash G(\mathbf A)$:
$$
 \int_{[G]^2} E_P((g_1,g_2),s,F_s)\,
       \overline{f(g_1)}f(g_2)\lambda^{-1}(\det g_2)\,dg_1dg_2.               \tag{6}
$$
Anisotropy makes every rational maximal isotropic subspace the graph of an isometry. The diagonal acts on the section by $\lambda(\det)$, explaining the correction. Unfolding with $g_1=xg,g_2=x$ gives in absolute convergence
$$
 \int_{G(\mathbf A)}F_s((g,1))
        \int_{[G]}\overline{f(xg)}f(x)\,dx\,dg.                              \tag{7}
$$
The inner coefficient factors by unitarity of this embedding. At a bad finite place prescribe a section on the open graph orbit restricting to the indicator of a small compact open fixing the local vector. Extend by zero, holomorphically in $s$. At infinity all flags are graphs and the conjugate of the inner coefficient on the graph gives a compact-finite section with positive integral. Thus one can make all omitted integrals nonzero. Compact periods commute with residues.

#### Good Euler factors in arbitrary rank

For the usual unramified calculation see [Jiang–Wu Lemma 2.4, proof for $a=0$](https://arxiv.org/pdf/1409.0767#page=12), citing Li Theorem 3.1. We supply a leading-term proof, which also checks the shift and conjugation in (7). Omit bad integral models and dyadic primes. Normalize hyperspecial volumes and spherical vectors to one, write $Q$ for the base residue size and $\sigma=\Re s\ge s_*-1/20$. Constants may depend on $n$.

At split places identify the group with $\mathrm{GL}_n$ and put $l=\sum |a_i|$ for a diagonal Cartan representative with exponents $a_i$. The section on $(g,1)$ is
$$
               \lambda_1(\det g)Q^{-(s+n/2)l}.
$$
Indeed on each graph plane the ratio of absolute values is $|\varpi^{a_i}|/\max(1,|\varpi^{a_i}|)^2$. The two split character factors combine to the determinant character by inverse transpose and conjugate inversion. The cosets $l=1$ have Hecke eigenvalues $Q^{(n-1)/2}\sum z_i^{\pm1}$ for normalized Satake entries $z_i$ (the two minuscule Satake transforms). Conjugating the coefficient and multiplying by the section cancels the extremal unitary factor on both cosets. Their total is
$$
                    2Q^{-(s-(n-3)/2)}
                       +O(Q^{-(\sigma-(n-3)/2)-1/2}).
$$
The singleton has gap $(n-2)/2\ge1/2$ from the extremity.

A coset has volume $O(Q^{\sum_{i<j}|a_i-a_j|})\le O(Q^{(n-1)l})$ by triangular entry indices, and the number at a given $l$ is polynomially bounded. Unitarity handles $l\ge3$ with total $O(Q^{-3(1/2-1/20)})$. At $l=2$ only $(2,0,\ldots)$ and $(1,0,\ldots,-1)$ up to inverse and permutation can attain $2(n-1)$. All others save at least one power. The spherical induction from $(\lambda_1\circ\det,\beta_1)$ on the $(n-1,1)$ Levi has precisely (1). Its spherical coefficient is bounded in the compact model by
$$
              |\det g|^{1/2}\mathbf E\|ug\|^{-n/2}
$$
for a uniform primitive row $u$ (the parabolic half modulus). Spherical matrix coefficients are fixed by the Hecke eigencharacter, so the bound applies to the given member. For the first shape the probabilities of norm at most $Q^{-1},Q^{-2}$ are $O(Q^{-(n-1)}),O(Q^{-2(n-1)})$ and the prefactor is $Q^{-1}$. For the second shape the probabilities of norm at most $1,Q^{-1}$ are $O(Q^{-1}),O(Q^{-n})$ and the remaining norm is $Q$. Thus both bounds are $O(Q^{-1})$, enough for summability.

At an inert place let $l=\sum a_i$ for descending nonnegative Witt exponents. The graph section has modulus $Q^{-(2\sigma+n)l}$ by the extension norm (each expanding coordinate contributes index $Q^{2a_i}$ in the projected lattice). The volume is
$$
             O(Q^{2\sum_i(n+1-2i)a_i})\le O(Q^{2(n-1)l}).
$$
This is the positive root sum with multiplicity two on $e_i\pm e_j$, one on $2e_i$, and two on $e_i$ in odd rank. Equivalently reduce the parahoric intersection modulo the uniformizer and count the remaining root-entry congruences. Hence $l\ge2$ contributes $O(Q^{-2(1-1/10)})$ by unitarity.

For $l=1$ we need decay. Use the spherical integral for the line parabolic with first inducing exponent $-(n-2)/2$ and residual spherical function with the shorter string and singleton in rank $n-2$ (just the singleton for $n=3$). The residual function has modulus at most one. Here is a direct justification avoiding any unitarity conjecture. In rank $m=n-2$ the real parts of the residual normalized torus parameters can be chosen decreasing nonnegative with entries $\max((m-2i)/2,0)$ for $1\le i\le\lfloor m/2\rfloor$. They are bounded coordinatewise by $(m+1-2i)/2$, the Borel half-modulus exponents in extension units. Hence they lie in the convex hull of independent sign changes of that vector. The spherical integral after absolute values is bounded by Hölder by the geometric mean with the convex weights of the integrals at those signed exponents. Each is one by Weyl symmetry of the spherical function of the trivial representation. This also covers the empty torus.

The outer half modulus is $|a|_E^{(n-1)/2}$, leaving $|a|_E^{1/2}$, hence a bound $\mathbf E\|ug\|^{-1}$ in base absolute-value units for a primitive isotropic bottom row. Norm at most one forces the expanding coordinate to vanish in reduction. Among the $\asymp Q^{2n-3}$ isotropic lines the fraction is $O(Q^{-1})$ or smaller: the orthogonal hyperplane is a cone with vertex one line over the rank $n-2$ Hermitian variety, giving one plus $Q^2$ times its number of lines. These counts follow also from the elementary count $(Q^m-(-1)^m)(Q^{m-1}-(-1)^{m-1})/(Q^2-1)$ in dimension $m$. Norm at most $Q^{-1}$ leaves only the contracting line in reduction. Thus the average is $O(Q^{-1})$. This supplies the missing saving at $l=1$.

Consequently (7) is a nonzero holomorphic factor near $s_*$ times
$$
                              \zeta_E^D(s-(n-3)/2).
$$
Indeed the split linear terms match, the inert zeta terms are already summable by squared residue sizes, and the errors are uniformly summable on the indicated half-plane. Enlarging $D$ makes every remaining normalized factor close to one, with summable deviations. This continues (7) from absolute convergence and proves the simple pole on the specified copy.

### 7. Extraction, identification and multiplicity

Use the residue identity in (6). On the orthogonal sum of the two symplectic summands the theta kernel for product data factors, by rational Poisson summation if the polarization is changed. Finite sums of such data suffice by density and continuity on the compact periods. Leave all factors involving $g_2$ inside the second integral. Nonvanishing forces a nonzero pairing of the first kernel with $\bar f$ as a function on a global line quotient. Fourier expansion on that compact quotient gives a nonzero projection onto the given copy of a forward lift of a character $\rho'$.

There is a harmless but necessary comparison here. Changing the common rational scalar of the symplectic pairing can be absorbed in $a$. The two splittings on the same symplectic representation differ by automorphic characters. The line character is absorbed into $\rho'$. On $G$ the character factors through determinant: the derived group is perfect locally at infinity and at finite places by isotropy, simple connectivity and Kneser–Tits, and a rational orthogonal basis supplies a determinant section. Thus allow initially a determinant twist $\tau$ of the forward image. The split formula gives an extremal exponent $(n-2)/2>0$ occurring only once. It forces $\tau\circ q$ to be trivial at almost all split places. After removing that twist and subtracting the known string as a multiset, even if a middle entry repeats, the singleton forces $\rho'\circ q=\beta\lambda^{n-1}$ there.

These equalities are global. A unitary character of $E$ trivial almost everywhere over split places has a partial Hecke function differing from the partial zeta by an Euler product converging absolutely and nonvanishing near one, since the remaining inert norms are squared. Hence it has a pole at one and is trivial. Idelic Hilbert 90 finishes the argument. This proves the real exclusion also for a hypothetical competitor of initially unknown compact type.

By §3 the local tensor recovers all finite line classes, and §2 recovers the infinite ones. By §4 there is at most one coherent line, and rational isometry gives the same forward image by change of variables. Every embedded copy has nonzero projection from that image. If a second equivalent copy existed, its isotypic space would contain an irreducible subspace orthogonal to the image. Applying (6) to this very subspace is a contradiction. This proves (2), multiplicity one and exhaustion.

### 8. Gaussian rank four and checks

Take $F=\mathbf Q$, $E=\mathbf Q(i)$, $\delta=i$, $H=-I_4$. Choose $\lambda$ of angular exponent one extending $\omega_{-4}$. To see existence, extend $\omega_{-4}$ unitarily from the closed base idèle class image (closed by compactness on norm-one classes and squaring on moduli). The angular exponent is odd and a character trivial on base idèles adjusts by any even exponent. For the latter assertion prescribe a power on the real norm-one circle in the norm-one adelic quotient and extend by compact abelian character extension, then pull back by $q$. The circle injects since a rational point trivial at finite places is trivial. Let $\kappa$ have angular character $(z/\bar z)^4$ and trivial finite unit restrictions, taking inverse infinity values on principal ideals. This is well-defined by the Gaussian units and class number one, and kills base idèles.

* For $\beta=\lambda\kappa^{-1}$ one has $d=8,j=2$ and weight $(0,0,0,-2)$. The line at infinity is positive. The all-positive finite choice and the two changes at 3 and 7 occur once, from $a=1,21$ respectively. A change at 3 alone fails.
* For $\beta=\lambda\kappa$ one has $d=-8,j=2$ and weight $(3,1,1,1)$. The line at infinity is negative. The all-positive finite choice fails and the single change at 3 occurs once from $a=-3$.

Indeed 3 and 7 are inert, and both 21 and $-3$ are $1\bmod4$, hence Gaussian local norms at 2. The two choices of $\beta$ agree at every nonsplit finite place: at inert primes $\kappa$ is trivial, and at 2 the uniformizer $1+i$ has $(z/\bar z)^4=1$. Thus the same finite line signs and the same nonsplit local character data really can give opposite answers. At 3 the two labels are distinguished by even versus odd valuation of the frequencies in (4). Replacing the matrix by $-\mathrm{diag}(1,1,1,3)$ keeps these conclusions for the line labels and gives Witt index one at 3 and 2 by the determinant criterion. This last variant tests a genuinely nonsplit finite inner group. Inverting the ratio at infinity without changing the source-line condition would fail both tests.

Here is a finite check of the parity, oscillator weights, Hermitian line counts and example. It tests formulas, not the analytic inputs.

~~~python
from itertools import product
from math import comb
for n in range(3,25):
    for N,B,eps in product(range(-9,10,2),range(-40,41),(-1,1)):
        if (B-n+1)%2: continue
        d=N-B
        a=sorted([N+n-2-2*j for j in range(n-1)]+[B],reverse=True)
        assert (len(set(a))==n)==(abs(d)>=n)
        if abs(d)<n: continue
        j=(abs(d)-n)//2
        t=-eps*(1 if d>0 else -1)
        assert B+(n-1)*N==n*N+t*eps*(n+2*j)
        hw=[(N+t*eps)//2]*n
        hw[0 if t*eps>0 else -1]+=t*eps*j
        assert hw==[(a[i]-n+1+2*i)//2 for i in range(n)]
        b=1j**((-abs(d)-d)%4)
        u=(-1)**(n*(n-1)//2)*eps**n
        assert t*u*b==((-1)**(n//2) if n%2 else
                        (-1)**(n//2+1)*eps*(1 if d>0 else -1))
for Q in [3,5,7,11]:
    def lines(m):
        return (Q**m-(-1)**m)*(Q**(m-1)-(-1)**(m-1))//(Q**2-1)
    for m in range(3,12):
        assert Q*(1+Q**2*lines(m-2)) <= 2*lines(m)
    for m in range(1,6):
        # Each coordinate norm has one zero preimage and Q+1 per nonzero.
        vectors=sum(comb(m,k)*(Q+1)**k*((Q-1)**k+(Q-1)*(-1)**k)//Q
                    for k in range(m+1))
        assert vectors==1+(Q**2-1)*lines(m)
assert 21%4==(-3)%4==1
assert all(p%4==3 for p in (3,7))
print("all controls passed")
~~~

### 9. Provenance and limits

The pole-to-lowest-occurrence implication is already Wu's. The Siegel residue, convergent inner product, Howe duality, conservation and compact joint harmonics are existing results. Even multiplicity one for small character lifts has a literature precedent: [Harris, *Cohomological automorphic forms on unitary groups, II*, correction E.1, p. 4](https://webusers.imj-prg.fr/~michael.harris/periodrelations.pdf#page=4) explicitly invokes [Li, Theorem A](https://doi.org/10.1353/ajm.1997.0017) for rank-one theta lifts. We do not import a split-rank hypothesis on the global definite target from an application of low-rank theory. The contribution here is the direct argument on a given embedding in all these dimensions, the uniform Euler estimates and the norm-frequency formulation including even rank. No priority claim is made for the general line-lift principle.

The restriction $n\ge3$ is real. For $n=2$ the standard point is one, the two unitary entries no longer have a separated extreme, the singleton factor may itself have a pole, and an anisotropic finite plane need not have the subgroup in (4). The forward value is on the boundary of absolute convergence. Neither uniqueness of the distinguished long character nor the present proof extends as stated. Nothing here computes all ordinary local nilpotents or gives a correspondence for an unspecified near-equivalence class.
