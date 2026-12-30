# Split \(G_2\) with a quadratic line, ordered endoscopy and repeated adjoints

## Abstract

Let \(F\) be a number field. We give conditional standard reciprocity results for split \(G_2\) in the globally generic cuspidal spectrum. A nontrivial quadratic line in a discrete seven-space leads to the connected quasi-split \(\mathrm{PU}_3\). We compute the Whittaker coefficient of its exceptional lift by retaining the short-root coordinate in the stabilizer. Fourier uniqueness on an adelic vector group proves nonvanishing. The absence of a trivial summand in stable base change rules out the smaller theta lift.

For irreducible blocks of dimensions three and four, a separate argument uses similitude endoscopy to fix the eight-dimensional spin class and a spin-pole descent hypothesis. It accommodates a common central character with no Hecke square root. For the repeated three-block with a fixed line, we extract an actual local map from the Siegel constant term of the split \(E_7\) lift. This compares **every** globally generic cusp of that weak family, including the two possibilities at real infinitesimal character zero.

Together with the irreducible and long-root results, this covers all discrete standard support cases in the generic integral locus of §13, conditional on the classical interpretation of gln in **(GL)** and the named inputs for each row. All uniqueness statements concern isomorphism classes in the globally generic cuspidal spectrum. We give no exceptional packet multiplicity formula.

## 1. Conventions and dependencies

Write \(G\) for split \(G_2\), \(r_7\) for its faithful orthogonal standard representation on \(V\), \(\mathbf A=\mathbf A_F\), \(C_F=\mathbf A^\times/F^\times\), and \([D]=D(F)\backslash D(\mathbf A)\). A weak standard transfer of \(\sigma\) is an isobaric GL representation whose good Satake classes equal those of \(r_7\phi_{\sigma_v}\) outside a finite set. We use normalized Satake classes, induction and local reciprocity, with geometric Frobenius on the Galois side. Write \(\operatorname{rec}_v\) for the GL parameter, extended by direct sum to isobaric data.

Finite parameters retain inertia and \(\mathrm{SL}_2^D\), equivalently the full Frobenius-semisimple Weil–Deligne pair. At infinity *integral* means integral normalized infinitesimal-character entries, in both absolute factors at complex places. The all-place equality compares the exceptional and GL parameters. The arithmetic local equality concerns the finite places. Fix an identification \(\overline{\mathbf Q}_\ell\simeq\mathbf C\) for these comparisons.

We use the following inputs only where indicated. References to companion papers are pinned to commit [0adeb47](https://github.com/jawest/langlands-atg/tree/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity).

* **(K)** Use the smooth automorphic minimal representation of split adjoint \(E_7\) with the local factors, continuous rank-one functionals, equivariance and uniform moderate growth of [Savin, Appendix A.3–A.9](https://arxiv.org/pdf/1909.05933#page=24). We use its generic nonvanishing, differentiation and archimedean center comparison as in [the all-place paper, §§3–4](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/split-g2-all-places.md#L169-L363). The center relation is an equality of operators on the relevant compact-finite minimal module. At a complex place the comparison applies to each complexified Lie-algebra factor.
* **(A)** Use Arthur's symplectic classification, Theorems 1.5.1–1.5.2 and 2.2.1, with global discrete support, local packet construction and localization, including the extended range for unitary cuspidal GL constituents. In particular a bounded localization with trivial Arthur factor gives the ordinary tempered packet at infinity. Include the hypotheses of [Gan–Ichino, Appendix B.2 and Proposition B.1](https://arxiv.org/pdf/1409.6824#page=57) when using that criterion. For background on the foundations see [AGIKMS, introduction](https://arxiv.org/pdf/2410.13504#page=5).
* **(G)** For distinct cuspidal \(\mathrm{PGL}_2\) inputs, use ordered globally generic cuspidal lifting with the specified unramified classes. This is the formulation in [Takanashi, §33](https://arxiv.org/pdf/2609.19439v5#page=80), citing [Ginzburg, Theorem 2.1 and (2.45)](https://doi.org/10.1155/IMRN.2005.1499). The original full text was unavailable for independent verification. We retain this as an explicit input in Theorem A.
* **(E)** For a quadratic field \(E/F\) use the quasi-split adjoint \(E_6\) minimal kernel of [Bakić–Horawa–Li-Huerta–Sweeting (BHLS), §§2.4–2.9 and 5](https://people.maths.ox.ac.uk/horawa/G2.pdf#page=6) and [Gan–Savin, §14.3](https://arxiv.org/pdf/2106.06460#page=77). We require an injective equivariant automorphic realization of the restricted tensor product on smooth vectors, stable under all adelic translations, with the stated minimal local modules, constant terms and rank-one Fourier properties. At fixed finite level its embedding and differentiated evaluations have continuous moderate-growth bounds in smooth seminorms. We use uniform moderate growth on Siegel sets after restriction, also for fixed derivatives. The nonzero global Whittaker integral in §6 is a deduction.
* **(U)** Use stable base change and the generic discrete classification of quasi-split \(U_3\), specifically [Mok, Theorem 2.5.4 and Remark 2.5.5](https://arxiv.org/pdf/1206.0882#page=33) and [Corollary 9.2.4(b)](https://arxiv.org/pdf/1206.0882#page=263). Distinct conjugate-orthogonal unitary cuspidal blocks of total degree three, with trivial Arthur factors, give a globally generic cuspidal member with those stable good classes.
* **(X)** In §11 use the classical classification, generic symplectic descent, the center and packet results of Xu including transfer for \(\mathrm{GSp}_6\), and, for arithmetic reconstruction, the low-rank endoscopic results of Gee–Taïbi. The exact applications appear there. **(GJ)** is the separate generic partial spin-pole implication in §11.1.
* **(T)** For existence with a fixed line use [Takanashi, Proposition 17.3, Definition 17.4 and Theorem 17.5](https://arxiv.org/pdf/2609.19439v5#page=29), in the generic-extension formulation including selfdual cuspidal \(\mathrm{PGL}_3\) inputs. At every selfdual place use the Whittaker-preserving extension. The all-positive choice respects the product condition for a globally selfdual cusp. This preprint input is independent of the calculation with the Siegel term.

**(GL)** In the arithmetic statements assume the following classical package on the representations used. Over \(F\) and the indicated quadratic fields, absolutely irreducible geometric representations correspond to \(L\)-algebraic cuspidal GL representations, extended additively to semisimple representations. We need degrees at most nine for §§5, 9, 11–12, including constituents of positive tensor inductions of degree at most nine and the indicated exterior squares. We use good-place matching, compatibility with duals, determinants, field conjugation and characters, and exact finite compatibility everywhere, including potentially semistable comparison above \(\ell\). Assume the weight-zero assertions used below, in particular unitarity of the specified constituents and their tensor constructions, integral archimedean entries and bounded good classes where invoked. Equivalently one can impose these properties on the individual partners in each statement. Semisimplicity of the arithmetic tensor constructions follows from reductivity of the joint algebraic image, also after finite-index restriction and tensor induction. Geometricity is stable under these constructions by finite extension and descent. No algebraic simultaneous scalar twist of a pair of degree-two forms is assumed.

The [global interface](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22476), [local statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19504-L19517) and [Weil–Deligne definitions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23206-L23216) motivate the convention. This paper assumes their classical interpretation in the needed range and the stated additional properties. It makes no claim of a formal verification of the analytic or exceptional steps.

## 2. Discrete standard supports

Let \(H\) be a reductive subgroup of \(G_2\) over an algebraically closed field of characteristic zero, possibly disconnected. Call it discrete if \(Z_{G_2}(H)\) is finite. Apply this to the Zariski closure of a semisimple Galois image or of a bounded local parameter including its Deligne group. Integers denote dimensions of irreducibles, \(\eta\ne1\) is quadratic and \(X\) is the sum of the three nontrivial characters of a Klein four quotient. A plus sign denotes direct sum.

| Support | Centralizer order | Route |
|---|---:|---|
| \(7\) | 1 | Irreducible companion |
| \(1+U+U^\vee,\ U\not\simeq U^\vee\) | 3 | Split long-root lift |
| \(1+U+U,\ U\simeq U^\vee\) | 6 | §12 |
| \(3+4\) | 2 | §11 |
| \(\eta+6\) | 1 | §§6–9 |
| \(\eta+A+\eta A,\ \dim A=3,\ \det A=1\) | 2 | §§4, 9–10 |
| \(\eta+2+4\) | 2 | §§5, 9 |
| \(\eta+2+2+2\) | 4 | §§5, 9 |
| \(X+4\) | 2 | §§5, 9 |
| \(X+2+2\) | 4 | §§5, 9 |
| Seven nontrivial characters of \(C_2^3\) | 8 | §§5, 9 |

These are restrictions on an actual exceptional representation. Degrees alone do not characterize such representations.

**Proof.** If there is a fixed vector, complete reducibility supplies a nonisotropic one. Its stabilizer is the long-root \(\mathrm{SL}_3\) and the standard branching is \(1+U+U^\vee\), with \(\det U=1\). Reducible \(U\) gives a positive-dimensional centralizer there. For irreducible \(U\) the invariant line is unique. In its stabilizer \(\mathrm{SL}_3\rtimes C_2\) the part of the centralizer inside \(\mathrm{SL}_3\) is \(\mu_3\). The other component contributes a coset exactly when the dualizing involution can be corrected by an intertwiner from \(U^\vee\) to \(U\), rescaled to determinant one. This is the selfdual case.

If \(V^H=0\), the identity \(\Lambda^2V=V+\mathfrak g_2\) makes discreteness equivalent to \((\Lambda^2V)^H=0\). In a semisimple orthogonal space this says precisely that the irreducibles are distinct and individually orthogonal. A dual pair, a repeated orthogonal constituent or a symplectic constituent would give an invariant alternating tensor.

Distinct invariant lines are orthogonal and nondegenerate. Their cross product is a nonzero line carrying the product character. With \(1\) adjoined these characters form an elementary abelian group. Thus there are zero, one, three or seven such lines. The cross product on an irreducible two-plane embeds its determinant as a line. On a nondegenerate three-plane the map from its exterior square is injective, since the cross products of pairs of an orthonormal basis are orthonormal by the norm identity and polarization.

These rules give the partitions in the table. In \(3+4\), the image of the exterior square of the three-space must be that space, so its determinant is one. In \(\eta+3+3\), multiplication by a unit on the \(\eta\)-line interchanges the two three-spaces with twist \(\eta\). Neither three-space can equal its own quadratic twist by determinants. Its exterior square is one of the two, so their determinants are \(1,\eta\). With one line all two-planes have determinant \(\eta\). With three lines and two two-planes, their determinants agree by the total determinant.

An \(H\)-stable three-summand \(P\) of determinant one satisfies \(\Lambda^2P\simeq P\). By multiplicity-freeness the cross product closes on \(P\). Thus \(1+P\) in the octonions is a quaternion subalgebra, and the sign \(+1\) on \(P\), \(-1\) on \(P^\perp\), centralizes \(H\) in \(G_2\). Conversely any nonidentity element of the centralizer acts by signs. All nontrivial involutions of \(G_2\) are conjugate, with precisely such a quaternionic fixed space. Counting determinant-one three-summands now gives the centralizer orders. In \(X+2+2\) there are \(X\) and each two-plane with its determinant line. With seven characters there are the seven triples of product one.

For one selected nontrivial line its stabilizer is the normalizer \(\mathrm{SL}_3\rtimes C_2\). In \(\eta+6\) the restriction of the six-space to \(\ker\eta\) is \(U+U^\vee\) with \(U\) irreducible and nonselfdual, by induction and index-two Clifford theory. No invariant three-space survives downstairs. See [Chenevier, §§4.1–4.2 and 4.6](https://arxiv.org/pdf/1606.02991#page=27), [Gan–Savin, Lemma 2.4](https://arxiv.org/pdf/2209.07346#page=9) and [Takanashi, §20](https://arxiv.org/pdf/2609.19439v5#page=33). \(\square\)

## 3. Comparison for multiplicity-free orthogonal support

### Proposition 3.1

Assume **(K)** and **(A)**. Suppose a globally generic cuspidal \(\sigma\) of \(G(\mathbf A)\) has weak standard transfer \(\Pi=\boxplus_i\Pi_i\) with distinct individually selfdual unitary orthogonal cuspidal blocks. Then
\[
 r_7\phi_{\sigma_v}\simeq\bigoplus_i\operatorname{rec}_v(\Pi_{i,v})
 \tag{1}
\]
at every finite place. Under integrality at infinity, (1) holds at every place and \(\Pi\) determines at most one globally generic cuspidal isomorphism class. Orthogonal type of a selfdual cusp means the symmetric-square pole at one. If weak occurrence is already known, the proof also forces this type from distinct selfdual blocks.

**Proof.** Use the split \(E_7\) lift from \(G\) to \(\mathrm{PGSp}_6\). By [Savin, Appendix A.8–A.10, especially Theorem A.9](https://arxiv.org/pdf/1909.05933#page=27) suitable data give a nonzero Whittaker coefficient at the identity. Choose compact-finite vectors spherical outside a finite set, by continuity and density. The isogeny identifies the Whittaker unipotents, so the pullback to \(S=\mathrm{Sp}_6\) is nonzero. Its good standard family is \(\Pi\) by [Savin–Woodbury, Theorem 1.1, Table 1 and §4.2.3](https://arxiv.org/pdf/1301.4542#page=12).

To test a nonzero constant term anywhere on \(\mathrm{PGSp}_6(\mathbf A)\), one may first realize its value as a constant term at identity on smooth translated data and then choose compact-finite approximants preserving a nonzero value. This is legitimate by **(K)**, rapid decrease of the cusp vector and integration over a compact unipotent quotient. Keep the spherical data away from a finite set throughout. No arbitrary archimedean right translation is assumed to preserve compact-finiteness.

If any proper raw constant term survives, take a minimal such parabolic \(P=MN\) of \(S\). The constant term \(\Phi\) is cuspidal along \(M\) by transitivity. Use the twisted split-center action \(a\cdot\Phi(g)=\delta_P(a)^{-1/2}\Phi(ag)\). For each exponent whose generalized component is nonzero, apply a maximal nonvanishing product of twisted differences to that component as in [Bernstein–Lapid, §6.2, (6.2)–(6.6)](https://arxiv.org/pdf/1911.02342#page=16). The resulting eigenvector \(\Phi'\) retains the good Hecke eigenvalues. On the normalized Levi function \(m\mapsto\delta_P(m)^{-1/2}\Phi'(mk)\), nonzero for some compact \(k\), the relative transform is
\[
 \mathcal S_MT(m)=\delta_P(m)^{1/2}\int_{N(F_v)}T(mn)\,dn
\]
by [Savin–Woodbury, (8) and Lemma 2.2](https://arxiv.org/pdf/1301.4542#page=4). Project off the split center onto a surviving cuspidal summand and restore its character. The resulting GL support is
\[
 \Pi_0\boxplus\mathop{\boxplus}_j(\rho_j\boxplus\rho_j^\vee),\qquad j\text{ nonempty}.
 \tag{2}
\]
Here \(\Pi_0\) is the smaller symplectic transfer by [Cai–Friedberg–Kaplan, Theorem 0.1](https://arxiv.org/pdf/1802.02637#page=2), or \(1\) for \(\mathrm{Sp}_0\). The \(\rho_j\) include their norm exponents. Each pair is either distinct dual blocks or a repetition. Both are excluded by [Jacquet–Shalika, §4.2 and Theorem 4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31). Thus the lift is cuspidal.

Take an actual cuspidal projection and a cuspidal restriction constituent by [Labesse–Schwermer, Theorem 5.2.1](https://arxiv.org/pdf/1812.03033#page=11). The global Arthur parameter is \(\boxplus_i\Pi_i[1]\). A longer string would insert nonzero real twists of unitary cuspidal data. The orthogonal sign follows from the length-one parameter. The pairing against the projected cusp gives a nonzero local exceptional pairing at every place by fixing the other factors.

At a finite place put \(R=\bigoplus_i\operatorname{rec}_v(\Pi_{i,v})\). All inducing shifts have absolute value below \(1/2\). In \(L(s,\Lambda^2R)\) every shift is a sum of two such shifts plus \((d-1)/2\) for a Deligne string of length \(d\). Thus the adjoint factor is regular at one. [Gan–Ichino, Proposition B.1](https://arxiv.org/pdf/1409.6824#page=57) and [Heiermann, Theorem 3.2](https://arxiv.org/pdf/1504.04524#page=10) give genericity of the ordinary parameter and irreducibility of the associated standard modules. Alternatively use [Xu, Propositions 3.10–3.11](https://arxiv.org/pdf/1503.04897#page=24). Consequently localization gives \(R\) as the ordinary standard parameter of the actual symplectic constituent. [Gan–Savin, Main Theorem (iv)(b)](https://arxiv.org/pdf/2209.07346#page=2) gives (1).

At an infinite place, integrality puts the radial inducing exponents of the unitary GL blocks in \(\tfrac12\mathbf Z\). For a real Weil summand the two discrete weights, if present, differ from the radial exponent by opposite half-integers, and a one-dimensional summand reads off that exponent directly. At a complex place the radial exponent is the half-sum of the two integral weights. The [strict bound of Müller–Speh, Proposition 3.3](https://arxiv.org/pdf/math/0211030#page=17) therefore forces all radial exponents to vanish. The localization of \(\boxplus_i\Pi_i[1]\) is bounded with trivial Arthur factor. By **(A)** the actual symplectic constituent lies in its ordinary tempered packet, whose vector parameter is \(\bigoplus_i\operatorname{rec}_v\Pi_{i,v}\). This identifies the symplectic side directly, including when the infinitesimal character is singular.

Apply the [all-place paper, §7](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/split-g2-all-places.md#L607-L826) to the actual pairing. Its inputs are bounded standard data, integrality and the shifted center map \((x,y)\mapsto(x+2y,x+y,y)\). At real singular weights it uses the sign at the residual rank-one Levi and sphericality at zero. The complex argument puts the two infinitesimal characters in simultaneous Weyl position. None of these steps requires a cuspidal seven-block.

By [Griess, Theorem 1](https://doi.org/10.1007/BF01884298), equivalent standard parameters determine the entire exceptional homomorphism up to simultaneous conjugacy. Local generic uniqueness uses [Gan–Savin, §§3.4–3.5, Propositions 3.2 and 8.1](https://arxiv.org/pdf/2209.07346#page=12), including residue characteristic three, [Shelstad, §11](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf#page=42) and [Mœglin–Renard, Corollary 3.3](https://arxiv.org/pdf/1604.07328#page=6). The restricted tensor product gives global uniqueness. Compare the [ordered argument, §4](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/split-g2-so4-endoscopy.md#L198-L283). \(\square\)

## 4. Ordered lifts with trivial central characters

### Theorem A

Let \(\pi_s,\pi_l\) be distinct cuspidal representations of \(\mathrm{PGL}_2(\mathbf A)\), with subscripts indicating short and long factors. Put
\[
 A=\operatorname{Ad}\pi_s,\quad C=\operatorname{Ad}\pi_l,\quad
 B=\pi_s\boxtimes\pi_l^\vee .
\]
Allow full isobaric decompositions. Suppose either

1. \(\pi_s\) is dihedral and \(A\boxplus B\) has distinct individually selfdual orthogonal cuspidal constituents, or
2. \(\pi_s=\pi\) is nondihedral and \(\pi_l=\pi\chi\) for a nontrivial quadratic \(\chi\).

Assume **(G)**. There exists a globally generic cuspidal \(\sigma\) on split \(G\) with weak standard transfer \(A\boxplus B\). Under **(K)** and **(A)**, every such \(\sigma\) satisfies, for \(U_{i,v}=\operatorname{rec}_v(\pi_{i,v})\),
\[
 r_7\phi_{\sigma_v}\simeq\operatorname{Ad}U_{s,v}
       \oplus(U_{s,v}\otimes U_{l,v}^{\vee})
 \tag{3}
\]
at every finite place. If \(A,B\) are integral at infinity, equality holds everywhere and the globally generic cuspidal isomorphism class is unique. For a statement in both orders impose the support and integral conditions for each order.

**Proof.** In the ordered embedding \((\mathrm{SL}_2\times\mathrm{SL}_2)/\mu_2\hookrightarrow G_2\) the short factor supplies the symmetric square, and the four-space is the tensor product. See [Takanashi, Lemma 20.1](https://arxiv.org/pdf/2609.19439v5#page=33). Thus **(G)** gives the weak family. In case 2 there is no quadratic self-twist of \(\pi\). Here \(A=C\) is cuspidal and
\[
 B=\chi\boxplus\chi A,\qquad
 \Pi=\chi\boxplus A\boxplus\chi A .
\]
The two three-blocks have different determinants and are orthogonal. Formula (3) follows from Proposition 3.1 and [Gelbart–Jacquet, Definition 3.1.3, Propositions 3.2–3.3 and Theorem 9.3](https://www.numdam.org/article/ASENS_1978_4_11_4_471_0.pdf#page=16). The local adjoint identification uses the defining factors including character twists and the uniqueness there.

In case 1 let \(\pi_s=\mathrm{AI}_{E/F}\mu\), write \(c\) for conjugation and \(\eta=\eta_{E/F}\). We have
\[
 A=\eta\boxplus\mathrm{AI}(\mu/\mu^c),\qquad
 B=\mathrm{AI}\big(\mu\,\mathrm{BC}_{E/F}\pi_l^\vee\big).
 \tag{4}
\]
Use [Ramakrishnan, proof of Lemma 3.1.1, Case II](https://arxiv.org/pdf/math/0007203#page=11) and [Henniart, Theorems 3–5 and §1.11](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=6). Here and below induction and base change distribute over isobaric constituents. Henniart's Theorem 5 concerns finite places. At infinity we use the global induction identities, Theorem 4 for base change and the argument below.

At a nonsplit place let \(D'\subset D\) be the index-two local parameter groups, including \(\mathrm{SL}_2^D\) at a finite place. For \(T=\mu_w U_{l,v}^\vee|_{D'}\), the parameter of \(B_v\) restricts to \(T+T^c\) and is invariant under the quadratic twist of \(D/D'\). The restriction and twist determine it. Noninvariant irreducibles of \(D'\) occur in induction pairs. An invariant irreducible has two extensions, whose multiplicities must agree by the twist. Hence the full parameter is \(\operatorname{Ind}_{D'}^D T\). This is the tensor in (3) by the projection formula. At split places it is a direct sum. The same argument treats the character inductions in (4). Proposition 3.1 applies. \(\square\)

In matrix notation the operator is
\[
 N_7=(X\mapsto [N_s,X])\oplus(Y\mapsto N_sY-YN_l).
\]
In case 1, \(N_s=0\) and a nonzero \(N_l\) occurs twice in the four-space. This comparison uses full parameter identities. Equality of untwisted local factors alone would not recover the operator.

## 5. Arithmetic reconstruction and the square condition

Let \(r_7\rho\) be geometric semisimple, discrete and without fixed vectors. Choose a determinant-one three-summand \(P\) containing a quadratic line \(\eta\). Write \(B=P^\perp\), reusing a letter for the arithmetic four-space. These choices are available in the last five rows of §2. The quaternion subalgebra gives the ordered \(\mathrm{SO}_4\) embedding, and we orient \(B\) so that
\[
 P=\Lambda^2_+B,\qquad Q=\Lambda^2_-B .
\]

### 5.1. An induced two-space

Let \(E/F\) correspond to \(\eta\). Regard a unit on the \(\eta\)-line as a skew endomorphism \(J\) of \(B\). In \(\mathfrak{so}_4=\mathfrak{sl}_2+\mathfrak{sl}_2\) a nonisotropic element in either simple ideal has nonzero scalar square on the tensor of the two defining spaces. Rescale to \(J^2=1\). Its two isotropic eigenspaces pair perfectly, are preserved over \(E\) and exchanged by the other coset. Write \(T\) for the positive eigenspace and \(\xi=\det T\). The nonzero weight spaces for \(\operatorname{ad}J\) are the two exterior squares of the eigenspaces, in the same simple ideal as \(J\). Thus
\[
 B=\operatorname{Ind}_E^F T,\qquad T^c\simeq T^\vee,\qquad
 P=\eta+\operatorname{Ind}_E^F\xi .
 \tag{5}
\]
All the representations used here are geometric and semisimple.

### 5.2. A common central character

Under **(GL)** in degrees at most three let \(\mathcal T\) be the isobaric partner of \(T\), and also write \(\xi\) for its determinant character. The determinant formula for quadratic induction gives
\(\xi|_{C_F}=\det P=1\). Moreover \(\xi\ne1\), since \(P\) has no trivial line. The character \(\xi\) is unitary. Choose a unitary character \(\mu\) on \(C_E\) with
\[
 \mu/\mu^c=\xi .
\]
Indeed Hilbert 90 gives \(C_E^c=C_F\). The map \(x/x^c\mapsto\xi(x)\) is well-defined and continuous on the compact image of \(x\mapsto x/x^c\), since the modulus direction comes from \(C_F\). Extend by Pontryagin duality. The extension need not be algebraic.

Put \(\pi_s=\mathrm{AI}\mu\). It is cuspidal since \(\xi\ne1\). The identity
\(\mathcal T^c=\mathcal T^\vee=\mathcal T\xi^{-1}\) makes \(\mathcal T\mu^{-1}\) invariant. Descend this to a unitary isobaric \(\pi_l^\vee\) by [Henniart, Theorems 1–3](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5). If the input splits, descend invariant characters and induce exchanged pairs. We get
\[
 B_{\mathrm{aut}}=\mathrm{AI}\mathcal T=\pi_s\boxtimes\pi_l^\vee,\qquad
 \operatorname{Ad}\pi_s=\eta\boxplus\mathrm{AI}\xi .
\]
The central characters agree after base change, since \(\det(\mathcal T\mu^{-1})=\xi\mu^{-2}=(\mu\mu^c)^{-1}\). Hence \(\delta=\omega_s/\omega_l\) is \(1\) or \(\eta\).

At good places the tensor exterior square is
\[
 \Lambda^2 B_{\mathrm{aut}}
  =\delta\otimes(\operatorname{Ad}\pi_s\boxplus\operatorname{Ad}\pi_l).
\]
The left side has genuine isobaric realization \(\Pi_P\boxplus\Pi_Q\) by (5) and **(GL)**. It contains no trivial summand because \((\Lambda^2B)^{\Gamma_F}=0\). If \(\delta=\eta\), the short adjoint supplies a trivial summand on the right. GL support uniqueness excludes this. With \(\delta=1\), a noncuspidal long input would also give a trivial summand in its adjoint. Thus both are cuspidal with common central character \(\omega\). Equality of the two inputs would give a trivial summand of \(B_{\mathrm{aut}}\), excluded by (5), induction and GL support uniqueness. An eigenvalue one at each good place would not prove the existence of such a summand.

For fixed ordered data the pair is determined up to simultaneous Hecke twist, by [Takanashi, Lemma 20.1 and Theorem A.16](https://arxiv.org/pdf/2609.19439v5#page=33) and [Ramakrishnan, Theorem 4.1.2](https://arxiv.org/pdf/math/0007203#page=46). The square test below is already invariant under all twists of the short input.

### 5.3. The exact obstruction

A simultaneous Hecke twist puts both representations on \(\mathrm{PGL}_2\) exactly when
\[
 \boxed{\omega_v(-1)=1\quad\text{for every }v.}
 \tag{6}
\]
Indeed a continuous unitary character has a square root exactly when it kills \(C_F[2]\). Define the character on the square subgroup by \(x^2\mapsto\omega(x)\) and extend it. The square subgroup is closed and the definition continuous by the product of the compact norm-one group and the positive real modulus direction. If an idèle \(a\) satisfies \(a^2\in F^\times\), that element is a square in all completions and therefore a global square. Thus any class of order dividing two is represented by local signs. Continuity reduces evaluation on their product to finitely many factors.

Since \(\omega=\eta\mu|_{C_F}\), for any invertible trace-zero \(z_v\in E_v\) one has
\[
 \omega_v(-1)=\eta_v(-1)\xi_v(z_v).
\]
Use \(z_v/z_v^c=-1\) and \(\xi_v|_{F_v^\times}=1\), including the split case. This obstruction concerns the chosen marking and the route through **(G)**. It does not obstruct the lift of §9.

### 5.4. The inverse marking

Conversely attach geometric partners to the integral constituents of \(A,B,C\) of the ordered construction with equal central characters and the support conditions of Theorem A. Good-place comparison gives
\[
 \Lambda^2R_B\simeq R_A+R_C,\qquad \det R_B=1 .
\]
Neither adjoint contains \(1\). Since \(R_B\) is selfdual and multiplicity-free, absence of an invariant alternating form makes it orthogonal. The two oriented three-dimensional halves have determinant one. The short adjoint can be selected as a half even if its support overlaps the other adjoint. An irreducible three-space fills a whole half. A two-space forces the complementary line by its determinant. For three distinct lines, some half contains two, so their product supplies the third. This is an assertion about isomorphism types with multiplicities. Compose the resulting oriented \(\mathrm{SO}_4\) map with the ordered embedding into \(G_2\). The image is discrete by §2. In the correspondence for standard parameters one forgets the choice of marking. Seven distinct markings are possible in the seven-line example.

## 6. The nonsplit exceptional Whittaker coefficient

Let \(E/F\) be a quadratic field, \(H=\mathrm{PU}_3\) the connected quasi-split projective unitary group, and \(\widetilde G\) the corresponding quasi-split adjoint group of type \(E_6\). Write \(\Omega\) for the minimal representation in **(E)** and \(\theta(\varphi)\) for its automorphic realization. Use the commuting pair \(G\times H\). For a smooth cuspidal vector \(f\) on \(H\) set
\[
 \Theta(\varphi,f)(g)=
 \int_{[H]}\theta(\varphi)(gh)\,\overline{f(h)}\,dh .
\]

### Theorem 6.1

Under **(E)** every globally generic cuspidal representation of \(H(\mathbf A)\) gives some \(\Theta(\varphi,f)\) with a nonzero generic Whittaker coefficient on \(G\). This assertion alone does not impose cuspidality of the target.

### 6.1. The character fiber

Fix a global additive character \(\psi\) with the usual self-duality of \(\mathbf A\). Use the Hermitian form with antidiagonal entries \(1,1,1\) and the Jordan algebra \(J\) of self-adjoint matrices. Let \(\alpha\) be short and \(\beta\) long. The maximal unipotent is \(N_\alpha N\), where \(N\) is the Heisenberg radical with center \(Z\). The ambient Heisenberg radical \(\widetilde N\) has the same center. Put \(\mathcal W=\widetilde N/Z\). Use the order
\[
 (-\beta,-\alpha-\beta,-2\alpha-\beta,-3\alpha-\beta)
\]
on \(\mathcal W^*=F+J+J+F\), as in [BHLS, §§2.4–2.5](https://people.maths.ox.ac.uk/horawa/G2.pdf#page=6). In particular the first coordinate pairs with \(N_\beta\). Projection to \((N/Z)^*\) takes the traces of the middle two entries. Write
\[
 F_Y(g)=\int_{[\widetilde N]}\theta(\varphi)(ug)
             \overline{\psi(\langle Y,u\rangle)}\,du ,
 \qquad \ell_Y(\varphi)=F_Y(1).
\]
After averaging over \(Z\), only the zero term and the minimal orbit remain by [BHLS, Propositions 2.4 and 2.6](https://people.maths.ox.ac.uk/horawa/G2.pdf#page=7).

For a character with \(\beta\)-coordinate \(t\ne0\) and zero on the higher roots, integration over \([N]\) selects exactly
\[
 Y_t(x)=(t,x,t^{-1}x^2,0),\qquad x^3=0 .
 \tag{7}
\]
Indeed the rank-one chart gives \(y=x^\#/t\), \(d=N_J(x)/t^2\). The trace equations and \(d=0\) give characteristic polynomial \(X^3\) and \(x^\#=x^2\). See [BHLS, Proposition 2.2, Lemmas 2.3 and 5.14](https://people.maths.ox.ac.uk/horawa/G2.pdf#page=23) and [Gan–Savin, Proposition 8.1](https://arxiv.org/pdf/2106.06460#page=42).

On (7) the action of \(a(u)=n_\alpha(u)\) is
\[
 x\longmapsto x+c u x^2/t,\qquad c\in F^\times .
\]
Indeed the kernel of the projection on the middle entries consists of two copies of the trace-zero adjoint \(H\)-module of weights \(1,-1\) for the root \(\mathrm{SL}_2\). The raising map is an isomorphism between them, scalar under our identifications. The projected highest vector stays fixed. This also explains why no higher power of \(u\) enters. The constant \(c\) depends only on the root parametrizations.

For \(x^2=0\), the root group fixes \(Y_t(x)\). By [Gan–Savin, §14.3, p. 77](https://arxiv.org/pdf/2106.06460#page=77), \(F_Y\) is invariant on the left under the adelic stabilizer inside the derived ambient Levi. This applies to \(N_\alpha\) and to stabilizers in \(N_\alpha\times H\), since the root group and the semisimple \(H\) lie in that derived Levi. Integration against a nontrivial \(\psi_\alpha\) on \([N_\alpha]\) therefore kills all these singular terms.

### 6.2. The regular orbit and its full stabilizer

Take \(x_0=E_{12}+E_{23}\) and \(X=Y_t(x_0)\). The locus \(x^2\ne0\) is one orbit over an algebraic closure, by the regular nilpotent orbit in \(\mathfrak{sl}_3\). Its stabilizer in the projective group is the unipotent part of the invertible polynomials in \(x_0\) modulo scalars. It has trivial \(H^1\) over the number field, so there is one rational orbit.

Let \(U'\) be the upper unipotent of \(H\). In unitary representatives write
\[
 v(p,q)=
 \begin{pmatrix}1&p&q\\0&1&-\bar p\\0&0&1\end{pmatrix},
 \qquad q+\bar q=-p\bar p .
\]
Then
\[
 v x_0v^{-1}=x_0+\operatorname{Tr}_{E/F}(p)x_0^2,\qquad
 n(v)=a\big(t\operatorname{Tr}_{E/F}(p)/c\big).
\]
The trace map is onto and \(n\) is a homomorphism. If \(h\) carries \(x_0\) to \(x_0+d x_0^2\), it preserves the kernel flag. Its diagonal ratios at \(12,23\) must both be one. Hence its projective class is in \(U'\). The entire stabilizer in \(R=N_\alpha\times H\) is consequently
\[
 D=\{(n(v)^{-1},v):v\in U'\}.
 \tag{8}
\]
In particular the two-dimensional centralizer of \(x_0\) in \(H\) alone would give the wrong quotient for the full calculation.

### 6.3. Absolute convergence and unfolding

Work first at fixed finite level with compact-finite data. A Siegel set for \([H]\) can be taken with finite components in a fixed compact, allowing finitely many translates. Take compact representatives for \([N_\alpha]\) and the unipotent integrals. For \(r=ah\) in these representatives the finite components of \(r\) range in a compact. Conjugating the right level subgroup and intersecting with \(\widetilde N(\mathbf A_f)\) thus gives a single compact open group of periods in \(\mathcal W(\mathbf A_f)\) for the center-averaged function of \(u\). Nonzero rational frequencies lie in a fixed lattice in the archimedean vector space.

For every integer \(m\) integration by parts in the archimedean vector directions gives, on that lattice,
\[
 |F_Y(ah)|\le C_m(1+\|Y_\infty\|)^{-m}\, \operatorname{ht}(h)^{b_m}.
\]
Indeed derivatives may be moved to right derivatives of the kernel via the adjoint of \(r^{-1}\). Their coefficients on compact unipotent representatives grow at most polynomially in a matrix height controlling \(h,h^{-1}\). The same holds for the differentiated kernel by **(E)**. Take \(m\) above the real dimension of the lattice and use rapid decrease of the cusp form of semisimple \(H\) to absorb the fixed power of the height. This proves absolute summability under the integral. The argument works for each smooth translate, with seminorm bounds at fixed level. It also gives continuity of the theta integrals and their derivatives on compact target sets. Compact-finite approximation therefore suffices when a smooth translate is used.

Unfold the regular rational orbit against \([R]\) to \(D(F)\backslash R(\mathbf A)\), retaining \([N_\alpha]\) before unfolding. The same absolute bound with \(|f|\) justifies disintegration through \([D]\). Normalize Haar measures compatibly. With
\[
 W_f(h)=\int_{[U']} f(vh)\overline{\psi_\alpha(n(v))}\,dv
\]
the generic coefficient at identity is
\[
 I(\varphi,f)=
 \int_{D(\mathbf A)\backslash R(\mathbf A)}
    F_X(ah)\overline{\psi_\alpha(a)}\,
       \overline{W_f(h)}\,d\dot r .
 \tag{9}
\]
Indeed \((a,h)\mapsto(n(v)^{-1}a,vh)\) contributes \(\psi_\alpha(n(v))\) from the conjugated root character. This gives exactly the conjugate of the displayed Whittaker coefficient of \(f\). The stabilizer invariance of \(F_X\) applies to the full graph. The two remaining factors in (9) transform inversely. The group \(D\) is unipotent, so no modular factor enters.

### 6.4. A nonzero coefficient on the chart

We justify that \(\ell_X\) is nonzero on some data. In the long-root \(\mathrm{SL}_3\) take the additive row \(U_{12}U_{13}=N_\beta Z\). If all its nonconstant Fourier coefficients vanished identically for every automorphic vector, compact Fourier uniqueness would imply left invariance by this adelic row. Automorphy gives invariance by all its rational conjugates. At a split finite place, the closure of the local group so generated contains the image of the simply connected split group. Indeed rational points are dense there by the quasi-split big cell and weak approximation for its root groups and quasi-trivial adjoint torus. Conjugating a root subgroup in the split simply laced group gives all root groups. This contradicts the nontrivial local minimal module, for example [BHLS, Proposition 2.4(1)–(2)](https://people.maths.ox.ac.uk/horawa/G2.pdf#page=7), since every left translate of the argument would then force right invariance as well by normality.

The rational lower-right \(\mathrm{SL}_2\) moves any nonzero row character to \((t,0)\) for the chosen \(t\ne0\). Expand after averaging over \(Z\). Some \(\ell_Y\) with first coordinate \(t\) is nonzero after right translation. In the ambient Levi the opposite short-root space \(\widetilde N_{-\alpha}\) translates the middle coordinate \(x\) in this chart by \(t\) times an invertible linear map. Indeed its bracket with the \(-\beta\) line is an isomorphism onto the \(-\alpha-\beta\) space by the long-root \(\mathfrak{sl}_2\) strings, and higher brackets affect only later coordinates. The chart determines those coordinates uniquely. Rational translation takes this \(Y\) to \(X\), giving \(\ell_X\ne0\).

### 6.5. Fourier uniqueness on the graph quotient

Choose \(f\) with \(W_f(1)\ne0\). The character above is nondegenerate, and the quasi-split adjoint group has one rational Whittaker datum. Alternatively choose the scalar in \(\psi_\alpha\) and the coordinate of the unipotent accordingly. Choose \(\varphi\) with \(\ell_X(\varphi)\ne0\).

By §6.3 the integrand times quotient measure in (9) defines a finite complex measure \(\mu\) with continuous density nonzero at the identity coset. The map
\[
 i:D(\mathbf A)\backslash R(\mathbf A)\longrightarrow\mathcal W^*(\mathbf A),
 \qquad \dot r\longmapsto r^{-1}X
\]
is continuous and injective by (8), including at all adelic points. Its pushforward of \(\mu\) is nonzero. To see this, rotate the density by a constant phase and take a compact neighborhood of identity of positive measure on which the real part is positive. Its image is compact Borel and its inverse image is exactly that neighborhood. This argument needs no properness of the orbit map.

For \(u\in\widetilde N(\mathbf A)\), replacing \(\varphi\) by \(\Omega(u)\varphi\) multiplies \(F_X(r)\) by \(\psi(\langle r^{-1}X,u\rangle)\). Hence the values of (9) on these translates are the Fourier transform of \(i_*\mu\) on \(\mathcal W(\mathbf A)\). The adelic vector pairing is perfect. Uniqueness of Fourier transforms of finite measures gives a nonzero value. Equivalently integrate the transform against Fourier transforms of Schwartz–Bruhat functions and use inversion and density in \(C_0\). Compact-finite approximation preserves some nonzero value. This proves Theorem 6.1. \(\square\)

## 7. Cuspidality from the smaller lift

Assume the source is obtained from a globally generic cusp of \(U_3\) with trivial center and stable base change \(\tau=\boxplus_i\tau_i\) of total degree three. Suppose the \(\tau_i\) are unitary cuspidal, their product of central characters is one, and none is trivial.

We use the constant-term criterion of [BHLS, Proposition 5.10 and Theorem 5.8](https://people.maths.ox.ac.uk/horawa/G2.pdf#page=21). We first supply a separate check of the zero frequency in the cuspidality argument for the mini-lift, then exclude that lift by a split-place comparison.

### 7.1. Cuspidality of the mini-lift, including frequency zero

Write \(\widetilde M\) for the ambient Heisenberg Levi and \(\Omega_{\widetilde M}\) for its minimal module, before the exterior modulus twist. In the mini-theta pair \(\mathrm{GL}_2\times H\), the upper unipotent \(N_\alpha\) of \(\mathrm{GL}_2\) is the scalar line in the abelian radical \(\mathcal U=\widetilde N_\alpha\simeq J\) of the Siegel parabolic of \(\widetilde M\). The group \(H\) normalizes \(\mathcal U\). Write \(\theta_0\) for the ambient automorphic realization of the mini-module.

To compute the \(N_\alpha\)-constant term of the mini-lift at identity, expand \(\theta_0\) along the **full** \(\mathcal U\). The terms surviving the scalar-line integration have rank at most one and trace zero, by [BHLS, Lemma 5.5 and proof of Corollary 5.6](https://people.maths.ox.ac.uk/horawa/G2.pdf#page=20). The compact Fourier expansion is absolutely summable against the cusp form by the estimate of §6.3 with \(\mathcal U\) in place of \(\mathcal W\). The required bounds follow from the minimal constant-term realization in **(E)**. For each nonzero such frequency the stabilizer calculation of [BHLS, Lemma 5.1](https://people.maths.ox.ac.uk/horawa/G2.pdf#page=19) applies. It contains the unipotent radical of the isotropic-line parabolic, and the corresponding rank-one functional is invariant there as in the proof of Corollary 5.6. Unfolding gives the vanishing unipotent constant term of the cusp form. The stabilizer assertion of Lemma 5.1 requires a **nonzero** matrix.

For the zero matrix we must instead show
\[
 Z_0(\varphi,f)=
 \int_{[H]}\left(\int_{[\mathcal U]}\theta_0(\varphi)(uh)\,du\right)
       \overline{f(h)}\,dh=0 .
\]
Choose one good inert finite place, with \(k=F_v\) and quadratic field \(K=E_w\). We claim that the space of untwisted \(\mathcal U(k)\)-coinvariants of \(\Omega_{\widetilde M,v}\) has dimension at most two. Only this bound will be needed.

Choose an orthogonal basis of the local Hermitian space and the diagonal cubic subalgebra \(D_0=k^3\subset J(k)\). In the notation of [Gan–Savin, §§6.4 and 7.5](https://arxiv.org/pdf/2106.06460#page=33), the upper unipotents \(u(b)\) for \(b\in D_0\) form the subgroup \(e_2\otimes D_0\) of \(e_2\otimes J(k)=\operatorname{Lie}\mathcal U(k)\), using the exponential identification. Their auxiliary cubic algebra here is \(D_0\). By [§8.4, equation (8.2)](https://arxiv.org/pdf/2106.06460#page=43) and the [explicit action in §8.6](https://arxiv.org/pdf/2106.06460#page=45), restriction to this additive subgroup is the sum of at most two Schrödinger models on \(C_c^\infty(K^3)^{K^1}\), where \(K^1=\ker N_{K/k}\). On each model
\[
 (u(b)\Phi)(y)=
 \psi_v\left(\sum_{i=1}^3 a_i b_i N_{K/k}(y_i)\right)\Phi(y),
 \qquad a_i\in k^\times .
\]
Indeed the norm-multiplier subgroup has index at most two. In the induced model the other coset can be represented by a diagonal similitude with nonnorm multiplier, rescaling the upper unipotent coordinate by a nonzero scalar. This explains why the same argument works on both summands.

The common zero fiber of the three norm coordinates is \(\{0\}\) since \(K\) is a field. For \(\Phi(0)=0\) the compact support avoids a neighborhood of zero. Its image under the three scaled norms is compact and avoids zero. Averaging \(u(b)\) over a sufficiently large compact open lattice of \(b\)'s therefore kills \(\Phi\), since the annihilator lattice misses that image. Smooth averaging is a finite linear combination on the vector and does not change its class in the coinvariants. Thus each model contributes at most an evaluation at zero. Passing from the diagonal subgroup to \(\mathcal U(k)\) takes a further quotient and proves the bound.

The inner integral in \(Z_0\) is unchanged by translating \(\varphi\) by \(\mathcal U(k)\), since \(h\) normalizes this radical. The pairing is diagonally \(H(k)\)-invariant. If nonzero, fixing suitable data away from \(v\) would inject the conjugate of the irreducible generic local source into the dual of those finite-dimensional coinvariants. These coinvariants form a smooth \(H(k)\)-module because the **full** radical is normalized by \(H(k)\). Any finite-dimensional smooth representation has open normal kernel, by taking the common stabilizer of a basis. A regular split cocharacter contracts the maximal unipotent \(U'(k)\) into any neighborhood of identity, so normality puts all of \(U'(k)\) in the kernel. This contradicts local genericity. Hence \(Z_0=0\). The argument does not require \(H(k)\) to preserve the chosen diagonal subgroup.

This proves vanishing of the mini-lift's constant term. Equivariance gives it at every argument, using smooth translations and compact-finite approximation as needed. We have thus verified the instance of BHLS Corollary 5.6 required here, with the two kinds of trace-zero frequency treated separately.

### 7.2. The two maximal constant terms of the exceptional lift

The constant term on the three-step radical has zero constant coefficient on its \(\mathrm{GL}_2\) Levi, by transitivity and cuspidality of the mini-lift. Each nonconstant coefficient on that Levi is the calculation of §6 with \(t\ne0\) and **trivial** \(\psi_\alpha\). For \(x=0\) integrate the cusp form over \([H]\). For \(x\ne0,\ x^2=0\), its isotropic image line determines a parabolic whose unipotent radical fixes \(x\). Unfold this orbit and take that unipotent constant term, which vanishes. For the regular orbit the inner integral over the graph (8) is now the constant term of \(f\) over \([U']\). Thus the three-step constant term vanishes identically. This gives the needed version of [BHLS, Proposition 5.13](https://people.maths.ox.ac.uk/horawa/G2.pdf#page=23) without discarding the short-root integration. On the Heisenberg side [BHLS, Propositions 5.4 and 5.10](https://people.maths.ox.ac.uk/horawa/G2.pdf#page=21) reduce the constant term to the mini-lift up to the indicated modulus. The one-dimensional summand pairs trivially with the generic cusp. Thus vanishing of the mini-lift suffices.

### 7.3. Excluding the mini-lift

The large-exponent hypothesis of BHLS Proposition 5.7 is unavailable here. Instead suppose the mini-lift is nonzero. Its cuspidality and the proof of that proposition give a cuspidal degree-two constituent \(\pi\) whose Satake class satisfies the following equality for \(w\mid v\) at almost every split \(v\).
\[
 c(\tau_w)=1\oplus c(\pi_v)
 \quad\text{up to taking the dual.}
 \tag{10}
\]
Here \(c\) denotes a normalized Satake class. To check the normalization, in the split Levi \((\mathbf G_m\times\mathrm{GL}_6)/\{(z^3,zI_6)\}\) the descending character is \(\det(g)/x^2\), as direct scalar substitution shows. The expression \(\det(g)/x\) in [BHLS, §5.2](https://people.maths.ox.ac.uk/horawa/G2.pdf#page=20) does not descend. Use the minimal Levi representation before the exterior constant-term twist. The homogeneous model of [Gan–Savin, §8.7](https://arxiv.org/pdf/2106.06460) has degree \(-3\). Concretely a normalized type-II Schwartz function on the six-space maps to
\[
 v\longmapsto \int_{F_v^\times}\Phi(rv)|r|^3\,d^\times r .
\]
This is onto the homogeneous model, by cutting into annuli. It intertwines the normalized tensor action with factors \(|\det m|^{-3/2}|\det g'|^{-1}\) for the action by inverse substitution of \(m\otimes g'\). Identifying the second space with its dual may dualize a factor. Thus [Mínguez, Théorème 1(2)](https://arxiv.org/pdf/0709.4384#page=3) for ranks \(2,3\) adds the trivial character with exponent zero. This yields (10). The determinant of \(\tau\) forces \(\det c(\pi_v)=1\) there, removing the dual ambiguity. In particular any real norm exponent of the cuspidal constituent is zero.

Compare
\[
 L_E^S(s,\tau)\quad\text{and}\quad
 \zeta_E^S(s)L_F^S(s,\pi)L_F^S(s,\pi\eta_{E/F}).
 \tag{11}
\]
Enlarge \(S\) to include infinity and all exceptional places, using its inverse image over \(E\). At split places the local products agree by (10). At inert places the two degree-two factors on the right combine to factors with squared roots and variable \(q_v^{-2s}\). On the left the norm is \(q_v^2\). The [Luo–Rudnick–Sarnak bound, also recalled by Müller–Speh](https://arxiv.org/pdf/math/0211030#page=17) gives a uniform exponent \(\theta<1/2\) in each fixed rank. The logarithms of the inert products are dominated near one by a constant times \(\sum_v q_v^{-2(\Re s-\theta)}\). They therefore converge absolutely and give invertible factors in a neighborhood of one. By continuation from large \(\Re s\) the pole orders in (11) agree. The left side is regular and nonzero, the right has a simple pole by GL nonvanishing at one. This contradiction excludes the mini-lift.

We obtain a nonzero globally generic cuspidal projection on \(G\). For precision, decompose the smooth cusp vector in the Hilbert cuspidal spectrum at fixed finite level. The orthogonal projections commute with the action and its derivatives, so the finite partial sums converge in each fixed archimedean Sobolev norm on the vector. Local Sobolev restriction to a compact set of representatives of the Whittaker integration domain gives convergence of the coefficient. Some irreducible projection therefore has nonzero Whittaker coefficient. Freezing all other slots of a nonzero pairing with its contragredient gives actual local theta pairings.

## 8. Good-place matching in the nonsplit lift

At a split place the good standard class is \(1+c(\tau_w)+c(\tau_w)^\vee\) by [Savin–Woodbury, §4.2.2](https://arxiv.org/pdf/1301.4542#page=12). At a good inert place write \(k=F_v,\ K=E_w\). Assume the source is bounded there. Its normalized unramified toral character is \(\lambda\) on \(K^\times\), and
\[
 c(\tau_w)=\operatorname{diag}(a,1,a^{-1}),\qquad
 a=\lambda(\varpi_K).
\]
Indeed the torus representative is \(\operatorname{diag}(x,1,\bar x^{-1})\), and unramified stable base change multiplies the dual torus element by its conjugate-inverse reversal. Inverting \(\lambda\) merely interchanges the outer entries. We work with the connected source. In a formulation with the outer involution we restrict to that connected subgroup.

Here is the local calculation, including the direction of adjunction. The spherical source embeds in its normalized unitary principal series. If one starts from a quotient, use the unitary decomposition. A nonzero local pairing and first adjointness give a nonzero map from the normalized source Jacquet module of the minimal representation to \(\sigma_v\otimes\lambda\), up to the harmless dual convention. By [Bakić–Savin, Proposition 3.3 and §3.4](https://arxiv.org/pdf/2112.02760#page=17) its top quotient has torus character \(|N_{K/k}|\), impossible for unitary \(\lambda\). The map is therefore nonzero on the bottom piece, normalized induction from the three-step parabolic \(Q_1\) of \(G\) of the similitude Weil representation \(\widetilde\omega\). The extra twist in that model is trivial by their §3.4.

Second adjointness gives a nonzero map
\[
 \widetilde\omega\longrightarrow r_{\overline Q_1}(\sigma_v)\otimes\lambda .
\]
Take a simple quotient of its image as a \(\mathrm{GL}_2(k)\)-module, retaining the torus character. By [Bakić–Savin, Lemma 1.1 and §3.4](https://arxiv.org/pdf/2112.02760#page=18) it is the principal series \(\mu\times\mu\eta_{K/k}\) with \(\mu\circ N_{K/k}=\lambda\). In the disconnected description only the positive extension contributes. For unramified \(K/k\) we may choose unramified \(\mu\). The roots are \(b,-b\) with \(b^2=a\). Normalized Jacquet support determines the unramified toral orbit of \(\sigma_v\) up to Weyl conjugacy, also at a reducible induction point. There is no need to infer irreducibility at exponent zero from a positive-exponent statement.

For this parabolic the dual derived Levi is short-root. Restriction of the seven-space is \(\mathrm{Std}_2+\mathrm{Std}_2^\vee+\operatorname{Ad}_2\), as seen by restricting the ordered embedding to the short \(\mathrm{SL}_2\) and the torus of the long one. The seven eigenvalues are therefore
\[
 1,-1,-1,\ b,-b,\ b^{-1},-b^{-1}.
 \tag{12}
\]
The pair \(1,-1\) over the middle eigenvalue of \(\tau_w\) and the extra \(-1\) on the character line are both essential. The eigenvalues agree with \(\eta_v+\operatorname{Ind}_{W_K}^{W_k}\operatorname{rec}_w\tau_w\).

Thus for bounded good data the weak family of §7 is
\[
 \Pi=\eta_{E/F}\boxplus\mathrm{AI}_{E/F}\tau .
 \tag{13}
\]
If the GL support satisfies Proposition 3.1, it gives the bad places independently of any general bad-place theorem for the nonsplit \(E_6\) pair. By the index-two argument of §4, the local induction in (13) at a nonsplit finite place is on \(W_{E_w}\times\mathrm{SL}_2^D\) inside \(W_{F_v}\times\mathrm{SL}_2^D\). Each Deligne string contributes twice, in addition to the line. This includes ramified quadratic places.

## 9. Reciprocity for a nontrivial quadratic line

### Theorem B

Under **(GL)**, **(U)**, **(E)**, **(K)** and **(A)** there is a bijection between the following sets, within the weight and integrality range of §1.

* Conjugacy classes of continuous \(G_2(\overline{\mathbf Q}_\ell)\)-valued representations with geometric semisimple standard representation, finite centralizer, no fixed vector and a nontrivial character constituent.
* Globally generic cuspidal isomorphism classes on \(G(\mathbf A)\) admitting an integral \(L\)-algebraic weak standard transfer consisting of distinct unitary individually selfdual orthogonal cuspidal blocks, without a trivial block and with a character block.

Matching is by the standard representation. It gives (1) everywhere and the full arithmetic Weil–Deligne comparison at finite places. No marking or square condition occurs.

### 9.1. The sign over \(E\)

Choose an invariant line with character \(\eta\). Its nondegeneracy makes \(\eta\) quadratic. The line normalizer of §2 gives
\[
 V=\eta+\operatorname{Ind}_E^F W,\qquad
 \dim W=3,\quad\det W=1,\quad W^c\simeq W^\vee .
\]
Concretely the two three-spaces in the orthogonal complement are the isotropic eigenspaces of cross product with a generator of the line, exchanged by the other coset. The determinant-one assertion follows from the stabilizer of the vector.

Write \(W=\bigoplus W_i\) over \(\Gamma_E\). The \(W_i\) are distinct by multiplicity-freeness downstairs. No \(W_i\) is trivial. For \(s\in\Gamma_F-\Gamma_E\), the subspace \(W_i+sW_i\) realizes its induction. The ambient symmetric form is nondegenerate on this subspace, since it is a sum of distinct selfdual constituents of multiplicity one. Hence
\[
 B_i(x,y)=\langle x,sy\rangle,\qquad
 B_i(y,x)=B_i(x,s^{-2}y)
\]
is a perfect conjugate pairing. Here \(B_i(hx,s^{-1}hs\,y)=B_i(x,y)\) for \(h\in\Gamma_E\). In particular the sign is positive. Equivalently use \(W_i\otimes sW_i\) with the mixed tensor action and \(s\) acting by the flip with \(s^2\) on one factor. Restriction of the symmetric form is a fixed functional on this positive tensor induction. Schur's lemma over \(\Gamma_E\) makes its invariant space exactly one-dimensional.

Let \(\tau_i\) be the GL partners. The positive Asai representation of \(W_i\) is geometric semisimple of degree at most nine. On split Frobenius elements it is the ordinary tensor, and at inert places the flip just described gives the positive Asai factor. Comparison with its unitary GL partners and partial standard nonvanishing at one gives
\[
 \operatorname{poleord}_{s=1} L^S(s,\tau_i,\mathrm{As}^+)=1 .
\]
For example the product of the two Asai functions corresponds to the Rankin–Selberg product over \(E\), with a simple pole. Thus the positive pole identifies exactly the conjugate-orthogonal sign in **(U)**. Mere conjugate selfduality would leave a choice of sign.

### 9.2. Unitary descent and forward matching

The \(\tau_i\) are distinct, with \(\prod_i\omega_{\tau_i}=1\), none trivial. By **(U)** obtain a globally generic cuspidal \(U_3\) member with stable base change \(\tau=\boxplus_i\tau_i\). Its central character pulls back by \(x\mapsto x/x^c\) to \(\omega_\tau\) at good places, hence globally by character uniqueness. Hilbert 90 on idèles makes this pullback injective on characters. The central character is trivial.

The projection \(U_3\to H\) is onto on rational and local points. The obstruction lies in the kernel of \(H^1(U_1)\to H^1(U_3)\). Composition with determinant is cubing on the norm quotient, which has exponent two. Thus the kernel is zero. At almost all finite places the integral projection is onto by smooth reduction and connectedness of the kernel on the residue field. The representation descends to the adelic connected \(H\), retaining cuspidality and the generic coefficient.

Sections 6–8 give a globally generic cuspidal \(\sigma\) of weak transfer (13). This transfer is the GL partner of \(V\) by good-place comparison and support uniqueness. In particular its blocks are distinct and selfdual. Their orthogonal type follows from Proposition 3.1, or by the exterior-square test below in the applicable degrees. The integral assertion is part of **(GL)**. Proposition 3.1 gives localization and uniqueness. Changing the chosen line leaves the standard representation unchanged, hence gives the same isomorphism class.

### 9.3. Reverse matching

Take the GL partners \(R_i\) of the blocks, and \(R=\bigoplus_i R_i\). Each is selfdual. Odd-dimensional irreducibles are orthogonal. In ranks two and four, an invariant alternating tensor would put \(1\) in \(\Lambda^2 R_i\). Comparing its GL partners with the exterior-square product would give a pole at one. This contradicts the symmetric-square pole and simplicity of the Rankin–Selberg pole. In rank six the remaining line has nontrivial determinant \(\eta\), and total determinant one (by good-place matching) makes the six-space have determinant \(\eta\) as well. A symplectic six-space would have determinant one.

Thus \(R\) lands in \(\mathrm{SO}_7\), with no nonzero invariant totally isotropic subspace. Indeed every submodule is a sum of distinct nondegenerate summands. The \(G_2\) characteristic-polynomial condition is closed, for instance by the finite map from the standard diagonal torus to its symmetric quotient. Chebotarev extends it to every element. The semisimplicity hypothesis (S) of [Chenevier, Proposition 4.16(ii) and Theorem 4.18](https://arxiv.org/pdf/1606.02991#page=33) holds in characteristic zero by reductivity, including the spin pullback through a finite central isogeny. The representation has Witt index zero, so [Theorem 4.28](https://arxiv.org/pdf/1606.02991) puts the whole image in one \(G_2\). [Griess, Theorem 1](https://doi.org/10.1007/BF01884298) gives simultaneous uniqueness. The reduction is geometric since algebraic representations are subquotients of tensor constructions in the faithful standard representation and dual. Discreteness follows from §2. By (1), **(GL)** and GL uniqueness the constructions are inverse. \(\square\)

## 10. Ordered consequences and examples

### 10.1. A direct unitary route for some ordered data

Take two unitary cuspidal degree-two inputs with common central character \(\omega\), satisfying the distinct orthogonal support and no-trivial-block conditions on \(A\boxplus B\). Suppose the short factor is \(\mathrm{AI}_{E/F}\mu\). Set
\[
 \xi=\mu/\mu^c,\qquad
 \mathcal T=\mu\,\mathrm{BC}_{E/F}(\pi_l^\vee),\qquad
 \tau=\xi^{-1}\boxplus\mathcal T .
\]
Then \(\det\mathcal T=\xi\) and \(\eta\boxplus\mathrm{AI}\tau=A\boxplus B\). Repetition or a trivial summand of \(\tau\) would violate the downstairs support. The character \(\xi^{-1}\) restricts trivially to \(C_F\). If \(\mathcal T\) is cuspidal, its positive tensor induction at good places is
\[
 \mu|_{C_F}\otimes
 \big(\operatorname{Sym}^2\pi_l^\vee\boxplus\eta\,\omega^{-1}\big)
 =\eta\operatorname{Ad}\pi_l\boxplus 1 .
\]
Here \(\mu|_{C_F}=\eta\omega\), and the alternating line acquires the flip sign. The adjoint does not contain \(\eta\), since otherwise \(\pi_l\) has the quadratic self-twist and base change splits. Thus the pole is simple. If \(\pi_l=\mathrm{AI}\nu\) from the same field, the characters \(\mu/\nu,\mu/\nu^c\) both restrict trivially to \(C_F\). This verifies the positive sign separately on each block.

For \(\pi_l=\pi_s\chi\) with \(\pi_s\) nondihedral and \(\chi\ne1\) quadratic, take \(E\) cut out by \(\chi\) and \(\tau=\mathrm{BC}(\operatorname{Ad}\pi_s)\). It stays cuspidal since an odd-degree cusp has no quadratic self-twist. With \(A=\operatorname{Ad}\pi_s\) the positive Asai product is \(L^S(s,A\times A)L^S(s,\chi A)/L^S(s,A)\) by \(\Lambda^2 A=A\), so again has a simple pole. Its downstairs support is \(\chi+A+\chi A\).

Consequently **(U)** and **(E)** give generic occurrence in these cases whenever the good boundedness of §8 holds, independently of **(G)**. With the comparison and integrality hypotheses the same uniqueness follows. This construction uses the common character itself.

### 10.2. Two different orders

Over \(\mathbf Q(i)\) let \(\mu_0\) send an odd ideal with primary generator \(\alpha\equiv1\bmod (1+i)^3\) to \(\alpha/|\alpha|\). Its rational restriction is \(\eta=\chi_{-4}\), by evaluation on odd principal ideals. Take \(\pi_s=\mathrm{AI}(\mu_0^3)\) and let \(\pi_l\) come from the normalized level-eleven weight-two newform \(\eta_{\mathrm{Ded}}(z)^2\eta_{\mathrm{Ded}}(11z)^2\). Both central characters are trivial. The latter has a Steinberg twist at \(11\) by [Loeffler–Weinstein, Proposition 2.8](https://arxiv.org/pdf/1008.2796#page=5), hence is nondihedral. Its quadratic base change is cuspidal, and the conjugates of \(\mu_0^3\mathrm{BC}(\pi_l^\vee)\) have different central characters. Thus \(B\) is cuspidal. Its orthogonality follows from the exterior-square test of §11.

Write \(D_j=\operatorname{Ind}_{W_{\mathbf C}}^{W_{\mathbf R}}(z/|z|)^j\), \(j>0\), and \(\epsilon=\operatorname{sgn}\). The real inputs are \(D_3,D_1\). The first ordering gives \(\epsilon+D_6+D_4+D_2\), and both orders are integral. At \(11\) the ordered nilpotent partitions are
\[
 (2,2,1,1,1)\quad\text{and}\quad(3,2,2).
\]
For the reversed pair the dihedral formula for the tensor still applies by exchanging the factors, since the central characters are trivial.

### 10.3. Three markings, no square

Take the pair \(\mathrm{AI}(\mu_0^4),\mathrm{AI}(\mu_0^8)\). Its common character is \(\chi_{-4}\). The standard support is
\[
 \eta+\mathrm{AI}(\mu_0^4)+\mathrm{AI}(\mu_0^8)+\mathrm{AI}(\mu_0^{12}).
\]
All three dihedral pairs of weights are distinct, with determinant \(\eta\), and orthogonal. For the indicated order the three characters upstairs have powers \(-8,-4,12\), summing to zero. They restrict trivially to \(C_{\mathbf Q}\) and are unitary. For any of the three possible short markings the character \(\xi\) has exponent divisible by four up to sign. Taking \(z_\infty=i\), (6) gives \(\eta_\infty(-1)\xi_\infty(i)=-1\). None of these markings can be normalized through **(G)**. The unitary construction applies.

### 10.4. A six-dimensional irreducible complement

The splitting field of \(x^7-2\) over \(\mathbf Q\) has group \(C_7\rtimes C_6\) by Eisenstein and coprimality with the degree-six cyclotomic extension. The index-two subgroup \(C_7\rtimes C_3\) acts on a three-space with diagonal weights \(1,2,4\bmod 7\) and a cyclic permutation matrix. It is irreducible of determinant one. The order-two complement acts by inverse transpose on this \(\mathrm{SL}_3\), exchanging those weights with their negatives. The long-root normalizer therefore gives a genuine exceptional representation with standard support
\[
 \chi_{-7}+\operatorname{Ind}_{C_7\rtimes C_3}^{C_7\rtimes C_6}U .
\]
The six-space is irreducible by Clifford theory. The centralizer is trivial and there is no ordered three-summand.

## 11. The irreducible \(3+4\) case with arbitrary common central character

### 11.1. The descent input and the theorem

**(GJ)** Suppose a globally generic cuspidal representation of \(\mathrm{PGSp}_6(\mathbf A)\) has the unramified spin classes constructed below and its partial degree-eight spin \(L\)-function has a simple pole at one. We use the implication that a globally generic cuspidal representation of split \(G_2\) transfers to it at almost all places through \(G_2(\mathbf C)\hookrightarrow\mathrm{Spin}_7(\mathbf C)\).

This is the specific combination of genericity, weak matching and a **partial** pole used here. [Ginzburg–Jiang, Theorem 1.1](https://doi.org/10.1007/BF02784119) is cited in [Chenevier, Theorem 6.18 and proof](https://ems.press/content/serial-article-files/26455?nt=1#page=62) for the partial-pole argument, where property (P2) itself omits genericity. [Jiang, §5.4, Theorem 5.1](https://www-users.cse.umn.edu/~jiang034/Papers/am-bd.pdf#page=25) states the generic cuspidal conclusion with unadorned \(L\). [Hundley–Liu, p. 4399](https://ems.press/content/serial-article-files/32966?nt=1#page=5) also attribute generic cuspidal theta occurrence and functoriality to Ginzburg–Jiang. The original complete proof was unavailable for independent inspection, so we keep **(GJ)** explicit. Our factorization proves the order directly. We need no general pole-order estimate. A theorem requiring a cuspidal \(\mathrm{GL}_7\) input would not apply to this support.

### Theorem C

Let \(\pi_s,\pi_l\) be unitary cuspidal automorphic representations of \(\mathrm{GL}_2(\mathbf A)\) with common central character \(\omega\). Suppose
\[
 A=\operatorname{Ad}\pi_s,\qquad B=\pi_s\boxtimes\pi_l^\vee
\]
are cuspidal of degrees three and four. Assume **(X)**, including the generic classical descent below, and **(GJ)**. Then some globally generic cuspidal \(\sigma\) of \(G(\mathbf A)\) has weak standard transfer \(A\boxplus B\).

Assume additionally **(K)** and **(A)**. Every globally generic cuspidal member of this weak family satisfies
\[
 r_7\phi_{\sigma_v}\simeq\operatorname{rec}_v A_v\oplus\operatorname{rec}_v B_v
 \tag{14}
\]
at every finite place with monodromy. Under integrality of \(A,B\) at infinity, equality holds everywhere and this globally generic cuspidal isomorphism class is unique. No square root of \(\omega\) is required. Neither **(G)** nor the nonsplit unitary lift is used here.

### 11.2. Endoscopy and the two centers

Both blocks are selfdual of determinant one. At good places
\(\Lambda^2 B=\operatorname{Ad}\pi_s+\operatorname{Ad}\pi_l\).
Neither adjoint contains the trivial character. Indeed its partial standard function is the Rankin–Selberg function of the degree-two cusp against its dual divided by the partial zeta function, regular and nonzero at one. Thus \(L^S(s,B,\Lambda^2)\) is regular and nonzero there. The simple Rankin–Selberg pole implies the symmetric-square pole. The selfdual odd-dimensional \(A\) is orthogonal. It follows that
\[
 \phi=A[1]\boxplus B[1]
\]
is a generic discrete parameter of \(S=\mathrm{Sp}_6\).

Put \(\widetilde S=\mathrm{GSp}_6\). Its split elliptic endoscopic group for this decomposition is
\[
 \widetilde H=\mathrm{GSp}_2\times_{\mathbf G_m}\mathrm{GSO}_4,\qquad
 \mathrm{GSO}_4=(\mathrm{GL}_2\times\mathrm{GL}_2)/
   \{(zI,z^{-1}I)\}.
\]
Use \(X\mapsto gX\,{}^th\) on the four-space, with multiplier \(\det g\det h\). The product of \(\pi_s,\pi_l\) descends to this quotient and has scalar character \(\omega\). On \(\mathrm{GSp}_2\) take \(\pi_s^\vee\). On the center of the fiber product the resulting character is
\[
 (z,z\varepsilon)\longmapsto\omega(\varepsilon),
 \qquad\varepsilon\in\mu_2(\mathbf A).
\]
It is trivial on the diagonal target scalar center. It can be nontrivial on the full auxiliary center.

The derived lower parameters are \(A[1]\) and \(B[1]\) by restriction, normalized good Satake compatibility and support uniqueness. Use the lower similitude packets containing the chosen forms and restrict their product according to [Xu, global Theorems 1.1–1.2](https://preprint.press.jhu.edu/ajm/sites/default/files/AJM-bin-xu-FINAL.pdf#page=2). Before applying the target fixed-center construction, verify the symplectic central character at **every** place. By [Xu, proof of Lemma 4.1](https://arxiv.org/pdf/1501.00763#page=23), [Proposition 6.27](https://arxiv.org/pdf/1501.00763#page=37) and extension by Langlands quotients, the transferred parameter's central character is the lower restriction corrected by the scalar projection of the lifted Weil cocycle. For the ordinary split embedding choose the trivial cocycle. At \(-I_6\) one gets
\[
 \omega_v^{-1}(-1)\omega_v(-1)=1 .
\]
Hence the trivial character of the target scalar center is an admissible extension, including at ramified places.

### 11.3. The spin sign and a single global twist

Clifford multiplication gives
\[
 (\mathrm{GSpin}_3\times\mathrm{GSpin}_4)/
 \{(z,z^{-1})\}\longrightarrow\mathrm{GSpin}_7 .
\]
Use \(\mathrm{GSpin}_3=\mathrm{GL}_2\) and \(\mathrm{GSpin}_4=\{(s,l):\det s=\det l\}\). At a good place let \(s,l\) be the two degree-two Satake classes. The input is represented by \((s^\vee;s,l)\). Its three images are
\[
 \begin{aligned}
 \operatorname{sim}&=\det(s^\vee)\det s=1,\\
 \operatorname{std}_7&=\operatorname{Ad}s\oplus(s\otimes l^\vee),\\
 \operatorname{spin}_8&=s^\vee\otimes(s\oplus l)
     \simeq 1\oplus\operatorname{Ad}s\oplus(s\otimes l^\vee).
 \end{aligned}
 \tag{15}
\]
The last equality uses the common determinant. Compare [Chenevier–Gan, (7.8)](https://arxiv.org/pdf/2510.21169v2#page=31). Interchanging the half-spin factors preserves the conjugacy class in the target. Combine an orientation reversal on the four-space with \(-I_3\) on the complement and lift the resulting element of \(\mathrm{SO}_7\) to \(\mathrm{Spin}_7\).

To check that this is the desired exceptional class, choose \(z^2=\det s=\det l\) at this one place. The central relation gives the representative \(((s/z)^\vee;s/z,l/z)\). The morphism on \(\mathrm{SL}_2^2\) and the ordered one through \(G_2\) have equivalent vector representations, hence are orthogonally conjugate. Adjust the conjugator by \(-I_7\) if necessary and lift it to \(\mathrm{Spin}_7\). The two lifts differ by a character of a connected group into \(\mu_2\), which is trivial. The other square root gives the same class. No local choices must be assembled into a Hecke square root.

The endoscopic sign acting by \(-1\) on \(B\) has twisting character \(\det B=1\), by [Xu, Lemma 6.6 and proof](https://arxiv.org/pdf/1503.04897#page=63). Thus use the ordinary character identity [Xu, (4.4)](https://arxiv.org/pdf/1503.04897#page=27). At good places the lower spherical product restricts with the projected Satake class by normalized principal series restriction, as in [Xu, Lemma 5.2](https://arxiv.org/pdf/1503.04897#page=38). For the selected hyperspecial subgroup a refined packet has at most one spherical class, modulo the indicated even outer action. Indeed the pairing modulo twists is injective, a spherical class pairs trivially, and the refined packet selects a representative of each restriction orbit. See [Xu, Corollary 4.2, Proposition 4.4(2)–(3) and Theorem 4.6(1)](https://arxiv.org/pdf/1503.04897#page=26).

Test first against the spherical unit, then against the spherical Hecke algebra. The unit detects the spherical term and fixes its coefficient. Spherical endoscopic transfer of the other tests evaluates their Satake transforms at the actual Clifford image (15), by [Xu, global §8.4](https://preprint.press.jhu.edu/ajm/sites/default/files/AJM-bin-xu-FINAL.pdf#page=33). This identifies the full similitude class and in particular its spin sign. For unbounded local parameters from unitary cuspidal blocks use [Xu, Propositions 3.10–3.11, Theorem 3.12](https://arxiv.org/pdf/1503.04897#page=24) and Remark 4.7(4) as well as the bounded theorem.

Finally [Xu, global Theorem 1.2](https://preprint.press.jhu.edu/ajm/sites/default/files/AJM-bin-xu-FINAL.pdf#page=3) identifies the restricted product of transferred packets with a global target packet up to a character of
\[
 Y=\operatorname{Hom}_{\mathrm{cont}}
 (\mathbf A^\times/F^\times\mathbf A^{\times2},\mathbf C^\times)
\]
through the multiplier. The theorem explicitly includes \(\mathrm{GSp}_6\) among the groups satisfying its technical hypothesis. The correction is a **single automorphic quadratic character**. Knowing an independent sign at each good place would be insufficient.

### 11.4. A globally generic cusp in the required class

Use classical generic descent as in the proof of [Jiang–Liu, Theorem 3.3](https://arxiv.org/pdf/1412.7553#page=7) to choose a globally generic cuspidal member of \(\phi\) on \(S\), with a smooth finite-level vector \(f\) having nonzero Whittaker coefficient at identity. We can choose compact-finite data at infinity.

Put \(J_0=\widetilde S(F)Z_{\widetilde S}(\mathbf A)S(\mathbf A)\). Fixed-center induction of the discrete spectrum is [Xu, Lemma 5.3](https://arxiv.org/pdf/1503.04897#page=38). Its decomposition on the \(\phi\)-summand is given separately on [p. 1 of the global paper](https://preprint.press.jhu.edu/ajm/sites/default/files/AJM-bin-xu-FINAL.pdf#page=1). For the cuspidal version compare [Labesse–Schwermer, §5.1, equation \((\star)\)](https://arxiv.org/pdf/1812.03033#page=11). We verify preservation of the generic functional.

Define \(f_{J_0}(\gamma zs)=f(s)\). A rational multiplier that is a local square everywhere is a global square. Thus the ambiguity in this definition is rational symplectic translation and central \(\mu_2(\mathbf A)\), both acting trivially. Choose a compact open \(K_f\subset\widetilde S(\mathbf A_f)\) with \(J_0\cap K_f\) fixing the inducing vector. Starting with integral compact groups, the possible rational multipliers modulo squares have even valuation at every finite prime. They represent finitely many squareclasses by finiteness of the ideal class group and units modulo squares. For each nontrivial class impose a square condition at a finite prime detecting it. What remains in the intersection is central times symplectic. At level primes use sufficiently small neighborhoods so local roots can be chosen close to one, elsewhere integral unit roots. This gives the claimed invariance.

Extend by right \(K_f\)-invariance on \(J_0K_f\) and zero elsewhere. The support modulo \(J_0\) is open and closed in the compact quotient, since \(J_0\) contains the archimedean identity component. This is a smooth automorphic function with trivial scalar character. Its constant terms vanish by restricting to each fiber, since the unipotent radicals agree with those of \(S\) up to rational conjugation. Its Whittaker integral at identity is the original one. The symplectic good Hecke eigenvalues persist on every fiber. An integral similitude normalizes the symplectic hyperspecial group and fixes its spherical Hecke algebra by Cartan decomposition and a diagonal integral representative of the multiplier. Thus the section is in the desired \(\phi\)-summand.

As in §7, smooth cuspidal projection gives a globally generic cuspidal representation with trivial scalar center, hence one of \(\mathrm{PGSp}_6\). By Xu's global Theorems 1.1–1.2 its packet and the transferred packet differ by a character in \(Y\). Twist by the required ratio. This preserves the center, cuspidality and the Whittaker integral, and achieves (15) at almost all places. One can also use [Chenevier–Gan, Lemma 3.9(i)](https://arxiv.org/pdf/2510.21169v2#page=14) once a cuspidal similitude seed has been produced.

For this representation \(\widetilde\pi\) of \(\mathrm{PGSp}_6\),
\[
 L^S(s,\widetilde\pi,\operatorname{spin})
   =\zeta_F^S(s)L^S(s,A)L^S(s,B).
\]
Both cuspidal factors are regular and nonzero at one. The pole is simple. By **(GJ)** there is a globally generic split \(G_2\) cusp with weak family \(A\boxplus B\). Proposition 3.1 proves the remaining assertions of Theorem C. \(\square\)

As a sign check, another nontrivial quadratic twist \(\xi\) preserves the vector class but gives the spin product
\(L^S(s,\xi)L^S(s,A\otimes\xi)L^S(s,B\otimes\xi)\), regular at one. This explains the need for control of the global sign.

### 11.5. Arithmetic reconstruction by low-rank endoscopy

Let \(V=P+B\) be a discrete geometric standard representation with irreducible summands of dimensions three and four. Under **(GL)** and the inputs of Theorem C we obtain a correspondence with the globally generic cuspidal family having two integral \(L\)-algebraic unitary orthogonal cuspidal blocks of these degrees.

Indeed the quaternionic decomposition gives
\[
 \det P=\det B=1,\qquad \Lambda^2B=P+Q,
\]
where \(Q\) is orthogonal of dimension three and determinant one. By irreducibility and symmetric type of \(B\), \((\Lambda^2B)^{\Gamma_F}=0\). A nonselfdual pair in \(Q\) would leave a trivial line by determinants, so each constituent is selfdual. The partners are unitary and standard nonvanishing applied to \(\Pi_P\boxplus\Pi_Q\) makes \(L^S(s,\Pi_B,\Lambda^2)\) regular and nonzero at one.

Apply [Gee–Taïbi, Proposition 6.1.7 and proof, pp. 507–508](https://www.numdam.org/item/10.5802/jep.99.pdf#page=40) to \((\Pi_B,1)\). The proof gives discrete automorphic occurrence. Its \(R^\alpha\) alternative is excluded by cuspidality, and the \(\mathrm{GSpin}_5\) alternative would give the forbidden exterior-square pole. By [Remark 6.1.5](https://www.numdam.org/item/10.5802/jep.99.pdf#page=38) the determinant one selects split \(\mathrm{GSpin}_4\).

By [Corollary 6.1.4 and the proof of Proposition 6.1.6(4)](https://www.numdam.org/item/10.5802/jep.99.pdf#page=39) take a discrete pair on \(\mathrm{GL}_2^2\) whose restriction gives the indicated occurrence, with
\[
 \omega_1\omega'_2=1,\qquad
 \Pi_B=\pi_1\boxtimes\pi'_2 .
\]
Both factors are cuspidal. The noncuspidal discrete possibilities described [immediately before Proposition 6.1.1](https://www.numdam.org/item/10.5802/jep.99.pdf#page=36) give proper GL support, contradicting cuspidality of \(\Pi_B\). Take \(\pi_2=(\pi'_2)^\vee\), so \(\omega_1=\omega_2\). The equal-determinant subgroup \(\mathrm{GSpin}_4\) here and the central quotient \(\mathrm{GSO}_4\) in §11.2 serve different purposes.

Exterior squares at good places and support uniqueness now give
\[
 \Pi_P\boxplus\Pi_Q=
 \operatorname{Ad}\pi_1\boxplus\operatorname{Ad}\pi_2 .
\]
The degree-three cusp \(\Pi_P\) fills a whole adjoint. Choose that factor as the short one. The four-space is unchanged under exchange by selfduality. Theorem C applies.

Conversely the two arithmetic partners are irreducible and selfdual. The three-space is orthogonal by odd dimension. A symplectic four-space would put a trivial constituent in its exterior square. By **(GL)** and Kim's unitary isobaric exterior-square transfer as used in [Gee–Taïbi, p. 508](https://www.numdam.org/item/10.5802/jep.99.pdf#page=41), support uniqueness would force an exterior-square pole at one. This contradicts orthogonal type and the simple Rankin–Selberg pole. The total determinant is one by good matching and the two inequivalent orthogonal irreducibles have Witt index zero as a representation. The Chebotarev, Chenevier and Griess argument of §9.3 gives the unique geometric reduction. Proposition 3.1 and **(GL)** give the local claims and the inverse correspondence.

There is a useful warning about this sign argument. For \(\mathrm{SL}_2\), the weights on \(\operatorname{Sym}^2\mathbf2+\operatorname{Sym}^3\mathbf2\) are \(0,\pm1,\pm2,\pm3\), of \(G_2\)-type since \(1+2-3=0\). The four-space is symplectic and occurs once, so the full representation cannot preserve a nondegenerate symmetric form. A test of individual characteristic polynomials could miss this obstruction.

**Scope of (14).** The comparison is with the two actual GL blocks. The displayed local-factor identities of [Ramakrishnan, Theorem M](https://arxiv.org/pdf/math/0007203#page=10) alone do not establish full ramified tensor-parameter comparison. For an ordered refinement the relevant additional ingredients include local restriction compatibility [Gee–Taïbi, Theorem 8.3.3](https://www.numdam.org/item/10.5802/jep.99.pdf#page=55), extension by Langlands quotients and localization of the global \(\mathrm{SO}_4\) parameter, with the archimedean qualification in [Takanashi, Theorem A.7 and Remark A.8](https://arxiv.org/pdf/2609.19439v5#page=85). No such strengthening is required in (14). The alternative route by cuspidal restriction is described in [Takanashi, Lemma A.13 and Theorems A.14–A.15](https://arxiv.org/pdf/2609.19439v5#page=86). The discrete restriction statement alone would still require exclusion of the residual degree-two factors.

### 11.6. A nonsquare pair with two nondihedral factors

Over \(\mathbf Q\) write \(\eta=\chi_{-4}\), \(e_d=\eta_{\mathrm{Ded}}(dz)\). Consider
\[
 h_{12}=\frac{e_2e_4e_3^4 e_{12}}{e_6},
 \qquad
 h_{20}=\frac{e_4^2 e_5^4 e_{20}^2}{e_{10}^2}.
\]
For \(h_N=\prod_{d\mid N}e_d^{r_d}\), \(N=4p\), the two congruence sums are \(\sum dr_d,\sum (N/d)r_d\). The order at denominator \(c\mid N\) is
\[
 \frac{N}{24c\gcd(c,N/c)}
   \sum_{d\mid N}\frac{\gcd(c,d)^2 r_d}{d}.
\]
The [eta-quotient criteria, Theorems 1.2 and 1.4](https://arxiv.org/pdf/1901.10511#page=2) give the following values.

| \(N\) | Congruence sums | \(\prod d^{r_d}\) | Orders at \(1,2,4,p,2p,4p\) |
|---|---|---|---|
| 12 | \(24,24\) | \(36^2\) | \(1,\tfrac12,1,2,\tfrac12,1\) |
| 20 | \(48,24\) | \(200^2\) | \(1,\tfrac12,2,3,\tfrac12,2\) |

Both forms are cuspidal of weight three and nebentype \(\eta\). The only possible old level is four, where the valence bound \(3[\mathrm{SL}_2(\mathbf Z):\Gamma_0(4)]/12=3/2\) is less than the two positive integral orders required at zero and infinity. Choose normalized newforms in the two nonzero spaces, at levels 12 and 20 respectively. We do not need the displayed eta quotients themselves to be eigenforms.

At each respective odd level prime the conductor exponent is one and the central character unramified. A ramified twist of an unramified representation has conductor exponent at least two, so the form is primitive there. [Loeffler–Weinstein, Proposition 2.8(2)](https://arxiv.org/pdf/1008.2796#page=5) gives a Steinberg twist. Both inputs are nondihedral. Their different monodromy at \(3\) excludes twist equivalence. Gelbart–Jacquet and [Ramakrishnan, Theorem M](https://arxiv.org/pdf/math/0007203#page=10) give cuspidal \(A,B\).

The common character is nonsquare since \(\eta_\infty(-1)=-1\). By [Ramakrishnan, Theorem 4.1.2](https://arxiv.org/pdf/math/0007203#page=46), any other short input with this adjoint is a character twist and cannot have trivial central character either. The real weights of the two inputs are \(\pm1\), and
\[
 A_\infty=D_4+\epsilon,\qquad B_\infty=D_4+1+\epsilon,\qquad
 (A+B)_\infty=2D_4+1+2\epsilon .
\]
This is the singular real wall. The ordered local tensor calculations at \(3,5\) give partitions \((3,2,2)\) and \((2,2,1,1,1)\), respectively. Here a Steinberg parameter tensored with an unramified one gives two length-two strings. These example computations concern the explicit local ordered model.

## 12. A repeated adjoint with a fixed vector

### Proposition D

Let \(U\) be a selfdual cuspidal automorphic representation of \(\mathrm{PGL}_3(\mathbf A)\), regarded as a unitary \(\mathrm{GL}_3\) cusp of trivial central character. Put \(j:\mathrm{SL}_3(\mathbf C)\hookrightarrow G_2(\mathbf C)\) for the long-root inclusion and
\[
 \Lambda=1\boxplus U\boxplus U .
\]
Assume **(K)** and **(A)**. For **any** globally generic cuspidal \(\sigma\) on split \(G(\mathbf A)\) with weak standard transfer \(\Lambda\), one has, at every finite place,
\[
 \phi_{\sigma_v}\sim_{G_2} j\circ R_v,\qquad
 r_7\phi_{\sigma_v}\simeq1\oplus R_v\oplus R_v^\vee,
 \qquad R_v=\operatorname{rec}_v U_v .
 \tag{16}
\]
Assume in addition the integrality of \(U\) at infinity as in §1. Then (16) holds at every place and there is at most one globally generic cuspidal isomorphism class in this weak family. Under **(T)** there is exactly one.

If \(U=\operatorname{Ad}\pi\) for a degree-two cusp, the right side uses the adjoint parameter of \(\pi_v\). In particular the conclusion applies beyond the particular projections of the split \(E_6\) lift treated in the [repeated-adjoint note](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/split-g2-repeated-adjoint.md#L7-L32).

### 12.1. The unique minimal proper support

We adapt the [long-root argument, §§4–6](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/split-g2-long-root-a2.md#L345-L803). Its theorem assumes \(U\not\simeq U^\vee\), so we verify the specialization. The input \(\sigma\) in this proof is arbitrary in the weak family.

For a kernel vector \(\varphi\) of **(K)** and \(h\in\sigma^\vee\), form
\[
 u_{\varphi,h}(g)=\int_{[G]}\theta_7(\varphi)(x,g)h(x)\,dx
\]
on \(\mathrm{PGSp}_6\), and pull back to \(S=\mathrm{Sp}_6\). As in §3, first choose compact-finite data spherical outside a finite set for which the Whittaker integral at identity is nonzero. This gives a nonzero pullback. The good eigenvalues give \(\Lambda\). A cuspidal pullback would yield a discrete symplectic parameter with standard support
\[
 \boxplus_i\boxplus_{k=0}^{d_i-1}\rho_i|\det|^{(d_i-1)/2-k}
\]
for unitary selfdual cusps \(\rho_i\). GL support uniqueness forces \(d_i=1\) for all \(i\). The repeated simple label \(U[1]\) then violates discreteness. In particular substituting \(U[2]\) would insert the two unwanted shifts \(\pm1/2\).

Take a minimal nonzero proper constant term. Apply the normalized generalized-exponent argument of §3 separately to every exponent whose generalized component is nonzero. In (2) the single trivial constituent cannot supply a pair. The **two copies** of \(U\) supply exactly one pair \(U,U^\vee\), uniquely exhausting the three available Levi ranks. Thus the Levi is Siegel \(M=\mathrm{GL}_3\), the extracted cusp is \(U\), and the normalized split exponent is zero, since the full cuspidal character including its norm twist has been compared. The two choices of dual block in the nonselfdual proof now coincide.

Retain the full argument \(g\) of the nonzero Siegel term of this pullback. By linearity and compact-finite density choose pure tensor data retaining a nonzero value at that argument. Fix a place \(v\), freeze the other slots and vary both local inputs there, using Harish–Chandra modules at infinity. We will use Iwasawa decomposition to choose a surviving compact argument after differentiation. This avoids absorbing an arbitrary real translation into a compact-finite input. The same good-place support remains outside a finite set including \(v\). All smaller constant terms vanish on this whole space, since any nonzero one would contain a parabolic minimal among those with nonzero constant term, contradicting the Siegel conclusion. Thus every raw Siegel term in the variation is cuspidal along \(M\).

### 12.2. One differentiation order for the whole variation

Let \(\mathcal V\) be the resulting span of raw Siegel constant terms \(\Phi\), \(f_0=[F:\mathbf Q]\), and \(a(t)\) the scalar \(e^tI_3\) at every archimedean place and the identity at all finite places. Since \(\delta_P(m)=|\det m|^4\), the normalized split differential is
\[
 D\Phi(g)=\left.\frac d{dt}\right|_{0}\Phi(a(t)g)-6f_0\Phi(g).
\]
On \(m\mapsto\delta_P(m)^{-1/2}\Phi(mk)\) it is ordinary central differentiation. We need a uniform bound on its nilpotence, since a vector-dependent number of differentiations would not define the needed local map.

The archimedean \(S\)-center acts through a fixed character by **(K)** and the fixed infinitesimal character of \(\sigma\). Passing to the normalized Levi functions uses the normalized Harish–Chandra projection. In the enveloping-algebra projection order the positive unipotent factors on the left. A non-Levi term of split weight zero contains such a factor and vanishes by left unipotent invariance. Conjugating by the half-modulus gives the normalized projection. At a compact translate the same projection applies since the central operators commute with translation.

In each absolute factor the Weyl group of \(S\) is the signed permutation group on three entries, and the Levi Weyl group is \(S_3\). With \(x_{\iota i}\) the coordinates before specialization, the polynomial
\[
 \mathcal P(X)=
 \prod_{\varepsilon\in\{\pm1\}^{3f_0}}
 \left(X-\sum_{\iota:F\hookrightarrow\mathbf C}
                  \sum_{i=1}^3\varepsilon_{\iota i}x_{\iota i}\right)
 \tag{17}
\]
has coefficients invariant under all the absolute symplectic Weyl groups. The all-positive sum is the Levi scalar derivative. Both embeddings appear over a complex place. Thus the specialized polynomial kills \(D\) on all these functions, and by Iwasawa on every \(\Phi\in\mathcal V\). For each exponent with nonzero generalized component, twisted differences give a genuine eigenvector. Its normalized exponent is zero by §12.1. Consequently
\[
 D^{8^{f_0}}\mathcal V=0 .
\]
Choose the largest \(d\ge0\) with \(D^d\mathcal V\ne0\). The entire image is killed by \(D\), so has genuine exponent zero. This uses no stability of \(\mathcal V\) under \(D\). The operator commutes with right action and preserves diagonal \(G\)-invariance of the pairing.

#### A separate quadratic-center proof of the sharper bound

In fact \(D^2\mathcal V=0\). This alternative needs the **scalar** center identity in **(K)**. It uses §12.1 and the normalized Harish–Chandra projection above, independently of the polynomial (17).

For an individual nonzero \(\Phi\) write \(M(\mathbf A)^1=\ker|\det|_{\mathbf A}\) and
\[
 C_k(t,m_1)=\delta_P(a(t)m_1)^{-1/2}\Phi(a(t)m_1k),
 \qquad m_1\in M(\mathbf A)^1 .
\]
The generalized-exponent decomposition for this one constant term and §12.1 make these functions polynomials in \(t\) of bounded degree, since zero is the only normalized exponent. Let \(r\) be the maximal degree over compact \(k\), and choose a \(k\) attaining it. The normalized function of \(D^r\Phi\) is independent of \(t\) and is \(r!\) times the leading coefficient. By §12.1 it admits an orthogonal cuspidal projection on \(M(F)\backslash M(\mathbf A)^1\) retaining this coefficient in a copy of \(U|_{M(\mathbf A)^1}\). Here the split component splits off as the central subgroup \(a(\mathbf R)\), so restoring the zero exponent recovers \(U\).

Use this same projection on the whole polynomial with that \(k\), obtaining a vector polynomial \(b(t)\) of degree \(r\). The coefficients are smooth cuspidal Hilbert vectors. Indeed the normalized functions at fixed \(t\) are finite under the Levi center by the finite Weyl-invariant ring extension, compact-finite and rapidly decreasing with derivatives on the norm-one quotient. Interpolation at \(r+1\) real values gives the assertion for the coefficients. Projection therefore commutes with derived norm-one Levi operators and with differentiation of the polynomial.

Use the symplectic central element with Harish–Chandra polynomial \(Q=\sum_{\iota,i}x_{\iota i}^2\). Put \(Y_\iota=\sum_i x_{\iota i}\), \(Y=\sum_\iota Y_\iota\) and \(Z_\iota=Y_\iota-Y/f_0\). Its normalized Levi image is
\[
 Q=Q_\perp+\frac{Y^2}{3f_0},\qquad
 Q_\perp=\sum_{\iota,i}(x_{\iota i}-Y_\iota/3)^2+
                     \frac13\sum_\iota Z_\iota^2 .
\]
The trace coordinates have no Levi half-sum shift. At a complex place the real scalar generator has complexified components \((I_3,I_3)\), and the differential of the logarithm of the normalized absolute determinant is the sum of the two traces. In each absolute factor \(Y_\iota\) has norm derivative three. Hence all \(Z_\iota\) are tangent to the norm-one group, and \(Y\) acts by \(\partial_t\) on the normalized functions. This gives the coefficient \(1/(3f_0)\) also for fields with complex places.

The first term of \(Q_\perp\) is the sum of the traceless quadratic central operators. The \(Z_\iota\) are norm-one central directions and kill the projection by the trivial central character of \(U\). Thus \(Q_\perp\) acts there by a scalar \(q_U\). Writing \(q_S\) for the exact symplectic scalar, we obtain
\[
 (q_S-q_U)b(t)=\frac1{3f_0}b''(t).
\]
Comparison of the highest coefficients forces \(q_S=q_U\), so \(r\le1\). Iwasawa decomposition and left unipotent invariance now give \(D^2\Phi=0\) on the full group. This works for every individual \(\Phi\). The projections used to prove the bound can vary with \(\Phi\). For the map below one still chooses **one** order \(d\in\{0,1\}\) for the whole variation and then a fixed projection.

### 12.3. An actual local map

For \(\Phi'=D^d\Phi\) define \(C_x(m)=\delta_P(m)^{-1/2}\Phi'(mx)\). Left unipotent invariance gives
\[
 C_{m_0 n_0 x}=\delta_P(m_0)^{1/2}R_M(m_0)C_x .
 \tag{18}
\]
These are cuspidal Hilbert vectors modulo the split center. At a compact argument their compact translates span a finite-dimensional space. Finiteness under the Levi center follows from finiteness of the Levi invariant ring over the symplectic one. Cuspidal rapid decay of the functions and derivatives makes them smooth Hilbert vectors, so orthogonal projection commutes also with derived Levi operators.

Choose compact \(k=(k_v,k^v)\) with \(C_k\ne0\) for surviving data, an orthogonal projection \(\operatorname{pr}_U\) onto a cuspidal summand retaining this value, and an away-place Hilbert vector \(w^v\) whose contraction still retains it. The projection is to a copy of \(U\) by §12.1. Fix these choices on the variation and set
\[
 T_v(\varphi_v,h_v)(s_v)=
   \big\langle\operatorname{pr}_U C_{s_vk^v},w^v\big\rangle_{\mathrm{away}}.
 \tag{19}
\]
In particular the value at \(k_v\) survives. We have made no assumption about evaluation at the identity.

By (18) this takes values in the normalized induction \(I_P^{S(F_v)}(U_v)\). At infinity differentiate \(k_v\exp(tX)=m(t)n(t)k_v(t)\), initially \(m=n=1\). The terms from (18) are the half-modulus derivative, the derived Levi action and the compact derivative in the compact picture. Projection and contraction commute with these. Compact averaging and differentiation of the original pairing are valid by **(K)** and cusp decay. Thus (19) is an actual nonzero
\[
 (\mathfrak g_2,K_G)\text{-invariant},\quad
 (\mathfrak{sp}_6,K_S)\text{-equivariant map}\quad
 \Omega_{7,v}^{K_{\!E}\text{-fin}}\otimes
       (\sigma_v^\vee)^{K_G\text{-fin}}
 \longrightarrow I_P^{S(F_v)}(U_v)^{K_S\text{-fin}}
 \tag{20}
\]
for compatible maximal compact subgroups. At a finite place the same covariance gives a nonzero map from the restriction of the big exceptional theta lift \(\Theta_{7,v}(\sigma_v)\), by diagonal invariance. We have used no normalized self-intertwining operator at the self-associate Siegel exponent.

### 12.4. Finite places and monodromy

Fix finite \(v\), set \(R=R_v\), and put \(\nu=|\cdot|_v\). Every composition factor of the Siegel induction in (19) has ordinary standard parameter \(1+R+R^\vee\). For tempered \(R\) this is [Atobe, Theorem 3.1(4)](https://arxiv.org/pdf/1812.06607#page=9) with residual group \(\mathrm{Sp}_0\).

Otherwise the unitary generic degree-three classification, as in [Xu, Proposition 3.10](https://arxiv.org/pdf/1503.04897#page=24), gives two opposite shifts of the same unitary character and a unitary middle character. Selfduality makes the character on the two shifted lines quadratic or trivial. Determinant one forces the middle character to be trivial. Thus
\[
 R=\chi\nu^s+1+\chi\nu^{-s},\qquad
 \chi^2=1,\quad 0<s<1/2 .
\]
In this case one can rearrange the normalized induction by isomorphisms. Put \(\alpha_0=\chi\nu^{-s}\). In the \(\mathrm{GL}_3\) induction the three characters \(\chi\nu^s,1,\alpha_0\) are pairwise unlinked since \(0<2s<1\). The rank-one isomorphism \(\alpha_0\times 1\simeq 1\times\alpha_0\) on \(\mathrm{GL}_2\), restricted to \(\mathrm{SL}_2=\mathrm{Sp}_2\), gives \(\alpha_0\rtimes1\simeq\alpha_0^{-1}\rtimes1\). Indeed the two normalized characters on the determinant-one torus are \(\alpha_0\) and \(\alpha_0^{-1}\), and the upper Borel times \(\mathrm{SL}_2\) fills \(\mathrm{GL}_2\). Apply this in the last rank-one position, then exchange the adjacent unlinked characters \(1,\chi\nu^s\). Induction in stages gives
\[
 U_v\rtimes 1_{\mathrm{Sp}_0}\simeq
 ((\chi\times\chi)\nu^s)\rtimes
       (1\rtimes 1_{\mathrm{Sp}_0}).
\]
Here the outer twist on \(\mathrm{GL}_2\) is by \(|\det|^s\). Each inner tempered constituent has standard parameter \(1^3\) by Atobe. Grouping the two equal positive exponents gives one positive chamber parameter for \(\mathrm{GL}_2\times\mathrm{Sp}_2\). The full parameter belongs explicitly to Xu's \(\Phi^+_{\mathrm{unit}}(\mathrm{Sp}_6)\). [Xu, Proposition 3.11](https://arxiv.org/pdf/1503.04897#page=24) and [Atobe, Theorem 3.1(5)](https://arxiv.org/pdf/1812.06607#page=10) give irreducibility and the claimed parameter for every resulting standard module.

Take a simple quotient \(\pi_v\) of the nonzero image of (19). It factors through \(S'=\operatorname{im}(S(F_v)\to H_v)\) for \(H_v=\mathrm{PGSp}_6(F_v)\). This is an open normal subgroup with finite quotient \(F_v^\times/F_v^{\times2}\). Frobenius reciprocity gives a nonzero map
\[
 \Theta_{7,v}(\sigma_v)\longrightarrow\operatorname{Ind}_{S'}^{H_v}\pi_v .
\]
Take a simple quotient of the image. By [Gan–Savin, local Howe duality, Theorem 1.2](https://arxiv.org/pdf/2102.00372#page=2) it is the small lift. On restriction the induced target is a finite sum of conjugates of \(\pi_v\). The small lift therefore has actual restriction constituents in that orbit, and conjugation by similitudes preserves the ordinary symplectic parameter. Equivalently, stability under the full group recovers the whole orbit among the constituents.

[Gan–Savin, Main Theorem (iv)(b) and Lemma 2.4(iii)](https://arxiv.org/pdf/2209.07346#page=2) give (16) for the entire local parameter. On the three indicated spaces the operator is
\[
 0\oplus N_R\oplus(-{}^tN_R).
\]
For the adjoint of a Steinberg twist this gives Jordan partition \((3,3,1)\), ranks \(4,2\) for \(N,N^2\). Local generic uniqueness holds as in §3.

### 12.5. Infinity, including the real origin

Under integrality the exponent bound of §3 makes \(U_v\) tempered at infinity. The normalized induction in (20) has infinitesimal character determined by \(1+R_v+R_v^\vee\). On the nonzero map (20), **(K)** supplies the shifted center relation
\[
 (x,y)\longmapsto(x+2y,x+y,y).
\]
Its inverse on the image is integral. We use the whole-module identity of [Loke–Savin, (5)](https://arxiv.org/pdf/1705.07145#page=8). [Harris–Khare–Thorne, Theorem 1.5](https://arxiv.org/pdf/1909.05933#page=7) itself assumes integrable discrete series. The extension in **(K)** uses the polynomial-density argument over the reals and the separate complex Joseph-ideal calculation in the [center comparison, §§4.1–4.3](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/split-g2-all-places.md#L257-L363). We use that comparison also for the central action in §12.2.

At a real place \(\det D_j=\epsilon^{j+1}\). Boundedness, determinant one and integral entries leave just the rows
\[
 \begin{array}{c|c}
 R_v & 1+R_v+R_v^\vee\\ \hline
 D_{2a}+\epsilon,\ a>0 & 2D_{2a}+1+2\epsilon\\
 1^3 & 1^7\\
 1+2\epsilon & 1^3+4\epsilon .
 \end{array}
\]
In the first row the exceptional infinitesimal character lies on the nonzero singular wall. By the [real positive-exponent exclusion, Lemma 7.1](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/split-g2-all-places.md#L634-L706) a generic unitary exceptional representation there is tempered. For the discrete-series Levi step one can also use [Casselman–Shahidi, Proposition 5.3, p. 583](https://www.numdam.org/article/ASENS_1998_4_31_4_561_0.pdf#page=24). In the notation of that wall calculation, the angular integer \(m\), perpendicular positive pairing \(n\) and determinant parity \(e\in\{0,1\}\) satisfy \(n\equiv m\pmod 2\) and \(e\equiv m+1\pmod 2\). Thus \(1-n+e\) is a nonpositive even integer. The isolated determinant line contributes a pole of \(\Gamma_{\mathbf R}(1-n+e)\) in the criterion, contradicting irreducibility of a generic standard module.

The two \(D_{2a}\) summands are forced. Integrality gives \(\phi_{\sigma_v}(-1)=1\), so the image of \(j_{\mathbf R}\) is an involution. Every nontrivial involution in complex \(G_2\) has four negative eigenvalues, as seen on \(\operatorname{diag}(-1,-1,1)\) in the long-root group. The two \(D_{2a}\)'s give two, forcing two more signs.

At zero no real exponent exclusion is necessary. Write the restriction to \(\mathbf C^\times\) as a sum of \(z^{p_i}\bar z^{q_i}\). Infinitesimal character zero gives all \(p_i=0\). Conjugation by \(j_{\mathbf R}\) exchanges the exponents, hence all \(q_i=0\). By faithfulness the parameter is trivial on \(\mathbf C^\times\). Its value on \(j_{\mathbf R}\) is either identity or a nontrivial involution. This leaves **both** bottom rows.

The trivial toral datum gives a spherical representation, with singleton packet by connected centralizer and [Shelstad, Corollary 11.1(ii)](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf#page=38). The nontrivial toral sign has no fixed vectors under \(K_G\) by compact Frobenius reciprocity and exactness of compact invariants. The distinction on the symplectic side is equally precise. For \(R_v=1^3\), induction in stages makes the target of (20) the normalized spherical principal series of \(\mathrm{Sp}_6(\mathbf R)\) at zero, irreducible by [Kostant, Theorem 1, pp. 629–630](https://doi.org/10.1090/S0002-9904-1969-12235-4), also recorded by [Barbasch, p. 21, Lemma (2)](https://pi.math.cornell.edu/~barbasch/nsph.pdf#page=21). Thus the nonzero image contains its spherical vector. For \(R_v=1+2\epsilon\), induction in stages has signs \((1,\epsilon,\epsilon)\) and no \(K_S\)-fixed vector by compact Frobenius, independent of reducibility. Compare the two signed constituents in [Barbasch–Ciubotaru–Pantano, §§2.5–2.6, (2.6.10)](https://arxiv.org/pdf/0804.1937#page=20).

It remains to connect the two tests. Restrict the real minimal module to a surviving connected summand, pulling back to the simply connected group used by Loke–Savin. Use the split minimal module of [Tamori, Theorem 4.1 and Table 4](https://arxiv.org/pdf/1808.06213#page=9). For its common spherical generator \(v_0\) the compact-finite cyclicity identities of [Loke–Savin, Propositions 4.3 and 4.7](https://arxiv.org/pdf/1705.07145#page=8) are
\[
 \Omega_{7,v}^{K_S}=U(\mathfrak g_2)v_0,\qquad
 \Omega_{7,v}^{K_G}=U(\mathfrak{sp}_6)v_0 .
\]
Here \(K_S\) is for the symplectic pullback, and \(U(\mathfrak g)\) denotes the enveloping algebra.

If \(0\ne h\in(\sigma_v^\vee)^{K_G}\), cyclicity of \(h\) and diagonal invariance imply \(T_v(-,h)\ne0\). Average its first argument over \(K_G\). The second identity and symplectic equivariance force \(T_v(v_0,h)\ne0\), a \(K_S\)-fixed vector. Conversely if the image contains a nonzero \(K_S\)-fixed vector, average a preimage in its first slot. By the first identity move the \(\mathfrak g_2\) operators to the second slot using invariance. Some \(T_v(v_0,h')\) is nonzero. Averaging \(h'\) over \(K_G\) preserves that value. This proves both implications and selects the correct row even at zero.

At a complex place write the parameter \(z^\lambda\bar z^\mu\). The two center identities give separate Weyl orbits with \(W\mu=-W\lambda\) by boundedness on the GL side. Indeed a signed unordered triple of standard weights summing to zero determines the exceptional orbit. Any changed subset of signs must sum to zero, hence changes only a permutation, zero entries or an overall sign. To align the orbits apply [the simultaneous-orbit lemma, §7.2](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/split-g2-all-places.md#L749-L826). Briefly, for a coroot the two integral pairings cannot have the same strict sign. Otherwise simultaneous Weyl movement to a simple root with positive entries \(p,q\) gives a rank-one normalized series with a proper finite-dimensional quotient of type \(\operatorname{Sym}^{p-1}\otimes\overline{\operatorname{Sym}^{q-1}}\). Exact induction and Weyl invariance of composition factors contradict generic standard-module irreducibility. Make \(\lambda\) dominant, then \(\mu\) antidominant on its zero subsystem by the stabilizer. The sign condition makes \(\mu\) antidominant everywhere, giving \(\mu=-\lambda\). At \((0,0)\) both parameters are immediately trivial.

This proves (16) everywhere by Griess. Generic uniqueness follows as in §3.

#### Separate existence input and the split relative sign

For existence use **(T)**. By [Takanashi v5, Proposition 17.3, Definition 17.4 and Theorem 17.5](https://arxiv.org/pdf/2609.19439v5#page=29), take the extension of the globally selfdual \(U\) to \(\mathrm{PGL}_3\rtimes\langle\iota\rangle\) preserving the Whittaker functional at every place. The all-positive signs satisfy the global product condition. The theta space in split \(E_6\) is cuspidal and has a nonzero generic projection. [Savin–Woodbury, Theorem 1.1 and §4.2.2](https://arxiv.org/pdf/1301.4542#page=12) give its good classes via the long-root \(\mathrm{SL}_3\). The standard restriction is \(1+\mathrm{Std}_3+\mathrm{Std}_3^\vee\). This gives \(\Lambda\) and completes the existence assertion.

We specify the relative sign in using that preprint, following the [long-root paper, §1.2](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/split-g2-long-root-a2.md#L87-L161). In the **split** coordinates of [Takanashi, §21.2, pp. 38–39](https://arxiv.org/pdf/2609.19439v5#page=38), write \(x_0=E_{12}-E_{23}\), \(x_0^\#=-E_{13}\), \(Y_n=x_0+nx_0^\#\), and \(\lambda(u)=u_{12}+u_{23}\) for upper unipotent \(u\). Then \(u^{-1}Y_nu=Y_{n-\lambda(u)}\). The short-root coordinate \(n(t)\) sends the middle entry of \(X=(1,x_0,x_0^\#,0)\) to \(Y_{-t}\), so \(n(\lambda(u))u\) fixes \(X\). Hence \(B_\varphi(h,t)=L_X(n(t)h\varphi)\) satisfies \(B_\varphi(uh,t+\lambda(u))=B_\varphi(h,t)\). If \(W^+(uh)=\psi(\lambda(u))W^+(h)\), the matching kernel is
\[
 K_\varphi(h)=\int_{\mathbf A}\psi(-t) B_\varphi(h,t)\,dt,\qquad
 K_\varphi(uh)=\psi(-\lambda(u))K_\varphi(h).
\]
Thus \(W^+K_\varphi\) descends to the unipotent quotient. In these coordinates the sign in the displayed kernel on p. 39 must be reversed relative to the Whittaker character on p. 38. The requisite simple-root character on split \(G\) is available by torus conjugation. This clarification leaves the split generic-extension theorem as a named input, independent of the comparison for arbitrary \(\sigma\). \(\square\)

### 12.6. Arithmetic scope of the fixed-line calculation

For a geometric semisimple discrete standard representation with a fixed vector, §2 gives \(1+W+W^\vee\) with \(W\) irreducible of determinant one. Its **(GL)** partner \(U\) is cuspidal on \(\mathrm{PGL}_3\). In the selfdual case apply Proposition D. Conversely \(U\) gives such a \(W\), and the long-root inclusion of its determinant-one representation gives the geometric exceptional parameter. The ambiguity \(W\leftrightarrow W^\vee\) is realized by the exceptional normalizer. The same reasoning for \(W\not\simeq W^\vee\) uses the [long-root paper, Theorems 1–2](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/split-g2-long-root-a2.md#L314-L343). The arithmetic argument requires no prior choice of a geometric degree-two lift.

## 13. What the support table establishes

All discrete standard support cases in the generic integral locus are covered, conditional on **(GL)** in §1 and the named classical inputs of the relevant row. Here *discrete* on the arithmetic side means a semisimple geometric standard representation with finite exceptional centralizer. On the automorphic side we take only globally generic cuspidal isomorphism classes with the stated \(L\)-algebraic integral weak GL supports, in the indicated weight range.

| Arithmetic support | Required existence input | Comparison for any globally generic cusp of that weak family |
|---|---|---|
| Absolutely irreducible seven-space | [Irreducible paper, Theorem 1](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/split-g2-all-places.md#L51-L86), including its Hundley–Liu descent and arithmetic hypotheses | The same paper under **(K)** and **(A)** |
| Fixed vector, \(1+U+U^\vee\) | **(T)** | [Nonselfdual long-root theorem](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/research/reductive-reciprocity/split-g2-long-root-a2.md#L326-L343) or Proposition D under **(K)** and **(A)** |
| Irreducible \(3+4\) | **(X)** and **(GJ)**, with §11.5 for reconstruction | Theorem C under **(K)** and **(A)** |
| No fixed vector, at least one nontrivial line | **(U)** and **(E)**, with bounded good data in §8 and the sign calculation of §9.1 | Theorem B under **(K)** and **(A)** |

In the table the arithmetic assertions require **(GL)** on the indicated objects. The finite comparison retains the full Deligne group. The assertions at infinity and global generic uniqueness use integrality. The inverse automorphic domains are the actual stated GL supports, including their signs and determinant conditions. For fixed-line data we use determinant-one cuspidal three-blocks up to duality. In particular we have not assumed that every globally generic automorphic representation has an algebraic weak standard transfer. The separate ordered Theorem A records a shorter input for some of the quadratic-line rows. Theorem C does not extend Ginzburg's ordered integral to arbitrary multipliers. It uses a different descent and leaves **(GJ)** explicit.

No step identifies a preferred copy in a cuspidal multiplicity space or constructs all enhancements. In particular [Takanashi, Theorem 33.1](https://arxiv.org/pdf/2609.19439v5#page=80) concerns a stronger packet assertion with a [separate twisted weighted fundamental lemma hypothesis](https://arxiv.org/pdf/2609.19439v5#page=2). Generic uniqueness here neither proves that assertion nor implies global Whittaker occurrence for each locally generic packet member.
