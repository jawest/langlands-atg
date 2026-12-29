# Conditional generic reciprocity for quasi-split even special orthogonal groups

## 1. The group, discriminant and normalization

Let \(F\) be a number field and \(n\geq4\). Let \(E\) be a quadratic étale \(F\)-algebra, and write \(\chi=\chi_{E/F}\) for its associated quadratic character, trivial when \(E=F\times F\). We use the same symbol for its Galois and Hecke realizations under class field theory.

Fix \(c\in F^\times\) and put
\[
V=\mathbb H^{n-1}\perp(E,cN_{E/F}),\qquad
G=\operatorname{SO}(V).
\]
The signed discriminant convention is
\[
\operatorname{disc}(V)=(-1)^n\det V\pmod{F^{\times2}}.
\]

Fix a nontrivial additive character of \(F\backslash\mathbf A_F\) and the associated standard global descent Whittaker datum \(\mathfrak w=(U,\mu_c)\), with compatible local transfer normalizations. Let \(\epsilon\) act by conjugation on \(E\) and trivially on the hyperbolic summands. Then
\[
\epsilon\in\operatorname O(V)(F),\qquad
\epsilon^2=1,\qquad\det\epsilon=-1,
\]
and \(\epsilon\) preserves \(\mathfrak w\). Write \(\theta=\operatorname{Ad}(\epsilon)\).

See [Atobe–Gan, §§2.1–2.2](https://arxiv.org/pdf/1602.01297#page=4) for these choices and [§6.1](https://arxiv.org/pdf/1602.01297#page=32) for the rational global involution.

Let \(h\) interchange the middle two coordinates in the antidiagonal model of the dual orthogonal group. Define \(e(\gamma)\in\mathbf Z/2\) by \((-1)^{e(\gamma)}=\chi(\gamma)\). The arithmetic \(L\)-group has the description
\[
{}^LG=\operatorname{SO}_{2n}\rtimes\Gamma_F,\qquad
\gamma(g)=h^{e(\gamma)}gh^{-e(\gamma)}.
\]
Fix the standard embedding
\[
\xi(g,\gamma)=(gh^{e(\gamma)},\gamma)
\in\operatorname{GL}_{2n}\times\Gamma_F.
\]

The discriminant switch is as follows.

| | Split | Quasi-split nonsplit |
|---|---|---|
| Quadratic algebra | \(F\times F\) | Quadratic field \(E\) |
| Dual action | Trivial | Through \(\operatorname{Ad}(h)\) |
| Standard determinant | \(1\) | \(\chi_{E/F}\) |
| Total GL central character | \(1\) | \(\chi_{E/F}\) |
| Constituent pole | \(\operatorname{Sym}^2\) | \(\operatorname{Sym}^2\) |

The standard embedding uses the positive middle swap of [Atobe–Gan, §3.2](https://arxiv.org/pdf/1602.01297#page=8). Replacing \(h\) by \(-h\) gives the same dual action but changes the standard representation of a fixed section by the twist \(\chi\). The standard extension is therefore part of the normalization.

In rank four the statement concerns the split and quadratic quasi-split forms of \(D_4\) with the vector node fixed. Trialitarian forms and order-three triality are outside the statement.

## 2. Arithmetic hypotheses and theorem

Fix \(\ell\) and an isomorphism \(\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C\). Use geometric Frobenius throughout.

Assume the conventional interpretation of the [pinned GL reciprocity package at `9924a35`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451), with the following inputs.

1. Geometric semisimple Galois representations correspond uniquely to \(L\)-algebraic isobaric GL representations. Irreducibility corresponds to cuspidality. The correspondence respects direct sums, duality and rank-one reciprocity.
2. The unitary symmetric-square isobaric lifts and their Galois sign comparison hold as specified in §3.
3. The relevant unitary cuspidal GL constituents are tempered at every place. Under the classical interpretation of the full pin, this is an input from [`Results.words`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L111-L120), whose [first conjunct](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22784-L22786) gives both finite and archimedean temperedness. Weak GL reciprocity alone does not supply it.
4. For the strong finite-place conclusion, assume full Frobenius-semisimple GL Weil–Deligne compatibility at every finite place, including potentially semistable comparison at places above \(\ell\).

Here geometric means continuous, unramified outside a finite set and de Rham above \(\ell\).

Use the classical generic transfer and descent results, Arthur's quasi-split classification and multiplicity formula, and the local generic-packet results cited below.

### Theorem

Let \(\mathcal R^\chi_{2n}\) consist of continuous arithmetic \(L\)-group sections
\[
\rho:\Gamma_F\longrightarrow{}^LG(\overline{\mathbf Q}_\ell)
\]
whose standard representations are geometric and decompose as
\[
R=\operatorname{Std}_{\xi}\rho=\bigoplus_{i=1}^k r_i,
\]
with pairwise nonisomorphic absolutely irreducible orthogonal constituents satisfying
\[
\sum_i\dim r_i=2n,\qquad
\prod_i\det r_i=\chi.
\]

Let \(\mathcal A^\chi_{2n}(\mathfrak w)\) consist of isomorphism classes of irreducible cuspidal automorphic representations of \(G(\mathbf A_F)\) admitting a globally \(\mathfrak w\)-generic realization and having \(L\)-algebraic standard transfer.

Write \(\widehat\theta=\operatorname{Ad}(h)\). There is a bijection
\[
\boxed{
\left(\mathcal R^\chi_{2n}/
\operatorname{SO}_{2n}(\overline{\mathbf Q}_\ell)\right)
 /\langle\widehat\theta\rangle
\ \simeq\
\mathcal A^\chi_{2n}(\mathfrak w)/\langle\theta\rangle .
}
\]

Both sides are parametrized by unordered collections of pairwise inequivalent unitary \(L\)-algebraic self-dual cuspidal representations \(\Pi_i\) of \(\mathrm{GL}_{m_i}(\mathbf A_F)\) satisfying
\[
\boxed{
\sum_i m_i=2n,\qquad
\prod_i\omega_{\Pi_i}=\chi,\qquad
L^S(s,\Pi_i,\operatorname{Sym}^2)
\text{ has a pole at }s=1\quad\text{for every }i.
}
\]
Here \(S\) is sufficiently large and finite. The symmetric squares are untwisted in both discriminant cases.

The associated discrete generic Arthur parameter is
\[
\Psi=\boxplus_i\Pi_i[1].
\]

Corresponding objects have matching standard Frobenius and Satake characteristic polynomials almost everywhere.

Under the strong local hypothesis, at **every finite place** one has
\[
\boxed{
[\iota\,\mathrm{WD}(R_v)^{F\text{-ss}}]_{\operatorname O_{2n}(\mathbf C)}
=
[\operatorname{Std}_{\xi}\circ\phi_{\pi_v}]_{\operatorname O_{2n}(\mathbf C)}.
}
\]
This comparison retains monodromy.

## 3. Arithmetic construction and constituent signs

Writing \(\rho(\gamma)=(a(\gamma),\gamma)\), the section condition is
\[
a(\gamma\delta)=
a(\gamma)h^{e(\gamma)}a(\delta)h^{-e(\gamma)}.
\]
Consequently \(R(\gamma)=a(\gamma)h^{e(\gamma)}\) is an ordinary orthogonal representation with determinant \(\chi\). Conversely, the formula
\[
\rho_R(\gamma)=
(R(\gamma)h^{-e(\gamma)},\gamma)
\]
recovers a section from any such orthogonal representation.

The arithmetic quotient in the theorem is therefore equivalent to simultaneous full orthogonal conjugacy of the standard representation.

### The square-sign comparison

For corresponding irreducible \(r_i\) and unitary cuspidal \(\Pi_i\), let \(Y_i\) be the symmetric-square isobaric GL lift.

The pinned theorem [`tate_iff`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/GaloisRepresentations/LGroup/SymmetricExteriorSquares.lean#L157-L169), specialized to Tate exponent zero and square sign \(+1\), gives
\[
\mathbf1\in Y_i
\iff
\exists J_i\in\mathrm{GL}_{m_i},\
J_i^t=J_i,\quad
r_i(\gamma)^tJ_i r_i(\gamma)=J_i
\quad\forall\gamma.
\]

The positive sign means symmetric square by [Challenge.lean:25236](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L25236). The [algebraic lift interface](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24675-L24692) supplies the unramified eigenvalues and preservation of unitary isobaricity.

Thus
\[
L^S(s,\Pi_i,\operatorname{Sym}^2)=
\prod_{\Sigma\in Y_i}L^S(s,\Sigma)
\]
with multiplicities. By [Jacquet–Shalika nonvanishing](https://doi.org/10.1007/BF01390166), the standard GL pole criterion and regularity of the omitted local factors at \(1\), the product has a pole there precisely when \(Y_i\) contains the trivial constituent.

This establishes the required sign separately for each irreducible summand. The discriminant character controls the total determinant and introduces no constituent multiplier.

### The two constructions

Starting with \(R\), GL reciprocity gives distinct cuspidal partners \(\Pi_i\). Duality gives self-duality. Their central characters correspond to the quadratic or trivial determinants of the \(r_i\), so the partners are unitary. The sign calculation gives their symmetric-square poles, and rank-one reciprocity gives the prescribed total central character.

Generic descent produces a globally \(\mathfrak w\)-generic cuspidal representation with standard transfer \(\boxplus_i\Pi_i\).

Conversely, generic transfer gives precisely the collection of distinct orthogonal cuspidal blocks in the theorem. GL reciprocity and the sign comparison recover irreducible orthogonal \(r_i\). Their orthogonal direct sum has determinant \(\chi\) and hence gives the required section.

The orthogonal realization is unique up to full orthogonal conjugacy. By Schur's lemma every invariant nondegenerate symmetric form on the multiplicity-free sum is obtained by scaling the individual forms. Each scaling has a square root over \(\overline{\mathbf Q}_\ell\).

The classical transfer and descent inputs are explicit in [CKPSS, Theorems 1.1 and 7.2](https://www.numdam.org/item/10.1007/s10240-004-0020-z.pdf#page=33), [CPSS, Theorems 1.1 and 6.1](https://people.math.osu.edu/cogdell.1/lift3-www.pdf#page=18), and [Soudry, Theorem 14](https://numdam.org/item/AST_2005__298__335_0.pdf#page=33). The common rank bound \(n\ge4\) respects the explicit restriction in the nonsplit proof on [CPSS, pp. 6–7](https://people.math.osu.edu/cogdell.1/lift3-www.pdf#page=6).

## 4. From genericity to one rational global outer orbit

This argument has two logically separate steps.

### 4.1. The fixed Whittaker datum selects one allowed product

The standard transfer determines the global Arthur parameter \(\Psi\) modulo the even-orthogonal outer equivalence.

Indeed, a nontrivial Arthur block \(\Sigma[b]\) with \(b>1\) contributes unramified standard eigenvalues
\[
\alpha q_v^{(b-1)/2},\qquad
\alpha q_v^{-(b-1)/2}.
\]
They cannot both have absolute value one. Temperedness of the standard transfer at unramified places excludes these blocks. Strong multiplicity one for GL then identifies the unordered constituents.

Arthur localization places every \(\pi_v\) in the local packet whose standard parameter is
\[
\Psi_v=\bigoplus_i\operatorname{rec}_v(\Pi_{i,v}).
\]

A globally \(\mathfrak w\)-generic representation is locally \(\mathfrak w_v\)-generic at every place. This follows by evaluating a nonzero global Whittaker functional on a pure tensor and fixing all but one entry.

At a finite place the fixed-datum generic local outer class is unique by [Atobe–Gan, Theorem 3.3 and Proposition 3.5(2)–(3)](https://arxiv.org/pdf/1602.01297#page=11).

At a real place the ordinary tempered packet has one generic member for the fixed datum. Outer equivariance and preservation of the datum identify the corresponding members in the two outer-related packets. See [Shelstad, Theorem 11.5 and the following paragraph](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf#page=42) and [Arancibia Robert–Mezo, Proposition 3.2(b) and Theorem 3.4](https://arxiv.org/pdf/2403.16748#page=12). At complex places ordinary packets are singletons.

It follows that all globally \(\mathfrak w\)-generic cuspidal realizations with the specified transfer belong to a single product
\[
C_{\mathfrak w}=\bigotimes_v'[\pi_v],
\qquad
[\pi_v]=\{\pi_v,\pi_v^{\theta_v}\}.
\]

Choose an actual globally generic descent with the fixed datum. Its occurrence selects this product and shows that the product meets Arthur's character condition. This argument does not require an independent computation of the real packet characters. For descent normalization see [Arthur, §3(iii), reporting Proposition 8.3.2](https://www.claymath.org/library/cw/arthur/pdf/arthur-endoscopic-tifr.pdf#page=8).

### 4.2. Multiplicity inside the selected product

Let \(C\) be **one fixed allowed product of local outer classes** for \(\Psi\). Arthur's multiplicity formula gives
\[
\sum_{\sigma\in C}m_{\rm disc}(\sigma)
=m_\Psi
=
\begin{cases}
1,&\text{some }m_i\text{ odd},\\
2,&\text{all }m_i\text{ even}.
\end{cases}
\]
The sum ranges over actual automorphic isomorphism classes represented in \(C\).

The independently chosen local outer equivalences define the Hecke-algebra class used in this formula. The rational involution acts on automorphic forms by
\[
f(g)\longmapsto f(\epsilon^{-1}g\epsilon).
\]
It preserves cuspidality, the fixed Whittaker datum and discrete multiplicity.

For a representation \(\pi\) occurring in \(C_{\mathfrak w}\), the alternatives are exhaustive.

| Global blocks | Action on local factors | Actual classes in \(C_{\mathfrak w}\) |
|---|---|---|
| Some \(m_i\) odd | Fixed everywhere | One fixed class of multiplicity one |
| All \(m_i\) even | Some local factor moves | Two classes \(\pi,\pi^\theta\), each of multiplicity one |
| All \(m_i\) even | Fixed everywhere | One fixed class of multiplicity two |

In the first case one occurrence exhausts the multiplicity. In the second the two rationally related representations exhaust it. In the third all representatives have isomorphic local factors at every place, so the restricted tensor product gives one isomorphism class.

This is the calculation in [Atobe–Gan, §§6.6–6.8, Theorem 6.8, Lemma 6.11 and cases A–C](https://arxiv.org/pdf/1602.01297#page=38). See also [Xu, equation (5.9)](https://arxiv.org/pdf/1503.04897#page=41) for the sum over actual representations, [Atobe–Gan, Corollaries 7.7–7.8](https://arxiv.org/pdf/1602.01297#page=44) for the generic-parameter scope, and [Arthur, §3(vii)](https://www.claymath.org/library/cw/arthur/pdf/arthur-endoscopic-tifr.pdf#page=9) for the multiplicity-two exception.

Therefore \(C_{\mathfrak w}\) contributes exactly one rational global outer orbit. The conclusion does not extend the same multiplicity budget across different allowed products.

Both constructions preserve the unordered GL constituents, proving the stated bijection. \(\square\)

## 5. All finite places

By [Arthur localization, as recorded in Atobe–Gan §6.5](https://arxiv.org/pdf/1602.01297#page=36), and the assumed GL comparison,
\[
\iota\,\mathrm{WD}(R_v)^{F\text{-ss}}
 \simeq_{\mathrm{GL}}
\bigoplus_i\operatorname{rec}_v(\Pi_{i,v})
 \simeq_{\mathrm{GL}}
\operatorname{Std}_{\xi}\circ\phi_{\pi_v}.
\]

The original weak transfer theorem supplies the almost-everywhere statement. The ramified comparison uses Arthur's localization.

The relevant pinned arithmetic clauses are [AdicReciprocity and CompatibleAlong](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23716-L23730), [existence of Weil–Deligne realizations](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19504-L19509), [the Grothendieck and Fontaine alternatives](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L9545-L9547), and [the definition of isomorphism](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L1204-L1205), which requires a common intertwiner for the Weil action and \(N\).

Both Weil–Deligne realizations carry invariant symmetric forms by tensor compatibility. Given a GL intertwiner \(T\), put \(A=T^\dagger T\). Orthogonality of the Weil action and skew-adjointness of monodromy imply
\[
[A,r(w)]=[A,N]=0,\qquad A^\dagger=A.
\]
Choose a polynomial \(P\) satisfying \(P(A)^2=A^{-1}\), possible by primary decomposition over an algebraically closed field of characteristic zero. Then \(TP(A)\) remains a Weil–Deligne intertwiner and
\[
(TP(A))^\dagger TP(A)=1.
\]
This proves the orthogonal comparison.

At a ramified place of \(E/F\), some inertia element \(u\) satisfies \(\chi_v(u)=-1\). Necessarily
\[
\det r_v(u)=-1.
\]
The corresponding connected coordinate is \(r_v(u)h^{-1}\). The discriminant action must therefore be retained on inertia itself.

The conclusion concerns Frobenius-semisimplified Weil–Deligne representations, including monodromy. The archimedean argument uses ordinary tempered-packet uniqueness. Arithmetic comparisons at infinity remain those supplied by the GL weight and real-conjugation interfaces.

## 6. The checked algebraic criterion

For the multiplicity-free orthogonal sum \(R=\bigoplus_i r_i\), its full orthogonal centralizer consists of the matrices
\[
X=\bigoplus_i e_iI_{m_i},
\qquad e_i\in\{\pm1\}.
\]
Their determinants are
\[
\det X=\prod_i e_i^{m_i}.
\]
Consequently a determinant-minus-one commuting isometry exists precisely when some \(m_i\) is odd.

This algebraic result has been checked in the project's Lean development at commit `e0c1c6ec2efeb73643d0018e79e4ea397d8bb4ee`.

| Checked assertion | Source |
|---|---|
| Schur's lemma and vanishing of off-diagonal blocks | [BlockOrientation.lean:27–122](https://github.com/jawest/langlands-atg/blob/e0c1c6ec2efeb73643d0018e79e4ea397d8bb4ee/lean/reductive-reciprocity/ReductiveReciprocity/BlockOrientation.lean#L27-L122) |
| Classification by block signs | [Lines 124–183](https://github.com/jawest/langlands-atg/blob/e0c1c6ec2efeb73643d0018e79e4ea397d8bb4ee/lean/reductive-reciprocity/ReductiveReciprocity/BlockOrientation.lean#L124-L183) |
| Determinant parity criterion | [Lines 185–222](https://github.com/jawest/langlands-atg/blob/e0c1c6ec2efeb73643d0018e79e4ea397d8bb4ee/lean/reductive-reciprocity/ReductiveReciprocity/BlockOrientation.lean#L185-L222) |
| Intertwiner criterion with monodromy | [Lines 231–274](https://github.com/jawest/langlands-atg/blob/e0c1c6ec2efeb73643d0018e79e4ea397d8bb4ee/lean/reductive-reciprocity/ReductiveReciprocity/BlockOrientation.lean#L231-L274) |

The proof allows arbitrary block-preserving monodromy and assumes irreducibility of each action block. It does not classify general Weil–Deligne indecomposables.

The coincidence between this parity calculation and Arthur's global integer \(m_\Psi\) is useful. The automorphic multiplicity formula remains an independent mathematical input.

## 7. Examples and necessity of the hypotheses

### 7.1. Dropping the fixed Whittaker datum destroys uniqueness

Take \(F=\mathbf Q\), \(G=\mathrm{SO}_8\) split, and write \(\chi_d\) for the quadratic character associated with \(\mathbf Q(\sqrt d)\), with \(\chi_1=1\).

Consider
\[
R=\bigoplus_{d\mid30}\chi_d .
\]
These are the eight distinct characters of
\[
\operatorname{Gal}(\mathbf Q(\sqrt2,\sqrt3,\sqrt5)/\mathbf Q)
\simeq C_2^3.
\]
Their product is trivial. Every block is orthogonal and has trivial symmetric square. Generic descent supplies a \(\mu_1\)-generic cuspidal realization \(\pi\).

At \(11\), all eight characters are unramified. Since \(2\) is a nonsquare modulo \(11\), the local parameter is
\[
\phi_{11}=\mathbf1^{\oplus4}\oplus\eta^{\oplus4},
\]
where \(\eta\) is the unramified quadratic character.

In the notation of [Atobe–Gan, §3.1](https://arxiv.org/pdf/1602.01297#page=8), the local special-orthogonal component group is generated by \(a=a_{\mathbf1}+a_\eta\), and \(z_\phi=0\). The change-of-datum character satisfies
\[
\eta_{\phi,11}(a)
=\det(\mathbf1\oplus\eta)(11)
=-1.
\]
By [Atobe–Gan, Proposition 3.5(1),(3)](https://arxiv.org/pdf/1602.01297#page=11), the \(\mu_1\)-generic and \(\mu_{11}\)-generic local outer classes are distinct.

Both data occur globally. On a split Witt basis let
\[
z(v_i)=v_i,\qquad z(v_i^*)=11v_i^*
\qquad(1\le i\le4).
\]
This is a rational similitude of multiplier \(11\). The operation
\[
f(g)\longmapsto f(z^{-1}gz)
\]
preserves cuspidality and transports the Whittaker character from \(\mu_1\) to \(\mu_{11}\). Indeed, the final vector \(v_4+v_4^*\) in the character formula becomes \(v_4+11v_4^*\), of quadratic norm \(11\). See [Atobe–Gan, §2.2 and Proposition 2.1](https://arxiv.org/pdf/1602.01297#page=4).

At almost all places \(z\) normalizes the hyperspecial subgroup and centralizes the split Cartan representatives. The spherical Hecke characters, hence the standard GL transfers, agree.

The two representations belong to distinct local outer classes at \(11\). They therefore belong to distinct rational global outer orbits.

**This example has \(m_\Psi=1\) for each allowed product.** It directly demonstrates why the fixed-Whittaker selection in §4.1 is indispensable.

### 7.2. A single repeated constituent destroys generic cuspidal existence

Still in split dimension eight, take
\[
R=
\mathbf1\oplus\mathbf1\oplus
\chi_2\oplus\chi_3\oplus\chi_6\oplus
\chi_5\oplus\chi_7\oplus\chi_{35}.
\]

This representation is geometric of determinant one. Every summand is orthogonal, and exactly one constituent is repeated.

A globally generic cuspidal realization would have this isobaric GL transfer by strong multiplicity one. That contradicts the distinctness requirement of CKPSS Theorem 7.2.

Replacing \(\chi_{35}\) by \(\chi_{11}\) gives determinant \(\chi_{385}\) and the corresponding nonsplit obstruction by CPSS Theorem 6.1.

Thus the multiplicity-free condition is necessary for this generic cuspidal theorem.

### 7.3. A nonsplit example with two actual global representatives

Let \(E=\mathbf Q(\sqrt{78})\), whose field discriminant is \(312\). For \(a=2,3,5\), let \(U_a\) be the standard two-dimensional representation of the \(S_3\) splitting field of \(x^3-a\). Let \(T\) be the analogous representation for \(x^3-x+2\).

Their discriminants are
\[
-27\cdot2^2,\qquad -27\cdot3^2,\qquad
-27\cdot5^2,\qquad -104.
\]
The four representations are distinct irreducible orthogonal representations. Their sum satisfies
\[
R=U_2\oplus U_3\oplus U_5\oplus T,\qquad
\det R=\chi_{-3}^3\chi_{-26}=\chi_{78}.
\]
The GL partners are classical dihedral cuspidal representations obtained by automorphic induction from the quadratic resolvent fields.

At \(7\), all four cubics are irreducible modulo \(7\). The nonzero cubes are \(1,-1\), and the values of \(x^3-x+2\) modulo \(7\) are \(2,2,1,5,6,3,2\). Thus
\[
R(\operatorname{Frob}_7)
\sim\operatorname{diag}(\zeta_3 I_4,\zeta_3^{-1}I_4).
\]
There is no odd-dimensional irreducible orthogonal local constituent. By the local outer-stability criterion in [Atobe–Gan, Theorem 3.3 and Desideratum 3.2(3)](https://arxiv.org/pdf/1602.01297#page=10), the local factor moves under \(\theta_7\).

All global blocks are even-dimensional. The multiplicity calculation therefore gives two distinct global generic representatives \(\pi,\pi^\theta\), each of discrete multiplicity one.

At \(13\), the first three blocks are unramified, while
\[
x^3-x+2\equiv(x-3)^2(x-7)\pmod{13}
\]
and the discriminant has valuation one. The fourth block has transposition inertia. On an inertia element with \(\chi_{78,13}(u)=-1\), the standard eigenvalue multiplicities are \((7,1)\) for \((+1,-1)\), giving trace \(6\).

Twisting by \(\chi_{78}\) preserves the total determinant but changes this trace to \(-6\). The two standard representations are therefore inequivalent even under GL conjugacy. This verifies the significance of the fixed standard extension at a genuinely ramified place.

## 8. Scope

The theorem concerns the multiplicity-free orthogonal, globally generic cuspidal locus, with fixed Whittaker datum, fixed discriminant and a single rational outer quotient.

The arithmetic comparison is conditional on the specified GL interpretation. Arthur's classification supplies a separate automorphic input. The Lean development checks the finite-dimensional block criterion with its stated hypotheses.

No general packet-wide uniqueness, oriented reciprocity, arbitrary inner-form comparison or end-to-end Lean verification is asserted.
