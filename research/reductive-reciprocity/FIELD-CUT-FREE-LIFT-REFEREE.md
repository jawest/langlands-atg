# Geometric lifts of projective unitary sections with prescribed multiplier

## Referee conclusion

The free determinant theorem in [the candidate at da69f24, §§1–5](https://github.com/jawest/langlands-atg/blob/da69f24d3baac2aecf105796a8c94c0354f9e54b/research/reductive-reciprocity/FIELD-CUT-UNITARY-FREE-LIFT.md) survives. Its sign depends on the linear group. The cyclotomic unitary $C$-group in **every** degree requires a symmetric form at every real place. The pinned $L$-group in even degree requires an alternating form there. Each of these necessary conditions suffices, including at coefficient prime two. The two sets of liftable projective sections in even degree are disjoint.

We give a proof with a variable multiplier, then an exact test for fixing the determinant on the CM field. No regularity, purity, irreducibility, class number, automorphy or conjectural reciprocity input enters. Coefficients are characteristic zero, with finite enlargement allowed. The word geometric here means finitely ramified and de Rham at the coefficient places. There is no assertion of crystallinity, fixed conductor, a lift over an originally chosen coefficient field or compatibility across primes.

## 1. Statement in coordinates

Let $E/F$ be a CM quadratic extension of a totally real number field, $\Gamma_K$ the absolute Galois group of $K$, and $c$ the nontrivial element of $\mathrm{Gal}(E/F)$. Take $n\ge1$, $\ell$ arbitrary, and $J^t=\varepsilon J$ invertible over a finite extension of $\mathbf Q_\ell$. Put $\theta(X)=J X^{-t}J^{-1}$. Fix a continuous homomorphism
$$
 s:\Gamma_F\longrightarrow PGL_n(\overline{\mathbf Q}_\ell)\rtimes_\theta\langle c\rangle
$$
above the given quotient, defined over finite coefficients, finitely ramified, with $\mathrm{Ad}s|_{\Gamma_E}$ de Rham above $\ell$. For every real conjugation $c_v$ write $s(c_v)=([A_v],c)$ and $B_v=A_v J$. Then $B_v^t=\epsilon_v B_v$ with $\epsilon_v=\pm1$. Indeed $B_v B_v^{-t}$ is scalar, and transposing twice gives the assertion. Scaling and congruence preserve the sign, as does dualizing the form.

**Theorem 1.** Let $\delta$ be any geometric character of $\Gamma_F$ over finite coefficients and $m\in\mathbf Z$. Give $GL_n\times\mathbf G_m$ the involution
$$
 (X,d)\longmapsto(d^m\theta(X),d).
$$
A lift of $s$ to the resulting semidirect product with second coordinate $\delta$, finitely ramified and geometric on restriction to $\Gamma_E$, exists exactly when
$$
                  \delta(c_v)^m\varepsilon\epsilon_v=1
                  \qquad(v\mid\infty).                         \tag{1}
$$
Here the matrix coordinate on $\Gamma_E$ is denoted $R$. In particular
$$
 R(c_v h c_v^{-1})=\delta(h)^m B_v R(h)^{-t} B_v^{-1}\qquad(h\in\Gamma_E).
$$
If desired, de Rhamness for every algebraic representation of the whole target over $F$ follows by restriction and finite descent.

The test follows in one direction by squaring the lifted complex conjugation. Its matrix square in the semidirect product is $\delta(c_v)^m\varepsilon B_v B_v^{-t}$. No scalar adjustment affects it.

### Identifying the two groups

Use the pinned $\Phi_n$ with $\varepsilon=(-1)^{n-1}$. For the linear $L$-group take $m=0$ and discard $d$. For the $C$-group the connected part is
$$
 (GL_n\times\mathbf G_m)/\langle((-1)^{n-1}I,-1)\rangle,
 \qquad (g,z)\longmapsto (X,d)=(g z^{1-n},z^2).
$$
This is an isomorphism to the product. The inverse over a square root of $d$ is independent in the quotient of the choice of root. The original action $(g,z)\mapsto(\theta(g),z)$ becomes the action of Theorem 1 with $m=1-n$. Take $\delta=\chi_\ell$, the cyclotomic character. Its value at every real conjugation is $-1$. Thus (1) becomes $\epsilon_v=+1$. On $\Gamma_E$ the pairing multiplier is $\chi_\ell^{1-n}$. For odd $n$ the correspondence with the $L$-lift multiplies its matrix by $\delta^{(1-n)/2}$ on all of $\Gamma_F$. For even $n$ no analogous scalar correction changes the real square.

The projective convention itself can be changed from $J$ to $J'$ by replacing the outside $[A]$ by $[AJ(J')^{-1}]$. Products of two outside values agree projectively since the discrepancy is scalar. This keeps $B$ unchanged. Changing a projective presentation therefore cannot remove (1).

Compare [Buzzard–Gee, §8.3](https://www.ma.imperial.ac.uk/~tsg/Index_files/bgagsvn.pdf#page=39) and [Berger–Weiss, Prop. 2.15 and proof, pp. 11–12](https://arxiv.org/pdf/2009.13980#page=11). The latter's displayed bijection in the linked version prints $\chi^{n-1}$ in item 2 and uses $\chi^{1-n}$ in the proof. The coordinate computation above fixes the exponent for $X=gz^{1-n}$. For general $d$, the sign equation is $BB^{-t}=(-1)^{n-1}d(c_v)^{n-1}I$. Substitution of $-d(c_v)$ for that scalar works for even $n$ or cyclotomic $d$, and fails for odd $n$ with $d(c_v)=+1$. Already $n=3$, $d=1$, and the tautological outside element exhibit the failure. In the auxiliary group with action $(X,u)\mapsto(u X^{-t},u)$ the change on the outside component includes $(\Phi_n,(-1)^{n-1})$. Thus the raw second coordinate there is $d^{1-n}\omega_{E/F}^{n-1}$, where $\omega_{E/F}$ is the quadratic character. A multiplier convention sending the auxiliary outside generator to $-1$ adds a further $\omega_{E/F}$. Neither changes the restricted multiplier. These comparisons use only the group formulas.

## 2. The full continuous obstruction

Choose normalized continuous determinant-one matrix representatives $A_g$ of the projective coordinates, with $A_1=1$. The finite étale isogeny admits such local choices after extending coefficients around each image point by the local inverse function theorem. Compactness and clopen refinement give a single finite field extension. Likewise choose a continuous cochain $t_g^2=\delta(g)^m$ with $t_1=1$. On a sufficiently small unit neighborhood the root is analytic even at two. No multiplicativity of $t$ is assumed.

Take $M_g=t_g A_g$. For $e(g)=0,1$ according to the component, the defect
$$
 M_g\,\delta(h)^{m e(g)}\theta^{e(g)}(M_h)M_{gh}^{-1}
$$
is scalar. Its determinant squared is one by $(\det M_g)^2=\delta(g)^{mn}$ and $2e(g)+(-1)^{e(g)}=1$. It therefore defines a continuous cocycle in $\mu_{2n}^-$ with **coefficient** roots acted on by inversion outside $\Gamma_E$. There is no cyclotomic action on these scalars.

In fact for discrete $A=\mathbf Q/\mathbf Z$ with trivial action there is an isomorphism
$$
 H^2(F,A^-)\xrightarrow{\sim}\bigoplus_{v\ {\rm real}} H^2(F_v,A^-)
                 \simeq\bigoplus_{v\ {\rm real}}\mathbf Z/2 .
$$
Use the diagonal and difference sequence $0\to A\to\mathrm{Ind}_E^F A\to A^-\to0$. Shapiro gives the outer terms $H^2(E,A)=0$ by Tate and $H^3(E,A)=0$ since $E$ has no real places. Hence the connecting map is an isomorphism to $H^3(F,A)$, detected isomorphically at the real places. Locally the induced module comes from the trivial group, giving the same connecting isomorphism. See [Newton–Thorne, proof of Lemma 5.8, p. 1964](https://ems.press/content/serial-article-files/32858#page=46) and [Patrikis, Thm. 2.1.1](https://arxiv.org/pdf/1207.6724#page=19). This argument concerns the direct limit of torsion coefficients. It does not kill the obstruction with a fixed finite kernel.

Under (1) all real restrictions vanish. Identify $A$ with the discrete coefficient roots and correct the defect by a continuous cochain in $A^-$, necessarily of finite image. Write $R_0$ for the resulting restriction and $\Delta=\det R_0$. Then
$$
                  \Delta^2=\delta^{mn}|_{\Gamma_E}\cdot\eta
$$
for a finite character $\eta$. The lift is finitely ramified. Away from the ramification of $E/F,s,\delta,\eta$, inertia acts through scalars of order dividing $2n$. One open normal subgroup avoiding all nonidentity such matrix values at identity component and $d=1$ suffices. Its fixed field ramifies at only finitely many places.

For the original $m=0$ one can omit $t_g$ and use $\mu_n^-$. In general we retain the square throughout. A character whose square is de Rham need not itself be de Rham.

## 3. The labelled obstruction over the period field

Use geometric local reciprocity and $P=-{\rm HT}$, so $P(\chi_\ell)=1$. A character equal on small local units to $x\mapsto\prod_\tau\tau(x)^{k_\tau}$ has $P_\tau=k_\tau$ and an invariant period $y$ with $\lambda(g)g(y)=y$ of $t$-valuation $-k_\tau$ in the corresponding factor. Indeed decompose on units into labelled Lubin–Tate characters, leaving a potentially unramified factor. Compare [Lin, Appendix A.3, Lemmas 17–18, p. 2465](https://ems.press/content/serial-article-files/29311#page=25), [Conrad, Prop. B.4 and proof, pp. 35–37](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=35) with arithmetic reciprocity inverted, and [Fontaine–Ouyang, §5.2](https://math.stanford.edu/~conrad/252Page/handouts/galoisrep.pdf#page=147) for the filtered comparison. Conversely a de Rham character is locally algebraic by the Hodge–Tate character theorem recalled in Conrad's proof. The direct sign control is $y=t^{-1}$ for $\chi_\ell$.

Fix $K=E_w$ above $\ell$ and finite Galois coefficients $L$ containing all images of $K$. With $K$ embedded in the period field, a factor of $B_{\rm dR}\otimes_{\mathbf Q_\ell}L$ indexed by $\sigma:L\hookrightarrow\overline{\mathbf Q}_\ell$ has label $\tau=\sigma^{-1}|_K$. Work on a finite local extension fixing those factors. Since $\mathrm{End}R_0=1\oplus\mathrm{Ad}s$ is de Rham, its invariant algebra in each factor becomes a full matrix algebra over $B_{\rm dR}$ by comparison. It is central simple by scalar descent. Further finite extension splits these finitely many algebras. Realize invariant matrix units by conjugation with $X\in GL_n(B_{\rm dR})$. Their invariance gives
$$
 R_0(g)g(X)=a_gX,\qquad a_g^n=\Delta(g)g(D)/D,\qquad D=\det X.
$$
Coefficient embeddings are implicit here. Define $d_\tau=v_t(D)\bmod n$. After common extension any other system differs by conjugation over the invariant base field, by Skolem–Noether. The remaining ambiguity in $X$ is scalar. Constants have valuation zero, hence the residue is well defined. Two $\sigma$ giving the same label are related by Galois transport fixing $K$, carrying the basis by the field action and a constant representation matrix. This also proves independence after enlarging coefficients.

For the conjugate label $\bar\tau$ transport through the isomorphism of the two completions, using an outside lift sending one place to the other. At a nonsplit place take an outside element in the decomposition group. Conjugation of $R_0$ gives its dual up to a constant matrix and the scalar $\delta^m$, which disappears on endomorphisms. The transported dual basis uses $X^{-t}$, so
$$
 d_{\bar\tau}=-d_\tau\bmod n,\qquad p_{\bar\tau}=p_\tau,\quad
 p_\tau=P_\tau(\delta|_{\Gamma_E}).
$$
This uses no Hodge–Tate weights of $R_0$ itself.

Choose integers
$$
 k_\tau\equiv-2d_\tau-mn p_\tau\pmod{2n},\qquad
 k_{\bar\tau}=-k_\tau.                                         \tag{2}
$$
The congruences agree because the two $mn p_\tau$ terms sum to a multiple of $2n$. No label is fixed by CM conjugation.

## 4. Taking the root before extending the character

**Lemma.** Given any paired opposite integral weights $k_\tau$ and positive integer $r$, there is a continuous finite-coefficient character $\beta$ of $\Gamma_E$, unramified away from $\ell$, with $\beta^c=\beta^{-1}$ and $\beta^r$ locally algebraic of weights $k_\tau$ in the $P$ convention.

Put $T=\ker(N_{E/F}:\mathrm{Res}_{E/F}\mathbf G_m\to\mathbf G_m)$ and $q(x)=x/x^c$. On the product over $\ell$ define $f(z)=\prod_{\tau\in\Phi}\tau(z)^{k_\tau}$ for a choice of one embedding from each pair. Its pullback has all the specified unit exponents. At a split place $q(x,y)=(x/y,y/x)$, so the second coordinate contributes the opposite weight. At a field place this is the same computation with $x^c$ in the same field. We only require that sufficiently small units map into a small open subgroup of $T$. In particular surjectivity of $q$ on units is unnecessary. For example at $\mathbf Q_2(i)/\mathbf Q_2$, $q(1+i)=i$ has no unit preimage since all preimages differ by $\mathbf Q_2^\times$ and have odd normalized valuation.

Choose an open subgroup $U_\ell$ of the maximal compacts so deep that
$$
 v_\ell(f(z)-1)>v_\ell(r)+1/(\ell-1),\qquad
 b(z)=\exp(\log(f(z))/r)
$$
is defined there, with $v_\ell(\ell)=1$. Then $b^r=f$. Shrink to avoid the finitely many nonidentity diagonal roots of unity of $E$. Prescribe $b$ on $U_\ell$ and one on the real torus and all maximal compacts elsewhere. This open product meets $T(F)$ trivially by Kronecker's theorem, so extend trivially across $T(F)$.

For clarity, modulo all maximal compacts the finite valuations are the free group on oriented split primes, one orientation per pair. A divisor on those chosen primes principal in $E$ gives exactly its vector via $q$ on a generator. Thus the remaining index before shrinking is at most the class number of $E$. Shrinking costs finite index. This proves also that
$$
                C=T(\mathbb A_F)/(T(F)T(F_\infty))
$$
is profinite. Indeed the rational points modulo infinity have discrete closed image in the finite adeles by the same small subgroup argument, and a compact open product has finite index in the quotient. Extend $b$ through the finite quotient by adjoining one generator at a time and taking a root of the value of its first power lying in the previous subgroup. The resulting character is continuous and needs only finitely many algebraic adjunctions. Pull back along $q$ and use global reciprocity. Compactness of the target image ensures passage to the profinite quotient. Outside $\ell$ all local units map into maximal compacts. This proves the lemma, even when $\ell\mid r$.

### Finishing Theorem 1

Use $r=2n$ in the lemma with (2). In the chosen factor take periods $y_0,y_1$ for $\Delta^2,\beta^{2n}$ respectively, with valuations $-mn p_\tau,-k_\tau$. Then
$$
 (\beta(g)a_g)^{2n}=\frac{g(Z)}{Z},\qquad
 Z=D^2/(y_0 y_1),\qquad v_t(Z)=2v_t(D)+mn p_\tau+k_\tau.
$$
The valuation is divisible by $2n$. The remaining unit has a $2n$-th root by Hensel in $B_{\rm dR}^+$, with algebraically closed residue field of characteristic zero. This step uses the $t$-adic valuation even when $\ell\mid 2n$. Write $Z=u^{2n}$. The ratio of $\beta(g)a_g$ to $g(u)/u$ is a continuous finite-valued cocycle, trivial on an open subgroup. For an explicit continuity check, reduce the rescaled matrix modulo the period uniformizer as in the [leading-coefficient test](FIELD-CUT-SU3-PERIOD-REFEREE.md#exact-local-criterion), which works for the order $2n$ error as well. The matrix $X/u$ is now an invariant basis for $\beta R_0$. Take a common finite Galois local extension for all factors. Semilinear descent of the full invariant module along this extension gives de Rhamness over the original local field.

One real conjugation splits $\Gamma_F\to\langle c\rangle$. Assign scalar one to it and $\beta$ to $\Gamma_E$. The inversion identity gives a scalar crossed homomorphism on $\Gamma_F$, which twists the whole section and fixes $\delta$. This proves sufficiency. The only global coefficient extensions were for cochain choices, finitely many roots of unity, the embedding fields and the finitely many character extensions. Local splitting fields, comparison matrices and roots inside the period field never become required global coefficients. If the projective Zariski closure on $\Gamma_E$ is reductive, the linear closure is reductive since its unipotent radical would be scalar. Thus semisimplicity in that case also survives.

**Weight consequence.** The possible labelled determinant weights $s_\tau$ of geometric lifts are exactly
$$
 s_\tau\equiv-d_\tau\pmod n,\qquad s_\tau+s_{\bar\tau}=mn p_\tau .
$$
Indeed the constructed weights are $(mn p_\tau+k_\tau)/2$. Every allowed system gives (2) by $k_\tau=2s_\tau-mn p_\tau$. Two lifts differ on $\Gamma_E$ by an anticyclotomic scalar, geometric because it occurs in the Hom of the two geometric representations. Its determinant contribution has weights divisible by $n$. This also proves necessity independently of the choices in the lemma.

## 5. Fixing a determinant is a different problem

**Theorem 2.** Suppose (1) holds and choose one geometric lift with determinant $\Delta_*$ on $\Gamma_E$. For a geometric target determinant $\Delta'$ on that group put $\lambda=\Delta'/\Delta_*$. A geometric lift with that determinant exists, allowing finite coefficient extension, precisely under the three conditions

1. $\lambda^c=\lambda^{-1}$,
2. as a character of $C$, $\lambda$ kills $C[n]$,
3. every $P_\tau(\lambda)$ is divisible by $n$.

Here $C[n]$ means actual torsion in the quotient, which need not be computed by a list of local unit tests.

To justify the character identification, pull an anticyclotomic Galois character to the ideles of $E$. Its restriction to the ideles of $F$ kills norms, hence is trivial or $\omega_{E/F}$ by the global norm index theorem of class field theory. It is trivial at each real factor because $\mathbf C^\times$ is connected, excluding $\omega_{E/F}$. Local Hilbert 90 makes $q$ onto, also adelically since unit preimages exist at all unramified places for norm-one units (adjust valuations by base uniformizers). Its kernel is the base ideles. The local quotient maps are open, for instance by the surjective differential, and the adelic map is open by the same unramified unit assertion. Global Hilbert 90 identifies the rational images, and archimedean factors disappear. This proves the identification in both directions.

Thus the problem is a geometric $n$-th root in characters of $C$. Necessity follows from the scalar comparison above. For sufficiency define on the closed subgroup $C^n$ the continuous character $\gamma_0(x^n)=\lambda(x)$, well defined by condition 2 and continuous by compactness. We cannot presume that $C^n$ is open. Take an open subgroup $U$ of $C$ small enough that $\exp(\log\lambda/n)$ on $U$ takes values in a torsion-free deep unit group and $\gamma_0$ on $U\cap C^n$ takes values there too. Such a simultaneous shrinking follows from continuity in the subspace topology. The two characters agree on the intersection because their $n$-th powers coincide. Glue and extend over the finite quotient as in §4. The resulting $\gamma$ satisfies $\gamma^n=\lambda$ everywhere since all $n$-th powers lie in $C^n$. It is finitely ramified by the finite scalar argument of §2. On small units it agrees with the algebraic monomial of divided weights by condition 3, since the ratio is continuous of bounded torsion. It is geometric and twists the chosen lift as required.

### Independent obstructions in a single field

Take $F=\mathbf Q$, $E=\mathbf Q(i)$, $n=3$, $m=0$ and the section factoring through the outside generator alone, with trivial initial restriction. Then $C=\prod_p T(\mathbf Z_p)/\mu_4$ where the quotient is diagonal and the notation denotes maximal compacts. This follows by killing split valuations with Gaussian principal generators.

* At inert 11 the norm-one residue group is cyclic of order 12. An order-three character kills $\mu_4$ and detects a local element of order three lifted by Teichmüller. It has all weights zero but cannot be a cube.
* Take $\ell=5$ and choose one of the two split factors. On the compact product use the square of that coordinate at 5 times the character at 2 obtained on $T(\mathbf Z_2)$ by sending $i$ to $-1$ and $q(\mathbf Z_2[i]^\times)$ to one. The latter quotient is of order two by valuation parity and Hilbert 90. The product kills diagonal $\mu_4$. Its weights after pullback are $2,-2$. It kills $C[3]$ because its values lie in $\mathbf Z_5^\times$, which has no order-three element. Thus it has a continuous cube root over finite coefficients but no geometric one.

This also isolates the hazard in deducing de Rhamness from a de Rham power.

### A third obstruction: every local test passes

There is a global condition even after the weight test and **all** individual local lifting tests. In fact it is the same sign that occurs in [the special unitary restriction example](FIELD-CUT-UNITARY-DEFECT-CLASSIFICATION.md). Here we make the determinant connection explicit. No packet theorem is needed for the lifting obstruction.

Write $P=\prod_{v<\infty}T(F_v)[n]$. Then
$$
 \frac{C[n]}{\mathrm{im}(P)}
 \simeq \ker\left(T(F)/T(F)^n\longrightarrow
            \prod_{v<\infty} T(F_v)/T(F_v)^n\right).
$$
Send $[a]$ to $a^n$ modulo rational powers. The kernel assertion follows by dividing by a rational root. Local roots are integral almost everywhere, giving surjectivity. Adding the real places does not change the right side, since powering on a circle is onto. This is exactly the defect already classified in the linked note. It vanishes in the Gaussian case. When the individual local tests pass, condition 2 of Theorem 2 thus has at most **one extra bit**, and the following example requires it.

Take $E=\mathbf Q(w)$, $w^2=-17$, $F=\mathbf Q$, $n=8$. Set
$$
              x=(1+w)/6,\qquad t=16x^8 .
$$
The norm of $x$ is $1/2$, so $t\in T(F)$. The eighth roots of 16 all generate one of $\mathbf Q(i),\mathbf Q(\sqrt2),\mathbf Q(\sqrt{-2})$, hence $t$ has no rational torus root. For a local root take $x$ times an eighth root of 16 of norm two:

* At a split prime use $(y,2/y)$ with $y$ one of $\sqrt2,\sqrt{-2},1+i$ in the base. At least one is available at each odd prime.
* At 2 use $1+i$ since 17 is a dyadic square. At 17 use the base root $\sqrt2$, and likewise at inert primes $\equiv\pm1\bmod8$.
* At inert primes $3\bmod8$ use $1+i$, and at inert primes $5\bmod8$ use $\sqrt{-2}$. The unramified involution gives the required norms.

The resulting finite idèle $a$ has ideal $\mathfrak p/\bar{\mathfrak p}$ for the prime over 3 dividing $1+w$. Indeed the numerator has norm 18 and only one prime above 3 divides it; the denominator contributes once at each. The cyclic class group of order four is generated by either prime over 3 (see the linked calculation). Let $\Omega$ be the ideal character on norm-one idèles obtained by sending $[\mathfrak p]$ to $i$. It is a sign since these ideals have square classes in the class group, i.e. belong to $\mathrm{Cl}(E)^2$. It is trivial on every local maximal compact but $\Omega([a])=-1$. Each local character has a continuous finite-order eighth root: take an unramified root on split valuation groups, and the trivial character elsewhere. Yet no character of $C$ can have eighth power $\Omega$, since $[a]^8=1$.

Let $\eta$ be the pullback under $q(y)=y/\bar y$, viewed by class field theory on $\Gamma_E$. Starting with the pinned $L$-section trivial over $E$ and tautological outside, change the desired determinant from 1 to $\eta$. All labelled weights remain zero and every local lift exists. Theorem 2 rules out a global lift with this determinant.

**The same obstruction with regular weights.** In the cyclotomic $C$-group take the eight lines $L_j=\gamma^{7-2j}\eta^{[j=0]}$ of (4) in the linked example, using $\eta$ also for the Hecke character. Write $e=\chi_\ell$ and use geometric Frobenius. Take the algebraic avatars of $L_j|\cdot|_E^{-7/2}$, not separate Galois half-powers. Their infinity exponents are $(-j,j-7)$, their direct sum has determinant $\eta e^{-28}$, and each character times its conjugate is $e^{-7}$. Thus one can take $B_v=I$ at the real place: the conjugation and square relations of Theorem 1 hold. Keep this projective section and multiplier but ask for determinant $e^{-28}$. The ratio is again $\eta$. The same local twists work and the same single global bit forbids a solution. In particular the defect does not depend on the repeated weights of the first example. This is a failure of **prescribing** a determinant, not of the free lifting theorem.

## 6. Adversarial controls and scope of prior results

For rank two take the skew pinned matrix and $s(g)=([\mathrm{diag}(1,\kappa(g))],\bar g)$ for any quadratic or trivial character of $\Gamma_F$. The action is trivial on the projective diagonal in rank two. Direct transposition gives $\epsilon_v=-\kappa(c_v)$. Trivial $\kappa$ gives only the pinned $L$-lift, and $\kappa=\omega_{E/F}$ gives only the cyclotomic $C$-lift. Over $F=\mathbf Q(\sqrt2)$, $E=F(i)$ the quadratic extension $F(\sqrt{\sqrt2})/F$ gives opposite real signs. Neither standard lift exists, although $m=-1,\delta=\kappa$ works. These examples all have finite projective image.

The following standard-library check tests the two square signs, the full choice of paired residues over a finite range, the finite character obstruction and a dyadic logarithmic root by modular powering. It does not test global duality or period comparison.

~~~python
for kappa in (1, -1):
    B = ((0, 1), (-kappa, 0))
    assert all(B[j][i] == -kappa*B[i][j]
               for i in range(2) for j in range(2))
    assert ((-1)*(-kappa) == 1) == (kappa == 1)
    assert ((-1)*(-1)*(-kappa) == 1) == (kappa == -1)
count = 0
for n in range(1, 33):
    for d in range(n):
        for m in range(-4, 5):
            for p in range(-3, 4):
                k = (-2*d-m*n*p) % (2*n)
                assert (2*((-d) % n)+m*n*p-k) % (2*n) == 0
                assert (m*n*p+k) % 2 == 0
                assert ((m*n*p+k)//2+d) % n == 0
                count += 1
assert count == 33264
assert 3 % 3 == 0 and 4 % 3 != 0  # exponents of order 4 and 3 in C12
for r in (2, 4, 6, 8, 12):
    h = (r & -r).bit_length()-1
    roots = {pow(x, r, 4096) for x in range(1, 4096, 4)}
    assert roots == set(range(1, 4096, 2**(2+h)))
print(count, "paired tests and five dyadic images passed")
~~~

**Prior scope.** [Conrad, §§5–6, especially Prop. 6.5 and Cor. 6.7](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=25) treats local lifting with central kernels and Hodge conditions. [Patrikis, Hyp. 3.2.4 and Thm. 3.2.10](https://arxiv.org/pdf/1207.6724#page=73) treats geometric lifting with arbitrary image over totally imaginary fields under a Hodge hypothesis and a central torus kernel. See also [Patrikis on good reduction, introduction](https://arxiv.org/pdf/1604.05821#page=1). Here the outside component inverts the scalar kernel, the ground field has real places and the paired periods come directly from the given projective section. Applying a central lifting theorem just over $E$ would still leave the outside relation to prove. The group identifications in §1 start with known formulas for polarized representations. Theorems 1 and 2 address existence starting with a fixed projective section. I found no exact prior statement covering that full combination and make no priority claim.
