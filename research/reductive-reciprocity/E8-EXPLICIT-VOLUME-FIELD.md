# A concrete auxiliary field that leaves 2, 3 and 5 split

**Purpose.** Make the field step of [XXVI.A, Lemma 33.3](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38875-L38907) explicit for the [quintic control](E8-MIXED-SIGNATURE-TEST.md) and the [cubic twin](E8-CUBIC-TWIN.md) with $M=1$. The same two rational primes work for either starting field. This verifies a field construction, not the trace formula, the existence of an E₈ parameter, or the rest of the manuscript.

Let F be **any totally real field unramified at 283771 and 800011**. There is a totally real cyclic extension $U/F$ of degree 270 in which every place above 2, 3 and 5 splits completely. It has a cyclic CM extension $C/U$ of degree 30 unramified at all finite places with $\mu(C)=\{\pm1\}$. The field C is linearly disjoint over F from any finite extension unramified above both conductor primes. Splitting at 2, 3 and 5 is asserted for $U/F$, **not** for $C/U$.

## Two matching characters

For $h=283771,800011$ put $d_h=(h-1)/270$ and $t_h=2^{d_h}\bmod h$. Each h is prime, $d_h$ is odd, and $t_h$ generates the subgroup of order 270. Define the Dirichlet character $\eta_h(x)=\zeta_{270}^{e_h(x)}$ by $x^{d_h}=t_h^{e_h(x)}$ modulo h. Both characters are odd and surjective. They agree at the three test primes:

| h | $t_h$ | $3^{d_h}$ | $5^{d_h}$ | exponents at 2,3,5 |
|---:|---:|---:|---:|---|
| 283771 | 80283 | 171995 | 27708 | 1, 19, 238 |
| 800011 | 613085 | 525042 | 219220 | 1, 19, 238 |

All residues are in the indicated prime field. This pins the character generators rather than comparing only the orders of the local Frobenius elements.

## The three fields

Take J over F cut out by the two restricted characters. Its Galois group is the product of two cyclic groups of order 270: inertia above each conductor surjects onto its own factor and is trivial on the other, since F is unramified there. In particular J has no nontrivial intermediate extension unramified over F at both conductors. This also gives the stated disjointness.

Take U cut out by the quotient of the characters. Its degree over F is 270. Complex conjugation is $(-1,-1)$ at every real place, so U is totally real. Above each test prime the two Frobenius values are raised to the same residue degree and still agree. Thus U has the required splitting, even if the test prime ramifies in F.

The group of J over U is the diagonal, meeting both inertia factors trivially. Take C fixed by its order-nine subgroup. The surviving complex conjugation proves that C is CM: its fixed field is totally real since the extension over F is abelian with this same conjugation at every embedding. The extension over U has degree 30 and no finite ramification.

For roots of unity we can dispense with the large avoidance field of the general argument. A root in J of order prime to both conductors generates an extension unramified at both, hence already belongs to F. A primitive h-th root would require ramification index $h-1$ over F at h, whereas J has index only 270. This excludes orders divisible by either conductor as well.

## Reproduction

~~~python
from math import isqrt
for h in (283771, 800011):
    assert all(h % n for n in range(2, isqrt(h)+1))
    assert h % 540 == 271
    d = (h-1)//270
    t = pow(2,d,h)
    assert pow(t,270,h) == 1
    assert all(pow(t,270//p,h) != 1 for p in (2,3,5))
    assert [pow(p,d,h) for p in (2,3,5)] == [pow(t,e,h) for e in (1,19,238)]
    assert 70601 % h and (4*108**3-108) % h
~~~

The quintic $X^5-X^4-5X^3+2X^2+3X-1$ has discriminant 70601 (resultant with its derivative). The totally real cubic $X^3-108X-2$ has discriminant $4\cdot108^3-108$. Their splitting fields, and also the splitting field of $X^3-2$, are unramified at both conductors. The last of these fields is not totally real and is an avoidance field, not a permissible starting F.

**Where to stop.** U meets the auxiliary hypotheses of [the one-field theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L23537-L23549). Returning multiplicity one to F still uses [full exterior uniqueness and the cyclic trace](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38849-L38873). The construction does not make $\mathbf Q(\sqrt[3]{2})$ totally real or answer the occurrence question there.