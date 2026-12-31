# Determinant one on an arbitrary pinned subquotient: the archimedean slice, the §3B shortcut, and a Lean-ready chain

**Targets.**
* [PGL-PINNED-CENTRAL-BRIDGE.md](https://github.com/jawest/langlands-atg/blob/7bb89017172bbc29f13969aa5f6864c0ee4f8acf/research/reductive-reciprocity/PGL-PINNED-CENTRAL-BRIDGE.md) at `7bb8901`: §§3–4A and §7 (cited as **B**).
* The Lean sources of `review/opus-pgl-decorated-closure` at [`cdbb672`](https://github.com/jawest/langlands-atg/tree/cdbb6725dfb4a41cb705a1b1b9b7f17675fc4ad4/lean/pgl-decorated) (cited as **L**).
* Pinned [constantterm/gln at `9924a35`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) and its mathlib `d13f23b`.

**Method.** Source and proof work only; there are **no builds**. The Lean declarations in §9 are proposed signatures and have not been compiled. One identity was checked by a throwaway script (§2, N3), which is not pushed. Weight $k=0$ throughout; §10 says what changes for $k\ne0$.

## 0. Verdict

| Question | Answer |
|---|---|
| Does $\det\rho=1$ force $R(zI)f-f\in W$ for **every** idèle $z$ and an **arbitrary** pinned subquotient $W\subset V$? | **Yes, at source level.** It holds for every pinned `Rep` with Flath data whose family passes the cofinite determinant test. This includes all matching records. It uses neither closedness of $W$, nor a Schur lemma, nor stability of $W$ under archimedean scalars, nor `Gs.IsAutomorphic`. The only new input is the finite-dimensionality of each $f$'s archimedean scalar span (N6), from `IsAut.centreFinite` and `SmFin`. |
| §3B (bad finite places via the inducing cusps) | **Correct.** Two steps simplify. One Lean caveat applies: the compiled `finite_scalar_formula` needs characters trivial off a fixed $S$, which fails for cusps with nontrivial unramified central characters. A $b$-dependent variant is needed (N12–N13). The shortcut needs the heavy `Gs` clause. For the full idèle action it is superseded by N9, but it remains the only route to the finite places that avoids the archimedean slice. |
| Lie algebra + compact equivariance ⇒ all archimedean scalars? | **Yes on finite-dimensional slices, with no closedness.** For every stable $X\subseteq V$, in particular $X=W$, the slice $U_f\cap X$ is preserved by the radial derivatives (Capelli coefficient extraction). It is then preserved by the radial flows, by a finite-dimensional linear ODE. Compact scalars come from `Stable`. **Without `centreFinite` this is false** (E3). |
| Attempts to break the proof | A non-closed $W$ (E1) and a Jordan block (E2) do not break it. E1 shows why every limit must stay in a fixed finite-dimensional slice. E2 shows that exact invariance of representatives can fail, as **B** §6 says. E3 shows that `centreFinite` is the hypothesis doing the work. E4 is the `deriv` junk-value trap. |
| Gate G-arch (`TrivCC` along `IsoTo`) | **Closes with the same slice** (N10–N11). |
| Smallest missing Lean statement | `archSpan_finiteDimensional` (N6). With N6 taken as a hypothesis, N8 and N9 need only compiled declarations of **L** and mathlib. |

## 1. What the pin actually provides

All of the following are in the light closure that **L** already imports.

| Object | Source | What it gives | What it does **not** give |
|---|---|---|---|
| `Stable U` | [Defs.lean L35–36](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L35-L36) | `lie j X` at every place and for **every** identification (`AtInf`, [L17–18](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L17-L18)); `rt (jArch k)` for unitary $k$; `rt` by all of $\mathrm{GL}_n(\mathbf A_f)$ | positive archimedean scalars; closedness |
| `SmFin` | [L20–24](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L20-L24) | open level; a $C^\infty$ chart $\Phi$ with $f(g\,j_{\rm Arch}h)=\Phi(h)$ on invertible matrices over $\mathbf R^{r_1}\times\mathbf C^{r_2}$; finite-dimensional unitary-translate span | anything about $W$ |
| `IsAut.centreFinite` | [L29](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L29) | a finite-dimensional $U\ni f$ with `capelli j u ψ ∈ U` for all $u$, all $\psi\in U$, at every place and identification | $U\subseteq V$, or smoothness of members of $U$ |
| `lie`, `elementaryLieDerivative`, `capelli` | [EveryPlace/Statement.lean L84–90](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/EveryPlace/Statement.lean#L84-L90) | `lie j X φ g = deriv (t ↦ φ (g * j (exp (t•X)))) 0`; at real places `RCLike.I = 0`, so `elementaryLieDerivative = lie (single a b 1)`; at complex places it is $(\mathrm{lie}(E_{ab})-i\,\mathrm{lie}(iE_{ab}))/2$ | linearity of `deriv` off differentiable functions |
| `IsoTo` | [Defs.lean L61–63](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L61-L63) | intertwines Lie, unitary and finite translations **modulo** $W'$ | archimedean scalars |
| `Existence.central.2.2` (= **L** `LocalCentralCharacters`) | **L** [CuspCentral.lean L100–101](https://github.com/jawest/langlands-atg/blob/cdbb6725dfb4a41cb705a1b1b9b7f17675fc4ad4/lean/pgl-decorated/PGLDecorated/CuspCentral.lean#L100-L101) | a **continuous** central character at every finite place, bad ones included | anything global |

## 2. The archimedean slice (N1–N6)

Fix $P=(W\subset V)$. Write $j=j_{w,e}$ for the [`infinitePlaceEmbedding`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/EveryPlace/Statement.lean#L76-L80) at $w$, $e$, and $D=\mathrm{lie}\ j\ 1$.

* **N1 (curves).** For $f\in V$, $t\mapsto f(g\,j(\exp tX))$ is differentiable everywhere, with derivative $(\mathrm{lie}\,j\,X\,f)(g\,j(\exp tX))$. Indeed $j=j_{\rm Arch}\circ\mathrm{emb}(\kappa_w)$, with $\kappa_w$ the composite of $e^{-1}$, `Pi.single w` and the mixed-space equivalence. $\kappa_w$ is $\mathbf R$-linear and continuous: use `Real.RingHom.unique` ([Hom.lean L39](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Algebra/Order/Archimedean/Real/Hom.lean#L39)) at real places and [`Complex.ringHom_eq_id_or_conj_of_continuous`](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/Complex/Basic.lean#L242) at complex ones. Then compose with the `SmFin.smooth` chart, and use [`exp_add_of_commute`](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/Normed/Algebra/MatrixExponential.lean#L130) at the translated base point.
* **N2 (linearity and conjugation).** On $V$, $\mathrm{lie}\,j\,X$ is $\mathbf C$-linear in the function and $\mathbf R$-linear in $X$: it is the chart's derivative at $1$ in direction $\kappa_w X$. For $\bar e$ (conjugate identification), $\mathrm{lie}\,j_{\bar e}\,X=\mathrm{lie}\,j_e\,\bar X$, by [`map_exp`](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/Normed/Algebra/Exponential.lean#L579) for entrywise conjugation and $t$ real.
* **N3 (Capelli coefficients).** Let $X$ be stable with $X\subseteq V$ and $\psi\in X$. Then $\mathrm{capelli}\ j\ u\ \psi=\sum_{k\le n}u^k c_k$ with all $c_k\in X$, $c_n=\psi$ and $c_{n-1}=\sum_b\mathrm{elementaryLieDerivative}\ j\ b\ b\ \psi$.
  * The identity element of $S_n$ contributes $\prod_b(E_{bb}+u+\tfrac{n-1}2-b)$, and $\sum_b(\tfrac{n-1}2-b)=0$.
  * A nonidentity $\sigma$ moves at least two indices, so it has $u$-degree at most $n-2$.
  * No commutativity of the $E$'s is used. I checked the full foldr expansion in a free algebra for $n\le5$.
  * Linearity on $X$ needs N1. **(N3′)** If $\sum_{k\le n}u^kc_k\in U$ for $n+1$ distinct $u$, then every $c_k\in U$, by [`det_vandermonde_ne_zero_iff`](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/LinearAlgebra/Vandermonde.lean#L233).
* **N4 (radial stability).** Let $U$ be the `centreFinite` witness of any function and $X\subseteq V$ stable. Then $D(U\cap X)\subseteq U\cap X$. At a real place $c_{n-1}=\sum_b\mathrm{lie}(E_{bb})=D$ by N2. At a complex place, $U$ is Capelli-stable for both $e$ and $\bar e$, since `AtInf` quantifies over **all** continuous identifications. By N2,
$$
c_{n-1}^{e}+c_{n-1}^{\bar e}=\tfrac12\sum_b\bigl(\mathrm{lie}(E_{bb})-i\,\mathrm{lie}(iE_{bb})\bigr)+\tfrac12\sum_b\bigl(\mathrm{lie}(E_{bb})+i\,\mathrm{lie}(iE_{bb})\bigr)=D .
$$
* **N5 (radial flow).** Let $U'\subseteq V$ be finite-dimensional with $DU'\subseteq U'$. Then $R(j(\exp t))U'\subseteq U'$ for all real $t$. Take a basis $\psi_i$ and write $D\psi_i=\sum_kM_{ik}\psi_k$. By N1, $y(t)=(\psi_i(g\,j(\exp t)))_i$ satisfies $y'=My$. Then $\exp(-tM)y(t)$ has derivative zero ([`hasDerivAt_exp_smul_const`](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/SpecialFunctions/Exponential.lean#L382), [`is_const_of_deriv_eq_zero`](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/Calculus/MeanValue.lean#L751)). So $R(j(\exp t))\psi_i=\sum_k\exp(tM)_{ik}\psi_k$, **exactly, as functions**. No limit modulo $W$ is taken.
* **N6 (archimedean scalars).** For stable $X\subseteq V$ and $f\in X$:
  1. every archimedean scalar maps $f$ into $X$;
  2. the span $\mathrm{Arch}(f)$ of $\{R(j_{\rm Arch}(mI))f\}$ over units $m$ of $\mathbf R^{r_1}\times\mathbf C^{r_2}$ is finite-dimensional.

  Factor $m$ placewise as a positive part times a unitary scalar. Apply N4 and N5 to $U_f\cap X$ at each of the finitely many places, then `Stable`'s unitary clause. $\mathrm{Arch}(f)$ lies in the sum of the `compactFinite` spans of a basis of $U_f\cap V$.

**Answer to the archimedean question.** Yes. Lie and compact equivariance give all archimedean scalars on the finite-dimensional translation spans, without closing $W$. The flow of N5 is a finite linear combination, so $W$-membership is never obtained by a limit. Intersecting $U_f$ with $V$ is essential (E4).

## 3. Every idèle acts trivially on an arbitrary record (N7–N9)

* **N7.** A finite-dimensional subspace of $G(\mathbf A)\to\mathbf C$ with the product topology is closed ([`Submodule.closed_of_finiteDimensional`](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Topology/Algebra/Module/FiniteDimension.lean#L531)).
* **N8 (`trivCC_of_finite_formula`).** Take the hypotheses of **L** [`trivCC_of_embedded`](https://github.com/jawest/langlands-atg/blob/cdbb6725dfb4a41cb705a1b1b9b7f17675fc4ad4/lean/pgl-decorated/PGLDecorated/CuspCentral.lean#L522) **without** `hW : P.W = ⊥`: Flath data, continuous $\omega_v$ that are central characters of $c_v$, and $\omega_v=1$ off $S$. Assume also $\mathrm{Arch}(f)$ finite-dimensional for $f\in V$ (N6). Then `TrivCC P`.

  *Proof.* Fix $z=(z_\infty,z_f)$ and $f\in V$. For $a\in F^\times$ put $b_a=a_f^{-1}z_f$ and $z_a=(a_\infty,z_f)$.
  1. By [`principal_eq`](https://github.com/jawest/langlands-atg/blob/cdbb6725dfb4a41cb705a1b1b9b7f17675fc4ad4/lean/pgl-decorated/PGLDecorated/CuspCentral.lean#L286) and [`rt_principal`](https://github.com/jawest/langlands-atg/blob/cdbb6725dfb4a41cb705a1b1b9b7f17675fc4ad4/lean/pgl-decorated/PGLDecorated/CuspCentral.lean#L256), applied to $R(b_a)f\in V$, we get $R(z_a)f=R(b_a)f$ exactly.
  2. [`finite_scalar_formula`](https://github.com/jawest/langlands-atg/blob/cdbb6725dfb4a41cb705a1b1b9b7f17675fc4ad4/lean/pgl-decorated/PGLDecorated/CuspCentral.lean#L187-L193), which is already proved for **any** $W$, gives
  $$
  R(z_a)f-\textstyle\prod_{v\in S}\omega_v(z_v/a)\,f\ \in\ W\cap X,\qquad X=R(z_f)\,\mathrm{Arch}(f)+\mathbf Cf .
  $$
  3. $X$ is finite-dimensional, so $W\cap X$ is closed by N7.
  4. The map $(m,x_S)\mapsto R(m,z_f)f-\prod_S\omega_v(z_v/x_v)f$ is pointwise continuous on units, by [`arch_continuous`](https://github.com/jawest/langlands-atg/blob/cdbb6725dfb4a41cb705a1b1b9b7f17675fc4ad4/lean/pgl-decorated/PGLDecorated/CuspCentral.lean#L353) and `extChar_continuousOn`. It sends the dense image of $F^\times$ ([`weakApproximation`](https://github.com/jawest/langlands-atg/blob/cdbb6725dfb4a41cb705a1b1b9b7f17675fc4ad4/lean/pgl-decorated/PGLDecorated/WeakApprox.lean#L174)) into $W\cap X$.
  5. Hence it sends $(z_\infty,z_S)$ there. That value is $R(z)f-f$. ∎

  The bad characters are absorbed by their continuity, not by the level argument of **B** §3. Their triviality then *follows*, by `loc_central_one_of_fin`. N8 never asks whether $W$ is preserved by archimedean scalars.
* **N9 (`trivCC_of_det_one`).** Take the hypotheses of **L** [`trivCC_of_det_one_embedded`](https://github.com/jawest/langlands-atg/blob/cdbb6725dfb4a41cb705a1b1b9b7f17675fc4ad4/lean/pgl-decorated/PGLDecorated/CuspCentral.lean#L576) without `hW`. Then `TrivCC P`. Use the same body with `trivCC_of_embedded` replaced by N8 and N6. Only `exists_bad_finset` uses the determinant, so `Matching` can be weakened to the cofinite test `∀ᶠ v, WDSL (φ.fin v)`.

This closes **L**'s gate G-cc⇒ ([DEPENDENCIES.md L113](https://github.com/jawest/langlands-atg/blob/cdbb6725dfb4a41cb705a1b1b9b7f17675fc4ad4/lean/pgl-decorated/DEPENDENCIES.md#L113)) without its item (i), the Schur lemma: local characters come from `Existence.central.2.2`. Items (ii) and (iii) are `weakApproximation` and N6.

## 4. Independent check of B §3B

**Step 1.** This is [**B** L98–106](https://github.com/jawest/langlands-atg/blob/7bb89017172bbc29f13969aa5f6864c0ee4f8acf/research/reductive-reciprocity/PGL-PINNED-CENTRAL-BRIDGE.md#L98-L106). The clause [`constituents`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L46-L47) gives traces of $\phi_v$ and $\psi_v$ that agree at every finite place, together with $\psi.\mathrm{Sum}(\sigma)$.
* **First equality.** $\mathrm{tr}\,A^a=\sum\lambda^a$ over eigenvalues with multiplicity. Vandermonde in $a<d\le2n$ then matches the characteristic polynomials. **Correct.** `WD.ss` is convenient for Lean but not needed mathematically.
* **Second equality.** In [`WD.IsSum`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L50-L52) with twist $0$, the block matrix $J=[j_1|\dots|j_s]$ is $n\times n$ and surjective, hence invertible. Since $\psi_v(w)J=J\,\mathrm{diag}(\chi_{i,v}(w))$, determinants multiply. This is **correct and shorter** than concatenating eigenbases.

**Step 2.** This is [**B** L108–115](https://github.com/jawest/langlands-atg/blob/7bb89017172bbc29f13969aa5f6864c0ee4f8acf/research/reductive-reciprocity/PGL-PINNED-CENTRAL-BRIDGE.md#L108-L115). **Correct**, including the regrouping before cancellation. The conclusion is that $\prod_{v\in S}\delta_v(x_v)=1$ for all $x_S$.

**Lean caveat.** Individual cusps may have unramified local central characters that are nontrivial at infinitely many $v$. For example, take $\psi=\chi\boxplus\chi^{-1}$ with $\chi$ the quadratic character of conductor $5$. Then $\omega_{1,p}=\chi_p\ne1$ at every $p\equiv\pm2\bmod5$. The compiled `finite_scalar_formula` (hypothesis `hS : ∀ v ∉ S, ω v = 1`) therefore does not apply to the $\sigma_i$. **B**'s text already handles this with a $b$-dependent exceptional set. In Lean that needs:
* **N12** `finite_scalar_formula_at`, with `hS : ∀ v ∉ S, ω v (finUnitAt b v) = 1` (same proof);
* **N13** `unitChar_eventually_one`. Where [`Spherical`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/RestrictedTensorProducts/Statement.lean#L67-L68) holds, $e_v\ne0$ is $K_v$-fixed. For $b_v$ a unit, $b_vI\in K_v$ and $\pi_v(b_vI)e_v=\omega_v(b_v)e_v$, so $\omega_v(b_v)=1$ cofinitely.

**Step 3.** This is [**B** L117](https://github.com/jawest/langlands-atg/blob/7bb89017172bbc29f13969aa5f6864c0ee4f8acf/research/reductive-reciprocity/PGL-PINNED-CENTRAL-BRIDGE.md#L117). **Correct.** As **B** says, it gives finite places only.

## 5. What follows for each class

| Class | Finite places (`FinTrivCC`, local $\det=1$ everywhere) | Every idèle (`TrivCC`, given presentation) | Inputs beyond **L**'s compiled light layer |
|---|---|---|---|
| **Embedded cusps** ($W=\bot$) | compiled | compiled (`trivCC_of_det_one_embedded`). It uses limits of **values**, so needs no slice | none |
| **Matching constituents** ($P.\mathrm{Rec}\,\phi$, `Matching ι ρ φ`, $\psi$ isobaric, ρ geometric) | **§3B**, with no archimedean analysis. It also gives $\det\phi_v=\det\psi_v=1$ at every finite $v$, including $v\mid\ell$ | N9 (slice N6). §3B does not reach $z_\infty$, and `IsoTo` does not transport archimedean scalars, so the slice is needed again (N10–N11) | heavy `Gs` (§3B only); N12–N13 |
| **Arbitrary records** (any `Rep` with Flath data and the cofinite test (2)) | N9. **The slice is needed even for the finite bad places**: their characters are pinned down only through the archimedean limit | N9 | N1–N6 |

An exact invariant presentation is **B** §4 / §4A in all three classes. It is not needed for `TrivCC`.

## 6. G-arch: `TrivCC` along `IsoTo` (N10–N11)

* **N10.** `TrivCC P` implies $Df\in W$ for $f\in V$. The difference quotients $(R(j(\exp t))f-f)/t$ lie in $U_f\cap W$ by N5 and `TrivCC`, and they tend pointwise to $Df$ by N1. Apply N7.
* **N11 (`TrivCC.of_isoTo`).** Suppose `TrivCC P` and `P'.IsoTo P.W P.V`. Then `TrivCC P'`.
  1. **Finite part:** `FinTrivCC.of_isoTo` (**L** [CentralCharacter.lean L251](https://github.com/jawest/langlands-atg/blob/cdbb6725dfb4a41cb705a1b1b9b7f17675fc4ad4/lean/pgl-decorated/PGLDecorated/CentralCharacter.lean#L251)).
  2. **Unitary scalars:** the unitary clause of `IsoTo`.
  3. **Radial part, derivative:** `IsoTo`'s Lie clause with $X=1$ and N10 give $D(V')\subseteq W'$.
  4. **Radial part, flow:** on the slice $U'=U_{f'}\cap V'$, with $D(U'\cap W')\subseteq U'\cap W'$ (N4 for $X=W'$), write $\exp(tM)\psi-\psi=\sum_{k\ge1}t^kM^k\psi/k!$. This lies in the closed $U'\cap W'$.
  5. **Assembly:** combine the factors using N6 for $X=W'$.

  Alternatively, N9 applies to $P'$ directly once its family is transferred by Flath (`isoTo_iff_fam_iso`).

## 7. Attempts to break the proof

All four examples have $n=1$ and $F=\mathbf Q$, with $t=\log|x|_{\mathbf A}$.

* **E1 (non-closed $W$).**
  * **Setup:** $V=\mathrm{span}\{|x|_{\mathbf A}^{s}:s\in i\mathbf R\}$ and $W=\mathrm{span}\{|x|^{s}:s\ne0\}$.
  * **It is a pinned `Rep`:** every member is `IsAut`, with characters as Capelli eigenfunctions and bounded growth. Both spaces are stable, and $V/W$ is one-dimensional.
  * **Finite components are trivial:** `Loc` holds with $T(y)=y\cdot1\notin W$. I did not check `RecAt`.
  * **$W$ is not closed:** $|x|^{i/j}\in W$ tends pointwise to $1\notin W$.
  * **Outcome:** `TrivCC` holds and N8 proves it. But a limit of classes taken outside a fixed finite-dimensional slice would "prove" $[1]=0$.
* **E2 (generalized eigenvector).**
  * **Setup:** $V=\mathrm{span}\{1,L\}$ with $L=\log|x|_{\mathbf A}$ (left-invariant by the product formula), and $W=\mathbf C1$.
  * **Structure:** $D$ acts on $U_L=V$ by a Jordan block, and N5 gives $R(e^t)L=L+t$.
  * **Outcome:** `TrivCC` holds, but no representative of $[L]$ is scalar-invariant. This is **B** §6's boundary; §4/§4A change the presentation for that reason.
* **E3 (drop `centreFinite`).**
  * **Setup:** $\varphi=h(t)$ with $h=1/(1+t^2)$. It satisfies `SmFin`, `inv` and `growth`, but its derivatives are independent, so `centreFinite` fails.
  * **The stable span:** the smallest space containing $\varphi$ and stable in the pinned sense is $\mathrm{span}\{h^{(k)}(t+c):k\ge0,\ c\in\log\mathbf Q_{>0}\}$. Finite translates shift $t$ by $\log|b|_f$, and unitary scalars $\pm1$ act trivially.
  * **Outcome:** by uniqueness of partial fractions, $R(e^{1})\varphi=h(t+1)\notin W$, since $1\notin\log\mathbf Q_{>0}$. **Lie and compact equivariance alone do not give archimedean scalar stability.**
* **E4 (`deriv` junk).** Add to a `centreFinite` witness any nowhere-differentiable $\psi_0$. All its Lie derivatives are $0$, so `capelli j u ψ₀ = ∏_b (u + (n−1)/2 − b) ψ₀`, and the enlarged space is still a witness. So linearity and N3 must be stated on $U\cap V$, as **B** §3 already insists.

## 8. Remarks on B §§3–4A and 7

* **B §3** ([L42–60](https://github.com/jawest/langlands-atg/blob/7bb89017172bbc29f13969aa5f6864c0ee4f8acf/research/reductive-reciprocity/PGL-PINNED-CENTRAL-BRIDGE.md#L42-L60)) is correct as written. Its "uniform witness", coefficient extraction, conjugate cancellation and ODE are N3–N6. Its level argument for $S$ is a valid alternative to N8's continuity of $\omega_v$.
* **B §4, first paragraph** ([L127](https://github.com/jawest/langlands-atg/blob/7bb89017172bbc29f13969aa5f6864c0ee4f8acf/research/reductive-reciprocity/PGL-PINNED-CENTRAL-BRIDGE.md#L127)) is N6 for $X=W$. It is needed for §4/§4A and G-arch, **not** for (3).
* **B §4A** ([L150–181](https://github.com/jawest/langlands-atg/blob/7bb89017172bbc29f13969aa5f6864c0ee4f8acf/research/reductive-reciprocity/PGL-PINNED-CENTRAL-BRIDGE.md#L150-L181)) is correct. Its finiteness of $Af$ is N3–N6 without N5, and its "limit of numbers" is sound. It proves more than (3) and needs more than N8.
* **B §7** ([L273–316](https://github.com/jawest/langlands-atg/blob/7bb89017172bbc29f13969aa5f6864c0ee4f8acf/research/reductive-reciprocity/PGL-PINNED-CENTRAL-BRIDGE.md#L273-L316)) is unaffected. With N9, **every** member of the matching fibre, not just the embedded cusp $Q$, has `TrivCC` directly.

## 9. Lean-ready chain

These signatures are proposed and **unbuilt**. They are in namespace `PGLDecorated`, with the conventions of **L**, and `j := infinitePlaceEmbedding w e`.

```lean
-- N1  (SmFin.smooth; jArch ∘ emb κ_w; Real.RingHom.unique / Complex.ringHom_eq_id_or_conj_of_continuous)
lemma hasDerivAt_rt_exp (P : Rep F n) {f} (hf : f ∈ P.V) (w : InfinitePlace F) {𝕜} [RCLike 𝕜]
    (e : w.Completion ≃+* 𝕜) (he : Continuous e) (X : Matrix (Fin n) (Fin n) 𝕜) (g : G F n) (t : ℝ) :
    HasDerivAt (fun s : ℝ => f (g * j (Matrix.isUnit_exp ((s : 𝕜) • X)).unit))
      (lie j X f (g * j (Matrix.isUnit_exp ((t : 𝕜) • X)).unit)) t
-- N2
lemma lie_add_left, lie_smul_real, lie_sum   -- on SmFin functions, linear in X
lemma lie_conj (e) (he) (X) : lie (infinitePlaceEmbedding w (e.trans starRingAut)) X f
    = lie (infinitePlaceEmbedding w e) (X.map (starRingEnd ℂ)) f
-- N3, N3′  (hn : 0 < n)
lemma capelli_eq_poly {X : Submodule ℂ _} (hX : Stable X) (hXV : X ≤ P.V) {ψ} (hψ : ψ ∈ X) :
    ∃ c : Fin (n + 1) → AdelicFunction F n, (∀ k, c k ∈ X) ∧
      c ⟨n - 1, by omega⟩ = ∑ b, elementaryLieDerivative j b b ψ ∧ ∀ u, capelli j u ψ = ∑ k, u ^ (k : ℕ) • c k
lemma mem_of_poly_mem (U : Submodule ℂ M) (c : Fin (N + 1) → M) (h : ∀ u : ℂ, ∑ k, u ^ (k : ℕ) • c k ∈ U) : ∀ k, c k ∈ U
-- N4
lemma lie_one_mem (hX : Stable X) (hXV : X ≤ P.V) {U} (hU : AtInf fun _ _ j => ∀ u, ∀ ψ ∈ U, capelli j u ψ ∈ U)
    (w e he) : ∀ ψ ∈ U ⊓ X, lie j 1 ψ ∈ U ⊓ X
-- N5
lemma rt_exp_mem (U' : Submodule ℂ _) [FiniteDimensional ℂ U'] (hU' : U' ≤ P.V) (hD : ∀ ψ ∈ U', lie j 1 ψ ∈ U')
    (t : ℝ) : ∀ ψ ∈ U', rt (j (Matrix.isUnit_exp ((t : 𝕜) • 1)).unit) ψ ∈ U'
-- N6  (the smallest missing statement)
def archSpan (f : AdelicFunction F n) : Submodule ℂ (AdelicFunction F n) :=
  Submodule.span ℂ {ψ | ∃ m : (mixedEmbedding.mixedSpace F)ˣ, ψ = rt (jArch (blockScalarDiagonal n m)) f}
theorem archSpan_finiteDimensional (P : Rep F n) {f} (hf : f ∈ P.V) : FiniteDimensional ℂ (archSpan f)
theorem rt_jArch_scalar_mem (hX : Stable X) (hXV : X ≤ P.V) {f} (hf : f ∈ X) (m) :
    rt (jArch (blockScalarDiagonal n m)) f ∈ X
-- N8  (compilable now, with hArch as a hypothesis)
theorem trivCC_of_finite_formula (P : Rep F n) (c e T) (hT : c.IsProduct P e T) (ω) (hωc : ∀ v, Continuous (ω v))
    (hω : ∀ v, (c.fin v).IsCentralCharacter (ω v)) (S : Finset (Pl F)) (hS : ∀ v ∉ S, ω v = 1)
    (hArch : ∀ f ∈ P.V, FiniteDimensional ℂ (archSpan f)) : TrivCC P
-- N9
theorem trivCC_of_det_one (hA hL hLD hFr hLCC hFact hU) (P : Rep F n) {φ} (hφ : P.Rec rec φ)
    (hgood : ∀ᶠ v in cofinite, WDSL (φ.fin v)) : TrivCC P
-- N10, N11  (G-arch)
theorem lie_one_mem_W_of_trivCC (hP : TrivCC P) {f} (hf : f ∈ P.V) (w e he) : lie j 1 f ∈ P.W
theorem TrivCC.of_isoTo (hP : TrivCC P) (hiso : P'.IsoTo P.W P.V) : TrivCC P'
-- N12, N13  (§3B only)
theorem finite_scalar_formula_at (... ) (hS : ∀ v ∉ S, ω v (finUnitAt b v) = 1) : ...
theorem unitChar_eventually_one (hsph : c.Spherical e) (hω) (b) : ∀ᶠ v in cofinite, ω v (finUnitAt b v) = 1
```

**Build order.** N7, N8 and N9 with `hArch` as a hypothesis need only compiled declarations of **L** and mathlib. Then N1, N2, N3/N3′, N4, N5 and N6 discharge `hArch` within the light closure. The case $n=0$ is trivial, since $\mathrm{GL}_0$ is trivial; N3 needs $0<n$.

**Test examples for N6/N8:**
* E2 checks the Jordan flow formula: expected $R(e^t)L=L+t\cdot1$.
* E1 checks that N8 does not use closedness of $W$.
* E3 is the negative control: N4–N6 must fail without `centreFinite`.

## 10. Scope

Weight $k\ne0$ (the C-algebraic twist) changes only the bookkeeping:
* replace $\omega_v=1$ off $S$ by $\omega_v=|\cdot|_v^k$ off $S$;
* the limit term becomes $B(b_a)^k=|z_f|^k|a_\infty|^k\to|z|_{\mathbf A}^k$, by the product formula.

This note claims no Lean verification and edits neither **B** nor **L**. It does not touch the spectral, parabolic or quotient-function obligations of **B** §§5–6.
