# A level-one substitute for the zeta condition in the F₄ shift

**Proposed corollary for review.** In the [parallel-weight argument](https://github.com/jawest/langlands-atg/blob/cc413d08e7147fadd8c4938c903571c7efa8196b/research/reductive-reciprocity/F4-HILBERT-SHIFT.md) one needs a form congruent to one, not necessarily an Eisenstein series. Theorem 3.2 of Dasgupta, Kakde, Silliman and Wang supplies exactly this form at 2. This removes the condition on special values of $\zeta_F$ **for existence of a sufficiently large shift**. It does not produce the smallest shift, nor does it evaluate a patched rank.

## 1. The input, including the prime 2

Use [*The Brumer–Stark conjecture over ℤ*, Theorem 3.2, p. 35](https://sites.math.duke.edu/~dasgupta/papers/Brumer-Stark-Z.pdf#page=35), with [Appendix A.3–A.5, especially p. 136](https://sites.math.duke.edu/~dasgupta/papers/Brumer-Stark-Z.pdf#page=136). The authors trace this input to Silliman, Theorem 8.10. For a totally real field $F$, take $p=2$ and precision $m=1$. For all positive multiples $w$ of a sufficiently large power of two we get a parallel-weight form
$$
 V_w\in M_w(1,\mathbf Z_2,1),\qquad V_w\equiv1\pmod 2.
$$
In particular the normalized constant is one modulo 2 on **every narrow component**, and the normalized positive coefficients vanish modulo 2. The source also controls every cusp. There is no unramified-at-2 restriction on $F$ in this input. For $\mathbf Q$ one may instead use powers of $E_4$.

Two details matter. Their proof takes an even power for $p=2$ and uses an auxiliary prime-to-$p$ level only temporarily. It raises the congruence precision before taking a trace and averaging diamond translates, allowing for the valuation of the denominator. Merely dividing a mod-2 trace by an even degree would not work. The output has level one and trivial character. The appendix proof actually gives coefficients over $\mathbf Z_{(2)}$; alternatively all the following linear algebra can be done over a finite extension of $\mathbf Q_2$.

## 2. A parallel-weight congruence over every totally real field

Let $f$ be a primitive Hilbert cusp eigenform over $F$ of parallel weight $k\ge2$, level $\mathfrak n$ and finite character $\psi$ with the corresponding infinity sign. Fix a dyadic comparison and take a coefficient conjugate $f^\sigma$ inducing the positive $j$-fold Frobenius twist in the residue field. Write $\lambda$ for a prime of the enlarged coefficient field above 2.

**Claim.** For every sufficiently divisible positive $w$ as above there is a primitive $b$ of parallel weight $k+w$, conductor dividing $\mathfrak n$ and the same central character in the finite-order normalization as $f^\sigma$, with
$$
        \bar\rho_b^{\rm ss}\simeq
                (\bar\rho_f^{(j)})^{\rm ss}.
$$
Here we use the usual characteristic-zero Hilbert eigenform inputs on coefficient integrality, Galois conjugation, newforms and Galois representations listed in [§§0–1 of the shift note](https://github.com/jawest/langlands-atg/blob/cc413d08e7147fadd8c4938c903571c7efa8196b/research/reductive-reciprocity/F4-HILBERT-SHIFT.md). No residual irreducibility is required for the congruence.

**Proof.** Put $g=f^\sigma V_w$. It is cuspidal and has character $\psi^\sigma$. For [the component normalization, §§2.1–2.5](https://arxiv.org/pdf/2010.00650#page=4), the two parallel weight factors in the denominator multiply to the factor for weight $k+w$. On a given component the constant of the cusp form vanishes. The other constant is one modulo 2, and each convolution term with two positive indices contains an even coefficient of $V_w$. Thus $g$ and $f^\sigma$ agree modulo $\lambda$ in every normalized ideal coefficient. In particular the unit-ideal coefficient of $g$ is a unit.

In the new weight take the module of cusp forms of this level and character with integral normalized coefficients at all positive ideals. A finite set of coefficients separates the finite-dimensional characteristic-zero space, so this module embeds in a finite free module over the coefficient DVR and is itself finite free. Moreover a form in it with all coefficients in $\lambda$ belongs to $\lambda$ times the module, by division. These facts suffice without a spanning assertion.

For $\mathfrak q\nmid 2\mathfrak n$ the two terms of the Hecke formula use the coefficient at $\mathfrak m\mathfrak q$ and that at $\mathfrak m/\mathfrak q$ multiplied by $\psi^\sigma(\mathfrak q)N\mathfrak q^{k+w-1}$. This preserves the module. Since the norm is odd, the same formula modulo $\lambda$ holds with $w$ omitted. Thus the nonzero reduction of $g$ is a simultaneous eigenvector away from $2\mathfrak n$. Apply [Deligne–Serre, Lemme 6.11](https://www.numdam.org/item/ASENS_1974_4_7_4_507_0/) and pass to the corresponding newform. Its Frobenius traces and determinants agree after reduction away from $2\mathfrak n$; using both coefficients of the characteristic polynomial matters in characteristic two. Chebotarev and Brauer–Nesbitt give the claim.

## 3. Consequence and boundary for F₄

For the principal witness of a non-CM form take $j=3$, put $n=k-1$ and choose $w>2n$. In the nonsolvable projective residual case the shifted representation cannot be dihedral, and distinct Hodge–Tate weights exclude finite projective image. Under the companion and image identifications of the shift note use the two orthogonal summands
$$
   (\mathrm{Sym}^2\rho_b\otimes\det(\rho_b)^{-1})
   \ \oplus\
   (\mathrm{Sym}^6\rho_f\otimes\det(\rho_f)^{-3}).
$$
Their residual class is the required twisted three plus the original seven. The absolute labels $n+w,3n,2n,n,0$ are distinct. The adjoint projections cannot form a graph since their labels differ. This supplies the regular $3+7$ endpoint without a zeta-value condition. For solvable residual image the separate trivial-class argument after a solvable tower remains available.

This is a way to **propose a shorter diagram** in the conditional arithmetic transfer problem, not an unconditional transfer theorem. The new endpoint needs its own $D_5$ rank comparison, and the exceptional $E_6$ Levi comparison is still required. [Hypothesis 65.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52107-L52135) does not give a classical calibration at an arbitrary new endpoint. No $D_{10}$ or $D_{15}$ calculation is needed if those two reduced comparisons hold.

For nonparallel weights $V_w$ can also replace the Eisenstein multiplier in the [depletion proposal](F4-DEPLETE-BEFORE-SHIFT.md). That replacement alone does not justify the integral convolution, level or character assertions for the depleted vector. The parallel result above does not depend on them.
