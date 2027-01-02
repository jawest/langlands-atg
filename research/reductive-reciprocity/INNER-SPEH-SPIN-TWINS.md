# A single tuple of local representations in Spin and four exceptional groups

**Research draft for review.** This is a Galois-side application of [the Jacquet–Langlands draft, §10](jl-monodromy/jl-monodromy.pdf#page=17). No signed-seed argument from §9 is needed. There is no claim of automorphic transfer to any exceptional group, or of failure of a semisimple local-to-global principle. The feature here is nonsemisimple extension data, invisible even on the full decomposition groups. There is no novelty claim.

**Statement.** In each of the split groups of types $F_4,E_6,E_7,E_8$ there is an uncountable family of continuous homomorphisms from $G_{\mathbf Q}$ over one finite extension of $\mathbf Q_3$, unramified outside $2,3,5,17$, crystalline at three in algebraic representations, with the following properties:

* At each place they are conjugate **as homomorphisms of the decomposition group**, by points over the coefficient field. The conjugator may depend on the place.
* On restriction to **any** finite extension of $\mathbf Q$ their kernels remain pairwise distinct.
* The images lie in a proper subgroup of type $D_4$, in fact inside the image of a common $\mathrm{Spin}_7$ there. The semisimplifications in each algebraic representation agree. These are not dense or completely reducible counterexamples.

**Why impose the Jacquet–Langlands data?** The bare existence of locally conjugate nonsemisimple maps is much easier. For instance two-dimensional Kummer extensions already give a family by varying two nonzero valuations with fixed nonzero logarithm, as in §7 of the paper. They even map into exceptional groups: use a root subgroup and a cocharacter pairing to one with its root (use an adjacent simply laced edge and the negative neighbouring coroot). The torus rescales the local Kummer classes where necessary. The point here is to retain the specific modular constituents and both long local strings before mapping to the exceptional group. In the eight-dimensional orthogonal example the two nilpotent blocks at each of five and seventeen have lengths $(4,4)$, not just a single root direction. All local changes in our family can be made by unipotents.

The same construction works in $\mathrm{Spin}_{4m}$ for any even $m\ge2$ and in $\mathrm{SO}_{4m}$ for all $m\ge2$. It matters that we can make the local conjugacies in a vector group, not just in a general linear group.

## 1. An orthogonal shear

Put $k=2m$ and take $T=U\oplus U(1)$ as in Proposition 13 and Theorem 20 of the paper. On the even slots $U$ use the alternating form $B$ given by the coefficient of $x^{k-2}$ in the polynomial determinant of two vectors. The even matrix correction has determinant one, so this form is perfect with multiplier $\det R_0\,\varepsilon^{k-2}$. Identify the odd slots with the same vector space using multiplication by $x$. The symmetric form
$$
          Q((u,v),(u',v'))=B(u,v')-B(v,u')
$$
is hyperbolic with multiplier $\mu=\det R_0\,\varepsilon^{k-1}=\psi\varepsilon^k$ under $T$. Recall $\det R_0=\psi\varepsilon$, where $\psi=(8/\cdot)$, and $\varepsilon$ is cyclotomic.

The operator $A$ of Theorem 20 carries the second block to the first by multiplication by $x^2$, zero on the first. That multiplication is self-adjoint for $B$, by coefficient extraction. Hence $I+sA$ preserves $Q$ for every scalar $s$. It belongs to the abelian unipotent radical of the stabilizer of the first maximal isotropic block.

Choose a quartic Dirichlet character $\xi$ modulo 16 with $\xi^2=\psi$: take $\xi(3)=i$ and $\xi(-1)=1$ on the generators. Set $\theta=\xi\varepsilon^m$, so $\theta^2=\mu$. After extending coefficients to include $i$, the representations
$$
                  \rho_c(g)=(I+c(g)A)\,\theta(g)^{-1}T(g)
$$
land in split $\mathrm{SO}_{4m}$. Indeed after twisting, the diagonal part acts by $g_L$ on $L=\theta^{-1}U$ and by its inverse transpose on $L^*$, so has determinant one.

Take integral Kummer cocycles $\kappa_5,\kappa_{17}$ as in §7 and put
$$
          c=a\kappa_5+b\kappa_{17},\qquad
          a,b\in\mathbf Q_3,\qquad a\log_3(5)+b\log_3(17)=1 .
$$
This is an affine line on which no two distinct points are proportional.

## 2. The local conjugator can be taken in the radical

For two points the difference cocycle $(c-c')A$ defines a split extension at **every** place. At three its Kummer class vanishes by the equation of the line. At five and seventeen this is exactly the complementary-chain computation of §10, valid for arbitrary tame coefficient. At every other place the scalar class vanishes. A common character twist does not change the coefficient module.

Thus locally this cocycle is a coboundary in $\mathrm{Hom}(L^*,L)$. It lies in $\bigwedge^2 L$, an equivariant direct summand by antisymmetrization. Project a local primitive into that summand. The corresponding shear now conjugates the two actions in the orthogonal group, with determinant one. This projection argument avoids even a possible square-class ambiguity in rescaling the two blocks.

## 3. The Spin lift

For clarity, use the split Clifford algebra on $L\oplus L^*$, with quadratic form $q(v,\ell)=\ell(v)$. These are the usual exterior-algebra formulas; compare [Alekseev–Meinrenken, §5.1](https://arxiv.org/pdf/math/0209347#page=10) for the real version. We give the algebraic normalization here, not an absolute-value square root.

Exterior multiplication and contraction identify the Clifford algebra with $\mathrm{End}(\bigwedge L)$: products give the projector onto scalars and then all matrix units. For $g\in\mathrm{GL}(L)$, $\bigwedge g$ is an even Clifford unit implementing $\mathrm{diag}(g,g^{-t})$. Its product with its reversion is the scalar $\det g$. Indeed the product is scalar since it centralizes all vectors, and is a character. On a single-coordinate scaling by $t$ the operator is $1+(t-1)e e^*$ for a basis vector and its dual. Reversion replaces the projector by its complement, giving norm $t$. Thus on this Levi a Spin lift amounts to a square root of its determinant character. On the radical the lift is canonical: exponentiate exterior multiplication by the bivector, with the sign fixed by its commutator on contractions. That commutator gives the skew shear and higher commutators on vectors vanish. The bivectors commute, reverse to their negatives, and the lift is equivariant under the Levi.

Now
$$
 \det U=\prod_{j=0}^{m-1}\det R_0(2j)
       =\psi^m\varepsilon^{2m^2-m},\qquad
 \det L=\varepsilon^{-m}.
$$
For even $m$ divide the exterior action of $g_L$ by the character $\varepsilon^{-m/2}$ and multiply on the left by the canonical lift of the shear. This gives actual continuous Spin homomorphisms. The same radical lifts conjugate them locally, because the Levi lifts are identical and the radical law is additive. For odd $m$ there is no Spin lift of this particular orthogonal homomorphism: remove the canonical shear and a lift would give a square root of $\det L$, impossible on complex conjugation.

All these maps are unramified outside the stated set. The orthogonal vector representations are crystalline at three by §10 and the unramified finite twist there. So are the lifted spinor representations: the exterior-degree filtration by degrees at least $j$ is stable (the radical raises degree by two), but a filtration alone is not enough. Instead tensor the spinor representation by its dual. This endomorphism representation is the Clifford algebra of the crystalline vector representation, hence crystalline. To see crystallinity of the spinor itself without drawing an inference just from its endomorphisms, use the top exterior line. It is invariant with character $\det L\cdot\varepsilon^{m/2}=\varepsilon^{-m/2}$. Restricting endomorphisms to that line surjects onto the spinor tensored with its inverse character, so crystallinity follows by passage to a quotient. The full exterior representation of Spin is faithful by the Clifford model, so all algebraic representations follow by tensor operations and subquotients.

## 4. A kernel test that survives enlarging the group

On $N=\ker T$ both $R_0$ and $\varepsilon$ are trivial. The calculation of §7.1 applied to the even tower gives
$$
               (\kappa_5,\kappa_{17})(N)=\mathbf Z_3^2 .
$$
In particular on $N\cap\ker\xi$ and after any further finite-index restriction the image is still open in that lattice. There the orthogonal action is just the shear $I+cA$ and the Spin action, when available, is its canonical unipotent lift. The kernels on this subgroup are the intersections of the lattice image with the lines $as+bt=0$, pulled back along the two coordinates. Distinct lines remain distinct on any open sublattice. A further algebraic homomorphism with finite kernel cannot kill a nonidentity element of the shear group in characteristic zero. This proves persistence, including after any finite base change.

Finally take $m=2$. Each indicated exceptional root system has a closed $D_4$ subsystem: in $F_4$ use the long roots $\pm e_i\pm e_j$ (their integral span has even coordinate sum and contains no short root); in $E_6,E_7,E_8$ use the trivalent node and its three neighbours. The root spaces and corresponding coroots give a split $D_4$ Lie subalgebra. In characteristic zero the inclusion integrates from the simply connected group $\mathrm{Spin}_8$ with finite kernel. Apply [Milne, Algebraic Groups, Thm. 23.70(c)–(e)](https://www.jmilne.org/math/Books/iAG2017.pdf#page=519) directly to the target and this split Lie algebra. Composing gives the claimed families. Conjugation by a Levi cocharacter contracts the radical, leaving the common diagonal representation in the orbit closure (on the orthogonal side use the scalar $tI$ on $L$; it lifts with determinant square root $t^m$). In particular the extra kernel data disappear under semisimplification. More concretely, in every rational representation the weight filtration of the contracting cocharacter has the same graded action for every $c$.

## 5. Triality reduces the construction to Spin₇

In fact the same assertion holds in split $\mathrm{Spin}_7$ and $\mathrm{SO}_7$. Fix $m=2$ for the rest of the note. Enlarge the coefficient field once if necessary for the triality identifications. For every point of the affine line, the seven-dimensional vector representation and the eight-dimensional spin representation are **both absolutely indecomposable**, even over every finite extension of the number field.

Here are the shapes at each of five and seventeen. The labels $+,-$ mean even and odd exterior degree.

| Representation of $\mathrm{Spin}_8$ | On the indicated $\mathrm{Spin}_7$ | Jordan lengths |
|---|---|---|
| Vector | Spin | $4,4$ |
| Half-spin $-$ | Spin | $4,4$ |
| Half-spin $+$ | Trivial plus vector | $1$ and $5,1,1$ |

**The fixed spinor.** Write $H=\xi^{-1}R_0$, so $\det H=\varepsilon$. In the underlying vector space of $L$ write $P$ for the slot of degree zero and $R$ for that of degree two. Thus $R$ is a submodule isomorphic to $H$, and the quotient is $H(-2)$. The alternating form $B$ on $L$ pairs the two slots perfectly, vanishes on each separately, and has multiplier $\varepsilon^{-1}$. Its inverse bivector $\omega$ is therefore fixed in $\varepsilon\otimes\bigwedge^2 L$, the middle degree of the even spinors. Also $\omega\wedge\omega\ne0$.

The bivector $\alpha$ giving the shear spans $\bigwedge^2 R$: its map $L^*\to L$ has image $R$ and rank two. Consequently $\alpha\wedge\omega=0$. The radical action on spinors is exterior multiplication by the exponential, so the entire lifted representation fixes $\omega$. This spinor is nonisotropic: on middle degree the spin pairing is, up to scalar, the coefficient of the top wedge in the product (equivalently use exterior reversion on the first factor before taking that coefficient).

By triality the stabilizer of this vector is a copy of $\mathrm{Spin}_7$; the two other eight-dimensional representations both restrict to its spin representation. Indeed a diagram automorphism interchanges this half-spin and the vector representation, where the stabilizer is the ordinary spin group of the perpendicular space. See [Chenevier–Gan, §3.3](https://arxiv.org/pdf/2510.21169#page=11) for the three embeddings. The identifications here are algebraic in characteristic zero, so a finite extension for the fixed vector and the choice of bases suffices.

**Why the local conjugators also descend.** The local primitives of §2 can themselves be made primitive bivectors in the symplectic sense. In $\bigwedge^2 L$ project along $E\omega$ onto the kernel of wedging with $\omega$. This is equivariant under the common Levi action since the line is stable and the square of $\omega$ is nonzero. It fixes $\alpha$. The projected primitives therefore give the same coboundaries, and their exponential lifts fix the same spinor. This is essential: conjugacy in the ambient group would not alone prove conjugacy in the stabilizer.

For the table, at either special prime we may remove the entire shear locally by this argument, comparing there with $c=0$. The action on $L$ has one length-four block. Its exterior square has blocks $5,1$ by the $\mathfrak{sl}_2$ decomposition, and its exterior cube has one block of length four. Accounting for degrees zero and four and removing $\omega$ gives the seven-dimensional row. As an elementary check, in a chain basis $e_0,\ldots,e_3$ apply the derivation induced by $e_j\mapsto e_{j+1}$ (last vector to zero), plus exterior multiplication by $d e_2\wedge e_3$. For $d=0,1,-1,17$ the ranks of the first five powers are $(4,3,2,1,0)$ on the even part and $(6,4,2,0,0)$ on the odd part. The vector $e_0\wedge e_3-e_1\wedge e_2$ is killed for every $d$.

## 6. What the image actually is

The connected algebraic image is small, and is **the same subgroup for every point of the line**. Up to the fixed identifications, it is the eight-dimensional group
$$
 \left((\mathfrak{sl}_2\otimes\det^2)\oplus\det\right)
                   \rtimes\mathrm{GL}_2 ,
$$
where the first summand uses the adjoint action before twisting, the second is one-dimensional, and the radical is a vector group. This assertion concerns Zariski closure, not equality of the topological images.

To see this, the action on $L$ is the diagonal action of $H$ on $H(-2),H$, corrected by the trace-zero entry $F_1$ from $P$ to $R$. This is the first indicated vector module. Its transformations fix $\bigwedge^2 R$ pointwise, so commute with the extra shear, which is the second module. The algebraic action lifts to Spin by the same formula as §3 using $(\det H)^{-1}$ for the square root. The parameters are recovered from the vector action: read $H$ on $R$, then the correction on $L$, then the shear. Thus there is no additional central cover in this description.

The image of $H$ is Zariski dense in $\mathrm{GL}_2$. Indeed it remains absolutely irreducible on every open subgroup by the argument of §7 of the paper. The identity component is therefore irreducible and reductive (the fixed space of its unipotent radical is nonzero and invariant). It contains nontrivial unipotents from special inertia, so its derived group is $\mathrm{SL}_2$; its determinant is dense. Now take the kernel of the projection of the full closure to this $\mathrm{GL}_2$. It is a stable vector subspace of the radical in characteristic zero. Neither simple summand can be missing:

* Without the first, the image on $L$ is reductive and $L$ splits, contrary to the length-four block at five.
* Without the second, projection to the scalar affine group with linear part $\det H$ is reductive, so its two-dimensional triangular representation splits. This would make $c$ a coboundary, contrary to the valuations.

The two modules are inequivalent and irreducible, proving the closure assertion. Connectedness ensures the same closure after finite restriction.

Finally consider the seven-dimensional representation. On the displayed Levi its five constituents are
$$
         \varepsilon^{-2},\quad\varepsilon^{-1},\quad
         \mathrm{Ad}^0 H,\quad\varepsilon,\quad\varepsilon^2 ,
$$
writing $\varepsilon$ for the determinant. They occur once each. Indeed the two exterior endpoints contribute $\varepsilon,\varepsilon^{-1}$; middle degree contributes the other three terms after removal of $\omega$. The first radical summand acts nontrivially from $\varepsilon^{-2}$ to $\mathrm{Ad}^0 H$ and thence to $\varepsilon^2$: differentiate the action on $\bigwedge^2 P$ by a nonzero trace-zero map $P\to R$, and use the invariant pairing for the second arrow. Wedging with $\alpha$ acts nontrivially from $\varepsilon$ to $\varepsilon^2$ and from $\varepsilon^{-2}$ to $\varepsilon^{-1}$. These four arrows connect all five summands. Any equivariant endomorphism is scalar on each and must take equal scalars along every arrow. This proves absolute indecomposability in dimension seven. In dimension eight it follows from the vector realization in §10 of the paper and triality.

In particular the seven-dimensional representation still distinguishes the global kernels of §4: the map from $\mathrm{Spin}_7$ has finite kernel. The example illustrates how much information the common algebraic image and all the local homomorphisms can miss together. It says nothing about that question for completely reducible representations.
