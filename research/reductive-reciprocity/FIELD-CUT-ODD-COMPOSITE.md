# Projective recovery in odd composite dimension

**Review draft.**

## 1. The first possible failure

For the projective unitary problem of [Odd prime referee][R], the first obstruction after nine has a very specific form. **In dimension 15 the fibre has exactly one or three classes, with an exact test on the starting section.** Three requires three lines and six planes. The planes split under a Sylow 3-subgroup into two triples which complex conjugation exchanges. The three triples must have three different stabilizers. There is also a normalizer test below.

This is a classification of the ambiguity given the section. I do not know whether three occurs under full regularity. I construct three actual Galois classes over $\mathbf Q(\sqrt{-3})/\mathbf Q$ with connected restriction multiplicity-free and the line weights distinct, but with repeated plane weights. I give a sufficient arithmetic input for a regular example and a necessary condition on the labelled projective weights. In particular a symmetry on the adjoint weights of the individual planes would give uniqueness. The determinant argument alone cannot supply that symmetry.

### Setting

Let $E/F$ be CM over totally real, $k=\overline{\mathbf Q}_\ell$, and $n$ odd. Consider continuous, finitely ramified sections of
$$
 \Gamma_F\longrightarrow \mathrm{PGL}_n(k)\rtimes\langle c\rangle
$$
meaning homomorphisms inducing the prescribed quadratic quotient, with outside action inverse transpose. Use finite coefficient extensions, reductive connected algebraic image on $\Gamma_E$ and conjugacy by the connected dual. The first section has Hodge–Tate matrix algebra at all labels over $\ell$, regular at one label in the sense that the projective cocharacter has distinct entries. Fix one common projection above each of almost all split places and measure
$$
                     f_n(g)=(\mathrm{tr}g)^n/\det(g).
$$
The conclusions hold also for full semisimple projective classes there. Nothing here identifies representations on entire decomposition groups from these measurements. No automorphic input is used.

Here is a weaker hypothesis useful below. Over a finite extension killing the components, require that the connected blocks in a linear realization of the inverse image be multiplicity-free, and that complex conjugation centralize the permutation image **on the lines**. These suffice in place of the Hodge–Tate conditions for the finite classification. In counting the fibre under these weaker hypotheses we retain the same continuity and reductivity conventions.

### Theorem

Write $P$ for the faithful permutation image of $\Gamma_E$ on connected irreducible blocks, $j$ for the permutation induced by a real complex conjugation with dualization, and $U$ for a Sylow $p$-subgroup of $P$, $p$ odd. The discrepancy on $\Gamma_E$ described below has order dividing $n$.

1. Its $p$-part vanishes if $n<5p$. More generally it vanishes if $U$ fixes a block, if the lines detect $U$ faithfully, or if, apart from lines, there is just one $U$-orbit of length $p$ and no other nonlinear blocks.
2. For $n=5p$ the possible $p$-parts form a group of order one or $p$. The order is $p$ exactly under the following tests.
   * There are three $U$-orbits of size $p$ with block dimensions $1,2,2$. The group $U$ is elementary abelian of rank two with three distinct point stabilizers $H_0,H_+,H_-$, indexed by these orbits.
   * For $a\in N_P(U)$ let $r(a)$ be its conjugation scalar on $U/H_0$ over $\mathbf F_p$, and $s(a)=1$ or $-1$ according as it preserves or exchanges the plane orbits. Require $r(a)=s(a)$ for every such $a$.
   * Adjust $j$ on the left by an element of $P$ acting trivially on the lines so that $j'$ normalizes $U$. Require $j'$ to exchange the two plane orbits. The adjustment exists and under the preceding test the answer is independent of it.
3. For $n=15$ these are all tests, with $p=3$. In this case $U$ in the exceptional configuration is normal and one can use $j$ directly. Every surviving class is attained by a section with the same projective conjugacy class **on each element** of $\Gamma_E$ as the original. Different classes remain different on $\Gamma_E$. In particular strengthening the measurements to full split classes gives exactly the same fibre.

The boundary in part 2 is primary. For example in dimension 35 the assertion at $p=7$ does not settle the 5-part. For $n=25$ it gives the entire test.

## 2. Reduction to a finite group

Here are details to make clear the role of the invariant and of the field. Take the joint Zariski closure over $E$ in the product of projective groups, pull back to the two general linear groups and let $H$ be the identity component. Its two projections are reductive and its unipotent radical is trivial by projection. Denote the tautological representations by $r_1,r_2$. For the difference $\Delta$ of the two invariants, Chebotarev gives
$$
                  \Delta(g)\Delta(g^{-1})=0.
$$
Indeed the two primes over a split place are related by inverse transpose up to conjugacy, and primes over inert places have density zero upstairs. A violation on the Galois group gives a positive-density open conjugacy condition by continuity and finite quotients. The identity extends to the algebraic group. Each connected coset is irreducible, so one factor vanishes identically there.

On $H$ inversion is onto. The ratio of the two torus trace polynomials has $n$th power a monomial, hence is a monomial by unique factorization and evaluation at 1. It is Weyl invariant and extends to a character of $H$ since it kills coroot tori. Character theory aligns the two representations on $H$ up to that character. The connected blocks $V_i$ of the first projection, with dimensions $d_i$, are unchanged by this joint construction. They are pairwise inequivalent under regularity, since their commutant embeds after Hodge–Tate comparison into the commutative degree-zero algebra at the regular label. The centralizer in the projective group is
$$
         D=B/k^\times,\qquad B=(k^\times)^I,\qquad I=\{i\}.
$$
Indeed a translating character preserving a finite weight set in a torsion-free lattice is trivial, and Schur's lemma applies.

After alignment the discrepancy is a cocycle in $D$ constant on connected cosets. Write $b_i(g)$ for coordinates of any lift. It satisfies
$$
             b_i(g)=b_h(g)\quad\text{if }gi=i,\ gh=h.             \tag{1}
$$
To see this, the first trace on $gH$ is the sum over fixed blocks of the functions $\mathrm{tr}(r_1(g)_i r_1(t)_i)$, $t\in H$. They are linearly independent by trace duality since the span of $r_1(H)$ is the product of the block matrix algebras. The second trace after removing the connected character multiplies these functions by $b_i$. Equality of the invariants makes the two sums proportional when nonzero, since the ratio has constant $n$th power. The inverse alternative gives the same result by reciprocation on fixed blocks. This proves (1), including triviality in $D$ on the permutation kernel. We obtain $\alpha\in H^1(P,D)$.

On a subgroup fixing a block, normalize its coordinate to one. This gives a genuine $B$-cocycle with each point stabilizer trivial in its coordinate by (1). It is a coboundary. Indeed on each orbit put $t_{gi}=b(g)_{gi}$ starting from one base point $i$. The stabilizer condition makes this well-defined and $b(g)_h=t_h/t_{g^{-1}h}$. Transfer from each point stabilizer now shows that each orbit size kills $\alpha$, hence $n\alpha=0$ by weighting by $d_i$. Restriction detects the $p$-part on a Sylow subgroup by the same restriction-corestriction identity.

In fact (1) is equivalent for these cocycles to vanishing on all cyclic subgroups. For a cyclic $p$-group rescale a generator lift in $B$ to have norm one, possible since the norm is scalar. The stabilizer characters of this genuine cocycle agree on intersections by (1). The stabilizers are nested, so extend the largest stabilizer's character to the group and divide it out. The orbit calculation applies. For a general cyclic subgroup use its Sylows and transfer. Conversely a coboundary on a cyclic group gives (1). Write $A(P)$ for this kernel of all cyclic restrictions. Twisting by such a cocycle conjugates each element separately by a block scalar.

### The outside condition

Use $j$ acting on $D$ by permutation alone and on $P$ by conjugation. The actual action on scalars includes inversion. The two outside operators have the same permutation, since their ratio centralizes the aligned connected image. This follows also by acting by conjugated transpose on the primitive central projectors of the connected matrix algebra. The crossed identity thus requires
$$
                             j_*\alpha=-\alpha.                    \tag{2}
$$
It suffices. For any odd-order class satisfying (2), form a cocycle representative $z$ and use additive notation. If $\tau$ is the actual involution on cochains, replace $z$ by $m(z+\tau z)$ with $2m\equiv1$ modulo the class order. This invariant representative extends by zero on the outside generator of $\Gamma_F=\Gamma_E\rtimes\langle c_0\rangle$. Twisting the starting section preserves the restriction on a finite-index subgroup, so preserves the connected and Hodge–Tate hypotheses.

There is no extra outside multiplicity. Once the inside is aligned the residual group is $D^P$. Sending an invariant lift $t$ modulo scalars to $p\mapsto p(t)/t$ has kernel $B^P/k^\times$ and image killed by $n$ by weighted determinant. The finite odd quotient has zero first cohomology for an involution. In the kernel the action is inversion with permutation of orbits. An orbit is fixed since the total dimension is odd. The cocycle relation on lifted orbit coordinates therefore says $t_i=t_{ji}$, as the common ratio is one. Solve $t_i=u_i u_{ji}$ by square roots on fixed coordinates and one free choice per exchanged pair. Thus the fibre based at the starting section is parametrized by $A(P)^{j_*=-1}$.

## 3. A partial use of CM arithmetic

Take a finite Galois field $N/\mathbf Q$ containing $E$ killing components over $E$. It need not be CM. On $\Gamma_N$ each
$$
 \omega_i=\det\mathrm{Hom}(V,V_i)=\det(r_i)^n/\det(r)^{d_i}
$$
is an honest character independent of the representative $r$ of the first projective map. This Hom space is a summand of the matrix algebra. The projectors have degree zero. Its determinant has weight $n\sum_{a\in i}w_a-d_i\sum_a w_a$ in any common translation of the labelled weights.

By [Patrikis, Theorem 2.3.13 and proof][HT], the Hodge–Tate character is locally algebraic and its weights give a monomial trivial on finite-index global units. Apply each automorphism of $N$ to this equality before taking absolute logarithms. Dirichlet's theorem implies $m(\tau)+m(c'\tau)$ is constant in the embedding $\tau$ for every complex conjugation $c'$, with the same constant by summation. See also [Lemma 2.3.4][W]. Thus products of conjugations preserve the weights, on the right as well since the subgroup they generate is normal. For $g\in\Gamma_E$, the commutator $[c_0,g]$ is such a product. Conjugation transports $\omega_i$ to the corresponding permuted character. Hence the commutator preserves block means at every label. It fixes each line by regularity at one. This proves that $j$ centralizes the image on the lines even if no plane means are separated.

Let $K$ be the kernel on lines. Both $U$ and $jUj^{-1}$ are Sylows of $KU$ because their images modulo $K$ agree. Sylow conjugacy there, writing a conjugator as $uk$ with $u\in U,k\in K$, gives $j'=kj$ normalizing $U$. Inner actions of $P$ act trivially on $H^1(P,D)$, so (2) still holds on restriction with $j'$. If $U$ acts faithfully on the lines, $j'$ centralizes $U$. A permutation $a$ centralizing $U$ acts trivially on $A(U)$. Indeed for arbitrary lifts $b(g)$, $a b(g)/b(g)$ is a genuine $B$-cocycle since scalar defects cancel. Its stabilizer coordinates are one by (1). Apply the orbit calculation. Consequently the restricted class is its own negative and vanishes for odd $p$.

## 4. The bound and its equality case

Suppose $U$ has no fixed block. Each orbit costs $p^a d$ dimensions, $a\ge1$. If the only nonlinear orbit has length $p$, the projection on it is cyclic of order $p$. Either the lines detect $U$ or the kernel on lines contains that whole rotation factor. In the latter case $U$ is the direct product of the rotation and its action on the lines, acting disjointly. A generator of the rotation has discrepancy trivial on the lines after normalization there, and its norm on the moving orbit is one by its order and the fixed coordinates. Kill it by a coboundary supported on that orbit. The other factor fixes that orbit pointwise and its discrepancy can be killed by a coboundary supported on the lines by the fixed-block proof. If there are no lines the cyclic case suffices.

For $n\le5p$, no nonlinear orbit can have length $p^2$ or more. If there are two nonlinear orbits and no lines, their dimensions are at least two and sum to at most five. The group embeds as a subdirect product of two cyclic rotations of order $p$. It is cyclic or the full product, settled by the same disjoint argument. Three nonlinear orbits cost at least $6p$. The only remaining case has one orbit of lines and two of planes, each of length $p$, at $n=5p$. This includes the analysis of nine lines and three planes at $p=3$ since the preceding one-nonlinear-orbit proof allowed arbitrary action on lines.

Here $U$ embeds in three cyclic rotations. A repeated kernel reduces to at most two independent rotations on disjoint unions of orbits. Rank three gives the full product and the same proof generator by generator, normalizing each generator on its fixed complement. Thus only the rank-two configuration with distinct kernels remains.

### The one-dimensional obstruction

View $U$ as $\mathbf F_p^2$. Every class in $A(U)$ lifts to a genuine $B$-cocycle. Indeed the lifts $(b(g),g)$ in $B\rtimes U$ commute up to scalar. If $g$ fixes $i$, comparing products with the lift of $h$ at $i$ gives commutator one by (1), since $h^{-1}i$ is also fixed by $g$. Two independent such $g$ generate $U$. Rescale their lifts to have order $p$, giving a splitting. The genuine cocycles modulo coboundaries are exactly the stabilizer characters on the three orbits. For surjectivity extend each point character to a character of $U$ constant across that orbit. Injectivity is the orbit calculation. Any such triple satisfies (1) since a nonzero element fixes at most one orbit, and differing lifts change the triple by a common character. Hence after identifying $\mu_p$ with $\mathbf F_p$,
$$
             A(U)=\left(\bigoplus_{i=0,+,-} H_i^*\right)/U^*
                  \simeq \mathbf F_p .
$$
Choose coordinates with $H_0=\{x=0\}$ and $H_\pm=\{y=\pm x\}$. Evaluate characters on $(0,1),(1,1),(1,-1)$ respectively. The quotient functional is
$$
                     b_+-b_- - 2b_0.
$$
An automorphism preserving the first line and the unordered pair of the others is $(x,y)\mapsto(rx,sr y)$, $s=\pm1$, by taking the sum and difference of the two slope vectors. Its action on the quotient is $s/r$ by pullback along its inverse and permutation. Translations within orbits have no effect. This proves the normalizer test and, since $r(j')=1$, the exchange test.

For clarity, every invariant class here does extend to $P$. Corestrict to $P$ and restrict back to $U$. In the double-coset formula all proper intersections are cyclic or trivial, so their terms vanish. The others sum to $[N_P(U):U]$ times the class, an invertible factor modulo $p$. Corestriction lands in $A(P)$ by the same formula restricting to any cyclic group. These are the ordinary Mackey identities for group cohomology with the given permutation quotient module, obtainable by grouping the cosets in the transfer sum by subgroup orbits. Restriction is injective on the $p$-part, so the outside test suffices globally. Two adjustments differ on the left by a normalizer element with $r=1$, which must have $s=1$ once the normalizer test passes.

### Why the Sylow subgroup is normal at 15

The projection of $U$ on the six planes contains the two independent individual 3-cycles. In $P$ generate a normal subgroup by all conjugates of lifts in $U$ of these two cycles. Its image on the lines lies in $A_3$ and is abelian. If any translate mixes the plane triples, the supports of the resulting 3-cycles form one connected hypergraph on six letters. They then generate $A_6$. Indeed cycles on two triples sharing two letters generate $A_4$ on the union. With one shared letter conjugate one cycle by the other to get a two-letter overlap, then adjoin the remaining letter. More generally an alternating group on at least three letters grows by one on adjoining a cycle meeting it in two letters, by conjugation and inversion. This proves the assertion by growing a connected union.

The commutator subgroup would then project onto the perfect $A_6$ while fixing the lines. Its order would be divisible by nine, whereas $U$ meets the kernel on lines in order three. Thus the triples are preserved as a pair. Now $P$ lies in $S_3\times(S_3\wr S_2)$ whose normal 3-subgroup of independent rotations has index a power of two. Its intersection with $P$ is $U$. Finally $5$ contributes nothing at 15 by the strict bound. This completes the theorem.

## 5. A sharp CM example with a deliberate regularity failure

Here the three classes are actual continuous Galois sections. Set
$$
 F=\mathbf Q,\quad E=\mathbf Q(\zeta_3),\quad
 L=E\mathbf Q(\zeta_7)^+,\quad N=L(\sqrt[3]2).
$$
The real cyclic cubic and the splitting field of $X^3-2$ are disjoint since $S_3$ has no cyclic cubic quotient. Thus $\mathrm{Gal}(N/E)=U$ has coordinates $(x,y)$ from the real cubic and the radical respectively. Real conjugation acts by $(x,-y)$. Let $M=N^{H_+}$, so $M^c=N^{H_-}$. Take $\ell=5$.

Choose on the CM field $L$ an algebraic character $\eta$ with distinct infinity exponents on the three embeddings over one embedding of $E$ and opposite exponents at their conjugates. For example start with $1,2,4$ and their negatives and multiply by the number of roots of unity of $L$. The monomial is then trivial on units since $u/\bar u$ is a root of unity. Define a character on principal ideals by this monomial and extend over the finite class group by extracting roots in $\overline{\mathbf Q}^\times$. With the corresponding infinity factor this gives a Hecke character. Use the $\ell$-adic avatar $\chi$ of $\eta/\eta^c$, so $\chi^c=\chi^{-1}$ exactly and the three weights remain distinct. The induction $W=\mathrm{Ind}_{\Gamma_L}^{\Gamma_E}\chi$ has a symmetric conjugate-dual pairing. In a coset basis pair each coset with its $c$-translate using the line pairing. This is well-defined since $\chi^c\chi=1$, and symmetric since $c^2=1$.

The prime 43 splits completely in $N$ since $43\equiv1\bmod21$ and $2^{14}\equiv1\bmod43$. Choose one prime $\mathfrak q$ over it in $M$. By CRT choose $a\in\mathcal O_M$ congruent to 1 there and 0 at all other primes over 43. Use an elliptic curve $A/M$ with $j$-invariant $a/43$, for instance
$$
 Y^2=X^3+3tX+2t,\qquad t=j/(1728-j).
$$
The negative valuation excludes CM by integrality of singular moduli. By [Serre's open image theorem, or Lombardo's explicit bound][S] the Tate representation $R=V_5(A)$ stays irreducible on every finite extension. It has infinite inertia at $\mathfrak q$ and finite inertia at all other primes over 43 by the potential good reduction criterion and Tate uniformization (see Silverman, *The Arithmetic of Elliptic Curves*, VII §5, and *Advanced Topics in the Arithmetic of Elliptic Curves*, Chapter V, and the Néron–Ogg–Shafarevich criterion). The six transports over $N$ indexed by embeddings of $M$ have disjoint nonempty sets of primes over 43 with infinite inertia. Indeed at a completely split prime these sets are the six fibres of restriction, indexed by cosets of $\mathrm{Gal}(N/M)$ via a chosen prime of $N$. Duality does not change the test. Thus they are pairwise inequivalent even on every further finite extension.

Put $V=\mathrm{Ind}_{\Gamma_M}^{\Gamma_E}R$ and take
$$
                  W\oplus V\oplus (V^c)^\vee .
$$
The last two summands have the symmetric exchange pairing. Together the pairings extend the projectivization to the outside generator by the pairing matrix in inverse-transpose coordinates (equivalently its inverse according to the direction of the pairing). In bases with the form standard, $r(cgc^{-1})=r(g)^{-t}$. The connected restriction is semisimple and multiplicity-free by the preceding tests, and its block action is exactly $U$. The line action commutes with $c$. This verifies the weaker hypotheses.

For each $a_0\in\mathbf F_3$ twist the three displayed summands respectively by
$$
                1,\quad\zeta_3^{a_0 x},\quad\zeta_3^{-a_0 x}.
$$
These twists preserve the pairing. Their obstruction values are $2a_0$ modulo three, all different. For an independent check, a nonzero translation fixes at most one triple. Divide by that triple's scalar if present. On every moving cycle the remaining scalar has cube one and can be removed by successive diagonal ratios, independent of the inside matrices. On the identity permutation all twists agree. Thus the inside maps are elementwise projectively conjugate. The calculation in §4 gives exact exhaustion. The three conjugates of the elliptic representation have the same two weights at each label, so this example fails regularity.

## 6. What a regular example would require

In the exceptional case $j'$ exchanges the two plane orbits and acts by $(x,-y)$ on $U$. Since $j'$ differs from $j$ by an element of the kernel on lines, at 15 we can take $j'=j$. The commutators $[j,U]$ give the vertical translations, transitive on each plane triple. Thus the three planes within each triple have equal means at every label by §3. At the regular label their three absolute weight gaps must be pairwise distinct, since equal means and equal gaps give identical pairs.

This yields a concrete sufficient condition for **uniqueness** at 15. On a normal field killing components, suppose for every plane the Hodge–Tate multisets of its trace-zero endomorphism representation at $\tau$ and $\tau c'$ coincide for every complex conjugation $c'$ of that field. Those multisets are $\{0,\pm\delta\}$ with $\delta$ the gap. Products of conjugations then preserve gaps as well as means, a contradiction. This holds for planes coming from elliptic curves up to character twist. It would also follow from pure Hodge realizations giving that symmetry for every conjugate pair after every change of complex embedding, with comparison to the indicated labelled weights. It is an additional input. Determinants of the trace-zero endomorphisms have weight zero regardless of gap. Compare [Calegari][C] on the more restricted nonparallel-weight problem over imaginary quadratic fields. Here $M$ is a non-CM sextic, and no ordinary or residual-image hypotheses were imposed.

Conversely in the same explicit field diagram replace $R$ by a finitely ramified everywhere-above-$\ell$ Hodge–Tate two-dimensional representation of $\Gamma_M$, absolutely irreducible after every finite extension, with nonzero pairwise distinct absolute gaps among the three embeddings over the chosen embedding of $E$, and likewise over its conjugate. Then the construction gives a **regular** counterexample after a character twist. Indeed the determinants have constant weights within each triple by the unit argument on $N$. Hence each triple is internally regular. To separate the two triples one needs care. A character from $E$ of opposite weights shifts $V$ and $(V^c)^\vee$ in the **same** direction. Instead use a cyclotomic power on $R$, which shifts them oppositely. Only finitely many powers give any collision between the triples or with the three lines at the chosen label. The dual pair remains symmetric, and regularity ensures multiplicity-freeness. This is a sufficient input, not an assertion that such a representation exists. The weaker example shows exactly why replacing regularity by multiplicity-free connected restriction plus distinct line weights cannot prove recovery.

## 7. Reproducible finite controls

The following Python checks the quotient functional, the exchange of the kernels and the twisting example. The outputs are $(3,3),(5,5),(7,7),(11,11)$. The first column is the prime and the second is the order of the quotient. The tests are independent of the existence of a regular arithmetic example.

~~~python
from itertools import product
for p in (3,5,7,11):
    V=list(product(range(p),repeat=2))
    def fixed(x,y):
        return [i for i,t in enumerate((x,y-x,y+x)) if t%p==0]
    def b(x):
        return (0,x%p,(-x)%p)
    for x,y in V:
        assert len({b(x)[i] for i in fixed(x,y)})<=1
        assert sum((b(x)[0],2*b(x)[1],2*b(x)[2]))%p==0
        assert { (0,2,1)[i] for i in fixed(x,y)}==set(fixed(x,-y))
    linear={(v,(u+v)%p,(u-v)%p) for u,v in V}
    assert len(linear)==p**2 and b(1) not in linear
    assert all((a,b1,b2) in linear or (b1-b2-2*a)%p
               for a,b1,b2 in product(range(p),repeat=3))
    print(p,p**3//len(linear))
assert pow(2,14,43)==1 and 43%21==1
~~~

### References

* [Odd prime referee][R], §§2–7, for the starting problem, connected comparison and rank-nine boundary.
* [Patrikis, *Variations on a theorem of Tate*][HT], §2.3, especially [Lemma 2.3.4][W] and Theorem 2.3.13 with proof.
* [Lombardo, *Bounds for Serre's open image theorem for elliptic curves over number fields*][S].
* [Calegari, *Even Galois representations and the Fontaine–Mazur conjecture*][C], for comparison only.

[R]: https://github.com/jawest/langlands-atg/blob/32377f6bbeb214351ed771e1e2d8a46700644601/research/reductive-reciprocity/FIELD-CUT-ODD-PRIME-REFEREE.md
[HT]: https://arxiv.org/pdf/1207.6724#page=34
[W]: https://arxiv.org/pdf/1207.6724#page=30
[S]: https://arxiv.org/abs/1403.3813
[C]: https://arxiv.org/abs/0907.3427
