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

## Recovering F₄ from Frobenius classes when the image is infinite

**Proposition.** Let $k=\overline{\mathbf Q}_\ell$. Let $R:G_F\to\mathrm{GL}_{26}(k)$ be continuous, absolutely irreducible, unramified almost everywhere and of infinite image. Suppose that at almost all places the semisimple Frobenius class meets the minimal $F_4(k)$ subgroup of $\mathrm{GL}_{26}(k)$. Then the Zariski closure of $R$ is conjugate to that $F_4$ subgroup. In particular, there is one global $F_4$ reduction, not a separate choice at each good place. Neither a geometricity assumption nor a preassigned quadratic or cubic form is needed.

**Spectra constrain one whole torus.** In the minimal representation, the weights of a maximal torus $T_4$ are two zeros and the 24 short roots
$
\{\pm e_j:1\le j\le4\}\ \cup\ 
\{\tfrac12(\pm e_1\pm e_2\pm e_3\pm e_4)\},
$
with independent signs; see [Shan, §4.2](https://arxiv.org/pdf/2407.05859#page=28). In diagonal coordinates the characteristic-polynomial map is the finite quotient by permutations, so the image of the closed subtorus $T_4$ is closed. By Chebotarev and continuity the characteristic polynomial of every element of $R(G_F)$, hence of its Zariski closure $H$, belongs to this image. Diagonalize a maximal torus $T$ of $H^\circ$. It lies in the finite union of permutation translates of $T_4$, hence in one translate by irreducibility of $T$. Thus its rank is at most four, and the displayed weights restrict to the weights of $T$, including zero.

**Connected monodromy.** The unipotent radical of $H^\circ$ has a nonzero fixed space, invariant under $H$ by normality. Irreducibility and faithfulness make the radical trivial. By complete reducibility on $H^\circ$ and Clifford theory, its irreducible constituents in the standard module are permuted transitively up to isomorphism by $H$, and have a common dimension dividing 26. At least one has weight zero on $T$. The same holds for every constituent, since conjugating $T$ by a component of $H$ can be followed by conjugation in $H^\circ$ to return to $T$. Consequently the connected center acts trivially on the entire module, and $H^\circ$ is semisimple.

Pull each constituent back to the product of simply connected simple factors. Each nontrivial factor in its tensor product has dimension 2, 13 or 26. Among simple types of rank at most four, the only representations of those dimensions are the indicated symmetric powers for $A_1$ and the minimal representation of $F_4$ in dimension 26. For a finite check use the Weyl dimension formula: for the positive coroot with simple-coroot coefficients $c_j$, the numerator for highest-weight labels $m_j$ is $\sum_j c_j(m_j+1)$ and the denominator is $\sum_j c_j$. Enumerate $0\le m_j\le25$, a bound from the simple-coroot factors, and retain dimensions 2, 13, 26. The surviving labels are $1,12,25$ for $A_1$ and $0001$ for $F_4$. Every $A_1$ factor of dimension 2 or 26 has no zero weight, ruling out those modules as well as the tensor product of dimensions 2 and 13.

If the constituent dimension is 13, there are two constituents counting multiplicity. Take the coroot of a contributing $A_1$ factor that acts on at least one of them. On each 13-dimensional constituent where it acts nontrivially its weights are $-12,-10,\ldots,10,12$. On any other constituent the weights are all zero. The sum of squared weights is therefore 728 or 1456. But for any cocharacter of $T_4$, writing $a_j=\langle e_j,\lambda\rangle\in\mathbf Z$, the list of short roots gives a squared-weight sum of $6\sum_j a_j^2$. Neither value is divisible by six. This deals with both isotypic restriction and possible component-group exchanges of distinct factors.

Infinite image excludes $H^\circ=1$. The remaining possibility is the minimal $F_4$ representation for $H^\circ$, with no other factors by faithfulness. Every element of $H$ normalizes $H^\circ$, so it is a scalar times an element of $H^\circ$ because $F_4$ has no outer automorphisms and its module is irreducible. The scalar itself is in $H$. Every element of $H$ has eigenvalue 1 by the Frobenius-spectrum condition, so the scalar is 1 and $H=H^\circ$. In this case the induced reduction is unique up to $F_4$-conjugacy: two choices differ by an element of the same normalizer, whose scalar acts trivially by conjugation.

The proposition is a **Galois-side** recognition theorem. It leaves the finite-image case and generic automorphic realization on split $F_4$ open in this argument. In particular, it does not turn a pointwise Satake test or a symmetric-cube pole into a descent theorem.

The [squared-weight identity and the two finite block obstructions are checked in Lean](../../lean/reductive-reciprocity/F4_MOMENT.md). The accompanying script replays the Weyl dimension enumeration. Neither check formalizes Chebotarev or the monodromy recognition argument as a whole.

The infinite-image restriction is essential. [A finite PSL₂(25) counterexample](f4-finite-counterexample.md) has elementwise F₄ spectra and two invariant cubics, but no global F₄ reduction.
