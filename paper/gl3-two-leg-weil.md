# Split GL₃: the two-leg swap as a Weil morphism

We use the tensor-induced Weil structures. This follows the [geometric calculation at 52428d2](https://github.com/jawest/langlands-atg/blob/52428d28edc44dd17c12ccab37fb9d842baca719/paper/gl3-satake-geometric-hom.md).

## Result and conventions

Let $G=\mathrm{GL}_3$ be split over $\mathbf F_q$, with standard torus, Borel, Iwahori and curve parameter, and $k=\overline{\mathbf F}_\ell$, $\ell\nmid q$. Work on the geometric categories. Use $F$ for Galois pullback with the convention that a Weil structure $w_X:FX\to X$ acts on rational-point stalks by arithmetic Frobenius $\gamma:c\mapsto c^q$. Equivalently fix the convention by requiring cyclotomic character $q$ on $\mathbf Z_\ell(1)$. This is $k$-linear. Use the inverse action throughout for geometric Frobenius.

Write $\star_s$ for spherical convolution, $\star$ for flag convolution, $\Pi$ for the regular projection, and $\star^0$ for its exact quotient product. Take $A$ to be the standard Satake object, the shifted constant sheaf on the minuscule $\mathbf P^2$, with its split model $k[2]$. Put $J=\Pi Z(A)$.

**Claim.** With one common Frobenius lift for nearby cycles, there is an explicit comparison from the two-leg simultaneous cycles to $Z(A)\star Z(A)$ over $\mathbf F_q$ intertwining transposition with the centrality map. After projection this gives the self-commutor $c_{J,J}$ of the symmetry transported from the regular centralizer. In particular, for the quotient convolution comparison $b^0_{X,Y}:F(X\star^0 Y)\to FX\star^0 FY$,
$$
 b^0_{J,J}F(c_{J,J})=c_{FJ,FJ} b^0_{J,J}.
$$
This verifies the self-commutor test in the cited note. The comparison is built **before** the Serre quotient, by taking the diagonal and then the actual monoidality isomorphism of the central functor. There is also a direct one-variable verification below.

Here “over $\mathbf F_q$” refers to morphisms with the indicated descent data on perverse sheaves and the resulting maps in the geometric quotient with Weil structure. No assertion about an equivalence of arithmetic Serre quotients is needed. The argument supplies a descent check in addition to the geometric theorems cited below.

## 1. Common Frobenius and convolution

Use finite coefficient fields inside $k$ and extend scalars, as in BRR §4.1 and the book §9.5.1. Choose one lift of $\gamma$ in the trait Galois group, fixing a compatible system of prime-to-characteristic roots of the parameter. Indeed one can first act on the maximal tame extension by Frobenius on constants and fix those roots, then lift. Do this in the common coordinate for all one-variable diagrams. The book §9.5.2, (9.5.2)–(9.5.3) and Remark 9.5.1 explain the choice, the Weil action and the lift for perverse nearby cycles. Use the perverse shift, with no additional half twist. At finite coefficients the relevant perverse arrows are arithmetic when they intertwine descent. Equivalently construct them over the base, checking isomorphisms geometrically. This does not assert full faithfulness for arbitrary derived morphisms.

The convolution diagram uses pullback on a product, descent along a smooth torsor and pushforward under composition of modifications. It is defined over the split field. One may work on bounded supports with sufficiently high finite jets, as in the book (2.4.4). Transport of all three operations gives
$$
 b_{X,Y}:F(X\star Y)\xrightarrow{\sim}FX\star FY .
$$
For three factors the two composites are the same comparison on the common three-modification diagram, by transitivity of pullback, descent and composition of pushforwards. The trivial modification gives the unit comparison. The same reasoning works on the spherical side.

Galois transport is perverse exact. Each orbit label has a representative given by a diagonal loop and a permutation matrix over the split field. Thus the positive-length IC Serre subcategory in BRR §5.1 is stable. BRR Lemma 5.1 and Proposition 5.2 give
$$
 \Pi X\star^0\Pi Y=\Pi\,{}^pH^0(X\star Y).
$$
Apply $\Pi\,{}^pH^0$ to $b$, using its naturality to descend through the quotient. Both quotient associativity maps are induced from perverse degree zero of the triple product, so this yields a strong monoidal $F$ on the quotient. This step alone says nothing about the symmetry.

## 2. The simultaneous and diagonal diagrams

Use AR §4.3 with fixed leg $\delta_{\rm Fl}$ and two moving legs $A,B$ (take both standard). On the locus of distinct nonzero positions, (4.2) gives
$$
 \delta_{\rm Fl}\boxtimes A\boxtimes B\boxtimes k_{\mathrm{conf}}[2].
$$
Extend by intermediate extension to both positions nonzero, allowing the diagonal. Denote the result by $\mathcal C_{A,B}$. The position swap exchanges the two Grassmannians and the two coordinates, fixes the whole diagonal fiberwise, and acts identically on the origin fiber. Use the swap on $A,B$ and the canonical pullback of the **single** constant base factor $[2]$ as in the book (1.3.4)–(1.3.5). Braiding two separately shifted curve factors without adjusting the sign would give an erroneous minus sign. The component parity correction of §§1.3.3 and 3.5.1 is trivial here since $2\rho=(2,0,-2)$.

Let $T_{A,B}$ denote the simultaneous cycles for both legs going to the base point. With $j$ the nonzero-positions open immersion, $i_0$ the inclusion at the origin and $f$ the position map, the finite stages are
$$
 {}^pH^{-2}i_0^* Rj_*
  \big(\mathcal C_{A,B}\otimes f^*(\mathcal L_a\boxtimes\mathcal L_b)\big).
$$
AR §2.6 uses the section at $1$ and the semidirect action of Galois and $\mathbf Z_\ell(1)$. Its inclusions (2.10) and multiplication (2.11) are defined over the base. Therefore exchanging $a,b$ gives a Weil isomorphism $s:T_{A,B}\to T_{B,A}$ on stabilization, taking $a=b$ cofinally if desired. Use AR §3.2, Definition 3.1 and Remark 3.2(2) on finite supports. **AR §4 assumes an algebraically closed field.** Use Theorem 4.2 there for geometric stabilization and invertibility, with the finite-stage arrows themselves constructed over $\mathbf F_q$.

Take $\alpha$ merging both labels at one nonzero position, then $\beta$ sending that position to zero. For this choice, (3.9) has a particularly direct description. Write $\Delta$ for the nonzero diagonal and $j_\Delta$ for the nonzero part of the one-position space. Apply the adjunction unit for $\Delta$ inside the nonzero open, then restrict at the origin. This gives the arrow
$$
 i_0^* Rj_* H \longrightarrow
 i_{0,\Delta}^* Rj_{\Delta *}\Delta^* H
$$
by composition of pushforwards and the closed diagonal, with $H$ the twisted complex above. Apply (3.11), here precisely $\mathcal L_a\otimes\mathcal L_b\to\mathcal L_{a+b-1}$, then take perverse degree $-2$. On the right this is degree $-1$ for the input $\Delta^*\mathcal C_{A,B}[-1]$, as in Example 3.10. These are the diagonal specializations of the construction of §3.7. All operations commute with transport.

The fixed leg at zero factors off on the nonzero diagonal by disjointness. The book Lemma 3.5.3(1)–(2) identifies the shifted diagonal restriction on the moving part with $(A\star_s B)\boxtimes k_{\mathbf G_m}[1]$ by fusion. The fusion comparison is over the base by the two-modification convolution diagram and proper base change along the diagonal. Its intermediate-extension identification is uniquely determined on the disjoint open. Interchanging the legs induces precisely $c^s_{A,B}$ by (1.3.5) and the even parity above.

For the last single specialization use AR Example 3.11(1), Remark 4.4(1) and the book Proposition 3.2.1(2) with the flag unit. Here unipotent cycles give the full central sheaf by BRR Proposition 4.4(2). To see the arithmetic convention in the one-leg comparison, on the geometric trait the degree $-1$ term of the punctured-direct-image formula takes inertia invariants of the perverse nearby cycles tensored with $L_a$. This is the degree-zero invariants term of derived inertia invariants after the perverse shift. On the unipotent part these are equivariant functions on $\mathbf Z_\ell(1)$ with values in nearby cycles. Evaluation at zero identifies the stable invariants with that part. Indeed the inverse sends $v$ to the orbit function $t\mapsto m(t)v$ for the translation action $f(z)\mapsto f(z-t)$, which lies in some $L_a$ by the finite binomial expansion for unipotent monodromy. Evaluation is Galois compatible because zero is fixed and the roots of the parameter were chosen compatibly. Translation on functions induces **inverse** monodromy, as recorded in Example 3.11. This identification needs no splitting of the Galois filtration.

Thus the resulting $D_{A,B}:T_{A,B}\to Z(A\star_s B)$ is a Weil isomorphism by AR Theorem 4.2. The square is
$$
\begin{array}{ccc}
 T_{A,B}&\xrightarrow{s}&T_{B,A}\\
 \downarrow D_{A,B}&&\downarrow D_{B,A}\\
 Z(A\star_s B)&\xrightarrow{Z(c^s_{A,B})}& Z(B\star_s A).
\end{array}
$$
It commutes already by naturality of the diagonal unit and **commutativity of pointwise multiplication** in AR Lemma 2.2(6).

This comparison uses pointwise multiplication, its symmetry and compatibility with inclusions. On constant functions it sends the product of the two units to the unit; no assertion about multiplication on the top graded quotients is needed.

## 3. Matching the specific BRR arrows

Use BRR Theorem 4.2(4) in its stated direction,
$$
 \phi_{A,B}: Z(A\star_s B)\longrightarrow Z(A)\star Z(B).
$$
Here is the descent check for this particular comparison. BRR §§4.2–4.3 refer to the book for the construction. In the book Theorem 3.4.1 the direction is reversed. Diagram (3.4.2) identifies convolution of the two moving modifications **at the same position** over the punctured curve with the constant family of the spherical convolution, with the one base shift $[1]$. It uses only trivialization by the translated coordinate and composition of modifications. Apply nearby cycles and the book Corollary 2.4.3. Invert the resulting book map to obtain $\phi$.

More explicitly, that corollary uses the following comparisons.

* Pull back twisted external products along the two smooth finite-jet torsors in (2.4.4). Smooth base change commutes with Galois transport.
* On the product over the same trait use the relative Künneth isomorphism of Lemma 2.4.2. Before inversion its map is from the product of nearby cycles to nearby cycles of the relative product with the relative shift $[-1]$. It uses the same geometric generic point on the two sides. The exterior product map followed by restriction to the diagonal is equivariant for the **diagonal** trait Galois action, by adjunction and base change. See Proposition 9.1.6(3), Remark 9.1.7 for the diagram and §9.5.2 for the étale analogue. In the étale description one takes the external product of the two specialization maps on geometric generic fibers over the common trait. Pulling back by a trait Galois element acts on both factors and commutes with their product. Using unrelated Frobenius lifts here would not give the claimed square.
* Descend from the torsors, then commute nearby cycles with proper pushforward for multiplication (2.4.6). Both are natural under base transport. The isomorphism can be checked after forgetting the action.

Consequently $b_{Z(A),Z(B)}F(\phi_{A,B})$ followed by $w_{Z(A)}\star w_{Z(B)}$ equals $\phi_{A,B} w_{Z(A\star_s B)}$ for the convolution-induced structure on the spherical input.

Define $K_{A,B}=\phi_{A,B}D_{A,B}$. The required identification is now the equality
$$
 K_{B,A}sK_{A,B}^{-1}
   =\phi_{B,A}\,Z(c^s_{A,B})\,\phi_{A,B}^{-1}
   =\sigma_{A,Z(B)}.
$$
The last equality is exactly BRR §3.1(1) and Theorem 4.3, a geometric equality of the indicated arrows. This builds a specific Weil comparison. AR Remark 4.4(2) describes the geometric permutation under (4.3), without asserting arithmetic descent. No uniqueness assertion for arbitrary identifications of the simultaneous cycles with a convolution is needed.

**Independent check on centrality.** Put $Y=Z(B)$. The book (3.2.1)–(3.2.3), Proposition 3.2.1 and Theorem 3.2.3 give the span
$$
 Z(A)\star Y \ \xleftarrow{\,l\,}\
 \Psi_{y\cup0}(A\boxtimes Y\boxtimes k_{\mathbf G_m}[1])
 \ \xrightarrow{\,r\,}\ Y\star Z(A).
$$
The generic identifications are the two orders of modification at disjoint $y$ and $0$. Use the same Corollary 2.4.3 on each side, with nearby cycles of the constant flag family canonically $Y$. Thus $rl^{-1}$ is Weil, and is the centrality map with the sign already checked. This verification of descent of the specific commutor does not depend on the top-quotient issue in AR §2.6. In the book §3.5.8, (3.5.10) is the total swap, (3.5.11) the diagonal fusion swap, and (3.5.12) exchanges the two **different** specialization orders by the identity on the common complex $\mathcal C(B,Z(A))$. It does not preserve one chosen order separately. Theorem 3.5.1 supplies the commutative square. We are over a coefficient field, so the cohomological flatness condition in that proof is automatic.

## 4. Passing to the symmetry

By BRR Theorem 4.2 and Lemma 5.6 the central products are perverse and the commutor above projects to the centrality arrow of $Z^0$. BRR Theorem 5.4 applies because both lattice quotients by roots and coroots for $\mathrm{GL}_3$ are free of rank one and Figure 5.1 gives $\ell>1$ for $A_2$. More precisely Proposition 3.1 gives the **monoidal** comparison with restriction used in Proposition 5.8. Corollary 9.3 extends the reconstructed category to the whole quotient, and Proposition 9.4 identifies its group with $C=Z_{\mathrm{GL}_3}(u)$, $u$ regular unipotent. Transport ordinary symmetry from $\operatorname{Rep}_k(C)$. Because restriction preserves the ordinary flip and the comparison is monoidal, the central-functor formula in §3 gives exactly this transported symmetry on $J,J$.

The Weil equation after projection is
$$
 (w_J\star^0 w_J)b^0_{J,J} F(c_{J,J})
 = c_{J,J}(w_J\star^0 w_J)b^0_{J,J}.
$$
Naturality of the transported symmetry and cancellation of $w_J\star^0 w_J$ prove the claimed pullback identity.

For completeness, compare the transported symmetry and its pullback by the strong monoidal equivalence $F$. Their agreement on $J,J$ implies agreement on pairs of tensor words by the hexagon, including dual letters by the evaluation and coevaluation identities determining the crossings with duals. Then use additivity and naturality for subobjects and quotients, since both products are exact. The standard representation restricted to $C$ is faithful as a closed embedding. The coefficients of it and its dual generate $k[C]$ as an algebra, so finite-dimensional comodules are subquotients of finite sums of those words. Indeed each embeds via its coaction into finitely many copies of the regular comodule, and its finite coefficient space is covered by the matrix-coefficient maps from finitely many tensor words. Thus $F$ is symmetric. No choice of a Frobenius-stable reconstruction ideal enters.

## 5. The line fixes the normalization

Use the geometric fiber functor $\omega$ supplied by the equivalence. A tensor identification $\iota:\omega\to\omega F$ exists over the algebraically closed coefficient field by neutral Tannakian duality (the isomorphism torsor is under the finite-type group $C$). It need not be canonical. Write $P=\omega(w_J)\iota_J$. With $m_J$ the chosen geometric monodromy, BRR Proposition 5.8 identifies $\omega(m_J)=u$. The action on tame inertia gives
$$
 w_J F(m_J) w_J^{-1}=m_J^q,\qquad PuP^{-1}=u^q .
$$
Replacing a generator by its inverse leaves the exponent unchanged. Inverting Frobenius changes it to $q^{-1}$ in $\mathbf Z_\ell^\times$. This is a group-power identity, with no logarithm in small characteristic.

Since $1+u+\cdots+u^{q-1}$ is invertible, the **actual** line $L=\ker(m_J-1)$ inherits its Weil structure from $J$. Write $\lambda=P|_{\ker(u-1)}$ as a scalar using $\iota$. For the tensor-induced structures on divided powers (intersection of kernels of adjacent swaps minus identity) or ordinary powers (quotient by the sum of the images), the Weil operator on
$$
 \operatorname{Hom}_{\mathcal P^0}(L^{\star^0 m},V)
 \simeq (\omega V)^{U},\qquad C=\mathbf G_m\times U ,
$$
is the action induced by $\lambda^{-m}P^{\otimes m}$, using a basis of the kernel line. Indeed the action on a morphism is $w_V F(f)w_{L^{\star^0m}}^{-1}$. Changing $\iota$ multiplies the comparison by a centralizer element whose unipotent part acts trivially on these invariants and whose scalar part cancels against the source. There is no division by $m!$. This calculation gives neither an assumed numerical eigenvalue on $L$ nor a comparison to independently Tate-twisted standard or costandard models without matching their Weil structures.

## Two resulting finite-field comparisons

In coefficient characteristic three, for the tensor-induced degree-thirteen divided object, the five-dimensional regular-quotient Hom has normalized arithmetic Frobenius eigenvalues four (+1) and one (-1) over the split field of size two. It is the identity after base change to the field of size four. In coefficient characteristic two, the degree-four divided Hom for the split field of size three has one size-two Jordan block and one size-one block; its action becomes the identity over the field of size nine. The algebraic matrices are computed in the [GL₃ normalizer note](gl3-frobenius-normalizer.md), and the Hom dimensions in the [modular Satake comparison](gl3-satake-geometric-hom.md). These statements use the induced line and induced tensor operations above. They are not traces on the entire central sheaf.

## Primary texts checked

* [Achar–Riche, Higher nearby cycles and central sheaves on affine flag varieties, v2](https://arxiv.org/pdf/2305.11696v2), Lemma 2.2, §2.6, §3.2, Examples 3.10–11, §3.7, §§4.1–4.3, Theorem 4.2 and Remark 4.4.
* [Bezrukavnikov–Riche–Rider, Modular affine Hecke category and regular unipotent centralizer, v2](https://arxiv.org/pdf/2005.05583v2), §§3.1, 4.1–4.3, 5.1–5.3, Proposition 5.8, Corollary 9.3 and Proposition 9.4.
* [Achar–Riche, Central sheaves on affine flag varieties](https://riche.perso.math.cnrs.fr/central.pdf), the detailed construction referenced in BRR as [AR3]. See §§1.3.3, 2.4, 3.2, 3.4, 3.5.1–8, 9.1 and 9.5.1–2. Numbering follows the linked draft.
