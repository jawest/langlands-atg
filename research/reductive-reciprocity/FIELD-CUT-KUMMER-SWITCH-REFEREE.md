# Pairwise Kummer separation and the polarized four-dimensional switch

## Verdict and conventions

The fixed-element assertions in [Local–Global](https://github.com/jawest/langlands-atg/blob/bb21d5ee4268b98c9d65a7227257b4aa512b2297/research/reductive-reciprocity/FIELD-CUT-KUMMER-LOCAL-GLOBAL.md) and [Splitting Field](https://github.com/jawest/langlands-atg/blob/bb21d5ee4268b98c9d65a7227257b4aa512b2297/research/reductive-reciprocity/FIELD-CUT-KUMMER-SPLITTING-FIELD.md) survive, including the latter's unitary application **under its stated spectral inputs**. The arithmetic quotient in [String Inverse, §§4–6](https://github.com/jawest/langlands-atg/blob/bb21d5ee4268b98c9d65a7227257b4aa512b2297/research/reductive-reciprocity/FIELD-CUT-STRING-INVERSE.md#L98-L162) is essential. In particular identical ordinary Weil–Deligne data need not give identical local Galois representations. In this note “indistinguishable at $\ell$” means isomorphic at every place with coefficients in $\overline{\mathbf Q}_\ell$, allowing a different isomorphism at each place. For polarized sections it means conjugacy of the full local sections, including outside elements.

The following conclusions concern pairs, without fixing a rational reference.

* Two fixed multiplicatively independent directions cannot be indistinguishable for every coefficient prime if either direction has any nonzero finite valuation.
* For $pu,pv$ with distinct totally positive units, at $\ell\ne p$ any local degree at least three in $\mathbf Q(u,v)$ forces separation. If the normal closure of the base has odd degree, indistinguishability is exactly complete splitting in $\mathbf Q(u,v)$. This gives an exact density and a simultaneous test for the **whole family**.
* For arbitrary independent global units of a real biquadratic field the indistinguishability density is exactly $1/2$ or $1/4$, with an explicit Fourier criterion at all primes. In particular the first conclusion extends to all fixed pairs on these degree-four bases. Even a prime not splitting completely in the joint field can hide a pair.
* For general bases the $p$-adic four exponentials conjecture gives an exact conditional criterion. An explicit example reduces one remaining comparison to a four-logarithm determinant. If one allows the global directions to vary with the coefficient prime, there is an unconditional everywhere-local counterexample, even on a single conditional $U(4)$ tensor.

Throughout $F$ is totally real. A fixed direction is a nonzero element of $F^\times\otimes_{\mathbf Z}\mathbf Q$ up to rational scaling, equivalently an element of infinite order up to multiplicative dependence modulo torsion. Clearing denominators and squaring permits totally positive representatives without changing any test. Write $K_\ell(a)$ for the extension of 1 by the cyclotomic $e$ determined by $a$. There are no marked endpoint vectors or integral lattices.

## 1. The coefficient-place test

Kummer theory, Hilbert 90 and passage to the inverse limit followed by inverting $\ell$ identify local classes at finite $v$ with valuation alone off $\ell$ and with valuation plus a unit logarithm in $\mathbf Q_\ell\oplus F_v$ over $\ell$, after choosing a uniformizer. Real cohomology vanishes. The characters $1,e$ differ locally at finite places, so a nonsplit extension has a unique stable line and compares by nonzero proportionality. The split class is separate. Proportionality of two vectors defined over $\mathbf Q_\ell$ descends from the algebraic closure by taking a nonzero coordinate. Restriction to a finite extension is injective by corestriction, also on the span of the two classes. The logarithm on units kills precisely torsion, including above 2 by taking sufficiently high powers.

If supports of valuations differ, any prime sees the discrepancy. Otherwise at a common nonzero valuation $v$ use $\ell$ below $v$. Local proportionality would force the scalar to be the rational ratio of valuations. Clearing it gives an element of $F^\times$ of valuation zero and logarithm zero at $v$, hence a root of unity already globally. This proves the first assertion. For fixed $\ell$, global proportionality with a nonzero valuation also forces that same rational relation by localization at any coefficient place. This needs no version of Leopoldt. For pure units, independence in global rational Kummer cohomology follows by injecting the completed unit lattice into the completion of $F^\times$: if a global unit is an $\ell^m$-power in $F^\times$, its root is a unit.

For $F=\mathbf Q(\sqrt3)$ and $b_j=59(2+\sqrt3)^j$ the distinct indices have common valuations. At 59 the preceding argument applies. At split $\ell\ne59$ all local coefficient vectors are nonzero on a one-dimensional unit space. At nonsplit $\ell$ the invariant and anti-invariant projections are $\log59$ and $j\log(2+\sqrt3)$, each basis logarithm nonzero. This works at 2 and 3 as well. Thus indistinguishability has density $1/2$, with 59 removed from the split primes. Restricting to any CM extension preserves the local tests.

## 2. A three-conjugate obstruction for any pair $pu,pv$

Put $L=\mathbf Q(u,v)$, where $u,v$ are distinct totally positive units, and $p$ is a positive rational prime. At $\ell\ne p$ all factors are units at coefficient places. On the embeddings $\sigma$ of $L$ belonging to one place over $\ell$, form the two-row matrix
$$
  \begin{pmatrix}
   \log_\ell\sigma(pu)\\ \log_\ell\sigma(pv)
  \end{pmatrix}_{\sigma}.
$$
Its rank is one if and only if the local classes are proportional. In fact a constant ratio on those columns is fixed by the local absolute group, hence lies in $\mathbf Q_\ell$. The rows are rationally independent already on one column by valuation at $p$ and $u\ne v$.

**Any three distinct columns are rationally independent.** Regard the conjugate pairs as vectors in the rational multiplicative space of the normal closure, taken twice. Logarithm is injective on their rational span componentwise because each component is a local unit. The pairs are distinct even modulo torsion by positivity. A linear relation has coefficient sum zero by valuation over $p$. It is thus an affine relation. Average a positive definite real inner product over the finite Galois group on the real scalar extension of the span. The pairs lie on one sphere. Three distinct points on it cannot be collinear. This proves the assertion even when one coordinate repeats.

Apply the **$p$-adic** Waldschmidt–Masser theorem, [Dasgupta, Theorem 5.1 and §5.1](https://arxiv.org/pdf/2303.02037#page=28). On a $2\times3$ matrix of logarithms of algebraic numbers, rank one is below $6/5$. After the rational basis changes the zero rectangle is nonempty. Even a single zero in a rank-one matrix forces its whole row or its whole column to vanish, by writing the matrix as an outer product. This contradicts the preceding independence. Consequently a single place of $L$ of degree at least three separates the pair. The argument uses the nonzero common valuation in the affine step, not a conjectural independence of products of logarithms.

Let $N_L$ be the normal closure of $L$. If its degree is odd, all local degrees are odd, including at ramified primes. Thus away from $p$ the exact indistinguishability criterion is complete splitting in $L$. Its density is $1/[N_L:\mathbf Q]$ by Chebotarev. In an arbitrary base the corresponding upper bound on density is the fraction of elements of $\mathrm{Gal}(N_L/\mathbf Q)$ of order dividing two: on the embeddings the action is faithful and all cycles must have length at most two.

In particular take $F=\mathbf Q(\zeta_{11})^+$ of degree five. Every nonsplit coefficient prime away from $p$ separates **simultaneously all distinct** $pu,pv$ (density $4/5$), while split primes away from $p$ hide every pair. This follows because $u,v$ cannot both be rational and distinct. The pure-unit analogue here also works. A nonzero unit orbit spans the four-dimensional augmentation representation of $C_5$ over $\mathbf Q$, irreducible by the cyclotomic polynomial and the unit norm relation. At a nonsplit prime all embeddings belong to one place. Choose three columns independent already in the first row as rational logarithms and apply the same theorem to any independent pair. The odd-degree criterion for $pu,pv$ also applies, for example, to every subfield of a totally real odd-degree Galois extension. With several tests away from $p$ and odd normal closure, two units are equivalent precisely when **both** lie in the simultaneous splitting subfield, or they are equal. Thus all fibres off its unit group are singletons.

## 3. Exact unit-pair classification on real biquadratic fields

Let $G=C_2^2$. Write the rational unit space additively as the sum of its three nontrivial character lines. Indeed the three real quadratic subfields give independent units of their respective signs and Dirichlet gives rank three. Choose positive generators up to rational scaling, with nonzero logarithms $L_i$ in one fixed embedding at $\ell$. Write the two directions as coefficient rows $(a_i),(b_i)$ and let $S$ be the set of nonzero **columns** $(a_i,b_i)^t$. Assume row rank two. Let $D\subset G$ be the decomposition group at $\ell$.

**Criterion.** Local isomorphism at all places holds exactly if the characters indexed by $S$ have the same restriction to $D$.

Indeed at the embedding indexed by $g$ the two logarithms are the vector
$$
 Z(g)=\sum_i\chi_i(g)L_i(a_i,b_i)^t .
$$
Neither coordinate vanishes. For every $d\in D$ require $\det(Z(g),Z(gd))=0$ for all $g$. Its Fourier coefficients at $\chi_i\chi_j$, $i<j$, are
$$
      (a_i b_j-a_j b_i)L_i L_j(\chi_j(d)-\chi_i(d)).
$$
The three products are distinct characters. Thus any two independent columns must have the same sign on $d$. Every remaining nonzero column is independent of at least one of an independent pair. Conversely equal signs give the required proportionalities, including descent of the ratio. This handles ramified primes too.

For $|S|=2$ the allowed Frobenius subgroup has size two, hence density $1/2$. For $|S|=3$ it has size one, hence density $1/4$. Two unramified primes with independent Frobenius separate **all** pure unit pairs, and one never suffices for the whole unit lattice. In fact a nonidentity element has two negative characters, whose independent units it hides, even though it fixes neither. For $F=\mathbf Q(\sqrt2,\sqrt3)$ use $a=3+2\sqrt2$, $b=2+\sqrt3$, $c=5+2\sqrt6$. At 5 both $a,b$ invert under Frobenius. The pair $a,b$ is hidden, but $ac,b$ is separated. At 7 the first pair is separated. All these tests concern full local representations.

Combining with §1 gives an unconditional negative answer to everywhere-local agreement for any fixed independent directions on these fields. For pure units the same assertion holds for any totally real abelian base with a totally inert prime by Leopoldt in the abelian case, or directly for cyclic prime degrees at least five by the preceding three-column proof.

## 4. What remains in general, and an explicit determinant

Use the following unproved hypothesis only in this paragraph: a rank-one $2\times2$ matrix of $\ell$-adic logarithms of algebraic numbers has rationally dependent rows or columns (the $\ell$-adic four exponentials conjecture, compare [Dasgupta, §§4–5](https://arxiv.org/pdf/2303.02037#page=20)). Take independent positive $x,y$ and a rational prime outside their valuation supports. In the normal closure $N$ set
$$
 S_{x,y}=\{g:(gx,gy)=(x,y)\ \text{or}\ (x^{-1},y^{-1})\}.
$$
Under the hypothesis, indistinguishability is exactly complete splitting in $N^{\mathrm{core} S_{x,y}}$. Indeed compare any two columns at the same place as in §2. Rational row dependence is impossible. Rational column dependence implies a common rational proportionality of the two multiplicative classes, hence sign $\pm1$ by finite order, and positivity removes torsion. All places together require every conjugate of the decomposition group inside $S_{x,y}$. Conversely this condition suffices without the conjecture. For $pu,pv$ inversion is impossible by valuation. For pure units $S_{x,y}$ cannot be the whole group: that would put both units in a common sign eigenspace, of dimension at most one by passage to the fixed field of the sign kernel, which is rational or quadratic. Thus the conjecture at all primes would rule out every fixed independent pair over every totally real base.

Here is a sharp test of pushing §2 down to degree two. In the biquadratic notation of §3 take $p=47$, $x=pabc$, $y=pa^2b^2c$. At an unramified $\ell\ne p$ fixing $\sqrt2$ and reversing $\sqrt3$ put $P=\log_\ell p$, $A=\log_\ell a$, $B=\log_\ell b$, $C=\log_\ell c$. At one place the invariant and anti-invariant coordinates of $x,y$ are respectively
$$
                 (P+A,B+C),\qquad (P+2A,2B+C).
$$
Their determinant is $PB-AC$. The other place gives the same vanishing condition by signs. Thus the exact criterion is $PB=AC$. The four logarithms are rationally independent by valuations and distinct characters. The six exponentials theorem does not decide this two-column test. No claim of an actual equality is made. This is already a pair in the even-degree unitary construction below: $47$ splits completely in $F$, $E=\mathbf Q(\zeta_{24})$, and $48>24$.

## 5. Polarization and the arithmetic quotient

For the two doubles let $\lambda_i$ be base-trivial Hecke characters with distinct regular intervals, $t=e^{-1}$ and $A_i=r_\ell(\lambda_i\nu^{-1})$ in the notation of [String Inverse §5](https://github.com/jawest/langlands-atg/blob/bb21d5ee4268b98c9d65a7227257b4aa512b2297/research/reductive-reciprocity/FIELD-CUT-STRING-INVERSE.md#L114-L144). Then $A_i A_i^c=t^2$. The summands $A_it K_\ell(b_i)$ have characters $A_i,A_it$, exactly the evaluated pair after the common $\nu^{-3/2}$ shift. There is no half Tate character. Their Frobenius absolute values at good places are $q,q^2$. Rank-one compatibility and this separation recover the labelled characters in the stated sector.

**Ordinary WD.** The only nonzero arrow is from the $A_it$ layer to $A_i$, in geometric Frobenius convention. Off $\ell$ the tame Kummer cocycle is valuation times the uniformizer cocycle. Over $\ell$, [Brinon–Conrad, Lemma 8.3.9 and proof, p. 125](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125) identify the entire extension space as semistable and exactly the unit hyperplane as crystalline. See also [Berger, §§II.4.2–4](https://arxiv.org/pdf/math/0210184#page=17) for the Tate parameter. Consequently rank is one exactly at nonzero valuation, also after finite restriction, since valuation is multiplied by the ramification index. Algebraic character twists are potentially crystalline at the coefficient places and do not change rank. At a coincidence of local characters the two layers are isotypic separately and the ordinary class sees the rank of the map between them. The restriction to rank zero or one at a double collision is a **spectral** condition. Kummer theory itself allows rank two. A semisimple sum of the prescribed four lines has zero monodromy everywhere and cannot realize even a single required join. This says nothing against nilpotent WD for general irreducible global representations.

**Full conjugacy.** Let $J$ be the alternating two-dimensional determinant matrix, fix a global real involution $c_0$, put $C_i=K_i(c_0)$ and $H_i=JC_i^{-1}$. Since $C_i^2=1$, $\det C_i=-1$, $H_i$ is symmetric. The Kummer block has conjugate multiplier $e$, so twisting gives $t^2t^2e=t^3$ on $\Gamma_E$. In connected coordinates $(X,d)$ the action is $(d^{-3}\Phi X^{-t}\Phi^{-1},d)$ with $\Phi^t=-\Phi$. Thus $c_0\mapsto(H^{-1}\Phi^{-1},-1)c$ for $H=\bigoplus H_i$ squares to identity and conjugates as prescribed. For $\sigma=g c_0$ in a nonsplit decomposition group, the outside coefficient multiplied on the right by $\Phi$ has block
$$
                     A_i(g)t(g)K_i(\sigma)J^{-1}.
$$
It transforms by congruence under $(B,1)$. If $P$ intertwines the two local Kummer modules over $F_v$, then
$$
             P K_i(\sigma)J^{-1}P^t
               =\det(P) K'_i(\sigma)J^{-1}.
$$
Choose determinant one by scalar rescaling over the algebraic closure. This proves sufficiency at every nonsplit place even when $c_0$ is not local. At split places use ordinary intertwining. Necessity at places over $\ell$ follows by restricting to $E_w$: the four labelled endpoint weights are distinct, so an isomorphism respects each extension pair (use indecomposable summands and their composition factors). Corestriction then descends the line comparison. Globally the same argument applies. Allowing a general connected conjugator cannot erase failure on $\Gamma_E$. These proofs use no integral conjugacy.

**Collision refinement.** For the third row of [String Inverse §6](https://github.com/jawest/langlands-atg/blob/bb21d5ee4268b98c9d65a7227257b4aa512b2297/research/reductive-reciprocity/FIELD-CUT-STRING-INVERSE.md#L145-L162) compare
$$
                  (2p_+,p_-),\quad(p_+,2p_-),\qquad p_\pm=-4\pm5\sqrt3 .
$$
The full polarized local classes agree at every place exactly when $\ell$ splits in $F$ and $\ell\ne59$. Indeed the dyadic valuation of 2 is two, so for $\ell=2$ the labelled pairs differ by split versus nonsplit local extensions. At 59 the nonzero valuation in a fixed pair forces scalar one and $\log_{59}2\ne0$ rules it out. At any other nonsplit $\ell$, $\log p_+$ has nonzero anti-invariant part because $p_+/p_-$ is not torsion, and adding the invariant $\log2$ changes its line. At the remaining split coefficients all four Kummer arguments are nontorsion local units over $\mathbf Q_\ell$.

Away from the coefficient prime the one exceptional comparison is at the dyadic place, where the joined copy moves. The two local $A_i$ coincide on $\Gamma_{E_w}$ there for $\ell\ne2$ by trivial local bare characters. Interchange the two blocks. For the map from source $i$ to target $j$ rescale its local Kummer intertwiner to determinant $A_j(g)/A_i(g)$ for one outside $\sigma=g c_0$. The ratio is independent of that outside choice since the two local restrictions coincide. The congruence formula proves full conjugacy. Merely permuting equal WD summands would not supply this determinant check. Thus the two realizations of this row are globally inequivalent, have equal ordinary profiles for every coefficient, and exhibit an additional full local switch.

**Finite and global checks.** In $\mathbf Q(\sqrt3,i)$ the relative discriminant has norm one since $144=12^2$. The dyadic extension is inert as $-3$ is nonsquare over $\mathbf Q_2$. The two norm $-59$ generators multiply to $-59$, and the order-five residue characters kill $\mu_{12}$. The prescribed real exponents on the two oriented circles kill torsion jointly since $4(1+5)=24$. The weights give $(7,7,5,5)$. With the two distinct negative choices recorded as $10$ or $01$, the global sum is zero for equal choices precisely with no collision switch, and for unequal choices precisely with one collision switch. Its column is $11$, even though only one arrow is used. These are exactly the listed zero and one outcomes. The arithmetic proof uses the packet, stable comparison and derivative assumptions in [§§1–4](https://github.com/jawest/langlands-atg/blob/bb21d5ee4268b98c9d65a7227257b4aa512b2297/research/reductive-reciprocity/FIELD-CUT-STRING-INVERSE.md#L9-L112). It does not prove those analytic inputs. Given them, principalizing a power of each assigned ideal produces every accepted ordinary profile, and the bits are recovered by the ranks. This establishes the claimed quotient within the stated sector, not injectivity for extension classes.

## 6. Audit of the splitting-field application

For the reference $p$, local proportionality away from $p$ reduces to $\log u\in\mathbf Q_\ell$ at every place over the test prime. Conjugate ratios are roots of unity and positivity forces equality, so every test prime splits completely in $\mathbf Q(u)$. This is also sufficient. In the normal closure $N$ of $F$ the condition on an intermediate field is that its fixing subgroup contain every conjugate of each chosen decomposition group. Thus with $H=\mathrm{Gal}(N/F)$ and $D$ their normal closure the maximal such field is $N^{HD}$. This works with inertia included. Unramified tests allow arbitrary Frobenius classes outside finitely many primes by Chebotarev. The multiquadratic rank $2^{r-s}-1$, minimum $r$ and probability $\prod_{i=0}^{r-1}(1-2^{i-k})$ for $k\ge r$ follow by independent uniform columns of a binary $r$-row matrix. Independent prime radicands $1\bmod 8\prod_{\ell\in\Lambda}\ell$ give the asserted failure of any preassigned finite list. In §2 the several-test assertion likewise excludes $p$. Including $p$ separates every pair in this family.

The last section of [Splitting Field](https://github.com/jawest/langlands-atg/blob/bb21d5ee4268b98c9d65a7227257b4aa512b2297/research/reductive-reciprocity/FIELD-CUT-KUMMER-SPLITTING-FIELD.md) works as stated. The normal closure is totally real and disjoint from $\mathbf Q(i)$, allowing $p$ split completely in $F$ and $3\bmod4$. For $g=[F:\mathbf Q]$ even, prescribing non-norm at precisely the $g$ places over $p$ is coherent. In detail take the idèle of these local uniformizers and 1 elsewhere. It has trivial global quadratic character and hence belongs to $F^\times N_{E/F}\mathbf A_E^\times$ by global class field theory. Its rational factor has the required local classes, including positivity at every real place. One should not replace that factor indiscriminately by $p$ at ramified places.

On $T=U(1)$ the compact product of real circles and finite maximal compacts meets $T(F)$ in $\mu(E)$ by Kronecker. The required character kills these points locally at the designated residue circles by choosing a nontrivial character of the quotient by the image of $\mu(E)$, and at infinity by divisibility of the exponent. The quotient of $[T]$ by this product is finite by the ideal class group applied to split valuations of $x/\bar x$. Extension of the prescriptions therefore needs only finitely many roots. At $p$ the residue map $x/\bar x$ surjects onto the norm-one circle, so the two lines really differ. At other nonsplit places the whole norm-one group is compact. The negative places have bit $10$ and all others zero, so the global sum $(g,0)$ agrees with $(g,g)$ modulo two. The four endpoints for centers $0,a$ are distinct. The first block $pu$ and second block 1 therefore give a single conditional tensor with exactly the indicated local comparison criterion. The result concerns the specified family of realizations and does not enumerate arbitrary extensions in its fibre.

## 7. A genuine all-prime failure if the global direction may vary

Even matching the semisimple system and all ordinary profiles across coefficients does not enforce one rational Kummer direction. Over $\mathbf Q(\sqrt3)$ use the three rational primes $S=\{59,71,83\}$, all split in $F$ and inert above each split factor in $E=F(i)$. For every $\ell$ let $X_\ell=\sum_{s\in S}[s]_\ell$. Choose distinct $a,b\in S$ avoiding $\ell$ and set
$$
 Y_\ell=X_\ell+c_\ell\big(\log_\ell b\,[a]_\ell-\log_\ell a\,[b]_\ell\big)
$$
with $c_\ell\in\mathbf Q_\ell^\times$ avoiding the two coefficients becoming zero. At places above $\ell$ the difference vanishes even as a vector by the rational unit logarithms. Elsewhere the nonzero valuation supports coincide. But valuation at the third prime fixes any global scalar to one, and valuation at $a$ detects the change. Thus for each prime there are globally inequivalent extensions with identical local conjugacy classes at **every** place. These are finite linear combinations of geometric Kummer classes. No two fixed independent rational elements have been produced by this construction.

For a polarized version choose the four-space with last diagonal entry $59\cdot71\cdot83$ and the rest one. The relative extension is unramified at finite places. Take centers $0,12$ and at each marked place a nontrivial character of the residue circle modulo $\mu_{12}$ (orders of the circles are 60, 72, 84). Use either $X_\ell$ or $Y_\ell$ on the first block and zero on the second. The six negative places and no other joins meet the global equation. The pairing computation in §5 only uses two-dimensional determinant $e$ and extends verbatim. Hence these two collections give identical full polarized local data coefficient by coefficient on the same conditional tensor. No assertion of motivic compatibility of extension vectors is made.

## 8. Reproducible checks

The following elementary controls test the field choices, all nonzero column patterns via the biquadratic sign graph, the displayed determinant and the bit equation. They are independent of packet theory and do not test the four exponentials conjecture.

~~~python
from itertools import product, combinations
from math import isqrt
def prime(p):
    return p>1 and all(p%d for d in range(2,isqrt(p)+1))
def chi(a,p):
    return 1 if pow(a,(p-1)//2,p)==1 else -1
for p in [59,71,83]:
    assert prime(p) and chi(3,p)==1 and p%4==3 and (p+1)%12==0
assert prime(47) and chi(2,47)==chi(3,47)==1 and 47%4==3
assert [(chi(2,p),chi(3,p)) for p in [5,7]]==[(-1,-1),(1,-1)]
assert [x for x in range(59) if x*x%59==3]==[11,48]
assert (-4)**2-3*25==-59 and 4*(1+5)%12==0
assert [(x-y)//2 for x,y in zip((17,15,9,7),(3,1,-1,-3))]==[7,7,5,5]
for x,y,z in product((1,2),(1,2),(0,1)):
    assert ((x^y^(3*z))==0)==((x==y)!=(z==1))
signs=[(a,b,a*b) for a,b in product((1,-1),repeat=2)]
# zero or a direction label, covering all equality patterns of three columns
for col in product(range(5),repeat=3):
    active=[i for i in range(3) if col[i]]
    if len(set(col)-{0})<2:continue
    allowed=[d for d in signs if all(d[i]==d[j] for i,j in
             combinations(active,2) if col[i]!=col[j])]
    assert len(allowed)==(2 if len(active)==2 else 1)
for P,A,B,C in product(range(-2,3),repeat=4):
    assert (P+A)*(2*B+C)-(P+2*A)*(B+C)==P*B-A*C
print("field, sign, determinant and collision checks passed")
~~~

The unresolved general question here is simultaneous invisibility of two **fixed independent pure units** outside the classes proved above. Neither a one-reference splitting criterion nor agreement of a separately chosen extension at every coefficient settles it.
