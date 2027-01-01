# Definite U(3) over CM pairs, with and without finite ramification

Independent review of [FIELD-CUT-U3-FIELDS](https://github.com/jawest/langlands-atg/blob/c07b711fbf4858b9dac02eb770ef44f46283eb55/research/reductive-reciprocity/FIELD-CUT-U3-FIELDS.md), with a ramified extension of the criterion.

**Review draft.** The finitely unramified calculation survives with its stated spectral and GL inputs. The example over $\mathbf Q(\sqrt{21})$ tests orientation but actually admits a trace-zero unit. Section 5 below gives a field with no such unit and an actual everywhere finite-unramified testing character. For arbitrary CM pairs the same five shapes work with two changes. Use the negative definite Hermitian representative to keep all finite labels on the positive pure form, and retain the local root numbers at ramified places. Even a principal different and the complete conductor ideal cannot in general replace these local constants.

## 1. Exact scope and normalization

Let $F$ be totally real of degree $r\ge1$, $E/F$ quadratic totally imaginary, $\omega=\omega_{E/F}$ and $c$ complex conjugation. Use untwisted standard restriction, $h=|\cdot|_E$ and geometric reciprocity with cyclotomic $e$ corresponding to $h$ and of Hodge–Tate weight $-1$. Fix the comparison isomorphism and take semisimple geometric three-dimensional $R$ of $\Gamma_E$. At one embedding $j$ above each real place let $P_j=-\mathrm{HT}_j$, with embedding labels transported through the comparison. Choose $\delta\ne0$ in $E$ with $\delta^c=-\delta$ and initially take $j(\delta)$ positive imaginary.

The arithmetic inverse below assumes the conventional **two-way** cofinite GL matches for irreducible geometric and cuspidal L-algebraic blocks of degrees two and three over this $E$, with irreducibility and the labelled archimedean comparison as in [the criterion §2](https://github.com/jawest/langlands-atg/blob/c07b711fbf4858b9dac02eb770ef44f46283eb55/research/reductive-reciprocity/FIELD-CUT-U3-COMPLETENESS.md#2-the-precise-gl-input-and-the-sign-of-the-weights). Specifically, in the individually conjugate-self-dual case the exponents give $(z/\bar z)^P$ after central unitarization, whose real twist must be zero by duality. This last conclusion uses strong multiplicity one on the good matches. Rank one uses algebraic class field theory. The spectral inputs and the distinction between published statements and the alternative argument are detailed below. No automatic passage from good matching alone to labelled weights is assumed.

The group of the matrix $-I_3$ is literally the group of $I_3$. Use **$-I_3$ as pure space throughout**. The signed determinant in dimension three is minus the determinant, now 1. At every finite nonsplit place this gives the positive quasi-split space, isometric to $\mathrm{diag}(1,1,-1)$, including at ramified dyadic places. At every real place it is $U(0,3)$, of positive pure sign. See [Chen–Zou, JEMS 27, §§2.1–2.2, pp. 4773–75](https://ems.press/content/serial-article-files/51452?nt=1#page=5) for the local classification and coherence. With $I_3$ instead, the finite sign is $\omega_v(-1)$, potentially negative. For $\mathbf Q(\sqrt{-3})/\mathbf Q$ it is negative at 3. Using positive finite labels and positive definite real labels there would even violate scalar compatibility.

### The conditional inverse

Require distinct $P_j$ at each selected embedding. In decreasing order subtract $(1,0,-1)$ to obtain the highest weight. In every row the good comparison is for the evaluated standard support. Each allowed tensor has multiplicity one. These are representation counts, prior to taking vectors at a level.

* **Generic partitions $3,2+1,1+1+1$.** Require individually conjugate-self-dual irreducible blocks $R_i$ of dimensions $n_i$. For each finite nonsplit $v$ let $M_v$ have as rows the distinct conjugate-orthogonal simple types of the WD sum, including Deligne action, and as columns the multiplicities in the blocks reduced mod two. Use Frobenius semisimplification of WD, with potentially semistable comparison at the coefficient prime. If $b_j$ denotes the block supplying the middle exponent and $\mathbf n=(n_i\bmod 2)_i$, choose determinant-character bits $u_v$ precisely by
$$
 u_v^t M_v\mathbf1=0,\qquad
 \sum_{v\ {\rm finite\ nonsplit}} M_v^t u_v
       =\sum_j e_{b_j}+r\mathbf n \quad\text{over }\mathbf F_2.                 \tag{1}
$$
  Here $e_i$ is a basis vector. Split places have one member. At almost all nonsplit places the good types reduce to one orthogonal unramified line type of odd total multiplicity, so the bit is forced.
* **Double.** For characters $x,y$ require
$$
 R=x\oplus y\oplus xe^{-1},\quad xx^c=e,\quad yy^c=1 .
$$
  Write $X,Y$ for their Hecke characters, $\lambda=Xh^{-1/2}$, $\beta=Y$, $\xi=\lambda/\beta$. Put $d_j=2P_j(x)-1-2P_j(y)$. Then $|d_j|\ge3$ is precisely regularity. The base restrictions of $\lambda,\beta$ are $\omega,1$ by the norm identity and the odd and even real angular exponents. At finite nonsplit places select the supercuspidal member T on a finite set $S$, and the non-tempered quotient Q elsewhere. At split places take the unique Langlands quotient for the evaluated string. The test is
$$
                         (-1)^{|S|}=(-1)^r W(\xi).                             \tag{2}
$$
  Section 4 computes the right side entirely from local data. Q has ordinary restriction $\lambda h^{1/2}+\beta+\lambda h^{-1/2}$, T has $\beta+\lambda\boxtimes S_2$ with the two-dimensional **Deligne** factor. Thus the ordinary WD of T differs from the direct-sum arithmetic evaluation.
* **Triple.** For $R=ye\oplus y\oplus ye^{-1}$ with $yy^c=1$, take $\nu\circ\det$ where $Y(a)=\nu(a/a^c)$. There are no further shapes.

Under the stated inputs these rules are necessary and sufficient. They allow several tensors over one $R$. Conversely each occurring tensor has one semisimple $R$ up to isomorphism. The result concerns matching, not descent of arithmetic data along towers.

## 2. Field and source audit

**Exhaustion and generic marks.** [Chen–Zou, Theorems 2.1, 2.6, Assumption 7.2, Theorem 7.7 and Remark 7.8](https://ems.press/content/serial-article-files/51452?nt=1#page=55) use number fields and in Case U quadratic extensions. The global Witt index here is zero by definiteness at a real place. The rank-zero case qualifies under the first alternative of 7.7. That theorem uses theta packets and cannot simply be cited for (2). The generic multiplicity theorem 2.6 has trivial global character. Elliptic data partition 3 by bare dimensions times Arthur lengths, giving exactly the displayed five possibilities. For generic blocks [Mok, Theorems 2.4.2, 2.4.10, Corollary 2.4.11 and Theorems 2.5.1, 2.5.4](https://arxiv.org/pdf/1206.0882#page=28) give the parity and quasi-split tempered labels. A negative parity would require an alternating pairing on each distinct real angular line of value $+1$ at $-1$, impossible. At finite places a block flip has determinant on each orthogonal multiplicity space given by its column of $M_v$. Other multiplicity factors are connected. The scalar gives the first constraint. By [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13) the negative compact ordered signs are $(-,+,-)$, giving $e_{b_j}+\mathbf n$ per real place. This proves (1). Each real vector has even sum. Reversing the embedding reverses the order and negates the exponents, leaving the middle block fixed. For the original unramified case $r$ is even since $\omega(-1)=1$ globally and the finite characters kill units.

**Auxiliary choice.** In the module-one idèle class group $C_E^1$ the embedded $C_F^1$ meets the infinite circles exactly in the sign tuples. Indeed a principal factor identifying the two representatives is fixed by $c$ at every finite place, hence globally. The embedding is injective by the same argument. Both groups are compact, and the product is closed. Any odd angular powers on the circles agree with $\omega$ on the intersection. Extend the resulting character from the product by compact abelian duality, and trivially along a positive real radial splitting from $F$ (the module squares). The extension $\mu$ restricts to $\omega$, hence $\mu\mu^c=1$. It may ramify. It is smooth at finite places since the compact finite units have profinite image in a circle, necessarily finite. This construction works for all degrees and all signatures of the selected orientations over totally real $F$.

For a binary cusp twist by $\tau_2=\mu$ and set $\tau_3=1$ for a cubic. Regularity and the shifted angular parity make the cusps cohomological and they remain conjugate-self-dual. [Caraiani, Theorems 1.1, 1.2](https://arxiv.org/pdf/1010.2188#page=1) and [Theorem 1.1 at places above $\ell$](https://arxiv.org/pdf/1202.4683#page=1) take arbitrary CM fields. The auxiliary imaginary quadratic field in the proof is no hypothesis on $E$. Their comparison uses $\Pi\tau_n h^{(1-n)/2}$. Correct by the algebraic avatar of $\tau_n^{-1}h^{(n-1)/2}$, integral also for $n=2$ by odd angular parity. Chebotarev identifies the semisimple global result with the input, and finite compatibility retains monodromy. For extension to the full unitary L-group, [Barnet-Lamb–Gee–Geraghty–Taylor, Theorem 2.1.1(1)–(2)](https://arxiv.org/pdf/1010.2561#page=33) on $(\Pi\mu,1)$ gives the symmetric binary pairing valued in $e^{-1}$ over $E$ and the correcting line contributes $e$. The odd simple cases follow by dimension and the exchanged string lines pair hyperbolically. The symmetric forms on the multiplicity-one factors and the hyperbolic pairs are unique up to the commutant over algebraically closed coefficients. This gives the symmetric conjugate pairing required by the pinned inverse-transpose action.

In the reverse direction compact ordinary parameters force the generic weights just used. The triple determinant is forced since at one good split prime its spherical member kills the derived group. Strong approximation for simply connected $SU_3$ off this isotropic place gives global derived invariance (apply to each right translate), and the determinant has a diagonal section. The three support patterns are distinguished by good absolute exponents $0$, $\{0,\pm1/2\}$ and $\{0,\pm1\}$. Split primes suffice for uniqueness since nonsplit unramified primes upstairs have norm squared and density zero. The real and finite tests use no large-residue restriction.

## 3. Exactly where the double formula enters

[Bellaïche–Chenevier, Astérisque 324, A.9 p. 280 and A.10 pp. 282–84](https://www.numdam.org/item/AST_2009__324__R1_0.pdf#page=293) fix a CM extension **of number fields**, carry this notation into A.10, and assume compactness at every archimedean place for the concluding formula. Page 283 assigns minus at each compact place and at precisely the finite nonsplit supercuspidal choices. It excludes half-weights $\pm1/2$. The stated product equals the root number of the normalized character. Its local paragraph writes $\mathbf Q_l$, which by itself cannot verify the general local case. I rely on their published account of [Rogawski, The multiplicity formula for A-packets, §1, Theorem 1.2](https://mathscinet.ams.org/mathscinet/article?mr=1155235), including the compact packet description, together with spectral exhaustion. I did not independently inspect the 1992 chapter. [Bakić–Horawa–Li-Huerta–Sweeting, §3.6, Theorem 3.11 and proof](https://math.mit.edu/~sdlh/papers/aws.pdf#page=14) independently locate the anisotropic reference and the spectral list in the 1990 book p. 202. Their projective result tests $\xi=\chi^3$ and does not establish the arbitrary-center case by itself.

Normalize the singleton to 1 by twisting away $\nu\circ\det$, $Y(a)=\nu(a/a^c)$ by global Hilbert 90. The Levi determinant contributes $\beta(a)\nu(t)$ on $\mathrm{diag}(a,t,\bar a^{-1})$. Hence undoing the twist sends $\xi[2]+1$ to $\lambda[2]+\beta$ and preserves multiplicities. No cube root is taken. The compact signs now give (2).

At any finite nonsplit completion use [Haan, Pacific J. Math. 286, (2-1), Theorem 3.2, (3-1)–(3-3), pp. 73–74, 78–80](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=12). These are characteristic-zero local fields, including ramification and dyadic residue by p. 78 n. 1. Take skew target $\delta(-I_3)$ of sign $\omega_v(\delta^{-3}(-1)^3\det(-\delta I_3))=1$, splittings $\lambda,\lambda^3$, source line parameter $\Phi=\beta\lambda^2$. The test is $b=\epsilon(1/2,\xi^{-1},\psi_v\mathrm{Tr}(\delta\,\cdot))$. Conjugation inverts both character and additive character, so $b^2=1$. Source signs $b,-b$ give Q,T respectively and the singleton bit is the source sign times $b$. For T the other bit is also minus by the scalar constraint. This calculation separates T from the discrete submodule in the principal series with the same tempered parameter. It checks the local lifts and labels, not their global multiplicity.

### Alternative to the compact citation

There is also a repair of the [two-real-place comparison, §§3–4](https://github.com/jawest/langlands-atg/blob/c07b711fbf4858b9dac02eb770ef44f46283eb55/research/reductive-reciprocity/FIELD-CUT-U3-REFEREE.md) that works even for odd $r$. This argument uses additional inputs, in particular the [Atobe et al. preprint, Hypotheses 5.1.1, C.0.1, Theorems 5.4.1 and C.4.3](https://arxiv.org/pdf/2410.13504#page=102) with the requisite tempered endoscopic identities, and [Mœglin–Renard, (1.1)–(1.4), Theorem 1.1](https://arxiv.org/pdf/1804.06121#page=4). It should not be advertised as following from Chen–Zou 7.7 alone.

1. On the quasi-split group the finite co-tempered construction gives labels $++$ for Q and $--$ for T. Indeed after swapping the two $SL_2$'s, the negative pair is supercuspidal by the local calculation and stays so under Aubert duality. The positive pair has nonzero derivative at $\lambda h^{1/2}$ by C.4.3. This is its only Jacquet term by the stable twisted Jacquet diagram (Appendix C.3) and positivity, since the transferred $\mathrm{St}_2(\lambda)+\beta$ has only this positive exponent and Casselman's criterion excludes nonpositive ones. Thus its Aubert dual is the quotient of $\lambda h^{1/2}\rtimes\nu$. The label correction in 5.4.1 is trivial at the Arthur involution, already generating the scalar quotient. This argument uses quasi-split packets only.
2. On $U(2,1)$ put the length-two interval on the positive side and the isolated entry on the negative side. Its signs are $(-,-)$ on the two blocks. **On $U(0,3)$ they are also $(-,-)$** after multiplying the two adjacent alternating signs and retaining the isolated end sign. This equality holds place by place. By [Mok 2.5.2](https://arxiv.org/pdf/1206.0882#page=32) and [Chen–Zou Proposition 5.4](https://ems.press/content/serial-article-files/51452?nt=1#page=24), the quasi-split tensor occurs exactly for (2), since each block receives $W(\xi)$.
3. Lift to $U(5,5)$ by [Chen–Zou §§3.1–3.3, Theorem 3.1, (4.2), Theorem 6.3](https://ems.press/content/serial-article-files/51452?nt=1#page=15). Their range index is 4, strictly greater than 3. Use $\chi_V=\mu$ and $\chi_W=\mu^{2N}$ with $N$ large, so after twisting the three old entries by $\chi_V/\chi_W$ they lie strictly to one side of the new $\chi_V[7]$ interval at every real place. The archimedean ordinary lift pulls back the three singleton signs by Theorem 6.3. For the upper Arthur comparison, adjacent opposite labels force the two entries onto the same side by the singleton rule $(-1)^{b+q'}$ with $b$ preceding coordinates and $q'$ the negative-side bit. Their consecutive exponents yield equal inducing weights after subtracting the half-sum. Refinement inside the compact two-dimensional factor therefore gives its determinant power in one degree, and induction in stages recovers the merged module. The sign exponent $2b+q'_{\rm total}+1$ is the sum of the two singleton exponents mod two, as in the cited real formula and [Ichino §5.3.2](https://arxiv.org/pdf/2002.09148#page=14). Thus replacing each real lift preserves the two old signs and also the long sign by the scalar relation. If a compact entry were singular, cancelling the common long interval in the two infinitesimal-character multisets would force repeated compact shifted weights. The finite pure spaces are isometric. The upper multiplicity formula preserves occurrence, and the outer terms in the inequalities of 3.1 coincide on the compact quotient.
4. At a prescribed nonsplit finite place both Q and T can occur in examples satisfying (2) by changing one other inert place. Scale the negative definite space by a totally positive global scalar locally a nonnorm there, possible by weak approximation even at ramified places. This leaves the group and functions unchanged. The two pairs of lifts for the two local spaces are disjoint by the low-rank correspondence over all isometry classes in Chen–Zou §3.2. Their upper good support is unchanged. The co-tempered upper packet has distinct good blocks of lengths $2,1,7$, hence precisely four characters after scalar quotient. Thus the four lifts exhaust it. The two old generators form a basis modulo the scalar, so changing one finite choice changes the global upper character. Comparison with an admitted tensor differing there rules out the other parity. Split entries are unique and the real compact entry was forced. This proves exhaustion with the extra inputs. No strong approximation on ideal classes or auxiliary field embedding is needed.

## 4. A root-number formula for every different

Use the global trace character with positive exponential at infinity, scaled upstairs by $\delta$. At finite $v$ write $D_v$ for the absolute different exponent of $F_v$, and at nonsplit $w$ put $a_w=a(\xi_w)$, $t_w=v_w(\delta)$. The half-norm does not affect $a_w$, so it can be computed from the WD of $xy^{-1}$ also above $\ell$. Write $U$ for the unramified inert places and $B$ for the ramified ones. Then the exact replacement is
$$
 (-1)^{|S|}=
 (-1)^{r+\#\{j:d_j>0\}+\sum_{v\in U}(a_w+D_v+t_w)}
 \prod_{v\in B} W_w,\qquad
 W_w=\epsilon(1/2,\xi_w,\psi_v\mathrm{Tr}_{E_w/F_v}(\delta\,\cdot)).          \tag{3}
$$
For computation put $m_w=e(w/v)D_v+v_w(\mathfrak D_{E_w/F_v})+t_w$ and $\Psi_w=\psi_v\mathrm{Tr}(\delta\,\cdot)$, trivial on $\mathfrak p_w^{-m_w}$ and no larger ideal. For $a=a_w>0$ choose any $c_w$ of valuation $a+m_w$. Tate's local functional equation gives
$$
 W_w=\xi_w(c_w)q_w^{-a/2}
 \sum_{u\in(\mathcal O_w/\mathfrak p_w^a)^\times}
                 \xi_w^{-1}(u)\Psi_w(u/c_w).
$$
For $a=0$ take just $\xi_w(c_w)$. The formula follows by Fourier transforming the inverse unit character extended by zero, whose transform is supported at valuation $-a-m_w$ by primitivity. Changing $c_w$ by a unit reindexes the sum. Each $W_w$ is a sign by conjugation and the inverse-character functional equation. This uses local generators only. See Tate, *Fourier analysis in number fields and Hecke's zeta-functions*, §§2–3 for the functional-equation method.

At infinity the unscaled complex factor is $i^{|d_j|}$, and scaling multiplies it by $i^{d_j}$. For odd $d_j$ their product is minus precisely for $d_j>0$. The split pair has inverse characters and opposite additive characters, giving one. At $v\in U$ strip off the unramified quadratic twist of $E_w^\times$, contributing $(-1)^{a_w+D_v+t_w}$. The remaining character $\alpha$ kills base scalars. Remove the base scaling to reduce to a trace-zero unit $\delta_0$ and base additive conductor zero. At positive level $a$, group the Gauss sum by base unit orbits. Each orbit contributes
$$
 q_v^{-a}\alpha^{-1}(u)
 \left(q_v^a[\,T(u)=0\bmod\mathfrak p_v^a\,]-
 q_v^{a-1}[\,T(u)=0\bmod\mathfrak p_v^{a-1}\,]\right),
 \quad T(u)=\mathrm{Tr}(\delta_0 u).
$$
At every positive level the kernel is the base line by perfect pairing, containment and cardinality. The first term sums to 1 and the second vanishes by primitivity on the reduction kernel, using the whole quotient for $a=1$. At level zero the remainder is trivial. This proof works in residue characteristic two. The same perfect-pairing shortcut fails for a ramified extension.

For $B=\varnothing$, evaluation on $-1$ gives $r$ even. The quadratic root number is $+1$ by the completed zeta quotient. Its archimedean product is $i^r$, its finite product $(-1)^{\sum_U D_v}$, hence $\sum_U D_v\equiv r/2$. The stable ideal $(\delta)$ descends to $J_\delta$, $J_\delta^2=(-\delta^2)$, and $(-1)^{\sum_U t_w}=\omega_f(J_\delta)$. This proves exactly the draft formula. For $E=F(i)$ one may indeed take $i$, including after totally real extension from the indicated squarefree $d\equiv3\bmod4$ fields by finite étale base change. For ramified pairs an odd ramified valuation already obstructs ideal descent. Even if the valuation is even, $\omega_f$ need not be an ideal character on arbitrary finite idèles.

Replacing $\delta$ by $a\delta$ for $a\in F^\times$ multiplies each finite factor by $\omega_v(a)$, including at ramified places. The product is the parity sign of the negative real embeddings of $a$, exactly canceled by the corresponding reversals $P_j(x)\mapsto1-P_j(x)$, $P_j(y)\mapsto-P_j(y)$. Weak approximation realizes any orientation. This is why a local change of trace-zero generator cannot simply be ignored in a global product.

## 5. Falsification tests

### An unramified extension with no trace-zero unit

In the draft's third row $(3+\sqrt{21})/2$ has norm $-3$ and generates the prime over 3. Dividing $\sqrt{-3}$ by it gives a trace-zero unit and reverses one orientation. Thus the computed bit 1 is correct but does not detect nonprincipality. The other two rows also pass. The different generators $2\sqrt3,2\sqrt7$ have valuation two at the dyadic prime, which is inert in the first relative extension and split in the second, and the odd ramified base prime contributes one in each.

Instead take
$$
 F=\mathbf Q(\sqrt{165}),\qquad E=\mathbf Q(\sqrt{-3},\sqrt{-55}),\qquad \delta=\sqrt{-3}.
$$
The discriminant product $(-3)(-55)165=165^2$ gives finite unramifiedness. The ramified base primes over 3, 5, 11 are all relatively inert, by the nonsquares $-55\bmod3$ and $-3\bmod5,11$. Thus $\sum_U D_v=3$ and $J_\delta=\mathfrak p_3$ has bit 1. It cannot be principal. An element of norm $\pm3$ would give $a^2-165b^2=\pm12$, impossible modulo 5. All trace-zero elements are $F$-multiples of $\delta$, so no trace-zero unit exists.

There is a genuine test string with $\beta=1$ and $\xi$ unramified at all finite places, of angular powers $(3,3)$ in the indicated orientation. Here is the extension check, since arbitrary angular interpolation alone would permit extra ramification. On principal ideals prescribe inverse infinite phase, and on extended base ideals prescribe $\omega_f$. If $(t)$ is extended, $t^c/t$ is a unit of modulus one everywhere, hence in $\mu_6$ (the quadratic subfields and the biquadratic Galois group exclude larger cyclotomic fields). Modulo multiplication by $\mu_6$ this ratio is $1$ or $-1$, so $t$ is a base scalar times a root of unity times either 1 or $\delta$. The phases kill $\mu_6$ since both orientations agree on it. They match $\omega_f$ on base scalars by oddness and on $\delta$ since $i^6=-1=\omega_f(\mathfrak p_3)$. This also checks the units. The prescriptions therefore extend to the full ideal group by divisibility of the circle. Taking $X=\xi h^{1/2}$ gives integral powers $(2,-1)$ at each complex place and the regular evaluated list $(2,1,0)$. Formula (3) gives $W=+1$, so the empty switch set occurs. Dropping $J_\delta$ predicts the opposite.

### Same conductor, opposite answers over a principal CM field

Take $F=\mathbf Q$, $E=\mathbf Q(\sqrt{-3})$, $\delta=\sqrt{-3}$ positive imaginary, $\zeta=(1+\delta)/2$. This field has class number one by the Minkowski bound. Give $\xi$ angular power 5, residue character the Legendre character at 3, and at split 7 the pair $\chi_m,\chi_m^{-1}$, choosing the first prime by $\delta\equiv2$ and $\chi_m(5)=\exp(2\pi i m/6)$, for $m=2,5$. Take unramified units elsewhere. On $\zeta$ the exponent mod six is $5+3+2m=0$ in both cases, since $\zeta$ reduces to $-1$ at 3 and 5 at the first prime over 7. Thus these compact data extend uniquely by the principal ideal rule. Their restrictions to the base agree with $\omega$ on all compact units and at infinity, hence everywhere by class number one of $\mathbf Q$. They have the same conductor at every prime and the same regular list $(3,2,0)$ with $\beta=1$.

The split evaluation on $\delta$ is $(-1)^m$. Global triviality gives $\xi_3(\delta)=i^{-5}(-1)^m$. At 3 the different exponent, $t_w$ and $a_w$ are all 1. Take $c_w=\delta^3$. The trace of $\delta u/c_w$ is $-2u/3$ for integer representatives. With negative finite exponential the normalized quadratic sum is $-i$. Hence $W_3=-i\,\xi_3(\delta)^3$, giving $+1,-1$ respectively. The real contribution is minus, so the two global root numbers are $-1,+1$. Equation (2) admits the empty set only for $m=2$. The change is invisible to conductor exponents, even when all split conductors are supplied. It is visible to the full local WD character.

### A genuinely nonprincipal relative different

Let $F=\mathbf Q(\sqrt{10})$, $E=F(\sqrt{-15})$. The other imaginary quadratic subfield is $\mathbf Q(\sqrt{-6})$. The discriminant ratio $40\cdot15\cdot24/40^2=9$ gives tame ramification at both primes above 3, which split in $F/\mathbf Q$ and ramify upstairs by the odd valuation of $-15$. Thus
$$
 (\sqrt{-15})=\mathfrak p_5\mathcal O_E\,\mathfrak D_{E/F}.
$$
The base prime $\mathfrak p_5$ is nonprincipal since $a^2-10b^2=\pm5$ fails after reduction modulo 5 and division by 5. Indeed, writing $a=5c$ gives $-2b^2\equiv\pm1\bmod5$, impossible. It stays nonprincipal upstairs. A generator would have conjugate ratio in $\mu(E)=\{\pm1\}$ by the same unit argument. A real generator would descend and an imaginary generator would have odd valuations above 3. Both are impossible. Hence the different itself is nonprincipal. Formula (3) still applies using separate local $c_w$ at the two ramified primes.

### Arithmetic reproduction

The checks below test the residue obstructions, unit phases, quadratic sums and parity. They do not verify the endoscopic theorems.

~~~python
from cmath import exp, pi
def squares(p):
    return {a*a%p for a in range(p)}
assert (-3)*(-55)*165 == 165**2
for a,p in [(-55,3),(-3,5),(-3,11)]:
    assert a%p not in squares(p)
assert not ({12%5,(-12)%5} & squares(5))
assert (1+1+2)%2 == 0
assert (40*15*24)==9*40**2
assert not ({1,4} & {(-2*s)%5 for s in squares(5)})
assert pow(5,3,7)==6 and pow(5,2,7)!=1
g=sum(s*exp(2j*pi*2*u/3) for u,s in [(1,1),(2,-1)])/3**0.5
assert abs(g+1j)<1e-12
for m,expected in [(2,1),(5,-1)]:
    assert (5+3+2*m)%6==0
    local=(1j**(-5)*(-1)**m)**3*g
    assert abs(local-expected)<1e-12
    print(m,"W3",expected,"W",-expected,"switch parity",int(expected<0))
~~~

**Boundary.** The explicitly computed string characters use rank-one reciprocity. Their occurrence uses the indicated spectral formula. The full geometric inverse retains the two higher-rank GL hypotheses. The direct compact citation is a published account of Rogawski, while the alternative path relies on the additional packet comparisons listed in §3. Neither conductor arithmetic nor generic multiplicity alone settles the nongeneric spectrum.
