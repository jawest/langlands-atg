# One exterior, one whole local tuple, 28 global classes: a two-sided test

**Proposed theorem for review.** This extends the [split SL₄ example](split-sl4-projective-ambiguity.md) from a reconstruction ambiguity to a test of actual reciprocity. It uses classical results on base change, automorphic induction and restriction, not the gln or arithmetic tensor curve manuscripts. It is not Lean-verified. There is close prior work by Blasius and Lapid; no novelty claim is intended.

## 1. A precise target on a finite-image locus

Fix a prime $p$, $a\ge1$, $n=p^a$, and a totally real Galois extension $E/\mathbf Q$ with $B=\mathrm{Gal}(E/\mathbf Q)\simeq\mathbf F_p^{2a}$ and cyclic decomposition groups everywhere. Fix a global Whittaker datum on split $\mathrm{SL}_n$. For a good rational prime $v$, prescribe the following semisimple class in $\mathrm{PGL}_n$:

* the identity if $v$ splits completely in E;
* otherwise the class with the p-th roots of unity as eigenvalues, each repeated $n/p$ times.

Call the almost-everywhere prescription $x$. Labelled elements of B are **not** quotiented by automorphisms of B. Compare three sets:

1. Continuous projective $\ell$-adic homomorphisms of $\Gamma_{\mathbf Q}$ into $\mathrm{PGL}_n(\overline{\mathbf Q}_\ell)$ with reductive Zariski closure and exterior $x$, up to global conjugacy, using a fixed coefficient identification.
2. Unitary GL cusps with projective exterior $x$, up to global idele class twist.
3. Nondegenerate alternating pairings $B\times B\to\mu_p$.

**Claim.** These three sets are in bijection. All maps in (1) factor through B, are geometric, and have the same entire local parameter at each place. The GL cusps in (2) restrict to a common fixed-datum generic cuspidal type $\sigma$ of $\mathrm{SL}_n(\mathbf A_{\mathbf Q})$. Its **total cuspidal multiplicity** equals
$$
 \frac{|\mathrm{GL}_{2a}(\mathbf F_p)|}{|\mathrm{Sp}_{2a}(\mathbf F_p)|}
 =p^{a(a-1)}\prod_{j=1}^a(p^{2j-1}-1).
$$
Every such ambient orbit gives one embedded copy. This does not say that every line in the resulting multiplicity space is distinguished, or that all members of all packets occur. The statement concerns cuspidal multiplicity, not a classification of all automorphic subquotients.

For $p=2,a=2$ use $E=\mathbf Q(\sqrt{13},\sqrt{17},\sqrt{53},\sqrt{433})$ as in the [explicit construction](split-sl4-projective-ambiguity.md#the-number-field). Then the number is **28**, not merely a lower bound. The pole argument below is quite different from the regular infinity argument in the [quaternion case](QUATERNION-CLASSICAL-EXACT.md): here repetitions are **forced**, not excluded.

## 2. Exhausting the arithmetic side

Use the conjugation action on the whole matrix algebra, including the scalar line. Its trace on a semisimple lift A is $\mathrm{tr}(A)\mathrm{tr}(A^{-1})$. At the prescribed good classes this is $n^2$ on the identity of B and zero elsewhere. The representation is semisimple by reductivity. Chebotarev and Brauer–Nesbitt identify it with the regular representation of B inflated to the absolute Galois group. Since conjugation is faithful on the projective group, the original projective map factors faithfully through B. In particular the image is finite and all finite monodromy operators are zero.

The invariant algebra is one-dimensional. The commutator of lifts is a well-defined alternating pairing on B; its radical maps to scalars, since a lift of a radical element would belong to that invariant algebra. It is therefore nondegenerate. Conversely, choosing a symplectic basis gives a projective representation on a tensor product of $a$ copies of the p-dimensional clock-and-shift space. The two generators on each factor act by cyclic translation and the diagonal of consecutive powers of a primitive p-th root, with the order chosen to give the prescribed commutator. The $n^2$ monomials are a matrix basis. For uniqueness, normalize the generator lifts to have p-th power one. Their relations present the same matrix algebra: reordering gives dimension at most $n^2$, and the exhibited model attains it. Any other dimension-n realization is conjugate. A nonidentity element has eigenvalues invariant under multiplication by a primitive p-th root by conjugating with a partner, giving exactly the required class. Symplectic bases give the count in §1.

On a cyclic decomposition group a generator suffices for conjugating the entire restriction, even at a ramified prime. At infinity the projective map is trivial. This explains why individual local maps cannot recover the global pairing.

## 3. Constructing the GL cusps

Lift each projective map to a finite linear representation R by [Tate's vanishing with trivial $\mathbf Q/\mathbf Z$ coefficients](https://arxiv.org/pdf/1207.6724#page=5), applied to the scalar multiplier of the clock-and-shift lifts. A continuous trivializing cochain into the discrete roots of unity has finite image. Different lifts differ by a character.

For a maximal isotropic subspace I the preimage of I acts by commuting finite matrices. A simultaneous eigenline gives a character over $M=E^I$, and induction has degree $[M:\mathbf Q]=n$. By irreducibility and Frobenius reciprocity this induction is R. Induce the corresponding Hecke character automorphically up a tower of degree-p cyclic steps. Intermediate inductions remain irreducible on the finite Galois side by transitivity and irreducibility of the final induction. Their noninvariance passes to the automorphic side by good-place compatibility and Chebotarev. Thus the automorphic induction is cuspidal with the prescribed local linear parameters, by [Henniart, Theorems 1–5, §2.6 and the final remark of §3.7](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5).

If two resulting cusps are twists, determinants force the twist to have finite order since both central characters do. Rank-one reciprocity and Chebotarev then give isomorphic linear lifts up to a character. Thus distinct pairings give distinct twist orbits. Conversely choices of lift or inducing flag give the same orbit by strong multiplicity one.

## 4. Excluding all other GL cusps

Take **any** unitary GL cusp P with projective exterior $x$. Normalize by a global norm twist to have central character trivial on positive reals. Base-change up a tower of $2a$ cyclic degree-p extensions to E. The result $P_E$ is a unitary isobaric sum. Base change can be taken through any intermediate field: the unramified prescription and strong multiplicity one identify the results.

At almost every prime of E the Satake class of $P_E$ is scalar. Indeed the residue degree of a good rational prime in E is one in the split case and p otherwise. Hence
$$ L^S(s,P_E\times P_E^\vee)=\zeta_E^S(s)^{n^2}.$$
Write $P_E=\boxplus_i m_i\tau_i$ with distinct unitary cusps $\tau_i$ of degrees $d_i$. By the [classical Rankin–Selberg pole bound](https://arxiv.org/pdf/math/0007203#page=49),
$$n^2\le\sum_i m_i^2\le(\sum_i m_i)^2\le(\sum_i m_i d_i)^2=n^2.$$
Equality forces a **single character** $\lambda$ repeated n times. It is B-invariant by uniqueness, and finite: $\lambda^n$ is the base change of the normalized central character, which has finite order over $\mathbf Q$.

Regard $\lambda$ as a finite character of $\Gamma_E$. Its invariance defines an alternating commutator pairing on B by evaluating $\lambda$ on commutators of lifts. Choose a maximal isotropic subspace I, now allowing degeneracy. Then $|I|\ge n$. The character extends to a finite character $\tilde\lambda$ of $\Gamma_M$ for $M=E^I$: modulo its kernel the preimage of I is finite abelian by isotropy, and a complex character of a subgroup extends. Twist $P_M$ by the inverse of the corresponding Hecke character. Its base change to E is n copies of the trivial character.

**Why there is no hidden higher-rank constituent.** At an intermediate field K between M and E suppose all constituents above K in the next cyclic step are characters factoring through the Galois group of E over that upper field. These characters are invariant under the cyclic step because $E/M$ is abelian. A cuspidal constituent downstairs cannot split into p **distinct conjugates**, the only noncuspidal possibility for the base change of a cusp at that step. It must itself be a character. That character factors through $\mathrm{Gal}(E/K)$ because its restriction to E is trivial. Descend inductively from E to M. Thus $P_M$ has n character constituents counted with repetition, all finite.

On the other hand $P_M$ can have at most $[M:\mathbf Q]=n^2/|I|\le n$ constituents, since at each cyclic step one cusp produces at most p. Equality is forced. In particular $|I|=n$, the pairing is nonsingular, and every step from $\mathbf Q$ to M splits maximally. Reverse these steps: any child induces back to its parent by the cyclic fibre theorem, the potential order-p twist fixing the split parent. Starting with one character at M gives P by automorphic induction. Its corresponding linear Galois induction is irreducible: invariance at any step would contradict the distinct automorphic children by unramified compatibility and strong multiplicity one. On $\Gamma_E$ this induction is scalar $\lambda$, so its projectivization is one of the pairings counted in §2. No Galois attachment for an unknown general cusp was used.

## 5. Count the actual copies

Use [the orbitwise restriction argument, §1](QUATERNION-CENTRAL-PROFILE.md#1-why-counting-twist-orbits-counts-embedded-copies) at $d=n$; then $J/C$ is just $\mathrm{SL}_n$ and the auxiliary character is determined by the inverse GL central character. One can equivalently use the determinant quotient directly. Since local projective maps agree, their linear lifts differ locally by characters and local GL compatibility gives the same fixed-datum generic constituent. Conversely every orbit contributing that constituent is locally twist-equivalent, hence has exterior $x$. Each orbit contributes exactly one copy by GL Whittaker uniqueness and the bounded restriction and density argument. This proves the count.

## 6. Fields and provenance

For general p one can choose successive primes $q_i\equiv1\bmod 2p$ and the degree-p subfields of $\mathbf Q(\zeta_{q_i})$. Require each new prime to split in all earlier subfields and all earlier primes to be p-th powers modulo it, by splitting completely in the compositum with the Kummer fields of their p-th roots and $\mu_{2p}$. Chebotarev permits this. The cyclotomic factors have independent prime conductors, so their compositum has the desired degree. Each ramified prime splits in the other factors and all remaining finite primes are unramified, proving local cyclicity.

[Blasius (1994)](https://link.springer.com/article/10.1007/BF02937513) used Heisenberg representations for higher multiplicities; [Lapid (1999)](https://link.springer.com/article/10.1007/BF02773481) specifically treats packets induced from Hecke characters on abelian or prime-power extensions. Treat this example as a benchmark, not a priority claim, pending a theorem-level comparison with that literature. The existing Lean certificate checks the finite rank-four calculation, not the foregoing arithmetic or spectral arguments.
