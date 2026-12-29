# Square-multiplier reciprocity for quasi-split GSpin₆ and GSpin₈

Let \(F\) be a number field, \(n=3\) or \(4\), and let \(E/F\) be quadratic étale with character \(\delta\). Take \(V=\mathbb H^{n-1}\perp(E,cN_{E/F})\), \(H=\mathrm{SO}(V)\) and \(G=\mathrm{GSpin}(V)\). Fix a rational Whittaker datum and the simultaneous rational reflection \(\theta\) preserving it, acting by conjugation on the final plane in compatible coordinates. For \(D_4\) this is the involution fixing the vector node. Fix an \(L\)-algebraic Hecke character \(\eta\), with rank-one arithmetic partner \(\lambda\).

**Theorem.** Assume the classical arithmetic GL reciprocity, duality, twist and symmetric-square sign inputs on the orthogonal locus [specified here](quasi-split-even-orthogonal.md), and the ordinary quasi-split orthogonal packet, descent and localization theorems used below. There is a bijection between:

- geometric parameters with standard representation \(R\) carrying a symmetric pairing of multiplier \(\lambda^2\), with \(\det R=(\lambda^2)^n\delta\), such that \(\lambda^{-1}R\) is a multiplicity-free sum of absolutely irreducible orthogonal representations, modulo dual connected conjugacy and the specified outer involution;
- globally generic cuspidal representations of \(G(\mathbf A_F)\) for the fixed datum, with character \(\eta^2\) on the **connected scalar center**, and \(L\)-algebraic standard transfer after twisting by \(\eta^{-1}\), modulo one simultaneous rational outer involution.

One can retain the untwisted archimedean temperedness hypothesis from the orthogonal statement. Under full constituent GL Weil–Deligne comparison and pairing-compatible realization there is exact finite comparison of the **transported** parameter modulo the outer operation, retaining monodromy. No independently normalized enhanced GSpin LLC comparison or orientation selection is asserted.

## 1. Reduction to the orthogonal group

The Clifford projection and norm satisfy
\[
1\longrightarrow\mathbf G_m\longrightarrow G\xrightarrow{q}H\longrightarrow1,
\qquad \nu(z)=z^2.
\]
The kernel is the connected scalar center, not all of \(Z(G)\). Hilbert 90 gives surjectivity on rational and local points; at the good integral places the scalar torsor is trivial because the local ring has zero Picard group. Thus \(G(F)Z(G)^\circ(\mathbf A_F)\backslash G(\mathbf A_F)\simeq H(F)\backslash H(\mathbf A_F)\). Pullback followed by twist,
\[
\sigma\longmapsto(\sigma\circ q)\otimes(\eta\circ\nu),
\]
is inverted by untwisting and descending across \(q\). It preserves cuspidality and the fixed Whittaker coefficient because \(q\) identifies the relevant unipotent radicals and \(\nu\) is trivial on them. A rational reflection lifts to an automorphism of the Clifford algebra and preserves the norm, so the construction is equivariant for the rational outer action. Prescribing an additional arbitrary character on the disconnected part of the center would be a different problem.

Let \(h\) be the positive middle-coordinate swap in the standard dual orthogonal realization and \((-1)^{e(w)}=\delta(w)\). The standard maps are \((b,w)\mapsto bh^{e(w)}\) for \(H\) and \((g,w)\mapsto gh^{e(w)}\) for \(G\). They are homomorphisms for the Weil action by conjugation by \(h^{e(w)}\). In particular the latter has determinant \(\operatorname{sim}(g)^n\delta(w)\). The dual of \((q,\nu)\) sends \((b,z,w)\) to \((zb,w)\), so the standard Satake transfer of the pullback-and-twist is the original orthogonal transfer twisted by \(\eta\). See [Hundley–Sayag, §§1.4 and 4.1–4.5](https://arxiv.org/pdf/1110.6788#page=11) and [Atobe–Gan, §3.2](https://arxiv.org/pdf/1602.01297#page=8). The nonidentity coset in [Asgari–Shahidi, equation (3.3)](https://math.okstate.edu/people/asgari/Files/gspin21.pdf#page=6) must use \(gh\), as in their unramified calculation, rather than \(hgh^{-1}\), which would not give the stated homomorphism.

On the arithmetic side \(\lambda^{-1}R\) is orthogonal of determinant \(\delta\); conversely the section from an orthogonal \(R_0\) of determinant \(\delta\) has connected component \(\lambda R_0h^{-e}\). Over algebraically closed coefficients the dual similitude group acts by its special orthogonal part up to a scalar, and adjoining the specified outer action gives full orthogonal conjugacy.

## 2. The rank-three and rank-four orthogonal input

A globally generic cusp on \(H\) has a discrete Arthur parameter \(\boxplus_i\Sigma_i[b_i]\). The regular Whittaker partition \([2n-1,1]\) and [Jiang–Liu, Theorem 1.3](https://content.ems.press/assets/public/full-texts/serials/jems/27/9/14297802/online/10.4171-jems-1446.pdf#page=2) bound this partition by the Barbasch–Vogan dual of \(p=[b_i^{\deg\Sigma_i}]\). In type \(D\) this is dominated by \(p^t\); therefore \(p\) has at least \(2n-1\) parts. The only alternative to all lengths one is \([2,1^{2n-2}]\), disallowed because the even part occurs once. Thus the global standard support is a multiplicity-free sum of distinct orthogonal cuspidal GL blocks with central-character product \(\delta\). This argument covers the quadratic rank-three case without extending the rank range of the nonsplit CPSS converse theorem.

Conversely generic descent yields a cusp with these blocks by [Soudry, Table (3.1) and Theorem 14](https://numdam.org/item/AST_2005__298__335_0.pdf#page=29); compare [Jiang–Liu, the proof of Theorem 3.3](https://arxiv.org/pdf/1412.7553#page=7). Conjugation by the rational adjoint torus can align the descent datum with the fixed datum: the simple roots are a Galois-permuted basis of its character lattice. This does not change the unramified transfer. The even main theorem of [Hundley–Sayag, §12](https://arxiv.org/pdf/1110.6788#page=39) is for a **nonsquare** multiplier and is not used to supply this square case.

At finite places [Atobe–Gan, Theorem 3.3, Proposition 3.5 and Proposition 6.7](https://arxiv.org/pdf/1602.01297#page=37) identify the unique fixed-datum generic local outer class for the localized generic global parameter. At infinity use the tempered packet statement ([Shelstad, Theorem 11.5 and following discussion](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf#page=42)); a complex ordinary packet is a singleton. Atobe–Gan Theorem 6.8 and Corollary 7.8 give total multiplicity one if an odd-degree global block occurs and two otherwise, for the occurring generic product of local outer classes. If any local factor moves, the rational reflection produces two distinct isomorphism classes and exhausts the available multiplicity. If all factors are fixed, their restricted tensor product is one isomorphism class. Thus the quotient is by one rational involution, not independent choices at different places.

Applying the arithmetic GL and sign inputs constituent by constituent identifies these orthogonal blocks with the stated arithmetic objects. The square-multiplier transport in §1 gives the claimed bijection.

## 3. Exact transported finite comparison

At a finite place, write the orthogonal local parameter as \((a_v(w,x),w)\), with \(x\) in the Deligne factor. Transport gives \((\eta_v(w)a_v(w,x),w)\) for the even GSpin representation, whose standard parameter is \(\bigoplus_i\operatorname{rec}_v(\eta_v\Sigma_{i,v})\). Full GL local comparison identifies this with \(\mathrm{WD}(R_v)^{F\text{-ss}}\) on the standard space. To preserve the pairing, untwist and compare the invariant forms: the ratio operator of the two forms commutes with the Weil action and nilpotent operator. A polynomial square root of this self-adjoint ratio corrects the GL intertwiner to an orthogonal one, preserving monodromy, as in [the orthogonal proof](quasi-split-even-orthogonal.md). Places above \(\ell\) require the same tensor and pairing compatibility for the potentially semistable functor.

The square root is a choice used in the construction, not extra output. Replacing \(\eta\) by \(\eta\kappa\) with \(\kappa^2=1\) changes the orthogonal descent by the spinor-norm twist by \(\kappa\). Its normalized unramified transfer is twisted by \(\kappa\), hence its global GL transfer is that twist by strong multiplicity one. The outer-orbit uniqueness just proved identifies that transport, and the final twist back cancels. Neither this argument nor the fixed-datum condition removes the rational outer ambiguity or treats the triality variants.
