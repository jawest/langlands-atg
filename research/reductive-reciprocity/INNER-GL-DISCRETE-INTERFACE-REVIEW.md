# A string identifies the discrete point's support, not every point over it

**Semantic review of [the inner GL Lean candidate, ff617e8](https://github.com/jawest/langlands-atg/tree/ff617e87233560d05cadac02a317304009f89747/lean/inner-gl).** Keep the finite decoder. Do not instantiate the discrete interface as written. This concerns the hypothesis supplied to a formal implication, not a gap in [the mathematical statement, §6](INNER-GL-FULL-CLOSURE.md) or an alleged kernel failure.

## 1. A counterexample already on split GL₂

Write $s(\pi)$ for the essentially cuspidal support of an irreducible automorphic subquotient. At a fixed rank let $P(S)$ mean that $S$ is the string of $h>0$ inner cusps obtained by starting at one exponent and advancing by the minimal length $K$ each time, for one unitary seed.

[`BRDiscrete.support_iff` and `unique`](https://github.com/jawest/langlands-atg/blob/ff617e87233560d05cadac02a317304009f89747/lean/inner-gl/InnerGLInterface/Spectral.lean#L27-L30) together say

1. $\mathrm{Disc}(\pi)\iff P(s(\pi))$ for **every** $\pi$;
2. two discrete points of the same support coincide.

Hence the **whole** fibre over a string has at most one point. This fails for the intended domain, even on an algebraic support.

Take $F=\mathbf Q$, $d=1$, $m=2$, $\rho=1$, $K=1$, $h=2$ and $S=\{1,\nu\}$, with $\nu$ the normalized norm. The normalized induction of $\nu$ and $1$ is the half-norm twist of that of $\nu^{1/2}$ and $\nu^{-1/2}$. Take the following two restricted tensor products:

* $\pi_0=\nu^{1/2}\circ\det$, the essentially discrete point (untwist to the constant representation).
* $\pi_p$ equals $\pi_0$ everywhere except at one finite prime $p$. There replace its character by $\mathrm{St}_2\otimes(\nu_p^{1/2}\circ\det)$.

Both local choices occur in that reducible principal series. The two products are automorphic in the constituent sense by [Langlands, Lemma 1 and Proposition 2](https://publications.ias.edu/sites/default/files/on-the-notion-of-an-automorphic-representation_rpl.pdf); at infinity both have infinitesimal exponents $0,1$. They have the same support and are inequivalent at $p$ (different monodromy ranks). Only $\pi_0$ is essentially discrete: the discrete quotient for this string is unique by [Badulescu–Renard, §18, especially Proposition 18.2(c)](https://arxiv.org/pdf/0905.4143#page=44). The contradiction with the two fields already follows from the existence of two different constituents. This example uses inner GL including the split case, **not** the determinant-one PGL condition.

## 2. A minimal repair

The correct equivalence is at the level of **supports**, with the rank condition made explicit:
$$
 P(S)\ \land\ \mathrm{rank}(S)=m
 \quad\Longleftrightarrow\quad
 \exists!\,\pi,\quad \mathrm{Disc}(\pi)\ \land\ s(\pi)=S .
$$
Here discreteness allows a real norm twist. Use three fields: necessity for a given discrete member, existence of a discrete witness over every rank-correct string, and uniqueness among discrete witnesses of the same support.

* [`discrete_param`](https://github.com/jawest/langlands-atg/blob/ff617e87233560d05cadac02a317304009f89747/lean/inner-gl/InnerGLInterface/Spectral.lean#L42-L50) uses only necessity.
* In [`discrete_exists`](https://github.com/jawest/langlands-atg/blob/ff617e87233560d05cadac02a317304009f89747/lean/inner-gl/InnerGLInterface/Spectral.lean#L75-L90) keep the rank calculation. Rewrite the proposed support by `spaced_support` and take the **discrete witness** from the new existence field. Do not take an arbitrary witness from `support_exists` and declare it discrete. The algebraicity and uniqueness steps then apply to the selected point. This is a repair specification, not a tested Lean patch.

For the final interface identify the selected point with the actual inner Speh quotient and its local decorations. Counting one isomorphism class is not by itself a multiplicity-one theorem for an embedded spectral space.

## 3. Two other checks before instantiation

* **Start versus centre.** [`Global.lean`](https://github.com/jawest/langlands-atg/blob/ff617e87233560d05cadac02a317304009f89747/lean/inner-gl/InnerGLInterface/Global.lean#L56-L93) describes `antecedent ρ x` by the centre $x$, but tests algebraicity using the start $x$. Use the start convention of (2) throughout: the split input is $\mathrm{MW}(\rho,K)\nu^{x+(K-1)/2}$. At $K=2$, $x=0$, $\rho=1$, the unshifted centre gives exponents $-1/2,1/2$, whereas the corrected start gives $0,1$. A quaternion division form supplies this test. The abstract field can be interpreted correctly; its comment needs the shift.
* **What determines $K$?** The existential list in `minLen_eq` is unrelated to `D.loc` or the corresponding seed. Indeed for any $K>0$ a synthetic place of index $K$ with one block $(p,b)=(1,1)$ has computed length $K$. Tie the list to the actual nonsplit places, including real ones, and to the seed's blocks. Similarly state the valid domain of [`BRCompatibility.compatible_iff`](https://github.com/jawest/langlands-atg/blob/ff617e87233560d05cadac02a317304009f89747/lean/inner-gl/InnerGLInterface/Local.lean#L58-L63): the positive-length, appropriate unitary/block inputs of §15 are not a theorem about arbitrary irreducibles at length zero. Restrict the seed surjectivity statement to the same rank range as the geometric orbits, or enlarge the orbit universe.

## 4. What was checked

The submitted manifest names the stated GL and Mathlib pins. The audit lists 64 declarations. An independent finite enumeration gave **436 of 1,074** accepted division windows and **74 of 5,103** accepted centred windows, with no discrepancy against direct construction. For division, enumerate starts in $\{0,1,2\}^{N-K+1}$ and compare the resulting strings to leftmost subtraction on all ternary windows of lengths 1 through 5, $1\le K\le\min(3,N)$. For centred windows on $[-2,2]$, use doubled centres $-3,\ldots,3$ and $K=1,2,3$; compare direct centred-interval sums with symmetry and outward differences. Coefficients above two cannot contribute to a ternary target.

These are independent arithmetic checks, **not** an independent Lean replay. Require a clean pinned replay and an audit that fails if the expected declarations are missing, not only if a printed axiom is disallowed. The GL seed objects and comparison, the actual local and global bridges and the full decorated theorem still require instantiation. This review changes neither full-case meter.
