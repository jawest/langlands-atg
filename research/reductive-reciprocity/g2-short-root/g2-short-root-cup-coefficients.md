# Varying the coefficient prime in the short-root $G_2$ cup construction

**Proof supplement for good coefficient primes**

**Theorem.** For every prime $\ell\notin\{7,11,5081\}$ the eight negative-label cusps of Part II admit geometric realizations over a finite extension $L/\mathbf Q_\ell$ of degree at most nine. The comparison concerns ordinary unenhanced Frobenius-semisimple $G_2$ Weil–Deligne parameters at every finite place, with monodromy retained, including the place $\ell$. The same field works for all eight choices for each fixed $\ell$. One can take $L=\mathbf Q_\ell$ for $\ell>5$ of good reduction with $\ell\equiv2\bmod3$, in particular for $17$. The assertions for $\ell=2,3,5$ below use rationalized classes and allow a coefficient extension.

Let $E$ be $y^2+(1-b)xy-by=x^3-bx^2$ with $b=77$, $V=V_\ell E$ covariant and $W_1=V(1)$. Write $T=\{7,11,5081\}$. The arithmetic input is a class $z_\ell\in H^1(\mathbf Q,W_1)$ crystalline at $\ell$, nonzero at $7,11$ and zero at every other finite prime different from $\ell$. We first construct it, keeping track of finite-level torsion.

## 1. Compatible extensions and edge maps

Put $P=(0,0)$, $D=\{P,-P,O\}$, $U=E-D$ and
$$
 f=y^2(y-bx)/(x-b)^2,\qquad A=f/b,\qquad B=A\circ[-1].
$$
For $Q=(b,0)$ and $R=(b,b^2)$ the three line divisors are $2P+Q-3O$, $P+2R-3O$ and $Q+R-2O$ for $y,y-bx,x-b$ respectively. Hence $\operatorname{div} f=5P-5O$, $f(-P)=b$. At $P,-P$ one entry of the symbol specializes to one. At $O$ both orders are $-5$ and $B/A$ specializes to $-1$. The sign in the tame symbol at $O$ cancels this last sign, also for even coefficients.

For $n=\ell^m$, purity and localization give
$$
 H^0(D,\mu_n)\to H^2(E,\mu_n^{\otimes2})
 \to H^2(U,\mu_n^{\otimes2})\to H^1(D,\mu_n).
$$
See [Colliot-Thélène–Skorobogatov (CTS), Theorem 2.3.1 and §2.3](https://www.imo.universite-paris-saclay.fr/~jean-louis.colliot-thelene/BGgroup_book.pdf#page=57). The horizontal residue calculation gives a nonempty finite set of lifts of the Kummer cup $[A]\cup[B]$ at each level. For odd $\ell$ the lift is unique. At $2$ the ambiguity lies in the image of a group of exponent two. Reduction takes lifts to lifts. An inverse system of nonempty finite sets over the positive integers has nonempty limit by compactness, since any finite set of compatibility conditions can be satisfied by reducing a lift at a sufficiently high level. Choose compatible lifts $x_m$.

The geometric restrictions form a compatible system in
$$
 H^2(\bar E,\mu_{\ell^m}^{\otimes2})^{\Gamma_{\mathbf Q}}
 =\mu_{\ell^m}(\mathbf Q).
$$
Its limit is zero, since the transition is raising to the $\ell$th power and the rational roots of unity have bounded order. Thus **each** $x_m$ belongs to the kernel of restriction to geometric cohomology, even at $2$. The Hochschild–Serre filtration on this kernel has edge map into
$$
 H^1(\mathbf Q,H^1(\bar E,\mu_n^{\otimes2}))
 =H^1(\mathbf Q,E[n](1)).
$$
Its kernel is the image of $H^2(\mathbf Q,\mu_n^{\otimes2})$. The same kernel statement holds locally by naturality and the filtration in total degree two. Indeed the remaining graded piece of filtration degree two comes from constants, and the rational point $O$ splits pullback of constants. This argument needs no assertion about the $2$-cohomological dimension of $\mathbf Q$.

Write $z_m$ for the compatible edge classes. The transition on the elliptic torsion factor is multiplication by $\ell$. Finite $H^0$ groups satisfy Mittag–Leffler, so [Jannsen, (2.1) and Theorem 2.2](https://epub.uni-regensburg.de/26684/1/jannsen12.pdf#page=9) give a class in $H^1(\mathbf Q,T_\ell E(1))$. Its rationalization is $z_\ell$.

## 2. The two valuations and the effect of torsion

For $p=7,11$ and $\ell\ne p$, the original special fibre is $y^2+xy=x^3$. Its generic point is a DVR on the model. With $w=y/x$ on the normalization we have $x=w(w+1)$, $\bar f=w^3x$ and $\overline{f\circ[-1]}=-(w+1)^3x$. Both vertical valuations of the cup entries are $-1$. By [CTS, Proposition 1.4.5 and (1.15)–(1.16)](https://www.imo.universite-paris-saclay.fr/~jean-louis.colliot-thelene/BGgroup_book.pdf#page=37), the field residue on the henselization is $(w/(w+1))^3$ up to inversion. Its order modulo $n$th powers is $\ell^{\max(0,m-v_\ell(3))}$.

More precisely, compose restriction to the fraction field, vertical residue and valuation at $w=0$ modulo $n$. This homomorphism kills pullbacks of $H^2(\mathbf Q_p,\mu_n^{\otimes2})$ since their residues are constants by functoriality of the unramified coefficient decomposition with uniformizer $p$. It takes $x_m$ to $\pm3\bmod n$. Consequently the order of the local edge class is at least $\ell^{\max(0,m-v_\ell(3))}$. In particular it is exactly $n$ for $\ell\ne3$, even when $\ell\mid p-1$. At $3$ the lower bound still grows without bound. The integral limit is nontorsion at both places, so both rational localizations are nonzero.

For clarity, $H^2(\mathbf Q_p,\mu_n^{\otimes2})$ itself has order $\gcd(n,p-1)$. Its possible presence does not remove the detected valuation. The split Tate sequence is
$$
 0\to\mu_n^{\otimes2}\to E[n](1)\to\mu_n\to0.
$$
When $\ell\nmid p(p^2-1)$ both $H^1$ and $H^2$ of the left term vanish by CTS and finite-field cohomology. Valuation identifies the middle $H^1$ with $\mathbf Z/n$, and the order calculation gives a generator when $\ell\ne3$. These hypotheses hold simultaneously at $7,11$ for primes outside $\{2,3,5,7,11\}$. In general at $p\ne\ell$ the finite-level $H^1$ of the left term has order bounded by the $\ell$-part of $(p^2-1)(p-1)$, again by CTS. Rationally both outer cohomologies vanish and
$$
 H^1(\mathbf Q_p,W_1)\simeq H^1(\mathbf Q_p,\mathbf Q_\ell(1))
 \simeq\mathbf Q_\ell
$$
by valuation. Thus the coefficient of the weight-one quotient used in Part II is nonzero, without needing an integral generator for that quotient.

## 3. Vanishing at $5081$ without a congruence restriction

Put $p=5081\ne\ell$. The proper projective Weierstrass model over $\mathbf Z_p$ is regular. For its affine equation $F=y^2-76xy-77y-x^3+77x^2$, the unique special node is $(1986,1832)$, with both derivatives zero modulo $p$ and $F(1986,1832)/p\equiv3867\bmod p$. This gives regularity at the node. Elsewhere the model is smooth over the base. The three sections are disjoint and smooth. Both entries have vertical valuation zero and are units off the sections by normality. The cup extends to the model by purity, since the horizontal boundary vanishes generically and $H^1(\mathbf Z_p,\mu_n)\to H^1(\mathbf Q_p,\mu_n)$ is injective. Call a model lift $y_m$. Its generic restriction can differ from the chosen $x_m$ locally by a Gysin image of $H^0(D_{\mathbf Q_p},\mu_n)$, of exponent dividing the $\ell$-part of $p-1$.

By [proper base change over a henselian local ring](https://stacks.math.columbia.edu/tag/095S), model $H^2$ is the $H^2$ of the nodal special fibre. Normalization by $\mathbf P^1$ gives geometric $H^1$ equal to $\mathbf Z/n(2)$ with the branch permutation sign and $H^2$ equal to $\mathbf Z/n(1)$. The node is split, so the sign is positive. Finite-field Hochschild–Serre gives an extension of degree-two invariants by degree-one coinvariants. The order of this $H^2$ is bounded by
$$
 \ell^{v_\ell(p-1)+v_\ell(p^2-1)}
$$
independently of $m$. Hence the local restrictions of $x_m$ and their edge images have bounded exponent, and the rational localization is zero. If $\ell\nmid p(p^2-1)$ the vanishing already holds at each finite level. Primes dividing $p^2-1$ require no exclusion in the rational theorem.

## 4. Good places and crystallinity

At good $p\ne\ell$ the Frobenius weights exclude invariants for $W_1$ and $W_1^\vee(1)$, and local duality and Euler characteristic give $H^1(\mathbf Q_p,W_1)=0$. At the good coefficient prime $\ell$, $W_1=H^1_{\rm ét}(\bar E,\mathbf Q_\ell)(2)$ and its Tate dual $H^1_{\rm ét}(\bar E,\mathbf Q_\ell)$ are crystalline. Neither has invariants by the good Frobenius polynomial with roots of complex modulus $\sqrt\ell$. Their de Rham quotients by $\mathrm{Fil}^0$ have respective dimensions two and zero. By [Bloch–Kato, Corollary 3.8.4 and (3.8.5)](https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf#page=23),
$$
 \dim H^1_f(\mathbf Q_\ell,W_1)=2=\dim H^1(\mathbf Q_\ell,W_1).
$$
This also holds at $2$. The Kummer entries of the three primes of $T$ are units at $\ell$, hence crystalline by [Berger §II.4.4](https://arxiv.org/pdf/math/0210184#page=18).

## 5. The eight tensors and the coefficient extension

Use the long-root Levi $M=\mathrm{GL}_2$ of the split dual group and the abelian derived radical $W=\det\oplus(\mathrm{Std}\otimes\det)$ of [Gan–Gurevich §§5.2–4](https://citeseerx.ist.psu.edu/document?doi=3b3a789aea03e68bdb187bdece5dd4f93dea6272&repid=rep1&type=pdf#page=19). For the Levi representation $r_0=V$, set
$$
 r(g)=\exp\!\left(\left(\sum_{p\in T}u_p\kappa(p),z_\ell\right)(g)\right)r_0(g),
$$
using cocycles, with $\kappa(p)$ the Kummer class of $p$. This is a homomorphism by abelianity. The faithful affine representation on $W\oplus1$ is crystalline at $\ell$ and unramified at good primes away from $\ell$. Tensor generation gives geometricity. The off-$T$ parameters are the evaluated ones because all additive entries split on Frobenius-semisimple Weil–Deligne data there. At $\ell$ use crystalline comparison and exactness of the period functor.

At each $p\in T$, diagonalize geometric Frobenius on the Tate basis as $(p^{-1},1)$. The three eigenvalues on the radical are $p^{-1},p^{-1},p^{-2}$, so additive Frobenius can be killed over $\mathbf Q_\ell$. These denominators need only be nonzero. The weight-one monodromy is the binary cubic
$$
 a_pX^3+c_pXY^2+d_pY^3 .
$$
Indeed for simple roots $\alpha$ short, $\beta$ long, the ordered coordinates correspond to $\beta,\alpha+\beta,2\alpha+\beta,3\alpha+\beta$, with the second missing. The bracket of $\mathfrak g_\beta$ with $\mathfrak g_{3\alpha+\beta}$ lies in weight two, so the $d_p$ coordinate reads exactly the local quotient in §2 up to a fixed nonzero basis factor. Here $a_p\ne0$ comes from Tate monodromy, $c_p$ is adjustable by $u_p$ independently at each place, $d_7d_{11}\ne0$ and $d_{5081}=0$. All this takes place in characteristic zero, including when $\ell=2,3$.

For $p=7,11$ a negative label requires a double and a simple root. Choose
$$
 c_p^3=-27a_pd_p^2/4 .
$$
A triple root is excluded by $a_pd_p\ne0$ and the absent $X^2Y$ term. Adjoin one root for each of the two places, of successive degrees at most three. The resulting field has degree at most nine. A solution over the base field for these fixed normalizations exists exactly when each required right side belongs to $\mathbf Q_\ell^{\times3}$. For good $\ell>5$ with $\ell\equiv2\bmod3$, the right sides are units using integral Chevalley and Tate bases as in Part II. For $\ell>5$ the valuation five of the two Tate periods is a unit, the local classes are integral generators, and all root-string factors and Frobenius splitting denominators are units. Cubing is bijective on units by Hensel and $\gcd(3,\ell-1)=1$.

**The prime $5$.** For the two negative places allow the finite coefficient extension above. Tate valuation five is not a unit at $5$, and the unit argument does not apply. No assertion of base-field solvability at $5$ is made.

For a positive supercuspidal at $7$ or $11$ take $c_p=0$ for three distinct roots. At $5081$ take $c_p=0$ for a triple root or $c_p\ne0$ for three distinct roots. The Frobenius centralizer acts by $\det^{-1}\operatorname{Sym}^3$ and these three patterns are the three orbits over the comparison field with monodromy respectively short-root, subregular and long-root for the double, distinct and triple patterns. These give $J_-$, $C_+$ and $J_+$ in Part II by the ordinary parameter calculation there. The transformations preserve Frobenius.

Two finite negatives at $7,11$ give two choices at $5081$ and two positive real choices. One finite negative at either of $7,11$ with the other positive supercuspidal gives two choices at $5081$ and the unique negative real choice. This accounts for eight distinct cuspidal multiplicity-one tensors by [Gan–Gurevich §§14.1 and 16.2](https://doi.org/10.1353/ajm.2006.0040), none exceptional.

## 6. Other coefficient primes

The [field-bounds addendum](g2-coefficient-prime-addendum.md) sharpens the bound at $2,5$. The [bad-prime addendum](g2-short-root-cup-bad-primes.md) handles $7,11,5081$ using the Tate-curve regulator. Its statement at $5081$ concerns the projected monodromy. At coefficient prime $5081$ the projected unit class is nonzero.
