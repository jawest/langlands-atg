# No degree extraction is needed: a smooth trace on the mixed cubic

**A conditional reduction.** The [adjoint projector](E8-ADJOINT-PROJECTOR.md) can be applied on the entire compact quotient, not only to a finite list of cohomological representations. A fixed archimedean smoothing operator suffices. There is a price: the identity contributes **exactly zero** at every prime. The remaining task is a signed average of moving rational terms; no positivity estimate for it is claimed.

## 1. The local estimate that permits an infinite spectrum

Keep $K=\mathbf Q(\sqrt[3]{2})$, $H$ compact at its real place, and finite level $J$ as in the [compact detector](E8-COMPACT-CUBIC-DETECTOR.md). Use Haar measure giving the hyperspecial group volume one at a good finite place $v$. Let $U_v$ be the spherical function with Satake transform
$$
       u_v(t)=\chi(t)\det(1-q_v^{-1}\mathrm{Ad}(t)),
       \qquad \chi=\mathrm{tr}\,\mathrm{Ad}.
$$
It acts at $v$ and by the level idempotents elsewhere on
$$
       \mathcal H=L^2(H(K)\backslash H(\mathbf A_K))^J .
$$
The quotient at fixed finite level is compact. There is no restriction to a single archimedean type.

It is not enough to know a bound outside a finite exceptional set *depending on the representation*. We need the following estimate at each hyperspecial place:
$$
                  \|U_v\|_{\mathcal H}\le 248(1+q_v^{-1})^{248}.
$$

Indeed every occurring discrete summand has a contributing bounded Arthur index, by [XXII, individual multiplicity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121661-L121688). A nonzero term requires a nonzero local packet space **at this place**. By [the infinitesimal block in XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L1995-L2010) its infinitesimal parameter is
$$
              \lambda(w)=\mu(w)\,\sigma(b(w))\,j(b(w)),
$$
with bounded Weil part $\mu$, Deligne homomorphism $\sigma$ and Arthur homomorphism $j$, the three images commuting with one another. The spherical irreducible has trivial ordinary Deligne operator, and its normalized Satake class is $\lambda(\mathrm{Fr}_v)$; see [the ordinary block](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L1186-L1205) and [spherical calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L2230-L2250). Here we use membership in the same infinitesimal block, **not** the converse of the sufficient hypotheses of the spherical corollary.

If either $\sigma$ or $j$ is nontrivial, its embedded Lie algebra has opposite root vectors on which the displayed semisimple element acts by $q_v$ and $q_v^{-1}$. The other factors centralize these vectors. Thus $u_v=0$. If both are trivial the class is bounded, giving the estimate by the triangle inequality. The diagonal action on the discrete decomposition gives the claimed norm bound. This proof uses the local compatibility of the packet description, not only the almost-everywhere Euler product. It is not an estimate on the entire local unitary dual.

## 2. A limit in the strong operator topology

For the desired full bounded position $x$ let $c_v$ be its adjoint trace. Use the normalized degree-one prime mean $\mathcal A_s$ from [the projector note](E8-ADJOINT-PROJECTOR.md), with $s>1$. Then
$$
           \mathcal A_s(c_v U_v)\longrightarrow P_x
                \quad\text{strongly as }s\downarrow1,
$$
where $P_x$ projects onto the sum of summands with the requested exterior.

On each summand this is the [prime orthogonality argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.tex#L1846-L1872): the Arthur terms disappear and on ordinary bounded classes the determinant gives an $O(q_v^{-1})$ error. Polarization detects the irreducible target adjoint representation. Equality in dimension 248 makes the intertwiner an automorphism of the adjoint E₈ up to a commuting scalar, and the automorphism is inner. This proves convergence on finite sums of isotypes. The uniform local bound, $|c_v|\le248$ and bounded normalized prime mass extend it to $\mathcal H$ by approximation. Operator-norm convergence on this infinite space is not asserted.

In particular for every fixed trace-class $S$,
$$
          \lim_{s\downarrow1}\mathcal A_s
               \big(c_v\,\mathrm{Tr}(S U_v)\big)=\mathrm{Tr}(S P_x).
$$
First use finite-rank $S$, then approximate in trace norm. All prime sums for $s>1$ converge absolutely after taking the trace.

## 3. A test chosen before knowing whether the target occurs

Let $\tau_\infty$ be the prescribed compact real member times the complex member. Choose a unit vector in its local model and a nonnegative smooth bump $f$ of mass one supported sufficiently near the identity that the real part of that matrix coefficient exceeds $1/2$ on its support. This uses only the local models. Put $S=R(f)^*R(f)$ on $\mathcal H$. The periodized smooth kernel on the compact quotient makes $R(f)$ Hilbert–Schmidt, hence $S$ positive trace class.

By the [weak-witness equivalence](E8-WEAK-WITNESS.md), occurrence implies a copy with these archimedean factors and a nonzero $J$-fixed finite vector. On a unit pure tensor so chosen the quadratic form of $S$ exceeds $1/4$. Conversely, if occurrence fails, $P_x=0$. Consequently the limit above is either **zero** or **at least $1/4$**. This is a normalization gap, not an effective rate of convergence or a lower bound unconditionally excluding zero. In particular no limit in heat time or extraction of the degree-120 cohomology is needed. Taking the ordinary Euler characteristic instead would annihilate the cohomological contribution.

## 4. The missing identity term

By [Macdonald's spherical Plancherel formula, in Shin–Templier, Proposition 3.3](https://arxiv.org/pdf/1208.1945#page=27), the measure on the compact dual Cartan in the split case is proportional to
$$
             \prod_{\alpha\in\Phi}
               \frac{1-\alpha(t)}{1-q_v^{-1}\alpha(t)}\,dt.
$$
The determinant in $u_v$ cancels every denominator, leaving a constant $(1-q_v^{-1})^8$ from the Cartan. By Weyl integration the remaining integral is proportional to the compact Haar integral of the nontrivial irreducible adjoint character. It vanishes. Spherical inversion therefore gives **$U_v(1)=0$**, and bi-invariance makes the whole hyperspecial coset vanish.

For clarity write $F_v$ for the adelic test $(f^\ast\star f)\otimes U_v\otimes e_{J^v}$, where $\star$ denotes convolution. The compact trace is the integral of
$$
                 \sum_{\gamma\in H(K)} F_v(g^{-1}\gamma g)
$$
over the automorphic quotient. Choose representatives in a common compact set. For each fixed rational $\gamma$, outside finitely many $v$ both $\gamma_v$ and all those representatives at $v$ lie in the hyperspecial group. Its term then vanishes. **This statement is about a fixed rational element in this kernel expression, not a fixed conjugacy class in the orbital expansion.** Grouping and unfolding can introduce unbounded conjugators. Termwise passage through the growing rational sum is not justified.

There is a related useful normalization. Replacing $\chi$ in $u_v$ by any Weyl-invariant Laurent polynomial $P$ makes the value at the identity proportional to its compact Haar mean. In particular $\chi^2$ would restore the identity contribution, but it no longer implements the same correlation; the trivial component alone gives no occurrence theorem.

## 5. Stop/go test

The remaining problem is to distinguish the two limits of this **explicit signed kernel average**. A positive lower limit suffices. An estimate of the absolute values, a calculation of the identity orbit, or approximation of the spectrum by a different level at every prime does not suffice. Before attempting any geometric bound, identify which rational elements can move with $v$ and still meet the fixed support at infinity, and how their signed sum can correlate with $c_v$.