# Inner GL: a global arithmetic support classification with exact local refinements

**Review draft, conditional on the pinned arithmetic GL statements.** This is a candidate replacement for an unrestricted ordinary-WD bijection, analogous to [the split PGL closure dossier](PGL-FULL-CLOSURE.md). It extends the [discrete classification](inner-gl-speh.md) and the [centered product theorem](inner-gl-induced-speh.md), and handles arbitrary real inducing twists and non-isobaric constituents. The point is to separate global arithmetic support, actual local refinements, and the nonsemisimple geometric attachment. It is not a claim that every automorphic representation has a genuine global geometric realization of its chosen full intrinsic WD data; that image problem is a separate arithmetic lifting question. In particular do not promote the Full meter until this formulation and its proofs pass independent review against the [completion contract](COMPLETION-CRITERIA.md).

## 1. Target, input and conventions

Let \(F\) be any number field, \(D/F\) any central division algebra of degree \(d\), \(H=\mathrm{GL}_m(D)\), \(n=md\), and \(\ell\) any coefficient prime with a fixed coefficient isomorphism \(\iota\). Our automorphic objects are actual irreducible automorphic representations in the Borel–Jacquet/Langlands constituent sense, whose archimedean infinitesimal character is \(L\)-algebraic. This includes nonunitary inducing twists and members with nonspherical components at places where the globally cuspidal support is spherical. Use geometric Frobenius, so \(\epsilon_\ell\leftrightarrow\nu\), with \(\nu\) the ordinary determinant, reduced norm or Weil absolute value.

The arithmetic input is the classical interpretation of the full pinned GL correspondence in ranks at most \(n\): irreducible geometric representations correspond to \(L\)-algebraic cuspidal representations including their allowed twists; semisimple sums correspond to isobaric GL representatives, with all-finite full Frobenius-semisimplified WD comparisons and the specified archimedean comparison. These are [Matching and reciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23713-L23730), [local comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean), and [the nonsemisimple attachment clauses](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean), as audited in [PGL §2](PGL-FULL-CLOSURE.md#2-upstream-interface). The local input from classical representation theory is ordinary LLC for inner GL (including the quaternionic real case), Langlands's automorphic constituent theorem, and the global extended Jacquet–Langlands classification of Badulescu–Renard. There is no new conjectural functorial transfer in the construction.

## 2. Arithmetic support: a nonnegative polynomial division test

Let \(R\) be a semisimple geometric representation of dimension \(n\). Partition its irreducible constituents into orbits under integral Tate twist. The action on each isomorphism class is free: if \(U\simeq U(j)\), comparing determinants forces \(\epsilon_\ell^{j\dim U}=1\), hence \(j=0\). Choose a representative \(U\) in each orbit; define the Laurent polynomial
\[
 M_U(T)=\sum_{j\in\mathbf Z}m_jT^j,\qquad
 m_j=\operatorname{mult}_{R}(U(j)).
\]
Let \(A\) be the \(L\)-algebraic split cuspidal correspondent of \(U\). Compute \(K=K(A,D)\) by the local compatibility rule in [the discrete note §1](inner-gl-speh.md#1-statement): at every nonsplit finite place take the least common multiple of \(1\) for \(d_v\mid pb\) or \(s=d_v/\gcd(d_v,p)\) otherwise, over each \(\tau\boxtimes S_b\); at real nonsplit places take 2 if a one-dimensional Weil summand occurs, 1 otherwise. The scalar norm twists preserve all these divisibility tests, so \(K\) belongs to the whole orbit.

Define the minimal string polynomial \(B_K(T)=1+T+\cdots+T^{K-1}\). Call \(R\) **inner-support-admissible** exactly when for every orbit
\[
       M_U(T)=B_K(T)Q_U(T),\qquad Q_U\in\mathbf Z_{\ge0}[T,T^{-1}].
\tag{1}
\]
This is an exact finite test; one can divide formally or recursively subtract the multiplicity at the lowest remaining exponent at each of the next \(K\) consecutive slots, failing as soon as a coefficient becomes negative. The quotient is unique because the Laurent polynomial ring is a domain. Changing the representative of the orbit merely translates \(M_U,Q_U\) by the same power. No ordering of repeated constituents or decomposition of overlapping strings is required.

For each \(T^j\) in \(Q_U\), counted with its coefficient, form the split essentially discrete representation
\[
   \Delta_{U,j}=\operatorname{MW}(\rho,K)\nu^{a+j+(K-1)/2},
       \qquad A=\rho\nu^a,\quad\rho\text{ unitary cuspidal}.
\tag{2}
\]
Every \(\Delta_{U,j}\) is compatible globally and has a **cuspidal** inner antecedent \(C_{U,j}\) by the minimal-compatible-length theorem. The rank of this antecedent is \(K\dim U/d\), an integer by the compatibility rule. This determines an unordered multiset of essentially cuspidal inner representations, called \(\mathcal C_R\). The sum of their inner ranks is \(m\). We will use explicit **local** parameters of these representations, not presuppose any global existence beyond the established theorem (2).

### Theorem A (all arithmetic cuspidal supports)

Under the stated input, inner-support-admissible semisimple geometric \(R\) are in bijection with unordered global essentially cuspidal supports of actual \(L\)-algebraic automorphic representations of \(H\). In particular the parameter is neither a list of arbitrary compatible Speh lengths nor a choice of grouping. It is the minimal-string quotient (1).

**Proof.** By [Badulescu, Proposition 5.7(b,c)](https://arxiv.org/pdf/0704.2920#page=33) and [Badulescu–Renard, §18, final paragraph](https://arxiv.org/pdf/0905.4143#page=45), every actual automorphic irreducible has a unique essentially cuspidal inducing support up to permutation, even for non-discrete members, determined from its good local spherical components. The extended global transfer classifies every inner cuspidal support member as the inner antecedent of a minimal compatible Speh string with an arbitrary real norm shift.

The infinitesimal character of a normalized parabolic induction and all of its constituents is obtained by concatenating the infinitesimal characters of its inducing representations. This applies to the real quaternionic group as well. Extended discrete transfer preserves infinitesimal character, by the finite-string calculation of [the real formula §3.4](inner-gl-speh.md#34-real-nonsplit-places). Thus the assumed \(L\)-algebraicity of a constituent forces each contributing split cuspidal norm twist at the start of each minimal Speh string to be \(L\)-algebraic: its translated exponents occur among the integral exponents of the whole representation. This uses the infinitesimal character, not a claim of whole real Weil-parameter equality under Jacquet–Langlands.

Submit these split cusp starts to arithmetic GL, take their \(K\) successive Tate twists and sum. This constructs \(R\). Its multiplicities are exactly (1), and its almost-everywhere Frobenius polynomials are the good spherical eigenvalue multisets of the original automorphic object. Chebotarev and Brauer–Nesbitt recover \(R\) independently of the support. Conversely start with (1); (2) and the minimal length theorem produce precisely the inner cusp supports. At almost every place the normalized induction of them has a unique spherical constituent. Choose a local constituent at the remaining finitely many places. Langlands's actual automorphic constituent theorem makes its restricted tensor product automorphic. Its infinitesimal character is algebraic by the previous argument and (2). Polynomial division recovers the original support and vice versa. \(\square\)

## 3. Exact local refinements from arithmetic inputs (no global occurrence test in their definition)

For each \(R\) satisfying (1), we now define finite sets of purely local refinements. At a finite place \(v\), compute the Frobenius-semisimplified WD of each seed \(U(j)\) using the pinned GL comparison, including \(v\mid\ell\). Given each original block \(\tau\boxtimes S_b\) and length \(K\), calculate the **intrinsic** local parameter \(\Phi_{U,j,v}\) of its inner cusp-support factor by [formulas (5)–(6)](inner-gl-speh.md#31-finite-places); this is needed even if the split WD has nonrelevant blocks. At complex or real split places use the split local LLC and Speh quotient, and at real nonsplit places use the explicit character-to-two-dimensional-Weil-block replacement of [§3.4](inner-gl-speh.md#34-real-nonsplit-places). These computations determine the full local parameters, not just their semisimplifications.

In the local Grothendieck group \(K_0(H(F_v))\), use classical inner LLC to label the irreducible basis by relevant local parameters. For \(\Phi\) let \([\Phi]\) denote its basis vector. The multiplication between the basis groups for varying ranks of the same local division algebra is normalized parabolic induction. At finite places this is the usual multisegment induction ring (Tadić and [Mínguez–Sécherre](https://arxiv.org/abs/1110.1467)); at archimedean places it is the local Harish–Chandra module induction ring with ordinary LLC. These are local representation-theoretic objects. Their use does not ask whether some global automorphic representation with the given local classes already exists.

Define integers \(c_v(\phi)\) by the finite expansion
\[
       \prod_{U,j}[\Phi_{U,j,v}] = \sum_{\phi}c_v(\phi)[\phi].
\tag{3}
\]
Multiplicity in the factor list is literal. For clarity one can compute (3) by expressing each input in the standard module basis of the local Langlands classification, multiplying by induction in stages, then expanding in the irreducible basis; positivity of a coefficient means an actual local constituent. There is no need to assume every parameter with the correct semisimple shadow occurs. This is essential: if an input is a fixed local Steinberg irreducible, its constituents do not include the one-dimensional spherical constituent of a *different* standard module having the same infinitesimal character. Finiteness of (3) is the finite-length theorem for local parabolic induction. Multiplication in this Grothendieck ring is order independent, by the commutativity of normalized induction at the level of constituents for general linear groups (equivalently use the union of the standard inducing data).

Call a local refinement \(\phi_v\) admissible if \(c_v(\phi_v)>0\). At good places, there is a distinguished unique spherical refinement, because normalized induction of unramified representations has one-dimensional hyperspecial invariants and invariants over characteristic zero are exact. A **decorated support** is \(R\) as in (1), together with a choice of admissible \(\phi_v\) at every place, spherical for almost all \(v\). Every condition in this definition is a test on the global geometric semisimple object and explicitly determined local representation rings. In particular the local coefficients are a numerical recipe, not a global packet-existence axiom.

### Theorem B (exact automorphic fibre)

Decorated supports are in bijection with all actual \(L\)-algebraic automorphic irreducible representations of \(H\) up to isomorphism. For each \(R\), its entire weak correspondence fibre is the restricted product of the finite local sets \(\{\phi:c_v(\phi)>0\}\). Its exact local composition multiplicities in the specified induction are \(c_v(\phi_v)\).

**Proof.** Theorem A recovers the unique inducing support of any given automorphic representation. Its local irreducibles are constituents of the induction and hence yield admissible parameters in (3); conversely a choice of admissible local constituents with almost-everywhere sphericity occurs by Langlands's [Lemma 1 and Proposition 2 on automorphic representations](https://publications.ias.edu/sites/default/files/notion-ps.pdf#page=2), applied to the actual global essentially cuspidal support from (2). Flath uniqueness identifies global irreducibles if and only if all their local components agree. By LLC, agreement is exactly agreement of the selected \(\phi_v\). This proves both directions and the fibre description, including existence of each allowed mixed local choice. \(\square\)

There is no claim of a single finite global packet for a weakly specified \(R\). For example the infinitely many competitors in [the centered product note](inner-gl-induced-speh.md#proof) have the same weak arithmetic support but use nonspherical refinements at different places. Also the coefficients in (3) are composition multiplicities, not multiplicities of point spectrum inside \(L^2\).

## 4. Local-global comparison: the correct ordinary WD replacement

At every finite place the underlying Frobenius-semisimple **Weil action in WD coordinates** of \(\phi_v\) is isomorphic to that of the semisimple global \(R\). The proof at the original cusp-support factors is formula (7) in [the discrete note](inner-gl-speh.md#32-the-underlying-weil-representation), including inertia types and all twists. It extends to every local constituent of the induction: an inner GL irreducible has a unique local supercuspidal support, preserved under taking subquotients of parabolic induction. The LLC for inner GL attaches to an essentially square-integrable segment of a supercuspidal inner \(\sigma\) a split Weil–Deligne block with Deligne length multiplied by its inner step \(s(\sigma)\); the Weil twists of that block enumerate the same consecutive characters as the sum over the segment of supercuspidal twists. This is the same string identity (7). Apply the Langlands classification, summing over its essentially square-integrable support, to get the required identity for every local subquotient, with repeated Weil types kept separate. Equivalently, this is the infinitesimal character compatibility of inner LLC. See [Aubert–Baum–Plymen–Solleveld, §2](https://arxiv.org/abs/1305.2638) for the inner LLC and its construction by the square-integrable transfer and Langlands classification.

The selected **full** \(\phi_v\), not just its Weil part, determines the intrinsic monodromy at that place. At archimedean places the global Hodge–Tate and infinity comparison for all seed starts, with the specified consecutive shifts and the real quaternionic replacement, gives the common infinitesimal character of all local constituents. The full archimedean class is again the chosen refinement. In particular signs lost under quaternionic reduced norm are not artificially reconstructed from its scalar central character. No global nonsemisimple representation is silently assumed to realize these independently selected local refinements.

This is a precise all-place arithmetic comparison on **decorated semisimple parameters**. Every full local WD and every archimedean parameter is recovered, and the difference from the ordinary WD of \(R\) is explicit. It accounts for the known counterexamples to intrinsic equality even on the discrete locus and for ambiguities of the weak support.

## 5. The nonsemisimple attachment and its exact domain

Let \(V\) be any continuous geometric representation, not assumed semisimple. Require \(R=V^{ss}\) to satisfy (1). At every finite place form its actual Frobenius-semisimplified WD \(\phi_v(V)\). Require:
\[
     \phi_v(V)\text{ relevant for }H(F_v),\qquad
                  c_v(\phi_v(V))>0 .
\tag{4}
\]
At every archimedean place choose one of the admissible refinements of \(R\) (this is the infinity enhancement, rather than an arbitrary hidden choice of nonsemisimple infinity convention). There is no existential global occurrence condition in (4). The local test uses the ordinary nonsemisimple WD of \(V\) itself, including places above \(\ell\).

Under these conditions Theorem B constructs an actual inner automorphic representation with exactly these local data. At almost every finite place \(V\) is unramified and Frobenius-semisimplification gives the unique spherical constituent, so the choices are restricted. Its semisimple support is \(R\): exactness of local WD on potentially semistable coefficients, and of the Frobenius-semisimplified Weil action, gives the same weak support as \(V^{ss}\). Two admissible geometric objects with archimedean enhancements give the same representation if and only if their finite Frobenius-semisimplified WD classes are equal at every finite place and their chosen archimedean refinements agree. In particular those equalities force equal semisimple supports by Chebotarev, but not conjugacy of nonsemisimple global representations. This is the exact equivalence rule for this attachment.

Conversely, an arbitrary decorated support lies in the image of this *geometric* attachment if and only if a geometric extension of its \(R\) exists with the selected finite WD classes. This is a global extension-realization problem, not a consequence of the GL `own` rule (whose direction starts with a geometric object, rather than asserting an extension realizing every arbitrary automorphic constituent). The unbounded [inner Speh family](INNER-SPEH-ALL-DEGREES.md) verifies this condition on a particularly substantial locus. Theorem B already covers the automorphic representatives outside that image as decorated semisimple objects. We should independently review whether this target is the exact inner analogue of the split PGL dossier, rather than conflating it with a nonsemisimple surjectivity assertion.

## 6. Actual discrete occurrence and exact discrete multiplicity

There is a simple arithmetic test for discreteness within a fixed weak support \(R\). It can occur only if \(R\) has a single twist orbit and its polynomial is
\[
 M_U(T)=T^j(1+T+\cdots+T^{hK-1})
\]
for some \(h\ge1\); every exponent occurs once. Indeed [Badulescu–Renard Theorem 18.1 and Proposition 18.2](https://arxiv.org/pdf/0905.4143#page=44) classify every essentially discrete inner representation as the antecedent of one split Speh string of minimal length \(K\) times \(h\). Conversely in this case the unique candidate is the actual transfer (2) with length \(hK\) instead of \(K\). Its local parameters are given by the same finite and real block recipes, so this identifies its exact decorated point in the fibre of Theorem B. It has multiplicity one in the discrete spectrum, after untwisting its unique real modulus. There is no other discrete point in the fibre, by the classification and weak-to-strong discrete multiplicity one. The candidate is cuspidal exactly when \(h=1\), residual otherwise. Thus this criterion distinguishes the actual residual constituent from the other possible local choices in the same fibre.

For completeness, the continuous spectrum is normally organized by essentially discrete data on Levi subgroups and normalized unitary induction modulo association, not by multiplicities of arbitrary automorphic subquotients as eigenvectors. The ordinary Langlands spectral theorem remains the spectral multiplicity description. An explicit comparison with (1)–(3) can be made by partitioning the quotient strings into the consecutive \(K\)-spaced same-cusp strings of individual discrete blocks, applying the classification to each, and taking the prescribed unitary Levi induction. No extra global geometric lifting is implied by that spectral decomposition. A full review should verify the exact Plancherel equivalences if they are required beyond this classification of the actual irreducible constituent category.

## 7. Algebraicity shift and proposed closure gates

For an inner form of GL, the absolute root system is of type \(A_{n-1}\). Twisting by the appropriate common half-integral reduced norm power \((n-1)/2\) converts the \(C\)-algebraic infinitesimal convention to the \(L\)-algebraic convention, as in the split case. This twist applies to the entire automorphic object, including the character on the center, not individual inner ranks. Formulate the geometric input in the matching C-group convention rather than requiring a half-integral Tate twist over \(E\). It remains to write out the pinned C-group interface and check all normalizations against the existing PGL dossier.

Proposed closure tests:

* **Domain and both directions:** Theorems A and B cover all inner \(\mathrm{GL}_m(D)\), arbitrary fields, arbitrary ranks and algebraic induction constituents. No common real twist or genericity restriction.
* **Exact local comparison:** (3), §4, (4), including the intrinsically changed WD, with explicit local parameters of all inducing support members. Needs independent check of ordinary inner LLC's infinitesimal character property and archimedean constituent compatibility.
* **Actual occurrence and multiplicities:** Theorem B, literal local constituent coefficients, §6 discrete occurrence and exact multiplicity one. Check spectral-category distinction and continuous multiplicities independently.
* **Nonsemisimple scope:** §5 gives the exact conditional attachment from admissible geometric objects, while every actual automorphic object is covered by decorated semisimple support. Image classification is not claimed; compare carefully to the split PGL acceptance rule rather than weaken the contract.
* **Dependencies and Lean:** precise imported GL hypotheses and classical theorems as above. Independently review all source hypotheses, construct arithmetic polynomial and actual local-recipe interfaces, then integrate Lean. No new end-to-end Lean verification here.

The most useful immediate referee tasks are to attack the proof of (1) for arbitrary real norm shifts and algebraicity, check the exact local ring criterion without circularity, and decide if §5 indeed meets the previously adopted nonsemisimple comparison target. Only then consider Full promotion. 

Finite arithmetic support tests: run `node checks/check_inner_gl_support.js` from this directory; 5,832 exact overlapping-string tests passed. This is a polynomial decoding check only, not a Lean proof or verification of local representation theory.
