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

## 4. Exact central eigenfunctions without decomposing the automorphic space

There is a further issue in passing from (3) to [Lemma 3.2](PGL-FULL-CLOSURE.md). A trivial action on a quotient need not give even one invariant representative of a nonzero class. Nevertheless we can **realize an isomorphic subquotient inside the exact eigenspace**. The argument below needs no global generalized-eigenspace decomposition, logarithm of an operator or semisimplicity of the centre.

First, all scalar translations preserve both $V$ and $W$. For $W$, repeat the proof of §3 with the Capelli witness intersected with $W$ for each $f\in W$; the compact and finite actions already preserve $W$. Moreover the full central orbit of any $f\in V$ has finite-dimensional span. Indeed the compact finite unit group has finite orbit by the open level. The fractional ideal of a finite idèle, modulo principal ideals, has only [finitely many possibilities](https://leanprover-community.github.io/mathlib4_docs/Mathlib/NumberTheory/NumberField/ClassNumber.html). Fix finite idèle representatives. After removing one of these and a principal idèle (acting trivially), only a finite unit and an archimedean scalar remain. Now apply §3 to the finitely many required translates.

**Cyclic-space lemma.** Let $A$ be a commutative unital algebra of operators on $V$ preserving $W$. Suppose $V/W$ is nonzero and irreducible under a family of linear actions preserving $V,W$ and commuting with $A$. Assume each $Ag$ is finite-dimensional, and $A$ acts on $V/W$ via a character $\chi$. Then there are a stable subspace $U\subset V$ and $D\in A$ such that
$
 U+W=V,\qquad U\cap\ker D\subset W,\qquad
 DU\subset\{h\in V:ah=\chi(a)h\text{ for all }a\in A\}.
$
Consequently $DU/D(U\cap W)\simeq V/W$ equivariantly.

*Proof.* Choose $f\notin W$ minimizing $\dim Af$. Put $I=\{a\in A:af=0\}$ and $U=\{g\in V:Ig=0\}$. The commuting actions preserve $U$, which contains $f$, so irreducibility gives $U+W=V$. For every $g\in U$ there is a surjection
$
 Af\longrightarrow Ag,\qquad af\longmapsto ag.
$
It is well defined by the choice of $U$. For $g\notin W$ it is an isomorphism by minimality. In particular **any** $D$ with $Df\ne0$ has $U\cap\ker D\subset W$.

Now choose such a $D$ minimizing $\dim A(Df)$. For $a\in A$ put $b=a-\chi(a)1$. If $bDf\ne0$, minimality gives $A(bDf)=A(Df)$, hence $cbDf=Df$ for some $c\in A$. But then $g=(1-cb)f$ lies in $U$, is congruent to $f$ modulo $W$, and satisfies $Dg=0$, contradicting the preceding paragraph. Thus $bD\in I$ for every $a$, so $bDU=0$. The map $Dg\mapsto g+W$ on $DU$ is well defined, surjective and has kernel exactly $D(U\cap W)$. This proves the assertion.

**What to implement.** Take $A$ to be the span of the central translations, and $\chi$ their action on the nonzero quotient from (3). The character is well defined even if the translations satisfy linear relations. The commuting actions are exactly those in §2, with Lie operators restricted to smooth functions in $V$. Both $V'=DU$ and $W'=D(U\cap W)$ are stable subspaces of $V$, and irreducibility transfers along the displayed quotient isomorphism. For the precise [`Rep.IsoTo` interface](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L61-L63), take a linear section $s:V'\to U$ of $D|_U$ and extend it linearly to the ambient space of functions. Then $s(V')+W=V$, and for $h\in V'$ we have $s(h)\in W$ iff $h\in W'$. Each equivariance defect of $s$ lies in $U\cap\ker D\subset W$, exactly as required. No continuity of the section is needed.

For $k=0$ the functions in $V'$ themselves descend through the adelic scalar quotient. This proves the subquotient step; the analytic dictionary for the resulting functions, the parabolic and spectral identifications, and their Lean implementations remain distinct tasks. If $W=0$, simply use $D=1$.

**Stress test.** On a direct sum of two Jordan chains $a_1\to a_0\to0$ and $b_2\to b_1\to b_0\to0$ for $N$, take central translation $1+N$ and let $W$ be the span of every basis vector except $a_1$. Every fixed vector lies in $W$. With $f=a_1$ the construction gives $U=\ker N^2$, $D=N$, and $V'/W'=\langle a_0,b_0\rangle/\langle b_0\rangle$. Applying $D$ to **all** of $V$ would leave $b_1$ in the image, which is not fixed. Replacing $W'$ by $V'\cap W$ would kill the entire quotient.

## 5. Boundaries and regression cases

* Do not substitute `Rep.HasCentralExponent₃` or `Rep.Unitary` for (3): they control the absolute value of a scalar, not its phase. A nontrivial quadratic character in rank one passes the absolute-value test at $k=0$.
* Do not require scalar translation to fix the chosen representatives as functions. On the span of $1,t$ with translation $t\mapsto t+s$, quotient by constants to see the distinction.
* A degree $-1$ Weil element is compared with the **inverse** of the arithmetic lift. For $n=2,k=1$ the root product must be $q_v^{-1}$, not $q_v$.
* This proves a scalar criterion on the pinned GL subquotient. It does not construct the PGL space of automorphic forms, identify the full spectral decomposition, or verify Lean declarations. The remaining classical quotient comparisons of Lemma 3.2, norm twisting of Lemma 3.9, and the remaining completion contract are separate formalization obligations.
