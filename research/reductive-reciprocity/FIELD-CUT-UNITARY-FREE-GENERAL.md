# Free determinant and projective recovery for Hermitian unitary groups

**Proof draft for independent review.**

## The result

Let $E/F$ be CM with $F$ totally real. For a Hermitian space of dimension $n$, use the projective dual of its special unitary group in the coordinates
$$
 \mathrm{PGL}_n(\overline{\mathbf Q}_\ell)\rtimes\mathrm{Gal}(E/F),
 \qquad \iota(g)=g^{-t}.
$$
This is the inverse-transpose model. Switching from a pinned action $\mathrm{Int}(J)\iota$ sends the outside generator to $(J,c)$ in this model, since $JJ^{-t}$ is scalar. Use one consistent orientation at split places. We count conjugacy classes of sections, with conjugation by the connected dual.

**Theorem.** In every odd prime dimension, in particular five, the semisimple projective Frobenius classes at almost all split places determine one global section up to conjugacy among continuous, finitely ramified sections of reductive algebraic monodromy with regular labelled projective Hodge–Tate weights. Here monodromy means the algebraic closure of the image on $\Gamma_E$. Regularity at just one labelled embedding of one of the two competitors suffices. The representations can be taken over any finite extension of $\mathbf Q_\ell$ inside the indicated algebraic closure. No irreducibility on the identity component, global linear lift, automorphic inverse or spectral comparison is required.

There is a weaker sufficient measurement. On both projections at almost all split places it suffices to know the single regular class function
$$
                 f_n([g])=\frac{(\mathrm{tr}g)^n}{\det g}.
$$
For the full projective class, one oriented projection suffices because the other is obtained by inverse transpose. For $f_n$ alone the statement uses both projections. Adjoint trace alone fails already in dimension five.

The proof gives a criterion in arbitrary rank on $\Gamma_E$ and a separate test for extending across conjugation. There are genuine regular geometric counterexamples on $\Gamma_E$ in **every even dimension at least four**, including an irreducible pair in dimension four. Even in dimension two, recovery on $\Gamma_E$ need not determine the outside action. This addresses the rigidity step of [Global trial §§1–2][T] and [All-CM referee §3][R]. It does not classify automorphic representations of a Hermitian group.

## 1. The component criterion

Work first over an algebraically closed field $k$ of characteristic zero. For two projective homomorphisms of an abstract group take the joint Zariski closure in $\mathrm{PGL}_n^2$, then its entire inverse image $J$ in $\mathrm{GL}_n^2$. Write $H=J^\circ$, $\Pi=J/H$, and let $r,s$ be the two honest tautological representations. We require reductive identity components in each projective projection. Then $H$ is reductive, since its unipotent radical has trivial projection to each reductive connected image and a scalar unipotent is trivial.

Assume $f_n(r)=f_n(s)$ on the joint closure, and that $r|_H$ is multiplicity-free. Write
$$
                 r|_H=\bigoplus_{i\in I} V_i,\qquad d_i=\dim V_i.
$$
The finite group $\Pi$ permutes these inequivalent irreducibles, preserving dimensions. Write $P$ for the **faithful permutation image**, and
$$
                  B=(k^\times)^I,\qquad D=B/k^\times
$$
with diagonal scalars in the denominator.

**Criterion.** There is a discrepancy class in $H^1(P,D)$ whose vanishing is necessary and sufficient for projective conjugacy on the original group. Its restriction to any subgroup fixing a letter is zero. Its restriction to any cyclic subgroup of prime-power order is zero. In particular recovery holds if for every prime $p\mid n$ a Sylow $p$-subgroup of $P$ either fixes a letter or is cyclic.

### Aligning the connected part

On a maximal torus of $H$, let $U,V$ be the respective trace Laurent polynomials. They are nonzero at the identity. The equality gives $(V/U)^n=\det s/\det r$, a Laurent monomial. Unique factorization implies that $V/U$ is a unit of the Laurent ring, a monomial times a constant. The constant is one at the identity. The monomial is Weyl invariant and so vanishes additively on coroots. It therefore extends to a character of $H$ (use the torus quotient by the derived torus). Highest weights, or independence of irreducible characters, now identify $s|_H$ with $r|_H$ times that character. Conjugate once to align projectively.

An element centralizing $r(H)$ projectively would induce a character translating its weights into themselves. A finite nonempty set in a torsion-free lattice has no nonzero translation. Thus the centralizer is exactly $D$ by Schur. For each $g\in J$ the discrepancy $[s(g)r(g)^{-1}]$ belongs to $D$ by applying the alignment to $ghg^{-1}$. It is a crossed homomorphism on $\Pi$, with the permutation action on $D$. The only changes of alignment are coboundaries.

### The fixed-letter test on a coset

For $\gamma\in\Pi$ choose a representative $g$ and block scalars $b_i$ for the discrepancy, absorbing any common scalar in them. Denote the character aligning $s(h)$ with $r(h)$ by $\lambda(h)$. On $gH$ the two traces, after dividing the second by $\lambda(h)$, are
$$
 L(h)=\sum_{\gamma i=i} L_i(h),\qquad
 L'(h)=\sum_{\gamma i=i} b_i L_i(h),\qquad
 L_i(h)=\mathrm{tr}(r(g)|_{V_i}\,r(h)|_{V_i}).
$$
Moving blocks have zero trace. Each displayed matrix coefficient is nonzero and they are linearly independent. Indeed the linear span of $r(H)$ is an algebra with faithful semisimple module $\bigoplus_i V_i$. Its radical vanishes, and the simple matrix algebra decomposition gives $\bigoplus_i\mathrm{End}(V_i)$. Test one factor at a time by nondegeneracy of trace.

Equality of $f_n$ gives
$$
                 L'(h)^n=\left(\prod_i b_i^{d_i}\right)L(h)^n .
$$
If a block is fixed, $L$ is nonzero as a function, and irreducibility of $H$ gives one constant ratio by factoring the polynomial identity. Hence **the $b_i$ agree on all fixed letters of that element**. The assertion compares fixed letters with each other. It imposes no fictitious condition on individual moving letters.

In particular the discrepancy is trivial on the kernel of $\Pi\to P$ and descends to $P$. This descent is essential since a Sylow subgroup of $\Pi$ itself could be large. Coboundaries on $P$ and on $\Pi$ use exactly the same elements of $D$.

### Restriction to subgroups

If $U\le P$ fixes $i_0$, normalize the $i_0$ coordinate to one throughout $U$. The normalized vectors are a $B$-valued cocycle, trivial on every stabilizer in its own coordinate by the fixed-letter test. Thus it is a coboundary. Explicitly on each orbit choose $i$, set $t_{gi}=b(g)_{gi}$, and use triviality at the stabilizer to see this is well defined. Then $b(u)_j=t_j/t_{u^{-1}j}$.

If $U$ is cyclic of order $p^e$, lift its generator's discrepancy to $B$. The product around the full group is diagonal since it vanishes in $D$. Rescale by a common $p^e$-th root to obtain a genuine $B$-cocycle. All point stabilizers are nested. On a largest stabilizer take the character at its own fixed point. Every other stabilizer character is its restriction by the fixed-letter test. Extend to $U$ by taking a root and divide the whole cocycle by that character. The preceding orbit argument finishes.

For $p\nmid n$ a $p$-group must fix a letter, since all moving orbits contribute multiples of $p$ to $\sum d_i$. For the remaining primes apply the criterion. Restriction followed by corestriction multiplies the class by the subgroup index. The Sylow indices together have gcd one (the trivial group needs no test). This proves the assertion. More generally the class is killed by every point-orbit size, hence by their gcd and by $n$.

**Exact finite test when the Sylow shortcut fails.** Lift each value to $B$. Its multiplication defect is a scalar 2-cocycle. If the defect class does not vanish there is no projective conjugator. Otherwise correct by scalars to a $B$-cocycle. The characters on orbit representatives' stabilizers must be restrictions of one character of $P$. This is necessary because two lifts differ by a scalar character, and sufficient by the explicit orbit argument. This separates the two ways a class can survive. Both occur in §5.

### Prime dimension

For $n=p$ prime the only case without a fixed letter for a Sylow $p$-subgroup is exactly $p$ one-dimensional letters in one orbit. The faithful permutation subgroup lies in $S_p$, whose order is divisible by $p$ only once. Thus this Sylow is cyclic. This proves recovery on the index-two subgroup for every prime dimension. In rank five the argument covers all decompositions at once, including the intransitive $2+3$ orbit pattern, and handles arbitrary actions within the higher-dimensional irreducible blocks.

## 2. Why the arithmetic hypotheses suffice

Set $\Gamma_L=\mathrm{Gal}(\bar F/L)$ for $L=E,F$ inside a common closure. Apply §1 to the restrictions of the sections to $\Gamma_E$. At a split place the Frobenius classes at the two primes above it correspond under inverse transpose up to conjugacy because the sections are defined over $\Gamma_F$. Primes inert over $F$ have norm squared upstairs and form a density-zero set there. The specified good Frobenius classes are therefore dense in the conjugacy sense by Chebotarev over $E$. The functions $f_n$ are regular on $\mathrm{PGL}_n$ and continuous on coefficient points. Their values use only the semisimple part. Equality extends first to $\Gamma_E$ and then to the joint Zariski closure. No claim that individual Frobenius elements are Zariski dense in a chosen torus is needed.

Here is a lift-free check of multiplicity-freeness. A regular projective Hodge–Tate grading means that the labelled grading on the matrix algebra $1+\mathrm{Ad}$ is conjugation by a diagonal cocharacter with pairwise distinct entries modulo common translation. Its degree-zero algebra is commutative. This formulation also follows from the usual projective Hodge–Tate cocharacter. In matrix terms the grading acts by algebra automorphisms, which are inner, and a cocharacter of the diagonal projective torus lifts to integral entries modulo translation. For a regular de Rham linear lift this is the familiar grading by differences of labelled weights.

Pass to a finite extension cutting out the components of the joint projective closure. Its inverse image in the linear group has connected kernel consisting of the two scalar tori, hence has the same component quotient. Endomorphisms commuting with $r(H)$ are invariant under this open Galois subgroup. Locally at a prolongation of the regular label, comparison over $\mathbf C_\ell$ embeds the commutant into the degree-zero matrix algebra after scalar extension. Indeed every invariant endomorphism has degree zero and multiplication is respected by the tensor grading. Labelled weights persist under finite extension, as in [Patrikis §2.2.2][HT]. Thus the commutant is commutative. A repeated irreducible would contribute a full matrix algebra of size at least two. This argument requires regularity on only one side and makes no use of a choice of determinant.

## 3. Across complex conjugation

Suppose the projective restrictions have been aligned. Let $C$ centralize the entire restriction. Then $C=D^P$ since it first centralizes the connected image. Its identity component consists of the orbit scalars modulo diagonal scalars. Indeed for an invariant projective tuple $t$, the ratios $(gt)/t$ are scalar and form a character of $P$. Their kernel as a function of $t$ is $B^P/k^\times$, a torus. Taking the determinant with block dimensions shows that every such character has order dividing $n$. Thus $C/C^\circ$ has exponent dividing $n$.

Choose a real complex conjugation $c_0$. The first section acts on $C$ by an involution $\alpha$. The second outside value differs by $z\in C$ with $z\alpha(z)=1$. The exact remaining obstruction is its class in $H^1(\langle c_0\rangle,C)$. For odd $n$ the finite quotient contributes no obstruction since doubling there is invertible. On $C^\circ$ the action is inversion followed by a permutation of the global orbits. Indeed the outside matrix identifies the duals of the connected blocks with blocks transported by conjugation, thus permutes their scalar factors with inversion. Let the permutation be $\sigma$.

Lift a torus cocycle to an orbit tuple $t$. The equation says $t_i/t_{\sigma i}$ is constant. Since $\sigma$ is an involution, the constant is $\pm1$, and a fixed orbit forces $+1$. Odd total dimension guarantees a fixed orbit because exchanged orbits have equal dimension. Now $t_i=t_{\sigma i}$ and one can solve $t_i=u_i u_{\sigma i}$ by square roots on fixed orbits and by choosing one coordinate on each pair. Thus the cocycle is a coboundary. This gives one conjugation on the entire section in odd rank.

**A further odd-rank criterion.** If $c_0$ fixes each connected block under the dual identification, rigidity holds for every odd $n$, regardless of Sylow sizes. To see this, align on the connected group as in §1. The two outside actions on it agree projectively since they implement the same conjugation of the joint group. Their ratio belongs to $D$. Conjugation by the first outside value on $D$ is inversion and induces the identity on $P$, by the fixed-block hypothesis. The crossed law applied to $c_0 g c_0^{-1}$ therefore makes the descended discrepancy cohomologous to its inverse, the outside ratio contributing a coboundary. It is killed by two and by $n$, so vanishes. The preceding outside argument applies. In particular inductions with many distinct connected lines fixed individually under conjugate duality need no prime-rank assumption. Regularity alone has not been used to assert that arbitrary higher-dimensional blocks are individually fixed.

**Interpretation for linear lifts.** Projective conjugacy on $\Gamma_E$ gives $S\simeq R\otimes\chi$ for any two given linear lifts, by taking the unique scalar discrepancy after alignment. For geometric lifts the character is geometric as a subrepresentation of $\mathrm{Hom}(R,S)$. If the two lifts have the same prescribed conjugate-dual multiplier, $\xi=\chi\chi^c$ is a self-twist of $R$ with $\xi^n=1$. In odd rank $\chi\xi^{(n-1)/2}$ still works and has conjugate product one. By [rank-one reciprocity, Theorem 2.3.13][GL1] this gives an algebraic Hecke character. Its restriction to base idèles kills norms and hence is trivial or $\omega_{E/F}$. Integral opposite exponents make the real restriction trivial, excluding the latter. Hilbert 90 gives the determinant character on $U(1)$ via $x/x^c$. Fixing an upstairs determinant would impose the additional equation on the $n$-th power. The section theorem requires none of these lifting assumptions.

## 4. Why the choice of trace matters

Ordinary trace has no intrinsic meaning on $\mathrm{PGL}_n$. Equality of ordinary traces of semisimple linear representations on a dense set would instead recover the linear representations. The invariant $f_n$ of §1 is different from the adjoint trace $\mathrm{tr}(g)\mathrm{tr}(g^{-1})-1$.

For instance over $E=\mathbf Q(i)$ take a geometric anticyclotomic line $\psi$ of nonzero weight as constructed below. Compare the sum of its powers with exponents $0,1,3,7,15$ to its dual. Both extend by the outside inverse-transpose action with identity matrix. They have equal adjoint traces everywhere on $\Gamma_E$. The two weight sets are not translates, since reflection in the endpoints would send 1 to 14. Thus the projective restrictions differ. The prime-rank theorem concerns full classes or the particular invariant above.

## 5. Arithmetic failure in even rank

All examples below use $E=\mathbf Q(i)$, $F=\mathbf Q$, and fit the projective dual for a definite Hermitian space. They are geometric sections in the sense of the theorem, with no claim of realization in an automorphic packet.

### Common construction of lines

For $M=EL$ with $L$ totally real Galois, prescribe distinct positive integers at the embeddings extending the chosen embedding of $E$, all divisible by $|\mu(M)|$. Use angular infinity characters $(z/\bar z)^{a_\tau}$. For a global unit $e$, $e/\bar e$ is a root of unity by Kronecker. The angular prescription kills units, and its inverse extends from principal fractional ideals to all fractional ideals by taking roots over the finite class group. These choices are algebraic valued on ideals since powers of every ideal are principal. Replace the resulting Hecke character by its quotient by its CM conjugate. This doubles the exponents and gives exact anticyclotomicity. Take the $\ell$-adic avatar $\theta$ by [rank-one class field theory][GL1], for any coefficient prime. Its labelled weights are the prescribed doubled numbers up to the common sign convention, with opposites at conjugate embeddings. Enlarging the finite coefficient field for finitely many roots suffices.

In the inductions below $M/E$ is Galois and coset representatives can be chosen with prescribed restrictions to finite Galois fields. To ensure the claimed outside symmetry it is **not** necessary to choose lifts commuting with $c_0$ in the absolute Galois group. For a line $\lambda$ with $\lambda^{c_0}=\lambda^{-1}$, the induced representation on $E$ satisfies $R^{c_0}\simeq R^\vee$. On restriction to $\Gamma_M$ all the lines are distinct by weights. Since $c_0$ acts trivially on $\mathrm{Gal}(M/E)$, each conjugate line is individually taken to its inverse. The pairing identifying $R^{c_0}$ with $R^\vee$ is therefore diagonal in the induction basis, hence symmetric. This supplies a section by taking the outside value $(B,c)$ with $R^{c_0}=B R^{-t} B^{-1}$ and $B=B^t$. Direct sums work blockwise. Finite induction and finite twists are de Rham after local finite extension, hence de Rham by descent. The image has toral identity component. Choose weights globally distinct across all summands.

### Four letters and a central commutator

Let $K$ split $x^4-6x^2+7$, with roots $\pm\sqrt{3\pm\sqrt2}$. It is totally real. Over $\mathbf Q(\sqrt2)$ the two radicands have norm 7, so neither is a square, and their product 7 is not a square there either. Thus the splitting group is the dihedral group of order eight (independent sign changes and exchange). Its center and commutator subgroup coincide, generated by simultaneous negation $z$. Its central fixed field is $L=\mathbf Q(\sqrt2,\sqrt7)$. Set $M=EL$ and let $\xi$ be the quadratic character of $\Gamma_M$ cut out by $EK/M$. It is invariant under $\Gamma_E$ and complex conjugation. Form
$$
 R=\mathrm{Ind}_{M}^{E}\theta,\qquad
 S=\mathrm{Ind}_{M}^{E}(\theta\xi).
$$
Both are irreducible by transitivity on the four distinct weight lines. On $\Gamma_M$ the ratio is scalar $\xi$. Outside $\Gamma_M$ the permutation is two transpositions, and $g^2$ lies in $\Gamma_M$. The square of each two-cycle block in $S(g)$ differs from the corresponding square in $R(g)$ by the same $\xi(g^2)$. A single square root rescales both eigenvalue pairs. Consequently the full projective classes agree for every $g\in\Gamma_E$. The matrices are monomial with diagonalizable cycle blocks.

A global twist $\chi$ would restrict to $\xi$ on $\Gamma_M$. Indeed the finite set of labelled weights at one place cannot translate nontrivially, and distinctness then forces individual alignment. But $\xi$ does not extend. Lifts of a rotation and reflection have commutator mapping to $z$ in $\mathrm{Gal}(EK/E)$, whereas every scalar character kills this commutator. This is the scalar 2-cocycle obstruction of §1. The faithful permutation image is the regular Klein four group, for which a stabilizer test alone says nothing.

### Every even dimension $n\ge6$

Keep the real biquadratic $L$ and let $P=\mathrm{Gal}(EL/E)=C_2^2$. Let $U_1,U_2,U_3$ be its three subgroups of order two and $M_j=(EL)^{U_j}$. Take one degree-two induction from each $M_j$ and any further such inductions to reach dimension $n$. Write $R$ for their sum. Construct $S$ by twisting the inducing characters on all blocks of the first kind by the quadratic character of $EL/M_1$, leaving the others unchanged. All lines have the required conjugate duality. Here each inducing twist separately extends to $P$.

For $g$ with trivial image in $P$ the matrices coincide in the induction bases. For nontrivial image in $U_j$ the fixed blocks all have the same ratio, minus one for $j=1$ and plus one otherwise. The other blocks are two-cycles with trace zero, and their squares are unchanged since $g^2$ maps trivially to $P$. Their spectra are invariant under a common minus sign. Thus full projective classes again agree everywhere. A global twist is trivial on $\Gamma_{EL}$ by the distinct weight test. On $P$ it would have signs $(-,+,+)$ at the three nonzero elements, impossible since the product must be positive. This is the stabilizer-character obstruction even with trivial scalar defect.

### Dimension two and the outside action

Take one two-dimensional induction as above. In a basis with diagonal symmetric pairing, multiply the outside value by $D_0=\mathrm{diag}(1,-1)$ projectively. This commutes projectively with the entire restriction, and the new pairing is still symmetric. The centralizer of the restriction is exactly $\{1,[D_0]\}$, since a regular connected diagonal image forces diagonal centralizers, and the transposition then forces the ratio to square to one. Conjugation by the outside value acts trivially on this order-two group. The two sections cannot be conjugate although their restrictions are identical. Thus an even-rank obstruction across conjugation is logically independent of the obstruction on $\Gamma_E$.

## 6. Checks and limits

A short check of the finite groups underlying the two failures follows. The arithmetic weight argument is needed in addition to the computation.

~~~python
from itertools import product
r, s = (1,2,3,0), (0,3,2,1)
def mul(a,b):
    return tuple(a[i] for i in b)
one = tuple(range(4))
z = mul(r,r)
G = {one,r,z,mul(r,z)}
G |= {mul(s,g) for g in G}
assert len(G)==8 and all(mul(g,g) in (one,z) for g in G)
assert mul(mul(s,r),mul(s,mul(r,z)))==z
for x,y in product(range(2),repeat=2):
    assert (x,y,(x+y)%2) != (1,0,0)
~~~

The rank-five conclusion is unconditional for the arithmetic section problem. It includes disconnected irreducibles and reducible representations. For odd composite rank the finite test is exact for given maps, and the stated sufficient conditions are uniform. I do not assert that every odd composite case meets them. The examples compare semisimple projective Frobenius classes, without requiring a single conjugator on each ramified decomposition group. The results do not determine ordinary Deligne monodromy from a weak exterior, a fixed-determinant lift, local enhancement labels or spectral multiplicities. No arithmetic tensor curve manuscript is used.

### Source guide

The [starting argument][T] and [independent three-variable review][R] specify the split-place convention and the original component-by-component proof. The Sylow argument above replaces that case analysis. For the arithmetic conventions see Stefan Patrikis, [*Variations on a theorem of Tate*, §§2.2–2.3][HT], especially the labelled-weight restriction rule and [the rank-one discussion around Theorem 2.3.13][GL1]. The remaining arithmetic ingredients are Chebotarev density, global class field theory, Kronecker's unit argument and finite Galois descent for de Rham representations. The finite projective comparison and counterexamples are proved directly here. No claim of priority is intended.

[T]: https://github.com/jawest/langlands-atg/blob/a2c883512206d914612c59c2c9f58181b5fb4580/research/reductive-reciprocity/FIELD-CUT-SU3-GLOBAL-TRIAL.md
[R]: https://github.com/jawest/langlands-atg/blob/a2c883512206d914612c59c2c9f58181b5fb4580/research/reductive-reciprocity/FIELD-CUT-SU3-ALL-CM-REFEREE.md
[HT]: https://arxiv.org/pdf/1207.6724#page=27
[GL1]: https://arxiv.org/pdf/1207.6724#page=34
