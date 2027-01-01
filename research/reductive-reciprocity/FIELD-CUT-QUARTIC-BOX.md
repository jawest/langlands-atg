# Every intermediate field in one multiquadratic layer

The [quartic tower](FIELD-CUT-QUARTIC-TOWER.md) gives a chain. The [two-arm argument](FIELD-CUT-QUARTIC-TOWER-AUDIT.md) gives rectangles. Here is a version closed under **all** sums and intersections in a binary vector space, including the diagonal quadratic choices. The useful feature is not just independent splitting: one can prescribe different ramification at different places above the **same** rational prime.

## Statement

Let $K$ be a finite layer of the quartic tower, or more generally a totally imaginary number field with no nontrivial totally real or CM subfield and with at least one branch of absolute ramification index one over every rational prime. Fix an integer $r\ge1$, an avoidance extension $D/K$ of finite degree, and a finite set $S$ of finite places including all places over 2. Enlarge $S$ to include all siblings above the same rational primes.

At each $v\in S$ prescribe an ordered list of $r$ square classes in $K_v^\times/K_v^{\times 2}$. For each rational prime under $S$ require that on **at least one** branch of absolute index one all the prescribed quadratic algebras be unramified (split is allowed). Elsewhere in $S$ impose no condition.

There are $b_1,\ldots,b_r\in K^\times$ matching the lists, with
$$
 L=K(\sqrt{b_1},\ldots,\sqrt{b_r}),\qquad
 \mathrm{Gal}(L/K)=(\mathbf Z/2)^r,\qquad [LD:D]=2^r.
$$
Outside $S$ only $r$ fresh degree-one primes ramify, one over each of $r$ distinct rational primes. Every subfield of $L$ either contains $K$ or lies in $K$. Every intermediate field from $K$ to $L$ again satisfies both exclusions on subfields and the absolute index-one condition. In particular **every** two-dimensional subspace of the radical space gives a biquadratic diagram with the same field guarantees, not just the coordinate planes.

## Construction and proof

Choose $a_i$ by weak approximation in the prescribed local classes. Write $I_i$ for the fractional ideal $(a_i)$ with the factors in $S$ removed. For the modulus supported on $S$ with exponents $>2v(2)$, choose a degree-one prime $\mathfrak q_i$ in the ray class of $I_i$. Insist that the underlying rational primes be distinct and avoid $S$ and the discriminant of a normal closure of $D$ over $\mathbf Q$. This uses [ray class theory and Chebotarev](https://www.jmilne.org/math/CourseNotes/CFT.pdf): the ray class has positive prime-ideal density, while higher residue degrees contribute density zero. Write
$$
 \mathfrak q_i=I_i(x_i),\qquad x_i\equiv1\pmod{\mathfrak m},\qquad b_i=a_i x_i.
$$
Hensel's lemma makes $x_i$ locally square on $S$. Outside $S$ the ideal of $b_i$ is exactly $\mathfrak q_i$. In particular each nonempty product has odd valuation at a marker, also over $D$, proving both degree assertions. At a marker prime every other branch of $K$ over the same rational prime is unramified throughout the layer. There is another branch since the marker has degree one, the rational prime is unramified in $K$ and $[K:\mathbf Q]>1$. The prescribed witnesses and the stability of unramified extensions under compositum prove the index assertion everywhere.

For the subfield claim, partition the embeddings of $L$ into fibres above embeddings of $K$. In the normal closure, inertia at the rational prime below $\mathfrak q_i$ fixes all embeddings of $K$. Of the conjugate radicands only one has odd valuation at a chosen prolongation: one $K$-embedding induces the specified degree-one prime since $e=f=1$ there. Every remaining radicand generates at most an unramified quadratic extension locally. Thus some inertia element flips bit $i$ on **one entire fibre** and fixes the others pointwise. Conjugation moves that operation to any fibre without changing the index $i$. In particular we have the full translation group separately on every fibre.

For a subfield $B$, put two embeddings in the same class when they agree on $B$. If no class crosses fibres, $B$ contains $K$ by Galois correspondence. Otherwise apply the independent translations on one of two equivalent embeddings in distinct fibres, fixing the other. Every embedding in the first fibre now agrees on $B$, and by transitivity this holds in all fibres. Hence $B\subset K$. A totally real or CM subfield cannot contain $K$: subfields of CM fields are totally real or CM. This proves the claim.

## A small simultaneous example

Take $\alpha^4-\alpha+1=0$, $K=\mathbf Q(\alpha)$, and
$$
           b_1=1-4\alpha,\qquad b_2=1+4\alpha .
$$
The norms are $193$ and $321=3\cdot107$. The two private markers can be taken as $193,107$; put the places over 3 in $S$. The additional ramification is over 3 at the linear factor $\alpha=2$ only; the cubic branch stays unramified. At 2 both quadratic algebras split: the polynomials $Y^2-Y\pm\alpha$ reduce to the same separable polynomial over $\mathbf F_{16}$, with roots there since the trace of $\alpha$ is zero. Thus we have three quadratic choices and their common degree-four extension over $K$; the diagonal is ramified over all three odd primes, yet has an untouched branch over each.

A minimal check (the quartic has discriminant 229):
~~~python
for p in [3, 107, 193]:
    roots = [t for t in range(p) if (t**4-t+1) % p == 0]
    print(p, roots, [t for t in roots if (1-4*t)%p == 0],
                    [t for t in roots if (1+4*t)%p == 0])
# 3   [2]                   []    [2]
# 107 [15, 80]              []    [80]
# 193 [135, 145, 148, 151]  [145] []
~~~

## What this buys

In each intermediate field the two fixed-field exclusions of [the audit, §2](FIELD-CUT-QUARTIC-TOWER-AUDIT.md) apply, the four-plane one conditional on marked purity. Local requirements for diagonal extensions must be the corresponding products of the lists; they are not independent. At an unramified witness the decomposition group is cyclic of order at most two, however large $r$ is. In particular this cannot force arbitrarily large local residue degree in one layer, and no diagram here accommodates the conductor-31 test in that audit. The field construction does not supply spectral boundary values or verify the remaining moving-level identities.
