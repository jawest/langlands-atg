# Negative short-root labels for split $G_2$ by an étale cup product

**Part II** · See the [good-prime](g2-short-root-cup-coefficients.md) and [bad-prime](g2-short-root-cup-bad-primes.md) supplements for the extension from $17$ to all coefficient primes.

## 7. The supplementary theorem

Keep the elliptic curve
$$
 E:\ y^2+(1-b)xy-by=x^3-bx^2,\qquad b=77,
 \qquad T=\{7,11,5081\}.
$$
Put $V=V_{17}E$ covariant, $\varepsilon=\varepsilon_{17}$, and take geometric Frobenius. The associated weight-two $\mathrm{PGL}_2$ cusp has untwisted Steinberg input exactly at $T$ among finite places. The global root number is $+1$.

**Theorem.** Eight further cuspidal representations of split $G_2$ in this short-root family admit geometric $G_2(\mathbf Q_{17})$-valued realizations of their ordinary unenhanced parameters at every finite place. They have cuspidal and discrete multiplicity one and all require nonsemisimple global standard representations. Their construction is independent of the proof of the fourteen examples in Part I.

Here are the local conventions used from Part I. Write $J_+$ for $J_{P_2}(\mathrm{St},1/2)$, $C_+$ for $\pi_\epsilon$ and $J_-$ for $J_{P_1}(\mathrm{St},1/2)$ in [Gan–Gurevich (GG), §§7, 9–11](https://citeseerx.ist.psu.edu/document?doi=3b3a789aea03e68bdb187bdece5dd4f93dea6272&repid=rep1&type=pdf#page=48). The first two are positive, the third negative. For $B=S_2^D\nu^{1/2}\oplus S_2^D\nu^{-1/2}$ and $\nu=|\cdot|$, their respective finite standard parameters are
$$
 1+\nu+\nu^{-1}+B,\qquad 1+2S_3^D,\qquad S_3^D+B.
$$
These follow from [Gan–Savin, Main Theorem (iii), Lemma 2.4 and §3.2](https://arxiv.org/pdf/2209.07346#page=9), using [CFZ, Table 2.8.1](https://arxiv.org/pdf/2005.02438#page=17) and [Gan–Savin, proof of Theorem 8.5](https://arxiv.org/pdf/2102.00372#page=28) to identify $C_+$ with the negative extension lift of the $\mathrm{PGL}_3$ Steinberg. The real place has two positive constituents and one negative. We require an even number of negative places by GG §14.1. Theorem 16.3 of GG gives both multiplicities since each tensor below has negative signs, excluding the distinguished exception.

### 7.1. An integral class and its horizontal residues

For $n=17^m$, $m\ge1$, construct compatible Kummer cups with coefficients $\mu_n^{\otimes2}$. Put
$$
 P=(0,0),\quad Q=(b,0),\quad R=(b,b^2),\quad
 f=\frac{y^2(y-bx)}{(x-b)^2},\quad A=f/b,\quad B_0=A\circ[-1].
$$
The three line intersections give
$$
 \operatorname{div}y=2P+Q-3O,\quad
 \operatorname{div}(y-bx)=P+2R-3O,\quad
 \operatorname{div}(x-b)=Q+R-2O .
$$
Consequently $\operatorname{div} f=5P-5O$, and $f(-P)=f(0,b)=b$. At $P,-P$ one entry specializes to one. At $O$ both orders are $-5$ and $B_0/A$ has residue $-1$ because inversion acts by $-1$ on the tangent. The horizontal tame symbols are one.

Let $D=\{O,P,-P\}$ and $U=E-D$. By [Colliot-Thélène–Skorobogatov (CTS), Theorem 2.3.1 and §2.3](https://www.imo.universite-paris-saclay.fr/~jean-louis.colliot-thelene/BGgroup_book.pdf#page=57), localization and purity give
$$
 H^0(D,\mu_n)\to H^2(E,\mu_n^{\otimes2})
 \to H^2(U,\mu_n^{\otimes2})\to H^1(D,\mu_n).
$$
The left term vanishes and the computed boundary of $[A]\cup[B_0]$ is zero. Hence there is a unique extension, compatible with reduction of coefficients.

For $L=\mathbf Q,\mathbf Q_7,\mathbf Q_{11}$, geometric Kummer theory and trace identify geometric cohomology in degrees one and two with $E[n](1)$ and $\mu_n$. The latter has no invariants. The section $O$ splits constants, so the bottom row of Hochschild–Serre receives no nonzero differential. The total-degree-two filtration therefore gives
$$
 0\to H^2(L,\mu_n^{\otimes2})\to H^2(E_L,\mu_n^{\otimes2})
 \to H^1(L,E[n](1))\to0 .
$$
Use the functorial edge classes $z_n$ of the extended cup. The same edge map applies at $5081$ since $5081\not\equiv1\bmod17$.

### 7.2. The two nonzero localizations

At $p=7,11$ the vertical generic point of the original model is smooth on the integral special fibre $y^2+xy=x^3$. On its normalization, $w=y/x$ gives $x=w(w+1)$ and inversion is $w\mapsto-1-w$. Thus
$$
 \bar f=w^3x,\qquad \overline{f\circ[-1]}=-(w+1)^3x,\qquad
 v(A)=v(B_0)=-1.
$$
In the field-residue convention of [CTS Proposition 1.4.5 and (1.15)–(1.16)](https://www.imo.universite-paris-saclay.fr/~jean-louis.colliot-thelene/BGgroup_book.pdf#page=37) the residue is $(w/(w+1))^3$. Inverting it for the opposite convention gives the same order. Its valuation at zero is prime to $17$, so its order modulo $n$th powers is $n$. This calculation can be made on the henselization of that DVR and applies in mixed characteristic. Restriction to this field proves that the local extended class already has order $n$.

Since $p,p^2\not\equiv1\bmod17$, CTS Proposition 1.4.5 gives $H^i(\mathbf Q_p,\mu_n^{\otimes2})=0$ for $i=1,2$ by the finite-field calculation. In particular the local edge map is injective. The split Tate sequence
$$
 0\to\mu_n^{\otimes2}\to E[n](1)\to\mu_n\to0
$$
now yields
$$
 H^1(\mathbf Q_p,E[n](1))\simeq\mathbf Q_p^\times/\mathbf Q_p^{\times n}
 \simeq\mathbf Z/n
$$
via valuation. The class is a generator at each of the two places. We have obtained simultaneous nonvanishing of a single class. Independent prescription of its two coordinates is unnecessary.

The transition on the torsion-point coordinate is multiplication by $17$. Finite invariant groups satisfy Mittag–Leffler, so [Jannsen, (2.1) and Theorem 2.2](https://epub.uni-regensburg.de/26684/1/jannsen12.pdf#page=9) give a class in $H^1(\mathbf Q,T_{17}E(1))$ with these localizations. Its rationalization $z\in H^1(\mathbf Q,V(1))$ remains nonzero at both places.

### 7.3. The other primes

At good $p\ne17$, $V(1)$ and its Tate dual have no invariants by the good Frobenius weights. Local duality and Euler characteristic give $H^1(\mathbf Q_p,V(1))=0$. At $17$ the discriminant is $1\bmod17$ and counting gives $\#E(\mathbf F_{17})=15$. Crystalline comparison gives polynomial $X^2-3X+17$ on $H^1_{\rm ét}$. For $W_1=V(1)=H^1_{\rm ét}(2)$, the Tate dual is $H^1_{\rm ét}$. Neither has invariants, and their de Rham quotients by $\mathrm{Fil}^0$ have respective dimensions two and zero. By [Bloch–Kato, Corollary 3.8.4 and (3.8.5)](https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf#page=23),
$$
 \dim H^1_f(\mathbf Q_{17},W_1)=2=\dim H^1(\mathbf Q_{17},W_1).
$$
Thus $z$ is crystalline.

**Vanishing at $5081$.** Put $p=5081$. The projective Weierstrass model over $\mathbf Z_p$ has integral nodal special fibre. The node is $(1986,1832)$. For $F=y^2-76xy-77y-x^3+77x^2$ both derivatives vanish there modulo $p$, and $F(1986,1832)/p\equiv3867\bmod p$. This proves regularity of the total model at the node. Elsewhere it is smooth over the base. The three sections are disjoint and smooth. Both functions have zero vertical valuation since $b$ is a unit and their reductions are nonzero rational functions. Normality and the horizontal divisors show they are units off the sections. Their cup extends across the sections by purity since the boundaries vanish at the generic points and $H^1(\mathbf Z_p,\mu_n)\to H^1(\mathbf Q_p,\mu_n)$ is injective. The resulting generic-fibre class is the original one by uniqueness.

[Proper base change over the henselian local ring](https://stacks.math.columbia.edu/tag/095S) identifies the model cohomology with that of the special fibre. The normalization exact sequence for its nodal cubic, with normalization $\mathbf P^1$, gives geometric cohomology in degrees one and two equal to $\mathbf Z/n(2)$ up to the character exchanging the two branches, and $\mathbf Z/n(1)$ respectively. Arithmetic Frobenius has multipliers $\pm p^2$ and $p$. Since $p\equiv15\bmod17$ and $\pm15^2\not\equiv1\bmod17$, degree-one coinvariants and degree-two invariants vanish. Finite-field Hochschild–Serre gives $H^2=0$. Consequently $z_{5081}=0$ even before rationalization at each finite level.

### 7.4. A representation in the derived radical

Use simple roots $\alpha$ short and $\beta$ long of the dual group. The Levi $M$ with derived root $\beta$ is $\mathrm{GL}_2$. In weights $e_1,e_2$ take $\alpha=e_2,\ \beta=e_1-e_2$. By [GG §§5.2–4](https://citeseerx.ist.psu.edu/document?doi=3b3a789aea03e68bdb187bdece5dd4f93dea6272&repid=rep1&type=pdf#page=19), the commutator of its unipotent radical is abelian with Lie algebra
$$
 W=\mathfrak g_{2\alpha+\beta}\oplus\mathfrak g_{3\alpha+\beta}
       \oplus\mathfrak g_{3\alpha+2\beta}
 \simeq\det\oplus(\mathrm{Std}_2\otimes\det).
$$
For the Levi representation $r_0=V$ this is $\varepsilon\oplus V(1)$. Write $\kappa(p)$ for the Kummer class of $p$. With cocycle representatives, put
$$
 C=\left(\sum_{p\in T}u_p\kappa(p),z\right),\qquad
 r(g)=\exp(C(g))r_0(g).
$$
The cocycle law and the abelian radical prove multiplicativity. At $17$ the Kummer terms are unit classes, hence crystalline. The affine action on $W\oplus1$ is crystalline by the extension criterion for $H^1_f$. This representation is a closed embedding of $W\rtimes M$ since its Levi action recovers $g$ from $\det g$ and $(\det g)g$. Tensor generation thus gives crystallinity in degree seven. At good primes away from $17$ the local extension classes vanish. The Levi seven is $1+\det+\det^{-1}+\mathrm{Std}_2+\mathrm{Std}_2^\vee$, giving the spherical parameter of Part I there and after crystalline comparison at $17$.

### 7.5. Full local monodromy and the coefficient field

At $p\in T$ diagonalize geometric Frobenius on the Tate basis with entries $p^{-1},1$. Its cocharacter has pairings $0,1$ with $\alpha,\beta$. The eigenvalues on $W$ are $p^{-1},p^{-1},p^{-2}$. Conjugation in $W$ therefore removes the additive Frobenius component. Inertia is unipotent and
$$
 \operatorname{Ad}(\operatorname{Frob})N=p^{-1}N.
$$
The only surviving root spaces have roots $\beta,\alpha+\beta,2\alpha+\beta,3\alpha+\beta$. The second is absent from our subgroup. The bracket of $\mathfrak g_\beta$ with $\mathfrak g_{3\alpha+\beta}$ lands in the weight-two root $3\alpha+2\beta$. Thus the Frobenius adjustment preserves the weight-one quotient reading the value of $z_p$. Equivalently project the affine representation to each of the two Tate extension quotients before taking inertia logarithms.

The centralizer of this Frobenius is the other Levi, with root $\alpha$. The weight-one space maps isomorphically to the Heisenberg radical modulo its center. GG §5.4 gives its action as $\det^{-1}\operatorname{Sym}^3$. In their ordered root basis the monomials are $X^3,3X^2Y,3XY^2,Y^3$. Absorb the factor three in the adjustable coefficient and write
$$
 F_p(X,Y)=a_pX^3+c_pXY^2+d_pY^3.
$$
Here $a_p$ is the nonzero Tate monodromy of $E$, unrelated to the Fourier coefficient notation in Part I. The coefficient $d_p$ is the valuation of the quotient of $z_p$ onto $\mathbf Q_{17}(1)$ up to a basis unit. The coefficient $c_p$ is freely adjustable by $u_p$ since the three Kummer valuations are the three coordinate vectors.

For precision choose the split Chevalley lattice over $\mathbf Z_{17}$, with $X_\beta$ the upper matrix unit in the Levi. Identify the rank-two root string with the determinant-twisted standard lattice using a primitive lower vector. Its raising coefficient is a unit by the root string formula. The binary cubic string has structure constants among $\pm1,\pm2,\pm3$, so the displayed monomial coordinates have unit change of scale. An integral Tate basis exists locally, and Frobenius diagonalization and the additive adjustment use only $1-p^{-1}$ and $1-p^{-2}$ as denominators, both units. With the tame character normalized by Kummer of $p$, at $7,11$ the Tate valuations are five and §7.2 gives integral generators. Thus $a_p,d_p$ are units. These assertions are unaffected by integral changes of basis.

At either of $7,11$, impose
$$
 4c_p^3=-27a_pd_p^2.
$$
The right side divided by four is a unit. Cubing is bijective on $\mathbf Z_{17}^\times$ by $\gcd(3,16)=1$ and Hensel lifting. Hence the coefficients may be chosen over $\mathbf Q_{17}$. The discriminant $-a_p(4c_p^3+27a_pd_p^2)$ vanishes. A triple root is excluded by $a_pd_p\ne0$ and the missing $X^2Y$ term. Alternatively choose $c_p=0$ for three distinct roots. At $5081$ we have $d_p=0$, so $c_p=0$ gives a triple root and $c_p\ne0$ gives three distinct roots.

Over the algebraically closed comparison field the projective linear group is transitive on each of these three root patterns. Scalar matrices act with weight one, so the same classification holds for nonzero cubics under the twisted action. The triple-root representative $X^3$ gives long-root monodromy $J_+$. The double and simple pattern $XY^2$ gives short-root monodromy $J_-$. The distinct-root representative $X^3+3XY^2$ gives the sum of the commuting long and short root vectors, hence the diagonal Deligne group with standard representation $1+2S_3^D$, giving $C_+$. The cocharacter above is half the sum of the two commuting coroots. Thus these representatives have precisely the infinitesimal Frobenius of the three rows in §7. The conjugations preserve Frobenius throughout. This proves equality of the ordinary Weil–Deligne pairs, including their nilpotents, over the comparison field.

### 7.6. Counting and scope

| At $7,11$ | At $5081$ | Real choice | Count |
|---|---|---|---:|
| Both $J_-$ | $C_+$ or $J_+$ | Either positive | 4 |
| One $J_-$, the other $C_+$ | $C_+$ or $J_+$ | Negative | 4 |

All eight have positive global sign product. At good finite places the irreducible degenerate principal series from a one-dimensional Levi representation is nongeneric. The selected alternative monodromies exclude semisimple global standard realizations by the Chebotarev argument of Part I. This proves the theorem.

**Scope ledger.** The new arithmetic input is one integral cup class with the stated localizations and three independently adjustable Kummer coefficients. The eight examples are additional to the fourteen of Part I. They are proved for coefficient prime $17$. Matching concerns ordinary unenhanced finite parameters after coefficient comparison. The real choice ensures automorphic occurrence and carries no claim of full real matching from a Galois involution. The construction does not prescribe arbitrary negative patterns at $5081$, settle the distinguished multiplicity exception, or identify a general exceptional Arthur classification.
