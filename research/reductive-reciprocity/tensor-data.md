# What a faithful GL realization forgets

The classical and exceptional descent notes use group-specific results. This note isolates the algebraic comparison for a general connected reductive target over an algebraically closed field of characteristic zero. It does not construct the required number-field automorphic data.

## Existence of a reduction

Let $H\hookrightarrow\mathrm{GL}(V)$ be faithful. A finite tuple of tensors in mixed powers of $V$ and its dual has $H$ as its joint pointwise stabilizer. Indeed, [Chevalley’s stabilizer theorem](https://math.ucr.edu/home/baez/qg-fall2016/Milne_AGS.pdf#page=132) realizes $H$ as the stabilizer of a line in a rational representation of GL. Because $H$ is reductive, that line has an $H$-stable complement. The projector onto the line is fixed by $H$, and its stabilizer cannot exceed the line stabilizer. The endomorphism representation in which the projector lives embeds in a finite direct sum of mixed tensor powers of the defining GL representation; use the components of the projector.

A GL representation on another space therefore lifts to $H$ if it carries a fixed tuple of the same simultaneous GL-orbit type. Separate existence of invariant tensors in the corresponding individual spaces is not enough: they must be carried to the defining tuple by **one** isomorphism. The tensor-functor formulation is [Deligne–Milne, Proposition 2.8 and Corollary 2.9](https://www.math.columbia.edu/~dejong/tannakian/Deligne-Milne-Tannakian-Categories.pdf). It keeps the comparison maps and invariant tensors, not just the isomorphism classes of the auxiliary representations. Over a nonclosed coefficient field, a fiber-functor isomorphism poses an additional torsor question.

## A finite test for comparing two existing reductions

Suppose $\rho_1,\rho_2:\Gamma\to H(k)$ have isomorphic semisimple faithful GL realizations of degree $d$. Choose group elements $\gamma_1,\ldots,\gamma_m$ whose first-representation matrices form a basis of the span of its image, so $m\le d^2$. The parameters are $H$-conjugate if and only if their two $m$-tuples agree on any generating set of the invariant ring $k[H^m]^H$ for simultaneous conjugation.

To see this, the selected matrices span the image algebra. Thus their generated subgroup has the same invariant subspaces in the faithful representation as the entire image, and its Zariski closure is reductive in characteristic zero. Both $H$-orbits of the selected tuples are closed by Richardson’s criterion, as used in [Lafforgue, Proposition 5.7](https://arxiv.org/abs/1404.6416). The invariant ring separates closed orbits. An $H$-intertwiner for the selected tuples intertwines every image matrix by linear expansion: the coefficients in that expansion agree in the two realizations because a common GL intertwiner already exists. The converse is immediate.

These are **simultaneous** evaluations. They cannot in general be read off from individual Satake classes. The [even orthogonal orientation example](even-orientation.md) already illustrates the failure of recovering connected conjugacy from the standard realization alone. Over function fields, [Lafforgue’s excursion operators](https://arxiv.org/abs/1404.6416) model how joint arithmetic data can arise. Here they identify the kind of number-field input that would be needed, not a construction of that input.

## An exact two-input obstruction in even rank

In the six-dimensional example of [Weidner, Lemma 23](https://mattweidner.com/assets/pdf/pseudocharacters_revised_2_public.pdf#page=19), take the antidiagonal symmetric form $J$ and write
$$
T(a,b,c)=\mathrm{diag}(a,b,c,c^{-1},b^{-1},a^{-1}).
$$
Represent $C_4\times C_4$ by $X=T(i,1,i)$ and $Y=T(1,i,i)$, and compare it with the representation obtained by swapping coordinates three and four. Every individual element has some reciprocal pair with eigenvalue $1$ or $-1$: among $u,v,u+v$ at least one is even for the matrix $X^uY^v$. Swapping that pair centralizes the matrix and reverses orientation, so the two images of that element are conjugate in the connected group. In particular, every separate algebraic representation has the same finite-group character for the two parameters. They are not simultaneously connected-conjugate: the six characters are distinct, and every diagonal similitude lies in the connected group.

Two inputs suffice despite this equality for every single element. Put $A(M)=JM-M^tJ$ and evaluate the coefficient of $st^2$ in $\operatorname{Pf}(sA(M)+tA(L))$. At $(X,Y)$ the polynomial is $8i\,st(s+t)$, for the displayed basis. Simultaneous outer conjugation negates it. More generally the coefficient distinguishes $(X^uY^v,X^{u'}Y^{v'})$ precisely when $uv'-vu'$ is odd. If it is even, a common pinned reciprocal pair gives a centralizing orientation reversal. If odd, the two triples of skew coordinates have distinct zero positions and exactly one nonzero term contributes to $st^2$. An exact enumeration gives 48 pairs of value $8i$, 48 of value $-8i$, and 160 of value zero.

For a number-field control, inflate from the quotient $C_4\times C_4$ of $\mathrm{Gal}(\mathbf Q(\zeta_{65})/\mathbf Q)\simeq C_4\times C_{12}$, using the exponent of $2$ modulo four in each factor. Arithmetic Frobenius at $157$ and $41$ gives the two displayed generators. The joint invariant uses both matrices in a common realization, not their independently chosen local classes. This is a computation in Weidner’s example, not a new construction of automorphic orientation data.
