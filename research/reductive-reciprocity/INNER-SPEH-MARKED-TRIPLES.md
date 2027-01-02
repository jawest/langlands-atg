# Three marked Frobenius lifts detect what every pair misses

**Draft; a consequence of the [parity criterion](jl-parity-criterion/jl-parity-criterion.pdf).** The extra datum is a *relative marking*: we compare a tuple of actual elements of one Galois group, with a **single** change of basis. Three ordinary Frobenius conjugacy classes have no such marking. Nor are these three primes reporting different Hecke eigenvalues.

Fix a globally distinct pair of integral companions in Theorem 1. In its common shear coordinates,
$$
 V(g)=(1+c(g)J)T(g),\quad V'(g)=(1+c'(g)J)T(g),
 \qquad T(g)JT(g)^{-1}=\varepsilon(g)J.
$$
Here $J\ne0$ maps odd to even and kills even. Put $X=(\kappa_5,\kappa_{17})$ in fixed integral Kummer coordinates and $d=1-\varepsilon$. Thus $c=\ell X,\ c'=\ell'X$ for independent $E$-linear forms. Each is injective on $\mathbf Q_3^2$: otherwise norm equality up to scale gives a common nonzero rational kernel, impossible for independent forms.

**Proposition.** For a tuple of good Frobenius lifts $g_1,\ldots,g_m$, write
$$
                    z_i=X(g_i)/d(g_i)\in\mathbf Q_3^2.
$$
The two tuples of matrices are simultaneously conjugate over $E$ if and only if the $z_i$ lie on one affine line over $\mathbf Q_3$. Failure persists even over an algebraic closure. Thus every pair passes. Three suffice for failure, even if all three represent **one and the same good prime**.

**Proof.** More generally suppose $d(g_i)\ne0$ and the even and odd spectra of $T(g_1)$ are disjoint. This holds for good Frobenius: the seed eigenvalues have equal complex absolute value by [Deligne, Théorème 8.2](https://www.numdam.org/item/PMIHES_1974__43__273_0.pdf#page=31), and successive twists multiply that value by distinct powers of the prime. Both Frobenius conventions work.

Conjugating by $1+bJ$ adds $bd$ to the cocycle. Separately subtract $\ell(z_1)d$ and $\ell'(z_1)d$ to make the first matrices both $T(g_1)$. An intertwiner now preserves the parity blocks, the sums of the corresponding generalized eigenspaces. Its diagonal equations on every $g_i$ say its blocks $Q_e,Q_o$ commute with the respective actions of $T$. The remaining equations reduce to
$$
            \ell(z_i-z_1)Q_eJ=\ell'(z_i-z_1)JQ_o.
$$
If the differences span the plane, independence forces both matrices to vanish, impossible. If all differences vanish, use the identity. Otherwise they span one line and the ratio of the two readings on any generating difference is a single nonzero scalar. Scale the even block by this ratio. This proves the equivalence, including the assertion about extending coefficients. The sufficiency argument needs no spectral condition. These conjugators are over $E$, not necessarily integral on prescribed lattices.

**An integral version.** On one suitable fixed pair of lattices the same equivalence holds for *every* such tuple containing a prime congruent to $2$ modulo $3$. Put that prime first, so $d(g_1)$ is a unit. First normalize the norm ratio to one by a parity scaling, then rescale both forms together to make the coefficients integral. Choose stable lattices on the common parity blocks with $J$ integral. Both initial conjugations are integral because $z_1$ has integral coordinates, and the final ratio is a unit by norm equality on $\mathbf Q_3^2$. Conversely a noncollinear tuple already fails over the field.

**Why one prime suffices.** Choose any good Frobenius lift $g$. For $p\in P=\ker(R,\varepsilon)$,
$$
                      z(pgp^{-1})=z(g)+X(p).
$$
The Kummer coordinates on $P$ fill $\mathbf Z_3^2$. Choose $p_1,p_2$ giving its two standard basis vectors. The three elements $g,p_1gp_1^{-1},p_2gp_2^{-1}$ give a noncollinear triangle. Each is a valid lift at a different choice of prime above the same rational prime. For example take $11$, a good prime congruent to $2$ modulo $3$. Every pair of the three is simultaneously integrally conjugate on the same fixed lattices, but the three together are not simultaneously conjugate over any coefficient extension. The relative choice, not the individual conjugacy class, is what recovers the parameter.

**Genericity.** Fix any three good Frobenius lifts, allowing repeated primes. Conjugate them independently by Haar-random elements of $G$. The three resulting points are almost surely noncollinear. Indeed one may additionally conjugate each by an independent Haar element of the compact subgroup $P$ without changing the law. Conditional on the first choices this adds independent uniform translations in $\mathbf Z_3^2$. A point and an affine line have measure zero there, by reduction modulo growing powers of three. This argument does not condition Haar measure on a single Frobenius class.

Changing the compatible roots in $X$ adds a common translation to the $z_i$ and does not change collinearity. Independent conjugations, however, need not preserve it. In particular this is not a procedure using unmarked local data. The two-element obstruction of Corollary 7 of the paper uses elements with $d=0$, not good Frobenius lifts.
