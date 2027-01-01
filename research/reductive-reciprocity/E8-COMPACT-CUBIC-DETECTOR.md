# A density-zero or density-one test on a compact quotient for the mixed cubic

**Conditional research reduction.** Fix the full regular E₈ input of the [primitive cubic test](E8-DIHEDRAL-THRESHOLD.md), restricted to $K=\mathbf Q(\sqrt[3]{2})$. Use the arithmetic tensor curve results cited below as hypotheses. We do **not** prove that the desired system occurs. The new target for this experiment is a determinant in one cohomological degree at one fixed level. A positive-density set of successful places suffices, even if the successful eigenvector varies with the place. One successful place in isolation does not suffice.

## 1. Why the real place helps

Let $H$ be the form of E₈ compact at the unique real place of $K$. Such a form exists and is split at all finite places by [the classification over number fields, Example 7.3](https://www.garibaldibros.com/linked-files/e8.pdf#page=14). It is anisotropic over $K$, since a nontrivial split torus would survive at the real place. Thus its adelic quotient is compact by the anisotropic compactness criterion. The complex factor $E_8(\mathbf C)$ is **not** compact. For neat finite level $J$ and a maximal compact $C_\infty$ of the archimedean group set
$$
 X_J=H(K)\backslash H(\mathbf A_K)/(C_\infty J).
$$
This compact locally symmetric space has real dimension 248. There is no Eisenstein boundary to control.

At the real place take the dual of the compact packet member as coefficient. At the complex place use highest weights $\Lambda-\rho$ at both embeddings, with $\Lambda$ the dominant angular label in [XXVI.A's conventions](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L40216-L40228). These coefficients are integral by regularity and the E₈ lattice. Write $V$ for the resulting coefficient system. The real factor contributes a line in degree zero. The complex factor contributes $t^{120}(1+t)^8$ by [the local relative cohomology calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L40274-L40310). We use only that local calculation, **not** the global proposition there, which concerns a different family over totally imaginary fields.

Fix pinned finite members for the target tuple. Take $J$ small enough to give their restricted product a nonzero invariant vector and hyperspecial off a finite set. This uses only local representations; shrink at auxiliary places for neatness. Fix this level once and for all. Put
$$
                  B=H^{120}(X_J,V;\mathbf C).
$$
By Matsushima's formula for a compact quotient this finite-dimensional space is a sum of contributions of discrete automorphic representations with level invariants. If the target has positive pinned count on the split group, it occurs on $H$ with these finite members by [the full-image member formula](E8-WEAK-WITNESS.md). Its contribution to $B$ is nonzero. No assertion is made that the dimension of that contribution equals the pinned count: level invariants can have dimension greater than one.

## 2. Test one Hecke operator at a time

At each good finite place $v$ of absolute residue degree one let $T_v$ be the normalized spherical operator with Satake transform the **adjoint character**, and let $c_v$ be that character of the desired Frobenius class. Use the same Satake normalization on both sides. Define
$$
                   D_v=\det(T_v-c_v I\mid B)
$$
with the empty determinant equal to one. Measure sets of such places by the upper limit of $\sum_v q_v^{-\sigma}/\log(1/(\sigma-1))$ as real $\sigma$ decreases to one, summing over the set in question and writing $q_v$ for the residue size.

**Claim.** If the restricted position has a strict automorphic witness then $D_v=0$ at every good place. Otherwise the places with $D_v=0$ have upper Dirichlet density zero. In particular, positive upper Dirichlet density of exact zeros forces strict occurrence. A single certified nonzero determinant at a good place would refute occurrence under these hypotheses.

The forward direction follows from §1 and the [weak-witness equivalence](E8-WEAK-WITNESS.md). For the converse only finitely many discrete representations contribute to $B$. By [XXII, individual multiplicity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L279-L325) each has a bounded elliptic Arthur index at its exterior, as the empty index sum would give zero. Fix one index per constituent. Outside finitely many places its evaluated adjoint trace is the Hecke eigenvalue. The next argument rules out a positive-density coincidence for each rival separately.

## 3. Why a rival cannot agree often

Write $D=E_8(\mathbf C)$ and let $x:Z_K\to D$ be the full bounded target. Let $(r,j)$ be a rival, with $j$ the commuting Arthur homomorphism. Let $P$ be the joint compact closure of $(x,r)$, with identity component $P^0$. Its first projection on $P^0$ is Zariski dense in $D$ by finite index and connectedness of $D$. In particular the target adjoint representation on $P^0$ is irreducible of dimension 248.

**Prime measure.** The normalized empirical measures of the joint good Frobenius classes of degree one, symmetrized by inversion, converge on continuous class functions to Haar measure on $P$. Indeed apply [VII, prime orthogonality](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.tex#L1846-L1872) to $1+\tau$ and $1-\tau$ for each irreducible character $\tau$ of $P$, pulled back along the dense map. The difference gives the Haar integral of the real part after division by four. Inversion symmetrization kills the imaginary part; character approximation on compact groups concludes. The pullbacks are unitary and unramified almost everywhere. This uses the prime formula underlying [XXII, Lemma 3.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L655), not an assumption of independence of the two systems. For a conjugation-invariant Haar-null closed set one can bound the original measures on neighborhoods by twice the symmetrized ones.

**Positive Arthur weights.** On the rival adjoint space decompose by the diagonal weights of $j$. Write $\chi_b$ for the trace of $r$ on the weight-$b$ subspace, as a function on $P$. The evaluated trace is
$$
                   \sum_b q_v^{b/2}\chi_b(g_v)
$$
up to reversing the weights, which have equal characters in opposite degrees by the Arthur Weyl element. On each connected component choose the largest positive $b$ with $\chi_b$ not identically zero there, if any. Equality to the bounded target forces $|\chi_b(g_v)|=O(q_v^{-1/2})$. The zero set on the component is Haar-null by real analyticity. Taking closed sublevel sets and then shrinking them gives upper density zero. Components and their conjugates are taken together so the sets are class-invariant.

**Remaining components.** Here the evaluated comparison is between $\chi_0$ and the target trace. Unless equal identically on that component, the same zero-set argument applies. Suppose they agree identically on $gP^0$. The target function on $P^0$ is $h\mapsto\mathrm{tr}(A\,\mathrm{Ad}(x(h)))$ for an invertible $A$. It is nonzero by irreducibility and the span of the representation matrices. By orthogonality of matrix coefficient spaces, the rival weight-zero space on $P^0$ contains a copy of that 248-dimensional irreducible. It has dimension at most 248, so it is the entire adjoint space. Thus $j$ is trivial by faithfulness, and the two adjoint actions are equivalent on $P^0$.

The intertwiner normalizes the adjoint copy of $D$ by Zariski density and dimension. All automorphisms of $D$ are inner, so after one conjugation the two projections agree on $P^0$. They agree on $P$ as well: each element acts by the same conjugation on the common dense image of the normal subgroup $P^0$, and $D$ has trivial centre. This rival is therefore a weak witness, proving the claim.

## 4. What an experiment must deliver

* Keep $J$, $V$ and degree 120 fixed. It suffices to hit the adjoint eigenvalue separately for all good primes above rational primes splitting completely in the normal closure, since those places have positive density. One does not have to identify the same cohomology class at different primes.
* Equivalently, for each such $v$ it suffices to show determinant vanishing modulo infinitely many distinct coefficient primes, **provided** the operator and target scalar have a common algebraic model at that $v$, denominators are cleared, and the reductions compute the same characteristic-zero lattice. A nonzero algebraic integer has only finitely many prime divisors. Torsion-only classes, moving level and one congruence prime per place do not give this conclusion.
* A weaker source requirement in the rival argument is the existence of a bounded Arthur index for each contributing exterior. The proof does not presume the rival tempered or its joint closure connected. Without fullness, a component can carry identical characters with different global parameters. The [four-copy example](SLN-COMPONENT-AMBIGUITY.md) is a warning.

The difficult new step would be a construction or trace identity giving the zeros, not the size of the spectral search. A finite string of successful primes is exploratory evidence only.