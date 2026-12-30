# Arithmetic parameters for globally generic odd general spin groups

For split \(\mathrm{GSpin}_{2n+1}\), a multiplicity-free sum of irreducible geometric representations, each alternating for the same multiplier, determines a globally generic cuspidal isomorphism class under the two inputs below. This holds in every rank. At a finite place the main comparison is between two monodromy operators. Twisted gamma factors identify their underlying Weil representation. The alternating pairing and two separate adjoint regularity arguments put the operators in a single open symplectic orbit. This gives the full unenhanced parameter, including monodromy, without globalizing an isolated tempered general spin representation.

## 1. Statement and global correspondence

Let \(F\) be a number field, \(\Gamma_F\) its absolute Galois group, \(G_n=\mathrm{GSpin}_{2n+1}\) split, \(n\geq 1\), and \(\widehat G_n=\mathrm{GSp}_{2n}(\mathbf C)\). Write \(\mathrm{Std}\) for the defining representation, \(\operatorname{sim}\) for the similitude and \(N_G\) for the Clifford norm. On the scalar center \(N_G(z)=z^2\). Fix a prime \(\ell\) and an isomorphism \(\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C\). Use normalized induction, geometric Frobenius and the corresponding Artin map. A weak defining transfer means agreement via \(\mathrm{Std}\) at almost all unramified places. Write \(\boxplus\) for normalized isobaric sum.

### Inputs

**(GL) Classical GL comparison.** Use the classical interpretation of the [pinned GL assertions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23712-L23730) in the ranks occurring here. We require reciprocity between semisimple geometric representations and the corresponding \(L\)-algebraic isobaric classes, irreducibility versus cuspidality, direct sums, characters, norm twists, purity, the two square lifts with their sign comparison, full finite-place compatibility and the labelled Hodge and real-sign formulas. We use ordinary local GL Langlands parameters with their usual factor compatibilities. Specific interfaces are cited where used. Identifying the formal objects at the pin with these classical objects is a hypothesis of this supplement.

**(U) Fixed-multiplier generic injectivity.** Invoke the independently reviewed conditional doubled-support companion theorem under its standing hypotheses. For the unitary pair \((\Pi^\circ,\omega)\) under consideration, at most one isomorphism class of globally generic cuspidal representations of \(G_n(\mathbf A_F)\) has scalar central character \(\omega\) and weak defining transfer \(\Pi^\circ\). We use this conclusion in every rank. The [earlier nonsquare theorem](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/odd-gspin-nonsquare.md#L36-L94) covers a smaller range. The all-rank input here is the separate companion theorem. No multiplicity-one assertion for the ambient cuspidal spectrum is needed.

### Theorem

Subject to (GL) and (U), the following sets are in bijection.

1. Pairs \((R,\mu)\) over \(\overline{\mathbf Q}_\ell\) with a geometric character \(\mu\) and
   \[
   R=\bigoplus_{i=1}^t R_i,\qquad
   \dim R_i=2n_i,\qquad \sum_i n_i=n,
   \]
   up to isomorphism. The \(R_i\) are pairwise inequivalent absolutely irreducible geometric representations of \(\Gamma_F\). Each \(R_i\) admits a nondegenerate alternating form of multiplier \(\mu\).
2. Essentially unitary globally generic cuspidal isomorphism classes \(\pi\) on \(G_n(\mathbf A_F)\) whose scalar central character and defining transfer constituents belong to the reciprocity classes in (GL), in their original arithmetic normalization.

Equivalently the first set consists of the corresponding \(\mathrm{GSp}_{2n}(\overline{\mathbf Q}_\ell)\)-conjugacy classes. If \(\chi\) and \(\Pi_i\) correspond to \(\mu\) and \(R_i\), respectively, the central character is \(\chi\) and the weak defining transfer is \(\Pi=\boxplus_i\Pi_i\). At each finite place \(v\) the unique dual-group conjugacy class satisfying
\[
\begin{aligned}
\mathrm{Std}\circ\phi_v &\simeq \iota\mathrm{WD}_v(R)
                 \simeq \operatorname{rec}_v(\Pi_v),\\
\operatorname{sim}\phi_v &= \iota\mathrm{WD}_v(\mu)
                 = \operatorname{rec}_v(\chi_v)
\end{aligned}\tag{1}
\]
is the Heiermann–Kim generic parameter of \(\pi_v\). We use the Frobenius-semisimple Weil–Deligne convention and retain \(N\), also for \(v\mid\ell\). Section 2 explains the stronger comparison available at the pin. At infinity the actual archimedean Langlands parameter is determined by the labelled Hodge numbers, purity, real signs and multiplier as in §5.

The theorem imposes no square-root condition on the multiplier, no regularity condition at infinity and no restriction on local depth or finite residue characteristic. Its conclusion concerns unenhanced parameters.

### 1.1. Extracting one weight

The pairing on the \(i\)-th block gives \(R_i\simeq R_i^\vee\otimes\mu\). Taking the \(n_i\)-th exterior power of the alternating two-form gives
\[
\det R_i=\mu^{n_i}.
\]
This identity determines the common weight even with the weak quantifier in the source.

Indeed [irreducible purity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/HasseWeilTransport/Statement.lean#L66-L67) gives an integer \(w_i\) for each block. The [definition of purity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/HasseWeilTransport/Defs.lean#L83-L86) uses frequency in the cofinite filter. Work on the witnessing primes for this one \(i\). For every allowed arithmetic Frobenius lift \(g\) at such a prime of norm \(q\), take the product of the squared absolute values of the \(2n_i\) eigenvalues at \(g^{-1}\). It gives
\[
 |\iota\mu(g^{-1})|^{2n_i}
 =|\iota\det R_i(g^{-1})|^2
 =q^{2n_i w_i}.
\]
Taking the positive \(n_i\)-th root proves purity of \(\mu\) of weight \(2w_i\) on that very set. By [the purity and exponent equivalence](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L56-L58) and the [isobaric exponent convention](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23577-L23597), the single character \(\chi|\cdot|^{w_i}\) is unitary for every \(i\). A real norm power can be unitary only at exponent zero. Taking ratios gives a common integer \(w=w_i\) and multiplier weight \(2w\). This proof never intersects two frequent sets.

Consequently
\[
 \Pi_i^\circ=\Pi_i|\det|^{w/2},\qquad
 \Pi^\circ=\boxplus_i\Pi_i^\circ,\qquad
 \omega=\chi|\cdot|^w
\]
are unitary data. A half-integral real exponent here is an automorphic normalization. It makes no choice of a half-Tate twist of a Galois representation.

### 1.2. Signs, descent and the inverse

Apply [the square sign comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L44-L48) to the cuspidal pair \((R_i,\Pi_i)\), the character pair \((\mu,\chi)\) and **both** square lifts. The [sign \(e=-1\)](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/GaloisRepresentations/LGroup/Statement.lean#L120) identifies the alternating pairing with occurrence of \(\chi\) in the exterior-square lift. Each square lift has degree two for scalar twists by [the homogeneous lift formula](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L34-L36). Thus the unitary isobaric lift for \(\wedge^2\Pi_i^\circ\otimes\omega^{-1}\) contains the trivial character.

For a sufficiently large finite \(S\) this is equivalent to a pole at \(s=1\) of
\[
 L^S(s,\Pi_i^\circ,\wedge^2\otimes\omega^{-1}).
\]
Indeed the partial Euler product is the standard product of the unitary isobaric lift. The trivial character contributes a pole, and the other unitary cuspidal standard factors are holomorphic and nonzero there by [Jacquet–Shalika II, §3.7](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=29). See also [Hundley–Sayag, Definition 2.2 and Remark 2.2.2](https://arxiv.org/pdf/1110.6788#page=9) for the pole convention.

The blocks are distinct, unitary and individually \(\bar\omega\)-symplectic in the convention of [Hundley–Sayag, Theorem 9.2.1](https://arxiv.org/pdf/1110.6788#page=27). The cuspidal descent space has a nonzero Whittaker integral and its irreducible constituents have the indicated central character and weak transfer. Choose a constituent \(\pi^\circ\) supporting that integral. In rank one this is just \(\mathrm{GSpin}_3\simeq\mathrm{GL}_2\). By (U) the generic isomorphism class is unique. Set
\[
 \pi=\pi^\circ |N_G|^{-w/2}.
\]
The restriction of \(N_G\) to scalars and the dual central embedding undo exactly the two normalizations above.

Conversely, normalize an essentially unitary \(\pi\) by \(|N_G|^x\) to a unitary cusp. The normalized scalar character is \(\chi|\cdot|^{2x}\). [Asgari–Shahidi, Theorem 5.11](https://arxiv.org/pdf/1101.3467#page=25) gives distinct even-dimensional unitary cuspidal transfer blocks, each with the required twisted exterior-square pole. Their original normalizations are \(\Pi_i\), so the normalized blocks are \(\Pi_i|\det|^x\). Reverse the unitary pole test, undo the degree-two twist and apply the sign comparison. Each \(R_i\) has an alternating form with multiplier \(\mu\). The preceding weight argument now gives \(2x=w\). GL uniqueness and (U) prove the two inverse identities.

For \(i\ne j\) the space of cross terms is
\[
 \operatorname{Hom}_{\Gamma_F}(R_i,R_j^\vee\otimes\mu)
 \simeq \operatorname{Hom}_{\Gamma_F}(R_i,R_j)=0 .
\]
On each block the form is determined up to scalar. Independent square roots absorb these scalars over the algebraically closed field, giving the claimed global conjugacy statement. The individual condition is essential. For example, \(U\oplus\mu U^\vee\) carries the hyperbolic alternating pairing even when neither constituent admits an alternating pairing with that multiplier.

## 2. Transporting the alternating form at finite places

Choose a global alternating matrix \(J\) with
\[
 R(g)^t J R(g)=\mu(g)J .\tag{2}
\]
Use a single local embedding at \(v\) for \(R\) and \(\mu\). Write \(D=(r,N)=\mathrm{WD}_v(R)\) and \(\delta=\mathrm{WD}_v(\mu)\), suppressing coefficient transport when convenient. The character has zero monodromy. We need a nondegenerate alternating matrix \(J_v\) with
\[
 r(x)^tJ_vr(x)=\delta(x)J_v,\qquad N^tJ_v+J_vN=0 .\tag{3}
\]
The [tensor and dual formulas](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L76-L85) give \(N\otimes 1+1\otimes N'\) and \(-N^t\). To determine the sign, we follow the actual morphism defined by \(J\).

### 2.1. Away from \(\ell\)

In [the Grothendieck model](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L38-L40), before any Frobenius semisimplification,
\[
 R(\Phi^a s)=r(\Phi^a s)\exp(t(s)N)
\]
for \(s\) in inertia and a nonzero additive tame coordinate \(t\). Choose \(s\) with \(t(s)\ne 0\). A positive power kills both finite inertial images \(r(s)\) and \(\delta(s)\) and leaves \(t(s)\ne 0\) in characteristic zero. Use that power as \(s\). For every positive integer \(k\), (2) gives
\[
 \exp(kt(s)N)^t J\exp(kt(s)N)=J .
\]
Nilpotence makes this a polynomial identity in \(k\). Its linear coefficient gives \(N^tJ+JN=0\). Every \(\exp(tN)\) therefore preserves \(J\), and removal of this exponential from (2) gives (3) with \(J_v=J\).

### 2.2. Above \(\ell\)

Classically, over a common extension where both representations are semistable, the admissible period comparison identifies the tensor and dual comparison maps. Applying \(D_{\mathrm{pst}}\) to the isomorphism \(J:R\to R^\vee\otimes\mu\) and its inverse gives a perfect pairing valued in \(D_{\mathrm{pst}}(\mu)\). Interchanging the two inputs still negates the pairing. The tensor rule for \(N\) and equivariance for the Weil action give (3) after trivializing that line.

Here are the matrix details for the pinned description. Use [the local readings](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L78-L91) and choose one transport to the common number-field model. The [model lemma](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/TensorOperations.lean#L110-L118) fixes a single Weil map before quantifying over representations and ranks. It gives separate intertwining identifications (`Tie`) for \(R\) and \(\mu\). Work in that common model. [Fontaine, existence of bases and `has`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/Fontaine.lean#L50-L73), applied with the identity isomorphisms, and [the quantifier in `Has`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/PeriodMatrices.lean#L98-L141) allow the same compatible coefficient embedding for both bases.

Let \(Z\) be a period basis matrix for \(R\) and \(b\) one for \(\mu\). Use the explicit dual and tensor constructions on these chosen matrices, identifying the tensor with a rank-one factor in the usual coordinates. They give the target basis
\[
 Y=bZ^{-t}
\]
for \(R^\vee\otimes\mu\), with Weil action \(\delta r^{-t}\) and monodromy \(-N^t\). Write \(\operatorname{up}\) for scalar extension to the period ring. Equation (2) says exactly that \(J R(g)=\mu(g)R(g)^{-t}J\). Use [`Basis.hom`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/EquivariantPeriodMatrices.lean#L81-L106) with source \(Z\), target \(Y\) and this intertwiner. The matrix
\[
 C=Y^{-1}\operatorname{up}(J) Z
   =b^{-1}Z^t\operatorname{up}(J)Z
\]
has constant entries. Its entrywise value \(J_v\) satisfies
\[
 -N^tJ_v=J_vN,\qquad \delta(x)r(x)^{-t}J_v=J_vr(x).
\]
Additivity of the value map gives \(J_v^t=-J_v\) from \(C^t=-C\). Since \(J\) is invertible, [`exists_left_value`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/EquivariantPeriodMatrices.lean#L157-L163) gives a left inverse for \(J_v\). The matrix is square, so it is invertible. This avoids assuming multiplicativity of the value map on arbitrary period elements. Transport the resulting pairing back along the two identifications above, including the identification of the target line. This proves (3).

### 2.3. The defining GL object

In the conventional Frobenius-semisimplified construction, the unipotent part of \(r(\Phi)\) has trivial similitude. It centralizes the finite inertia image, since a positive power of Frobenius centralizes that image and the unipotent part is recovered from its power in characteristic zero. It commutes with \(N\) because \(N\) is an eigenvector of \(\operatorname{Ad}r(\Phi)\). Removing this unipotent part preserves (3) and \(N\).

At the pin there is a more direct comparison. The [semisimplicity clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L106) for the geometric matching pair \((R,\Pi)\) uses **global** semisimplicity. It yields [`IsoAfter` with correction \(u=1\)](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L28-L32). Thus for an invertible \(X\),
\[
 N_{\Pi_v} X=X\iota(N),\qquad r_{\Pi_v}(x)X=X\iota(r(x)).
\]
The [local GL realization](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L40-L46) is Frobenius semisimple. The rank-one assertion, [Artin normalization](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L85-L86) and [central character rule](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L176-L181) give \(\iota\delta(x)=\chi_v(a_v(x))\) with \(|a_v(\Phi)|=q_v^{-1}\) for geometric Frobenius.

Set \(J_{\Pi_v}=X^{-t}\iota(J_v)X^{-1}\). It satisfies (3) on the GL parameter with the specified multiplier. Choosing a symplectic basis gives existence in (1). This step retains the entire nilpotent operator even when several distinct global blocks have isomorphic local summands.

## 3. Fixed multiplier and primitive quotients

**Rigidity lemma.** On a fixed complex Weil–Deligne pair \((r,N)\), any two perfect alternating forms satisfying (3) for the same \(\delta\) are isometric by an automorphism of \((r,N)\).

Indeed, write \(B_2(x,y)=B_1(Ax,y)\). Nondegeneracy makes \(A\) invertible, and alternation gives \(B_1(Ax,y)=B_1(x,Ay)\). Comparing the two similitude identities gives \(r(w)^{-1}Ar(w)=A\). Comparing the infinitesimal identities gives \(B_1((AN-NA)x,y)=0\), hence \(AN=NA\).

There is a polynomial \(p\) with \(p(A)^2=A\). For every primary factor \((T-\lambda)^m\) of the minimal polynomial, \(\lambda\ne 0\). Choose a square root of \(\lambda\) and truncate the Taylor expansion of \(\sqrt T\) there modulo \((T-\lambda)^m\). Combine the congruences by the Chinese remainder theorem. Then \(S=p(A)\) commutes with \(r,N\), is self-adjoint for \(B_1\) and satisfies
\[
 B_1(Sx,Sy)=B_1(Ax,y)=B_2(x,y).
\]
This proves the lemma and uniqueness in (1), even up to symplectic conjugacy in standard coordinates.

For passage to \(W_{F_v}\times\mathrm{SL}_2(\mathbf C)\), let \(\nu\) be the Weil norm, \(\nu(\Phi)=q_v^{-1}\), and use \(r(x)Nr(x)^{-1}=\nu(x)N\). For \(d\geq 1\) put
\[
 P_d=\frac{\ker N^d}{\ker N^{d-1}+N\ker N^{d+1}},\qquad
 B_d([x],[y])=B(x,N^{d-1}y).
\]
Moving powers of \(N\) between the two slots with a minus sign shows that both terms in the denominator pair to zero with \(\ker N^d\) in either slot. Since \((\ker N^d)^\perp=\operatorname{im}N^d\), a radical vector satisfies \(N^{d-1}x=N^dz\). Then \(x-Nz\in\ker N^{d-1}\) and \(N^{d+1}z=0\), proving nondegeneracy.

Interchanging the two arguments gives the sign \((-1)^d\). Moving \(r(x)\) past \(N^{d-1}\) gives multiplier \(\delta\nu^{1-d}\). Consequently \(A_d=P_d\nu^{(d-1)/2}\) has multiplier \(\delta\) with the same sign. The invariant form on \(S_d=\operatorname{Sym}^{d-1}\mathbf C^2\) has sign \((-1)^{d-1}\). The product on \(A_d\boxtimes S_d\) is alternating. The Frobenius-semisimple decomposition gives
\[
 \phi_v\simeq\bigoplus_{d\geq1} A_d\boxtimes S_d .
\]
Here the passage back to \(r(x)\) uses the diagonal \((\nu(x)^{1/2},\nu(x)^{-1/2})\) in the Deligne group. The quotient \(P_d\) selects the bottom of the strings of length exactly \(d\). The rigidity lemma identifies the constructed form with the transported form.

## 4. Identifying the generic local parameter

Fix a finite place. Throughout §4 work with the unitary global normalization and suppress the circles and the place. Thus \(\omega\) is the local scalar character, viewed also as a Weil character. Write \(\nu\) for both the local norm and its pullback by a GL determinant where appropriate. Keep the same nontrivial additive character \(\psi\) in all local factors.

Let \(D=\operatorname{rec}(\Pi)\) for the local component of the **actual** global defining transfer. By §2, with the common twist applied, \(D\) is symplectic with multiplier \(\omega\). We compare it to the defining object \(D'\) of the generic local construction. We use the initial supercuspidal-test comparison in [Asgari–Shahidi, preprint Proposition 6.1, p. 27](https://arxiv.org/pdf/1101.3467#page=27), published Proposition 5.1. The [earlier finite-place argument](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/odd-gspin-local-wd.md) takes the full induction description there as an input. Here that description will follow on the arithmetic locus.

### 4.1. The generic parameter and its multiplier

Write the generic Langlands standard module, grouping equal exponents, as
\[
 \tau_1\nu^{b_1}\times\cdots\times\tau_s\nu^{b_s}\rtimes\pi_0,
 \qquad b_1>\cdots>b_s>0.
\]
The \(\tau_i\) are tempered GL representations and \(\pi_0\) is tempered generic on the residual group. The Langlands quotient is \(\pi\). Genericity implies irreducibility of the standard module by [Heiermann–Muić](https://arxiv.org/pdf/math/0603395#page=3). The residual scalar character is \(\omega\). Put \(T_i=\operatorname{rec}(\tau_i)\), and let \(D_0\) denote the parameter of the tempered generic GL lift \(Q_0\) of \(\pi_0\). For residual rank zero the factor \(\mathrm{GSpin}_1=\mathrm{GL}_1\) retains \(\omega\) and \(D_0\) is absent.

By [Kim, Proposition 4.7, Corollary 4.8 and Theorems 4.9–4.10](https://arxiv.org/pdf/1507.07156#page=11) the parameter of the GL Langlands **quotient** is
\[
 D'=\bigoplus_i T_i\nu^{b_i}\ \oplus D_0\ \oplus
                       \bigoplus_i T_i^\vee\omega\nu^{-b_i}.\tag{4}
\]
We have made no assertion yet that this GL induction is irreducible.

The multiplier in the Heiermann–Kim construction is \(\omega\). [Their Theorems 4.7–4.8](https://arxiv.org/pdf/1312.6482#page=11) give symplectic supercuspidal blocks with the common central character as multiplier. In the discrete-series construction of [Heiermann, §5.3](https://arxiv.org/pdf/math/0404177#page=22), the residual inducing shift has zero component on the split center of the ambient group in the unitary normalization. The extra \(\mathrm{SL}_2\) in \(\psi_\sigma(\gamma,1)\phi_{\sigma,\lambda}(h)\) has trivial similitude. The dual Levi embeddings preserve the scalar character of the residual factor, adding blocks \(A\) and \(\omega A^{-t}\). These operations also give the indicated multiplier in (4).

For precision, agreement of the two defining objects follows from [Heiermann–Kim, Theorem 4.11](https://arxiv.org/pdf/1312.6482#page=14) and [Kim, Theorem 4.10](https://arxiv.org/pdf/1507.07156#page=13) by the following recovery argument. They give the same \(L\)-factors with every essentially discrete-series GL test. For a Frobenius-semisimple object \(V=\bigoplus_{\sigma,k}m_{\sigma,k}(\sigma\boxtimes S_k)\) in multiplicity notation and irreducible Weil \(\rho\), set
\[
 L_d(s)=L(s,V\otimes(\rho^\vee\boxtimes S_d)),\quad
 L_0=1,\qquad B_d(s)=L_d(s)/L_{d-1}(s+1/2).
\]
The Clebsch–Gordan shifts for one string of length \(k\) are \((k+d-2a)/2\) for \(1\le a\le\min(k,d)\). The first quotient leaves only lengths \(k\ge d\), with shift \((k-d)/2\). Thus
\[
 \frac{B_d(s)}{B_{d+1}(s+1/2)}
 =\prod_{\sigma} L(s,\sigma\otimes\rho^\vee)^{m_{\sigma,d}}.
\]
The pole order at zero is \(m_{\rho,d}\) by Schur's lemma and semisimplicity. This identifies the complete defining parameter, including all string lengths. In particular we can use (4) for the Heiermann–Kim parameter.

### 4.2. Twisted gamma factors determine the Weil support

The actual transfer is generic by its unitary isobaric description. The first step in the cited Asgari–Shahidi proof compares its gamma factors with those of \(\pi\) for every supercuspidal GL test. The globalization here concerns the **GL test**. Unramified twists extend the unitary tests by translation of the variable. With the generic factor comparison above and the GL correspondence this gives
\[
 \gamma(s,D\otimes\rho^\vee,\psi)=
 \gamma(s,D'\otimes\rho^\vee,\psi)
\]
for every irreducible Weil representation \(\rho\). Only equality of divisors is needed. The comparison uses the global representation \(\pi\) already in hand. No global occurrence of the local \(\pi_0\) is required.

There is also a direct check of the divisor comparison. Globalize a unitary supercuspidal GL test at \(v\) as in the first step of Asgari–Shahidi. At the other finitely many bad finite places for \(\pi,\Pi\), twist this global test by a unitary Hecke character sufficiently ramified there and unramified at \(v\). Such a character exists by prescribing characters on the product of the selected local unit groups, trivial at \(v\), and extending from its compact image in the idèle class group. This product embeds because a rational element equal to one away from the chosen places is one. At each of those other bad places, choose the twist nontrivial on a deep inertia subgroup acting trivially on both original test tensors. By the local generic factor identity of Heiermann–Kim and the GL factor identity, both twisted tensors and their duals then have zero inertial invariants. Their local gamma factors have trivial divisors. At infinity and at every other place of good transfer, comparison holds for arbitrary generic tests by [Heiermann–Kim, Proposition 4.1](https://arxiv.org/pdf/1312.6482#page=9), including any new ramification of the test. Comparing [the global functional equation, Theorem 3.7](https://arxiv.org/pdf/1312.6482#page=8) with the GL functional equation leaves equality of divisors at \(v\). Translate the variable to undo the unramified twist there. This argument needs no equality of the remaining epsilon units.

Write \(m_D(\rho)\) for the multiplicity of \(\rho\) in the semisimple **Weil part of the Weil–Deligne pair**, with the norm powers along the strings included. With zeros counted positively,
\[
 \operatorname{ord}_{s=0}\gamma(s,D\otimes\rho^\vee,\psi)
 =m_D(\rho)-m_D(\rho\nu).\tag{5}
\]
Indeed the epsilon monomial is a unit at every finite \(s\). For one Weil constituent the denominator \(L(s,-)\) contributes a zero to the quotient for \(\rho\), and the dual numerator \(L(1-s,-^\vee)\) contributes a pole for \(\rho\nu\). For a string, the intermediate numerator and denominator divisors cancel between adjacent powers of \(\nu\). The two surviving ends are exactly the factors from the kernels of the two monodromy operators on the string and its dual. This proves (5) for arbitrary sums.

Replace \(\rho\) successively by \(\rho\nu^j\), \(j\geq0\), and sum. Finite support makes the sum telescope to \(m_D(\rho)\). Thus \(D,D'\) have isomorphic Weil parts. Apply §3 with monodromy set to zero and multiplier fixed. In one symplectic space we now have a single \(r:W_{F_v}\to\mathrm{GSp}_{2n}(\mathbf C)\) and two operators \(N,N'\in\mathfrak{sp}_{2n}\).

### 4.3. Adjoint regularity for the generic parameter

We prove
\[
 L(s,\operatorname{Ad}\phi_{\pi})\text{ is regular at }s=1.\tag{6}
\]
Here the adjoint space is \(\mathfrak{sp}_{2n}\). Adding the central line of \(\mathfrak{gsp}_{2n}\) has no effect at \(1\). For tempered \(\pi\), boundedness on \(W_{F_v}\) in the \(W_{F_v}\times\mathrm{SL}_2\) description and the nonnegative shifts from the Deligne strings prove (6).

For the general standard module let \(\lambda=(\lambda_i)_i\) vary near \(b=(b_i)_i\) in the complexified inducing space with fixed central normalization. In the convention of [Gan–Ichino, Lemma B.2 and (B.1)–(B.2)](https://arxiv.org/pdf/1409.6824#page=58), positive real coordinates give twists \(q^{-\langle\lambda,H\rangle}\). The generic quotient implies holomorphy of the local coefficient at \(b\). Indeed the positive-chamber intertwiner has the Langlands quotient as image, and genericity makes the Whittaker functional on the target nonzero on that image. Evaluating the defining functional equation on an appropriate section gives holomorphy. This uses the actual generic tempered inducing representation in Lemma B.2. It requires no assertion about all members of a packet.

The dual positive radical is read off from
\[
 \mathfrak{sp}_{2n}=\operatorname{Sym}^2(\mathrm{Std})\otimes\operatorname{sim}^{-1},
 \qquad
 \mathrm{Std}|_{\widehat M}
 =\bigoplus_i T_i\oplus D_0\oplus\bigoplus_i\omega T_i^\vee
\]
in parameter notation before twisting. For each positive constituent \(U\nu^{c(\lambda)}\), the negative constituent is \(U^\vee\nu^{-c(\lambda)}\). The four types and their numerator factors are

| Untwisted \(U\) | \(c(\lambda)\) | Numerator at \(\lambda=b\) |
|---|---|---|
| \(T_i\otimes T_j^\vee\), \(i<j\) | \(\lambda_i-\lambda_j\) | \(L(1-b_i+b_j,T_i^\vee\otimes T_j)\) |
| \(T_i\otimes T_j\otimes\omega^{-1}\), \(i<j\) | \(\lambda_i+\lambda_j\) | \(L(1-b_i-b_j,T_i^\vee\otimes T_j^\vee\otimes\omega)\) |
| \(T_i\otimes D_0^\vee\) | \(\lambda_i\) | \(L(1-b_i,T_i^\vee\otimes D_0)\) |
| \(\operatorname{Sym}^2 T_i\otimes\omega^{-1}\) | \(2\lambda_i\) | \(L(1-2b_i,\operatorname{Sym}^2T_i^\vee\otimes\omega)\) |

For meromorphic germs at \(b\), write \(\doteq\) for equality up to a nowhere vanishing holomorphic factor on a neighborhood of \(b\). The local coefficient satisfies
\[
 C(\lambda)\ \doteq\ \prod_{(U,c)}L(1-c(\lambda),U^\vee)
 \ \doteq\ \prod_{(U,c)}
       \frac{L(1-c(\lambda),U^\vee)}{L(c(\lambda),U)} .\tag{7}
\]

First use the local-coefficient factorization and reduction to maximal parabolics in [Heiermann–Muić, §§1.3–1.4](https://arxiv.org/pdf/math/0603395#page=3) and the local-coefficient convention of Gan–Ichino just cited. Every \(c(b)>0\). The Shahidi denominators at these arguments are holomorphic units by [tempered holomorphy](https://arxiv.org/pdf/0908.0699#page=2). Epsilon factors and normalization monomials are units too. It therefore suffices to identify the **numerators**.

* The first type is the ordinary GL pair factor. For the second type move the \(j\)-th block across the residual group. The Weyl operation replaces \(\tau_j\nu^{\lambda_j}\) by \(\tau_j^\vee\omega\nu^{-\lambda_j}\), as in [Asgari–Cogdell–Shahidi, (4.13)](https://arxiv.org/pdf/1412.6191#page=13). Applying the first type gives exactly the sum of exponents and the indicated character in the second numerator.
* For the mixed term use [Asgari–Shahidi, §3 and (5)](https://arxiv.org/pdf/math/0411035#page=12). Their radical representation \(r_1\) is the GL standard tensor the dual defining representation on the core. Their pair convention is \(L(s,\pi_0\times\tau)=L(s,\tau\otimes\pi_0^\vee,r_1)\). Hence the numerator before the Artin identification is
  \[
    L(1-\lambda_i,\tau_i^\vee\otimes\pi_0^\vee,r_1)
    = L(1-\lambda_i,\pi_0\times\tau_i^\vee).
  \]
  By [Kim, Theorem 4.10](https://arxiv.org/pdf/1507.07156#page=13) on this tempered generic core, this is \(L(1-\lambda_i,T_i^\vee\otimes D_0)\). This computation accounts for the contragredient on the GL test.
* The positive square representation is \(\operatorname{Sym}^2 T_i\otimes\omega^{-1}\) in the same maximal-parabolic calculation. Dualization therefore puts \(\omega\) in the numerator. Use the twisted symmetric-square \(L\)-factor comparison in [Kim, §5.1](https://arxiv.org/pdf/1507.07156#page=14) and [She, Theorem 1.1 and §2](https://arxiv.org/pdf/1910.02525#page=2). For a positive-rank core the symmetric-square summand has grade two. With rank-zero core the mixed row disappears, the scalar character remains, and the sole Siegel factor still has argument \(2\lambda_i\). In the latter maximal-parabolic normalization the Shahidi variable \(s\) gives determinant exponent \(s/2\), as calculated in [She, §5.4](https://arxiv.org/pdf/1910.02525#page=24). In particular for a one-dimensional GL block the argument is that of the character \(T_i^2\omega^{-1}\nu^{2\lambda_i}\).

These identifications give the first equivalence of germs. The Artin denominators in the second equivalence are individually units by boundedness of the untwisted data and \(c(b)>0\). Thus inserting them requires no additional packet comparison. Every numerator is a reciprocal Euler polynomial with no zeros. If one had a pole through \(b\), the product could not be holomorphic there. Equation (7) and genericity exclude all such poles.

The adjoint restriction is the Levi part, the positive constituents in the table and their negatives. The Levi part has only tempered shifts, the positive part is regular at \(1\), and the negative part at \(1\) is precisely the four types of numerator just treated. This proves (6) using the forward direction of the local-coefficient argument, with the requisite factor identifications made individually.

### 4.4. Independent regularity for the actual transfer

For \(D=\operatorname{rec}(\Pi)\), one has regularity of \(L(s,\operatorname{End}D)\) at \(1\). Indeed each local unitary cuspidal-transfer block on GL is generic and has standard exponents strictly between \(-1/2\) and \(1/2\). See [Asgari–Shahidi, pp. 27–28](https://arxiv.org/pdf/1101.3467#page=27) for the unitary GL description. In \(\operatorname{End}D\) the exponent differences are strictly greater than \(-1\). The bounded parts contribute absolute value one on Frobenius and all Deligne shifts in the Euler factors are nonnegative. This proves regularity independently of (6). Equivalently one can use the GL generic standard-module criterion.

By §2 the defining representation of \(D\) has an alternating form \(J_D\) of the required multiplier. The involution
\[
 X\longmapsto -J_D^{-1}X^tJ_D
\]
commutes with the adjoint Weil action because the multiplier cancels. It also commutes with \(\operatorname{ad}N\) by (3). Its fixed space \(\mathfrak{sp}(D)\) is a Weil–Deligne direct summand of \(\operatorname{End}D\). As Artin factors have no zeros, we obtain
\[
 L(s,\mathfrak{sp}(D))\text{ is regular at }s=1 .\tag{8}
\]

### 4.5. The unique open symplectic orbit

For the common Weil representation \(r\) of §4.2 set
\[
 \mathfrak h_j=\{X\in\mathfrak{sp}_{2n}:
        \operatorname{Ad}r(x)X=\nu(x)^jX\text{ for all }x\in W_{F_v}\},
 \qquad H=Z_{\mathrm{Sp}_{2n}}(r(W_{F_v})).
\]
Then \(\operatorname{Lie}H=\mathfrak h_0\) and \(N,N'\in\mathfrak h_1\). Every element of \(\mathfrak h_1\) is nilpotent since it is conjugate to its multiple by \(q_v^{-1}\). The trace form on \(\mathfrak{sp}_{2n}\) is nondegenerate and invariant under \(\mathrm{GSp}_{2n}\). It is perfect on \(\mathfrak h_0\) and pairs \(\mathfrak h_1\) perfectly with \(\mathfrak h_{-1}\). Indeed averaging over the finite inertia image gives a nondegenerate invariant subspace, on which the semisimple Frobenius action pairs reciprocal eigenspaces perfectly.

At \(X\in\mathfrak h_1\) the differential of the \(H^\circ\)-orbit map has image \([\mathfrak h_0,X]\). Its annihilator in \(\mathfrak h_{-1}\) is
\[
 \{Y\in\mathfrak h_{-1}:[X,Y]=0\} .\tag{9}
\]
In fact \(\operatorname{tr}([Z,X]Y)=\operatorname{tr}(Z[X,Y])\) and \([X,Y]\in\mathfrak h_0\). By \(\nu(\Phi)=q_v^{-1}\), a nonzero \(Y\) in (9) is exactly an inertia-fixed vector in \(\ker(\operatorname{ad}X)\) on which \(\operatorname{Ad}r(\Phi)\) acts by \(q_v\). This is exactly the pole condition at \(s=1\) for the adjoint factor, whose inverse is
\[
 \det\!\left(1-q_v^{-s}\operatorname{Ad}r(\Phi)
       \,\middle|\,(\ker\operatorname{ad}X)^{I_v}\right).
\]
Compare [Cunningham–Dijols–Fiori–Zhang, Proposition 4.4](https://arxiv.org/pdf/2404.07463#page=14).

By (6) and (8) the two orbit maps have surjective differential. The orbits are locally closed of full dimension, hence open in \(\mathfrak h_1\). This vector space is irreducible, so the orbits coincide. Thus \(N'=hNh^{-1}\) for some \(h\in H^\circ\). This proves the required equality of full parameters with fixed multiplier.

It follows also that the GL quotient in (4) is generic, since it is isomorphic to the actual transfer. Its GL standard module is therefore irreducible. This recovers the full induction conclusion on the stated arithmetic locus. The common central twist back to the original normalization leaves the adjoint calculation and monodromy unchanged.

### 4.6. Two tests of necessity

**The alternating form on the actual transfer matters.** Let \(T\) be an irreducible two-dimensional Weil representation with determinant one. Such examples arise by inducing a tame character from the unramified quadratic extension with restriction to the base field equal to the unramified quadratic character and noninvariant residue character. The latter can be chosen of order \(q_v+1\) on the residue quotient. Compare
\[
 (T\nu^{1/2}\oplus T\nu^{-1/2},0)
 \qquad\text{and}\qquad T\boxtimes S_2 .
\]
They have the same Weil support and the same twisted gamma divisors. The first admits a hyperbolic alternating form of multiplier one. The second is irreducible of orthogonal type because \(T\) and \(S_2\) are both alternating. Its GL representation is generic. Thus even a generic GL parameter with the correct exponents need not carry the required sign.

**Openness matters even with the form fixed.** Consider
\[
 (\nu^{1/2}\oplus\nu^{-1/2},0)
 \qquad\text{and}\qquad \mathbf1\boxtimes S_2 .
\]
Both have determinant one, hence both admit alternating forms with multiplier one. The Weil support and twisted gamma divisors agree. Here \(\mathfrak h_1\) is a line. Zero has a nontrivial annihilator (9), whereas a nonzero operator has none. Only the Steinberg parameter is open. Full Weil support and symplecticity alone therefore leave a monodromy ambiguity.

## 5. Infinity and the real sign

Apply the [Hodge-basis, purity and conjugation clauses](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L106) to each irreducible partner separately, using the [summand description](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19504-L19517). Fix a labelled embedding and a compatible coefficient embedding. If the labelled Hodge–Tate number is \(a\), the bidegree is \((p,q)=(a,w-a)\) in the pinned convention. The complex character is
\[
 z^{-a}\bar z^{\,a-w}
       =(z/|z|)^{w-2a}|z|^{-w} .\tag{10}
\]
The local norm on \(W_{\mathbf C}\) is \(|z|^2\). The twist by \(|\cdot|^{w/2}\) therefore removes precisely the radial factor. The conjugate embedding interchanges \(p,q\).

At a real place write \(j^2=-1\) in \(W_{\mathbf R}\) and \(\epsilon=\operatorname{sgn}\). For each positive angular weight \(k=w-2a\) the normalized parameter contains
\[
 I_k=\operatorname{Ind}_{W_{\mathbf C}}^{W_{\mathbf R}}(z/|z|)^k
\]
with multiplicity equal to that of \(k\). Its negative weights supply the partner characters. For the \(i\)-th global constituent put
\[
 m_{0,i}=\#\{a:2a=w\},\qquad
 \Delta_i=\mathrm i^{\,w}\,\iota\!\left(\operatorname{tr}R_i(c_v)\right),
 \qquad \mathrm i=\sqrt{-1}.
\]
The count includes multiplicity. In a Hodge basis, with \(X\) the comparison isomorphism, the sign equation is
\[
 \iota(R_i(c_v))X=\mathrm i^{-w}X\phi_{\Pi_i,v}(j).
\]
The norm of \(j\) is one, so unitary normalization leaves this equation unchanged. The \(I_k\) have trace zero on \(j\). Thus taking traces gives the two multiplicities at zero angular weight
\[
 m_i(\mathbf1)=\frac{m_{0,i}+\Delta_i}{2},\qquad
 m_i(\epsilon)=\frac{m_{0,i}-\Delta_i}{2} .\tag{11}
\]
For odd \(w\) there is no zero weight and the trace vanishes. For the character of weight \(2w\) the same equation gives
\[
 \omega_v(j)=\chi_v(j)=(-1)^w\,\iota(\mu(c_v)) .\tag{12}
\]
Here characters are read on \(W_{\mathbf R}\) by local reciprocity. The normalized multiplier is trivial on \(\mathbf C^\times\), and (12) determines its remaining sign even in the absence of any zero weight on \(R_i\).

The determinant of \(I_k\) is \(\epsilon^{k+1}\). Hence \(I_k\) itself admits an alternating form of multiplier \(\omega_v\) precisely when \(\omega_v(j)=(-1)^{k+1}\). For the opposite sign its equivariant form is symmetric, so the multiplicity space must have even dimension. At angular weight zero, a sign multiplier pairs the trivial and sign lines in equal numbers. For the trivial multiplier each of their multiplicities must separately be even. These checks apply to the space carrying the particular pairing.

At a complex place write the bidegree of the multiplier as \((u,v')\), \(u+v'=2w\). A bidegree \((p,q)\) pairs with \((u-p,v'-q)\). The multiplicities of paired bidegrees coincide, and any fixed bidegree must have even multiplicity.

For existence use the actual archimedean transfer in [Asgari–Shahidi, Theorem 1.1](https://arxiv.org/pdf/math/0411035#page=3) and central-character compatibility of archimedean Langlands parameters. These supply the form and its similitude. The rigidity lemma, applied to the Weil representation with zero monodromy, gives uniqueness. Equations (10)–(12) determine the arithmetic normalization, including singular weights.

## 6. Scope of the result

The construction gives an all-place **unenhanced** correspondence on the two sets in §1 under (GL) and (U). Sections 2–3 construct a unique conjugacy class from the full defining GL object and the prescribed character. Section 4 identifies that class with the generic Langlands–Shahidi parameter by a separate regularity proof on each side. The proof works at every finite residue characteristic. Wherever the alternating-form input for the actual transfer is unavailable, the full induction identity named in the [finite-place note](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/odd-gspin-local-wd.md) remains an alternative comparison input.

An independent local correspondence can be compared on these generic members by verifying three properties.

1. Its similitude is the scalar central character.
2. Its defining Weil support, including the norm shifts, agrees with the one recovered by (5).
3. Its adjoint factor is regular at \(1\).

The first two place its monodromy in the same symplectic space and the third selects the unique open orbit. Alternatively, with the multiplier fixed, equality of all essentially discrete-series GL test \(L\)-factors suffices by §4.1. In rank one the comparison is ordinary GL reciprocity. In rank two see [Gan–Takeda, Main Theorem, (iii)–(v) and (vii)](https://arxiv.org/pdf/0706.0952#page=2). In higher rank one must check normalization before identifying another assignment with this one. Nothing here specifies a packet enhancement, classifies nongeneric members or determines their global multiplicities.

### Finite verification accompanying this supplement

The separate Lean file `ReductiveReciprocity/OddGSpin.lean` proves the elementary support statements accompanying (U). If two repetition-free multisets sum to twice a multiset \(J\), both are \(J\). In a support with multiplicities \(2p(x)+j(x)\) and \(j(x)\in\{0,1\}\), reduction modulo two recovers \(j(x)\) and integer division by two recovers \(p(x)\). Finally, colorings of \(r+1\) labelled slots by two colors, modulo simultaneous color reversal, are in bijection with \(r\) bits. Comparing each slot with the first proves the bijection and gives \(2^r\) classes, one constant and \(2^r-1\) nonconstant. These are finite combinatorial checks only. The automorphic inputs and the local-parameter comparison are mathematical arguments outside the certificate.
