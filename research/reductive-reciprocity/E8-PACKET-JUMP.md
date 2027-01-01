# A single nonvanishing test across a genuine E₈ packet jump

**Purpose.** Referee [the proposed native transfer argument, §3](E8-NATIVE-DELIGNE-TEST.md#3-non-discrete-targets-a-second-separable-argument-to-referee). We exhibit a bounded family with **nonzero Deligne action** for which the relevant induction stays irreducible downstairs but splits in two on an unramified cubic sheet. Then we reduce local nonvanishing to a single sequence of regular-test evaluations. This is a conditional argument with the December manuscripts as inputs, not an independent verification of their packet theory or of the full transfer.

## 1. A test that really changes the number of summands

In the complex group $D=E_8$ use the maximal-rank $D_8$ subgroup from the integral roots. The adjoint restricted to its simply connected cover is the orthogonal Lie algebra plus one half-spin module: the remaining roots are the 128 half-integral weights with even parity. Map $\mathrm{SL}_2$ orthogonally to the 16-dimensional vector space by
$$
                   V_9\oplus V_5\oplus V_1\oplus V_1 ,
$$
where $V_d$ has dimension d. Lift to $\mathrm{Spin}_{16}$ by simple connectedness and compose into D. Call the result j. Let T be the image of the spin circle of the last plane, complexified. Its cocharacter in the usual coordinates is $2e_8$, primitive in the E₈ lattice. Put $C=Z_D(j)$.

* $C^\circ=T$. The orthogonal Lie centralizer is just the rotation algebra of the two trivial summands. In Cartan coordinates the neutral element of the triple has weights $(8,6,4,2,4,2,0,0)$. Every half-spin weight evaluates to an odd integer since the half-sum is 13 and each sign change subtracts an even integer. There are no additional invariants.
* The action of C on T is onto the order-two group. Reflect the trivial plane and act by minus the identity on the five-dimensional summand. This has determinant one and commutes with the vector action. Any spin lift still centralizes the lifted connected group: its commutator lies in a finite kernel and is trivial at the identity. It inverts T after passage to D. The kernel of the action is $C_+=C\cap M$, where $M=Z_D(T)$ is a proper Levi. Its derived roots are the 84 integral roots on the first seven coordinates, of type $D_7$.
* A direct root check gives the following multiplicities for the triple. Count each signed pair $\pm e_i\pm e_j$ once, and each half-sign vector with even minus count once. In the first two rows the two entries include only roots.

| Set | Weight 0 | Weight 2 |
|---|---:|---:|
| Integral roots | 8 | 15 |
| Half-integral roots | 0 | 0 |
| Whole adjoint, adding Cartan | 16 | 15 |
| Levi algebra, adding Cartan | 12 | 11 |

<details>
<summary>Reproduce the root counts with integer arithmetic</summary>

```python
from itertools import combinations, product

roots = []
for i, j in combinations(range(8), 2):
    for a, b in product((-2, 2), repeat=2):
        v = [0]*8
        v[i], v[j] = a, b
        roots.append(tuple(v))
roots += [v for v in product((-1, 1), repeat=8) if v.count(-1) % 2 == 0]
assert len(set(roots)) == 240
h = (8, 6, 4, 2, 4, 2, 0, 0)
def counts(seq):
    dots = [sum(a*b for a,b in zip(h, v)) for v in seq]  # twice the weight
    return dots.count(0), dots.count(4)
assert counts(roots[:112]) == (8, 15)
assert counts(roots[112:]) == (0, 0)
levi = [v for v in roots if v[7] == 0]
assert len(levi) == 84 and counts(levi) == (4, 11)
```

</details>

In either algebra the difference is one, as required. It is **not** the Lie dimension that jumps.

Over a finite place take trivial inertia, Frobenius $t\in T$ unitary and Deligne map j in the commuting convention. For $t^2\ne1$ the centralizer is $C_+$; at 1 it is C. Start at a primitive cube root in T. On the unramified cubic sheet the Frobenius is $t^3=1$ while j is unchanged. This is the local situation at a rotation Frobenius on a six-edge polygon. Both vertices have one degree-three slot, and the edges have two degree-three slots.

Take the neutral trivial enhancement in the Levi. It is discrete modulo the Levi center, since the connected centralizer there is T. By [XXI, open orbit](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L47183-L47195) and [ordinary branching](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L49771-L49805), the induction below is irreducible: the component map is the identity. On a cubic slot the map is $C_+/T\hookrightarrow C/T$ of index two. The only irreducibles with a fixed vector under this normal subgroup factor through the quotient of order two, and both characters occur once. Thus one gets two distinct tempered constituents; exactly the trivial label is generic by [XXI](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L49660-L49679). This computation needs no assertion that C has just two components. In particular, tracking a continuously chosen basis of individual constituents is the wrong test.

## 2. What suffices for support

Fix the labelled local polygon, measures, and identity marking, with its orientation twist. Write $z(u)$ for a unitary Frobenius-twist family with fixed inertia and Deligne action, and $u_*$ for the desired point. All sheet restrictions are taken on the full maps. Suppose there is a sequence $u_n\to u_*$ from totally real line references as in [the fixed-Deligne argument](E8-NATIVE-DELIGNE-TEST.md). Keep a common labelled local realization. We only need **one regular test r with nonzero response at the limit**. We do not need a factorization of the entire limiting functional.

Choose open tests f and g of the two colors with nonzero lower pins at the desired parameter, using [XXII, pin independence](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L131192-L131213). The following three observations give a direct contradiction to vanishing.

### A. Hold the convolution fixed, not the generic summand

Put $h=f^*P_{\mathrm{Wh}}g$. This is one fixed compact smooth Hecke test: [XXI, Stable pairing](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L88598-L88627) gives stabilization **in the Hecke algebra** between fixed tests, uniformly in the representation. Use the fixed trace character. On the lower side compute the pins from fixed matches of the open tests, using the stabilized pairing. In a unitary family use the entire normalized induction from the generic discrete Levi member. Such a family can be taken by centralizing the twisting torus and, on a restricted sheet, enlarging it to a maximal torus of the centralizer of the parameter at the base point. The commuting twist lies in this larger torus. The induced compact picture has fixed finite-level spaces; the traces with the stable average are continuous. The averaging pairing kills every nongeneric constituent, and heredity gives one generic constituent with multiplicity one. This is [the pin calculation in XXVI.A](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39282-L39302). At the jump above this means taking a trace on the full induction, not dividing by two.

### B. Replace that convolution by a bounded combination of fixed regular tests

On the upper edge group take the two-sided vertex coinvariants of compact smooth tests, projected to the finitely many Bernstein components over the upper inertia. Their finiteness is explained in [XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L91437-L91462). Write Q for this module and I for the infinitesimal center acting on it. By [XXII, regular access](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130095-L130111) and the [finite-map argument of XXVI.A](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39303-L39325), Q is finite over I and regular tests span its fibre at the upper infinitesimal character $\lambda_*$. Indeed the quotient of the projected Bernstein center by the extended maximal ideal has finite dimension, which is the finite-codimension condition in regular access.

Choose finitely many regular tests $r_1,\ldots,r_b$ spanning that fibre. Nakayama applied to the cokernel of their span gives, after localizing at one element of I nonzero at $\lambda_*$,
$$
                        [h]=\sum_a c_a[r_a].
$$
The coefficients are regular in this localization and hence bounded along $\lambda_n\to\lambda_*$. This step does not require flatness, a constant fibre dimension, or freeness near the point. Projection to Bernstein components is performed on the **classes**, not by assuming the projected test still has regular support.

On a reference at $u_n$, relative matrices on the selected upper packet factor through this fibre at $\lambda_n$: vertex invariance kills the two coinvariant relations and the infinitesimal center acts by the common character. The upper tuple is unique by fullness. Hold the other reference factors nonzero. The [one-line argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39426-L39470) identifies the response on any regular representative of the relative matrices of h. In particular it can be evaluated on the displayed linear combination, rather than on a new unbounded test chosen at each n. No response on a nonregular h is postulated.

### C. Take only the scalar limit

With $R_u$ the local response on regular tests, the reference identities give
$$
 \sum_a c_a(\lambda_n)R_{u_n}(r_a)
   =\alpha_n\,\overline{p_i(u_n;f)}\,p_j(u_n;g).
$$
The modulus of the right side is bounded below. The pins have nonzero limits by A. The normalized phase at the target slot is the fixed nonzero baseline by division of the two global products, since every other slot is split or has zero monodromy on the references. Undoing [the phase normalization](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39335-L39343) uses continuous local units at one and component constants on the twisting family. Hence $|\alpha_n|$ stays bounded away from zero. Mere nonvanishing separately for each n would not suffice.

The response on each **fixed regular** $r_a$ is continuous along this family under the [holomorphy input](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39282-L39292), dividing by the twisted factor before pullback. If all limiting responses vanished, the bounded finite sum would tend to zero. Consequently one of the chosen regular tests works. This supplies exactly the local input for [the support argument](E8-SUPPORT-WITHOUT-GRAM.md), even at the jump in §1.

## Referee boundary

This reduces rather than removes the analytic hypotheses. In particular check the globalization sequence, the normalization of the pins by stable averaging, and holomorphy of the fixed regular responses on a nonzero-Deligne sheet. The scalar proof does not use the assertion that every relation between generators at a jumping fibre specializes, and it gives no right to divide by a period that might be zero. The example in §1 checks the representation-theoretic failure mode, not the existence of global approximants or the correctness of the comparison manuscripts.