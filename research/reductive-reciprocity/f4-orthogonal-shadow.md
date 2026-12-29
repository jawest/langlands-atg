# The orthogonal shadow of an F₄ parameter

This is a conditional calculation of poles and a descent to split SO₂₆. It does **not** descend to F₄.

Let $V$ be the 26-dimensional minimal representation of split $F_4$. It has an invariant nondegenerate quadratic form. With $V_d$ denoting the indicated irreducible representation of dimension $d$ (highest weights $\omega_4,2\omega_4,\omega_3,3\omega_4$ for dimensions 26, 324, 273, 2652), the identities are
$$
\mathrm{Sym}^2 V=\mathbf1\oplus V_{26}\oplus V_{324},\qquad
\mathrm{Sym}^3 V=\mathbf1\oplus V_{26}\oplus V_{324}\oplus V_{273}\oplus V_{2652}.
$$

**Character check.** In doubled coordinates the weights are $\pm2e_i$, all sixteen sign vectors, and two zeros, as in [Shan, §4](https://arxiv.org/pdf/2407.05859#page=28). Count sums of two or three weakly increasing weight slots, with the two zero slots distinct. The signed Weyl-denominator extraction
$$
m_d(\lambda)=\sum_{w\in W}\det(w)\,M_d(\lambda+\rho-w\rho)
$$
with $2\rho=(11,5,3,1)$ and the 1152-element Weyl orbit gives highest weight labels $0000,0001,0002$ in degree two and $0000,0001,0002,0010,0003$ in degree three, each with multiplicity one. The total dimensions are 351 and 3276. See also [Gandhi–Savage–Zainoulline](https://arxiv.org/abs/2107.12464).

**Conditional deduction.** Let $r$ be an $F_4$-valued parameter of the absolute Galois group of a number field $F$. Assume these four algebraic realizations of $r$ have classical unitary cuspidal GL partners $\Pi_d$ with normalized almost-everywhere Frobenius matching. The identities give
$$
L^S(s,\Pi_{26},\mathrm{Sym}^2)
=\zeta_F^S(s)L^S(s,\Pi_{26})L^S(s,\Pi_{324}),
$$
and the symmetric-cube function has two further factors $L^S(s,\Pi_{273})$ and $L^S(s,\Pi_{2652})$. Each nontrivial standard cuspidal factor is holomorphic and nonzero at 1 by [standard GL nonvanishing](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=216); consequently each partial symmetric-power function has a simple pole. Orthogonality and determinant one of the defining representation imply that $\Pi_{26}$ is self-dual of trivial central character. [CKPSS Theorem 7.2](https://people.math.osu.edu/cogdell.1/functoriality-www.pdf#page=39) gives the singleton generic descent to split $\mathrm{SO}_{26}$, using only the symmetric square and hence only $\Pi_{26},\Pi_{324}$.

**The stopping point.** An $F_4$-valued input, the cubic pole and an SO₂₆ realization do not themselves give a generic cuspidal form on split F₄. The missing step is a corresponding descent or transfer theorem with precise local and global hypotheses. [Shan’s analysis of a compact F₄ group](https://arxiv.org/abs/2407.05859) does not supply this split generic descent. The results above identify analytic conditions to test; they assert no F₄ automorphic realization, packet uniqueness or ramified comparison.
