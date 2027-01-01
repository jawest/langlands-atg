# E₈ at a packet jump: calibrate within the Deligne family

**Proposed deduction for review.** Take the December papers as inputs, not as independently verified mathematics. We suggest removing the discreteness provisos of [the discrete phase argument](E8-DISCRETE-PHASE.md), *not* the full-image hypothesis in its global application. The main distinction is that the component in the normalization is a component of an **infinitesimal parameter space**. It is not the group of components of a centralizer. The latter can change on a restricted sheet when the former does not.

## 1. What would follow

Fix a labelled finite polygon in the scope of [XXVI.A, two periods](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39117-L39146). The proposed local assertion is the product-pin formula, upper infinitesimal-fibre factorization and
$$
                        C_v(z)=C_v^0
$$
for **every bounded ordinary** local map $z$ for split $E_8$, with the [phase convention](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39337-L39343) and the zero-monodromy baseline on the same labelled polygon. No claim is made for general Arthur parameters. The [printed normalization proposition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39381-L39398) assumes zero monodromy at nonsplit finite slots. This note concerns the extra step.

In particular, let $F$ be totally imaginary and $L/F$ dihedral of order $2p$ for an odd prime $p$. For **any full bounded ordinary arithmetic position** $q$ over $F$, let $f,h,M$ denote the pinned discrete counts over $F$, any reflection field and $L$, respectively. Subject to this argument and the [common-column comparison](E8-DISCRETE-PHASE.md#3-simultaneous-numerical-constraint), we get
$$
  f\le h\le M,\qquad p h^2\le M\bigl(h+(p-1)f\bigr).
$$
Indeed apply the local assertion afresh at the slots for each pair, including over the reflection fields for the repeated comparisons. Discreteness need not survive restriction. No totally real origin, integrality at complex infinity, or restriction on finite monodromy is imposed on $q$. For support alone, use [fixed-cut vanishing](E8-FIXED-CUT-VANISHING.md) instead of simultaneous columns. This still requires an **occurring source** to deduce positive target multiplicity, and says nothing about arbitrary nondense images, a missing source, or multiplicity one.

## 2. Density with the Deligne map held fixed

The split and zero-monodromy cases already have the stated normalization. Otherwise work in the commuting convention with $z=(r,j)$ and $j$ nontrivial. Choose a maximal torus $T$ in the identity component of the centralizer of the **entire** map. For a unitary $t$ in it, multiply the chosen Frobenius by $t$, keeping inertia and $j$ fixed; write $z_t$ for the result.

Fix **one** totally real realization of the labelled local polygon, all real places split. Fix also the Coxeter place and the deep-level place, both completely split. Repeat the [shrinking-level construction](E8-NATIVE-FIXED-LEVEL.md#1-isolating-targets-by-shrinking-one-compact-open) for the pinned tempered member of $z_t$ at the distinguished finite place, for an arbitrary $t$. This time we ask for Fell approximation there, not isolation. Here are the quantifiers.

1. For every neighborhood of the finite target one can use a local group algebra ideal supported in that neighborhood and nonzero at the target. Tensor a detecting element with the supercuspidal block test and tests isolating the real discrete series **within the tempered dual**. The weak containment from periodization gives a cuspidal summand at some depth, tempered everywhere by the generic guard. Taking shrinking neighborhoods gives a net. We do not assume the chosen finite target is itself globally realized.
2. Apply the [finite inducing-data and compact-picture argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39031-L39081). A compact-open projection fixes a finite list of Bernstein blocks. On a subnet the irreducibles are constituents of inductions from a fixed discrete datum with convergent unitary unramified twists. The proof of finiteness there allows nonzero Deligne maps: it uses finitely many nilpotent orbits. Norm convergence of compact smooth convolution on the full induction and lower semicontinuity on the chosen constituents put the target in the limiting induction. Compatibility and disjointness of tempered packets identify its full parameter with $z_t$.
3. In a single frame on that subnet the quotient of each inducing twist by its limit is in the connected twist torus of the Levi. Its dual image commutes with the limiting parameter. It changes only Frobenius. After aligning the limit with $z_t$, conjugate this torus into $T$ by the connected centralizer of $z_t$. Indeed $T$ is still maximal there: any larger torus containing $T$ also commutes with $t$ and hence centralizes the original $z$. Thus the realized local maps are conjugate to $z_{t_n}$ with $t_n\to t$, **inside the prescribed family**. No continuous choice of a constituent at a reducibility point was made.
4. Each resulting global tuple gives a strict position by [XXII, Corollary 221.3](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121779). Its connected image is nonabelian because the Deligne map has not changed. The [Coxeter calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39083-L39103) then gives full image. The unconstrained deep level is split. Apart from our one slot, every nonsplit finite slot is spherical.

This works at *every* $t$, so the realized points are dense. We have modified the proof of [approximation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38944-L38958), not applied its statement to $N\ne0$.

## 3. Why the scalar cannot jump

At each realized point [Proposition 33.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38909-L38923) supplies the four lines. The [single-line argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39426-L39470) for a full reference gives the product-pin formula and relative factorization at the marked place. It uses unit counts globally, **not** a discrete local representation there. Relative evaluations factor through the upper infinitesimal fibre: the invariant forms kill the two translation relations, and the center acts on the upper packet by the common infinitesimal character. The [comparison of products](E8-DISCRETE-PHASE.md#divide-two-global-identities-not-two-potentially-zero-periods) gives $C_v(z_{t_n})=C_v^0$. The finite cut can grow separately for each reference. Compare its two products on that same enlarged cut before passing to local limits.

Now use [specialization of the two tests](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39271-L39335). This lemma, unlike the approximation statement, takes a bounded finite parameter without a zero-monodromy qualification. It gives factorization and a continuous scalar $\alpha$ near each usable pair. The full induction, not a basis of the varying constituents, computes the pin. The upper coinvariant module is finite and [regular access](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130094-L130111) applies modulo finite-codimension ideals. The argument does not use constancy of the fibre dimension. See [the fixed-test alternative](E8-PACKET-JUMP.md) for the weaker nonvanishing conclusion.

To pass from $\alpha$ to $C$ check the remaining factors separately.

* **Component ratios.** [XXII, local matching theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L114533-L114551) makes $r$ a positive constant on each infinitesimal component, equal to one on toral components. See also [the shift corollary](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L114712-L114738). On a sheet $E/k$ of residue degree $d$, restriction fixes the restricted inertia and Deligne map and multiplies a chosen return Frobenius by $t^d$. The possible extra inertia factor in a Frobenius lift is fixed and commutes with $t$. Evaluating the Deligne diagonal to form the infinitesimal parameter is algebraic in this family. Thus the complex torus maps into a single component on **each** sheet. One need not identify its component with the ground component, or claim that component groups of the centralizers have the same order. Equivalently centralize the twisting torus on that sheet and use compatibility with Levi lifts and unramified twists.
* **Local adjoint factors.** The inertia-fixed highest lines of the Deligne strings are fixed as a space. On them Frobenius varies continuously, with the same degrees. After including the factor at one every eigenvalue in the determinant has modulus at most the inverse residue cardinality. The factors and their inverses are continuous units. This reasoning concerns the actual local factors, **not** an unsimplified Mellin denominator at singular motion.

It follows that $C$ takes its baseline value also at the limiting point. At least one usable pair exists by [pin independence](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L131192-L131213). For each other usable pair choose tests nonzero at the point; they remain usable nearby. This finishes the proposed local extension.

## 4. An explicit check where the packet doubles

Use the [rank-one torus inside the $D_8$ test](E8-PACKET-JUMP.md#1-a-test-that-really-changes-the-number-of-summands). Inertia is trivial. Thus all the $r$'s are exactly **one**, even at the two-constituent return. Write $j$ here for the nonnegative highest weight, $k$ for the torus weight, and $x_j=Q^{-1-j/2}$ for ground residue size $Q$. Subtracting the weight-$j+2$ count from the weight-$j$ count at each $k$ gives the following highest lines.

| $k$ | $j$ in increasing order | Multiplicities |
|---|---|---|
| 0 | 0, 2, 4, 6, 8, 10, 12, 14 | 1, 2, 1, 3, 1, 2, 1, 1 |
| each of 1, −1 | 1, 3, 5, 7, 9, 11, 13 | 1, 1, 1, 2, 1, 1, 1 |
| each of 2, −2 | 4, 8 | 1, 1 |

The 32 lines account for 248 dimensions after multiplying by string lengths. Reproduce from the root list and doubled coordinates in that note:

```python
from collections import Counter
a = Counter((v[7], sum(x*y for x,y in zip(h,v))//2) for v in roots)
a[0,0] += 8
m = {(k,j): a[k,j]-a[k,j+2] for k in range(-2,3) for j in range(15)}
assert min(m.values()) >= 0 and sum(m.values()) == 32
assert sum((j+1)*n for (k,j),n in m.items()) == 248
for k in range(3):
    print(k, [(j,m[k,j]) for j in range(15) if m[k,j]])

```

By [circle homology](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39249-L39259) the phase multiplier $C/\alpha$ is the oriented adjoint factor divided by the ordinary one. For a rotation the orientation is trivial, so $C=\alpha$ even when a cubic return splits the induction. For reflection Frobenius and $u=i$, put $b_j=(1-x_j)/(1+x_j)$. The two $k=\pm1$ rows cancel in pairs and the $k=\pm2$ rows each give inverse factors. Thus
$$
 \frac{C}{\alpha}=
 \frac{b_0 b_2^2 b_6^3 b_{10}^2 b_{12} b_{14}}{b_4 b_8}.
$$
This is finite and nonzero even though **four** factors of the raw denominator vanish. As a check, the paired determinant product from all 32 highest lines agrees by exact cross multiplication at $Q=2,3,5,11,97$ with the displayed expression. This checks the phase multiplier, not the underlying local response theorem.

**Referee priorities.** Try to break step 2.3 at a singular induction, or exhibit a mismatch between the upper infinitesimal fibre seen by the single-line calculation and the one required by specialization. Separately check the simultaneous choice of column tests for the numerical inequality. Failure of that last choice need not affect the [support argument](E8-SUPPORT-WITHOUT-GRAM.md).
