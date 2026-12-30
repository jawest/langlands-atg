# Referee report: products, restriction of scalars, tori and the inner adjoint quotient

**Independent referee pass, 30 December 2026.** Branch `review/opus-adjoint-torus-assembly-audit`, based on `review/dot-restriction-product-closure` at `232690592ab031219830ffd9ffb4de2ceb9560e4`. The three notes are refereed as one assembly theorem:

* [RESTRICTION-PRODUCT-CLOSURE.md](RESTRICTION-PRODUCT-CLOSURE.md) (R);
* [TORUS-FULL-CLOSURE.md](TORUS-FULL-CLOSURE.md) (T);
* [INNER-ADJOINT-CLOSURE.md](INNER-ADJOINT-CLOSURE.md) (I).

The standard is the [completion contract](COMPLETION-CRITERIA.md). The inner GL candidate ([6246cf6](https://github.com/jawest/langlands-atg/blob/6246cf6ee14832b95a1e5e17663a78f91615bae9/research/reductive-reciprocity/INNER-GL-FULL-CLOSURE-DRAFT.md)) is treated as an *input under separate review*. Only the clauses (I) actually uses are listed in §4.4; that audit is not repeated here. Corrections are made in place in the three notes and marked *[referee]*. The finite checks are in [`checks/check_adjoint_torus_assembly.py`](checks/check_adjoint_torus_assembly.py) (all pass). No Lean work was done.

**Publication update:** The independently reviewed [inner GL dossier](INNER-GL-FULL-CLOSURE.md) was published at `572832c9` after this referee pass, with its standard representative, real signs and canonical attachment. Thus the remaining conditional dependency of the inner adjoint deduction is discharged at the mathematical level, on the pinned classical GL and established-theorem assumptions. The historical referee verdict below is preserved; the final general assembly and full Lean proofs remain open.

## 0. Verdict

| Note | Verdict | Corrections required |
|---|---|---|
| R | **Accept.** It is a correct formal consequence of the reviewed split PGL dossier for \(\prod_i\operatorname{Res}_{E_i/F}\mathrm{PGL}_{n_i}\), over arbitrary (non-Galois) \(E_i\), in both normalizations. | (a) The C-parameter groupoid is a **2-fibre product** over the cyclotomic \(\mathbf G_m\)-groupoid, not a product: its centralizers have a common \(s\). (b) Grothendieck's \(N\) is rescaled by \(e(w/v)\) on restriction. The two WD representations are isomorphic, which needed a proof (supplied). (c) The coinduced action for a nontrivial pinned \(D\)-action is now written out. None changes a conclusion. |
| T | **Accept.** The exact sequence \(0\to\Sha^1_\ell\to\mathcal C_\ell(T)\to\mathcal X_{\rm alg}(T)\to0\), both avatar directions, and the local WD comparison at **every** place without discarding norm-quotient classes are proved. | (a) Precise unit-image argument. (b) ι-compatibility of the local torus correspondence on smooth characters (proved by the same induced-torus lift). (c) Birkbeck 3.2(b)'s local–global square is really Langlands [Lan97, Thm 2(b)]; BG p. 26 explains why it transfers to \(k^\times\). Cite it that way. |
| I | **Accept as a deduction, conditional.** The quotient \(\mathrm{GL}_m(D)\to\mathrm{PGL}_m(D)\), the determinant ↔ central character identification (including real quaternionic places) and the C-normalization are correct. | Cleaner intrinsic determinant proof; twisting-element justification; generalized-eigenspace step; transport hypotheses for \(\operatorname{Res}\) of inner factors. **Status stays conditional** on the inner GL candidate. |
| Assembly | **Accept as a scoped, conditional assembly theorem** (§1) for every connected reductive \(G\) whose derived group is adjoint with all simple factors of inner type A. | It **does not** close the final row of the contract. Remaining central-coupling and outer-form problems are listed in §7. **No meter change.** |

## 1. The assembled theorem, as refereed

**Lemma 1.1 (the covered class).** If \(G\) is connected reductive and \(G^{\rm der}\) is adjoint, then multiplication \(G^{\rm der}\times Z(G)^0\to G\) is an isomorphism.

*Proof.* Multiplication is a central isogeny with kernel \(\{(z,z^{-1}):z\in G^{\rm der}\cap Z(G)^0\}\). This intersection is central in \(G^{\rm der}\), so it lies in \(Z(G^{\rm der})=1\). \(\square\)

The converse fails: \(\mathrm{SL}_2\times\mathbf G_m\) splits as a product with non-adjoint derived group. Only the displayed implication is used. Thus the class of §1 is exactly the class of products \(H\times T\) with \(H\) adjoint of inner type A.

**Assembly Theorem (conditional).** Let \(F\) be a number field, \(\ell\) a prime and \(\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C\). Let \(G\) be connected reductive over \(F\) with \(G^{\rm der}\) adjoint and every simple factor of inner type A, so that
\[
 G\;\cong\;\prod_i\operatorname{Res}_{E_i/F}\mathrm{PGL}_{m_i}(D_i)\times T,\qquad T=Z(G)^0,
\]
with \(D_i\) central division over \(E_i\) and \(n_i=m_i\deg D_i\ge2\). Put \(H=G^{\rm der}\), let \(Y\) be the disjoint union of the sets \(\mathrm{Hom}_F(E_i,\bar F)\), and put \(k_y=n_y(n_y-1)/2\). Then:

1. **Parameters.** Geometric \({}^LG\)-parameters, as a groupoid, are equivalent to \(\prod_i\{\)geometric \(\mathrm{SL}_{n_i}\)-representations of \(G_{E_i}\)\(\}\times\{\)geometric \(\widehat T\)-cocycles\(\}\). Semisimplicity is tested factorwise. The C-dual group is
\[
 \widehat{\widetilde G}=\{((M_y)_{y\in Y},t):\det M_y=t^{k_y}\}\times\widehat T ,
\]
and C-parameters (\(d=\varepsilon\)) form the 2-fibre product of the factor C-groupoids over the cyclotomic groupoid. On isomorphism classes this is the product of the classes with \(\det r_i=\varepsilon_{E_i}^{k_i}\).
2. **Automorphic objects.** Actual algebraic automorphic representations of \(G\) are exterior tensor products of those of the factors. Algebraicity, cuspidal supports, constituent fibres, discrete multiplicities (all equal to 1) and continuous spectral fibres are products, with \(A_G=A_T\) quotiented on the torus factor.
3. **Factor theorems.** Split factors (\(D_i=E_i\)) satisfy (A)–(D) of the [split PGL dossier](PGL-FULL-CLOSURE.md) over \(E_i\). Nonsplit factors satisfy (I)§1, i.e. the determinant-one restriction of the inner GL candidate. The torus satisfies (T)§1.
4. **Local–global.** At a finite \(v\), the local datum is the product over \(w\mid v\) of the factor data for \(G_{E_w}\). These are full Frobenius-semisimplified WD with monodromy and the Deligne \(\mathrm{SL}_2\), the decorated refinements for inner factors, and the smooth part of the local torus character, including \(v\mid\ell\). At infinity, Hodge–Tate data are indexed by embeddings and complex conjugation is compared by BG's recipe, which is multiplicative in products.
5. **Ambiguity.** Two semisimple global parameters give the same automorphic representation iff their \(H\)-components are conjugate and their \(T\)-components differ by \(\Sha^1_\ell(\widehat T)\). There is no cross-factor ambiguity. For nonsemisimple parameters the factor equivalence rules (PGL Prop. 8.1, candidate §5) apply factorwise.

*Status.* If all \(D_i\) are split, the theorem is conditional only on the reviewed split PGL dossier (hence on the pinned gln interpretation) and on classical inputs: Weil restriction, Langlands's constituent theorem, Langlands/Birkbeck for tori, BG §§3–5, and rank-one Fontaine. With nonsplit \(D_i\) it is conditional in addition on the inner GL candidate.

## 2. Restriction and products (R)

### 2.1 Nonabelian Shapiro on the whole section groupoid

All identities in R§2 were re-derived; the formulas are correct as written.

* \(s_x^{-1}gs_{g^{-1}x}\in D\).
* The cocycle identity for \(c_r\).
* Evaluation \(c\mapsto(d\mapsto c(d)_{x_0})\) is a homomorphism for an arbitrary cocycle, because \(d^{-1}x_0=x_0\).
* The normalization \(c(g)_xb_{g^{-1}x}=b_xr(s_x^{-1}gs_{g^{-1}x})\) with \(b_x=c(s_x)_x\). It follows from expanding \(c(gs_y)=c(s_xd)\) in coordinate \(x\) and using \(s_x^{-1}x=x_0\).

Full faithfulness: an intertwiner \(a\) of \(c_r,c_{r'}\), evaluated at \(g=s_x\) in coordinate \(x\), gives \(a_x=a_{x_0}\), because \(c_r(s_x)_x=r(1)=1\). Conversely, every \(a_0\in\mathrm{Hom}(r,r')\) gives the \(\Gamma\)-invariant diagonal \(a\). Hence \(\mathrm{Hom}(c_r,c_{r'})=\mathrm{Hom}_D(r,r')\). This is an equivalence of groupoids, not just a bijection of sets. The check script verifies, on the non-Galois model \(S_4\supset S_3\) with \(r\) of dimensions 2 and 3, that the solution space of the intertwining equations has dimension \(\dim\mathrm{End}_D(r)\). It also verifies the renormalization of a randomly conjugated cocycle.

The block representation \(V=\bigoplus_xV_x\) is faithful on \(\widehat H\rtimes\mathrm{Gal}(L/F)\), where \(L\) is the normal closure, because the kernel of \(\Gamma\) on \(X\) is \(G_L\). The section's composite with it is \(\operatorname{Ind}_D^\Gamma r\) (character identity checked). Geometricity is therefore that of \(\operatorname{Ind}r\), and it is equivalent to that of \(r\) by restriction to \(G_L\) or to \(D\).

Semisimplicity is also equivalent. In characteristic zero a representation is semisimple iff its restriction to an open finite-index subgroup is. \(r\) is a summand of \(\operatorname{Res}_D\operatorname{Ind}r\), and \(\operatorname{Res}_{G_L}\operatorname{Ind}r\) is a sum of conjugates of \(r|_{G_L}\).

The caveat in R§1 is important and correct: \(\operatorname{Ind}r\simeq\operatorname{Ind}r^\sigma\) whenever \(\sigma\) normalizes \(D\), so the linear companion does not separate sections. \(\widehat H\)-conjugacy does.

### 2.2 Non-Galois fields, local WD and the Deligne factor

Fix an embedding \(\bar F\to\bar F_v\). The \(G_{F_v}\)-orbits on \(X\) are the places \(w\mid v\), the stabilizer of \(s_wD\) is \(s_wG_{E_w}s_w^{-1}\), and the restricted section is the induced section of \(r|_{G_{E_w}}\) up to simultaneous conjugacy. This is the same normalization identity applied to the subgroup. No Galois hypothesis is used. On \(W_{F_v}\times\mathrm{SL}_2\), \(\mathrm{SL}_2\) acts trivially on \(X\). The passage between WD form and \(\mathrm{SL}_2\) form uses \(|\cdot|^{1/2}\), and \(|\cdot|_{F_v}|_{W_{E_w}}=|\cdot|_{E_w}\) because \(|N_{E_w/F_v}x|_{F_v}=|x|_{E_w}\). So the Deligne factor is transported with no residue-degree correction.

**Correction (tame logarithm).** With canonical tame characters, \(t_{\ell,F_v}|_{I_{E_w}}=e(w/v)\,t_{\ell,E_w}\), because \(\varpi_F=u\varpi_E^{e}\) and inertia fixes \(u^{1/m}\). Therefore Grothendieck's \(N\) for \(\rho|_{G_{E_w}}\) is \(e\cdot N\), not \(N\). The original sentence ("unchanged with compatible choices") is true only for the noncanonical choice \(t_{\ell,F}|_{I_E}\). The repair is the lemma \((r,cN)\simeq(r,N)\), now proved in R§3 by the Frobenius-weight grading (checked numerically). Above \(\ell\), \(N\) on \(B_{\rm st}\) is canonical with the normalization \(\log p=0\) and is literally unchanged, and the \(D_{\rm pst}\) Weil action uses absolute Frobenius powers, so restriction is exact. Frobenius semisimplification commutes with restriction, because the semisimple part of \(r(\Phi)^f\) is the \(f\)-th power of the semisimple part of \(r(\Phi)\).

Good places: the cycle-product description of \(\widehat H\)-conjugacy in the coset \(\widehat H\rtimes\mathrm{Frob}_v\) is standard and correct. The density-one set of degree-one places \(w\) suffices for Chebotarev on each \(E_i\).

Archimedean places: for a complex \(w\) over real \(v\), every element \(a\rtimes c\) with \(a_xa_{cx}=1\) is conjugate to \(1\rtimes c\). So the Galois and automorphic involutions are automatically conjugate, as R says. For real \(w\), the coordinate is \(r(c_w)\) and PGL (A3) applies.

### 2.3 Actual automorphic objects and multiplicities

\((\operatorname{Res}G)(\mathbf A_F)=G(\mathbf A_E)\) as topological groups. Rational parabolics of \(\operatorname{Res}_{E/F}G\) are Weil restrictions of parabolics of \(G\) (CGP A.5.15). For products, the cuspidal spectrum is \(L^2_{\rm cusp}(G_1)\hat\otimes L^2_{\rm cusp}(G_2)\), since constant terms along \(P_1\times G_2\) and \(G_1\times P_2\) both vanish. Irreducible admissible representations of a product are exterior tensor products. Langlands's constituent theorem, valid for any reductive group, then gives automorphy of \(\pi_1\otimes\pi_2\) iff each \(\pi_j\) is automorphic. This argument does not require automorphic forms to be finite sums of simple tensors, as R correctly notes.

Discrete multiplicities multiply (adelic groups are type I) and are all 1 here. On the packet side, \(S_{c_r}=\pi_0(Z_{\mathrm{SL}_n}(r)/\mu_n)=1\) (added to R§4). The Res-preservation of L/C-algebraicity is BG §3.1, p. 16 (verified against arXiv v3).

### 2.4 The common cyclotomic C-group and its determinant correction

Verified against BG Prop. 5.3.3 (arXiv v3, p. 32): \(e=\chi(-1)\), where \(\chi\) is the sum of the positive roots of \(G\) viewed as a cocharacter of \(\widehat T\). For \(H\), \(\chi_H=(\chi_y)_y\), so \(e_H=((-1)^{n_y-1}I)_y\), and there is **one** quotient by \((e_H,-1)\). Kernel and image of \([a,\mu]\mapsto((\mu^{n_y-1}a_y),\mu^2)\) were re-derived. Bijectivity onto the reduced group \(\{\det M_y=t^{k_y}\}\) in characteristic zero gives an isomorphism. The kernel was computed by the script for the tuples \((2),(3),(2,3),(2,2),(4,3,2),(5,6)\). It is always of order 2, whereas independent \(\mathbf G_m\)'s would give order \(2^{|{\rm factors}|}\).

The determinant correction is correct with the sign as written. The induced determinant is \(\varepsilon(g)^k\varepsilon(s_x)^{-k}\varepsilon(s_{g^{-1}x})^k\), and conjugating by \(u_x=\varepsilon(s_x)^{(n-1)/2}\) gives \(u_x^n=\varepsilon(s_x)^k\), which exactly cancels it. The script confirms that the raw induced cocycle *fails* \(\det=\varepsilon^k\) on the non-Galois model, and that the corrected one satisfies it, for \(n=2\) (a genuine square root \(i\) is needed) and \(n=3\). Two missing details are now in R§5:

* The correction is independent of choices up to conjugacy by \((\mu_n\text{-scalars},1)\in\widehat{\widetilde H}\).
* The normalizing conjugator lies in \(\widehat{\widetilde H}\), not merely in \(\prod\mathrm{GL}\).

**Correction (groupoid).** Conjugation by \((b,s)\in\widehat{\widetilde H}\) requires a *common* \(s\) with \(\det b_y=s^{k_y}\). The C-groupoid of \(H\) is the 2-fibre product over \(\{\varepsilon\}\) with \(\mathrm{Aut}=\mathbf G_m\). Isomorphism classes agree with tuples, because each factor automorphism group surjects onto \(\mathbf G_m\) through \((s^{(n_i-1)/2}I,s)\). Centralizers are strictly smaller than the product of factor centralizers when there are at least two factors. This matters for any future C-normalized \(S\)-group computation, not for PGL, where packets are singletons.

General form, added to R§5: for any \(G_1\times G_2\), \(\widehat{\widetilde{G_1\times G_2}}\cong\widehat{\widetilde G_1}\times_{\mathbf G_m}\widehat{\widetilde G_2}\). Local C-data: \(\hat\xi(|w|^{1/2})\) is central and \(\Gamma\)-fixed, and evaluation at \(x_w\) commutes with it because \(|\cdot|_F=|\cdot|_E\) on \(W_{E_w}\). Hence the local twist on each coordinate is \(|\cdot|_{E_w}^{t_n}\), as PGL (D-ii) requires.

## 3. Tori (T)

### 3.1 Birkbeck's exact quotient

Verified against the published text (JTNB 32 (2020), Thm 3.2). Its hypotheses on \(D_0\) are: divisible abelian topological group, \(\mathrm{Hom}(\mathcal G,D_0)\) finite for finite \(\mathcal G\), and Hausdorff for the kernel statement. \(k^\times=\overline{\mathbf Q}_\ell^\times\) satisfies all three. The theorem is for the relative group \(W_{K/F}\). Birkbeck Prop. 3.1 (Hausdorff \(D\)) identifies \(H^1(W_{K/F})\) with \(H^1(W_F)\), and T§2 correctly identifies these with \(H^1_c(G_F)\). Two facts make this work:

* \(C_E/C_E^0\cong G_E^{\rm ab}\) is compact for number fields, so \(W_{E/F}/C_E^0\cong\mathrm{Gal}(E^{\rm ab}/F)\) topologically.
* A Galois cocycle with abelian restriction to \(G_E\) factors through \(\mathrm{Gal}(E^{\rm ab}/F)\).

Local triviality agrees for \(W_{F_v}\) and \(G_{F_v}\), by density.

**Correction (citation).** Birkbeck deduces "kernel = locally trivial classes" from a global/local commutative square. He asserts it with a reference only to Weil-group functoriality (his Prop. 1.5, which is Tate's diagram). The substantive input is Langlands [Lan97, Thm 2(b)]. That theorem is proved first for abstract homomorphisms, and BG p. 26 observes that it uses no feature of the topology of \(\mathbf C^\times\). It therefore holds for \(k^\times\) via the abstract isomorphism \(\iota\). T§2 now cites it in this form. This is a documentation fix, not a mathematical gap.

### 3.2 The reverse geometric avatar

Correct. The norm \(\operatorname{Res}_{E_\ell/\mathbf Q_\ell}T_E\to\operatorname{Res}_{F_\ell/\mathbf Q_\ell}T\) becomes, over \(\overline{\mathbf Q}_\ell\), the product over \(\sigma\) of the multiplication maps \(T_\sigma^{[E:F]}\to T_\sigma\). It is surjective with connected (toral) kernel. An open subgroup of the kernel's \(\mathbf Q_\ell\)-points is Zariski dense, since its closure has full dimension, so the algebraic germ of \(\chi\circ N\) descends to an **integral** character \(\nu\) of the target. The norm is a submersion (trace on Lie algebras), so \(\chi=\nu\) on an open subgroup.

Away from \(\ell\), finiteness of the inertia image holds after restriction to \(G_E\), because the image of a pro-\(p\) group in \(\mathcal O^\times_{E'}\) is finite. Almost-everywhere unramifiedness follows from continuity on \(\prod_{v\notin S}T(\mathcal O_v)\) into a torsion-free \(1+\ell^N\mathcal O\). The inverse construction and the cancellation on \(T(F)\) are as in BG Prop. 4.1.7–Lemma 4.1.11. The numbering and content were verified: Lemma 4.1.11 is exactly the real-place correction \(j\mapsto\lambda_v(-1)\).

### 3.3 The induced-torus extension and full WD without losing norm-quotient classes

The concern is genuine. \(H^1(W_K,\widehat T)\to H^1(W_L,\widehat T)\) has kernel containing \(H^1(\mathrm{Gal}(L/K),\widehat T)\), which is dual to the finite norm quotient \(T(K)/N_{L/K}T(L)\). A comparison made only after restriction to a splitting field determines the WD class only modulo that group. The lifting lemma is the right repair, and every step was checked.

1. Permutation lattice \(\mathbf Z[S]\twoheadrightarrow X^*(T)\), giving \(T\hookrightarrow P\) with torus quotient. Surjectivity persists after \(\operatorname{Res}_{K/\mathbf Q_\ell}\) and \(\otimes k\) (\(\bigoplus_\sigma\) of surjections), so \(\lambda\) extends to \(\widetilde\lambda\).
2. **Unit image.** The original justification was loose. It is now precise:
   * \(\chi\) is unit-valued on \(N_{L/K}T(L)\), by functoriality with the Galois characters of \(G_L\).
   * That subgroup has finite index, since \(\widehat H^0(\mathrm{Gal}(L/K),T(L))\) is finite. Hence valuations vanish on all of \(T(K)\).
   * By compactness and Baire, together with finite generation of \(T(K)/U_T\), the image lies in \(\mathcal O_{E'}^\times\) for a single finite \(E'\).
3. \(\widetilde\lambda_0=\widetilde\lambda\cdot\varpi^{-v\circ\widetilde\lambda}\) is unit-valued and has the same germ.
4. \(\chi/\widetilde\lambda_0|_T\) is smooth. It descends to \(T(K)U/U\subset P(K)/U\), a finitely generated abelian group. It extends to all of \(P(K)/U\) with values in the divisible group \(\mathcal O_k^\times\), using finitely many roots, so the values lie in a finite extension and the image is compact.
5. \(\widetilde\chi\) is locally algebraic with compact image. Each Shapiro coordinate \(\widetilde\chi_j\) of \(L_j^\times\) therefore extends to \(G_{L_j}^{\rm ab}\) and is de Rham. So \(\widetilde c\) is a genuine **Galois** class, and \(\hat p\circ\widetilde c=c\) by functoriality and injectivity of \(H^1(G_K)\to H^1(W_K)\).
6. WD commutes with \(\hat p\) (Tannakian) and with Shapiro. On \(P\) the comparison is rank-one Fontaine with geometric Frobenius. Hence \(\mathrm{WD}(c)=\hat p\circ\mathrm{rec}_P(\widetilde\chi_{\rm sm})=\mathrm{rec}_T(\widetilde\chi_{\rm sm}|_T)\), and \(\widetilde\chi_{\rm sm}|_T=\chi/\lambda\) by uniqueness of algebraic germs.

**Correction (ι-compatibility).** The last equality, and the claim at \(v\nmid\ell\), compare a \(k^\times\)-valued local correspondence with Langlands's complex one. For nonsplit \(T\) this needs an argument, and the same lift supplies it (added to T§3). Extend a smooth complex \(\chi_0\) from \(T(K)\) to \(P(K)\) by divisibility. On \(P\) both correspondences are Shapiro plus coefficient-free local class field theory. Functoriality along \(\widehat P\to\widehat T\) then gives \(\mathrm{rec}^k_T\circ\iota^{-1}=\iota^{-1}_*\circ\mathrm{rec}^{\mathbf C}_T\) on smooth characters. This proves the full local WD comparison for **every** torus at **every** finite place, keeping the norm-quotient classes. At \(v\mid\ell\) and \(v\nmid\ell\) alike, \(N=0\) and Frobenius is semisimple, since after the splitting field the parameter is a sum of characters and semisimplicity descends from \(\Phi^f\).

### 3.4 Kernel, spectrum, products

The kernel argument (vanishing on \(G_E\) by Chebotarev, inflation from \(H^1(\mathrm{Gal}(E/F),\widehat T(k))\cong H^1(\mathrm{Gal}(E/F),X^*(T)\otimes\mathbf Q/\mathbf Z)\cong H^2(\mathrm{Gal}(E/F),X^*(T))\), which is finite; the uniquely divisible part of \(k^\times\) contributes nothing) is correct. The kernel consists of finite-image classes, which are automatically geometric. The spectrum and multiplicity-one statements are correct with \(T(F)A_T\backslash T(\mathbf A)\) compact.

In a product, \(\widehat{\widetilde{H\times T}}=\widehat{\widetilde H}\times\widehat T\), with no second \(\mathbf G_m\) (BG Prop. 5.3.1(b), since \(e_T=1\)), and \(S_\phi=1\). The global ambiguity of the assembly is therefore precisely the \(\Sha^1\)-torsor on the torus coordinate, as stated in §1(5).

## 4. Inner adjoint central quotient (I)

### 4.1 The quotient

\(H^1(K,\mathbf G_m)=0\) and \(\mathrm{Pic}(\mathcal O_v)=0\) give surjectivity on \(F\)-, \(F_v\)- and \(\mathbf A\)-points. Hence \(G(F)\backslash G(\mathbf A)=Z'(\mathbf A)G'(F)\backslash G'(\mathbf A)\) and \(L^2(G)\) is the trivial-central-character part of \(L^2(G')\). The subquotient identification needs PGL Lemma 3.2(2) (generalized eigenspaces), which transports verbatim (added). The constituent-theorem route stated in I§2 is an independent proof. Parabolics, unipotent radicals and modulus characters are unchanged. BG Lemma 5.1.2 gives preservation of L/C-algebraicity under the \(\mathbf G_m\)-extension (verified against the text).

### 4.2 Determinant = central character, including real quaternionic places

Global: the central character of every constituent is the product of those of its inner cuspidal support. The global JL transfer preserves these at every place, and the product of the split Speh central characters corresponds to \(\det R\) (PGL Lemma 3.4). Hence \(\omega_\pi=1\iff\det R=1\). The alternative via Satake determinants at good places is also correct.

Local, at every place, intrinsically (now stated in I§3): ordinary inner LLC satisfies \(\det\phi(\pi_v)\leftrightarrow\omega_{\pi_v}\). Discrete JL preserves central characters and GL LLC has the property, including \(\mathbb H^\times\to\mathrm{GL}_2(\mathbf R)\), and the Langlands classification multiplies both sides. This proves determinant one for *every* admissible refinement with no case analysis.

The explicit real replacement was rechecked:
\[
\det\operatorname{Ind}_{W_{\mathbf C}}^{W_{\mathbf R}}(z/|z|)=\operatorname{sgn}\cdot(z/|z|)|_{\mathbf R^\times}=1,
\qquad\phi(j)=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\ \det=1 .
\]
The string sums vanish, so both sides have determinant \(\lambda^{2h}\). It is a correct consistency check. The \(m=1\) quaternion example in I§4 (support \(\varepsilon\oplus1\), local block \(\nu^{1/2}\boxtimes S_2\) at division places) is also correct.

### 4.3 C-normalization

\(\theta=\delta+t_n\mathrm{Nrd}=(n-1,\ldots,0)\) is a Galois-invariant twisting element, since the \(\mu\)-action of an inner form is trivial and \(\mathrm{Nrd}=\det\) over \(\bar F\). BG Prop. 5.2.2 therefore gives the twist \(|\mathrm{Nrd}|^{t_n}\). On scalars \(\mathrm{Nrd}(z)=z^n\), giving \(|z|^{nt_n}=|z|^{k_n}\) and \(\det R=\varepsilon^{k_n}\). The C-dual group is that of split \(\mathrm{PGL}_n\).

### 4.4 Exactly what is imported from the inner GL candidate

I uses the following clauses of the candidate, and nothing else:

* Theorem A (support test (1));
* Theorem B (decorated-support bijection and local coefficients \(c_v\));
* §4 (the Weil part of every admissible \(\phi_v\) equals that of \(R\); used only in the alternative determinant proof, and superseded by the intrinsic LLC argument of §4.2);
* §5 (exact domain and equivalence of the nonsemisimple attachment);
* §6 (discrete/continuous spectrum at fixed unitary central character);
* §7 (C-group isomorphism for \(\mathrm{GL}_n\)).

The descent adds no hypothesis beyond these, and every one of them must pass the separate inner GL referee before (I) can be counted. At the time of this pass that review had not concluded.

## 5. Coherence of the assembly

* **Frobenius.** Geometric Frobenius throughout (PGL §1; T§1). \(|\cdot|^s\leftrightarrow\varepsilon^s\) is the same in all three notes.
* **Archimedean.** PGL (A3)'s \(D_\Pi=\mathrm{diag}(i^{-(p_i+q_i)})\) and T's \(\lambda_v(-1)\) are both instances of BG's recipe \(\lambda_\sigma(i)\lambda_\tau(i)r(j)\). BG Lemma 4.1.11 proves the torus case satisfies Conj. 3.2.2, and the recipe is multiplicative, so no cross-factor sign arises.
* **C-normalization.** One \(\mathbf G_m\) for the whole group, as a fibre product (§2.4). The torus contributes \(\widehat T\) only, and inner factors have the same C-dual group as split ones.
* **Ambiguity.** \(H\)-factors have none beyond conjugacy (\(S=1\)). The torus contributes \(\Sha^1\). There is no coupling between factors, because the center of \(G\) is a direct factor.

## 6. Verdict against the completion contract

For the **assembly component** of the final row (the class of §1):

| Test | Status |
|---|---|
| Domain and coverage | Passed for the class of §1, with all number fields, both normalizations, and reducible, nongeneric, residual, induced and nonsemisimple data, exactly as in the factor dossiers. Exclusions inherited: the Selmer image of `own` (PGL §8) and the inner extension-realization problem (candidate §5) lie outside the target by the same argument as in the factors. |
| Two directions | Passed, by transport, for split factors and tori. Conditional for inner factors. |
| Local–global | Passed. Full WD with \(N\) and the Deligne factor at every finite place including \(v\mid\ell\), for non-Galois \(E_i\). Torus norm-quotient classes retained. Archimedean recipe. Inner factors conditional. |
| Packets and multiplicity | Passed. \(S=1\) on adjoint factors, \(\Sha^1\)-torsor on the torus, discrete multiplicity 1, products of fibres. Inner conditional. |
| Dependencies | Listed in §1 "Status". The new bridge arguments are now independently reviewed (this report). Inner GL review pending. |
| Lean | Not attempted. |

**Meters.** No change. The final row requires every connected reductive group (contract §3). The covered class excludes:

* every non-type-A simple factor;
* every outer form;
* every group whose derived group is not adjoint, which includes \(\mathrm{GL}_n\)-type coupling, since \(\mathrm{GL}_n\) itself is not of the form \(H\times T\).

Even the inner part is still conditional. A correct summary for the README is: *"products, restriction of scalars and tori are now reviewed components of the final assembly; the general reduction remains open."* That wording is offered for the maintainers, and no README meter is edited in this pass.

## 7. What remains: central coupling and outer forms

Every connected reductive \(G\) has the central isogeny \(G\to G^{\rm ad}\times G^{\rm ab}\), with \(G^{\rm ab}=G/G^{\rm der}\) and kernel \(Z(G^{\rm der})\). Its dual is \((\widehat G^{\rm der})^{\rm sc}\times Z(\widehat G)^0\to\widehat G\). This report covers exactly the case \(Z(G^{\rm der})=1\). The open problems are the following.

**A. Central coupling (\(Z(G^{\rm der})\neq1\)), even for inner type A.**
1. *Parameter descent and ascent through the dual isogeny.* Lift a geometric \({}^LG\)-parameter through a finite central kernel \(K\). There is an obstruction in \(H^2(F,K)\). Over number fields the plain lift exists (Tate), but a **geometric** lift with prescribed local WD types is not automatic (Conrad–Patrikis/Wintenberger-type), and the set of lifts is a torsor under \(H^1(F,K)\)-twists, whose local behaviour must be tracked at every place, including \(v\mid\ell\) and \(\infty\).
2. *Automorphic restriction.* \(G(\mathbf A)\to G^{\rm ad}(\mathbf A)\times G^{\rm ab}(\mathbf A)\) has finite kernel but is **not** surjective. Its cokernel is controlled by \(H^1(F_v,Z(G^{\rm der}))\). Hence representations of \(G\) arise by restriction from a larger group or by extension, giving \(L\)-packets of \(\mathrm{SL}\) type and multiplicities larger than one (Labesse–Langlands, Blasius, Hiraga–Saito, Labesse–Schwermer). The repository has [REVERSE-TYPE-A-CLOSURE](REVERSE-TYPE-A-CLOSURE.md) for split-adjoint type A with arbitrary center. Its status by layer:
   * cuspidal multiplicities: unconditional;
   * Galois parametrization: conditional on the arbitrary-signature package;
   * canonical orbit↔\(\phi\) when GL coordinates are not L-algebraic: **open**;
   * ghost tuples in general: **open**;
   * residual and induced spectra: **not covered**;
   * enhanced local packets and strong archimedean matching: **not claimed**;
   * inner forms (exact multiplicity, Hiraga–Saito hypotheses): **open**; reduced norm is not surjective at real quaternionic places.
3. *C-normalization through isogenies.* Formal and easy: \(\chi_G\) is the image of \(\chi\) for \(G^{\rm ad}\), so \(e\) maps to \(e\) and the C-groups map compatibly. It has not been written down together with the twisting characters \(|\xi|^{1/2}\) on coupled centers.
4. *z-extensions.* Reduction to simply connected derived group via \(1\to Z\to\widetilde G\to G\to1\) with \(Z\) induced. Automorphic side: representations of \(\widetilde G\) trivial on \(Z(\mathbf A)\). Parameter side: descend from \({}^L\widetilde G\) to \({}^LG\) with the induced-torus character fixed. This is effective only once \(\widetilde G\), whose derived group is simply connected and so has nontrivial center, is closed. That is case A2 again.
5. *Even for \(\mathrm{GL}_n\times\mathrm{PGL}_m\)-type products.* The transport lemma applies whenever each factor is independently closed. \(\mathrm{GL}_n\) is the upstream assumption and \(\mathrm{GL}_m(D)\) is the candidate. The C-group fibre-product lemma of R§5 handles their common cyclotomic coordinate, but this combination was not checked in this pass.

**B. Outer forms of type A (unitary).** These are \(\operatorname{Res}\) of \(\mathrm{PU}\), \(\mathrm{U}\), \(\mathrm{SU}\), \(\mathrm{GU}\), quasi-split or attached to division algebras with involution of the second kind. Current repository status:
   * scoped generic-discrete results for odd PGU, quasi-split U(n) and pure-inner U(n);
   * the PGU₄ weak oriented correspondence.

Open:
   * the even-rank orientation character and its dyadic local collisions, which are invisible to companions;
   * non-generic (Arthur) packets with the \(\varepsilon\)-character multiplicity formula;
   * non-quasi-split forms beyond the pure-inner generic locus;
   * the coupling between U, SU and PU, which is problem A in an outer setting.

The Shapiro transport of R extends to these once a factor theorem exists. The coinduced action for nontrivial pinned \(D\)-actions is now written in R§2.

**C. All other simple types and forms.** \(B_n,C_n\), \(D_n\) (inner, \({}^2D_n\), triality \({}^3D_4,{}^6D_4\)), \(E_6\) (inner, \({}^2E_6\)), \(E_7,E_8,F_4,G_2\), and every inner form of these. The repository has scoped or occurrence-level (`s`, `+`) results only.

**D. Inside the covered class.** These remain open but are outside the closure target by the factor dossiers' own definitions:
   * the Selmer image of `own`;
   * inner global extension realization;
   * Lean for everything.

## 8. Changes made in this pass

* R: groupoid correction (§1, §5); coinduced action (§2); tame-logarithm correction with proof (§3); multiplicity and \(S=1\) remarks (§4); well-definedness of the correction, conjugator in \(\widehat{\widetilde H}\), and the general product C-group lemma (§5).
* T: referee status; local–global citation (§2); precise unit-image argument and ι-compatibility lemma (§3); C-group in products and \(S=1\) (§4).
* I: referee status (conditional); generalized-eigenspace step (§2); intrinsic determinant proof (§3); twisting-element justification (§5); transport hypotheses for \(\operatorname{Res}\) of inner factors (§6).
* New [`checks/check_adjoint_torus_assembly.py`](checks/check_adjoint_torus_assembly.py). It covers:
   * the Shapiro cocycle, normalization, centralizer \(=\mathrm{End}_D(r)\) and induction-character checks on non-Galois \(S_4\supset S_3\);
   * the necessity and success of the determinant correction for \(n=2,3\);
   * the common C-group kernel for mixed ranks;
   * \((r,cN)\simeq(r,N)\);
   * the real quaternionic determinant.

  These are finite sanity checks, not proofs.

References checked against source text: Birkbeck, JTNB 32 (2020) Thm 3.2, Prop 3.1, Prop 1.5; Buzzard–Gee arXiv:1009.0785v3 §3.1 p. 16, Prop 4.1.7, Lemmas 4.1.10–4.1.11, Lemma 5.1.2, Def 5.2.1, Prop 5.2.2, Props 5.3.1, 5.3.3, Conj 5.3.4.
