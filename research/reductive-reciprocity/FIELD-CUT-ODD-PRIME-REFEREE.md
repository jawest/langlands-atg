# One split invariant in odd prime rank and the first composite case

**Referee decision.** I find the odd-prime theorem of [Free determinant and projective recovery][D] correct, including disconnected monodromy. The scalar comparison on a coset really does require a fixed block to recover a nonzero trace function. The proof uses it exactly there. The even-dimensional counterexamples survive the arithmetic checks. I obtain two strengthenings.

* It suffices to compare $(\mathrm{tr}g)^n/\det g$ at **one** prime above each of almost all split places, chosen in common for the two sections. The choice may vary from place to place.
* Rank **nine** also satisfies recovery for regular projective Hodge–Tate sections. More generally in every odd dimension there is recovery for toral connected monodromy, or when equal-dimensional connected blocks have pairwise distinct average weights at one label. The reason is a constraint on block permutations coming from global units. A nine-letter example below shows why a purely formal involution argument would miss it.

No spectral classification, global linear lifting assumption or arithmetic tensor curve manuscript is used.

## 1. Scope and precise hypotheses

Let $E/F$ be a CM quadratic pair over a totally real field and let $k=\overline{\mathbf Q}_\ell$. Use the special unitary dual in the coordinates $\mathrm{PGL}_n(k)\rtimes\mathrm{Gal}(E/F)$ with outside action inverse transpose. For the pinned action $\mathrm{Int}(J)\iota$ use $(J,c)$ as the outside generator in inverse-transpose coordinates, since $JJ^{-t}$ is scalar. This choice does not fix an upstairs determinant, polarization multiplier or inner-form enhancement.

Consider two continuous sections of $\Gamma_F$ over the quadratic quotient, defined over finite coefficient extensions, finitely ramified, with reductive identity components of their algebraic images on $\Gamma_E$. Compare them up to one conjugation by the connected dual. Write
$$
                  f_n([g])=\frac{(\mathrm{tr}g)^n}{\det g}.
$$
This is regular on $\mathrm{PGL}_n$ and sees only the semisimple part. Assume equality of $f_n$ on one common projection at almost all split places of $F$. Equality of full projective semisimple classes is more than sufficient.

For the prime assertion it suffices that one section has a regular labelled Hodge–Tate grading at one label. This means its matrix algebra under conjugation has grading given by a diagonal cocharacter with distinct entries modulo translation. For the new CM argument assume additionally that the matrix algebra of that section is Hodge–Tate at **all** coefficient places and labels. Only one label has to be regular. In particular the conclusion holds under the usual regular de Rham hypotheses. The additional arithmetic hypothesis can be weakened to algebraicity of the normalized determinant characters used below. I do not infer it merely from one isolated labelled grading. The conclusions concern sections and do not count automorphic lifts.

## 2. Audit of the invariant and the connected comparison

Let $J_0$ be the joint Zariski closure of the restrictions in $\mathrm{PGL}_n^2$, and $J$ its full inverse image in $\mathrm{GL}_n^2$. Write $H=J^\circ$ and $r,s$ for the two honest representations of $J$. The scalar kernel is a connected two-torus, so the component quotients agree. The connected projections are reductive by hypothesis and central extension. The unipotent radical of $H$ projects trivially in both projections and is therefore trivial.

**One projection.** Put $\Delta(g)=f_n(r(g))-f_n(s(g))$. Over a split prime the two Frobenius projections of either section are related by inverse transpose up to conjugacy. Consequently
$$
                        \Delta(g)\Delta(g^{-1})=0                 \tag{1}
$$
at both primes upstairs even when just one was measured. Primes of $E$ over inert primes of $F$ contribute a convergent sum of inverse norms and have density zero. Chebotarev on finite quotients and continuity give (1) on $\Gamma_E$, then on $J$ by Zariski closure. More explicitly, any failure gives a nonempty conjugacy-stable open set containing a finite-quotient conjugacy condition of positive density. Each coset of $H$ is irreducible. Thus either the direct or the inverse equality holds identically there. This step does not assert that $f_n$ is invariant under inversion.

On $H$ itself inversion is onto, so the direct equality holds. On a maximal torus let $U,V$ be the trace Laurent polynomials of $r,s$. They are nonzero at the identity. Then $(V/U)^n=\det s/\det r$ is a Laurent monomial. Unique factorization makes $V/U$ a monomial times a constant, with constant one. The monomial is Weyl invariant, hence annihilates the coroot tori and extends to a character $\lambda$ of $H$. Equality of characters and reductivity now give an alignment
$$
                         s(h)=\lambda(h)r(h)\qquad(h\in H).
$$
No labelled ordering of a Frobenius eigenbasis is being transported here.

Write $r|_H=\bigoplus_{i\in I}V_i$ with dimensions $d_i$. There are no repeats. Indeed after passage to the finite extension killing components, every element of the commutant is Galois invariant in the matrix algebra. Under Hodge–Tate comparison at the chosen regular label it belongs to the commutative degree-zero algebra. A repeated irreducible would put a noncommutative matrix algebra there. Labelled weights persist under finite extension, as in [Patrikis §2.2.2][HT]. Equivalently one could assume multiplicity-freeness directly in the group argument.

The projective centralizer of the connected image is exactly
$$
                D=B/k^\times,\qquad B=(k^\times)^I
$$
with diagonal denominator. Indeed projective centralization induces a translating character of $H$ preserving its finite weight list. Such a translation in a torsion-free lattice is zero. Apply Schur. The two maps therefore differ on components by a cocycle in $D$, with the permutation action on the blocks. Concretely it is $[s(g)r(g)^{-1}]$ and is unchanged on $gH$.

## 3. The fixed-block constraint and the prime argument

For a representative $g$ choose block scalars $b_i(g)$ of the discrepancy. On $gH$ divide the second trace by $\lambda(h)$. The resulting two functions are
$$
          \sum_{gi=i} L_i(h),\qquad \sum_{gi=i}b_i(g)L_i(h),
 \qquad L_i(h)=\mathrm{tr}(r(g)|_{V_i}r(h)|_{V_i}).
$$
The $L_i$ for fixed blocks are independent and nonzero. The linear span of $r(H)$ is a finite-dimensional algebra acting faithfully and semisimply, so is the product of the full matrix algebras on the distinct simple blocks. Testing one factor at a time proves the assertion by trace duality. If there is a fixed block, the direct equality of invariants makes the $n$th powers of the two sums proportional with factor $\prod_i b_i^{d_i}$. The functions have constant ratio by irreducibility. Thus
$$
        b_i(g)=b_j(g)\quad\text{whenever }gi=i,\ gj=j.             \tag{2}
$$
In the inverse alternative of (1), apply the direct argument on $g^{-1}H$. Its discrepancy on the fixed letters is the reciprocal up to common scalar. This gives (2) on $gH$ as well. With no fixed blocks both sums vanish, and nothing here determines the scalars on the moving cycles.

In particular the cocycle vanishes on the kernel of the block action. Let $P$ be the **faithful** permutation image, and $\alpha\in H^1(P,D)$ the resulting discrepancy. Its vanishing is equivalent to conjugacy on $\Gamma_E$, since any further conjugator must centralize the connected image. The following details are worth retaining from [D §1][D].

1. On a subgroup fixing $i_0$ normalize the $i_0$ entry to one throughout. This gives a genuine $B$-cocycle, trivial at each stabilizer in its own coordinate by (2). It is a coboundary. On each orbit choose $i$ and set $t_{gi}=b(g)_{gi}$. Triviality on the stabilizer makes this well defined and $b(g)_j=t_j/t_{g^{-1}j}$.
2. On a cyclic $p$-group lift one generator to $B$ and rescale to make its full norm one, possible because the norm was scalar. The resulting cocycle's stabilizer characters agree on overlaps by (2). These stabilizers are nested. Extend the character of a largest one to the cyclic group and divide it out. The preceding orbit calculation applies. Nestedness should not be assumed for a general cyclic group of mixed order.
3. Restriction followed by corestriction on first cohomology multiplies by the index, with no need for a trivial action. Thus every point-orbit size kills $\alpha$, and so does $n=\sum_i d_i$. A Sylow subgroup at a prime not dividing $n$ fixes a block by orbit sizes. For prime dimension $p$ a Sylow $p$-subgroup without fixed letters requires precisely $p$ one-dimensional letters. Its faithful permutation action then has order $p$. This verifies the prime argument, including $p=5$, without any irreducibility assumption on the connected component.

The exact fallback in [D] also holds. The scalar defect of lifts to $B$ must first vanish in $H^2(P,k^\times)$. After a correction the stabilizer characters of a genuine lift must be restrictions of one character of $P$. Dividing by that character and using the explicit orbit calculation proves sufficiency.

## 4. The effect of complex conjugation

Choose a real complex conjugation $c_0\in\Gamma_F$. It permutes the connected blocks with dualization. Write $j$ for the resulting permutation. To see this without lifting the global section, let the outside operator act on the matrix algebra by inverse transpose on the group, hence by a conjugated transpose anti-automorphism on matrices. It preserves the algebra of the connected image and sends its primitive central projectors to one another. In particular $j$ preserves block dimensions, normalizes $P$, and acts on block scalars by permutation **and inversion**. The two outside operators have the same permutation since their ratio centralizes the aligned connected image. Write $J_b$ for the permutation action alone on $B$ or $D$.

**Commuting permutation lemma.** If $j$ centralizes $P$, then $2\alpha=0$. This improves the sufficient condition that $j$ fix every block individually.

Indeed let $z$ denote the discrepancy cocycle on $\Gamma_E$ and let $u\in D$ be the outside discrepancy. For $g$ with permutation $p$, the crossed law gives
$$
         z(c_0gc_0^{-1})=u\,(J_b z(g))^{-1}\,(jpj^{-1})(u^{-1}).
$$
When $j$ centralizes $P$, descent makes the left side $z(g)$, so $\alpha=-J_b\alpha$. On the other hand choose arbitrary lifts $b(p)$ of $z(p)$ to $B$. The ratio $J_b b(p)/b(p)$ is a genuine $B$-cocycle because the scalar defects cancel and the actions commute. At any fixed letter $i$ its coordinate is one by (2), since $j^{-1}i$ is fixed by the same $p$. The orbit calculation proves $J_b\alpha=\alpha$. For odd $n$ the claim follows from $n\alpha=0$.

**From the restriction to the section.** Once aligned on $\Gamma_E$, the outside discrepancy belongs to $C=D^P$ and is a cocycle for the outside involution. Its class is precisely the remaining obstruction. For a lift $t$ of an invariant tuple the scalar ratios $p(t)/t$ form a character of $P$ killed by $n$ by taking weighted determinants. The kernel of this character map is the connected orbit-scalar torus $B^P/k^\times$. Thus $C/C^\circ$ has odd order for odd $n$ and has zero first cohomology for the involution. After correcting there, lift the remaining cocycle to orbit scalars $t$. If $\sigma$ is the outside permutation of orbits, then $t_i/t_{\sigma i}$ is constant, necessarily one because odd total dimension forces a fixed orbit. Solve $t_i=u_i u_{\sigma i}$ by square roots on fixed orbits and arbitrary one-sided choices on exchanged pairs. This kills the cocycle. The argument works whether or not $j$ centralizes $P$.

## 5. Why arithmetic forces commutation in the toral case

Let $N/\mathbf Q$ be finite Galois containing $E$ and killing the component action and the components of the joint closure over $E$. It need not be CM. On $\Gamma_N$ form the characters
$$
         \omega_i=\frac{\det(r_i)^n}{\det(r)^{d_i}}
                  =\det\mathrm{Hom}(V,V_i),
         \qquad V=\bigoplus_i V_i.                              \tag{3}
$$
Here $r_i$ means a block of any matrix representative of the first projective map. The expression is independent of the representative. The underlying Hom space is the subspace of the matrix algebra with image in $V_i$, stable under conjugation by $\Gamma_N$. Thus $\omega_i$ is an actual rank-one Galois character with all labelled weights integral. The invariant block projectors have degree zero and split the grading. If $w_{i,h}$ are representatives of the projective weights on block $i$ at a label, its weight for (3) is
$$
             m_i=n\sum_h w_{i,h}-d_i\sum_{j,h}w_{j,h}.
$$
This is intrinsic and for equal block sizes it distinguishes distinct block means. In particular it distinguishes all one-dimensional blocks at a regular label.

Here we need a **global arithmetic** constraint. An everywhere Hodge–Tate rank-one character at the places above $\ell$ is locally algebraic and comes from an algebraic Hecke character. See [Patrikis, Theorem 2.3.13 and its proof][GL1], where the Hodge–Tate step is explicit, and [Lemma 2.3.4][WA]. For completeness the part of the unit argument needed here is short. Write $m(\tau)$ for the labelled exponents of such a line on $N$, identifying labels with complex embeddings via a comparison. A common switch of weight sign does not affect the argument. On finite-index units the algebraic monomial $\prod_\tau\tau(e)^{m(\tau)}$ equals one. Apply all automorphisms of the normal field before taking absolute logarithms. Dirichlet's unit theorem makes
$$
                    m(\tau)+m(j'\tau)
$$
constant in $\tau$ for every complex conjugation $j'$ of $N$, with the same constant for all $j'$ by summation. Here embeddings are identified with $\mathrm{Gal}(N/\mathbf Q)$ by choosing an inclusion. Consequently the weights are invariant under products of conjugations, also acting on the **right**, since their generated subgroup is normal.

For $g\in\Gamma_E$, put $h=c_0gc_0^{-1}g^{-1}\in\Gamma_E$. On $N$ it is a product of conjugations. Therefore the weights of every $\omega_i$ are unchanged by transporting the label by $h$. But conjugating $\Gamma_N$ by $h$ transports (3) to the corresponding permuted block character, since the ambient projective representation implements this conjugation. More explicitly $\omega_i(hxh^{-1})=\omega_{p(h)^{-1}i}(x)$ for $x\in\Gamma_N$. At a label distinguishing equal-dimensional block means we conclude $p(h)=1$. This is exactly $jp(g)j^{-1}=p(g)$.

Thus §4 proves odd-dimensional recovery whenever the equal-dimensional block means are distinguished. It suffices even that each pair be distinguished at some label, possibly depending on the pair. For a connected torus with regular labelled weights all blocks are lines. This settles that case in every odd dimension. In the non-toral case distinct individual weights need not imply distinct block averages, for instance the sets $\{0,3\}$ and $\{1,2\}$. The argument does not assume such an implication.

## 6. Rank nine, without a block-mean condition

Only the 3-primary obstruction can survive since $9\alpha=0$. Restrict to a Sylow 3-subgroup $U$ of $P$. If it has a fixed block, §3 applies. Otherwise its orbits have lengths three or nine.

* An orbit of nine forces nine lines. More generally if every block is a line, the arithmetic argument of §5 applies, including when $U$ has several orbits.
* In the remaining cases the sum of the common block dimensions over the three-letter orbits equals three. A single orbit of dimension-three blocks has cyclic faithful image. The only other possibility is one orbit of lines and one orbit of planes.
* In that last case $U$ embeds faithfully in $C_3\times C_3$ by the two permutation actions. A cyclic image is already settled. In the full product take generators $x,y$ rotating one triple each. Normalize a lift of $z(x)$ to be one on the fixed triple by (2). The product on the moving triple must be one since $x^3=1$ projectively and the scalar norm is one on the fixed letters. It is a diagonal coboundary supported on that moving triple, by solving three successive ratios. Do the same for $y$ on the other triple. The two corrections commute and do not disturb each other. They kill both generators. This does not require the two chosen lifts to constitute a linear representation of $U$.

Corestriction now kills $\alpha$ by an index prime to three whenever the Sylow argument was used, hence $\alpha=0$. The outside step finishes. This proves the asserted rank-nine extension. The only part requiring the additional global rank-one input is the all-lines case.

## 7. A rank-nine falsifier for the formal argument

There really is an obstruction if one deletes the global arithmetic constraint but retains a regular cocharacter, reductivity, an outside involution and even equality of full classes on the inside group.

Let $P=\mathbf F_3^2$ act regularly on nine letters and $T=(k^\times)^P$. On $T\rtimes P$ map $T$ to the full diagonal torus projectively in both representations. For $u\in P$ use respectively
$$
 A_u e_x=e_{x+u},\qquad B_u e_x=\zeta_3^{u_1 x_2} e_{x+u}.
$$
Both give projective homomorphisms, since $B_uB_v=\zeta_3^{u_1 v_2} B_{u+v}$. For $u\ne0$ the three cycles all have length three. The exponent sum on each cycle is $u_1(3x_2+3u_2)=0\bmod3$. Thus even after arbitrary common diagonal multiplication the cycle products agree. The matrices are semisimple and conjugate for every individual element. A common conjugator is impossible. The two coordinate translations have commuting lifts for $A$ and commutator $\zeta_3$ for $B$, unchanged by rescaling lifts.

Let $J(x_1,x_2)=(x_1,-x_2)$. Extend the source by an involution sending $t$ to its $J$-permuted inverse and $u$ to $Ju$. Both maps extend with outside value the permutation matrix of $J$ followed by inverse transpose. Indeed $B_{Ju}$ has exactly the inverted transported coefficients. The form matrix is symmetric, and the torus contains regular cocharacters. But $J$ does not commute with the second translation, contrary to §5 for regular arithmetic lines. Thus this is a counterexample to an abstract shortcut, **not** a counterexample over a CM field. Checking the abstract involution alone would give the wrong answer in rank nine.

## 8. Audit of the even examples and the meaning of a trace

Take $F=\mathbf Q$, $E=\mathbf Q(i)$ and the totally real fields described below. For each CM compositum $M$ use distinct positive multiples of $|\mu(M)|$ as angular exponents at embeddings over one embedding of $E$. The ratio of a unit to its CM conjugate is torsion by Kronecker. Hence the angular prescription kills units and its inverse on principal ideals extends by taking finitely many roots for ideal classes. The values are algebraic and lie in a fixed number field because the principal values lie in the normal closure and there are finitely many chosen class representatives. Taking the quotient by the CM conjugate doubles the exponents and makes the character exactly anticyclotomic. Its $\ell$-adic avatar has distinct weights, up to a common sign convention. Finite induction is de Rham by restriction to a finite splitting extension and descent. Choose all weights distinct across summands.

For a line $\theta$ of this sort, including the quadratic twists below, induction gives $R^{c_0}\simeq R^\vee$. On restriction to the absolute Galois group of a finite normal field splitting the induction, the conjugate lines are distinct. Since the finite extension is CM with central conjugation, $c_0$ takes each of these characters to its own inverse. In passing to absolute lifts the commutator lies in the inducing subgroup and acts trivially by inner conjugation on its characters. Consequently the matrix $B$ implementing $R^{c_0}=B R^{-t}B^{-1}$ is diagonal in the induction basis, hence symmetric. This is sufficient for an outside section, and blockwise direct sums also work. It does not impose a separately chosen linear multiplier.

**Four.** Let $K$ split $x^4-6x^2+7$. Over $\mathbf Q(\sqrt2)$ the positive radicands $3\pm\sqrt2$ have norm 7 and nonsquare product 7, giving independent square classes. Thus $K$ is totally real of degree eight, dihedral, with center and commutator generated by simultaneous negation. Its fixed field for that center is $L=\mathbf Q(\sqrt2,\sqrt7)$. For $M=EL$ let $\xi$ be the quadratic character of $EK/M$. Compare the inductions to $E$ of $\theta$ and $\theta\xi$. They are irreducible by transitivity on distinct lines. On $\Gamma_M$ the discrepancy is scalar. Outside it the permutation consists of two transpositions. Each two-cycle product changes by the same scalar $\xi(g^2)$ because $\xi$ is invariant under $\Gamma_E$. One square root matches both cycles. Global projective conjugacy would give a linear twist, necessarily $\xi$ on $\Gamma_M$ by distinct labelled weights and absence of finite-set translations. But a commutator in $\Gamma_E$ maps to the central negation and is detected by $\xi$. This verifies the nonzero scalar defect.

**Every even dimension at least six.** Use the three subgroups of order two in $\mathrm{Gal}(EL/E)=C_2^2$. Induce distinct geometric lines from their three fixed fields and repeat any of these degree-two blocks to reach dimension $n$. On all blocks of the first kind twist the inducing line by the quadratic character for $EL$ over that field. For an element with nonidentity image the fixed lines have common ratio given by $(-,+,+)$ on the three nonzero elements, while moving two-cycles have unchanged products and their spectra absorb either sign. For elements over the identity the matrices agree. A global twist would be trivial on $\Gamma_{EL}$ by regularity, hence would prescribe those three signs to a character of the Klein group. Their product is negative, impossible. This verifies the second obstruction of §3.

**Two.** For one induced plane the diagonal class of $(1,-1)$ centralizes the restriction, and together with identity exhausts its centralizer by the regular connected diagonal image and the transposition. The outside involution fixes both elements. Multiplying the outside value by the nontrivial one gives an inequivalent section with identical inside restriction. This tests the odd-order assumption of §4.

**Trace control.** Ordinary trace is not projective. For semisimple linear representations equality of ordinary traces on a dense set would give linear equivalence. In contrast the adjoint trace is projective but invariant under duality. Use powers $0,1,3,7,15$ of one nonzero-weight anticyclotomic line and compare with the dual. The two weight sets are not translates, yet all adjoint traces agree. This verifies the distinction in dimension five. The stronger $f_n$ in this report is a particular homogeneous invariant and is not the adjoint trace.

## 9. Reproduction and boundary

I ran the finite checks in [D §6][D] and the following tests. The first verifies the nine-letter multiplier, involution, cycle products and commutator. The second checks all 81 pairs of third-root-valued normalized moving triples. The general proof above allows arbitrary nonzero scalars.

~~~python
from itertools import product
P=list(product(range(3),repeat=2))
def add(x,y): return tuple((a+b)%3 for a,b in zip(x,y))
def J(x): return x[0],-x[1]%3
def C(x,y): return x[0]*y[1]%3
for x,y in product(P,repeat=2):
    assert (C(J(x),J(y))+C(x,y))%3==0
    assert sum(C(x,add(y,z)) for z in [(0,0),x,add(x,x)])%3==0
    for z in P:
        assert (C(x,add(y,z))+C(y,z)-C(add(x,y),z)-C(x,y))%3==0
assert C((1,0),(0,1))!=C((0,1),(1,0))
# Logarithms of third-root values on two independent 3-cycles.
V=[v for v in product(range(3),repeat=3) if sum(v)%3==0]
assert len(V)==9
grad={tuple((v[i]-v[i-1])%3 for i in range(3))
      for v in product(range(3),repeat=3)}
assert set(V)==grad and len(list(product(V,V)))==81
assert all((a,b,(a+b)%2)!=(1,0,0) for a,b in product(range(2),repeat=2))
~~~

The argument leaves general odd composite ranks with coincident block means and more complicated Sylow actions to the exact discrepancy test. It does not prove such residual finite configurations occur arithmetically. Equality on almost all split classes is weaker than specifying one conjugator for the full local group at every ramified place.

[D]: https://github.com/jawest/langlands-atg/blob/05353cdf73a8738a120aee614d7f8ec692b42579/research/reductive-reciprocity/FIELD-CUT-UNITARY-FREE-GENERAL.md
[HT]: https://arxiv.org/pdf/1207.6724#page=27
[WA]: https://arxiv.org/pdf/1207.6724#page=30
[GL1]: https://arxiv.org/pdf/1207.6724#page=34
