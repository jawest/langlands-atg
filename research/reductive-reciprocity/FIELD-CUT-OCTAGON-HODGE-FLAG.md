# In the octagon, one Hodge flag restores exactly what Weil–Deligne forgets

Why can eight raw local tuples turn into five without a failure of local compatibility? At the coefficient prime, passing to Weil–Deligne discards a filtration. In this example even the list of Hodge weights does not recover what was lost. The position of **one flag** relative to the Weil action does.

## Statement and conventions

Fix the eight maps of the [base-change experiment](FIELD-CUT-OCTAGON-BASE-CHANGE.md), with the $\sqrt\alpha$ twist. Write $K=\mathbf Q(\alpha)$ with $\alpha^4-\alpha+1=0$, $L=K(\zeta_{32})$, $k=K_2$, $M=k(\zeta_{32})$. Take $F/K$ finite with $F\cap L=K$. Compare maps up to simultaneous $E_8$-conjugacy at each place, using algebraically closed coefficients. The statement concerns **the eight given maps**, not an exhaustion result for all filtered parameters.

Let $r$ be the number of pairs separated by the [odd-coefficient graph rule](FIELD-CUT-OCTAGON-BASE-CHANGE.md#the-exact-rule-at-a-dyadic-branch). For the **2-adic** realizations the numbers of distinct finite-place tuples are:

| Data retained | $r=0$ | $r=1,2,3,4$ |
|---|---:|---:|
| Weil–Deligne alone | 4 | $4+r$ |
| Weil–Deligne and labelled Hodge types separately | 4 | $4+r$ |
| Weil–Deligne with one incident Hodge flag at each dyadic place | 4 | 8 |
| Actual Galois restrictions | 4 | 8 |

“Incident” means the flag and Weil action are on the **same fibre**, modulo **one** simultaneous conjugation. It is enough to mark just one place with full Weyl projection if such a place exists. No claim about the information in an ordinary automorphic packet is implicit.

For instance over $K(\sqrt\alpha)$ the second row gives five and the third gives eight. This field is disjoint from $L$ over $K$ by the dyadic square test. This is not a variation of the dyadic Weil–Deligne conjugacy class with the coefficient prime.

## 1. Do the calculation before mapping into the exceptional group

Put $\Omega=\mathrm{Gal}(M/k)$ and let $R=(\mathbf G_m)^\Omega$ with the regular permutation action. The key distinction is
$$
        H^1(\Omega,R(\overline{\mathbf Q}_2))=0,
        \qquad H^1(\Omega,T(\overline{\mathbf Q}_2))\ne0.
$$
Here $T$ is the octagon torus. The first equality is Shapiro for the trivial subgroup. Thus proving triviality after restriction to $M$ is enough for the **permutation torus correction**; it would not be enough after pushing it into $T$.

Use the auxiliary group
$$
      H=(R\rtimes\Omega)\times C_2 .
$$
Over $k$ the common angular character gives the usual induced monomial map into $R\rtimes\Omega$; the extra $C_2$ records the independent scalar character. Explicitly, the inducing character $\theta$ on $\Gamma_M$ is the 2-adic avatar at the cyclotomic completion pulled back to $M$. Choose representatives $g_i$ of $\Omega$. The coordinate at $gi$ of the monomial correction on $g$ is $\theta(g_{gi}^{-1}g g_i)$, with indices acted on through $\Omega$.

Write $v=(2,4,\ldots,256)$. Map the $i$-th coordinate cocharacter of $R$ to $iv$ (the action of $i\in\Omega$ on $v$). The resulting equivariant map $f:R\to T$ gives exactly the corestriction cocycle in the [construction](FIELD-CUT-OCTAGON-GALOIS.md#construction-and-the-size-of-the-torus): the coset representatives can be chosen locally because the local projection is full. Write $n_\gamma$ for the fixed section, $z$ for the invariant spin sign and $c$ for any of the eight toral cocycles. The eight maps out of $H$ are
$$
      (x,\gamma,e)\longmapsto f(x)c(\gamma)n_\gamma z^e .
$$
These are homomorphisms: the section acts by the prescribed Weyl action and $z$ is fixed by it. In particular the scalar is **not** being declared central in $E_8$.

## 2. The dyadic Weil action is precisely the finite one

At the cyclotomic completion the smooth local Hecke character is trivial. It is unramified, and the generator $1-\zeta_{32}$ has conjugate ratio $-\zeta_{32}$, killed by the angular exponent (a multiple of 32). See the [normalization calculation](FIELD-CUT-STRICT-EIGHT-REFEREE.md#1-the-actual-map-at-two). Thus on the **whole** local multiplicative group the avatar under local reciprocity is its algebraic factor, not just on units. Norm pullback to $M$ preserves this identity.

By [Conrad, Proposition B.4(i)–(ii)](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=35), $\theta$ is crystalline with trivial Weil–Deligne character: in arithmetic reciprocity normalization the crystalline Frobenius scalar is the algebraic factor at a uniformizer divided by the avatar there, hence one. The same applies to every conjugate. Checking only units would leave an undetermined unramified character.

The auxiliary map is potentially crystalline: over $J=M(\sqrt\alpha)$ it consists of those crystalline characters. Use the exact tensor construction of filtered modules and their Weil actions, [Bellovin–Gee, §2.8](https://arxiv.org/pdf/1708.04885#page=27) and [Lemma 2.6.6](https://arxiv.org/pdf/1708.04885#page=21). Extend coefficients to split all fibres. Equivalently one applies the usual functor to every algebraic representation of $H$ and chooses a tensor trivialization. This commutes with the eight displayed homomorphisms by precomposition. The monodromy operator is zero.

The finite quotient $\Omega\times C_2$ is abelian and retains its original Weil action (finite representations become trivial upstairs, with their original descent). In the projection to $R\rtimes\Omega$, restriction to $W_M$ is trivial: on the faithful monomial representation it is the direct sum of the trivial Weil characters just computed. Here restriction uses the same crystalline comparison field and compatible embeddings; the descent and compensating Frobenius formula simply restricts to the smaller Weil group. Therefore the toral correction factors through $W_k/W_M=\Omega$. By the first equality in §1 a single $R$-conjugation kills it. After this common choice the eight Weil maps are exactly
$$
                  (\gamma,e)\longmapsto c(\gamma)n_\gamma z^e .
$$
This also proves the comparison at each $F_w$ over $k$ by restriction. The finite Weil image agrees with the finite Galois image by density. The odd-coefficient avatars have exactly this finite action at 2 by the same trivial smooth component. Thus the [refereed finite table](https://github.com/jawest/langlands-atg/blob/3b24677a07b82de09142203843926370e8ca3ce1/research/reductive-reciprocity/E8-OCTAGON-BASE-CHANGE-REFEREE.md) applies without any compatibility conjecture.

## 3. Why a single flag suffices

At a chosen dyadic place take the common finite comparison field $J F_w$ and fix one embedding into the coefficient closure. Take the crystalline fibre for its restriction to the maximal unramified subfield, and transport the Hodge filtration to this fibre by scalar extension along the chosen embedding. Use the Weil action on that same fibre. This describes the marked object before any trivialization; changing the trivialization acts on both entries together.

Over the comparison field the auxiliary map is toral. Its filtration splits in $R$: the coordinate lines are the conjugate crystalline characters. Choose a trivialization respecting this reduction. Any change by $R$ to remove the correction in §2 preserves this filtration. A different component of the auxiliary trivialization merely permutes the coordinates by $\Omega$. All eight homomorphisms have the **same** restriction $f$ to $R$, so their flags coincide in these coordinates.

At one embedding exactly the two opposite angular terms contribute, with opposite exponents and opposite cocharacters. Thus the Hodge cocharacter in $T$ is, up to sign, a nonzero multiple of a cyclic translate of $v$, just as in the [density calculation](FIELD-CUT-OCTAGON-GALOIS.md). It is regular: two distinct coordinates have distinct absolute values, and the largest exceeds the sum of the others. These tests exclude orthogonality to both the two-coordinate roots and the half-integral roots of $E_8$. Its filtration parabolic is consequently a Borel $B$ containing $T$. We need only this Borel, not a chosen splitting of the filtration.

Suppose the Weyl projection is full. A conjugator between marked partners must preserve $B$. Choose a Weil element projecting to $s=-1$. Both parameter values take $B$ to its opposite $B^-$, since their toral factors preserve both Borels. The conjugator must therefore also preserve $B^-$. As Borels are self-normalizing, it belongs to
$$
                         B\cap B^-=T .
$$
But toral conjugation would make the nonzero pair difference a coboundary on all of $\Omega$, impossible. With proper Weyl projection the difference already is a toral coboundary by the [proper-subgroup lemma](FIELD-CUT-OCTAGON-BASE-CHANGE.md#the-difference-dies-on-every-proper-subgroup); that conjugator preserves the flag as well.

Away from 2, whole local Galois restrictions within each pair are conjugate because the Weyl image is cyclic. Different exteriors remain distinct already at good Frobenius places. Finally $r>0$ is equivalent to some full dyadic Weyl projection. Together with the raw restriction test in the base-change note this proves the table.

**Scope.** This is a filtered local comparison for a particular torus-normalizer construction. It does not assert that a single Hodge flag reconstructs general potentially crystalline representations, or that ordinary unfiltered parameters should determine raw Galois restrictions.
