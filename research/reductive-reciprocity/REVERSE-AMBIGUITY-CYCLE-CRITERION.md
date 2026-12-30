# Exact cycle criterion for type-A ambiguity with coupled centers

*Reviewed paper-level addendum, based on [the independent cycle criterion submission](https://github.com/jawest/langlands-atg/blob/6d37165e594125c6ea6951b70b7e6fad9053aba1/research/reductive-reciprocity/REVERSE-AMBIGUITY-CYCLE-CRITERION.md), with the arithmetic rank-54 example corrected below. We work on the fixed actual ambient/projective locus of the arbitrary-signature reverse theorem. This formula is not a claim that all different projective sections with the same Satake data are conjugate or that enhanced packets are classified.*

## 1. The exact test

Use \(\widehat H=(S\times C)/\{(z,j(z)^{-1}):z\in Z(S)\}\), where \(S=\prod_{i\in\Sigma}SL_{n_i}\) is the simply connected cover of the dual derived group, \(C=Z(\widehat H)\), and \(j:Z(S)\to C\) is the center map. In the split-adjoint restriction-of-scalars setting the pinned Galois action on \(S\) permutes the factors. It can act nontrivially on \(C\); \(j\) need not be injective or surjective. Let \(\Gamma_*\) be the finite working quotient from the joint projective monodromy and root splitting (enlarge the field if needed so the cosets of the remaining projective closure are irreducible). Fix a weak-matching section \(\phi_0\) on the fixed actual ambient cusp and projective parameter \(\beta\) as in [the exact ambiguity quotient](REVERSE-IMPRIMITIVE-AMBIGUITY.md).

For \(g\in\Gamma_*\) and a cycle \(D\) of its permutation on the simple factors, let \(Y_D\) be the algebraic cycle product map on that component, given in an \(S\)-lift of a connected coordinate \(s\) by the product \(s_i s_{g^{-1}i}\cdots s_{g^{-(f-1)}i}\) where \(f=|D|\). Its projective class is independent of the central lift and of the base coordinate up to conjugacy. Put
\[
 m_D(g)=\gcd\{k: e_k(Y_D)\text{ is not identically zero on the component}\},
\]
where \(e_k\) are characteristic coefficients of a linear lift; their vanishing is independent of the lift. Define
\[
 Z_g=\{\zeta\in Z(S):\ \prod_{i\in D}\zeta_i\in\mu_{m_D(g)}
             \text{ for every cycle }D\}.
\]

**Theorem.** The group of weak-matching central twists on this fixed projective locus is exactly
\[
 A_w(\beta)=\{[c]\in H^1(\Gamma_*,C):\
              c(g)\in (1-g)C\cdot j(Z_g)\ \text{for every }g\in\Gamma_*\}.
\]
All such twists match at every good prime where \(\phi_0\) matches, not merely generically on each component. The quotient by simultaneous conjugacy is still \(A_w/\delta(S_\beta)\). Crucially this test uses the **joint** projective component field and the actual coupled center, rather than selecting uncoordinated local roots.

**Proof.** For an element \(x\) with connected factor represented by \((s,c_0)\in S\times C\) and component \(g\), a conjugator can be represented by \((a,t)\). Its central contribution is \(t/g(t)\). Thus asking whether \(c x\) and \(x\) are conjugate reduces exactly to the existence of \(\zeta\in Z(S)\) with \(c\in(1-g)C\cdot j(\zeta)\) and
\[
 a_i s_i a_{g^{-1}i}^{-1}=\zeta_i s_i\quad\text{for all }i.
\]
Multiplication around a cycle telescopes, so these equations are necessary precisely when \(\prod_{i\in D}\zeta_i\) times the cycle product is conjugate to itself. They are sufficient as well: given an intertwiner of the two cycle products at a base coordinate, solve successively for each next \(a_{g^{-1}i}\); the closing equation is exactly the original cycle-product conjugacy. Cycles are independent on \(S\). A GL conjugator of two determinant-one products can be rescaled to determinant one.

For semisimple \(x\) the cycle product is semisimple (take the relevant powers and use Jordan decomposition); its scalar spectral symmetry group is the roots of unity of order the gcd of its nonzero characteristic coefficient indices, as in [the split example](SLN-COMPONENT-AMBIGUITY.md#1-exact-component-test). On a dense open subset of the joint irreducible component all the generically nonzero coefficients are simultaneously nonzero, giving exactly \(Z_g\); at any exceptional point their vanishing can only enlarge that group. Semisimplification does not change them since products around cycles come from the corresponding powers of the element. The established split-prime cancellation factors every weak-matching twist through the working finite quotient; the elementwise comparison is a closed semisimple-conjugacy condition. Chebotarev then forces the generic condition in every component. Conversely \(Z_g\) works even at an exceptional point. Changing \(c\) by a coboundary only changes its value by \((1-g)C\), proving the asserted class condition. \(\square\)

## 2. Simultaneous global and local matching

Define \(E(\beta)=\{[\zeta]\in H^1(\Gamma_*,Z(S)):\zeta(g)\in Z_g\ \forall g\}\). Shapiro evaluates it on the base-coordinate stabilizers: the cycle product of an induced cocycle is the character of the corresponding return element. Thus it is the product of the scalar spectral self-twist character groups of the projective coordinates. Under the fixed-ambient GL normalization and cofinite matching used in the reverse theorem, these are precisely the global scalar self-twists of the actual GL cusps. Indeed compare on a fresh admissible quadratic auxiliary field: cofinite matching of the linear lifts yields an intertwiner by Brauer–Nesbitt, and the exact fixed-extension inverse identities promote it to a projective centralizer. The character can differ by a quadratic character of the auxiliary field only. Choosing that field disjoint from the component kernel rules out the difference, since the identity-component spectral symmetry is generically trivial. This is the same arithmetic input as [the reverse imprimitive ambiguity proof, §1](REVERSE-IMPRIMITIVE-AMBIGUITY.md#1-two-distinct-issues-existence-and-the-arithmetic-scalar-self-twist-group), not a new GL theorem.

The connecting map of a projective centralizer element is the image under \(j\) of the \(Z(S)\)-valued commutator cocycle with a lift in \(S\); the central defect of the chosen lifts cancels when expanding the commutator across a product. Conversely this cocycle gives exactly the scalar self-twist on each base coordinate. Hence
\[
 \delta(S_\beta)=j_* E(\beta),\qquad
 \mathrm{Ob}(\beta)= A_w/(\Sha^1_\omega(G,C)+ j_*E(\beta)).
\]
This exhibits both possible defects of the earlier formula: the quotient by global simultaneous conjugacy may identify cyclically trivial twists, and additional elementwise matches can exist that are not cyclically trivial modulo this quotient.

If a strongly matching base section exists, let \(E_v\) denote the local \(Z(S)\)-valued commutator classes coming from the simultaneous projective WD centralizer of the known local comparison data, preserving the Deligne factor. This definition does not require a homomorphic lift into \(S\). With actual local linear WD lifts it is, by local Shapiro, the product of the coordinate scalar self-twist groups, including monodromy. Then
\[
 A_s=\{[c]\in A_w:\operatorname{res}_v[c]\in j_*E_v
                    \text{ for every finite }v\},\qquad
 \text{strong ambiguity }=A_s/j_*E .
\]
Indeed a single local conjugator has the form \([a,t]\); its \(S\) part centralizes the projective WD and its \(C\) part contributes a coboundary. Conversely that condition constructs a simultaneous local conjugator, not just an elementwise one. Strong actual arithmetic existence uses the strong GL input; nonsplit inner JL local comparison needs the appropriate actual self-twist comparison, not automatic from a weak split-prime result.

## 3. Rank-uniform consequences

For adjoint \(H\) with split-type adjoint restriction-of-scalars factors, \(j\) is an isomorphism onto \(C\), so \((1-g)C\subset Z_g\) and \(A_w=j_*E\). There is one weak class (and one strong class if the strong locus is nonempty) on this fixed projective locus. The Lie-irreducible case has \(m_D(g)=1\) by the cycle-trace result, so \(Z_g=(1-g)Z(S)\); the old cyclic-triviality formula is recovered. More broadly, for semisimple \(H\), put \(K=\ker j\). Since \(j\) is onto the finite center, its restriction to the primary parts of prime order \(p\nmid |K|\) is an isomorphism. A central \(p\)-primary cocycle lifts uniquely in these parts; the pointwise membership condition lifts to \(Z_g\), proving \(\mathrm{Ob}_p=0\). No such general prime statement is asserted for arbitrary connected centers.

For split \(SL_n/\mu_d\), \(b=n/d\), assume a regular monomial projective image with component group \(\Gamma_0\) of order \(n\), and \(m_g=o(g)\) for all \(g\). Then
\[
 A_w=\{\alpha:\Gamma_0\to\mu_d:\alpha(g)\in\mu_{o(g)}^b\ \forall g\},
 \qquad \delta=\operatorname{Hom}(\Gamma_0,\mu_n)^b.
\]
Here \(\Sha=0\). **If a Sylow \(p\)-subgroup is cyclic, the \(p\)-part of \(A_w/\delta\) vanishes.** Given a \(p\)-primary \(\alpha\), choose a \(b\)-th root of its restriction on a generator of the cyclic Sylow subgroup \(P\). The roots form a torsor under a finite \(p\)-group. The normalizer acts through a prime-to-\(p\) quotient (since \(P\) is abelian), so averaging in this torsor makes the root invariant. Burnside fusion control for abelian Sylows and transfer extend any such invariant character of \(P\) to a \(p\)-power character of \(\Gamma_0\): the transfer character restricts to its \([\Gamma_0:P]\)-th power, invertible on the \(p\)-part, so take the inverse power. Equality of the \(b\)-th power with \(\alpha\) on \(P\) gives equality globally. If \(p\nmid b\) or \(p\nmid d\) the conclusion also follows directly. If an arithmetic regular induction has cyclic decomposition groups, local \(b\)-th roots of all weak characters exist by the same cyclic criterion; diagonal scaling of the individual local orbit lines realizes the roots simultaneously. Thus its strong and weak twist groups agree.

## 4. Corrected arithmetic higher-prime examples

Take a totally real Galois field \(L_0/\mathbf Q\) of group
\(M_{27}=\langle a,b:a^9=b^3=1,\ bab^{-1}=a^4\rangle\).
This exists by [the solvable inverse Galois theorem of Shafarevich](https://arxiv.org/abs/math/9809211) (an odd-order Galois group forces total reality). Take either \(L=L_0\,\mathbf Q(i,\sqrt2)\), of group \(M_{27}\times C_2^2\), or \(L=L_0L_2\), of group \(M_{27}\times Q_8\), where \(L_2\) is the CM field in [the published quaternion example](SLN-COMPONENT-AMBIGUITY.md#2-two-explicit-rank-eight-cm-quaternion-fields-over-q). The degrees are coprime before composing. Both are CM with central complex conjugation \(c\). The regular permutation actions have sign \(+1\) for every element: the maximal 2-order of an element is respectively 2 or 4, strictly below the 2-part of the group order. Thus every even-order cycle permutation has an even number of its even-length cycles.

Choose an algebraic CM Hecke character \(\psi\) with distinct anti-invariant labelled infinity weights and with the translates of the weight vector spanning the entire \(c\)-anti-invariant subspace. Such integer weights exist: the regular signed subrepresentation is generated by the difference of two delta vectors on a \(c\)-pair, so spanning is a nonempty open condition on that rational subspace, as is distinctness. Take a common integer multiple killing the finite root-of-unity constraint on units, extend the character from principal ideals to the unramified finite idele data as in the quaternion proof, and then power it to kill the finite-order diagonal component group, determinant and \(\psi\psi^c\). Because the permutation determinant is always one, powering the inducing character also powers the induced determinant. Take this power even. The induction \(r=\operatorname{Ind}\psi_\ell\) is consequently geometric, absolutely irreducible, determinant one, with connected diagonal torus of relations \(t_{cx}t_x=1\). To see exactness of that torus, any additional monomial character giving a finite-order relation would annihilate every translated infinity weight, impossible outside the span of the \(c\)-pair relations. The regular monomial component group is the full \(\Gamma_0=\operatorname{Gal}(L/\mathbf Q)\).

Every regular permutation has cycles of length \(o(g)\). If a cycle is \(c\)-stable, the return evaluation of the inducing character is equal to its own inverse, since conjugation by the half-cycle lift acts on the character as complex conjugation and fixes that return element. The even power makes it \(1\). Otherwise cycle products pair as reciprocal nontrivial torus characters, and for different pairs their supports on distinct \(c\)-orbits make the characters distinct. In both cases the coefficient at degree \(o(g)\) is a nonzero Laurent polynomial (in the first case the sum is a positive count of constant products). Hence \(m_g=o(g)\) exactly. Solvable automorphic induction gives an actual GL cusp \(P=\mathrm{AI}_{L/\mathbf Q}\psi\) by successive prime-degree inductions (distinct labeled weights give cuspidality at every step), and the classical restriction construction of [the quaternion theorem §3](SLN-COMPONENT-AMBIGUITY.md#3-four-orthogonal-cuspidal-copies-unconditionally-on-gln) supplies actual arithmetic cuspidal restriction data on \(SL_n/\mu_d\). Weak matching and global conjugacy of the displayed central twists can be computed here unconditionally from the actual automorphic induction and geometric lift, without gln.

The corrected counts are:
* \(M_{27}\times C_2^2\), \(n=108,b=3,d=36\): **three weak classes** on the fixed actual cusp locus. The abelianization of \(M_{27}\) is \(C_3^2\); the weak characters must kill \(b\) (the generator of order three) and can take any cubic value on \(a\) (of order nine). On \(C_2^2\) the \(b\)-th power map is invertible, so that part contributes no defect.
* \(Q_8\times M_{27}\), \(n=216,b=6,d=36\): **twelve weak classes** on the fixed actual cusp locus. The \(Q_8\) four-cycle test permits its four sign characters. The \(M_{27}\) contribution is the three allowed cubic values just computed. All global scalar self-twist characters have exponent dividing six, so their sixth powers are trivial. The two primary parts are independent.

The originally proposed \(M_{27}\times C_2\), rank 54, \(b=3\), does give the finite count three, but **does not** give that arithmetic lift: complex conjugation in the regular representation has determinant \(-1\). A determinant-one normalization \(z r(c)\) would have \(z^{54}=-1\); its square must lie in \(\mu_3\) to define a section into \(SL_{54}/\mu_3\). This requires \(z^6=1\), contradicting \(z^{54}=-1\). The rank-108 replacement removes this obstruction. No locally cyclic \(M_{27}\) field is asserted here, so the new weak counts are not strong local counts or exact automorphic multiplicities.

As a purely finite coupled-center control, take two regular \(Q_8\) coordinates with the same component group and \(C=(\mu_8\times\mu_8)/\langle(-1,-1)\rangle\). The center's two-torsion has order four; all its elements lift to \(\mu_4^2\), so all maps from the abelianization \(C_2^2\) pass the four-cycle test, giving \(16\) weak twists. Simultaneous twists have image only the two-element image of the sign pairs and give four classes of twists; their quotient has size four even though either unquotiented coordinate alone has trivial defect. This is a direct finite algebra calculation, not an additional global multiplicity theorem.

Independent exact finite checks of the character-order conditions gave the factors \(3\) and \(4\cdot3=12\); the corrected rank-108 sign part and linked center counts follow from the explicit group argument. The original branch's Python controls are available [here](https://github.com/jawest/langlands-atg/blob/6d37165e594125c6ea6951b70b7e6fad9053aba1/research/reductive-reciprocity/checks/reverse_cycle_criterion.py), but its arithmetic rank-54 use must not be inferred from those character computations.

## 5. Remaining scope

This provides an exact finite weak computation and the strong/local/global distinctions within the fixed actual ambient projective locus. It does not assert that different ambient twist orbits have the same projective parameter, classify every local packet, or determine all embedded cuspidal multiplicities when several global parameter choices have equal local shadows. That genuine assembly step remains necessary to close the family rather than just a narrow locus.
