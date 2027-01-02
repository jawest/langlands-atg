# A single tuple of local representations in Spin and four exceptional groups

**Research draft for review.** This is a Galois-side application of [the Jacquet–Langlands draft, §10](jl-monodromy/jl-monodromy.pdf#page=17). No signed-seed argument from §9 is needed. There is no claim of automorphic transfer to any exceptional group, or of failure of a semisimple local-to-global principle. The feature here is nonsemisimple extension data, invisible even on the full decomposition groups. There is no novelty claim.

**Statement.** In each of the split groups of types $F_4,E_6,E_7,E_8$ there is an uncountable family of continuous homomorphisms from $G_{\mathbf Q}$ over one finite extension of $\mathbf Q_3$, unramified outside $2,3,5,17$, crystalline at three in algebraic representations, with the following properties:

* At each place they are conjugate **as homomorphisms of the decomposition group**, by points over the coefficient field. The conjugator may depend on the place.
* On restriction to **any** finite extension of $\mathbf Q$ their kernels remain pairwise distinct.
* The images lie in a proper subgroup of type $D_4$. The semisimplifications in each algebraic representation agree. These are not dense or completely reducible counterexamples.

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
