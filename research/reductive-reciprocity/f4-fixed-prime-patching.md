# Fixed-prime patching for the transverse F₄ system

We work over $\mathbf Q$. We keep **one** transverse prime $q$ fixed. This note proves a free-module theorem on the actual nonspherical compact spectrum, gives a fixed-$q$ geometric lift theorem under finite deformation tests, and proves a way of descending characteristic-zero comparisons from varying tame levels. The global deformation tests and the varying-level comparison have **not** been verified for an example. In particular the results do not give an unconditional dense arithmetic automorphic example.

The main comparison theorem is §7.2. Two features are useful in applying it.

* In the minimally rigid case the strict arithmetic problem has either an Eisenstein equation of **even** degree or a purely characteristic-$\ell$ ring. In the former case we construct a geometric system unramified outside $\ell,q$, with nonzero short-root monodromy. In the latter case even allowing one suitably chosen Taylor–Wiles prime with arbitrary characters in a specified direction gives no characteristic-zero points. A single nontrivial tame arithmetic lift in that direction suffices to get rid of the auxiliary prime altogether.
* For comparison with the compact forms there is a different descent. We need no common integral family of Galois representations on the Hecke modules. At a varying auxiliary prime it suffices to have scalar spectral intersections at many orders of the diamond character, potentially on different systems for every test and order. The proof uses **exact** specialization of integral characteristic polynomials. Fixed-level finiteness by itself would give no such descent.

## 1. Setting and inputs

Let $D$ denote split $F_4$ as dual group, $V$ its 26 and $A$ its adjoint 52. Use the Euclidean coordinates with simple roots
$$
 e_2-e_3,\quad e_3-e_4,\quad e_4,\quad
 \gamma=(e_1-e_2-e_3-e_4)/2 .
$$
The subgroup $B=\operatorname{Spin}_9$ has the common maximal torus, the long roots and the axes. Its central involution $z$ acts on $\mathfrak d=\mathfrak b\oplus S$ by $+,-$ respectively, where $S$ is the half-root 16. Write $O=\mathbf Z_\ell$, $k=\mathbf F_\ell$. We use the following inputs from [the integral bridge §§1–3](f4-integral-bridge.md).

1. On the form compact at infinity and split everywhere finite, the entire level-one space at $\Lambda=(17,8,3,2)$, coefficient of primal Bourbaki weight $(1,1,0,4)$, is one line. It matches the normalized geometric $R:\Gamma_{\mathbf Q}\to B(O)$ coming from the simple orthogonal nine with exponents $(15,10,5,4)$, including the spin sign. We retain the ordinary discrete stabilization, inner and real transfer and spherical fundamental lemma assumptions of that argument, the classical counts and [Taïbi, Corollaries 3.4.9 and 7.2.2](https://arxiv.org/pdf/2510.00656v2), and the stated classical readings of pinned GL irreducibility and Ramanujan. No exceptional packet formula is used. In particular the rank-one bound is [Shan, Table 6](https://arxiv.org/pdf/2407.05859#page=99), independent of the predicted packet table.
2. Choose $\ell$ sufficiently large among the split coefficient primes of that construction so $(R,\chi_{\rm cyc})$ has image $B(O)\times O^\times$. The representation is crystalline of type $\Lambda$ up to Weyl action and unramified outside $\ell$. Complex conjugation fixes 24 dimensions on $\mathfrak d$. Put $\bar R=R\bmod\ell$. Exclude the coefficient lattice and stabilizer primes as there. The full finite group $B(k)$ acts absolutely irreducibly on each of $\mathfrak b_k,S_k$ for large $\ell$ by restricted highest weights. The two have no invariants. The same holds for the dual twist by cyclotomic independence.
3. Fix $q\ne\ell$ with $\bar R(F_q)=t_0$ split regular after conjugation, $\bar q$ of order greater than 26, and **only** $\gamma(t_0)=\bar q$ among roots. Require $v_\ell(\gamma(t)-q)=1$ for the matching torus representative $t$ of $R(F_q)$. These choices follow by prescribing $t$ and $q$ modulo $\ell^2$ by Chebotarev, avoiding finitely many proper equations on the residual torus. Here $F_q$ is arithmetic Frobenius, so $F_q\tau F_q^{-1}=\tau^q$ on tame inertia. We use geometric Frobenius in good-place comparisons. Inversion is Weyl action.

Write $m$ for the old residual Hecke character away from $\ell,q$. Use normalized Satake, with arithmetic functions integral at $\ell$ at the good primes. We always include the residual Bernstein orbit $Wt_0$ at $q$ in the localization.

## 2. Why the pinned patch cannot simply be applied

All source links here are at [9924a353](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451).

**A characteristic-zero obstruction.** In [IwahoriPatching/Statements, lines 23–48](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/GaloisRepresentations/IwahoriPatching/Statements.lean#L23-L48), the input includes a GL cusp form and an attached representation. The initial Eichler–Shimura relation only puts each Frobenius root among the operator roots, and includes a separate unipotence assertion. The target theorem recovers multiplicities. The definition of [RegularSemisimpleElements, line 21](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/GaloisRepresentations/PolarisedLifting/Statement.lean#L21) requires **separable characteristic polynomial** on the characteristic-zero cyclotomic kernel. The span in Ready.big for a $V(D)$-representation is zero. Every element has characteristic polynomial divisible by $(X-1)^2$, by the two zero weights and Jordan decomposition. Scalar twists, restrictions of the Galois group and tensoring by any nonzero auxiliary representation still have repeated roots. This cannot be fixed by choosing better Taylor–Wiles primes. The [AutEndU hypothesis on discriminants and trace recurrences](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/GaloisRepresentations/IwahoriPatching/Statements.lean#L140-L157) requires a strictly positive lower bound on the auxiliary discriminants for nonempty systems. In [Main, lines 813–845](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/GaloisRepresentations/IwahoriPatching/Main.lean#L813-L845) the construction uses the every-rank unitary forms and Galois representation inputs. The Hecke trace identity alone cannot supply the latter.

The weight obstruction is also genuine. On $V$ there are two zeros and repeated $\pm2$ at this $\Lambda$. The [all-weights assembly](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/Assembly/MainTheorems/Reciprocity.lean) concerns GL forms. The rational [Fontaine–Mazur automorphy argument, lines 17–43](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Automorphy/Main.lean#L17-L43) starts with the arithmetic trace before obtaining twist bounds, small series and a GL cusp form. Neither invocation constructs the trace on products of Galois elements from the compact algebra.

**Intrinsic auxiliary-prime obstruction.** Even if one replaces the GL discriminant by dual-group regularity, the exact span
$$
 \sum_{h\in B(k)_{\rm ss}}\operatorname{Lie} Z(Z_D(h))=\mathfrak b_k
 \tag{1}
$$
has codimension 16. Indeed $z\in Z_D(h)$, so every summand is fixed by $z$. Conversely a split $D$-regular point of the common torus exists for large $\ell$. The $B(k)$-span of its torus Lie algebra is the entire simple module $\mathfrak b_k$. Thus even semisimple nonregular primes in [Whitmore, Definition 3.15, Proposition 3.18, (4.1) and Construction 5.12](https://arxiv.org/pdf/2205.05062#page=29) fail the spanning condition. In particular a dual Selmer class valued in $S^*(1)$ cannot be detected by these central tame directions. At an auxiliary prime the unramified localization pairs with the permitted tame tangent by evaluating on the Frobenius cocycle, and that tangent lies in (1).

There is a precise reason singular primes might help only with a **changed** local construction. Take $h$ split with only $\pm\gamma$ trivial. Its centralizer has Lie algebra $\mathfrak t+\mathfrak d_\gamma+\mathfrak d_{-\gamma}$. A nonzero spin dual class on the cyclotomic kernel can be detected on the split semisimple direction $X_\gamma+X_{-\gamma}$, conjugate in the root $\mathrm{SL}_2$ to the diagonal coroot with standard Chevalley signs. Indeed any nonzero global class with these coefficients has nonzero restriction to the kernel of $(\bar R,\chi_{\rm cyc}\bmod\ell^a)$ by the central pair $(1,-1)$ and inflation-restriction. Its values there fill the simple module. One may vary a lift of $(h,1)$ and use Chebotarev. But a torus prescription in that direction, with the local torus held fixed in the centralizer after removing orbit coordinates, drops the unramified tangent from six to four. A flag choice also faces a nonfree Weyl orbit. This is outside the central-diamond argument. The issue in (1) is a failure of detection. The spin dual Selmer group could itself be zero.

## 3. An actual patchable compact module

Let $I$ be the Iwahori at $q$. At the indicated localization take the two integral Bernstein weight summands $M_+,M_-$ at $t_0,s_\gamma t_0$. The lattice is finite free by the finite double-coset description and averaging over the stabilizers. The weight projections exist since the residual orbit is free. Use the perfect form $[v,w]=\langle v,T_{w_*}w\rangle_I$ with $w_*=-1$, so the finite generators and Bernstein translations are self-adjoint, as in [the pairing calculation](f4-principal-level.md#4-level-raising-by-integral-pairings-at-a-regular-residual-center).

Write $a:M_+\to M_-$ and $b:M_-\to M_+$ for the off-diagonal blocks of the finite generator $T_\gamma$. In characteristic zero all positive chamber copies here are spherical, by the regular character classification [Ram §§2–4](https://soimeme.org/~arunram/Preprints/0401323v2.pdf) and the single possible link. Thus $M_+$ has rank one. The old module has no exact link, by unitary Ramanujan on the nine and the finite spin covering. With $d(y)=(q-1)/(1-\gamma(y)^{-1})$, the Bernstein and quadratic relations give
$$
 ba=(q-d(t))(1+d(t))
   =\frac{(\gamma(t)-q)(q\gamma(t)-1)}{(\gamma(t)-1)^2}.
$$
This has valuation one. Since the maps are adjoint for perfect forms, $a$ is a primitive column and $b$ is onto. Otherwise both would be divisible by $\ell$. In particular $M_-$ has rank $1+n$, $n\ge1$, since a primitive column and a surjection between lines would have unit product. Define
$$
                         N=\ker b .
$$
Its characteristic-zero points are actual compact automorphic occurrences, nonspherical with $\gamma(t')=q$. Indeed an unlinked constituent has an invertible crossing, a negative constituent at the link has only the minus side, and no other spherical system occurs. Multiplicities in $N$ count one weight line per local simple. Compactness at infinity and anisotropy imply cuspidality. The commuting away and central algebra on $N$ is finite torsion-free, generically semisimple by the characteristic-zero automorphic decomposition. No freeness over this Hecke algebra is assumed.

**Free-module theorem.** Let $r\ne q,\ell$ have $r\equiv1\bmod\ell^a$, $a\ge1$, and $\bar R(F_r)$ split $D$-regular. Exclude a fixed finite set of $r$. At $r$ use the Iwahori with torus quotient further restricted by a cyclic $\ell^a$ diamond quotient $\Delta$ of the finite split torus. Fix a residual Laurent character over the old orbit there. Localize at this character, the unchanged $q$ conditions and the old away residue omitting $r$. Denote the resulting spaces with the two $q$ projections by $M_{\pm,r}$, and put $N_r=\ker b_r$. Then for $\Lambda_r=O[\Delta]$,
$$
 M_{+,r}\simeq\Lambda_r,\qquad M_{-,r}\simeq\Lambda_r^{1+n},
 \qquad N_r\simeq\Lambda_r^n,\qquad N_r\otimes_{\Lambda_r}O\simeq N .
 \tag{2}
$$
The final map is Hecke compatible outside $r$, including the center at $q$. Every diamond character has $n$ actual negative, linked $q$ copies counted with multiplicities.

**Proof.** The following details matter when the auxiliary level changes.

* On the set of double cosets at deeper level the diamond action is free. A stabilizing element would come from a finite arithmetic stabilizer at Iwahori level mapping nontrivially to an $\ell$-group. These stabilizers inject up to conjugation into the two fixed level-one stabilizers. Evaluation with coefficients thus gives a sum of regular modules tensored with free invariant lattices. At a representative the deeper and shallower stabilizers agree. Summing translates identifies coinvariants with invariants integrally, and the latter with Iwahori forms. There is no division by the order of $\Delta$.
* The local torus operators at $r$ act and commute with diamonds by [Whitmore, §§5.1–5.3, especially Proposition 5.9](https://arxiv.org/pdf/2205.05062#page=48) for the Borel, descending from the full $\ell$-primary torus cover by invariants under the kernel if necessary. Their action on the norm image is the ordinary Iwahori one. The integral localizations commute with this descent by lifted idempotents of finite commutative images. The projected modules are projective over the local ring $\Lambda_r$, hence free.
* At trivial diamonds and on this regular orbit all root values avoid $1,r,r^{-1}$ on reduction. All neighboring Bernstein crossings are invertible. A single weight summand identifies integrally with the spherical space. For instance project a spherical vector to that weight, and project back by spherical averaging. The diagonal composition is $c(y)/P_W(r)$ with $c(y)=\prod_{\alpha>0}(1-r\alpha(y))/(1-\alpha(y))$ and $P_W(r)=\sum_w r^{l(w)}$, both units by reduction and $\ell\nmid |W|$. This formula follows by the principal series symmetrization in [the integral bridge §2](f4-integral-bridge.md). The dimensions agree over the field since unlinked regular principal series have one line per weight. For the away localization choose once a finite set of operators separating the specified residual block from the others at fixed $q$ level and avoid their primes as $r$. Restoring the spherical place now gives exactly $M_\pm$, even though the residue condition away omitted $r$.
* The descended maps are $a,b$. Nakayama gives a split surjection $b_r$ and a split injection $a_r$, and proves (2). For every characteristic-zero diamond specialization $b_ra_r$ on the plus line is nonzero. Otherwise the plus constituent would be linked with positive sign and its crossing would vanish, contrary to injectivity of $a_r$. Thus the kernel counts exactly negative linked constituents by semisimplicity and the one-link calculation.

This proves (2). In particular the rank bound is uniform even for arbitrary $a$ and varying $r$. The argument does not apply with singular auxiliary orbit. $\square$


## 4. Global deformation with the prime held fixed

Use **strict** lifts of $\bar R$ into $D$ up to conjugation reducing to the identity, with no ramification outside the indicated primes. In particular $z$ is not divided out. The Lie centralizer vanishes, so the usual strict deformation functor is representable (see [Bellovin–Gee, §4.2](https://arxiv.org/pdf/1708.04885#page=36)). At $\ell$ impose the crystalline quotient of Hodge type $\Lambda$. It is formally smooth of framed relative dimension $52+24$ by [Booher–Levin, Definition 1.1.1, Theorem A and Remark 1.1.2](https://arxiv.org/pdf/2010.02328#page=2). Indeed the old lift gives nonemptiness, the cocharacter is regular, the largest root pairing is 25, the base is unramified and $D$ is simply connected with trivial center. We take $\ell>53$. At infinity take the old involution class, rigid up to strict conjugation since two is a unit.

At $q$ impose the **closed special branch**
$$
    F_q\longmapsto t'\in T,\qquad
    \gamma(t')=q,\qquad \tau\longmapsto x_\gamma(X),
    \tag{3}
$$
up to strict conjugacy, including $X=0$. The unramified problem instead imposes $X=0$ with no root equation. For clarity, the full local lifting chart near the given residual point has 48 orbit coordinates, four torus coordinates and one root coordinate with the single relation
$$
                       (\gamma(t')-q)X=0 .
$$
Wild inertia and the prime-to-$\ell$ tame part die by the congruence kernel. Regularity gives formal diagonalization of Frobenius uniquely after taking a section of $D/T$ at the identity. In the formal group at 1 the equation for tame $u$ is $t' u t'^{-1}=u^q$. Order the root coordinates with $\gamma$ first. All other tangent multipliers of the difference are units, including the torus multipliers $1-q$. Solve those equations by formal implicit functions. Setting all other coordinates zero already solves them by the root-group law, so this is the unique solution. The remaining equation is the displayed one. This proof also works over rings with nilpotents. Branch (3) is smooth of framed relative dimension 52. On unframed tangent spaces it replaces the one unramified functional $d\gamma$ by a tame root line.

Write $R_{\min}$ for the global ring with the unramified condition and $R_*$ for the global ring with (3). On either problem let $L_v$ denote the local tangent condition in $H^1(\mathbf Q_v,\mathfrak d_k)$. Its dimension minus local $h^0$ is $24,0,-24$ at $\ell,q,\infty$ respectively. Thus the Selmer and dual Selmer dimensions agree by the Greenberg–Wiles formula. In particular **without any rigidity assumption**, $\dim R_*\ge1$ by [Bellovin–Gee, Proposition 4.2.6](https://arxiv.org/pdf/1708.04885#page=36). The nonempty local branches are components as required, and the two global invariant dimensions are zero. If $R_*/\ell$ is Artinian, completeness and Nakayama give finiteness over $O$, so this dimension forces a characteristic-zero point. Without finiteness it could be vertical. Even with finiteness one must exclude unramified points at $q$.

**All characteristic-zero points of (3) are genuinely ramified under the pinned strong GL inputs.** This does not need minimal rigidity. Here are details to avoid a purity assumption on the universal family. For any such point over a finite extension let $M$ be its algebraic monodromy in $D$. A nonzero abelian ideal in $\operatorname{Lie}M$ stable under the whole image would intersect the integral Lie lattice in a nonzero saturated lattice. Its reduction would be a nonzero $B(k)$-stable abelian subspace of $\mathfrak d$. This is impossible: the two absolutely simple constituents are inequivalent, and neither $\mathfrak b_k$ nor $S_k$ has zero internal bracket (use opposite roots). In particular the last nonzero derived ideal of the solvable radical is excluded, so $M^\circ$ is semisimple. The same argument works with an additional auxiliary prime. Thus $V$ of the lift is semisimple and each irreducible summand has finite determinant. These summands are geometric by closure under subobjects. By pinned irreducible/cuspidal reciprocity and cofinite determinant matching their GL partners are unitary (the central characters agree with finite order characters by GL one uniqueness). At an unramified $q$, strong WD comparison and [unitary Ramanujan](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23632) would give absolute value one for all Frobenius roots. But $\gamma$ is itself a weight of $V$, so (3) gives the eigenvalue $q$. This rules out $X=0$. For nonzero $X$ the saturated Lie argument in §4.2 below gives full monodromy. Thus a single special-fiber Artinian test suffices for **arithmetic existence** without (M).

### 4.1 The minimal rigidity test

For the following sharper results assume

**(M)** The residual Selmer group with the minimal conditions just defined is zero.

This is an additional arithmetic test. Compact multiplicity one does not imply (M). By balance the minimal dual Selmer group also vanishes. As the old $O$-point exists, $R_{\min}=O$ by the tangent bound. The relaxed global tangent space allowing arbitrary classes at $q$ has dimension one. Indeed the singular quotient is $\mathfrak d_k^{F_q=\bar q}=k X_\gamma$ by tame restriction and the restriction onto it is surjective by Poitou–Tate with zero minimal dual Selmer. See [Mazur–Rubin, Theorem 2.3.4](https://doi.org/10.1090/memo/0799). The whole line is $z$-negative by equivariance, while the unramified quotient coordinates for Frobenius are toral and $z$-positive. Thus the line satisfies the special tangent condition, and both the special Selmer group and its dual have dimension one. The dual line is $z$-**positive**. In fact the local replacement shrinks the positive primal condition and enlarges the negative one, so the negative dual space remains zero. This is why the loss in (1) can be circumvented under (M).

**One-equation lemma.** In this situation one has
$$
       R_* = O[[X]]/(H(X^2)),\qquad v_\ell(H(0))=1 .
       \tag{4}
$$
Here $X$ can be taken to measure the tame root parameter up to a unit. Conjugation by $z$ sends $X$ to $-X$.

We give the presentation argument, including a relative version needed below. For smooth liftable local conditions over a complete local coefficient base $C$ with residue $k$, the number of relations over $C$ in a minimal relative presentation is at most the fixed-base dual Selmer dimension, provided there are no infinitesimal global automorphisms. To recall the proof, over a small extension with kernel $J$ killed by the maximal ideal the global obstruction lies in $H^2(\Gamma_{\mathbf Q,\Sigma},\mathfrak d_k)\otimes J$, and is locally zero by liftability. If it vanishes, choose an unrestricted lift. The differences from allowed local lifts, modulo their tangent conditions and global changes, lie in
$$
 \operatorname{coker}\left(H^1(\Gamma_{\mathbf Q,\Sigma},\mathfrak d_k)
 \longrightarrow\bigoplus_{v\in\Sigma}H^1(\mathbf Q_v,\mathfrak d_k)/L_v\right)\otimes J.
$$
These assertions follow by taking the multiplication defect of a continuous set-theoretic lift and then changing a homomorphic lift by cocycles. They require that local differences form the fixed-base tangent torsor up to strict conjugation, which follows here from the smooth framed charts. The two obstruction dimensions, the locally trivial $H^2$ and this cokernel, sum to the dual Selmer dimension by Poitou–Tate. For a presentation $P/I$ apply this to $P/\mathfrak m_P I\to P/I$. First kill the subspace of $I/\mathfrak m_P I$ spanned by the coefficients of the first obstruction, then those of the second in the remaining quotient. The surviving kernel must be zero. Otherwise the universal lift gives a section, impossible since changing the variable lifts by kernel elements changes no relation (the relative linear terms vanish modulo $\mathfrak m_P$). The same argument can be made on Artin quotients by truncating beyond the degree where $I/\mathfrak m_P I$ injects, by Artin–Rees, with continuous cochains obtained by inverse limit. Equivalently for the complete small extension choose an open ideal meeting the finite kernel trivially, giving a continuous set section by choosing finitely many coset representatives. This proves the bound, also over a nonsmooth $C$.

Here one variable suffices, by the tangent computation. Choose a representative of the universal strict class and diagonalize at $q$. The ideal generated by its inertia coordinate is independent of the remaining strict torus choice and cuts out unramified lifts. Replacing that coordinate by its anti-invariant part changes it by a unit, since $z$ negates the root and the strict torus rescales by a unit congruent to one. At $X=0$ the ring is precisely $R_{\min}/(\gamma(t)-q)=k$. The ideal of relations is therefore principal with constant term of valuation one. Averaging a generator under $X\mapsto-X$ still generates, by its constant term. This proves (4).

### 4.2 A fixed-prime characteristic-zero construction and its obstruction

There are just two cases under (M).

* If $\bar H=0$, then $H$ is $\ell$ times a unit. The whole strict special ring is $k[[X]]$. There is **no** characteristic-zero strict lift of this type, even over a ramified coefficient extension.
* Otherwise put $d=\operatorname{ord}_Y\bar H(Y)\ge1$. Weierstrass preparation makes $H(Y)$ a unit times an Eisenstein polynomial of degree $d$. Substitution $Y=X^2$ gives an Eisenstein polynomial of degree $2d$. Thus (4) is a DVR, totally ramified of degree $2d$, and its universal representation over the fraction field is a geometric characteristic-zero lift with $v_\ell(X)=1/(2d)$. It has exactly the required nonzero short-root inertia, full Frobenius with $\gamma(t')=q$ and no auxiliary ramification. The good eigenvalues are those of this universal representation. Equality to the compact eigenvalues will require a further argument.

In the second case the monodromy is full. One direct proof uses the Lie algebra of the identity component of the image closure. Its intersection with the integral Lie lattice is saturated and stable under the image. Reduction contains the spin root direction from inertia, by dividing the logarithm by its root coordinate, and hence all of $S_k$ by residual irreducibility. The brackets of this space span $\mathfrak b_k$: they land there by the involution, are nonzero by opposite root vectors, and the target is simple under $B(k)$. Thus the Lie algebra has dimension 52. This proves irreducibility on $V$. The classical reading of [pinned Matching and AdicReciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23713-L23730) now gives a genuine cuspidal GL companion of this **arithmetic** point. The [strong WD comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L117-L125), with [the isobaric normalization](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22476), is required for the full local comparison. On $V$ the simple root $\mathfrak{sl}_2$ has weights $2,1,0,-1,-2$ with multiplicities $1,8,8,8,1$. Thus the nilpotent blocks are $3,2^8,1^7$, with conductor exponent 10. Taking inertia invariants would discard ten dimensions.

**Finite test.** In addition to (M), it suffices that the nonzero special tangent vector not extend on the special branch to $k[u]/u^3$. This is exactly $d=1$, by (4). More generally failure to extend to any one finite order suffices, and the first impossible exponent is $2d+1$. Here extend means with prescribed nonzero linear coefficient. One way to perform the cubic test is to take the first cocycle $c$ and write the lift as
$$
 \exp(u c(g)+u^2 b(g))\bar R(g).
$$
Solve $\partial b(g,h)=-[c(g),\operatorname{Ad}(\bar R(g))c(h)]/2$ with the second-order local conditions. The exponential is truncated. The local conditions are affine linear in $b$ by smoothness once the tangent is fixed, including zero second-order change in $\gamma(F_q)$ after diagonalizing. Only finite Galois quotients are needed for fixed order. For example take the compositum of extensions unramified off $\ell,q$ of degree at most $|D(k[u]/u^3)|$ for this test, and similarly for tangent tests, using Hermite–Minkowski and bounded local differents. The search size may be prohibitive. The local crystalline quotient must be imposed. A Hodge polynomial alone would be insufficient. We have not evaluated these global tests.

**Trace descent obstruction.** For the Eisenstein case the closed $O$-algebra generated by the 26 traces at all good Frobenius elements, even omitting any finite set, is exactly the invariant DVR $O[[Y]]/(H)$ of degree $d$. Indeed it lies there by $z$-invariance. By Chebotarev it contains every group trace. Let $T$ denote the image of tame inertia in the 26 and take $g$ lifting a representative of $-1$ in the spin Weyl group. Then
$$
 \operatorname{tr}\big((T-1)V(\rho(g))(T-1)V(\rho(g))^{-1}\big)
$$
is a linear combination of such traces and has $X$-valuation two. Its leading coefficient pairs opposite Chevalley vectors under the trace form, a unit at our large primes. It is therefore a uniformizer of the invariant DVR, which has residue $k$. Completeness gives the assertion. In particular an integral $D$-lift over its own trace field reducing to this fixed $B$ model is impossible: the universal strict ring requires ramification index divisible by $2d$. One must account for the involution, or change integral models. This does not exclude GL descent with a different residual lattice.


## 5. One auxiliary direction detects the obstruction

Still assume (M). For each $a\ge1$ we can choose $r$ as in §3 and a primitive toral cocharacter $\lambda$ of $D$ with the following property. At $r$ use a cyclic tame quotient of order $\ell^a$, write $\Lambda_r=O[[Z]]/((1+Z)^{\ell^a}-1)$, and require tame inertia $\lambda(1+Z)$ in the chart diagonalizing Frobenius at the chosen regular residual point. Choose the diamond quotient by the dual torus identification and local reciprocity so the generator has this convention (invert if using the opposite Artin map). Denote the global special deformation ring with this extra condition by $R_{*,r}$. Then
$$
 R_{*,r}=\Lambda_r[[X]]/(H_r(Z,X^2)),\qquad
 H_r(0,Y)=H(Y),\qquad
 \partial_Z H_r(0,0)\in O^\times .
 \tag{5}
$$
The last derivative is computed on any power-series representative modulo the diamond relation, whose derivative at zero is divisible by $\ell$.

**Proof.** The special dual line has a nonzero positive class $\psi$ valued in $\mathfrak b_k^*(1)$. On the kernel of $(\bar R,\chi_{\rm cyc}\bmod\ell^a)$ it is surjective by the central-pair argument of §2 and irreducibility. Choose split regular residual Frobenius $h$ and cyclotomic component 1. Varying its lift by this kernel lets us prescribe a nonzero pairing of $\psi(F_r)$ with a chosen primitive $\lambda$ nonzero modulo $\ell$ in the torus. Apply Chebotarev to the semidirect product including the cocycle. The pairing is unchanged by coboundaries since $h$ fixes $d\lambda$ and the cyclotomic component is one. Conjugation simply transports the chart. We can require arbitrarily large $r$ outside any prescribed finite list.

The framed condition at $r$ is smooth **relative to** $\Lambda_r$: Frobenius is free near $h$, diagonalizes as in §4, and the given toral inertia obeys the tame relation by $r\equiv1\bmod\ell^a$. At fixed diamonds the tangent condition is unramified and the special Selmer and dual Selmer dimensions remain one. Killing $Z$ recovers $R_*$ exactly. The relative presentation argument for (4) applies, and averaging works since the specialized relation at $Z=0$ is the generator in (4). Multiply by a unit to obtain the displayed normalization. A tangent lift with $Z=u$ over $k[u]/u^2$ would have prescribed singular localization $d\lambda$ at $r$. Local Tate duality evaluates its pairing with the unramified dual class there as $\psi(F_r)(d\lambda)$ up to a nonzero convention factor. This violates the Poitou–Tate comparison sequence, since the other local conditions are unchanged. Thus $Z$ must vanish in the total tangent space. In (5) only the linear $Z$ coefficient can impose that condition, proving the unit derivative. $\square$

**Consequences.**

1. In the vertical case of (4), no characteristic-zero point exists at any character of this $\Delta$. For a nontrivial character put $\eta=\zeta-1$ for its value on the generator minus one. Then $0<v_\ell(\eta)<1$ and
$$
 H_r(\eta,Y)=\ell\,U(Y)+\eta\,W(\eta,Y),
$$
with both series units on the open disc. Cancellation is impossible. At the trivial character use (4).
2. In the Eisenstein case preparation in $Y$ gives a finite free invariant algebra $C_r=\Lambda_r[[Y]]/(H_r)$ of rank $d$, with strict ring free of rank two over it. Indeed the closed-fiber order is $d$, and $z$ acts by the sign on $X$. At every nontrivial character the constant term has valuation one in $O[\zeta]$ by the derivative condition. Hence the specialized polynomial in $Y$ is Eisenstein of degree $d$ there, and the strict one has degree $2d$. In particular all these points have nonzero inertia at $q$. They give actual arithmetic GL systems by the same Lie argument and pinned inputs as in §4. At trivial diamonds $C_r$ specializes canonically to the invariant algebra $C$ of (4). All good trace functions and the full Frobenius class functions at $q$ specialize with it.
3. Therefore just **one** arithmetic lift in (5) at a nontrivial character, without any asserted Hecke match, implies existence of a geometric lift at the original fixed prime with no auxiliary ramification. The elementary valuation argument here needs both the first-digit old mismatch and the choice of direction by the dual class. An auxiliary lift with uncontrolled ramification, for example with extra Ramakrishna primes, does not give the premise.

## 6. Descending characteristic-zero spectral comparison

Here is a way to get the actual exceptional occurrence from less than a compatible system of transfers at Taylor–Wiles levels. We state carefully the additional comparison that would be needed.

For a scalar test $L$ use any finite integral linear combination of fundamental characters at primes $p\ne\ell,q$, also allowing the fundamental characters on the Bernstein center at $q$. The four fundamental characters are integral polynomials in exterior operations on $V,A$, using $\wedge^2 V-A$ and $\wedge^2 A-A$ for the other two. At $q$ evaluate on **full** Frobenius, with the chart convention of §1. On the compact space take the corresponding operator through Satake or Bernstein, and on the arithmetic side evaluate by the universal representation. In particular at $q$ this test is computed before taking inertia invariants. Invariant functions belong to the $z$-fixed algebra. A test is used only with $r$ outside its support.

**Descent theorem.** Under (M), the following hypothesis suffices for exact matching of some raised system at every $p\ne\ell,q$ and of the full center at $q$.

For each $L$ and arbitrarily large $b$, at **one** of the auxiliary primes and directions of §5 there are at least $b$ distinct integers $j\in[1,a]$ for which the following happens. For some diamond character of exact order $\ell^j$, the value of $L$ on some characteristic-zero point of $R_{*,r}$ equals an eigenvalue of $L$ on $N_r$ at that character. All choices, even the arithmetic point, can vary with the test and order.

This asks for a common scalar eigenvalue at nontrivial tame levels. It requires no matching of a specified global auxiliary pair and no Hecke-valued Galois representation. There is also a quantitative version. For fixed $L$ let $P_L$ be the characteristic polynomial on $N$ and $Q_L$ the characteristic polynomial of multiplication by the arithmetic value on $C$, in the nonvertical case. Then the number of orders with a scalar intersection at any one chosen auxiliary level is at most
$$
                    v_\ell\!\left(\operatorname{Res}(P_L,Q_L)\right)
                    \tag{6}
$$
when the base spectra are disjoint. In particular there is a uniform bound independent of both $r$ and $a$ in that case.

**Proof.** Even a single comparison forces the nonvertical case by §5. Over $\Lambda_r$ form the two monic polynomials on $N_r$ and $C_r$ of degrees $n,d$ respectively. They specialize to $P_L,Q_L$ at the identity by (2) and (5). The resultant is an integral group-ring element. Represent it by a polynomial in $U=1+Z$ over $O$. Each successful order forces divisibility by $\Phi_{\ell^j}(U)$, irreducible by Eisenstein after shifting, since the resultant vanishes at a primitive root. Distinct factors divide jointly by Gauss's lemma, even though their reductions have a common root. The ambiguity $U^{\ell^a}-1$ is divisible by all of them. Evaluation at 1 gives one factor of $\ell$ per order. This proves (6).

Consequently the two fixed-level spectra intersect for every scalar test. They are finite lists **of systems**, since $N$ is finite dimensional in characteristic zero and $C$ is finite. If there were no common system, choose a distinguishing coordinate for each cross pair. Some integral linear combination of the finitely many coordinates distinguishes all cross pairs at once, by avoiding finitely many proper hyperplanes over characteristic zero. This contradicts the scalar assertion. The common system now gives both a compact cusp form and a geometric representation of full connected monodromy by §4, matching also the full bad-prime center. The local parameter has (3) with nonzero root operator. The regular one-link negative affine Hecke module is rank-one Steinberg induction, so this is the expected unramified-Weil, nonzero-monodromy datum. In particular we do not infer a nilpotent from a central character alone. There is no assertion here of a global generic member on a split form. $\square$

**A numerical obstruction.** Under (M), if a fixed-level match of the indicated strict type exists, then $d\le n$. Indeed the traces generate the entire degree-$d$ field by §4. The field generated by the corresponding Hecke eigenvalues has degree at most $n$ since the finite commutative algebra acts faithfully and semisimply on $N[1/\ell]$. In particular if the normalized nonzero special tangent extends to $k[u]/u^{2n+1}$, then there is **no such match**, including the vertical case. This gives a finite-order disproof test without a bound on a putative lift's coefficient ramification. It concerns strict integral $D$-lifts with the stated residual model and local conditions.

**Why a single conductor or the compact module axioms do not suffice.** In $O[U]/(U^{\ell^a}-1)$ consider two free lines, a scalar acting by 0 and by $\Phi_{\ell^a}(U)$ respectively. They have identical eigenvalues at every primitive character of order $\ell^a$ and different augmentations $0,\ell$, for every $a$. Both actions are integral and the modules are free with exact augmentation. One may replace the polynomial by $U^{-m}\Phi_{\ell^a}(U)$ with $2m=\varphi(\ell^a)$ to have self-adjointness for the standard group pairing. Products of shifted factors realize equality in (6) for any subset of orders. Thus even one primitive comparison at each arbitrarily deep prime leaves a gap. This example tests descent of scalar comparisons only.

### 6.1 A version without minimal rigidity

Suppose instead only that $R_*/\ell$ is Artinian. At a regular auxiliary place take any primitive direction, with the same relative conditions, and use the **strict** algebra $R_{*,r}$. It is finite over $\Lambda_r$ by completeness since its augmentation is $R_*$. No flatness assertion is needed. For a scalar test let $P_{L,r}$ be the monic compact characteristic polynomial. Form the finite module
$$
          E_r=R_{*,r}/P_{L,r}(L_{\rm arith})
$$
over $\Lambda_r$. Its zeroth Fitting ideal specializes under augmentation to that of $R_*/P_L(L_{\rm arith})$ by base change of presentations. At a successful order every element of the Fitting ideal vanishes after evaluation at the chosen character since the corresponding fiber is nonzero. Thus after augmentation this ideal is contained in $\ell^b O$ by the same cyclotomic argument. Unbounded $b$ forces a nonzero characteristic-zero base fiber. The separation argument applies to the finite generic algebra, using its points even if it has nilpotents. The unramified exclusion in §4 works without (M). Hence with pinned strong comparison and Ramanujan the Artinian hypothesis suffices for the arithmetic side of this version. This proof isolates where special-fiber finiteness enters, as opposed to the finiteness of an automorphic list or even finiteness of arithmetic characteristic-zero points.

## 7. Removing **both** deformation hypotheses from comparison

There is a stronger way to use the compact spectral bound. The price is a fixed finite list of simultaneous 26 traces alongside the scalar tests. We do not assume (M), Artinianness of the special fiber, or existence of **any** geometric lift at the base level in this section.

### 7.1 A finite list of primes controlling the integral comparison

Let $\Gamma=\Gamma_{\mathbf Q,\{\ell,q,\infty\}}$, $K=\ker(\bar R:\Gamma\to B(k))$. Write $\Phi(P)=\overline{P^\ell[P,P]}$ even for a profinite group $P$ not assumed pro-$\ell$. The quotient
$$
                        \mathcal F=\Gamma/\Phi(\Phi(K))
$$
is finite. Indeed each step on an open subgroup has finite elementary abelian quotient by Hermite–Minkowski over the corresponding number field with finitely many allowed primes. Choose a set $P_0$ of good primes representing every conjugacy class of $\mathcal F$ by geometric Frobenius. This uses only the seed and the fixed allowed ramification. It can avoid any given finite set. In particular it does not use characteristic-zero points of $R_*$.

**Lemma.** The quotient of $R_*/\ell$ imposing the residual 26 trace on $P_0$ is Artinian with square-zero maximal ideal.

**Proof.** First $H^1(B(k),\mathfrak d_k)=0$. For $S_k$ use the central involution acting by $-1$. For $\mathfrak b_k$ normalize a cocycle to vanish on the split torus by averaging. On a simple positive root subgroup $u_\alpha(x)$ its value is a vector polynomial in $x$ of degrees one through three. Indeed $k=\mathbf F_\ell$, and one sums the translates of its value at 1 by $\operatorname{Ad}u_\alpha(i)$, quadratic in $i$ by the $B_4$ root strings. Torus equivariance puts the coefficient of degree $j$ in weight $j\alpha$ modulo $(\ell-1)X^*(T)$. For large $\ell$ only $j=1$ and the root line $\alpha$ work. Subtract a toral coboundary killing these four scalars simultaneously, since the simple roots have independent differentials. Now the cocycle vanishes on the positive unipotent group by generation by simple root groups (Chevalley commutators in good characteristic). Restriction there is injective in degree one by prime-to-$\ell$ index and corestriction. This proves the assertion.

In fact the quotient has **square-zero maximal ideal**. Here are details giving a rank bound without estimating any global deformation ring dimension. Call this quotient $J$, maximal ideal $\mathfrak n$. Work in $J/\mathfrak n^3$. Every group trace there is the old scalar since the representation factors through $\mathcal F$ because $K$ maps to matrices congruent to 1 modulo $\mathfrak n$ and each application of $\Phi$ at least doubles the ideal exponent (commutators and $\ell$-th powers). For $g\in K$ write $X_g\in\mathfrak d_k\otimes\mathfrak n/\mathfrak n^2$ for the first term. Comparing the traces at $gh,h$ modulo $\mathfrak n^2$ shows
$$
           \operatorname{tr}(dV(X_g)V(\bar R(h)))=0
           \quad\text{for every }h.
$$
The span of $V(B(k))$ is the product of the full matrix algebras on $1,9,16$, by the semisimple quotient of the group algebra and absolute simplicity and inequivalence. Hence the diagonal blocks vanish, so $X_g$ lies in $S_k$ with coefficients in $\mathfrak n/\mathfrak n^2$. These coefficients span that cotangent space since a functional killing them would give a tangent class zero on $K$, hence zero by the finite group vanishing. For $g,g'\in K$ apply the four-trace identity to $g,hg'h^{-1}$ modulo $\mathfrak n^3$. It gives
$$
       \operatorname{tr}(dV(X_g)dV(\operatorname{Ad}(\bar R(h))X_{g'}))=0
                     \quad\text{in }\mathfrak n^2/\mathfrak n^3.
$$
The span of the actions of $h$ on $S_k$ is its full matrix algebra. By nondegeneracy of the trace pairing, taking linear combinations extracts the product of **any** coefficient of $X_g$ and any coefficient of $X_{g'}$. Hence $\mathfrak n^2=\mathfrak n^3$, proving the assertion by Nakayama. In particular $\operatorname{length}(J)\le 1+h_S$ where $h_S$ is the spin part of the special Selmer dimension, since its tangent classes have zero positive component on $K$ and hence globally. Conversely every spin tangent has unchanged traces by $z$, so there is equality. $\square$


**Corollary (generation of the actual invariant ring).** Already over $O$, the closed subalgebra generated by the finitely many 26 traces at $P_0$ is
$$
                              R_*^{\langle z\rangle}.
$$
Indeed let $A_0$ be the power-series ring over $O$ on the trace differences from fixed lifts of the residual values. The lemma makes $R_*$ finite as an $A_0$-module by complete Nakayama. Taking $z$-invariants commutes with quotient by the extended maximal ideal of $A_0$ by averaging. On $J$ all tangent directions are negative and the maximal ideal squares to zero, hence $J^z=k$. Therefore 1 generates the invariant module over $A_0$. This gives the equality, with no assumptions on vertical components. The same primes generate $R_{*,r}^z$ over $\Lambda_r$ for every regular auxiliary level avoiding $P_0$, since reduction by the base maximal ideal first sets $Z=0$ and gives exactly the same $J$ after imposing the traces. In particular every good prime trace, the full Frobenius class functions at $q$, and traces on arbitrary products are integral power series in these finite arithmetic coordinates. No assertion about the values of those series on the compact spectrum is implicit.

### 7.2 Descent with no arithmetic finiteness assumption

**Theorem.** Use only the seed inputs, the indicated pinned strong comparisons and Ramanujan. Suppose for each finite test $L$ as in §6 and arbitrarily large $b$ there is a regular auxiliary place with cyclic quotient as in §3, outside $P_0$ and the test, having the following property for $b$ distinct nontrivial character orders. At each such order there exists a character and an arithmetic point with the conditions of §5 at that character, together with an eigenform of $N_r$ there, having equal 26 traces on $P_0$ and equal value of $L$. Then a geometric lift and a compact eigenform at the original fixed $q$ match on all the prescribed good classes and full $q$ center, with nonzero transverse monodromy and full connected group.

The particular choice detecting a dual line in §5 is unnecessary here. The comparison is at characteristic-zero points only. It does not require that any auxiliary eigenform have an attached Galois representation at all its good places.

**Proof.** Let $T_r$ be the finite commutative $\Lambda_r$-image on the free module $N_r$ generated by the comparison operators, including the $P_0$ operators and $L$. Include the diamond action. Let $T$ be the corresponding image on $N$. A point requiring care is that $T_r/ZT_r\to T$ need not be injective. Avoid that base-change problem by using the **module**. Over the Noetherian ring $R_{*,r}$ take
$$
 D_r=(N_r\otimes_{\Lambda_r} R_{*,r})/
        \sum_{f\in P_0\cup\{L\}}(f_{\rm cmp}-f_{\rm arith})
                  (N_r\otimes_{\Lambda_r}R_{*,r}).
$$
A prime in the index set denotes the 26 trace there. The definition at base is identical using $N,R_*$ over $O$, giving $D_0$. Right exactness, (2) and the local deformation condition give $D_r/ZD_r=D_0$ **as modules**. Each compact trace at $P_0$ acts modulo $\ell$ on $N$ by its old scalar plus a nilpotent, by the away localization. Consequently each arithmetic trace difference from that scalar acts nilpotently on $D_0/\ell$. The lemma implies that its support over $R_*/\ell$ is at most the closed point, so it has finite length. More precisely $\dim_k(D_0/\ell)\le n(1+h_S)$. Filter $N/\ell$ by the commuting trace operators with $n$ one-dimensional scalar quotients. Apply the right-exact comparison quotient functor to each step. Each scalar quotient contributes at most the length of $J$, even after adding $L$. Thus $D_0$ is finite over $O$ and $D_r$ finite over $\Lambda_r$. Explicitly, lift finitely many residue-space generators and approximate successively in powers of the base maximal ideal. The modules are complete and separated for this ideal as finite modules over the complete Noetherian deformation rings, so these approximations converge. No uniform presentation or freeness of $R_{*,r}$ is needed. In fact $D_0^z$ is a quotient of $N$ by the corollary, since averaging commutes with the comparison quotient, and every arithmetic invariant can be moved onto $N$ by substituting the compact operators for the trace variables. The power series converge since the shifted operators are jointly nilpotent on reduction. Hence there are at most $n$ distinct characteristic-zero pairs over the prescribed prime list if arithmetic points differing by $z$ are counted only once. Indeed a finite group quotient identifies exactly its orbits on geometric points, and each surviving pair contributes at least one dimension to the invariant comparison module.

In characteristic zero the fiber of $D_r$ at a nontrivial character is nonzero precisely when the specified simultaneous comparison holds. Indeed a nonzero finite fiber has a simple quotient for the commuting arithmetic and compact actions after scalar extension. Conversely the compact commuting actions are semisimple and a matching arithmetic specialization gives a nonzero quotient. Characteristic-zero specializations of the finite module give continuous integral deformation points: the deformation ring modulo its module annihilator embeds in the endomorphisms of a finite base module, hence is finite over the base and local, and its maximal ideal maps into the valuation ideal. The same reasoning holds for $D_0$.

As in §6.1 every element of $\operatorname{Fitt}_0^{\Lambda_r}(D_r)$ augments into $\ell^b O$. It follows that $\operatorname{Fitt}_0^O(D_0)=0$ so a common point exists at fixed level for this $L$ and $P_0$. Even the comparison module made with **only** $P_0$ is finite over $O$ by the same lemma. Hence the list of arithmetic and compact cross pairs surviving $P_0$ is finite, independently of $L$. Separating the unequal pairs by one linear combination proves the result. Nonzero inertia and density follow from §4. $\square$

In fact for each test having no match over $P_0$ at base, the number of successful orders at **every** auxiliary prime is at most $\operatorname{length}_O D_0$. This is a fixed-prime obstruction to a proposed patch, including when $R_*$ has positive-dimensional vertical components.

## 8. What is proved and what needs a new input

The compact modules in (2) and the finite trace control of §7.1 are actual results for the seed. The strict arithmetic construction of §4.2 needs (M) and a finite-order obstruction to continuing in characteristic $\ell$. Neither has been computed here. The pinned GL clauses apply once the arithmetic point exists. They alone give no scalar intersections in §§6–7. In particular the arithmetic and automorphic auxiliary problems have been prescribed the same diamond convention, but identifying their eigenvalues is a new assertion. Even having nonempty lists on both sides does not imply it.

The route in §7 bypasses the deformation hypotheses entirely **if** the finite auxiliary comparisons can be made. It reduces the comparison to a fixed residual list plus one test at a time, at nontrivial tame characters. The missing step is to produce those characteristic-zero intersections, or a substitute furnishing the same divisibility of the Fitting ideal. This is where a genuine arithmetic action on compact cohomology or a new transfer calculation would be needed. We have neither assumed an exceptional $R=T$ theorem nor proved the intersections.

Run [check_f4_fixed_prime.py](check_f4_fixed_prime.py) with Python 3. It checks the root and local counts, example residual charts, the finite torus weight separation in §7, the two-digit trace test on the explicit root strings, and the sharp cyclotomic specialization examples. It does not compute a global Selmer group or a compact Hecke matrix.
