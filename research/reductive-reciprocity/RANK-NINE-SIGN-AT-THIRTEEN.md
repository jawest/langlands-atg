# A rank-nine sign example: one prime removes the second copy

**Research draft for independent review.** The [sign alternative](INTERMEDIATE-ORBIT-SHEAR-OR-SIGN.md) actually occurs. In the three-distinct-block case one can keep the base group, trivial central character and the same strongly irreducible rank-three seed throughout. Use $3-\alpha$ to get multiplicity two; replace it by $-3-\alpha$ to get multiplicity one. For the candidate second sector the **only** failed test is at 13. The resulting global cusps are different; only the pass/fail pattern is being compared.

We use the [determinant-norm sector argument](FULL-KNOT-CUSPIDAL-MULTIPLICITY.md) and the [intermediate-orbit test (7)](https://github.com/jawest/langlands-atg/blob/4c855bd27a7635156515399b830062d262ac37d0/research/reductive-reciprocity/BIQUADRATIC-NORM-PACKETS.md#5-intermediate-orbits-and-a-finite-criterion-in-rank-four). Everything else below uses classical inputs. In particular the local verification does not need the seven-test criterion or the conjectural GL package.

## 1. A common cubic twist

Set $F=\mathbf Q$, $L=F(\alpha)$ for $\alpha=\zeta_7+\zeta_7^{-1}$, and let $K$ be the compositum of $L$ with the cyclic cubic field of conductor 181. The two conductors split in the opposite cubic, so all decomposition groups are cyclic. Put $U=\mathrm{Gal}(K/L)$ and write $\theta$ for a generator over $F$ on $L$. Let $\eta$ cut out $K/L$. The determinant-norm group is given by $\det g=N_{K/F}p$ in rank nine, modulo $(aI,a)$. Its knot has order three with [generator 7](WHITTAKER-SECTOR-FOURIER.md#6-three-concrete-readings-in-rank-nine).

We want a finite order Hecke character $\nu$ of $L$ with
$$
             \nu^\theta/\nu=\eta^d,\quad d\ne0\bmod3,\qquad
             (\nu|_{J_F})^3=1.
$$
Here are details ensuring both conditions.

* Every rational cube is a global norm from $K$. For $a\in F^\times$ seek the intermediate norm $a z/\theta z$. At nonsplit places of $L/F$ the vertical extension splits. At a split triple, order the places by precomposition with $\theta$; the additive vertical symbols of $a$ are all the same $y$. Prescribe the symbols of $z$ to be $(0,y,2y)$. Their sum is zero, so the finite list over all triples is realized by a single $z\in L^\times$ by the global Artin kernel for $K/L$. Now $a z/\theta z$ is a local norm everywhere, hence a global norm by the cyclic Hasse norm theorem. Its norm to $F$ is $a^3$.
* Extend a nontrivial cubic knot character to a continuous $\mu_3$-valued character $\lambda$ on $J_F$. Indeed rational local norms modulo cubes embed in the vector space of finite valuation vectors modulo three since signs are cubes. Extend the linear functional on that subspace and compose with valuations. No claim is made that $\lambda$ is Hecke.
* The character $\lambda\circ N_{K/F}$ **is** Hecke and invariant. Descend it to $\nu$ by cyclic descent for $K/L$. Its cube factors through $U$, so $\nu^9=1$. On scalar idèles $\nu(a)^3=\lambda(a)^9=1$. The conjugate ratio is a power of $\eta$ by the cyclic fibre theorem. If trivial, $\nu$ would descend once more, forcing $\lambda$ to agree on all idèlic norms with a Hecke character of $F$, impossible at 7.

This is the character shift used in the [repeated-block construction](REPEATED-BLOCK-MISSING-SECTOR.md#2-how-the-left-sector-changes-the-translation). Use the convention $\nu^\theta(x)=\nu(\theta x)$ throughout.

## 2. The seed and its two variations

Take $\Pi$ to be the unitary adjoint lift of Ramanujan's level-one form $\Delta$. It is cuspidal of rank three, with trivial determinant, unramified at every finite prime. Use [Gelbart–Jacquet, Theorem 9.3](https://numdam.org/item/10.24033/asens.1355.pdf#page=72); the form is not dihedral since a nontrivial quadratic self-twist must ramify somewhere at finite level. At any prime $q$ its Satake trace is
$$
                       \tau(q)^2/q^{11}-1\ne0
$$
since the Fourier coefficient $\tau(q)$ is an integer and $q^{11}$ is not a square.

For strong irreducibility take the trace-zero adjoint of Deligne's representation for $\Delta$ at a sufficiently large coefficient prime. By the open-image result recorded in [Loeffler, Theorem 2.2.2](https://arxiv.org/pdf/1411.1789#page=6), every finite-index restriction still has Zariski closure containing $\mathrm{SL}_2$ before taking the adjoint. The adjoint action on trace-zero matrices is irreducible. Its matching at good places follows from the ratio of the two Frobenius roots. In particular $\Pi$ stays cuspidal over $L$ and $K$: a nontrivial self-twist at either cyclic step would give the same finite self-twist on the Galois side by Chebotarev, impossible by Schur on the kernel. Apply [Henniart, Theorems 1–4](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5).

For $a=3$ or $-3$ let $\chi$ be the quadratic character of $L(\sqrt{a-\alpha})/L$ and put $\delta=\chi^\theta/\chi$. Define
$$
       \sigma=\mathrm{BC}_{L/F}\Pi\otimes\nu\delta,\qquad
       \pi=\mathrm{AI}_{L/F}\sigma.
$$
The minimal polynomial $X^3+X^2-2X-1$ gives norms $29$ and $-13$ respectively. Both primes split in $L$. Exactly one place above the indicated prime ramifies in the quadratic extension. Thus the three conjugates of $\delta$ have distinct ramification patterns there, still distinct over the odd-degree extension $K/L$. The conjugates of $\nu$ agree over $K$. The three upper blocks are therefore pairwise inequivalent by strong irreducibility and the no-self-twist argument. This proves cuspidality of the induction and places it in the intermediate orbit, not the repeated one. Its determinant is $(\nu\delta|_{J_F})^3=1$ by the induction determinant formula, since $\Pi$ has determinant one, the cubic permutation sign is trivial and $\delta$ is trivial on scalars.

## 3. Which sector can survive?

For the test (7), only a place $q$ with decomposition group $U$ matters. Then $q$ splits in $L$. Remove the common local parameter of $\Pi$ and the common twist $\nu$ **as notation**, not by cancelling a tensor factor. Write $P$ for that common parameter including the twist. The two sides to compare for sector $b$ are
$$
 \bigoplus_{i=0}^2 P\otimes\delta_i\eta^{(d-b)i},\qquad
 \bigoplus_{i=0}^2 P\otimes\delta_i\eta^{di+j},
 \qquad j\in\mathbf F_3,
$$
with all characters local at a chosen place, $\delta_i=\delta^{\theta^i}$ and the ordering as in (7).

The sector $b=d$ fails already at good primes. Take Frobenius trivial on the compositum of the three conjugate quadratic extensions over $L$ and nontrivial in $U$. This is possible by coprime degrees and Chebotarev (the compositum is normal over $F$). Then the three $\delta_i$ are trivial locally. The left trace is three times the nonzero trace of $P$; the right trace vanishes for every $j$.

For $b=2d$ the two progressions have opposite slopes. Whenever two of the $\delta_i$ agree as **local characters**, a reflection $i\mapsto h-i$ preserves all three labels, so reindexing and choosing $j=-dh$ identifies the sums. This works even for ramified $\eta$. At every prime of type $U$ away from the norm of $a-\alpha$, the three quadratic characters are unramified and hence take at most two possible values as characters. The only other possible ramification is at 2, inert in $L$. Infinity splits in $K$.

* For $a=3$, the prime 29 splits in $K$ ($29^{60}\equiv1\bmod181$), so there is no exceptional test. The multiplicity is **two**.
* For $a=-3$, the prime 13 is of type $U$ ($13^{60}\equiv132\bmod181$). It remains to show failure there.

## 4. The test at 13

The roots of the minimal polynomial modulo 13 are $7,8,10$. The residues of $-3-\alpha$ are therefore $3,2,0$. The first is a nonzero square, the second a nonsquare, and the third has valuation exactly one by the norm. Thus the three local $\chi_i$ are trivial, unramified quadratic and ramified quadratic in some order. The successive ratios $\delta_i$ are all distinct: one is unramified quadratic, and the two ramified ones differ by the unramified quadratic character.

Remove the common twist $\nu$ from both sides. The parameter of $\Pi$ is unramified and $\eta$ is unramified of exact order three. Start the indexing at the unique unramified label (reindexing only changes the allowed common translate). Comparing inertia-fixed subspaces forces $j=0$ by the nonzero trace of $\Pi$ on Frobenius. On the other two summands, evaluate at one Frobenius lift. Their quadratic values are opposite. If $\zeta$ is the primitive cube root given by $\eta^d$ on this lift, the trace difference, up to sign, is
$$
              2(\zeta-\zeta^{-1})(\tau(13)^2/13^{11}-1)\ne0.
$$
Hence the candidate fails exactly here and the multiplicity is **one**. This argument checks the whole local obstruction rather than dividing by an arbitrary representation in a representation ring.

**Scope.** Take the all-plus member to obtain actual occurrences under the linked sector argument. We have not changed a single local component of one global GL cusp while keeping all the others fixed. The two examples have different inducing characters; it is the second-sector test that changes at exactly one place. This is not an end-to-end formal verification or a priority claim.