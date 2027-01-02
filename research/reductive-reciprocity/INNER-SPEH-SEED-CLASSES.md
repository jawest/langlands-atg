# A single seed class: scalar signs versus unipotents

**Proof supplement for review.** Keep the fixed seed, input assumptions and universal quantifiers of [Detecting progressions](INNER-SPEH-DETECTING-PROGRESSIONS.md). Fix a lattice giving the prescribed dihedral residual seed. Let $n\ge1$ and $m\ge0$, and work in the actual image of
$$
       \Pi_{n,m}=(R\bmod\varpi_0^n,\varepsilon\bmod 3^m),
$$
where $\varpi_0$ is a uniformizer of the seed coefficient field and $m=0$ means omit the cyclotomic coordinate. The field for the two representations may be enlarged after specifying this quotient.

**Theorem.** A single conjugacy class is a universal test for integral comparison precisely when it is the class of $(I,1)$ or $(-I,1)$. For $n=1$ a nonempty union of classes works precisely when it contains either of those classes. At higher precision the assertion for individual classes is **not** a claim about all unions.

Here the comparison hypothesis is integral conjugacy on one fixed pair of stable lattices at a relative-density-one subset of the good primes selected by the test. The conclusion is elementwise integral conjugacy on the original lattices throughout the group. Negative examples already occur for four slots and satisfy the prescribed two strings.

## 1. Two positive classes

Finite Chebotarev and compactness extend comparison from the given primes to the entire inverse image of their classes (a failure persists in a finite quotient). The identity class therefore gives comparison on an open subgroup, enough by [the powering lemma](INNER-SPEH-DETECTING-PROGRESSIONS.md#1-why-comparison-on-an-open-subgroup-is-enough).

For the other sign take wild inertia at two. Its dihedral seed image contains $-I$, and its cyclotomic character is trivial. A lift of $-I$ acts as $-I$ on every realization: a compact pro-two group has finite image in a 3-adic linear group, by passage to a pro-three congruence subgroup. The matrix is therefore semisimple, and every graded block is $-I$. Multiplication by this lift reduces the negative sign to the identity on the very same lattices.

## 2. A uniform comparison near nonscalar matrices

The problem with a nonscalar unipotent is that its two eigenlines have merged. Instead of separating them, let $M=R(g)$ and $e=\varepsilon(g)$ and count how many coordinates a change of splitting can remove. On the trace-free seed matrices consider
$$
                         D=1-e^2\mathrm{Ad}(M).
$$
Outside the locus $M$ scalar and $e=\pm1$, the rank is at least two.

Indeed for distinct eigenvalues of ratio $\rho$ the three adjoint eigenvalues are $1,\rho,\rho^{-1}$. Even the repetition at $\rho=-1$ causes no problem because $e^2$ is in $1+3\mathbf Z_3$, hence is not $-1$. For a nonscalar repeated-root matrix the trace-free centralizer is one-dimensional, and the adjoint is unipotent. The scalar case is immediate. This rank bound is specific to the square of the cyclotomic character, not an assertion for arbitrary multipliers.

**Counterexample on any compact set avoiding that locus.** Put $W=\mathrm{Ad}^0R$. Take two classes $F_1,F_2$ in $H^1(G,W(2))$ finite at three, with special local readings $(1,0),(0,1)$ respectively, by the [first-class surjection in §5](jl-monodromy/jl-monodromy.pdf). Use integral representatives after common scaling, retaining the two independent directions. Over an unramified quadratic extension of the coefficient field choose a unit $t$ with residue outside the smaller residue field. In both realizations put $Y=F_1+F_2$ in position $1\to3$ and respectively
$$
                         X_\pm=F_1\pm tF_2
$$
in position $0\to2$. All other positive positions vanish in the factor before the graded action.

These give genuine representations since the positive positions have square zero. Both distance-two readings are nonzero at both special primes. Each parity block has a single alternating length-four string there, and scaling its second slot normalizes any nonzero reading. At three the classes are finite and at two the local trace-free extension classes vanish by wild irreducibility and duality. The remaining good parameters are unchanged by Frobenius semisimplification. The forced filtration would require proportionality of the two $X$ classes under any global isomorphism, impossible by their local readings. Since the adjacent entries all vanish, the [parity criterion, §4](jl-parity-criterion/jl-parity-criterion.pdf) excludes integral companionship.

A change of splitting at $0\to2$ adds $D(B)$ to $X$. A scalar change on slot two multiplies $X$ by a unit of our choice without changing $Y$. In an integral basis of the trace-free lattice take a Smith reduction over the smaller field's integer ring,
$$
      P_gD Q_g=\mathrm{diag}(\delta_1,\delta_2,\delta_3)
$$
in increasing valuation order, with the last diagonal entry possibly zero. The valuations of the first two entries are uniformly bounded on our compact set: the maximum absolute value of the two-rowed minors is continuous and never zero there. Both changes of basis and their inverses are integral.

Write $P_g X_\pm(g)=v\pm tw$ with integral $v,w$ over the smaller field. Choose $u=(v_{(3)}-tw_{(3)})/(v_{(3)}+tw_{(3)})$ in the **third coordinate**, or one at a common zero. This is a unit by residual independence. Now $P_g(X_- - uX_+)$ has last coordinate exactly zero. We can solve for the required shear by dividing the other two coordinates by $\delta_1,\delta_2$ and applying $Q_g$. No division by $\delta_3$ occurs. Enlarge slot two on both sides by a fixed power of the inverse uniformizer to clear the uniformly bounded denominators. All these elementwise comparisons are then integral; the representations do not depend on the compact set.

### How far must one enlarge the lattice?

One can make the bound explicit. Let $v$ take the smaller field's uniformizer $\pi$ to one and give a matrix the minimum valuation of its entries. Put $a=\mathrm{tr}(M)/2$, $A=M-aI$ and $\beta=e^2$. Outside the excluded locus set
$
        r=\min\{v(A),v(1-\beta)\}.
$
Then **the first two Smith valuations are both exactly $r$**. In particular if the seed is nonscalar modulo $\pi^n$, enlarging slot two by $\pi^{-(n-1)}$ suffices for this construction. This bounds the lattice adjustment, not the minimum over all possible conjugators.

Indeed for a trace-free matrix $B$,
$
 D(B)M = [B,A]+(1-\beta)MB.
$
The image is divisible by $\pi^r$. For $r=0$ reduction of the right side is the commutator with a nonscalar matrix since $\beta\equiv1\bmod\pi$. This has rank two: the full centralizer is spanned by $I,A$, and its trace-free part has dimension one. Right multiplication by $M$ does not affect rank.

For $r>0$ divide by $\pi^r$ and reduce. The resulting map on trace-free matrices is
$
           B\longmapsto [B,A_0]+\lambda B,\qquad
 A_0=\overline{A/\pi^r},\quad
 \lambda=\bar a\,\overline{(1-\beta)/\pi^r}.
$
Here $\bar a$ is a unit and $A_0,\lambda$ are not both zero. For $\lambda=0$ use the same centralizer calculation. For $\lambda\ne0$ the map is invertible if $A_0$ is nilpotent; otherwise the commutator has three distinct eigenvalues $0,\pm2\mu$ over the algebraic closure, where $\pm\mu$ are the eigenvalues of $A_0$. This proves the rank bound after division, hence the claim. As a check on the third entry,
$
 \det D=(1-\beta)\left((1+\beta)^2-\beta\,\frac{\mathrm{tr}(M)^2}{\det M}\right).
$
This follows from the three adjoint eigenvalues, also with multiplicities for a repeated root. The last Smith valuation is $v(\det D)-2r$, allowing infinity.

## 3. Exhausting the classes

Let a single class miss both signs. Its inverse image is compact.

* If no element in it has $\varepsilon=1$, then $v_3(1-\varepsilon)$ is bounded there. Use the even parity representation $T$ and its short shear $(I+\kappa_5J)T$ from [§10 of the main paper](jl-monodromy/jl-monodromy.pdf). The latter has a nonsplit adjacent extension and the former has none, so they are not companions. At the individual element the change of basis $I+\kappa_5(g)J/(1-\varepsilon(g))$ suffices; one relative parity lattice scaling clears all denominators.
* Otherwise choose a point of the fibre with $\varepsilon=1$. If the seed coordinate were scalar modulo $\varpi_0^n$, say $aI$, its residual determinant would be one since the residual dihedral scalars are $\pm I$. The determinant relation $\det R=\psi\varepsilon$, with $\psi$ quadratic, would give $\psi=1$ there. Thus $a^2=1$ modulo $\varpi_0^n$, forcing $a=\pm1$ in that ring since two is invertible. This contradicts the choice of class. So every seed matrix on the fibre is nonscalar already modulo $\varpi_0^n$, and §2 applies.

For $n=1$ and a union missing both signs, use the **same** mixed top-arrow pair of [Detecting progressions, §3](INNER-SPEH-DETECTING-PROGRESSIONS.md#3-a-single-pair-that-evades-the-other-progressions) throughout. Choose cutoff $\max(1,m)$. Where $v_3(1-e)$ is less than the cutoff, use odd-slot negation and the scalar shear. Otherwise the residual seed is noncentral, so the integral eigenline comparison works. The two procedures use the same lattices.

A union at greater depth may contain both a scalar seed over $e=-1$ and a nonscalar unipotent over $e=1$ which is scalar after reduction. The second-distance example loses its rank bound on the first fibre; the mixed top-arrow example loses its distinct residual eigenlines on the second. Two separate counterexamples are not one counterexample on the union.

**First mixed case.** [One pair works on both mod-nine classes](INNER-SPEH-MIXED-NINE.md) for the signed seed. The construction varies the two outer adjacent arrows and uses the signed first derivative to control the last equation. It does not settle all higher unions.
