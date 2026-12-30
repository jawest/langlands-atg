# PGU₄: exact generic multiplicity, full local companion shadows, and a local nonacceptability example

*Continuation of the [weak oriented theorem](even-projective-unitary-pgu4.md). The global statement is conditional on the named GL and ordinary endoscopic results. The local finite counterexample is elementary and independent of gln.*

## 1. Exactly one globally generic actual representation for each oriented weak parameter

Keep the hyperbolic CM setup and the absolute irreducibility hypotheses on \(R\) and \(\Lambda^2R\) of the weak theorem. Fix a single global Whittaker datum on \(H=\mathrm{PGU}(2,2)\) and its pullback to \(U\). Under the same inputs the correspondence of that theorem is in fact a bijection with **individual globally generic cuspidal isomorphism classes for that datum**, and each occurs in the full cuspidal spectrum with multiplicity one. Thus for each underlying standard \(R\) there are precisely two such classes, each with its own oriented companion. This still does not assert an enhanced local packet theorem.

Here is the exact component argument. Let \(G=H(\mathbf A_F)\), \(U^0\) be the unitary image, \(N=H(F)U^0\) (open normal of index two), and \(V\) the cuspidal Hilbert space on \(H(F)\backslash N\). Its restriction as a \(U^0\)-module is exactly the trivial-scalar-centre unitary cusp space by the Hasse norm intersection. The full cusp representation is \(\operatorname{Ind}_N^G V\), as in [the component calculation](even-projective-unitary-orientation.md#3-exactly-two-adelic-components-on-the-hyperbolic-locus).

Let \(\sigma\) be the unique fixed-datum globally generic unitary cuspidal member with stable base change \(R\). It occurs with full cuspidal multiplicity one by the generic discrete unitary classification used in [the unitary theorem](pure-inner-unitary.md), in particular [Mok, Theorem 2.5.2 and Remark 2.5.3](https://arxiv.org/pdf/1206.0882#page=35). Conjugation by \(N\) maps \(U^0\) to itself and acts on \(V\), so its conjugates of the \(\sigma\)-space each have multiplicity one. Let \(M\) be their closed Hilbert sum, with one summand for each inequivalent conjugate type. It is an irreducible \(N\)-module: the \(U^0\)-summands are inequivalent and multiplicity-one, so an invariant orthogonal projection is scalar, either zero or one, on each; \(N\)-transitivity forces these scalars equal. Moreover \(M\) has multiplicity one in \(V\), since two copies would give two copies of \(\sigma\) on restriction to \(U^0\).

If an actual globally generic \(H\)-representation \(\pi\) has the given standard base change, restrict a cusp vector with nonzero Whittaker coefficient at identity to the identity component. The unipotent integral is unchanged. Its unitary cuspidal spectral decomposition contains a fixed-datum globally generic component with that standard base change. To make the spectral step explicit, take the vector in a fixed finite level, finite set of archimedean types and infinitesimal character, in which the cuspidal expansion is a finite sum; the corresponding unitary integral is linear. The nonzero component is \(\sigma\) by unitary uniqueness; its parameter is \(R\) by the unramified central-map comparison and GL uniqueness. Hence evaluation on the identity component, an \(N\)-intertwiner from the embedded \(\pi\) to \(V\), has nonzero projection to \(M\). This uses global genericity, not merely that every local component has a Whittaker model.

The global quadratic multiplier character \(\chi_H\) of \(G/N\) studied in [the weak theorem, §3](even-projective-unitary-pgu4.md#3-identify-the-companion-and-select-the-orientation) twists the GL₆ companion by \(\delta\). These companions are distinct because their restriction to \(\Gamma_E\) is irreducible. Thus \(\pi\not\simeq\pi\otimes\chi_H\). By index-two Clifford theory \(\pi|_N\) is irreducible (a noninvariant two-component induction would be a \(\chi_H\)-self-twist), and the nonzero intertwiner to \(M\) identifies it with \(M\). Consequently \(M\) is \(G\)-invariant, and there are exactly two extensions to \(G\), \(\pi\) and \(\pi\otimes\chi_H\), distinguished by the companions. They are both globally generic and cuspidal by the weak theorem and the character twist. Any other actual globally generic \(\pi'\) with the given base change has the same \(N\)-restriction by the same argument and is one of these extensions. Finally open finite-index induction and Frobenius reciprocity give their full embedded multiplicities
\[
 \dim\mathrm{Hom}_{G}(\pi,\operatorname{Ind}_{N}^{G}V)
 =\dim\mathrm{Hom}_{N}(M,V)=1 .
\]
This counts all copies of these generic isomorphism classes, including any hypothetical copy without a nonzero global Whittaker coefficient. It does not count unrelated nongeneric members sharing the standard base change.

## 2. Strong comparison of the two companion shadows

Under the full GL finite-place WD input, not only the weak companions but their full finite parameters compare. For the unitary pullback this is the stable base-change statement in the unitary theorem. For the rank-six orthogonal pullback, factor the central map through
\[
 \mathrm{GSpin}_6^\delta\longrightarrow\mathrm{SO}_6^\delta\longrightarrow H .
\]
The scalar centre acts trivially on the pullback; equivalently one can pull back directly to SO₆. Its nonzero Whittaker coefficient and cuspidality are preserved, and the global standard GL₆ partner is the one already constructed in the weak theorem by cofinite comparison. The **rank-three square-multiplier SO input** is recorded precisely in [the GSpin₆ square proof, §2](even-gspin-square.md#2-the-rank-three-and-rank-four-orthogonal-input): Jiang–Liu's generic partition bound excludes nongeneric Arthur blocks, and Atobe–Gan localization applies to the underlying quasi-split SO parameter. This avoids extending the range of the nonsplit CPSS converse theorem; the weak GL₆ companion is independently known. By [Atobe–Gan §6.5](https://arxiv.org/pdf/1602.01297#page=36), the ordinary local SO packet has defining parameter equal to the GL₆ parameter, including monodromy. Use the same global standard-extension sign as in the weak theorem.

Consequently at each finite place the U₄ and SO₆ shadows of the chosen actual generic \(H\)-representation match the full two corresponding arithmetic WD representations, including \(N\), with the stated strong GL and tensor comparison. In contrast to claiming an all-ramified GSpin or PGU LLC, this uses only the two known pullback group classifications. The global Galois section gives a common parameter whose projections realize both matches. Whether one can recover that section's local connected conjugacy class *from these shadows alone* is a separate algebraic question; it has a negative answer without further hypotheses.

For example, at a nonsplit finite place, if the local restricted four-dimensional WD representation (in Weil times Deligne SL₂ notation) is irreducible and its exterior square is irreducible, the two candidate orientations remain distinguishable by Schur's lemma. There is also a useful nonzero-monodromy condition: if the restricted parameter is irreducible of the form \(\tau\boxtimes S_d\), \(d>1\), then \(d=2\) or \(4\). In the first case its exterior square is \(\det\tau\boxtimes S_3 \oplus \mathrm{Sym}^2\tau\boxtimes S_1\); in the second it is \(\tau^2\boxtimes(S_5\oplus S_1)\). The highest-length summand is irreducible and occurs once, hence stable under the outer coset. An intertwiner from the extended exterior representation to its quadratic twist would be scalar on that summand and anticommute with the coset action, which is impossible. In either situation the two companion shadows distinguish the local orientations on the underlying GL unitary parameter. This reasoning retains the Deligne factor and does not amount to a general all-ramified local packet classification.

## 3. A local collision invisible to every ordinary companion

**Proposition.** For hyperbolic PGU₄ over \(k=\mathbf Q_2\) with its unramified quadratic splitting field \(e/k\), there are two finite-image, nonconjugate \(\mathrm{SL}_4\)-valued L-parameters, inducing the same fixed quadratic projection, which are conjugate in the connected dual group **at each group element separately**. They agree after projection to the unitary L-group and have isomorphic images under every ordinary finite-dimensional representation of the finite-action PGU₄ L-group \(SL_4\rtimes C_2\). The example has \(N=0\); it is a local recognition counterexample, not a claim of a global automorphic counterexample in the locus of §1.

### Finite group and the two sections

Use the group \(G_0=(C_2\times C_2)\rtimes C_4\) generated by \(a,b,s\) with commuting involutions \(a,b\), \(s^4=1\), and \(s\) exchanging \(a,b\). Write \(d=s^2\). The index-two subgroup \(K=\langle a,b,d\rangle\simeq C_2^3\) is the restricted Weil group quotient. The fixed quadratic quotient sends \(s\) to \(c\).

Define diagonal determinant-one matrices
\[
 R(a)=\operatorname{diag}(-1,1,-1,1),\quad
 R(b)=\operatorname{diag}(1,-1,1,-1),\quad
 R(d)=D=\operatorname{diag}(1,1,-1,-1).
\]
These give four distinct characters of \(K\), paired in positions \(1,2\) and \(3,4\) by exchanging \(a,b\). Let \(J\) be the skew pinned matrix of the weak theorem. Put
\[
 M=\operatorname{diag}\left(i\begin{pmatrix}0&1\\-1&0\end{pmatrix},
                              \begin{pmatrix}0&1\\1&0\end{pmatrix}\right),
 \qquad B=MJ^{-1}.
\]
Both \(M\) and \(B\) have determinant \(1\). Since \(B\theta(B)=-MM^{-t}=D\) and \(B\theta(R(h))B^{-1}=R(shs^{-1})\) for \(h\in K\), sending \(s\) to \((B,c)\) and \(h\in K\) to \((R(h),1)\) defines a section \(\phi\). The other parameter \(\phi'\) is its twisted conjugate by a scalar matrix \(zI_4\), \(z^2=i\), \(\det(zI_4)=-1\). It agrees on \(K\) and multiplies the connected outer coordinate by \(iI_4\). These are GL-conjugate in the unitary L-group.

They are not SL-conjugate as sections: any intertwiner of \(\phi\) with itself is diagonal since \(K\) has four distinct characters. To centralize \(s\) it must satisfy \(AMA^t=M\), which forces the product of the two entries in each of the displayed pairs to be \(1\). In particular its determinant is \(1\). Composing a hypothetical determinant-one simultaneous intertwiner from \(\phi\) to \(\phi'\) with the inverse of the determinant-minus-one scalar conjugation contradicts this criterion.

### Elementwise connected conjugacy, not just exterior-square equality

For every outer group element \(s h\), \(h=a^u b^v d^w\), the square in \(G_0\) is \(d(ab)^{u+v}\). Thus its matrix cosquare in the sense of [the weak theorem, §4](even-projective-unitary-pgu4.md#4-why-equality-of-both-companions-identifies-the-connected-unramified-class) is \(D\) or \(-D\). Both have a two-dimensional \(-1\)-eigenspace, on which the corresponding twisted bilinear form is nondegenerate symmetric. A reflection in this block stabilizes that element and has determinant \(-1\). Composing it with the determinant-minus-one scalar conjugation gives an elementwise determinant-one intertwiner. On \(K\) the parameters coincide. Therefore every ordinary finite-dimensional L-group representation has equal characters on \(\phi,\phi'\). Since the images factor through the same finite group and coefficients have characteristic zero, equality of characters implies isomorphism of the two ordinary representations, not merely equality of their traces on a selected set of Frobenius elements. In particular the six-dimensional companion is its own quadratic twist here.

The companion failure is stronger than a repeated-exterior-block warning: **adding any number of ordinary linear companions cannot cure this local ambiguity**. A comparison retaining relations between several group elements, or genuine packet/enhancement information, is needed.

The exact signed monomial matrix check [check_pgu4_local_collision.js](check_pgu4_local_collision.js) verifies the group relations, all 256 multiplication pairs for the exterior representation, all eight outer squares and zero exterior characters. The proof of elementwise conjugacy above is algebraic, not dependent on finite numerical testing.

### Realize the finite group by a local Galois extension

Let \(e=\mathbf Q_2(\alpha)\) where \(\alpha^2+\alpha+1=0\); this is the unramified quadratic extension. For its involution \(c\), put \(x=1+2\alpha,\ c(x)=1+2\alpha^2\). Their product is \(3\). The quadratic extension \(\mathbf Q_2(\sqrt3)/\mathbf Q_2\) is ramified (its quadratic discriminant has positive 2-adic valuation), so \(e(\sqrt3)/e\) is ramified and in particular \(3\) is not a square in \(e\). The square classes of \(x,c(x)\) are distinct and nontrivial: they are exchanged by \(c\), and if equal or both trivial their product would be a square. Neither is the unramified quadratic class, because that class is invariant under \(c\). Their product is ramified as just checked. Hence all three nontrivial quadratic subextensions of \(L_0=e(\sqrt{x},\sqrt{c(x)})/e\) are ramified; \(L_0/e\) is totally ramified. Over \(\mathbf Q_2\) the group is \(C_2^2\rtimes C_2\) with the outer involution exchanging the two square roots (an order-two lift is obtained directly by swapping them and acting by \(c\) on \(e\)).

Let \(L_1/k\) be the unramified quartic extension. Its intersection with \(L_0\) is precisely \(e\), so the compositum has Galois group
\[
 (C_2^2\rtimes C_2)\times_{C_2} C_4
 \simeq C_2^2\rtimes C_4=G_0 .
\]
The generator of the outer \(C_4\) acts by the exchange, its square is \(d\), and the index-two quotient is the prescribed \(e/k\). The local Weil group surjects onto this finite Galois group. Inflating the two sections now proves the arithmetic local assertion.

No finite-image global parameter satisfying the absolute irreducibility assumptions of §1 is needed for this local obstruction. At good unramified primes of a global section the square-and-Pfaffian criterion of the weak theorem still works: there is only one relevant outer generator and connected conjugacy of that generator is the correct good Satake notion. The collision concerns simultaneous full local parameter conjugacy.

For a positive joint recognition criterion on the toral restriction locus, see the [joint Pfaffian theorem](even-projective-unitary-joint-pfaffian.md), which separates these two sections with the test `A=I+R(a)`.
