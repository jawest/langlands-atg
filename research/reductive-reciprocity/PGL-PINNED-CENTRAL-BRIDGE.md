# Split PGL: the determinant test on a pinned automorphic subquotient

**Review draft.** This refines [Lemmas 3.2–3.4 and the implementation plan in §11](PGL-FULL-CLOSURE.md). It is a mathematical proof for the stated interface, **not a Lean build**. The point is to avoid assuming either a pre-existing global central character or closedness of the algebraic subspace being divided out.

Take a number field $F$, $n>0$, actual pinned local Langlands data, a `Rep` $P=(W\subset V)$, a family $\psi$ with `P.Rec rec ψ`, and a continuous $\rho$ with `Matching ι ρ ψ`. Assume the pinned Flath, Frobenius existence, rank-one Strong Artin and rank-one adic reciprocity results specified below. Write $\varepsilon$ for the cyclotomic character, with **geometric** Frobenius value $q_v^{-1}$ away from $\ell$. For $k\in\mathbf Z$ put $\Omega(z)=|z|_{\mathbf A}^k$. Then the following are equivalent:

1. $\det\rho=\varepsilon^k$.
2. At almost every finite $v$, for some degree $-1$ element $\Phi_v$ of the local Weil group, $\det(\psi_v(\Phi_v))=q_v^{-k}$.
3. For every idèle $z$ and $f\in V$, the function $R(zI_n)f-\Omega(z)f$ lies in $W$.

In (2) one can equivalently require the equality for **every** such element away from finitely many places. No semisimplicity of $\rho$ or isobaricity of $\psi$ is needed. This works for the isobaric representative and the nonsemisimple parameter's own representation. Use $k=0$ for L-algebraic PGL and $k=n(n-1)/2$ for the twisted C-algebraic version.

## 1. The arithmetic step via rank one

Intersect the cofinite sets in [Matching](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean#L17-L18), [Eigenvalues](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicDefs.lean#L16-L19) and [HasFrobeniusEigenvalues](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/CompletedLFunctions/PolesConductorsRootNumbers.lean#L14-L15), removing the places over $\ell$. The local representation is unramified there and all degree $-1$ elements have the same characteristic roots. For any prime above $v$ and arithmetic Frobenius lift $g$, the common multiset has product
$$
\det(\psi_v(\Phi_v))=\iota(\det\rho(g^{-1})).
$$
Both characteristic polynomials are monic and split over the comparison field. Global existence comes from the last conjunct of [Results.words](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L111-L119): [FrobAt](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/SmallRank/Statements/ArtinConjecture/Statement.lean#L11-L17) supplies a prime over $v$, maximal by integrality and maximality below. Local degree $-1$ existence is [Place.Words](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L109-L116). This proves (1) implies (2).

Conversely, put $\delta=\det\rho\,\varepsilon^{-k}$ in the **original** coefficient field, viewed as a one-by-one representation. It is continuous, semisimple in dimension one and trivial on every good geometric Frobenius lift by (2). This uses injectivity of $\iota$ and preservation of rational numbers, not continuity of $\iota$.

* Define the rank-one family $\mathbf u$ by trivial Weil actions, zero monodromy and trivial archimedean representations. In [Fam.Gal](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Functoriality.lean#L59-L64), use identity intertwiners to prove $\mathbf u.\mathrm{Gal}(\mathbf1_{\mathbf C})$. No explicit adelic function or identification of an arbitrary existential witness is needed.
* Apply [Model.StrongArtin](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/AbstractNumberField/Statement.lean#L94-L99) to the **continuous trivial complex representation**. Its clause for every family satisfying this relation gives isobaricity of $\mathbf u$ with exponent set $\{0\}$. Enlarge to the universal set with the same witnesses in [Automorphic](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Functoriality.lean#L36-L39). The source is [Results.base_change_induction_strong_artin](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L139-L144).
* The constant singleton multiset containing one witnesses both $\mathrm{Matching}(\iota,\mathbf1,\mathbf u)$ and $\mathrm{Matching}(\iota,\delta,\mathbf u)$. This is where the quantifier over all good Frobenius lifts matters.
* Apply [AdicReciprocity.representation_unique](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean#L25-L35) from [Results.automorphic_to_galois](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L190-L196) in rank one. It requires continuity and semisimplicity on both sides, **not geometricity**. Conjugacy to the trivial representation gives $\delta=1$.

Thus the pinned route requires neither a separate Chebotarev proof nor proving that the determinant is de Rham. It uses only the trivial-instance isobaricity part of Strong Artin, which could instead be proved directly. At $k=0$ no cyclotomic comparison is needed. For general $k$, reduction away from $\ell$ is injective on $\ell$-power roots of unity, so the arithmetic action is raising to $q_v$ and the inverse gives the stated cyclotomic value.

## 2. From local determinant to finite central action without a general Schur lemma

Choose actual components $c$ of $P$ by [FlathDecomposition.Factorisation and Uniqueness](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/RestrictedTensorProducts/Statement.lean#L60-L92), available in [Results.words](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L111-L119). In particular $P.\mathrm{Loc}(v,c_v)$ and $\mathrm{rec}(c_v)\simeq\psi_v$ hold simultaneously. At almost all $v$ a nonzero $e_v$ spans the **entire** hyperspecial fixed space of $c_v$ by the spherical-vector clause.

At such a place $zI_n$ preserves this line and acts by a nonzero scalar $\omega_v(z)$. Acting on the same nonzero vector proves multiplicativity. By centrality the kernel of the difference from this scalar is invariant; it contains $e_v$, hence is the full local space by irreducibility. This constructs exactly [Irr.IsCentralCharacter](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L105).

By [cc](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L176-L181), the determinant on $w$ is $\omega_v(a_v(w))$, since isomorphism preserves determinants. In (2), unramifiedness gives identity on degree zero by the [invariants definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L74-L76). Write $w$ as $\Phi_v^{-\deg w}$ times a degree-zero element. Its determinant is $q_v^{k\deg w}=|a_v(w)|_v^k$. [IsArt](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L86-L88) includes surjectivity, hence $\omega_v(z)=|z|_v^k$ for every $z\in F_v^\times$.

For each such scalar, [Rep.Loc](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L50-L52) gives a nonzero vector modulo $W$ on which the same equality holds. The inverse image in $V$ of the scalar eigenspace modulo $W$ is stable under all three actions in [Stable and IrrSub](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L35-L44): finite translations, compact infinity translations and infinity Lie derivatives commute with finite central translation. It contains $W$ strictly and hence is $V$. This proves the scalar formula on $P$ for every single-place idèle at every good place.

Conversely, (3) applied to these idèles forces the same scalar on the local line by comparison on a vector whose image under the local map is not in $W$. This gives (2). Indeed in this direction even sphericality can be omitted: the kernel modulo $W$ of the nonzero local map is invariant, hence zero, so (3) transfers directly to the whole local module at every finite place.

## 3. From good finite scalars to all idèles without closing W

The pinned [Rep, SmFin and IsAut](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L16-L49) involve algebraic subspaces of functions. Their definition does **not** give closedness of $W$, or stability under arbitrary archimedean group translations. Taking arbitrary limits in $W$ would leave a gap. Take limits in a finite-dimensional slice instead.

**Archimedean scalar orbit lemma.** For every $f\in V$, its translates by archimedean scalars span a finite-dimensional space of functions.

Take the finite-dimensional space given for $f$ by the uniform witness of `IsAut.centreFinite` and intersect it with $V$, calling the result $U$. This preserves Capelli stability: $V$ is Lie-stable, and all its elements are smooth in the infinity variables, so linear combinations and iterated Lie derivatives in the [actual Capelli definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/EveryPlace/Statement.lean#L80-L92) preserve $V$. The intersection matters because the witness space alone need not consist of smooth functions.

The coefficient of $u^{n-1}$ in the degree-$n$ Capelli polynomial is the sum of diagonal elementary Lie derivatives. A nonidentity permutation moves at least two indices, and the diagonal constant shifts sum to zero. Coefficient extraction stays in $U$ by interpolation at $n+1$ distinct complex numbers. At a real place the coefficient is the radial derivative in the identity direction. At a complex place it is half the radial derivative minus $i/2$ times the angular derivative; adding the coefficient for the conjugate completion identification cancels the angular terms. Both identifications act on the **same** $U$ by the universal quantifier in `AtInf`. Thus all radial derivatives preserve $U$.

For a basis of $U$, evaluate its members at $g\exp(tI_n)$ in one archimedean coordinate. The resulting column solves a constant-coefficient linear ODE with matrix independent of $g$, so translation by that positive scalar preserves $U$. Iterate over the finitely many places. The remaining phases are compact central elements; take the sum of the finite-dimensional compact-translate spans of a basis of $U$ using `SmFin.compactFinite`. This proves the lemma.

**Weak approximation on this slice.** Let $S$ be a finite set of bad finite places. Any finite idèle supported away from $S$ acts on $f$ modulo $W$ by the prescribed norm power: truncate to finitely many coordinates, keeping every nonunit and enough coordinates for the level of $f$. The remaining unit tail fixes $f$ by `SmFin.level` and has norm one. Finite products of good single-place actions have the claimed effect because $W$ is finite-translation stable.

Fix $z=(z_\infty,z_f)$. By weak approximation choose $a_j\in F^\times$ tending to $z_\infty$ at infinity and to $z_v$ at $v\in S$. The idèle $z_j=(a_{j,\infty},z_f)$ factors as the principal idèle $a_j$ times a finite idèle whose part on $S$ eventually fixes $f$ and has norm one, and whose part off $S$ has just been treated. Principal scalar translation fixes $f$ exactly by `IsAut.inv`; the product formula gives $\Omega(a_j)=1$. Consequently
$$
R(z_j I_n)f-\Omega(z_j)f\in W
$$
eventually. All these differences lie in the sum of the fixed finite translate by $z_f$ of the archimedean scalar orbit span and the line through $f$. This space is finite-dimensional; its intersection with $W$ is closed in the Hausdorff pointwise topology. Smoothness gives pointwise convergence to the desired difference for $z$, proving (3). No general continuity of the quotient action was invoked.

### 3A. A shorter first target: do not differentiate an embedded cusp

For an embedded representation ($W=0$), in particular for a pinned cusp, there is a direct proof of (2) ⇒ (3) which bypasses the Capelli calculation, integration of Lie derivatives, the general Schur argument and even the finite-level truncation. It uses two concrete fields of the pin. This is the route to use first for the irreducible case.

**Finite action in one step.** Take $c,e,T$ from [Flath factorisation and uniqueness](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/RestrictedTensorProducts/Statement.lean#L60-L92), with $c$ carrying the given family. The penultimate conjunct of [`Results.words`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L111-L119) supplies [`Existence.central.2.2`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Existence/Objects.lean#L15-L18): at **every** finite place $c_v$ has a continuous central character $\omega_v$. This includes bad places, without any spherical-vector hypothesis there. By `cc` and `IsArt` as in §2, for some finite $S$ the correction characters
$$
 \delta_v(x)=\omega_v(x)|x|_v^{-k}
$$
are identically one outside $S$. No global central character has been presumed.

For a finite idèle $b$ put $D(b)=\prod_{v\in S}\delta_v(b_v)$ and $B(b)=\prod_v |b_v|_v$. Then
$$
 R(bI_n)f=B(b)^kD(b)f \pmod W\qquad(f\in V).
$$
To see this, use `IsProduct.finite` with the **whole** finite scalar $h=bI_n$, $g_v=b_vI_n$ and a restricted pure tensor $y$. Take $y'$ equal to $y$ at infinity and $\omega_v(b_v)y_v$ at finite places. Only finitely many factors change: in addition to $S$ include the [finite support of the local norms different from one](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/NumberField/FiniteAdeleRing.lean#L49-L51). Apply [multilinearity in one coordinate](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/LinearAlgebra/PiTensorProduct/Basic.lean#L274-L283) finitely often to pull out this product. There is no division by a tensor coordinate, so this works also with zeros. Extend by [span induction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/RestrictedTensorProducts/Statement.lean#L16-L17), `IsProduct.onto` and finite stability of $W$. This finite formula still works when $W\ne0$. For $k=0$, $b|_S=1$, one can simply take $y'=y$.

**One limit with the finite coordinate held fixed.** Now assume $W=0$. For an arbitrary idèle $z$ choose $a_j\in F^\times$ approaching $z_\infty$ at infinity and $z_v$ at the finitely many $v\in S$. Set $z_j=(a_{j,\infty},z_f)$. Principal invariance and the finite formula applied to $b_j=z_f/a_{j,f}$ give, pointwise in $g$,
$$
 f(gz_jI_n)=|z_j|_{\mathbf A}^k
   \left(\prod_{v\in S}\delta_v(z_v/a_j)\right) f(g).
$$
Here $|z_j|_{\mathbf A}=B(b_j)$ by the [product formula](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/NumberField/ProductFormula.lean#L96-L100); when $k=0$ even this step drops out. Each correction tends to one. On the left only the infinity coordinates vary, so [`SmFin.smooth`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L19-L30) at $g$ translated by the fixed finite scalar suffices. The limit gives (3) as an identity of functions. Nothing requires that the sequence of finite idèles $b_j$ tend to one in the restricted product. For general $W$, use the finite-dimensional slice above before taking the limit; pointwise continuity alone would not suffice.

**Precise approximation input for Lean.** Apply [`AbsoluteValue.denseRange_algebraMap_pi`](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/AbsoluteValue/Equivalence.lean#L407-L412) to the finite disjoint union of all archimedean places and $S$. Use ordinary archimedean absolute values, not their squares. [Infinite-place nontriviality and inequivalence](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/NumberField/InfinitePlace/Basic.lean#L603-L626) are built in. For finite places the test $|x|_v<1$ on integers [recovers precisely the prime ideal](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/NumberField/Completion/FinitePlace.lean#L268-L305). Each prime contains a nonzero element, and equivalent absolute values would give equal ideals. The rational integer 2 is greater than one at infinity and [at most one at each finite place](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/NumberField/Completion/FinitePlace.lean#L172-L175). Compose with the dense completion embeddings coordinatewise as in [`InfiniteAdeleRing.denseRange_algebraMap`](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/NumberField/InfiniteAdeleRing.lean#L91-L108). The target coordinates are nonzero, so eventually the approximants are nonzero; inversion is continuous there.

### 3B. The bad places cancel on the inducing cusps, even for a nonembedded constituent

Here is a second shortcut for the **finite** central-character part of the full fibre. Unlike §3A, the target $P$ may have $W\ne0$. Unlike the general argument of §3, assume the pinned geometric matching setup of [§7](#7-one-block-forces-the-whole-matching-fibre-to-be-cuspidal): $\psi$ is the isobaric family matching the geometric $\rho$, and $P$ carries **any** matching $\phi$. No semisimplicity of $\rho$ is required. We use [`Gs.IsAutomorphic.constituents`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L43-L47) in addition to the local and Flath inputs of §3A.

**Claim.** For such a $P$ the cofinite determinant test (2) on $\phi$ or $\psi$ is equivalent to
$$
 R(bI_n)f-B(b)^k f\in W
 \qquad (b\in\mathbf A_{F,f}^{\times},\ f\in V).
$$
It implies $\det(\phi_v(w))=\det(\psi_v(w))=q_v^{k\deg w}$ at **every** finite place and **every** Weil element, including inertia and places above $\ell$. These are Weil determinants, not raw restrictions of the $\ell$-adic character. The proof uses no archimedean Lie calculations, adelic Iwasawa decomposition, or limit in a quotient.

**1. Read the two different outputs of `constituents` together.** The trace equality is for $\phi_v$ and $\psi_v$. The [cuspidal sum](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Functoriality.lean#L28-L30) is for $\psi$, not necessarily for $\phi$. Denote the embedded cusps by $\sigma_i$ and their families by $\chi_i$. At all finite places,
$$
 \det\phi_v(w)=\det\psi_v(w)=\prod_i\det\chi_{i,v}(w).
$$

* For the first equality fix $w$ and use trace equality at $w^a$, not just at $w$. The two complex matrices have eigenbases by [`WD.ss`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L40-L49) and [the eigenspace spanning lemma](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/LinearAlgebra/Eigenspace/Semisimple.lean#L87-L95). Enumerate the **distinct** eigenvalues in their union as $\lambda_j$, $1\le j\le d\le 2n$. With $c_j$ the difference of multiplicities, the equations $\sum_j c_j\lambda_j^a=0$ for $0\le a<d$ give $c=0$ by [Vandermonde](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/LinearAlgebra/Vandermonde.lean#L259-L262). Take products. This does **not** recover monodromy.
* For the second equality, concatenate the images of eigenbases for the summands under the maps in [`WD.IsSum`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L50-L52). They span by the range condition and number exactly $n$ by the rank equation, so form a basis. The twist is zero. No injectivity of a summand map is assumed in the definition.

By `cc` and surjectivity of the Artin map this gives $\omega_{P,v}=\prod_i\omega_{i,v}$ on the entire local multiplicative group. Hence for a finite exceptional set $S$ the continuous characters $\delta_v(x)=|x|_v^{-k}\prod_i\omega_{i,v}(x)$ are trivial outside $S$ by the cofinite test and §2. **No single summand need have a norm-power central character.**

**2. Put the limit where the denominator is zero.** Choose $f_i\in\sigma_i.V$ and $g_i$ with $f_i(g_i)\ne0$, possible because each cusp has zero denominator and nonzero numerator. For a finite idèle $b$, apply the finite tensor identity of §3A to each cusp and multiply:
$$
 \prod_i f_i(g_i b I_{m_i}) =
 B(b)^k\prod_{v\in S}\delta_v(b_v)\prod_i f_i(g_i).
$$
For the individual tensor calculation include, besides $S$ and the nonunits of $b$, every place exceptional for any spherical reference vector. At all other places the unit scalar fixes the nonzero spherical vector and thus its local central character is one on that scalar. This justifies rearrangement of the products **before** cancellation.

Given arbitrary $x_v\in F_v^\times$ for $v\in S$, approximate $x_v$ there and **one** at all archimedean places by $a_j\in F^\times$. Set $b=a_{j,f}$, the finite part of the principal idèle. By centrality and left rational invariance, $f_i(g_i a_{j,f}I_{m_i})=f_i(g_i a_{j,\infty}^{-1}I_{m_i})$, which tends to $f_i(g_i)$. Also $B(a_{j,f})^k\to1$ by the product formula (unneeded at $k=0$). Cancel the nonzero product of values to get $\prod_{v\in S}\delta_v(x_v)=1$. Vary just one coordinate. All the corrections vanish.

**3. Return to the arbitrary quotient.** The determinant identities and `cc` now give the asserted formula on every Weil element. Apply §3A's finite tensor identity to $P$ itself with **no** exceptional correction. The converse follows by testing single-place idèles as in §2. This argument proves neither the all-idèle statement for the given presentation nor the existence of an invariant representative; §§3–4 address those issues separately.

**Coupled version.** Take finitely many such matching problems over the same $F$, indexed by $j$, with arbitrary integers $e_j$. If the product of the good Frobenius determinants to powers $e_j$ equals $q_v^{-k}$ cofinitely, then $\prod_j\omega_{P_j,v}(x)^{e_j}=|x|_v^k$ for every $v$ finite and every $x$. In step 2 use $b^{e_j}$ on the cusps of problem $j$, **not** negative powers of automorphic functions. In particular the argument tests each row of an integer matrix of central relations. More generally for an algebraic map from an induced torus to the product of scalar centres, including restriction-of-scalars factors, start with equality of the pulled-back local characters with an idèle-class character off a finite set. Apply the same proof on that torus, approximating rational points in the inducing fields. The inverse archimedean component of the comparison character tends to one by continuity. This propagates the relation to every finite place. It is the weak approximation step behind [graph coupling](INNER-TYPE-A-GRAPH-TORUS.md); it does not assert a general lifting theorem for an arbitrary central torus.

**Finite check.** Enumerating all 3,002 multisets of sizes 1 through 6 from $1,2,3,5,7,11,13,17$ modulo 101, the $2n$ moments starting at exponent zero distinguish them within each size. Products agree across all 19,018 cuts of the sorted lists, including empty end blocks. These test multiplicities and bookkeeping only.

## 4. Exact central eigenfunctions without decomposing the automorphic space

There is a further issue in passing from (3) to [Lemma 3.2](PGL-FULL-CLOSURE.md). A trivial action on a quotient need not give even one invariant representative of a nonzero class. Nevertheless we can **realize an isomorphic subquotient inside the exact eigenspace**. The argument below needs no global generalized-eigenspace decomposition, logarithm of an operator or semisimplicity of the centre.

First, all scalar translations preserve both $V$ and $W$. For $W$, repeat the proof of §3 with the Capelli witness intersected with $W$ for each $f\in W$; the compact and finite actions already preserve $W$. Moreover the full central orbit of any $f\in V$ has finite-dimensional span. Indeed the compact finite unit group has finite orbit by the open level. The fractional ideal of a finite idèle, modulo principal ideals, has only [finitely many possibilities](https://leanprover-community.github.io/mathlib4_docs/Mathlib/NumberTheory/NumberField/ClassNumber.html). Fix finite idèle representatives. After removing one of these and a principal idèle (acting trivially), only a finite unit and an archimedean scalar remain. Now apply §3 to the finitely many required translates.

**Cyclic-space lemma.** Let $A$ be a commutative unital algebra of operators on $V$ preserving $W$. Suppose $V/W$ is nonzero and irreducible under a family of linear actions preserving $V,W$ and commuting with $A$. Assume each $Ag$ is finite-dimensional, and $A$ acts on $V/W$ via a character $\chi$. Then there are a stable subspace $U\subset V$ and $D\in A$ such that
$$
 U+W=V,\qquad U\cap\ker D\subset W,\qquad
 DU\subset\{h\in V:ah=\chi(a)h\text{ for all }a\in A\}.
$$
Consequently $DU/D(U\cap W)\simeq V/W$ equivariantly.

*Proof.* Choose $f\notin W$ minimizing $\dim Af$. Put $I=\{a\in A:af=0\}$ and $U=\{g\in V:Ig=0\}$. The commuting actions preserve $U$, which contains $f$, so irreducibility gives $U+W=V$. For every $g\in U$ there is a surjection
$$
 Af\longrightarrow Ag,\qquad af\longmapsto ag.
$$
It is well defined by the choice of $U$. For $g\notin W$ it is an isomorphism by minimality. In particular **any** $D$ with $Df\ne0$ has $U\cap\ker D\subset W$.

Now choose such a $D$ minimizing $\dim A(Df)$. For $a\in A$ put $b=a-\chi(a)1$. If $bDf\ne0$, minimality gives $A(bDf)=A(Df)$, hence $cbDf=Df$ for some $c\in A$. But then $g=(1-cb)f$ lies in $U$, is congruent to $f$ modulo $W$, and satisfies $Dg=0$, contradicting the preceding paragraph. Thus $bD\in I$ for every $a$, so $bDU=0$. The map $Dg\mapsto g+W$ on $DU$ is well defined, surjective and has kernel exactly $D(U\cap W)$. This proves the assertion.

**What to implement.** Take $A$ to be the span of the central translations, and $\chi$ their action on the nonzero quotient from (3). The character is well defined even if the translations satisfy linear relations. The commuting actions are exactly those in §2, with Lie operators restricted to smooth functions in $V$. Both $V'=DU$ and $W'=D(U\cap W)$ are stable subspaces of $V$, and irreducibility transfers along the displayed quotient isomorphism. For the precise [`Rep.IsoTo` interface](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L61-L63), take a linear section $s:V'\to U$ of $D|_U$ and extend it linearly to the ambient space of functions. Then $s(V')+W=V$, and for $h\in V'$ we have $s(h)\in W$ iff $h\in W'$. Each equivariance defect of $s$ lies in $U\cap\ker D\subset W$, exactly as required. No continuity of the section is needed.

For $k=0$ the functions in $V'$ themselves descend through the adelic scalar quotient. This proves the subquotient step; the analytic dictionary for the resulting functions, the parabolic and spectral identifications, and their Lean implementations remain distinct tasks. If $W=0$, simply use $D=1$.

**Stress test.** On a direct sum of two Jordan chains $a_1\to a_0\to0$ and $b_2\to b_1\to b_0\to0$ for $N$, take central translation $1+N$ and let $W$ be the span of every basis vector except $a_1$. Every fixed vector lies in $W$. With $f=a_1$ the construction gives $U=\ker N^2$, $D=N$, and $V'/W'=\langle a_0,b_0\rangle/\langle b_0\rangle$. Applying $D$ to **all** of $V$ would leave $b_1$ in the image, which is not fixed. Replacing $W'$ by $V'\cap W$ would kill the entire quotient.

### 4A. Differentiate before taking the quotient, then average a finite orbit

For **descent up to isomorphism** there is a shorter variant of §§3–4. It needs only test (2), the local character existence and Flath inputs in §3A, and the finiteness and smoothness in the definition of `Rep`. In particular it also works outside the geometric matching setup of §3B. It proves existence of a presentation with the exact scalar law on its functions, **not** the all-idèle law on the original presentation. The distinction allows us to avoid solving a vector-valued ODE and taking any limits modulo $W$.

**First extract a joint eigenpresentation at infinity.** In the cyclic-space lemma use the unital algebra $A$ generated by the radial derivatives $D_v$ at infinity and the compact scalar translations there. These preserve both spaces by stability. They commute with one another and with all the defining stability operators: the scalar flows are central and the functions smooth, so the mixed derivatives commute. Every $Af$ is finite-dimensional. Indeed, §3's coefficient extraction in the Capelli witness gives a finite-dimensional space containing all iterated radial derivatives of $f$. For each member of a basis take the finite-dimensional compact orbit **span**, and add these spans. Commutativity puts $Af$ in the sum. This argument requires no integration of the Lie action.

The character required by the lemma is automatic. For each $a\in A$ and nonzero class $[f]$, the span of $a^j[f]$ is finite-dimensional, nonzero and $a$-stable. It has an [eigenvector over the complex numbers](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/LinearAlgebra/Eigenspace/Triangularizable.lean#L63-L66). Its eigenvalue gives a nonzero eigenspace in the whole quotient stable under all defining actions, hence the whole quotient. The unique scalars form a character. Apply §4, obtaining $W'\subset V'$ with the same quotient, but with every $D_v$ acting on **functions** by some $\lambda_v$, and every compact scalar by its own common scalar.

Consequently the archimedean centre acts on $V'$ by a continuous character $\alpha$. For the radial coordinate the derivative of
$$
 t\longmapsto \exp(-\lambda_v t)\,h(g\exp(tI_n)_v)
$$
is zero everywhere for $h\in V'$, by the Lie equation at the translated basepoint. [It is constant](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/Calculus/MeanValue.lean#L751-L755). This handles positive radii; the compact scalars supply the phases and signs. Evaluate at one nonzero value of one function to see continuity, without choosing a logarithm of a complex phase.

**Now determine both the infinite and bad finite characters.** Transfer the finite formula of §3A to $V'/W'$ by finite equivariance. For $a\in F^\times$ principal invariance on $V'$ gives an identity of scalars on the nonzero quotient:
$$
 1=\alpha(a_\infty)\, B(a_f)^k D(a_f)
   =\frac{\alpha(a_\infty)}{|a_\infty|_\infty^k}
      \prod_{v\in S}\delta_v(a_v).
$$
Here $|\,\cdot\,|_\infty$ includes the complex-place multiplicities. Both sides are continuous functions of just the infinite and $S$ coordinates. Weak approximation gives equality on the entire finite product. Vary one coordinate at a time: $\alpha(z)=|z|_\infty^k$ and every $\delta_v=1$. We have taken a limit of **numbers**, not of classes.

**Average once, on one vector.** Write $L_b=B(b)^{-k}R(bI_n)$ on $V'$ for finite idèles $b$. This action is trivial on $V'/W'$. It is also trivial on $V'$ itself for $b=a_f$ principal, by the archimedean identity just proved. Each $h\in V'$ therefore has a **finite orbit** under $L$:

* finite integral units have finite orbit by compactness and the open level of $h$, with $B=1$ there;
* modulo those units and principal finite idèles only the [finite ideal class group](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/NumberField/ClassNumber.lean#L58-L60) remains. Indeed take the fractional ideal with exponents the local valuations; two ideals in one class differ by a principal ideal, leaving unit ratios after that correction.

Take $h\notin W'$. The average of its distinct orbit elements is fixed and still represents $[h]$. Let $U$ be the space of all such fixed vectors, including zero. It is stable by commutation and $U+W'=V'$ by irreducibility. Hence $U/(U\cap W')$ gives the desired realization with exact scalar law on both spaces. Restrict the `IsoTo` map constructed in §4 to this smaller numerator: the image still spans modulo $W$, and the kernel and intertwining tests restrict unchanged.

This route leaves the quotient height and cuspidal comparison in §6 unchanged. It cannot promise an invariant representative of a given nonzero class in $V$ itself: the logarithm example in §6 still applies.

**Small model.** On $m$ copies of a length-$d$ Jordan chain take the radial derivative lowering each chain by one, and let a cyclic group permute the copies. Mod out by the kernel of the sum of the top coordinates. The bottom coordinates are the exact radial invariants, all in the original kernel if $d>1$. Applying the $(d-1)$st derivative transports the sum to the bottom coordinates; averaging the cyclic shifts there preserves the sum and makes every coordinate equal. Keeping the original kernel after differentiation would lose the class. This illustrates why the kernel has to move, even if averaging the finite action is easy.

## 5. The norm twist directly on the pinned operators

The half-integral shift in the C-algebraic case occurs on **functions**, before invoking arithmetic reciprocity. We spell out the real $s$ case of [Lemma 3.9](PGL-FULL-CLOSURE.md), which suffices here and agrees with the type of the pinned archimedean `tw`. Write
$$
 T_s f(g)=|\det g|_{\mathbf A}^s f(g),\qquad s\in\mathbf R.
$$
The inverse is $T_{-s}$. For a pinned `Rep`, take the images of **both** subspaces under $T_s$. Then central exponents increase by $s$, local parameters acquire the norm twist below, and isobaric exponent sets translate by $s$. This is an equivalence of the indicated algebraic data; it is not an isometry of the original unitary spectrum.

### The complex-place factor of two

For the [right derivatives and ordered Capelli product](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/EveryPlace/Statement.lean#L84-L92), let $d=[F_v:\mathbf R]$. On smooth functions the product rule and $\det(\exp tX)=\exp(t\,\mathrm{tr} X)$ give
$$
 \mathrm{lie}_X T_s f=T_s(\mathrm{lie}_X f+d s\,\mathrm{Re}(\mathrm{tr} X)f).
$$
At a complex place the diagonal real derivative contributes $2s$, the imaginary derivative contributes zero, and `elementaryLieDerivative` divides the combination by two. At a real place the divisor is one. Thus in **either** chart, for the elementary operators $E_{ab}$ one gets
$$
 E_{ab} T_s=T_s(E_{ab}+s\delta_{ab}),\qquad
 \mathrm{capelli}(u) T_s=T_s\,\mathrm{capelli}(u+s).
$$
Indeed move $T_s$ through the ordered factors, starting at the right. The scalar addition occurs precisely when the row permutation fixes the column. There is no interchange of noncommuting differential operators. In particular the infinitesimal multiset in `InfAt` shifts by **plus** $s$.

For [`IsAut` and `Stable`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L19-L47), intersect a Capelli witness with $V$ as in §3, then take its $T_s$-image. This ensures smooth inputs to all product rules. The product formula gives rational invariance. The norm character is trivial on the maximal compact, and the finite stabilizer contains the old open level intersected with the open kernel of the finite norm. For growth at fixed $g$, bound the archimedean determinant norms of $h$ and $h^{-1}$ by a constant times $\mathrm{height}(h)^{n[F:\mathbf Q]}$ by the determinant expansion. Increase the growth exponent by $\lceil |s|n[F:\mathbf Q]\rceil$. Constant terms scale by the same factor since the unipotent determinant is one.

Right translation by $h$ satisfies $R(h)T_s=|\det h|^s T_s R(h)$. Along with the Lie identity and the inverse twist this transports stable intermediate subspaces in both directions, hence `IrrSub`. An `IsoTo` witness $L$ becomes $T_s L T_{-s}$: the added scalar derivatives cancel modulo the target kernel. Here one uses smooth inputs, as supplied by the automorphic or induced spaces, not arbitrary vectors in the ambient function type.

### Induction and local components

* **Induction.** In [`InInd`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L75-L79), $|\det(pk)|^s=\prod_i|\det y_i|^s$ for the diagonal blocks $y_i$ of $p$ and the stipulated compact $k$. Twist each factor in each pure product of the witness and extend linearly. The modulus exponents stay put. The inverse gives equality of the entire induced spaces, not just inclusion, as required by [`Quotient`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Functoriality.lean#L28-L39). A scalar $zI_m$ in rank $m$ contributes $|z|^{ms}$, so each real central exponent $x_i$ becomes $x_i+s$ without affecting their order.
* **Finite places.** Twist the action on the same local space by $|\det|_v^s$. Smoothness follows from the open norm kernel, and invariant subspaces are unchanged. Postcompose the `Loc` witness by $T_s$. With the identity as local linear equivalence, [`IsDetCharacterTwist`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L100-L102) and [`tw`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L179-L181) give the family $(w\mapsto q_v^{s\deg w}r_v(w),N_v)$ up to simultaneous conjugacy. In particular $N_v$ is retained. At an unramified place this also follows on the Hecke side for the eigenvalues: every representative in the $i$th double coset contributes $q_v^{-is}$, just the degree-$i$ elementary symmetric scaling for Satake roots multiplied by $q_v^{-s}$.
* **Infinity.** In the [actual parameter predicates](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/ArchimedeanParameters/Statement.lean#L13-L45), retain the basis, integers $l_a$ and real-place signs $e_a$, and change $u_a$ to $u_a+s$. This is exactly quaternionic norm to the power $2s$ on the Weil group; $j$ has norm one. The local operator $T_{s,v}$ multiplies by the normalized local determinant norm to the power $s$. It carries the indicated principal series onto the shifted one. In the real discrete-series block test, multiplication is constant along each left rotation since the rotation has determinant one, so every required vanishing integral persists. For a [`Receives` witness](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L52-L54) use $T_s L T_{-s,v}$. The local and global derivative corrections cancel. This proves transport of `RecAt` also for real two-dimensional blocks, not only characters.

The same block maps witness the direct sums defining `Fam.Sum`: a common scalar factor commutes with every embedding, while monodromy is unchanged. Hence [`Model.Isobaric`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/AbstractNumberField/Statement.lean#L28) for an exponent set $B$ is equivalent to its twisted counterpart for $B+s$.

### A rank-two sign check

Start with the trivial representation on split PGL₂. In normalized induction the spherical roots are $\{q^{1/2},q^{-1/2}\}$. After $s=1/2$ they are $\{1,q^{-1}\}$, with product $q^{-1}$ as in §1, and zero monodromy. The archimedean restriction written as $z^{-p}\bar z^{-q'}$ has indices $(p-s,q'-s)$ after twisting: this **minus** sign is consistent with the **plus** shift of the Capelli roots, since the two conventions write characters with opposite exponent signs. More generally $s=(n-1)/2$ turns a trivial central character into $|\cdot|^{n(n-1)/2}$. Only the integer $n(n-1)/2$ enters the determinant on the Galois side.

**Reproducible operator check.** For $n=2,3$, take all monomials of total degree at most two in $n^2$ matrix entries, $s=1,2$, and $2u=-5,0,3$. Use $E_{ab}=\sum_r x_{ra}\partial_{rb}$ and evaluate $2^n\mathrm{capelli}(u)$ by applying columns in descending order, with diagonal addition $2u+n-1-2b$ to $2E_{bb}$ (zero-based $b$). Comparing the two polynomial coefficient lists after multiplication by $\det^s$ on the indicated side gave 420 equalities over the integers. This tests ordering and shift on polynomial functions, not the absolute-value multiplier on the negative determinant component or the analytic assertions.

## 6. The scalar quotient on actual functions

Here is an intrinsic version of the function space in [Lemma 3.2](PGL-FULL-CLOSURE.md). It uses the same **pointwise-in-the-basepoint** growth requirement as [`IsAut`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L19-L39), not a new uniform growth assertion.

On $\mathrm{PGL}_n(\mathbf A)$ take left rationally invariant complex functions with open finite level, smooth at infinity, finite under the image of the standard maximal compact at infinity, finite under the centre of the complexified archimedean enveloping algebra, and of polynomial growth at each fixed basepoint for the conjugation height below. Pullback identifies this space with **exactly** the scalar-invariant functions satisfying `IsAut`. This statement concerns $n\ge1$, including the trivial quotient at $n=1$.

### Charts and growth

Over a field the quotient is the open set of invertible projective matrices. On the chart with an indicated entry nonzero, divide by that entry. These sections are smooth at infinity and continuous at finite places. Integral points over a local integer ring lift to integral invertible matrices: the projective line of representatives is free over the local ring, and invertibility means the determinant of a generator is a unit. Consequently lifts can be taken integral almost everywhere. This gives the rational and adelic surjections, with kernels the corresponding scalar groups. The finite adelic map is open: a basic open product maps to a product of local opens with the full standard compact at almost every place.

An invariant function therefore descends uniquely. Rational invariance, open level and smoothness pass in both directions by the surjections and charts. In the pinned smoothness test the smooth function of a matrix only has to be smooth **on the invertible open set**; values outside it can be assigned arbitrarily. Pullback intertwines the compact actions and identifies their orbit spans.

At each archimedean place $v$, set $a_v=\max_{ij}|h_{v,ij}|$ and $b_v=\max_{ij}|(h_v^{-1})_{ij}|$, using ordinary real or complex modulus. Define
$$
 H_{\rm ad}([h])=1+\max_v a_v b_v .
$$
This is independent of the lift. Indeed the coefficient of the matrix unit $E_{ij}$ in $h_v E_{kl}h_v^{-1}$ is $h_{v,ik}(h_v^{-1})_{lj}$, so the product is the largest absolute matrix entry of the conjugation action on the **full matrix algebra**. Its inverse has the same maximum. For the pinned height $H$, with constants depending only on the fixed coordinates and $n,F$,
$$
 H_{\rm ad}([h])\ll H(h)^2,\qquad
 H(zh)\ll H_{\rm ad}([h])\quad\text{for }z_v=a_v^{-1}.
$$
For the second inequality the largest forward entry at each place is now one and the largest inverse entry is $a_v b_v$. Both estimates use only equivalence of the mixed-space norm with the finite coordinate maximum. There is no need to take an infimum or extract a root of the determinant. In the pinned growth bound for a fixed $g$, replace **only** $h$ by $zh$. The function value is unchanged and the constants are those for the same $g$. The first inequality gives the converse.

### Why the pinned Capelli tests give exactly centre-finiteness

We include the algebra to specify the column order and the effect of the quotient. In a single complexified $\mathfrak{gl}_n$ factor let $E_{ij}$ now denote the Lie generators, indexed from zero. The operator in the [pinned definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/EveryPlace/Statement.lean#L84-L92) is the column determinant of
$$
 E+\mathrm{diag}\big(u+(n-1)/2-j\big)_{0\le j<n}.
$$
The rightmost factor acts first. Here is a direct check of centrality. In the exterior algebra of the dual standard representation tensored with the enveloping algebra put $C_j(t)=\sum_i e_i E_{ij}+t e_j$. The Lie brackets give
$$
 C_j(t)C_l(t-1)+C_l(t)C_j(t-1)=0.
$$
Indeed the unshifted anticommutator is $C_l(0)e_j+C_j(0)e_l$, cancelled by the cross terms. Thus the product of $n$ columns at successive decreasing arguments is alternating in the column **indices**, keeping the arguments in their slots. Its top exterior coefficient for the ordered columns is the stated determinant.

Act by $E_{pq}$ on both factors, by the dual action $e_i\mapsto-\delta_{ip}e_q$ and the adjoint action on the enveloping algebra. The two terms involving $E_{pj}$ cancel, leaving $C_j(t)\mapsto-\delta_{jp}C_q(t)$. By alternation the product transforms by $-\delta_{pq}$, which is already the action on the top exterior power. The coefficient therefore commutes with every generator.

The coefficient of $u^{n-r}$ has PBW symbol the degree-$r$ characteristic invariant (the sum of principal $r$-minors). These generate the invariant polynomials: restriction to diagonal matrices gives the elementary symmetric polynomials and is injective by density of the regular semisimple locus, using trace to identify the dual. The leading symbol of a central element is invariant. Subtract a polynomial in the coefficients with that symbol and induct on degree. This proves generation of the centre. Interpolation at $n+1$ arguments interchanges stability under the coefficients and stability under all evaluations.

At a real place these are the ordinary complexified matrix generators. At a complex place the real Lie algebra complexifies into two copies; the operators $(X-iJX)/2$ for the real matrix units give one copy, and conjugating the completion chart gives the other. Here $J$ is multiplication by $i$ in the original complex Lie algebra. The universal chart quantifier in `AtInf` is essential. Finally $\mathfrak{gl}_n=\mathfrak{sl}_n\oplus\mathfrak z$; projection kills the scalar summand and maps the enveloping centre onto that of $\mathfrak{pgl}_n$. Indeed the enveloping algebra is a polynomial algebra in the scalar generator over $U(\mathfrak{sl}_n)$, and centrality is coefficientwise. The same argument factor by factor gives the joint centre.

There is a small point about the witness space. Given a smooth invariant function and a finite-dimensional pinned Capelli witness, take the span of **all iterated Capelli evaluations on that function**, including the empty word. This lies inside the witness and consists of smooth scalar-invariant functions because scalar translations commute with differentiation. It therefore descends, and by the generation argument its descent is centre-stable. Conversely pull back the finite-dimensional orbit span under the quotient centre. This supplies a single pinned witness for all charts, without assuming arbitrary members of the original witness were smooth.

**Order check.** In ranks $1$ through $4$, expand $2^n$ times the displayed column determinant for $2u=0,\ldots,n$. For each $E_{pq}$ reduce its commutator to lexicographic PBW order by replacing an inverted pair $XY$ by $YX+[X,Y]$. All $2+12+36+80=130$ commutators reduced to zero over the integers. This is a finite cross-check; the exterior argument above works in every rank.

### What descends

On invariant functions all scalar Lie directions act by zero. The finite and compact actions are surjective onto the quotient actions, and every quotient Lie generator lifts. Hence the pullback correspondence preserves stable subspaces, their inclusions and irreducibility of their subquotients. Together with §4 this gives the comparison **up to isomorphism**, even when the initially supplied `Rep` has no invariant representative of a nonzero class. For an embedded cuspidal space one already has $W=0$; the standard block unipotent groups have the same coordinates on both sides and the constant-term tests coincide. This last observation concerns an embedding, not a claim that the literal field `W` of every isomorphic presentation is zero.

For example, take $n=1$, $V=\langle 1,\log|\cdot|_{\mathbf A}\rangle$ and $W=\langle 1\rangle$. The product formula gives rational invariance, the unit and compact actions are trivial, and translations add constants to the logarithm. Infinity derivatives of the logarithm are constants, and logarithmic growth is bounded by the height including its inverse term. Thus the quotient is the trivial representation. The [literal predicate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L43-L49) fails for this presentation because $W\ne0$, but holds for its isomorphic constant-function presentation with zero denominator. In a theorem about isomorphism classes, quantify over a cuspidal realization.

## 7. One block forces the whole matching fibre to be cuspidal

There is a shortcut for the first arithmetic case to formalize. One need not classify every local constituent of an induced representation to handle an **irreducible** Galois input. Count the global cuspidal blocks of the isobaric family first.

**Claim.** Fix the pinned local data, a comparison model of the number field carrying `Model.Forms`, and a geometric, semisimple $\rho$ of positive rank. Let $\psi$ be isobaric with unrestricted exponents and match $\rho$. Take **any** pinned $P$ and $\phi$ satisfying $P.\mathrm{Rec}(\phi)$ and $\mathrm{Matching}(\iota,\rho,\phi)$. There is no isobaricity assumption on $\phi$. Then:

1. Every induction witness supplied for $P$ by `Gs.IsAutomorphic.constituents` has as many blocks as the cardinality, **with multiplicity**, of the unique cuspidal multiset of $\psi$ in the chosen model.
2. The class of $P$ has a cuspidal realization if and only if $\rho$ is irreducible.
3. If $\rho$ is irreducible then $P.\mathrm{Rec}(\psi)$ and $\phi\simeq\psi$ at all places. In particular, among automorphic representations, the entire matching fibre is **one isomorphism class**, not just one isobaric class. An isobaric representative exists by the very definition of `Model.Isobaric`.

Here a cuspidal realization means a pinned $Q$ with $Q.\mathrm{Cuspidal}$ and $P.\mathrm{IsoTo}(Q.W,Q.V)$. The qualifier in §6 is necessary.

### Count before analyzing the induction

Use the [forms dictionary](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/AbstractNumberField/Statement.lean#L38-L49) for a fixed field comparison $\alpha$. By `Forms.isobaric` take $A$ with $\mathrm{Has}(\alpha,\psi,A)$. By `Forms.unique` this $A$ is unique and
$$
 |A|=1 \iff \exists Q,\ Q.\mathrm{Cuspidal}\ \land\ Q.\mathrm{Rec}(\psi)
 \iff \rho\ \text{is irreducible}.
$$
The last step is [`AdicReciprocity.cuspidal`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean#L25-L32).

Now [`Gs.Automorphy`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L75-L76), applied to $\rho,\psi$, gives [`constituents`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L42-L47). In the matching direction it gives **both** $\psi.\mathrm{Sum}(\sigma)$ and $P.\mathrm{Constituent}(\sigma)$ after transporting the rank. The sum is for $\psi$, not $\phi$. Its blocks $\sigma_i$ are embedded cuspidal representations of positive ranks $m_i$. By `Forms.bijection` choose the corresponding classical cusps $\pi_i$ in this same field model. By `Forms.sums` and uniqueness,
$$
 A=\sum_{i\in\mathrm{Fin}(s)}\{\mathrm{cf}(\pi_i)\}.
$$
Taking multiset cardinalities gives $s=|A|$, even if two summands coincide. This count uses the forms dictionary and `Gs.Automorphy` for the given geometric input and isobaric matching family, not semisimplicity; semisimplicity was used to identify the one-block case with irreducibility.

### Collapse a one-block witness using only the identity compact element

Suppose $s=1$. Transport $n=\sum_i m_i=m_0$, writing $\sigma=\sigma_0$. By [`InInd` and `Constituent`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L66-L79) there is an irreducible subquotient $V_1/V_0$ of the induced space with $P.\mathrm{IsoTo}(V_0,V_1)$. We only need the inclusion $V_1\subseteq\sigma.V$.

For $f\in V_1$ specialize `InInd` to $k=1$. It gives **one** function $\Phi$ for every $p$ and its block tuple. With just one block, every matrix qualifies, the modulus exponent is zero and the span `prods` consists of functions coming from $\sigma.V$ by evaluation on that single block. Thus $f$ belongs to $\sigma.V$. If the finite-index equivalence used for the block introduces a permutation matrix, its conjugation preserves this space: left rational invariance removes the left factor and stability under the compact infinity and finite actions absorbs the right factor. In particular no adelic Iwasawa decomposition is needed in this step.

Since $\sigma.W=0$ and $\sigma$ is irreducible, the nonzero stable subspace $V_1$ is all of $\sigma.V$, and its proper stable subspace $V_0$ is zero. Therefore the very same `IsoTo` witness serves for $\sigma$. The singleton equality for $A$ and [`OneRepresentation.parameters`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/AbstractNumberField/Statement.lean#L30-L37) give $\sigma.\mathrm{Rec}(\psi)$. Apply [Flath uniqueness](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/RestrictedTensorProducts/Statement.lean#L89-L92) first to $\sigma,\psi,P$ to get $P.\mathrm{Rec}(\psi)$, then to $P,\phi,\psi$ to get $\phi.\mathrm{Iso}(\psi)$. This identifies the full local parameters, including monodromy, by a global argument. Equality of Weil traces by itself would not do so.

Conversely suppose $P$ has a cuspidal realization $Q$. Choose a family of $Q$ by Flath and transfer it to $P$ along the given `IsoTo`. By uniqueness and the symmetry of family isomorphism, $Q.\mathrm{Rec}(\phi)$. Apply the forms dictionary to $Q$: its parameter family $\phi$ has a singleton model, hence is isobaric. Now apply `AdicReciprocity.cuspidal` directly to $\rho,\phi$ with the **given** matching and this witness $Q$. It yields irreducibility.

### Consequence for split PGL and limits of the shortcut

For irreducible $\rho$ with $\det\rho=1$, apply §§1–3 to the embedded cusp $Q$ itself. Its denominator vanishes, so the scalar action on functions is already trivial. Section 6 descends that space, and inflation identifies its class uniquely. For the determinant $\varepsilon^{n(n-1)/2}$ use the inverse twist of §5 before descending. This route to the irreducible case bypasses even the change of representative in §4.

The proof does **not** say a multiset of size greater than one has a matching fibre of size greater than one. Nor does it extract a cuspidal support from an arbitrary automorphic form with no matching input. For the wider constituent problem, [Langlands, Lemma 1 and Proposition 2](https://publications.ias.edu/sites/default/files/on-the-notion-of-an-automorphic-representation_rpl.pdf) distinguish the restricted tensor product description from the assertion of automorphic occurrence. The bare [`AutomorphicRepresentation.Langlands` definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L80-L83) should not be read as a classification of all given `Rep` objects.

**Source boundary.** The intended inputs are [`Results.words`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L111-L115) for Flath and the forms dictionary, [`Results.galois_to_automorphic`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L174-L176) for `Gs.Automorphy` and [`Results.automorphic_to_galois`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L190-L194) for the adic clause. This argument does not require a separate strong multiplicity-one theorem for arbitrary non-isobaric objects. It is not a kernel check.

### 7A. A two-sided embedded milestone using fewer inputs

Fix the field, positive rank, local data and coefficient comparison. Consider the relation on:

* geometric **irreducible** $\ell$-adic representations with determinant one, modulo $\mathrm{SL}_n$-conjugacy over $\overline{\mathbf Q}_\ell$;
* actual pinned **cuspidal records** $P$ with trivial central action, admitting an algebraic family.

Relate $\rho$ and $P$ when some $\phi$ satisfies `P.Rec rec φ` and `Matching ι ρ φ`. Under the pinned inputs this relation is a bijection. This is the central-trivial GL model of the cuspidal PGL problem. The assertion here is about **records**, not the much larger set of all presentations of isomorphic subquotients.

* From $\rho$, irreducibility gives semisimplicity. Apply [`AdicReciprocity.automorphic` then `cuspidal`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean#L25-L32) to obtain an algebraic isobaric matching family and an embedded cusp. Sections 1 and 3A at $k=0$ give the scalar identity directly because `Cuspidal` requires $W=0$.
* From $P$, its algebraic family is isobaric: a carried cusp gives a singleton by `OneRepresentation.parameters`, then use `Forms.isobaric`. Apply `galois` and `cuspidal` to produce an irreducible geometric matching representation. The finite scalar implication of §2 and the rank-one test of §1 give determinant one.
* For a fixed $\rho$, every matching **cusp** has an isobaric family by the preceding singleton argument. Thus `form_unique` identifies the families and [the two uses of the forms bijection](PGL-DECORATED-INTERFACE-REVIEW.md#1-the-pinned-dictionary-supplies-embedded-cuspidal-uniqueness) give equality of the actual records. For fixed $P$, Flath identifies its families; use `form_unique` to transfer the matching to a common family, then `representation_unique`. A GL conjugator is rescaled by an $n$th root of its inverse determinant. The matching is invariant under conjugation by invariance of the characteristic polynomial.

In contrast to the stronger assertion about **all matching constituents** in §7, this first milestone does not use `Gs.Automorphy` or analyze `InInd` at all. It does not require `IsWeilDeligneAt` mirror conformance to state and prove the matching bijection. Full local comparison, passage to the quotient function model, the noncuspidal fibre and the spectral assertions remain separate obligations. This is a reduced source proof target, not a claim of Lean verification.

## 8. Boundaries and regression cases

* Do not substitute `Rep.HasCentralExponent₃` or `Rep.Unitary` for (3): they control the absolute value of a scalar, not its phase. A nontrivial quadratic character in rank one passes the absolute-value test at $k=0$.
* Do not require scalar translation to fix the chosen representatives as functions. On the span of $1,t$ with translation $t\mapsto t+s$, quotient by constants to see the distinction.
* A degree $-1$ Weil element is compared with the **inverse** of the arithmetic lift. For $n=2,k=1$ the root product must be $q_v^{-1}$, not $q_v$.
* This identifies the scalar quotient for the stated function-space tests, not the full spectral decomposition. It does not verify any Lean declarations. The induction and multiplicity inputs of the dossier, as well as the implementation and independent replay, must still be accounted for separately.
