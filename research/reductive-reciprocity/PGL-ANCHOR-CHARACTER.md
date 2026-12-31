# A central character from one anchor vector

**Mathematical follow-up to [scalar transport](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/ScalarTransport.lean#L95).** This is a proof and implementation plan, not a new Lean build. The [status table](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/DEPENDENCIES.md#L163) suggests that the nonzero-weight forward direction needs a global Schur lemma. It does not. Two different arguments are useful: the first constructs a character with no specified weight, the second identifies a prescribed weight directly and is the shorter path to the PGL theorem.

## 1. Scalarity is a linear relation on a pair

Let $P=(W\subsetneq V)$ be a pinned representation and write $R(z)$ for right translation by the corresponding scalar matrix. Suppose that for every **finite** idèle $b$ there exists a number $d_b$ such that $(R(b)-d_b)V\subset W$. No compatibility of the choices is assumed.

**Claim.** There is a unique continuous idèle class character $\Omega$ with $(R(z)-\Omega(z))V\subset W$ for every idèle $z$.

Choose $f_0\in V\setminus W$. For $f\in V$ put
$$
 U_f=(W\times W)+\mathbf C(f_0,f).
$$
For every finite $b$ we have $(R(b)f_0,R(b)f)\in U_f$. In `scalar_interp` take both representations to be $P$, the vectors $f_0,f$, the linear map to be projection onto the pair (forget the last coordinate), and the submodule to be $U_f$. Then for **every** $z$
$$
 (R(z)f_0,R(z)f)\in U_f.
$$
Taking $f=f_0$ first gives a coefficient. For any other $f$, the first coordinate forces the identical coefficient: a nonzero multiple of $f_0$ cannot belong to $W$. This produces $\Omega(z)$ without choosing a common approximating sequence for all vectors. It is the **diagonal line**, not the product of the two individual lines, that encodes simultaneity.

* [Scalar stability](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/ScalarTransport.lean#L212) lets us compose the congruences. Uniqueness gives multiplicativity, value one at the identity and hence nonvanishing. Principal points act trivially by rational invariance.
* On the finite idèles, the stabilizer of $f_0$ contains an open neighbourhood of one by [SmFin.level](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L19-L25) and continuity of scalar inclusion (matrix and inverse coordinates). Hence the character there is locally constant.
* On the archimedean idèles use $E=\mathrm{archSpan}(f_0)$, finite-dimensional by [the Capelli argument](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/CapelliSlice.lean#L525). It contains $f_0$. Choose a linear functional on $E$ killing $E\cap W$ and taking value one at $f_0$. It is continuous on this finite-dimensional Hausdorff space. Its value on the continuous orbit map is exactly $\Omega_\infty$. Equivalently, finitely many point evaluations span $E^*$ since all point evaluations jointly separate $E$.
* The two restrictions determine the continuous character on the product. No closedness of $W$ or continuity of an intertwiner is used. In particular, no Hausdorff topology on $V/W$ is required.

**Obtaining the finite premise.** Take [Flath factorisation, including Spherical and IsProduct](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/RestrictedTensorProducts/Statement.lean#L67-L92) and [local central characters](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/CuspCentral.lean#L100) $\omega_v$ for the components. For almost all $v$ the nonzero reference vector is fixed by every integral invertible scalar matrix, so $\omega_v$ is trivial on units there. For each fixed $b$, almost all $b_v$ are units. Thus $\omega_v(b_v)=1$ off a finite set **depending on $b$**. The tensor product gives $d_b=\prod_v\omega_v(b_v)$, with the precise small adjustment below. This uses local character existence, not an independent theorem on global endomorphisms.

## 2. Shorter route when the desired action is known in advance

Let $\chi$ be a continuous idèle class character, and let the finite component characters agree with $\chi_v$ outside a finite set $S$. Then $P$ has central action $\chi$, even with arbitrary denominator $W$. This applies in particular to $\chi=|\cdot|_{\mathbf A}^k$ for **all** $k\in\mathbf Z$.

Indeed, a continuous complex character on the finite unit product is trivial on some open subgroup: take a neighbourhood of one in $\mathbf C^\times$ containing no nontrivial subgroup and pull it back, using the profinite neighbourhood basis. Thus $\chi_f$ is the product of its local components, with only finitely many factors different from one for any fixed idèle. Put $\delta_v=\omega_v/\chi_v$ at $v\in S$. The finite formula reads
$$
 R(b)f\equiv\chi_f(b)\prod_{v\in S}\delta_v(b_v)\,f\pmod W.
$$

Fix $z=(z_\infty,z_f)$ and $f\in V$. For a principal point $a\in F^\times$, use $b=a_f^{-1}z_f$. Rational invariance gives $R(a_\infty,z_f)f=R(b)f$ and $\chi_f(b)=\chi_\infty(a_\infty)\chi_f(z_f)$. Consequently the continuous function
$$
 (m,(t_v)_{v\in S})\longmapsto
 R(m,z_f)f-
 \chi_\infty(m)\chi_f(z_f)\prod_{v\in S}\delta_v(z_v/t_v)\, f
$$
lands at principal points in $W\cap(R(z_f)\mathrm{archSpan}(f)+\mathbf C f)$. This intersection is closed by finite dimensionality. Weak approximation gives membership at $(z_\infty,z_S)$, where all corrections are exactly one. This proves the assertion without first constructing $\Omega$ or proving character continuity on a quotient. It is the weighted version of [the existing closed-slice proof](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/SubquotientCentral.lean#L58), consistent with [the earlier bridge](PGL-PINNED-CENTRAL-BRIDGE.md).

### The exact changes for integer weights

1. In [finite_scalar_formula](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/CuspCentral.lean#L187-L210) put $b$ before the finite-set premise. Replace “$\omega_v=1$ off $T$” by “$\omega_v(b_v)=1$ off $T$”. Only the proof of `hcoef` needs the weakened premise. Retain the original statement as a corollary. No tensor over infinitely many rescaled entries is used.
2. From cofinite `WDDetNrm` on the family, use the inverse local isomorphism and [rec_WDDetNrm_iff](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/LocalBridge.lean#L79) to obtain $\omega_v(x)=\|x\|_v^k$ off $S$. **No spherical-vector argument needed for this route.** For each $b$ use $T=S\cup\{v:\|b_v\|_v\ne1\}$ by [hasFiniteMulSupport_norm](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/NumberField/FiniteAdeleRing.lean#L50). Factor the product over $T$ into the finite norm power and corrections over $S$. Only $S$, not $T$, occurs in weak approximation.
3. The pinned [adelicAbs](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L25) includes multiplicity two at a complex place. For principal $a$, combine [the finite unit embedding identities](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/NumberField/FiniteAdeleRing.lean#L110-L130) with [prod_abs_eq_one](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/NumberField/ProductFormula.lean#L96-L100). Work on the unit locus so negative powers are continuous. The coefficient in the limit map is **not** just the product of bad-place corrections: retain the factor $|m|_\infty^k|z_f|_f^k$.
4. The result gives `CentralNormPow P k` from cofinite local determinant data. The existing converse gives the determinant statement at **every** finite place. This still needs the stated local and Flath inputs; it does not construct the cyclotomic character, prove its Frobenius normalization, implement the global automorphic twist, or replay the heavy imports.

**Regression tests.** Over $\mathbf Q$ take the finite idèle with entry $p$ at a prime $p\notin S$ and one elsewhere. Its scalar is $p^{-k}$, not one: using only $S$ in the tensor product fails. At the principal point $a=p$ with $z_f=1$, the required scalar is instead $p^k$. For the limiting argument test $k=-1$ and a complex place. For the anchor lemma the matrix $\mathrm{diag}(1,2)$ preserves both coordinate lines, but fails membership in the diagonal line on the pair of basis vectors.
