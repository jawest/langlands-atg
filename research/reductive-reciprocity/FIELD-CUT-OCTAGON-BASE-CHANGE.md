# Four pairs, one prime: choosing which global pairs can be told apart locally

Fix eight $E_8$-valued Galois representations. They come in four pairs: checking Frobenius classes almost everywhere cannot tell the two members of a pair apart. A stronger test asks whether a **single** conjugator works on the entire decomposition group at a place. Only the places above 2 can distinguish the partners.

Here is the field experiment. **Change the number field, not the eight representations.** For an odd coefficient prime one can prescribe *any subset* of the four pairs to be distinguished by the stronger test. There is a sharp degree cost.

| Pairs distinguished somewhere | Distinct local tuples | Least relative degree |
|---:|---:|---:|
| 0 | 4 | 2 |
| 1 | 5 | 2 |
| 2 | 6 | 4 |
| 3 | 7 | 6 |
| 4 | 8 | 1 |

Why does distinguishing three pairs cost more than distinguishing all four? A dyadic place that still sees both independent signs distinguishes everything at once. Lose that independence while keeping the full Weyl image, and it can distinguish **only one** specified pair. Each such place costs at least two degrees. To distinguish exactly three pairs needs three such places.

At coefficient prime 2 the intermediate counts disappear for raw Galois restrictions: the answer is four or eight. This is not a statement about Weil–Deligne tuples varying with the coefficient prime.

## Scope and inputs

Use the [Galois octagon](FIELD-CUT-OCTAGON-GALOIS.md), specifically its twist by $\sqrt\alpha$ over
$$
 K=\mathbf Q(\alpha),\quad \alpha^4-\alpha+1=0,\quad
 L=K(\zeta_{32}),\quad \Omega=\mathrm{Gal}(L/K)=\langle P\rangle\times\langle s\rangle=C_8\times C_2.
$$
Here $P$ acts on the torus by the right eight-cycle and $s$ by inversion. The coefficient field is algebraically closed of characteristic zero with the specified $\ell$-adic realizations. Compare continuous representations with reductive Zariski closure, as in that note. For the whole argument require $F/K$ finite with $F\cap L=K$. The endpoint fields attaining every minimum can even be chosen with relative normal closure disjoint from any fixed finite Galois extension of $K$ containing $L$. For the last row use $F=K$.

We use the finite conjugacy computation of [the audit, §§2–5](FIELD-CUT-STRICT-EIGHT-REFEREE.md). The eight maps differ by inflated torus cocycles with bits $(a,b,c)$; the four pairs are indexed by $(a,b)$ and the difference within each pair is the class $001$. Under the stated disjointness the Weyl quotient stays the same. Each coset still has Zariski-dense torus variation, since passage to finite index preserves the connected torus. Thus the global alignment and trace tests of the Galois note still apply: the eight restrictions are distinct and the same four pairs are exactly the Frobenius exteriors. In particular different pairs never merge as whole tuples. No recovery by an automorphic parameter group is used.

This is a concrete instance of the distinction between cyclic tests and entire local maps in [XXVI.A, lines 10051–10099](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10051-L10099). See the separate [prior-art review](https://github.com/jawest/langlands-atg/blob/92905134c728efbd5f2d0e54109315ed1c8993cb/research/reductive-reciprocity/E8-OCTAGON-PRIOR-ART.md). We do not claim novelty for the general cohomological description or the failure of acceptability.

## The difference dies on every proper subgroup

The cyclic checks in the audit leave just one extra calculation. Any subgroup not containing $s$ injects into $C_8$, hence is cyclic. Any proper subgroup containing $s$ lies in $\langle P^2,s\rangle$. In the lattice coordinates of the audit the invisible cocycle is
$$
 d(P)=(1,1,-1,-1,1,1,-1,-1)/4,\qquad d(s)=0.
$$
Put $t=(0,1,0,0,0,1,0,0)/2$. Then $2t$ belongs to the even-sum lattice and
$$
 (1-P^2)t=(0,1,0,-1,0,1,0,-1)/2=(1+P)d(P),\quad (1-s)t=0\pmod{\Lambda}.
$$
Thus one torus conjugation suffices on the full preimage of every proper subgroup, irrespective of the scalar twist or of additional toral values. In particular a **noncyclic** decomposition group need not suffice. Away from 2 the Weyl image is always cyclic.

## The exact rule at a dyadic branch

Let $k=K_2$, the unramified quartic over $\mathbf Q_2$, and $M=k(\zeta_{32})$. The quadratic class of $\alpha$ is independent of $M/k$ by [the local square test](FIELD-CUT-STRICT-EIGHT-REFEREE.md#5-which-scalar-changes-are-possible). The finite test quotient at $k$ is
$$
                \mathrm{Gal}(M(\sqrt\alpha)/k)=\Omega\times C_2.
$$
For each $w\mid2$ let $H_w$ be the image of the local absolute group of $F_w$ in this quotient. Its index divides $[F_w:k]$. If its Weyl projection is proper, no pair is distinguished, by the preceding calculation.

Suppose first $\ell\ne2$. The angular character has trivial local avatar at 2, and the audit gives the following alternatives when the projection is full:

1. The whole product distinguishes all four pairs. The independent scalar sign lets us choose the lifts of both generators so as to force the nonconjugate row for each pair.
2. Otherwise $H_w$ is the graph of a character $\chi:\Omega\to C_2$. Exactly one pair is distinguished. With the sign convention of the audit it is
$$
            (a,b)=(\epsilon,\epsilon+\delta),\qquad
            \epsilon=\chi(P),\quad \delta=\chi(s)
$$
in additive binary notation. Indeed the effective signs are $a+\epsilon,a+b+\delta$; only the row with both zero is nonconjugate.

The global set distinguished is the **union** of these local sets. A tuple allows a separate conjugator at every place. For $\ell=2$, inertia over $M$ has Zariski-dense torus image, and retains this property on finite-index subgroups. Any conjugator on the local decomposition group must centralize that common dense image and so be toral. If the Weyl projection of the decomposition group is full, this would trivialize $001$ on $\Omega$, which is impossible. We only need the full projection of the decomposition group here, not of inertia over the new base. Thus the two possible local contributions at coefficient prime 2 are none and all.

## Attaining the bounds

With $r=1,2,3$ distinguished pairs, every dyadic branch must have proper image in the product, and at least $r$ graph branches are necessary. Since each costs at least two, summing local degrees gives $[F:K]\ge2r$. With no distinguished pair the original field cannot work.

To realize a given pair choose $\chi$ as above and take $d_\chi$ from $1,-1,2,-2$ representing its quadratic character in $M/k$. The quadratic field
$$
                         k(\sqrt{\alpha d_\chi})
$$
cuts out exactly its graph. Use the product of the $r$ desired quadratic fields as the prescribed completion algebra over $k$. For zero distinguished pairs use $k(\sqrt2)$, which cuts the Weyl image down to $\langle P^2,s\rangle$. For example the field $K(\sqrt{34})$ works for this last choice if only disjointness from $L$ is required: 17 is square in $\mathbf Q_2$, and the new quadratic ramifies above 17 where $L/K$ does not. For four pairs nothing needs changing.

For completeness these local algebras can all be globalized with avoidance. For $n=2,4,6$ prescribe a monic separable polynomial of degree $n$ over $k$ defining the requested product. At fresh primes of $K$ splitting completely in the avoidance extension prescribe squarefree reduction of degrees $(n)$, $(1,n-1)$ and $(2,1,\ldots,1)$, using sufficiently large residue fields. For $n=2$ just the first suffices. Weak approximation of coefficients and local constancy of the finite separable algebra by Krasner give one polynomial over $K$. The first prime ensures irreducibility, the second gives double transitivity, and the third supplies a transposition, so the normal group is $S_n$. The transposition restricts trivially to the intersection of the two normal extensions by splitting. Its normal closure is all of $S_n$, proving disjointness. This also shows that the constructed $F/K$ can be taken primitive in the relative sense.

**Sharp common degree (referee refinement).** One field per subset suffices in every even degree $n\ge6$. For one, two or three distinguished pairs take the desired graph fields, repeating one to fill the $n/2$ slots; for none repeat $k(\sqrt2)$. For all four take $k^n$. Use distinct primitive polynomials even for isomorphic factors. The argument above gives primitive relative fields with group $S_n$ and avoidance. Six is necessary for three distinguished pairs. In any odd degree, some local degree at 2 is odd, forcing the full product because it is a 2-group. Thus odd degree always distinguishes all four.

See the [independent adjoint calculation and degree refinement](https://github.com/jawest/langlands-atg/blob/3b24677a07b82de09142203843926370e8ca3ce1/research/reductive-reciprocity/E8-OCTAGON-BASE-CHANGE-REFEREE.md) and the [sharp solvable normal closures](FIELD-CUT-OCTAGON-NORMAL-CLOSURE.md). The different offset in the adjoint calculation reflects a different choice of base section.

## Finite check

The code verifies the subgroup count and the degree optimization given the local conjugacy table. It is not a verification of that table or the global construction.

~~~python
def add(a,b):
    return ((a+b)&7) | ((a^b)&24)
def enlarge(H,g):
    J=set(H)
    for i in range(8):
        J.update(add(h,g) for h in list(J))
    return frozenset(J)
sub=[frozenset([0])]
seen=set(sub)
for H in sub:
    for g in range(32):
        U=enlarge(H,g)
        if U not in seen:
            seen.add(U); sub.append(U)
assert len(sub)==38
def mask(H):
    if len({x&15 for x in H})<16: return 0
    if len(H)==32: return 15
    e=int(17 in H)
    d=int(24 in H)
    return 1 << (2*e+(e^d))
cost=[999]*16
for H in sub:
    m=mask(H)
    cost[m]=min(cost[m],32//len(H))
for _ in range(4):
    for x in range(16):
        for y in range(16):
            cost[x|y]=min(cost[x|y],cost[x]+cost[y])
assert cost==[2,2,2,4,2,4,4,6,2,4,4,6,4,6,6,1]
~~~
