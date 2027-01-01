# Odd fibres in split $E_8$ at principal infinity

## 1. Results and conventions

Let $F$ be $\mathbf Q$ or $\mathbf Q(i)$. In row $j$ take $M/F$ to be the compositum over $F$ of the unique cubic fields of the three indicated prime cyclotomic conductors.

| $j$ | conductors in coordinate order | exterior classes | classes at the whole tuple | conditional primitive mass | conditional pinned multiplicity |
|---|---|---:|---:|---:|---:|
| 9 | 13, 229, 1009 | 9 | 9 | 1 | 9 |
| 3 | 13, 109, 1201 | 9 | 3 | $1/3$ | 3 |

In each row we construct bounded ordinary Weil maps with full connected Cartan and elliptic Weyl quotient $G=C_3^3$. The exterior count is unconditional for elementwise comparison and conditional for recovery from almost all places via December XXII. Strict classes use one global inner conjugator. Whole tuples use one simultaneous conjugator per place, including the ramified places. The table counts the fibre through the constructed map.

Over $\mathbf Q(i)$ the infinity type can be $(z/\bar z)^{\rho^\vee}$ up to conjugacy and inversion, or any positive integral multiple of this cocharacter. The same fields and characters give geometric potentially abelian systems with the two indicated exact fibre counts at **every** coefficient prime, including $3$ and $13$, without December inputs. Here exterior means equality of semisimple $E_8$ Frobenius classes almost everywhere and the whole local test compares actual decomposition-group maps. The rational constructions use continuous real logarithms. We make no geometric assertion for them.

The starting lattice is [Abelian maximum, §2](https://github.com/jawest/langlands-atg/blob/906e96cd392d6dc0355558a7c13b9805c4d5f076/research/reductive-reciprocity/E8-ABELIAN-MAXIMUM.md). We develop its complete restriction calculation, give a scalar character construction for the detecting decomposition plane, and compare the resulting local symmetry actions. For background see [Abelian fibres, §1](https://github.com/jawest/langlands-atg/blob/906e96cd392d6dc0355558a7c13b9805c4d5f076/research/reductive-reciprocity/E8-ABELIAN-FIBRES.md) and [Galois fibre](https://github.com/jawest/langlands-atg/blob/906e96cd392d6dc0355558a7c13b9805c4d5f076/research/reductive-reciprocity/E8-GALOIS-FIBRE.md). All spectral assertions below are conditional on the specified manuscript statements.

## 2. Lifts, classes and restriction

Write $L=\bigoplus_{i=1}^4 A_2$ in four sum-zero triples with the Euclidean metric. In each discriminant group use $(2,-1,-1)/3$. Glue $L$ to $\Lambda$ by the code $C$ with rows
$$
(1,0,1,1),\qquad (0,1,1,-1).
$$
The rows are orthogonal and isotropic modulo three. Every nonzero word has weight three, giving an even unimodular rank-eight lattice, hence $E_8$. Besides 24 factor roots, each nonzero word contributes the 27 choices of signed minimal weights on its support. These exhaust norm two by the minimum in a nonzero coset. Put $V=L\otimes\mathbf R$, $T=V/\Lambda$ and $P=L^*/\Lambda$. The syndrome map given by these rows identifies $P$ with $\mathbf F_3^2$ and sends the coordinates to
$$
p_1=(1,0),\quad p_2=(0,1),\quad p_3=(1,1),\quad p_4=(1,-1).
$$

The factor root subalgebras commute since sums across factors have norm four. Integrate from $\mathrm{SU}(3)^4$ into compact $E_8$. The torus map is $V/L\to T$, so the central kernel is exactly $C$. In each factor take the determinant-one permutation matrix of a three-cycle. Their images give commuting lifts of the rotations $r_i$, of exact order three by their Weyl actions. In particular
$$
s(g)=\prod_i\widetilde r_i^{\ell_i(g)},\qquad
(\ell_i(g))=(a,b,c,a+b+c),\quad g=(a,b,c)
$$
is a section on $G$. The same matrices and root homomorphisms work algebraically in characteristic zero. No cyclic lifting extension is required.

For $H\le G$ let $K(H)$ be the kernel of restriction of $H^1(H,T)$ to all cyclic subgroups. Then naturally
$$
 K(H)=\mathrm{Hom}(H,P)\big/\langle \ell_i|_H\otimes p_i:1\le i\le4\rangle . \tag{1}
$$
Indeed on $V/L^*$ each projected cocycle vanishes on the action kernel of that factor by cyclic triviality. It factors through a cyclic group and is a coboundary there, by testing a lift of a generator. Lift the four correcting points together to $T$. Conversely $P$ is fixed and each $g\ne0$ moves at least two planes. Their images span $P$, so $P\subset(1-g)T$ by surjectivity on the moving planes. Every homomorphism thus works. A coboundary valued in $P$ comes from a fixed point modulo $L^*$. An active plane contributes exactly the stated column since $(1-r_i)A_2^*\subset A_2$, the linear operator is invertible, and rotation acts trivially on the discriminant. An inactive plane contributes zero. This proves (1). It works for algebraic tori over algebraically closed characteristic-zero fields too, by the same isogenies, or by reduction to torsion since the quotient by torsion is uniquely divisible.

The four columns for $G$ are independent by comparing the three coordinates against $p_4$. The same fixed-point computation gives $T^G=P$ because each active rotation has three fixed points modulo $A_2^*$ and the four contributions inject. Representatives of $K(G)$ are
$$
 f_{x,y}(a,b,c)=a x p_2+b y p_1,\qquad x,y\in\mathbf F_3.
$$
Indeed the $c$ coefficient first eliminates columns 3 and 4 in a relation, then the others are independent of these representatives.

Restriction is onto for every $H$ by linear extension. Lines and zero give zero. For planes the complete result is

| plane | $|K(H)|$ | kernel in $(x,y)$ |
|---|---:|---|
| $a=0$ | 3 | $y=0$ |
| $b=0$ | 3 | $x=0$ |
| $c=0$ | 3 | $x+y=0$ |
| $a+b+c=0$ | 3 | $x-y=0$ |
| other nine | 1 | all |

For example at $c=0$ the two off-diagonal entries of column 4 are $(-1,1)$. On each exceptional plane the three remaining columns are independent by pairwise independence in both factors. Section 8 verifies all thirteen planes directly. **Every plane retaining a nontrivial difference loses ellipticity**, since precisely those four planes fix an entire factor. Thus a degree-three intermediate base change alone cannot give the elliptic middle count.

## 3. Arithmetic and the scalar projection

Write $K_p$ for the fixed field of the cubes in $\mathbf Q(\zeta_p)$, meaning the fixed field of the subgroup of cubes in its Galois group. It is totally real, totally ramified at $p$ and unramified elsewhere at finite places. Independent inertia gives degree 27 for the compositum, disjoint from $\mathbf Q(i)$. Choose generators in conductor order. For $q\ne p$ splitting in $K_p$ is equivalent to $q^{(p-1)/3}=1\bmod p$. All six directed tests pass in row 9. In row 3 **only 13 in $K_{109}$ fails**. All listed primes split in $\mathbf Q(i)$. Thus all local images are cyclic except in row 3 above 13, where inertia on the first coordinate and unramified degree three on the second give $D=\{c=0\}$. This includes the check at 3, unramified in $M/F$.

Use the lattice vector
$$
 u=((0,1,-1),(0,1,-1),(3,4,-7),(9,10,-19)).
$$
It is $\rho^\vee$ for the chamber defined by triples $10^i(1,2,-3)$ for $0\le i<4$. Section 8 computes the positive half-sum. The orbit spans $V$ because the four nonisomorphic real rotation modules occur once and all projections are nonzero.

For a unitary idèle class character $\lambda$ of $M$, use additive circle notation and form
$$
 q(w)=b(w)s(\gamma w),\qquad b=\mathrm{Cor}_{W_M}^{W_F}(u\lambda),
$$
where $\gamma$ is the quotient. Explicitly take lifts $t_g$ with $t_0=1$, write $wt_g=t_{\gamma w+g}h_g(w)$, and sum $(\gamma w+g)u\,\lambda(h_g(w))$ over $g$, using the group action on $u$. Multiplication gives the crossed homomorphism law. On $W_M$ this is
$$
 b(h)=\sum_g gu\,\lambda(t_g^{-1}ht_g). \tag{2}
$$
Use local reciprocity consistently throughout. There is no averaging denominator. This is a continuous bounded map, good almost everywhere, with both auxiliary $\mathrm{SL}_2$ actions trivial.

**Complex base.** At one embedding over the chosen embedding of $F$ prescribe $(z/\bar z)^m$, $m\ge1$, and trivial characters at the other 26 complex places. On units $\epsilon$ the ratio $\epsilon/\bar\epsilon$ is a root of unity by Kronecker. Thus the inverse unit prescription factors through reduction modulo an auxiliary rational prime away from the conductors and 13 where roots of unity inject, using all primes above it so conjugation preserves the modulus. Extend to the finite residue unit group by divisibility of the circle. Include the additional unit prescription of §4 in row 3. The combined character kills diagonal units, so extends trivially across principal idèles and then across the finite ideal class quotient by taking roots. This gives a continuous algebraic Hecke character with algebraic finite values. Formula (2) at infinity sees exactly one summand, hence cocharacter $m\,u$ up to transport. Conjugating that circle by the full quotient generates $T$. In particular the normalization $m=1$ needs no divisibility of the desired infinity type.

**Real base.** Prescribe the finite units of §4 in row 3 and trivial units in row 9. They kill $-1$. On the logarithmic hyperplane of the 27 real places choose a linear functional cancelling these values on the Dirichlet unit lattice modulo $\mathbf Z$. All choices form a translate of the full dual lattice. Under (2) the slope vector at the real place is $\sum_g t_g' gu$ with $t_g'$ the coefficients of that functional in the corresponding order. This map from the hyperplane is onto because the orbit spans and its sum is zero. Avoid all root hyperplanes in the output, possible since the translated lattice is Zariski dense. Extend across principal idèles and ideal classes as above. The conjugates of the resulting one-parameter subgroup span the Cartan, so again the connected compact closure is $T$. A nonzero unitary algebraic real angular type would require complex conjugation to negate its cocharacter, impossible here since the real Weyl image is trivial.

## 4. A simultaneous local test with no extension obstruction

In row 3 fix $w$ over $v\mid13$ in $M$, and write $E=M_w$. Take a normal basis generator $\theta$ for $E/\mathbf Q_{13}$ and scale by a power of 13 until the span of the $d\theta$, $d\in D$, over $\mathbf Z_{13}$ is inside the domain of the exponential and logarithm isomorphism. It is an open lattice. On its exponential put
$$
 \lambda_w\left(\exp\sum_{d\in D} a_d d\theta\right)=a_{\rm id}/169\bmod\mathbf Z
$$
in additive notation, reducing the identity coefficient modulo 169. Extend to the local units with finite 13-power order, using the divisible 13-primary subgroup of the circle and the finite index. In the real construction use only this place. In the complex construction put its inverse transported by complex conjugation at $\bar w$ and zero at the remaining places above 13. The two places lie over **different** places of $F$. This pair kills global units because the unit ratio is a root of unity of order prime to 13. Indeed the completion has degree nine and cannot contain $\mu_{13}$.

Evaluate (2) on a local inertia element over $E$ representing $\exp\theta$. Terms outside $D$ use different places over $v$ and vanish. Among the nine inside $D$ exactly the identity contributes by the dual basis prescription. In particular the value is $u/169$, up to reciprocity sign, with no contribution from an unramified factor. At the conjugate place it is the negative in compatible markings. Since the absolute root heights on $u$ range from 1 to 29, this element is regular. Its centralizer is precisely $T$ by connectedness of semisimple centralizers in simply connected $E_8$.

For each $f$ in (1) twist $q$ by $f\gamma$. A torus coboundary on the local image gives a single torus conjugator on the entire local group. Conversely at the detecting primes both maps agree on the local Weyl kernel, so any simultaneous conjugator centralizes the displayed regular element and is toral. Consequently **exactly** $x+y=0$ survives there. At all other places cyclic triviality suffices. For example $(1,0)$ passes every elementwise comparison but fails at 13, while $(1,-1)$ passes the whole test. No cancellation of unramified character values was imposed.

## 5. Exhaustion and change of field

Here is the argument ensuring that the count has no additional classes. First suppose bounded maps are conjugate on each element. Conjugate the compact images into the same compact form, where conjugacy of compact elements can be tested by the Weyl group. The joint compact closure is a graph in both directions since conjugacy is closed and only the identity is conjugate to the identity. Align on a dense generator of the source torus, hence on the whole torus. Mates now act identically on $T$, so their ratio lies in $T$ and is constant on each component. It is a cocycle on $G$. Global conjugacy after alignment is precisely torus coboundary because both maps agree on the dense torus subgroup.

For $g\in G$ of order three and a lift $h$, put $S=(T^g)^\circ$. The mates of $ht$ for $t\in T$ are $z(g)ht$ and their cubes agree since the graph fixes $T$. The cubes sweep $h^3 S$ by the norm map. Here $h^3\in S$ by the section and the same norm computation. Choose a cube whose centralizer is $Z(S)$ by avoiding the roots nontrivial on $S$ and using connectedness. Any conjugator then lies in $Z(S)$, as does $ht$. Their commutator $z(g)$ belongs to the derived group intersected with $T$. This subtorus is generated by coroots perpendicular to the fixed space, so lies in $(1-g)T$. This proves cyclic triviality, including the case $S=1$. Conversely such a cocycle has a single torus conjugator over each cyclic inverse image. The argument works on algebraic graph closures as well whenever elementwise comparison extends there. Thus (1) and §4 exhaust the stated fibres. All symmetry groups are $T^G=P$, also over the complex group since the positive real part has no fixed direction.

For a finite extension $B/F$ use $H=\mathrm{Gal}(MB/B)$ inside $G$. Finite index preserves the connected closure. Differences restrict exactly by (1), and the same proof gives all elementwise classes over $B$. In row 9 all local images remain cyclic, giving exactly $|K(H)|$ whole classes. In row 3 a proper $H$ either has trivial $K(H)$ or is one of the four special planes. Only $H=D$ can then have a noncyclic local image. For $H=G$ or $D$ use the following rule at each place above 13.

* If the local image drops to a line or zero, no equation remains.
* If it is $D$ and the restricted local kernel still contains a regular element, impose zero restriction to $D$. This holds in particular for local degrees prime to 13 by the norm argument below.
* In complete generality, for the restricted local map $r$ set $A=Z_U(r(\ker\gamma_{\rm loc}))$ in the compact group $U$. A nonzero generator $f$ of $K(D)$ survives exactly if there is $k\in A$ with $[k,r(h_i)]=f(\gamma h_i)$ on two lifts of a basis of $D$, using multiplicative commutators. These equations and equality on the kernel suffice by generation. Apply to both nonzero classes. This is a finite algebraic criterion even for singular kernel image. In the adjoint representation impose commutation with the kernel by setting matrix entries to zero between distinct weight restrictions (include weight zero). Those restrictions can be compared on local units and a uniformizer by reciprocity. Impose the two linear intertwining equations and preservation of the Lie bracket with nonzero determinant. All complex Lie automorphisms here are inner, and polar decomposition returns a compact conjugator since both sides are compact. This is a simultaneous test, without assuming regularity survives arbitrary ramified extensions.

The prime-to-13 assertion follows directly on units by local norms. Over $M_w$ the new local degree equals the original base-change degree when the image stays $D$. The norm of a base unit is its power by that degree. In particular the regular witness persists. Ellipticity is equivalent to $H=G$ or one of the nine planes with trivial kernel group $K(H)$. For an example with $H=G$ restoring all nine classes in row 3, adjoin the cubic field of conductor 19, where $13^6\not\equiv1\bmod19$. It is disjoint by ramification and supplies the unique local unramified cubic at 13, killing the second direction. Conductor 7 would fail because $13\equiv-1\bmod7$ splits there.

## 6. Geometric systems over the complex base

Fix algebraic embeddings and use the algebraic Hecke avatar $\lambda_\ell$ for every prime $\ell$ (compare [Johansson, Theorem 9 and Corollary 10](https://arxiv.org/pdf/1307.6478#page=8)). To specify conventions, multiply the embedded finite part on finite idèles by the algebraic monomial at $\ell$ with the infinity exponents transported to the corresponding embeddings. On principal elements this cancels the finite part. The character factors through class field theory, equivalently through the profinite quotient after killing the connected archimedean part. Use the same finite section and formula (2) with Galois groups and algebraic tori. The resulting maps have finite ramification, and are geometric since after restriction to $M$ they are sums of algebraic characters in any representation, hence de Rham above $\ell$, a property descending through finite extensions. Their good Frobenius classes match by the idèle formula on the induced coordinates (on each permutation cycle the return is the character of the corresponding prime). Equivalently use the full monomial induced representation before applying the equivariant torus map $(z_g)\mapsto\prod_g(gu)(z_g)$ and the section.

Away from $\ell$, the formula on local units is the embedded finite character, so §4 applies unchanged for $\ell\ne13$. At each $w\mid\ell$ the logarithmic derivative on deep units for root $\alpha$ is, up to reciprocity sign,
$$
 X\longmapsto\sum_{\sigma:M_w\hookrightarrow\overline{\mathbf Q}_\ell}
             \langle\alpha,u_\sigma\rangle\,\sigma(X),
 \qquad u_\sigma=\pm m gu
$$
with $g$ specified by the translated distinguished embedding in (2). Each embedding occurs once because the original infinity prescription has just one conjugate pair. Distinct embeddings are linearly independent, so each root gives a nonzero functional. Avoid their finitely many kernels on a sufficiently deep lattice and exponentiate. This gives a regular element even for $\ell=13$, when the Weil unit formula alone would be insufficient. Moreover a character trivial on the connected algebraic closure must have zero derivative at **every** place above $\ell$. It pairs to zero with every $gu$, hence vanishes. The connected closure is the full torus.

For exhaustion take continuous competitors with reductive algebraic closure and the same semisimple Frobenius classes almost everywhere. Chebotarev and continuity give equality of all algebraic characters on the joint graph closure. In particular the faithful adjoints are linearly intertwined by semisimplicity and Brauer–Nesbitt. This identifies the closures, carrying the connected torus to a maximal torus. After matching tori the induced automorphism preserves the adjoint weights, hence is Weyl by diagram rigidity. Align it to the identity. Every element of either closure is semisimple since a finite power lies in a torus. Character equality therefore supplies conjugacy everywhere on the graph. The cube argument of §5 now applies algebraically. All the nine twists are themselves geometric, and the simultaneous tests retain exactly the indicated classes. This proves the assertion for geometric reductive competitors without assuming a correspondence for exceptional groups.

## 7. Conditional packet and mass calculation

Here X denotes [December XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex), used as conditional input throughout this section. We use the marked tower, bounded ordinary local packets with their positive enhancements and conjugation transports, and the global comparison and multiplicity statements below. These are substantial hypotheses. The Galois proof supplies none of them.

Pull back the constructed maps by [X 528–606](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L606). The marked local maps recover the Weil maps with trivial extra action. [X 707–740](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L740) gives elementwise comparison at fixed exterior even for competitors on the larger source. The graph argument forces those competitors to factor through the original image. Nontrivial Arthur action is excluded by boundedness at a good place as in [X 121748–121808](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121808). Thus the strict list is exhaustive in this formalism.

For clarity, the required weight-one argument uses only a cubic character and smaller types. In [X 118882–118978](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978) the simple weight is the ratio of stable to reciprocal mass on a universal lift. Here $E_8$ has trivial center and the auxiliary central coordinates may be fixed trivially. Take the cubic character of the first coordinate. Its eigenspace in the complex adjoint is a line in the first Cartan plane, since the connected torus excludes all roots and the four pairs of characters are distinct. The same holds for every strict realization after alignment. A real root vanishes on this nonreal line precisely when its first projection vanishes. The perpendicular roots comprise 18 factor roots and 54 glued roots, of rank six and type $E_6$ by the simply laced classification.

Apply [X 147669–147691](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691) and [X 119294–119428](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119428) to the **whole** tuple. This uses the general jet comparison [X 147076–147138](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147138), with opposition enlargement on auxiliary fields [X 145445–145480](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145480) and restriction back to the original joint image. The original cubic character need not take value $-1$. The resulting stable mass is the sum over strict classes of the individual Levi weights divided by ambient symmetry orders. On the $E_6$ subsystem the torus projects to a full Cartan and the remaining three rotations have no joint invariant. A nontrivial cubic character occurs there, so [X 147692–147731](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147692-L147731) with [X 122603–122614](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614) gives weight one. Thus the two masses agree, proving ambient ratio one. This step uses equality of sums and makes no assertion that descent matches individual weights.

Every nonidentity insertion in $P$ is represented by a nonzero signed coordinate weight since the $p_i$ give all four lines. Its centralizing roots are all 24 factor roots and the 54 glued roots missing that coordinate, by the discriminant pairing. They form $A_2+E_6$. Again the latter has a cubic character and no invariants. Thus [X 120573–120604](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604) gives one for every insertion, identity included. For $N$ surviving classes the primitive mass is $N/9$. The centerless simply connected group has no central quotient ambiguity. The [pinned formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121808) gives $N$ for the discrete multiplicity of the fixed Whittaker-generic tensor on the split form.

In fact the local transports can be chosen toral everywhere for surviving twists. They centralize the common $P$ pointwise. Hence the homomorphisms of $P$ into local component groups agree after transport. For an ordinary member on the split form with enhancement tensor $M_\pi$ at the original map, [X 121654–121689](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121654-L121689) therefore gives $N\dim M_\pi^P$ under the same positive packet inputs and trivial ordinary sign. The pinned labels are trivial lines. This does not assert cuspidality or label individual spectral copies by Galois representations.

## 8. Reproducible finite checks

The following Python 3 code compares actual cosets of the coboundary span, enumerates roots independently of a table of heights, and tests directed splitting. The assertions concern finite arithmetic only.

~~~python
from itertools import product,combinations
from math import isqrt
P=[(1,0),(0,1),(1,1),(1,-1)]
V=list(product(range(3),repeat=3))
def ell(g):return g+(sum(g)%3,)
def dot(x,y):return sum(a*b for a,b in zip(x,y))%3
def B(H):
 return {tuple(sum(a*b*c[j] for a,b,c in zip(t,ell(g),P))%3 for g in H for j in range(2)) for t in product(range(3),repeat=4)}

E=[g for g in V if sum(g)==1]
reps=[((0,a),(b,0),(0,0)) for a,b in product(range(3),repeat=2)]
def res(f,H):return tuple(sum(x*y[j] for x,y in zip(g,f))%3 for g in H for j in range(2))
def kernel(H):
 D=B(H)
 return [f for f in reps if res(f,H) in D]
assert len(B(E))==81 and len(kernel(E))==1
assert all(len(kernel([g]))==9 for g in V)
lines={}
for n in V[1:]:
 if next(x for x in n if x)==1:
  H=[g for g in V if not dot(n,g)]
  K=kernel(H)
  assert len(K)==len(B(H))//9
  if len(K)!=9:lines[n]=[(f[0][1],f[1][0]) for f in K][1]
assert lines=={(1,0,0):(1,0),(0,1,0):(0,1),(0,0,1):(1,2),(1,1,1):(1,1)}
def splits(x,p):return pow(x,(p-1)//3,p)==1
for row,bad in [((13,229,1009),set()),((13,109,1201),{(13,109)})]:
 for p in row:
  assert p%12==1 and all(p%i for i in range(2,isqrt(p)+1))
 assert {(x,p) for x in row for p in row if x!=p and not splits(x,p)}==bad
# Three times the roots
C=[tuple(dot(x,p) for p in P) for x in product(range(3),repeat=2)]
assert all(sum(bool(t) for t in c)==3 for c in C[1:])
R=[tuple(3*((k==i)-(k==j)) for k in range(12)) for i in range(12)
   for j in range(12) if i!=j and i//3==j//3]
for c in C[1:]:
 for a in product(*[range(3) if x else [0] for x in c]):
  R.append(tuple([0,1,-1][c[k//3]]*(3*(a[k//3]==k%3)-1) for k in range(12)))
assert len(set(R))==240
v=[10**i*t for i in range(4) for t in (1,2,-3)]
def pair(r,z):return sum(a*b for a,b in zip(r,z))
assert all(pair(r,v) for r in R)
u=[0,1,-1,0,1,-1,3,4,-7,9,10,-19]
b=[3*x for x in u]
assert [sum(r[j] for r in R if pair(r,v)>0) for j in range(12)]==[2*x for x in b]
assert sum(x*x for x in b)==9*620
assert all(pair(r,b)%9==0 and 1<=abs(pair(r,b)//9)<=29 for r in R)
for i in range(4):
 assert sum(not any(r[3*i:3*i+3]) for r in R)==72
 assert sum(r[3*i]%3==0 for r in R)==78
assert pow(13,6,19)==11 and pow(13,2,7)==1
print("9 classes, 13 planes, 240 roots and splitting tests passed")
~~~
