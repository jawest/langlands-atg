# Nonparallel Hilbert weights: deplete at the bad primes, then shift

**Proposed proof for independent review.** This replaces the integrality assumption (N-int) of [the Hilbert shift note](https://github.com/jawest/langlands-atg/blob/cc413d08e7147fadd8c4938c903571c7efa8196b/research/reductive-reciprocity/F4-HILBERT-SHIFT.md) by a change of level. The trace character and the placement of the different are important at 2. The multiplier is [the level-one form](F4-LEVEL-ONE-SHIFT.md), not a normalized zeta value.

## Statement

Let $F$ be totally real. Let $f$ be a primitive Hilbert cusp eigenform of level $\mathfrak n$, finite-order central character $\chi$, and weights $k_\tau\ge2$ all of the same parity. Fix a dyadic comparison. First replace $f$ by its coefficient conjugate $f^\sigma$ giving the desired positive residual Frobenius twist; **all weights and characters in the proof refer to the conjugated form**. Put
$$
 k_0=\max_\tau k_\tau,\qquad v_\tau=(k_0-k_\tau)/2,\qquad
 S=\{\mathfrak p:\mathfrak p\mid 2\mathfrak n\mathfrak d\},\qquad
 \mathfrak n'=\mathfrak n\prod_{\mathfrak p\in S}\mathfrak p^2
$$
where $\mathfrak d$ is the different. For every sufficiently divisible positive parallel shift $w$ (a multiple of a sufficiently large power of 2), the claim is that a primitive form of weight $k+w\mathbf 1$, conductor dividing $\mathfrak n'$ and the same finite-order central character has the same semisimplified dyadic residual representation as the conjugated form.

Use the classical Hilbert newform, Galois representation and coefficient conjugation inputs in the normalization below. Specifically the good Frobenius polynomial has trace $C(\mathfrak q)$ and determinant $\chi(\mathfrak q)N\mathfrak q^{k_0-1}$ in arithmetic Frobenius convention. For the initial form only integrality at ideals prime to $S$ is required. The conclusion about residual representations uses these inputs; the coefficient and level calculation is separate from the December exceptional-group claims.

## 1. The local operator in two coordinates

Use [Raghuram–Tanabe, §4.1, (4.1)–(4.4)](https://arxiv.org/pdf/1102.1864#page=26) for the different-conjugated compact and Fourier indices. Write $D$ for a local generator of $\mathfrak d$, $\varpi$ for a uniformizer, $t$ for a local generator of the chosen narrow representative $\mathfrak t$ and $\psi$ for the trace character of conductor $D^{-1}\mathcal O$. Choose integral representatives prime to $S$. Use the adelic section with component representative $\mathrm{diag}(t^{-1},1)$ in different-conjugated coordinates, i.e. $x_\nu^{-\iota}$ in (4.2). If using $\mathrm{diag}(1,t)$ instead, multiply its Fourier coefficients by $\chi(t)^{-1}$ to return to our section, since the two representatives differ by the finite central idele $t$. Choose the unit-ideal representative to be one. This change is by a root of unity, is compatible with coefficient conjugation, and is trivial on the multiplier. Fix the finite-order central character throughout.

| Compact convention | Upper lattice | Variable in $\psi(yu)$ at coefficient $\xi$ | Average over $u$ |
|---|---|---|---|
| Different in compact | $D^{-1}\mathcal O$ | $\xi/t$ | $\varpi^{-1}D^{-1}\mathcal O$ |
| Standard $K_0$ | $\mathcal O$ | $\xi/(tD)$ | $\varpi^{-1}\mathcal O$ |

Indeed conjugating the standard compact by $\mathrm{diag}(D^{-1},1)$ gives the first compact, with lower entries divisible by $\varpi^nD$, $n=\mathrm{ord}_{\mathfrak p}(\mathfrak n)$. Moving this diagonal into the representative gives the second row. In either convention the normalized right unipotent average $A_{\mathfrak p}$ multiplies the coefficient by the indicator of $\xi/t\in\varpi\mathcal O$, by additive character orthogonality. Thus $1-A_{\mathfrak p}$ removes the indices divisible by $\mathfrak p$ in $\mathfrak m=(\xi)\mathfrak t^{-1}$. The sign convention for $\psi$ does not affect the indicator.

**Negative control.** In the second row using the first row's averaging lattice instead tests $\xi/t\in\varpi D\mathcal O$ because the annihilator of $\varpi^{-1}D^{-1}\mathcal O$ is $\varpi\mathcal O$, so $\xi/(tD)$ must lie in $\varpi\mathcal O$. Over $\mathbf Q_2(\sqrt2)$ the different has valuation three. This error would leave valuations 1, 2 and 3 **undepleted**. The reverse mismatch deletes even unit indices.

## 2. The new level

In standard coordinates the upper integral unipotents commute with the average, and diagonal units normalize it, so their character is unchanged. For $u\in\varpi^{-1}\mathcal O$ and $c\in\varpi^{n+2}\mathcal O$ one has
$$
 n(-u)\begin{pmatrix}1&0\\c&1\end{pmatrix}n(u)
    =\begin{pmatrix}1-uc&-u^2c\\c&1+uc\end{pmatrix}.
$$
This belongs to the old $K_0$ and has trivial character: both diagonal entries are one modulo $\varpi^{n+1}$, and for $n=0$ the old level is hyperspecial. These generators suffice by triangular elimination since the new lower-left entry is in the maximal ideal. Hence the new exponent is **at most** $n+2$. The determinant group is still all local units. Right translations preserve cuspidality and central character, and commute with good Hecke operators elsewhere.

Apply all the commuting deletions in characteristic zero, writing $f^\circ$ for the result. Its normalized coefficients are the original ones away from $S$ and zero otherwise. In particular its unit-ideal coefficient is one. We have not divided by an even residue cardinality on an integral lattice.

## 3. The product and the good Hecke formula

Write $N$ for absolute ideal norm. For any positive index $\xi$ on the component $\mathfrak t$, normalize by
$$
 c(\mathfrak m)=a_{\mathfrak t}(\xi)\xi^{-k/2},
 \qquad C(\mathfrak m)=N\mathfrak m^{k_0/2}c(\mathfrak m)
 =a_{\mathfrak t}(\xi)\xi^v(N\mathfrak t)^{-k_0/2}.
$$
Here powers of an element with a vector exponent mean a product over real embeddings. The second normalization is the algebraic one; see [Raghuram–Tanabe, Proposition 4.18](https://arxiv.org/pdf/1102.1864#page=36). For parallel weight it agrees with the [component normalization of Dasgupta–Kakde](https://arxiv.org/pdf/2010.00650#page=5).

Let $V_w$ be the trivial-character multiplier of [Dasgupta–Kakde–Silliman–Wang, Theorem 3.2 and Appendix A](https://sites.math.duke.edu/~dasgupta/papers/Brumer-Stark-Z.pdf#page=35) at precision one and prime 2. In $g=f^\circ V_w$ the shift does not change $v$. The term at $\xi$ from the constant of $V_w$ is $C(\mathfrak m,f^\circ)$ times a normalized constant congruent to one. Each other term is
$$
 (\xi/\xi_1)^v C(\mathfrak m_1,f^\circ) C(\mathfrak m_2,V_w),
 \qquad \xi_1+\xi_2=\xi,\qquad \mathfrak m_i=(\xi_i)\mathfrak t^{-1}.
$$
For a nonzero term $\xi_1$ is a unit at **all** dyadic places while $\xi$ is integral. Consequently the first factor is dyadically integral, the second is integral and the third is even. This also proves the congruence at deleted output indices. The component norm factors cancel exactly. We have obtained $C(g)\equiv C(f^\circ)$ coefficientwise modulo the dyadic maximal ideal.

To see the Hecke scaling directly, at $\mathfrak q\notin S$ put $Q=N\mathfrak q$. In the above section the finite Whittaker coefficient at $\mathrm{diag}(y,1)$ with ideal $(y)=\mathfrak m$ is $c(\mathfrak m)$ after stripping the archimedean Whittaker function. Indeed write $y=\xi t^{-1}u$ with $u$ a finite unit. The factor $\mathrm{diag}(u,1)$ acts trivially in the lower-right character convention. In the classical expansion the archimedean factor at the positive index contributes $\xi^{k/2}$, giving precisely the division in $c$. Nonintegral ideal coefficients are zero by upper unipotent invariance.

Use the unscaled double coset in [Raghuram–Tanabe (4.5)–(4.6)](https://arxiv.org/pdf/1102.1864#page=28). For integral $\mathfrak m$ its $Q$ upper-triangular terms have phase one and give $Q c(\mathfrak m\mathfrak q)$; the term with lower-right uniformizer gives $\chi(\mathfrak q)c(\mathfrak m/\mathfrak q)$ by the central character. Thus multiplying the operator by $Q^{k_0/2-1}$ gives
$$
 C(\mathfrak m,T_{\mathfrak q}^{\rm alg} f)
 =C(\mathfrak m\mathfrak q,f)
  +\chi(\mathfrak q)Q^{k_0-1}C(\mathfrak m/\mathfrak q,f).
$$
For $g$ replace $k_0$ by $k_0+w$. Since $Q$ is odd the two formulas agree after reduction. This is why using the unscaled operator in only one weight would be an error.

## 4. Lift and scope

Use the integral coefficient module of cusp forms in the new weight, central character and level $\mathfrak n'$ over a sufficiently large dyadic coefficient field. Equivalently work in the span of the good algebraic Hecke translates of $g$: its coefficients lie in a single finite extension by the product formula and recurrence, and selecting finitely many separating coefficients bounds its dimension by the characteristic-zero cusp space dimension. The integral submodule embeds into finitely many copies of the coefficient DVR. It is free and stable by the displayed formula. The class of $g$ is nonzero and a common eigenvector modulo the maximal ideal. Apply [Deligne–Serre, Lemme 6.11](https://www.numdam.org/item/ASENS_1974_4_7_4_507_0/) and pass to a primitive constituent as in the [parallel argument](F4-LEVEL-ONE-SHIFT.md). The good traces and determinants agree modulo the maximal ideal, so Chebotarev and Brauer–Nesbitt give the claimed semisimplification. No equality at the bad primes or unchanged conductor is claimed.

For the principal $F_4$ application take the positive third twist and $w$ larger than three times the largest original label. Then the shifted three-dimensional label exceeds the largest original seven-dimensional label at every embedding, even if conjugation permutes the weights. In the nonsolvable residual case the shifted form cannot be CM. This supplies a candidate regular end under the same projective companion inputs as before. It does **not** prove the $D_5$ or $E_6$ rank comparisons. It says nothing about nonparitious weights.
