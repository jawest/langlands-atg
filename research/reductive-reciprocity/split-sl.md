# Split SLₙ and geometric projective parameters admitting linear lifts

Let \(F\) be a number field, \(n\ge2\), and fix
\(\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C\).
Write \(q:\mathrm{GL}_n\to\mathrm{PGL}_n\) for the central quotient. The dual group of split \(\mathrm{SL}_n\) is \(\mathrm{PGL}_n\).

Assume classical GL reciprocity in ranks \(n\) and one, with geometric Frobenius, normalized Satake parameters, \(L\)-algebraicity, and uniqueness in both directions. These are the inputs modeled by the [pinned GL statement, lines 13–52](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Statement.lean#L13-L52).

A geometric linear representation is continuous, finitely ramified and de Rham above \(\ell\).

## Theorem

There are natural bijections between the following three sets.

1. \(\mathrm{PGL}_n(\overline{\mathbf Q}_\ell)\)-conjugacy classes of homomorphisms
   \[
   \bar r:G_F\longrightarrow\mathrm{PGL}_n(\overline{\mathbf Q}_\ell)
   \]
   admitting an absolutely irreducible geometric linear lift.

2. \(L\)-algebraic cuspidal automorphic representations \(\Pi\) of \(\mathrm{GL}_n(\mathbf A_F)\), modulo twists by algebraic Hecke characters through the determinant.

3. Embedded subspaces
   \[
   \mathcal R(\Pi)=
   \{f|_{\mathrm{SL}_n(\mathbf A_F)}:f\in\Pi^\infty\}
   \ \subset\
   \mathcal A^\infty_{\mathrm{cusp}}
   (\mathrm{SL}_n(F)\backslash\mathrm{SL}_n(\mathbf A_F))
   \]
   arising from the cuspidal lifts in (2). Here one may first unitarize \(\Pi\) by a real norm twist, which leaves the restriction unchanged.

Each such space is nonzero and multiplicity-free internally. Its irreducible submodules form one orbit under conjugation by \(\operatorname{diag}(F^\times,1,\ldots,1)\). For each fixed nondegenerate automorphic Whittaker character of the standard maximal unipotent, precisely one member of that embedded packet admits the corresponding global Whittaker model.

Equivalently one may retain the global GL twist class as a mark on the packet of abstract restriction constituents.

### Proof

**Linear lifts.** Suppose \(q r_1\) and \(q r_2\) are conjugate. Lift a projective conjugating matrix to \(A\in\mathrm{GL}_n(\overline{\mathbf Q}_\ell)\). There is a unique scalar \(\chi(g)\) satisfying
\[
r_2(g)=\chi(g)A r_1(g)A^{-1}.
\]
The homomorphism identities imply that \(\chi\) is a character. It is continuous and unramified wherever both lifts are unramified. The line spanned by \(A\) in \(\operatorname{Hom}(r_1,r_2)\) realizes \(\chi\). Stability of de Rham representations under duals, tensor products and subrepresentations proves that \(\chi\) is geometric. Conversely every geometric character twist preserves the projectivization.

Rank-one reciprocity identifies geometric characters with algebraic Hecke characters. At good places the matching identity for \(r\otimes\chi\) is obtained by multiplying all Satake roots by the rank-one parameter of \(\chi\). GL uniqueness therefore proves compatibility with twisting. This establishes the first bijection using only the stated weak GL inputs.

**Automorphic restriction.** Twisting a cusp form by \(\chi\circ\det\) leaves its restriction unchanged. Restriction preserves cuspidality because the corresponding proper parabolic unipotent radicals agree. It is nonzero on the representation, since a right translate of any nonzero cusp form is nonzero at the identity.

The converse requires the embedded restriction theorem. [Anandavardhanan–Matringe, published §5A, Notation 5.1 and following paragraph](https://msp.org/ant/2023/17-1/ant-v17-n1-p.pdf#page=60), citing Hiraga–Saito Chapter 4, state that two such restriction images are either in direct sum or equal, and equality holds exactly for an automorphic character twist. Apply this to the unitary normalizations, then undo the norm twists. If two \(L\)-algebraic cusps differ by a Hecke character, that character is algebraic. Indeed, at every embedding the twist translates the integral multiset of exponents by a common scalar, and integrality of both multisets forces that scalar to be integral.

This proves the second bijection. Internal multiplicity one, rational transitivity and fixed-character Whittaker uniqueness follow from [Anandavardhanan–Matringe, Corollary 5.5](https://msp.org/ant/2023/17-1/ant-v17-n1-p.pdf#page=62), taking their cuspidal case \(d=1\). \(\square\)

## Local comparison

At almost every finite place, the projective conjugacy class of \(\iota\bar r(\operatorname{Frob}_v)\) equals the image under \(q\) of the normalized GL Satake class.

Assume additionally full finite-place GL compatibility after Frobenius semisimplification, including the potentially semistable comparison above \(\ell\). For a lift \(r\), write
\[
\iota\operatorname{WD}_v(r)^{F\text{-ss}}=(R_v,N_v).
\]
Every member of the embedded packet has local parameter
\[
\big(qR_v,dq(N_v)\big)
\]
up to \(\mathrm{PGL}_n(\mathbf C)\)-conjugacy at every finite place.

Indeed local GL correspondence followed by restriction gives precisely this projective packet. See [Aubert–Baum–Plymen–Solleveld §3 and Theorems 3.3–3.4](https://www.math.ru.nl/~solleveld/innerFormsSLn.pdf#page=11). A change of lift multiplies \(R_v\) by a local character and leaves \(N_v\) unchanged. The simultaneous GL intertwiner for the Weil action and monodromy therefore descends to the projective quotient. The [pinned WD definitions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L25-L32) and [compatibility clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L101) record the simultaneous comparison.

Conversely, two linear WD lifts of the same projective WD class differ, after conjugation, by a character of the Weil group. Their monodromy operators differ by a scalar matrix before imposing nilpotence. Both have trace zero, so that scalar vanishes.

**Finite sets of prescribed constituents.** Every choice of local packet members at any finite set of places can be realized by some member of \(\mathcal R(\Pi)\), leaving the other components free. Start with one occurring member. Local transitivity under \(\mathrm{GL}_n(F_v)\) follows from [Labesse–Schwermer, Proposition 4.1.3](https://arxiv.org/pdf/1812.03033#page=8). The conjugation action on local isomorphism classes factors through \(F_v^\times/F_v^{\times n}\), since scalar and special-linear conjugations act trivially. The power subgroup is open. Weak approximation supplies one rational determinant realizing the chosen local cosets. Rational transitivity in the embedded packet gives the required representation.

An arbitrary restricted tensor product of local choices need not be automorphic. [Labesse–Schwermer, Remarks 5.3.5](https://arxiv.org/pdf/1812.03033#page=13) explicitly records this failure.

## Why the global twist class matters

Consider the order-27 Heisenberg group
\[
H=\{(a,b,c):a,b,c\in\mathbf F_3\},\qquad
(a,b,c)(d,e,f)=(a+d,b+e,c+f+ae).
\]
Fix a primitive cube root \(\zeta\). On a basis indexed by \(j\in\mathbf F_3\), define
\[
\rho_t(a,b,c)e_j=\zeta^{t(c+aj)}e_{j+b},
\qquad t=1,2.
\]
The displayed multiplication verifies the representation identity. Distinct diagonal eigenlines and their cyclic permutation prove irreducibility.

By [Kim–König, Theorem 5.1](https://arxiv.org/pdf/1911.08742#page=13), there is a tamely ramified \(H\)-extension of \(\mathbf Q\) with every decomposition group cyclic. Inflate both representations to \(G_{\mathbf Q}\). They are geometric and have determinant one.

For a generator of a noncentral cyclic subgroup, both matrices have eigenvalues \(1,\zeta,\zeta^2\). This follows directly from the formula when \(b=0\), and from the order-three weighted cyclic permutation when \(b\ne0\). A central generator acts by a scalar. The projective restrictions are consequently conjugate at every place, with zero monodromy.

Globally, the two parameters are inequivalent. For \(x=(1,0,0)\), \(y=(0,1,0)\),
\[
[\rho_t(x),\rho_t(y)]=\zeta^t I.
\]
This scalar commutator is unchanged by simultaneously conjugating the two matrices or modifying their scalar lifts. Its two values differ.

This is the rank-three instance of the Blasius construction discussed in [Anandavardhanan–Matringe §9B, Proposition 9.5](https://msp.org/ant/2023/17-1/ant-v17-n1-p.pdf#page=77). Their automorphic examples give distinct embedded packets containing isomorphic copies of the same abstract SL representation. Thus forgetting both the global twist class and the embedding loses information even for finite-image parameters.

## Two independent lifting obstructions

A geometric GL lift \(r\) can be normalized to determinant one exactly when \((\det r)^{-1}\) has a geometric \(n\)-th root. For example, the standard two-dimensional representation of the splitting field of \(X^3-2\) has determinant the sign character. Complex conjugation is a transposition. A character evaluated on that involution has square one, so no character can square to this determinant. The associated projective parameter belongs to the theorem.

Even geometric GL liftability itself is a substantive restriction. [Patrikis, Corollary 5.10](https://arxiv.org/pdf/1306.1242#page=17) constructs geometric projective representations associated with regular mixed-parity automorphic data over totally real fields that admit no geometric GL lift.

## Scope and inputs

The global deduction uses basic GL reciprocity with rank-one compatibility and the published embedded restriction theorem. It requires neither generalized Ramanujan nor a conjectural multiplicity-one theorem for the full SL cuspidal spectrum. Full WD compatibility is an additional GL input for the local upgrade.

No assertion is made that every geometric projective parameter lifts, that a local parameter selects an individual constituent, or that distinct embedded packets have disjoint abstract isomorphism types.

This is a conditional paper proof, not an end-to-end Lean formalization.
