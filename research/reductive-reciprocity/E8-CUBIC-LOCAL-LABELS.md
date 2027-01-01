# The six labels at 2 and 3: a local check on the cubic twin

**Claim.** In the [cubic twin construction](E8-CUBIC-TWIN.md) one can identify the local splitting fields, their two colored systems of vertex subfields and the orientation character at every prescribed finite prime. There is no need to compare two unrelated wildly ramified extensions by fitting their conductors. Only 3 is wild in this polygon. The *parameter* can have independent wild inertia at either prime.

Let $f=X^3-2$ and $f^+=X^3-108MX-2$, where M is a squarefree product of any prescribed primes other than 2 and 3, possibly 1. For each $p\mid 6M$ work in the same algebraic closure of $\mathbf Q_p$. The fields below are local splitting fields unless indicated otherwise.

## 1. Equality inside the local closure

For each root $\alpha$ of f, Hensel's lemma **in the old splitting field** gives a root $\beta$ of $f^+$ satisfying
$$
 v_p(\beta-\alpha)\ge v_p(f^+(\alpha))-v_p((f^+)'(\alpha)).
$$
With $v_p(p)=1$, the bounds on the right are $5/3$ at 2, $2$ at 3 and $1$ at the other prescribed primes. The corresponding pairwise root distances, expressed as valuations, are $1/3,1/2,0$. The three balls are disjoint, giving an equivariant bijection under the absolute local Galois group. The kernels of the two permutation actions are consequently **equal**, not just isomorphic. Taking fixed fields gives equality of the splitting fields. Taking the stabilizer of a root gives $\mathbf Q_p(\alpha)=\mathbf Q_p(\beta)$, also in the reducible case for the individual roots.

### Independent ramification checks

Here $D$ denotes the decomposition group in the splitting field, $I$ inertia and $D_1$ wild inertia. The last column is the valuation of the local discriminant of the degree-six splitting field.

| p | D | I | $D_1$ | Orientation field | Discriminant exponent |
|---|---|---|---|---|---:|
| 2 | $S_3$ | $C_3$ | 1 | unramified quadratic | 4 |
| 3 | $S_3$ | $S_3$ | $C_3$ | ramified quadratic | 7 |

At 2, f is Eisenstein and adjoining $\zeta_3$ is unramified quadratic. The different exponent is $3-1=2$ by tameness; the residue degree is two. At 3, $f(X-1)$ is Eisenstein. Its derivative at the shifted root has valuation three in the cubic field's integral normalization. The cubic different exponent is therefore three. Adjoining $\zeta_3$ gives a tame ramified quadratic step: its ramification over the base cannot disappear inside an odd-degree totally ramified field. The tower different exponent is $1+2\cdot3=7$. In lower numbering $D_2=1$, since $7=(6-1)+(3-1)$. At both places the orientation field is $\mathbf Q_p(\sqrt{-3})$, and its character is nontrivial even at 2 where it is unramified.

## 2. Labels, not just local groups

Use [XXII's edge convention](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123509-L123548). Fix i and j to be two distinct transpositions. Label edges by $g\in S_3$; the two incidences are right multiplication by i or j. Galois acts on the left. For local maps $\delta^+=h\delta h^{-1}$, the edge bijection $g\mapsto hg$ intertwines the Galois actions and preserves **both** right incidences separately. Conjugating g by h instead would generally change the named reflections. The orientation characters agree because the sign is conjugacy invariant.

One can avoid even a reversal of the chosen starting direction. After fixing global root names, choose the local embedding of the twin splitting field so its three named roots are precisely the matched roots in that order. This is possible because the global Galois group is the full symmetric group; precompose a given embedding by the required permutation. These choices can be made separately at each prime. They identify the *same* i and j subalgebras in the local edge algebra, with all prolongations. Equivalently, if prolongations are already marked, use the equivariant edge relabelling above and transport the orientation frame too. This is not a change of global arithmetic parameter.

~~~python
from itertools import permutations
B = list(permutations(range(3)))
i, j = (1,0,2), (0,2,1)
def mul(x,y): return tuple(x[k] for k in y)
def sign(x): return sum(x[r]>x[s] for r in range(3) for s in range(r+1,3))%2
for h in B:
    hi = tuple(h.index(k) for k in range(3))
    for d in B:
        dp = mul(mul(h,d),hi)
        assert sign(dp)==sign(d)
        for g in B:
            for r in (i,j):
                assert mul(h,mul(mul(d,g),r))==mul(mul(dp,mul(h,g)),r)
~~~

## 3. What can be kept fixed at a finite place

Start with the **same** rational position on both grounds. The local algebra identification commutes with traces and the incident inclusions, hence preserves the trace characters and [self-dual measure convention](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123573-L123603). Equal local stabilizers give the same restriction of the Weil map. The Deligne factor is left intact under restriction, not raised to a ramification degree. No passage through a family with vanishing monodromy is involved. The finite vertex sectors for split E₈ are neutral, so choose identical local charts.

Use the same regular polygon input on this chart. At marking one take the split lift and the same split auxiliary model. The orientation twist, the central spectral prescription and the averaged geometric character then agree, as in [the identity calculation](E8-HEXAGON-IDENTITY.md). Consequently one may prescribe the same local averaged output; [the fibre lemma](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130722-L130762) removes dependence on transverse extensions. The response at one is the same under these choices. Other global summation data are not being identified: [construct the matching tests again](E8-HEXAGON-MATCHING.md) in each comparison.

**Boundary.** These identifications do not justify transporting an arbitrary automorphic representation, a period integral, or a selector between the fields. They concern local data at a prescribed finite cut. Infinity is deliberately different and requires [another reference](E8-REAL-SLOT-REFERENCE.md).