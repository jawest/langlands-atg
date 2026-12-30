# Products and restriction of scalars: the adjoint type-A closure bridge

**Review draft, 30 December 2026.** This is a formal mathematical consequence of the [split PGL closure dossier](PGL-FULL-CLOSURE.md), with the same conditional GL input and the same scope of the nonsemisimple attachment. It is not an independent proof of that input, a new transfer conjecture, or a Lean build. The purpose is to remove a piece of the final assembly gate in [the completion contract](COMPLETION-CRITERIA.md); it does not close that gate.

## 1. Statement

Let \(F\) be any number field, \(E_i/F\) any finite extensions (not necessarily Galois), and \(n_i\ge 2\). Put
\[
 H=\prod_i\operatorname{Res}_{E_i/F}\mathrm{PGL}_{n_i}.
\]
For every coefficient prime and comparison isomorphism, assuming exactly the classical GL inputs of the split PGL dossier over the fields \(E_i\), the four assertions (A)–(D) of that dossier hold for \(H\), interpreted as follows.

* Full geometric \(L\)-sections of \({}^LH\) correspond, as a groupoid, to tuples of geometric \(\mathrm{SL}_{n_i}\)-representations of \(G_{E_i}\). Complete reducibility is tested on these coordinates. The semisimple category corresponds bijectively to tuples of the actual isobaric automorphic representations on the factors. This is not a claim that a single linear companion of the whole induced parameter separates sections.
* Every actual \(L\)-algebraic automorphic subquotient has the factorwise isobaric retraction and local constituent decorations. The nonsemisimple attachment, its domain, and exact equivalence relation are transported factorwise. In particular no additional assertion of surjectivity onto the nonisobaric decorations is made.
* Good-place Satake comparison is the cycle-product comparison, not comparison of matrices in a single factor at \(v\). At every finite place, including ramified extensions and places above the coefficient prime, comparison of full Weil–Deligne parameters is the product of the comparisons over all \(w\mid v\); the Deligne \(\mathrm{SL}_2\) is retained. At infinity all embeddings and all real involutions are included. The passage does not forget local decorations or require a transfer to \(F\).
* Discrete occurrence and cuspidality are factorwise; multiplicities multiply. Continuous spectral fibres and constituent fibres are products with their factorwise equivalence relations. The C-algebraic version uses **one** cyclotomic projection, not independent square roots for the different factors. Its determinant conditions are \(\det r_i=\varepsilon_{E_i}^{n_i(n_i-1)/2}\).

In particular these assertions are unconditional consequences *of the conditional split PGL theorem*, over arbitrary number fields and on its exact arithmetic category, for every adjoint group whose simple factors become split type A after the indicated restriction of scalars. No inner division forms, outer unitary forms, arbitrary centers or coupled central quotients are included.

## 2. The groupoid, not just the set, in Shapiro

For one factor write \(\Gamma=G_F\), \(D=G_E\), and \(X=\Gamma/D=\mathrm{Hom}_F(E,\bar F)\). Choose representatives \(s_x\) with \(s_{x_0}=1\). The pinned dual group is \(A^X\), \(A=\mathrm{SL}_n\), with \((g\cdot a)_x=a_{g^{-1}x}\); the section is written \(c(g)\rtimes g\). If \(r:D\to A\), put
\[
 c_r(g)_x=r(s_x^{-1}g s_{g^{-1}x}).
\]
The argument of \(r\) belongs to \(D\), and the product identity for two successive arguments proves \(c_r(gh)=c_r(g)(g\cdot c_r(h))\). Evaluation \(c(d)_{x_0}\) therefore recovers \(r\).

Conversely let \(c\) be any cocycle and put \(b_x=c(s_x)_x\). Expanding the identity \(g s_{g^{-1}x}=s_x(s_x^{-1}g s_{g^{-1}x})\) gives
\[
 c(g)_x b_{g^{-1}x}=b_x r(s_x^{-1}g s_{g^{-1}x}).
\]
Thus \(c\) is conjugate to \(c_r\) by \(b\). If \(a\) intertwines two normalized sections, applying the equation to \(s_x\) in coordinate \(x\) gives \(a_x=a_{x_0}\). Evaluation is consequently fully faithful as well as essentially surjective; in particular the centralizer of the entire section is the centralizer of \(r\), not a product of independent copies. The same construction works with any pinned \(D\)-group by using coinduction and the transported action. Products of distinct factors remain independent.

Geometricity is intrinsic. The faithful permuted block representation of \(A^X\rtimes\operatorname{Perm}(X)\) for the coordinates is the usual linear induction of \(r\) after this normalization. It is finitely ramified if \(r\) is, excluding the finite set of ramified primes of \(E/F\). Conversely restriction to a normal closure \(L\) of \(E/F\) is a direct sum of conjugate restricted coordinate representations, or one can restrict to \(D\) and use the \(x_0\) summand. At a prime above \(\ell\), de Rhamness of the induction is equivalent to that of the factors: over a sufficiently large common finite local extension the permutation disappears, and de Rhamness is stable under direct sums and summands and descends across finite extensions. For the latter, if \(V\) is de Rham over \(L\), the de Rham period space over \(L\) has semilinear descent for a finite Galois extension \(L/K\); its invariants have the same dimension over \(K\). The same reasoning gives equivalence for tensor-defined geometricity. The coordinate Hodge multisets are indexed by the actual embeddings of \(E\), not by an averaged weight over embeddings of \(F\).

## 3. Local comparison, including ramified places

The double cosets \(G_{F_v}\backslash\Gamma/D\) are indexed by places \(w\mid v\). Restricting the preceding formula to each orbit gives the identical cocycle construction for \(G_{E_w}\subset G_{F_v}\) (after the chosen embeddings); these constructions recover the original local section up to full simultaneous conjugacy. This is the explicit nonabelian Mackey–Shapiro calculation. The argument on \(W_{F_v}\times\mathrm{SL}_2\) is identical, with stabilizer \(W_{E_w}\times\mathrm{SL}_2\). The inclusion of the Deligne factor uses the identity on that factor; in ordinary WD form the absolute-value character restricts to the absolute-value character of \(W_{E_w}\), because the residue degree is incorporated by \(q_w=q_v^{f(w/v)}\). With compatible choices of tame logarithm, the nilpotent operator is unchanged on restriction; a different normalization of the logarithm is a different WD presentation, not an additional residue-degree correction. The conductor/depth need not be preserved through a ramified extension; no such assertion is required. The arithmetic WD construction commutes with restriction to finite extensions: away from \(\ell\) this follows from the same tame logarithm and conjugate inertia coordinates, and above \(\ell\) from restriction of the potentially semistable period construction. Frobenius semisimplification is likewise compatible, as can be seen by powering a Frobenius lift and noting that Jordan semisimple and unipotent factors commute. Thus local comparison is exact in the normalizations of the individual PGL dossiers. For the LLC transport see [Aubert–Plymen, Theorem 1.2 and (1.1)](https://pure.manchester.ac.uk/ws/portalfiles/portal/197791634/1_s2.0_S0022314X21001992_main.pdf); their depth formulas are not a premise of this proof. The explicit orbit argument works also for non-Galois extensions.

At a good place \(v\), \(\mathrm{Frob}_v\) permutes \(X\); a cycle at \(w\) has length \(f(w/v)\). The product of the matrix components around it is conjugate to \(r(\mathrm{Frob}_w)\). For tuples with the fixed permuting part the conjugacy class of the whole Frobenius element is exactly the collection of conjugacy classes of cycle products (solve the conjugation equations successively around a cycle). In characteristic zero an intertwiner of two determinant-one products can be scaled to determinant one; all comparisons are in the connected pinned dual. This proves both directions of good-place Satake matching. The unramified Satake identification is the one for the identical local group \(\prod_{w\mid v}\mathrm{PGL}_n(E_w)\) with its normalized modulus, hence no extra norm twist. Excluding finitely many \(F\)-places excludes only finitely many \(E_i\)-places, so the PGL uniqueness theorem and Chebotarev apply to each coordinate, even if \(E_i/F\) is not Galois. At a real or complex place the same argument uses archimedean Weil groups. In the real-to-complex orbit there is no real involution of the stabilizer to specify separately; the complex weights and Shapiro determine the induced parameter. For real stabilizers use the real comparison in the split dossier. See [Borel, Corvallis, §8.4](https://www.math.utah.edu/~ptrapa/math-library/borel/borel-automorphic-L-functions.pdf) for the restriction-of-scalars identification.

## 4. Actual automorphic representations and spectral data

By the universal property of Weil restriction
\[
 (\operatorname{Res}_{E/F}G)(F)=G(E),\qquad
 (\operatorname{Res}_{E/F}G)(\mathbf A_F)=G(\mathbf A_E).
\]
These are identities of the rational subgroup and the restricted product of local groups (choose integral models outside a finite set). The automorphic quotients are therefore identical, not merely related by base change or automorphic induction. Parabolics and their unipotent radicals correspond by Weil restriction, and integrating the same constant term only changes a choice of Haar measure by a nonzero normalization. Thus cuspidality, admissibility, the actual spectral decomposition and multiplicity are preserved. For a product the quotient and Haar measure are products, so the Hilbert tensor product gives the product decomposition and product discrete multiplicities.

For the entire category of actual automorphic subquotients, not just square-integrable objects, use the constituent theorem invoked in the split dossier: parabolics, cuspidal supports and normalized induction on the product are the products of those on the factors. Irreducible admissible constituents are exterior tensor products; their local constituent decorations are the products of those of the factors. Conversely given actual support and local choices in every coordinate, choose the corresponding product support and product local constituents, spherical almost everywhere; the global constituent theorem proves actual occurrence. This avoids assuming all moderate-growth automorphic functions are finite sums of simple tensors. Association and isobaric retraction are factorwise, so there is no new cross-factor ambiguity. Direct integral spectral labels for the product consist of the product of all factor labels with the product measure. A factor outside the discrete spectrum prevents a product from being discrete. Fibres for the pinned nonsemisimple attachment, with its prescribed infinity type, are products: equality of restrictions at every place is precisely equality of each factor's local data by §3. Classifying the image of that attachment is still the factorwise open Selmer problem described in the split dossier.

For L/C-algebraicity itself, the absolute root data are products of the individual root data, indexed by embeddings. The infinitesimal character and half-sum of positive roots have the same indexing. Thus L- and C-integrality are both componentwise; compare [Buzzard–Gee §3.1, p.16](https://arxiv.org/pdf/1009.0785), which explicitly verifies preservation under restriction of scalars.

## 5. One C-group, one cyclotomic constraint

A tempting but incorrect construction for the product is to adjoin an independent \(\mathbf G_m\) to every geometric coordinate. Write \(Y\) for the disjoint union of all embedding-index sets, with \(n_y=n_i\) on the corresponding orbit. In the Buzzard–Gee construction the central element of order at most two is \((2\rho^\vee)(-1)\), which in the split PGL factors is \(((-1)^{n_y-1}I)_{y\in Y}\). Consequently the extended connected dual is
\[
 \widetilde A =
  \frac{\prod_{y\in Y}\mathrm{SL}_{n_y}\times\mathbf G_m}
       {\langle(((-1)^{n_y-1}I)_y,-1)\rangle}.
\]
Its projection \(d([a,\mu])=\mu^2\) is the *common* cyclotomic projection. The map
\[
 [a,\mu]\longmapsto ((\mu^{n_y-1}a_y)_y,\ t=\mu^2)
\]
identifies this group with the closed subgroup of
\(\prod_y\mathrm{GL}_{n_y}\times\mathbf G_m\) defined by
\[
 \det M_y=t^{n_y(n_y-1)/2}\quad(y\in Y).
\]
Indeed the order-two kernel is exactly the displayed quotient; given a point on the right choose either square root of \(t\), the resulting \(a_y\) have determinant one and the alternate choice gives the same quotient point. This is an isomorphism of algebraic groups (a central isogeny with trivial kernel after quotient in characteristic zero), equivariant for the permutation action. It is the fibre product of the individual C-groups **over the same \(d\)**. The formula agrees with [Buzzard–Gee §5.3](https://arxiv.org/pdf/1009.0785). Applying §2 to the matrix cocycles with this determinant and \(t=\varepsilon_F\) gives on each stabilizer \(\det r_i=\varepsilon_{E_i}^{n_i(n_i-1)/2}\). Conversely the induced cocycle determinant is initially \(\varepsilon_F(s_x^{-1}g s_{g^{-1}x})^{k}\) with \(k=n_i(n_i-1)/2\). Correct it by the scalar coboundary \(u_x=\varepsilon_F(s_x)^{(n_i-1)/2}\) (choose the finitely many square roots individually); then the determinant is exactly \(\varepsilon_F(g)^k\). No square root of the cyclotomic character as a character of \(G_F\) is needed. Full faithfulness with determinant constraints follows by the same evaluation argument, rescaling the finitely many conjugating matrices to determinant one. This works also for mixed odd and even ranks.

The same correction uses ε restricted to local Weil groups (or the corresponding norm character) for the local C-data. Local comparison and the actual spectrum now transport as above using the C-normalized component correspondences. In particular a common half-norm shift is a statement on an ambient linear realization for each factor, not a character of the adjoint group \(H\) itself.

## 6. Boundary and use

This is the split-adjoint restriction/product part of the final assembly. It proves that no new automorphic transfer or arithmetic patching is needed merely to pass from the split PGL theorem over all number fields to these groups. It also states a transport lemma for any independently closed family whose \(L\)- and C-group data and local comparisons have the corresponding functorial form. It cannot be applied to pretend a nontrivial central quotient is a product: the common-center fibre and multiplicity problems in [REVERSE-TYPE-A-CLOSURE.md](REVERSE-TYPE-A-CLOSURE.md) are genuinely different. It does not replace the local comparison for inner forms, prove generalized automorphy, or settle the full general reductive row. No end-to-end Lean verification was performed.

**Review targets:** (i) check all four statements of PGL closure are preserved without strengthening the nonsemisimple target; (ii) check the common cyclotomic correction, especially non-Galois stabilizers and even ranks; (iii) confirm exact local WD normalization in the induced form and the global product constituent theorem. These are mathematical review gates, not new conjectural inputs.
