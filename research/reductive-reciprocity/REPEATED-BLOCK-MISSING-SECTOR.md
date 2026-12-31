# The missing sector: a repeated block gives multiplicity p−1

**Research draft, for independent review.** In the determinant-norm family of [the full-knot note](FULL-KNOT-CUSPIDAL-MULTIPLICITY.md) take a prime $p$, $A=\mathrm{Gal}(K/F)\simeq C_p^2$, all decomposition groups cyclic, and $p^2\mid n$. Then $|D|=p$ by the knot formula in §5 of that note. Fix any unitary central character. We use the sector decomposition and Whittaker normalization in §§2–3 there. In particular **each** sector contributes at most once. No Galois avatar of a cusp is needed.

**Claim.** Suppose a right constituent occurs in one sector and the corresponding unitary $\mathrm{GL}_n/F$ cusp $\pi$ has base change to $K$ consisting of $p$ copies of one cuspidal block $\tau$. Then the very same right constituent occurs in exactly $p-1$ sectors, hence with multiplicity $p-1$. For $p=2$ it belongs to just one sector; for $p=3$ the multiplicity is **two**, not the full knot order three. This is not the free-orbit example realizing the maximum.

**Idea.** The descents of the block to an intermediate field form a line of $p$ points. A generator of the other cyclic group translates that line. A cusp downstairs requires a nonzero translation. Moving through the left sectors adds every possible translation exactly once. The one zero is the missing sector.

## 1. The line of descents

Use [Henniart, Theorems 1–4 and §1.11](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5) for unitary cyclic base change, its orbits, fibres, descent, and all-place restriction. Base change through towers, conjugation and twisting agree at good places and hence globally by isobaric uniqueness.

Choose $F\subset L\subset K$ of degree $p$ over $F$, a generator $s$ of $\mathrm{Gal}(L/F)$ and a character $\eta$ of $C_L$ cutting out $K/L$ ($C_L$ denotes idèle classes). It is $s$-invariant: one may pull back a character of $A$ along the norm from $L$. Base change of $\pi$ to $L$ cannot be cuspidal, since a further cyclic base change of a cusp has distinct blocks. Thus it consists of $p$ distinct conjugate cusps. Each base changes to $\tau$ by rank and isobaric uniqueness. For one of them, $\sigma$, the descents of $\tau$ are exactly
$$
  \sigma\otimes\eta^i,\quad i\in\mathbf F_p,\qquad
  \sigma^s=\sigma\otimes\eta^e,\quad e\ne0.
$$
Indeed none of the nonidentity twists fixes $\sigma$ since its base change is cuspidal. The converse also follows from Theorem 2: a nonzero translation on this line supplies the required cuspidal descent of the orbit sum.

## 2. How the left sector changes the translation

Use the initial sector as origin, with idèle character $\lambda_0$ as in the full-knot note. Choose a unitary idèle character $\lambda$ representing a generator of $D^\vee$. Represent the sectors by $\lambda_0\lambda^j$ for $0\le j<p$. Put $\kappa=\lambda\circ N_{K/F}$. It is an invariant **Hecke** character even though $\lambda$ is not. By cyclic rank-one descent from $K$ to $L$, choose a unitary Hecke character $\beta$ on $L$ pulling back to $\kappa$. Then
$$
       \beta^s/\beta=\eta^f,\qquad f\ne0.
$$
The ratio is a power of $\eta$ by the cyclic fibre theorem. If $f=0$, descend $\beta$ once more to a Hecke character $\gamma$ on $F$. Then $\gamma=\lambda$ on $N_{K/F}J_K$. This is impossible on $F^\times\cap N_{K/F}J_K$, where $\gamma$ is trivial and $\lambda$ detects the knot. This is the point of using the actual norm obstruction, not only its order.

For a shared right constituent, the new GL cusp $\pi_j$ must have base change $p$ copies of $\tau\otimes\kappa^{-j}$. Indeed after the common central factor is removed, local overlap on the determinant subgroup gives a local determinant twist by $\lambda_v^{-j}$ times a character trivial on local norms. This follows by the finite quotient argument of §3 of the full-knot note. Restricting to $K$ kills the latter character; good places and isobaric uniqueness suffice. Thus the new descent line is
$$
   \sigma\otimes\beta^{-j}\otimes\eta^i,\quad
   i\longmapsto i+e-jf .
$$
If $e-jf=0$ there is no orbit of size $p$, so no such cusp. Otherwise Theorem 2 supplies a unitary cusp $\pi_j$ with base change to $L$ the sum of this line.

## 3. Why every other sector gives the same right representation

One must check **all places**, not just the identity over $K$. At each $w\mid v$ in $L/F$, the two characters $\beta_w$ and $\lambda_v\circ N_{L_w/F_v}$ have the same pullback to any completion of $K$ above $w$. Their ratio is therefore a power of $\eta_w$ by local class field theory. The full sum over $i$ absorbs this power, even at places where some terms coincide. Consequently the local parameters of $\pi_{j,v}$ and $\pi_v\otimes(\lambda_v^{-j}\circ\det)$ have identical restrictions to $L_w$.

Both local parameters are invariant under every character of the local quotient for $L_w/F_v$: both global cusps have the full order-$p$ self-twist group for $L/F$ by Theorem 1. Induce the common restriction back up and cancel $[L_w:F_v]$ copies by the [projection formula in §4](FULL-KNOT-CUSPIDAL-MULTIPLICITY.md#4-one-inducing-character-supplies-every-sector), retaining the Deligne factor. Thus
$$
             \pi_{j,v}\simeq\pi_v\otimes(\lambda_v^{-j}\circ\det)
             \quad\text{for every }v.
$$
In particular the required GL central character changes by $\lambda^{-jn}$, precisely the sector correction. The common local restrictions after twisting back identify normalized Whittaker intertwiners: the twists are trivial on the unipotent subgroup and preserve the functional up to scalar. The global stabilizers in $A^\vee$ coincide as well, since each self-twist can be tested by the local equivalences at every place. Hence the product test selects exactly the same constituents. This proves sufficiency for every originally occurring member, not just the all-plus one.

## 4. Exactly which central characters allow the repeated block?

Write $r=n/p^2$ and $k=n/p$. For the fixed central character choose a Hecke extension $\xi$ as in the full-knot note. Put $\chi=(\xi|_{J_F})^{-r}$. Then the repeated-block pattern occurs **if and only if** $\chi$ is a $p$-th power of a unitary Hecke character of $F$. If so it can be constructed starting in any chosen sector. This does not contradict the missing sector: changing the starting datum need not preserve the right representation.

**The sector correction does not change this test.** Suppose a unitary idèle character $\alpha$ is trivial on $N_{K/F}K^\times$. Then $\alpha^n$ is a $p$-th power as a **Hecke** character. Indeed $\alpha^k$ on $F^\times$ takes values in $\mu_p$ because $a^n=N_{K/F}(a^r)$. Extend this restriction to an order-dividing-$p$ character $\nu$ of $J_F$. Now $\alpha^k/\nu$ is a Hecke root.

Here are the details of extension. The diagonal map $F^\times/F^{\times p}\to J_F/J_F^p$ has closed discrete image and is injective.

* For injectivity, if $a$ is not a $p$-th power, then $X^p-a$ is irreducible: a root of degree less than $p$ would give $a^{\deg}$ a $p$-th power by norms and hence $a$ one by Bézout. The transitive permutation group of prime degree contains a $p$-cycle by Cauchy's theorem. Chebotarev gives a good prime with no local root.
* The idèle $p$-powers are closed: local powers are closed and local roots are units wherever the original idèle is a unit. Modulo $p$ the finite valuation vector maps continuously to a discrete direct sum. On the diagonal its kernel is finite: $(a)=\mathfrak a^p$ gives a class in the $p$-torsion of the ideal class group, with remaining ambiguity units modulo $p$-th powers. Thus the diagonal meets each open valuation fibre in a finite set.

Apply continuous character extension for closed subgroups of locally compact abelian groups to this diagonal; the ambient quotient has exponent $p$. This proves the assertion without claiming that $\alpha$ itself is Hecke. It applies both to sector changes and to changing $\xi$: the ratio of two extensions factors through the idèlic norm, since its kernel is the adelic norm-one torus. The norm is open onto its closed image by local norm theory and surjectivity on units almost everywhere. Extend the resulting character to $J_F$; it kills rational norms and its scalar correction is its $(-n)$-th power.

**Necessity.** In §1 choose $j$ with $e=jf$. Then $\sigma\otimes\beta^{-j}$ is invariant over $L/F$, hence descends to a unitary cusp $\rho$ of rank $k$ by Henniart, Theorem 2. The original $\pi$ is the automorphic induction of $\sigma$: by Theorem 3 its induction has the same base change and the entire fibre consists of twists fixing $\pi$. Thus its central character is
$$
 \omega_\pi=\epsilon_{L/F}^{\,k}\,\omega_\rho^{\,p}\,(\beta|_{J_F})^{jk},
$$
by the determinant of induced blocks at good primes and rank-one uniqueness. Here $\epsilon$ is the permutation sign, trivial for odd $p$ and raised to an even power for $p=2$. Since $p\mid k$, this is a $p$-th power. The sector correction just proved gives the same conclusion for $\chi$.

**Sufficiency.** Write the prescribed GL character in the chosen sector as $\chi\lambda_0^{-n}=\zeta^p$. With $\beta$ from §2, take a unitary cusp $\rho$ on $\mathrm{GL}_k/F$ remaining cuspidal over $K$ and having central character
$$
                 \omega_\rho=\zeta\,(\beta|_{J_F})^{-k/p}.
$$
Here is one construction. Take a cyclic extension of degree $k$ disjoint from $K$ (use a fresh totally ramified cyclotomic factor), and induce a character with prescribed scalar restriction and distinct unit labels above a prime split in the compositum, as in [the prescribed determinant argument](FIXED-CENTRE-SIGN-SPECTRUM.md#3-realization-at-a-prescribed-determinant). Include the inverse permutation sign in that scalar prescription. After base change to $K$ the same induction from the compositum has distinct conjugates by the unit labels, hence is cuspidal. Compatibility here follows already at good primes by restriction of induced parameters for disjoint extensions, then isobaric uniqueness.

Put $\sigma=\mathrm{BC}_{L/F}\rho\otimes\beta$. Its base change to $K$ is cuspidal, and $\sigma^s=\sigma\otimes\eta^f$ with $f\ne0$. Thus $\pi=\mathrm{AI}_{L/F}\sigma$ is cuspidal and has the required repeated block. Indeed its base change to $L$ is the distinct orbit sum by Theorem 3, which has a cuspidal preimage by Theorem 2 and only cuspidal preimages by Theorem 1. Its determinant is
$$
 \omega_\pi=\epsilon_{L/F}^{\,k}\,\omega_\rho^{\,p}\,(\beta|_{J_F})^k=\zeta^p:
$$
the permutation sign is trivial for odd $p$, and $k$ is even for $p=2$. The determinant formula follows cycle by cycle at good places and then by rank-one uniqueness. Take the all-plus member in the chosen sector. No finite-order extension of the knot character on idèles was assumed.

## 5. Examples

At trivial centre choose $\xi=1$. For $p=2$ use $\mathbf Q(\sqrt{13},\sqrt{17})$: both primes split in the other quadratic field, 2 is unramified and the field is totally real. For $p=3$ use the cubic subfields at conductors 7 and 181 from [§5 of the full-knot note](FULL-KNOT-CUSPIDAL-MULTIPLICITY.md#5-every-positive-integer-as-a-maximum). Thus **one and the same rank-nine group at trivial centre** has a constituent of multiplicity two here and one of multiplicity three from a free orbit.

For the same rank-nine group, choose a Dirichlet character of order three modulo 7 and extend it from scalar classes to $C_K$. Its restriction on units at 7 has no cubic root, since the residue unit group has order six and the principal units are pro-7. Taking the corresponding central character therefore excludes the repeated block while the free orbit still attains three. This excludes a **pattern**, not every other possible source of multiplicity two.

**Boundary.** This compares actual cuspidal occurrences subject to the companion restriction argument. It does not classify all block patterns or assert that a plain Galois parameter singles out an individual member. No Lean verification or novelty claim.
