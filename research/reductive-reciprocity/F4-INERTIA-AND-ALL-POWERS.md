# Two field tests for split F₄: inertia and arbitrary residue degree

**Review of [the exceptional-closure note](https://github.com/jawest/langlands-atg/blob/b441c2fc2a94cf60f24afda8d1fec6cc4462cafc/research/reductive-reciprocity/F4-FIELD-EXCEPTIONS.md).** The regular-end strategy and the finite one-place test answer different questions. The former shortens a conditional comparison for exceptional images. The latter can avoid that comparison altogether for a different image. Here are an inertia correction and a strengthening of the finite example from residue degrees at most twelve to **every** degree.

## 1. Which comparison was saved?

In [XXVI.A, §65](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52012-L52170), the residual vector class is $t=U_3+V_7$. If it has a suitable regular classical end of rank five, compare the fold's factorization directly with that end. With the signed-rank transport to this end, its classical count one gives $c(t)=1$. The exceptional Levi comparison then gives count one for the fold. [Cyclic return](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91767-L91812) gives count one downstairs. This argument does not use the three-block character calculation.

Two cautions are essential.

* The [printed rank hypothesis](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52107-L52135) matches classical counts at $o,2o,x,y,q$, **not at a new end for $t$**. If $t=o$ on the common quotient and one uses the already specified end, this distinction disappears. Otherwise require the extended classical comparison and check the whole preparation for the new end. The [five-end argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91619-L91698) is a template, not a theorem for every replacement. Neither the rank transport in $D_5$ nor the $E_6$ Levi comparison has been proved here. The dimension-square thresholds are not the only [size requirements](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L53790-L53800).
* [Persistence under finite extension](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89434-L89453) keeps a given exceptional witness exceptional. It defeats the listed image-change shortcuts, not all possible arguments using the field. Nor does the existence of a difficult witness show that every transfer over the field is difficult. The theorem distinguishes the image of the whole L-map from the closure of the position.

For the proposed weight shift with character, express the orthogonal factors as $\mathrm{Sym}^2 b\otimes\det(b)^{-1}$ and $\mathrm{Sym}^6 f\otimes\det(f)^{-3}$ on the two-dimensional realizations. A raw even symmetric power need not have the required central normalization. The [coefficient comparison in the manuscript](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89839-L89878) uses an inverse Frobenius lift in changing the comparison to obtain a **positive** twist. Keep the effect on the residual representation distinct from the naming convention for the comparison.

## 2. A sharp test for the permutation of labels

Fix the positive third Frobenius power in principal type (i). Work at the level of archimedean labels, assuming the twisted companion is available as proposed in the report. For a totally real field $F$, write $\Omega$ for its embeddings and $I$ for dyadic inertia. The allowed permutations are a coset of the image of $I$ in the dyadic decomposition group acting on $\Omega$. Inverting all permutations just changes between the two label conventions.

**Claim.** Some positive odd label assignment gives a regular natural end for some such lift if and only if this coset contains a fixed-point-free permutation. For a totally real **Galois** field this happens exactly when
$$
                     e_2>1\quad\text{or}\quad f_2\nmid 3,
$$
where $e_2,f_2$ are the ramification index and residue degree at 2.

Indeed the moving label must avoid $n_\tau,2n_\tau,3n_\tau$ at each embedding $\tau$. A fixed point forbids this. Conversely assign distinct powers of 5 to the embeddings; any fixed-point-free permutation works. For a Galois field the decomposition group acts freely on embeddings, so just one nonidentity element in the coset suffices. The coset has $e_2$ elements, and when $e_2=1$ its single element is trivial exactly when $f_2$ divides 3. This proves the criterion. It is an existence statement about **labels**, not a construction of a Hilbert eigenform or an assertion about every given weight.

**Two totally ramified controls of residue degree one.**

* Over $\mathbf Q(\sqrt2)$, inertia acts by the transposition. Choose that action in the Frobenius coset. Labels $(1,5)$, hence weights $(2,6)$, give the two regular lists $(5,1,2,3,0)$ and $(1,5,10,15,0)$ up to permutation.
* For $X^3-6X-2$ the discriminant is $756>0$ and the polynomial is Eisenstein at 2. Locally its discriminant has square class $189\equiv5\bmod8$, giving the unramified quadratic extension (the class of 5). The local splitting group is transitive and not alternating, hence $S_3$; inertia is $A_3$ because it is transitive and acts trivially on the unramified discriminant field. Every lift of the third Frobenius power is a transposition. Each fixes **some** embedding, even though none is fixed by the whole decomposition group. No labels work by this route.

Thus residue degrees alone do not control the ramified case. Even the absence of a degree-one completion need not suffice.

## 3. A single calculation covers arbitrary finite extensions

For the four rational level-one eigenforms of weights **12, 16, 18, 20** in [the report, §5](https://github.com/jawest/langlands-atg/blob/b441c2fc2a94cf60f24afda8d1fec6cc4462cafc/research/reductive-reciprocity/F4-FIELD-EXCEPTIONS.md), use the four long-root factors of the [one-place test](F4-ONE-PLACE-TEST.md). The dominant exponent $(18,13,2,1)$ is regular but fails the short-root test at infinity. At 2 the 24 short eigenvalues stay pairwise distinct after **every** positive power.

Here is a short independent certificate. The forms are $\Delta,\Delta E_4,\Delta E_6,\Delta E_4^2$. Write $h_i=k_i-1$. The coefficients at 2 are $-24,216,-528,456$. For each $i$ take the two roots of
$$
                 X^2-a_2(f_i)X+2^{h_i}.
$$
The 24 values are the products of one root from each of two different pairs, divided by $2^{(h_i+h_j)/2}$. In fact the signed coordinate weights pair the first two or last two factors, and the signed half-sums pair one from each side. All six pairs give all four choices. Each normalization exponent is integral.

The splitting field of the four quadratics has Galois group of exponent dividing two. Any root of unity in it has order dividing 24: the units modulo the order have exponent at most two, allowing only the odd prime 3 to the first power and at most $2^3$. Thus a collision under **any** power forces a collision under the 24th. It suffices to rule this out at one prime of good reduction for these numbers.

Modulo 503 the four root pairs are $(105,374),(27,189),(17,461),(183,273)$. The 24th powers are distinct. Here is the entire check:

~~~python
from itertools import combinations, product
p = 503
h = [11, 15, 17, 19]
a = [-24, 216, -528, 456]
assert all(p % i for i in range(2, 23))
roots = [[x for x in range(p) if (x*x-a[i]*x+2**h[i]) % p == 0]
         for i in range(4)]
assert all(len(r) == 2 for r in roots)
values = [pow(x*y*pow(2, -((h[i]+h[j])//2), p), 24, p)
          for i,j in combinations(range(4), 2)
          for x,y in product(roots[i], roots[j])]
assert len(set(values)) == 24
~~~

At a place above 2 of **any** number field, restriction of an unramified parameter raises Frobenius to the residue degree, even if the extension ramifies. Thus the finite test survives at every such place. Under the manuscript inputs, transfer the four sources first as in [§4 of the one-place argument](F4-ONE-PLACE-TEST.md), then apply the same-field criterion. The distinct angular labels still give the joint-image argument there. This is a uniform local certificate for the wall example, **not** an exceptional-image solution: this four-factor subgroup already has nontrivial centralizer.

The [original script](https://github.com/jawest/langlands-atg/blob/b441c2fc2a94cf60f24afda8d1fec6cc4462cafc/research/reductive-reciprocity/check_f4_field_exceptions.py) passed all 10,767 checks on replay. Those checks concern explicit arithmetic and finite models, not the signed-rank comparisons.
