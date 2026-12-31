# Seven representation comparisons for the rank-nine intermediate orbit

**Research draft.** This answers the almost-everywhere question at the end of [the biquadratic packet note](https://github.com/jawest/langlands-atg/blob/4c855bd27a7635156515399b830062d262ac37d0/research/reductive-reciprocity/BIQUADRATIC-NORM-PACKETS.md) **on the Galois-realizable locus**. It trades a place-dependent choice of twist for seven global isomorphism tests per nonzero sector. This is not a conductor bound or a test at seven primes. It needs no tensor-product functoriality for automorphic representations.

## 1. What to compare

Use §5 there with $p=3,n=9$, $K/F$ locally cyclic with group $C_3^2$, $U$ the stabilizer of one of three distinct upper blocks, $L=K^U$, and $\eta$ a character cutting out $K/L$. Let $\sigma$ be the unitary cuspidal representation of $\mathrm{GL}_3/L$ at the intermediate step. Write $\sigma_i$ for its three conjugates indexed so that at a split place of $F$ their ordered parameters at a chosen $w$ are $P_i$ in (7). Use the same orientation for $b$ as in (7); reversing just one convention exchanges the two nonzero sectors.

Suppose the $\sigma_i$ admit continuous $\ell$-adic avatars $R_i$ over $L$, with common coefficient comparison and characteristic polynomials matching the Satake classes outside a finite set. It suffices to have one avatar and take its conjugates. A common scalar normalization at each good place is harmless. For example one may use the classical reading of the pinned [isobaric GL input](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/Statement.lean) for L-algebraic cusps. We do not assume arbitrary unitary cusps have such avatars. Write $\eta$ also for its finite-order avatar, with the same Frobenius convention. Form actual Galois representations
$$
 V=\bigoplus_{i=0}^2 R_i,\qquad V_b=\bigoplus_{i=0}^2 R_i\otimes\eta^{-ib}.
$$
Their determinants coincide because $3\mid\dim R_i$. For $W=V,V_b$ put $E_j(W)=\bigwedge^j W$.

**Criterion.** The local test (7) passes almost everywhere for sector $b$ if and only if the following seven constructions on $V$ and $V_b$ respectively are isomorphic after semisimplification:
$$
 \begin{array}{ll}
 E_3, & \\
 E_j^{\otimes3} & (j=1,4,7),\\
 E_j^{\otimes2}\otimes E_k & (j,k)=(1,4),(1,7),(4,7).
 \end{array}
$$
If these tests pass, (7) holds at **every** split-below place of type $U$ outside the chosen exceptional set, not just outside a possibly larger unknown set. For actual multiplicity one still checks (7) on the finite exceptional set of that type with the full local parameters, including the Deligne factor. Include ramified places, places over $\ell$, infinity and any further exceptions to the avatar comparison. The other decomposition types have already been dealt with by the cited sector argument.

## 2. Why seven suffice

At a good place $w$ of $L$ with nontrivial Frobenius under $\eta$, the decomposition group below contains $U$ and is cyclic, hence equals $U$. In particular the place below splits in $L$. A different choice of $w$ cyclically reindexes the three blocks, changing the twisted sum by an overall power of $\eta_w$ and leaving the test unchanged. The possible translating factors in (7) are just all cube roots of unity. If $\eta$ is trivial at $w$, comparison is automatic.

Remove any common normalization. For a Satake multiset $S$ of size nine let $c_j(S)$ be its $j$th elementary symmetric function. Multiplying $S$ by $z\in\mu_3$ multiplies $c_j$ by $z^j$. The seven traces displayed above are invariant for this operation, so (7) gives their equality at almost every $w$. They are homogeneous, so any common scalar normalization cancels. Chebotarev density extends each trace equality to all of $G_L$ by continuity **before** changing coefficient fields. Brauer–Nesbitt in characteristic zero gives the seven semisimplified isomorphisms.

Conversely, evaluate those traces at any good Frobenius. Set $x=(c_1,c_4,c_7)$ and write $x'$ for the twisted sum. Equality of the three cubes gives the same zero coordinates and $x'_j=z_j x_j$ for each nonzero coordinate, $z_j^3=1$. The three mixed products give $z_j^2z_k=1$ for any nonzero pair, so all nonzero coordinates share **one** $z$. This works even if the first trace vanishes; take $z=1$ if all vanish.

Unitarity identifies the contragredient with the complex conjugate. Consequently reciprocal and conjugate Satake multisets agree, so
$$
                 c_{9-j}=c_9\,\overline{c_j}.
$$
This is used for each aggregate separately; it does **not** assume temperedness. Together with equality of determinants and $c_3$ it supplies the other coefficients with exactly the required powers of $z$. The two polynomials therefore agree after this scalar change, as required. The argument does not attempt to select the same $z$ globally.

## 3. Where this generalizes

For any odd prime $p$ and $n$ divisible by $p^2$, take the analogous $p$ conjugate blocks of dimension $n/p$. Determinants still agree. Test $E_j$ for multiples of $p$ with $0<j\le n/2$. Among the other complementary pairs $j,n-j$ select the index with residue in $1,\ldots,(p-1)/2$. Test its $p$th tensor power. For each unordered pair of selected indices, write it in increasing order $j,k$ and test
$$
             E_j^{\otimes m}\otimes E_k,\qquad
             1\le m<p,\quad mj+k\equiv0\pmod p .
$$
Indeed phases $z_j,z_k$ of the nonzero coefficients satisfy $z_j^m z_k=1$, equivalent to $z_j^{1/j}=z_k^{1/k}$ with inverses in $\mathbf F_p$. This recovers a common scalar on the original eigenvalues. The complementary coefficients follow exactly as above. Primality matters to this argument.

## 4. Small checks and limitations

Two reproducible checks of the separating argument:

* Over $\mathbf F_7$, compare all $343^2=117649$ ordered pairs of triples using the three cubes and three mixed products. Equality is equivalent to multiplication of the whole triple by one of $1,2,4$.
* For each ordered triple of rank-three multisets drawn from $\{1,\zeta_3,\zeta_3^2\}$ (ten multisets per block), compare the direct shift test (7) with the seven traces for each $b=0,1,2$. In exact $\mathbf Z[\zeta_3]$ arithmetic, 522 triples admit one sector, 396 admit two, and 82 admit three. These are local combinatorial checks, **not** counts of global cusps.

The tests are finite in number, but tensor spaces can be large. Their input is an actual representation, not finitely many Frobenius samples. The unconditional automorphic criterion for nonalgebraic $\sigma$ remains open here.

<details>
<summary>Reproduce the finite checks (Python 3, standard library)</summary>

```python
from itertools import product

def signature(v):
    x, y, z = v
    return (x**3, y**3, z**3, x*x*y, x*x*z, y*y*z)

triples = list(product(range(7), repeat=3))
def mod7(v):
    return tuple(a % 7 for a in signature(v))
for v in triples:
    orbit = {tuple(t*a % 7 for a in v) for t in (1, 2, 4)}
    assert all((mod7(v) == mod7(w)) == (w in orbit) for w in triples)

# Exact complex arithmetic using pairs a + b*zeta. No floating point.
from collections import Counter
def mul(u, v):
    a,b = u
    c,d = v
    return (a*c-b*d, a*d+b*c-b*d)
def add(u,v):
    return (u[0]+v[0], u[1]+v[1])
def traces(V):
    c = [(1,0)] + [(0,0)]*9
    for m,z in zip(V, [(1,0),(0,1),(-1,-1)]):
        for _ in range(m):
            for j in range(9,0,-1):
                c[j] = add(c[j],mul(c[j-1],z))
    return (c[3],) + tuple(mul(mul(c[i],c[i]),c[j]) for i in (1,4,7)
                           for j in (1,4,7) if i <= j)
def shift(v,j):
    return tuple(v[(i+j)%3] for i in range(3))
blocks = [v for v in product(range(4), repeat=3) if sum(v)==3]
counts = Counter()
for B in product(blocks, repeat=3):
    def total(b):
        return tuple(map(sum,zip(*(shift(v,i*b) for i,v in enumerate(B)))))
    V = total(0)
    orbit = {shift(V,j) for j in range(3)}
    for b in range(3):
        W = total(b)
        assert (traces(V)==traces(W)) == (W in orbit)
    counts[sum(total(b) in orbit for b in range(3))] += 1
assert counts == {1:522, 2:396, 3:82}
print(counts)
```

</details>
